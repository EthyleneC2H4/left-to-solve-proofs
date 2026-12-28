import LinnMerge

namespace A366724.Rush
open Finset 
noncomputable section

open Dell Linn
variable {w k p a n : ℕ}
def batchPow (a p : ℕ) : ℕ → ℕ → ℕ
  | 0,_ => 1%p
  | k+1,n => ((batchPow a p k (n/128))^128*a^(n%128))%p

theorem batch_eq (a p k n : ℕ) (l : n < 128^k) : batchPow a p k n=a^n%p := by
  induction k generalizing n with
  | zero =>
    rw [show n=0 by simp at l;omega,batchPow,pow_zero]
  | succ k ih =>
    rw [pow_succ] at l
    rw [batchPow,ih _ (by omega)]
    have g := ((Nat.mod_modEq (a^(n/128)) p).pow 128).mul_right (a^(n%128))
    rw [← pow_mul,← pow_add,show n/128*128+n%128=n by omega] at g
    exact g

def valid : ℕ → ℕ → Bool
  | 0, x => decide (pn x < 4096) && mask.testBit (pn x)
  | k+1,x =>
    let p := pn x
    if p < 4096 then mask.testBit p else
      let a := witness x
      let l := factors x
      decide (product l=p-1) && decide (batchPow a p 8 (p-1)=1) &&
        l.all fun j ↦ valid k j && decide (batchPow a p 8 ((p-1)/pn j)≠1)

theorem samePower {t : ℕ} (h : t < 2^56) (a p : ℕ) : batchPow a p 8 t=Linn.rem a p 56 t :=
  (batch_eq _ _ _ _ h).trans (Linn.rem_eq _ _ _ _ h).symm

theorem same (k w : ℕ) : valid k w=Linn.valid k w := by
  induction k generalizing w with
  | zero => rfl
  | succ k ih =>
    have t : pn w-1 < 2^56 := by have := value w;omega
    have a (j : ℕ) : (pn w-1)/pn j < 2^56 := lt_of_le_of_lt (Nat.div_le_self _ _) t
    rw [valid,Linn.valid]
    simp only [samePower t,samePower (a _),ih]

def check (n data : ℕ) :=
  let l := unpack 56 data
  decide (product l=n) && l.all (valid 40)


def good (v : ℕ) (t : Piece) (w : ℕ) := !(eligible v t.mass) || check t.mass w

def valid_list (v : ℕ) : List Piece → List ℕ → Bool
  | [],[] => true
  | t::ts,w::ws => good v t w && valid_list v ts ws
  | _,_ => false

def pass (v : ℕ) (u : List ℕ) := valid_list v (items v) (packed u)

theorem good_eq (v : ℕ) (t : Piece) (w : ℕ) : good v t w=Linn.good v t w := by
  simp only [good,Linn.good,check,Linn.check,funext (same 40)]

theorem lists (v : ℕ) (S : List Piece) (u : List ℕ) :
    valid_list v S u=Linn.valid_list v S u := by
  induction S generalizing u with
  | nil => cases u <;> rfl
  | cons x xs ih =>
    cases u with
    | nil => rfl
    | cons a t => rw [valid_list,Linn.valid_list,good_eq,ih]

theorem pass_eq (v : ℕ) (u : List ℕ) : pass v u=Linn.pass v u :=
  lists _ _ _

theorem ready {v : ℕ} {u : List ℕ} (h : pass v u=true) (t : Linn.scan v u=true) :
    Linn.Approved v := ⟨u,(pass_eq _ _).symm.trans h,t⟩

end
end A366724.Rush
#print axioms A366724.Rush.batch_eq
#print axioms A366724.Rush.same
#print axioms A366724.Rush.pass_eq
#print axioms A366724.Rush.ready
