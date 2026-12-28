import BirchFinal

/- BirchLucas35 -/
section
namespace A366724.Birch
open Finset 
noncomputable section

set_option maxHeartbeats 1600000 in
set_option maxRecDepth 18000 in
theorem prime747 : Nat.Prime 747585759293 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 41 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 747585759293-1=2^2*(21391*8737153) by decide] at t
  have f : q=2 ∨ q=21391 ∨ q=8737153 := by
    rw [h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by decide)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    exact Or.inr (Or.inr ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
  rcases f with rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 41 _ (by decide)] <;> decide +kernel

end
end A366724.Birch
#print axioms A366724.Birch.prime747
end

/- BirchMore35 -/
section
namespace A366724.Birch
open Finset 
noncomputable section

open Helix Keel Fork Weld

def ray35_17 : Frame := ⟨-196796069177136,9357253516190776673664,-861218794705536,40914340259746532982912,411684969900240,-19566446880493412114688⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray35_17_test :
    Trial ray35_17 (32397) (-300782139722064) (-12460211955973316582784) (1495171518586) 24 283285638108 747585759293 := by
  refine ⟨?_,by decide,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime747
  · rw [jacobiSym.mod_left,show quart (32397) (-300782139722064) (-12460211955973316582784) (-283285638108) 1 %
        ((747585759293:ℕ):ℤ)=112727031707 by decide]
    norm_num
  · exact ⟨1817509975364359893415843015526001948161899,-2205610826137048524795982245,11,6,by decide⟩
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray35_17,quart]
  ring

theorem ray35_17_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 17 18 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=9) (k:=13) (by decide) (by decide) p h
  apply ray35_17_test.deny (x:=x/81+136) (y:=y/729) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,81*j,f,(show Odd (81:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/531441

theorem ray35_17_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+52*g) ≠ 2*Stone.P (a+35*g) := by
  intro r
  apply ray35_17_empty a g p
  unfold AP
  rw [show a+g*(17+18)+g*17=a+52*g by ring,
      show a+g*(17+18)=a+35*g by ring]
  exact r

end
end A366724.Birch
#print axioms A366724.Birch.ray35_17_test
#print axioms A366724.Birch.ray35_17_empty
#print axioms A366724.Birch.ray35_17_jump
end

/- BirchLucas25 -/
section
namespace A366724.Birch
open Finset 
noncomputable section

set_option maxHeartbeats 1500000 in
set_option maxRecDepth 21000 in
theorem prime517 : Nat.Prime 5173207673 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 41 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 5173207673-1=2^3*(19*(241*141221)) by decide] at t
  have f : q=2 ∨ q=19 ∨ q=241 ∨ q=141221 := by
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
#print axioms A366724.Birch.prime517
end

/- BirchMore25 -/
section
namespace A366724.Birch
open Finset 
noncomputable section

open Helix Keel Fork Weld

def ray25_11 : Frame := ⟨-50948417680,2074353802915959936,-662170582144,25525191538360010112,-183744595200,7276548583846746624⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray25_11_test :
    Witness ray25_11 (11597) (-13233563215824) (-179477428444563441024) (10346415346) 8 391829525 5173207673 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime517
  · rw [jacobiSym.mod_left,show quart (11597) (-13233563215824) (-179477428444563441024) (-391829525) 1 %
        ((5173207673:ℕ):ℤ)=321689745 by decide]
    norm_num
  · refine ⟨70572827443754748480755691856865606,184410846023094181918641,?_⟩
    intro p hp h j m
    have a : p ∣ 2^14*(3*7^1) := by
      rw [show 2^14*(3*7^1)=(344064:ℕ) by decide]
      rw [show (70572827443754748480755691856865606:ℤ)*ray25_11.pair+(184410846023094181918641)*ray25_11.res=344064 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with a|a|a
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow a))
    · rw [(Nat.prime_dvd_prime_iff_eq hp (by decide)).mp a] at j
      norm_num at j
    rw [(Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow a)] at j
    norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray25_11,quart]
  ring

theorem ray25_11_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 11 14 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=7) (k:=9) (by decide) (by decide) p h
  apply ray25_11_test.deny (x:=x/49+136) (y:=y/343) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,49*j,f,(show Odd (49:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/117649

theorem ray25_11_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+36*g) ≠ 2*Stone.P (a+25*g) := by
  intro r
  apply ray25_11_empty a g p
  unfold AP
  rw [show a+g*(11+14)+g*11=a+36*g by ring,
      show a+g*(11+14)=a+25*g by ring]
  exact r

end
end A366724.Birch
#print axioms A366724.Birch.ray25_11_test
#print axioms A366724.Birch.ray25_11_empty
#print axioms A366724.Birch.ray25_11_jump
end
