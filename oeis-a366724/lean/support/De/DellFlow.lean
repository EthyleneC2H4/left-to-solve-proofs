import DellCore

/- DellZero -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}
variable {v : ℕ} {Z L T : ℤ}

theorem bridge (l : 0<S) (p : S<R) (u : 0<a) (w : 0<c)
    (e : lead R S a c=0) : ∃ Z : ℤ, 0<Z ∧ Z^2=R*S := by
  have r := l.trans p
  have i : (S^2*c)^2=(R*a)^2*(R*S) := by
    unfold lead at e
    linear_combination -S*e
  have g : R*a ∣ S^2*c :=
    (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp ⟨_,i⟩
  obtain ⟨z,v⟩ := g
  have h : 0<z := pos_of_mul_pos_right
    (show 0<R*a*z by rw [← v];positivity) (by positivity)
  rw [v,mul_pow] at i
  exact ⟨z,h,mul_left_cancel₀ (by positivity) i⟩

theorem snap (l : 0<S) (p : S<R) (x : 0<X) (y : 0<Y)
    (f : R*(X^2-29)=S*(Y^2-29)) (e : Z^2=R*S) (z : 0<Z) : Y ≤ 29*R := by
  have r := l.trans p
  have d : 0<R-S := by omega
  let t := R*X-Z*Y
  have w : t*(R*X+Z*Y)=29*R*(R-S) := by
    unfold t
    linear_combination R*f-Y^2*e
  have t₀ : 0<t := pos_of_mul_pos_left (w.symm ▸
    (show 0 < 29*R*(R-S) by positivity)) (by positivity)
  have b : R ∣ t^2 := by
    refine ⟨R*X^2-2*X*Z*Y+S*Y^2,?_⟩
    unfold t
    linear_combination Y^2*e
  have m := Int.le_of_dvd (by positivity) b
  have n : R ≤ Z^2 := by rw [e];exact le_mul_of_one_le_right r.le (by omega)
  have u : R ≤ t*Z := by
    apply le_of_pow_le_pow_left₀ (by decide : 2≠0) (by positivity)
    rw [mul_pow,pow_two R]
    exact mul_le_mul m n r.le (sq_nonneg _)
  apply le_of_mul_le_mul_left _ r
  linarith only [w,mul_le_mul_of_nonneg_right u y.le,
    show 0 < t*(R*X) by positivity, mul_pos r l]

theorem lead_size (l : 0<S) (p : S<R)
    (_u : Slot v a b) (w : Slot v c d) (cop : IsCoprime R S)
    (e : lead R S a c=0) : R ≤ 4*((v:ℤ)+1)^2 := by
  have r := l.trans p
  have y : R^3 ∣ c^2 := by
    exact cop.pow_left.pow_right.dvd_of_dvd_mul_left
      (show R^3 ∣ S^3*c^2 from ⟨a^2,(sub_eq_zero.mp e).symm⟩)
  have b₀ := w.positive
  have z := (Int.le_of_dvd (sq_pos_of_pos b₀) y).trans
    (pow_le_pow_left₀ b₀.le w.tight 2)
  unfold fee at z
  apply le_of_pow_le_pow_left₀ (by decide : 3 ≠ 0) (by positivity)
  have q := pow_le_pow_right₀ (show (1:ℤ) ≤ v+1 by omega) (by decide : 4 ≤ 6)
  linarith only [q,z]

end
end A366724.Dell
#print axioms A366724.Dell.bridge
#print axioms A366724.Dell.snap
#print axioms A366724.Dell.lead_size
end

/- DellAway -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}
variable {v : ℕ} {Z L T : ℤ}

theorem slope (t : 20 ≤ v) :
    ((v:ℤ)+1+1)^6 ≤ 5*((v:ℤ)+1)^6 := by
  have h : 21*((v:ℤ)+1+1) ≤ 22*((v:ℤ)+1) := by omega
  have m := pow_le_pow_left₀ (by positivity) h 6
  rw [mul_pow,mul_pow] at m
  apply le_of_mul_le_mul_left _ (show 0 < (21:ℤ)^6 by decide)
  refine m.trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (by decide +kernel) (by positivity)

