import CubicTable
namespace A366724.Jet

def evenSheet : Sheet where
  form := ⟨
      [(19491466942,0,0,0),(19491466942,3,3,3),(26233321634,0,0,1),
       (26233321634,2,3,3),(-71732083266,0,0,2),(-71732083266,1,3,3),
       (37388771711,0,0,3),(37388771711,0,3,3),(-102794835334,0,1,1),
       (-102794835334,2,2,3),(348207658605,0,1,2),(348207658605,1,2,3),
       (-244473690620,0,1,3),(-244473690620,0,2,3),(234052018606,0,2,2),
       (234052018606,1,1,3),(66312339588,1,1,1),(66312339588,2,2,2),
       (-312684967866,1,1,2),(-312684967866,1,2,2)],
      [(-1356439297752,0),(-1356439297752,3),(1356439297752,1),(1356439297752,2)]⟩
  step := 0
  high := -17013068563016984612044800
  low := 170905755951243264
  constant := list4 (70160653332) (-70160653332) (-70160653332) (70160653332)
  first := list4 (-843273061092) (1407248729964) (-1407248729964) (843273061092)
  second := fun _ ↦ 0

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem evenSheet_top : Sheet.top evenSheet=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem evenSheet_bottom : Sheet.bottom evenSheet=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem evenSheet_index0 : Sheet.shiftTest evenSheet 0=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem evenSheet_index1 : Sheet.shiftTest evenSheet 1=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem evenSheet_index2 : Sheet.shiftTest evenSheet 2=true := by decide +kernel

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem evenSheet_index3 : Sheet.shiftTest evenSheet 3=true := by decide +kernel

theorem evenSheet_valid : evenSheet.Good := by
  refine ⟨by unfold Sheet.small;decide +kernel,evenSheet_top,evenSheet_bottom,?_⟩
  intro i
  have w : ∀ j : Index, j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by decide
  rcases w i with rfl|rfl|rfl|rfl
  · exact evenSheet_index0
  · exact evenSheet_index1
  · exact evenSheet_index2
  exact evenSheet_index3

end A366724.Jet
#print axioms A366724.Jet.evenSheet_valid
