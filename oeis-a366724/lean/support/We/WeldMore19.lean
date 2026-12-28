import WeldObstruction

namespace A366724.Weld
open Finset 
noncomputable section

open Helix Keel Fork

def ray19_17 : Frame := ⟨-1163767312,-6482342150254464,-14916841600,-77069718294432384,-4157241504,-22367916139339776⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray19_17_test :
    Trial ray19_17 (-403) (-27460993052880) (49031090354958756480) (9323026) 40 805469 4661513 := by
  refine ⟨?_,by decide,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · norm_num
  · rw [jacobiSym.mod_left,show quart (-403) (-27460993052880) (49031090354958756480) (-805469) 1 %
        ((4661513:ℕ):ℤ)=1445090 by decide]
    norm_num
  · exact ⟨899712925350786701041115343341,121067847630781772494,12,1,by decide⟩
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray19_17,quart]
  ring

theorem ray19_17_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 17 2 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=1) (k:=9) (by decide) (by decide) p h
  apply ray19_17_test.deny (x:=x/1+136) (y:=y/1) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,1*j,f,(show Odd (1:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/1

theorem ray19_17_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+36*g) ≠ 2*Stone.P (a+19*g) := by
  intro r
  apply ray19_17_empty a g p
  unfold AP
  rw [show a+g*(17+2)+g*17=a+36*g by ring,
      show a+g*(17+2)=a+19*g by ring]
  exact r

end
end A366724.Weld
#print axioms A366724.Weld.ray19_17_test
#print axioms A366724.Weld.ray19_17_empty
#print axioms A366724.Weld.ray19_17_jump
