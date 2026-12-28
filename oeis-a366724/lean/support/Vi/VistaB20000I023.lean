import VistaSweep
namespace A366724.Vista

def grid20000x23 : Grid := ⟨1245774613,1600080001,56462438,67145533,82753981,98411623,23609747852457320492156951002877277603,11,8,12⟩
theorem knowngrid20000x23 : good (2*20000+1) grid20000x23 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x23a0 : Clean grid20000x23 20000 (-7828821) (-7828815) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x23 : Exclude 20000 1245774613 1600080001 :=
  exclude (g:=grid20000x23) knowngrid20000x23 sgrid20000x23a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x23
