import ValeLines
namespace A366724.Tube
open Vale.Beam (Line batch take orient basic digit)

structure Cubic where
  A : ℤ
  B : ℤ
  C : ℤ
  D : ℤ
  E : ℤ
  F : ℤ
  G : ℤ

def eval (c : Cubic) (x y : ℤ) :=
  ((c.A*x+c.B*y)*x+c.C*y^2+c.E)*x+(c.D*y^2+c.F)*y+c.G

def data (u v : ℤ) : Cubic :=
  ⟨v,3*(v^2-2*u^2),4*v^3-24*u^2*(u+v),2*(v^4-12*u^2*v^2-24*u^3*v-14*u^4),
   -29*v,-29*(v^2-2*u^2),192*v⟩

def close (a d x m : ℤ) (r : ℕ) := 0 < d*x-a*m ∧ m*(d*x-a*m)<r*d

theorem model_mod (c : Cubic) {x m y l w : ℤ} (e : x ≡ y [ZMOD w]) (f : m ≡ l [ZMOD w]) :
    eval c x m ≡ eval c y l [ZMOD w] := by
  have a := ((Int.ModEq.refl (n:=w) c.A).mul e).add ((Int.ModEq.refl c.B).mul f)
  have b := (((a.mul e).add ((Int.ModEq.refl c.C).mul (f.pow 2))).add (Int.ModEq.refl c.E)).mul e
  have g := (((Int.ModEq.refl c.D).mul (f.pow 2)).add (Int.ModEq.refl c.F)).mul f
  exact (b.add g).add (Int.ModEq.refl c.G)

variable {c : Cubic} {r : ℕ}
def avoid (c : Cubic) (l : Line) (k : ℤ) (n : ℕ) :=
  decide (0 < n) && batch (fun i ↦ decide
    (eval c ((l.u*k)%n+l.p%n*i) ((l.v*k)%n+l.q%n*i)%n ≠ 0)) n

variable {x m k : ℤ} {l : Line}

theorem disjoint {n : ℕ} (det : l.u*l.q-l.v*l.p=1) (s : avoid c l k n=true)
    (h : eval c x m=0) : x*l.q-m*l.p ≠ k := by
  intro v
  simp only [avoid,Bool.and_eq_true,decide_eq_true_eq] at s
  let t := l.u*m-l.v*x
  have a : l.u*k+l.p*t=x := by unfold t;linear_combination x*det-l.u*v
  have b : l.v*k+l.q*t=m := by unfold t;linear_combination m*det-l.v*v
  have p : 0 < (n:ℤ) := by exact_mod_cast s.1
  let i := (t%n).toNat
  have r : i < n := by
    have z := Int.emod_lt_of_pos t p
    omega
  have y : (i:ℤ) ≡ t [ZMOD n] := by
    rw [show (i:ℤ)=t%n from Int.toNat_of_nonneg (Int.emod_nonneg t p.ne')]
    exact Int.mod_modEq _ _
  have e := model_mod c ((Int.mod_modEq (l.u*k) n).add ((Int.mod_modEq l.p n).mul y))
    ((Int.mod_modEq (l.v*k) n).add ((Int.mod_modEq l.q n).mul y))
  rw [a,b,h] at e
  have j := of_decide_eq_true (take s.2 r)
  unfold Int.ModEq at e
  rw [Int.zero_emod] at e
  exact j e


def passed (c : Cubic) (r : ℕ) (l : Line) (code : ℕ) :=
  let t := orient l
  decide (t.u*t.q-t.v*t.p=1) && batch (fun i ↦ avoid c t i (digit code i)) (r+1)

theorem separated {code : ℕ} (s : passed c r l code=true) (h : eval c x m=0)
    (v : 0 ≤ x*l.q-m*l.p ∧ x*l.q-m*l.p ≤ (r:ℤ)) : False := by
  simp only [passed,Bool.and_eq_true,decide_eq_true_eq] at s
  let i := (x*l.q-m*l.p).toNat
  have a := take s.2 (i:=i) (by unfold i;omega)
  apply disjoint s.1 a h
  rw [(basic l).1,(basic l).2,show (i:ℤ)=x*l.q-m*l.p by unfold i;omega]


theorem trapped {a d p q t : ℤ} (b : close a d x m r) (dp : 0 < d) (mp : 0 < m)
    (qp : 0 < q) (g : q ≤ m) (y : m < t) (s : |a*q-d*p| * t ≤ d) :
    0 ≤ x*q-m*p ∧ x*q-m*p ≤ (r:ℤ) := by
  have h : |a*q-d*p| * m < d := by
    rcases (abs_nonneg (a*q-d*p)).eq_or_lt with z|z
    · rwa [← z,zero_mul]
    exact (mul_lt_mul_of_pos_left y z).trans_le s
  rw [← abs_of_pos mp] at h
  rw [← abs_mul,abs_lt] at h
  have u := mul_pos b.1 qp
  have v := mul_le_mul_of_nonneg_right g b.1.le
  have i : -1 < x*q-m*p := by
    apply lt_of_mul_lt_mul_left _ dp.le
    linarith only [h.1,u]
  have j : x*q-m*p < (r:ℤ)+1 := by
    apply lt_of_mul_lt_mul_left _ dp.le
    linarith only [h.2,v,b.2]
  omega

variable {a d i j : ℤ}

def later (a d : ℤ) (l : Line) : Line :=
  let v := |a*l.v-d*l.u| / |a*l.q-d*l.p|
  ⟨v*l.p+l.u,v*l.q+l.v,l.p,l.q⟩

def walk (c : Cubic) (r : ℕ) (a d k : ℤ) : ℤ → Line → List ℕ → Bool
  | i, _, [] => decide (k ≤ i)
  | i, l, v::vs =>
    let f := later a d l
    decide (0 < l.q ∧ l.q ≤ i ∧ |a*l.q-d*l.p| * f.q ≤ d) &&
      passed c r l v && walk c r a d k f.q f vs

def Strip (c : Cubic) (r : ℕ) (a d i j : ℤ) : Prop :=
  ∀ x m, eval c x m=0 → close a d x m r → 0 < d → 0 < m → i ≤ m → j ≤ m

theorem before {rs : List ℕ} {p : Line} (f : walk c r a d j i p rs=true) : Strip c r a d i j := by
  intro x m h w dp mp y
  induction rs generalizing i p with
  | nil =>
    simp only [walk,decide_eq_true_eq] at f
    exact f.trans y
  | cons b rs ih =>
    simp only [walk,Bool.and_eq_true,decide_eq_true_eq] at f
    obtain ⟨⟨⟨l,u,b⟩,s⟩,g⟩ := f
    apply ih g
    by_contra! t
    exact separated s h (trapped w dp mp l (u.trans y) t b)

theorem follow (f : Strip c r a d i j) (g : Strip c r a d j k) : Strip c r a d i k :=
  fun x m h w dp mp y ↦ g x m h w dp mp (f x m h w dp mp y)


end A366724.Tube
#print axioms A366724.Tube.before
#print axioms A366724.Tube.follow
