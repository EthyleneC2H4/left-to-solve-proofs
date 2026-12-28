import VistaSweep
namespace A366724.Vista

def grid20000x16 : Grid := ⟨166290838,221721117,3879352,4613353,26291543,31266090,313586585874545234686912426894296956382,11,4,7⟩
theorem knowngrid20000x16 : good (2*20000+1) grid20000x16 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x16a0 : Clean grid20000x16 20000 (-2487273) (-2487267) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x16 : Exclude 20000 166290838 221721117 :=
  exclude (g:=grid20000x16) knowngrid20000x16 sgrid20000x16a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x16
