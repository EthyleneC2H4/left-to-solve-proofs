import TokenBridge
namespace A366724.Seven
open Local Arc Quartic
variable {K k v x m n y : ℕ} {i a b : ℤ}

def heading (k n m : ℕ) : ℤ := 4*(k:ℤ)^3+18*(k:ℤ)^2-2*k+66-24*n*m

theorem motion {q : ℕ} (e : (q:ℤ)=k+i)
    (z : ℤ) (n m v : ℕ) :
    value q v (z+i*n*m) = value k v z+change k (heading k n m) i := by
  unfold value P heading change
  push_cast
  rw [e]
  ring

theorem headingbound (big : 10^13 ≤ k) (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1)) :
    6*|heading k n m| ≤ 37*(k:ℤ)^2 := by
  have lower := rate_closed (by omega : 2 ≤ k)
  have upper := rate_closed (by omega : 2 ≤ k+1)
  unfold Q at lower upper
  push_cast at upper
  have a : (rate k:ℤ) ≤ (n:ℤ)*m := by exact_mod_cast lo
  have b : (n:ℤ)*m ≤ rate (k+1) := by exact_mod_cast hi
  have kp : (10:ℤ)^13 ≤ k := by omega
  have sq := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  rw [← abs_of_pos (show 0 < (6:ℤ) by decide),← abs_mul,abs_le,heading]
  constructor <;> linarith only [lower,upper,a,b,kp,sq]

theorem chosen (big : 10^13 ≤ k) (vk : v ≤ k)
    (sm : 700000*m ≤ k^3)
    (lo : start k+7*k^3/162 ≤ y)
    (hi : y ≤ start k+7*k^3/162+m) :
    1000*|27*value k v y-80*(k:ℤ)^3| ≤ (k:ℤ)^3 := by
  have kp : (10:ℤ)^13 ≤ k := by omega
  have gr := mul_le_mul_of_nonneg_right kp (sq_nonneg (k:ℤ))
  have w := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  have s : 700000*(m:ℤ) ≤ (k:ℤ)^3 := by exact_mod_cast sm
  have l : 162*(start k:ℤ)+7*(k:ℤ)^3 ≤ 162*(y:ℤ)+162 := by
    exact_mod_cast (show 162*start k+7*k^3 ≤ 162*y+162 by omega)
  have h : 162*(y:ℤ) ≤ 162*(start k:ℤ)+7*(k:ℤ)^3+162*m := by
    exact_mod_cast (show 162*y ≤ 162*start k+7*k^3+162*m by omega)
  have r : (v:ℤ) ≤ k := by exact_mod_cast vk
  rw [value_eq (by omega : 2 ≤ k), ← abs_of_pos (show 0 < (1000:ℤ) by decide),← abs_mul,abs_le]
  constructor <;> linarith only [area_full k,kp,gr,w,s,l,h,r,Int.natCast_nonneg v]

theorem remains (big : 10^13 ≤ k) (near : 1000*|27*a-80*(k:ℤ)^3| ≤ (k:ℤ)^3)
    (lim : 6*|b| ≤ 37*(k:ℤ)^2) (pi : |i| ≤ 3) :
    ((k:ℤ)+i)^3 ≤ a+change k b i ∧ a+change k b i ≤ 3*((k:ℤ)+i)^3 := by
  have kp : (10:ℤ)^13 ≤ k := by omega
  have ki := abs_le.mp pi
  have lo := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)-3)
    (show (k:ℤ)-3 ≤ k+i by omega) 3
  have hi := pow_le_pow_left₀ (show 0 ≤ (k:ℤ)+i by omega)
    (show (k:ℤ)+i ≤ k+3 by omega) 3
  have w := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  have gr := mul_le_mul_of_nonneg_right kp (sq_nonneg (k:ℤ))
  have bounds := abs_le.mp (small_change kp pi lim)
  have l := neg_le_abs (27*a-80*(k:ℤ)^3)
  have r := le_abs_self (27*a-80*(k:ℤ)^3)
  constructor <;> linarith only [lo,hi,bounds.1,bounds.2,l,r,near,w,gr,kp]

theorem transverse (big : 10^13 ≤ k) (vk : v+3 ≤ k)
    (sm : 700000*m ≤ k^3) (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1))
    (left : x < start (k-3)) (right : k+3 < K)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < start K → pos v (x+j*m)) : False := by
  let T := start k+7*k^3/162
  let q := (T-x)/m+1
  have t0 : x ≤ T := left.le.trans ((start_mono (Nat.sub_le k 3)).trans (Nat.le_add_right _ _))
  have l : T ≤ x+q*m := by
    have : T-x < q*m := (Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)
    omega
  have r : x+q*m ≤ T+m := by unfold q; rw [Nat.succ_mul];have := Nat.div_mul_le_self (T-x) m;omega
  let y := x+q*m
  have close := chosen big (by omega : v ≤ k) sm l r
  have bound := headingbound big lo hi
  have hits (i : ℤ) (w : |i| ≤ 3) :
      ∃ d t, Token (k+i) d t ∧ cost (k+i) d t = value k v y+change k (heading k n m) i := by
    have ix := abs_le.mp w
    let j := ((k:ℤ)+i).toNat
    have e : (j:ℤ)=k+i := by unfold j;omega
    obtain ⟨fl,fu⟩ := remains big close bound w
    have z := motion e y n m v
    rw [← z,← e] at fl fu
    rw [← z,← e]
    refine select_hit (m:=m) (K:=K) (by omega) (by omega)
      (left.trans_le (start_mono (by omega))) (by omega) p ?_ fl fu
    exact ⟨(q:ℤ)+i*n,by unfold y;push_cast;ring⟩
  obtain ⟨d,t,ht,eq⟩ := hits 0 (by decide)
  simp [change] at ht eq
  apply forbid_points (by exact_mod_cast big : (10:ℤ)^13 ≤ k) bound ht
  · rw [eq];exact close
  intro i wi
  rw [eq]
  exact hits i wi
end A366724.Seven
#print axioms A366724.Seven.transverse
