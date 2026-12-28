import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1 : part 1 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13 : part 13 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25 : part 25 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check37 : part 37 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check49 : part 49 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check61 : part 61 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check73 : part 73 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check85 : part 85 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check97 : part 97 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check109 : part 109 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check121 : part 121 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check133 : part 133 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check145 : part 145 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check157 : part 157 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check169 : part 169 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check181 : part 181 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check193 : part 193 12=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check205 : part 205 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check221 : part 221 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check237 : part 237 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check253 : part 253 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check269 : part 269 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check285 : part 285 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check301 : part 301 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check317 : part 317 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check333 : part 333 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check349 : part 349 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check365 : part 365 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check381 : part 381 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check397 : part 397 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check413 : part 413 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check429 : part 429 16=true := by decide +kernel

theorem seg1 : Ready 1 444 :=
  (concat (i:=1) (l:=192) (j:=193) (r:=252) (concat (i:=1) (l:=96) (j:=97) (r:=96) (concat (i:=1) (l:=48) (j:=49) (r:=48) (concat (i:=1) (l:=24) (j:=25) (r:=24) (concat (i:=1) (l:=12) (j:=13) (r:=12) (verify_part (i:=1) (n:=12) check1)
    (verify_part (i:=13) (n:=12) check13) (by decide))
    (concat (i:=25) (l:=12) (j:=37) (r:=12) (verify_part (i:=25) (n:=12) check25)
    (verify_part (i:=37) (n:=12) check37) (by decide)) (by decide))
    (concat (i:=49) (l:=24) (j:=73) (r:=24) (concat (i:=49) (l:=12) (j:=61) (r:=12) (verify_part (i:=49) (n:=12) check49)
    (verify_part (i:=61) (n:=12) check61) (by decide))
    (concat (i:=73) (l:=12) (j:=85) (r:=12) (verify_part (i:=73) (n:=12) check73)
    (verify_part (i:=85) (n:=12) check85) (by decide)) (by decide)) (by decide))
    (concat (i:=97) (l:=48) (j:=145) (r:=48) (concat (i:=97) (l:=24) (j:=121) (r:=24) (concat (i:=97) (l:=12) (j:=109) (r:=12) (verify_part (i:=97) (n:=12) check97)
    (verify_part (i:=109) (n:=12) check109) (by decide))
    (concat (i:=121) (l:=12) (j:=133) (r:=12) (verify_part (i:=121) (n:=12) check121)
    (verify_part (i:=133) (n:=12) check133) (by decide)) (by decide))
    (concat (i:=145) (l:=24) (j:=169) (r:=24) (concat (i:=145) (l:=12) (j:=157) (r:=12) (verify_part (i:=145) (n:=12) check145)
    (verify_part (i:=157) (n:=12) check157) (by decide))
    (concat (i:=169) (l:=12) (j:=181) (r:=12) (verify_part (i:=169) (n:=12) check169)
    (verify_part (i:=181) (n:=12) check181) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=193) (l:=124) (j:=317) (r:=128) (concat (i:=193) (l:=60) (j:=253) (r:=64) (concat (i:=193) (l:=28) (j:=221) (r:=32) (concat (i:=193) (l:=12) (j:=205) (r:=16) (verify_part (i:=193) (n:=12) check193)
    (verify_part (i:=205) (n:=16) check205) (by decide))
    (concat (i:=221) (l:=16) (j:=237) (r:=16) (verify_part (i:=221) (n:=16) check221)
    (verify_part (i:=237) (n:=16) check237) (by decide)) (by decide))
    (concat (i:=253) (l:=32) (j:=285) (r:=32) (concat (i:=253) (l:=16) (j:=269) (r:=16) (verify_part (i:=253) (n:=16) check253)
    (verify_part (i:=269) (n:=16) check269) (by decide))
    (concat (i:=285) (l:=16) (j:=301) (r:=16) (verify_part (i:=285) (n:=16) check285)
    (verify_part (i:=301) (n:=16) check301) (by decide)) (by decide)) (by decide))
    (concat (i:=317) (l:=64) (j:=381) (r:=64) (concat (i:=317) (l:=32) (j:=349) (r:=32) (concat (i:=317) (l:=16) (j:=333) (r:=16) (verify_part (i:=317) (n:=16) check317)
    (verify_part (i:=333) (n:=16) check333) (by decide))
    (concat (i:=349) (l:=16) (j:=365) (r:=16) (verify_part (i:=349) (n:=16) check349)
    (verify_part (i:=365) (n:=16) check365) (by decide)) (by decide))
    (concat (i:=381) (l:=32) (j:=413) (r:=32) (concat (i:=381) (l:=16) (j:=397) (r:=16) (verify_part (i:=381) (n:=16) check381)
    (verify_part (i:=397) (n:=16) check397) (by decide))
    (concat (i:=413) (l:=16) (j:=429) (r:=16) (verify_part (i:=413) (n:=16) check413)
    (verify_part (i:=429) (n:=16) check429) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg1
