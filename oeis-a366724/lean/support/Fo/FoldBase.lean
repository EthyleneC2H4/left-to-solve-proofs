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
namespace A366724.Bay.Fold

structure Bin where
  lo : ℕ
  hi : ℕ

def S : ℕ := 2^4608
def times : ℕ := 288403184823019941350592008530214022147906252881893093785072655699704012842851194547562728804344955484974235390311833226813806998487128088563388816109280836225708390814057443634524803729807839396301475384125354622606321609192950941368670988701412616801563611729926445840490567909328576928783028850975795120527991349015841021676358596562224954265073756441254306544399529464316985197395425087043353972476866319548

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

def result (p : Bin) := (run p 1364 times).1

def near (p : Bin) := decide (p.lo > 0 ∧ 100*6^512*(result p).hi < S)
def far (p : Bin) := decide (p.lo > 0 ∧ S < 2*(result p).lo)

def exactBin (n d : ℕ) : Bin := ⟨n*S/d,rise (n*S) d⟩
def first := exactBin 1000 11904
def second := exactBin (1000*8281) 13668768

end A366724.Bay.Fold

