import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42187 : part 42187 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42211 : part 42211 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42235 : part 42235 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42259 : part 42259 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42283 : part 42283 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42307 : part 42307 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42331 : part 42331 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42355 : part 42355 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42379 : part 42379 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42403 : part 42403 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42427 : part 42427 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42451 : part 42451 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42475 : part 42475 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42499 : part 42499 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42523 : part 42523 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42547 : part 42547 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42571 : part 42571 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42595 : part 42595 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42619 : part 42619 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42643 : part 42643 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42667 : part 42667 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42691 : part 42691 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42715 : part 42715 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42739 : part 42739 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42763 : part 42763 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42787 : part 42787 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42811 : part 42811 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42835 : part 42835 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42859 : part 42859 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42883 : part 42883 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42907 : part 42907 24=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check42931 : part 42931 24=true := by decide +kernel

theorem seg42187 : Ready 42187 768 :=
  (concat (i:=42187) (l:=384) (j:=42571) (r:=384) (concat (i:=42187) (l:=192) (j:=42379) (r:=192) (concat (i:=42187) (l:=96) (j:=42283) (r:=96) (concat (i:=42187) (l:=48) (j:=42235) (r:=48) (concat (i:=42187) (l:=24) (j:=42211) (r:=24) (verify_part (i:=42187) (n:=24) check42187)
    (verify_part (i:=42211) (n:=24) check42211) (by decide))
    (concat (i:=42235) (l:=24) (j:=42259) (r:=24) (verify_part (i:=42235) (n:=24) check42235)
    (verify_part (i:=42259) (n:=24) check42259) (by decide)) (by decide))
    (concat (i:=42283) (l:=48) (j:=42331) (r:=48) (concat (i:=42283) (l:=24) (j:=42307) (r:=24) (verify_part (i:=42283) (n:=24) check42283)
    (verify_part (i:=42307) (n:=24) check42307) (by decide))
    (concat (i:=42331) (l:=24) (j:=42355) (r:=24) (verify_part (i:=42331) (n:=24) check42331)
    (verify_part (i:=42355) (n:=24) check42355) (by decide)) (by decide)) (by decide))
    (concat (i:=42379) (l:=96) (j:=42475) (r:=96) (concat (i:=42379) (l:=48) (j:=42427) (r:=48) (concat (i:=42379) (l:=24) (j:=42403) (r:=24) (verify_part (i:=42379) (n:=24) check42379)
    (verify_part (i:=42403) (n:=24) check42403) (by decide))
    (concat (i:=42427) (l:=24) (j:=42451) (r:=24) (verify_part (i:=42427) (n:=24) check42427)
    (verify_part (i:=42451) (n:=24) check42451) (by decide)) (by decide))
    (concat (i:=42475) (l:=48) (j:=42523) (r:=48) (concat (i:=42475) (l:=24) (j:=42499) (r:=24) (verify_part (i:=42475) (n:=24) check42475)
    (verify_part (i:=42499) (n:=24) check42499) (by decide))
    (concat (i:=42523) (l:=24) (j:=42547) (r:=24) (verify_part (i:=42523) (n:=24) check42523)
    (verify_part (i:=42547) (n:=24) check42547) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=42571) (l:=192) (j:=42763) (r:=192) (concat (i:=42571) (l:=96) (j:=42667) (r:=96) (concat (i:=42571) (l:=48) (j:=42619) (r:=48) (concat (i:=42571) (l:=24) (j:=42595) (r:=24) (verify_part (i:=42571) (n:=24) check42571)
    (verify_part (i:=42595) (n:=24) check42595) (by decide))
    (concat (i:=42619) (l:=24) (j:=42643) (r:=24) (verify_part (i:=42619) (n:=24) check42619)
    (verify_part (i:=42643) (n:=24) check42643) (by decide)) (by decide))
    (concat (i:=42667) (l:=48) (j:=42715) (r:=48) (concat (i:=42667) (l:=24) (j:=42691) (r:=24) (verify_part (i:=42667) (n:=24) check42667)
    (verify_part (i:=42691) (n:=24) check42691) (by decide))
    (concat (i:=42715) (l:=24) (j:=42739) (r:=24) (verify_part (i:=42715) (n:=24) check42715)
    (verify_part (i:=42739) (n:=24) check42739) (by decide)) (by decide)) (by decide))
    (concat (i:=42763) (l:=96) (j:=42859) (r:=96) (concat (i:=42763) (l:=48) (j:=42811) (r:=48) (concat (i:=42763) (l:=24) (j:=42787) (r:=24) (verify_part (i:=42763) (n:=24) check42763)
    (verify_part (i:=42787) (n:=24) check42787) (by decide))
    (concat (i:=42811) (l:=24) (j:=42835) (r:=24) (verify_part (i:=42811) (n:=24) check42811)
    (verify_part (i:=42835) (n:=24) check42835) (by decide)) (by decide))
    (concat (i:=42859) (l:=48) (j:=42907) (r:=48) (concat (i:=42859) (l:=24) (j:=42883) (r:=24) (verify_part (i:=42859) (n:=24) check42859)
    (verify_part (i:=42883) (n:=24) check42883) (by decide))
    (concat (i:=42907) (l:=24) (j:=42931) (r:=24) (verify_part (i:=42907) (n:=24) check42907)
    (verify_part (i:=42931) (n:=24) check42931) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg42187