theorem early (t : 20 ≤ v) :
    116^2*((v:ℤ)+1)^6 < (5:ℤ)^v := by
  induction v,t using Nat.le_induction with
  | base => decide +kernel
  | succ v t ih =>
    rw [pow_succ 5 v,Nat.cast_succ]
    exact (mul_le_mul_of_nonneg_left (slope t) (sq_nonneg _)).trans_lt (by linarith only [ih])

theorem beats_cube {K : ℕ} (a : 1000000 ≤ K) (z : 5^v ≤ K^2) :
    116*((v:ℤ)+1)^3 < K := by
  rcases lt_or_ge v 20 with t|t
  · have s := pow_le_pow_left₀ (by positivity) (by omega : (v:ℤ)+1 ≤ 20) 3
    omega
  have e := (early t).trans_le (show (5:ℤ)^v ≤ (K:ℤ)^2 by exact_mod_cast z)
  by_contra! k
  have q := pow_le_pow_left₀ (by positivity) k 2
  rw [mul_pow,← pow_mul] at q
  exact e.not_ge q

theorem nonzero (l : 0<S) (p : S<R) (x : 0<X) (y : 0<Y) (t : 116*((v:ℤ)+1)^2 < Y)
    (u : Slot v a b) (w : Slot v c d) (cop : IsCoprime R S)
    (f : R*(X^2-29)=S*(Y^2-29)) : lead R S a c ≠ 0 := by
  intro e
  obtain ⟨z,i,j⟩ := bridge l p u.positive w.positive e
  have q := snap l p x y f j i
  linarith only [t,q,lead_size l p u w cop e]

end
end A366724.Dell
#print axioms A366724.Dell.beats_cube
#print axioms A366724.Dell.nonzero
end

/- DellEntries -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}
variable {v : ℕ} {Z L T : ℤ}

variable {N H : ℤ}

theorem tight {j r w : ℤ} (hj : 1 ≤ j) (jv : j ≤ v)
    (hr : 0 ≤ r) (hw : 0 ≤ w) (wv : w ≤ v) :
    |offset j r w| ≤ 4*((v:ℤ)+1)*gain j r := by
  have m : 48 ≤ gain j r := by
    unfold gain
    linarith only [hr,mul_nonneg (by omega : 0≤j) (by omega : 0≤j-1)]
  have b : 0 ≤ j*(j-1)*(j-2) := by
    rcases eq_or_lt_of_le hj with q|q
    · rw [← q];norm_num
    exact mul_nonneg (mul_nonneg (by omega) (by omega)) (by omega)
  have c := mul_nonneg hr (show 0 ≤ j-1 by omega)
  have l : 8*j*(j-1)*(j-2)+24*r*(j-1) ≤ 2*v*gain j r := by
    unfold gain
    have j₀ : 0 ≤ j*(j-1) := mul_nonneg (by omega) (by omega)
    linarith only [mul_le_mul_of_nonneg_left jv j₀,j₀,mul_le_mul_of_nonneg_left jv hr,
      hr,Int.natCast_nonneg v,mul_nonneg (Int.natCast_nonneg v) j₀]
  unfold offset
  rw [abs_le]
  constructor <;> linarith only [b,c,l,hw,wv,m,mul_le_mul_of_nonneg_left m
    (Int.natCast_nonneg v),Int.natCast_nonneg v]

theorem room {k j r w : ℤ} (hk : 3 ≤ k) (hj : 1 ≤ j) (jk : j ≤ k)
    (hr : 0 ≤ r) (hw : 0 ≤ w) :
    24*(2*k+1) ≤ gain j r*(2*k+1)+offset j r w := by
  have j₀ : 0 ≤ j*(j-1) := mul_nonneg (by omega) (by omega)
  unfold offset gain
  linarith only [mul_le_mul_of_nonneg_left jk j₀,j₀,mul_le_mul_of_nonneg_left jk hr,
    hr,hw,hk,mul_nonneg (show 0 ≤ k by omega) j₀]

