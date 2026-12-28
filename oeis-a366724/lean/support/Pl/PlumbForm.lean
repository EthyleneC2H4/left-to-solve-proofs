import PlumbCore

/- PlumbLarge -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

open Fork
variable {x y u v g a r t : ℤ}

theorem leading (l : 0 < v) (k : 100*v ≤ r) (p : 0 ≤ t) (b : 2*t ≤ 7*r)
    (s : 20*v < x) (f : head r t x=29*v^2*x-192*v^3) :
    r < x ∧ 2*x^2 < 3*x^2+(t^2-12*r^2)-29*v^2 := by
  have rp : 0 < r := by omega
  have xp : 0 < x := by omega
  have w : 0 < 29*v^2*x-192*v^3 := by
    linarith only [mul_lt_mul_of_pos_left s (show 0 < v^2 by positivity),
      show 0 < v^3 by positivity]
  have z : 16*r^3 ≤ 4*r^2*(t+4*r) := by linarith only [mul_nonneg (sq_nonneg r) p]
  unfold head at f
  constructor
  · by_contra! h
    have a : t^2-12*r^2 ≤ r^2 := by
      linarith only [pow_le_pow_left₀ (by positivity) b 2,sq_nonneg r]
    linarith only [f,z,w,mul_le_mul_of_nonneg_right a xp.le,
      mul_le_mul_of_nonneg_left h (sq_nonneg r),pow_le_pow_left₀ xp.le h 3,
      show 0 < r^3 by positivity]
  apply lt_of_mul_lt_mul_right _ xp.le
  linarith only [z,f,pow_le_pow_left₀ (by positivity) k 3,show 0 < v^3 by positivity]

end
end A366724.Plumb
#print axioms A366724.Plumb.leading
end

/- PlumbSign -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

open Fork
variable {x y u v g a r t : ℤ}

theorem sign {A : ℤ} (p : 0 < v) (l : 100*v < x) (u : 2*x^2 < A) :
    let c := -29*v^2
    let d := 192*v^3
    3*x*(scale c d x)^2+2*c*scale c d x*A+(c*x+3*d)*A^2 < 0 := by
  intro c d
  have xp : 0 < x := by omega
  have ap : 0 < A := lt_of_le_of_lt (by positivity) u
  have m := mul_lt_mul_of_pos_left l (show 0 < v^2 by positivity)
  have k : 0 < scale c d x := by
    unfold scale c d
    linarith only [m,show 0 < v^3 by positivity]
  have q : scale c d x ≤ 58*v^2*x := by
    unfold scale c d
    linarith only [show 0 < v^3 by positivity]
  have e : c*x+3*d ≤ -(v^2*x) := by
    unfold c d
    linarith only [m,show 0 < v^3 by positivity]
  have a := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ k.le q 2) xp.le
  have b := mul_le_mul_of_nonneg_right e (sq_nonneg A)
  have f := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) u.le 2)
    (show 0 ≤ v^2*x by positivity)
  have g := mul_lt_mul_of_pos_left (pow_lt_pow_left₀ l (by positivity) (by decide : (2:ℕ) ≠ 0))
    (show 0 < v^2*x^3 by positivity)
  have t : 2*c*scale c d x*A ≤ 0 := by
    have n : c ≤ 0 := by unfold c;linarith only [sq_nonneg v]
    exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonneg_of_nonpos (by decide) n) k.le) ap.le
  linarith only [a,b,f,g,t,show 0 < v^4*x^3 by positivity]

end
end A366724.Plumb
#print axioms A366724.Plumb.sign
end

/- PlumbBeam -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

open Fork
variable {x y u v g a r t : ℤ}

def A (u v : ℤ) := v^4-12*(M u v)^2
def B (u v : ℤ) := -4*(M u v)^2*(v^2+4*M u v)
def C (v : ℤ) := -29*v^2
def D (v : ℤ) := 192*v^3

theorem linked :
    poly (A u v) (B u v) (C v) (D v) x g=plane u v x g := by
  unfold poly A B C D plane head
  ring

theorem regular (h : Ray u v g) (w : 20*v < x) (f : plane u v x g=0) :
    0 < dx (A u v) (C v) x g ∧ hess (A u v) (B u v) (C v) x g ≠ 0 := by
  obtain ⟨r,t,s⟩ := h.bounds
  have l : 0 ≤ v^2*g := (sq_nonneg _).trans s
  have y := leading h.vp r l t w (by unfold plane at f;linarith only [f])
  have z : 2*x^2 < dx (A u v) (C v) x g := by
    unfold dx A C
    linarith only [y.2]
  refine ⟨(show 0 ≤ 2*x^2 by positivity).trans_lt z,?_⟩
  have e : poly (A u v) (B u v) (C v) (D v) x g=0 := linked.trans f
  have j : g^2*hess (A u v) (B u v) (C v) x g < 0 := by
    rw [formula _ _ _ _ _ _ e]
    exact sign h.vp (r.trans_lt y.1) z
  exact right_ne_zero_of_mul j.ne

end
end A366724.Plumb
#print axioms A366724.Plumb.linked
#print axioms A366724.Plumb.regular
end

/- PlumbImage -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

open Fork
variable {x y u v g a r t : ℤ}

def smallX (A B C x y : ℚ) :=
  let t := -(dy A B x y)/dx A C x y
  3*((cover A B C x y).shift t).N / (4*term A B x y t^2)

theorem mapped {a b c d x y : ℚ} (h : poly a b c d x y=0)
    (p : dx a c x y ≠ 0) (q : hess a b c x y ≠ 0) :
    ∃ s, affine (I:=invI a c) (J:=invJ a b c d) (smallX a b c x y) s := by
  let t := -(dy a b x y)/dx a c x y
  let f := cover a b c x y
  let r := term a b x y t
  have g : (dx a c x y)^2*r=hess a b c x y := by
    unfold r term t hess
    dsimp only
    field_simp
    ring
  have k := right_ne_zero_of_mul (show dx a c x y ^2*r ≠ 0 from g.symm ▸ q)
  have v : (f.shift t).e=r^2 := by
    unfold f r
    rw [value_at,show dx a c x y*t+dy a b x y=0 by
      unfold t;rw [mul_div_cancel₀ _ p,neg_add_cancel],mul_zero,zero_mul,sub_zero]
  have e := (f.shift t).link
  rw [f.shift_I,f.shift_J,v] at e
  rw [← first a b c x y,← second a b c d x y h]
  refine ⟨27*(f.shift t).V/(8*r^3),?_⟩
  change (27*(f.shift t).V/(8*r^3))^2=(3*(f.shift t).N/(4*r^2))^3-
    27*f.I*(3*(f.shift t).N/(4*r^2))-27*f.J
  field_simp
  linear_combination -1728*e

def location (a u v g : ℤ) :=
  smallX (A u v) (B u v) (C v) (Z a u v g) g

theorem coordinate (p : 0 < a) (h : Ray u v g) (k : AP a u v g) :
    ∃ s, affine (I:=invI (A u v) (C v)) (J:=invJ (A u v) (B u v) (C v) (D v))
       (location a u v g) s := by
  have y := Fork.on k h.gp
  obtain ⟨j,l⟩ := regular h (Fork.start p h y) y
  apply mapped
  · have e := linked.trans y
    unfold poly at *
    exact_mod_cast e
  · unfold dx at *
    exact_mod_cast j.ne'
  unfold hess dx dy at *
  dsimp only at l ⊢
  exact_mod_cast l

end
end A366724.Plumb
#print axioms A366724.Plumb.mapped
#print axioms A366724.Plumb.coordinate
end
