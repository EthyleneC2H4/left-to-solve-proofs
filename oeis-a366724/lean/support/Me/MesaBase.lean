import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
namespace A366724.Vale.Mesa

structure Bin where
  lo : ℕ
  hi : ℕ

def S : ℕ := 2^16384
def times : ℕ := 0x417fbd93aa50cdc702e501e854fa5da5e5993bd9dfab5bf3f12218959b5119a368845faabf1103d5891d15838778dd8efde6b1049094b7ff90464bf4609a8c4fa70bd26dfca55a25036aa4cd726dc5a54b159084cd5aa99ffd649f55376f467828f3e3c9d6dc4f235e76226319aaa4d1b87630ad9a6958a4b3726345e66dadd0b8617607c2e525ec2cc7a9cc29ae216e9f9d7dc721223f2323e9f6478aa30cc8be04db214920313c7ab757f560b3bab691cafd329e07965b22182d43879c10f7383bc5d89040995c0a53195dcc23b44cc2b4b7f5a827b941867248fb7cf999437c75af94261c9317b2bdb1f60c0f539220a6abc7b94a9a9ae193e4e3fbce3a69ebc3202cc297676011acb5cc60ff5baaf10207a7ae0851a5418a6e6116f5f1269dca07fede4b70625b908b14e1e2f4415f7c08e008c8873eedec1ea06af694c050990e217a757c08c946abc4745490575eade161b7889445f3abf793f2569bb00581b0ef45c766df75fcba8ce1c528a06da733ecf80feee14899e726a639e60a508e2f75de105dfb6393632e92dedae055a28160e080f94d77cc28f3fcfe3536637903b1bd4a3c2757b6ac09276729821e94693edb076f69a37d5f8de44c82726571280609f2d52a6a98e4d49e38424cde2726c15f28670d1b11415899752f06c68d43f6813df7827c77eb98c01df47ba69c428223705ef253c088a24c865680d4637a41b292ab62c2382139e4dc60e45a4c92821bd7dfe1f0aefd13128149d97bd4c7b367876180c69aa1ca6e747e86355410ad5cb537c68386afadc339cef5bb5881969ef9401564dac473d33c100630bc48657741bb4865d9876f11b0633ad677ed88ed63bbb1a31616a063746e523ab65bfd82f1375b8ac6b308a219664382d

def plus {R : Type} [CommSemiring R] (s u : R) :=
  16384000000000000*u*s^3

def minus {R : Type} [CommSemiring R] (s u : R) :=
  884219904000000*u^3*s+6144000000000*u^2*s^2+16852000923648000*u^4

def same {R : Type} [CommSemiring R] (s u v : R) :=
  4096000000000000*s^4+442109952000000*s^2*u*v+5610505125888*u^2*v^2+16852000923648000*s*u*v*(u+v)

def rise (p q : ℕ) := p/q+1

def dub (a : Bin) : Bin :=
  ⟨S*(plus S a.lo-minus S a.hi)/same S a.hi a.hi,
   rise (S*(plus S a.hi-minus S a.lo)) (same S a.lo a.lo)⟩

def link (p a b : Bin) : Bin :=
  ⟨8000^4*S^4*(a.lo-b.hi+(b.lo-a.hi))^2/(p.hi*same S a.hi b.hi),
   rise (8000^4*S^4*(max (a.hi-b.lo) (b.hi-a.lo))^2) (p.lo*same S a.lo b.lo)⟩

abbrev Pair := Bin × Bin
def hop (p : Bin) (a : Pair) (b : Bool) : Pair :=
  if b then (link p a.1 a.2, dub a.2) else (dub a.1,link p a.1 a.2)

def run (p : Bin) : ℕ → ℕ → Pair
  | 0, _ => (⟨0,0⟩,p)
  | d+1, n => hop p (run p d (n/2)) (decide (n%2=1))

def result (p : Bin) := (run p 5131 times).1

def near (p : Bin) := decide (p.lo > 0 ∧ 100*6^1280*(result p).hi < S)
def far (p : Bin) := decide (p.lo > 0 ∧ S < 4*(result p).lo)

def exactBin (n d : ℕ) : Bin := ⟨n*S/d,rise (n*S) d⟩
def first := exactBin 8000 8220
def second := exactBin (8000*2209) 24496684
def third := exactBin (8000*10609) 95586192

end A366724.Vale.Mesa