theorem breadth (l : 0<S) (p : S<R) (y : 0<Y)
    (f : S*Y ≤ R*X) (e : R^2*(a*X+b)=S^2*(c*Y+d))
    (k : 24*X ≤ a*X+b) (j : c*Y+d ≤ 24*N^2*Y) : R ≤ N^2*S := by
  have r := l.trans p
  apply le_of_mul_le_mul_right _ (show 0 < 24*S*Y by positivity)
  linarith only [mul_le_mul_of_nonneg_left f r.le,e,
    mul_le_mul_of_nonneg_left k (sq_nonneg R),mul_le_mul_of_nonneg_left j (sq_nonneg S)]

end
end A366724.Dell
#print axioms A366724.Dell.tight
#print axioms A366724.Dell.room
#print axioms A366724.Dell.breadth
end

/- DellRelative -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}
variable {v : ℕ} {Z L T : ℤ}

variable {N H : ℤ}

theorem part {X : ℤ} (p : 0<R) (r : R ≤ N^2*S)
    (a₁ : R^3*a^2 ≤ H) (a₂ : |b| ≤ 4*N*a) (u : X=R^2*b) :
    X^2 ≤ 16*N^4*S*H := by
  have v := pow_le_pow_left₀ (abs_nonneg _) a₂ 2
  rw [sq_abs] at v
  rw [u,mul_pow]
  apply (mul_le_mul_of_nonneg_left v (by positivity : 0 ≤ (R^2)^2)).trans
  have s := mul_le_mul r a₁ (by positivity) (by omega)
  linarith only [mul_le_mul_of_nonneg_left s (sq_nonneg N)]

theorem estimate (l : 0<S) (p : S<R) (_n : 1 ≤ N)
    (r : R ≤ N^2*S) (h : R^3*a^2 ≤ H) (k : S^3*c^2 ≤ H)
    (u : |b| ≤ 4*N*a) (w : |d| ≤ 4*N*c) :
    diff R S b d^2 ≤ 64*N^4*S*H := by
  have j : S ≤ N^2*S := by omega
  have x := part (l.trans p) r h u rfl
  have y := part l j k w rfl
  unfold diff
  linarith only [x,y,sq_nonneg (S^2*d+R^2*b)]

theorem cross (_l : 0<S) (_n : 1 ≤ N) (j : 0<H) (_c₀ : 0<c) (k : S^3*c^2 ≤ H)
    (w : W^2 ≤ 64*N^4*S*H) : |S*c*W| ≤ 8*N^2*H := by
  apply le_of_pow_le_pow_left₀ (by decide : 2≠0) (by positivity)
  rw [sq_abs]
  linarith only [mul_le_mul_of_nonneg_left w (sq_nonneg (S*c)),
    mul_le_mul_of_nonneg_left k (show 0 ≤ 64*N^4*H by positivity)]

