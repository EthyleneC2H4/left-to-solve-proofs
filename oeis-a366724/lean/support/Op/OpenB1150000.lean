import OpenSound
namespace A366724.Opening
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1150000 : long 1150000 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1154300 : long 1154300 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1158600 : long 1158600 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1162900 : long 1162900 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1167200 : long 1167200 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1171500 : long 1171500 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1175800 : long 1175800 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1180100 : long 1180100 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1184400 : long 1184400 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1188700 : long 1188700 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1193000 : long 1193000 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1197300 : long 1197300 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1201600 : long 1201600 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1205900 : long 1205900 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1210200 : long 1210200 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1214500 : long 1214500 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1218800 : long 1218800 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1223100 : long 1223100 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1227400 : long 1227400 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1231700 : long 1231700 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1236000 : long 1236000 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1240300 : long 1240300 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1244600 : long 1244600 4300 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band1248900 : long 1248900 1100 = true := by decide +kernel
theorem origin1150000 : RangeOK 1150000 1250000 :=
  (merge (merge (merge (merge (stretched band1150000) (merge (stretched band1154300) (stretched band1158600))) (merge (stretched band1162900) (merge (stretched band1167200) (stretched band1171500)))) (merge (merge (stretched band1175800) (merge (stretched band1180100) (stretched band1184400))) (merge (stretched band1188700) (merge (stretched band1193000) (stretched band1197300))))) (merge (merge (merge (stretched band1201600) (merge (stretched band1205900) (stretched band1210200))) (merge (stretched band1214500) (merge (stretched band1218800) (stretched band1223100)))) (merge (merge (stretched band1227400) (merge (stretched band1231700) (stretched band1236000))) (merge (stretched band1240300) (merge (stretched band1244600) (stretched band1248900))))))
end A366724.Opening
#print axioms A366724.Opening.origin1150000
