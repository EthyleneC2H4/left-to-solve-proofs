import SevenBan
import R2Now
namespace A366724.Seven
open Local Quartic

variable {v k y : ℕ} {a : ℤ}

def value (k v : ℕ) (z : ℤ) := P (k+1)+24*((v:ℤ)-4-z)

theorem area_full (k : ℕ) :
    24*(Local.span k k : ℤ) = 4*(k:ℤ)^3+12*(k:ℤ)^2-16*k := by
  have e := Cross.span_closed k k (by omega)
  rw [Local.span_agree]
  linarith only [e]

theorem value_eq (hk : 2 ≤ k) (v : ℕ) (z : ℤ) :
    value k v z = 24*((start k:ℤ)+Local.span k k+v-z) := by
  rw [value,start_agree (by omega),start_step k hk]
  push_cast
  ring

theorem inside (big : 100 ≤ k) (vk : v ≤ k)
    (low : (k:ℤ)^3 ≤ value k v a) (high : value k v a ≤ 3*(k:ℤ)^3) :
    (start k:ℤ) < a ∧ a < (start k:ℤ)+Local.span k k := by
  have n : (100:ℤ) ≤ k := by omega
  have c := mul_le_mul_of_nonneg_right n (sq_nonneg (k:ℤ))
  have f := mul_le_mul_of_nonneg_right n (Int.natCast_nonneg k)
  have s : (v:ℤ) ≤ k := by exact_mod_cast vk
  rw [value_eq (by omega : 2 ≤ k)] at low high
  constructor <;> linarith only [low,high,n,c,f,s,area_full k,Int.natCast_nonneg v]

theorem from_hit (big : 100 ≤ k) (vk : v ≤ k)
    (low : (k:ℤ)^3 ≤ value k v y) (high : value k v y ≤ 3*(k:ℤ)^3)
    (hit : pos v y) : ∃ d t, Token k d t ∧ cost k d t=value k v y := by
  obtain ⟨lo,hi⟩ := inside big vk low high
  have step := start_step k (by omega)
  obtain ⟨o,e,s⟩ := same_phase (k:=k) (by omega) (by omega) (by omega) hit
  rcases row_rep s with z|⟨j,r,hj,jk,_,shift,cap⟩
  · omega
  have lr : r+1 ≤ j := by
    rw [span_step,shift] at cap
    exact Nat.le_of_mul_le_mul_right (Nat.le_of_add_le_add_left cap) (by omega)
  let d : ℤ := (k:ℤ)+1-j
  have t : Token k d ((r:ℤ)+1) := by unfold Token d;omega
  have z : (y:ℤ)+(k:ℤ)-v=start k+(Local.span k j:ℤ)+((r:ℤ)+1)*d := by
    have p := congrArg (fun n : ℕ ↦ (n:ℤ)) shift
    change ((o+(k-v):ℕ):ℤ)=((Local.span k j+(r+1)*(k+1-j):ℕ):ℤ) at p
    rw [Nat.cast_add,Nat.cast_sub vk,Nat.cast_add,Nat.cast_mul,Nat.cast_sub (by omega)] at p
    push_cast at p
    unfold d;rw [e,Nat.cast_add];linarith only [p]
  have b := Cross.span_closed k j (by omega)
  rw [← Local.span_agree] at b
  refine ⟨d,(r:ℤ)+1,t,?_⟩
  rw [value_eq (by omega : 2 ≤ k)]
  unfold cost
  unfold d at z ⊢
  linarith only [area_full k,b,z]

theorem select_hit {x m K : ℕ} (huge : 100 ≤ k) (vk : v ≤ k)
    (lo : x < start k) (hi : k < K)
    (initial : ∀ i : ℕ, x+i*m < start K → pos v (x+i*m))
    (md : (m:ℤ) ∣ a-x)
    (low : (k:ℤ)^3 ≤ value k v a) (high : value k v a ≤ 3*(k:ℤ)^3) :
    ∃ d t, Token k d t ∧ cost k d t=value k v a := by
  obtain ⟨l,r⟩ := inside huge vk low high
  have u := start_step k (by omega)
  have v₁ := start_mono (show k+1 ≤ K by omega)
  let z := a.toNat
  have e : (z:ℤ)=a := by unfold z;omega
  rw [← e] at low high md ⊢
  have q := Nat.modEq_iff_dvd.mpr md
  obtain ⟨n,en⟩ := (Nat.modEq_iff_dvd' (by omega : x ≤ z)).mp q
  have s : z=x+n*m := by rw [mul_comm] at en;omega
  apply from_hit huge vk low high
  rw [s]
  exact initial _ (by omega)
end A366724.Seven
#print axioms A366724.Seven.select_hit
