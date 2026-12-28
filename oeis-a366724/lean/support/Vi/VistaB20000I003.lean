import VistaSweep
namespace A366724.Vista

def grid20000x3 : Grid := ⟨3950616,5267488,7542,8969,9043,10754,10388095789496372659751692254669225923792547,404,164,323⟩
theorem knowngrid20000x3 : good (2*20000+1) grid20000x3 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a0 : Clean grid20000x3 20000 (-855) (-832) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a1 : Clean grid20000x3 20000 (-832) (-809) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a2 : Clean grid20000x3 20000 (-809) (-786) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a3 : Clean grid20000x3 20000 (-786) (-763) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a4 : Clean grid20000x3 20000 (-763) (-740) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a5 : Clean grid20000x3 20000 (-740) (-717) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a6 : Clean grid20000x3 20000 (-717) (-694) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a7 : Clean grid20000x3 20000 (-694) (-671) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x3a8 : Clean grid20000x3 20000 (-671) (-653) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x3 : Exclude 20000 3950616 5267488 :=
  exclude (g:=grid20000x3) knowngrid20000x3 (fuse (fuse (fuse sgrid20000x3a0
        sgrid20000x3a1)
        (fuse sgrid20000x3a2
        sgrid20000x3a3))
        (fuse (fuse sgrid20000x3a4
        sgrid20000x3a5)
        (fuse sgrid20000x3a6
        (fuse sgrid20000x3a7
        sgrid20000x3a8))))

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x3
