import AxisVal
namespace A366724.PellPoint
open A366724.Fiber
variable {b c n : ℕ} {x y : ℤ}

def common (b c : ℕ) := Int.gcd (power b) (power c)
def rest (b c : ℕ) := axis b c / common b c ^ 2

theorem bound_common (h : Candidate b c) :
    0 < common b c ∧ common b c ∣ base ∧ common b c ^ 2 ∣ axis b c := by
  have s := Int.gcd_dvd_left (power b) (power c)
  have t := Int.gcd_dvd_right (power b) (power c)
  have g := common_denom h s t
  refine ⟨Nat.pos_of_dvd_of_pos g (by decide),g,Int.ofNat_dvd.mp ?_⟩
  rw [Nat.cast_pow, ← ellipse h]
  exact dvd_sub (pow_dvd_pow_of_dvd t 2) (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd s 2) _)

theorem decompose (h : Candidate b c) :
    axis b c = common b c ^ 2 * rest b c := (Nat.mul_div_cancel' (bound_common h).2.2).symm

theorem reduction (h : Candidate b c) : ∃ x y u v : ℤ,
    power b = (common b c : ℤ)*x ∧ power c = (common b c : ℤ)*y ∧
    x*u+y*v=1 ∧ y^2-2*x^2=rest b c := by
  obtain ⟨x,hx⟩ := Int.gcd_dvd_left (power b) (power c)
  obtain ⟨y,hy⟩ := Int.gcd_dvd_right (power b) (power c)
  change power b= (common b c : ℤ)*x at hx
  change power c= (common b c : ℤ)*y at hy
  have nz := Int.natCast_ne_zero.mpr (bound_common h).1.ne'
  let u := Int.gcdA (power b) (power c)
  let v := Int.gcdB (power b) (power c)
  have r : (common b c : ℤ)=power b*u+power c*v := Int.gcd_eq_gcd_ab _ _
  refine ⟨x,y,u,v,hx,hy,?_,?_⟩
  · apply mul_left_cancel₀ nz
    linear_combination -r - u*hx - v*hy
  apply mul_left_cancel₀ (pow_ne_zero 2 nz)
  have a := ellipse h
  rw [decompose h,Nat.cast_mul,Nat.cast_pow,hx,hy] at a
  linear_combination a

theorem strong_root (h : Candidate b c) (d : n ∣ rest b c) :
    ∃ z w : ZMod n, z^2=2 ∧ w^2=delta z ∧
      B (first b:ZMod n)=z*A (first b:ZMod n) ∧
      (power c:ZMod n)=z*(power b:ZMod n) := by
  obtain ⟨x,y,u,v,hx,hy,e,t⟩ := reduction h
  have q := congrArg (fun j : ℤ ↦ (j:ZMod n)) e
  have l := congrArg (fun j : ℤ ↦ (j:ZMod n)) t
  push_cast at q l
  rw [(ZMod.natCast_eq_zero_iff _ _).mpr d,sub_eq_zero] at l
  let z : ZMod n := (y:ZMod n)*u+2*x*v
  have f : z^2=(2 : ZMod n) := by
    unfold z
    linear_combination ((u:ZMod n)^2-2*(v:ZMod n)^2)*l +
      2*((x:ZMod n)*u+y*v+1)*q
  have yz : (y:ZMod n)=z*x := by
    unfold z
    linear_combination (v:ZMod n)*l - (y:ZMod n)*q
  have k : (power c:ZMod n)=z*(power b:ZMod n) := by
    rw [hx,hy,Int.cast_mul,Int.cast_mul,yz]
    ring
  have r : n ∣ axis b c := (decompose h).symm ▸ dvd_mul_of_dvd_right d _
  have U : A (first b) = 9216*power b := by unfold A first center power;ring
  have V : B (first b) = 9216*power c + (axis b c:ℤ)*(2*second c+axis b c) := by
    have w : second c^2-66816=9216*power c := by unfold second center power;ring
    rw [← w,move h]
    unfold B
    ring
  have a := congrArg (fun j : ℤ ↦ (j:ZMod n)) U
  have j := congrArg (fun j : ℤ ↦ (j:ZMod n)) V
  unfold A at a
  unfold B at j
  push_cast at a j
  have g : B (first b:ZMod n)=z*A (first b:ZMod n) := by
    unfold A B
    rw [j,a,(ZMod.natCast_eq_zero_iff _ _).mpr r,k]
    ring
  exact ⟨z,_,f,square f g,g,k⟩

end A366724.PellPoint
#print axioms A366724.PellPoint.reduction
#print axioms A366724.PellPoint.strong_root
