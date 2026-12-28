import CubicTable
namespace A366724.Jet

def oddSheet : Sheet where
  form := ⟨
      [(464598322912,0,0,0),(-464598322912,3,3,3),(-1357605827748,0,0,1),
       (1357605827748,2,3,3),(-1966500863748,0,0,2),(1966500863748,1,3,3),
       (2665308960573,0,0,3),(-2665308960573,0,3,3),(-337606033104,0,1,1),
       (337606033104,2,2,3),(-1873153945971,0,1,2),(1873153945971,1,2,3),
       (3626791221951,0,1,3),(-3626791221951,0,2,3),(5747682294054,0,2,2),
       (-5747682294054,1,1,3),(-316228701294,1,1,1),(316228701294,2,2,2),
       (6040137916359,1,1,2),(-6040137916359,1,2,2)],
      [(-37303428123648,0),(37303428123648,3),(111910284370944,1),(-111910284370944,2)]⟩
  step := 1
  high := -2001913090963033238324379648
  low := -9919520223152504832
  constant := list4 (947812861296) (-2843438583888) (2843438583888) (-947812861296)
  first := list4 (9952195758624) (-9952195758624) (-9952195758624) (9952195758624)
  second := list4 (-175237950551328) (139003632804960) (-139003632804960) (175237950551328)

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem oddSheet_top : Sheet.top oddSheet=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem oddSheet_bottom : Sheet.bottom oddSheet=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem oddSheet_index0 : Sheet.shiftTest oddSheet 0=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem oddSheet_index1 : Sheet.shiftTest oddSheet 1=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem oddSheet_index2 : Sheet.shiftTest oddSheet 2=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem oddSheet_index3 : Sheet.shiftTest oddSheet 3=true := by decide +kernel

theorem oddSheet_valid : oddSheet.Good := by
  refine ⟨by unfold Sheet.small;decide +kernel,oddSheet_top,oddSheet_bottom,?_⟩
  intro i
  have w : ∀ j : Index, j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by decide
  rcases w i with rfl|rfl|rfl|rfl
  · exact oddSheet_index0
  · exact oddSheet_index1
  · exact oddSheet_index2
  exact oddSheet_index3

end A366724.Jet
#print axioms A366724.Jet.oddSheet_valid
