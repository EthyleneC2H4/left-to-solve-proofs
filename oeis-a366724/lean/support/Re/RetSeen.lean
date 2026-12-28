import RetFactor
import TrioSamples

namespace A366724.Return
open Local Quartic
variable {x v m K n a b i j : ℕ} {u : ℕ → ℕ}

structure Segment (K v x m : ℕ) (u : ℕ → ℕ) : Prop extends Old K v x m where
  short : 25*v ≤ 9*K
  seen : ∀ i, i+1 ≤ v → Cross.located v (x+i*m) (u i)
  earlier : ∀ i, i+1 ≤ v → u i < K

namespace Old
theorem prepare (p : Old K v x m) (s : 25*v ≤ 9*K) :
    ∃ u, Segment K v x m u := by
  have hits (i : ℕ) (hi : i+1 ≤ v) :
      ∃ a, Cross.located v (x+i*m) a ∧ a < K := by
    have w := Nat.mul_le_mul_right m (show i ≤ v-1 by omega)
    exact p.hit (by have := p.middle s;omega)
  classical
  let u (i : ℕ) := if h : i+1 ≤ v then (hits i h).choose else 0
  refine ⟨u,p,s,?_,?_⟩
  · intro i h
    simpa only [u,dif_pos h] using (hits i h).choose_spec.1
  intro i h
  simpa only [u,dif_pos h] using (hits i h).choose_spec.2
end Old

namespace Segment
variable (p : Segment K v x m u)
include p

theorem many : 12 ≤ v := by
  by_contra! h
  have z := Nat.pow_le_pow_left (show v ≤ 11 by omega) 2
  have a := p.big
  have b := p.charge
  norm_num at z
  omega

theorem ceiling (hi : i+1 ≤ v) :
    i*K^4 < (v+1)*(u i+2)^4 := by
  have l := (Trio.any_box (show 2 ≤ v from p.low) (p.seen i hi)).2
  have endpt : K^4 ≤ Bend.stamp (x+(v+1)*m) := by
    have b := p.big
    have g := (Bend.outer (by omega : 3 ≤ K)).1
    rw [start_agree (by omega)] at g
    have w := p.last
    have z : (K:ℤ)^4 ≤ 24*((x:ℤ)+(v+1:ℤ)*m+1) := by
      have t := Int.ofNat_le.mpr w
      push_cast at t
      linarith only [t,g]
    unfold Bend.stamp
    exact_mod_cast z
  have w := Bend.subscale (mul_comm i (v+1)).le (by omega) x m
  exact lt_of_le_of_lt ((Nat.mul_le_mul_left _ endpt).trans w)
    (Nat.mul_lt_mul_of_pos_left l (by omega))

theorem portion (hi : i+1 ≤ v) : i*K ≤ (v+1)*(u i+2) := by
  by_cases h : K ≤ u i+2
  · exact Nat.mul_le_mul (by omega) h
  have w := p.ceiling hi
  have z := Nat.mul_le_mul_left ((v+1)*(u i+2)) (Nat.pow_le_pow_left (le_of_not_ge h) 3)
  apply Nat.le_of_mul_le_mul_right _ (show 0 < K^3 from pow_pos (by omega) _)
  linarith only [z,w]

theorem large_end (hi : i+1 ≤ v) (lo : 4*(v+1) ≤ 5*i) :
    23*K ≤ 25*u i := by
  by_contra! small
  have b := p.big
  have w := p.ceiling hi
  have e := Nat.mul_le_mul_right (K^4) lo
  have a := Nat.pow_le_pow_left (show 15*(u i+2) ≤ 14*K by omega) 4
  have d := Nat.mul_le_mul_left (v+1) a
  linarith only [w,e,d,Nat.zero_le (v*K^4),Nat.zero_le (K^4)]

theorem sizeable (hi : i+1 ≤ v) (lo : 3*(v+1) ≤ 5*i) :
    4*K ≤ 5*u i := by
  by_contra! small
  have b := p.big
  have w := p.ceiling hi
  have e := Nat.mul_le_mul_right (K^4) lo
  have a := Nat.pow_le_pow_left (show 6*(u i+2) ≤ 5*K by omega) 4
  have d := Nat.mul_le_mul_left (v+1) a
  linarith only [w,e,d,Nat.zero_le (v*K^4),Nat.zero_le (K^4)]

theorem tall (hi : i+1 ≤ v) (lo : i+3=v) (sm : 2*(v+4)^2 < K) :
    2*(v^2+v-2) < u i := by
  have r := p.portion hi
  have z := p.many
  have s := Nat.mul_le_mul_left i sm.le
  have j := congrArg (fun w : ℕ ↦ w*(2*(v+4)^2)) lo
  have k : (v+1)*(2*(v^2+v)) < (v+1)*u i := by
    linarith only [s,r,j,Nat.mul_le_mul_left v z,z]
  have a := Nat.lt_of_mul_lt_mul_left k
  omega

end Segment
end A366724.Return
#print axioms A366724.Return.Old.prepare
#print axioms A366724.Return.Segment.tall
