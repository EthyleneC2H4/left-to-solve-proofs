import BayHalving

namespace A366724.Bay
open Elm
open A366724.Ark (squares orBits square_bit)
noncomputable section

variable {p : ℕ} [Fact p.Prime]

def yes {p : ℕ} (a : ZMod p) := (squares p).testBit a.val

theorem take_bit {f : ℕ → ℕ} {m r : ℕ} (h : (orBits f m).testBit r=true) :
    ∃ i < m, (f i).testBit r=true := by
  induction m with
  | zero => simp [orBits] at h
  | succ m ih =>
    rw [orBits,Nat.testBit_or,Bool.or_eq_true] at h
    rcases h with t|t
    · exact ⟨m,by omega,t⟩
    obtain ⟨i,a,u⟩ := ih t
    exact ⟨i,by omega,u⟩

theorem yes_iff {x : ZMod p} : yes x=true ↔ Residue x := by
  constructor
  · intro h
    obtain ⟨i,_,u⟩ := take_bit (f:=fun i ↦ 1 <<< (i*i%p)) (m:=p) h
    simp only [Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow,decide_eq_true_eq] at u
    refine ⟨i,?_⟩
    have t := congrArg (fun n : ℕ ↦ (n:ZMod p)) u
    simp only [ZMod.natCast_zmod_val,ZMod.natCast_mod,Nat.cast_mul] at t
    rw [sq];exact t.symm
  rintro ⟨y,rfl⟩
  rw [yes,sq,ZMod.val_mul]
  exact square_bit (Fact.out : p.Prime).pos _

def Scan (p : ℕ) (r : ℤ) : Prop :=
  ∀ i : Fin p,
    let x := (i.val:ZMod p)
    (F x 1=0 → x=r) ∧
    (G x 1=4*F x 1*((r:ZMod p)-2) → yes (F x 1)=true →
      x ≠ r ∧ yes (x-(r:ZMod p))=true)

instance (p : ℕ) (r : ℤ) : Decidable (Scan p r) := by unfold Scan;infer_instance

structure Spot (p : ℕ) (r t : ℤ) : Prop where
  disc : Disc p
  chart : Chart p r t
  scan : Scan p r
  nz : (3*(r:ZMod p)^2-2*(r:ZMod p)-619256) ≠ 0
  derivative : yes (3*(r:ZMod p)^2-2*(r:ZMod p)-619256)=true

variable {r t : ℤ}
theorem Spot.tests (s : Spot p r t) (x : ZMod p) :
    (F x 1=0 → x=r) ∧
    (G x 1=4*F x 1*((r:ZMod p)-2) → Residue (F x 1) → x ≠ r ∧ Residue (x-(r:ZMod p))) := by
  have u := s.scan ⟨x.val,x.val_lt⟩
  simpa only [ZMod.natCast_zmod_val,yes_iff] using u

set_option maxRecDepth 8000 in
set_option maxHeartbeats 5000000 in
theorem first_spot : Spot 53 37 17 := by
  refine ⟨?_,⟨by decide,by decide,by decide⟩,?_,?_,?_⟩
  · unfold Disc;decide
  · decide +kernel
  · decide
  decide +kernel

set_option maxRecDepth 8000 in
set_option maxHeartbeats 5000000 in
theorem second_spot : Spot 487 123 235 := by
  refine ⟨?_,⟨by decide,by decide,by decide⟩,?_,?_,?_⟩
  · unfold Disc;decide
  · decide +kernel
  · decide
  decide +kernel

end
end A366724.Bay
#print axioms A366724.Bay.first_spot
#print axioms A366724.Bay.second_spot
