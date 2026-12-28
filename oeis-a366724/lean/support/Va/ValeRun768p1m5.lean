import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m5 : Ark.Hits := [
  (54142224,-13965,768),(53453328,-13869,768),(52769040,-13773,768),(52089360,-13677,768),(51414288,-13581,768),
  (86379024,-13549,768),(52627200,-13488,768),(50743824,-13485,768),(50077968,-13389,768),(49416720,-13293,768),
  (48760080,-13197,768),(48108048,-13101,768),(47460624,-13005,768),(46817808,-12909,768),(46179600,-12813,768),
  (43190016,-12720,768),(45546000,-12717,768),(44917008,-12621,768),(44292624,-12525,768),(43672848,-12429,768),
  (43057680,-12333,768),(160684800,-12288,768),(145701456,-12273,768),(42447120,-12237,768),(41841168,-12141,768),
  (51924624,-12069,768),(68627184,-12067,768),(41239824,-12045,768),(40643088,-11949,768),(40050960,-11853,768),
  (39463440,-11757,768),(147456528,-11757,768),(38880528,-11661,768),(38302224,-11565,768),(141734400,-11520,768),
  (37728528,-11469,768),(37159440,-11373,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m5j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m5 stored768p1) (-13966) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m5j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m5 stored768p1) (-13443) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m5j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m5 stored768p1) (-12920) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m5j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m5 stored768p1) (-12397) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m5j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m5 stored768p1) (-11874) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m5j0
#print axioms A366724.Vale.checkedValeRun768p1m5j1
#print axioms A366724.Vale.checkedValeRun768p1m5j2
#print axioms A366724.Vale.checkedValeRun768p1m5j3
#print axioms A366724.Vale.checkedValeRun768p1m5j4
