import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34783 : part 34783 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34803 : part 34803 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34823 : part 34823 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34843 : part 34843 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34863 : part 34863 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34883 : part 34883 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34903 : part 34903 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34923 : part 34923 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34943 : part 34943 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34963 : part 34963 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check34983 : part 34983 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35003 : part 35003 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35023 : part 35023 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35043 : part 35043 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35063 : part 35063 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35083 : part 35083 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35103 : part 35103 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35123 : part 35123 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35143 : part 35143 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35163 : part 35163 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35183 : part 35183 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35203 : part 35203 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35223 : part 35223 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35243 : part 35243 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35263 : part 35263 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35283 : part 35283 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35303 : part 35303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35323 : part 35323 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35343 : part 35343 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35363 : part 35363 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35383 : part 35383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check35403 : part 35403 20=true := by decide +kernel

theorem seg34783 : Ready 34783 640 :=
  (concat (i:=34783) (l:=320) (j:=35103) (r:=320) (concat (i:=34783) (l:=160) (j:=34943) (r:=160) (concat (i:=34783) (l:=80) (j:=34863) (r:=80) (concat (i:=34783) (l:=40) (j:=34823) (r:=40) (concat (i:=34783) (l:=20) (j:=34803) (r:=20) (verify_part (i:=34783) (n:=20) check34783)
    (verify_part (i:=34803) (n:=20) check34803) (by decide))
    (concat (i:=34823) (l:=20) (j:=34843) (r:=20) (verify_part (i:=34823) (n:=20) check34823)
    (verify_part (i:=34843) (n:=20) check34843) (by decide)) (by decide))
    (concat (i:=34863) (l:=40) (j:=34903) (r:=40) (concat (i:=34863) (l:=20) (j:=34883) (r:=20) (verify_part (i:=34863) (n:=20) check34863)
    (verify_part (i:=34883) (n:=20) check34883) (by decide))
    (concat (i:=34903) (l:=20) (j:=34923) (r:=20) (verify_part (i:=34903) (n:=20) check34903)
    (verify_part (i:=34923) (n:=20) check34923) (by decide)) (by decide)) (by decide))
    (concat (i:=34943) (l:=80) (j:=35023) (r:=80) (concat (i:=34943) (l:=40) (j:=34983) (r:=40) (concat (i:=34943) (l:=20) (j:=34963) (r:=20) (verify_part (i:=34943) (n:=20) check34943)
    (verify_part (i:=34963) (n:=20) check34963) (by decide))
    (concat (i:=34983) (l:=20) (j:=35003) (r:=20) (verify_part (i:=34983) (n:=20) check34983)
    (verify_part (i:=35003) (n:=20) check35003) (by decide)) (by decide))
    (concat (i:=35023) (l:=40) (j:=35063) (r:=40) (concat (i:=35023) (l:=20) (j:=35043) (r:=20) (verify_part (i:=35023) (n:=20) check35023)
    (verify_part (i:=35043) (n:=20) check35043) (by decide))
    (concat (i:=35063) (l:=20) (j:=35083) (r:=20) (verify_part (i:=35063) (n:=20) check35063)
    (verify_part (i:=35083) (n:=20) check35083) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=35103) (l:=160) (j:=35263) (r:=160) (concat (i:=35103) (l:=80) (j:=35183) (r:=80) (concat (i:=35103) (l:=40) (j:=35143) (r:=40) (concat (i:=35103) (l:=20) (j:=35123) (r:=20) (verify_part (i:=35103) (n:=20) check35103)
    (verify_part (i:=35123) (n:=20) check35123) (by decide))
    (concat (i:=35143) (l:=20) (j:=35163) (r:=20) (verify_part (i:=35143) (n:=20) check35143)
    (verify_part (i:=35163) (n:=20) check35163) (by decide)) (by decide))
    (concat (i:=35183) (l:=40) (j:=35223) (r:=40) (concat (i:=35183) (l:=20) (j:=35203) (r:=20) (verify_part (i:=35183) (n:=20) check35183)
    (verify_part (i:=35203) (n:=20) check35203) (by decide))
    (concat (i:=35223) (l:=20) (j:=35243) (r:=20) (verify_part (i:=35223) (n:=20) check35223)
    (verify_part (i:=35243) (n:=20) check35243) (by decide)) (by decide)) (by decide))
    (concat (i:=35263) (l:=80) (j:=35343) (r:=80) (concat (i:=35263) (l:=40) (j:=35303) (r:=40) (concat (i:=35263) (l:=20) (j:=35283) (r:=20) (verify_part (i:=35263) (n:=20) check35263)
    (verify_part (i:=35283) (n:=20) check35283) (by decide))
    (concat (i:=35303) (l:=20) (j:=35323) (r:=20) (verify_part (i:=35303) (n:=20) check35303)
    (verify_part (i:=35323) (n:=20) check35323) (by decide)) (by decide))
    (concat (i:=35343) (l:=40) (j:=35383) (r:=40) (concat (i:=35343) (l:=20) (j:=35363) (r:=20) (verify_part (i:=35343) (n:=20) check35343)
    (verify_part (i:=35363) (n:=20) check35363) (by decide))
    (concat (i:=35383) (l:=20) (j:=35403) (r:=20) (verify_part (i:=35383) (n:=20) check35383)
    (verify_part (i:=35403) (n:=20) check35403) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg34783
