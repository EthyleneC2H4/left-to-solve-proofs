import ChordForm
namespace A366724.Chord
namespace Form

def negOn (p : Form) (q : Sector) :=
  p.peak q.l q.l < 0 ∧ p.peak q.l q.h < 0 ∧ p.peak q.h q.h < 0

def lim (p : Form) (x y : ℤ) := 100000*p.peak x y / zone x y
def upper (p : Form) (q : Sector) :=
  1 + max (p.lim q.l q.l) (max (p.lim q.l q.h) (p.lim q.h q.h))

variable {q : Sector} {p : Form} {k d : ℤ}

theorem neg (r : Within q k d) (h : negOn p q) : p.val k d < 0 := by
  have a := blend (p:=p) (n:=0) r (by decide : (0:ℤ) < 1)
    (by simpa using h.1) (by simpa using h.2.1) (by simpa using h.2.2)
  simpa using a

theorem upper_sound (p : Form) (r : Within q k d) :
    100000*p.val k d < 24*d^2 * p.upper q := by
  have one (x y : ℤ) (hx : 0 < x) (hy : 0 < y) (t : lim p x y < p.upper q) :
      100000*p.peak x y < p.upper q * zone x y := by
    exact (Int.ediv_lt_iff_lt_mul (by unfold zone;positivity : 0 < zone x y)).mp t
  have l := r.l0
  have u := r.lh
  have a : 0 < q.l := by omega
  have b : 0 < q.h := by omega
  rw [mul_right_comm (24:ℤ)]
  exact blend r (by decide : (0:ℤ)<100000)
    (one _ _ a a (by unfold upper;omega)) (one _ _ a b (by unfold upper;omega))
    (one _ _ b b (by unfold upper;omega))

end Form

def offset (i s : ℤ) : Form :=
  ⟨6*i^2,-24*s,24*s,18*i^2+4*i^3-12*s-12*s^2,
    -12*i-24*i*s+24*s^2+24,
    i^4+6*i^3-i^2+8*s^3-12*i*s^2-(12*i+8)*s+24*s⟩

def panel (i s p r : ℤ) : Form := ⟨0,24*p,-24*p,24*r,24*((i-s)*p-r),24*(i-s)*r⟩

theorem panel_eq (i s p r k d : ℤ) :
    (panel i s p r).val k d=24*(p*d+r)*(k-d+i-s) := by
  unfold panel Form.val
  ring

def roof (i s : ℤ) := (offset i s).plus (panel i s 1 s)
def low (q : Sector) (i s : ℤ) := -(((offset i s).times (-1)).upper q)
def up (q : Sector) (i s : ℤ) := (roof i s).upper q

def evaluate (k d A B i s t : ℤ) : Prop :=
  0 ≤ t ∧ t ≤ k-d+i-s ∧ 0 < d+s ∧
  A-i*B=(offset i s).val k d + 24*(d+s)*t

variable {q : Sector} {k d A B i s t : ℤ}
theorem limits (r : Within q k d) (h : evaluate k d A B i s t) :
    24*d^2 * low q i s < 100000*(A-i*B) ∧ 100000*(A-i*B) < 24*d^2 * up q i s := by
  obtain ⟨a,b,c,e⟩ := h
  constructor
  · have w := ((offset i s).times (-1)).upper_sound r
    rw [Form.val_times] at w
    unfold low
    linarith only [w,e,mul_nonneg c.le a]
  have w := (roof i s).upper_sound r
  change 100000*(A-i*B) < 24*d^2*(roof i s).upper q
  have l : (roof i s).val k d=(offset i s).val k d + 24*(d+s)*(k-d+i-s) := by
    rw [roof,Form.val_plus,panel_eq,one_mul]
  linarith only [w,l,e,mul_le_mul_of_nonneg_left b c.le]

end A366724.Chord
#print axioms A366724.Chord.Form.neg
#print axioms A366724.Chord.limits
