import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20703 : part 20703 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20723 : part 20723 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20743 : part 20743 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20763 : part 20763 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20783 : part 20783 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20803 : part 20803 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20823 : part 20823 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20843 : part 20843 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20863 : part 20863 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20883 : part 20883 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20903 : part 20903 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20923 : part 20923 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20943 : part 20943 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20963 : part 20963 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check20983 : part 20983 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21003 : part 21003 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21023 : part 21023 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21043 : part 21043 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21063 : part 21063 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21083 : part 21083 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21103 : part 21103 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21123 : part 21123 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21143 : part 21143 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21163 : part 21163 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21183 : part 21183 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21203 : part 21203 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21223 : part 21223 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21243 : part 21243 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21263 : part 21263 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21283 : part 21283 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21303 : part 21303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check21323 : part 21323 20=true := by decide +kernel

theorem seg20703 : Ready 20703 640 :=
  (concat (i:=20703) (l:=320) (j:=21023) (r:=320) (concat (i:=20703) (l:=160) (j:=20863) (r:=160) (concat (i:=20703) (l:=80) (j:=20783) (r:=80) (concat (i:=20703) (l:=40) (j:=20743) (r:=40) (concat (i:=20703) (l:=20) (j:=20723) (r:=20) (verify_part (i:=20703) (n:=20) check20703)
    (verify_part (i:=20723) (n:=20) check20723) (by decide))
    (concat (i:=20743) (l:=20) (j:=20763) (r:=20) (verify_part (i:=20743) (n:=20) check20743)
    (verify_part (i:=20763) (n:=20) check20763) (by decide)) (by decide))
    (concat (i:=20783) (l:=40) (j:=20823) (r:=40) (concat (i:=20783) (l:=20) (j:=20803) (r:=20) (verify_part (i:=20783) (n:=20) check20783)
    (verify_part (i:=20803) (n:=20) check20803) (by decide))
    (concat (i:=20823) (l:=20) (j:=20843) (r:=20) (verify_part (i:=20823) (n:=20) check20823)
    (verify_part (i:=20843) (n:=20) check20843) (by decide)) (by decide)) (by decide))
    (concat (i:=20863) (l:=80) (j:=20943) (r:=80) (concat (i:=20863) (l:=40) (j:=20903) (r:=40) (concat (i:=20863) (l:=20) (j:=20883) (r:=20) (verify_part (i:=20863) (n:=20) check20863)
    (verify_part (i:=20883) (n:=20) check20883) (by decide))
    (concat (i:=20903) (l:=20) (j:=20923) (r:=20) (verify_part (i:=20903) (n:=20) check20903)
    (verify_part (i:=20923) (n:=20) check20923) (by decide)) (by decide))
    (concat (i:=20943) (l:=40) (j:=20983) (r:=40) (concat (i:=20943) (l:=20) (j:=20963) (r:=20) (verify_part (i:=20943) (n:=20) check20943)
    (verify_part (i:=20963) (n:=20) check20963) (by decide))
    (concat (i:=20983) (l:=20) (j:=21003) (r:=20) (verify_part (i:=20983) (n:=20) check20983)
    (verify_part (i:=21003) (n:=20) check21003) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=21023) (l:=160) (j:=21183) (r:=160) (concat (i:=21023) (l:=80) (j:=21103) (r:=80) (concat (i:=21023) (l:=40) (j:=21063) (r:=40) (concat (i:=21023) (l:=20) (j:=21043) (r:=20) (verify_part (i:=21023) (n:=20) check21023)
    (verify_part (i:=21043) (n:=20) check21043) (by decide))
    (concat (i:=21063) (l:=20) (j:=21083) (r:=20) (verify_part (i:=21063) (n:=20) check21063)
    (verify_part (i:=21083) (n:=20) check21083) (by decide)) (by decide))
    (concat (i:=21103) (l:=40) (j:=21143) (r:=40) (concat (i:=21103) (l:=20) (j:=21123) (r:=20) (verify_part (i:=21103) (n:=20) check21103)
    (verify_part (i:=21123) (n:=20) check21123) (by decide))
    (concat (i:=21143) (l:=20) (j:=21163) (r:=20) (verify_part (i:=21143) (n:=20) check21143)
    (verify_part (i:=21163) (n:=20) check21163) (by decide)) (by decide)) (by decide))
    (concat (i:=21183) (l:=80) (j:=21263) (r:=80) (concat (i:=21183) (l:=40) (j:=21223) (r:=40) (concat (i:=21183) (l:=20) (j:=21203) (r:=20) (verify_part (i:=21183) (n:=20) check21183)
    (verify_part (i:=21203) (n:=20) check21203) (by decide))
    (concat (i:=21223) (l:=20) (j:=21243) (r:=20) (verify_part (i:=21223) (n:=20) check21223)
    (verify_part (i:=21243) (n:=20) check21243) (by decide)) (by decide))
    (concat (i:=21263) (l:=40) (j:=21303) (r:=40) (concat (i:=21263) (l:=20) (j:=21283) (r:=20) (verify_part (i:=21263) (n:=20) check21263)
    (verify_part (i:=21283) (n:=20) check21283) (by decide))
    (concat (i:=21303) (l:=20) (j:=21323) (r:=20) (verify_part (i:=21303) (n:=20) check21303)
    (verify_part (i:=21323) (n:=20) check21323) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg20703
