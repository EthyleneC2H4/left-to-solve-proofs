import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got177790 : cover rest 192243 177790 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got178289 : cover rest 192243 178289 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got178788 : cover rest 192243 178788 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got179287 : cover rest 192243 179287 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got179786 : cover rest 192243 179786 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got180285 : cover rest 192243 180285 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got180784 : cover rest 192243 180784 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got181283 : cover rest 192243 181283 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got181782 : cover rest 192243 181782 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got182281 : cover rest 192243 182281 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got182780 : cover rest 192243 182780 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got183279 : cover rest 192243 183279 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got183778 : cover rest 192243 183778 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got184277 : cover rest 192243 184277 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got184776 : cover rest 192243 184776 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got185275 : cover rest 192243 185275 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got185774 : cover rest 192243 185774 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got186273 : cover rest 192243 186273 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got186772 : cover rest 192243 186772 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got187271 : cover rest 192243 187271 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got187770 : cover rest 192243 187770 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got188269 : cover rest 192243 188269 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got188768 : cover rest 192243 188768 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got189267 : cover rest 192243 189267 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got189766 : cover rest 192243 189766 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got190265 : cover rest 192243 190265 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got190764 : cover rest 192243 190764 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got191263 : cover rest 192243 191263 499=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got191762 : cover rest 192243 191762 482=true := by decide +kernel

theorem chunk177790 : Safe 177790 14454 :=
  (union (l:=177790) (n:=6986) (j:=184776) (t:=7468) (union (l:=177790) (n:=3493) (j:=181283) (t:=3493) (union (l:=177790) (n:=1497) (j:=179287) (t:=1996) (union (l:=177790) (n:=499) (j:=178289) (t:=998) (window (cap:=192243) (l:=177790) (n:=499) clean got177790)
    (union (l:=178289) (n:=499) (j:=178788) (t:=499) (window (cap:=192243) (l:=178289) (n:=499) clean got178289)
    (window (cap:=192243) (l:=178788) (n:=499) clean got178788) (by decide)) (by decide))
    (union (l:=179287) (n:=998) (j:=180285) (t:=998) (union (l:=179287) (n:=499) (j:=179786) (t:=499) (window (cap:=192243) (l:=179287) (n:=499) clean got179287)
    (window (cap:=192243) (l:=179786) (n:=499) clean got179786) (by decide))
    (union (l:=180285) (n:=499) (j:=180784) (t:=499) (window (cap:=192243) (l:=180285) (n:=499) clean got180285)
    (window (cap:=192243) (l:=180784) (n:=499) clean got180784) (by decide)) (by decide)) (by decide))
    (union (l:=181283) (n:=1497) (j:=182780) (t:=1996) (union (l:=181283) (n:=499) (j:=181782) (t:=998) (window (cap:=192243) (l:=181283) (n:=499) clean got181283)
    (union (l:=181782) (n:=499) (j:=182281) (t:=499) (window (cap:=192243) (l:=181782) (n:=499) clean got181782)
    (window (cap:=192243) (l:=182281) (n:=499) clean got182281) (by decide)) (by decide))
    (union (l:=182780) (n:=998) (j:=183778) (t:=998) (union (l:=182780) (n:=499) (j:=183279) (t:=499) (window (cap:=192243) (l:=182780) (n:=499) clean got182780)
    (window (cap:=192243) (l:=183279) (n:=499) clean got183279) (by decide))
    (union (l:=183778) (n:=499) (j:=184277) (t:=499) (window (cap:=192243) (l:=183778) (n:=499) clean got183778)
    (window (cap:=192243) (l:=184277) (n:=499) clean got184277) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=184776) (n:=3493) (j:=188269) (t:=3975) (union (l:=184776) (n:=1497) (j:=186273) (t:=1996) (union (l:=184776) (n:=499) (j:=185275) (t:=998) (window (cap:=192243) (l:=184776) (n:=499) clean got184776)
    (union (l:=185275) (n:=499) (j:=185774) (t:=499) (window (cap:=192243) (l:=185275) (n:=499) clean got185275)
    (window (cap:=192243) (l:=185774) (n:=499) clean got185774) (by decide)) (by decide))
    (union (l:=186273) (n:=998) (j:=187271) (t:=998) (union (l:=186273) (n:=499) (j:=186772) (t:=499) (window (cap:=192243) (l:=186273) (n:=499) clean got186273)
    (window (cap:=192243) (l:=186772) (n:=499) clean got186772) (by decide))
    (union (l:=187271) (n:=499) (j:=187770) (t:=499) (window (cap:=192243) (l:=187271) (n:=499) clean got187271)
    (window (cap:=192243) (l:=187770) (n:=499) clean got187770) (by decide)) (by decide)) (by decide))
    (union (l:=188269) (n:=1996) (j:=190265) (t:=1979) (union (l:=188269) (n:=998) (j:=189267) (t:=998) (union (l:=188269) (n:=499) (j:=188768) (t:=499) (window (cap:=192243) (l:=188269) (n:=499) clean got188269)
    (window (cap:=192243) (l:=188768) (n:=499) clean got188768) (by decide))
    (union (l:=189267) (n:=499) (j:=189766) (t:=499) (window (cap:=192243) (l:=189267) (n:=499) clean got189267)
    (window (cap:=192243) (l:=189766) (n:=499) clean got189766) (by decide)) (by decide))
    (union (l:=190265) (n:=998) (j:=191263) (t:=981) (union (l:=190265) (n:=499) (j:=190764) (t:=499) (window (cap:=192243) (l:=190265) (n:=499) clean got190265)
    (window (cap:=192243) (l:=190764) (n:=499) clean got190764) (by decide))
    (union (l:=191263) (n:=499) (j:=191762) (t:=482) (window (cap:=192243) (l:=191263) (n:=499) clean got191263)
    (window (cap:=192243) (l:=191762) (n:=482) clean got191762) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk177790
