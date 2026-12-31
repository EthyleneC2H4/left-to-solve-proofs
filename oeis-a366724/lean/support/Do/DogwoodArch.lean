import DogwoodCore

/- DogwoodSign -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}
variable {a b f h l c t : ℚ}

theorem pit (g : 480<d) : rhs (d:ℚ) ((d:ℚ)^2)<0 := by
  have x : rhs d (d^2)<0 := by
    obtain ⟨s,h,rfl⟩ := exists_nonneg_add_of_le g.le
    unfold rhs Hinge.a Hinge.b
    apply neg_pos.mp
    ring_nf
    positivity
  unfold rhs Hinge.a Hinge.b at x ⊢
  exact_mod_cast x

theorem right_dup (g : 480<d) (h : R≠0) : (d:ℚ)^2 < coord (R+R) := by
  obtain ⟨x,y,t,rfl⟩ := real_affine g h
  have j := real_twice g t
  let v := (d:ℚ)^2
  let X := coord (real_pt g t+real_pt g t)
  have w : 4*rhs (d:ℚ) x*(x-v)^2*(X-v)=
      ((3*x^2+Hinge.a (d:ℚ))*(x-v)-2*rhs (d:ℚ) x)^2-4*rhs (d:ℚ) x*rhs (d:ℚ) v := by
    unfold X
    unfold Yarrow.dup rhs at j
    unfold rhs
    linear_combination (x-v)^2*j
  have y₀ : 0<rhs (d:ℚ) x := t ▸ sq_pos_of_ne_zero (y_ne g t)
  have n : rhs (d:ℚ) v < 0 := pit g
  have c : 0<4*rhs (d:ℚ) x*(x-v)^2*(X-v) := by
    rw [w]
    exact sub_pos.mpr ((mul_neg_of_pos_of_neg (by positivity) n).trans_le (sq_nonneg _))
  exact sub_pos.mp (pos_of_mul_pos_right c (by positivity))

theorem chord_sign (p : b^2=rhs (d:ℚ) a) (q : l^2=rhs (d:ℚ) c) (e : a≠c) (t : ℚ) :
    (a-t)*(c-t)*(step a b c l-t)*(a-c)^2=
      (b*(c-t)-l*(a-t))^2-rhs (d:ℚ) t*(a-c)^2 := by
  unfold step
  rw [mul_assoc _ _ ((a-c)^2),sub_mul _ t ((a-c)^2),sub_mul _ c ((a-c)^2),sub_mul _ a ((a-c)^2),div_pow,
    div_mul_cancel₀ _ (pow_ne_zero _ (sub_ne_zero.mpr e))]
  unfold rhs at p q ⊢
  linear_combination (c-t)*(a-c)*p-(a-t)*(a-c)*q

theorem right_sum (g : 480<d) (m : R≠0) (n : S≠0) (e : coord R≠coord S)
    (v : (d:ℚ)^2 < coord R) (w : (d:ℚ)^2 < coord S) : (d:ℚ)^2 < coord (R+S) := by
  obtain ⟨x,y,k,rfl⟩ := real_affine g m
  obtain ⟨z,t,p,rfl⟩ := real_affine g n
  rw [real_addition g k p e]
  change (d:ℚ)^2 < x at v
  change (d:ℚ)^2 < z at w
  have h : x≠z := e
  have b := chord_sign k p h ((d:ℚ)^2)
  have f := sub_pos.mpr ((mul_neg_of_neg_of_pos (pit g)
    (sq_pos_of_ne_zero (sub_ne_zero.mpr h))).trans_le (sq_nonneg (y*(z-(d:ℚ)^2)-t*(x-(d:ℚ)^2))))
  rw [← b] at f
  exact sub_pos.mp (pos_of_mul_pos_right (pos_of_mul_pos_left f (sq_nonneg _))
    (mul_pos (sub_pos.mpr v) (sub_pos.mpr w)).le)

end
end A366724.Dogwood
#print axioms A366724.Dogwood.pit
#print axioms A366724.Dogwood.right_dup
#print axioms A366724.Dogwood.chord_sign
#print axioms A366724.Dogwood.right_sum
end

/- DogwoodRight -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

theorem shift_right (g : 480<d) (h : room d) (n : R≠0)
    (u : (d:ℚ)^2 < coord R) : (d:ℚ)^2 < coord ((3:ℤ) • R) := by
  rw [show (3:ℤ) • R=R+R+R by abel]
  exact right_sum g (fun e ↦ n (real_no_two g e)) n (Myrtle.Curve.different g h n) (right_dup g n) u

