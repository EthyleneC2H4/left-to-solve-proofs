import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got462274 : cover rest 468473 462274 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got462478 : cover rest 468473 462478 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got462682 : cover rest 468473 462682 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got462886 : cover rest 468473 462886 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got463090 : cover rest 468473 463090 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got463294 : cover rest 468473 463294 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got463498 : cover rest 468473 463498 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got463702 : cover rest 468473 463702 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got463906 : cover rest 468473 463906 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got464110 : cover rest 468473 464110 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got464314 : cover rest 468473 464314 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got464518 : cover rest 468473 464518 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got464722 : cover rest 468473 464722 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got464926 : cover rest 468473 464926 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got465130 : cover rest 468473 465130 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got465334 : cover rest 468473 465334 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got465538 : cover rest 468473 465538 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got465742 : cover rest 468473 465742 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got465946 : cover rest 468473 465946 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got466150 : cover rest 468473 466150 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got466354 : cover rest 468473 466354 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got466558 : cover rest 468473 466558 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got466762 : cover rest 468473 466762 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got466966 : cover rest 468473 466966 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got467170 : cover rest 468473 467170 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got467374 : cover rest 468473 467374 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got467578 : cover rest 468473 467578 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got467782 : cover rest 468473 467782 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got467986 : cover rest 468473 467986 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got468190 : cover rest 468473 468190 204=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got468394 : cover rest 468473 468394 80=true := by decide +kernel

theorem chunk462274 : Safe 462274 6200 :=
  (union (l:=462274) (n:=3060) (j:=465334) (t:=3140) (union (l:=462274) (n:=1428) (j:=463702) (t:=1632) (union (l:=462274) (n:=612) (j:=462886) (t:=816) (union (l:=462274) (n:=204) (j:=462478) (t:=408) (window (cap:=468473) (l:=462274) (n:=204) clean got462274)
    (union (l:=462478) (n:=204) (j:=462682) (t:=204) (window (cap:=468473) (l:=462478) (n:=204) clean got462478)
    (window (cap:=468473) (l:=462682) (n:=204) clean got462682) (by decide)) (by decide))
    (union (l:=462886) (n:=408) (j:=463294) (t:=408) (union (l:=462886) (n:=204) (j:=463090) (t:=204) (window (cap:=468473) (l:=462886) (n:=204) clean got462886)
    (window (cap:=468473) (l:=463090) (n:=204) clean got463090) (by decide))
    (union (l:=463294) (n:=204) (j:=463498) (t:=204) (window (cap:=468473) (l:=463294) (n:=204) clean got463294)
    (window (cap:=468473) (l:=463498) (n:=204) clean got463498) (by decide)) (by decide)) (by decide))
    (union (l:=463702) (n:=816) (j:=464518) (t:=816) (union (l:=463702) (n:=408) (j:=464110) (t:=408) (union (l:=463702) (n:=204) (j:=463906) (t:=204) (window (cap:=468473) (l:=463702) (n:=204) clean got463702)
    (window (cap:=468473) (l:=463906) (n:=204) clean got463906) (by decide))
    (union (l:=464110) (n:=204) (j:=464314) (t:=204) (window (cap:=468473) (l:=464110) (n:=204) clean got464110)
    (window (cap:=468473) (l:=464314) (n:=204) clean got464314) (by decide)) (by decide))
    (union (l:=464518) (n:=408) (j:=464926) (t:=408) (union (l:=464518) (n:=204) (j:=464722) (t:=204) (window (cap:=468473) (l:=464518) (n:=204) clean got464518)
    (window (cap:=468473) (l:=464722) (n:=204) clean got464722) (by decide))
    (union (l:=464926) (n:=204) (j:=465130) (t:=204) (window (cap:=468473) (l:=464926) (n:=204) clean got464926)
    (window (cap:=468473) (l:=465130) (n:=204) clean got465130) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=465334) (n:=1632) (j:=466966) (t:=1508) (union (l:=465334) (n:=816) (j:=466150) (t:=816) (union (l:=465334) (n:=408) (j:=465742) (t:=408) (union (l:=465334) (n:=204) (j:=465538) (t:=204) (window (cap:=468473) (l:=465334) (n:=204) clean got465334)
    (window (cap:=468473) (l:=465538) (n:=204) clean got465538) (by decide))
    (union (l:=465742) (n:=204) (j:=465946) (t:=204) (window (cap:=468473) (l:=465742) (n:=204) clean got465742)
    (window (cap:=468473) (l:=465946) (n:=204) clean got465946) (by decide)) (by decide))
    (union (l:=466150) (n:=408) (j:=466558) (t:=408) (union (l:=466150) (n:=204) (j:=466354) (t:=204) (window (cap:=468473) (l:=466150) (n:=204) clean got466150)
    (window (cap:=468473) (l:=466354) (n:=204) clean got466354) (by decide))
    (union (l:=466558) (n:=204) (j:=466762) (t:=204) (window (cap:=468473) (l:=466558) (n:=204) clean got466558)
    (window (cap:=468473) (l:=466762) (n:=204) clean got466762) (by decide)) (by decide)) (by decide))
    (union (l:=466966) (n:=816) (j:=467782) (t:=692) (union (l:=466966) (n:=408) (j:=467374) (t:=408) (union (l:=466966) (n:=204) (j:=467170) (t:=204) (window (cap:=468473) (l:=466966) (n:=204) clean got466966)
    (window (cap:=468473) (l:=467170) (n:=204) clean got467170) (by decide))
    (union (l:=467374) (n:=204) (j:=467578) (t:=204) (window (cap:=468473) (l:=467374) (n:=204) clean got467374)
    (window (cap:=468473) (l:=467578) (n:=204) clean got467578) (by decide)) (by decide))
    (union (l:=467782) (n:=408) (j:=468190) (t:=284) (union (l:=467782) (n:=204) (j:=467986) (t:=204) (window (cap:=468473) (l:=467782) (n:=204) clean got467782)
    (window (cap:=468473) (l:=467986) (n:=204) clean got467986) (by decide))
    (union (l:=468190) (n:=204) (j:=468394) (t:=80) (window (cap:=468473) (l:=468190) (n:=204) clean got468190)
    (window (cap:=468473) (l:=468394) (n:=80) clean got468394) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk462274
