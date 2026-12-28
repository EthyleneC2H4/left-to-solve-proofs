import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got493274 : cover rest 499473 493274 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got493466 : cover rest 499473 493466 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got493658 : cover rest 499473 493658 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got493850 : cover rest 499473 493850 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got494042 : cover rest 499473 494042 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got494234 : cover rest 499473 494234 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got494426 : cover rest 499473 494426 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got494618 : cover rest 499473 494618 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got494810 : cover rest 499473 494810 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got495002 : cover rest 499473 495002 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got495194 : cover rest 499473 495194 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got495386 : cover rest 499473 495386 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got495578 : cover rest 499473 495578 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got495770 : cover rest 499473 495770 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got495962 : cover rest 499473 495962 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got496154 : cover rest 499473 496154 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got496346 : cover rest 499473 496346 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got496538 : cover rest 499473 496538 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got496730 : cover rest 499473 496730 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got496922 : cover rest 499473 496922 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got497114 : cover rest 499473 497114 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got497306 : cover rest 499473 497306 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got497498 : cover rest 499473 497498 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got497690 : cover rest 499473 497690 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got497882 : cover rest 499473 497882 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got498074 : cover rest 499473 498074 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got498266 : cover rest 499473 498266 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got498458 : cover rest 499473 498458 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got498650 : cover rest 499473 498650 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got498842 : cover rest 499473 498842 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got499034 : cover rest 499473 499034 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got499226 : cover rest 499473 499226 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got499418 : cover rest 499473 499418 56=true := by decide +kernel

theorem chunk493274 : Safe 493274 6200 :=
  (union (l:=493274) (n:=3072) (j:=496346) (t:=3128) (union (l:=493274) (n:=1536) (j:=494810) (t:=1536) (union (l:=493274) (n:=768) (j:=494042) (t:=768) (union (l:=493274) (n:=384) (j:=493658) (t:=384) (union (l:=493274) (n:=192) (j:=493466) (t:=192) (window (cap:=499473) (l:=493274) (n:=192) clean got493274)
    (window (cap:=499473) (l:=493466) (n:=192) clean got493466) (by decide))
    (union (l:=493658) (n:=192) (j:=493850) (t:=192) (window (cap:=499473) (l:=493658) (n:=192) clean got493658)
    (window (cap:=499473) (l:=493850) (n:=192) clean got493850) (by decide)) (by decide))
    (union (l:=494042) (n:=384) (j:=494426) (t:=384) (union (l:=494042) (n:=192) (j:=494234) (t:=192) (window (cap:=499473) (l:=494042) (n:=192) clean got494042)
    (window (cap:=499473) (l:=494234) (n:=192) clean got494234) (by decide))
    (union (l:=494426) (n:=192) (j:=494618) (t:=192) (window (cap:=499473) (l:=494426) (n:=192) clean got494426)
    (window (cap:=499473) (l:=494618) (n:=192) clean got494618) (by decide)) (by decide)) (by decide))
    (union (l:=494810) (n:=768) (j:=495578) (t:=768) (union (l:=494810) (n:=384) (j:=495194) (t:=384) (union (l:=494810) (n:=192) (j:=495002) (t:=192) (window (cap:=499473) (l:=494810) (n:=192) clean got494810)
    (window (cap:=499473) (l:=495002) (n:=192) clean got495002) (by decide))
    (union (l:=495194) (n:=192) (j:=495386) (t:=192) (window (cap:=499473) (l:=495194) (n:=192) clean got495194)
    (window (cap:=499473) (l:=495386) (n:=192) clean got495386) (by decide)) (by decide))
    (union (l:=495578) (n:=384) (j:=495962) (t:=384) (union (l:=495578) (n:=192) (j:=495770) (t:=192) (window (cap:=499473) (l:=495578) (n:=192) clean got495578)
    (window (cap:=499473) (l:=495770) (n:=192) clean got495770) (by decide))
    (union (l:=495962) (n:=192) (j:=496154) (t:=192) (window (cap:=499473) (l:=495962) (n:=192) clean got495962)
    (window (cap:=499473) (l:=496154) (n:=192) clean got496154) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=496346) (n:=1536) (j:=497882) (t:=1592) (union (l:=496346) (n:=768) (j:=497114) (t:=768) (union (l:=496346) (n:=384) (j:=496730) (t:=384) (union (l:=496346) (n:=192) (j:=496538) (t:=192) (window (cap:=499473) (l:=496346) (n:=192) clean got496346)
    (window (cap:=499473) (l:=496538) (n:=192) clean got496538) (by decide))
    (union (l:=496730) (n:=192) (j:=496922) (t:=192) (window (cap:=499473) (l:=496730) (n:=192) clean got496730)
    (window (cap:=499473) (l:=496922) (n:=192) clean got496922) (by decide)) (by decide))
    (union (l:=497114) (n:=384) (j:=497498) (t:=384) (union (l:=497114) (n:=192) (j:=497306) (t:=192) (window (cap:=499473) (l:=497114) (n:=192) clean got497114)
    (window (cap:=499473) (l:=497306) (n:=192) clean got497306) (by decide))
    (union (l:=497498) (n:=192) (j:=497690) (t:=192) (window (cap:=499473) (l:=497498) (n:=192) clean got497498)
    (window (cap:=499473) (l:=497690) (n:=192) clean got497690) (by decide)) (by decide)) (by decide))
    (union (l:=497882) (n:=768) (j:=498650) (t:=824) (union (l:=497882) (n:=384) (j:=498266) (t:=384) (union (l:=497882) (n:=192) (j:=498074) (t:=192) (window (cap:=499473) (l:=497882) (n:=192) clean got497882)
    (window (cap:=499473) (l:=498074) (n:=192) clean got498074) (by decide))
    (union (l:=498266) (n:=192) (j:=498458) (t:=192) (window (cap:=499473) (l:=498266) (n:=192) clean got498266)
    (window (cap:=499473) (l:=498458) (n:=192) clean got498458) (by decide)) (by decide))
    (union (l:=498650) (n:=384) (j:=499034) (t:=440) (union (l:=498650) (n:=192) (j:=498842) (t:=192) (window (cap:=499473) (l:=498650) (n:=192) clean got498650)
    (window (cap:=499473) (l:=498842) (n:=192) clean got498842) (by decide))
    (union (l:=499034) (n:=192) (j:=499226) (t:=248) (window (cap:=499473) (l:=499034) (n:=192) clean got499034)
    (union (l:=499226) (n:=192) (j:=499418) (t:=56) (window (cap:=499473) (l:=499226) (n:=192) clean got499226)
    (window (cap:=499473) (l:=499418) (n:=56) clean got499418) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk493274
