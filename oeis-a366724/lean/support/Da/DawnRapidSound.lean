import DawnRapidCast

namespace A366724.Dawn.Code
variable {p n i j a b c N : ℕ} {w : Raw}

def Zone (p : ℕ) (w : Raw) (n a b : ℕ) :=
  ∀ i, a ≤ i → i < b → verify p w n i=true

def Band (p : ℕ) (w : Raw) (N a b : ℕ) :=
  ∀ n, a ≤ n → n < b → Zone p w n 0 (N+2-n)

theorem interval_zone (r : segment p w n a b=true) : Zone p w n a (a+b) := by
  intro i t y
  have k := good (j:=i-a) r (by omega)
  rwa [Nat.add_sub_of_le t] at k

theorem zone_merge (r : Zone p w n a b) (s : Zone p w n b c) : Zone p w n a c := by
  intro i x y
  rcases lt_or_ge i b with l|l
  · exact r i x l
  exact s i l y

theorem from_row (r : row p w N n=true) : Band p w N n (n+1) := by
  intro k a b i _ t
  rw [show k=n by omega] at t ⊢
  exact good r t

theorem from_zone (r : Zone p w n 0 (N+2-n)) : Band p w N n (n+1) := by
  intro k a b
  rwa [show k=n by omega]

theorem band_merge (r : Band p w N a b) (s : Band p w N b c) : Band p w N a c := by
  intro i x y
  rcases lt_or_ge i b with l|l
  · exact r i x l
  exact s i l y

theorem finish [NeZero p] {l : List ℕ} (r : Band p (elem l) N 0 (N+1))
    (v : load p l N 1 0 ≠ 0) : witness N ≠ 0 := by
  apply nonzero _ (table_support p l) v
  rw [← cast_list]
  intro n hn i hi j hj
  have e := r n (by omega) (by omega) i (by omega) (by omega)
  have t := of_decide_eq_true (good e (Nat.lt_succ_of_le hj))
  rw [← cast_compute]
  change ((elem l n i j):ZMod p) = _
  rw [← ZMod.natCast_mod (elem l n i j) p,← ZMod.natCast_mod (compute p (elem l) n i j) p]
  exact congrArg (fun i : ℕ ↦ (i:ZMod p)) t

end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.finish
