import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m4 : Ark.Hits := [
  (74484240,-16557,768),(73670928,-16461,768),(72862224,-16365,768),(72058128,-16269,768),(190310544,-16261,768),
  (71258640,-16173,768),(70463760,-16077,768),(69673488,-15981,768),(68887824,-15885,768),(68106768,-15789,768),
  (67330320,-15693,768),(66558480,-15597,768),(65791248,-15501,768),(65028624,-15405,768),(64270608,-15309,768),
  (63517200,-15213,768),(95640528,-15145,768),(62768400,-15117,768),(62024208,-15021,768),(61284624,-14925,768),
  (60549648,-14829,768),(59819280,-14733,768),(112611072,-14656,768),(59093520,-14637,768),(58372368,-14541,768),
  (57655824,-14445,768),(56943888,-14349,768),(56236560,-14253,768),(55533840,-14157,768),(54835728,-14061,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m4j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m4 stored768p1) (-16581) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m4j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m4 stored768p1) (-16058) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m4j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m4 stored768p1) (-15535) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m4j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m4 stored768p1) (-15012) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m4j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m4 stored768p1) (-14489) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m4j0
#print axioms A366724.Vale.checkedValeRun768p1m4j1
#print axioms A366724.Vale.checkedValeRun768p1m4j2
#print axioms A366724.Vale.checkedValeRun768p1m4j3
#print axioms A366724.Vale.checkedValeRun768p1m4j4
