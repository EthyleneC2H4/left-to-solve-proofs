import JointPrime
namespace A366724.Joint
variable {p n r : ℕ} [Fact p.Prime]

def listed (p : ℕ) (L : List ℕ) := L ≠ [] ∧ L.Nodup ∧
  ∀ x ∈ L, x < p ∧ x^L.length%p = 1%p
instance (L : List ℕ) : Decidable (listed p L) := by unfold listed;infer_instance

def cells (p : ℕ) (L : List ℕ) (r : ℕ) :=
  (0::L).all (fun a ↦ (0::L).all (fun b ↦
    decide (relation ((r:ℤ)*a) ((↑(48/r):ℤ)*b) % (p:ℤ) ≠ 0)))

theorem to_field {L : List ℕ} (q : listed p L) :
    catalog (L.map fun x : ℕ ↦ (x : ZMod p)) := by
  refine ⟨by rw [← List.length_pos_iff,List.length_map];exact List.length_pos_iff.mpr q.1,q.2.1.map_on ?_,?_⟩
  · intro x hx y hy e
    have u := congrArg ZMod.val e
    rwa [ZMod.val_natCast_of_lt (q.2.2 x hx).1,ZMod.val_natCast_of_lt (q.2.2 y hy).1] at u
  intro z h
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
  rw [List.length_map,← Nat.cast_pow,← Nat.cast_one (R:=ZMod p),
    ZMod.natCast_eq_natCast_iff']
  exact (q.2.2 x hx).2

theorem transfer {L : List ℕ} (h : cells p L r=true) :
    rejects p (L.map fun x : ℕ ↦ (x : ZMod p)) r=true := by
  have sub : ∀ a ∈ 0::(L.map fun x : ℕ ↦ (x : ZMod p)), ∃ z ∈ 0::L, (z:ZMod p)=a := by
    intro a u
    rcases List.mem_cons.mp u with rfl|v
    · exact ⟨0,.head _,Nat.cast_zero⟩
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp v
    exact ⟨x,List.mem_cons_of_mem _ hx,rfl⟩
  apply List.all_eq_true.mpr
  intro x hx
  obtain ⟨a,ha,rfl⟩ := sub x hx
  apply List.all_eq_true.mpr
  intro y hy
  obtain ⟨b,hb,rfl⟩ := sub y hy
  have g := of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp h _ ha) _ hb)
  apply decide_eq_true
  intro e
  apply g
  apply Int.emod_eq_zero_of_dvd
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
  unfold relation resultant at e ⊢
  simp only [Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,Int.cast_natCast]
  exact e

theorem test {L : List ℕ} (q : listed p L) (s : p-1 ∣ n*L.length)
    (h : cells p L r=true) : ¬ Model n r :=
  kill (to_field q) (by rwa [List.length_map]) (transfer h)

theorem test2 {L : List ℕ} {f : ℕ} (q : listed p L) (h : cells p L r=true)
    (e : f-1 ∣ n*2) (u : (p-1)*2 ∣ (f-1)*L.length) : ¬Model n r :=
  also _ (to_field q) (transfer h) e (by rwa [List.length_map])

end A366724.Joint
#print axioms A366724.Joint.test
#print axioms A366724.Joint.test2
