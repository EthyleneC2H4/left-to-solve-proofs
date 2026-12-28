import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got300329 : cover rest 309056 300329 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got300639 : cover rest 309056 300639 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got300949 : cover rest 309056 300949 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got301259 : cover rest 309056 301259 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got301569 : cover rest 309056 301569 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got301879 : cover rest 309056 301879 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got302189 : cover rest 309056 302189 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got302499 : cover rest 309056 302499 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got302809 : cover rest 309056 302809 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got303119 : cover rest 309056 303119 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got303429 : cover rest 309056 303429 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got303739 : cover rest 309056 303739 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got304049 : cover rest 309056 304049 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got304359 : cover rest 309056 304359 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got304669 : cover rest 309056 304669 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got304979 : cover rest 309056 304979 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got305289 : cover rest 309056 305289 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got305599 : cover rest 309056 305599 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got305909 : cover rest 309056 305909 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got306219 : cover rest 309056 306219 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got306529 : cover rest 309056 306529 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got306839 : cover rest 309056 306839 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got307149 : cover rest 309056 307149 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got307459 : cover rest 309056 307459 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got307769 : cover rest 309056 307769 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got308079 : cover rest 309056 308079 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got308389 : cover rest 309056 308389 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got308699 : cover rest 309056 308699 310=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got309009 : cover rest 309056 309009 48=true := by decide +kernel

theorem chunk300329 : Safe 300329 8728 :=
  (union (l:=300329) (n:=4340) (j:=304669) (t:=4388) (union (l:=300329) (n:=2170) (j:=302499) (t:=2170) (union (l:=300329) (n:=930) (j:=301259) (t:=1240) (union (l:=300329) (n:=310) (j:=300639) (t:=620) (window (cap:=309056) (l:=300329) (n:=310) clean got300329)
    (union (l:=300639) (n:=310) (j:=300949) (t:=310) (window (cap:=309056) (l:=300639) (n:=310) clean got300639)
    (window (cap:=309056) (l:=300949) (n:=310) clean got300949) (by decide)) (by decide))
    (union (l:=301259) (n:=620) (j:=301879) (t:=620) (union (l:=301259) (n:=310) (j:=301569) (t:=310) (window (cap:=309056) (l:=301259) (n:=310) clean got301259)
    (window (cap:=309056) (l:=301569) (n:=310) clean got301569) (by decide))
    (union (l:=301879) (n:=310) (j:=302189) (t:=310) (window (cap:=309056) (l:=301879) (n:=310) clean got301879)
    (window (cap:=309056) (l:=302189) (n:=310) clean got302189) (by decide)) (by decide)) (by decide))
    (union (l:=302499) (n:=930) (j:=303429) (t:=1240) (union (l:=302499) (n:=310) (j:=302809) (t:=620) (window (cap:=309056) (l:=302499) (n:=310) clean got302499)
    (union (l:=302809) (n:=310) (j:=303119) (t:=310) (window (cap:=309056) (l:=302809) (n:=310) clean got302809)
    (window (cap:=309056) (l:=303119) (n:=310) clean got303119) (by decide)) (by decide))
    (union (l:=303429) (n:=620) (j:=304049) (t:=620) (union (l:=303429) (n:=310) (j:=303739) (t:=310) (window (cap:=309056) (l:=303429) (n:=310) clean got303429)
    (window (cap:=309056) (l:=303739) (n:=310) clean got303739) (by decide))
    (union (l:=304049) (n:=310) (j:=304359) (t:=310) (window (cap:=309056) (l:=304049) (n:=310) clean got304049)
    (window (cap:=309056) (l:=304359) (n:=310) clean got304359) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=304669) (n:=2170) (j:=306839) (t:=2218) (union (l:=304669) (n:=930) (j:=305599) (t:=1240) (union (l:=304669) (n:=310) (j:=304979) (t:=620) (window (cap:=309056) (l:=304669) (n:=310) clean got304669)
    (union (l:=304979) (n:=310) (j:=305289) (t:=310) (window (cap:=309056) (l:=304979) (n:=310) clean got304979)
    (window (cap:=309056) (l:=305289) (n:=310) clean got305289) (by decide)) (by decide))
    (union (l:=305599) (n:=620) (j:=306219) (t:=620) (union (l:=305599) (n:=310) (j:=305909) (t:=310) (window (cap:=309056) (l:=305599) (n:=310) clean got305599)
    (window (cap:=309056) (l:=305909) (n:=310) clean got305909) (by decide))
    (union (l:=306219) (n:=310) (j:=306529) (t:=310) (window (cap:=309056) (l:=306219) (n:=310) clean got306219)
    (window (cap:=309056) (l:=306529) (n:=310) clean got306529) (by decide)) (by decide)) (by decide))
    (union (l:=306839) (n:=1240) (j:=308079) (t:=978) (union (l:=306839) (n:=620) (j:=307459) (t:=620) (union (l:=306839) (n:=310) (j:=307149) (t:=310) (window (cap:=309056) (l:=306839) (n:=310) clean got306839)
    (window (cap:=309056) (l:=307149) (n:=310) clean got307149) (by decide))
    (union (l:=307459) (n:=310) (j:=307769) (t:=310) (window (cap:=309056) (l:=307459) (n:=310) clean got307459)
    (window (cap:=309056) (l:=307769) (n:=310) clean got307769) (by decide)) (by decide))
    (union (l:=308079) (n:=620) (j:=308699) (t:=358) (union (l:=308079) (n:=310) (j:=308389) (t:=310) (window (cap:=309056) (l:=308079) (n:=310) clean got308079)
    (window (cap:=309056) (l:=308389) (n:=310) clean got308389) (by decide))
    (union (l:=308699) (n:=310) (j:=309009) (t:=48) (window (cap:=309056) (l:=308699) (n:=310) clean got308699)
    (window (cap:=309056) (l:=309009) (n:=48) clean got309009) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk300329
