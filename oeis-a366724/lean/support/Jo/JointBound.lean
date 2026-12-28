import JointRoots
namespace A366724.Joint
variable {p n r : ℕ}

def scan (p : ℕ) : ℕ → Bool
  | 0 => true
  | j+1 => decide (p%(j+2) ≠ 0) && scan p j

theorem test_prime (h : 2 ≤ p) (t : scan p (p.sqrt-1)=true) : p.Prime := by
  refine Nat.prime_def_le_sqrt.mpr ⟨h,?_⟩
  intro i v b f
  have w : ∀ k : ℕ, i ≤ k+1 → scan p k ≠ true := by
    intro k
    induction k with
    | zero => omega
    | succ k ih =>
      intro s g
      rw [scan,Bool.and_eq_true,decide_eq_true_eq] at g
      by_cases c : i=k+2
      · exact g.1 (Nat.mod_eq_zero_of_dvd (c ▸ f))
      exact ih (by omega) g.2
  exact w _ (by omega) t

def signs : List ℤ := [-1,0,1]

theorem sign [Fact p.Prime] (s : p-1 ∣ n*2) (a : ZMod p) :
    ∃ x ∈ signs, a^n=(x:ℤ) := by
  by_cases y : a^n=0
  · exact ⟨0,by simp [signs],by simpa using y⟩
  have h : (a^n)^2=1 := by
    obtain ⟨z,u⟩ := s
    by_cases c : a=0
    · by_cases e : n=0
      · rw [e,pow_zero,one_pow]
      exact (y (by rw [c,zero_pow e])).elim
    rw [← pow_mul,u,pow_mul,ZMod.pow_card_sub_one_eq_one c,one_pow]
  have e : (a^n-1)*(a^n+1)=0 := by linear_combination h
  rcases mul_eq_zero.mp e with f|f
  · exact ⟨1,by simp [signs],by simpa using sub_eq_zero.mp f⟩
  exact ⟨-1,by simp [signs],by simpa using eq_neg_of_add_eq_zero_left f⟩

def universal (r : ℕ) (L : List ℕ) :=
  signs.all (fun x ↦ signs.all (fun y ↦ decide
    ((relation ((r:ℤ)*x) ((↑(48/r):ℤ)*y)).natAbs ∣ L.prod^32)))

theorem block [Fact p.Prime] (h : Model n r) (g : p-1 ∣ n*2)
    (L : List ℕ) (e : universal r L=true) : p ∣ L.prod := by
  obtain ⟨a,b,f⟩ := h
  obtain ⟨x,u,s⟩ := sign g (a:ZMod p)
  obtain ⟨y,v,t⟩ := sign g (b:ZMod p)
  have w := of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp e x u) y v)
  apply (Fact.out : p.Prime).dvd_of_dvd_pow (n:=32)
  apply dvd_trans _ w
  apply Int.ofNat_dvd.mp
  apply Int.dvd_natAbs.mpr
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp
  have z := congrArg (Int.castRingHom (ZMod p)) f
  unfold relation resultant at z ⊢
  simp only [Int.cast_mul,Int.cast_pow,Int.cast_natCast,Int.cast_sub,Int.cast_add,Int.cast_ofNat]
  simp only [map_pow,map_add,map_mul,map_sub,map_ofNat,map_zero,
    Int.coe_castRingHom,Int.cast_natCast,s,t] at z
  exact z
end A366724.Joint
#print axioms A366724.Joint.block
