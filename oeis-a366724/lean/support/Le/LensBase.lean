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
namespace A366724.Vale.Lens

structure Bin where
  lo : ℕ
  hi : ℕ

def S : ℕ := 2^6144
def times : ℕ := 312505458581550638528766933708461550561344650624040779642430476090837698473566690831826960630334627547044923654037694402784797660146655146026550065839165723238620578831935634708337472555869301004610729865979430854847483405228213588531157705492469140822111433376804450142631774990332596854694863898999283971153771114070873725550316433245730426461930811257088196867578540854357497227571594274055075070890889385080270952826935719968084325230894835117204549536286703560306863285816134012890001831154738197031750168321099232845422552477387403156654306449124206877248065233413176393540417525328727765175907207814771238212960319649146831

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

def result (p : Bin) := (run p 2092 times).1

def near (p : Bin) := decide (p.lo > 0 ∧ 100*6^520*(result p).hi < S)
def far (p : Bin) := decide (p.lo > 0 ∧ S < 4*(result p).lo)

def exactBin (n d : ℕ) : Bin := ⟨n*S/d,rise (n*S) d⟩
def first := exactBin 8000 8220
def second := exactBin (8000*2209) 24496684
def third := exactBin (8000*10609) 95586192

end A366724.Vale.Lens
