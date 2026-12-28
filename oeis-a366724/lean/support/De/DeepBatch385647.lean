import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got385647 : cover rest 392487 385647 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got385891 : cover rest 392487 385891 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got386135 : cover rest 392487 386135 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got386379 : cover rest 392487 386379 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got386623 : cover rest 392487 386623 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got386867 : cover rest 392487 386867 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got387111 : cover rest 392487 387111 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got387355 : cover rest 392487 387355 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got387599 : cover rest 392487 387599 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got387843 : cover rest 392487 387843 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got388087 : cover rest 392487 388087 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got388331 : cover rest 392487 388331 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got388575 : cover rest 392487 388575 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got388819 : cover rest 392487 388819 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got389063 : cover rest 392487 389063 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got389307 : cover rest 392487 389307 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got389551 : cover rest 392487 389551 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got389795 : cover rest 392487 389795 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got390039 : cover rest 392487 390039 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got390283 : cover rest 392487 390283 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got390527 : cover rest 392487 390527 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got390771 : cover rest 392487 390771 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got391015 : cover rest 392487 391015 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got391259 : cover rest 392487 391259 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got391503 : cover rest 392487 391503 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got391747 : cover rest 392487 391747 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got391991 : cover rest 392487 391991 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got392235 : cover rest 392487 392235 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got392479 : cover rest 392487 392479 9=true := by decide +kernel

theorem chunk385647 : Safe 385647 6841 :=
  (union (l:=385647) (n:=3416) (j:=389063) (t:=3425) (union (l:=385647) (n:=1708) (j:=387355) (t:=1708) (union (l:=385647) (n:=732) (j:=386379) (t:=976) (union (l:=385647) (n:=244) (j:=385891) (t:=488) (window (cap:=392487) (l:=385647) (n:=244) clean got385647)
    (union (l:=385891) (n:=244) (j:=386135) (t:=244) (window (cap:=392487) (l:=385891) (n:=244) clean got385891)
    (window (cap:=392487) (l:=386135) (n:=244) clean got386135) (by decide)) (by decide))
    (union (l:=386379) (n:=488) (j:=386867) (t:=488) (union (l:=386379) (n:=244) (j:=386623) (t:=244) (window (cap:=392487) (l:=386379) (n:=244) clean got386379)
    (window (cap:=392487) (l:=386623) (n:=244) clean got386623) (by decide))
    (union (l:=386867) (n:=244) (j:=387111) (t:=244) (window (cap:=392487) (l:=386867) (n:=244) clean got386867)
    (window (cap:=392487) (l:=387111) (n:=244) clean got387111) (by decide)) (by decide)) (by decide))
    (union (l:=387355) (n:=732) (j:=388087) (t:=976) (union (l:=387355) (n:=244) (j:=387599) (t:=488) (window (cap:=392487) (l:=387355) (n:=244) clean got387355)
    (union (l:=387599) (n:=244) (j:=387843) (t:=244) (window (cap:=392487) (l:=387599) (n:=244) clean got387599)
    (window (cap:=392487) (l:=387843) (n:=244) clean got387843) (by decide)) (by decide))
    (union (l:=388087) (n:=488) (j:=388575) (t:=488) (union (l:=388087) (n:=244) (j:=388331) (t:=244) (window (cap:=392487) (l:=388087) (n:=244) clean got388087)
    (window (cap:=392487) (l:=388331) (n:=244) clean got388331) (by decide))
    (union (l:=388575) (n:=244) (j:=388819) (t:=244) (window (cap:=392487) (l:=388575) (n:=244) clean got388575)
    (window (cap:=392487) (l:=388819) (n:=244) clean got388819) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=389063) (n:=1708) (j:=390771) (t:=1717) (union (l:=389063) (n:=732) (j:=389795) (t:=976) (union (l:=389063) (n:=244) (j:=389307) (t:=488) (window (cap:=392487) (l:=389063) (n:=244) clean got389063)
    (union (l:=389307) (n:=244) (j:=389551) (t:=244) (window (cap:=392487) (l:=389307) (n:=244) clean got389307)
    (window (cap:=392487) (l:=389551) (n:=244) clean got389551) (by decide)) (by decide))
    (union (l:=389795) (n:=488) (j:=390283) (t:=488) (union (l:=389795) (n:=244) (j:=390039) (t:=244) (window (cap:=392487) (l:=389795) (n:=244) clean got389795)
    (window (cap:=392487) (l:=390039) (n:=244) clean got390039) (by decide))
    (union (l:=390283) (n:=244) (j:=390527) (t:=244) (window (cap:=392487) (l:=390283) (n:=244) clean got390283)
    (window (cap:=392487) (l:=390527) (n:=244) clean got390527) (by decide)) (by decide)) (by decide))
    (union (l:=390771) (n:=976) (j:=391747) (t:=741) (union (l:=390771) (n:=488) (j:=391259) (t:=488) (union (l:=390771) (n:=244) (j:=391015) (t:=244) (window (cap:=392487) (l:=390771) (n:=244) clean got390771)
    (window (cap:=392487) (l:=391015) (n:=244) clean got391015) (by decide))
    (union (l:=391259) (n:=244) (j:=391503) (t:=244) (window (cap:=392487) (l:=391259) (n:=244) clean got391259)
    (window (cap:=392487) (l:=391503) (n:=244) clean got391503) (by decide)) (by decide))
    (union (l:=391747) (n:=488) (j:=392235) (t:=253) (union (l:=391747) (n:=244) (j:=391991) (t:=244) (window (cap:=392487) (l:=391747) (n:=244) clean got391747)
    (window (cap:=392487) (l:=391991) (n:=244) clean got391991) (by decide))
    (union (l:=392235) (n:=244) (j:=392479) (t:=9) (window (cap:=392487) (l:=392235) (n:=244) clean got392235)
    (window (cap:=392487) (l:=392479) (n:=9) clean got392479) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk385647
