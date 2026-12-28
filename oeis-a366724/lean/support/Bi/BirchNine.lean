import BirchFinal

/- BirchLucas9 -/
section
namespace A366724.Birch
open Finset 
noncomputable section

set_option maxHeartbeats 1500000 in
set_option maxRecDepth 21000 in
theorem prime410 : Nat.Prime 410112737 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 41 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 410112737-1=2^5*(11*(37*31489)) by decide] at t
  have f : q=2 ∨ q=11 ∨ q=37 ∨ q=31489 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by decide)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by decide)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by decide)).mp r)))
    exact Or.inr (Or.inr (Or.inr ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
  rcases f with rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 41 _ (by decide)] <;> decide +kernel

end
end A366724.Birch
#print axioms A366724.Birch.prime410
end

/- BirchMore9 -/
section
namespace A366724.Birch
open Finset 
noncomputable section

open Helix Keel Fork Weld

def ray35_9 : Frame := ⟨-1019914822448,96239044782679167360,-15170890367104,1459578169765194429056,3933761265456,-374791116098752472832⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray35_9_test :
    Witness ray35_9 (142397) (-9425597568464) (-1854690410850001536384) (820225474) 136 222833604 410112737 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime410
  · rw [jacobiSym.mod_left,show quart (142397) (-9425597568464) (-1854690410850001536384) (-222833604) 1 %
        ((410112737:ℕ):ℤ)=47084809 by decide]
    norm_num
  · refine ⟨-586802422244039328931542006131462249881,75689662054697761734029946,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3*13^1) := by
      rw [show 2^11*(3*13^1)=(79872:ℕ) by decide]
      rw [show (-586802422244039328931542006131462249881:ℤ)*ray35_9.pair+(75689662054697761734029946)*ray35_9.res=79872 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with a|a|a
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow a))
    · rw [(Nat.prime_dvd_prime_iff_eq hp (by decide)).mp a] at j
      norm_num at j
    rw [(Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow a)] at j
    norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray35_9,quart]
  ring

theorem ray35_9_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 9 26 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=13) (k:=11) (by decide) (by decide) p h
  apply ray35_9_test.deny (x:=x/169+136) (y:=y/2197) _ (j:=136) (by decide)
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

theorem ray35_9_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+44*g) ≠ 2*Stone.P (a+35*g) := by
  intro r
  apply ray35_9_empty a g p
  unfold AP
  rw [show a+g*(9+26)+g*9=a+44*g by ring,
      show a+g*(9+26)=a+35*g by ring]
  exact r

end
end A366724.Birch
#print axioms A366724.Birch.ray35_9_test
#print axioms A366724.Birch.ray35_9_empty
#print axioms A366724.Birch.ray35_9_jump
end
