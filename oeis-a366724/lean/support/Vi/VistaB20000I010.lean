import VistaSweep
namespace A366724.Vista

def grid20000x10 : Grid := ⟨29596197,39461596,16585,19723,423668,503829,25669547755985849487533333564040534904413,51,68,91⟩
theorem knowngrid20000x10 : good (2*20000+1) grid20000x10 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x10a0 : Clean grid20000x10 20000 (-40080) (-40054) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x10 : Exclude 20000 29596197 39461596 :=
  exclude (g:=grid20000x10) knowngrid20000x10 sgrid20000x10a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x10
