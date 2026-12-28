import MoveBase
namespace A366724.Moving

def shift (d : ℤ) : Vec → Vec
  | [] => []
  | c::l => let v := shift d l
            add [c] (add (mul d v) (0::v))

theorem ev_shift (a d : ℤ) (p : Vec) : ev a (shift d p)=ev (a+d) p := by
  induction p with
  | nil => rfl
  | cons c q ih =>
    simp only [shift,ev_add,ev,ev_mul,ih]
    ring

def green : Vec → Bool
  | [] => false
  | c::l => decide (0<c) && l.all (fun t ↦ decide (0≤t))

theorem nonneg {p : Vec} {a : ℤ} (ha : 0≤a)
    (hp : p.all (fun t ↦ decide (0≤t))) : 0 ≤ ev a p := by
  induction p with
  | nil => exact le_rfl
  | cons c p ih =>
    simp only [List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at hp
    exact add_nonneg hp.1 (mul_nonneg ha (ih hp.2))

theorem green_shift {p : Vec} {a d : ℤ} (ha : d≤a) (hp : green (shift d p)) :
    0 < ev a p := by
  rw [← sub_add_cancel a d,← ev_shift]
  cases t : shift d p with
  | nil => simp [t,green] at hp
  | cons c l =>
    simp only [t,green,Bool.and_eq_true,decide_eq_true_eq] at hp
    exact add_pos_of_pos_of_nonneg hp.1 (mul_nonneg (by omega) (nonneg (by omega) hp.2))

def bright (p : Block) := !p.isEmpty && p.all (fun q ↦ green (shift 2 q))

theorem bright_pos {p : Block} {a h : ℤ} (ha : 2≤a) (hh : 1≤h) (hp : bright p) :
    0 < val a h p := by
  have low : 0 ≤ h := by omega
  induction p with
  | nil => simp [bright] at hp
  | cons q p ih =>
    rw [bright,Bool.and_eq_true] at hp
    have ok := hp.2
    rw [List.all_cons,Bool.and_eq_true] at ok
    rw [val]
    refine add_pos_of_pos_of_nonneg (green_shift ha ok.1) (mul_nonneg low ?_)
    cases p with
    | nil => exact le_rfl
    | cons t p => exact (ih (by rw [bright,Bool.and_eq_true]; exact ⟨by rfl,ok.2⟩)).le

theorem ev_block (a h : ℤ) (p : Block) :
    ev h (p.map (ev a))=val a h p := by
  induction p with
  | nil => rfl
  | cons q p ih => rw [List.map_cons,ev,val,ih]

def dark (p : Block) := green (shift 1 (mul (-1) (p.map (ev 1))))

theorem dark_neg {p : Block} {h : ℤ} (hh : 1 ≤ h) (hp : dark p) :
    val 1 h p < 0 := by
  have t := green_shift hh hp
  rw [ev_mul,ev_block] at t
  omega

namespace Form
def sign (p : Form) :=
  (((bright p.w && bright p.x) && bright p.y) && bright p.z) &&
  (((dark p.w && dark p.x) && dark p.y) && dark p.z)

theorem ne {p : Form} (ok : p.sign) {a h u : ℤ} (ha : 1≤a) (hh : 1≤h) (hu : 1≤u) :
    p.atPt a h u ≠ 0 := by
  have up : 0 < u := by omega
  simp only [sign,Bool.and_eq_true] at ok
  unfold atPt
  rcases eq_or_lt_of_le ha with e|e
  · subst a
    obtain ⟨⟨⟨w,x⟩,y⟩,z⟩ := ok.2
    have t := dark_neg hh w
    have t1 := mul_neg_of_neg_of_pos (dark_neg hh x) up
    have t2 := mul_neg_of_neg_of_pos (dark_neg hh y) (pow_pos up 2)
    have t3 := mul_neg_of_neg_of_pos (dark_neg hh z) (pow_pos up 3)
    omega
  obtain ⟨⟨⟨w,x⟩,y⟩,z⟩ := ok.1
  have a2 : 2 ≤ a := by omega
  have t := bright_pos a2 hh w
  have t1 := mul_pos (bright_pos a2 hh x) up
  have t2 := mul_pos (bright_pos a2 hh y) (pow_pos up 2)
  have t3 := mul_pos (bright_pos a2 hh z) (pow_pos up 3)
  omega

end Form
end A366724.Moving
#print axioms A366724.Moving.Form.ne
