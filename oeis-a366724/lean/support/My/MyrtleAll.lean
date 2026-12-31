import MyrtleTable

namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def Necessary (d : ℤ) := Twin d ∨ Fifth d ∨ Exceptional d

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Necessary d := by
  obtain ⟨h,y⟩ := Nettle.general f i j (by decide) (by omega) e
  rw [one_mul] at h
  rw [one_mul,one_mul] at y
  by_cases t : Twin d
  · exact .inl t
  right
  by_cases s : Fifth d
  · exact .inl s
  right
  obtain ⟨_,b,_⟩ := y.resolve_left t
  have r : room d := by unfold allowed at b;unfold room;tauto
  apply exceptional h r
  by_contra w
  obtain ⟨k,m,p,q,o⟩ := reduction h ((int_alternative h i e).resolve_left t)
  apply (control h w r s p q o).not_ge
  by_cases a₀ : 3∣d
  · exact outside h (mass_pos d) (residue d) (no519 f i e l) (no1071 f i e l)
      r (checked d a₀)
  exact global_bound h (mass_pos d) (residue d) a₀ r (certificate d a₀)

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Necessary (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (g : ¬9∣d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^5∣Hinge.Q d*Hinge.G d) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|w|w
  · exact .inl p.two
  · exact .inr w
  exact (g w.1).elim

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.physical
#print axioms A366724.Myrtle.Curve.all_ratios
#print axioms A366724.Myrtle.Curve.integer_case

