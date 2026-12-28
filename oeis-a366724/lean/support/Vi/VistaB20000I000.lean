import VistaSweep
namespace A366724.Vista

def grid20000x0 : Grid := ⟨1666667,2222222,37,44,1501,1785,138271141562667110611639943830258968175355237,475,1100,1473⟩
theorem knowngrid20000x0 : good (2*20000+1) grid20000x0 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a0 : Clean grid20000x0 20000 (-142) (-133) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a1 : Clean grid20000x0 20000 (-133) (-124) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a2 : Clean grid20000x0 20000 (-124) (-115) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a3 : Clean grid20000x0 20000 (-115) (-106) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a4 : Clean grid20000x0 20000 (-106) (-97) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a5 : Clean grid20000x0 20000 (-97) (-88) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a6 : Clean grid20000x0 20000 (-88) (-79) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a7 : Clean grid20000x0 20000 (-79) (-70) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a8 : Clean grid20000x0 20000 (-70) (-61) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a9 : Clean grid20000x0 20000 (-61) (-52) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a10 : Clean grid20000x0 20000 (-52) (-43) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a11 : Clean grid20000x0 20000 (-43) (-34) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a12 : Clean grid20000x0 20000 (-34) (-25) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a13 : Clean grid20000x0 20000 (-25) (-16) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a14 : Clean grid20000x0 20000 (-16) (-7) :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a15 : Clean grid20000x0 20000 (-7) 2 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a16 : Clean grid20000x0 20000 2 11 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a17 : Clean grid20000x0 20000 11 20 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a18 : Clean grid20000x0 20000 20 29 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a19 : Clean grid20000x0 20000 29 38 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a20 : Clean grid20000x0 20000 38 47 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a21 : Clean grid20000x0 20000 47 56 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a22 : Clean grid20000x0 20000 56 65 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a23 : Clean grid20000x0 20000 65 74 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a24 : Clean grid20000x0 20000 74 83 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a25 : Clean grid20000x0 20000 83 92 :=
  clean (by decide +kernel)

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x0a26 : Clean grid20000x0 20000 92 96 :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x0 : Exclude 20000 1666667 2222222 :=
  exclude (g:=grid20000x0) knowngrid20000x0 (fuse (fuse (fuse (fuse sgrid20000x0a0
        (fuse sgrid20000x0a1
        sgrid20000x0a2))
        (fuse sgrid20000x0a3
        (fuse sgrid20000x0a4
        sgrid20000x0a5)))
        (fuse (fuse sgrid20000x0a6
        (fuse sgrid20000x0a7
        sgrid20000x0a8))
        (fuse (fuse sgrid20000x0a9
        sgrid20000x0a10)
        (fuse sgrid20000x0a11
        sgrid20000x0a12))))
        (fuse (fuse (fuse sgrid20000x0a13
        (fuse sgrid20000x0a14
        sgrid20000x0a15))
        (fuse (fuse sgrid20000x0a16
        sgrid20000x0a17)
        (fuse sgrid20000x0a18
        sgrid20000x0a19)))
        (fuse (fuse sgrid20000x0a20
        (fuse sgrid20000x0a21
        sgrid20000x0a22))
        (fuse (fuse sgrid20000x0a23
        sgrid20000x0a24)
        (fuse sgrid20000x0a25
        sgrid20000x0a26)))))

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x0
