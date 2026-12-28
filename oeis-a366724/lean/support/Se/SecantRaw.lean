import SecantCofactor
namespace A366724.Secant
open A366724.Contact
variable {a m d p q i j w M : ℕ}

structure Divides (m d M : ℕ) : Prop where
  fst : m+d ∣ M
  snd : m ∣ M
  len : m+d+m ∣ M
  sq : common m d^2 ∣ V m d*M

theorem initial (e : Hit a m d) : Divides m d (2*gap a m d) := by
  refine ⟨dvd_mul_of_dvd_right (firstDiv a m d) _,dvd_mul_of_dvd_right (Solution.secondDiv e) _,
    Solution.pairDiv e,?_⟩
  rw [mul_left_comm]
  exact dvd_mul_of_dvd_right (Solution.square_div e) _

theorem Divides.mono (h : Divides m d M) {n : ℕ} (z : M ∣ n) : Divides m d n :=
  ⟨h.fst.trans z,h.snd.trans z,h.len.trans z,h.sq.trans (mul_dvd_mul (dvd_refl _) z)⟩

theorem Divides.cancel (hp : p.Prime) (miss : ¬p ∣ (m+d)*m*(m+d+m))
    (h : Divides m d (p*M)) : Divides m d M := by
  rw [hp.dvd_mul,hp.dvd_mul] at miss
  push Not at miss
  have t {v : ℕ} (l : ¬p ∣ v) (q : v ∣ p*M) : v ∣ M :=
    (hp.coprime_iff_not_dvd.mpr l).symm.dvd_of_dvd_mul_left q
  have g : ¬p ∣ common m d :=
    fun l ↦ miss.1.2 (l.trans (Nat.gcd_dvd_right _ _))
  refine ⟨t miss.1.1 h.fst,t miss.1.2 h.snd,t miss.2 h.len,?_⟩
  have s := h.sq
  rw [mul_left_comm] at s
  exact ((hp.coprime_iff_not_dvd.mpr g).symm.pow_left 2).dvd_of_dvd_mul_left s

theorem single_factor (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (e : Hit a m d) (s : p ∣ common m d) (t : ¬q ∣ common m d)
    (wp : 0 < w) (u : Divides m d (p*q*w)) : m+d ≤ w^2 := by
  have x : m+d ≤ p*w := by
    have h {k : ℕ} (z : ¬ q ∣ k) (l : k ∣ p*q*w) : k ≤ p*w := by
      rw [mul_comm p q,mul_assoc] at l
      exact Nat.le_of_dvd (Nat.mul_pos hp.pos wp)
        ((hq.coprime_iff_not_dvd.mpr z).symm.dvd_of_dvd_mul_left l)
    by_cases f : q ∣ m+d
    · have g : ¬q ∣ m+d+m := by
        intro r
        have k := (Nat.dvd_add_iff_right f).mpr r
        exact t (Nat.dvd_gcd ((Nat.dvd_add_iff_right k).mpr f) k)
      exact (Nat.le_add_right _ _).trans (h g u.len)
    exact h f u.fst
  have y := (pow_dvd_pow_of_dvd s 2).trans u.sq
  rw [sq,show V m d*(p*q*w)=p*(V m d*w*q) by ring] at y
  have z := Nat.dvd_of_mul_dvd_mul_left hp.pos y
  have c := (hp.dvd_mul.mp z).resolve_right
    (fun h ↦ ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp h))
  have r : V m d ≤ w := by
    apply Nat.le_of_mul_le_mul_left _ hp.pos
    have t1 := Nat.mul_le_mul_right (V m d) (Nat.le_of_dvd e.cp s)
    rw [(decomp m d).2.1] at t1
    exact t1.trans (by omega)
  have j : p ≤ w := by
    rcases hp.dvd_mul.mp c with a|a
    · have vp : 0 < V m d := by
        have v := (decomp m d).2.1
        have := e.positive
        exact Nat.pos_of_ne_zero (by intro h;rw [h,mul_zero] at v;omega)
      exact (Nat.le_of_dvd vp a).trans r
    exact Nat.le_of_dvd wp a
  exact x.trans ((Nat.mul_le_mul_right w j).trans_eq (sq w).symm)

end A366724.Secant
#print axioms A366724.Secant.Divides.cancel
#print axioms A366724.Secant.single_factor
