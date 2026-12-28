import DawnCalc
namespace A366724.Dawn
open Polynomial Finset
noncomputable section

def p0 : P := C 19041*X
def p1 : P := C 1568*(C 43848+C 784*X^2)
def p2 : P := C (1568^2)*(C 109734912+C 613872*X)

def step (q : Row) : Row :=
  fun n ↦ constant p0 n +
    defer (fun i ↦ C 30*X*q i+constant p1 i) n +
    defer (defer (fun i ↦ X*conv q q i+C (1568*43848)*q i-constant p2 i)) n

theorem step_congr {a b : Row} {n : ℕ} (e : ∀ i < n, a i=b i) : step a n=step b n := by
  rcases n with _|_|n
  · rfl
  · simp only [step,defer,e 0 (by decide)]
  have u : conv a a n=conv b b n := by
    apply Finset.sum_congr rfl
    intro i hi
    have t := mem_range.mp hi
    rw [e i (by omega),e (n-i) (by omega)]
  simp only [step,defer,u,e n (by omega),e (n+1) (by omega)]

def seed : Row := fun n ↦ Nat.strongRecOn (motive:=fun _ ↦ P) n
  fun m f ↦ step (fun i ↦ if h : i < m then f i h else 0) m

theorem seed_fix : seed=step seed := by
  funext n
  conv => lhs;unfold seed;rw [Nat.strongRecOn_eq]
  apply step_congr
  intro i hi
  rw [dif_pos hi]
  rfl

theorem expand_seed (n : ℕ) : Cut n Input.w seed := by
  induction n with
  | zero => exact (show bounded Input.w from
      ⟨100352,by norm_num,fun b ↦ b.smallw⟩)
  | succ n ih =>
    have a := ((ih.scale (C 30*X)).plus (start p1 n)).delayed
    have b := ((((ih.times ih).scale X).plus
      (ih.scale (C (1568*43848)))).subtract (start p2 n)).delayed.delayed.drop
    have t := ((start p0 (n+1)).plus a).plus b
    have e : Input.w=(fun v ↦ atU p0 v +
        v.h*(atU (C 30*X) v*v.w+atU p1 v) +
        v.h*(v.h*(atU X v*(v.w*v.w)+atU (C (1568*43848)) v*v.w-atU p2 v))) := by
      funext v
      simp only [p0,p1,p2,atU,eval₂_add,eval₂_mul,eval₂_C,eval₂_X,eval₂_pow]
      push_cast
      simp only [Int.coe_castRingHom]
      push_cast
      linarith only [v.equation]
    conv => arg 2;rw [e]
    conv => arg 3;rw [seed_fix]
    exact t

end
end A366724.Dawn
#print axioms A366724.Dawn.seed_fix
#print axioms A366724.Dawn.expand_seed
