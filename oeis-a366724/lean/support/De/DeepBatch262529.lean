import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got262529 : cover rest 272471 262529 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got262881 : cover rest 272471 262881 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got263233 : cover rest 272471 263233 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got263585 : cover rest 272471 263585 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got263937 : cover rest 272471 263937 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got264289 : cover rest 272471 264289 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got264641 : cover rest 272471 264641 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got264993 : cover rest 272471 264993 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got265345 : cover rest 272471 265345 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got265697 : cover rest 272471 265697 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got266049 : cover rest 272471 266049 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got266401 : cover rest 272471 266401 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got266753 : cover rest 272471 266753 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got267105 : cover rest 272471 267105 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got267457 : cover rest 272471 267457 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got267809 : cover rest 272471 267809 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got268161 : cover rest 272471 268161 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got268513 : cover rest 272471 268513 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got268865 : cover rest 272471 268865 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got269217 : cover rest 272471 269217 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got269569 : cover rest 272471 269569 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got269921 : cover rest 272471 269921 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got270273 : cover rest 272471 270273 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got270625 : cover rest 272471 270625 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got270977 : cover rest 272471 270977 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got271329 : cover rest 272471 271329 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got271681 : cover rest 272471 271681 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got272033 : cover rest 272471 272033 352=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got272385 : cover rest 272471 272385 87=true := by decide +kernel

theorem chunk262529 : Safe 262529 9943 :=
  (union (l:=262529) (n:=4928) (j:=267457) (t:=5015) (union (l:=262529) (n:=2464) (j:=264993) (t:=2464) (union (l:=262529) (n:=1056) (j:=263585) (t:=1408) (union (l:=262529) (n:=352) (j:=262881) (t:=704) (window (cap:=272471) (l:=262529) (n:=352) clean got262529)
    (union (l:=262881) (n:=352) (j:=263233) (t:=352) (window (cap:=272471) (l:=262881) (n:=352) clean got262881)
    (window (cap:=272471) (l:=263233) (n:=352) clean got263233) (by decide)) (by decide))
    (union (l:=263585) (n:=704) (j:=264289) (t:=704) (union (l:=263585) (n:=352) (j:=263937) (t:=352) (window (cap:=272471) (l:=263585) (n:=352) clean got263585)
    (window (cap:=272471) (l:=263937) (n:=352) clean got263937) (by decide))
    (union (l:=264289) (n:=352) (j:=264641) (t:=352) (window (cap:=272471) (l:=264289) (n:=352) clean got264289)
    (window (cap:=272471) (l:=264641) (n:=352) clean got264641) (by decide)) (by decide)) (by decide))
    (union (l:=264993) (n:=1056) (j:=266049) (t:=1408) (union (l:=264993) (n:=352) (j:=265345) (t:=704) (window (cap:=272471) (l:=264993) (n:=352) clean got264993)
    (union (l:=265345) (n:=352) (j:=265697) (t:=352) (window (cap:=272471) (l:=265345) (n:=352) clean got265345)
    (window (cap:=272471) (l:=265697) (n:=352) clean got265697) (by decide)) (by decide))
    (union (l:=266049) (n:=704) (j:=266753) (t:=704) (union (l:=266049) (n:=352) (j:=266401) (t:=352) (window (cap:=272471) (l:=266049) (n:=352) clean got266049)
    (window (cap:=272471) (l:=266401) (n:=352) clean got266401) (by decide))
    (union (l:=266753) (n:=352) (j:=267105) (t:=352) (window (cap:=272471) (l:=266753) (n:=352) clean got266753)
    (window (cap:=272471) (l:=267105) (n:=352) clean got267105) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=267457) (n:=2464) (j:=269921) (t:=2551) (union (l:=267457) (n:=1056) (j:=268513) (t:=1408) (union (l:=267457) (n:=352) (j:=267809) (t:=704) (window (cap:=272471) (l:=267457) (n:=352) clean got267457)
    (union (l:=267809) (n:=352) (j:=268161) (t:=352) (window (cap:=272471) (l:=267809) (n:=352) clean got267809)
    (window (cap:=272471) (l:=268161) (n:=352) clean got268161) (by decide)) (by decide))
    (union (l:=268513) (n:=704) (j:=269217) (t:=704) (union (l:=268513) (n:=352) (j:=268865) (t:=352) (window (cap:=272471) (l:=268513) (n:=352) clean got268513)
    (window (cap:=272471) (l:=268865) (n:=352) clean got268865) (by decide))
    (union (l:=269217) (n:=352) (j:=269569) (t:=352) (window (cap:=272471) (l:=269217) (n:=352) clean got269217)
    (window (cap:=272471) (l:=269569) (n:=352) clean got269569) (by decide)) (by decide)) (by decide))
    (union (l:=269921) (n:=1408) (j:=271329) (t:=1143) (union (l:=269921) (n:=704) (j:=270625) (t:=704) (union (l:=269921) (n:=352) (j:=270273) (t:=352) (window (cap:=272471) (l:=269921) (n:=352) clean got269921)
    (window (cap:=272471) (l:=270273) (n:=352) clean got270273) (by decide))
    (union (l:=270625) (n:=352) (j:=270977) (t:=352) (window (cap:=272471) (l:=270625) (n:=352) clean got270625)
    (window (cap:=272471) (l:=270977) (n:=352) clean got270977) (by decide)) (by decide))
    (union (l:=271329) (n:=704) (j:=272033) (t:=439) (union (l:=271329) (n:=352) (j:=271681) (t:=352) (window (cap:=272471) (l:=271329) (n:=352) clean got271329)
    (window (cap:=272471) (l:=271681) (n:=352) clean got271681) (by decide))
    (union (l:=272033) (n:=352) (j:=272385) (t:=87) (window (cap:=272471) (l:=272033) (n:=352) clean got272033)
    (window (cap:=272471) (l:=272385) (n:=87) clean got272385) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk262529
