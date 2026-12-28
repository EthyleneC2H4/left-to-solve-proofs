import AtlasDrop
import AtlasKeys
namespace A366724.Atlas

def blocks (u v z : ℕ) := u*(v+u)*(v+2*u)*z

structure Shape (a g u v z W : ℕ) : Prop where
  ap : 1 ≤ a
  gp : 0 < g
  up : 0 < u
  vp : 0 < v
  co : v.Coprime u
  size : 10*v < 43*u
  low : g*(v+2*u) < z
  high : g*(v+u) ≤ (10*a)^17*g^7
  tangent : g ∣ v*(value a).natAbs
  near : (u.gcd z)^2 ∣ (delta a).natAbs
  far : ((v+u)*(v+2*u)).gcd z ∣ (value a).natAbs
  coll : g.gcd z ∣ 224443
  joint : g*blocks u v z ∣ 48*W

variable {a g u v z W : ℕ}
namespace Shape
variable (h : Shape a g u v z W)
include h

theorem zp : 0 < z := lt_of_le_of_lt (Nat.zero_le _) h.low

theorem pairwise :
    u.Coprime (v+u) ∧ u.Coprime (v+2*u) ∧ (v+u).Coprime (v+2*u) := by
  have f : u.Coprime (v+u) := Nat.coprime_add_self_right.mpr h.co.symm
  refine ⟨f,(Nat.coprime_add_mul_right_right _ _ _).mpr h.co.symm,?_⟩
  rw [show v+2*u=v+u+u by omega]
  exact Nat.coprime_self_add_right.mpr f.symm

theorem primitive : v.gcd (u*(v+u)*(v+2*u)) ∣ 2 := by
  have t : (u*(v+u)).Coprime v :=
    Nat.coprime_mul_iff_left.mpr ⟨h.co.symm,Nat.coprime_self_add_left.mpr h.co.symm⟩
  rw [Nat.gcd_comm,t.gcd_mul_left_cancel]
  have l : (v+2*u).gcd v ∣ v := Nat.gcd_dvd_right _ _
  have r : (v+2*u).gcd v ∣ v+2*u := Nat.gcd_dvd_left _ _
  exact (h.co.of_dvd_left l).dvd_of_dvd_mul_right ((Nat.dvd_add_iff_right l).mpr r)

theorem control : g ≤ v*(66*a^3) := by
  obtain ⟨p,q,_,_⟩ := bounds h.ap h.far h.near
  exact (Nat.le_of_dvd (Nat.mul_pos h.vp p) h.tangent).trans (Nat.mul_le_mul_left _ q)

theorem split : g.gcd (blocks u v z) ∣ 2*(value a).natAbs*224443 := by
  let x := u*(v+u)*(v+2*u)
  have a1 : g.gcd x ∣ v.gcd x*(value a).natAbs := by
    have s := (Nat.gcd_dvd_left g x).trans h.tangent
    have q : g.gcd x ∣ (g.gcd x).gcd v*(value a).natAbs := dvd_gcd_mul_of_dvd_mul s
    rw [Nat.gcd_comm (g.gcd x)] at q
    exact q.trans (mul_dvd_mul (Nat.gcd_dvd_gcd_of_dvd_right _ (Nat.gcd_dvd_right _ _)) (dvd_refl _))
  have b : g.gcd (x*z) ∣ g.gcd x*g.gcd z := gcd_mul_dvd_mul_gcd _ _ _
  exact b.trans (mul_dvd_mul (a1.trans (mul_dvd_mul h.primitive (dvd_refl _))) h.coll)

theorem shared : g.gcd (blocks u v z) ≤ 29626476*a^3 := by
  obtain ⟨p,q,_,_⟩ := bounds h.ap h.far h.near
  have t := Nat.le_of_dvd (by positivity) h.split
  linarith only [q,t]

end Shape
end A366724.Atlas
#print axioms A366724.Atlas.Shape.shared
#print axioms A366724.Atlas.Shape.control
