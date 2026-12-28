import EndsSlope
import EndsForm

namespace A366724.LastFour
open Depot

def center (b : ℕ) : ℤ := 2*(b:ℤ)+1
def cutoff (r : ℕ) := 3*r*(r+1)

structure Lens (r d b : ℕ) : Prop where
  rp : 1 ≤ r
  dp : 1 ≤ d
  inside : r+d < b
  above : -(center b)^2 < 2*R r d (center b)
  below : 2*R r d (center b) < (center b)^2

variable {r d b t v : ℕ}

theorem cap1 {r y : ℤ} (hr : 1 ≤ r) (h : 2*(3*r*(r+1)+1)+1 ≤ y) :
    2*R r 1 y ≤ -y^2 := by
  obtain ⟨t,ht,rfl⟩ := exists_nonneg_add_of_le h
  obtain ⟨s,hs,rfl⟩ := exists_nonneg_add_of_le hr
  unfold R G V W X Z
  rw [← sub_nonneg]
  ring_nf
  positivity

theorem cap5 {r y : ℤ} (hr : 1 ≤ r) (h : 12*r+3 ≤ y) :
    2*R r (5*r) y ≤ -y^2 := by
  obtain ⟨t,ht,rfl⟩ := exists_nonneg_add_of_le h
  obtain ⟨s,hs,rfl⟩ := exists_nonneg_add_of_le hr
  unfold R G V W X Z
  rw [← sub_nonneg]
  ring_nf
  positivity

theorem cap9 {r y : ℤ} (hr : 1 ≤ r) (h : 18*r ≤ y) :
    2*R r r y ≤ -y^2 := by
  obtain ⟨t,ht,rfl⟩ := exists_nonneg_add_of_le h
  obtain ⟨s,hs,rfl⟩ := exists_nonneg_add_of_le hr
  unfold R G V W X Z
  rw [← sub_nonneg]
  ring_nf
  positivity

namespace Lens
variable (f : Lens r d b)
include f

theorem earlier (hv : v ≤ d) : -(center b)^2 < 2*R r v (center b) := by
  have c := f.inside
  have l := floor_order (by omega : 1 ≤ b-(r+d)) (by omega : b-(r+d) ≤ b-(r+v))
  have t := f.above
  unfold center at t ⊢
  rw [relation c] at t
  rw [relation (by omega : r+v < b)]
  omega

theorem height : b ≤ cutoff r := by
  by_contra! z
  have q := f.earlier f.dp
  rw [Nat.cast_one] at q
  unfold cutoff at z
  have y : 2*(3*(r:ℤ)*(r+1)+1)+1 ≤ center b := by
    have h := Int.ofNat_lt.mpr z
    push_cast at h
    unfold center
    omega
  exact q.not_ge (cap1 (by have := f.rp;omega) y)

theorem ratio : d < 5*r := by
  by_contra! z
  have q := f.earlier z
  rw [Nat.cast_mul,Nat.cast_ofNat] at q
  exact q.not_ge (cap5 (by have := f.rp;omega) (by have := f.inside;unfold center;omega))

theorem small (h : 9*r ≤ b) : d < r := by
  by_contra! z
  exact (f.earlier z).not_ge
    (cap9 (by have := f.rp;omega) (by unfold center;omega))

theorem last (k : 50000 < b+r) : 129 ≤ r := by
  have t := f.height
  unfold cutoff at t
  by_contra! z
  have v := Nat.mul_le_mul (show 3*r ≤ 3*128 by omega) (show r+1 ≤ 129 by omega)
  omega

end Lens
end A366724.LastFour
#print axioms A366724.LastFour.Lens.height
#print axioms A366724.LastFour.Lens.ratio
#print axioms A366724.LastFour.Lens.small
