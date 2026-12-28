import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime94172756477 : Nat.Prime 94172756477 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 40 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 94172756477-1=2^2*(1249*(2063*(9137))) by decide] at t
  have f : q=2 ∨ q=1249 ∨ q=2063 ∨ q=9137 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
  rcases f with rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 40 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray73_19 : Frame := ⟨-256987806000,73578080254615920000,-610239461970960000,182942449478267121804240000,-396243188204400,115984957782501105120000⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray73_19_test :
    Witness ray73_19 (2656797) (-3723272591979600) (-13181379410326869033840000) (188345512954) 1800 59851609954 94172756477 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime94172756477
  · rw [jacobiSym.mod_left,show quart (2656797) (-3723272591979600) (-13181379410326869033840000) (-59851609954) 1 %
        ((94172756477:ℕ):ℤ)=88963847846 by decide]
    norm_num
  · refine ⟨604201285295394153845511971389620171883301,822857464639841493347966636,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3^9*(5^6)) := by
      rw [show 2^11*(3^9*(5^6))=(629856000000:ℕ) by decide]
      rw [show (604201285295394153845511971389620171883301:ℤ)*ray73_19.pair+(822857464639841493347966636)*ray73_19.res=629856000000 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray73_19,quart]
  ring

theorem ray73_19_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 19 54 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=27) (k:=23) (by decide) (by decide) p h
  apply ray73_19_test.deny (x:=x/729+136) (y:=y/19683) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,729*j,f,(show Odd (729:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/387420489

theorem ray73_19_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+92*g) ≠ 2*Stone.P (a+73*g) := by
  intro r
  apply ray73_19_empty a g p
  unfold AP
  rw [show a+g*(19+54)+g*19=a+92*g by ring,
      show a+g*(19+54)=a+73*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime94172756477
#print axioms A366724.Pine.ray73_19_test
#print axioms A366724.Pine.ray73_19_empty
#print axioms A366724.Pine.ray73_19_jump
