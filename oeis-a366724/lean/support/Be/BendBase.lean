import LastJump
namespace A366724.Bend
open Quartic
variable {x y v m K k j i a b n : ℕ} {u : ℕ → ℕ}

def stamp (x : ℕ) := 24*(x+1)
def err (v : ℕ) := 96+12*v*(v+1)
def core (k : ℕ) : ℤ := (k:ℤ)^2+k-7

theorem curve (k : ℕ) : P k = core k^2+96*k-121 := by
  unfold core P
  ring

theorem parity (k : ℕ) : Odd (core k) := by
  have t : Even (k*(k+1)) := by simp [Nat.even_mul,Nat.even_add_one];exact Nat.even_or_odd k
  obtain ⟨d,h⟩ := t
  have w := Int.ofNat_inj.mpr h
  push_cast at w
  refine ⟨(d:ℤ)-4,?_⟩
  unfold core
  linarith only [w]

theorem outer (h : 3 ≤ k) : (k:ℤ)^4 ≤ P k ∧ P (k+1) ≤ ((k:ℤ)+2)^4 := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
  unfold P
  constructor <;> rw [← sub_nonneg] <;> push_cast <;> ring_nf <;> positivity

theorem box (hv : 3 ≤ v) (p : Cross.located v x k) :
    k^4 ≤ stamp x ∧ stamp x < (k+2)^4 := by
  have a := (Local.as_pos p).2.1
  have g := outer (hv.trans a)
  have e := Cross.enclosure p
  unfold stamp
  exact_mod_cast (show (k:ℤ)^4 ≤ 24*((x:ℤ)+1) ∧ 24*((x:ℤ)+1)<((k:ℤ)+2)^4 by omega)

theorem side (hv : 3 ≤ v) (p : Cross.located v x k) :
    core k^2 ≤ stamp x ∧ (stamp x:ℤ) ≤ core k^2+err v*(k:ℤ) := by
  have a := (Local.as_pos p).2.1
  have e := Rigid.slot_cap (by omega : 2 ≤ v) p
  unfold stamp err
  push_cast
  constructor <;> linarith only [curve k,Rigid.upper_W v k,e.1,e.2,
    show (3:ℤ) ≤ k by omega]

theorem subscale (f : a*i ≤ b*j) (size : a ≤ b) (x m : ℕ) :
    a*stamp (x+i*m) ≤ b*stamp (x+j*m) := by
  unfold stamp
  linarith only [Nat.mul_le_mul_right m f,Nat.mul_le_mul_right x size,size]

theorem compare (hv : 3 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1))
    (jv : j ≤ v+1) (a0 : 1 ≤ a) (size : a ≤ b) (many : a*(v+1) ≤ b*j) :
    a*K^4 < b*(u j+2)^4 := by
  have l := (box hv (p _ le_rfl)).1
  have h := (box hv (p j jv)).2
  rw [← e] at l
  exact lt_of_le_of_lt ((Nat.mul_le_mul_left a l).trans (subscale many size x m))
    (Nat.mul_lt_mul_of_pos_left h (by omega))

theorem total (hv : 3 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1))
    (i : ℕ) (hi : i ≤ v+1) : i*K ≤ (v+1)*(u i+2) := by
  by_cases h : K ≤ u i+2
  · exact Nat.mul_le_mul hi h
  by_cases lo : i=0
  · simp [lo]
  have big := compare hv p e hi (a:=i) (b:=v+1) (by omega) hi (mul_comm i _).le
  have r := Nat.mul_le_mul_left ((v+1)*(u i+2)) (Nat.pow_le_pow_left (le_of_not_ge h) 3)
  apply Nat.le_of_mul_le_mul_right _ (show 0 < K^3 from pow_pos (by omega) _)
  linarith only [r,big]

end A366724.Bend
#print axioms A366724.Bend.parity
#print axioms A366724.Bend.box
#print axioms A366724.Bend.side
#print axioms A366724.Bend.total
