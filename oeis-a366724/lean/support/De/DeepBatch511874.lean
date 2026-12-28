import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got511874 : cover rest 488126 511874 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got512070 : cover rest 488126 512070 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got512266 : cover rest 488126 512266 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got512462 : cover rest 488126 512462 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got512658 : cover rest 488126 512658 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got512854 : cover rest 488126 512854 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got513050 : cover rest 488126 513050 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got513246 : cover rest 488126 513246 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got513442 : cover rest 488126 513442 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got513638 : cover rest 488126 513638 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got513834 : cover rest 488126 513834 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got514030 : cover rest 488126 514030 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got514226 : cover rest 488126 514226 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got514422 : cover rest 488126 514422 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got514618 : cover rest 488126 514618 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got514814 : cover rest 488126 514814 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got515010 : cover rest 488126 515010 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got515206 : cover rest 488126 515206 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got515402 : cover rest 488126 515402 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got515598 : cover rest 488126 515598 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got515794 : cover rest 488126 515794 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got515990 : cover rest 488126 515990 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got516186 : cover rest 488126 516186 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got516382 : cover rest 488126 516382 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got516578 : cover rest 488126 516578 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got516774 : cover rest 488126 516774 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got516970 : cover rest 488126 516970 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got517166 : cover rest 488126 517166 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got517362 : cover rest 488126 517362 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got517558 : cover rest 488126 517558 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got517754 : cover rest 488126 517754 196=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got517950 : cover rest 488126 517950 124=true := by decide +kernel

theorem chunk511874 : Safe 511874 6200 :=
  (union (l:=511874) (n:=3136) (j:=515010) (t:=3064) (union (l:=511874) (n:=1568) (j:=513442) (t:=1568) (union (l:=511874) (n:=784) (j:=512658) (t:=784) (union (l:=511874) (n:=392) (j:=512266) (t:=392) (union (l:=511874) (n:=196) (j:=512070) (t:=196) (window (cap:=488126) (l:=511874) (n:=196) clean got511874)
    (window (cap:=488126) (l:=512070) (n:=196) clean got512070) (by decide))
    (union (l:=512266) (n:=196) (j:=512462) (t:=196) (window (cap:=488126) (l:=512266) (n:=196) clean got512266)
    (window (cap:=488126) (l:=512462) (n:=196) clean got512462) (by decide)) (by decide))
    (union (l:=512658) (n:=392) (j:=513050) (t:=392) (union (l:=512658) (n:=196) (j:=512854) (t:=196) (window (cap:=488126) (l:=512658) (n:=196) clean got512658)
    (window (cap:=488126) (l:=512854) (n:=196) clean got512854) (by decide))
    (union (l:=513050) (n:=196) (j:=513246) (t:=196) (window (cap:=488126) (l:=513050) (n:=196) clean got513050)
    (window (cap:=488126) (l:=513246) (n:=196) clean got513246) (by decide)) (by decide)) (by decide))
    (union (l:=513442) (n:=784) (j:=514226) (t:=784) (union (l:=513442) (n:=392) (j:=513834) (t:=392) (union (l:=513442) (n:=196) (j:=513638) (t:=196) (window (cap:=488126) (l:=513442) (n:=196) clean got513442)
    (window (cap:=488126) (l:=513638) (n:=196) clean got513638) (by decide))
    (union (l:=513834) (n:=196) (j:=514030) (t:=196) (window (cap:=488126) (l:=513834) (n:=196) clean got513834)
    (window (cap:=488126) (l:=514030) (n:=196) clean got514030) (by decide)) (by decide))
    (union (l:=514226) (n:=392) (j:=514618) (t:=392) (union (l:=514226) (n:=196) (j:=514422) (t:=196) (window (cap:=488126) (l:=514226) (n:=196) clean got514226)
    (window (cap:=488126) (l:=514422) (n:=196) clean got514422) (by decide))
    (union (l:=514618) (n:=196) (j:=514814) (t:=196) (window (cap:=488126) (l:=514618) (n:=196) clean got514618)
    (window (cap:=488126) (l:=514814) (n:=196) clean got514814) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=515010) (n:=1568) (j:=516578) (t:=1496) (union (l:=515010) (n:=784) (j:=515794) (t:=784) (union (l:=515010) (n:=392) (j:=515402) (t:=392) (union (l:=515010) (n:=196) (j:=515206) (t:=196) (window (cap:=488126) (l:=515010) (n:=196) clean got515010)
    (window (cap:=488126) (l:=515206) (n:=196) clean got515206) (by decide))
    (union (l:=515402) (n:=196) (j:=515598) (t:=196) (window (cap:=488126) (l:=515402) (n:=196) clean got515402)
    (window (cap:=488126) (l:=515598) (n:=196) clean got515598) (by decide)) (by decide))
    (union (l:=515794) (n:=392) (j:=516186) (t:=392) (union (l:=515794) (n:=196) (j:=515990) (t:=196) (window (cap:=488126) (l:=515794) (n:=196) clean got515794)
    (window (cap:=488126) (l:=515990) (n:=196) clean got515990) (by decide))
    (union (l:=516186) (n:=196) (j:=516382) (t:=196) (window (cap:=488126) (l:=516186) (n:=196) clean got516186)
    (window (cap:=488126) (l:=516382) (n:=196) clean got516382) (by decide)) (by decide)) (by decide))
    (union (l:=516578) (n:=784) (j:=517362) (t:=712) (union (l:=516578) (n:=392) (j:=516970) (t:=392) (union (l:=516578) (n:=196) (j:=516774) (t:=196) (window (cap:=488126) (l:=516578) (n:=196) clean got516578)
    (window (cap:=488126) (l:=516774) (n:=196) clean got516774) (by decide))
    (union (l:=516970) (n:=196) (j:=517166) (t:=196) (window (cap:=488126) (l:=516970) (n:=196) clean got516970)
    (window (cap:=488126) (l:=517166) (n:=196) clean got517166) (by decide)) (by decide))
    (union (l:=517362) (n:=392) (j:=517754) (t:=320) (union (l:=517362) (n:=196) (j:=517558) (t:=196) (window (cap:=488126) (l:=517362) (n:=196) clean got517362)
    (window (cap:=488126) (l:=517558) (n:=196) clean got517558) (by decide))
    (union (l:=517754) (n:=196) (j:=517950) (t:=124) (window (cap:=488126) (l:=517754) (n:=196) clean got517754)
    (window (cap:=488126) (l:=517950) (n:=124) clean got517950) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk511874
