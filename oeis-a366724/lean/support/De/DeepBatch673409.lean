import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got673409 : cover rest 326591 673409 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got673702 : cover rest 326591 673702 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got673995 : cover rest 326591 673995 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got674288 : cover rest 326591 674288 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got674581 : cover rest 326591 674581 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got674874 : cover rest 326591 674874 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got675167 : cover rest 326591 675167 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got675460 : cover rest 326591 675460 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got675753 : cover rest 326591 675753 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got676046 : cover rest 326591 676046 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got676339 : cover rest 326591 676339 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got676632 : cover rest 326591 676632 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got676925 : cover rest 326591 676925 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got677218 : cover rest 326591 677218 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got677511 : cover rest 326591 677511 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got677804 : cover rest 326591 677804 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got678097 : cover rest 326591 678097 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got678390 : cover rest 326591 678390 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got678683 : cover rest 326591 678683 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got678976 : cover rest 326591 678976 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got679269 : cover rest 326591 679269 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got679562 : cover rest 326591 679562 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got679855 : cover rest 326591 679855 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got680148 : cover rest 326591 680148 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got680441 : cover rest 326591 680441 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got680734 : cover rest 326591 680734 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got681027 : cover rest 326591 681027 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got681320 : cover rest 326591 681320 293=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got681613 : cover rest 326591 681613 63=true := by decide +kernel

theorem chunk673409 : Safe 673409 8267 :=
  (union (l:=673409) (n:=4102) (j:=677511) (t:=4165) (union (l:=673409) (n:=2051) (j:=675460) (t:=2051) (union (l:=673409) (n:=879) (j:=674288) (t:=1172) (union (l:=673409) (n:=293) (j:=673702) (t:=586) (window (cap:=326591) (l:=673409) (n:=293) clean got673409)
    (union (l:=673702) (n:=293) (j:=673995) (t:=293) (window (cap:=326591) (l:=673702) (n:=293) clean got673702)
    (window (cap:=326591) (l:=673995) (n:=293) clean got673995) (by decide)) (by decide))
    (union (l:=674288) (n:=586) (j:=674874) (t:=586) (union (l:=674288) (n:=293) (j:=674581) (t:=293) (window (cap:=326591) (l:=674288) (n:=293) clean got674288)
    (window (cap:=326591) (l:=674581) (n:=293) clean got674581) (by decide))
    (union (l:=674874) (n:=293) (j:=675167) (t:=293) (window (cap:=326591) (l:=674874) (n:=293) clean got674874)
    (window (cap:=326591) (l:=675167) (n:=293) clean got675167) (by decide)) (by decide)) (by decide))
    (union (l:=675460) (n:=879) (j:=676339) (t:=1172) (union (l:=675460) (n:=293) (j:=675753) (t:=586) (window (cap:=326591) (l:=675460) (n:=293) clean got675460)
    (union (l:=675753) (n:=293) (j:=676046) (t:=293) (window (cap:=326591) (l:=675753) (n:=293) clean got675753)
    (window (cap:=326591) (l:=676046) (n:=293) clean got676046) (by decide)) (by decide))
    (union (l:=676339) (n:=586) (j:=676925) (t:=586) (union (l:=676339) (n:=293) (j:=676632) (t:=293) (window (cap:=326591) (l:=676339) (n:=293) clean got676339)
    (window (cap:=326591) (l:=676632) (n:=293) clean got676632) (by decide))
    (union (l:=676925) (n:=293) (j:=677218) (t:=293) (window (cap:=326591) (l:=676925) (n:=293) clean got676925)
    (window (cap:=326591) (l:=677218) (n:=293) clean got677218) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=677511) (n:=2051) (j:=679562) (t:=2114) (union (l:=677511) (n:=879) (j:=678390) (t:=1172) (union (l:=677511) (n:=293) (j:=677804) (t:=586) (window (cap:=326591) (l:=677511) (n:=293) clean got677511)
    (union (l:=677804) (n:=293) (j:=678097) (t:=293) (window (cap:=326591) (l:=677804) (n:=293) clean got677804)
    (window (cap:=326591) (l:=678097) (n:=293) clean got678097) (by decide)) (by decide))
    (union (l:=678390) (n:=586) (j:=678976) (t:=586) (union (l:=678390) (n:=293) (j:=678683) (t:=293) (window (cap:=326591) (l:=678390) (n:=293) clean got678390)
    (window (cap:=326591) (l:=678683) (n:=293) clean got678683) (by decide))
    (union (l:=678976) (n:=293) (j:=679269) (t:=293) (window (cap:=326591) (l:=678976) (n:=293) clean got678976)
    (window (cap:=326591) (l:=679269) (n:=293) clean got679269) (by decide)) (by decide)) (by decide))
    (union (l:=679562) (n:=1172) (j:=680734) (t:=942) (union (l:=679562) (n:=586) (j:=680148) (t:=586) (union (l:=679562) (n:=293) (j:=679855) (t:=293) (window (cap:=326591) (l:=679562) (n:=293) clean got679562)
    (window (cap:=326591) (l:=679855) (n:=293) clean got679855) (by decide))
    (union (l:=680148) (n:=293) (j:=680441) (t:=293) (window (cap:=326591) (l:=680148) (n:=293) clean got680148)
    (window (cap:=326591) (l:=680441) (n:=293) clean got680441) (by decide)) (by decide))
    (union (l:=680734) (n:=586) (j:=681320) (t:=356) (union (l:=680734) (n:=293) (j:=681027) (t:=293) (window (cap:=326591) (l:=680734) (n:=293) clean got680734)
    (window (cap:=326591) (l:=681027) (n:=293) clean got681027) (by decide))
    (union (l:=681320) (n:=293) (j:=681613) (t:=63) (window (cap:=326591) (l:=681320) (n:=293) clean got681320)
    (window (cap:=326591) (l:=681613) (n:=63) clean got681613) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk673409
