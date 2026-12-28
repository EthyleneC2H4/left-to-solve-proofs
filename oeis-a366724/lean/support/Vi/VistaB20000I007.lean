import VistaSweep
namespace A366724.Vista

def grid20000x7 : Grid := ⟨12485896,16647861,16585,19723,423668,503829,331147192497571156541867112400049394891079,157,23,38⟩
theorem knowngrid20000x7 : good (2*20000+1) grid20000x7 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x7a0 : Clean grid20000x7 20000 (-40080) (-40001) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x7 : Exclude 20000 12485896 16647861 :=
  exclude (g:=grid20000x7) knowngrid20000x7 sgrid20000x7a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x7
