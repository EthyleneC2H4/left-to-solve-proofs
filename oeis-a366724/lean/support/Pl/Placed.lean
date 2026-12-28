import TwoSides
namespace A366724.RowTest
open Local
variable {k j y a b c f p : ℕ} {rev : Bool}

def Seen (k : ℕ) (rev : Bool) (j y : ℕ) : Prop :=
  2 ≤ j ∧ j < k ∧ Local.span k j ≤ y ∧ y ≤ Local.span k (j+1) ∧ Pass k (orient k rev y)

def row (k : ℕ) (rev : Bool) (j : ℕ) : ℕ := if rev then k+1-j else j

theorem seen_hit (h : Seen k rev j y) :
    Hit k (row k rev j) (orient k rev y) := by
  obtain ⟨hj,jk,lo,hi,v⟩ := h
  cases rev
  · exact v j hj jk lo hi
  have r := reflect (k:=k) (j:=j) (by omega)
  have s := reflect (k:=k) (j:=j+1) (by omega)
  rw [show k+2-j=(k+1-j)+1 by omega] at r
  rw [show k+2-(j+1)=k+1-j by omega] at s
  exact v (k+1-j) (by omega) (by omega) (by simp only [orient,↓reduceIte];omega)
    (by simp only [orient,↓reduceIte];omega)

theorem seen_cap (h : Seen k rev j y) : y ≤ Local.span k (k+1) :=
  h.2.2.2.1.trans (Local.span_mono k (by have := h.2.1; omega))

def Sample (k j y : ℤ) : Prop :=
  ∃ r : ℤ, 0 ≤ r ∧ r ≤ j ∧ 6*y=T k j+6*(k+1-j)*r

theorem sample (h : Seen k rev j y) :
    Sample k (row k rev j) (orient k rev y) := by
  obtain ⟨r,hr,e⟩ := seen_hit h
  have hj := h.1
  have jk := h.2.1
  have jr : row k rev j ≤ k+1 := by cases rev <;> simp only [row] <;> split <;> omega
  refine ⟨r,by omega,by omega,?_⟩
  rw [e,Nat.cast_add,Nat.cast_mul,Nat.cast_sub jr,mul_add,formula jr]
  push_cast
  ring

theorem blocked {K J P A B C F : ℤ}
    (hp : 1 ≤ P) (x : A+C=2*B) (y : B+F=2*C)
    (a : Sample K J A) (b : Sample K (J+P) B) (c : Sample K (J+2*P) C)
    (f : Sample K (J+3*P) F) (t : barred K (K+1-J) P) : False := by
  obtain ⟨r,_,_,er⟩ := a
  obtain ⟨s,lb,ub,es⟩ := b
  obtain ⟨u,_,_,eu⟩ := c
  obtain ⟨w,lf,uf,ew⟩ := f
  refine exclude (a:=r) (c:=u) rfl hp lb ub lf uf ?_ ?_ t
  · linear_combination 6*x - er - eu + 2*es
  · linear_combination 6*y - es - ew + 2*eu

def lock (k : ℕ) (rev : Bool) (j p : ℕ) : Prop :=
  barred k (if rev then (j:ℤ)+3*p else (k:ℤ)+1-j) p

theorem quad (hp : 1 ≤ p) (x : a+c=2*b) (y : b+f=2*c)
    (r : Seen k rev j a) (s : Seen k rev (j+p) b) (u : Seen k rev (j+2*p) c)
    (w : Seen k rev (j+3*p) f) (h : lock k rev j p) : False := by
  have ar := sample r
  have bs := sample s
  have cu := sample u
  have fw := sample w
  cases rev
  · simp only [row,orient,lock,Bool.false_eq_true,↓reduceIte] at ar bs cu fw h
    push_cast at bs cu fw
    exact blocked (by omega) (by omega) (by omega) ar bs cu fw h
  have la := seen_cap r
  have lb := seen_cap s
  have lc := seen_cap u
  have lf := seen_cap w
  have jk := w.2.1
  simp only [row,orient,lock,↓reduceIte] at ar bs cu fw h
  let J : ℤ := ↑(k+1-(j+3*p))
  change Sample _ J _ at fw
  rw [show ((k+1-(j+2*p):ℕ):ℤ)=J+p by unfold J;omega] at cu
  rw [show ((k+1-(j+p):ℕ):ℤ)=J+2*p by unfold J;omega] at bs
  rw [show ((k+1-j:ℕ):ℤ)=J+3*p by unfold J;omega] at ar
  rw [show (j:ℤ)+3*p=k+1-J by unfold J;omega] at h
  exact blocked (by omega) (by omega) (by omega) fw cu bs ar h
end A366724.RowTest
#print axioms A366724.RowTest.quad
