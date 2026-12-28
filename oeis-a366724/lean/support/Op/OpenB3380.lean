import OpenSound
namespace A366724.Opening
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3380 : region 3380 27 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3407 : region 3407 27 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3434 : region 3434 28 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3462 : region 3462 29 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3491 : region 3491 29 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3520 : region 3520 30 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3550 : region 3550 31 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3581 : region 3581 31 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3612 : region 3612 32 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3644 : region 3644 33 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3677 : region 3677 34 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3711 : region 3711 35 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3746 : region 3746 36 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3782 : region 3782 37 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3819 : region 3819 38 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3857 : region 3857 39 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3896 : region 3896 40 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3936 : region 3936 41 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3977 : region 3977 42 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4019 : region 4019 43 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4062 : region 4062 45 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4107 : region 4107 46 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4153 : region 4153 48 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4201 : region 4201 49 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4250 : region 4250 51 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4301 : region 4301 52 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4353 : region 4353 54 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4407 : region 4407 56 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4463 : region 4463 58 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4521 : region 4521 60 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4581 : region 4581 62 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4643 : region 4643 64 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4707 : region 4707 67 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4774 : region 4774 69 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4843 : region 4843 72 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4915 : region 4915 74 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band4989 : region 4989 77 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5066 : region 5066 34 = true := by decide +kernel
theorem origin3380 : RangeOK 3380 5100 :=
  (merge (merge (merge (merge (merge (validated band3380) (validated band3407)) (merge (validated band3434) (validated band3462))) (merge (merge (validated band3491) (validated band3520)) (merge (validated band3550) (merge (validated band3581) (validated band3612))))) (merge (merge (merge (validated band3644) (validated band3677)) (merge (validated band3711) (merge (validated band3746) (validated band3782)))) (merge (merge (validated band3819) (validated band3857)) (merge (validated band3896) (merge (validated band3936) (validated band3977)))))) (merge (merge (merge (merge (validated band4019) (validated band4062)) (merge (validated band4107) (validated band4153))) (merge (merge (validated band4201) (validated band4250)) (merge (validated band4301) (merge (validated band4353) (validated band4407))))) (merge (merge (merge (validated band4463) (validated band4521)) (merge (validated band4581) (merge (validated band4643) (validated band4707)))) (merge (merge (validated band4774) (validated band4843)) (merge (validated band4915) (merge (validated band4989) (validated band5066)))))))
end A366724.Opening
#print axioms A366724.Opening.origin3380
