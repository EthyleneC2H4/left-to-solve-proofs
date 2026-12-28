import PeakPage1n5
namespace A366724.Peak

def hitsPeakRun1n5m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1n5m1j0 : Ark.batch (row 4592000 1 (-5) hitsPeakRun1n5m1 stored1n5) 1407 18=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1n5m1j1 : Ark.batch (row 4592000 1 (-5) hitsPeakRun1n5m1 stored1n5) 1425 18=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1n5m1j2 : Ark.batch (row 4592000 1 (-5) hitsPeakRun1n5m1 stored1n5) 1443 18=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1n5m1j3 : Ark.batch (row 4592000 1 (-5) hitsPeakRun1n5m1 stored1n5) 1461 18=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun1n5m1j4 : Ark.batch (row 4592000 1 (-5) hitsPeakRun1n5m1 stored1n5) 1479 1393=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun1n5m1j0
#print axioms A366724.Peak.checkedPeakRun1n5m1j1
#print axioms A366724.Peak.checkedPeakRun1n5m1j2
#print axioms A366724.Peak.checkedPeakRun1n5m1j3
#print axioms A366724.Peak.checkedPeakRun1n5m1j4
