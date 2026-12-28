import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got241410 : cover rest 252191 241410 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got241790 : cover rest 252191 241790 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got242170 : cover rest 252191 242170 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got242550 : cover rest 252191 242550 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got242930 : cover rest 252191 242930 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got243310 : cover rest 252191 243310 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got243690 : cover rest 252191 243690 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got244070 : cover rest 252191 244070 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got244450 : cover rest 252191 244450 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got244830 : cover rest 252191 244830 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got245210 : cover rest 252191 245210 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got245590 : cover rest 252191 245590 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got245970 : cover rest 252191 245970 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got246350 : cover rest 252191 246350 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got246730 : cover rest 252191 246730 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got247110 : cover rest 252191 247110 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got247490 : cover rest 252191 247490 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got247870 : cover rest 252191 247870 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got248250 : cover rest 252191 248250 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got248630 : cover rest 252191 248630 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got249010 : cover rest 252191 249010 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got249390 : cover rest 252191 249390 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got249770 : cover rest 252191 249770 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got250150 : cover rest 252191 250150 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got250530 : cover rest 252191 250530 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got250910 : cover rest 252191 250910 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got251290 : cover rest 252191 251290 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got251670 : cover rest 252191 251670 380=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got252050 : cover rest 252191 252050 142=true := by decide +kernel

theorem chunk241410 : Safe 241410 10782 :=
  (union (l:=241410) (n:=5320) (j:=246730) (t:=5462) (union (l:=241410) (n:=2660) (j:=244070) (t:=2660) (union (l:=241410) (n:=1140) (j:=242550) (t:=1520) (union (l:=241410) (n:=380) (j:=241790) (t:=760) (window (cap:=252191) (l:=241410) (n:=380) clean got241410)
    (union (l:=241790) (n:=380) (j:=242170) (t:=380) (window (cap:=252191) (l:=241790) (n:=380) clean got241790)
    (window (cap:=252191) (l:=242170) (n:=380) clean got242170) (by decide)) (by decide))
    (union (l:=242550) (n:=760) (j:=243310) (t:=760) (union (l:=242550) (n:=380) (j:=242930) (t:=380) (window (cap:=252191) (l:=242550) (n:=380) clean got242550)
    (window (cap:=252191) (l:=242930) (n:=380) clean got242930) (by decide))
    (union (l:=243310) (n:=380) (j:=243690) (t:=380) (window (cap:=252191) (l:=243310) (n:=380) clean got243310)
    (window (cap:=252191) (l:=243690) (n:=380) clean got243690) (by decide)) (by decide)) (by decide))
    (union (l:=244070) (n:=1140) (j:=245210) (t:=1520) (union (l:=244070) (n:=380) (j:=244450) (t:=760) (window (cap:=252191) (l:=244070) (n:=380) clean got244070)
    (union (l:=244450) (n:=380) (j:=244830) (t:=380) (window (cap:=252191) (l:=244450) (n:=380) clean got244450)
    (window (cap:=252191) (l:=244830) (n:=380) clean got244830) (by decide)) (by decide))
    (union (l:=245210) (n:=760) (j:=245970) (t:=760) (union (l:=245210) (n:=380) (j:=245590) (t:=380) (window (cap:=252191) (l:=245210) (n:=380) clean got245210)
    (window (cap:=252191) (l:=245590) (n:=380) clean got245590) (by decide))
    (union (l:=245970) (n:=380) (j:=246350) (t:=380) (window (cap:=252191) (l:=245970) (n:=380) clean got245970)
    (window (cap:=252191) (l:=246350) (n:=380) clean got246350) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=246730) (n:=2660) (j:=249390) (t:=2802) (union (l:=246730) (n:=1140) (j:=247870) (t:=1520) (union (l:=246730) (n:=380) (j:=247110) (t:=760) (window (cap:=252191) (l:=246730) (n:=380) clean got246730)
    (union (l:=247110) (n:=380) (j:=247490) (t:=380) (window (cap:=252191) (l:=247110) (n:=380) clean got247110)
    (window (cap:=252191) (l:=247490) (n:=380) clean got247490) (by decide)) (by decide))
    (union (l:=247870) (n:=760) (j:=248630) (t:=760) (union (l:=247870) (n:=380) (j:=248250) (t:=380) (window (cap:=252191) (l:=247870) (n:=380) clean got247870)
    (window (cap:=252191) (l:=248250) (n:=380) clean got248250) (by decide))
    (union (l:=248630) (n:=380) (j:=249010) (t:=380) (window (cap:=252191) (l:=248630) (n:=380) clean got248630)
    (window (cap:=252191) (l:=249010) (n:=380) clean got249010) (by decide)) (by decide)) (by decide))
    (union (l:=249390) (n:=1520) (j:=250910) (t:=1282) (union (l:=249390) (n:=760) (j:=250150) (t:=760) (union (l:=249390) (n:=380) (j:=249770) (t:=380) (window (cap:=252191) (l:=249390) (n:=380) clean got249390)
    (window (cap:=252191) (l:=249770) (n:=380) clean got249770) (by decide))
    (union (l:=250150) (n:=380) (j:=250530) (t:=380) (window (cap:=252191) (l:=250150) (n:=380) clean got250150)
    (window (cap:=252191) (l:=250530) (n:=380) clean got250530) (by decide)) (by decide))
    (union (l:=250910) (n:=760) (j:=251670) (t:=522) (union (l:=250910) (n:=380) (j:=251290) (t:=380) (window (cap:=252191) (l:=250910) (n:=380) clean got250910)
    (window (cap:=252191) (l:=251290) (n:=380) clean got251290) (by decide))
    (union (l:=251670) (n:=380) (j:=252050) (t:=142) (window (cap:=252191) (l:=251670) (n:=380) clean got251670)
    (window (cap:=252191) (l:=252050) (n:=142) clean got252050) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk241410
