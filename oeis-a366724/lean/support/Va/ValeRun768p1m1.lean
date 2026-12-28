import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m1 : Ark.Hits := [
  (155665680,-24333,768),(154479120,-24237,768),(153297168,-24141,768),(152119824,-24045,768),(150947088,-23949,768),
  (149778960,-23853,768),(148615440,-23757,768),(147456528,-23661,768),(146302224,-23565,768),(145152528,-23469,768),
  (144007440,-23373,768),(142866960,-23277,768),(141731088,-23181,768),(177901488,-23119,768),(140599824,-23085,768),
  (139473168,-22989,768),(138351120,-22893,768),(137233680,-22797,768),(136120848,-22701,768),(135012624,-22605,768),
  (133909008,-22509,768),(132810000,-22413,768),(131715600,-22317,768),(130625808,-22221,768),(129540624,-22125,768),
  (128460048,-22029,768),(122290224,-22023,768),(127384080,-21933,768),(126312720,-21837,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m1j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m1 stored768p1) (-24426) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m1j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m1 stored768p1) (-23903) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m1j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m1 stored768p1) (-23380) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m1j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m1 stored768p1) (-22857) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m1j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m1 stored768p1) (-22334) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m1j0
#print axioms A366724.Vale.checkedValeRun768p1m1j1
#print axioms A366724.Vale.checkedValeRun768p1m1j2
#print axioms A366724.Vale.checkedValeRun768p1m1j3
#print axioms A366724.Vale.checkedValeRun768p1m1j4
