import JuncoGate
import FenValid
import ArkCorrect
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.FinCases

namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}

def evalRow (p x y : ℕ) :=
  (x*x*x+p-((x*x+836102296*x*y+724549367621780*y*y)*y)%p)%p

def sample (p i t : ℕ) := evalRow p (M*i) (t+p-O%p)

def trail (p t : ℕ) := Ark.orBits (fun i ↦
  ((Ark.squares p >>> sample p i t) &&& 1) <<< i) p

def table (p : ℕ) := Ark.orBits (fun t ↦ trail p t <<< (p*t)) p

theorem trail_bit (hi : i<p) (e : sample p i t=r*r%p) :
    (trail p t).testBit i=true := by
  apply Ark.gathered hi
  rw [Nat.testBit_shiftLeft,decide_eq_true le_rfl,Nat.sub_self,Nat.testBit_and,
    Nat.testBit_shiftRight,add_zero,e,Ark.square_bit (Nat.zero_le i |>.trans_lt hi) r]
  rfl

theorem tile_bit (hp : 0<p) (hj : j<n) (g : a=table p)
    (e : sample p (j%p) (t%p)=r*r%p) : (tile p a t n).testBit j=true := by
  rw [g]
  let l := slice p p (table p) t
  change (l*Ark.tiles p (n/p+1)).testBit j=true
  have u : l < 2^p := by
    unfold l slice bits
    rw [Nat.shiftLeft_eq 1 p,one_mul]
    exact Nat.and_le_right.trans_lt (by have := Nat.one_lt_two_pow hp.ne';omega)
  have w : l.testBit (j%p)=true := by
    apply Ark.mask _ (Nat.mod_lt j hp)
    rw [Nat.testBit_shiftRight]
    apply Ark.gathered (Nat.mod_lt t hp)
    rw [Nat.testBit_shiftLeft,decide_eq_true (Nat.le_add_right _ _),Nat.add_sub_cancel_left]
    exact Bool.and_eq_true_iff.mpr ⟨rfl,trail_bit (Nat.mod_lt j hp) e⟩
  conv => lhs;arg 2;rw [← Nat.div_add_mod j p]
  exact Ark.many hp u (Nat.mod_lt _ hp) w (Nat.lt_succ_of_le (Nat.div_le_div_right hj.le))

end
end A366724.Junco
#print axioms A366724.Junco.trail_bit
#print axioms A366724.Junco.tile_bit
