import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime47396986253 : Nat.Prime 47396986253 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 39 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 47396986253-1=2^2*(7*(11*(47*(3274177)))) by decide] at t
  have f : q=2 ∨ q=7 ∨ q=11 ∨ q=47 ∨ q=3274177 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))))
  rcases f with rfl|rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 39 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray53_23 : Frame := ⟨-4675986733584,1080142931578850801280,-54601328163456,12457628786962636755840,15978972356064,-3668234107071379288320⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray53_23_test :
    Witness ray53_23 (252717) (-5076334459671120) (-1432459461645059749948800) (94793972506) 24 31855945858 47396986253 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime47396986253
  · rw [jacobiSym.mod_left,show quart (252717) (-5076334459671120) (-1432459461645059749948800) (-31855945858) 1 %
        ((47396986253:ℕ):ℤ)=31927561138 by decide]
    norm_num
  · refine ⟨-8368430747202794653893162896673608302925,258889497130587470834195234,?_⟩
    intro p hp h j m
    have a : p ∣ 2^12*(3^4*(5)) := by
      rw [show 2^12*(3^4*(5))=(1658880:ℕ) by decide]
      rw [show (-8368430747202794653893162896673608302925:ℤ)*ray53_23.pair+(258889497130587470834195234)*ray53_23.res=1658880 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray53_23,quart]
  ring

theorem ray53_23_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 23 30 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=15) (k:=19) (by decide) (by decide) p h
  apply ray53_23_test.deny (x:=x/225+136) (y:=y/3375) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,225*j,f,(show Odd (225:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/11390625

theorem ray53_23_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+76*g) ≠ 2*Stone.P (a+53*g) := by
  intro r
  apply ray53_23_empty a g p
  unfold AP
  rw [show a+g*(23+30)+g*23=a+76*g by ring,
      show a+g*(23+30)=a+53*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime47396986253
#print axioms A366724.Pine.ray53_23_test
#print axioms A366724.Pine.ray53_23_empty
#print axioms A366724.Pine.ray53_23_jump
