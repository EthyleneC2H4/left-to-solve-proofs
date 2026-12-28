import PairProof
namespace A366724.Pair
open Contact Secant
variable {a m d p : ℕ}

structure Ray (m d : ℕ) : Prop where
  prop : d=m ∨ d=2*m

theorem Ray.cm (r : Ray m d) : common m d=m :=
  Nat.gcd_eq_right (by rcases r.prop with h|h <;> simp [h])

theorem Ray.KJ (r : Ray m d) (e : Hit a m d) :
    kval a m d=(m:ℤ)*jval a m d ∨ kval a m d=-(m:ℤ)*jval a m d := by
  have f := Solution.core e
  have q := Int.natCast_ne_zero.mpr (show 0 < m from e.hl).ne'
  rcases r.prop with h|h
  · rw [h] at f ⊢
    left
    apply mul_left_cancel₀ q
    linear_combination f
  rw [h,Nat.cast_mul,Nat.cast_ofNat] at f
  rw [h]
  right
  apply mul_left_cancel₀ (show (2:ℤ)*m ≠ 0 by exact mul_ne_zero (by decide) q)
  linear_combination f

theorem Ray.square (r : Ray m d) (e : Hit a m d) :
    4*total a m d=m^2*(jval a m d).natAbs := by
  have f := Solution.exact_product e
  rw [relate] at f
  rcases r.prop with h|h <;> rw [h] at f ⊢
  · apply Nat.eq_of_mul_eq_mul_left (show 0 < 6*m from Nat.mul_pos (by decide) e.hl)
    linarith only [f]
  apply Nat.eq_of_mul_eq_mul_left (show 0 < 12*m from Nat.mul_pos (by decide) e.hl)
  linarith only [f]

theorem Ray.subtract (r : Ray m d) :
    (m:ℤ)^2 ∣ Moving.C a - kval a m d := by
  have u : m ∣ common m d := by rw [r.cm]
  obtain ⟨x,y⟩ := common_gaps u
  unfold kval K
  rw [sub_sub_cancel,sq]
  exact dvd_mul_of_dvd_left (mul_dvd_mul x y) _

theorem Ray.slope (r : Ray m d) (e : Hit a m d) : (m:ℤ) ∣ Moving.C a := by
  have u : (m:ℤ) ∣ kval a m d := by
    rcases r.KJ e with f|f <;> rw [f] <;> simp
  exact (dvd_sub_left u).mp ((dvd_pow_self _ (by decide : 2≠0)).trans r.subtract)

theorem no_four (a : ℕ) : ¬ (4:ℤ) ∣ Moving.C a := by
  have t : ∀ i : Fin 4, Moving.C i.val % 4 ≠ 0 := by decide +kernel
  intro c
  apply t ⟨a%4,by omega⟩
  apply Int.emod_eq_zero_of_dvd
  change ((4:ℕ):ℤ) ∣ _ at c ⊢
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd] at c ⊢
  unfold Moving.C at *
  simp only [Int.cast_natCast,Int.cast_add,Int.cast_mul,Int.cast_sub,Int.cast_pow,
    Int.cast_ofNat,ZMod.natCast_mod] at *
  exact c

theorem Ray.no_four (r : Ray m d) (e : Hit a m d) : ¬ 4 ∣ m := by
  intro f
  exact Pair.no_four a ((Int.ofNat_dvd.mpr f).trans (r.slope e))

end A366724.Pair
#print axioms A366724.Pair.Ray.no_four
#print axioms A366724.Pair.Ray.square
