import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49131 : part 49131 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49163 : part 49163 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49195 : part 49195 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49227 : part 49227 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49259 : part 49259 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49291 : part 49291 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49323 : part 49323 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49355 : part 49355 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49387 : part 49387 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49419 : part 49419 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49451 : part 49451 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49483 : part 49483 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49515 : part 49515 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49547 : part 49547 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49579 : part 49579 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49611 : part 49611 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49643 : part 49643 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49675 : part 49675 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49707 : part 49707 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49739 : part 49739 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49771 : part 49771 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49803 : part 49803 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49835 : part 49835 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49867 : part 49867 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49899 : part 49899 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49931 : part 49931 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49963 : part 49963 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49995 : part 49995 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50027 : part 50027 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50059 : part 50059 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50091 : part 50091 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check50123 : part 50123 32=true := by decide +kernel

theorem seg49131 : Ready 49131 1024 :=
  (concat (i:=49131) (l:=512) (j:=49643) (r:=512) (concat (i:=49131) (l:=256) (j:=49387) (r:=256) (concat (i:=49131) (l:=128) (j:=49259) (r:=128) (concat (i:=49131) (l:=64) (j:=49195) (r:=64) (concat (i:=49131) (l:=32) (j:=49163) (r:=32) (verify_part (i:=49131) (n:=32) check49131)
    (verify_part (i:=49163) (n:=32) check49163) (by decide))
    (concat (i:=49195) (l:=32) (j:=49227) (r:=32) (verify_part (i:=49195) (n:=32) check49195)
    (verify_part (i:=49227) (n:=32) check49227) (by decide)) (by decide))
    (concat (i:=49259) (l:=64) (j:=49323) (r:=64) (concat (i:=49259) (l:=32) (j:=49291) (r:=32) (verify_part (i:=49259) (n:=32) check49259)
    (verify_part (i:=49291) (n:=32) check49291) (by decide))
    (concat (i:=49323) (l:=32) (j:=49355) (r:=32) (verify_part (i:=49323) (n:=32) check49323)
    (verify_part (i:=49355) (n:=32) check49355) (by decide)) (by decide)) (by decide))
    (concat (i:=49387) (l:=128) (j:=49515) (r:=128) (concat (i:=49387) (l:=64) (j:=49451) (r:=64) (concat (i:=49387) (l:=32) (j:=49419) (r:=32) (verify_part (i:=49387) (n:=32) check49387)
    (verify_part (i:=49419) (n:=32) check49419) (by decide))
    (concat (i:=49451) (l:=32) (j:=49483) (r:=32) (verify_part (i:=49451) (n:=32) check49451)
    (verify_part (i:=49483) (n:=32) check49483) (by decide)) (by decide))
    (concat (i:=49515) (l:=64) (j:=49579) (r:=64) (concat (i:=49515) (l:=32) (j:=49547) (r:=32) (verify_part (i:=49515) (n:=32) check49515)
    (verify_part (i:=49547) (n:=32) check49547) (by decide))
    (concat (i:=49579) (l:=32) (j:=49611) (r:=32) (verify_part (i:=49579) (n:=32) check49579)
    (verify_part (i:=49611) (n:=32) check49611) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=49643) (l:=256) (j:=49899) (r:=256) (concat (i:=49643) (l:=128) (j:=49771) (r:=128) (concat (i:=49643) (l:=64) (j:=49707) (r:=64) (concat (i:=49643) (l:=32) (j:=49675) (r:=32) (verify_part (i:=49643) (n:=32) check49643)
    (verify_part (i:=49675) (n:=32) check49675) (by decide))
    (concat (i:=49707) (l:=32) (j:=49739) (r:=32) (verify_part (i:=49707) (n:=32) check49707)
    (verify_part (i:=49739) (n:=32) check49739) (by decide)) (by decide))
    (concat (i:=49771) (l:=64) (j:=49835) (r:=64) (concat (i:=49771) (l:=32) (j:=49803) (r:=32) (verify_part (i:=49771) (n:=32) check49771)
    (verify_part (i:=49803) (n:=32) check49803) (by decide))
    (concat (i:=49835) (l:=32) (j:=49867) (r:=32) (verify_part (i:=49835) (n:=32) check49835)
    (verify_part (i:=49867) (n:=32) check49867) (by decide)) (by decide)) (by decide))
    (concat (i:=49899) (l:=128) (j:=50027) (r:=128) (concat (i:=49899) (l:=64) (j:=49963) (r:=64) (concat (i:=49899) (l:=32) (j:=49931) (r:=32) (verify_part (i:=49899) (n:=32) check49899)
    (verify_part (i:=49931) (n:=32) check49931) (by decide))
    (concat (i:=49963) (l:=32) (j:=49995) (r:=32) (verify_part (i:=49963) (n:=32) check49963)
    (verify_part (i:=49995) (n:=32) check49995) (by decide)) (by decide))
    (concat (i:=50027) (l:=64) (j:=50091) (r:=64) (concat (i:=50027) (l:=32) (j:=50059) (r:=32) (verify_part (i:=50027) (n:=32) check50027)
    (verify_part (i:=50059) (n:=32) check50059) (by decide))
    (concat (i:=50091) (l:=32) (j:=50123) (r:=32) (verify_part (i:=50091) (n:=32) check50091)
    (verify_part (i:=50123) (n:=32) check50123) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg49131
