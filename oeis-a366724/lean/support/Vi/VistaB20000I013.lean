import VistaSweep
namespace A366724.Vista

def grid20000x13 : Grid := ⟨70153948,93538597,863921,1027381,3015431,3585972,2267194416358676998646161034186887265886,28,16,24⟩
theorem knowngrid20000x13 : good (2*20000+1) grid20000x13 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x13a0 : Clean grid20000x13 20000 (-285270) (-285256) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x13 : Exclude 20000 70153948 93538597 :=
  exclude (g:=grid20000x13) knowngrid20000x13 sgrid20000x13a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x13
