import MoveBase
namespace A366724.Moving

def mass : Vec → ℕ
  | [] => 0
  | c::p => c.natAbs + mass p

def cost : Block → ℕ
  | [] => 0
  | c::p => mass c + cost p

def fits (r : ℕ) : ℕ → Block → Bool
  | _,[] => true
  | 0,c::p => decide (c.length ≤ r+1) && p.isEmpty
  | d+1,c::p => decide (c.length ≤ r+(d+1)+1) && fits r d p

variable {a h u r d : ℕ}

theorem vec_le (ha : 1 ≤ a) {p : Vec} (ok : p.length ≤ d+1) :
    (ev a p).natAbs ≤ mass p*a^d := by
  induction p generalizing d with
  | nil => simp [mass,ev]
  | cons c p ih =>
    rw [List.length_cons] at ok
    cases d with
    | zero =>
      obtain rfl : p=[] := List.length_eq_zero_iff.mp (by omega)
      simp [mass,ev]
    | succ d =>
      rw [ev,mass,add_mul]
      apply (Int.natAbs_add_le _ _).trans
      rw [Int.natAbs_mul,Int.natAbs_natCast]
      apply Nat.add_le_add (Nat.le_mul_of_pos_right _ (pow_pos ha _))
      exact (Nat.mul_le_mul_left a (ih (d:=d) (by omega))).trans_eq (by ring)

theorem coeff_le (ha : 1 ≤ a) (ah : a ≤ h) {p : Vec} (ok : p.length ≤ r+d+1) :
    (ev a p).natAbs ≤ mass p*a^r*h^d := by
  apply (vec_le ha ok).trans
  rw [pow_add,← mul_assoc]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left ah _)

theorem block_le (ha : 1 ≤ a) (ah : a ≤ h) {p : Block} (ok : fits r d p) :
    (val a h p).natAbs ≤ cost p*a^r*h^d := by
  induction p generalizing d with
  | nil => simp [val,cost]
  | cons c p ih =>
    cases d with
    | zero =>
      simp only [fits,Bool.and_eq_true,decide_eq_true_eq,List.isEmpty_iff] at ok
      rw [ok.2]
      simpa [val,cost] using vec_le ha ok.1
    | succ d =>
      rw [fits,Bool.and_eq_true,decide_eq_true_eq] at ok
      rw [val,cost,add_mul,add_mul]
      apply (Int.natAbs_add_le _ _).trans
      rw [Int.natAbs_mul,Int.natAbs_natCast]
      apply Nat.add_le_add (coeff_le ha ah ok.1)
      exact (Nat.mul_le_mul_left h (ih ok.2)).trans_eq (by ring)

theorem piece_le (ha : 1 ≤ a) (ah : a ≤ h) (hu : u ≤ 2*h) {p : Block}
    (ok : fits r d p) (j : ℕ) :
    (val a h p*(u:ℤ)^j).natAbs ≤ (cost p*2^j)*a^r*h^(d+j) := by
  rw [Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_natCast]
  exact (Nat.mul_le_mul (block_le ha ah ok) (Nat.pow_le_pow_left hu j)).trans_eq
    (by rw [mul_pow,pow_add]; ring)

namespace Form
def weight (p : Form) := cost p.w + cost p.x*2 + cost p.y*2^2 + cost p.z*2^3
def valid (r d : ℕ) (p : Form) :=
  ((fits r (d+3) p.w && fits r (d+2) p.x) && fits r (d+1) p.y) && fits r d p.z

theorem bound (ha : 1 ≤ a) (ah : a ≤ h) (hu : u ≤ 2*h) {p : Form}
    (ok : valid r d p) :
    (p.atPt a h u).natAbs ≤ p.weight*a^r*h^(d+3) := by
  simp only [valid,Bool.and_eq_true] at ok
  have x := piece_le ha ah hu ok.1.1.2 1
  rw [pow_one,pow_one] at x
  have y := piece_le ha ah hu ok.1.2 2
  have z := piece_le ha ah hu ok.2 3
  simp only [atPt,weight,add_mul]
  apply (Int.natAbs_add_le _ _).trans
  apply Nat.add_le_add _ z
  apply (Int.natAbs_add_le _ _).trans
  apply Nat.add_le_add _ y
  exact (Int.natAbs_add_le _ _).trans (Nat.add_le_add (block_le ha ah ok.1.1.1) x)

end Form
end A366724.Moving
#print axioms A366724.Moving.Form.bound
