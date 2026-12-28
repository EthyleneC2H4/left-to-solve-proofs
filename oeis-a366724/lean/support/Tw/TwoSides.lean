import FourRows
/-! Measure either side of the boundary from the boundary outward. -/
namespace A366724.RowTest
open Local
variable {k j v x m a y L : ℕ}

def Hit (k j y : ℕ) : Prop :=
  ∃ r, r ≤ j ∧ y = Local.span k j+r*(k+1-j)

def Pass (k y : ℕ) : Prop := ∀ j, 2 ≤ j → j < k →
  Local.span k j ≤ y → y ≤ Local.span k (j+1) → Hit k j y

def orient (k : ℕ) (rev : Bool) (y : ℕ) :=
  if rev then Local.span k (k+1)-y else y

def Grid (k m : ℕ) (rev : Bool) (L : ℕ) : Prop :=
  ∀ y, k ≤ y → y ≤ L → y ≡ L [MOD m] → Pass k (orient k rev y)

theorem reflect (hj : j ≤ k+1) :
    Local.span k j + Local.span k (k+2-j) = Local.span k (k+1) := by
  by_cases z : j=0
  · subst j
    rw [Nat.sub_zero,span_step k (k+1),Nat.sub_self,mul_zero,add_zero]
    simp [Local.span]
  have a := formula (k:=k) hj
  have b := formula (k:=k) (j:=k+2-j) (by omega)
  have c := formula (k:=k) (j:=k+1) le_rfl
  rw [Nat.cast_sub (by omega)] at b
  push_cast at b c
  unfold T at a b c
  have e : 6*(Local.span k j : ℤ) + 6*(Local.span k (k+2-j) : ℤ) =
      6*(Local.span k (k+1) : ℤ) := by
    linear_combination a+b-c
  omega

theorem pass_of (hv : 2 ≤ v) (vk : v ≤ k) (p : pos v a)
    (eq : a+(k-v)=start k+y) : Pass k y := by
  intro j hj jk lo hi
  obtain ⟨r,er⟩ := on_row hv vk hj jk p (by omega) (by omega)
  rw [span_step] at hi
  exact ⟨r,Nat.le_of_mul_le_mul_right (by omega : r*(k+1-j) ≤ j*(k+1-j)) (by omega),by omega⟩

theorem front (hv : 2 ≤ v) (hm : 1 ≤ m) (vk : v ≤ k) (p : line v x m)
    (lo : x < start k) (e : x+(v+1)*m+(k-v) = start k+L) : Grid k m false L := by
  intro y hy u md
  obtain ⟨i,hi⟩ := (Nat.modEq_iff_dvd' u).mp md
  rw [mul_comm] at hi
  have iv := Nat.le_of_mul_le_mul_right (show i*m ≤ (v+1)*m by omega) hm
  have q := p (v+1-i) (by omega)
  rw [Nat.sub_mul] at q
  exact pass_of hv vk q (by simp only [orient, Bool.false_eq_true, ↓reduceIte]; omega)

theorem back (hv : 2 ≤ v) (hm : 1 ≤ m) (vk : v ≤ k) (p : line v x m)
    (hi : start (k+1) ≤ x+(v+1)*m)
    (e : x+(k-v)+L = start k+Local.span k (k+1)) : Grid k m true L := by
  intro y hy u md
  obtain ⟨i,ie⟩ := (Nat.modEq_iff_dvd' u).mp md
  rw [mul_comm] at ie
  rw [start_step _ (by omega : 2 ≤ k)] at hi
  have s : Local.span k (k+1) = Local.span k k+k := by
    rw [span_step, show k+1-k=1 by omega,mul_one]
  have iv := Nat.le_of_mul_le_mul_right (show i*m ≤ (v+1)*m by omega) hm
  -- Beyond the far end of the phase the oriented value is zero.
  by_cases cap : y ≤ Local.span k (k+1)
  · exact pass_of hv vk (p i iv) (by simp only [orient,↓reduceIte]; omega)
  intro j hj jk a b
  simp only [orient,↓reduceIte] at a
  have z := span_ge_k (k:=k) hj
  omega

theorem split (hv : 2 ≤ v) (hm : 1 ≤ m) (vk : v ≤ k) (p : line v x m)
    (lo : start k ≤ x) (bx : x < start (k+1))
    (hi : start (k+1) ≤ x+(v+1)*m) (top : x+(v+1)*m < start (k+2)) :
    ∃ P Q, Grid (k+1) m false P ∧ Grid k m true Q ∧
      P ≤ Local.span (k+1) (k+2) ∧ Q ≤ Local.span k (k+1) ∧
      P+Q+3 = (v+1)*m+(k+1) := by
  have a := start_step k (by omega)
  have b := start_step (k+1) (by omega)
  have s : Local.span k (k+1) = Local.span k k+k := by
    rw [span_step, show k+1-k=1 by omega,mul_one]
  have t : Local.span (k+1) (k+2) = Local.span (k+1) (k+1)+(k+1) := by
    rw [span_step (k+1) (k+1), show k+1+1-(k+1)=1 by omega,mul_one]
  change start (k+2) = _ at b
  let P := x+(v+1)*m+(k+1-v)-start (k+1)
  let Q := start k+Local.span k (k+1)-(x+(k-v))
  exact ⟨P,Q,front hv hm (by omega) p bx (by unfold P;omega),back hv hm vk p hi
    (by unfold Q;omega),by unfold P; omega,by unfold Q;omega,by unfold P Q; omega⟩
end A366724.RowTest
#print axioms A366724.RowTest.split
