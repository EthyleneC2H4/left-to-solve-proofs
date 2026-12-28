import OpenSound
namespace A366724.Opening
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2720 : region 2720 14 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2734 : region 2734 14 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2748 : region 2748 14 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2762 : region 2762 15 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2777 : region 2777 15 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2792 : region 2792 15 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2807 : region 2807 15 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2822 : region 2822 16 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2838 : region 2838 16 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2854 : region 2854 16 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2870 : region 2870 16 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2886 : region 2886 17 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2903 : region 2903 17 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2920 : region 2920 17 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2937 : region 2937 18 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2955 : region 2955 18 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2973 : region 2973 18 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band2991 : region 2991 19 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3010 : region 3010 19 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3029 : region 3029 19 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3048 : region 3048 20 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3068 : region 3068 20 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3088 : region 3088 20 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3108 : region 3108 21 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3129 : region 3129 21 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3150 : region 3150 22 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3172 : region 3172 22 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3194 : region 3194 23 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3217 : region 3217 23 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3240 : region 3240 24 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3264 : region 3264 24 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3288 : region 3288 25 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3313 : region 3313 25 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3338 : region 3338 26 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band3364 : region 3364 16 = true := by decide +kernel
theorem origin2720 : RangeOK 2720 3380 :=
  (merge (merge (merge (merge (merge (validated band2720) (validated band2734)) (merge (validated band2748) (validated band2762))) (merge (merge (validated band2777) (validated band2792)) (merge (validated band2807) (validated band2822)))) (merge (merge (merge (validated band2838) (validated band2854)) (merge (validated band2870) (validated band2886))) (merge (merge (validated band2903) (validated band2920)) (merge (validated band2937) (merge (validated band2955) (validated band2973)))))) (merge (merge (merge (merge (validated band2991) (validated band3010)) (merge (validated band3029) (validated band3048))) (merge (merge (validated band3068) (validated band3088)) (merge (validated band3108) (merge (validated band3129) (validated band3150))))) (merge (merge (merge (validated band3172) (validated band3194)) (merge (validated band3217) (validated band3240))) (merge (merge (validated band3264) (validated band3288)) (merge (validated band3313) (merge (validated band3338) (validated band3364)))))))
end A366724.Opening
#print axioms A366724.Opening.origin2720
