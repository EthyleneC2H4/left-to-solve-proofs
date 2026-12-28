import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m8 : Ark.Hits := [
  (12955920,-6093,768),(12644880,-5997,768),(12338448,-5901,768),(12036624,-5805,768),(11739408,-5709,768),
  (47043888,-5655,768),(11446800,-5613,768),(35408400,-5613,768),(11158800,-5517,768),(10875408,-5421,768),
  (32598528,-5376,768),(10596624,-5325,768),(10322448,-5229,768),(10052880,-5133,768),(9787920,-5037,768),
  (9527568,-4941,768),(9271824,-4845,768),(26710800,-4845,768),(9020688,-4749,768),(8774160,-4653,768),
  (24264960,-4608,768),(8532240,-4557,768),(8294928,-4461,768),(8062224,-4365,768),(7834128,-4269,768),
  (7610640,-4173,768),(7391760,-4077,768),(19192848,-4077,768),(7177488,-3981,768),(-18409200,-3949,768),
  (6967824,-3885,768),(17111040,-3840,768),(6762768,-3789,768),(-26993136,-3757,768),(6562320,-3693,768),
  (6366480,-3597,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m8j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m8 stored768p1) (-6121) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m8j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m8 stored768p1) (-5598) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m8j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m8 stored768p1) (-5075) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m8j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m8 stored768p1) (-4552) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m8j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m8 stored768p1) (-4029) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m8j0
#print axioms A366724.Vale.checkedValeRun768p1m8j1
#print axioms A366724.Vale.checkedValeRun768p1m8j2
#print axioms A366724.Vale.checkedValeRun768p1m8j3
#print axioms A366724.Vale.checkedValeRun768p1m8j4
