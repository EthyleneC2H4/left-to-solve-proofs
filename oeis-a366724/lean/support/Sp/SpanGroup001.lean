import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check445 : part 445 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check461 : part 461 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check477 : part 477 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check493 : part 493 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check509 : part 509 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check525 : part 525 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check541 : part 541 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check557 : part 557 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check573 : part 573 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check589 : part 589 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check605 : part 605 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check621 : part 621 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check637 : part 637 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check653 : part 653 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check669 : part 669 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check685 : part 685 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check701 : part 701 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check717 : part 717 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check733 : part 733 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check749 : part 749 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check765 : part 765 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check781 : part 781 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check797 : part 797 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check813 : part 813 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check829 : part 829 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check845 : part 845 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check861 : part 861 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check877 : part 877 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check893 : part 893 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check909 : part 909 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check925 : part 925 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check941 : part 941 16=true := by decide +kernel

theorem seg445 : Ready 445 512 :=
  (concat (i:=445) (l:=256) (j:=701) (r:=256) (concat (i:=445) (l:=128) (j:=573) (r:=128) (concat (i:=445) (l:=64) (j:=509) (r:=64) (concat (i:=445) (l:=32) (j:=477) (r:=32) (concat (i:=445) (l:=16) (j:=461) (r:=16) (verify_part (i:=445) (n:=16) check445)
    (verify_part (i:=461) (n:=16) check461) (by decide))
    (concat (i:=477) (l:=16) (j:=493) (r:=16) (verify_part (i:=477) (n:=16) check477)
    (verify_part (i:=493) (n:=16) check493) (by decide)) (by decide))
    (concat (i:=509) (l:=32) (j:=541) (r:=32) (concat (i:=509) (l:=16) (j:=525) (r:=16) (verify_part (i:=509) (n:=16) check509)
    (verify_part (i:=525) (n:=16) check525) (by decide))
    (concat (i:=541) (l:=16) (j:=557) (r:=16) (verify_part (i:=541) (n:=16) check541)
    (verify_part (i:=557) (n:=16) check557) (by decide)) (by decide)) (by decide))
    (concat (i:=573) (l:=64) (j:=637) (r:=64) (concat (i:=573) (l:=32) (j:=605) (r:=32) (concat (i:=573) (l:=16) (j:=589) (r:=16) (verify_part (i:=573) (n:=16) check573)
    (verify_part (i:=589) (n:=16) check589) (by decide))
    (concat (i:=605) (l:=16) (j:=621) (r:=16) (verify_part (i:=605) (n:=16) check605)
    (verify_part (i:=621) (n:=16) check621) (by decide)) (by decide))
    (concat (i:=637) (l:=32) (j:=669) (r:=32) (concat (i:=637) (l:=16) (j:=653) (r:=16) (verify_part (i:=637) (n:=16) check637)
    (verify_part (i:=653) (n:=16) check653) (by decide))
    (concat (i:=669) (l:=16) (j:=685) (r:=16) (verify_part (i:=669) (n:=16) check669)
    (verify_part (i:=685) (n:=16) check685) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=701) (l:=128) (j:=829) (r:=128) (concat (i:=701) (l:=64) (j:=765) (r:=64) (concat (i:=701) (l:=32) (j:=733) (r:=32) (concat (i:=701) (l:=16) (j:=717) (r:=16) (verify_part (i:=701) (n:=16) check701)
    (verify_part (i:=717) (n:=16) check717) (by decide))
    (concat (i:=733) (l:=16) (j:=749) (r:=16) (verify_part (i:=733) (n:=16) check733)
    (verify_part (i:=749) (n:=16) check749) (by decide)) (by decide))
    (concat (i:=765) (l:=32) (j:=797) (r:=32) (concat (i:=765) (l:=16) (j:=781) (r:=16) (verify_part (i:=765) (n:=16) check765)
    (verify_part (i:=781) (n:=16) check781) (by decide))
    (concat (i:=797) (l:=16) (j:=813) (r:=16) (verify_part (i:=797) (n:=16) check797)
    (verify_part (i:=813) (n:=16) check813) (by decide)) (by decide)) (by decide))
    (concat (i:=829) (l:=64) (j:=893) (r:=64) (concat (i:=829) (l:=32) (j:=861) (r:=32) (concat (i:=829) (l:=16) (j:=845) (r:=16) (verify_part (i:=829) (n:=16) check829)
    (verify_part (i:=845) (n:=16) check845) (by decide))
    (concat (i:=861) (l:=16) (j:=877) (r:=16) (verify_part (i:=861) (n:=16) check861)
    (verify_part (i:=877) (n:=16) check877) (by decide)) (by decide))
    (concat (i:=893) (l:=32) (j:=925) (r:=32) (concat (i:=893) (l:=16) (j:=909) (r:=16) (verify_part (i:=893) (n:=16) check893)
    (verify_part (i:=909) (n:=16) check909) (by decide))
    (concat (i:=925) (l:=16) (j:=941) (r:=16) (verify_part (i:=925) (n:=16) check925)
    (verify_part (i:=941) (n:=16) check941) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg445
