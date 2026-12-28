import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m3 : Ark.Hits := [
  (98185488,-19149,768),(97247760,-19053,768),(96314640,-18957,768),(95946096,-18955,768),(95386128,-18861,768),
  (94462224,-18765,768),(93542928,-18669,768),(92628240,-18573,768),(91718160,-18477,768),(90812688,-18381,768),
  (89911824,-18285,768),(89015568,-18189,768),(88123920,-18093,768),(87236880,-17997,768),(179901888,-17964,768),
  (86354448,-17901,768),(105237936,-17887,768),(85476624,-17805,768),(84603408,-17709,768),(83734800,-17613,768),
  (88128816,-17607,768),(108929328,-17607,768),(82870800,-17517,768),(82528704,-17500,768),(82011408,-17421,768),
  (81156624,-17325,768),(80306448,-17229,768),(79460880,-17133,768),(78619920,-17037,768),(77783568,-16941,768),
  (81905856,-16860,768),(76951824,-16845,768),(76124688,-16749,768),(75302160,-16653,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m3j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m3 stored768p1) (-19196) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m3j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m3 stored768p1) (-18673) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m3j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m3 stored768p1) (-18150) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m3j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m3 stored768p1) (-17627) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m3j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m3 stored768p1) (-17104) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m3j0
#print axioms A366724.Vale.checkedValeRun768p1m3j1
#print axioms A366724.Vale.checkedValeRun768p1m3j2
#print axioms A366724.Vale.checkedValeRun768p1m3j3
#print axioms A366724.Vale.checkedValeRun768p1m3j4
