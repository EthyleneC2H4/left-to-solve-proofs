import FrontLimit

/-! A fixed rational polynomial evaluated at integers lies in a fixed lattice. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

def Lattice (f : Item → ℚ) : Prop := ∃ k : ℤ, k ≠ 0 ∧ ∀ v, ∃ z : ℤ, k*f v=z

namespace Lattice
variable {f g : Item → ℚ} {l : Filter Item} {t : ℚ}

theorem const (a : ℚ) : Lattice (fun _ ↦ a) := by
  have b : (a.den:ℤ) ≠ 0 := by exact_mod_cast a.den_nz
  refine ⟨a.den,b,fun _ ↦ ⟨a.num,?_⟩⟩
  push_cast
  rw [mul_comm]
  exact ((div_eq_iff (show (a.den:ℚ) ≠ 0 by exact_mod_cast a.den_nz)).mp a.num_div_den).symm

theorem ints (g : Item → ℤ) : Lattice (fun v ↦ (g v:ℚ)) :=
  ⟨1,one_ne_zero,fun v ↦ ⟨g v,by simp⟩⟩

theorem add (u : Lattice f) (v : Lattice g) : Lattice (fun z ↦ f z+g z) := by
  obtain ⟨a,x,s⟩ := u
  obtain ⟨b,y,r⟩ := v
  refine ⟨a*b,mul_ne_zero x y,fun w ↦ ?_⟩
  obtain ⟨i,j⟩ := s w
  obtain ⟨k,n⟩ := r w
  refine ⟨b*i+a*k,?_⟩
  push_cast
  rw [← j,← n]
  ring

theorem mul (u : Lattice f) (v : Lattice g) : Lattice (fun z ↦ f z*g z) := by
  obtain ⟨a,x,s⟩ := u
  obtain ⟨b,y,r⟩ := v
  refine ⟨a*b,mul_ne_zero x y,fun w ↦ ?_⟩
  obtain ⟨i,j⟩ := s w
  obtain ⟨k,n⟩ := r w
  refine ⟨i*k,?_⟩
  push_cast
  rw [← j,← n]
  ring

theorem pow (u : Lattice f) (n : ℕ) : Lattice (fun z ↦ f z^n) := by
  induction n with
  | zero => simpa using const 1
  | succ n ih => simpa only [pow_succ] using ih.mul u

theorem eval_d (p : U) : Lattice (fun v ↦ eval (dx v) p) := by
  induction p using Polynomial.induction_on' with
  | add p q h k => simpa only [eval_add] using h.add k
  | monomial n s =>
    rw [← C_mul_X_pow_eq_monomial]
    simp only [eval_mul,eval_C,eval_pow,eval_X]
    exact (const s).mul ((ints A366724.Dawn.Input.d).pow n)

theorem at_point (p : V) : Lattice (atB p) := by
  unfold atB
  induction p using Polynomial.induction_on' with
  | add p q h k => simpa only [map_add] using h.add k
  | monomial n s =>
    rw [← C_mul_X_pow_eq_monomial]
    simp only [map_mul,read_C,map_pow,read_E]
    exact (eval_d s).mul ((ints A366724.Dawn.Input.e).pow n)

theorem fixed (p : Pair V) : Lattice (read p) :=
  (at_point p.a).add ((at_point p.b).mul (ints A366724.Dawn.Input.c))

theorem eventually_zero (u : Lattice f) (v : Tendsto f l (𝓝 0)) : ∀ᶠ z in l, f z=0 := by
  obtain ⟨k,n,r⟩ := u
  have y := ((tendsto_const_nhds (x:=(k:ℚ))).mul v).abs
  rw [mul_zero,abs_zero] at y
  filter_upwards [y.eventually_lt_const (show (0:ℚ) < 1 by decide)] with a ha
  obtain ⟨z,e⟩ := r a
  change |(k:ℚ)*f a| < 1 at ha
  rw [e] at ha
  have q : z=0 := by
    by_contra h
    exact ha.not_ge (by exact_mod_cast Int.one_le_abs h)
  rw [q,Int.cast_zero] at e
  exact (mul_eq_zero.mp e).resolve_left (by exact_mod_cast n)

theorem stable (u : Lattice f) (v : Tendsto f l (𝓝 t)) : ∀ᶠ z in l, f z=t := by
  have w := v.add (tendsto_const_nhds (x:= -t))
  rw [add_neg_cancel] at w
  filter_upwards [(u.add (const (-t))).eventually_zero w] with z hz
  exact sub_eq_zero.mp (by rw [sub_eq_add_neg];exact hz)

end Lattice
end
end A366724.Horizon
#print axioms A366724.Horizon.Lattice.fixed
#print axioms A366724.Horizon.Lattice.stable
