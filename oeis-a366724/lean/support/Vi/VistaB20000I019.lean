import VistaSweep
namespace A366724.Vista

def grid20000x19 : Grid := ⟨394170874,525561165,3879352,4613353,26291543,31266090,84023441294176336564254007254029163259,9,13,18⟩
theorem knowngrid20000x19 : good (2*20000+1) grid20000x19 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x19a0 : Clean grid20000x19 20000 (-2487273) (-2487268) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x19 : Exclude 20000 394170874 525561165 :=
  exclude (g:=grid20000x19) knowngrid20000x19 sgrid20000x19a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x19
