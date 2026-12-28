import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got805490 : cover rest 194510 805490 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got805983 : cover rest 194510 805983 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got806476 : cover rest 194510 806476 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got806969 : cover rest 194510 806969 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got807462 : cover rest 194510 807462 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got807955 : cover rest 194510 807955 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got808448 : cover rest 194510 808448 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got808941 : cover rest 194510 808941 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got809434 : cover rest 194510 809434 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got809927 : cover rest 194510 809927 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got810420 : cover rest 194510 810420 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got810913 : cover rest 194510 810913 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got811406 : cover rest 194510 811406 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got811899 : cover rest 194510 811899 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got812392 : cover rest 194510 812392 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got812885 : cover rest 194510 812885 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got813378 : cover rest 194510 813378 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got813871 : cover rest 194510 813871 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got814364 : cover rest 194510 814364 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got814857 : cover rest 194510 814857 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got815350 : cover rest 194510 815350 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got815843 : cover rest 194510 815843 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got816336 : cover rest 194510 816336 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got816829 : cover rest 194510 816829 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got817322 : cover rest 194510 817322 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got817815 : cover rest 194510 817815 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got818308 : cover rest 194510 818308 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got818801 : cover rest 194510 818801 493=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got819294 : cover rest 194510 819294 77=true := by decide +kernel

theorem chunk805490 : Safe 805490 13881 :=
  (union (l:=805490) (n:=6902) (j:=812392) (t:=6979) (union (l:=805490) (n:=3451) (j:=808941) (t:=3451) (union (l:=805490) (n:=1479) (j:=806969) (t:=1972) (union (l:=805490) (n:=493) (j:=805983) (t:=986) (window (cap:=194510) (l:=805490) (n:=493) clean got805490)
    (union (l:=805983) (n:=493) (j:=806476) (t:=493) (window (cap:=194510) (l:=805983) (n:=493) clean got805983)
    (window (cap:=194510) (l:=806476) (n:=493) clean got806476) (by decide)) (by decide))
    (union (l:=806969) (n:=986) (j:=807955) (t:=986) (union (l:=806969) (n:=493) (j:=807462) (t:=493) (window (cap:=194510) (l:=806969) (n:=493) clean got806969)
    (window (cap:=194510) (l:=807462) (n:=493) clean got807462) (by decide))
    (union (l:=807955) (n:=493) (j:=808448) (t:=493) (window (cap:=194510) (l:=807955) (n:=493) clean got807955)
    (window (cap:=194510) (l:=808448) (n:=493) clean got808448) (by decide)) (by decide)) (by decide))
    (union (l:=808941) (n:=1479) (j:=810420) (t:=1972) (union (l:=808941) (n:=493) (j:=809434) (t:=986) (window (cap:=194510) (l:=808941) (n:=493) clean got808941)
    (union (l:=809434) (n:=493) (j:=809927) (t:=493) (window (cap:=194510) (l:=809434) (n:=493) clean got809434)
    (window (cap:=194510) (l:=809927) (n:=493) clean got809927) (by decide)) (by decide))
    (union (l:=810420) (n:=986) (j:=811406) (t:=986) (union (l:=810420) (n:=493) (j:=810913) (t:=493) (window (cap:=194510) (l:=810420) (n:=493) clean got810420)
    (window (cap:=194510) (l:=810913) (n:=493) clean got810913) (by decide))
    (union (l:=811406) (n:=493) (j:=811899) (t:=493) (window (cap:=194510) (l:=811406) (n:=493) clean got811406)
    (window (cap:=194510) (l:=811899) (n:=493) clean got811899) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=812392) (n:=3451) (j:=815843) (t:=3528) (union (l:=812392) (n:=1479) (j:=813871) (t:=1972) (union (l:=812392) (n:=493) (j:=812885) (t:=986) (window (cap:=194510) (l:=812392) (n:=493) clean got812392)
    (union (l:=812885) (n:=493) (j:=813378) (t:=493) (window (cap:=194510) (l:=812885) (n:=493) clean got812885)
    (window (cap:=194510) (l:=813378) (n:=493) clean got813378) (by decide)) (by decide))
    (union (l:=813871) (n:=986) (j:=814857) (t:=986) (union (l:=813871) (n:=493) (j:=814364) (t:=493) (window (cap:=194510) (l:=813871) (n:=493) clean got813871)
    (window (cap:=194510) (l:=814364) (n:=493) clean got814364) (by decide))
    (union (l:=814857) (n:=493) (j:=815350) (t:=493) (window (cap:=194510) (l:=814857) (n:=493) clean got814857)
    (window (cap:=194510) (l:=815350) (n:=493) clean got815350) (by decide)) (by decide)) (by decide))
    (union (l:=815843) (n:=1972) (j:=817815) (t:=1556) (union (l:=815843) (n:=986) (j:=816829) (t:=986) (union (l:=815843) (n:=493) (j:=816336) (t:=493) (window (cap:=194510) (l:=815843) (n:=493) clean got815843)
    (window (cap:=194510) (l:=816336) (n:=493) clean got816336) (by decide))
    (union (l:=816829) (n:=493) (j:=817322) (t:=493) (window (cap:=194510) (l:=816829) (n:=493) clean got816829)
    (window (cap:=194510) (l:=817322) (n:=493) clean got817322) (by decide)) (by decide))
    (union (l:=817815) (n:=986) (j:=818801) (t:=570) (union (l:=817815) (n:=493) (j:=818308) (t:=493) (window (cap:=194510) (l:=817815) (n:=493) clean got817815)
    (window (cap:=194510) (l:=818308) (n:=493) clean got818308) (by decide))
    (union (l:=818801) (n:=493) (j:=819294) (t:=77) (window (cap:=194510) (l:=818801) (n:=493) clean got818801)
    (window (cap:=194510) (l:=819294) (n:=77) clean got819294) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk805490