theorem fifth_right (g : 480<d) (h : room d) (n : R≠0) (f : (5:ℤ) • R≠0)
    (u : (d:ℚ)^2 < coord R) : (d:ℚ)^2 < coord ((5:ℤ) • R) := by
  rw [show (5:ℤ) • R=(3:ℤ) • R+(R+R) by abel]
  exact right_sum g (third_ne g h n) (fun e ↦ n (real_no_two g e)) (Dogwood.different g h n f)
    (shift_right g h n u) (right_dup g n)

theorem small (g : 480<d) (n : R≠0) (e : coord R=(x:ℚ))
    (h : ¬(d:ℚ)^2 < coord R) : 2*|x| ≤ 3*d^2 := by
  obtain ⟨P,_,u,v⟩ := recover g n
  have t := Clover.lower g P
  unfold Base.mass at t
  rw [u,v,e,Rat.num_intCast,Rat.den_intCast,Nat.cast_one] at t
  rw [e] at h
  have a : x≤d^2 := by exact_mod_cast le_of_not_gt h
  rcases le_total 0 x with v|v
  · rw [abs_of_nonneg v];linarith only [a,sq_nonneg d]
  rw [abs_of_nonpos v];linarith only [t]

theorem bounded_witness (g : 480<d) (h : room d) (m : ¬Seventh d) (c : Fifteenth d) :
    ∃ x y z : ℤ, Witness d x y z ∧ 2*|x| ≤ 3*d^2 ∧ 2*|y| ≤ 3*d^2 := by
  obtain ⟨S,s,t,k,_⟩ := c
  obtain ⟨x,u⟩ := s.three.integer
  obtain ⟨y,v⟩ := s.five.integer
  obtain ⟨z,e⟩ := k.integer
  have f : 9*z=261-8*d^2 := by
    have a := e.symm.trans t
    rw [tx,eq_div_iff (by norm_num),mul_comm] at a
    exact_mod_cast a
  have y₀ : coord ((3:ℤ) • ((5:ℤ) • S))=(z:ℚ) := by rw [← mul_zsmul];exact e
  have x₀ : coord ((5:ℤ) • ((3:ℤ) • S))=(z:ℚ) := by rw [← mul_zsmul];exact e
  obtain ⟨b,l,r⟩ := three_integral g h s.five.nz v y₀
  have n : (5:ℤ) • ((3:ℤ) • S)≠0 := by rw [← mul_zsmul];exact k.nz
  obtain ⟨i,j,w⟩ := five_integral g h s.three.nz u n x₀
  have z₀ : (z:ℚ)≤(d:ℚ)^2 := by
    exact_mod_cast (show z≤d^2 by linarith only [f,pow_le_pow_left₀ (by decide) g.le 2])
  refine ⟨x,y,z,⟨f,b,i,pos_rhs g s.five.nz v,pos_rhs g s.three.nz u,l,j,r,w,?_⟩,
    small g s.three.nz u (fun q ↦ z₀.not_gt (x₀ ▸ fifth_right g h s.three.nz n q)),
    small g s.five.nz v (fun q ↦ z₀.not_gt (y₀ ▸ shift_right g h s.five.nz q))⟩
  intro p q
  have : Fact p.Prime := ⟨q⟩
  exact separate g t m s u v i b

end
end A366724.Dogwood
#print axioms A366724.Dogwood.shift_right
#print axioms A366724.Dogwood.fifth_right
#print axioms A366724.Dogwood.small
#print axioms A366724.Dogwood.bounded_witness
end

/- DogwoodMain -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}
variable {a b : ℤ}

def main_part (a x : ℤ) :=
  a^6 + 50*a^5*x^2 - 125*a^4*x^4 + 300*a^3*x^6 - 105*a^2*x^8 - 62*a*x^10 + 5*x^12

def perturb (a b x : ℤ) :=
  380*x^9*b-240*x^7*a*b-240*x^6*b^2-696*x^5*a^2*b+1920*x^4*a*b^2+80*x^3*a^3*b-
  1600*x^3*b^3-240*x^2*a^2*b^2-100*x*a^4*b+640*x*a*b^3+32*a^3*b^2-256*b^4

set_option maxHeartbeats 1800000 in
theorem group5 (x d : ℤ) :
    -E d x=main_part (-Hinge.a d) x+perturb (-Hinge.a d) (Hinge.b d) x := by
  unfold E K B V deriv rhs main_part perturb
  ring

