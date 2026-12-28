import CycData
import RetSlow
namespace A366724.Rotation.Part
open Local Arc
structure Foot (K v x m : ℕ) : Prop where
  hv : 2 ≤ v
  lk : K ≤ 2*v
  vk : v ≤ K
  cap : 6*m ≤ (K-v+2)*K^2
  last : start K ≤ x+(v+1)*m
  top : x+(v+1)*m < start (K+1)
  hits : ∀ i, x+i*m < start K → pos v (x+i*m)

variable {q : Cell} {K v x m i j : ℕ}

theorem earlyPast (f : Fit q K m) (p : Foot K v x m) (c : permit q i) : x < start (K-i) := by
  have kp : 600 ≤ K := f.init.trans f.low
  have v0 := p.lk
  have i0 := c.2.2.trans f.low
  have s0 := sp
  have rate0 : 600*rate K ≤ 102*K^3 := by
    have e := rate_closed (show 2 ≤ K by omega)
    unfold Quartic.Q at e
    have a := mul_le_mul_of_nonneg_right (show (600:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
    exact_mod_cast (show 600*(rate K:ℤ) ≤ 102*(K:ℤ)^3 by
      linarith only [e,a,Int.natCast_nonneg K,show (600:ℤ) ≤ K by omega,
        show (600:ℤ)*K ≤ (K:ℤ)^2 by nlinarith only [show (600:ℤ) ≤ K by omega]])
  have t : (i+1)*rate K ≤ v*m := by
    apply Nat.le_of_mul_le_mul_left _ s0
    have a := Nat.mul_le_mul_right ((i+1)*S) rate0
    have b := Nat.mul_le_mul_left (i+1) f.right
    have d := Nat.mul_le_mul_left m c.1
    have e := Nat.mul_le_mul_right (S*m) (show q.a ≤ 2*v by have := f.low;omega)
    linarith only [a,b,d,e,Nat.zero_le (v*S*m)]
  have u : start (K+1) ≤ start (K-i)+(i+1)*rate K := by
    have g (n : ℕ) (h : n ≤ i+1) :
        start (K-i+n) ≤ start (K-i)+n*rate K := by
      induction n with
      | zero => simp
      | succ n ih =>
        specialize ih (by omega)
        have z := (slope (v:=2) (a:=K-i+n) (K:=K) (b:=K)
          (by decide) (by omega) (by omega) le_rfl).1
        rw [← add_assoc,inc_start (by omega : 2 ≤ K-i+n),Nat.succ_mul]
        omega
    simpa only [show K-i+(i+1)=K+1 by omega] using g (i+1) le_rfl
  have w := p.top
  rw [Nat.succ_mul] at w
  omega

variable (f : Fit q K m)
include f
theorem budget (p : Foot K v x m) : K*S ≤ (K-v+2)*q.h := by
  have kp := f.init.trans f.low
  apply Nat.le_of_mul_le_mul_right _ (show 0 < K^2 by positivity)
  linarith only [f.right,Nat.mul_le_mul_right q.h p.cap]

theorem room (p : Foot K v x m) (c : permit q i) : v+2 ≤ K-i := by
  have hp := f.hpos
  have z : i+4 ≤ K-v+2 := Nat.le_of_mul_le_mul_right
    ((c.2.1.trans (Nat.mul_le_mul_right _ f.low)).trans (budget f p)) hp
  have vk := p.vk
  omega

omit f
theorem base_ratio (f : Fit q K m) (p : Foot K v x m) :
    K^2*S*(q.h-S) ≤ v*(K-v+2)*q.h^2 := by
  have a : K*S ≤ v*q.h := by
    linarith only [Nat.mul_le_mul_right S p.lk,Nat.mul_le_mul_left v f.nonempty]
  have b := budget f p
  have t : S ≤ q.h := by have := f.nonempty;omega
  have w : v+(K-v+2)=K+2 := by have := p.vk;omega
  have a' := Int.ofNat_le.mpr a
  have b' := Int.ofNat_le.mpr b
  have w' := Int.ofNat_inj.mpr w
  apply Int.ofNat_le.mp
  rw [Nat.cast_mul,Nat.cast_sub t]
  push_cast only [Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at a' b' w' ⊢
  have z := mul_nonneg (sub_nonneg.mpr a') (sub_nonneg.mpr b')
  have e := congrArg (fun y : ℤ ↦ y*((K:ℤ)*S*q.h)) w'
  linarith only [z,e,show 0 ≤ (K:ℤ)*S*q.h by positivity]

theorem edge_ratio (f : Fit q K m) (p : Foot K v x m) (c : permit q i) :
    (K-v+2)*(q.a*S-(i+4)*q.h) ≤ (K-i-v-2)*(q.a*S) := by
  have r := room f p c
  have t := c.2.1
  have d : q.a*S ≤ (K-v+2)*q.h := (Nat.mul_le_mul_right S f.low).trans (budget f p)
  have w := Nat.mul_le_mul_left (i+4) d
  have z := Nat.mul_le_mul_right (q.a*S)
    (show K-v+2 ≤ K-i-v-2+(i+4) by omega)
  have e := Nat.mul_le_mul_left (K-v+2) (Nat.sub_add_cancel t).le
  linarith only [w,z,e]

theorem compare (f : Fit q K m) (p : Foot K v x m) (c : permit q i) {r : ℕ}
    (lo : v*(K-i-v-2)^2 ≤ 2*r) : m*radius q i ≤ r*scale q := by
  let w := K-v+2
  let g := q.a*S-(i+4)*q.h
  have s0 := sp
  have a : K^2*S*(q.h-S) ≤ v*w*q.h^2 := base_ratio f p
  have b : (w*g)^2 ≤ ((K-i-v-2)*(q.a*S))^2 := Nat.pow_le_pow_left (edge_ratio f p c) 2
  have u := Nat.mul_le_mul_left (w*g^2) a
  have t := Nat.mul_le_mul_left (v*q.h^2) b
  have d := Nat.mul_le_mul_right ((q.a*S)^2*q.h^2) lo
  have e := Nat.mul_le_mul_right (S*(q.h-S)*g^2) (show 6*m ≤ w*K^2 from p.cap)
  apply Nat.le_of_mul_le_mul_left _ s0
  change S*(m*(3*(q.h-S)*g^2)) ≤ S*(r*(q.a^2*S*q.h^2))
  linarith only [u,t,d,e]

theorem sample (f : Fit q K m) (p : Foot K v x m) (c : permit q i) :
    start (K-i)=x+last K x m i*m+remain K x m i ∧
    remain K x m i ≤ m ∧ m*radius q i ≤ remain K x m i*scale q := by
  have h := earlyPast f p c
  have r : start (K-i) ≤ x+(v+1)*m := (start_mono (Nat.sub_le _ _)).trans p.last
  have l : last K x m i*m ≤ start (K-i)-1-x := Nat.div_mul_le_self _ _
  have u : start (K-i)-1-x < (last K x m i+1)*m :=
    (Nat.div_lt_iff_lt_mul f.mp).mp (Nat.lt_succ_self _)
  have w : last K x m i < v+1 :=
    Nat.lt_of_mul_lt_mul_right (show last K x m i*m < (v+1)*m by omega)
  have b : x+last K x m i*m < start (K-i) := by omega
  rw [Nat.succ_mul] at u
  refine ⟨by unfold remain;omega,by unfold remain;omega,compare f p c ?_⟩
  have z := empty_tail (k:=K-i) p.hv (room f p c)
    (le_refl (2*(K-i-v-2))) (p.hits _ (b.trans_le (start_mono (Nat.sub_le _ _)))) b
  unfold remain
  linarith only [z]

theorem permitted (f : Fit q K m) (p : Foot K v x m)
    (a : permit q i) (b : permit q j) :
    (last K x m i:ℤ)-last K x m j ≤ weight q i j := by
  have mp := f.mp
  have s0 := sp
  have ap := f.init
  have bp := f.low.trans f.high
  have hp := f.hpos
  have d : 0 < den q i j := by
    have t : 0 < q.b := by omega
    unfold den
    split <;> positivity
  have y : 0 < (scale q:ℤ) := by unfold scale;positivity
  obtain ⟨ai,_,li⟩ := sample f p a
  obtain ⟨aj,uj,_⟩ := sample f p b
  have z := forward f a b
  rw [ai,aj] at z
  push_cast at z
  refine increment (M:=m) (R:=remain K x m i) (T:=remain K x m j) (by omega) d y ?_
    (by exact_mod_cast li) (by omega)
  convert z using 1
  ring

variable {r : ℕ}
theorem loop_sum (f : Fit q K m) (p : Foot K v x m)
    (ok : permit q r) (is' : List ℕ) (h : ∀ j ∈ i::is', permit q j) :
    (last K x m i:ℤ)-last K x m r ≤ sum q r i is' := by
  induction is' generalizing i with
  | nil => exact permitted f p (h _ (by simp)) ok
  | cons z xs ih =>
    have u := permitted f p (h i (by simp)) (h z (by simp))
    have w := ih (i:=z) (fun j hj ↦ h j (List.mem_cons_of_mem _ hj))
    rw [sum]
    omega

theorem sound {T : Cover} (h : check T q) (f : Fit q K m) (p : Foot K v x m) :
    False := by
  induction T generalizing q with
  | loop i rest =>
    rw [check,Bool.and_eq_true,decide_eq_true_eq] at h
    have t (j) (hj : j ∈ i::rest) : permit q j := by
      have a := List.all_eq_true.mp h.1 j hj
      let : Decidable (permit q j) := by unfold permit;infer_instance
      exact of_decide_eq_true a
    have z := loop_sum f p (t i (by simp)) rest t
    omega
  | vert t u ih₁ ih₂ =>
    rw [check,Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq] at h
    rcases le_or_gt K (midK q) with l|l
    · exact ih₁ h.1.1 ⟨f.init,f.low,l,f.s,f.left,f.right,f.mp⟩
    exact ih₂ h.1.2 ⟨f.init.trans (h.2.trans (Nat.le_succ _)),l,f.high,
      f.s,f.left,f.right,f.mp⟩
  | horiz t u ih₁ ih₂ =>
    rw [check,Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq] at h
    rcases le_total (S*K^3) (6*m*midU q) with l|l
    · exact ih₁ h.1.1 ⟨f.init,f.low,f.high,f.s,f.left,l,f.mp⟩
    exact ih₂ h.1.2 ⟨f.init,f.low,f.high,f.s.trans h.2,l,f.right,f.mp⟩

theorem cap {K v x m : ℕ} (f : Foot K v x m) (hm : 1 ≤ m)
    (lo : 600 ≤ K) (hi : K < 25000) (v0 : K+4 ≤ 2*v) : 390*m < 8*K^3 := by
  by_contra! bad
  have s : 12*m ≤ K^3 := by
    have a := Nat.mul_le_mul_right (K^2) (show 2*(K-v+2) ≤ K by have := f.vk;omega)
    linarith only [a,f.cap]
  refine sound certified ?_ f
  refine ⟨by decide,lo,?_,?_,?_,?_,hm⟩
  · exact Nat.le_of_lt_succ hi
  · exact le_rfl
  · change 6*m*(2*262144) ≤ 262144*K^3
    omega
  · change 262144*K^3 ≤ 6*m*2129920
    omega
end A366724.Rotation.Part
#print axioms A366724.Rotation.Part.cap
