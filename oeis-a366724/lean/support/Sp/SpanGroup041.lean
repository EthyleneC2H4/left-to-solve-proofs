import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24543 : part 24543 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24563 : part 24563 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24583 : part 24583 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24603 : part 24603 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24623 : part 24623 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24643 : part 24643 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24663 : part 24663 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24683 : part 24683 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24703 : part 24703 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24723 : part 24723 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24743 : part 24743 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24763 : part 24763 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24783 : part 24783 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24803 : part 24803 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24823 : part 24823 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24843 : part 24843 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24863 : part 24863 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24883 : part 24883 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24903 : part 24903 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24923 : part 24923 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24943 : part 24943 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24963 : part 24963 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check24983 : part 24983 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25003 : part 25003 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25023 : part 25023 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25043 : part 25043 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25063 : part 25063 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25083 : part 25083 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25103 : part 25103 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25123 : part 25123 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25143 : part 25143 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check25163 : part 25163 20=true := by decide +kernel

theorem seg24543 : Ready 24543 640 :=
  (concat (i:=24543) (l:=320) (j:=24863) (r:=320) (concat (i:=24543) (l:=160) (j:=24703) (r:=160) (concat (i:=24543) (l:=80) (j:=24623) (r:=80) (concat (i:=24543) (l:=40) (j:=24583) (r:=40) (concat (i:=24543) (l:=20) (j:=24563) (r:=20) (verify_part (i:=24543) (n:=20) check24543)
    (verify_part (i:=24563) (n:=20) check24563) (by decide))
    (concat (i:=24583) (l:=20) (j:=24603) (r:=20) (verify_part (i:=24583) (n:=20) check24583)
    (verify_part (i:=24603) (n:=20) check24603) (by decide)) (by decide))
    (concat (i:=24623) (l:=40) (j:=24663) (r:=40) (concat (i:=24623) (l:=20) (j:=24643) (r:=20) (verify_part (i:=24623) (n:=20) check24623)
    (verify_part (i:=24643) (n:=20) check24643) (by decide))
    (concat (i:=24663) (l:=20) (j:=24683) (r:=20) (verify_part (i:=24663) (n:=20) check24663)
    (verify_part (i:=24683) (n:=20) check24683) (by decide)) (by decide)) (by decide))
    (concat (i:=24703) (l:=80) (j:=24783) (r:=80) (concat (i:=24703) (l:=40) (j:=24743) (r:=40) (concat (i:=24703) (l:=20) (j:=24723) (r:=20) (verify_part (i:=24703) (n:=20) check24703)
    (verify_part (i:=24723) (n:=20) check24723) (by decide))
    (concat (i:=24743) (l:=20) (j:=24763) (r:=20) (verify_part (i:=24743) (n:=20) check24743)
    (verify_part (i:=24763) (n:=20) check24763) (by decide)) (by decide))
    (concat (i:=24783) (l:=40) (j:=24823) (r:=40) (concat (i:=24783) (l:=20) (j:=24803) (r:=20) (verify_part (i:=24783) (n:=20) check24783)
    (verify_part (i:=24803) (n:=20) check24803) (by decide))
    (concat (i:=24823) (l:=20) (j:=24843) (r:=20) (verify_part (i:=24823) (n:=20) check24823)
    (verify_part (i:=24843) (n:=20) check24843) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=24863) (l:=160) (j:=25023) (r:=160) (concat (i:=24863) (l:=80) (j:=24943) (r:=80) (concat (i:=24863) (l:=40) (j:=24903) (r:=40) (concat (i:=24863) (l:=20) (j:=24883) (r:=20) (verify_part (i:=24863) (n:=20) check24863)
    (verify_part (i:=24883) (n:=20) check24883) (by decide))
    (concat (i:=24903) (l:=20) (j:=24923) (r:=20) (verify_part (i:=24903) (n:=20) check24903)
    (verify_part (i:=24923) (n:=20) check24923) (by decide)) (by decide))
    (concat (i:=24943) (l:=40) (j:=24983) (r:=40) (concat (i:=24943) (l:=20) (j:=24963) (r:=20) (verify_part (i:=24943) (n:=20) check24943)
    (verify_part (i:=24963) (n:=20) check24963) (by decide))
    (concat (i:=24983) (l:=20) (j:=25003) (r:=20) (verify_part (i:=24983) (n:=20) check24983)
    (verify_part (i:=25003) (n:=20) check25003) (by decide)) (by decide)) (by decide))
    (concat (i:=25023) (l:=80) (j:=25103) (r:=80) (concat (i:=25023) (l:=40) (j:=25063) (r:=40) (concat (i:=25023) (l:=20) (j:=25043) (r:=20) (verify_part (i:=25023) (n:=20) check25023)
    (verify_part (i:=25043) (n:=20) check25043) (by decide))
    (concat (i:=25063) (l:=20) (j:=25083) (r:=20) (verify_part (i:=25063) (n:=20) check25063)
    (verify_part (i:=25083) (n:=20) check25083) (by decide)) (by decide))
    (concat (i:=25103) (l:=40) (j:=25143) (r:=40) (concat (i:=25103) (l:=20) (j:=25123) (r:=20) (verify_part (i:=25103) (n:=20) check25103)
    (verify_part (i:=25123) (n:=20) check25123) (by decide))
    (concat (i:=25143) (l:=20) (j:=25163) (r:=20) (verify_part (i:=25143) (n:=20) check25143)
    (verify_part (i:=25163) (n:=20) check25163) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg24543
