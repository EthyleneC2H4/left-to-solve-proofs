import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13023 : part 13023 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13043 : part 13043 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13063 : part 13063 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13083 : part 13083 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13103 : part 13103 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13123 : part 13123 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13143 : part 13143 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13163 : part 13163 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13183 : part 13183 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13203 : part 13203 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13223 : part 13223 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13243 : part 13243 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13263 : part 13263 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13283 : part 13283 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13303 : part 13303 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13323 : part 13323 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13343 : part 13343 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13363 : part 13363 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13383 : part 13383 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13403 : part 13403 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13423 : part 13423 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13443 : part 13443 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13463 : part 13463 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13483 : part 13483 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13503 : part 13503 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13523 : part 13523 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13543 : part 13543 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13563 : part 13563 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13583 : part 13583 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13603 : part 13603 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13623 : part 13623 20=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check13643 : part 13643 20=true := by decide +kernel

theorem seg13023 : Ready 13023 640 :=
  (concat (i:=13023) (l:=320) (j:=13343) (r:=320) (concat (i:=13023) (l:=160) (j:=13183) (r:=160) (concat (i:=13023) (l:=80) (j:=13103) (r:=80) (concat (i:=13023) (l:=40) (j:=13063) (r:=40) (concat (i:=13023) (l:=20) (j:=13043) (r:=20) (verify_part (i:=13023) (n:=20) check13023)
    (verify_part (i:=13043) (n:=20) check13043) (by decide))
    (concat (i:=13063) (l:=20) (j:=13083) (r:=20) (verify_part (i:=13063) (n:=20) check13063)
    (verify_part (i:=13083) (n:=20) check13083) (by decide)) (by decide))
    (concat (i:=13103) (l:=40) (j:=13143) (r:=40) (concat (i:=13103) (l:=20) (j:=13123) (r:=20) (verify_part (i:=13103) (n:=20) check13103)
    (verify_part (i:=13123) (n:=20) check13123) (by decide))
    (concat (i:=13143) (l:=20) (j:=13163) (r:=20) (verify_part (i:=13143) (n:=20) check13143)
    (verify_part (i:=13163) (n:=20) check13163) (by decide)) (by decide)) (by decide))
    (concat (i:=13183) (l:=80) (j:=13263) (r:=80) (concat (i:=13183) (l:=40) (j:=13223) (r:=40) (concat (i:=13183) (l:=20) (j:=13203) (r:=20) (verify_part (i:=13183) (n:=20) check13183)
    (verify_part (i:=13203) (n:=20) check13203) (by decide))
    (concat (i:=13223) (l:=20) (j:=13243) (r:=20) (verify_part (i:=13223) (n:=20) check13223)
    (verify_part (i:=13243) (n:=20) check13243) (by decide)) (by decide))
    (concat (i:=13263) (l:=40) (j:=13303) (r:=40) (concat (i:=13263) (l:=20) (j:=13283) (r:=20) (verify_part (i:=13263) (n:=20) check13263)
    (verify_part (i:=13283) (n:=20) check13283) (by decide))
    (concat (i:=13303) (l:=20) (j:=13323) (r:=20) (verify_part (i:=13303) (n:=20) check13303)
    (verify_part (i:=13323) (n:=20) check13323) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=13343) (l:=160) (j:=13503) (r:=160) (concat (i:=13343) (l:=80) (j:=13423) (r:=80) (concat (i:=13343) (l:=40) (j:=13383) (r:=40) (concat (i:=13343) (l:=20) (j:=13363) (r:=20) (verify_part (i:=13343) (n:=20) check13343)
    (verify_part (i:=13363) (n:=20) check13363) (by decide))
    (concat (i:=13383) (l:=20) (j:=13403) (r:=20) (verify_part (i:=13383) (n:=20) check13383)
    (verify_part (i:=13403) (n:=20) check13403) (by decide)) (by decide))
    (concat (i:=13423) (l:=40) (j:=13463) (r:=40) (concat (i:=13423) (l:=20) (j:=13443) (r:=20) (verify_part (i:=13423) (n:=20) check13423)
    (verify_part (i:=13443) (n:=20) check13443) (by decide))
    (concat (i:=13463) (l:=20) (j:=13483) (r:=20) (verify_part (i:=13463) (n:=20) check13463)
    (verify_part (i:=13483) (n:=20) check13483) (by decide)) (by decide)) (by decide))
    (concat (i:=13503) (l:=80) (j:=13583) (r:=80) (concat (i:=13503) (l:=40) (j:=13543) (r:=40) (concat (i:=13503) (l:=20) (j:=13523) (r:=20) (verify_part (i:=13503) (n:=20) check13503)
    (verify_part (i:=13523) (n:=20) check13523) (by decide))
    (concat (i:=13543) (l:=20) (j:=13563) (r:=20) (verify_part (i:=13543) (n:=20) check13543)
    (verify_part (i:=13563) (n:=20) check13563) (by decide)) (by decide))
    (concat (i:=13583) (l:=40) (j:=13623) (r:=40) (concat (i:=13583) (l:=20) (j:=13603) (r:=20) (verify_part (i:=13583) (n:=20) check13583)
    (verify_part (i:=13603) (n:=20) check13603) (by decide))
    (concat (i:=13623) (l:=20) (j:=13643) (r:=20) (verify_part (i:=13623) (n:=20) check13623)
    (verify_part (i:=13643) (n:=20) check13643) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg13023
