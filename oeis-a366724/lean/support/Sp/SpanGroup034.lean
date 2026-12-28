import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20063 : part 20063 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20083 : part 20083 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20103 : part 20103 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20123 : part 20123 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20143 : part 20143 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20163 : part 20163 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20183 : part 20183 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20203 : part 20203 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20223 : part 20223 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20243 : part 20243 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20263 : part 20263 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20283 : part 20283 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20303 : part 20303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20323 : part 20323 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20343 : part 20343 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20363 : part 20363 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20383 : part 20383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20403 : part 20403 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20423 : part 20423 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20443 : part 20443 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20463 : part 20463 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20483 : part 20483 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20503 : part 20503 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20523 : part 20523 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20543 : part 20543 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20563 : part 20563 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20583 : part 20583 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20603 : part 20603 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20623 : part 20623 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20643 : part 20643 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20663 : part 20663 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20683 : part 20683 20=true := by decide +kernel

theorem seg20063 : Ready 20063 640 :=
  (concat (i:=20063) (l:=320) (j:=20383) (r:=320) (concat (i:=20063) (l:=160) (j:=20223) (r:=160) (concat (i:=20063) (l:=80) (j:=20143) (r:=80) (concat (i:=20063) (l:=40) (j:=20103) (r:=40) (concat (i:=20063) (l:=20) (j:=20083) (r:=20) (verify_part (i:=20063) (n:=20) check20063)
    (verify_part (i:=20083) (n:=20) check20083) (by decide))
    (concat (i:=20103) (l:=20) (j:=20123) (r:=20) (verify_part (i:=20103) (n:=20) check20103)
    (verify_part (i:=20123) (n:=20) check20123) (by decide)) (by decide))
    (concat (i:=20143) (l:=40) (j:=20183) (r:=40) (concat (i:=20143) (l:=20) (j:=20163) (r:=20) (verify_part (i:=20143) (n:=20) check20143)
    (verify_part (i:=20163) (n:=20) check20163) (by decide))
    (concat (i:=20183) (l:=20) (j:=20203) (r:=20) (verify_part (i:=20183) (n:=20) check20183)
    (verify_part (i:=20203) (n:=20) check20203) (by decide)) (by decide)) (by decide))
    (concat (i:=20223) (l:=80) (j:=20303) (r:=80) (concat (i:=20223) (l:=40) (j:=20263) (r:=40) (concat (i:=20223) (l:=20) (j:=20243) (r:=20) (verify_part (i:=20223) (n:=20) check20223)
    (verify_part (i:=20243) (n:=20) check20243) (by decide))
    (concat (i:=20263) (l:=20) (j:=20283) (r:=20) (verify_part (i:=20263) (n:=20) check20263)
    (verify_part (i:=20283) (n:=20) check20283) (by decide)) (by decide))
    (concat (i:=20303) (l:=40) (j:=20343) (r:=40) (concat (i:=20303) (l:=20) (j:=20323) (r:=20) (verify_part (i:=20303) (n:=20) check20303)
    (verify_part (i:=20323) (n:=20) check20323) (by decide))
    (concat (i:=20343) (l:=20) (j:=20363) (r:=20) (verify_part (i:=20343) (n:=20) check20343)
    (verify_part (i:=20363) (n:=20) check20363) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=20383) (l:=160) (j:=20543) (r:=160) (concat (i:=20383) (l:=80) (j:=20463) (r:=80) (concat (i:=20383) (l:=40) (j:=20423) (r:=40) (concat (i:=20383) (l:=20) (j:=20403) (r:=20) (verify_part (i:=20383) (n:=20) check20383)
    (verify_part (i:=20403) (n:=20) check20403) (by decide))
    (concat (i:=20423) (l:=20) (j:=20443) (r:=20) (verify_part (i:=20423) (n:=20) check20423)
    (verify_part (i:=20443) (n:=20) check20443) (by decide)) (by decide))
    (concat (i:=20463) (l:=40) (j:=20503) (r:=40) (concat (i:=20463) (l:=20) (j:=20483) (r:=20) (verify_part (i:=20463) (n:=20) check20463)
    (verify_part (i:=20483) (n:=20) check20483) (by decide))
    (concat (i:=20503) (l:=20) (j:=20523) (r:=20) (verify_part (i:=20503) (n:=20) check20503)
    (verify_part (i:=20523) (n:=20) check20523) (by decide)) (by decide)) (by decide))
    (concat (i:=20543) (l:=80) (j:=20623) (r:=80) (concat (i:=20543) (l:=40) (j:=20583) (r:=40) (concat (i:=20543) (l:=20) (j:=20563) (r:=20) (verify_part (i:=20543) (n:=20) check20543)
    (verify_part (i:=20563) (n:=20) check20563) (by decide))
    (concat (i:=20583) (l:=20) (j:=20603) (r:=20) (verify_part (i:=20583) (n:=20) check20583)
    (verify_part (i:=20603) (n:=20) check20603) (by decide)) (by decide))
    (concat (i:=20623) (l:=40) (j:=20663) (r:=40) (concat (i:=20623) (l:=20) (j:=20643) (r:=20) (verify_part (i:=20623) (n:=20) check20623)
    (verify_part (i:=20643) (n:=20) check20643) (by decide))
    (concat (i:=20663) (l:=20) (j:=20683) (r:=20) (verify_part (i:=20663) (n:=20) check20663)
    (verify_part (i:=20683) (n:=20) check20683) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg20063
