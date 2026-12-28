import JointForm
import Mathlib.Algebra.GCDMonoid.Nat

namespace A366724.Joint
variable {m t g u v n w : ℕ}

theorem power_parts (h : u.Coprime v) (e : u*v=w^n) :
    ∃ a b : ℕ, u=a^n ∧ v=b^n := by
  have c : IsUnit (GCDMonoid.gcd u v) := Nat.isUnit_iff.mpr h
  have d : IsUnit (GCDMonoid.gcd v u) := Nat.isUnit_iff.mpr h.symm
  obtain ⟨a,y⟩ := exists_eq_pow_of_mul_eq_pow c e
  obtain ⟨b,z⟩ := exists_eq_pow_of_mul_eq_pow d ((mul_comm v u).trans e)
  exact ⟨a,b,y,z⟩

theorem three (h : u.Coprime v) (e : u*v=3*w^n) :
    ∃ a b : ℕ, (u=3*a^n ∧ v=b^n) ∨ (u=a^n ∧ v=3*b^n) := by
  have d : 3 ∣ u*v := e.symm ▸ dvd_mul_right 3 (w^n)
  rcases (by decide : Nat.Prime 3).dvd_mul.mp d with ⟨x,rfl⟩|⟨x,rfl⟩
  · rw [mul_assoc] at e
    obtain ⟨a,b,rfl,rfl⟩ := power_parts (h.of_dvd_left (dvd_mul_left _ _))
      (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 3) e)
    exact ⟨a,b,.inl ⟨rfl,rfl⟩⟩
  rw [mul_left_comm] at e
  obtain ⟨a,b,rfl,rfl⟩ := power_parts (h.of_dvd_right (dvd_mul_left _ _))
    (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 3) e)
  exact ⟨a,b,.inr ⟨rfl,rfl⟩⟩

theorem strip (f : m.gcd g ∣ 4) (a : u ∣ m) (b : v ∣ g)
    (r : ¬2 ∣ u ∨ ¬2 ∣ v) : u.Coprime v := by
  by_contra q
  obtain ⟨p,h,s,t⟩ := Nat.Prime.not_coprime_iff_dvd.mp q
  have z : p ∣ 2^2 := (Nat.dvd_gcd (s.trans a) (t.trans b)).trans f
  have w := (Nat.prime_dvd_prime_iff_eq h Nat.prime_two).mp (h.dvd_of_dvd_pow z)
  subst p
  exact r.elim (fun n ↦ n s) (fun n ↦ n t)

theorem four (h : ¬ 2 ∣ t) (e : (g:ℤ)=chord (t:ℤ) (4*u)) : g%8=4 := by
  have test : ∀ x y : Fin 8, x.val%2=1 → chord (x.val:ZMod 8) (4*y.val)=4 :=
    by decide +kernel
  have v := test ⟨t%8,by omega⟩ ⟨u%8,by omega⟩ (by dsimp;omega)
  simp only [ZMod.natCast_mod] at v
  have k := congrArg (Int.castRingHom (ZMod 8)) e
  simp only [chord,slope,map_pow,map_mul,map_add,map_sub,map_ofNat,
    Int.coe_castRingHom,Int.cast_natCast] at k
  have r := congrArg ZMod.val (k.trans v)
  rw [ZMod.val_natCast] at r
  exact r

def Split (m g w : ℕ) :=
  ∃ a b u v : ℕ, a*b=16 ∧ (a=1 ∨ a=2 ∨ a=4) ∧
    m=a*u ∧ g=b*v ∧ u.Coprime v ∧ u*v=3*w

theorem prepare (h : m.gcd g ∣ 4) (p : ¬2 ∣ t+m) (e : (g:ℤ)=chord (t:ℤ) m)
    (r : m*g=48*w) : Split m g w := by
  by_cases d : 4 ∣ m
  · obtain ⟨u,rfl⟩ := d
    push_cast at e
    have f := four (by omega) e
    obtain ⟨v,rfl⟩ := (show 4 ∣ g from by omega)
    refine ⟨4,4,u,v,by decide,by decide,rfl,rfl,
      strip h (dvd_mul_left _ _) (dvd_mul_left _ _) (Or.inr (by omega)),?_⟩
    linarith only [r]
  by_cases k : 2 ∣ m
  · obtain ⟨u,rfl⟩ := k
    have j : u*g=24*w := by linarith only [r]
    have cop : (8:ℕ).Coprime u :=
      show (2^3:ℕ).Coprime u from (Nat.prime_two.coprime_iff_not_dvd.mpr (by omega)).pow_left 3
    obtain ⟨v,rfl⟩ := cop.dvd_of_dvd_mul_left (show 8 ∣ u*g by
      rw [j];exact dvd_mul_of_dvd_left (by decide) _)
    exact ⟨2,8,u,v,by decide,by decide,rfl,rfl,
      strip h (dvd_mul_left _ _) (dvd_mul_left _ _) (Or.inl (by omega)),by linarith only [j]⟩
  have cop : (16:ℕ).Coprime m :=
    show (2^4:ℕ).Coprime m from (Nat.prime_two.coprime_iff_not_dvd.mpr k).pow_left 4
  obtain ⟨v,rfl⟩ := cop.dvd_of_dvd_mul_left (show 16 ∣ m*g by
    rw [r];exact dvd_mul_of_dvd_left (by decide) _)
  exact ⟨1,16,m,v,by decide,by decide,(one_mul _).symm,rfl,
    strip h (dvd_refl _) (dvd_mul_left _ _) (.inl k),by linarith only [r]⟩

end A366724.Joint
#print axioms A366724.Joint.prepare
#print axioms A366724.Joint.three
