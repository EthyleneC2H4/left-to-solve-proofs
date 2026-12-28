import VistaSweep
namespace A366724.Vista

def grid20000x9 : Grid := ⟨22197148,29596197,16585,19723,423668,503829,59830186859222387170022278377008517077230,55,50,68⟩
theorem knowngrid20000x9 : good (2*20000+1) grid20000x9 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x9a0 : Clean grid20000x9 20000 (-40080) (-40052) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x9 : Exclude 20000 22197148 29596197 :=
  exclude (g:=grid20000x9) knowngrid20000x9 sgrid20000x9a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x9
