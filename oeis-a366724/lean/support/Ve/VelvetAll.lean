import VelvetChecks

/- VelvetBound -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem interval (h : 480<d) (g : 0<m) (e : m∣d-offset) :
    ∃ i : ℕ, d=option m i := by
  have w : (d-481)%m=(offset-481)%m := by
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,sub_sub_sub_cancel_right]
    exact Int.emod_eq_zero_of_dvd e
  have i := Int.ediv_nonneg (show 0≤d-481 by omega) g.le
  refine ⟨((d-481)/m).toNat,?_⟩
  unfold option floorAt
  rw [Int.toNat_of_nonneg i,← w,add_assoc,Int.emod_add_mul_ediv]
  omega

theorem global_bound (h : 480<d) (g : 0<m) (e : m∣d-offset)
    (w : ¬3∣d) (r : room d) (p : checked m=true) :
    (2048*magnitude m d)^3 ≤ d^10 := by
  rw [checked,Bool.and_eq_true,decide_eq_true_eq] at p
  obtain ⟨i,q⟩ := interval h g e
  rcases lt_or_ge i (length m) with z|z
  · have b := tests_sound p.2 _ z
    simpa only [test,← q,w,decide_false,Bool.false_or,r,decide_true,Bool.not_true,
      decide_eq_true_eq] using b
  have a : 0 ≤ option m (length m) := by
    unfold option floorAt
    have := Int.emod_nonneg (offset-481) g.ne'
    linarith [mul_nonneg g.le (show (0:ℤ) ≤ length m by positivity)]
  have y : option m (length m) ≤ d := by
    rw [q]
    unfold option
    exact add_le_add_right (mul_le_mul_of_nonneg_left (by exact_mod_cast z) g.le) _
  have l : magnitude m d ≤ limit m :=
    Int.le_of_dvd (by unfold limit;positivity) (Int.gcd_dvd_right _ _)
  exact le_trans (pow_le_pow_left₀ (by unfold magnitude;positivity)
    (mul_le_mul_of_nonneg_left l (by decide : (0:ℤ)≤2048)) 3)
    (p.1.trans (pow_le_pow_left₀ a y 10))

end
end A366724.Velvet
#print axioms A366724.Velvet.interval
#print axioms A366724.Velvet.global_bound
end

/- VelvetFinal -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def Necessary (d : ℤ) := Twin d ∨ 3∣d ∨ Fifth d

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Necessary d := by
  obtain ⟨h,y⟩ := Nettle.general f i j (by decide) (by omega) e
  rw [one_mul] at h
  rw [one_mul,one_mul] at y
  by_cases t : Twin d
  · exact .inl t
  right
  by_cases w : 3∣d
  · exact .inl w
  right
  by_contra s
  obtain ⟨_,b,_⟩ := y.resolve_left t
  have r : room d := by unfold allowed at b;unfold room;tauto
  obtain ⟨k,m,p,q,o⟩ := reduction h ((int_alternative h i e).resolve_left t)
  exact (control h w s p q o).not_ge
    (global_bound h (mass_pos d) (residue d) w r (certificate d w))

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Necessary (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (g : ¬3∣d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^5∣Hinge.Q d*Hinge.G d) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|w|w
  · exact .inl p.two
  · exact (g w).elim
  exact .inr w

end
end A366724.Velvet
#print axioms A366724.Velvet.physical
#print axioms A366724.Velvet.all_ratios
#print axioms A366724.Velvet.integer_case
end
