import CycHole
namespace A366724.Rotation
open Local

def den (q : Cell) (i j : ℕ) : ℤ :=
  4*S*(if i ≤ j then (q.b:ℤ) else (q.a:ℤ))^3

def num (q : Cell) (i j : ℕ) : ℤ :=
  if i ≤ j then (q.h:ℤ)*length q.b i j else (q.l:ℤ)*length q.a i j

def weight (q : Cell) (i j : ℕ) : ℤ :=
  (num q i j*scale q-(radius q i:ℤ)*den q i j)/((scale q:ℤ)*den q i j)+1

variable {q : Cell} {K v x m i j : ℕ}

theorem forward (f : Fit q K m) (a : permit q i) (b : permit q j) :
    den q i j*((start (K-i):ℤ)-start (K-j)) ≤ m*num q i j := by
  have s0 : 0 < (S:ℤ) := by exact_mod_cast sp
  have hv := f.init
  have hx := f.low
  have hy := f.high
  have ia := a.2.2
  have jb := b.2.2
  have et := exact_time (by omega : 600 ≤ K) (by omega : 2*i ≤ K) (by omega : 2*j ≤ K)
  unfold num den
  by_cases d : i ≤ j
  · rw [if_pos d,if_pos d]
    have t := ratio (by omega) f.high d (by omega)
    rw [et] at t
    have y := Int.ofNat_le.mpr f.right
    push_cast at y
    have r := mul_le_mul_of_nonneg_right y (positive q.b d)
    linarith only [r,mul_le_mul_of_nonneg_left t s0.le]
  rw [if_neg d,if_neg d]
  have t := ratio f.init hx (show j ≤ i by omega) (by omega)
  have n := Int.ofNat_le.mpr f.left
  push_cast at n
  have u := mul_le_mul_of_nonneg_right n (positive q.a (show j ≤ i by omega))
  have w := mul_le_mul_of_nonneg_left t s0.le
  unfold length at u w et ⊢
  have z := congrArg (fun y : ℤ ↦ y*S*(q.a:ℤ)^3) et
  linarith only [w,u,z]

theorem increment {M R T G D U P Q Y : ℤ} (m0 : 0 < M) (d0 : 0 < D) (u0 : 0 < U)
    (z : D*((P-Q)*M+R-T) ≤ M*Y) (lo : M*G ≤ R*U) (hi : T ≤ M) :
    P-Q ≤ (Y*U-G*D)/(U*D)+1 := by
  have a := mul_le_mul_of_nonneg_right z u0.le
  have b := mul_le_mul_of_nonneg_right lo d0.le
  have c := mul_le_mul_of_nonneg_right hi (show 0 ≤ D*U by positivity)
  have w : (P-Q-1)*(U*D) ≤ Y*U-G*D := by
    apply le_of_mul_le_mul_left _ m0
    linarith only [a,b,c]
  have t := (Int.le_ediv_iff_mul_le (show 0 < U*D by positivity)).mpr w
  omega

theorem permitted (f : Fit q K m) (p : Run K v x m)
    (a : permit q i) (b : permit q j) :
    (last K x m i:ℤ)-last K x m j ≤ weight q i j := by
  have mp := f.mp
  have s0 := sp
  have ap := f.init
  have bp := f.low.trans f.high
  have hp := f.hpos
  have d : 0 < den q i j := by
    have t : 0 < q.b := by omega
    unfold den
    split <;> positivity
  have y : 0 < (scale q:ℤ) := by unfold scale;positivity
  obtain ⟨ai,_,li⟩ := sample f p a
  obtain ⟨aj,uj,_⟩ := sample f p b
  have z := forward f a b
  rw [ai,aj] at z
  push_cast at z
  refine increment (M:=m) (R:=remain K x m i) (T:=remain K x m j) (by omega) d y ?_
    (by exact_mod_cast li) (by omega)
  convert z using 1
  ring

end A366724.Rotation
#print axioms A366724.Rotation.forward
#print axioms A366724.Rotation.permitted
