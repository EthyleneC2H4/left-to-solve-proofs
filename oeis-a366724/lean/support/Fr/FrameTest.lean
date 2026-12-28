import Elbows
namespace A366724.RowTest

def apart (K J P D E : ℤ) : Bool :=
  let h := K+1-J-P
  let A := P*(T K (J+2*P)-T K J)
  let B := 6*(2*P*D+(h-P)*K*P^2)
  let C := 6*(2*P*E+(h-P)*K*P^2)+12*P^2*J
  let Z := 6*h*(h-P)
  decide (0 < Z ∧ (C-A)/Z*Z < B-A)

theorem apart_spec {K J P D E M : ℤ} (h : apart K J P D E)
    (p : 0 ≤ P) (dm : D ≤ M) (me : M ≤ E) : separated K J P M := by
  unfold apart at h
  dsimp at h
  obtain ⟨hz,g⟩ := of_decide_eq_true h
  let H := K+1-J-P
  let A := P*(T K (J+2*P)-T K J)
  let B := 6*(2*P*D+(H-P)*K*P^2)
  let C := 6*(2*P*E+(H-P)*K*P^2)+12*P^2*J
  let Z := 6*H*(H-P)
  change (C-A)/Z*Z < B-A at g
  change 0 < Z at hz
  unfold separated
  dsimp
  intro n hn
  by_contra! t
  have nl : B-A ≤ n*Z := by
    unfold B A Z H
    linarith only [hn,mul_le_mul_of_nonneg_left dm p]
  have nu : n*Z ≤ C-A := by
    unfold C A Z H
    linarith only [t,mul_le_mul_of_nonneg_left me p]
  have le : n ≤ (C-A)/Z := (Int.le_ediv_iff_mul_le hz).mpr nu
  exact g.not_ge (nl.trans (mul_le_mul_of_nonneg_right le hz.le))

def lockTest (K : ℕ) (rev : Bool) (j p : ℕ) : Bool :=
  @decide (lock K rev j p) (by unfold lock barred; infer_instance)

namespace Frame
variable {k l u m L : ℕ} {rev : Bool} {w : Frame}

def ok (w : Frame) (k : ℕ) (rev : Bool) (l u : ℕ) : Bool :=
  decide (2 ≤ w.j ∧ 1 ≤ w.p ∧ w.mr w.d < k) &&
    ((decide (w.d=2) && apart k (if rev then (k:ℤ)+1-w.j-2*w.p else w.j)
        w.p (w.q*l) (w.q*u)) || (decide (w.d=3) && lockTest k rev w.j w.p))

theorem justified (hw : w.ok k rev l u) (lm : l ≤ m) (mu : m ≤ u) :
    2 ≤ w.j ∧ 1 ≤ w.p ∧ w.mr w.d < k ∧
    ((w.d=2 ∧ stop3 k rev w.j w.p (w.q*m)) ∨ (w.d=3 ∧ lock k rev w.j w.p)) := by
  simp only [ok,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq,lockTest] at hw
  obtain ⟨⟨j,p,r⟩,h⟩ := hw
  refine ⟨j,p,r,?_⟩
  rcases h with ⟨d,a⟩|g
  · refine Or.inl ⟨d,?_⟩
    unfold stop3
    apply apart_spec a (by omega)
    · push_cast
      gcongr
    · push_cast
      gcongr
  exact Or.inr g

theorem at_index {t : ℤ} (a : w.lower k m ≤ t) (b : t ≤ w.upper k m)
    (c : w.d = 2 ∨ w.d = 3) (i : ℕ) (hi : i ≤ w.d) :
    w.edge k i 0 m ≤ t ∧ t ≤ w.edge k i 1 m := by
  simp only [lower,upper,max_le_iff,le_min_iff] at a b
  rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=w.d by omega) with e|e|e|e
  · rw [e]; exact ⟨a.1,b.1⟩
  · rw [e]; exact ⟨a.2.1,b.2.1⟩
  · rw [e]; exact ⟨a.2.2.1,b.2.2.1⟩
  · rw [e]; exact ⟨a.2.2.2,b.2.2.2⟩

theorem lift_sample {t : ℤ} (g : Grid k m rev L) (ex : w.ceiling k ≤ L)
    (j : 2 ≤ w.j) (r : w.mr w.d < k)
    (cong : (m:ℤ) ∣ (L:ℤ)-t) (i : ℕ) (hi : i ≤ w.d)
    (a : w.edge k i 0 m ≤ t) (b : t ≤ w.edge k i 1 m) :
    ∃ z : ℕ, (z:ℤ)=t-w.beta i*m ∧ Seen k rev (w.mr i) z := by
  have le : w.mr i ≤ w.mr w.d := Nat.add_le_add_left (Nat.mul_le_mul_right _ hi) _
  have ij : 2 ≤ w.mr i := j.trans (Nat.le_add_right _ _)
  rw [ceiling,area_eq (by omega)] at ex
  have bound := (Local.span_mono k (Nat.add_le_add_right le 1)).trans ex
  have bot := Local.span_ge_k (k:=k) ij
  rw [edge,add_zero,area_eq (by omega)] at a
  rw [edge,area_eq (by omega)] at b
  let z := (t-w.beta i*m).toNat
  have e : (z:ℤ)=t-w.beta i*m := by unfold z;omega
  refine ⟨z,e,ij,by omega,by omega,by omega,g z (by omega) (by omega) ?_⟩
  rw [Nat.modEq_iff_dvd,e,show (L:ℤ)-(t-w.beta i*m)=((L:ℤ)-t)+w.beta i*m by ring]
  exact dvd_add cong (dvd_mul_left _ _)

theorem forbidden {t : ℤ} (g : Grid k m rev L) (ex : w.ceiling k ≤ L)
    (hw : w.ok k rev l u) (lm : l ≤ m) (mu : m ≤ u)
    (co : (m:ℤ) ∣ (L:ℤ)-t) (a : w.lower k m ≤ t) : w.upper k m < t := by
  by_contra! b
  obtain ⟨j,p,r,gate⟩ := justified hw lm mu
  have d := gate.imp And.left And.left
  have any (i : ℕ) (hi : i ≤ w.d) :
      ∃ z : ℕ, (z:ℤ)=(t-w.shift*m)+i*((w.q:ℤ)*m) ∧ Seen k rev (w.j+i*w.p) z := by
    obtain ⟨s,o⟩ := at_index a b d i hi
    obtain ⟨z,ez,v⟩ := lift_sample g ex j r co i hi s o
    exact ⟨z,by rw [ez,beta];ring,v⟩
  obtain ⟨A,x,hA⟩ := any 0 (by omega)
  obtain ⟨B,y,hB⟩ := any 1 (by omega)
  obtain ⟨C,z,hC⟩ := any 2 (by omega)
  rw [zero_mul,add_zero] at hA
  rw [one_mul] at hB
  have ab : B=A+w.q*m := by push_cast at x y; omega
  have bc : C=B+w.q*m := by push_cast at y z; omega
  rcases gate with ⟨_,tri⟩|⟨h,four⟩
  · exact trio ab bc hA hB hC tri
  obtain ⟨F,f,hF⟩ := any 3 (by omega)
  have cf : F=C+w.q*m := by push_cast at z f; omega
  exact quad p (by omega) (by omega) hA hB hC hF four

end Frame
end A366724.RowTest
#print axioms A366724.RowTest.Frame.forbidden
