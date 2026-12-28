import VistaSweep
namespace A366724.Vista

def grid20000x12 : Grid := ⟨52615461,70153948,863921,1027381,3015431,3585972,4945403631364534990514800341188438239494,31,9,18⟩
theorem knowngrid20000x12 : good (2*20000+1) grid20000x12 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x12a0 : Clean grid20000x12 20000 (-285270) (-285254) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x12 : Exclude 20000 52615461 70153948 :=
  exclude (g:=grid20000x12) knowngrid20000x12 sgrid20000x12a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x12
