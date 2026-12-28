import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime392102453 : Nat.Prime 392102453 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 32 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 392102453-1=2^2*(7*(569*(24611))) by decide] at t
  have f : q=2 ∨ q=7 ∨ q=569 ∨ q=24611 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
  rcases f with rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 32 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray45_23 : Frame := ⟨-75010202508208,8840020471551022990720,-2678141311300224,316251922025824435069056,448205576218224,-52874121520319901212928⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray45_23_test :
    Witness ray45_23 (72797) (-2790639593589584) (-275687502619676544507264) (784204906) 1848 282580252 392102453 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime392102453
  · rw [jacobiSym.mod_left,show quart (72797) (-2790639593589584) (-275687502619676544507264) (-282580252) 1 %
        ((392102453:ℕ):ℤ)=289159607 by decide]
    norm_num
  · refine ⟨327414097399749009885607818593940352311377,-366058386932607244090919795,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3^3*(11^3)) := by
      rw [show 2^11*(3^3*(11^3))=(73598976:ℕ) by decide]
      rw [show (327414097399749009885607818593940352311377:ℤ)*ray45_23.pair+(-366058386932607244090919795)*ray45_23.res=73598976 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray45_23,quart]
  ring

theorem ray45_23_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 23 22 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=11) (k:=17) (by decide) (by decide) p h
  apply ray45_23_test.deny (x:=x/121+136) (y:=y/1331) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,121*j,f,(show Odd (121:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/1771561

theorem ray45_23_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+68*g) ≠ 2*Stone.P (a+45*g) := by
  intro r
  apply ray45_23_empty a g p
  unfold AP
  rw [show a+g*(23+22)+g*23=a+68*g by ring,
      show a+g*(23+22)=a+45*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime392102453
#print axioms A366724.Pine.ray45_23_test
#print axioms A366724.Pine.ray45_23_empty
#print axioms A366724.Pine.ray45_23_jump
