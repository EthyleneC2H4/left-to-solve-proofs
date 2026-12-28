import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got405826 : cover rest 412333 405826 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got406058 : cover rest 412333 406058 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got406290 : cover rest 412333 406290 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got406522 : cover rest 412333 406522 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got406754 : cover rest 412333 406754 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got406986 : cover rest 412333 406986 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got407218 : cover rest 412333 407218 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got407450 : cover rest 412333 407450 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got407682 : cover rest 412333 407682 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got407914 : cover rest 412333 407914 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got408146 : cover rest 412333 408146 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got408378 : cover rest 412333 408378 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got408610 : cover rest 412333 408610 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got408842 : cover rest 412333 408842 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got409074 : cover rest 412333 409074 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got409306 : cover rest 412333 409306 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got409538 : cover rest 412333 409538 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got409770 : cover rest 412333 409770 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got410002 : cover rest 412333 410002 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got410234 : cover rest 412333 410234 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got410466 : cover rest 412333 410466 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got410698 : cover rest 412333 410698 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got410930 : cover rest 412333 410930 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got411162 : cover rest 412333 411162 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got411394 : cover rest 412333 411394 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got411626 : cover rest 412333 411626 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got411858 : cover rest 412333 411858 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got412090 : cover rest 412333 412090 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got412322 : cover rest 412333 412322 12=true := by decide +kernel

theorem chunk405826 : Safe 405826 6508 :=
  (union (l:=405826) (n:=3248) (j:=409074) (t:=3260) (union (l:=405826) (n:=1624) (j:=407450) (t:=1624) (union (l:=405826) (n:=696) (j:=406522) (t:=928) (union (l:=405826) (n:=232) (j:=406058) (t:=464) (window (cap:=412333) (l:=405826) (n:=232) clean got405826)
    (union (l:=406058) (n:=232) (j:=406290) (t:=232) (window (cap:=412333) (l:=406058) (n:=232) clean got406058)
    (window (cap:=412333) (l:=406290) (n:=232) clean got406290) (by decide)) (by decide))
    (union (l:=406522) (n:=464) (j:=406986) (t:=464) (union (l:=406522) (n:=232) (j:=406754) (t:=232) (window (cap:=412333) (l:=406522) (n:=232) clean got406522)
    (window (cap:=412333) (l:=406754) (n:=232) clean got406754) (by decide))
    (union (l:=406986) (n:=232) (j:=407218) (t:=232) (window (cap:=412333) (l:=406986) (n:=232) clean got406986)
    (window (cap:=412333) (l:=407218) (n:=232) clean got407218) (by decide)) (by decide)) (by decide))
    (union (l:=407450) (n:=696) (j:=408146) (t:=928) (union (l:=407450) (n:=232) (j:=407682) (t:=464) (window (cap:=412333) (l:=407450) (n:=232) clean got407450)
    (union (l:=407682) (n:=232) (j:=407914) (t:=232) (window (cap:=412333) (l:=407682) (n:=232) clean got407682)
    (window (cap:=412333) (l:=407914) (n:=232) clean got407914) (by decide)) (by decide))
    (union (l:=408146) (n:=464) (j:=408610) (t:=464) (union (l:=408146) (n:=232) (j:=408378) (t:=232) (window (cap:=412333) (l:=408146) (n:=232) clean got408146)
    (window (cap:=412333) (l:=408378) (n:=232) clean got408378) (by decide))
    (union (l:=408610) (n:=232) (j:=408842) (t:=232) (window (cap:=412333) (l:=408610) (n:=232) clean got408610)
    (window (cap:=412333) (l:=408842) (n:=232) clean got408842) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=409074) (n:=1624) (j:=410698) (t:=1636) (union (l:=409074) (n:=696) (j:=409770) (t:=928) (union (l:=409074) (n:=232) (j:=409306) (t:=464) (window (cap:=412333) (l:=409074) (n:=232) clean got409074)
    (union (l:=409306) (n:=232) (j:=409538) (t:=232) (window (cap:=412333) (l:=409306) (n:=232) clean got409306)
    (window (cap:=412333) (l:=409538) (n:=232) clean got409538) (by decide)) (by decide))
    (union (l:=409770) (n:=464) (j:=410234) (t:=464) (union (l:=409770) (n:=232) (j:=410002) (t:=232) (window (cap:=412333) (l:=409770) (n:=232) clean got409770)
    (window (cap:=412333) (l:=410002) (n:=232) clean got410002) (by decide))
    (union (l:=410234) (n:=232) (j:=410466) (t:=232) (window (cap:=412333) (l:=410234) (n:=232) clean got410234)
    (window (cap:=412333) (l:=410466) (n:=232) clean got410466) (by decide)) (by decide)) (by decide))
    (union (l:=410698) (n:=928) (j:=411626) (t:=708) (union (l:=410698) (n:=464) (j:=411162) (t:=464) (union (l:=410698) (n:=232) (j:=410930) (t:=232) (window (cap:=412333) (l:=410698) (n:=232) clean got410698)
    (window (cap:=412333) (l:=410930) (n:=232) clean got410930) (by decide))
    (union (l:=411162) (n:=232) (j:=411394) (t:=232) (window (cap:=412333) (l:=411162) (n:=232) clean got411162)
    (window (cap:=412333) (l:=411394) (n:=232) clean got411394) (by decide)) (by decide))
    (union (l:=411626) (n:=464) (j:=412090) (t:=244) (union (l:=411626) (n:=232) (j:=411858) (t:=232) (window (cap:=412333) (l:=411626) (n:=232) clean got411626)
    (window (cap:=412333) (l:=411858) (n:=232) clean got411858) (by decide))
    (union (l:=412090) (n:=232) (j:=412322) (t:=12) (window (cap:=412333) (l:=412090) (n:=232) clean got412090)
    (window (cap:=412333) (l:=412322) (n:=12) clean got412322) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk405826
