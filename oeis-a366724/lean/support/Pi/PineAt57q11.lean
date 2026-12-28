import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime313065684317 : Nat.Prime 313065684317 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 42 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 313065684317-1=2^2*(7*(11*(23*(44193349)))) by decide] at t
  have f : q=2 ∨ q=7 ∨ q=11 ∨ q=23 ∨ q=44193349 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))))
  rcases f with rfl|rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 42 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray57_11 : Frame := ⟨-40623164082010000,14484441079187522495241856,-190784732548254336,68012736881809432869696384,88035672104719776,-31386724581636091581458688⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray57_11_test :
    Witness ray57_11 (1398797) (-357762852560) (-185410786549197547877760) (626131368634) 552 119557481960 313065684317 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime313065684317
  · rw [jacobiSym.mod_left,show quart (1398797) (-357762852560) (-185410786549197547877760) (-119557481960) 1 %
        ((313065684317:ℕ):ℤ)=163851319622 by decide]
    norm_num
  · refine ⟨-8961317598214716609928670468891188268777817081,50888775803710196760977452103,?_⟩
    intro p hp h j m
    have a : p ∣ 2^12*(3^4*(23^3)) := by
      rw [show 2^12*(3^4*(23^3))=(4036718592:ℕ) by decide]
      rw [show (-8961317598214716609928670468891188268777817081:ℤ)*ray57_11.pair+(50888775803710196760977452103)*ray57_11.res=4036718592 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray57_11,quart]
  ring

theorem ray57_11_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 11 46 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=23) (k:=17) (by decide) (by decide) p h
  apply ray57_11_test.deny (x:=x/529+136) (y:=y/12167) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,529*j,f,(show Odd (529:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/148035889

theorem ray57_11_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+68*g) ≠ 2*Stone.P (a+57*g) := by
  intro r
  apply ray57_11_empty a g p
  unfold AP
  rw [show a+g*(11+46)+g*11=a+68*g by ring,
      show a+g*(11+46)=a+57*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime313065684317
#print axioms A366724.Pine.ray57_11_test
#print axioms A366724.Pine.ray57_11_empty
#print axioms A366724.Pine.ray57_11_jump
