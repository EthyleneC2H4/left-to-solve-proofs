import PylonNine

namespace A366724.Pine
open Finset 
noncomputable section

open Birch Weld

set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime15455550960137 : Nat.Prime 15455550960137 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 47 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 15455550960137-1=2^3*(7*(439*(13267*(47387)))) by decide] at t
  have f : q=2 ∨ q=7 ∨ q=439 ∨ q=13267 ∨ q=47387 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))))
  rcases f with rfl|rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 47 _ (by decide)] <;> decide +kernel

open Helix Keel Fork

def ray49_19 : Frame := ⟨-1084488997567152,108446005213843922098560,-17804794706077824,1781135947980112343184000,-4394212756378416,439496383211328842415360⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray49_19_test :
    Witness ray49_19 (252717) (-1611716894035920) (-418166960647956096009600) (30911101920274) 24 14155335781356 15455550960137 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime15455550960137
  · rw [jacobiSym.mod_left,show quart (252717) (-1611716894035920) (-418166960647956096009600) (-14155335781356) 1 %
        ((15455550960137:ℕ):ℤ)=15257256377223 by decide]
    norm_num
  · refine ⟨-6467526129493779209425910963571427837340169605,-736402646150483142241968334796,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3^4*(5)) := by
      rw [show 2^11*(3^4*(5))=(829440:ℕ) by decide]
      rw [show (-6467526129493779209425910963571427837340169605:ℤ)*ray49_19.pair+(-736402646150483142241968334796)*ray49_19.res=829440 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with r|r|r
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp (hp.dvd_of_dvd_pow r))] at j
      norm_num at j
    · rw [((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp r)] at j
      norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray49_19,quart]
  ring

theorem ray49_19_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 19 30 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=15) (k:=17) (by decide) (by decide) p h
  apply ray49_19_test.deny (x:=x/225+136) (y:=y/3375) _ (j:=136) (by decide)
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

theorem ray49_19_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+68*g) ≠ 2*Stone.P (a+49*g) := by
  intro r
  apply ray49_19_empty a g p
  unfold AP
  rw [show a+g*(19+30)+g*19=a+68*g by ring,
      show a+g*(19+30)=a+49*g by ring]
  exact r

end
end A366724.Pine
#print axioms A366724.Pine.prime15455550960137
#print axioms A366724.Pine.ray49_19_test
#print axioms A366724.Pine.ray49_19_empty
#print axioms A366724.Pine.ray49_19_jump
