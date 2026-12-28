import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6009 : part 6009 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6027 : part 6027 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6045 : part 6045 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6063 : part 6063 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6081 : part 6081 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6099 : part 6099 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6117 : part 6117 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6135 : part 6135 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6153 : part 6153 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6171 : part 6171 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6189 : part 6189 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6207 : part 6207 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6225 : part 6225 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6243 : part 6243 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6261 : part 6261 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6279 : part 6279 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6297 : part 6297 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6315 : part 6315 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6333 : part 6333 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6351 : part 6351 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6369 : part 6369 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6387 : part 6387 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6405 : part 6405 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6423 : part 6423 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6441 : part 6441 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6459 : part 6459 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6477 : part 6477 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6495 : part 6495 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6513 : part 6513 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6531 : part 6531 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6549 : part 6549 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check6567 : part 6567 18=true := by decide +kernel

theorem seg6009 : Ready 6009 576 :=
  (concat (i:=6009) (l:=288) (j:=6297) (r:=288) (concat (i:=6009) (l:=144) (j:=6153) (r:=144) (concat (i:=6009) (l:=72) (j:=6081) (r:=72) (concat (i:=6009) (l:=36) (j:=6045) (r:=36) (concat (i:=6009) (l:=18) (j:=6027) (r:=18) (verify_part (i:=6009) (n:=18) check6009)
    (verify_part (i:=6027) (n:=18) check6027) (by decide))
    (concat (i:=6045) (l:=18) (j:=6063) (r:=18) (verify_part (i:=6045) (n:=18) check6045)
    (verify_part (i:=6063) (n:=18) check6063) (by decide)) (by decide))
    (concat (i:=6081) (l:=36) (j:=6117) (r:=36) (concat (i:=6081) (l:=18) (j:=6099) (r:=18) (verify_part (i:=6081) (n:=18) check6081)
    (verify_part (i:=6099) (n:=18) check6099) (by decide))
    (concat (i:=6117) (l:=18) (j:=6135) (r:=18) (verify_part (i:=6117) (n:=18) check6117)
    (verify_part (i:=6135) (n:=18) check6135) (by decide)) (by decide)) (by decide))
    (concat (i:=6153) (l:=72) (j:=6225) (r:=72) (concat (i:=6153) (l:=36) (j:=6189) (r:=36) (concat (i:=6153) (l:=18) (j:=6171) (r:=18) (verify_part (i:=6153) (n:=18) check6153)
    (verify_part (i:=6171) (n:=18) check6171) (by decide))
    (concat (i:=6189) (l:=18) (j:=6207) (r:=18) (verify_part (i:=6189) (n:=18) check6189)
    (verify_part (i:=6207) (n:=18) check6207) (by decide)) (by decide))
    (concat (i:=6225) (l:=36) (j:=6261) (r:=36) (concat (i:=6225) (l:=18) (j:=6243) (r:=18) (verify_part (i:=6225) (n:=18) check6225)
    (verify_part (i:=6243) (n:=18) check6243) (by decide))
    (concat (i:=6261) (l:=18) (j:=6279) (r:=18) (verify_part (i:=6261) (n:=18) check6261)
    (verify_part (i:=6279) (n:=18) check6279) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=6297) (l:=144) (j:=6441) (r:=144) (concat (i:=6297) (l:=72) (j:=6369) (r:=72) (concat (i:=6297) (l:=36) (j:=6333) (r:=36) (concat (i:=6297) (l:=18) (j:=6315) (r:=18) (verify_part (i:=6297) (n:=18) check6297)
    (verify_part (i:=6315) (n:=18) check6315) (by decide))
    (concat (i:=6333) (l:=18) (j:=6351) (r:=18) (verify_part (i:=6333) (n:=18) check6333)
    (verify_part (i:=6351) (n:=18) check6351) (by decide)) (by decide))
    (concat (i:=6369) (l:=36) (j:=6405) (r:=36) (concat (i:=6369) (l:=18) (j:=6387) (r:=18) (verify_part (i:=6369) (n:=18) check6369)
    (verify_part (i:=6387) (n:=18) check6387) (by decide))
    (concat (i:=6405) (l:=18) (j:=6423) (r:=18) (verify_part (i:=6405) (n:=18) check6405)
    (verify_part (i:=6423) (n:=18) check6423) (by decide)) (by decide)) (by decide))
    (concat (i:=6441) (l:=72) (j:=6513) (r:=72) (concat (i:=6441) (l:=36) (j:=6477) (r:=36) (concat (i:=6441) (l:=18) (j:=6459) (r:=18) (verify_part (i:=6441) (n:=18) check6441)
    (verify_part (i:=6459) (n:=18) check6459) (by decide))
    (concat (i:=6477) (l:=18) (j:=6495) (r:=18) (verify_part (i:=6477) (n:=18) check6477)
    (verify_part (i:=6495) (n:=18) check6495) (by decide)) (by decide))
    (concat (i:=6513) (l:=36) (j:=6549) (r:=36) (concat (i:=6513) (l:=18) (j:=6531) (r:=18) (verify_part (i:=6513) (n:=18) check6513)
    (verify_part (i:=6531) (n:=18) check6531) (by decide))
    (concat (i:=6549) (l:=18) (j:=6567) (r:=18) (verify_part (i:=6549) (n:=18) check6549)
    (verify_part (i:=6567) (n:=18) check6567) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg6009
