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
namespace A366724.Bay.Alto

structure Bin where
  lo : ℕ
  hi : ℕ

def S : ℕ := 2^12288
def times : ℕ := 0x758d8410620030094db693d26dd72c3c20914f1772d507b89802f7a73cd92400736ebe44ae0bbe4c6b66170bdf07ca057b46aba31fd6cf85a7a15262927d0bbfef64b70f033290e0f0990a98fca285c190114e88f06b97f1d2f655780153998d5ab6a4840da7bffe8557675ae01fc87e6318057c922ad5da63ce7f4d6df3bac78bef0603fe6ef9387151f1fe30ffe626116a4d42176792fba41025060637b9e060e86070842f429c45950fb4bbd4867cb24e03cf38a91e945c660806ad9e37383f71a48b0b658908318290f0627bf25c1f47875bc7569419c717c3653e6481f920a5df9ea469563b64c546b6b2158f35c3006656d67d3a1c61733838d105aed9d026d36a660d174809a93134f59fa0e35fa3b694792eb77e278237797d6f9025fb4c2f541b373dd3bcc1812a3e5a416e5810e7dee8437eb6d05f4404f85846e880c3f1b9948804c2bc21b7d26a38a579a8bfc105268dd575057aa680ddf71b7a76e8f853e996896dca5db586aa3f33ddd09edb76f36fe49d755c0b5e3acde56059743a3a3031fff28491b7e4f807a8836c2cdf56788354ca04fe499d770c4aebe4e9c6810e5493a10ef32

def plus {R : Type} [CommSemiring R] (s u : R) :=
  4000000000000*u*s^3+20000000000*u^2*s^2

def minus {R : Type} [CommSemiring R] (s u : R) :=
  2476992000000*u^3*s+4061267712000*u^4

def same {R : Type} [CommSemiring R] (s u v : R) :=
  (1000000*s^2+619248*u*v)^2+4061267712*u*v*(1000*s*(u+v)+5*u*v)

def rise (p q : ℕ) := p/q+1

def dub (a : Bin) : Bin :=
  ⟨S*(plus S a.lo-minus S a.hi)/same S a.hi a.hi,
   rise (S*(plus S a.hi-minus S a.lo)) (same S a.lo a.lo)⟩

def link (p a b : Bin) : Bin :=
  ⟨10^12*S^4*(a.lo-b.hi+(b.lo-a.hi))^2/(p.hi*same S a.hi b.hi),
   rise (10^12*S^4*(max (a.hi-b.lo) (b.hi-a.lo))^2) (p.lo*same S a.lo b.lo)⟩

abbrev Pair := Bin × Bin
def hop (p : Bin) (a : Pair) (b : Bool) : Pair :=
  if b then (link p a.1 a.2, dub a.2) else (dub a.1,link p a.1 a.2)

def run (p : Bin) : ℕ → ℕ → Pair
  | 0, _ => (⟨0,0⟩,p)
  | d+1, n => hop p (run p d (n/2)) (decide (n%2=1))

def result (p : Bin) := (run p 3411 times).1

def near (p : Bin) := decide (p.lo > 0 ∧ 100*6^1280*(result p).hi < S)
def far (p : Bin) := decide (p.lo > 0 ∧ S < 2*(result p).lo)

def exactBin (n d : ℕ) : Bin := ⟨n*S/d,rise (n*S) d⟩
def first := exactBin 1000 11904
def second := exactBin (1000*8281) 13668768

end A366724.Bay.Alto

