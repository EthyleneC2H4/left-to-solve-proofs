import ValePage1p27
namespace A366724.Vale

def hitsValeRun1p27m0 : Ark.Hits := [
  (-1450683,-73,27),(-1442163,-58,27),(-1627718,-13,27)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p27m0j0 : Ark.batch (row 1469900 1 27 hitsValeRun1p27m0 stored1p27) (-409) 343=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p27m0j1 : Ark.batch (row 1469900 1 27 hitsValeRun1p27m0 stored1p27) (-66) 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p27m0j2 : Ark.batch (row 1469900 1 27 hitsValeRun1p27m0 stored1p27) (-9) 57=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun1p27m0j3 : Ark.batch (row 1469900 1 27 hitsValeRun1p27m0 stored1p27) 48 362=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun1p27m0j0
#print axioms A366724.Vale.checkedValeRun1p27m0j1
#print axioms A366724.Vale.checkedValeRun1p27m0j2
#print axioms A366724.Vale.checkedValeRun1p27m0j3
