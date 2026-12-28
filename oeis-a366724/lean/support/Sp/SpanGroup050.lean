import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30303 : part 30303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30323 : part 30323 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30343 : part 30343 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30363 : part 30363 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30383 : part 30383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30403 : part 30403 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30423 : part 30423 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30443 : part 30443 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30463 : part 30463 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30483 : part 30483 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30503 : part 30503 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30523 : part 30523 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30543 : part 30543 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30563 : part 30563 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30583 : part 30583 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30603 : part 30603 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30623 : part 30623 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30643 : part 30643 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30663 : part 30663 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30683 : part 30683 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30703 : part 30703 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30723 : part 30723 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30743 : part 30743 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30763 : part 30763 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30783 : part 30783 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30803 : part 30803 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30823 : part 30823 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30843 : part 30843 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30863 : part 30863 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30883 : part 30883 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30903 : part 30903 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check30923 : part 30923 20=true := by decide +kernel

theorem seg30303 : Ready 30303 640 :=
  (concat (i:=30303) (l:=320) (j:=30623) (r:=320) (concat (i:=30303) (l:=160) (j:=30463) (r:=160) (concat (i:=30303) (l:=80) (j:=30383) (r:=80) (concat (i:=30303) (l:=40) (j:=30343) (r:=40) (concat (i:=30303) (l:=20) (j:=30323) (r:=20) (verify_part (i:=30303) (n:=20) check30303)
    (verify_part (i:=30323) (n:=20) check30323) (by decide))
    (concat (i:=30343) (l:=20) (j:=30363) (r:=20) (verify_part (i:=30343) (n:=20) check30343)
    (verify_part (i:=30363) (n:=20) check30363) (by decide)) (by decide))
    (concat (i:=30383) (l:=40) (j:=30423) (r:=40) (concat (i:=30383) (l:=20) (j:=30403) (r:=20) (verify_part (i:=30383) (n:=20) check30383)
    (verify_part (i:=30403) (n:=20) check30403) (by decide))
    (concat (i:=30423) (l:=20) (j:=30443) (r:=20) (verify_part (i:=30423) (n:=20) check30423)
    (verify_part (i:=30443) (n:=20) check30443) (by decide)) (by decide)) (by decide))
    (concat (i:=30463) (l:=80) (j:=30543) (r:=80) (concat (i:=30463) (l:=40) (j:=30503) (r:=40) (concat (i:=30463) (l:=20) (j:=30483) (r:=20) (verify_part (i:=30463) (n:=20) check30463)
    (verify_part (i:=30483) (n:=20) check30483) (by decide))
    (concat (i:=30503) (l:=20) (j:=30523) (r:=20) (verify_part (i:=30503) (n:=20) check30503)
    (verify_part (i:=30523) (n:=20) check30523) (by decide)) (by decide))
    (concat (i:=30543) (l:=40) (j:=30583) (r:=40) (concat (i:=30543) (l:=20) (j:=30563) (r:=20) (verify_part (i:=30543) (n:=20) check30543)
    (verify_part (i:=30563) (n:=20) check30563) (by decide))
    (concat (i:=30583) (l:=20) (j:=30603) (r:=20) (verify_part (i:=30583) (n:=20) check30583)
    (verify_part (i:=30603) (n:=20) check30603) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=30623) (l:=160) (j:=30783) (r:=160) (concat (i:=30623) (l:=80) (j:=30703) (r:=80) (concat (i:=30623) (l:=40) (j:=30663) (r:=40) (concat (i:=30623) (l:=20) (j:=30643) (r:=20) (verify_part (i:=30623) (n:=20) check30623)
    (verify_part (i:=30643) (n:=20) check30643) (by decide))
    (concat (i:=30663) (l:=20) (j:=30683) (r:=20) (verify_part (i:=30663) (n:=20) check30663)
    (verify_part (i:=30683) (n:=20) check30683) (by decide)) (by decide))
    (concat (i:=30703) (l:=40) (j:=30743) (r:=40) (concat (i:=30703) (l:=20) (j:=30723) (r:=20) (verify_part (i:=30703) (n:=20) check30703)
    (verify_part (i:=30723) (n:=20) check30723) (by decide))
    (concat (i:=30743) (l:=20) (j:=30763) (r:=20) (verify_part (i:=30743) (n:=20) check30743)
    (verify_part (i:=30763) (n:=20) check30763) (by decide)) (by decide)) (by decide))
    (concat (i:=30783) (l:=80) (j:=30863) (r:=80) (concat (i:=30783) (l:=40) (j:=30823) (r:=40) (concat (i:=30783) (l:=20) (j:=30803) (r:=20) (verify_part (i:=30783) (n:=20) check30783)
    (verify_part (i:=30803) (n:=20) check30803) (by decide))
    (concat (i:=30823) (l:=20) (j:=30843) (r:=20) (verify_part (i:=30823) (n:=20) check30823)
    (verify_part (i:=30843) (n:=20) check30843) (by decide)) (by decide))
    (concat (i:=30863) (l:=40) (j:=30903) (r:=40) (concat (i:=30863) (l:=20) (j:=30883) (r:=20) (verify_part (i:=30863) (n:=20) check30863)
    (verify_part (i:=30883) (n:=20) check30883) (by decide))
    (concat (i:=30903) (l:=20) (j:=30923) (r:=20) (verify_part (i:=30903) (n:=20) check30903)
    (verify_part (i:=30923) (n:=20) check30923) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg30303
