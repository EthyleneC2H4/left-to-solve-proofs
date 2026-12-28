import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got162001 : cover rest 177789 162001 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got162540 : cover rest 177789 162540 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got163079 : cover rest 177789 163079 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got163618 : cover rest 177789 163618 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got164157 : cover rest 177789 164157 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got164696 : cover rest 177789 164696 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got165235 : cover rest 177789 165235 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got165774 : cover rest 177789 165774 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got166313 : cover rest 177789 166313 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got166852 : cover rest 177789 166852 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got167391 : cover rest 177789 167391 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got167930 : cover rest 177789 167930 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got168469 : cover rest 177789 168469 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got169008 : cover rest 177789 169008 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got169547 : cover rest 177789 169547 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got170086 : cover rest 177789 170086 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got170625 : cover rest 177789 170625 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got171164 : cover rest 177789 171164 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got171703 : cover rest 177789 171703 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got172242 : cover rest 177789 172242 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got172781 : cover rest 177789 172781 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got173320 : cover rest 177789 173320 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got173859 : cover rest 177789 173859 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got174398 : cover rest 177789 174398 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got174937 : cover rest 177789 174937 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got175476 : cover rest 177789 175476 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got176015 : cover rest 177789 176015 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got176554 : cover rest 177789 176554 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got177093 : cover rest 177789 177093 539=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got177632 : cover rest 177789 177632 158=true := by decide +kernel

theorem chunk162001 : Safe 162001 15789 :=
  (union (l:=162001) (n:=8085) (j:=170086) (t:=7704) (union (l:=162001) (n:=3773) (j:=165774) (t:=4312) (union (l:=162001) (n:=1617) (j:=163618) (t:=2156) (union (l:=162001) (n:=539) (j:=162540) (t:=1078) (window (cap:=177789) (l:=162001) (n:=539) clean got162001)
    (union (l:=162540) (n:=539) (j:=163079) (t:=539) (window (cap:=177789) (l:=162540) (n:=539) clean got162540)
    (window (cap:=177789) (l:=163079) (n:=539) clean got163079) (by decide)) (by decide))
    (union (l:=163618) (n:=1078) (j:=164696) (t:=1078) (union (l:=163618) (n:=539) (j:=164157) (t:=539) (window (cap:=177789) (l:=163618) (n:=539) clean got163618)
    (window (cap:=177789) (l:=164157) (n:=539) clean got164157) (by decide))
    (union (l:=164696) (n:=539) (j:=165235) (t:=539) (window (cap:=177789) (l:=164696) (n:=539) clean got164696)
    (window (cap:=177789) (l:=165235) (n:=539) clean got165235) (by decide)) (by decide)) (by decide))
    (union (l:=165774) (n:=2156) (j:=167930) (t:=2156) (union (l:=165774) (n:=1078) (j:=166852) (t:=1078) (union (l:=165774) (n:=539) (j:=166313) (t:=539) (window (cap:=177789) (l:=165774) (n:=539) clean got165774)
    (window (cap:=177789) (l:=166313) (n:=539) clean got166313) (by decide))
    (union (l:=166852) (n:=539) (j:=167391) (t:=539) (window (cap:=177789) (l:=166852) (n:=539) clean got166852)
    (window (cap:=177789) (l:=167391) (n:=539) clean got167391) (by decide)) (by decide))
    (union (l:=167930) (n:=1078) (j:=169008) (t:=1078) (union (l:=167930) (n:=539) (j:=168469) (t:=539) (window (cap:=177789) (l:=167930) (n:=539) clean got167930)
    (window (cap:=177789) (l:=168469) (n:=539) clean got168469) (by decide))
    (union (l:=169008) (n:=539) (j:=169547) (t:=539) (window (cap:=177789) (l:=169008) (n:=539) clean got169008)
    (window (cap:=177789) (l:=169547) (n:=539) clean got169547) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=170086) (n:=3773) (j:=173859) (t:=3931) (union (l:=170086) (n:=1617) (j:=171703) (t:=2156) (union (l:=170086) (n:=539) (j:=170625) (t:=1078) (window (cap:=177789) (l:=170086) (n:=539) clean got170086)
    (union (l:=170625) (n:=539) (j:=171164) (t:=539) (window (cap:=177789) (l:=170625) (n:=539) clean got170625)
    (window (cap:=177789) (l:=171164) (n:=539) clean got171164) (by decide)) (by decide))
    (union (l:=171703) (n:=1078) (j:=172781) (t:=1078) (union (l:=171703) (n:=539) (j:=172242) (t:=539) (window (cap:=177789) (l:=171703) (n:=539) clean got171703)
    (window (cap:=177789) (l:=172242) (n:=539) clean got172242) (by decide))
    (union (l:=172781) (n:=539) (j:=173320) (t:=539) (window (cap:=177789) (l:=172781) (n:=539) clean got172781)
    (window (cap:=177789) (l:=173320) (n:=539) clean got173320) (by decide)) (by decide)) (by decide))
    (union (l:=173859) (n:=2156) (j:=176015) (t:=1775) (union (l:=173859) (n:=1078) (j:=174937) (t:=1078) (union (l:=173859) (n:=539) (j:=174398) (t:=539) (window (cap:=177789) (l:=173859) (n:=539) clean got173859)
    (window (cap:=177789) (l:=174398) (n:=539) clean got174398) (by decide))
    (union (l:=174937) (n:=539) (j:=175476) (t:=539) (window (cap:=177789) (l:=174937) (n:=539) clean got174937)
    (window (cap:=177789) (l:=175476) (n:=539) clean got175476) (by decide)) (by decide))
    (union (l:=176015) (n:=1078) (j:=177093) (t:=697) (union (l:=176015) (n:=539) (j:=176554) (t:=539) (window (cap:=177789) (l:=176015) (n:=539) clean got176015)
    (window (cap:=177789) (l:=176554) (n:=539) clean got176554) (by decide))
    (union (l:=177093) (n:=539) (j:=177632) (t:=158) (window (cap:=177789) (l:=177093) (n:=539) clean got177093)
    (window (cap:=177789) (l:=177632) (n:=158) clean got177632) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk162001