theorem ratio_bound (l : 0<S) (p : S<R) (n : 1 ≤ N) (r : R ≤ N^2*S)
    (a₀ : 0<a) (c₀ : 0<c) (y : 116*N^2 < Y)
    (h : R^3*a^2 ≤ H) (k : S^3*c^2 ≤ H)
    (u : |b| ≤ 4*N*a) (w : |d| ≤ 4*N*c)
    (f : R*(X^2-29)=S*(Y^2-29)) (e : R^2*(a*X+b)=S^2*(c*Y+d)) :
    |lead R S a c| * Y ≤ 17*N^2*H := by
  have i := estimate l p n r h k u w
  have t := l.trans p
  have g : 0<Y := by nlinarith only [y,sq_nonneg N]
  have q : 0<H := lt_of_lt_of_le (by positivity) h
  have j := abs_le.mp (cross l n q c₀ k i)
  have z : R^3*(R-S)*a^2 ≤ N^2*S*H := by
    rw [show R^3*(R-S)*a^2=(R-S)*(R^3*a^2) by ring]
    exact mul_le_mul (by omega) h (by positivity) (by omega)
  have o : 93*N^4*S*H ≤ N^2*H*(S*Y) := by
    have b : 93*N^2 ≤ Y := by linarith only [y,sq_nonneg N]
    linarith only [mul_le_mul_of_nonneg_left b (show 0 ≤ N^2*S*H by positivity)]
  apply le_of_mul_le_mul_right _ (show 0<S*Y by positivity)
  rw [mul_assoc,← abs_of_pos (show 0 < Y*(S*Y) by positivity),← abs_mul,
    abs_le]
  have d₁ := cleared f e
  have j₁ := mul_le_mul_of_nonneg_left j.1 (mul_pos l g).le
  have j₂ := mul_le_mul_of_nonneg_left j.2 (mul_pos l g).le
  have u₀ : 0 ≤ R^3*(R-S)*a^2 := by
    have : 0<R-S := by omega
    positivity
  have t₀ : N^2*S*H ≤ N^4*S*H := by gcongr;decide
  constructor <;> linarith only [d₁,i,o,j₁,j₂,u₀,z,t₀,sq_nonneg (diff R S b d),
    show 0 ≤ N^4*S*H by positivity]

end
end A366724.Dell
#print axioms A366724.Dell.part
#print axioms A366724.Dell.estimate
#print axioms A366724.Dell.cross
#print axioms A366724.Dell.ratio_bound
end

/- DellDisc -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}
variable {v : ℕ} {Z L T : ℤ}

variable {N H : ℤ}

variable {K : ℤ}

def root_ok (A B K N z : ℤ) :=
  decide (A ∣ B+z ∧ K ≤ N*((B+z)/A))

def bad (A B C K N : ℤ) :=
  let d := B^2-A*C
  let z : ℤ := d.natAbs.sqrt
  decide (z^2=d) && (root_ok A B K N z || root_ok A B K N (-z))

theorem check_root {A B z : ℤ} (p : A≠0) (i : K ≤ N*Y) (g : z=A*Y-B) :
    root_ok A B K N z=true := by
  have t : B+z=A*Y := by omega
  unfold root_ok
  apply decide_eq_true
  rw [t,Int.mul_ediv_cancel_left _ p]
  exact ⟨dvd_mul_right _ _,i⟩

theorem discriminate {A B C : ℤ} (p : A≠0) (i : K ≤ N*Y)
    (f : A*Y^2=2*B*Y-C) : bad A B C K N=true := by
  have e : B^2-A*C=(A*Y-B)^2 := by linear_combination -A*f
  have h : ((B^2-A*C).natAbs.sqrt:ℤ)=|A*Y-B| := by
    rw [e,pow_two,Int.natAbs_mul,Nat.sqrt_eq,Int.natCast_natAbs]
  unfold bad
  dsimp only
  rw [h,sq_abs,← e,decide_eq_true rfl,Bool.true_and,Bool.or_eq_true]
  rcases le_total 0 (A*Y-B) with c|c
  · exact Or.inl (check_root p i (abs_of_nonneg c))
  exact Or.inr (check_root p i (by rw [abs_of_nonpos c,neg_neg]))

def reduced (R S a b c d K N : ℤ) :=
  let W := diff R S b d
  bad (S*lead R S a c) (S^2*c*W) (29*R^3*(R-S)*a^2-W^2) K N

