import OrbitPowers
namespace A366724.Bay.Orbit

variable {p q k s : ℕ} {x m : ℤ}

def Valid (k s : ℕ) := ¬ 2 ∣ k ∧ ¬ 3 ∣ k ∧ ¬ 5 ∣ k ∧ ¬ 11 ∣ k ∧ ¬ 11 ∣ s

theorem pure {z w : ℤ} (f : plane x m=0) (m0 : 6 ≤ m) (u : Free x m)
    (a : m=z^k) (b : J x m=8*w^s) :
    Valid k s ∧ ¬17 ∣ k ∧ ¬3 ∣ s := by
  refine ⟨⟨?_,?_,?_,?_,?_⟩,?_,?_⟩
  · rintro ⟨d,rfl⟩
    exact (direct f m0 u (z^d)).1 (by rw [a,mul_comm 2,pow_mul])
  · rintro ⟨d,rfl⟩
    exact (direct f m0 u (z^d)).2.1 (by rw [a,mul_comm 3,pow_mul])
  · rintro ⟨d,rfl⟩
    exact (direct f m0 u (z^d)).2.2.1 (by rw [a,mul_comm 5,pow_mul])
  · rintro ⟨d,rfl⟩
    exact (direct f m0 u (z^d)).2.2.2.1 (by rw [a,mul_comm 11,pow_mul])
  · rintro ⟨d,rfl⟩
    exact (gap f m0 u (w^d)).1 (by rw [b,mul_comm 11,pow_mul])
  · rintro ⟨d,rfl⟩
    exact (direct f m0 u (z^d)).2.2.2.2 (by rw [a,mul_comm 17,pow_mul])
  rintro ⟨d,rfl⟩
  exact (gap f m0 u (w^d)).2.2 (by rw [b,mul_comm 3,pow_mul])

theorem scaled {z w : ℤ} (f : plane x m=0) (m0 : 6 ≤ m) (u : Free x m)
    (o : ¬4 ∣ x) (a : m=2*z^k) (b : J x m=2*w^s) : Valid k s := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · rintro ⟨d,rfl⟩
    exact (twice f m0 u o (z^d)).1 (by rw [a,mul_comm (2:ℕ),pow_mul])
  · rintro ⟨d,rfl⟩
    exact (twice f m0 u o (z^d)).2.1 (by rw [a,mul_comm (3:ℕ),pow_mul])
  · rintro ⟨d,rfl⟩
    exact (twice f m0 u o (z^d)).2.2.1 (by rw [a,mul_comm (5:ℕ),pow_mul])
  · rintro ⟨d,rfl⟩
    exact (twice f m0 u o (z^d)).2.2.2 (by rw [a,mul_comm (11:ℕ),pow_mul])
  rintro ⟨d,rfl⟩
  exact (gap f m0 u (w^d)).2.1 (by rw [b,mul_comm (11:ℕ),pow_mul])

theorem unit_factor {l r : ℕ} (hp : p.Prime) (v : 50000 < p)
    (cl : l.Prime) (y : 2 < l) (z : l ≤ 50000) (w : r=1 ∨ r=2 ∨ r=8) :
    ¬(l:ℤ) ∣ (r:ℤ)*p^k := by
  intro h
  have t : l ∣ r*p^k := by exact_mod_cast h
  rcases cl.dvd_mul.mp t with a|a
  · rcases w with rfl|rfl|rfl
    · exact cl.not_dvd_one a
    · exact (Nat.le_of_dvd (by decide) a).not_gt y
    have t : l ∣ 2^3 := a
    exact (Nat.le_of_dvd (by decide) (cl.dvd_of_dvd_pow t)).not_gt y
  have eq := (Nat.prime_dvd_prime_iff_eq cl hp).mp (cl.dvd_of_dvd_pow a)
  omega

theorem freedom {r v : ℕ} (hp : p.Prime) (hq : q.Prime) (a : 50000 < p) (b : 50000 < q)
    (c : m=(r:ℤ)*p^k) (d : J x m=(v:ℤ)*q^s) (cr : r=1 ∨ r=2) (cv : v=8 ∨ v=2) : Free x m := by
  intro l cl y z
  rw [d,c]
  exact ⟨unit_factor hp a cl y z (by omega),unit_factor hq b cl y z (by omega)⟩

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.pure
#print axioms A366724.Bay.Orbit.scaled
#print axioms A366724.Bay.Orbit.freedom
