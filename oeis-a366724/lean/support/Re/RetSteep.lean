import RetSeen
namespace A366724.Return
open Local Quartic Rigid
variable {x v m K n a b i j : ℕ} {u : ℕ → ℕ}

namespace Segment
variable (p : Segment K v x m u)
include p

theorem quick : W v (K-1) < 24*(m:ℤ) := by
  have l := p.big
  have vk := p.short
  have t := p.min_step
  have z := upper_W v (K-1)
  have g := mul_le_mul (show 25*(v:ℤ) ≤ 9*K by omega)
    (show 100*((v:ℤ)+1) ≤ 37*K by omega) (by positivity) (by positivity)
  have d := mul_le_mul_of_nonneg_left g (Int.natCast_nonneg K)
  have b : (2048:ℤ) ≤ K := by omega
  have e := mul_le_mul_of_nonneg_right b (Int.natCast_nonneg K)
  have f := mul_le_mul_of_nonneg_right b (sq_nonneg (K:ℤ))
  unfold gap P at t
  rw [Nat.cast_sub (by omega : 1 ≤ K)] at t z
  push_cast at t z
  linarith only [t,z,d,b,e,f,Int.natCast_nonneg v,sq_nonneg (v:ℤ)]

theorem inc (h : i < j) (last : j+1 ≤ v) : u i < u j := by
  have g := p.step
  have a := p.seen i (by omega)
  have b := p.seen j last
  have t := Nat.mul_le_mul_right m h
  rw [Nat.succ_mul] at t
  have le := Cross.phase_order a b (by omega)
  by_contra! bad
  have low := (Cross.enclosure a).1
  have hi := (slot_cap p.low b).2
  rw [le.antisymm bad] at low
  have cap := W_mono v (show u j ≤ K-1 by have := p.earlier j last;omega)
  push_cast at hi low
  have t1 := Int.ofNat_le.mpr t
  push_cast at t1
  linarith only [t1,cap,p.quick,low,hi]

theorem third (sm : 2*(v+4)^2 < K) : False := by
  have vb := p.many
  have h := p.big
  let j := v-4
  have jv : j+4=v := by unfold j;omega
  have a := p.tall (i:=j+1) (by omega) (by omega) sm
  have l : 4*v ≤ u (j+1) := by
    have t : 12*v ≤ v^2 := by linarith only [Nat.mul_le_mul_left v vb]
    omega
  have w := Bend.fourth p.low (p.seen j (by omega)) (p.seen (j+1) (by omega))
    (p.seen (j+2) (by omega)) (p.seen (j+3) (by omega))
    (by ring) (by ring) (p.inc (by omega) (by omega))
    (p.inc (by omega) (by omega)) (p.inc (by omega) (by omega)) l a
  have fit (i : ℕ) (lo : j ≤ i) (hi : i+1 ≤ v) :=
    Bend.around h (by linarith only [sm,Nat.zero_le v] : 2*(v+2)^2 < K) (by omega)
      (p.sizeable hi (by omega)) (p.seen i hi)
  have t := Bend.growth (n:=j+3) (m:=m) (d:=x+(j+3)*m) (by omega) (by omega)
    (by ring) (by ring) (by ring)
    (fit j le_rfl (by omega)) (fit (j+1) (by omega) (by omega)) (fit (j+2) (by omega) (by omega))
    (fit (j+3) (by omega) (by omega)) w
  have lt := p.earlier (i:=j+3) (by omega)
  have bound : 9*(j+3)^3 < 80*v^2 := by linarith only [t,lt,p.charge]
  rw [← jv] at bound
  obtain ⟨z,ze⟩ := Nat.exists_eq_add_of_le (show 8 ≤ j by omega)
  rw [ze] at bound
  linarith only [bound,Nat.zero_le z,Nat.zero_le (z^2),Nat.zero_le (z^3)]

end Segment
end A366724.Return
#print axioms A366724.Return.Segment.inc
#print axioms A366724.Return.Segment.third
