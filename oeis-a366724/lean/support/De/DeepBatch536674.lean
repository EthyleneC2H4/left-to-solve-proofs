import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got536674 : cover rest 463326 536674 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got536881 : cover rest 463326 536881 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got537088 : cover rest 463326 537088 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got537295 : cover rest 463326 537295 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got537502 : cover rest 463326 537502 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got537709 : cover rest 463326 537709 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got537916 : cover rest 463326 537916 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got538123 : cover rest 463326 538123 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got538330 : cover rest 463326 538330 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got538537 : cover rest 463326 538537 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got538744 : cover rest 463326 538744 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got538951 : cover rest 463326 538951 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got539158 : cover rest 463326 539158 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got539365 : cover rest 463326 539365 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got539572 : cover rest 463326 539572 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got539779 : cover rest 463326 539779 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got539986 : cover rest 463326 539986 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got540193 : cover rest 463326 540193 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got540400 : cover rest 463326 540400 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got540607 : cover rest 463326 540607 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got540814 : cover rest 463326 540814 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got541021 : cover rest 463326 541021 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got541228 : cover rest 463326 541228 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got541435 : cover rest 463326 541435 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got541642 : cover rest 463326 541642 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got541849 : cover rest 463326 541849 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got542056 : cover rest 463326 542056 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got542263 : cover rest 463326 542263 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got542470 : cover rest 463326 542470 207=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got542677 : cover rest 463326 542677 197=true := by decide +kernel

theorem chunk536674 : Safe 536674 6200 :=
  (union (l:=536674) (n:=3105) (j:=539779) (t:=3095) (union (l:=536674) (n:=1449) (j:=538123) (t:=1656) (union (l:=536674) (n:=621) (j:=537295) (t:=828) (union (l:=536674) (n:=207) (j:=536881) (t:=414) (window (cap:=463326) (l:=536674) (n:=207) clean got536674)
    (union (l:=536881) (n:=207) (j:=537088) (t:=207) (window (cap:=463326) (l:=536881) (n:=207) clean got536881)
    (window (cap:=463326) (l:=537088) (n:=207) clean got537088) (by decide)) (by decide))
    (union (l:=537295) (n:=414) (j:=537709) (t:=414) (union (l:=537295) (n:=207) (j:=537502) (t:=207) (window (cap:=463326) (l:=537295) (n:=207) clean got537295)
    (window (cap:=463326) (l:=537502) (n:=207) clean got537502) (by decide))
    (union (l:=537709) (n:=207) (j:=537916) (t:=207) (window (cap:=463326) (l:=537709) (n:=207) clean got537709)
    (window (cap:=463326) (l:=537916) (n:=207) clean got537916) (by decide)) (by decide)) (by decide))
    (union (l:=538123) (n:=828) (j:=538951) (t:=828) (union (l:=538123) (n:=414) (j:=538537) (t:=414) (union (l:=538123) (n:=207) (j:=538330) (t:=207) (window (cap:=463326) (l:=538123) (n:=207) clean got538123)
    (window (cap:=463326) (l:=538330) (n:=207) clean got538330) (by decide))
    (union (l:=538537) (n:=207) (j:=538744) (t:=207) (window (cap:=463326) (l:=538537) (n:=207) clean got538537)
    (window (cap:=463326) (l:=538744) (n:=207) clean got538744) (by decide)) (by decide))
    (union (l:=538951) (n:=414) (j:=539365) (t:=414) (union (l:=538951) (n:=207) (j:=539158) (t:=207) (window (cap:=463326) (l:=538951) (n:=207) clean got538951)
    (window (cap:=463326) (l:=539158) (n:=207) clean got539158) (by decide))
    (union (l:=539365) (n:=207) (j:=539572) (t:=207) (window (cap:=463326) (l:=539365) (n:=207) clean got539365)
    (window (cap:=463326) (l:=539572) (n:=207) clean got539572) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=539779) (n:=1449) (j:=541228) (t:=1646) (union (l:=539779) (n:=621) (j:=540400) (t:=828) (union (l:=539779) (n:=207) (j:=539986) (t:=414) (window (cap:=463326) (l:=539779) (n:=207) clean got539779)
    (union (l:=539986) (n:=207) (j:=540193) (t:=207) (window (cap:=463326) (l:=539986) (n:=207) clean got539986)
    (window (cap:=463326) (l:=540193) (n:=207) clean got540193) (by decide)) (by decide))
    (union (l:=540400) (n:=414) (j:=540814) (t:=414) (union (l:=540400) (n:=207) (j:=540607) (t:=207) (window (cap:=463326) (l:=540400) (n:=207) clean got540400)
    (window (cap:=463326) (l:=540607) (n:=207) clean got540607) (by decide))
    (union (l:=540814) (n:=207) (j:=541021) (t:=207) (window (cap:=463326) (l:=540814) (n:=207) clean got540814)
    (window (cap:=463326) (l:=541021) (n:=207) clean got541021) (by decide)) (by decide)) (by decide))
    (union (l:=541228) (n:=828) (j:=542056) (t:=818) (union (l:=541228) (n:=414) (j:=541642) (t:=414) (union (l:=541228) (n:=207) (j:=541435) (t:=207) (window (cap:=463326) (l:=541228) (n:=207) clean got541228)
    (window (cap:=463326) (l:=541435) (n:=207) clean got541435) (by decide))
    (union (l:=541642) (n:=207) (j:=541849) (t:=207) (window (cap:=463326) (l:=541642) (n:=207) clean got541642)
    (window (cap:=463326) (l:=541849) (n:=207) clean got541849) (by decide)) (by decide))
    (union (l:=542056) (n:=414) (j:=542470) (t:=404) (union (l:=542056) (n:=207) (j:=542263) (t:=207) (window (cap:=463326) (l:=542056) (n:=207) clean got542056)
    (window (cap:=463326) (l:=542263) (n:=207) clean got542263) (by decide))
    (union (l:=542470) (n:=207) (j:=542677) (t:=197) (window (cap:=463326) (l:=542470) (n:=207) clean got542470)
    (window (cap:=463326) (l:=542677) (n:=197) clean got542677) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk536674
