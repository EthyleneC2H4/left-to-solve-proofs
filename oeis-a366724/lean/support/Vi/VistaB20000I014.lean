import VistaSweep
namespace A366724.Vista

def grid20000x14 : Grid := ⟨93538597,124718129,3879352,4613353,18532839,22039384,1092111848399752717812114102262116749873,30,-1,4⟩
theorem knowngrid20000x14 : good (2*20000+1) grid20000x14 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x14a0 : Clean grid20000x14 20000 (-1753272) (-1753257) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x14 : Exclude 20000 93538597 124718129 :=
  exclude (g:=grid20000x14) knowngrid20000x14 sgrid20000x14a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x14
