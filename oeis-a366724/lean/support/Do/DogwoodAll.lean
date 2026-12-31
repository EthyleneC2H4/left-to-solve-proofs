import DogwoodArch

/- DogwoodTable -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

set_option maxHeartbeats 28000000 in
set_option maxRecDepth 14000 in
theorem done : tab5.all suite=true := by decide +kernel

end
end A366724.Dogwood
#print axioms A366724.Dogwood.done
end

/- DogwoodFinal -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

theorem eliminate (g : 480<d) (a : d%4=2) (y₀ : 9∣d) (r : ¬Seventh d)
    (t : Fifteenth d) : False := by
  obtain ⟨A,i,hA⟩ := pick5 g r
  obtain ⟨B,j,hB⟩ := pick29 g r
  obtain ⟨C,l,hC⟩ := pick659 g r
  obtain ⟨D,k,hD⟩ := pick331553 g r
  have x : 0 < mix A B C D := mul_pos (mul_pos (mul_pos hA.pos hB.pos) hC.pos) hD.pos
  have v : 0<contribution d (extra d) (mix A B C D) := by
    unfold contribution
    exact_mod_cast Int.gcd_pos_of_ne_zero_left _ (Z_bound g).1.ne'
  have p := restriction g (.inl a) r t v (captures a hA hB hC hD)
  have z := full_residue a y₀ hA hB hC hD
  have h := done
  simp only [suite,List.all_eq_true,Bool.and_eq_true] at h
  have e := h A i B j C l D k
  have o := (extra_info d).1
  obtain ⟨u,w,y,f⟩ := witness g (.inl a) r t
  apply page_fails g x (show 1≤extra d by omega) z p (avoid f)
  rcases o with s|s
  · rw [s];exact e.1
  rw [s];exact e.2

def Needed (d : ℤ) := Twin d ∨ (d%4=2 ∧ (3∣d → 9∣d) ∧ Seventh d)

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  rcases Chestnut.physical f i j l e with t|⟨m,v|⟨h,_,w⟩⟩
  · exact .inl t
  · by_cases a₁ : 3∣d ∧ ¬9∣d
    · exact .inl (Tamarack.left_over g i e m a₁.1 a₁.2)
    exact .inr ⟨m,by omega,v⟩
  exact .inr ⟨m,fun _ ↦ h,Classical.byContradiction (fun b ↦ eliminate g m h b w.image)⟩

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (d%4=2 ∧ (3∣d → 9∣d) ∧ ∃ p : ℕ, p.Prime ∧ 5≤p ∧
      (p:ℤ)^7∣Hinge.Q d*Hinge.G d) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|w
  · exact .inl p.two
  exact .inr w

end
end A366724.Dogwood
#print axioms A366724.Dogwood.eliminate
#print axioms A366724.Dogwood.physical
#print axioms A366724.Dogwood.all_ratios
#print axioms A366724.Dogwood.integer_case
end
