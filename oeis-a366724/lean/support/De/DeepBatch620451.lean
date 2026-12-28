import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got620451 : cover rest 379549 620451 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got620703 : cover rest 379549 620703 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got620955 : cover rest 379549 620955 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got621207 : cover rest 379549 621207 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got621459 : cover rest 379549 621459 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got621711 : cover rest 379549 621711 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got621963 : cover rest 379549 621963 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got622215 : cover rest 379549 622215 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got622467 : cover rest 379549 622467 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got622719 : cover rest 379549 622719 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got622971 : cover rest 379549 622971 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got623223 : cover rest 379549 623223 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got623475 : cover rest 379549 623475 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got623727 : cover rest 379549 623727 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got623979 : cover rest 379549 623979 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got624231 : cover rest 379549 624231 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got624483 : cover rest 379549 624483 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got624735 : cover rest 379549 624735 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got624987 : cover rest 379549 624987 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got625239 : cover rest 379549 625239 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got625491 : cover rest 379549 625491 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got625743 : cover rest 379549 625743 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got625995 : cover rest 379549 625995 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got626247 : cover rest 379549 626247 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got626499 : cover rest 379549 626499 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got626751 : cover rest 379549 626751 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got627003 : cover rest 379549 627003 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got627255 : cover rest 379549 627255 252=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got627507 : cover rest 379549 627507 57=true := by decide +kernel

theorem chunk620451 : Safe 620451 7113 :=
  (union (l:=620451) (n:=3528) (j:=623979) (t:=3585) (union (l:=620451) (n:=1764) (j:=622215) (t:=1764) (union (l:=620451) (n:=756) (j:=621207) (t:=1008) (union (l:=620451) (n:=252) (j:=620703) (t:=504) (window (cap:=379549) (l:=620451) (n:=252) clean got620451)
    (union (l:=620703) (n:=252) (j:=620955) (t:=252) (window (cap:=379549) (l:=620703) (n:=252) clean got620703)
    (window (cap:=379549) (l:=620955) (n:=252) clean got620955) (by decide)) (by decide))
    (union (l:=621207) (n:=504) (j:=621711) (t:=504) (union (l:=621207) (n:=252) (j:=621459) (t:=252) (window (cap:=379549) (l:=621207) (n:=252) clean got621207)
    (window (cap:=379549) (l:=621459) (n:=252) clean got621459) (by decide))
    (union (l:=621711) (n:=252) (j:=621963) (t:=252) (window (cap:=379549) (l:=621711) (n:=252) clean got621711)
    (window (cap:=379549) (l:=621963) (n:=252) clean got621963) (by decide)) (by decide)) (by decide))
    (union (l:=622215) (n:=756) (j:=622971) (t:=1008) (union (l:=622215) (n:=252) (j:=622467) (t:=504) (window (cap:=379549) (l:=622215) (n:=252) clean got622215)
    (union (l:=622467) (n:=252) (j:=622719) (t:=252) (window (cap:=379549) (l:=622467) (n:=252) clean got622467)
    (window (cap:=379549) (l:=622719) (n:=252) clean got622719) (by decide)) (by decide))
    (union (l:=622971) (n:=504) (j:=623475) (t:=504) (union (l:=622971) (n:=252) (j:=623223) (t:=252) (window (cap:=379549) (l:=622971) (n:=252) clean got622971)
    (window (cap:=379549) (l:=623223) (n:=252) clean got623223) (by decide))
    (union (l:=623475) (n:=252) (j:=623727) (t:=252) (window (cap:=379549) (l:=623475) (n:=252) clean got623475)
    (window (cap:=379549) (l:=623727) (n:=252) clean got623727) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=623979) (n:=1764) (j:=625743) (t:=1821) (union (l:=623979) (n:=756) (j:=624735) (t:=1008) (union (l:=623979) (n:=252) (j:=624231) (t:=504) (window (cap:=379549) (l:=623979) (n:=252) clean got623979)
    (union (l:=624231) (n:=252) (j:=624483) (t:=252) (window (cap:=379549) (l:=624231) (n:=252) clean got624231)
    (window (cap:=379549) (l:=624483) (n:=252) clean got624483) (by decide)) (by decide))
    (union (l:=624735) (n:=504) (j:=625239) (t:=504) (union (l:=624735) (n:=252) (j:=624987) (t:=252) (window (cap:=379549) (l:=624735) (n:=252) clean got624735)
    (window (cap:=379549) (l:=624987) (n:=252) clean got624987) (by decide))
    (union (l:=625239) (n:=252) (j:=625491) (t:=252) (window (cap:=379549) (l:=625239) (n:=252) clean got625239)
    (window (cap:=379549) (l:=625491) (n:=252) clean got625491) (by decide)) (by decide)) (by decide))
    (union (l:=625743) (n:=1008) (j:=626751) (t:=813) (union (l:=625743) (n:=504) (j:=626247) (t:=504) (union (l:=625743) (n:=252) (j:=625995) (t:=252) (window (cap:=379549) (l:=625743) (n:=252) clean got625743)
    (window (cap:=379549) (l:=625995) (n:=252) clean got625995) (by decide))
    (union (l:=626247) (n:=252) (j:=626499) (t:=252) (window (cap:=379549) (l:=626247) (n:=252) clean got626247)
    (window (cap:=379549) (l:=626499) (n:=252) clean got626499) (by decide)) (by decide))
    (union (l:=626751) (n:=504) (j:=627255) (t:=309) (union (l:=626751) (n:=252) (j:=627003) (t:=252) (window (cap:=379549) (l:=626751) (n:=252) clean got626751)
    (window (cap:=379549) (l:=627003) (n:=252) clean got627003) (by decide))
    (union (l:=627255) (n:=252) (j:=627507) (t:=57) (window (cap:=379549) (l:=627255) (n:=252) clean got627255)
    (window (cap:=379549) (l:=627507) (n:=57) clean got627507) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk620451
