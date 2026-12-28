import VistaSweep
namespace A366724.Vista

def grid20000x6 : Grid := ⟨9364422,12485896,16585,19723,423668,503829,782532849680850675637636893481368158209645,344,8,28⟩
theorem knowngrid20000x6 : good (2*20000+1) grid20000x6 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x6a0 : Clean grid20000x6 20000 (-40080) (-39912) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x6a1 : Clean grid20000x6 20000 (-39912) (-39908) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x6 : Exclude 20000 9364422 12485896 :=
  exclude (g:=grid20000x6) knowngrid20000x6 (fuse sgrid20000x6a0
        sgrid20000x6a1)

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x6
