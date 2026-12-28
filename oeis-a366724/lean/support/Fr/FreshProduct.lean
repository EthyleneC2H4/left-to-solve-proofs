import SecantBlocks
import Mathlib.Algebra.Squarefree.Basic

namespace A366724.Fresh
open Contact Secant

variable {a m d f k w : ℕ}

theorem divide_more (e : Hit a m d) :
    V m d*Z a m d ∣ 2*common m d*(jval a m d).natAbs := by
  let g := common m d
  let u := U m d
  let v := V m d
  let t := jval a m d
  let z : ℤ := Z a m d
  have a1 : (v:ℤ)*kval a m d=(2*(g:ℤ)*u^2-g*v^2)*t := by
    have l : (g:ℤ)*u=m := by exact_mod_cast (decomp m d).1
    have r : (g:ℤ)*v=d := by exact_mod_cast (decomp m d).2.1
    unfold t
    have h := Solution.reduced e
    change (v:ℤ)*kval a m d=(2*(m:ℤ)*u-d*v)*jval a m d at h
    linear_combination h-2*u*jval a m d*l+v*jval a m d*r
  have c : IsCoprime (v:ℤ) u := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_natCast_natCast]
    exact e.primitive
  obtain ⟨x,y,p⟩ := c.pow_right (n:=2)
  obtain ⟨i,f⟩ := (cover a m d).1
  obtain ⟨j,q⟩ := (cover a m d).2
  have h : (v:ℤ)*z ∣ 2*(g:ℤ)*t := by
    refine ⟨2*g*i*x+y*(j+g*v*i),?_⟩
    change t=z*i at f
    change kval a m d=z*j at q
    linear_combination -2*g*t*p+(2*g*v*x+g*v^2*y)*f+v*y*q-y*a1
  have l := Int.natAbs_dvd_natAbs.mpr h
  simp only [Int.natAbs_mul,Int.natAbs_natCast,show (2:ℤ).natAbs=2 from rfl,z] at l
  exact l

theorem product (e : Hit a m d) :
    common m d*pack m d*Z a m d ∣ 48*total a m d := by
  apply Nat.dvd_of_mul_dvd_mul_left (Solution.vp e)
  have l := mul_dvd_mul (dvd_refl (common m d*pack m d)) (divide_more e)
  rw [show common m d*pack m d*(V m d*Z a m d)=V m d*(common m d*pack m d*Z a m d) by ring,
    show common m d*pack m d*(2*common m d*(jval a m d).natAbs)=
      2*(common m d^2*pack m d*(jval a m d).natAbs) by ring,
    ← Solution.split e,relate,show 2*(V m d*(24*total a m d))=V m d*(48*total a m d) by ring] at l
  exact l

theorem force (e : Hit a m d) (t : f ∣ pack m d) (fp : 0 < f)
    (z : total a m d ∣ w*k) (s : Squarefree k) (u : f.Coprime k) :
    common m d*f ∣ 24*w*V m d ∧ f ∣ 48*w := by
  have q : common m d^2*f ∣ 24*w*V m d*k := by
    have p := Solution.split e
    rw [relate] at p
    exact ((mul_dvd_mul (dvd_refl _) t).trans ((dvd_mul_right _ _).trans (dvd_of_eq p.symm))).trans
      ((mul_dvd_mul (dvd_refl _) (mul_dvd_mul (dvd_refl _) z)).trans (dvd_of_eq (by ring)))
  have r : f ∣ 24*w*V m d := u.dvd_of_dvd_mul_right ((dvd_mul_left _ _).trans q)
  constructor
  · obtain ⟨n,v⟩ := r
    rw [v,mul_assoc, mul_comm (_^2)] at q
    have y := s.dvd_of_squarefree_of_mul_dvd_mul_left
      (show common m d*common m d ∣ n*k by rw [← sq];exact Nat.dvd_of_mul_dvd_mul_left fp q)
    rw [v,mul_comm (common m d)]
    exact mul_dvd_mul (dvd_refl _) y
  have l := t.trans (dvd_gcd_mul_of_dvd_mul (show pack m d ∣ V m d*(24*w*k) by
    have a := Solution.split e
    rw [relate] at a
    exact ((dvd_mul_left _ _).trans ((dvd_mul_right _ _).trans (dvd_of_eq a.symm))).trans
      (mul_dvd_mul (dvd_refl _) ((mul_dvd_mul (dvd_refl 24) z).trans (dvd_of_eq (by ring))))))
  exact u.dvd_of_dvd_mul_right (l.trans ((mul_dvd_mul (Solution.packed_coprime e)
    (dvd_refl _)).trans (dvd_of_eq (by ring))))

end A366724.Fresh
#print axioms A366724.Fresh.product
#print axioms A366724.Fresh.force
