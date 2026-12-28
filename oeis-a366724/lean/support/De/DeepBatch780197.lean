import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got780197 : cover rest 219803 780197 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got780633 : cover rest 219803 780633 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got781069 : cover rest 219803 781069 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got781505 : cover rest 219803 781505 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got781941 : cover rest 219803 781941 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got782377 : cover rest 219803 782377 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got782813 : cover rest 219803 782813 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got783249 : cover rest 219803 783249 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got783685 : cover rest 219803 783685 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got784121 : cover rest 219803 784121 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got784557 : cover rest 219803 784557 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got784993 : cover rest 219803 784993 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got785429 : cover rest 219803 785429 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got785865 : cover rest 219803 785865 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got786301 : cover rest 219803 786301 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got786737 : cover rest 219803 786737 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got787173 : cover rest 219803 787173 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got787609 : cover rest 219803 787609 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got788045 : cover rest 219803 788045 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got788481 : cover rest 219803 788481 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got788917 : cover rest 219803 788917 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got789353 : cover rest 219803 789353 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got789789 : cover rest 219803 789789 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got790225 : cover rest 219803 790225 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got790661 : cover rest 219803 790661 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got791097 : cover rest 219803 791097 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got791533 : cover rest 219803 791533 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got791969 : cover rest 219803 791969 436=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got792405 : cover rest 219803 792405 75=true := by decide +kernel

theorem chunk780197 : Safe 780197 12283 :=
  (union (l:=780197) (n:=6104) (j:=786301) (t:=6179) (union (l:=780197) (n:=3052) (j:=783249) (t:=3052) (union (l:=780197) (n:=1308) (j:=781505) (t:=1744) (union (l:=780197) (n:=436) (j:=780633) (t:=872) (window (cap:=219803) (l:=780197) (n:=436) clean got780197)
    (union (l:=780633) (n:=436) (j:=781069) (t:=436) (window (cap:=219803) (l:=780633) (n:=436) clean got780633)
    (window (cap:=219803) (l:=781069) (n:=436) clean got781069) (by decide)) (by decide))
    (union (l:=781505) (n:=872) (j:=782377) (t:=872) (union (l:=781505) (n:=436) (j:=781941) (t:=436) (window (cap:=219803) (l:=781505) (n:=436) clean got781505)
    (window (cap:=219803) (l:=781941) (n:=436) clean got781941) (by decide))
    (union (l:=782377) (n:=436) (j:=782813) (t:=436) (window (cap:=219803) (l:=782377) (n:=436) clean got782377)
    (window (cap:=219803) (l:=782813) (n:=436) clean got782813) (by decide)) (by decide)) (by decide))
    (union (l:=783249) (n:=1308) (j:=784557) (t:=1744) (union (l:=783249) (n:=436) (j:=783685) (t:=872) (window (cap:=219803) (l:=783249) (n:=436) clean got783249)
    (union (l:=783685) (n:=436) (j:=784121) (t:=436) (window (cap:=219803) (l:=783685) (n:=436) clean got783685)
    (window (cap:=219803) (l:=784121) (n:=436) clean got784121) (by decide)) (by decide))
    (union (l:=784557) (n:=872) (j:=785429) (t:=872) (union (l:=784557) (n:=436) (j:=784993) (t:=436) (window (cap:=219803) (l:=784557) (n:=436) clean got784557)
    (window (cap:=219803) (l:=784993) (n:=436) clean got784993) (by decide))
    (union (l:=785429) (n:=436) (j:=785865) (t:=436) (window (cap:=219803) (l:=785429) (n:=436) clean got785429)
    (window (cap:=219803) (l:=785865) (n:=436) clean got785865) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=786301) (n:=3052) (j:=789353) (t:=3127) (union (l:=786301) (n:=1308) (j:=787609) (t:=1744) (union (l:=786301) (n:=436) (j:=786737) (t:=872) (window (cap:=219803) (l:=786301) (n:=436) clean got786301)
    (union (l:=786737) (n:=436) (j:=787173) (t:=436) (window (cap:=219803) (l:=786737) (n:=436) clean got786737)
    (window (cap:=219803) (l:=787173) (n:=436) clean got787173) (by decide)) (by decide))
    (union (l:=787609) (n:=872) (j:=788481) (t:=872) (union (l:=787609) (n:=436) (j:=788045) (t:=436) (window (cap:=219803) (l:=787609) (n:=436) clean got787609)
    (window (cap:=219803) (l:=788045) (n:=436) clean got788045) (by decide))
    (union (l:=788481) (n:=436) (j:=788917) (t:=436) (window (cap:=219803) (l:=788481) (n:=436) clean got788481)
    (window (cap:=219803) (l:=788917) (n:=436) clean got788917) (by decide)) (by decide)) (by decide))
    (union (l:=789353) (n:=1744) (j:=791097) (t:=1383) (union (l:=789353) (n:=872) (j:=790225) (t:=872) (union (l:=789353) (n:=436) (j:=789789) (t:=436) (window (cap:=219803) (l:=789353) (n:=436) clean got789353)
    (window (cap:=219803) (l:=789789) (n:=436) clean got789789) (by decide))
    (union (l:=790225) (n:=436) (j:=790661) (t:=436) (window (cap:=219803) (l:=790225) (n:=436) clean got790225)
    (window (cap:=219803) (l:=790661) (n:=436) clean got790661) (by decide)) (by decide))
    (union (l:=791097) (n:=872) (j:=791969) (t:=511) (union (l:=791097) (n:=436) (j:=791533) (t:=436) (window (cap:=219803) (l:=791097) (n:=436) clean got791097)
    (window (cap:=219803) (l:=791533) (n:=436) clean got791533) (by decide))
    (union (l:=791969) (n:=436) (j:=792405) (t:=75) (window (cap:=219803) (l:=791969) (n:=436) clean got791969)
    (window (cap:=219803) (l:=792405) (n:=75) clean got792405) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk780197
