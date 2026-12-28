import PeakPage1p10
namespace A366724.Peak

def hitsPeakRun1p10m0 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1p10m0j0 : Ark.batch (row 4592000 1 10 hitsPeakRun1p10m0 stored1p10) (-2871) 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1p10m0j1 : Ark.batch (row 4592000 1 10 hitsPeakRun1p10m0 stored1p10) (-1271) 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1p10m0j2 : Ark.batch (row 4592000 1 10 hitsPeakRun1p10m0 stored1p10) 329 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1p10m0j3 : Ark.batch (row 4592000 1 10 hitsPeakRun1p10m0 stored1p10) 1929 943=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun1p10m0j0
#print axioms A366724.Peak.checkedPeakRun1p10m0j1
#print axioms A366724.Peak.checkedPeakRun1p10m0j2
#print axioms A366724.Peak.checkedPeakRun1p10m0j3
