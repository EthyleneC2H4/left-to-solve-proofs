import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got586687 : cover rest 413313 586687 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got586919 : cover rest 413313 586919 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got587151 : cover rest 413313 587151 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got587383 : cover rest 413313 587383 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got587615 : cover rest 413313 587615 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got587847 : cover rest 413313 587847 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got588079 : cover rest 413313 588079 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got588311 : cover rest 413313 588311 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got588543 : cover rest 413313 588543 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got588775 : cover rest 413313 588775 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got589007 : cover rest 413313 589007 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got589239 : cover rest 413313 589239 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got589471 : cover rest 413313 589471 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got589703 : cover rest 413313 589703 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got589935 : cover rest 413313 589935 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got590167 : cover rest 413313 590167 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got590399 : cover rest 413313 590399 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got590631 : cover rest 413313 590631 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got590863 : cover rest 413313 590863 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got591095 : cover rest 413313 591095 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got591327 : cover rest 413313 591327 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got591559 : cover rest 413313 591559 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got591791 : cover rest 413313 591791 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got592023 : cover rest 413313 592023 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got592255 : cover rest 413313 592255 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got592487 : cover rest 413313 592487 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got592719 : cover rest 413313 592719 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got592951 : cover rest 413313 592951 232=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got593183 : cover rest 413313 593183 36=true := by decide +kernel

theorem chunk586687 : Safe 586687 6532 :=
  (union (l:=586687) (n:=3248) (j:=589935) (t:=3284) (union (l:=586687) (n:=1624) (j:=588311) (t:=1624) (union (l:=586687) (n:=696) (j:=587383) (t:=928) (union (l:=586687) (n:=232) (j:=586919) (t:=464) (window (cap:=413313) (l:=586687) (n:=232) clean got586687)
    (union (l:=586919) (n:=232) (j:=587151) (t:=232) (window (cap:=413313) (l:=586919) (n:=232) clean got586919)
    (window (cap:=413313) (l:=587151) (n:=232) clean got587151) (by decide)) (by decide))
    (union (l:=587383) (n:=464) (j:=587847) (t:=464) (union (l:=587383) (n:=232) (j:=587615) (t:=232) (window (cap:=413313) (l:=587383) (n:=232) clean got587383)
    (window (cap:=413313) (l:=587615) (n:=232) clean got587615) (by decide))
    (union (l:=587847) (n:=232) (j:=588079) (t:=232) (window (cap:=413313) (l:=587847) (n:=232) clean got587847)
    (window (cap:=413313) (l:=588079) (n:=232) clean got588079) (by decide)) (by decide)) (by decide))
    (union (l:=588311) (n:=696) (j:=589007) (t:=928) (union (l:=588311) (n:=232) (j:=588543) (t:=464) (window (cap:=413313) (l:=588311) (n:=232) clean got588311)
    (union (l:=588543) (n:=232) (j:=588775) (t:=232) (window (cap:=413313) (l:=588543) (n:=232) clean got588543)
    (window (cap:=413313) (l:=588775) (n:=232) clean got588775) (by decide)) (by decide))
    (union (l:=589007) (n:=464) (j:=589471) (t:=464) (union (l:=589007) (n:=232) (j:=589239) (t:=232) (window (cap:=413313) (l:=589007) (n:=232) clean got589007)
    (window (cap:=413313) (l:=589239) (n:=232) clean got589239) (by decide))
    (union (l:=589471) (n:=232) (j:=589703) (t:=232) (window (cap:=413313) (l:=589471) (n:=232) clean got589471)
    (window (cap:=413313) (l:=589703) (n:=232) clean got589703) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=589935) (n:=1624) (j:=591559) (t:=1660) (union (l:=589935) (n:=696) (j:=590631) (t:=928) (union (l:=589935) (n:=232) (j:=590167) (t:=464) (window (cap:=413313) (l:=589935) (n:=232) clean got589935)
    (union (l:=590167) (n:=232) (j:=590399) (t:=232) (window (cap:=413313) (l:=590167) (n:=232) clean got590167)
    (window (cap:=413313) (l:=590399) (n:=232) clean got590399) (by decide)) (by decide))
    (union (l:=590631) (n:=464) (j:=591095) (t:=464) (union (l:=590631) (n:=232) (j:=590863) (t:=232) (window (cap:=413313) (l:=590631) (n:=232) clean got590631)
    (window (cap:=413313) (l:=590863) (n:=232) clean got590863) (by decide))
    (union (l:=591095) (n:=232) (j:=591327) (t:=232) (window (cap:=413313) (l:=591095) (n:=232) clean got591095)
    (window (cap:=413313) (l:=591327) (n:=232) clean got591327) (by decide)) (by decide)) (by decide))
    (union (l:=591559) (n:=928) (j:=592487) (t:=732) (union (l:=591559) (n:=464) (j:=592023) (t:=464) (union (l:=591559) (n:=232) (j:=591791) (t:=232) (window (cap:=413313) (l:=591559) (n:=232) clean got591559)
    (window (cap:=413313) (l:=591791) (n:=232) clean got591791) (by decide))
    (union (l:=592023) (n:=232) (j:=592255) (t:=232) (window (cap:=413313) (l:=592023) (n:=232) clean got592023)
    (window (cap:=413313) (l:=592255) (n:=232) clean got592255) (by decide)) (by decide))
    (union (l:=592487) (n:=464) (j:=592951) (t:=268) (union (l:=592487) (n:=232) (j:=592719) (t:=232) (window (cap:=413313) (l:=592487) (n:=232) clean got592487)
    (window (cap:=413313) (l:=592719) (n:=232) clean got592719) (by decide))
    (union (l:=592951) (n:=232) (j:=593183) (t:=36) (window (cap:=413313) (l:=592951) (n:=232) clean got592951)
    (window (cap:=413313) (l:=593183) (n:=36) clean got593183) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk586687
