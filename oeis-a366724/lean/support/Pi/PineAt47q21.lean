import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime45498080734433 : Nat.Prime 45498080734433 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 49 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 45498080734433-1=2^5*(19*(157*(307*(1552571)))) by decide] at t
  have f : q=2 ∨ q=19 ∨ q=157 ∨ q=307 ∨ q=1552571 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))))
  rcases f with rfl|rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 49 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray47_21 : Frame := ⟨-102986756080911344,8669526443830451885514624,-984214482447254656,82850782979036369456242304,-318372512818061520,26800691289074897738279424⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray47_21_test :
    Witness ray47_21 (142397) (-2210797522997840) (-362236698518884296232320) (90996161468866) 104 10449350922484 45498080734433 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime45498080734433
  · rw [jacobiSym.mod_left,show quart (142397) (-2210797522997840) (-362236698518884296232320) (-10449350922484) 1 %
        ((45498080734433:ℕ):ℤ)=18795976473788 by decide]
    norm_num
  · refine ⟨-120156146196939896374189975399280437278780012701,-188678425440254136071502008795,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3*(13^4)) := by
      rw [show 2^11*(3*(13^4))=(175478784:ℕ) by decide]
      rw [show (-120156146196939896374189975399280437278780012701:ℤ)*ray47_21.pair+(-188678425440254136071502008795)*ray47_21.res=175478784 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray47_21,quart]
  ring

theorem ray47_21_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 21 26 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=13) (k:=17) (by decide) (by decide) p h
  apply ray47_21_test.deny (x:=x/169+136) (y:=y/2197) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,169*j,f,(show Odd (169:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/4826809

theorem ray47_21_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+68*g) ≠ 2*Stone.P (a+47*g) := by
  intro r
  apply ray47_21_empty a g p
  unfold AP
  rw [show a+g*(21+26)+g*21=a+68*g by ring,
      show a+g*(21+26)=a+47*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime45498080734433
#print axioms A366724.Pine.ray47_21_test
#print axioms A366724.Pine.ray47_21_empty
#print axioms A366724.Pine.ray47_21_jump
