import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m6 : Ark.Hits := [
  (36594960,-11277,768),(36035088,-11181,768),(35479824,-11085,768),(34929168,-10989,768),(129321744,-10989,768),
  (34383120,-10893,768),(58956864,-10884,768),(33841680,-10797,768),(123963648,-10752,768),(33304848,-10701,768),
  (32772624,-10605,768),(32245008,-10509,768),(31722000,-10413,768),(31203600,-10317,768),(30689808,-10221,768),
  (112366608,-10221,768),(30180624,-10125,768),(29676048,-10029,768),(107372544,-9984,768),(29176080,-9933,768),
  (28680720,-9837,768),(28189968,-9741,768),(27703824,-9645,768),(27222288,-9549,768),(26745360,-9453,768),
  (96591120,-9453,768),(133774800,-9417,768),(26273040,-9357,768),(25805328,-9261,768),(91961088,-9216,768),
  (25342224,-9165,768),(24883728,-9069,768),(24429840,-8973,768),(11766336,-8932,768),(23980560,-8877,768),
  (23535888,-8781,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m6j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m6 stored768p1) (-11351) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m6j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m6 stored768p1) (-10828) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m6j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m6 stored768p1) (-10305) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m6j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m6 stored768p1) (-9782) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m6j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m6 stored768p1) (-9259) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m6j0
#print axioms A366724.Vale.checkedValeRun768p1m6j1
#print axioms A366724.Vale.checkedValeRun768p1m6j2
#print axioms A366724.Vale.checkedValeRun768p1m6j3
#print axioms A366724.Vale.checkedValeRun768p1m6j4
