import VistaSweep
namespace A366724.Vista

def grid20000x18 : Grid := ⟨295628156,394170874,3879352,4613353,26291543,31266090,122869627418652698303895254032694119508,8,10,14⟩
theorem knowngrid20000x18 : good (2*20000+1) grid20000x18 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x18a0 : Clean grid20000x18 20000 (-2487273) (-2487269) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x18 : Exclude 20000 295628156 394170874 :=
  exclude (g:=grid20000x18) knowngrid20000x18 sgrid20000x18a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x18
