#!/usr/bin/env python3
"""Rebuild and audit the archived Lean declarations using the pinned dependencies."""

import argparse
import json
import os
from pathlib import Path
import re
import subprocess


ROOT = Path(__file__).resolve().parents[1]
FORMAL_CONJECTURES = "9097e2f90e66d2f6244209cb1c07f7120d17ec53"
MATHLIB = "0df444a360eaa60ab8c11dca51a86af692955474"
IMPORT = re.compile(r"^(?:(?:public|private) )?import\s+(.+)", re.MULTILINE)
EXTERNAL = {"Mathlib", "FormalConjectures", "Lean", "Init", "Std", "Batteries"}
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
AUDIT_LINE = re.compile(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])$", re.MULTILINE)
RUNTIME = re.compile(r"^Lean \(version 4\.33\.1,", re.MULTILINE)


def run(command, **options):
    return subprocess.run(command, check=True, text=True, **options).stdout


def pinned_environment(formal_conjectures):
    for directory, expected in [(formal_conjectures, FORMAL_CONJECTURES),
                                (formal_conjectures / ".lake/packages/mathlib", MATHLIB)]:
        actual = run(["git", "-C", directory, "rev-parse", "HEAD"], capture_output=True).strip()
        if actual != expected:
            raise ValueError(f"{directory} is at {actual}; expected {expected}")
    version = run(["lake", "env", "lean", "--version"], cwd=formal_conjectures, capture_output=True)
    if not RUNTIME.search(version):
        raise ValueError(f"Expected Lean 4.33.1. Found {version.strip()}")
    lean_path = run(["lake", "env", "printenv", "LEAN_PATH"], cwd=formal_conjectures,
                    capture_output=True).strip()
    return os.environ | {"LEAN_PATH": lean_path, "LEAN_NUM_THREADS": "1"}


def collect_modules(folders):
    modules = {}
    for folder in folders:
        for path in (ROOT / folder / "lean").rglob("*.lean"):
            if path.parent.name in {"OMAReductions", "OMAStatements"}:
                name = f"{path.parent.name}.{path.stem}"
                module_root = path.parent.parent
            else:
                name = path.stem
                module_root = path.parent
            if name in modules:
                raise ValueError(f"Duplicate Lean module {name}: {modules[name][0]} and {path}")
            modules[name] = (path, module_root)
    return modules


def dependencies(path):
    for match in IMPORT.finditer(path.read_text(encoding="utf-8")):
        yield from match[1].partition("--")[0].split()


def build_order(modules, entries):
    order = {}
    active = set()

    def visit(name):
        if name.partition(".")[0] in EXTERNAL or name in order:
            return
        if name in active:
            raise ValueError(f"Import cycle involving {name}")
        if name not in modules:
            raise ValueError(f"Missing Lean module {name}")
        active.add(name)
        direct = tuple(dep for dep in dependencies(modules[name][0])
                       if dep.partition(".")[0] not in EXTERNAL)
        for dependency in direct:
            visit(dependency)
        active.remove(name)
        order[name] = direct

    for entry in entries:
        visit(entry)
    return order


def build(problem, config, environment, directory, requested):
    modules = collect_modules(["shared", problem, *config.get("include", [])])
    entries = config["entries"]
    if requested:
        entries = {name: entries.get(name, []) for name in requested}
    order = build_order(modules, entries)
    cache = ROOT / ".build/lean" / config.get("cache_group", problem)
    cache.mkdir(parents=True, exist_ok=True)
    env = environment | {"LEAN_PATH": str(cache) + os.pathsep + environment["LEAN_PATH"]}
    artifacts = {name: cache.joinpath(*name.split(".")).with_suffix(".olean") for name in order}
    print(f"{problem}: {len(order):,} Lean modules in the selected import closure", flush=True)
    for name, direct in order.items():
        path, source_root = modules[name]
        target = artifacts[name]
        input_time = max([path.stat().st_mtime_ns, *(artifacts[dep].stat().st_mtime_ns for dep in direct)])
        if target.is_file() and target.stat().st_mtime_ns >= input_time:
            continue
        target.parent.mkdir(parents=True, exist_ok=True)
        print(f"  {path.relative_to(ROOT)}", flush=True)
        try:
            run(["lean", "-j1", "-R", source_root, "-o", target, path], cwd=directory, env=env)
        except subprocess.CalledProcessError:
            target.unlink(missing_ok=True)
            raise
    for name, declarations in entries.items():
        if not declarations:
            continue
        checks = "\n".join([f"import {name}", *(f"#print axioms {decl}" for decl in declarations)])
        output = run(["lean", "-j1", "--stdin"], cwd=directory, env=env, input=checks + "\n", capture_output=True)
        print(output, end="", flush=True)
        reported = {match[1]: set(match[2].split(", ")) if match[2] else set() for match in AUDIT_LINE.finditer(output)}
        for decl in declarations:
            if decl not in reported or reported[decl] - AXIOMS:
                raise ValueError(f"Unexpected axiom audit for {decl}: {reported.get(decl)}")


def main():
    config = json.loads((ROOT / "tools/lean-targets.json").read_text())
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("problem", choices=config)
    parser.add_argument("--formal-conjectures", required=True, type=Path)
    parser.add_argument("--entry", action="append", help="Compile a particular Lean module in this problem's source tree")
    args = parser.parse_args()
    directory = args.formal_conjectures.resolve()
    try:
        build(args.problem, config[args.problem], pinned_environment(directory), directory, args.entry)
    except subprocess.CalledProcessError as error:
        if error.stderr:
            print(error.stderr, end="")
        parser.exit(error.returncode, f"Lean replay failed: {error}\n")
    except ValueError as error:
        parser.exit(1, f"Lean replay failed: {error}\n")


if __name__ == "__main__":
    main()
