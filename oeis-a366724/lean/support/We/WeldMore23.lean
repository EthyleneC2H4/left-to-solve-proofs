import WeldObstruction

namespace A366724.Weld
open Finset 
noncomputable section

open Helix Keel Fork

def ray29_23 : Frame := ⟨-32847504,891104366865024,-964354176,19159843613399424,-225469440,4368722780623104⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray29_23_test :
    Trial ray29_23 (-3) (-499125438075600) (2086700583317739776640) (1674226) 24 318508 837113 := by
  refine ⟨?_,by decide,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · norm_num
  · rw [jacobiSym.mod_left,show quart (-3) (-499125438075600) (2086700583317739776640) (-318508) 1 %
        ((837113:ℕ):ℤ)=715886 by decide]
    norm_num
  · exact ⟨-48280326086252851170342754,8769425988811557,14,4,by decide⟩
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray29_23,quart]
  ring

theorem ray29_23_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 23 6 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=3) (k:=13) (by decide) (by decide) p h
  apply ray29_23_test.deny (x:=x/9+136) (y:=y/27) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,9*j,f,(show Odd (9:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/729

theorem ray29_23_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+52*g) ≠ 2*Stone.P (a+29*g) := by
  intro r
  apply ray29_23_empty a g p
  unfold AP
  rw [show a+g*(23+6)+g*23=a+52*g by ring,
      show a+g*(23+6)=a+29*g by ring]
  exact r

end
end A366724.Weld
#print axioms A366724.Weld.ray29_23_test
#print axioms A366724.Weld.ray29_23_empty
#print axioms A366724.Weld.ray29_23_jump
