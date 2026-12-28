import AuraSeries

/- AuraFirm -/
section
namespace A366724.Aura
open Finset 
noncomputable section

open Bend
variable {d n k j r i l a b p q t m v x K : ℕ} {y w z : ℝ} {u : ℕ → ℕ}

theorem passes (h : 11 ≤ k) :
    (12+6*(k+1))*(k+1)+1 ≤ 2^k := by
  induction k,h using Nat.le_induction with
  | base => decide
  | succ k h ih => rw [pow_succ 2];nlinarith

theorem compact (p : 2048 ≤ v+1) (w : 2^n ≤ v+1) (z : 5^v ≤ K^2) :
    (4096*(v+1)^6)^(n+1) ≤ K := by
  let k := (v+1).log2
  have a : 11 ≤ k := (Nat.le_log2 (by omega)).mpr p
  have b : n ≤ k := (Nat.le_log2 (by omega)).mpr w
  have c : 2^k ≤ v+1 := Nat.log2_self_le (by omega)
  have f : v+1 < 2^(k+1) := Nat.lt_log2_self
  have l : (12+(k+1)*6)*(n+1) ≤ v := by
    have t := passes a
    have x := Nat.mul_le_mul_left (12+6*(k+1)) (by omega : n+1 ≤ k+1)
    rw [mul_comm (k+1) 6]
    omega
  have g : 2^v ≤ K := by
    apply (Nat.pow_le_pow_iff_left (by decide : 2 ≠ 0)).mp
    rw [← pow_mul,mul_comm v 2,pow_mul]
    exact (Nat.pow_le_pow_left (by decide : 2^2 ≤ 5) v).trans z
  calc
    _ ≤ (2^12*(2^(k+1))^6)^(n+1) := Nat.pow_le_pow_left
      (Nat.mul_le_mul (by decide) (Nat.pow_le_pow_left f.le _)) _
    _ = 2^((12+(k+1)*6)*(n+1)) := by rw [pow_mul 2 _ (n+1),pow_add 2 12,pow_mul]
    _ ≤ 2^v := Nat.pow_le_pow_right (by decide) l
    _ ≤ K := g

theorem divide_power (kp : 0 < K) (e : 2048 ≤ v+1) (w : 2^n ≤ v+1) (z : 5^v ≤ K^2)
    (r : K^(4*n+2) ≤ (4096*(v+1)^6*a)^(n+1)) :
    K^(4*n+1) ≤ a^(n+1) := by
  apply Nat.le_of_mul_le_mul_left _ kp
  rw [← pow_succ']
  rw [mul_pow] at r
  exact r.trans (Nat.mul_le_mul_right _ (compact e w z))

theorem close (hp : 0<p) (hq : 0<q) (hn : 1 ≤ n) (l : length p q n ≤ v+1) :
    2048 ≤ v+1 ∧ 2^n ≤ v+1 := by
  have u : 58 ≤ Spire.cap q := by unfold Spire.cap;nlinarith
  have t : 0 < Spire.cost q*p := by unfold Spire.cost Spire.cap;positivity
  have r := (lane_long (by omega : 2 ≤ Spire.cap q) t n).trans l
  have c := (Nat.pow_le_pow_left u (2*n)).trans r
  constructor
  · have h := Nat.pow_le_pow_right (by decide : 0 < 58) (by omega : 2 ≤ 2*n)
    omega
  exact (Nat.pow_le_pow_left (by decide : 2 ≤ 58) n).trans
    ((Nat.pow_le_pow_right (by decide : 0 < 58) (by omega : n ≤ 2*n)).trans c)

theorem strong (kp : 0 < K) (g : bans v x m K) (z : 5^v ≤ K^2)
    (hp : 0<p) (hq : 0<q) (hn : 1 ≤ n) (l : length p q n ≤ v+1) :
    K^(4*n+1) ≤ (Spire.test p q x m).natAbs^(n+1) := by
  obtain ⟨a,b⟩ := close hp hq hn l
  exact divide_power kp a b z (ratios g p q n hp hq hn l)

end
end A366724.Aura
#print axioms A366724.Aura.compact
#print axioms A366724.Aura.divide_power
#print axioms A366724.Aura.close
#print axioms A366724.Aura.strong
end

/- AuraLength -/
section
namespace A366724.Aura
open Finset 
noncomputable section

open Bend
variable {d n k j r i l a b p q t m v x K : ℕ} {y w z : ℝ} {u : ℕ → ℕ}

theorem length_formula (p q n : ℕ) :
    q*length p q n+p=p*(Spire.cap q)^(2*n+2) := by
  have e : Spire.cap q^2=q*Spire.cost q+1 := by
    unfold Spire.cost Spire.cap;ring
  rw [length,lane_formula e,← pow_mul,show (n+1)*2=2*n+2 by omega]

theorem test_length (hq : 0<q) :
    length p q n ≤ v+1 ↔ p*Spire.cap q^(2*n+2) ≤ q*(v+1)+p := by
  rw [← length_formula,add_le_add_iff_right]
  exact ⟨Nat.mul_le_mul_left _,fun e ↦ Nat.le_of_mul_le_mul_left e hq⟩

theorem power_gap (h : 2 ≤ v) (hm : 1 ≤ m) (f : Cross.path v x m u)
    (e : K=u (v+1)) (b : 1000000 ≤ K) (hp : 0 < p) (hq : 0 < q) (hn : 1 ≤ n)
    (r : p*Spire.cap q^(2*n+2) ≤ q*(v+1)+p) :
    K^(4*n+1) ≤ (Spire.test p q x m).natAbs^(n+1) := by
  have z : 5^v ≤ K^2 := by rw [e];exact Vine.square hm f (by rwa [← e])
  exact strong (by omega) (path h hm f e b) z hp hq hn ((test_length hq).mpr r)

theorem forbidden (g : bans v x m K) (z : 5^v ≤ K^2) (kp : 0 < K)
    (hp : 0 < p) (hq : 0 < q) (w : q*(x+1)=p*m) :
    q*(v+1)+p < p*Spire.cap q^4 := by
  by_contra! r
  have h := strong kp g z hp hq (by decide : 1 ≤ 1) ((test_length hq).mpr r)
  have l : Spire.test p q x m=0 := sub_eq_zero.mpr (by exact_mod_cast w)
  rw [l,Int.natAbs_zero,zero_pow (by decide)] at h
  exact (by positivity : 0 < K^(4*1+1)).not_ge h

end
end A366724.Aura
#print axioms A366724.Aura.length_formula
#print axioms A366724.Aura.test_length
#print axioms A366724.Aura.power_gap
#print axioms A366724.Aura.forbidden
end
