import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16863 : part 16863 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16883 : part 16883 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16903 : part 16903 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16923 : part 16923 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16943 : part 16943 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16963 : part 16963 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16983 : part 16983 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17003 : part 17003 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17023 : part 17023 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17043 : part 17043 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17063 : part 17063 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17083 : part 17083 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17103 : part 17103 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17123 : part 17123 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17143 : part 17143 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17163 : part 17163 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17183 : part 17183 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17203 : part 17203 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17223 : part 17223 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17243 : part 17243 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17263 : part 17263 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17283 : part 17283 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17303 : part 17303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17323 : part 17323 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17343 : part 17343 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17363 : part 17363 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17383 : part 17383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17403 : part 17403 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17423 : part 17423 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17443 : part 17443 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17463 : part 17463 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check17483 : part 17483 20=true := by decide +kernel

theorem seg16863 : Ready 16863 640 :=
  (concat (i:=16863) (l:=320) (j:=17183) (r:=320) (concat (i:=16863) (l:=160) (j:=17023) (r:=160) (concat (i:=16863) (l:=80) (j:=16943) (r:=80) (concat (i:=16863) (l:=40) (j:=16903) (r:=40) (concat (i:=16863) (l:=20) (j:=16883) (r:=20) (verify_part (i:=16863) (n:=20) check16863)
    (verify_part (i:=16883) (n:=20) check16883) (by decide))
    (concat (i:=16903) (l:=20) (j:=16923) (r:=20) (verify_part (i:=16903) (n:=20) check16903)
    (verify_part (i:=16923) (n:=20) check16923) (by decide)) (by decide))
    (concat (i:=16943) (l:=40) (j:=16983) (r:=40) (concat (i:=16943) (l:=20) (j:=16963) (r:=20) (verify_part (i:=16943) (n:=20) check16943)
    (verify_part (i:=16963) (n:=20) check16963) (by decide))
    (concat (i:=16983) (l:=20) (j:=17003) (r:=20) (verify_part (i:=16983) (n:=20) check16983)
    (verify_part (i:=17003) (n:=20) check17003) (by decide)) (by decide)) (by decide))
    (concat (i:=17023) (l:=80) (j:=17103) (r:=80) (concat (i:=17023) (l:=40) (j:=17063) (r:=40) (concat (i:=17023) (l:=20) (j:=17043) (r:=20) (verify_part (i:=17023) (n:=20) check17023)
    (verify_part (i:=17043) (n:=20) check17043) (by decide))
    (concat (i:=17063) (l:=20) (j:=17083) (r:=20) (verify_part (i:=17063) (n:=20) check17063)
    (verify_part (i:=17083) (n:=20) check17083) (by decide)) (by decide))
    (concat (i:=17103) (l:=40) (j:=17143) (r:=40) (concat (i:=17103) (l:=20) (j:=17123) (r:=20) (verify_part (i:=17103) (n:=20) check17103)
    (verify_part (i:=17123) (n:=20) check17123) (by decide))
    (concat (i:=17143) (l:=20) (j:=17163) (r:=20) (verify_part (i:=17143) (n:=20) check17143)
    (verify_part (i:=17163) (n:=20) check17163) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=17183) (l:=160) (j:=17343) (r:=160) (concat (i:=17183) (l:=80) (j:=17263) (r:=80) (concat (i:=17183) (l:=40) (j:=17223) (r:=40) (concat (i:=17183) (l:=20) (j:=17203) (r:=20) (verify_part (i:=17183) (n:=20) check17183)
    (verify_part (i:=17203) (n:=20) check17203) (by decide))
    (concat (i:=17223) (l:=20) (j:=17243) (r:=20) (verify_part (i:=17223) (n:=20) check17223)
    (verify_part (i:=17243) (n:=20) check17243) (by decide)) (by decide))
    (concat (i:=17263) (l:=40) (j:=17303) (r:=40) (concat (i:=17263) (l:=20) (j:=17283) (r:=20) (verify_part (i:=17263) (n:=20) check17263)
    (verify_part (i:=17283) (n:=20) check17283) (by decide))
    (concat (i:=17303) (l:=20) (j:=17323) (r:=20) (verify_part (i:=17303) (n:=20) check17303)
    (verify_part (i:=17323) (n:=20) check17323) (by decide)) (by decide)) (by decide))
    (concat (i:=17343) (l:=80) (j:=17423) (r:=80) (concat (i:=17343) (l:=40) (j:=17383) (r:=40) (concat (i:=17343) (l:=20) (j:=17363) (r:=20) (verify_part (i:=17343) (n:=20) check17343)
    (verify_part (i:=17363) (n:=20) check17363) (by decide))
    (concat (i:=17383) (l:=20) (j:=17403) (r:=20) (verify_part (i:=17383) (n:=20) check17383)
    (verify_part (i:=17403) (n:=20) check17403) (by decide)) (by decide))
    (concat (i:=17423) (l:=40) (j:=17463) (r:=40) (concat (i:=17423) (l:=20) (j:=17443) (r:=20) (verify_part (i:=17423) (n:=20) check17423)
    (verify_part (i:=17443) (n:=20) check17443) (by decide))
    (concat (i:=17463) (l:=20) (j:=17483) (r:=20) (verify_part (i:=17463) (n:=20) check17463)
    (verify_part (i:=17483) (n:=20) check17483) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg16863
