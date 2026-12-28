import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got309057 : cover rest 317545 309057 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got309359 : cover rest 317545 309359 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got309661 : cover rest 317545 309661 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got309963 : cover rest 317545 309963 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got310265 : cover rest 317545 310265 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got310567 : cover rest 317545 310567 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got310869 : cover rest 317545 310869 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got311171 : cover rest 317545 311171 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got311473 : cover rest 317545 311473 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got311775 : cover rest 317545 311775 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got312077 : cover rest 317545 312077 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got312379 : cover rest 317545 312379 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got312681 : cover rest 317545 312681 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got312983 : cover rest 317545 312983 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got313285 : cover rest 317545 313285 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got313587 : cover rest 317545 313587 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got313889 : cover rest 317545 313889 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got314191 : cover rest 317545 314191 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got314493 : cover rest 317545 314493 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got314795 : cover rest 317545 314795 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got315097 : cover rest 317545 315097 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got315399 : cover rest 317545 315399 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got315701 : cover rest 317545 315701 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got316003 : cover rest 317545 316003 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got316305 : cover rest 317545 316305 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got316607 : cover rest 317545 316607 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got316909 : cover rest 317545 316909 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got317211 : cover rest 317545 317211 302=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got317513 : cover rest 317545 317513 33=true := by decide +kernel

theorem chunk309057 : Safe 309057 8489 :=
  (union (l:=309057) (n:=4228) (j:=313285) (t:=4261) (union (l:=309057) (n:=2114) (j:=311171) (t:=2114) (union (l:=309057) (n:=906) (j:=309963) (t:=1208) (union (l:=309057) (n:=302) (j:=309359) (t:=604) (window (cap:=317545) (l:=309057) (n:=302) clean got309057)
    (union (l:=309359) (n:=302) (j:=309661) (t:=302) (window (cap:=317545) (l:=309359) (n:=302) clean got309359)
    (window (cap:=317545) (l:=309661) (n:=302) clean got309661) (by decide)) (by decide))
    (union (l:=309963) (n:=604) (j:=310567) (t:=604) (union (l:=309963) (n:=302) (j:=310265) (t:=302) (window (cap:=317545) (l:=309963) (n:=302) clean got309963)
    (window (cap:=317545) (l:=310265) (n:=302) clean got310265) (by decide))
    (union (l:=310567) (n:=302) (j:=310869) (t:=302) (window (cap:=317545) (l:=310567) (n:=302) clean got310567)
    (window (cap:=317545) (l:=310869) (n:=302) clean got310869) (by decide)) (by decide)) (by decide))
    (union (l:=311171) (n:=906) (j:=312077) (t:=1208) (union (l:=311171) (n:=302) (j:=311473) (t:=604) (window (cap:=317545) (l:=311171) (n:=302) clean got311171)
    (union (l:=311473) (n:=302) (j:=311775) (t:=302) (window (cap:=317545) (l:=311473) (n:=302) clean got311473)
    (window (cap:=317545) (l:=311775) (n:=302) clean got311775) (by decide)) (by decide))
    (union (l:=312077) (n:=604) (j:=312681) (t:=604) (union (l:=312077) (n:=302) (j:=312379) (t:=302) (window (cap:=317545) (l:=312077) (n:=302) clean got312077)
    (window (cap:=317545) (l:=312379) (n:=302) clean got312379) (by decide))
    (union (l:=312681) (n:=302) (j:=312983) (t:=302) (window (cap:=317545) (l:=312681) (n:=302) clean got312681)
    (window (cap:=317545) (l:=312983) (n:=302) clean got312983) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=313285) (n:=2114) (j:=315399) (t:=2147) (union (l:=313285) (n:=906) (j:=314191) (t:=1208) (union (l:=313285) (n:=302) (j:=313587) (t:=604) (window (cap:=317545) (l:=313285) (n:=302) clean got313285)
    (union (l:=313587) (n:=302) (j:=313889) (t:=302) (window (cap:=317545) (l:=313587) (n:=302) clean got313587)
    (window (cap:=317545) (l:=313889) (n:=302) clean got313889) (by decide)) (by decide))
    (union (l:=314191) (n:=604) (j:=314795) (t:=604) (union (l:=314191) (n:=302) (j:=314493) (t:=302) (window (cap:=317545) (l:=314191) (n:=302) clean got314191)
    (window (cap:=317545) (l:=314493) (n:=302) clean got314493) (by decide))
    (union (l:=314795) (n:=302) (j:=315097) (t:=302) (window (cap:=317545) (l:=314795) (n:=302) clean got314795)
    (window (cap:=317545) (l:=315097) (n:=302) clean got315097) (by decide)) (by decide)) (by decide))
    (union (l:=315399) (n:=1208) (j:=316607) (t:=939) (union (l:=315399) (n:=604) (j:=316003) (t:=604) (union (l:=315399) (n:=302) (j:=315701) (t:=302) (window (cap:=317545) (l:=315399) (n:=302) clean got315399)
    (window (cap:=317545) (l:=315701) (n:=302) clean got315701) (by decide))
    (union (l:=316003) (n:=302) (j:=316305) (t:=302) (window (cap:=317545) (l:=316003) (n:=302) clean got316003)
    (window (cap:=317545) (l:=316305) (n:=302) clean got316305) (by decide)) (by decide))
    (union (l:=316607) (n:=604) (j:=317211) (t:=335) (union (l:=316607) (n:=302) (j:=316909) (t:=302) (window (cap:=317545) (l:=316607) (n:=302) clean got316607)
    (window (cap:=317545) (l:=316909) (n:=302) clean got316909) (by decide))
    (union (l:=317211) (n:=302) (j:=317513) (t:=33) (window (cap:=317545) (l:=317211) (n:=302) clean got317211)
    (window (cap:=317545) (l:=317513) (n:=33) clean got317513) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk309057
