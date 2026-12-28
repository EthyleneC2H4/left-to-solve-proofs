import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50155 : part 50155 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50187 : part 50187 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50219 : part 50219 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50251 : part 50251 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50283 : part 50283 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50315 : part 50315 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50347 : part 50347 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50379 : part 50379 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50411 : part 50411 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50443 : part 50443 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50475 : part 50475 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50507 : part 50507 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50539 : part 50539 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50571 : part 50571 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50603 : part 50603 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50635 : part 50635 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50667 : part 50667 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50699 : part 50699 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50731 : part 50731 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50763 : part 50763 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50795 : part 50795 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50827 : part 50827 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50859 : part 50859 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50891 : part 50891 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50923 : part 50923 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50955 : part 50955 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50987 : part 50987 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51019 : part 51019 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51051 : part 51051 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51083 : part 51083 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51115 : part 51115 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51147 : part 51147 32=true := by decide +kernel

theorem seg50155 : Ready 50155 1024 :=
  (concat (i:=50155) (l:=512) (j:=50667) (r:=512) (concat (i:=50155) (l:=256) (j:=50411) (r:=256) (concat (i:=50155) (l:=128) (j:=50283) (r:=128) (concat (i:=50155) (l:=64) (j:=50219) (r:=64) (concat (i:=50155) (l:=32) (j:=50187) (r:=32) (verify_part (i:=50155) (n:=32) check50155)
    (verify_part (i:=50187) (n:=32) check50187) (by decide))
    (concat (i:=50219) (l:=32) (j:=50251) (r:=32) (verify_part (i:=50219) (n:=32) check50219)
    (verify_part (i:=50251) (n:=32) check50251) (by decide)) (by decide))
    (concat (i:=50283) (l:=64) (j:=50347) (r:=64) (concat (i:=50283) (l:=32) (j:=50315) (r:=32) (verify_part (i:=50283) (n:=32) check50283)
    (verify_part (i:=50315) (n:=32) check50315) (by decide))
    (concat (i:=50347) (l:=32) (j:=50379) (r:=32) (verify_part (i:=50347) (n:=32) check50347)
    (verify_part (i:=50379) (n:=32) check50379) (by decide)) (by decide)) (by decide))
    (concat (i:=50411) (l:=128) (j:=50539) (r:=128) (concat (i:=50411) (l:=64) (j:=50475) (r:=64) (concat (i:=50411) (l:=32) (j:=50443) (r:=32) (verify_part (i:=50411) (n:=32) check50411)
    (verify_part (i:=50443) (n:=32) check50443) (by decide))
    (concat (i:=50475) (l:=32) (j:=50507) (r:=32) (verify_part (i:=50475) (n:=32) check50475)
    (verify_part (i:=50507) (n:=32) check50507) (by decide)) (by decide))
    (concat (i:=50539) (l:=64) (j:=50603) (r:=64) (concat (i:=50539) (l:=32) (j:=50571) (r:=32) (verify_part (i:=50539) (n:=32) check50539)
    (verify_part (i:=50571) (n:=32) check50571) (by decide))
    (concat (i:=50603) (l:=32) (j:=50635) (r:=32) (verify_part (i:=50603) (n:=32) check50603)
    (verify_part (i:=50635) (n:=32) check50635) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=50667) (l:=256) (j:=50923) (r:=256) (concat (i:=50667) (l:=128) (j:=50795) (r:=128) (concat (i:=50667) (l:=64) (j:=50731) (r:=64) (concat (i:=50667) (l:=32) (j:=50699) (r:=32) (verify_part (i:=50667) (n:=32) check50667)
    (verify_part (i:=50699) (n:=32) check50699) (by decide))
    (concat (i:=50731) (l:=32) (j:=50763) (r:=32) (verify_part (i:=50731) (n:=32) check50731)
    (verify_part (i:=50763) (n:=32) check50763) (by decide)) (by decide))
    (concat (i:=50795) (l:=64) (j:=50859) (r:=64) (concat (i:=50795) (l:=32) (j:=50827) (r:=32) (verify_part (i:=50795) (n:=32) check50795)
    (verify_part (i:=50827) (n:=32) check50827) (by decide))
    (concat (i:=50859) (l:=32) (j:=50891) (r:=32) (verify_part (i:=50859) (n:=32) check50859)
    (verify_part (i:=50891) (n:=32) check50891) (by decide)) (by decide)) (by decide))
    (concat (i:=50923) (l:=128) (j:=51051) (r:=128) (concat (i:=50923) (l:=64) (j:=50987) (r:=64) (concat (i:=50923) (l:=32) (j:=50955) (r:=32) (verify_part (i:=50923) (n:=32) check50923)
    (verify_part (i:=50955) (n:=32) check50955) (by decide))
    (concat (i:=50987) (l:=32) (j:=51019) (r:=32) (verify_part (i:=50987) (n:=32) check50987)
    (verify_part (i:=51019) (n:=32) check51019) (by decide)) (by decide))
    (concat (i:=51051) (l:=64) (j:=51115) (r:=64) (concat (i:=51051) (l:=32) (j:=51083) (r:=32) (verify_part (i:=51051) (n:=32) check51051)
    (verify_part (i:=51083) (n:=32) check51083) (by decide))
    (concat (i:=51115) (l:=32) (j:=51147) (r:=32) (verify_part (i:=51115) (n:=32) check51115)
    (verify_part (i:=51147) (n:=32) check51147) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg50155
