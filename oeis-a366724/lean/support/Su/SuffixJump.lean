import Transport
namespace A366724.Rigid
open Quartic
variable {v x m K b d n a y z : ℕ} {u : ℕ → ℕ}

def Small (K v d : ℕ) : Prop :=
  d=1 ∨ (d=2 ∧ 6*(v+1)<K) ∨ (d=3 ∧ 9*(v+1)<K) ∨ (d=4 ∧ 12*(v+1)<K)

theorem jumps (high : 70 ≤ K) (late : 3*v ≤ K) (edge : K ≤ 16*v)
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (last : K=u (v+1)) : ∃ d, Small K v d ∧ u v+d=K := by
  have pos : u v < K := last.symm ▸
    Cross.all_distinct hv hm p (by omega) (show v < v+1 by omega) le_rfl
  let d := K-u v
  have r := threshold high late hv p last
  have cap : d < 5 := by
    by_contra! bad
    have t := r 5 (by omega) (by unfold d at bad;omega)
    norm_num at t
    omega
  refine ⟨d,?_,by unfold d;omega⟩
  rcases (show d=1 ∨ d=2 ∨ d=3 ∨ d=4 by unfold d at *;omega) with h|h|h|h
  · exact Or.inl h
  · exact Or.inr (Or.inl ⟨h, r 2 (by omega) (by unfold d at h;omega)⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨h,r 3 (by omega) (by unfold d at h;omega)⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨h,r 4 (by omega) (by unfold d at h;omega)⟩))

theorem length_pick (hv : 5 ≤ v) (s : Small K v d) :
    ∃ n, 1 ≤ n ∧ 2*n ≤ v+1 ∧ v ≤ 5*(n*d) ∧ 5*(n*d) < v+5*d := by
  have dp : 1 ≤ d := by unfold Small at s; omega
  let n := (v-1)/(5*d)+1
  have hl : (n-1)*(5*d) ≤ v-1 := by
    unfold n
    rw [Nat.add_sub_cancel]
    exact Nat.div_mul_le_self _ _
  have hn : 1 ≤ n := Nat.succ_pos _
  have hr : v-1 < n*(5*d) := by
    rw [← Nat.div_lt_iff_lt_mul (by omega : 0 < 5*d)]
    exact Nat.lt_succ_self _
  have t := Nat.mul_le_mul_left (n-1) (show 5 ≤ 5*d by omega)
  refine ⟨n,hn,by omega,by linarith only [hr,show v-1+1=v by omega],?_⟩
  have e : (n-1+1)*(5*d)=n*(5*d) := by rw [Nat.sub_add_cancel hn]
  linarith only [hl,show v-1+1=v by omega,show (n-1)*(5*d)+5*d=n*(5*d) by rw [← Nat.succ_mul];exact e]

theorem deep (high : 70 ≤ K) (late : 3*v ≤ K) (s : Small K v d)
    (w : 5*K+2 ≤ 5*b+2*v+5*d) :
    58 ≤ b ∧ Easy v b d := by
  unfold Easy
  unfold Small at s
  omega

theorem same_jump (high : 70 ≤ K) (late : 3*v ≤ K)
    (hv : 5 ≤ v) (p : Cross.path v x m u)
    (endp : K=u (v+1)) (s : Small K v d) (j : u v+d=K)
    (le : 2*n ≤ v+1) (low : 5*(n*d) < v+5*d) :
    ∀ i ≤ 2*n, u (v+1-i)+i*d=K := by
  intro i hi
  induction i using Nat.strong_induction_on with
  | h i ih =>
    match i with
    | 0 => simp [endp]
    | 1 => simpa using j
    | i+2 =>
      have a := ih i (by omega) (by omega)
      have c := ih (i+1) (by omega) (by omega)
      have b := Nat.mul_le_mul_right d hi
      rw [Nat.succ_mul] at c
      rw [Nat.add_mul,Nat.mul_assoc] at b
      have rel : u (v+1-i)=u (v+1-(i+1))+d := by omega
      have eq : (x+(v+1-(i+2))*m)+(x+(v+1-i)*m)=2*(x+(v+1-(i+1))*m) := by
        have h := congrArg (fun a : ℕ ↦ a*m)
          (show (v+1-(i+2))+(v+1-i)=2*(v+1-(i+1)) by omega)
        change ((v+1-(i+2))+(v+1-i))*m=2*(v+1-(i+1))*m at h
        rw [Nat.add_mul, Nat.mul_assoc] at h
        omega
      have r := p (v+1-i) (by omega)
      rw [rel] at r
      obtain ⟨core,easy⟩ := deep (b:=u (v+1-(i+1))) high late s (by linarith only [low,b,c])
      have t := transport (by omega : 2 ≤ v) core easy
        (p (v+1-(i+2)) (by omega)) (p (v+1-(i+1)) (by omega)) r eq
      rw [Nat.succ_mul,Nat.succ_mul]
      omega

end A366724.Rigid
#print axioms A366724.Rigid.same_jump
