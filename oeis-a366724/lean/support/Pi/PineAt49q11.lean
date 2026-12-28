import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime263858021215757 : Nat.Prime 263858021215757 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 51 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 263858021215757-1=2^2*(11^3*(31*(523*(3056813)))) by decide] at t
  have f : q=2 ∨ q=11 ∨ q=31 ∨ q=523 ∨ q=3056813 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r)))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))))
  rcases f with rfl|rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 51 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray49_11 : Frame := ⟨-2511576662640272,116435308105643029184640,-33773826715616896,1565467972721025246752640,9210079075364192,-426937634451432689473536⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray49_11_test :
    Witness ray49_11 (651197) (-34254251743824) (-59877839829270288829824) (527716042431514) 8 63501774758649 263858021215757 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime263858021215757
  · rw [jacobiSym.mod_left,show quart (651197) (-34254251743824) (-59877839829270288829824) (-63501774758649) 1 %
        ((263858021215757:ℕ):ℤ)=149334322136888 by decide]
    norm_num
  · refine ⟨-38036208970340295258024134073383862920038691513,2064252588925140328521093714171,?_⟩
    intro p hp h j m
    have a : p ∣ 2^12*(3*(19)) := by
      rw [show 2^12*(3*(19))=(233472:ℕ) by decide]
      rw [show (-38036208970340295258024134073383862920038691513:ℤ)*ray49_11.pair+(2064252588925140328521093714171)*ray49_11.res=233472 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray49_11,quart]
  ring

theorem ray49_11_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 11 38 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=19) (k:=15) (by decide) (by decide) p h
  apply ray49_11_test.deny (x:=x/361+136) (y:=y/6859) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,361*j,f,(show Odd (361:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/47045881

theorem ray49_11_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+60*g) ≠ 2*Stone.P (a+49*g) := by
  intro r
  apply ray49_11_empty a g p
  unfold AP
  rw [show a+g*(11+38)+g*11=a+60*g by ring,
      show a+g*(11+38)=a+49*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime263858021215757
#print axioms A366724.Pine.ray49_11_test
#print axioms A366724.Pine.ray49_11_empty
#print axioms A366724.Pine.ray49_11_jump
