import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got399212 : cover rest 405825 399212 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got399448 : cover rest 405825 399448 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got399684 : cover rest 405825 399684 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got399920 : cover rest 405825 399920 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got400156 : cover rest 405825 400156 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got400392 : cover rest 405825 400392 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got400628 : cover rest 405825 400628 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got400864 : cover rest 405825 400864 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got401100 : cover rest 405825 401100 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got401336 : cover rest 405825 401336 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got401572 : cover rest 405825 401572 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got401808 : cover rest 405825 401808 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got402044 : cover rest 405825 402044 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got402280 : cover rest 405825 402280 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got402516 : cover rest 405825 402516 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got402752 : cover rest 405825 402752 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got402988 : cover rest 405825 402988 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got403224 : cover rest 405825 403224 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got403460 : cover rest 405825 403460 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got403696 : cover rest 405825 403696 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got403932 : cover rest 405825 403932 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got404168 : cover rest 405825 404168 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got404404 : cover rest 405825 404404 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got404640 : cover rest 405825 404640 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got404876 : cover rest 405825 404876 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got405112 : cover rest 405825 405112 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got405348 : cover rest 405825 405348 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got405584 : cover rest 405825 405584 236=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got405820 : cover rest 405825 405820 6=true := by decide +kernel

theorem chunk399212 : Safe 399212 6614 :=
  (union (l:=399212) (n:=3304) (j:=402516) (t:=3310) (union (l:=399212) (n:=1652) (j:=400864) (t:=1652) (union (l:=399212) (n:=708) (j:=399920) (t:=944) (union (l:=399212) (n:=236) (j:=399448) (t:=472) (window (cap:=405825) (l:=399212) (n:=236) clean got399212)
    (union (l:=399448) (n:=236) (j:=399684) (t:=236) (window (cap:=405825) (l:=399448) (n:=236) clean got399448)
    (window (cap:=405825) (l:=399684) (n:=236) clean got399684) (by decide)) (by decide))
    (union (l:=399920) (n:=472) (j:=400392) (t:=472) (union (l:=399920) (n:=236) (j:=400156) (t:=236) (window (cap:=405825) (l:=399920) (n:=236) clean got399920)
    (window (cap:=405825) (l:=400156) (n:=236) clean got400156) (by decide))
    (union (l:=400392) (n:=236) (j:=400628) (t:=236) (window (cap:=405825) (l:=400392) (n:=236) clean got400392)
    (window (cap:=405825) (l:=400628) (n:=236) clean got400628) (by decide)) (by decide)) (by decide))
    (union (l:=400864) (n:=708) (j:=401572) (t:=944) (union (l:=400864) (n:=236) (j:=401100) (t:=472) (window (cap:=405825) (l:=400864) (n:=236) clean got400864)
    (union (l:=401100) (n:=236) (j:=401336) (t:=236) (window (cap:=405825) (l:=401100) (n:=236) clean got401100)
    (window (cap:=405825) (l:=401336) (n:=236) clean got401336) (by decide)) (by decide))
    (union (l:=401572) (n:=472) (j:=402044) (t:=472) (union (l:=401572) (n:=236) (j:=401808) (t:=236) (window (cap:=405825) (l:=401572) (n:=236) clean got401572)
    (window (cap:=405825) (l:=401808) (n:=236) clean got401808) (by decide))
    (union (l:=402044) (n:=236) (j:=402280) (t:=236) (window (cap:=405825) (l:=402044) (n:=236) clean got402044)
    (window (cap:=405825) (l:=402280) (n:=236) clean got402280) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=402516) (n:=1652) (j:=404168) (t:=1658) (union (l:=402516) (n:=708) (j:=403224) (t:=944) (union (l:=402516) (n:=236) (j:=402752) (t:=472) (window (cap:=405825) (l:=402516) (n:=236) clean got402516)
    (union (l:=402752) (n:=236) (j:=402988) (t:=236) (window (cap:=405825) (l:=402752) (n:=236) clean got402752)
    (window (cap:=405825) (l:=402988) (n:=236) clean got402988) (by decide)) (by decide))
    (union (l:=403224) (n:=472) (j:=403696) (t:=472) (union (l:=403224) (n:=236) (j:=403460) (t:=236) (window (cap:=405825) (l:=403224) (n:=236) clean got403224)
    (window (cap:=405825) (l:=403460) (n:=236) clean got403460) (by decide))
    (union (l:=403696) (n:=236) (j:=403932) (t:=236) (window (cap:=405825) (l:=403696) (n:=236) clean got403696)
    (window (cap:=405825) (l:=403932) (n:=236) clean got403932) (by decide)) (by decide)) (by decide))
    (union (l:=404168) (n:=944) (j:=405112) (t:=714) (union (l:=404168) (n:=472) (j:=404640) (t:=472) (union (l:=404168) (n:=236) (j:=404404) (t:=236) (window (cap:=405825) (l:=404168) (n:=236) clean got404168)
    (window (cap:=405825) (l:=404404) (n:=236) clean got404404) (by decide))
    (union (l:=404640) (n:=236) (j:=404876) (t:=236) (window (cap:=405825) (l:=404640) (n:=236) clean got404640)
    (window (cap:=405825) (l:=404876) (n:=236) clean got404876) (by decide)) (by decide))
    (union (l:=405112) (n:=472) (j:=405584) (t:=242) (union (l:=405112) (n:=236) (j:=405348) (t:=236) (window (cap:=405825) (l:=405112) (n:=236) clean got405112)
    (window (cap:=405825) (l:=405348) (n:=236) clean got405348) (by decide))
    (union (l:=405584) (n:=236) (j:=405820) (t:=6) (window (cap:=405825) (l:=405584) (n:=236) clean got405584)
    (window (cap:=405825) (l:=405820) (n:=6) clean got405820) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk399212
