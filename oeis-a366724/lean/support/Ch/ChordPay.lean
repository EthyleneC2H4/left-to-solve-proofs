import ChordLimits
namespace A366724.Chord

def bulk (i s : ℤ) : Form :=
  ⟨6*i^2*s,12*s-4*i^3-12*s^2,0,
    4*i^3*s+18*i^2*s-12*s^3-12*s^2,
    16*s^3-i^4-6*i^3-12*i*s^2+8*s,
    i^4*s+6*i^3*s-i^2*s-12*i*s^3-12*i*s^2+8*s^4+16*s^2⟩

def hit (k d A B X Y i s t z : ℤ) : Prop :=
  evaluate k d A B i s t ∧
  24*d^2*z = X*i + Y*i^2 + (bulk i s).val k d +
    24*s^2*t + s*(-A+i*B)

def floorD (q : Sector) := 560*q.l/100

theorem initial {q : Sector} {k d : ℤ} (r : Within q k d) : floorD q ≤ d := by
  have l := r.l0
  have p := mul_le_mul_of_nonneg_left r.large (show 0 ≤ q.l by omega)
  rw [mul_comm q.l] at p
  unfold floorD
  have := r.low
  omega

def right (q : Sector) (s w m : ℤ) :=
  max 0 (m*(floorD q+s)+w*s^2)-max 0 m*floorD q

def pay (q : Sector) (i s w m : ℤ) :=
  ((bulk i s).times w).plus (((offset i s).times m).plus
    (panel i s (max 0 m) (right q s w m)))

variable {q : Sector} {k d A B X Y i s t z : ℤ}

theorem cover {v a r : ℤ} (l : r ≤ d) :
    0 ≤ max 0 a*d+(max 0 (a*r+v)-max 0 a*r) ∧
    a*d+v ≤ max 0 a*d+(max 0 (a*r+v)-max 0 a*r) := by
  have f := mul_nonneg (le_max_left (0:ℤ) a) (sub_nonneg.mpr l)
  have g := mul_le_mul_of_nonneg_right (le_max_right (0:ℤ) a) (sub_nonneg.mpr l)
  constructor
  · linarith only [f,le_max_left (0:ℤ) (a*r+v)]
  · linarith only [g,le_max_right (0:ℤ) (a*r+v)]

theorem payment (r : Within q k d) (w m : ℤ) (h : hit k d A B X Y i s t z) :
    24*d^2*(w*z) ≤ (pay q i s w m).val k d +
      X*(w*i)+Y*(w*i^2) + (-A)*(w*s+m) + B*(i*(w*s+m)) := by
  obtain ⟨⟨t0,th,_,e⟩,eq⟩ := h
  have z' : 0 ≤ max 0 m*d + right q s w m ∧
      m*(d+s)+w*s^2 ≤ max 0 m*d+right q s w m := by
    have f := cover (v:=m*s+w*s^2) (a:=m) (initial r)
    unfold right
    rw [show m*(d+s)+w*s^2=m*d+(m*s+w*s^2) by ring,
      show m*(floorD q+s)+w*s^2=m*floorD q+(m*s+w*s^2) by ring]
    exact f
  have b := mul_le_mul z'.2 th t0 z'.1
  rw [pay,Form.val_plus,Form.val_times,Form.val_plus,Form.val_times,panel_eq]
  linarith only [b,congrArg (fun v : ℤ ↦ w*v) eq,congrArg (fun v : ℤ ↦ m*v) e]

end A366724.Chord
#print axioms A366724.Chord.payment
