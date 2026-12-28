import VistaSweep
namespace A366724.Vista

def grid20000x15 : Grid := ⟨124718129,166290838,3879352,4613353,26291543,31266090,562464085572547057979075540709922769899,17,2,5⟩
theorem knowngrid20000x15 : good (2*20000+1) grid20000x15 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x15a0 : Clean grid20000x15 20000 (-2487273) (-2487264) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x15 : Exclude 20000 124718129 166290838 :=
  exclude (g:=grid20000x15) knowngrid20000x15 sgrid20000x15a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x15
