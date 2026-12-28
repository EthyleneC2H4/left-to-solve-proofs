import VistaSweep
namespace A366724.Vista

def grid20000x11 : Grid := ⟨39461596,52615461,863921,1027381,3015431,3585972,11150855585300557432801992882606346118194,45,0,13⟩
theorem knowngrid20000x11 : good (2*20000+1) grid20000x11 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x11a0 : Clean grid20000x11 20000 (-285270) (-285247) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x11 : Exclude 20000 39461596 52615461 :=
  exclude (g:=grid20000x11) knowngrid20000x11 sgrid20000x11a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x11
