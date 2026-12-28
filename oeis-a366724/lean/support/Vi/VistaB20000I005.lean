import VistaSweep
namespace A366724.Vista

def grid20000x5 : Grid := ⟨7023317,9364422,16585,19723,9043,10754,1851680760979116976734154540507121030775698,569,-15,21⟩
theorem knowngrid20000x5 : good (2*20000+1) grid20000x5 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x5a0 : Clean grid20000x5 20000 (-855) (-753) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x5a1 : Clean grid20000x5 20000 (-753) (-651) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x5a2 : Clean grid20000x5 20000 (-651) (-570) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x5 : Exclude 20000 7023317 9364422 :=
  exclude (g:=grid20000x5) knowngrid20000x5 (fuse sgrid20000x5a0
        (fuse sgrid20000x5a1
        sgrid20000x5a2))

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x5
