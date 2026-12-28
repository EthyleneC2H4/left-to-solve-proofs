import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got606603 : cover rest 393397 606603 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got606847 : cover rest 393397 606847 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got607091 : cover rest 393397 607091 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got607335 : cover rest 393397 607335 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got607579 : cover rest 393397 607579 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got607823 : cover rest 393397 607823 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got608067 : cover rest 393397 608067 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got608311 : cover rest 393397 608311 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got608555 : cover rest 393397 608555 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got608799 : cover rest 393397 608799 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got609043 : cover rest 393397 609043 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got609287 : cover rest 393397 609287 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got609531 : cover rest 393397 609531 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got609775 : cover rest 393397 609775 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got610019 : cover rest 393397 610019 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got610263 : cover rest 393397 610263 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got610507 : cover rest 393397 610507 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got610751 : cover rest 393397 610751 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got610995 : cover rest 393397 610995 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got611239 : cover rest 393397 611239 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got611483 : cover rest 393397 611483 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got611727 : cover rest 393397 611727 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got611971 : cover rest 393397 611971 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got612215 : cover rest 393397 612215 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got612459 : cover rest 393397 612459 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got612703 : cover rest 393397 612703 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got612947 : cover rest 393397 612947 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got613191 : cover rest 393397 613191 244=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got613435 : cover rest 393397 613435 31=true := by decide +kernel

theorem chunk606603 : Safe 606603 6863 :=
  (union (l:=606603) (n:=3416) (j:=610019) (t:=3447) (union (l:=606603) (n:=1708) (j:=608311) (t:=1708) (union (l:=606603) (n:=732) (j:=607335) (t:=976) (union (l:=606603) (n:=244) (j:=606847) (t:=488) (window (cap:=393397) (l:=606603) (n:=244) clean got606603)
    (union (l:=606847) (n:=244) (j:=607091) (t:=244) (window (cap:=393397) (l:=606847) (n:=244) clean got606847)
    (window (cap:=393397) (l:=607091) (n:=244) clean got607091) (by decide)) (by decide))
    (union (l:=607335) (n:=488) (j:=607823) (t:=488) (union (l:=607335) (n:=244) (j:=607579) (t:=244) (window (cap:=393397) (l:=607335) (n:=244) clean got607335)
    (window (cap:=393397) (l:=607579) (n:=244) clean got607579) (by decide))
    (union (l:=607823) (n:=244) (j:=608067) (t:=244) (window (cap:=393397) (l:=607823) (n:=244) clean got607823)
    (window (cap:=393397) (l:=608067) (n:=244) clean got608067) (by decide)) (by decide)) (by decide))
    (union (l:=608311) (n:=732) (j:=609043) (t:=976) (union (l:=608311) (n:=244) (j:=608555) (t:=488) (window (cap:=393397) (l:=608311) (n:=244) clean got608311)
    (union (l:=608555) (n:=244) (j:=608799) (t:=244) (window (cap:=393397) (l:=608555) (n:=244) clean got608555)
    (window (cap:=393397) (l:=608799) (n:=244) clean got608799) (by decide)) (by decide))
    (union (l:=609043) (n:=488) (j:=609531) (t:=488) (union (l:=609043) (n:=244) (j:=609287) (t:=244) (window (cap:=393397) (l:=609043) (n:=244) clean got609043)
    (window (cap:=393397) (l:=609287) (n:=244) clean got609287) (by decide))
    (union (l:=609531) (n:=244) (j:=609775) (t:=244) (window (cap:=393397) (l:=609531) (n:=244) clean got609531)
    (window (cap:=393397) (l:=609775) (n:=244) clean got609775) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=610019) (n:=1708) (j:=611727) (t:=1739) (union (l:=610019) (n:=732) (j:=610751) (t:=976) (union (l:=610019) (n:=244) (j:=610263) (t:=488) (window (cap:=393397) (l:=610019) (n:=244) clean got610019)
    (union (l:=610263) (n:=244) (j:=610507) (t:=244) (window (cap:=393397) (l:=610263) (n:=244) clean got610263)
    (window (cap:=393397) (l:=610507) (n:=244) clean got610507) (by decide)) (by decide))
    (union (l:=610751) (n:=488) (j:=611239) (t:=488) (union (l:=610751) (n:=244) (j:=610995) (t:=244) (window (cap:=393397) (l:=610751) (n:=244) clean got610751)
    (window (cap:=393397) (l:=610995) (n:=244) clean got610995) (by decide))
    (union (l:=611239) (n:=244) (j:=611483) (t:=244) (window (cap:=393397) (l:=611239) (n:=244) clean got611239)
    (window (cap:=393397) (l:=611483) (n:=244) clean got611483) (by decide)) (by decide)) (by decide))
    (union (l:=611727) (n:=976) (j:=612703) (t:=763) (union (l:=611727) (n:=488) (j:=612215) (t:=488) (union (l:=611727) (n:=244) (j:=611971) (t:=244) (window (cap:=393397) (l:=611727) (n:=244) clean got611727)
    (window (cap:=393397) (l:=611971) (n:=244) clean got611971) (by decide))
    (union (l:=612215) (n:=244) (j:=612459) (t:=244) (window (cap:=393397) (l:=612215) (n:=244) clean got612215)
    (window (cap:=393397) (l:=612459) (n:=244) clean got612459) (by decide)) (by decide))
    (union (l:=612703) (n:=488) (j:=613191) (t:=275) (union (l:=612703) (n:=244) (j:=612947) (t:=244) (window (cap:=393397) (l:=612703) (n:=244) clean got612703)
    (window (cap:=393397) (l:=612947) (n:=244) clean got612947) (by decide))
    (union (l:=613191) (n:=244) (j:=613435) (t:=31) (window (cap:=393397) (l:=613191) (n:=244) clean got613191)
    (window (cap:=393397) (l:=613435) (n:=31) clean got613435) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk606603
