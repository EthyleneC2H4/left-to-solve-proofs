import FiberBounds
namespace A366724.Fiber

variable {a b c y z n d : ℕ}

theorem reduce_common (hb : 0 < b) (h : b^n ∣ y^n*z) :
    b^n ∣ (b.gcd y)^n*z := by
  let g := b.gcd y
  have gp : 0 < g := Nat.gcd_pos_of_pos_left y hb
  have f := Nat.coprime_div_gcd_div_gcd gp
  have u : g*(b/g)=b := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have v : g*(y/g)=y := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have q : (b/g)^n ∣ (y/g)^n*z := by
    apply Nat.dvd_of_mul_dvd_mul_left (pow_pos gp n)
    rw [← mul_pow,u,← mul_assoc,← mul_pow,v]
    exact h
  have e : (b/g)^n ∣ z :=
    ((f.pow_left n).pow_right n).dvd_of_dvd_mul_left q
  have t := mul_dvd_mul (dvd_refl (g^n)) e
  rw [← mul_pow,u] at t
  exact t

def residue (a c : ℕ) := (other a c).natAbs
theorem residue_small (ha : a=1 ∨ a=6) (h : d ∣ c+a) (k : d ∣ residue a c) : d ≤ 410 := by
  have u : (d:ℤ) ∣ (c:ℤ)+a := by exact_mod_cast h
  have v : (d:ℤ) ∣ other a c := Int.dvd_natAbs.mp (by exact_mod_cast k)
  have t : (d:ℤ) ∣ other a (-(a:ℤ)) := by
    have e : other a (-(a:ℤ))=other a c-((c:ℤ)+a)*
        ((c:ℤ)^2-5*c+16+(7-2*(a:ℤ))*(c-a-5:ℤ)) := by unfold other;ring
    rw [e]
    exact dvd_sub v (dvd_mul_of_dvd_left u _)
  have dp : d ∣ (other a (-(a:ℤ))).natAbs := by
    simpa only [Int.natAbs_natCast] using (Int.natAbs_dvd_natAbs.mpr t)
  rcases ha with rfl|rfl
  · change d ∣ 110 at dp
    exact (Nat.le_of_dvd (by decide : 0 < 110) dp).trans (by decide)
  · change d ∣ 410 at dp
    exact Nat.le_of_dvd (by decide) dp

theorem common_lower (h : Cone b c) (e : Equation b c) (p : Form)
    (data : p.good false a 39 30 (10^1200)) :
    b^9 ≤ (b.gcd (c+a))^39 * 10^1200 := by
  have bp : 0 < b := by have := h.limits.1;omega
  obtain ⟨t,tp,lt,dv⟩ := Form.certificate data h e
  have dt : b^39 ∣ (c+a)^39*t.natAbs := by
    have u := Int.natAbs_dvd_natAbs.mpr dv
    rw [piece,if_neg (by decide),← Nat.cast_add] at u
    simpa only [Int.natAbs_natCast,Int.natAbs_mul,Int.natAbs_pow] using u
  have t0 : 0 < t.natAbs := by omega
  have upper : t.natAbs ≤ 10^1200*b^30 := by
    apply Int.ofNat_le.mp
    rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Nat.cast_pow,Int.natCast_natAbs,abs_of_pos tp]
    exact lt
  let g := b.gcd (c+a)
  have gp : 0 < g := Nat.gcd_pos_of_pos_left _ bp
  have q : b^39 ≤ g^39*t.natAbs := Nat.le_of_dvd (by positivity) (reduce_common bp dt)
  apply Nat.le_of_mul_le_mul_right _ (pow_pos bp 30)
  rw [← pow_add]
  exact q.trans ((Nat.mul_le_mul_left _ upper).trans_eq (mul_assoc _ _ _).symm)

theorem common_upper (h : Cone b c) (e : Equation b c) (ha : a=1 ∨ a=6) (p : Form)
    (data : p.good true a 41 11 (10^1200)) :
    (b.gcd (c+a))^41 ≤ 10^1323*b^11 := by
  have bp : 0 < b := by have := h.limits.1;omega
  obtain ⟨t,tp,lt,dv⟩ := Form.certificate data h e
  have dt : b^41 ∣ (residue a c)^41*t.natAbs := by
    have u := Int.natAbs_dvd_natAbs.mpr dv
    simpa only [piece,↓reduceIte,residue,Int.natAbs_natCast,Int.natAbs_mul,Int.natAbs_pow] using u
  have t0 : 0 < t.natAbs := by omega
  have upper : t.natAbs ≤ 10^1200*b^11 := by
    apply Int.ofNat_le.mp
    rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Nat.cast_pow,Int.natCast_natAbs,abs_of_pos tp]
    exact lt
  let g := b.gcd (c+a)
  have gp : 0 < g := Nat.gcd_pos_of_pos_left _ bp
  have gz : g^41 ∣ (residue a c)^41*t.natAbs :=
    dvd_trans (pow_dvd_pow_of_dvd (Nat.gcd_dvd_left b (c+a)) 41) dt
  have gb := reduce_common gp gz
  have qp := Nat.gcd_pos_of_pos_left (residue a c) gp
  have q : g^41 ≤ (g.gcd (residue a c))^41*t.natAbs := Nat.le_of_dvd (by positivity) gb
  have z : g.gcd (residue a c) ≤ 10^3 :=
    (residue_small ha ((Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_right _ _))
      (Nat.gcd_dvd_right _ _)).trans (by decide)
  refine q.trans ((Nat.mul_le_mul (Nat.pow_le_pow_left z 41) upper).trans_eq ?_)
  rw [← pow_mul,← mul_assoc,← pow_add]
end A366724.Fiber
#print axioms A366724.Fiber.common_lower
#print axioms A366724.Fiber.common_upper
