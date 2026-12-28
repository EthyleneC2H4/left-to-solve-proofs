import OpenSound
namespace A366724.Opening
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5100 : region 5100 82 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5182 : region 5182 85 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5267 : region 5267 89 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5356 : region 5356 92 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5448 : region 5448 96 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5544 : region 5544 100 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5644 : region 5644 105 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5749 : region 5749 109 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5858 : region 5858 114 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band5972 : region 5972 119 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band6091 : region 6091 125 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band6216 : region 6216 131 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band6347 : region 6347 137 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band6484 : region 6484 143 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band6627 : region 6627 150 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band6777 : region 6777 157 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band6934 : region 6934 164 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band7098 : region 7098 172 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band7270 : region 7270 180 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band7450 : region 7450 188 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band7638 : region 7638 197 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band7835 : region 7835 206 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band8041 : region 8041 216 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band8257 : region 8257 225 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band8482 : region 8482 234 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band8716 : region 8716 244 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band8960 : region 8960 254 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band9214 : region 9214 264 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band9478 : region 9478 274 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band9752 : region 9752 248 = true := by decide +kernel
theorem origin5100 : RangeOK 5100 10000 :=
  (merge (merge (merge (merge (validated band5100) (merge (validated band5182) (validated band5267))) (merge (merge (validated band5356) (validated band5448)) (merge (validated band5544) (validated band5644)))) (merge (merge (merge (validated band5749) (validated band5858)) (merge (validated band5972) (validated band6091))) (merge (merge (validated band6216) (validated band6347)) (merge (validated band6484) (validated band6627))))) (merge (merge (merge (validated band6777) (merge (validated band6934) (validated band7098))) (merge (merge (validated band7270) (validated band7450)) (merge (validated band7638) (validated band7835)))) (merge (merge (merge (validated band8041) (validated band8257)) (merge (validated band8482) (validated band8716))) (merge (merge (validated band8960) (validated band9214)) (merge (validated band9478) (validated band9752))))))
end A366724.Opening
#print axioms A366724.Opening.origin5100