theorem main_lb (e : 5*x^2≤6*a) : a^6 ≤ main_part a x := by
  let y := 6*a-5*x^2
  have n : 0≤y := sub_nonneg.mpr e
  have w : 6^6*(main_part a x-a^6)=
      645720*x^12+1704588*x^10*y+535920*x^8*y^2+
        49800*x^6*y^3+3000*x^4*y^4+300*x^2*y^5 := by
    unfold main_part y;ring
  apply sub_nonneg.mp
  apply nonneg_of_mul_nonneg_right _ (show (0:ℤ)<6^6 by decide)
  rw [w]
  positivity

theorem monomial (c : 2*|x| ≤ 3*d^2) (e : 0≤a) (f : a≤2*d^4)
    (m : 0≤b) (n : 1000*b≤d^6) (i j k : ℕ) :
    |(2*x)^i*a^j*(1000*b)^k| ≤ (3*d^2)^i*(2*d^4)^j*(d^6)^k := by
  rw [abs_mul,abs_mul,abs_pow,abs_pow,abs_pow,abs_mul,abs_of_pos (by decide : (0:ℤ)<2),
    abs_of_nonneg e,abs_of_nonneg (show 0≤1000*b by positivity)]
  exact mul_le_mul (mul_le_mul (pow_le_pow_left₀ (by positivity) c i)
    (pow_le_pow_left₀ e f j) (by positivity) (by positivity))
    (pow_le_pow_left₀ (by positivity) n k) (by positivity) (by positivity)

set_option maxHeartbeats 1300000 in
theorem perturb_lb (c : 2*|x| ≤ 3*d^2) (e : 0≤a) (f : a≤2*d^4)
    (m : 0≤b) (n : 1000*b≤d^6) : -49*d^24 ≤ perturb a b x := by
  have g := monomial c e f m n
  unfold perturb
  linarith only [
    (abs_le.mp (g 9 0 1)).1,
    (abs_le.mp (g 7 1 1)).2,
    (abs_le.mp (g 6 0 2)).2,
    (abs_le.mp (g 5 2 1)).2,
    (abs_le.mp (g 4 1 2)).1,
    (abs_le.mp (g 3 3 1)).1,
    (abs_le.mp (g 3 0 3)).2,
    (abs_le.mp (g 2 2 2)).2,
    (abs_le.mp (g 1 4 1)).2,
    (abs_le.mp (g 1 1 3)).1,
    (abs_le.mp (g 0 3 2)).1,
    (abs_le.mp (g 0 0 4)).2,
    show 0≤d^24 by positivity]

end
end A366724.Dogwood
#print axioms A366724.Dogwood.group5
#print axioms A366724.Dogwood.main_lb
#print axioms A366724.Dogwood.monomial
#print axioms A366724.Dogwood.perturb_lb
end

/- DogwoodBounds -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

theorem input_bounds (g : 480<d) (w : 2*|x| ≤ 3*d^2) :
    5*x^2≤6*(-Hinge.a d) ∧ 3*d^8≤(-Hinge.a d)^2 ∧ 60*d^24≤(-Hinge.a d)^6 := by
  have l : 199*d^4≤100*(-Hinge.a d) := by linarith only [(Clover.coeff g).2.1]
  have v := pow_le_pow_left₀ (by positivity) w 2
  rw [mul_pow,sq_abs] at v
  refine ⟨by linarith only [l,v,show 0≤d^4 by positivity],?_,?_⟩
  · linarith only [pow_le_pow_left₀ (by positivity) l 2,show 0≤d^8 by positivity]
  linarith only [pow_le_pow_left₀ (by positivity) l 6,show 0≤d^24 by positivity]

theorem B_bound (g : 480<d) (w : 2*|x| ≤ 3*d^2) :
    2*d^8≤B d x := by
  obtain ⟨_,_,f,g₀⟩ := Clover.coeff g
  obtain ⟨a,b,_⟩ := input_bounds g w
  have e := mul_le_mul g₀ w (by positivity) (by positivity)
  have v := (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (le_abs_self x)
    (show (0:ℤ)≤2 by decide)) (show 0≤1000*Hinge.b d by positivity)).trans e
  unfold B V deriv rhs
  linarith only [v,b,mul_le_mul_of_nonneg_right a (sq_nonneg x),
    show 0≤d^8 by positivity,show 0≤x^4 by positivity]

theorem E_bound (g : 480<d) (w : 2*|x| ≤ 3*d^2) :
    8*d^24≤ -E d x := by
  obtain ⟨p,q,b₀,v⟩ := Clover.coeff g
  obtain ⟨a,_,s⟩ := input_bounds g w
  have c : 0≤ -Hinge.a d := by linarith only [q,show 0≤d^4 by positivity]
  have r := perturb_lb w c (show -Hinge.a d≤2*d^4 by linarith only [p]) b₀ v
  rw [group5]
  linarith only [main_lb a,r,s,show 0≤d^24 by positivity]

