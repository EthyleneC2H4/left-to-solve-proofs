import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got443674 : cover rest 449873 443674 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got443887 : cover rest 449873 443887 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got444100 : cover rest 449873 444100 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got444313 : cover rest 449873 444313 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got444526 : cover rest 449873 444526 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got444739 : cover rest 449873 444739 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got444952 : cover rest 449873 444952 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got445165 : cover rest 449873 445165 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got445378 : cover rest 449873 445378 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got445591 : cover rest 449873 445591 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got445804 : cover rest 449873 445804 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got446017 : cover rest 449873 446017 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got446230 : cover rest 449873 446230 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got446443 : cover rest 449873 446443 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got446656 : cover rest 449873 446656 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got446869 : cover rest 449873 446869 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got447082 : cover rest 449873 447082 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got447295 : cover rest 449873 447295 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got447508 : cover rest 449873 447508 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got447721 : cover rest 449873 447721 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got447934 : cover rest 449873 447934 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got448147 : cover rest 449873 448147 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got448360 : cover rest 449873 448360 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got448573 : cover rest 449873 448573 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got448786 : cover rest 449873 448786 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got448999 : cover rest 449873 448999 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got449212 : cover rest 449873 449212 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got449425 : cover rest 449873 449425 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got449638 : cover rest 449873 449638 213=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got449851 : cover rest 449873 449851 23=true := by decide +kernel

theorem chunk443674 : Safe 443674 6200 :=
  (union (l:=443674) (n:=3195) (j:=446869) (t:=3005) (union (l:=443674) (n:=1491) (j:=445165) (t:=1704) (union (l:=443674) (n:=639) (j:=444313) (t:=852) (union (l:=443674) (n:=213) (j:=443887) (t:=426) (window (cap:=449873) (l:=443674) (n:=213) clean got443674)
    (union (l:=443887) (n:=213) (j:=444100) (t:=213) (window (cap:=449873) (l:=443887) (n:=213) clean got443887)
    (window (cap:=449873) (l:=444100) (n:=213) clean got444100) (by decide)) (by decide))
    (union (l:=444313) (n:=426) (j:=444739) (t:=426) (union (l:=444313) (n:=213) (j:=444526) (t:=213) (window (cap:=449873) (l:=444313) (n:=213) clean got444313)
    (window (cap:=449873) (l:=444526) (n:=213) clean got444526) (by decide))
    (union (l:=444739) (n:=213) (j:=444952) (t:=213) (window (cap:=449873) (l:=444739) (n:=213) clean got444739)
    (window (cap:=449873) (l:=444952) (n:=213) clean got444952) (by decide)) (by decide)) (by decide))
    (union (l:=445165) (n:=852) (j:=446017) (t:=852) (union (l:=445165) (n:=426) (j:=445591) (t:=426) (union (l:=445165) (n:=213) (j:=445378) (t:=213) (window (cap:=449873) (l:=445165) (n:=213) clean got445165)
    (window (cap:=449873) (l:=445378) (n:=213) clean got445378) (by decide))
    (union (l:=445591) (n:=213) (j:=445804) (t:=213) (window (cap:=449873) (l:=445591) (n:=213) clean got445591)
    (window (cap:=449873) (l:=445804) (n:=213) clean got445804) (by decide)) (by decide))
    (union (l:=446017) (n:=426) (j:=446443) (t:=426) (union (l:=446017) (n:=213) (j:=446230) (t:=213) (window (cap:=449873) (l:=446017) (n:=213) clean got446017)
    (window (cap:=449873) (l:=446230) (n:=213) clean got446230) (by decide))
    (union (l:=446443) (n:=213) (j:=446656) (t:=213) (window (cap:=449873) (l:=446443) (n:=213) clean got446443)
    (window (cap:=449873) (l:=446656) (n:=213) clean got446656) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=446869) (n:=1491) (j:=448360) (t:=1514) (union (l:=446869) (n:=639) (j:=447508) (t:=852) (union (l:=446869) (n:=213) (j:=447082) (t:=426) (window (cap:=449873) (l:=446869) (n:=213) clean got446869)
    (union (l:=447082) (n:=213) (j:=447295) (t:=213) (window (cap:=449873) (l:=447082) (n:=213) clean got447082)
    (window (cap:=449873) (l:=447295) (n:=213) clean got447295) (by decide)) (by decide))
    (union (l:=447508) (n:=426) (j:=447934) (t:=426) (union (l:=447508) (n:=213) (j:=447721) (t:=213) (window (cap:=449873) (l:=447508) (n:=213) clean got447508)
    (window (cap:=449873) (l:=447721) (n:=213) clean got447721) (by decide))
    (union (l:=447934) (n:=213) (j:=448147) (t:=213) (window (cap:=449873) (l:=447934) (n:=213) clean got447934)
    (window (cap:=449873) (l:=448147) (n:=213) clean got448147) (by decide)) (by decide)) (by decide))
    (union (l:=448360) (n:=852) (j:=449212) (t:=662) (union (l:=448360) (n:=426) (j:=448786) (t:=426) (union (l:=448360) (n:=213) (j:=448573) (t:=213) (window (cap:=449873) (l:=448360) (n:=213) clean got448360)
    (window (cap:=449873) (l:=448573) (n:=213) clean got448573) (by decide))
    (union (l:=448786) (n:=213) (j:=448999) (t:=213) (window (cap:=449873) (l:=448786) (n:=213) clean got448786)
    (window (cap:=449873) (l:=448999) (n:=213) clean got448999) (by decide)) (by decide))
    (union (l:=449212) (n:=426) (j:=449638) (t:=236) (union (l:=449212) (n:=213) (j:=449425) (t:=213) (window (cap:=449873) (l:=449212) (n:=213) clean got449212)
    (window (cap:=449873) (l:=449425) (n:=213) clean got449425) (by decide))
    (union (l:=449638) (n:=213) (j:=449851) (t:=23) (window (cap:=449873) (l:=449638) (n:=213) clean got449638)
    (window (cap:=449873) (l:=449851) (n:=23) clean got449851) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk443674
