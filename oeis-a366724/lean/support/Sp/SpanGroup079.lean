import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51179 : part 51179 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51211 : part 51211 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51243 : part 51243 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51275 : part 51275 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51307 : part 51307 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51339 : part 51339 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51371 : part 51371 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51403 : part 51403 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51435 : part 51435 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51467 : part 51467 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51499 : part 51499 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51531 : part 51531 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51563 : part 51563 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51595 : part 51595 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51627 : part 51627 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51659 : part 51659 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51691 : part 51691 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51723 : part 51723 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51755 : part 51755 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51787 : part 51787 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51819 : part 51819 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51851 : part 51851 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51883 : part 51883 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51915 : part 51915 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51947 : part 51947 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check51979 : part 51979 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52011 : part 52011 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52043 : part 52043 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52075 : part 52075 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52107 : part 52107 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52139 : part 52139 32=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check52171 : part 52171 32=true := by decide +kernel

theorem seg51179 : Ready 51179 1024 :=
  (concat (i:=51179) (l:=512) (j:=51691) (r:=512) (concat (i:=51179) (l:=256) (j:=51435) (r:=256) (concat (i:=51179) (l:=128) (j:=51307) (r:=128) (concat (i:=51179) (l:=64) (j:=51243) (r:=64) (concat (i:=51179) (l:=32) (j:=51211) (r:=32) (verify_part (i:=51179) (n:=32) check51179)
    (verify_part (i:=51211) (n:=32) check51211) (by decide))
    (concat (i:=51243) (l:=32) (j:=51275) (r:=32) (verify_part (i:=51243) (n:=32) check51243)
    (verify_part (i:=51275) (n:=32) check51275) (by decide)) (by decide))
    (concat (i:=51307) (l:=64) (j:=51371) (r:=64) (concat (i:=51307) (l:=32) (j:=51339) (r:=32) (verify_part (i:=51307) (n:=32) check51307)
    (verify_part (i:=51339) (n:=32) check51339) (by decide))
    (concat (i:=51371) (l:=32) (j:=51403) (r:=32) (verify_part (i:=51371) (n:=32) check51371)
    (verify_part (i:=51403) (n:=32) check51403) (by decide)) (by decide)) (by decide))
    (concat (i:=51435) (l:=128) (j:=51563) (r:=128) (concat (i:=51435) (l:=64) (j:=51499) (r:=64) (concat (i:=51435) (l:=32) (j:=51467) (r:=32) (verify_part (i:=51435) (n:=32) check51435)
    (verify_part (i:=51467) (n:=32) check51467) (by decide))
    (concat (i:=51499) (l:=32) (j:=51531) (r:=32) (verify_part (i:=51499) (n:=32) check51499)
    (verify_part (i:=51531) (n:=32) check51531) (by decide)) (by decide))
    (concat (i:=51563) (l:=64) (j:=51627) (r:=64) (concat (i:=51563) (l:=32) (j:=51595) (r:=32) (verify_part (i:=51563) (n:=32) check51563)
    (verify_part (i:=51595) (n:=32) check51595) (by decide))
    (concat (i:=51627) (l:=32) (j:=51659) (r:=32) (verify_part (i:=51627) (n:=32) check51627)
    (verify_part (i:=51659) (n:=32) check51659) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=51691) (l:=256) (j:=51947) (r:=256) (concat (i:=51691) (l:=128) (j:=51819) (r:=128) (concat (i:=51691) (l:=64) (j:=51755) (r:=64) (concat (i:=51691) (l:=32) (j:=51723) (r:=32) (verify_part (i:=51691) (n:=32) check51691)
    (verify_part (i:=51723) (n:=32) check51723) (by decide))
    (concat (i:=51755) (l:=32) (j:=51787) (r:=32) (verify_part (i:=51755) (n:=32) check51755)
    (verify_part (i:=51787) (n:=32) check51787) (by decide)) (by decide))
    (concat (i:=51819) (l:=64) (j:=51883) (r:=64) (concat (i:=51819) (l:=32) (j:=51851) (r:=32) (verify_part (i:=51819) (n:=32) check51819)
    (verify_part (i:=51851) (n:=32) check51851) (by decide))
    (concat (i:=51883) (l:=32) (j:=51915) (r:=32) (verify_part (i:=51883) (n:=32) check51883)
    (verify_part (i:=51915) (n:=32) check51915) (by decide)) (by decide)) (by decide))
    (concat (i:=51947) (l:=128) (j:=52075) (r:=128) (concat (i:=51947) (l:=64) (j:=52011) (r:=64) (concat (i:=51947) (l:=32) (j:=51979) (r:=32) (verify_part (i:=51947) (n:=32) check51947)
    (verify_part (i:=51979) (n:=32) check51979) (by decide))
    (concat (i:=52011) (l:=32) (j:=52043) (r:=32) (verify_part (i:=52011) (n:=32) check52011)
    (verify_part (i:=52043) (n:=32) check52043) (by decide)) (by decide))
    (concat (i:=52075) (l:=64) (j:=52139) (r:=64) (concat (i:=52075) (l:=32) (j:=52107) (r:=32) (verify_part (i:=52075) (n:=32) check52075)
    (verify_part (i:=52107) (n:=32) check52107) (by decide))
    (concat (i:=52139) (l:=32) (j:=52171) (r:=32) (verify_part (i:=52139) (n:=32) check52139)
    (verify_part (i:=52171) (n:=32) check52171) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg51179