theorem Z_bound (g : 480<d) :
    0<Clover.form d ∧ 0<Z d ∧ Z d ≤ 1024*d^12 := by
  obtain ⟨r,s,rfl⟩ := exists_nonneg_add_of_le g.le
  unfold Z total Clover.form Hinge.Q Hinge.G
  refine ⟨?_,?_,?_⟩
  · ring_nf;positivity
  · ring_nf;positivity
  apply sub_nonneg.mp
  ring_nf
  positivity

end
end A366724.Dogwood
#print axioms A366724.Dogwood.input_bounds
#print axioms A366724.Dogwood.B_bound
#print axioms A366724.Dogwood.E_bound
#print axioms A366724.Dogwood.Z_bound
end

/- DogwoodRestriction -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

theorem restriction {M : ℤ} (g : 480<d) (h : room d)
    (m : ¬Seventh d) (c : Fifteenth d) (s : 0<M) (w : Captures d M) :
    d^2≤16384*M := by
  obtain ⟨x,y,z,t,b,e⟩ := bounded_witness g h m c
  obtain ⟨_,zp,zb⟩ := Z_bound g
  have l : 0<d := by omega
  have r := prod_rule g t w
  have u : -E d x*B d y^3 ∣ Z d^3*(64*d^2*M)^3 := by rwa [neg_mul,neg_dvd]
  have v := Int.le_of_dvd (by positivity) u
  have a := mul_le_mul (E_bound g b) (pow_le_pow_left₀ (by positivity) (B_bound g e) 3)
    (by positivity) ((show 0≤8*d^24 by positivity).trans (E_bound g b))
  have n := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ zp.le zb 3)
    (show 0≤(64*d^2*M)^3 by positivity)
  have k := a.trans (v.trans n)
  apply (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by decide : 3≠0)).mp
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<64*d^42 by positivity)
  linarith only [k]

end
end A366724.Dogwood
#print axioms A366724.Dogwood.restriction
end

/- DogwoodOptions -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}

theorem options (r : ram p d) (q : p.Prime) (h : 5≤p) (t : (p:ℤ)∣Clover.form d) :
    (p=29 ∧ 29∣d) ∨ (p=5 ∧ 5∣d-4) ∨ (p=659 ∧ 659∣d-412) ∨
    (p=331553 ∧ 331553∣d-219727) ∨ (p=224443 ∧ 224443∣d) := by
  rcases r with e | ⟨b,z⟩
  · have w : Prime (p:ℤ) := Int.prime_iff_natAbs_prime.mpr (by rwa [Int.natAbs_natCast])
    have v : ¬(p:ℤ)∣6 := by
      intro g
      rcases w.dvd_mul.mp (show (p:ℤ)∣2*3 from g) with a|a <;>
        have y := Int.le_of_dvd (by decide) a <;> omega
    have i := (w.dvd_mul.mp e).resolve_left v
    have c : p ∣ 3^3*(29^2*224443) := by
      have j := hit_constant i t
      have l : p ∣ 22707*224443 := by exact_mod_cast j
      exact l
    rw [q.dvd_mul,q.dvd_mul] at c
    rcases c with b|b|b
    · have y := (Nat.prime_dvd_prime_iff_eq q (by decide)).mp (q.dvd_of_dvd_pow b)
      omega
    · obtain rfl := (Nat.prime_dvd_prime_iff_eq q (by decide : Nat.Prime 29)).mp (q.dvd_of_dvd_pow b)
      exact .inl ⟨rfl,i⟩
    obtain rfl := (Nat.prime_dvd_prime_iff_eq q (by norm_num)).mp b
    exact .inr (.inr (.inr (.inr ⟨rfl,i⟩)))
  rcases bad_prime q h b with rfl | rfl | rfl
  · exact .inr (.inl ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩)
  · exact .inr (.inr (.inl ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩))
  exact .inr (.inr (.inr (.inl ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩)))

def Covers (d : ℤ) (p a : ℕ) := ∀ n : ℕ, ram p d → (p:ℤ)^n ∣ Clover.form d → n≤2*a

