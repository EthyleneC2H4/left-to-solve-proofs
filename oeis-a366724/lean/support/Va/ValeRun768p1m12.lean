import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m12 : Ark.Hits := [
  (6175248,4371,768),(14352144,4371,768),(6366480,4467,768),(6562320,4563,768),(16274688,4608,768),
  (-67556496,4629,768),(-99114240,4656,768),(6762768,4659,768),(6967824,4755,768),(7177488,4851,768),
  (7391760,4947,768),(7610640,5043,768),(-32496528,5061,768),(-100819632,5103,768),(7834128,5139,768),
  (8062224,5235,768),(-59456880,5291,768),(8294928,5331,768),(8532240,5427,768),(8774160,5523,768),
  (9020688,5619,768),(9271824,5715,768),(9527568,5811,768),(9787920,5907,768),(10052880,6003,768),
  (10322448,6099,768),(-37688880,6135,768),(-9257616,6149,768),(10596624,6195,768),(-68472048,6819,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m12j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m12 stored768p1) 4339 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m12j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m12 stored768p1) 4862 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m12j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m12 stored768p1) 5385 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m12j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m12 stored768p1) 5908 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m12j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m12 stored768p1) 6431 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m12j0
#print axioms A366724.Vale.checkedValeRun768p1m12j1
#print axioms A366724.Vale.checkedValeRun768p1m12j2
#print axioms A366724.Vale.checkedValeRun768p1m12j3
#print axioms A366724.Vale.checkedValeRun768p1m12j4
