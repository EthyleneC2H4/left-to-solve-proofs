import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m9 : Ark.Hits := [
  (6175248,-3501,768),(5988624,-3405,768),(5806608,-3309,768),(12854544,-3309,768),(5629200,-3213,768),
  (5456400,-3117,768),(11136768,-3072,768),(5288208,-3021,768),(5124624,-2925,768),(4965648,-2829,768),
  (4811280,-2733,768),(4661520,-2637,768),(-36203520,-2608,768),(4516368,-2541,768),(7695888,-2541,768),
  (4375824,-2445,768),(4239888,-2349,768),(6342144,-2304,768),(4108560,-2253,768),(3981840,-2157,768),
  (-35075760,-2065,768),(68978256,-2065,768),(3859728,-2061,768),(3742224,-1965,768),(47299632,-1911,768),
  (3629328,-1869,768),(58957584,-1789,768),(3521040,-1773,768),(3716880,-1773,768),(-32738304,-1680,768),
  (3417360,-1677,768),(3318288,-1581,768),(-26391216,-1537,768),(2727168,-1536,768),(3223824,-1485,768),
  (-45558192,-1441,768),(26416752,-1419,768),(3133968,-1389,768),(30879888,-1317,768),(3048720,-1293,768),
  (2968080,-1197,768),(2892048,-1101,768),(917520,-1005,768),(2820624,-1005,768),(25572816,-937,768),
  (2753808,-909,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m9j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m9 stored768p1) (-3506) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m9j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m9 stored768p1) (-2983) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m9j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m9 stored768p1) (-2460) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m9j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m9 stored768p1) (-1937) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m9j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m9 stored768p1) (-1414) 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m9j0
#print axioms A366724.Vale.checkedValeRun768p1m9j1
#print axioms A366724.Vale.checkedValeRun768p1m9j2
#print axioms A366724.Vale.checkedValeRun768p1m9j3
#print axioms A366724.Vale.checkedValeRun768p1m9j4