theorem prepare (g : 480<d) (s : ¬Seventh d) (q : p.Prime) (h : 5≤p) :
    ∃ a : ℕ, a≤3 ∧ Covers d p a ∧
    (a=0 ∨ (ram p d ∧ (p:ℤ)∣Clover.form d ∧
      ((p:ℤ)^a∣Hinge.Q d ∨ (p:ℤ)^a∣Hinge.G d))) := by
  by_cases r : ram p d
  case neg => exact ⟨0,by decide,fun _ k _ ↦ (r k).elim,.inl rfl⟩
  have : Fact p.Prime := ⟨q⟩
  have nz : Hinge.Q d * Hinge.G d ≠ 0 := (Z_bound g).1.ne'
  obtain ⟨m,y⟩ := mul_ne_zero_iff.mp nz
  have u := eval p m
  have v := eval p y
  generalize (Hinge.Q d).natAbs.factorization p=i at u
  generalize (Hinge.G d).natAbs.factorization p=j at v
  have t := u.mul v
  have b : i+j≤6 := by
    by_contra! a
    exact s ⟨p,q,h,t.weaken (by omega)⟩
  let a := min 3 (max i j)
  refine ⟨a,min_le_left _ _,?_,?_⟩
  · intro n _ z
    have k := t.le z
    unfold a
    omega
  by_cases l : a=0
  · exact .inl l
  refine .inr ⟨r,?_,?_⟩
  · simpa only [Clover.form,pow_one] using t.weaken (show 1 ≤ i+j by unfold a at l;omega)
  rcases le_total i j with x|x
  · exact .inr (v.weaken (by unfold a;omega))
  exact .inl (u.weaken (by unfold a;omega))

end
end A366724.Dogwood
#print axioms A366724.Dogwood.options
#print axioms A366724.Dogwood.prepare
end

/- DogwoodPart -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}

structure Part (d : ℤ) (p : ℕ) (s : Row) : Prop where
  pos : 0<s.1
  power : s.1 ∣ (p:ℤ)^3
  maximal : ∀ n : ℕ, ram p d → (p:ℤ)^n∣Clover.form d → (p:ℤ)^n∣s.1^2
  diff : s.1∣d-s.2

theorem assign {T : List Row} (h : p.Prime) (l : a≤3) (t : Covers d p a)
    (z : (p:ℤ)^a∣d-x) (e : ∀ i : Fin 4, row p x i.val ∈ T) :
    ∃ s∈T, Part d p s := by
  have : 0 < (p:ℤ) := by exact_mod_cast h.pos
  refine ⟨row p x a,e ⟨a,by omega⟩,?_,pow_dvd_pow _ l,?_,?_⟩
  · change 0<(p:ℤ)^a;positivity
  · intro n r k
    change (p:ℤ)^n ∣ ((p:ℤ)^a)^2
    rw [← pow_mul,mul_comm a]
    exact pow_dvd_pow _ (t n r k)
  change (p:ℤ)^a∣d-x%(p:ℤ)^a
  rw [Int.emod_def,sub_sub_eq_add_sub,add_sub_right_comm]
  exact dvd_add z (dvd_mul_right _ _)

theorem pick5 (g : 480<d) (s : ¬Seventh d) : ∃ i∈tab5, Part d 5 i := by
  have h : Nat.Prime 5 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=19) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 5∣d-4 := by
    rcases options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=5) (x:=19) (r:=4) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=5) (x:=69) (r:=4) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact assign h l t (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

theorem pick29 (g : 480<d) (s : ¬Seventh d) : ∃ i∈tab29, Part d 29 i := by
  have h : Nat.Prime 29 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=1682) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 29∣d := by
    rcases options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=29) (x:=1682) (r:=0) (d:=d) (by simpa only [Nat.cast_ofNat,sub_zero] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  exact (noG29 v (Nat.pos_of_ne_zero b) c).elim

theorem pick659 (g : 480<d) (s : ¬Seventh d) : ∃ i∈tab659, Part d 659 i := by
  have h : Nat.Prime 659 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=273024112) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 659∣d-412 := by
    rcases options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=659) (x:=273024112) (r:=412) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=659) (x:=136796950) (r:=412) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact assign h l t (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

theorem pick331553 (g : 480<d) (s : ¬Seventh d) : ∃ i∈tab331553, Part d 331553 i := by
  have h : Nat.Prime 331553 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=25284510696197000) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 331553∣d-219727 := by
    rcases options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=331553) (x:=25284510696197000) (r:=219727) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=331553) (x:=32362464253707994) (r:=219727) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact assign h l t (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

end
end A366724.Dogwood
#print axioms A366724.Dogwood.assign
#print axioms A366724.Dogwood.pick5
#print axioms A366724.Dogwood.pick29
#print axioms A366724.Dogwood.pick659
#print axioms A366724.Dogwood.pick331553
end

/- DogwoodCapture -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}

theorem odd_product (x : d%4=2) : ¬2∣Clover.form d := by
  have h : (d:ZMod 2)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr
    (show 2∣d by omega)
  intro k
  have t := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr k
  unfold Clover.form Hinge.Q Hinge.G at t
  push_cast at t
  rw [h] at t
  exact absurd t (by decide)

