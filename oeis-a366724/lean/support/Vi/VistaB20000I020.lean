import VistaSweep
namespace A366724.Vista

def grid20000x20 : Grid := ⟨525561165,700748220,56462438,67145533,82753981,98411623,59588252167298809418756219632829312978,9,0,5⟩
theorem knowngrid20000x20 : good (2*20000+1) grid20000x20 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x20a0 : Clean grid20000x20 20000 (-7828821) (-7828816) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x20 : Exclude 20000 525561165 700748220 :=
  exclude (g:=grid20000x20) knowngrid20000x20 sgrid20000x20a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x20
