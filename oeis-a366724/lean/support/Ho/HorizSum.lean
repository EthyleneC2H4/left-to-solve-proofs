import HorizPay
namespace A366724.Horizontal

abbrev Cells := List (ℤ × ℤ)
abbrev Func := ℤ → ℤ

def tot (f : ℤ → ℤ → ℤ) : Cells → ℤ
  | [] => 0
  | (i,s)::xs => f i s+tot f xs

structure Dual where
  q : ℤ
  axis : ℤ
  lam : Func

def pol (q : Sector) (w : Func) (u : Dual) : Cells → Form
  | [] => .null
  | (i,s)::xs => (pay q i s (u.q*w i) (u.lam i)).plus (pol q w u xs)

def cash (w : Func) (u : Dual) (i s : ℤ) := u.q*w i*s+u.lam i
def finalForm (q : Sector) (w : Func) (u : Dual) (n : ℤ) (l : Cells) : Form :=
  ((pol q w u l).times 10000).plus
    ⟨24*(q.hi*max 0 u.axis+q.lo*min 0 u.axis),0,-240000*u.q*n,0,0,0⟩

def Valid (q : Sector) (w : Func) (u : Dual) (n : ℤ) (l : Cells) :=
  0 < u.q ∧ tot (fun i _ ↦ w i*i) l = 0 ∧
    tot (cash w u) l = 0 ∧ tot (fun i s ↦ i*cash w u i s) l = u.axis ∧
    (finalForm q w u n l).negOn q

variable {k d A B X Y n : ℤ} {q : Sector} {l : Cells} {w t z : Func} {u : Dual}

def actual (k d A B X Y : ℤ) (t z : Func) (l : Cells) :=
  ∀ y ∈ l, hit k d A B X Y y.1 y.2 (t y.1) (z y.1)

theorem total_pay (p : Within q k d) (h : actual k d A B X Y t z l) (w : Func) (u : Dual) :
    24*d^2*u.q*tot (fun i _ ↦ w i*z i) l ≤
      (pol q w u l).val k d + (X*u.q)*tot (fun i _ ↦ w i*i) l +
        (Y*u.q)*tot (fun i _ ↦ w i*i^2) l + (-A)*tot (cash w u) l +
        B*tot (fun i s ↦ i*cash w u i s) l := by
  induction l with
  | nil => simp [pol,tot,Form.val_null]
  | cons y l ih =>
    obtain ⟨i,s⟩ := y
    have h₁ := h (i,s) (by simp)
    change hit k d A B X Y i s (t i) (z i) at h₁
    have a := payment p (u.q*w i) (u.lam i) h₁
    have b := ih (fun y hy ↦ h y (List.mem_cons_of_mem _ hy))
    simp only [tot,pol,Form.val_plus]
    unfold cash at b ⊢
    linarith only [a,b]

theorem axis_bound (lo : 24*(q.lo:ℤ)*k^2 ≤ 10000*B)
    (hi : 10000*B ≤ 24*(q.hi:ℤ)*k^2) (a : ℤ) :
    10000*B*a ≤ 24*(q.hi*max 0 a+q.lo*min 0 a)*k^2 := by
  rcases le_total 0 a with e|e
  · rw [max_eq_right e,min_eq_left e]
    linarith only [mul_le_mul_of_nonneg_right hi e]
  rw [max_eq_left e,min_eq_right e]
  linarith only [mul_le_mul_of_nonpos_right lo e]

theorem strict (p : Within q k d) (h : actual k d A B X 0 t z l)
    (lo : 24*(q.lo:ℤ)*k^2 ≤ 10000*B) (hi : 10000*B ≤ 24*(q.hi:ℤ)*k^2)
    (ok : Valid q w u n l) : tot (fun i _ ↦ w i*z i) l < n := by
  obtain ⟨u0,first,r,s,cap⟩ := ok
  have cost := total_pay p h w u
  rw [first,r,s] at cost
  have c := Form.neg p cap
  rw [finalForm,Form.val_plus,Form.val_times] at c
  simp only [Form.val] at c cost
  have d0 : 0 < d := by
    have a := mul_pos (show 0 < q.l by have := p.l0;omega) (show 0 < k by have := p.large;omega)
    have := p.low
    omega
  apply lt_of_mul_lt_mul_left _ (by positivity : 0 ≤ 240000*d^2*u.q)
  linarith only [cost,c,axis_bound lo hi u.axis]

theorem deny (p : Within q k d) (h : actual k d A B X 0 t z l)
    (lo : 24*(q.lo:ℤ)*k^2 ≤ 10000*B) (hi : 10000*B ≤ 24*(q.hi:ℤ)*k^2)
    {v : Dual} (a : Valid q w u n l) (b : Valid q (fun i ↦ -w i) v (1-n) l) : False := by
  have x := strict p h lo hi a
  have y := strict p h lo hi b
  have e (g : Cells) : tot (fun i _ ↦ -w i*z i) g= -tot (fun i _ ↦ w i*z i) g := by
    induction g with
    | nil => simp [tot]
    | cons y g ih => rcases y with ⟨j,r⟩;rw [tot,tot,ih];ring
  rw [e] at y
  omega

end A366724.Horizontal
#print axioms A366724.Horizontal.total_pay
#print axioms A366724.Horizontal.deny
