import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime19441361 : Nat.Prime 19441361 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 28 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 19441361-1=2^4*(5*(73*(3329))) by decide] at t
  have f : q=2 ∨ q=5 ∨ q=73 ∨ q=3329 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
  rcases f with rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 28 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray77_23 : Frame := ⟨-9120584770429680,3592403956597664293529472,-89675399675935872,35328260742387278993350272,28598813264417904,-11265583870104502519125504⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray77_23_test :
    Witness ray77_23 (2656797) (-14869395431617104) (-41664796262435369649884544) (38882722) 48024 8618880 19441361 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime19441361
  · rw [jacobiSym.mod_left,show quart (2656797) (-14869395431617104) (-41664796262435369649884544) (-8618880) 1 %
        ((19441361:ℕ):ℤ)=5398949 by decide]
    norm_num
  · refine ⟨-40804863148653685640643663725624253952462871219,713853122054452459491360992494,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3^8) := by
      rw [show 2^11*(3^8)=(13436928:ℕ) by decide]
      rw [show (-40804863148653685640643663725624253952462871219:ℤ)*ray77_23.pair+(713853122054452459491360992494)*ray77_23.res=13436928 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul] at a
    rcases a with r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray77_23,quart]
  ring

theorem ray77_23_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 23 54 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=27) (k:=25) (by decide) (by decide) p h
  apply ray77_23_test.deny (x:=x/729+136) (y:=y/19683) _ (j:=136) (by decide)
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

theorem ray77_23_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+100*g) ≠ 2*Stone.P (a+77*g) := by
  intro r
  apply ray77_23_empty a g p
  unfold AP
  rw [show a+g*(23+54)+g*23=a+100*g by ring,
      show a+g*(23+54)=a+77*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime19441361
#print axioms A366724.Pine.ray77_23_test
#print axioms A366724.Pine.ray77_23_empty
#print axioms A366724.Pine.ray77_23_jump
