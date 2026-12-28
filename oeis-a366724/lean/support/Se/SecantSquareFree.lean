import SecantRaw
namespace A366724.Secant
open A366724.Contact
variable {a m d p q w r : ℕ}

theorem both_share (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (e : Hit a m d) (s : p ∣ common m d) (t : q ∣ common m d)
    (wp : 0 < w) (u : Divides m d (p*q*w)) : m+d ≤ w^2 := by
  let g := common m d
  let X := factor m d 1
  let Y := factor m d 2
  have f : g*X=m+d := by
    unfold g X
    rw [raw]
    omega
  have l : g*Y=m+d+m := by
    unfold g Y
    rw [raw]
    omega
  have pq : (p*q) ∣ g :=
    (hp.coprime_iff_not_dvd.mpr (fun h ↦ ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp h))).mul_dvd_of_dvd_of_dvd s t
  have x : X ∣ w := by
    apply (Nat.mul_dvd_mul_iff_left (Nat.mul_pos hp.pos hq.pos)).mp
    exact (mul_dvd_mul pq (dvd_refl _)).trans ((dvd_of_eq f).trans u.fst)
  have y : Y ∣ w := by
    apply (Nat.mul_dvd_mul_iff_left (Nat.mul_pos hp.pos hq.pos)).mp
    exact (mul_dvd_mul pq (dvd_refl _)).trans ((dvd_of_eq l).trans u.len)
  have h : X.Coprime Y := Nat.coprime_iff_gcd_eq_one.mpr
    (Nat.eq_one_of_dvd_one (e.ff (i:=1) (j:=2) (by decide)))
  have k := Nat.le_of_dvd wp (h.mul_dvd_of_dvd_of_dvd x y)
  have dv : g ∣ V m d*w := by
    apply (Nat.mul_dvd_mul_iff_left e.cp).mp
    rw [← sq,mul_left_comm]
    exact u.sq.trans (mul_dvd_mul (dvd_refl _) (mul_dvd_mul pq (dvd_refl _)))
  have vp : 0 < V m d := by
    have a := (decomp m d).2.1
    have := e.positive
    exact Nat.pos_of_ne_zero (by intro b;rw [b,mul_zero] at a;omega)
  have hv := Nat.le_of_dvd (Nat.mul_pos vp wp) dv
  have t1 : V m d ≤ Y := Nat.le_add_right _ _
  linarith only [f,Nat.mul_le_mul_right X hv,Nat.mul_le_mul_right w k,
    Nat.mul_le_mul_right (X*w) t1]

theorem no_share (hp : p.Prime) (hq : q.Prime) (e : Hit a m d)
    (s : ¬p ∣ common m d) (t : ¬q ∣ common m d)
    (wp : 6 ≤ w) (u : Divides m d (p*q*w)) : m+d ≤ w^2 := by
  have good {r : ℕ} (l : ¬r ∣ common m d) :
      (r ∣ m → ¬r ∣ m+d ∧ ¬r ∣ m+d+m) ∧ (r ∣ m+d → ¬r ∣ m+d+m) := by
    have k (a : r ∣ m) (b : r ∣ m+d) :=
      l (Nat.dvd_gcd ((Nat.dvd_add_iff_right a).mpr b) a)
    exact ⟨fun a ↦ ⟨k a,fun b ↦ k a ((Nat.dvd_add_iff_left a).mpr b)⟩,
      fun a b ↦ k ((Nat.dvd_add_iff_right a).mpr b) a⟩
  have free {z : ℕ} (g : z ∣ p*q*w) (v : ¬p ∣ z) (r : ¬q ∣ z) : z ≤ w :=
    Nat.le_of_dvd (by omega) (squeeze hp hq (i:=1) (j:=1) v r (by simpa using g))
  have disj : m ≤ w ∨ m+d ≤ w ∨ m+d+m ≤ w := by
    by_cases f : p ∣ m
    · by_cases g : q ∣ m+d
      · exact .inr (.inr (free u.len ((good s).1 f).2 ((good t).2 g)))
      exact .inr (.inl (free u.fst ((good s).1 f).1 g))
    by_cases g : q ∣ m
    · by_cases h : p ∣ m+d
      · exact .inr (.inr (free u.len ((good s).2 h) ((good t).1 g).2))
      exact .inr (.inl (free u.fst h ((good t).1 g).1))
    exact .inl (free u.snd f g)
  have big := Nat.mul_le_mul_right w wp
  have q := e.right
  rw [sq]
  omega

theorem raw_two (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (e : Hit a m d) (wp : 6 ≤ w) (u : Divides m d (p*q*w)) : m+d ≤ w^2 := by
  by_cases s : p ∣ common m d
  · by_cases t : q ∣ common m d
    · exact both_share hp hq ne e s t (by omega) u
    exact single_factor hp hq ne e s t (by omega) u
  by_cases t : q ∣ common m d
  · exact single_factor hq hp ne.symm e t s (by omega) (by rwa [mul_comm q p])
  exact no_share hp hq e s t wp u

end A366724.Secant
#print axioms A366724.Secant.raw_two
