import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got192244 : cover rest 205659 192244 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got192710 : cover rest 205659 192710 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got193176 : cover rest 205659 193176 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got193642 : cover rest 205659 193642 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got194108 : cover rest 205659 194108 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got194574 : cover rest 205659 194574 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got195040 : cover rest 205659 195040 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got195506 : cover rest 205659 195506 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got195972 : cover rest 205659 195972 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got196438 : cover rest 205659 196438 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got196904 : cover rest 205659 196904 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got197370 : cover rest 205659 197370 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got197836 : cover rest 205659 197836 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got198302 : cover rest 205659 198302 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got198768 : cover rest 205659 198768 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got199234 : cover rest 205659 199234 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got199700 : cover rest 205659 199700 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got200166 : cover rest 205659 200166 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got200632 : cover rest 205659 200632 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got201098 : cover rest 205659 201098 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got201564 : cover rest 205659 201564 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got202030 : cover rest 205659 202030 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got202496 : cover rest 205659 202496 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got202962 : cover rest 205659 202962 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got203428 : cover rest 205659 203428 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got203894 : cover rest 205659 203894 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got204360 : cover rest 205659 204360 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got204826 : cover rest 205659 204826 466=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got205292 : cover rest 205659 205292 368=true := by decide +kernel

theorem chunk192244 : Safe 192244 13416 :=
  (union (l:=192244) (n:=6524) (j:=198768) (t:=6892) (union (l:=192244) (n:=3262) (j:=195506) (t:=3262) (union (l:=192244) (n:=1398) (j:=193642) (t:=1864) (union (l:=192244) (n:=466) (j:=192710) (t:=932) (window (cap:=205659) (l:=192244) (n:=466) clean got192244)
    (union (l:=192710) (n:=466) (j:=193176) (t:=466) (window (cap:=205659) (l:=192710) (n:=466) clean got192710)
    (window (cap:=205659) (l:=193176) (n:=466) clean got193176) (by decide)) (by decide))
    (union (l:=193642) (n:=932) (j:=194574) (t:=932) (union (l:=193642) (n:=466) (j:=194108) (t:=466) (window (cap:=205659) (l:=193642) (n:=466) clean got193642)
    (window (cap:=205659) (l:=194108) (n:=466) clean got194108) (by decide))
    (union (l:=194574) (n:=466) (j:=195040) (t:=466) (window (cap:=205659) (l:=194574) (n:=466) clean got194574)
    (window (cap:=205659) (l:=195040) (n:=466) clean got195040) (by decide)) (by decide)) (by decide))
    (union (l:=195506) (n:=1398) (j:=196904) (t:=1864) (union (l:=195506) (n:=466) (j:=195972) (t:=932) (window (cap:=205659) (l:=195506) (n:=466) clean got195506)
    (union (l:=195972) (n:=466) (j:=196438) (t:=466) (window (cap:=205659) (l:=195972) (n:=466) clean got195972)
    (window (cap:=205659) (l:=196438) (n:=466) clean got196438) (by decide)) (by decide))
    (union (l:=196904) (n:=932) (j:=197836) (t:=932) (union (l:=196904) (n:=466) (j:=197370) (t:=466) (window (cap:=205659) (l:=196904) (n:=466) clean got196904)
    (window (cap:=205659) (l:=197370) (n:=466) clean got197370) (by decide))
    (union (l:=197836) (n:=466) (j:=198302) (t:=466) (window (cap:=205659) (l:=197836) (n:=466) clean got197836)
    (window (cap:=205659) (l:=198302) (n:=466) clean got198302) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=198768) (n:=3262) (j:=202030) (t:=3630) (union (l:=198768) (n:=1398) (j:=200166) (t:=1864) (union (l:=198768) (n:=466) (j:=199234) (t:=932) (window (cap:=205659) (l:=198768) (n:=466) clean got198768)
    (union (l:=199234) (n:=466) (j:=199700) (t:=466) (window (cap:=205659) (l:=199234) (n:=466) clean got199234)
    (window (cap:=205659) (l:=199700) (n:=466) clean got199700) (by decide)) (by decide))
    (union (l:=200166) (n:=932) (j:=201098) (t:=932) (union (l:=200166) (n:=466) (j:=200632) (t:=466) (window (cap:=205659) (l:=200166) (n:=466) clean got200166)
    (window (cap:=205659) (l:=200632) (n:=466) clean got200632) (by decide))
    (union (l:=201098) (n:=466) (j:=201564) (t:=466) (window (cap:=205659) (l:=201098) (n:=466) clean got201098)
    (window (cap:=205659) (l:=201564) (n:=466) clean got201564) (by decide)) (by decide)) (by decide))
    (union (l:=202030) (n:=1864) (j:=203894) (t:=1766) (union (l:=202030) (n:=932) (j:=202962) (t:=932) (union (l:=202030) (n:=466) (j:=202496) (t:=466) (window (cap:=205659) (l:=202030) (n:=466) clean got202030)
    (window (cap:=205659) (l:=202496) (n:=466) clean got202496) (by decide))
    (union (l:=202962) (n:=466) (j:=203428) (t:=466) (window (cap:=205659) (l:=202962) (n:=466) clean got202962)
    (window (cap:=205659) (l:=203428) (n:=466) clean got203428) (by decide)) (by decide))
    (union (l:=203894) (n:=932) (j:=204826) (t:=834) (union (l:=203894) (n:=466) (j:=204360) (t:=466) (window (cap:=205659) (l:=203894) (n:=466) clean got203894)
    (window (cap:=205659) (l:=204360) (n:=466) clean got204360) (by decide))
    (union (l:=204826) (n:=466) (j:=205292) (t:=368) (window (cap:=205659) (l:=204826) (n:=466) clean got204826)
    (window (cap:=205659) (l:=205292) (n:=368) clean got205292) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk192244
