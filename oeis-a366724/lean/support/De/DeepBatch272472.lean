import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got272472 : cover rest 282063 272472 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got272812 : cover rest 282063 272812 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got273152 : cover rest 282063 273152 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got273492 : cover rest 282063 273492 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got273832 : cover rest 282063 273832 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got274172 : cover rest 282063 274172 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got274512 : cover rest 282063 274512 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got274852 : cover rest 282063 274852 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got275192 : cover rest 282063 275192 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got275532 : cover rest 282063 275532 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got275872 : cover rest 282063 275872 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got276212 : cover rest 282063 276212 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got276552 : cover rest 282063 276552 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got276892 : cover rest 282063 276892 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got277232 : cover rest 282063 277232 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got277572 : cover rest 282063 277572 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got277912 : cover rest 282063 277912 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got278252 : cover rest 282063 278252 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got278592 : cover rest 282063 278592 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got278932 : cover rest 282063 278932 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got279272 : cover rest 282063 279272 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got279612 : cover rest 282063 279612 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got279952 : cover rest 282063 279952 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got280292 : cover rest 282063 280292 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got280632 : cover rest 282063 280632 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got280972 : cover rest 282063 280972 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got281312 : cover rest 282063 281312 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got281652 : cover rest 282063 281652 340=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got281992 : cover rest 282063 281992 72=true := by decide +kernel

theorem chunk272472 : Safe 272472 9592 :=
  (union (l:=272472) (n:=4760) (j:=277232) (t:=4832) (union (l:=272472) (n:=2380) (j:=274852) (t:=2380) (union (l:=272472) (n:=1020) (j:=273492) (t:=1360) (union (l:=272472) (n:=340) (j:=272812) (t:=680) (window (cap:=282063) (l:=272472) (n:=340) clean got272472)
    (union (l:=272812) (n:=340) (j:=273152) (t:=340) (window (cap:=282063) (l:=272812) (n:=340) clean got272812)
    (window (cap:=282063) (l:=273152) (n:=340) clean got273152) (by decide)) (by decide))
    (union (l:=273492) (n:=680) (j:=274172) (t:=680) (union (l:=273492) (n:=340) (j:=273832) (t:=340) (window (cap:=282063) (l:=273492) (n:=340) clean got273492)
    (window (cap:=282063) (l:=273832) (n:=340) clean got273832) (by decide))
    (union (l:=274172) (n:=340) (j:=274512) (t:=340) (window (cap:=282063) (l:=274172) (n:=340) clean got274172)
    (window (cap:=282063) (l:=274512) (n:=340) clean got274512) (by decide)) (by decide)) (by decide))
    (union (l:=274852) (n:=1020) (j:=275872) (t:=1360) (union (l:=274852) (n:=340) (j:=275192) (t:=680) (window (cap:=282063) (l:=274852) (n:=340) clean got274852)
    (union (l:=275192) (n:=340) (j:=275532) (t:=340) (window (cap:=282063) (l:=275192) (n:=340) clean got275192)
    (window (cap:=282063) (l:=275532) (n:=340) clean got275532) (by decide)) (by decide))
    (union (l:=275872) (n:=680) (j:=276552) (t:=680) (union (l:=275872) (n:=340) (j:=276212) (t:=340) (window (cap:=282063) (l:=275872) (n:=340) clean got275872)
    (window (cap:=282063) (l:=276212) (n:=340) clean got276212) (by decide))
    (union (l:=276552) (n:=340) (j:=276892) (t:=340) (window (cap:=282063) (l:=276552) (n:=340) clean got276552)
    (window (cap:=282063) (l:=276892) (n:=340) clean got276892) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=277232) (n:=2380) (j:=279612) (t:=2452) (union (l:=277232) (n:=1020) (j:=278252) (t:=1360) (union (l:=277232) (n:=340) (j:=277572) (t:=680) (window (cap:=282063) (l:=277232) (n:=340) clean got277232)
    (union (l:=277572) (n:=340) (j:=277912) (t:=340) (window (cap:=282063) (l:=277572) (n:=340) clean got277572)
    (window (cap:=282063) (l:=277912) (n:=340) clean got277912) (by decide)) (by decide))
    (union (l:=278252) (n:=680) (j:=278932) (t:=680) (union (l:=278252) (n:=340) (j:=278592) (t:=340) (window (cap:=282063) (l:=278252) (n:=340) clean got278252)
    (window (cap:=282063) (l:=278592) (n:=340) clean got278592) (by decide))
    (union (l:=278932) (n:=340) (j:=279272) (t:=340) (window (cap:=282063) (l:=278932) (n:=340) clean got278932)
    (window (cap:=282063) (l:=279272) (n:=340) clean got279272) (by decide)) (by decide)) (by decide))
    (union (l:=279612) (n:=1360) (j:=280972) (t:=1092) (union (l:=279612) (n:=680) (j:=280292) (t:=680) (union (l:=279612) (n:=340) (j:=279952) (t:=340) (window (cap:=282063) (l:=279612) (n:=340) clean got279612)
    (window (cap:=282063) (l:=279952) (n:=340) clean got279952) (by decide))
    (union (l:=280292) (n:=340) (j:=280632) (t:=340) (window (cap:=282063) (l:=280292) (n:=340) clean got280292)
    (window (cap:=282063) (l:=280632) (n:=340) clean got280632) (by decide)) (by decide))
    (union (l:=280972) (n:=680) (j:=281652) (t:=412) (union (l:=280972) (n:=340) (j:=281312) (t:=340) (window (cap:=282063) (l:=280972) (n:=340) clean got280972)
    (window (cap:=282063) (l:=281312) (n:=340) clean got281312) (by decide))
    (union (l:=281652) (n:=340) (j:=281992) (t:=72) (window (cap:=282063) (l:=281652) (n:=340) clean got281652)
    (window (cap:=282063) (l:=281992) (n:=72) clean got281992) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk272472
