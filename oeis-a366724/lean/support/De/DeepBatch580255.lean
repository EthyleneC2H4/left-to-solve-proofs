import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got580255 : cover rest 419745 580255 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got580483 : cover rest 419745 580483 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got580711 : cover rest 419745 580711 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got580939 : cover rest 419745 580939 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got581167 : cover rest 419745 581167 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got581395 : cover rest 419745 581395 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got581623 : cover rest 419745 581623 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got581851 : cover rest 419745 581851 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got582079 : cover rest 419745 582079 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got582307 : cover rest 419745 582307 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got582535 : cover rest 419745 582535 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got582763 : cover rest 419745 582763 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got582991 : cover rest 419745 582991 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got583219 : cover rest 419745 583219 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got583447 : cover rest 419745 583447 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got583675 : cover rest 419745 583675 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got583903 : cover rest 419745 583903 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got584131 : cover rest 419745 584131 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got584359 : cover rest 419745 584359 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got584587 : cover rest 419745 584587 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got584815 : cover rest 419745 584815 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got585043 : cover rest 419745 585043 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got585271 : cover rest 419745 585271 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got585499 : cover rest 419745 585499 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got585727 : cover rest 419745 585727 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got585955 : cover rest 419745 585955 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got586183 : cover rest 419745 586183 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got586411 : cover rest 419745 586411 228=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got586639 : cover rest 419745 586639 48=true := by decide +kernel

theorem chunk580255 : Safe 580255 6432 :=
  (union (l:=580255) (n:=3192) (j:=583447) (t:=3240) (union (l:=580255) (n:=1596) (j:=581851) (t:=1596) (union (l:=580255) (n:=684) (j:=580939) (t:=912) (union (l:=580255) (n:=228) (j:=580483) (t:=456) (window (cap:=419745) (l:=580255) (n:=228) clean got580255)
    (union (l:=580483) (n:=228) (j:=580711) (t:=228) (window (cap:=419745) (l:=580483) (n:=228) clean got580483)
    (window (cap:=419745) (l:=580711) (n:=228) clean got580711) (by decide)) (by decide))
    (union (l:=580939) (n:=456) (j:=581395) (t:=456) (union (l:=580939) (n:=228) (j:=581167) (t:=228) (window (cap:=419745) (l:=580939) (n:=228) clean got580939)
    (window (cap:=419745) (l:=581167) (n:=228) clean got581167) (by decide))
    (union (l:=581395) (n:=228) (j:=581623) (t:=228) (window (cap:=419745) (l:=581395) (n:=228) clean got581395)
    (window (cap:=419745) (l:=581623) (n:=228) clean got581623) (by decide)) (by decide)) (by decide))
    (union (l:=581851) (n:=684) (j:=582535) (t:=912) (union (l:=581851) (n:=228) (j:=582079) (t:=456) (window (cap:=419745) (l:=581851) (n:=228) clean got581851)
    (union (l:=582079) (n:=228) (j:=582307) (t:=228) (window (cap:=419745) (l:=582079) (n:=228) clean got582079)
    (window (cap:=419745) (l:=582307) (n:=228) clean got582307) (by decide)) (by decide))
    (union (l:=582535) (n:=456) (j:=582991) (t:=456) (union (l:=582535) (n:=228) (j:=582763) (t:=228) (window (cap:=419745) (l:=582535) (n:=228) clean got582535)
    (window (cap:=419745) (l:=582763) (n:=228) clean got582763) (by decide))
    (union (l:=582991) (n:=228) (j:=583219) (t:=228) (window (cap:=419745) (l:=582991) (n:=228) clean got582991)
    (window (cap:=419745) (l:=583219) (n:=228) clean got583219) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=583447) (n:=1596) (j:=585043) (t:=1644) (union (l:=583447) (n:=684) (j:=584131) (t:=912) (union (l:=583447) (n:=228) (j:=583675) (t:=456) (window (cap:=419745) (l:=583447) (n:=228) clean got583447)
    (union (l:=583675) (n:=228) (j:=583903) (t:=228) (window (cap:=419745) (l:=583675) (n:=228) clean got583675)
    (window (cap:=419745) (l:=583903) (n:=228) clean got583903) (by decide)) (by decide))
    (union (l:=584131) (n:=456) (j:=584587) (t:=456) (union (l:=584131) (n:=228) (j:=584359) (t:=228) (window (cap:=419745) (l:=584131) (n:=228) clean got584131)
    (window (cap:=419745) (l:=584359) (n:=228) clean got584359) (by decide))
    (union (l:=584587) (n:=228) (j:=584815) (t:=228) (window (cap:=419745) (l:=584587) (n:=228) clean got584587)
    (window (cap:=419745) (l:=584815) (n:=228) clean got584815) (by decide)) (by decide)) (by decide))
    (union (l:=585043) (n:=912) (j:=585955) (t:=732) (union (l:=585043) (n:=456) (j:=585499) (t:=456) (union (l:=585043) (n:=228) (j:=585271) (t:=228) (window (cap:=419745) (l:=585043) (n:=228) clean got585043)
    (window (cap:=419745) (l:=585271) (n:=228) clean got585271) (by decide))
    (union (l:=585499) (n:=228) (j:=585727) (t:=228) (window (cap:=419745) (l:=585499) (n:=228) clean got585499)
    (window (cap:=419745) (l:=585727) (n:=228) clean got585727) (by decide)) (by decide))
    (union (l:=585955) (n:=456) (j:=586411) (t:=276) (union (l:=585955) (n:=228) (j:=586183) (t:=228) (window (cap:=419745) (l:=585955) (n:=228) clean got585955)
    (window (cap:=419745) (l:=586183) (n:=228) clean got586183) (by decide))
    (union (l:=586411) (n:=228) (j:=586639) (t:=48) (window (cap:=419745) (l:=586411) (n:=228) clean got586411)
    (window (cap:=419745) (l:=586639) (n:=48) clean got586639) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk580255
