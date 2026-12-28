import VistaSweep
namespace A366724.Vista

def grid20000x17 : Grid := ⟨221721117,295628156,3879352,4613353,26291543,31266090,189517127157001867181984948267889321231,9,7,10⟩
theorem knowngrid20000x17 : good (2*20000+1) grid20000x17 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x17a0 : Clean grid20000x17 20000 (-2487273) (-2487268) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x17 : Exclude 20000 221721117 295628156 :=
  exclude (g:=grid20000x17) knowngrid20000x17 sgrid20000x17a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x17
