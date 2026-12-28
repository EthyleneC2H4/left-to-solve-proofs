import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12383 : part 12383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12403 : part 12403 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12423 : part 12423 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12443 : part 12443 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12463 : part 12463 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12483 : part 12483 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12503 : part 12503 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12523 : part 12523 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12543 : part 12543 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12563 : part 12563 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12583 : part 12583 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12603 : part 12603 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12623 : part 12623 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12643 : part 12643 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12663 : part 12663 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12683 : part 12683 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12703 : part 12703 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12723 : part 12723 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12743 : part 12743 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12763 : part 12763 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12783 : part 12783 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12803 : part 12803 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12823 : part 12823 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12843 : part 12843 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12863 : part 12863 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12883 : part 12883 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12903 : part 12903 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12923 : part 12923 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12943 : part 12943 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12963 : part 12963 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check12983 : part 12983 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13003 : part 13003 20=true := by decide +kernel

theorem seg12383 : Ready 12383 640 :=
  (concat (i:=12383) (l:=320) (j:=12703) (r:=320) (concat (i:=12383) (l:=160) (j:=12543) (r:=160) (concat (i:=12383) (l:=80) (j:=12463) (r:=80) (concat (i:=12383) (l:=40) (j:=12423) (r:=40) (concat (i:=12383) (l:=20) (j:=12403) (r:=20) (verify_part (i:=12383) (n:=20) check12383)
    (verify_part (i:=12403) (n:=20) check12403) (by decide))
    (concat (i:=12423) (l:=20) (j:=12443) (r:=20) (verify_part (i:=12423) (n:=20) check12423)
    (verify_part (i:=12443) (n:=20) check12443) (by decide)) (by decide))
    (concat (i:=12463) (l:=40) (j:=12503) (r:=40) (concat (i:=12463) (l:=20) (j:=12483) (r:=20) (verify_part (i:=12463) (n:=20) check12463)
    (verify_part (i:=12483) (n:=20) check12483) (by decide))
    (concat (i:=12503) (l:=20) (j:=12523) (r:=20) (verify_part (i:=12503) (n:=20) check12503)
    (verify_part (i:=12523) (n:=20) check12523) (by decide)) (by decide)) (by decide))
    (concat (i:=12543) (l:=80) (j:=12623) (r:=80) (concat (i:=12543) (l:=40) (j:=12583) (r:=40) (concat (i:=12543) (l:=20) (j:=12563) (r:=20) (verify_part (i:=12543) (n:=20) check12543)
    (verify_part (i:=12563) (n:=20) check12563) (by decide))
    (concat (i:=12583) (l:=20) (j:=12603) (r:=20) (verify_part (i:=12583) (n:=20) check12583)
    (verify_part (i:=12603) (n:=20) check12603) (by decide)) (by decide))
    (concat (i:=12623) (l:=40) (j:=12663) (r:=40) (concat (i:=12623) (l:=20) (j:=12643) (r:=20) (verify_part (i:=12623) (n:=20) check12623)
    (verify_part (i:=12643) (n:=20) check12643) (by decide))
    (concat (i:=12663) (l:=20) (j:=12683) (r:=20) (verify_part (i:=12663) (n:=20) check12663)
    (verify_part (i:=12683) (n:=20) check12683) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=12703) (l:=160) (j:=12863) (r:=160) (concat (i:=12703) (l:=80) (j:=12783) (r:=80) (concat (i:=12703) (l:=40) (j:=12743) (r:=40) (concat (i:=12703) (l:=20) (j:=12723) (r:=20) (verify_part (i:=12703) (n:=20) check12703)
    (verify_part (i:=12723) (n:=20) check12723) (by decide))
    (concat (i:=12743) (l:=20) (j:=12763) (r:=20) (verify_part (i:=12743) (n:=20) check12743)
    (verify_part (i:=12763) (n:=20) check12763) (by decide)) (by decide))
    (concat (i:=12783) (l:=40) (j:=12823) (r:=40) (concat (i:=12783) (l:=20) (j:=12803) (r:=20) (verify_part (i:=12783) (n:=20) check12783)
    (verify_part (i:=12803) (n:=20) check12803) (by decide))
    (concat (i:=12823) (l:=20) (j:=12843) (r:=20) (verify_part (i:=12823) (n:=20) check12823)
    (verify_part (i:=12843) (n:=20) check12843) (by decide)) (by decide)) (by decide))
    (concat (i:=12863) (l:=80) (j:=12943) (r:=80) (concat (i:=12863) (l:=40) (j:=12903) (r:=40) (concat (i:=12863) (l:=20) (j:=12883) (r:=20) (verify_part (i:=12863) (n:=20) check12863)
    (verify_part (i:=12883) (n:=20) check12883) (by decide))
    (concat (i:=12903) (l:=20) (j:=12923) (r:=20) (verify_part (i:=12903) (n:=20) check12903)
    (verify_part (i:=12923) (n:=20) check12923) (by decide)) (by decide))
    (concat (i:=12943) (l:=40) (j:=12983) (r:=40) (concat (i:=12943) (l:=20) (j:=12963) (r:=20) (verify_part (i:=12943) (n:=20) check12943)
    (verify_part (i:=12963) (n:=20) check12963) (by decide))
    (concat (i:=12983) (l:=20) (j:=13003) (r:=20) (verify_part (i:=12983) (n:=20) check12983)
    (verify_part (i:=13003) (n:=20) check13003) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg12383
