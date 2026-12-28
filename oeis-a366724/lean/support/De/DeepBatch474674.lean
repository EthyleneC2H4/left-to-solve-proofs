import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got474674 : cover rest 480873 474674 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got474873 : cover rest 480873 474873 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got475072 : cover rest 480873 475072 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got475271 : cover rest 480873 475271 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got475470 : cover rest 480873 475470 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got475669 : cover rest 480873 475669 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got475868 : cover rest 480873 475868 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got476067 : cover rest 480873 476067 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got476266 : cover rest 480873 476266 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got476465 : cover rest 480873 476465 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got476664 : cover rest 480873 476664 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got476863 : cover rest 480873 476863 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got477062 : cover rest 480873 477062 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got477261 : cover rest 480873 477261 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got477460 : cover rest 480873 477460 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got477659 : cover rest 480873 477659 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got477858 : cover rest 480873 477858 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got478057 : cover rest 480873 478057 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got478256 : cover rest 480873 478256 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got478455 : cover rest 480873 478455 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got478654 : cover rest 480873 478654 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got478853 : cover rest 480873 478853 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got479052 : cover rest 480873 479052 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got479251 : cover rest 480873 479251 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got479450 : cover rest 480873 479450 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got479649 : cover rest 480873 479649 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got479848 : cover rest 480873 479848 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got480047 : cover rest 480873 480047 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got480246 : cover rest 480873 480246 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got480445 : cover rest 480873 480445 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got480644 : cover rest 480873 480644 199=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got480843 : cover rest 480873 480843 31=true := by decide +kernel

theorem chunk474674 : Safe 474674 6200 :=
  (union (l:=474674) (n:=3184) (j:=477858) (t:=3016) (union (l:=474674) (n:=1592) (j:=476266) (t:=1592) (union (l:=474674) (n:=796) (j:=475470) (t:=796) (union (l:=474674) (n:=398) (j:=475072) (t:=398) (union (l:=474674) (n:=199) (j:=474873) (t:=199) (window (cap:=480873) (l:=474674) (n:=199) clean got474674)
    (window (cap:=480873) (l:=474873) (n:=199) clean got474873) (by decide))
    (union (l:=475072) (n:=199) (j:=475271) (t:=199) (window (cap:=480873) (l:=475072) (n:=199) clean got475072)
    (window (cap:=480873) (l:=475271) (n:=199) clean got475271) (by decide)) (by decide))
    (union (l:=475470) (n:=398) (j:=475868) (t:=398) (union (l:=475470) (n:=199) (j:=475669) (t:=199) (window (cap:=480873) (l:=475470) (n:=199) clean got475470)
    (window (cap:=480873) (l:=475669) (n:=199) clean got475669) (by decide))
    (union (l:=475868) (n:=199) (j:=476067) (t:=199) (window (cap:=480873) (l:=475868) (n:=199) clean got475868)
    (window (cap:=480873) (l:=476067) (n:=199) clean got476067) (by decide)) (by decide)) (by decide))
    (union (l:=476266) (n:=796) (j:=477062) (t:=796) (union (l:=476266) (n:=398) (j:=476664) (t:=398) (union (l:=476266) (n:=199) (j:=476465) (t:=199) (window (cap:=480873) (l:=476266) (n:=199) clean got476266)
    (window (cap:=480873) (l:=476465) (n:=199) clean got476465) (by decide))
    (union (l:=476664) (n:=199) (j:=476863) (t:=199) (window (cap:=480873) (l:=476664) (n:=199) clean got476664)
    (window (cap:=480873) (l:=476863) (n:=199) clean got476863) (by decide)) (by decide))
    (union (l:=477062) (n:=398) (j:=477460) (t:=398) (union (l:=477062) (n:=199) (j:=477261) (t:=199) (window (cap:=480873) (l:=477062) (n:=199) clean got477062)
    (window (cap:=480873) (l:=477261) (n:=199) clean got477261) (by decide))
    (union (l:=477460) (n:=199) (j:=477659) (t:=199) (window (cap:=480873) (l:=477460) (n:=199) clean got477460)
    (window (cap:=480873) (l:=477659) (n:=199) clean got477659) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=477858) (n:=1592) (j:=479450) (t:=1424) (union (l:=477858) (n:=796) (j:=478654) (t:=796) (union (l:=477858) (n:=398) (j:=478256) (t:=398) (union (l:=477858) (n:=199) (j:=478057) (t:=199) (window (cap:=480873) (l:=477858) (n:=199) clean got477858)
    (window (cap:=480873) (l:=478057) (n:=199) clean got478057) (by decide))
    (union (l:=478256) (n:=199) (j:=478455) (t:=199) (window (cap:=480873) (l:=478256) (n:=199) clean got478256)
    (window (cap:=480873) (l:=478455) (n:=199) clean got478455) (by decide)) (by decide))
    (union (l:=478654) (n:=398) (j:=479052) (t:=398) (union (l:=478654) (n:=199) (j:=478853) (t:=199) (window (cap:=480873) (l:=478654) (n:=199) clean got478654)
    (window (cap:=480873) (l:=478853) (n:=199) clean got478853) (by decide))
    (union (l:=479052) (n:=199) (j:=479251) (t:=199) (window (cap:=480873) (l:=479052) (n:=199) clean got479052)
    (window (cap:=480873) (l:=479251) (n:=199) clean got479251) (by decide)) (by decide)) (by decide))
    (union (l:=479450) (n:=796) (j:=480246) (t:=628) (union (l:=479450) (n:=398) (j:=479848) (t:=398) (union (l:=479450) (n:=199) (j:=479649) (t:=199) (window (cap:=480873) (l:=479450) (n:=199) clean got479450)
    (window (cap:=480873) (l:=479649) (n:=199) clean got479649) (by decide))
    (union (l:=479848) (n:=199) (j:=480047) (t:=199) (window (cap:=480873) (l:=479848) (n:=199) clean got479848)
    (window (cap:=480873) (l:=480047) (n:=199) clean got480047) (by decide)) (by decide))
    (union (l:=480246) (n:=398) (j:=480644) (t:=230) (union (l:=480246) (n:=199) (j:=480445) (t:=199) (window (cap:=480873) (l:=480246) (n:=199) clean got480246)
    (window (cap:=480873) (l:=480445) (n:=199) clean got480445) (by decide))
    (union (l:=480644) (n:=199) (j:=480843) (t:=31) (window (cap:=480873) (l:=480644) (n:=199) clean got480644)
    (window (cap:=480873) (l:=480843) (n:=31) clean got480843) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk474674
