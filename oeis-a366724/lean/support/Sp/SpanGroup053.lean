import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32223 : part 32223 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32243 : part 32243 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32263 : part 32263 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32283 : part 32283 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32303 : part 32303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32323 : part 32323 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32343 : part 32343 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32363 : part 32363 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32383 : part 32383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32403 : part 32403 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32423 : part 32423 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32443 : part 32443 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32463 : part 32463 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32483 : part 32483 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32503 : part 32503 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32523 : part 32523 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32543 : part 32543 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32563 : part 32563 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32583 : part 32583 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32603 : part 32603 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32623 : part 32623 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32643 : part 32643 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32663 : part 32663 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32683 : part 32683 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32703 : part 32703 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32723 : part 32723 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32743 : part 32743 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32763 : part 32763 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32783 : part 32783 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32803 : part 32803 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32823 : part 32823 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check32843 : part 32843 20=true := by decide +kernel

theorem seg32223 : Ready 32223 640 :=
  (concat (i:=32223) (l:=320) (j:=32543) (r:=320) (concat (i:=32223) (l:=160) (j:=32383) (r:=160) (concat (i:=32223) (l:=80) (j:=32303) (r:=80) (concat (i:=32223) (l:=40) (j:=32263) (r:=40) (concat (i:=32223) (l:=20) (j:=32243) (r:=20) (verify_part (i:=32223) (n:=20) check32223)
    (verify_part (i:=32243) (n:=20) check32243) (by decide))
    (concat (i:=32263) (l:=20) (j:=32283) (r:=20) (verify_part (i:=32263) (n:=20) check32263)
    (verify_part (i:=32283) (n:=20) check32283) (by decide)) (by decide))
    (concat (i:=32303) (l:=40) (j:=32343) (r:=40) (concat (i:=32303) (l:=20) (j:=32323) (r:=20) (verify_part (i:=32303) (n:=20) check32303)
    (verify_part (i:=32323) (n:=20) check32323) (by decide))
    (concat (i:=32343) (l:=20) (j:=32363) (r:=20) (verify_part (i:=32343) (n:=20) check32343)
    (verify_part (i:=32363) (n:=20) check32363) (by decide)) (by decide)) (by decide))
    (concat (i:=32383) (l:=80) (j:=32463) (r:=80) (concat (i:=32383) (l:=40) (j:=32423) (r:=40) (concat (i:=32383) (l:=20) (j:=32403) (r:=20) (verify_part (i:=32383) (n:=20) check32383)
    (verify_part (i:=32403) (n:=20) check32403) (by decide))
    (concat (i:=32423) (l:=20) (j:=32443) (r:=20) (verify_part (i:=32423) (n:=20) check32423)
    (verify_part (i:=32443) (n:=20) check32443) (by decide)) (by decide))
    (concat (i:=32463) (l:=40) (j:=32503) (r:=40) (concat (i:=32463) (l:=20) (j:=32483) (r:=20) (verify_part (i:=32463) (n:=20) check32463)
    (verify_part (i:=32483) (n:=20) check32483) (by decide))
    (concat (i:=32503) (l:=20) (j:=32523) (r:=20) (verify_part (i:=32503) (n:=20) check32503)
    (verify_part (i:=32523) (n:=20) check32523) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=32543) (l:=160) (j:=32703) (r:=160) (concat (i:=32543) (l:=80) (j:=32623) (r:=80) (concat (i:=32543) (l:=40) (j:=32583) (r:=40) (concat (i:=32543) (l:=20) (j:=32563) (r:=20) (verify_part (i:=32543) (n:=20) check32543)
    (verify_part (i:=32563) (n:=20) check32563) (by decide))
    (concat (i:=32583) (l:=20) (j:=32603) (r:=20) (verify_part (i:=32583) (n:=20) check32583)
    (verify_part (i:=32603) (n:=20) check32603) (by decide)) (by decide))
    (concat (i:=32623) (l:=40) (j:=32663) (r:=40) (concat (i:=32623) (l:=20) (j:=32643) (r:=20) (verify_part (i:=32623) (n:=20) check32623)
    (verify_part (i:=32643) (n:=20) check32643) (by decide))
    (concat (i:=32663) (l:=20) (j:=32683) (r:=20) (verify_part (i:=32663) (n:=20) check32663)
    (verify_part (i:=32683) (n:=20) check32683) (by decide)) (by decide)) (by decide))
    (concat (i:=32703) (l:=80) (j:=32783) (r:=80) (concat (i:=32703) (l:=40) (j:=32743) (r:=40) (concat (i:=32703) (l:=20) (j:=32723) (r:=20) (verify_part (i:=32703) (n:=20) check32703)
    (verify_part (i:=32723) (n:=20) check32723) (by decide))
    (concat (i:=32743) (l:=20) (j:=32763) (r:=20) (verify_part (i:=32743) (n:=20) check32743)
    (verify_part (i:=32763) (n:=20) check32763) (by decide)) (by decide))
    (concat (i:=32783) (l:=40) (j:=32823) (r:=40) (concat (i:=32783) (l:=20) (j:=32803) (r:=20) (verify_part (i:=32783) (n:=20) check32783)
    (verify_part (i:=32803) (n:=20) check32803) (by decide))
    (concat (i:=32823) (l:=20) (j:=32843) (r:=20) (verify_part (i:=32823) (n:=20) check32823)
    (verify_part (i:=32843) (n:=20) check32843) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg32223
