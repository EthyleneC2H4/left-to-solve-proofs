import PeakPage2p6
namespace A366724.Peak

def hitsPeakRun2p6m1 : Ark.Hits := [
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun2p6m1j0 : Ark.batch (row 7289300 2 12 hitsPeakRun2p6m1 stored2p6) 462 23=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun2p6m1j1 : Ark.batch (row 7289300 2 12 hitsPeakRun2p6m1 stored2p6) 485 23=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun2p6m1j2 : Ark.batch (row 7289300 2 12 hitsPeakRun2p6m1 stored2p6) 508 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun2p6m1j3 : Ark.batch (row 7289300 2 12 hitsPeakRun2p6m1 stored2p6) 2108 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun2p6m1j4 : Ark.batch (row 7289300 2 12 hitsPeakRun2p6m1 stored2p6) 3708 849=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun2p6m1j0
#print axioms A366724.Peak.checkedPeakRun2p6m1j1
#print axioms A366724.Peak.checkedPeakRun2p6m1j2
#print axioms A366724.Peak.checkedPeakRun2p6m1j3
#print axioms A366724.Peak.checkedPeakRun2p6m1j4