theorem three_small : ¬81∣Clover.form d := by
  intro k
  have t := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 81).mpr k
  unfold Clover.form Hinge.Q Hinge.G at t
  push_cast at t
  exact (three_table d).1 t

def contribution (d v m : ℤ) : ℤ := Int.gcd (Clover.form d) (27*v*m^2)
def extra (d : ℤ) : ℤ := if 224443∣d then 224443 else 1

theorem extra_info (d : ℤ) : (extra d=1 ∨ extra d=224443) ∧ extra d∣d := by
  unfold extra
  split_ifs with h
  · exact ⟨.inr rfl,h⟩
  exact ⟨.inl rfl,one_dvd _⟩

theorem captures (s : d%4=2) (f : Part d 5 A) (b₀ : Part d 29 B)
    (h : Part d 659 C) (e : Part d 331553 D) :
    Captures d (contribution d (extra d) (mix A B C D)) := by
  intro p n q r k
  apply Int.dvd_coe_gcd k
  by_cases c : n=0
  · rw [c,pow_zero];exact one_dvd _
  have t := (dvd_pow_self (p:ℤ) c).trans k
  by_cases j : p=2
  · subst p;exact (odd_product s t).elim
  by_cases l : p=3
  · subst p
    have w : n≤3 := by
      by_contra! y
      exact three_small ((pow_dvd_pow (3:ℤ) (show 4≤n by omega)).trans k)
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (pow_dvd_pow 3 w) _) _
  have m : 5≤p := by
    by_contra! a
    interval_cases p <;> first | omega | revert q;decide
  unfold mix
  rw [mul_pow,mul_pow,mul_pow]
  rcases options r q m t with ⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,y₀⟩
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left
      (dvd_mul_of_dvd_right (b₀.maximal n r k) _) _) _) _
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left
      (dvd_mul_of_dvd_left (f.maximal n r k) _) _) _) _
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left
      (dvd_mul_of_dvd_right (h.maximal n r k) _) _) _
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right (e.maximal n r k) _) _
  have v : n≤1 := by
    by_contra! y
    exact not224443 y₀ ((pow_dvd_pow _ y).trans k)
  rw [extra,if_pos y₀]
  exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (pow_dvd_pow 224443 v) _) _

end
end A366724.Dogwood
#print axioms A366724.Dogwood.odd_product
#print axioms A366724.Dogwood.three_small
#print axioms A366724.Dogwood.extra_info
#print axioms A366724.Dogwood.captures
end

/- DogwoodCRT -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}

def center (A B C D : Row) :=
  128468811492057684147596841909809117250 +
  2055500983872922946361549470556945876*A.2 +
  177577619952447769403574756425580588000*B.2 +
  36767553250325864753278412928889416000*C.2 +
  186455594100296608712320612739161225500*D.2

theorem align {a l c f j : ℤ} (t : Part d p A)
    (r : (p:ℤ)^3∣j) (i : (p:ℤ)^3∣a-1) (h : (p:ℤ)^3∣l)
    (g : (p:ℤ)^3∣c) (q : (p:ℤ)^3∣f) :
    A.1∣d-(j+a*A.2+l*u+c*v+f*w) := by
  rw [show d-(j+a*A.2+l*u+c*v+f*w)=d-A.2-j-(a-1)*A.2-l*u-c*v-f*w by ring]
  exact dvd_sub (dvd_sub (dvd_sub (dvd_sub (dvd_sub t.diff (t.power.trans r))
    (dvd_mul_of_dvd_left (t.power.trans i) _)) (dvd_mul_of_dvd_left (t.power.trans h) _))
    (dvd_mul_of_dvd_left (t.power.trans g) _)) (dvd_mul_of_dvd_left (t.power.trans q) _)

theorem converge (hA : Part d 5 A) (hB : Part d 29 B)
    (hC : Part d 659 C) (hD : Part d 331553 D)
    (a : A.1∣z) (b : B.1∣z) (c : C.1∣z) (e : D.1∣z) : mix A B C D∣z := by
  have ab := combine hA.power hB.power (by decide +kernel) a b
  have f := mul_dvd_mul hA.power hB.power
  have abc := combine f hC.power (by decide +kernel) ab c
  exact combine (mul_dvd_mul f hC.power) hD.power (by decide +kernel) abc e

