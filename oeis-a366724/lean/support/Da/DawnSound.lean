import DawnExpected
import DawnBarrier
namespace A366724.Dawn.Code
variable {p n i j k N L R : ℕ} {x : Data p}

def Complete (N : ℕ) (x : Data p) : Prop :=
    ∀ n ≤ N, ∀ i, n+i ≤ N+1 → ∀ j, j ≤ n+i →
      x n i j=expect x n i j

def Supported (x : Data p) : Prop :=
  ∀ n i j, n+i < j → x n i j=0

theorem check_seed (h : Complete N x) (s : Supported x) (limit : 1 ≤ N)
    (hi : 1+i ≤ N+1) : ∀ j, x 1 i j=exactData p 1 i j := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro j
    rcases le_or_gt j (1+i) with l|l
    · rw [h _ limit _ hi _ l,actual,expect,expect]
      exact start_eq (fun k hk ↦ ih k hk (by omega)) _
    rw [s _ _ _ l,above _ _ _ l]

theorem correctness (h : Complete N x) (s : Supported x)
    (m : n ≤ N) (bound : n+i ≤ N+1) :
    ∀ j, x n i j=exactData p n i j := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    intro j
    rcases le_or_gt j (n+i) with l|l
    · rcases n with _|_|n
      · rw [h _ m _ bound _ l,actual,expect,expect]
      · exact check_seed h s m bound j
      rw [h _ m _ bound _ l,actual]
      exact depends (fun r hr b hb ↦ ih r hr (by omega) (by omega))
    rw [s _ _ _ l,above _ _ _ l]

theorem nonzero (h : Complete N x) (s : Supported x) (t : x N 1 0≠0) :
    witness N ≠ 0 := by
  intro f
  apply t
  rw [correctness h s le_rfl le_rfl]
  change ((witness N:ℤ):ZMod p)=0
  rw [f,Int.cast_zero]

variable [NeZero p]

theorem table_support (p) [NeZero p] (l : List ℕ) : Supported (load p l) := by
  intro n i j e
  simp [load,e.not_ge]

theorem rows_done (q : ∀ n ≤ N, run x N n=true) : Complete N x := by
  intro n m i l j t
  have w := good (j:=i) (q n m) (by omega)
  exact of_decide_eq_true (good w (Nat.lt_succ_of_le t))

theorem interval (t : batch x N L R=true) (a : L ≤ i) (b : i < L+R) :
    run x N i=true := by
  have v := good (j:=i-L) t (by omega)
  rwa [Nat.add_sub_of_le a] at v

end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.nonzero
#print axioms A366724.Dawn.Code.rows_done
