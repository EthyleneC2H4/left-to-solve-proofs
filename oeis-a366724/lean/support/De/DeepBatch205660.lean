import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got205660 : cover rest 218237 205660 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got206099 : cover rest 218237 206099 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got206538 : cover rest 218237 206538 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got206977 : cover rest 218237 206977 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got207416 : cover rest 218237 207416 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got207855 : cover rest 218237 207855 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got208294 : cover rest 218237 208294 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got208733 : cover rest 218237 208733 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got209172 : cover rest 218237 209172 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got209611 : cover rest 218237 209611 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got210050 : cover rest 218237 210050 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got210489 : cover rest 218237 210489 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got210928 : cover rest 218237 210928 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got211367 : cover rest 218237 211367 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got211806 : cover rest 218237 211806 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got212245 : cover rest 218237 212245 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got212684 : cover rest 218237 212684 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got213123 : cover rest 218237 213123 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got213562 : cover rest 218237 213562 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got214001 : cover rest 218237 214001 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got214440 : cover rest 218237 214440 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got214879 : cover rest 218237 214879 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got215318 : cover rest 218237 215318 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got215757 : cover rest 218237 215757 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got216196 : cover rest 218237 216196 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got216635 : cover rest 218237 216635 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got217074 : cover rest 218237 217074 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got217513 : cover rest 218237 217513 439=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got217952 : cover rest 218237 217952 286=true := by decide +kernel

theorem chunk205660 : Safe 205660 12578 :=
  (union (l:=205660) (n:=6146) (j:=211806) (t:=6432) (union (l:=205660) (n:=3073) (j:=208733) (t:=3073) (union (l:=205660) (n:=1317) (j:=206977) (t:=1756) (union (l:=205660) (n:=439) (j:=206099) (t:=878) (window (cap:=218237) (l:=205660) (n:=439) clean got205660)
    (union (l:=206099) (n:=439) (j:=206538) (t:=439) (window (cap:=218237) (l:=206099) (n:=439) clean got206099)
    (window (cap:=218237) (l:=206538) (n:=439) clean got206538) (by decide)) (by decide))
    (union (l:=206977) (n:=878) (j:=207855) (t:=878) (union (l:=206977) (n:=439) (j:=207416) (t:=439) (window (cap:=218237) (l:=206977) (n:=439) clean got206977)
    (window (cap:=218237) (l:=207416) (n:=439) clean got207416) (by decide))
    (union (l:=207855) (n:=439) (j:=208294) (t:=439) (window (cap:=218237) (l:=207855) (n:=439) clean got207855)
    (window (cap:=218237) (l:=208294) (n:=439) clean got208294) (by decide)) (by decide)) (by decide))
    (union (l:=208733) (n:=1317) (j:=210050) (t:=1756) (union (l:=208733) (n:=439) (j:=209172) (t:=878) (window (cap:=218237) (l:=208733) (n:=439) clean got208733)
    (union (l:=209172) (n:=439) (j:=209611) (t:=439) (window (cap:=218237) (l:=209172) (n:=439) clean got209172)
    (window (cap:=218237) (l:=209611) (n:=439) clean got209611) (by decide)) (by decide))
    (union (l:=210050) (n:=878) (j:=210928) (t:=878) (union (l:=210050) (n:=439) (j:=210489) (t:=439) (window (cap:=218237) (l:=210050) (n:=439) clean got210050)
    (window (cap:=218237) (l:=210489) (n:=439) clean got210489) (by decide))
    (union (l:=210928) (n:=439) (j:=211367) (t:=439) (window (cap:=218237) (l:=210928) (n:=439) clean got210928)
    (window (cap:=218237) (l:=211367) (n:=439) clean got211367) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=211806) (n:=3073) (j:=214879) (t:=3359) (union (l:=211806) (n:=1317) (j:=213123) (t:=1756) (union (l:=211806) (n:=439) (j:=212245) (t:=878) (window (cap:=218237) (l:=211806) (n:=439) clean got211806)
    (union (l:=212245) (n:=439) (j:=212684) (t:=439) (window (cap:=218237) (l:=212245) (n:=439) clean got212245)
    (window (cap:=218237) (l:=212684) (n:=439) clean got212684) (by decide)) (by decide))
    (union (l:=213123) (n:=878) (j:=214001) (t:=878) (union (l:=213123) (n:=439) (j:=213562) (t:=439) (window (cap:=218237) (l:=213123) (n:=439) clean got213123)
    (window (cap:=218237) (l:=213562) (n:=439) clean got213562) (by decide))
    (union (l:=214001) (n:=439) (j:=214440) (t:=439) (window (cap:=218237) (l:=214001) (n:=439) clean got214001)
    (window (cap:=218237) (l:=214440) (n:=439) clean got214440) (by decide)) (by decide)) (by decide))
    (union (l:=214879) (n:=1756) (j:=216635) (t:=1603) (union (l:=214879) (n:=878) (j:=215757) (t:=878) (union (l:=214879) (n:=439) (j:=215318) (t:=439) (window (cap:=218237) (l:=214879) (n:=439) clean got214879)
    (window (cap:=218237) (l:=215318) (n:=439) clean got215318) (by decide))
    (union (l:=215757) (n:=439) (j:=216196) (t:=439) (window (cap:=218237) (l:=215757) (n:=439) clean got215757)
    (window (cap:=218237) (l:=216196) (n:=439) clean got216196) (by decide)) (by decide))
    (union (l:=216635) (n:=878) (j:=217513) (t:=725) (union (l:=216635) (n:=439) (j:=217074) (t:=439) (window (cap:=218237) (l:=216635) (n:=439) clean got216635)
    (window (cap:=218237) (l:=217074) (n:=439) clean got217074) (by decide))
    (union (l:=217513) (n:=439) (j:=217952) (t:=286) (window (cap:=218237) (l:=217513) (n:=439) clean got217513)
    (window (cap:=218237) (l:=217952) (n:=286) clean got217952) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk205660