theorem residue (hA : Part d 5 A) (hB : Part d 29 B)
    (hC : Part d 659 C) (hD : Part d 331553 D) :
    mix A B C D∣d-center A B C D := by
  apply converge hA hB hC hD
  · rw [show center A B C D=128468811492057684147596841909809117250+2055500983872922946361549470556945876*A.2+177577619952447769403574756425580588000*B.2+36767553250325864753278412928889416000*C.2+186455594100296608712320612739161225500*D.2 by unfold center;ring]
    apply align hA <;> decide +kernel
  · rw [show center A B C D=128468811492057684147596841909809117250+177577619952447769403574756425580588000*B.2+2055500983872922946361549470556945876*A.2+36767553250325864753278412928889416000*C.2+186455594100296608712320612739161225500*D.2 by unfold center;ring]
    apply align hB <;> decide +kernel
  · rw [show center A B C D=128468811492057684147596841909809117250+36767553250325864753278412928889416000*C.2+2055500983872922946361549470556945876*A.2+177577619952447769403574756425580588000*B.2+186455594100296608712320612739161225500*D.2 by unfold center;ring]
    apply align hC <;> decide +kernel
  · rw [show center A B C D=128468811492057684147596841909809117250+186455594100296608712320612739161225500*D.2+2055500983872922946361549470556945876*A.2+177577619952447769403574756425580588000*B.2+36767553250325864753278412928889416000*C.2 by unfold center;ring]
    apply align hD <;> decide +kernel

theorem shift_center {a l c f j : ℤ} (h : b∣d-j) (r : b∣a) (s : b∣l) (t : b∣c) (e : b∣f) :
    b∣d-(j+a*A.2+l*B.2+c*C.2+f*D.2) := by
  rw [show d-(j+a*A.2+l*B.2+c*C.2+f*D.2)=d-j-a*A.2-l*B.2-c*C.2-f*D.2 by ring]
  exact dvd_sub (dvd_sub (dvd_sub (dvd_sub h (dvd_mul_of_dvd_left r _))
    (dvd_mul_of_dvd_left s _)) (dvd_mul_of_dvd_left t _)) (dvd_mul_of_dvd_left e _)

theorem full_residue (a : d%4=2) (c : 9∣d) (hA : Part d 5 A) (hB : Part d 29 B)
    (hC : Part d 659 C) (hD : Part d 331553 D) :
    36*extra d*mix A B C D ∣ d-center A B C D := by
  have eq : 36∣d-center A B C D := by
    unfold center
    apply shift_center (A:=A) (B:=B) (C:=C) (D:=D)
    · omega
    all_goals decide +kernel
  have ex : extra d∣d-center A B C D := by
    unfold extra
    split_ifs with q
    · unfold center
      apply shift_center (A:=A) (B:=B) (C:=C) (D:=D)
      · exact dvd_sub q (by decide)
      all_goals decide +kernel
    exact one_dvd _
  have z : extra d∣224443 := by unfold extra;split <;> simp
  have y := combine (dvd_refl (36:ℤ)) z (by decide) eq ex
  exact combine (mul_dvd_mul (dvd_refl (36:ℤ)) z)
    (mul_dvd_mul (mul_dvd_mul (mul_dvd_mul hA.power hB.power) hC.power) hD.power)
    (by decide +kernel) y (residue hA hB hC hD)

end
end A366724.Dogwood
#print axioms A366724.Dogwood.align
#print axioms A366724.Dogwood.converge
#print axioms A366724.Dogwood.residue
#print axioms A366724.Dogwood.shift_center
#print axioms A366724.Dogwood.full_residue
end

/- DogwoodScreen -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ}
open Myrtle.Curve (word word_eq word_lt)

def screen (d x : ℤ) := (9*x-261+8*d^2)*B d x^2+9*N3 d x

abbrev FilterRow := ℕ × List ℕ

def rows : List FilterRow := [
    (5,[3]),
    (7,[1,4]),
    (11,[5,8]),
    (13,[6]),
    (17,[1,2,5,10,12,13]),
    (19,[6,10]),
    (23,[1,4,6,8,10,12,15,16,19,21,22]),
    (29,[1,4,10,12,18,20,21]),
    (31,[9,15]),
    (37,[7,9,12,13,29,35]),
    (41,[2,5,7,9,16,27]),
    (43,[2,4,20,26]),
    (47,[7,12,17,20,25,34,39]),
    (53,[20,38]),
    (61,[1]),
    (71,[27]),
    (79,[32])]

def pass (c : FilterRow) :=
  decide (0<c.1) && c.2.all fun a ↦ (List.range c.1).all fun k ↦
    !decide ((c.1:ℤ) ∣ screen a k)

def struck (d : ℤ) := rows.any fun c ↦ c.2.contains (word c.1 d)

