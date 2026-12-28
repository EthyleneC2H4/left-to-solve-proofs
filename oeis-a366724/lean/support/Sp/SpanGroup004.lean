import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1981 : part 1981 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1997 : part 1997 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2013 : part 2013 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2031 : part 2031 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2049 : part 2049 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2067 : part 2067 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2085 : part 2085 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2103 : part 2103 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2121 : part 2121 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2139 : part 2139 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2157 : part 2157 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2175 : part 2175 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2193 : part 2193 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2211 : part 2211 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2229 : part 2229 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2247 : part 2247 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2265 : part 2265 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2283 : part 2283 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2301 : part 2301 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2319 : part 2319 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2337 : part 2337 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2355 : part 2355 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2373 : part 2373 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2391 : part 2391 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2409 : part 2409 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2427 : part 2427 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2445 : part 2445 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2463 : part 2463 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2481 : part 2481 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2499 : part 2499 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2517 : part 2517 18=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check2535 : part 2535 18=true := by decide +kernel

theorem seg1981 : Ready 1981 572 :=
  (concat (i:=1981) (l:=284) (j:=2265) (r:=288) (concat (i:=1981) (l:=140) (j:=2121) (r:=144) (concat (i:=1981) (l:=68) (j:=2049) (r:=72) (concat (i:=1981) (l:=32) (j:=2013) (r:=36) (concat (i:=1981) (l:=16) (j:=1997) (r:=16) (verify_part (i:=1981) (n:=16) check1981)
    (verify_part (i:=1997) (n:=16) check1997) (by decide))
    (concat (i:=2013) (l:=18) (j:=2031) (r:=18) (verify_part (i:=2013) (n:=18) check2013)
    (verify_part (i:=2031) (n:=18) check2031) (by decide)) (by decide))
    (concat (i:=2049) (l:=36) (j:=2085) (r:=36) (concat (i:=2049) (l:=18) (j:=2067) (r:=18) (verify_part (i:=2049) (n:=18) check2049)
    (verify_part (i:=2067) (n:=18) check2067) (by decide))
    (concat (i:=2085) (l:=18) (j:=2103) (r:=18) (verify_part (i:=2085) (n:=18) check2085)
    (verify_part (i:=2103) (n:=18) check2103) (by decide)) (by decide)) (by decide))
    (concat (i:=2121) (l:=72) (j:=2193) (r:=72) (concat (i:=2121) (l:=36) (j:=2157) (r:=36) (concat (i:=2121) (l:=18) (j:=2139) (r:=18) (verify_part (i:=2121) (n:=18) check2121)
    (verify_part (i:=2139) (n:=18) check2139) (by decide))
    (concat (i:=2157) (l:=18) (j:=2175) (r:=18) (verify_part (i:=2157) (n:=18) check2157)
    (verify_part (i:=2175) (n:=18) check2175) (by decide)) (by decide))
    (concat (i:=2193) (l:=36) (j:=2229) (r:=36) (concat (i:=2193) (l:=18) (j:=2211) (r:=18) (verify_part (i:=2193) (n:=18) check2193)
    (verify_part (i:=2211) (n:=18) check2211) (by decide))
    (concat (i:=2229) (l:=18) (j:=2247) (r:=18) (verify_part (i:=2229) (n:=18) check2229)
    (verify_part (i:=2247) (n:=18) check2247) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=2265) (l:=144) (j:=2409) (r:=144) (concat (i:=2265) (l:=72) (j:=2337) (r:=72) (concat (i:=2265) (l:=36) (j:=2301) (r:=36) (concat (i:=2265) (l:=18) (j:=2283) (r:=18) (verify_part (i:=2265) (n:=18) check2265)
    (verify_part (i:=2283) (n:=18) check2283) (by decide))
    (concat (i:=2301) (l:=18) (j:=2319) (r:=18) (verify_part (i:=2301) (n:=18) check2301)
    (verify_part (i:=2319) (n:=18) check2319) (by decide)) (by decide))
    (concat (i:=2337) (l:=36) (j:=2373) (r:=36) (concat (i:=2337) (l:=18) (j:=2355) (r:=18) (verify_part (i:=2337) (n:=18) check2337)
    (verify_part (i:=2355) (n:=18) check2355) (by decide))
    (concat (i:=2373) (l:=18) (j:=2391) (r:=18) (verify_part (i:=2373) (n:=18) check2373)
    (verify_part (i:=2391) (n:=18) check2391) (by decide)) (by decide)) (by decide))
    (concat (i:=2409) (l:=72) (j:=2481) (r:=72) (concat (i:=2409) (l:=36) (j:=2445) (r:=36) (concat (i:=2409) (l:=18) (j:=2427) (r:=18) (verify_part (i:=2409) (n:=18) check2409)
    (verify_part (i:=2427) (n:=18) check2427) (by decide))
    (concat (i:=2445) (l:=18) (j:=2463) (r:=18) (verify_part (i:=2445) (n:=18) check2445)
    (verify_part (i:=2463) (n:=18) check2463) (by decide)) (by decide))
    (concat (i:=2481) (l:=36) (j:=2517) (r:=36) (concat (i:=2481) (l:=18) (j:=2499) (r:=18) (verify_part (i:=2481) (n:=18) check2481)
    (verify_part (i:=2499) (n:=18) check2499) (by decide))
    (concat (i:=2517) (l:=18) (j:=2535) (r:=18) (verify_part (i:=2517) (n:=18) check2517)
    (verify_part (i:=2535) (n:=18) check2535) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg1981
