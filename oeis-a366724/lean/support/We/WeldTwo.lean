import WeldObstruction

/- WeldFirst -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Helix Keel

def thirteen : Frame := ⟨2206608,2123298357120,31790127744,13222517582696832,288740304,176688992242944⟩

set_option maxRecDepth 25000 in
set_option maxHeartbeats 1500000 in
theorem thirteen_test :
    Trial thirteen (-3) (-168531174864) (-98887621490918784) (-55191194) 24 663397632 27595597 := by
  refine ⟨?_,by decide,by decide,Or.inr ⟨by decide,by decide⟩,by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · norm_num
  · rw [jacobiSym.mod_left,show quart (-3) (-168531174864) (-98887621490918784) (-663397632) 1 %
        ((27595597:ℕ):ℤ)=17071132 by decide]
    norm_num
  · exact ⟨3912175746089869541867256521,-5052200074831056526,11,4,by decide⟩
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,thirteen,quart]
  ring

end
end A366724.Weld
#print axioms A366724.Weld.thirteen_test
end

/- WeldSecond -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Helix Keel

def seventeen : Frame := ⟨-151894704,600641962061184,-2090941056,6545988940374144,569340720,-1981782702998784⟩

set_option maxRecDepth 25000 in
set_option maxHeartbeats 1500000 in
theorem seventeen_test :
    Trial seventeen (-3) (-3066174956880) (-2072252998015712640) (3630106) 24 54736464 1815053 := by
  refine ⟨?_,by decide,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · norm_num
  · rw [jacobiSym.mod_left,show quart (-3) (-3066174956880) (-2072252998015712640) (-54736464) 1 %
        ((1815053:ℕ):ℤ)=603107 by decide]
    norm_num
  · exact ⟨-80058901496503377060590947,56583601589574929,11,4,by decide⟩
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,seventeen,quart]
  ring

end
end A366724.Weld
#print axioms A366724.Weld.seventeen_test
end

/- WeldDouble -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Fork Helix Keel
theorem small {x : ℚ} (h : Sixteen x) : Sixteen (x/9) := by
  obtain ⟨u,v,p,q,z⟩ := h
  refine ⟨u,9*v,p,(show Odd (9:ℤ) by decide).mul q,?_⟩
  push_cast
  linear_combination z

theorem exclude_thirteen (a g : ℤ) (p : g ≠ 0) : ¬ AP a 7 6 g := by
  intro h
  obtain ⟨x,y,v,u⟩ := Keel.image (r:=3) (k:=5) (by decide) (by decide) p h
  apply thirteen_test.deny (x:=x/9+136) (y:=y/27) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    exact small u
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/729

theorem thirteen_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+20*g) ≠ 2*Stone.P (a+13*g) := by
  intro r
  apply exclude_thirteen a g p
  unfold AP
  rw [show a+g*(7+6)+g*7=a+20*g by ring,show a+g*(7+6)=a+13*g by ring]
  exact r


theorem exclude_seventeen (a g : ℤ) (p : g ≠ 0) : ¬ AP a 11 6 g := by
  intro h
  obtain ⟨x,y,v,u⟩ := Keel.image (r:=3) (k:=7) (by decide) (by decide) p h
  apply seventeen_test.deny (x:=x/9+136) (y:=y/27) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    exact small u
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/729

theorem seventeen_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+28*g) ≠ 2*Stone.P (a+17*g) := by
  intro r
  apply exclude_seventeen a g p
  unfold AP
  rw [show a+g*(11+6)+g*11=a+28*g by ring,show a+g*(11+6)=a+17*g by ring]
  exact r

end
end A366724.Weld
#print axioms A366724.Weld.small
#print axioms A366724.Weld.exclude_thirteen
#print axioms A366724.Weld.thirteen_jump
#print axioms A366724.Weld.exclude_seventeen
#print axioms A366724.Weld.seventeen_jump
end