set_option maxHeartbeats 2600000 in
set_option maxRecDepth 1800 in
theorem pass_all : rows.all pass=true := by decide +kernel

theorem cast_screen (a : 0 < p) (d y : ℤ) :
    (↑(screen (word p d) (word p y)):ZMod p)=(screen d y:ZMod p) := by
  rw [word_eq p a,word_eq p a]
  unfold screen N3 K B V deriv rhs Hinge.a Hinge.b
  push_cast
  rfl

theorem avoid (h : Witness d x y z) : struck d=false := by
  by_contra! v
  have e : screen d y=0 := by
    unfold screen
    rw [h.three]
    linear_combination (B d y)^2*h.fixed
  obtain ⟨c,t,k⟩ := List.any_eq_true.mp (Bool.eq_true_of_not_eq_false v)
  have f := List.all_eq_true.mp pass_all c t
  rw [pass,Bool.and_eq_true,decide_eq_true_eq] at f
  have q := List.all_eq_true.mp f.2 _ (List.contains_iff_mem.mp k)
  have g := List.all_eq_true.mp q _ (List.mem_range.mpr (word_lt c.1 f.1 y))
  rw [Bool.not_eq_true',decide_eq_false_iff_not] at g
  apply g
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd,cast_screen f.1,e,Int.cast_zero]

end
end A366724.Dogwood
#print axioms A366724.Dogwood.pass_all
#print axioms A366724.Dogwood.cast_screen
#print axioms A366724.Dogwood.avoid
end

/- DogwoodPage -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}

def value (v m r : ℤ) (i : ℕ) :=
  initial (36*v*m) r + 36*v*m*(i:ℤ)

def check (v m r : ℤ) (i : ℕ) :=
  let d := value v m r i
  decide (16384*(27*v*m^2) < d^2) ||
    decide (16384*contribution d v m < d^2) || struck d

def page (A B C D : Row) (v : ℤ) :=
  (List.range 19).all (check v (mix A B C D) (center A B C D))

def suite (A : Row) :=
  tab29.all fun B ↦ tab659.all fun C ↦ tab331553.all fun D ↦
    page A B C D 1 && page A B C D 224443

theorem within (g : 480<d) (p : 0 < m) (r : 1≤v)
    (y : 36*v*m∣d-z) (x : d^2≤16384*contribution d v m) :
    ∃ i : ℕ, i<19 ∧ d=value v m z i := by
  have n : 0<36*v*m := by positivity
  have w : (d-481)%(36*v*m)=(z-481)%(36*v*m) := by
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,sub_sub_sub_cancel_right]
    exact Int.emod_eq_zero_of_dvd y
  let i := (d-481)/(36*v*m)
  have a : d=initial (36*v*m) z+36*v*m*i := by
    unfold initial i
    rw [← w,add_assoc,Int.emod_add_mul_ediv];omega
  have e : 481 ≤ initial (36*v*m) z :=
    le_add_of_nonneg_right (Int.emod_nonneg _ n.ne')
  have b : 0 ≤ i := Int.ediv_nonneg (by omega) n.le
  have l : contribution d v m ≤ 27*v*m^2 :=
    Int.le_of_dvd (by positivity) (Int.gcd_dvd_right _ _)
  refine ⟨i.toNat,?_,by rw [value,Int.toNat_of_nonneg b];exact a⟩
  by_contra! t
  have h : 36*v*m*19≤d := by
    linarith only [a,e,mul_le_mul_of_nonneg_left (show 19 ≤ i by omega) n.le]
  have k : v*m^2 ≤ v^2*m^2 :=
    mul_le_mul_of_nonneg_right (le_self_pow₀ r (by decide)) (sq_nonneg _)
  linarith only [x,l,k,pow_le_pow_left₀ (by positivity) h 2,show 0<v*m^2 by positivity]

theorem page_fails (g : 480<d) (p : 0 < mix A B C D) (r : 1≤v)
    (y : 36*v*mix A B C D∣d-center A B C D) (x : d^2≤16384*contribution d v (mix A B C D))
    (e : struck d=false) (f : page A B C D v=true) : False := by
  obtain ⟨i,h,t⟩ := within g p r y x
  have u := List.all_eq_true.mp f i (List.mem_range.mpr h)
  have l : contribution d v (mix A B C D) ≤ 27*v*(mix A B C D)^2 :=
    Int.le_of_dvd (by positivity) (Int.gcd_dvd_right _ _)
  simp only [check,← t,e,Bool.or_false,Bool.or_eq_true,decide_eq_true_eq] at u
  omega

end
end A366724.Dogwood
#print axioms A366724.Dogwood.within
#print axioms A366724.Dogwood.page_fails
end