theorem goes (l : 0<S) (i : K ≤ N*Y) (p : lead R S a c≠0)
    (f : R*(X^2-29)=S*(Y^2-29)) (e : R^2*(a*X+b)=S^2*(c*Y+d)) :
    reduced R S a b c d K N=true := by
  apply discriminate (mul_ne_zero l.ne' p) i
  linear_combination cleared f e

def start (v : ℕ) := max 1000001 (5^((v+1)/2))

theorem main_ratio (l : 0<S) (p : S<R) (n : 1 ≤ N) (r : R ≤ N^2*S)
    (a₀ : 0<a) (c₀ : 0<c) (y : 116*N^2 < Y) (j : K ≤ N*Y)
    (u : |b| ≤ 4*N*a) (w : |d| ≤ 4*N*c)
    (f : R*(X^2-29)=S*(Y^2-29)) (e : R^2*(a*X+b)=S^2*(c*Y+d)) :
    K* |R^3*a^2-S^3*c^2| ≤ 17*N^3*max (R^3*a^2) (S^3*c^2) := by
  have g := ratio_bound l p n r a₀ c₀ y (le_max_left _ _) (le_max_right _ _) u w f e
  unfold lead at g
  exact (mul_le_mul_of_nonneg_right j (abs_nonneg _)).trans
    (by linarith only [mul_le_mul_of_nonneg_left g (show 0 ≤ N by omega)])

end
end A366724.Dell
#print axioms A366724.Dell.check_root
#print axioms A366724.Dell.discriminate
#print axioms A366724.Dell.goes
#print axioms A366724.Dell.main_ratio
end

/- DellKeys -/
section
namespace A366724.Dell
open Finset 
noncomputable section

structure Key where
  r : ℕ
  a : ℤ
  b : ℤ

def Key.num (p : Key) := (p.r:ℤ)^3
def Key.den (p : Key) := if p.a=0 then 1 else p.a^2

def fee3 (v : ℕ) := 17*((v:ℤ)+1)^3
def sortBy (p q : Key) := decide (p.num*q.den ≤ q.num*p.den)
def far (v : ℕ) (p q : Key) :=
  decide (fee3 v*(q.num*p.den)<(start v:ℤ)*(q.num*p.den-p.num*q.den))

def close (v : ℕ) (p q : Key) :=
  (start v:ℤ)* |p.num*q.den-q.num*p.den| ≤ fee3 v*max (p.num*q.den) (q.num*p.den)

def test (v : ℕ) (p q : Key) := decide (p.r < q.r) &&
  decide (Nat.gcd p.r q.r=1) && decide (lead q.r p.r p.a q.a ≠ 0) &&
  reduced q.r p.r p.a p.b q.a q.b (start v) (v+1)

def safe (v : ℕ) (p q : Key) :=
  close v p q → test v p q=false ∧ test v q p=false

def others (v : ℕ) (p : Key) : List Key → Bool
  | [] => true
  | q::qs => if far v p q then true
    else !(test v p q || test v q p) && others v p qs

def sweep (v : ℕ) : List Key → Bool
  | [] => true
  | p::ps => others v p ps && sweep v ps

variable {v : ℕ} {p q r : Key} {L : List Key}

theorem Key.pos (p : Key) : 0 < p.den := by
  unfold den
  split
  · decide
  exact sq_pos_of_ne_zero (by assumption)

theorem Key.nonneg (p : Key) : 0 ≤ p.num := by unfold num;positivity

theorem asc (p q r : Key) (l : sortBy p q=true) (u : sortBy q r=true) :
    sortBy p r=true := by
  apply decide_eq_true
  apply le_of_mul_le_mul_right _ q.pos
  linarith only [mul_le_mul_of_nonneg_right (of_decide_eq_true l) r.pos.le,
    mul_le_mul_of_nonneg_right (of_decide_eq_true u) p.pos.le]

theorem total (p q : Key) : sortBy p q=true ∨ sortBy q p=true := by
  simp only [sortBy,decide_eq_true_eq]
  exact le_total _ _

theorem continues (h : far v p q=true) (i : sortBy q r=true) : far v p r=true := by
  have t := of_decide_eq_true h
  have u : 0 < (start v:ℤ)-fee3 v := by
    by_contra! b
    have e := mul_le_mul_of_nonneg_right (sub_nonpos.mp b) (mul_nonneg q.nonneg p.pos.le)
    have c := mul_nonneg (Int.natCast_nonneg (start v)) (mul_nonneg p.nonneg q.pos.le)
    linarith only [e,c,t]
  apply decide_eq_true
  apply lt_of_mul_lt_mul_right _ q.pos.le
  linarith only [mul_lt_mul_of_pos_right t r.pos,mul_le_mul_of_nonneg_left
    (of_decide_eq_true i) (mul_pos u p.pos).le]

theorem gone (h : far v p q=true) : safe v p q := by
  intro e
  have t := of_decide_eq_true h
  have u : 0 ≤ fee3 v := by unfold fee3;positivity
  have b := mul_le_mul_of_nonneg_left (neg_le_abs (p.num*q.den-q.num*p.den))
    (Int.natCast_nonneg (start v))
  unfold close at e
  exfalso
  have t₀ : q.num*p.den-p.num*q.den>0 := by
    have m := mul_nonneg u (mul_nonneg q.nonneg p.pos.le)
    exact pos_of_mul_pos_right (m.trans_lt t) (Int.natCast_nonneg _)
  rw [max_eq_right (by linarith only [t₀] : p.num*q.den ≤ q.num*p.den)] at e
  linarith only [b,e,t]

end
end A366724.Dell
#print axioms A366724.Dell.asc
#print axioms A366724.Dell.total
#print axioms A366724.Dell.continues
#print axioms A366724.Dell.gone
end

/- DellSweep -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {v : ℕ} {p q r : Key} {L : List Key}

theorem others_ok (w : others v p L=true) (h : L.Pairwise fun a b ↦ sortBy a b=true) :
    ∀ q ∈ L, safe v p q := by
  induction L with
  | nil => simp
  | cons x xs ih =>
    rw [others] at w
    obtain ⟨a,b⟩ := List.pairwise_cons.mp h
    by_cases k : far v p x=true
    · intro q m
      rcases List.mem_cons.mp m with e|i
      · rw [e];exact gone k
      exact gone (continues k (a q i))
    rw [if_neg k,Bool.and_eq_true,Bool.not_eq_true',Bool.or_eq_false_iff] at w
    intro q m
    rcases List.mem_cons.mp m with rfl|i
    · exact fun _ ↦ w.1
    exact ih w.2 b q i

theorem safe_symm (w : safe v p q) : safe v q p := by
  intro a
  unfold close at a
  rw [abs_sub_comm,max_comm] at a
  exact (w a).symm

theorem sweep_ok (w : sweep v L=true) (h : L.Pairwise fun a b ↦ sortBy a b=true)
    (y : p ∈ L) (z : q ∈ L) : safe v p q := by
  induction L with
  | nil => simp at y
  | cons x xs ih =>
    rw [sweep,Bool.and_eq_true] at w
    have t := (List.pairwise_cons.mp h).2
    have f := others_ok w.1 t
    rcases List.mem_cons.mp y with rfl|u <;> rcases List.mem_cons.mp z with rfl|e
    · intro _
      simp only [test,lt_self_iff_false,decide_false,Bool.false_and,and_self]
    · exact f _ e
    · exact safe_symm (f _ u)
    exact ih w.2 t u e

def verified (v : ℕ) (L : List Key) := sweep v (L.mergeSort sortBy)

theorem covered (w : verified v L=true) (y : p ∈ L) (z : q ∈ L) : safe v p q := by
  have u := List.pairwise_mergeSort asc (fun a b ↦ by rw [Bool.or_eq_true];exact total a b) L
  exact sweep_ok w u (List.mem_mergeSort.mpr y) (List.mem_mergeSort.mpr z)

theorem blocked {r s : ℕ} {a b c d : ℤ}
    (w : safe v ⟨s,a,b⟩ ⟨r,c,d⟩)
    (h : close v ⟨s,a,b⟩ ⟨r,c,d⟩) (u : s < r) (m : Nat.Coprime r s)
    (t : lead r s a c ≠ 0)
    (e : reduced r s a b c d (start v) (v+1)=true) : False := by
  have l : Nat.gcd s r=1 := m.symm
  have z := (w h).1
  change (decide (s<r) && decide (Nat.gcd s r=1) && decide (lead r s a c ≠ 0) &&
    reduced r s a b c d (start v) (v+1))=false at z
  simp only [decide_eq_true u,decide_eq_true l,decide_eq_true t,e,Bool.and_self,Bool.true_eq_false] at z

end
end A366724.Dell
#print axioms A366724.Dell.others_ok
#print axioms A366724.Dell.sweep_ok
#print axioms A366724.Dell.covered
#print axioms A366724.Dell.blocked
end

/- DellSelect -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}
variable {v : ℕ} {Z L T : ℤ}

variable {N H : ℤ}

variable {K : ℤ}

def maxA (v : ℕ) := 36+6*(v:ℤ)*(v+1)
def eligible (v r : ℕ) :=
  decide ((start v:ℤ) ≤ 2*fee3 v*(r:ℤ)^3*maxA v^2)

theorem upper_gain {j r : ℤ} (hj : 1 ≤ j) (jv : j ≤ v) (rj : r < j) : gain j r ≤ maxA v := by
  unfold gain maxA
  linarith only [pow_le_pow_left₀ (show 0 ≤ j by omega) jv 2,jv,show r+1 ≤ j by omega]

theorem start_enough (v : ℕ) : 116*((v:ℤ)+1)^3 < start v := by
  apply beats_cube (by unfold start;omega)
  have t : 5^v ≤ (5^((v+1)/2))^2 := by
    rw [← pow_mul]
    exact pow_le_pow_right₀ (by decide) (by omega)
  exact t.trans (Nat.pow_le_pow_left (le_max_right _ _) _)

theorem start_fee (v : ℕ) : 2*fee3 v < start v := by
  unfold fee3
  linarith only [start_enough v,show 0 < ((v:ℤ)+1)^3 by positivity]

theorem cut (u : 0 ≤ X) (t : 0 < T) (w : 2*T<K) (d : X-Y≠0)
    (f : K* |X-Y| ≤ T*max X Y) : K ≤ 2*T*X := by
  have k : 0<K := by omega
  have g := mul_le_mul_of_nonneg_left (Int.one_le_abs d) k.le
  by_cases b : Y≤2*X
  · linarith only [g,f,mul_le_mul_of_nonneg_left (max_le (show X ≤ 2*X by omega) b) t.le]
  have e : X≤Y := by omega
  rw [max_eq_right e,abs_of_nonpos (sub_nonpos.mpr e)] at f
  linarith only [f,mul_lt_mul_of_pos_right w (show 0<Y by omega),
    mul_lt_mul_of_pos_left (not_le.mp b) k]

theorem keep {r : ℕ} (l : Y-(r:ℤ)^3*a^2≠0) (d : 0<a) (u : a ≤ maxA v)
    (t : (start v:ℤ)* |Y-(r:ℤ)^3*a^2| ≤ fee3 v*max Y ((r:ℤ)^3*a^2)) :
    eligible v r=true := by
  have y : (r:ℤ)^3*a^2-Y ≠ 0 := by omega
  rw [abs_sub_comm,max_comm] at t
  have p : 0 < fee3 v := by unfold fee3;positivity
  have k := cut (by positivity) p (start_fee v) y t
  apply decide_eq_true
  apply k.trans
  rw [← mul_assoc]
  gcongr

end
end A366724.Dell
#print axioms A366724.Dell.upper_gain
#print axioms A366724.Dell.start_enough
#print axioms A366724.Dell.cut
#print axioms A366724.Dell.keep
end
