import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got230119 : cover rest 241409 230119 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got230516 : cover rest 241409 230516 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got230913 : cover rest 241409 230913 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got231310 : cover rest 241409 231310 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got231707 : cover rest 241409 231707 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got232104 : cover rest 241409 232104 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got232501 : cover rest 241409 232501 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got232898 : cover rest 241409 232898 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got233295 : cover rest 241409 233295 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got233692 : cover rest 241409 233692 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got234089 : cover rest 241409 234089 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got234486 : cover rest 241409 234486 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got234883 : cover rest 241409 234883 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got235280 : cover rest 241409 235280 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got235677 : cover rest 241409 235677 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got236074 : cover rest 241409 236074 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got236471 : cover rest 241409 236471 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got236868 : cover rest 241409 236868 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got237265 : cover rest 241409 237265 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got237662 : cover rest 241409 237662 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got238059 : cover rest 241409 238059 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got238456 : cover rest 241409 238456 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got238853 : cover rest 241409 238853 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got239250 : cover rest 241409 239250 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got239647 : cover rest 241409 239647 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got240044 : cover rest 241409 240044 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got240441 : cover rest 241409 240441 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got240838 : cover rest 241409 240838 397=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got241235 : cover rest 241409 241235 175=true := by decide +kernel

theorem chunk230119 : Safe 230119 11291 :=
  (union (l:=230119) (n:=5558) (j:=235677) (t:=5733) (union (l:=230119) (n:=2779) (j:=232898) (t:=2779) (union (l:=230119) (n:=1191) (j:=231310) (t:=1588) (union (l:=230119) (n:=397) (j:=230516) (t:=794) (window (cap:=241409) (l:=230119) (n:=397) clean got230119)
    (union (l:=230516) (n:=397) (j:=230913) (t:=397) (window (cap:=241409) (l:=230516) (n:=397) clean got230516)
    (window (cap:=241409) (l:=230913) (n:=397) clean got230913) (by decide)) (by decide))
    (union (l:=231310) (n:=794) (j:=232104) (t:=794) (union (l:=231310) (n:=397) (j:=231707) (t:=397) (window (cap:=241409) (l:=231310) (n:=397) clean got231310)
    (window (cap:=241409) (l:=231707) (n:=397) clean got231707) (by decide))
    (union (l:=232104) (n:=397) (j:=232501) (t:=397) (window (cap:=241409) (l:=232104) (n:=397) clean got232104)
    (window (cap:=241409) (l:=232501) (n:=397) clean got232501) (by decide)) (by decide)) (by decide))
    (union (l:=232898) (n:=1191) (j:=234089) (t:=1588) (union (l:=232898) (n:=397) (j:=233295) (t:=794) (window (cap:=241409) (l:=232898) (n:=397) clean got232898)
    (union (l:=233295) (n:=397) (j:=233692) (t:=397) (window (cap:=241409) (l:=233295) (n:=397) clean got233295)
    (window (cap:=241409) (l:=233692) (n:=397) clean got233692) (by decide)) (by decide))
    (union (l:=234089) (n:=794) (j:=234883) (t:=794) (union (l:=234089) (n:=397) (j:=234486) (t:=397) (window (cap:=241409) (l:=234089) (n:=397) clean got234089)
    (window (cap:=241409) (l:=234486) (n:=397) clean got234486) (by decide))
    (union (l:=234883) (n:=397) (j:=235280) (t:=397) (window (cap:=241409) (l:=234883) (n:=397) clean got234883)
    (window (cap:=241409) (l:=235280) (n:=397) clean got235280) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=235677) (n:=2779) (j:=238456) (t:=2954) (union (l:=235677) (n:=1191) (j:=236868) (t:=1588) (union (l:=235677) (n:=397) (j:=236074) (t:=794) (window (cap:=241409) (l:=235677) (n:=397) clean got235677)
    (union (l:=236074) (n:=397) (j:=236471) (t:=397) (window (cap:=241409) (l:=236074) (n:=397) clean got236074)
    (window (cap:=241409) (l:=236471) (n:=397) clean got236471) (by decide)) (by decide))
    (union (l:=236868) (n:=794) (j:=237662) (t:=794) (union (l:=236868) (n:=397) (j:=237265) (t:=397) (window (cap:=241409) (l:=236868) (n:=397) clean got236868)
    (window (cap:=241409) (l:=237265) (n:=397) clean got237265) (by decide))
    (union (l:=237662) (n:=397) (j:=238059) (t:=397) (window (cap:=241409) (l:=237662) (n:=397) clean got237662)
    (window (cap:=241409) (l:=238059) (n:=397) clean got238059) (by decide)) (by decide)) (by decide))
    (union (l:=238456) (n:=1588) (j:=240044) (t:=1366) (union (l:=238456) (n:=794) (j:=239250) (t:=794) (union (l:=238456) (n:=397) (j:=238853) (t:=397) (window (cap:=241409) (l:=238456) (n:=397) clean got238456)
    (window (cap:=241409) (l:=238853) (n:=397) clean got238853) (by decide))
    (union (l:=239250) (n:=397) (j:=239647) (t:=397) (window (cap:=241409) (l:=239250) (n:=397) clean got239250)
    (window (cap:=241409) (l:=239647) (n:=397) clean got239647) (by decide)) (by decide))
    (union (l:=240044) (n:=794) (j:=240838) (t:=572) (union (l:=240044) (n:=397) (j:=240441) (t:=397) (window (cap:=241409) (l:=240044) (n:=397) clean got240044)
    (window (cap:=241409) (l:=240441) (n:=397) clean got240441) (by decide))
    (union (l:=240838) (n:=397) (j:=241235) (t:=175) (window (cap:=241409) (l:=240838) (n:=397) clean got240838)
    (window (cap:=241409) (l:=241235) (n:=175) clean got241235) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk230119
