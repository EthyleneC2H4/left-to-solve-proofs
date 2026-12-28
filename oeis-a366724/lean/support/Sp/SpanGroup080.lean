import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52203 : part 52203 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52235 : part 52235 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52267 : part 52267 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52299 : part 52299 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52331 : part 52331 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52363 : part 52363 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52395 : part 52395 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52427 : part 52427 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52459 : part 52459 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52491 : part 52491 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52523 : part 52523 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52555 : part 52555 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52587 : part 52587 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52619 : part 52619 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52651 : part 52651 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52683 : part 52683 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52715 : part 52715 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52747 : part 52747 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52779 : part 52779 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52811 : part 52811 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52843 : part 52843 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52875 : part 52875 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52907 : part 52907 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52939 : part 52939 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52971 : part 52971 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check53003 : part 53003 44=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check53047 : part 53047 44=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check53091 : part 53091 44=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check53135 : part 53135 44=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check53179 : part 53179 44=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check53223 : part 53223 44=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check53267 : part 53267 44=true := by decide +kernel

theorem seg52203 : Ready 52203 1108 :=
  (concat (i:=52203) (l:=512) (j:=52715) (r:=596) (concat (i:=52203) (l:=256) (j:=52459) (r:=256) (concat (i:=52203) (l:=128) (j:=52331) (r:=128) (concat (i:=52203) (l:=64) (j:=52267) (r:=64) (concat (i:=52203) (l:=32) (j:=52235) (r:=32) (verify_part (i:=52203) (n:=32) check52203)
    (verify_part (i:=52235) (n:=32) check52235) (by decide))
    (concat (i:=52267) (l:=32) (j:=52299) (r:=32) (verify_part (i:=52267) (n:=32) check52267)
    (verify_part (i:=52299) (n:=32) check52299) (by decide)) (by decide))
    (concat (i:=52331) (l:=64) (j:=52395) (r:=64) (concat (i:=52331) (l:=32) (j:=52363) (r:=32) (verify_part (i:=52331) (n:=32) check52331)
    (verify_part (i:=52363) (n:=32) check52363) (by decide))
    (concat (i:=52395) (l:=32) (j:=52427) (r:=32) (verify_part (i:=52395) (n:=32) check52395)
    (verify_part (i:=52427) (n:=32) check52427) (by decide)) (by decide)) (by decide))
    (concat (i:=52459) (l:=128) (j:=52587) (r:=128) (concat (i:=52459) (l:=64) (j:=52523) (r:=64) (concat (i:=52459) (l:=32) (j:=52491) (r:=32) (verify_part (i:=52459) (n:=32) check52459)
    (verify_part (i:=52491) (n:=32) check52491) (by decide))
    (concat (i:=52523) (l:=32) (j:=52555) (r:=32) (verify_part (i:=52523) (n:=32) check52523)
    (verify_part (i:=52555) (n:=32) check52555) (by decide)) (by decide))
    (concat (i:=52587) (l:=64) (j:=52651) (r:=64) (concat (i:=52587) (l:=32) (j:=52619) (r:=32) (verify_part (i:=52587) (n:=32) check52587)
    (verify_part (i:=52619) (n:=32) check52619) (by decide))
    (concat (i:=52651) (l:=32) (j:=52683) (r:=32) (verify_part (i:=52651) (n:=32) check52651)
    (verify_part (i:=52683) (n:=32) check52683) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=52715) (l:=256) (j:=52971) (r:=340) (concat (i:=52715) (l:=128) (j:=52843) (r:=128) (concat (i:=52715) (l:=64) (j:=52779) (r:=64) (concat (i:=52715) (l:=32) (j:=52747) (r:=32) (verify_part (i:=52715) (n:=32) check52715)
    (verify_part (i:=52747) (n:=32) check52747) (by decide))
    (concat (i:=52779) (l:=32) (j:=52811) (r:=32) (verify_part (i:=52779) (n:=32) check52779)
    (verify_part (i:=52811) (n:=32) check52811) (by decide)) (by decide))
    (concat (i:=52843) (l:=64) (j:=52907) (r:=64) (concat (i:=52843) (l:=32) (j:=52875) (r:=32) (verify_part (i:=52843) (n:=32) check52843)
    (verify_part (i:=52875) (n:=32) check52875) (by decide))
    (concat (i:=52907) (l:=32) (j:=52939) (r:=32) (verify_part (i:=52907) (n:=32) check52907)
    (verify_part (i:=52939) (n:=32) check52939) (by decide)) (by decide)) (by decide))
    (concat (i:=52971) (l:=164) (j:=53135) (r:=176) (concat (i:=52971) (l:=76) (j:=53047) (r:=88) (concat (i:=52971) (l:=32) (j:=53003) (r:=44) (verify_part (i:=52971) (n:=32) check52971)
    (verify_part (i:=53003) (n:=44) check53003) (by decide))
    (concat (i:=53047) (l:=44) (j:=53091) (r:=44) (verify_part (i:=53047) (n:=44) check53047)
    (verify_part (i:=53091) (n:=44) check53091) (by decide)) (by decide))
    (concat (i:=53135) (l:=88) (j:=53223) (r:=88) (concat (i:=53135) (l:=44) (j:=53179) (r:=44) (verify_part (i:=53135) (n:=44) check53135)
    (verify_part (i:=53179) (n:=44) check53179) (by decide))
    (concat (i:=53223) (l:=44) (j:=53267) (r:=44) (verify_part (i:=53223) (n:=44) check53223)
    (verify_part (i:=53267) (n:=44) check53267) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg52203
