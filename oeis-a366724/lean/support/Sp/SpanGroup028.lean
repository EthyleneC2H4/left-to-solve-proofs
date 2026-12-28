import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16223 : part 16223 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16243 : part 16243 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16263 : part 16263 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16283 : part 16283 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16303 : part 16303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16323 : part 16323 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16343 : part 16343 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16363 : part 16363 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16383 : part 16383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16403 : part 16403 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16423 : part 16423 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16443 : part 16443 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16463 : part 16463 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16483 : part 16483 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16503 : part 16503 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16523 : part 16523 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16543 : part 16543 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16563 : part 16563 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16583 : part 16583 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16603 : part 16603 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16623 : part 16623 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16643 : part 16643 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16663 : part 16663 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16683 : part 16683 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16703 : part 16703 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16723 : part 16723 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16743 : part 16743 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16763 : part 16763 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16783 : part 16783 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16803 : part 16803 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16823 : part 16823 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check16843 : part 16843 20=true := by decide +kernel

theorem seg16223 : Ready 16223 640 :=
  (concat (i:=16223) (l:=320) (j:=16543) (r:=320) (concat (i:=16223) (l:=160) (j:=16383) (r:=160) (concat (i:=16223) (l:=80) (j:=16303) (r:=80) (concat (i:=16223) (l:=40) (j:=16263) (r:=40) (concat (i:=16223) (l:=20) (j:=16243) (r:=20) (verify_part (i:=16223) (n:=20) check16223)
    (verify_part (i:=16243) (n:=20) check16243) (by decide))
    (concat (i:=16263) (l:=20) (j:=16283) (r:=20) (verify_part (i:=16263) (n:=20) check16263)
    (verify_part (i:=16283) (n:=20) check16283) (by decide)) (by decide))
    (concat (i:=16303) (l:=40) (j:=16343) (r:=40) (concat (i:=16303) (l:=20) (j:=16323) (r:=20) (verify_part (i:=16303) (n:=20) check16303)
    (verify_part (i:=16323) (n:=20) check16323) (by decide))
    (concat (i:=16343) (l:=20) (j:=16363) (r:=20) (verify_part (i:=16343) (n:=20) check16343)
    (verify_part (i:=16363) (n:=20) check16363) (by decide)) (by decide)) (by decide))
    (concat (i:=16383) (l:=80) (j:=16463) (r:=80) (concat (i:=16383) (l:=40) (j:=16423) (r:=40) (concat (i:=16383) (l:=20) (j:=16403) (r:=20) (verify_part (i:=16383) (n:=20) check16383)
    (verify_part (i:=16403) (n:=20) check16403) (by decide))
    (concat (i:=16423) (l:=20) (j:=16443) (r:=20) (verify_part (i:=16423) (n:=20) check16423)
    (verify_part (i:=16443) (n:=20) check16443) (by decide)) (by decide))
    (concat (i:=16463) (l:=40) (j:=16503) (r:=40) (concat (i:=16463) (l:=20) (j:=16483) (r:=20) (verify_part (i:=16463) (n:=20) check16463)
    (verify_part (i:=16483) (n:=20) check16483) (by decide))
    (concat (i:=16503) (l:=20) (j:=16523) (r:=20) (verify_part (i:=16503) (n:=20) check16503)
    (verify_part (i:=16523) (n:=20) check16523) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=16543) (l:=160) (j:=16703) (r:=160) (concat (i:=16543) (l:=80) (j:=16623) (r:=80) (concat (i:=16543) (l:=40) (j:=16583) (r:=40) (concat (i:=16543) (l:=20) (j:=16563) (r:=20) (verify_part (i:=16543) (n:=20) check16543)
    (verify_part (i:=16563) (n:=20) check16563) (by decide))
    (concat (i:=16583) (l:=20) (j:=16603) (r:=20) (verify_part (i:=16583) (n:=20) check16583)
    (verify_part (i:=16603) (n:=20) check16603) (by decide)) (by decide))
    (concat (i:=16623) (l:=40) (j:=16663) (r:=40) (concat (i:=16623) (l:=20) (j:=16643) (r:=20) (verify_part (i:=16623) (n:=20) check16623)
    (verify_part (i:=16643) (n:=20) check16643) (by decide))
    (concat (i:=16663) (l:=20) (j:=16683) (r:=20) (verify_part (i:=16663) (n:=20) check16663)
    (verify_part (i:=16683) (n:=20) check16683) (by decide)) (by decide)) (by decide))
    (concat (i:=16703) (l:=80) (j:=16783) (r:=80) (concat (i:=16703) (l:=40) (j:=16743) (r:=40) (concat (i:=16703) (l:=20) (j:=16723) (r:=20) (verify_part (i:=16703) (n:=20) check16703)
    (verify_part (i:=16723) (n:=20) check16723) (by decide))
    (concat (i:=16743) (l:=20) (j:=16763) (r:=20) (verify_part (i:=16743) (n:=20) check16743)
    (verify_part (i:=16763) (n:=20) check16763) (by decide)) (by decide))
    (concat (i:=16783) (l:=40) (j:=16823) (r:=40) (concat (i:=16783) (l:=20) (j:=16803) (r:=20) (verify_part (i:=16783) (n:=20) check16783)
    (verify_part (i:=16803) (n:=20) check16803) (by decide))
    (concat (i:=16823) (l:=20) (j:=16843) (r:=20) (verify_part (i:=16823) (n:=20) check16823)
    (verify_part (i:=16843) (n:=20) check16843) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg16223
