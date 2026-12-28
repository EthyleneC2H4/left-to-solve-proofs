import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m7 : Ark.Hits := [
  (100859904,-8704,768),(130051824,-8691,768),(23095824,-8685,768),(81995280,-8685,768),(22660368,-8589,768),
  (9440784,-8509,768),(8251200,-8500,768),(22229520,-8493,768),(77729280,-8448,768),(21803280,-8397,768),
  (21381648,-8301,768),(20964624,-8205,768),(20552208,-8109,768),(20144400,-8013,768),(19741200,-7917,768),
  (68579088,-7917,768),(19342608,-7821,768),(18948624,-7725,768),(64677120,-7680,768),(122746992,-7659,768),
  (18559248,-7629,768),(18174480,-7533,768),(72093936,-7507,768),(17794320,-7437,768),(-523056,-7353,768),
  (17418768,-7341,768),(17047824,-7245,768),(16681488,-7149,768),(56342544,-7149,768),(23850960,-7113,768),
  (16319760,-7053,768),(15962640,-6957,768),(52804608,-6912,768),(15610128,-6861,768),(15262224,-6765,768),
  (14918928,-6669,768),(14580240,-6573,768),(14246160,-6477,768),(13916688,-6381,768),(45285648,-6381,768),
  (13591824,-6285,768),(13271568,-6189,768),(42111744,-6144,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m7j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m7 stored768p1) (-8736) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m7j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m7 stored768p1) (-8213) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m7j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m7 stored768p1) (-7690) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m7j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m7 stored768p1) (-7167) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m7j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m7 stored768p1) (-6644) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m7j0
#print axioms A366724.Vale.checkedValeRun768p1m7j1
#print axioms A366724.Vale.checkedValeRun768p1m7j2
#print axioms A366724.Vale.checkedValeRun768p1m7j3
#print axioms A366724.Vale.checkedValeRun768p1m7j4
