import VistaSweep
namespace A366724.Vista

def grid20000x21 : Grid := ⟨700748220,934330960,56462438,67145533,82753981,98411623,43244441015511430288676868205215997944,9,3,7⟩
theorem knowngrid20000x21 : good (2*20000+1) grid20000x21 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x21a0 : Clean grid20000x21 20000 (-7828821) (-7828816) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x21 : Exclude 20000 700748220 934330960 :=
  exclude (g:=grid20000x21) knowngrid20000x21 sgrid20000x21a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x21
