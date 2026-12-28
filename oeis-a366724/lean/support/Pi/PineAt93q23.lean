import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime4271688173 : Nat.Prime 4271688173 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 35 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 4271688173-1=2^2*(5443*(196201)) by decide] at t
  have f : q=2 ∨ q=5443 ∨ q=196201 := by
    rw [h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
  rcases f with rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 35 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray93_23 : Frame := ⟨-22660288064912,15775244691239546655360,-748536461931136,517541627334903964008320,130240450752192,-90355955371888675787520⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray93_23_test :
    Witness ray93_23 (7502717) (-16703646972240080) (-196567503608250742287676800) (8543376346) 296 2644690513 4271688173 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime4271688173
  · rw [jacobiSym.mod_left,show quart (7502717) (-16703646972240080) (-196567503608250742287676800) (-2644690513) 1 %
        ((4271688173:ℕ):ℤ)=2850506305 by decide]
    norm_num
  · refine ⟨-1591132157486054240537341192151077283843939,6027903888941320146070923239,?_⟩
    intro p hp h j m
    have a : p ∣ 2^13*(3*(5*(7))) := by
      rw [show 2^13*(3*(5*(7)))=(860160:ℕ) by decide]
      rw [show (-1591132157486054240537341192151077283843939:ℤ)*ray93_23.pair+(6027903888941320146070923239)*ray93_23.res=860160 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray93_23,quart]
  ring

theorem ray93_23_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 23 70 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=35) (k:=29) (by decide) (by decide) p h
  apply ray93_23_test.deny (x:=x/1225+136) (y:=y/42875) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,1225*j,f,(show Odd (1225:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/1838265625

theorem ray93_23_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+116*g) ≠ 2*Stone.P (a+93*g) := by
  intro r
  apply ray93_23_empty a g p
  unfold AP
  rw [show a+g*(23+70)+g*23=a+116*g by ring,
      show a+g*(23+70)=a+93*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime4271688173
#print axioms A366724.Pine.ray93_23_test
#print axioms A366724.Pine.ray93_23_empty
#print axioms A366724.Pine.ray93_23_jump
