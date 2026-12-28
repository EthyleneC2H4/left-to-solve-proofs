import ScopeVector
import MeasureFree

namespace A366724.Bay.Scope
open WeierstrassCurve WeierstrassCurve.Affine MW Box

def spread : ℕ → Vec → List Vec
  | 0, _ => []
  | n+1, a => a :: (spread n a.twice).flatMap (fun b ↦ [b,a.plus b])

variable {a b r : Vec} {P Q R : W.Point} {n : ℕ} {i j : ℤ}

theorem covered (u : a.At P) (y : 0 < i) (v : i < 2^n) :
    ∃ t ∈ spread n a, t.At (i • P) := by
  induction n generalizing a P i with
  | zero => rw [pow_zero] at v;omega
  | succ n ih =>
    rw [spread]
    by_cases one : i=1
    · exact ⟨a,.head _,by rwa [one,one_smul]⟩
    rw [pow_succ] at v
    obtain ⟨t,k,d⟩ := ih u.twice (show 0 < i/2 by omega) (by omega)
    by_cases e : i=i/2+i/2
    · refine ⟨t,List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨t,k,by simp⟩),?_⟩
      rw [show i • P=(i/2) • (P+P) by rw [zsmul_add,← add_zsmul,← e]]
      exact d
    refine ⟨a.plus t,List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨t,k,by simp⟩),?_⟩
    rw [show i • P=P+(i/2) • (P+P) by
          conv_lhs => rw [show i=1+(i/2+i/2) by omega]
          rw [add_zsmul,one_zsmul,add_zsmul,zsmul_add]]
    exact u.plus d

def origin : Vec := ⟨true,whole 0,whole 0⟩
def left (n : ℕ) (a : Vec) := origin :: spread n a
def right (n : ℕ) (r b : Vec) :=
  r :: (spread n b).flatMap (fun z ↦ [r.plus z,r.plus z.flip])

def Includes (xs : List Vec) (x : ℚ) : Prop := ∃ t ∈ xs, t.ok=true → t.x.Has x

theorem lhs (u : a.At P) (v : |i| < 2^n) : Includes (left n a) (coord (i • P)) := by
  by_cases e : i=0
  · refine ⟨origin,.head _,fun _ ↦ ?_⟩
    rw [e,zero_zsmul]
    change (whole 0).Has 0
    simpa using holds 0
  obtain ⟨t,k,g⟩ := covered u (abs_pos.mpr e) v
  refine ⟨t,List.mem_cons_of_mem _ k,fun w ↦ ?_⟩
  have h := g.coord w
  rcases le_total 0 i with f|f
  · rwa [abs_of_nonneg f] at h
  rwa [abs_of_nonpos f,neg_smul,coord_neg] at h

theorem rhs (w : r.At R) (u : b.At Q) (v : |j| < 2^n) :
    Includes (right n r b) (coord (R-j • Q)) := by
  by_cases e : j=0
  · rw [e,zero_zsmul,sub_zero]
    exact ⟨r,.head _,fun k ↦ w.coord k⟩
  obtain ⟨t,k,g⟩ := covered u (abs_pos.mpr e) v
  rw [right,sub_eq_add_neg]
  rcases le_total 0 j with f|f
  · rw [abs_of_nonneg f] at g
    exact ⟨r.plus t.flip,List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨t,k,by simp⟩),
      fun d ↦ (w.plus g.flip).coord d⟩
  rw [abs_of_nonpos f,neg_smul] at g
  exact ⟨r.plus t,List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨t,k,by simp⟩),
    fun d ↦ (w.plus g).coord d⟩

end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.rhs
#print axioms A366724.Bay.Scope.lhs
