import VistaSweep
namespace A366724.Vista

def grid20000x8 : Grid := ⟨16647861,22197148,16585,19723,423668,503829,140464840106412548780761756873460579654231,82,36,51⟩
theorem knowngrid20000x8 : good (2*20000+1) grid20000x8 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x8a0 : Clean grid20000x8 20000 (-40080) (-40039) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x8 : Exclude 20000 16647861 22197148 :=
  exclude (g:=grid20000x8) knowngrid20000x8 sgrid20000x8a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x8
