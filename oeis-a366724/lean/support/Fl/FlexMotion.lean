import FlexAssembly
import SevenLane
namespace A366724.Flex
open Local Quartic Arc 
open Seven (heading cost change Token motion value value_eq area_full)
variable {K k v x m n y : ℕ} {i a b : ℤ}

theorem inside (big : 100 ≤ k) (vk : v ≤ k)
    (low : (k:ℤ)^3 ≤ value k v a) (high : 2*value k v a ≤ 7*(k:ℤ)^3) :
    (start k:ℤ) < a ∧ a < (start k:ℤ)+Local.span k k := by
  have n : (100:ℤ) ≤ k := by omega
  have c := mul_le_mul_of_nonneg_right n (sq_nonneg (k:ℤ))
  have f := mul_le_mul_of_nonneg_right n (Int.natCast_nonneg k)
  have s : (v:ℤ) ≤ k := by exact_mod_cast vk
  rw [value_eq (by omega : 2 ≤ k)] at low high
  constructor <;> linarith only [low,high,n,c,f,s,area_full k,Int.natCast_nonneg v]

theorem from_hit (big : 100 ≤ k) (vk : v ≤ k)
    (low : (k:ℤ)^3 ≤ value k v y) (high : 2*value k v y ≤ 7*(k:ℤ)^3)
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
    (low : (k:ℤ)^3 ≤ value k v a) (high : 2*value k v a ≤ 7*(k:ℤ)^3) :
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

theorem headingbound (big : 22000 ≤ k) (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1)) :
    10*|heading k n m| ≤ 61*(k:ℤ)^2 := by
  have lower := rate_closed (by omega : 2 ≤ k)
  have upper := rate_closed (by omega : 2 ≤ k+1)
  unfold Q at lower upper
  push_cast at upper
  have a : (rate k:ℤ) ≤ (n:ℤ)*m := by exact_mod_cast lo
  have b : (n:ℤ)*m ≤ rate (k+1) := by exact_mod_cast hi
  have kp : (22000:ℤ) ≤ k := by omega
  have sq := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  rw [← abs_of_pos (show 0 < (10:ℤ) by decide),← abs_mul,abs_le,heading]
  constructor <;> linarith only [lower,upper,a,b,kp,sq]



theorem choose_center (big : 22000 ≤ k)
    (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1)) :
    ∃ z : ℕ, k ≤ z ∧ z ≤ k+1 ∧ 0 ≤ heading z n m ∧ 10*heading z n m ≤ 121*(z:ℤ)^2 := by
  have c := headingbound big lo hi
  have c1 := neg_le_abs (heading k n m)
  have k0 : (22000:ℤ) ≤ k := by omega
  have kk := mul_le_mul_of_nonneg_right k0 (Int.natCast_nonneg k)
  rcases le_or_gt 0 (heading k n m) with g|g
  · exact ⟨k,le_rfl,by omega,g,by linarith only [c,le_abs_self (heading k n m),sq_nonneg (k:ℤ)]⟩
  refine ⟨k+1,by omega,le_rfl,?_⟩
  have eq : heading (k+1) n m = heading k n m+12*(k:ℤ)^2+48*(k:ℤ)+20 := by
    unfold heading
    push_cast
    ring
  rw [eq,Nat.cast_add,Nat.cast_one]
  constructor <;> linarith only [c,c1,g,kk,k0]

theorem chosen (big : 22000 ≤ k) (vk : v ≤ k)
    (sm : 55*m ≤ k^3)
    (lo : start k+k^3/38 ≤ y) (hi : y ≤ start k+k^3/38+m) :
    Zone k (value k v y) := by
  have kp : (22000:ℤ) ≤ k := by omega
  have gr := mul_le_mul_of_nonneg_right kp (sq_nonneg (k:ℤ))
  have w := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  have s : 55*(m:ℤ) ≤ (k:ℤ)^3 := by exact_mod_cast sm
  have l : 38*(start k:ℤ)+(k:ℤ)^3 ≤ 38*(y:ℤ)+38 := by
    exact_mod_cast (show 38*start k+k^3 ≤ 38*y+38 by omega)
  have h : 38*(y:ℤ) ≤ 38*(start k:ℤ)+(k:ℤ)^3+38*m := by
    exact_mod_cast (show 38*y ≤ 38*start k+k^3+38*m by omega)
  have r : (v:ℤ) ≤ k := by exact_mod_cast vk
  rw [value_eq (by omega : 2 ≤ k)]
  constructor <;> linarith only [area_full k,kp,gr,w,s,l,h,r,Int.natCast_nonneg v]

theorem remains (big : 22000 ≤ k) (near : Zone k a)
    (lim : 0 ≤ b ∧ 10*b ≤ 121*(k:ℤ)^2) (pi : |i| ≤ 4) :
    ((k:ℤ)+i)^3 ≤ a+change k b i ∧ 2*(a+change k b i) ≤ 7*((k:ℤ)+i)^3 := by
  have kp : (22000:ℤ) ≤ k := by omega
  have ki := abs_le.mp pi
  have lo := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)-4)
    (show (k:ℤ)-4 ≤ k+i by omega) 3
  have hi := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)+i)
    (show (k:ℤ)+i ≤ k+4 by omega) 3
  have w := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  have gr := mul_le_mul_of_nonneg_right kp (sq_nonneg (k:ℤ))
  obtain ⟨l,r⟩ := abs_le.mp (change_bound kp pi lim)
  constructor <;> linarith only [lo,hi,l,r,near.1,near.2,w,gr,kp]

theorem transverse (big : 22000 ≤ k) (vk : v+4 ≤ k)
    (sm : 55*m ≤ k^3) (bound : 0 ≤ heading k n m ∧ 10*heading k n m ≤ 121*(k:ℤ)^2)
    (left : x < start (k-4)) (right : k+4 < K)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < start K → pos v (x+j*m)) :
    ∃ d r s t, Chain k (heading k n m) d r s t := by
  let T := start k+k^3/38
  let q := (T-x)/m+1
  have t0 : x ≤ T := left.le.trans ((start_mono (Nat.sub_le k 4)).trans (Nat.le_add_right _ _))
  have l : T ≤ x+q*m := by
    have : T-x < q*m := (Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)
    omega
  have r : x+q*m ≤ T+m := by unfold q; rw [Nat.succ_mul];have := Nat.div_mul_le_self (T-x) m;omega
  let y := x+q*m
  have close := chosen big (by omega : v ≤ k) sm l r
  have hits (i : ℤ) (w : |i| ≤ 4) :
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

  refine ⟨d,t,assemble (by exact_mod_cast big : (22000:ℤ) ≤ k) bound ht ?_ ?_⟩
  · rw [eq];exact close
  intro i wi
  rw [eq]
  exact hits i wi

end A366724.Flex
#print axioms A366724.Flex.choose_center
#print axioms A366724.Flex.transverse
