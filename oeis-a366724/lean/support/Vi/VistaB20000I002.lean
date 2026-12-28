import VistaSweep
namespace A366724.Vista

def grid20000x2 : Grid := ⟨2962962,3950616,7542,8969,9043,10754,24616021961517338556081585595538709701229309,455,-4,242⟩
theorem knowngrid20000x2 : good (2*20000+1) grid20000x2 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a0 : Clean grid20000x2 20000 (-855) (-840) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a1 : Clean grid20000x2 20000 (-840) (-825) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a2 : Clean grid20000x2 20000 (-825) (-810) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a3 : Clean grid20000x2 20000 (-810) (-795) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a4 : Clean grid20000x2 20000 (-795) (-780) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a5 : Clean grid20000x2 20000 (-780) (-765) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a6 : Clean grid20000x2 20000 (-765) (-750) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a7 : Clean grid20000x2 20000 (-750) (-735) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a8 : Clean grid20000x2 20000 (-735) (-720) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a9 : Clean grid20000x2 20000 (-720) (-705) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a10 : Clean grid20000x2 20000 (-705) (-690) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a11 : Clean grid20000x2 20000 (-690) (-675) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a12 : Clean grid20000x2 20000 (-675) (-660) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a13 : Clean grid20000x2 20000 (-660) (-645) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a14 : Clean grid20000x2 20000 (-645) (-630) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x2a15 : Clean grid20000x2 20000 (-630) (-627) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x2 : Exclude 20000 2962962 3950616 :=
  exclude (g:=grid20000x2) knowngrid20000x2 (fuse (fuse (fuse (fuse sgrid20000x2a0
        sgrid20000x2a1)
        (fuse sgrid20000x2a2
        sgrid20000x2a3))
        (fuse (fuse sgrid20000x2a4
        sgrid20000x2a5)
        (fuse sgrid20000x2a6
        sgrid20000x2a7)))
        (fuse (fuse (fuse sgrid20000x2a8
        sgrid20000x2a9)
        (fuse sgrid20000x2a10
        sgrid20000x2a11))
        (fuse (fuse sgrid20000x2a12
        sgrid20000x2a13)
        (fuse sgrid20000x2a14
        sgrid20000x2a15))))

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x2
