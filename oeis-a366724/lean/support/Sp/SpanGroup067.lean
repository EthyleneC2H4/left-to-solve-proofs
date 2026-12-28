import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41419 : part 41419 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41443 : part 41443 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41467 : part 41467 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41491 : part 41491 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41515 : part 41515 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41539 : part 41539 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41563 : part 41563 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41587 : part 41587 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41611 : part 41611 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41635 : part 41635 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41659 : part 41659 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41683 : part 41683 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41707 : part 41707 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41731 : part 41731 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41755 : part 41755 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41779 : part 41779 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41803 : part 41803 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41827 : part 41827 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41851 : part 41851 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41875 : part 41875 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41899 : part 41899 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41923 : part 41923 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41947 : part 41947 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41971 : part 41971 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check41995 : part 41995 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42019 : part 42019 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42043 : part 42043 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42067 : part 42067 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42091 : part 42091 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42115 : part 42115 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42139 : part 42139 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42163 : part 42163 24=true := by decide +kernel

theorem seg41419 : Ready 41419 768 :=
  (concat (i:=41419) (l:=384) (j:=41803) (r:=384) (concat (i:=41419) (l:=192) (j:=41611) (r:=192) (concat (i:=41419) (l:=96) (j:=41515) (r:=96) (concat (i:=41419) (l:=48) (j:=41467) (r:=48) (concat (i:=41419) (l:=24) (j:=41443) (r:=24) (verify_part (i:=41419) (n:=24) check41419)
    (verify_part (i:=41443) (n:=24) check41443) (by decide))
    (concat (i:=41467) (l:=24) (j:=41491) (r:=24) (verify_part (i:=41467) (n:=24) check41467)
    (verify_part (i:=41491) (n:=24) check41491) (by decide)) (by decide))
    (concat (i:=41515) (l:=48) (j:=41563) (r:=48) (concat (i:=41515) (l:=24) (j:=41539) (r:=24) (verify_part (i:=41515) (n:=24) check41515)
    (verify_part (i:=41539) (n:=24) check41539) (by decide))
    (concat (i:=41563) (l:=24) (j:=41587) (r:=24) (verify_part (i:=41563) (n:=24) check41563)
    (verify_part (i:=41587) (n:=24) check41587) (by decide)) (by decide)) (by decide))
    (concat (i:=41611) (l:=96) (j:=41707) (r:=96) (concat (i:=41611) (l:=48) (j:=41659) (r:=48) (concat (i:=41611) (l:=24) (j:=41635) (r:=24) (verify_part (i:=41611) (n:=24) check41611)
    (verify_part (i:=41635) (n:=24) check41635) (by decide))
    (concat (i:=41659) (l:=24) (j:=41683) (r:=24) (verify_part (i:=41659) (n:=24) check41659)
    (verify_part (i:=41683) (n:=24) check41683) (by decide)) (by decide))
    (concat (i:=41707) (l:=48) (j:=41755) (r:=48) (concat (i:=41707) (l:=24) (j:=41731) (r:=24) (verify_part (i:=41707) (n:=24) check41707)
    (verify_part (i:=41731) (n:=24) check41731) (by decide))
    (concat (i:=41755) (l:=24) (j:=41779) (r:=24) (verify_part (i:=41755) (n:=24) check41755)
    (verify_part (i:=41779) (n:=24) check41779) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=41803) (l:=192) (j:=41995) (r:=192) (concat (i:=41803) (l:=96) (j:=41899) (r:=96) (concat (i:=41803) (l:=48) (j:=41851) (r:=48) (concat (i:=41803) (l:=24) (j:=41827) (r:=24) (verify_part (i:=41803) (n:=24) check41803)
    (verify_part (i:=41827) (n:=24) check41827) (by decide))
    (concat (i:=41851) (l:=24) (j:=41875) (r:=24) (verify_part (i:=41851) (n:=24) check41851)
    (verify_part (i:=41875) (n:=24) check41875) (by decide)) (by decide))
    (concat (i:=41899) (l:=48) (j:=41947) (r:=48) (concat (i:=41899) (l:=24) (j:=41923) (r:=24) (verify_part (i:=41899) (n:=24) check41899)
    (verify_part (i:=41923) (n:=24) check41923) (by decide))
    (concat (i:=41947) (l:=24) (j:=41971) (r:=24) (verify_part (i:=41947) (n:=24) check41947)
    (verify_part (i:=41971) (n:=24) check41971) (by decide)) (by decide)) (by decide))
    (concat (i:=41995) (l:=96) (j:=42091) (r:=96) (concat (i:=41995) (l:=48) (j:=42043) (r:=48) (concat (i:=41995) (l:=24) (j:=42019) (r:=24) (verify_part (i:=41995) (n:=24) check41995)
    (verify_part (i:=42019) (n:=24) check42019) (by decide))
    (concat (i:=42043) (l:=24) (j:=42067) (r:=24) (verify_part (i:=42043) (n:=24) check42043)
    (verify_part (i:=42067) (n:=24) check42067) (by decide)) (by decide))
    (concat (i:=42091) (l:=48) (j:=42139) (r:=48) (concat (i:=42091) (l:=24) (j:=42115) (r:=24) (verify_part (i:=42091) (n:=24) check42091)
    (verify_part (i:=42115) (n:=24) check42115) (by decide))
    (concat (i:=42139) (l:=24) (j:=42163) (r:=24) (verify_part (i:=42139) (n:=24) check42139)
    (verify_part (i:=42163) (n:=24) check42163) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg41419
