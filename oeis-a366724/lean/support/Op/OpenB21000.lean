import OpenSound
namespace A366724.Opening
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band21000 : region 21000 445 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band21445 : region 21445 448 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band21893 : region 21893 448 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band22341 : region 22341 450 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band22791 : region 22791 452 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band23243 : region 23243 452 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band23695 : region 23695 454 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band24149 : region 24149 455 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band24604 : region 24604 456 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band25060 : region 25060 457 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band25517 : region 25517 458 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band25975 : region 25975 459 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band26434 : region 26434 459 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band26893 : region 26893 460 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band27353 : region 27353 463 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band27816 : region 27816 460 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band28276 : region 28276 463 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band28739 : region 28739 463 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band29202 : region 29202 464 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band29666 : region 29666 463 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band30129 : region 30129 466 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band30595 : region 30595 465 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band31060 : region 31060 465 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band31525 : region 31525 466 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band31991 : region 31991 9 = true := by decide +kernel
theorem origin21000 : RangeOK 21000 32000 :=
  (merge (merge (merge (merge (validated band21000) (merge (validated band21445) (validated band21893))) (merge (validated band22341) (merge (validated band22791) (validated band23243)))) (merge (merge (validated band23695) (merge (validated band24149) (validated band24604))) (merge (validated band25060) (merge (validated band25517) (validated band25975))))) (merge (merge (merge (validated band26434) (merge (validated band26893) (validated band27353))) (merge (validated band27816) (merge (validated band28276) (validated band28739)))) (merge (merge (validated band29202) (merge (validated band29666) (validated band30129))) (merge (merge (validated band30595) (validated band31060)) (merge (validated band31525) (validated band31991))))))
end A366724.Opening
#print axioms A366724.Opening.origin21000
