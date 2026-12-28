import JointUniversal
import JointFinite
namespace A366724.Joint

def banned (n : ℕ) : Prop :=
  (∃ d ∈ exps, d ∣ n) ∨ (∃ p : ℕ, p.Prime ∧ 13 ≤ p ∧ p-1 ∣ n*2)

theorem Extended.shorten {n r d : ℕ} (v : Extended n r) (h : d ∣ n) : Extended d r := by
  obtain ⟨j,rfl⟩ := h
  obtain ⟨a,b,t,e,f⟩ := v
  rw [mul_comm d j,pow_mul] at e
  rw [mul_comm d j,pow_mul,pow_mul] at f
  exact ⟨a^j,b^j,t,by push_cast;exact e,by push_cast;exact f⟩

theorem obstruction {n r : ℕ} (w : r ∈ units) (k : banned n) : ¬ Extended n r := by
  intro e
  rcases k with ⟨d,h,j⟩|⟨p,a,b,c⟩
  · exact cover h w (e.shorten j)
  exact excludes a b c ⟨r,w,e.model⟩

set_option maxHeartbeats 1600000 in
set_option maxRecDepth 12000 in
theorem short_cover : ∀ x : Fin 103, 6 ≤ x.val →
    (∃ d ∈ exps, d ∣ x.val) ∨ 30 ∣ x.val*2 := by decide +kernel

theorem short {n : ℕ} (l : 6 ≤ n) (u : n ≤ 102) : banned n := by
  rcases short_cover ⟨n,by omega⟩ l with v|v
  · exact .inl v
  exact .inr ⟨31,prime31,by decide,v⟩

theorem larger {d n : ℕ} (v : banned d) (h : d ∣ n) : banned n := by
  rcases v with ⟨j,hj,z⟩|⟨p,a,b,c⟩
  · exact .inl ⟨j,hj,z.trans h⟩
  exact .inr ⟨p,a,b,c.trans (mul_dvd_mul_right h _)⟩

theorem no_power {t m n w : ℕ} (e : pair t m) (p : 0 < m) (o : ¬2 ∣ t+m)
    (a : banned n) : quartic ((t:ℤ)-m) ≠ 384*(w:ℤ)^n := by
  intro h
  obtain ⟨r,f,g⟩ := lift e p o h
  exact obstruction f a g

theorem range_power {t m n w : ℕ} (e : pair t m) (p : 0 < m) (o : ¬2 ∣ t+m)
    (l : 6 ≤ n) (u : n ≤ 102) : quartic ((t:ℤ)-m) ≠ 384*(w:ℤ)^n :=
  no_power e p o (short l u)

end A366724.Joint
#print axioms A366724.Joint.short
#print axioms A366724.Joint.no_power
#print axioms A366724.Joint.range_power
