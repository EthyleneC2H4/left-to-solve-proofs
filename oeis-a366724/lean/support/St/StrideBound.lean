import StrideBridge

namespace A366724.Step
open RowTest

variable {k j y p m d : ℕ}

theorem nonzero {K J P D b f U V : ℤ} (hj : 1 ≤ J) (hp : 3 ≤ P)
    (dj : K+1-J=D) (hi : 2*(J+3*P) ≤ K) (flag : P%3 ≠ 0 ∨ (5 ≤ P ∧ K ≤ 3*J) ∨ 2*K ≤ 5*J)
    (ub : b ≤ J+P) (lf : 0 ≤ f)
    (a : D*U=P*(2*P^2+3*V))
    (e : D*(D-2*P)*U=P^2*((3*K-4*(D-2*P))*P+3*(f-b))) :
    (3*K-4*(D-2*P))*P+3*(f-b) ≠ 0 := by
  intro z
  rcases flag with r|⟨l,h⟩|h
  · rw [z,mul_zero] at e
    have u := (mul_eq_zero.mp e).resolve_left
      (mul_ne_zero (by omega : D≠0) (by omega : D-2*P≠0))
    rw [u,mul_zero] at a
    have g := (mul_eq_zero.mp a.symm).resolve_left (by omega)
    have i : P^2%3=1 := by
      rw [sq,Int.mul_emod]
      rcases (show P%3=1 ∨ P%3=2 by omega) with x|x <;> rw [x] <;> decide
    omega
  · have c := mul_le_mul_of_nonneg_left l (show 0 ≤ 3*K-4*(D-2*P) by omega)
    omega
  · have c := mul_le_mul_of_nonneg_left hp (show 0 ≤ 3*K-4*(D-2*P) by omega)
    omega

theorem short {K J P D b f : ℤ}
    (hj : 1 ≤ J) (hp : 3 ≤ P) (dj : K+1-J=D) (hi : 2*(J+3*P) ≤ K)
    (lb : 0 ≤ b) (ub : b ≤ J+P) (lf : 0 ≤ f) (uf : f ≤ J+3*P) :
    2*|(3*K-4*(D-2*P))*P+3*(f-b)| ≤ 3*K*P := by
  have l := mul_le_mul_of_nonneg_right (show -K ≤ 3*K-4*(D-2*P) by omega) (by omega : 0 ≤ P)
  have u := mul_le_mul_of_nonneg_right (show 3*K-4*(D-2*P) ≤ K by omega) (by omega : 0 ≤ P)
  have kp := mul_le_mul_of_nonneg_left hp (show 0 ≤ K by omega)
  rcases le_total 0 ((3*K-4*(D-2*P))*P+3*(f-b)) with g|g
  · rw [abs_of_nonneg g];linarith only [hi,ub,lb,lf,uf,u,kp,hp]
  · rw [abs_of_nonpos g];linarith only [hi,ub,lb,lf,uf,l,kp,hp]

theorem stride (h : Marked k j p y m) (hj : 2 ≤ j) (hp : 3 ≤ p)
    (hi : 2*(j+3*p) ≤ k) (flag : p%3 ≠ 0 ∨ (5 ≤ p ∧ k ≤ 3*j) ∨ 2*k ≤ 5*j) :
    k < 6*p*(p.gcd (6*m))^2 := by
  let d := k+1-j
  have dj : (k:ℤ)+1-j=d := by unfold d;omega
  obtain ⟨g,b,f,U,V,lb,ub,lf,uf,a,e⟩ := bridge h dj
  let z : ℤ := (3*(k:ℤ)-4*(d-2*(p:ℤ)))*p+3*(f-b)
  have nz : z ≠ 0 := nonzero (by omega) (by omega) dj (by omega) (by omega) ub lf a e
  have bound := short (by omega : 1 ≤ (j:ℤ)) (by omega) dj (by omega) lb ub lf uf
  have size : 2*z.natAbs ≤ 3*k*p := by
    apply Int.ofNat_le.mp
    push_cast
    exact bound
  have dv : (d:ℤ)*(d-2*(p:ℤ)) ∣ (p:ℤ)^2*z := ⟨U,e.symm⟩
  have dp : 2*p<d := by omega
  have t := div_bound (by omega) dp g nz dv
  have s := Nat.mul_le_mul_left ((p.gcd (6*m))^2) size
  have l := Nat.mul_lt_mul_of_pos_right (show k < 2*d by omega)
    (show 0 < k by omega)
  have r := Nat.mul_le_mul_left (2*d) (show k ≤ 2*(d-2*p) by omega)
  apply lt_of_mul_lt_mul_right _ (Nat.zero_le k)
  linarith only [l,r,t,s]

end A366724.Step
#print axioms A366724.Step.stride
