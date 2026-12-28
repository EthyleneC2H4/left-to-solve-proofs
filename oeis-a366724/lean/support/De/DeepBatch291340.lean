import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got291340 : cover rest 300328 291340 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got291659 : cover rest 300328 291659 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got291978 : cover rest 300328 291978 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got292297 : cover rest 300328 292297 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got292616 : cover rest 300328 292616 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got292935 : cover rest 300328 292935 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got293254 : cover rest 300328 293254 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got293573 : cover rest 300328 293573 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got293892 : cover rest 300328 293892 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got294211 : cover rest 300328 294211 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got294530 : cover rest 300328 294530 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got294849 : cover rest 300328 294849 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got295168 : cover rest 300328 295168 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got295487 : cover rest 300328 295487 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got295806 : cover rest 300328 295806 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got296125 : cover rest 300328 296125 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got296444 : cover rest 300328 296444 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got296763 : cover rest 300328 296763 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got297082 : cover rest 300328 297082 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got297401 : cover rest 300328 297401 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got297720 : cover rest 300328 297720 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got298039 : cover rest 300328 298039 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got298358 : cover rest 300328 298358 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got298677 : cover rest 300328 298677 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got298996 : cover rest 300328 298996 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got299315 : cover rest 300328 299315 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got299634 : cover rest 300328 299634 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got299953 : cover rest 300328 299953 319=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got300272 : cover rest 300328 300272 57=true := by decide +kernel

theorem chunk291340 : Safe 291340 8989 :=
  (union (l:=291340) (n:=4466) (j:=295806) (t:=4523) (union (l:=291340) (n:=2233) (j:=293573) (t:=2233) (union (l:=291340) (n:=957) (j:=292297) (t:=1276) (union (l:=291340) (n:=319) (j:=291659) (t:=638) (window (cap:=300328) (l:=291340) (n:=319) clean got291340)
    (union (l:=291659) (n:=319) (j:=291978) (t:=319) (window (cap:=300328) (l:=291659) (n:=319) clean got291659)
    (window (cap:=300328) (l:=291978) (n:=319) clean got291978) (by decide)) (by decide))
    (union (l:=292297) (n:=638) (j:=292935) (t:=638) (union (l:=292297) (n:=319) (j:=292616) (t:=319) (window (cap:=300328) (l:=292297) (n:=319) clean got292297)
    (window (cap:=300328) (l:=292616) (n:=319) clean got292616) (by decide))
    (union (l:=292935) (n:=319) (j:=293254) (t:=319) (window (cap:=300328) (l:=292935) (n:=319) clean got292935)
    (window (cap:=300328) (l:=293254) (n:=319) clean got293254) (by decide)) (by decide)) (by decide))
    (union (l:=293573) (n:=957) (j:=294530) (t:=1276) (union (l:=293573) (n:=319) (j:=293892) (t:=638) (window (cap:=300328) (l:=293573) (n:=319) clean got293573)
    (union (l:=293892) (n:=319) (j:=294211) (t:=319) (window (cap:=300328) (l:=293892) (n:=319) clean got293892)
    (window (cap:=300328) (l:=294211) (n:=319) clean got294211) (by decide)) (by decide))
    (union (l:=294530) (n:=638) (j:=295168) (t:=638) (union (l:=294530) (n:=319) (j:=294849) (t:=319) (window (cap:=300328) (l:=294530) (n:=319) clean got294530)
    (window (cap:=300328) (l:=294849) (n:=319) clean got294849) (by decide))
    (union (l:=295168) (n:=319) (j:=295487) (t:=319) (window (cap:=300328) (l:=295168) (n:=319) clean got295168)
    (window (cap:=300328) (l:=295487) (n:=319) clean got295487) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=295806) (n:=2233) (j:=298039) (t:=2290) (union (l:=295806) (n:=957) (j:=296763) (t:=1276) (union (l:=295806) (n:=319) (j:=296125) (t:=638) (window (cap:=300328) (l:=295806) (n:=319) clean got295806)
    (union (l:=296125) (n:=319) (j:=296444) (t:=319) (window (cap:=300328) (l:=296125) (n:=319) clean got296125)
    (window (cap:=300328) (l:=296444) (n:=319) clean got296444) (by decide)) (by decide))
    (union (l:=296763) (n:=638) (j:=297401) (t:=638) (union (l:=296763) (n:=319) (j:=297082) (t:=319) (window (cap:=300328) (l:=296763) (n:=319) clean got296763)
    (window (cap:=300328) (l:=297082) (n:=319) clean got297082) (by decide))
    (union (l:=297401) (n:=319) (j:=297720) (t:=319) (window (cap:=300328) (l:=297401) (n:=319) clean got297401)
    (window (cap:=300328) (l:=297720) (n:=319) clean got297720) (by decide)) (by decide)) (by decide))
    (union (l:=298039) (n:=1276) (j:=299315) (t:=1014) (union (l:=298039) (n:=638) (j:=298677) (t:=638) (union (l:=298039) (n:=319) (j:=298358) (t:=319) (window (cap:=300328) (l:=298039) (n:=319) clean got298039)
    (window (cap:=300328) (l:=298358) (n:=319) clean got298358) (by decide))
    (union (l:=298677) (n:=319) (j:=298996) (t:=319) (window (cap:=300328) (l:=298677) (n:=319) clean got298677)
    (window (cap:=300328) (l:=298996) (n:=319) clean got298996) (by decide)) (by decide))
    (union (l:=299315) (n:=638) (j:=299953) (t:=376) (union (l:=299315) (n:=319) (j:=299634) (t:=319) (window (cap:=300328) (l:=299315) (n:=319) clean got299315)
    (window (cap:=300328) (l:=299634) (n:=319) clean got299634) (by decide))
    (union (l:=299953) (n:=319) (j:=300272) (t:=57) (window (cap:=300328) (l:=299953) (n:=319) clean got299953)
    (window (cap:=300328) (l:=300272) (n:=57) clean got300272) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk291340
