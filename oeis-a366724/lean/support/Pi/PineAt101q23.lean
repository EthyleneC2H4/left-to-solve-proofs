import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime17295745684850873 : Nat.Prime 17295745684850873 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 57 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 17295745684850873-1=2^3*(61*(751*(14797*(3189377)))) by decide] at t
  have f : q=2 ∨ q=61 ∨ q=751 ∨ q=14797 ∨ q=3189377 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))))
  rcases f with rfl|rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 57 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray101_23 : Frame := ⟨-93777772805117670000,85060541207253406065539501952,-3367274135892246762624,3054278262985380402864503764608,-561939025955081061456,509704386920325332887817562624⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray101_23_test :
    Witness ray101_23 (11566797) (-13438684565130960) (-374662381659047152555570560) (34591491369701746) 312 17175894756732576 17295745684850873 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime17295745684850873
  · rw [jacobiSym.mod_left,show quart (11566797) (-13438684565130960) (-374662381659047152555570560) (-17175894756732576) 1 %
        ((17295745684850873:ℕ):ℤ)=14040713896641261 by decide]
    norm_num
  · refine ⟨-3490522394037483252585594550985369912750938956597437483035,-3105804600616180779527600935119098384,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3^4*(13^3)) := by
      rw [show 2^11*(3^4*(13^3))=(364455936:ℕ) by decide]
      rw [show (-3490522394037483252585594550985369912750938956597437483035:ℤ)*ray101_23.pair+(-3105804600616180779527600935119098384)*ray101_23.res=364455936 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray101_23,quart]
  ring

theorem ray101_23_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 23 78 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=39) (k:=31) (by decide) (by decide) p h
  apply ray101_23_test.deny (x:=x/1521+136) (y:=y/59319) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,1521*j,f,(show Odd (1521:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/3518743761

theorem ray101_23_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+124*g) ≠ 2*Stone.P (a+101*g) := by
  intro r
  apply ray101_23_empty a g p
  unfold AP
  rw [show a+g*(23+78)+g*23=a+124*g by ring,
      show a+g*(23+78)=a+101*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime17295745684850873
#print axioms A366724.Pine.ray101_23_test
#print axioms A366724.Pine.ray101_23_empty
#print axioms A366724.Pine.ray101_23_jump
