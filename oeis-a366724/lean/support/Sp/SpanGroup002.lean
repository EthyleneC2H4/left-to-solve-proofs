import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check957 : part 957 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check973 : part 973 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check989 : part 989 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1005 : part 1005 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1021 : part 1021 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1037 : part 1037 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1053 : part 1053 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1069 : part 1069 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1085 : part 1085 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1101 : part 1101 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1117 : part 1117 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1133 : part 1133 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1149 : part 1149 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1165 : part 1165 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1181 : part 1181 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1197 : part 1197 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1213 : part 1213 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1229 : part 1229 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1245 : part 1245 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1261 : part 1261 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1277 : part 1277 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1293 : part 1293 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1309 : part 1309 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1325 : part 1325 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1341 : part 1341 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1357 : part 1357 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1373 : part 1373 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1389 : part 1389 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1405 : part 1405 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1421 : part 1421 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1437 : part 1437 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1453 : part 1453 16=true := by decide +kernel

theorem seg957 : Ready 957 512 :=
  (concat (i:=957) (l:=256) (j:=1213) (r:=256) (concat (i:=957) (l:=128) (j:=1085) (r:=128) (concat (i:=957) (l:=64) (j:=1021) (r:=64) (concat (i:=957) (l:=32) (j:=989) (r:=32) (concat (i:=957) (l:=16) (j:=973) (r:=16) (verify_part (i:=957) (n:=16) check957)
    (verify_part (i:=973) (n:=16) check973) (by decide))
    (concat (i:=989) (l:=16) (j:=1005) (r:=16) (verify_part (i:=989) (n:=16) check989)
    (verify_part (i:=1005) (n:=16) check1005) (by decide)) (by decide))
    (concat (i:=1021) (l:=32) (j:=1053) (r:=32) (concat (i:=1021) (l:=16) (j:=1037) (r:=16) (verify_part (i:=1021) (n:=16) check1021)
    (verify_part (i:=1037) (n:=16) check1037) (by decide))
    (concat (i:=1053) (l:=16) (j:=1069) (r:=16) (verify_part (i:=1053) (n:=16) check1053)
    (verify_part (i:=1069) (n:=16) check1069) (by decide)) (by decide)) (by decide))
    (concat (i:=1085) (l:=64) (j:=1149) (r:=64) (concat (i:=1085) (l:=32) (j:=1117) (r:=32) (concat (i:=1085) (l:=16) (j:=1101) (r:=16) (verify_part (i:=1085) (n:=16) check1085)
    (verify_part (i:=1101) (n:=16) check1101) (by decide))
    (concat (i:=1117) (l:=16) (j:=1133) (r:=16) (verify_part (i:=1117) (n:=16) check1117)
    (verify_part (i:=1133) (n:=16) check1133) (by decide)) (by decide))
    (concat (i:=1149) (l:=32) (j:=1181) (r:=32) (concat (i:=1149) (l:=16) (j:=1165) (r:=16) (verify_part (i:=1149) (n:=16) check1149)
    (verify_part (i:=1165) (n:=16) check1165) (by decide))
    (concat (i:=1181) (l:=16) (j:=1197) (r:=16) (verify_part (i:=1181) (n:=16) check1181)
    (verify_part (i:=1197) (n:=16) check1197) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=1213) (l:=128) (j:=1341) (r:=128) (concat (i:=1213) (l:=64) (j:=1277) (r:=64) (concat (i:=1213) (l:=32) (j:=1245) (r:=32) (concat (i:=1213) (l:=16) (j:=1229) (r:=16) (verify_part (i:=1213) (n:=16) check1213)
    (verify_part (i:=1229) (n:=16) check1229) (by decide))
    (concat (i:=1245) (l:=16) (j:=1261) (r:=16) (verify_part (i:=1245) (n:=16) check1245)
    (verify_part (i:=1261) (n:=16) check1261) (by decide)) (by decide))
    (concat (i:=1277) (l:=32) (j:=1309) (r:=32) (concat (i:=1277) (l:=16) (j:=1293) (r:=16) (verify_part (i:=1277) (n:=16) check1277)
    (verify_part (i:=1293) (n:=16) check1293) (by decide))
    (concat (i:=1309) (l:=16) (j:=1325) (r:=16) (verify_part (i:=1309) (n:=16) check1309)
    (verify_part (i:=1325) (n:=16) check1325) (by decide)) (by decide)) (by decide))
    (concat (i:=1341) (l:=64) (j:=1405) (r:=64) (concat (i:=1341) (l:=32) (j:=1373) (r:=32) (concat (i:=1341) (l:=16) (j:=1357) (r:=16) (verify_part (i:=1341) (n:=16) check1341)
    (verify_part (i:=1357) (n:=16) check1357) (by decide))
    (concat (i:=1373) (l:=16) (j:=1389) (r:=16) (verify_part (i:=1373) (n:=16) check1373)
    (verify_part (i:=1389) (n:=16) check1389) (by decide)) (by decide))
    (concat (i:=1405) (l:=32) (j:=1437) (r:=32) (concat (i:=1405) (l:=16) (j:=1421) (r:=16) (verify_part (i:=1405) (n:=16) check1405)
    (verify_part (i:=1421) (n:=16) check1421) (by decide))
    (concat (i:=1437) (l:=16) (j:=1453) (r:=16) (verify_part (i:=1437) (n:=16) check1437)
    (verify_part (i:=1453) (n:=16) check1453) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg957
