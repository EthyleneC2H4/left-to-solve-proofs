import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got146001 : cover rest 162000 146001 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got146593 : cover rest 162000 146593 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got147185 : cover rest 162000 147185 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got147777 : cover rest 162000 147777 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got148369 : cover rest 162000 148369 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got148961 : cover rest 162000 148961 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got149553 : cover rest 162000 149553 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got150145 : cover rest 162000 150145 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got150737 : cover rest 162000 150737 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got151329 : cover rest 162000 151329 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got151921 : cover rest 162000 151921 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got152513 : cover rest 162000 152513 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got153105 : cover rest 162000 153105 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got153697 : cover rest 162000 153697 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got154289 : cover rest 162000 154289 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got154881 : cover rest 162000 154881 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got155473 : cover rest 162000 155473 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got156065 : cover rest 162000 156065 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got156657 : cover rest 162000 156657 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got157249 : cover rest 162000 157249 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got157841 : cover rest 162000 157841 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got158433 : cover rest 162000 158433 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got159025 : cover rest 162000 159025 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got159617 : cover rest 162000 159617 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got160209 : cover rest 162000 160209 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got160801 : cover rest 162000 160801 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got161393 : cover rest 162000 161393 592=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got161985 : cover rest 162000 161985 16=true := by decide +kernel

theorem chunk146001 : Safe 146001 16000 :=
  (union (l:=146001) (n:=8288) (j:=154289) (t:=7712) (union (l:=146001) (n:=4144) (j:=150145) (t:=4144) (union (l:=146001) (n:=1776) (j:=147777) (t:=2368) (union (l:=146001) (n:=592) (j:=146593) (t:=1184) (window (cap:=162000) (l:=146001) (n:=592) clean got146001)
    (union (l:=146593) (n:=592) (j:=147185) (t:=592) (window (cap:=162000) (l:=146593) (n:=592) clean got146593)
    (window (cap:=162000) (l:=147185) (n:=592) clean got147185) (by decide)) (by decide))
    (union (l:=147777) (n:=1184) (j:=148961) (t:=1184) (union (l:=147777) (n:=592) (j:=148369) (t:=592) (window (cap:=162000) (l:=147777) (n:=592) clean got147777)
    (window (cap:=162000) (l:=148369) (n:=592) clean got148369) (by decide))
    (union (l:=148961) (n:=592) (j:=149553) (t:=592) (window (cap:=162000) (l:=148961) (n:=592) clean got148961)
    (window (cap:=162000) (l:=149553) (n:=592) clean got149553) (by decide)) (by decide)) (by decide))
    (union (l:=150145) (n:=1776) (j:=151921) (t:=2368) (union (l:=150145) (n:=592) (j:=150737) (t:=1184) (window (cap:=162000) (l:=150145) (n:=592) clean got150145)
    (union (l:=150737) (n:=592) (j:=151329) (t:=592) (window (cap:=162000) (l:=150737) (n:=592) clean got150737)
    (window (cap:=162000) (l:=151329) (n:=592) clean got151329) (by decide)) (by decide))
    (union (l:=151921) (n:=1184) (j:=153105) (t:=1184) (union (l:=151921) (n:=592) (j:=152513) (t:=592) (window (cap:=162000) (l:=151921) (n:=592) clean got151921)
    (window (cap:=162000) (l:=152513) (n:=592) clean got152513) (by decide))
    (union (l:=153105) (n:=592) (j:=153697) (t:=592) (window (cap:=162000) (l:=153105) (n:=592) clean got153105)
    (window (cap:=162000) (l:=153697) (n:=592) clean got153697) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=154289) (n:=4144) (j:=158433) (t:=3568) (union (l:=154289) (n:=1776) (j:=156065) (t:=2368) (union (l:=154289) (n:=592) (j:=154881) (t:=1184) (window (cap:=162000) (l:=154289) (n:=592) clean got154289)
    (union (l:=154881) (n:=592) (j:=155473) (t:=592) (window (cap:=162000) (l:=154881) (n:=592) clean got154881)
    (window (cap:=162000) (l:=155473) (n:=592) clean got155473) (by decide)) (by decide))
    (union (l:=156065) (n:=1184) (j:=157249) (t:=1184) (union (l:=156065) (n:=592) (j:=156657) (t:=592) (window (cap:=162000) (l:=156065) (n:=592) clean got156065)
    (window (cap:=162000) (l:=156657) (n:=592) clean got156657) (by decide))
    (union (l:=157249) (n:=592) (j:=157841) (t:=592) (window (cap:=162000) (l:=157249) (n:=592) clean got157249)
    (window (cap:=162000) (l:=157841) (n:=592) clean got157841) (by decide)) (by decide)) (by decide))
    (union (l:=158433) (n:=1776) (j:=160209) (t:=1792) (union (l:=158433) (n:=592) (j:=159025) (t:=1184) (window (cap:=162000) (l:=158433) (n:=592) clean got158433)
    (union (l:=159025) (n:=592) (j:=159617) (t:=592) (window (cap:=162000) (l:=159025) (n:=592) clean got159025)
    (window (cap:=162000) (l:=159617) (n:=592) clean got159617) (by decide)) (by decide))
    (union (l:=160209) (n:=1184) (j:=161393) (t:=608) (union (l:=160209) (n:=592) (j:=160801) (t:=592) (window (cap:=162000) (l:=160209) (n:=592) clean got160209)
    (window (cap:=162000) (l:=160801) (n:=592) clean got160801) (by decide))
    (union (l:=161393) (n:=592) (j:=161985) (t:=16) (window (cap:=162000) (l:=161393) (n:=592) clean got161393)
    (window (cap:=162000) (l:=161985) (n:=16) clean got161985) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk146001
