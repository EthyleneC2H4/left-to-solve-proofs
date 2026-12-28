import VistaSweep
namespace A366724.Vista

def grid20000x4 : Grid := ⟨5267488,7023317,16585,19723,9043,10754,4384886554554716308136325168602079271441721,454,-61,16⟩
theorem knowngrid20000x4 : good (2*20000+1) grid20000x4 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x4a0 : Clean grid20000x4 20000 (-855) (-808) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x4a1 : Clean grid20000x4 20000 (-808) (-761) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x4a2 : Clean grid20000x4 20000 (-761) (-714) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x4a3 : Clean grid20000x4 20000 (-714) (-667) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x4a4 : Clean grid20000x4 20000 (-667) (-628) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x4 : Exclude 20000 5267488 7023317 :=
  exclude (g:=grid20000x4) knowngrid20000x4 (fuse (fuse sgrid20000x4a0
        sgrid20000x4a1)
        (fuse sgrid20000x4a2
        (fuse sgrid20000x4a3
        sgrid20000x4a4)))

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x4
