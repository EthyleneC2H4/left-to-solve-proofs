import VistaSweep
namespace A366724.Vista

def grid20000x22 : Grid := ⟨934330960,1245774613,56462438,67145533,82753981,98411623,31822983902743068451889869811277904324,9,5,10⟩
theorem knowngrid20000x22 : good (2*20000+1) grid20000x22 := by decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 14000 in
theorem sgrid20000x22a0 : Clean grid20000x22 20000 (-7828821) (-7828816) :=
  clean (by decide +kernel)

set_option maxHeartbeats 3200000 in
theorem finishedgrid20000x22 : Exclude 20000 934330960 1245774613 :=
  exclude (g:=grid20000x22) knowngrid20000x22 sgrid20000x22a0

end A366724.Vista
#print axioms A366724.Vista.finishedgrid20000x22
