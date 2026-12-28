import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got736497 : cover rest 263503 736497 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got736861 : cover rest 263503 736861 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got737225 : cover rest 263503 737225 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got737589 : cover rest 263503 737589 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got737953 : cover rest 263503 737953 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got738317 : cover rest 263503 738317 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got738681 : cover rest 263503 738681 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got739045 : cover rest 263503 739045 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got739409 : cover rest 263503 739409 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got739773 : cover rest 263503 739773 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got740137 : cover rest 263503 740137 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got740501 : cover rest 263503 740501 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got740865 : cover rest 263503 740865 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got741229 : cover rest 263503 741229 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got741593 : cover rest 263503 741593 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got741957 : cover rest 263503 741957 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got742321 : cover rest 263503 742321 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got742685 : cover rest 263503 742685 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got743049 : cover rest 263503 743049 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got743413 : cover rest 263503 743413 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got743777 : cover rest 263503 743777 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got744141 : cover rest 263503 744141 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got744505 : cover rest 263503 744505 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got744869 : cover rest 263503 744869 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got745233 : cover rest 263503 745233 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got745597 : cover rest 263503 745597 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got745961 : cover rest 263503 745961 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got746325 : cover rest 263503 746325 364=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got746689 : cover rest 263503 746689 54=true := by decide +kernel

theorem chunk736497 : Safe 736497 10246 :=
  (union (l:=736497) (n:=5096) (j:=741593) (t:=5150) (union (l:=736497) (n:=2548) (j:=739045) (t:=2548) (union (l:=736497) (n:=1092) (j:=737589) (t:=1456) (union (l:=736497) (n:=364) (j:=736861) (t:=728) (window (cap:=263503) (l:=736497) (n:=364) clean got736497)
    (union (l:=736861) (n:=364) (j:=737225) (t:=364) (window (cap:=263503) (l:=736861) (n:=364) clean got736861)
    (window (cap:=263503) (l:=737225) (n:=364) clean got737225) (by decide)) (by decide))
    (union (l:=737589) (n:=728) (j:=738317) (t:=728) (union (l:=737589) (n:=364) (j:=737953) (t:=364) (window (cap:=263503) (l:=737589) (n:=364) clean got737589)
    (window (cap:=263503) (l:=737953) (n:=364) clean got737953) (by decide))
    (union (l:=738317) (n:=364) (j:=738681) (t:=364) (window (cap:=263503) (l:=738317) (n:=364) clean got738317)
    (window (cap:=263503) (l:=738681) (n:=364) clean got738681) (by decide)) (by decide)) (by decide))
    (union (l:=739045) (n:=1092) (j:=740137) (t:=1456) (union (l:=739045) (n:=364) (j:=739409) (t:=728) (window (cap:=263503) (l:=739045) (n:=364) clean got739045)
    (union (l:=739409) (n:=364) (j:=739773) (t:=364) (window (cap:=263503) (l:=739409) (n:=364) clean got739409)
    (window (cap:=263503) (l:=739773) (n:=364) clean got739773) (by decide)) (by decide))
    (union (l:=740137) (n:=728) (j:=740865) (t:=728) (union (l:=740137) (n:=364) (j:=740501) (t:=364) (window (cap:=263503) (l:=740137) (n:=364) clean got740137)
    (window (cap:=263503) (l:=740501) (n:=364) clean got740501) (by decide))
    (union (l:=740865) (n:=364) (j:=741229) (t:=364) (window (cap:=263503) (l:=740865) (n:=364) clean got740865)
    (window (cap:=263503) (l:=741229) (n:=364) clean got741229) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=741593) (n:=2548) (j:=744141) (t:=2602) (union (l:=741593) (n:=1092) (j:=742685) (t:=1456) (union (l:=741593) (n:=364) (j:=741957) (t:=728) (window (cap:=263503) (l:=741593) (n:=364) clean got741593)
    (union (l:=741957) (n:=364) (j:=742321) (t:=364) (window (cap:=263503) (l:=741957) (n:=364) clean got741957)
    (window (cap:=263503) (l:=742321) (n:=364) clean got742321) (by decide)) (by decide))
    (union (l:=742685) (n:=728) (j:=743413) (t:=728) (union (l:=742685) (n:=364) (j:=743049) (t:=364) (window (cap:=263503) (l:=742685) (n:=364) clean got742685)
    (window (cap:=263503) (l:=743049) (n:=364) clean got743049) (by decide))
    (union (l:=743413) (n:=364) (j:=743777) (t:=364) (window (cap:=263503) (l:=743413) (n:=364) clean got743413)
    (window (cap:=263503) (l:=743777) (n:=364) clean got743777) (by decide)) (by decide)) (by decide))
    (union (l:=744141) (n:=1456) (j:=745597) (t:=1146) (union (l:=744141) (n:=728) (j:=744869) (t:=728) (union (l:=744141) (n:=364) (j:=744505) (t:=364) (window (cap:=263503) (l:=744141) (n:=364) clean got744141)
    (window (cap:=263503) (l:=744505) (n:=364) clean got744505) (by decide))
    (union (l:=744869) (n:=364) (j:=745233) (t:=364) (window (cap:=263503) (l:=744869) (n:=364) clean got744869)
    (window (cap:=263503) (l:=745233) (n:=364) clean got745233) (by decide)) (by decide))
    (union (l:=745597) (n:=728) (j:=746325) (t:=418) (union (l:=745597) (n:=364) (j:=745961) (t:=364) (window (cap:=263503) (l:=745597) (n:=364) clean got745597)
    (window (cap:=263503) (l:=745961) (n:=364) clean got745961) (by decide))
    (union (l:=746325) (n:=364) (j:=746689) (t:=54) (window (cap:=263503) (l:=746325) (n:=364) clean got746325)
    (window (cap:=263503) (l:=746689) (n:=54) clean got746689) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk736497
