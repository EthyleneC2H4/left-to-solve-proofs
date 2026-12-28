import BayThree
import ArkBinary

namespace A366724.Bay
variable {x m w l v : ℤ} {P : Base}

/-- A congruence argument at 2 using both lines on the plane cubic. -/
theorem odd_cancel {i : ℕ} (n : ¬(2:ℤ) ∣ x) (h : (2:ℤ)^i ∣ x*w) : (2:ℤ)^i ∣ w := by
  have t : (x:ZMod 2) ≠ 0 := by
    intro q
    exact n ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mp q)
  exact (Ark.cop2 x t).symm.pow_left.dvd_of_dvd_mul_left h

theorem low_edge (d : (4:ℤ) ∣ l) (e : (4:ℤ) ∣ w) :
    ¬(8:ℤ) ∣ edge l w ∧ (8:ℤ) ∣ branch w := by
  obtain ⟨u,rfl⟩ := d
  obtain ⟨a,rfl⟩ := e
  have x : (8:ℤ) ∣ edge (4*u) (4*a)-4 := by
    refine ⟨17524406*u^2-71732*u*a+3819888650*u-2914*a^2-40628437*a+210305662146,?_⟩
    unfold edge
    ring
  exact ⟨by omega,⟨12*a^2+412176*a+3539355312,by unfold branch;ring⟩⟩

theorem equal_line (h : den x m*(P.u+214*P.v)=24*line x m*P.v)
    (d : 8 ∣ P.g) : ¬(4:ℤ) ∣ x ∨ 4 ∣ den x m := by
  obtain ⟨r,y⟩ := P.d8.mp d
  have k := P.parity (dvd_trans (by decide : 2 ∣ 8) d)
  rw [y] at h
  have j : den x m*r=3*P.v*line x m := by
    apply mul_left_cancel₀ (by decide : (8:ℤ) ≠ 0)
    linear_combination h
  by_cases a : 4 ∣ x
  · right
    have b : 2 ∣ den x m := by unfold den;omega
    have u : 2 ∣ line x m := odd_cancel (i:=1) (x:=3*P.v) (by omega)
      (by rw [← j,pow_one];exact dvd_mul_of_dvd_left b _)
    unfold line at u
    unfold den
    omega
  exact .inl a

theorem forbid_four (e : plane x m=0) (a : den x m ≠ 0)
    (h : den x m*(P.u+214*P.v)=24*line x m*P.v)
    (d : 8 ∣ P.g) : ¬(4:ℤ) ∣ x := by
  intro s
  have l := (equal_line h d).resolve_left (not_not.mpr s)
  obtain ⟨r,y⟩ := P.d8.mp d
  have k := P.parity (dvd_trans (by decide : 2 ∣ 8) d)
  rw [y] at h
  have j : den x m*r=3*P.v*line x m := by
    apply mul_left_cancel₀ (by decide : (8:ℤ) ≠ 0)
    linear_combination h
  have n : ¬2 ∣ 3*P.v := by omega
  have u : 4 ∣ line x m := odd_cancel (i:=2) n (by rw [← j];exact dvd_mul_of_dvd_left l _)
  have i : 3*P.v*edge (den x m) (line x m)=r*branch (line x m) := by
    apply mul_left_cancel₀ a
    linear_combination 3*P.v*edge_eq e - branch (line x m)*j
  obtain ⟨w,b⟩ := low_edge l u
  exact w (odd_cancel (i:=3) n (by rw [i];exact dvd_mul_of_dvd_right b _))

theorem even_m (e : plane x m=0) (a : 2 ∣ m) (t : 2 ∣ x) : 4 ∣ x := by
  obtain ⟨y,rfl⟩ := t
  obtain ⟨z,rfl⟩ := a
  have j : 2 ∣ (29:ℤ)*y := by
    refine ⟨2*y^3-94*y*z^2-288*z^3+48,?_⟩
    apply mul_left_cancel₀ (show (2:ℤ) ≠ 0 by decide)
    unfold plane at e
    linear_combination -e
  omega

theorem force_eight (e : plane x m=0)
    (h : den x m*(P.u+214*P.v)=24*line x m*P.v)
    (a : ¬(4:ℤ) ∣ x) : 8 ∣ P.g := by
  apply P.d8.mpr
  by_cases z : 2 ∣ x
  · have w : ¬2 ∣ m := fun b ↦ a (even_m e b z)
    obtain ⟨t,u⟩ := (show (2:ℤ) ∣ line x m by unfold line;omega)
    obtain ⟨l,r⟩ := (show (2:ℤ) ∣ den x m by unfold den;omega)
    have l1 : ¬2 ∣ l := by unfold den at r;omega
    rw [u,r] at h
    apply odd_cancel (i:=3) l1
    refine ⟨3*t*P.v,?_⟩
    apply mul_left_cancel₀ (show (2:ℤ) ≠ 0 by decide)
    linear_combination h
  have k : ¬2 ∣ den x m := by unfold den;omega
  apply odd_cancel (i:=3) k
  rw [h]
  exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide) _) _

theorem all_integers (r : Reviewed) {x m : ℤ} (h : plane x m=0) :
    (3:ℤ) ∣ x ↔ (4:ℤ) ∣ x := by
  by_cases a : den x m=0
  · rw [(special h a).2];decide
  obtain ⟨P,t⟩ := transfer h a
  obtain ⟨i,k,_⟩ := classes r P
  have f : 3 ∣ P.g ↔ 8 ∣ P.g := by unfold Kind at k;omega
  exact not_iff_not.mp ((triple t).symm.trans (f.trans ⟨forbid_four h a t,force_eight h t⟩))

end A366724.Bay
#print axioms A366724.Bay.forbid_four
