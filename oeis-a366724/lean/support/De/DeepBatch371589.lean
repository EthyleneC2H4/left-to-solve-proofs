import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got371589 : cover rest 378682 371589 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got371842 : cover rest 378682 371842 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got372095 : cover rest 378682 372095 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got372348 : cover rest 378682 372348 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got372601 : cover rest 378682 372601 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got372854 : cover rest 378682 372854 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got373107 : cover rest 378682 373107 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got373360 : cover rest 378682 373360 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got373613 : cover rest 378682 373613 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got373866 : cover rest 378682 373866 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got374119 : cover rest 378682 374119 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got374372 : cover rest 378682 374372 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got374625 : cover rest 378682 374625 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got374878 : cover rest 378682 374878 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got375131 : cover rest 378682 375131 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got375384 : cover rest 378682 375384 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got375637 : cover rest 378682 375637 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got375890 : cover rest 378682 375890 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got376143 : cover rest 378682 376143 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got376396 : cover rest 378682 376396 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got376649 : cover rest 378682 376649 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got376902 : cover rest 378682 376902 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got377155 : cover rest 378682 377155 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got377408 : cover rest 378682 377408 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got377661 : cover rest 378682 377661 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got377914 : cover rest 378682 377914 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got378167 : cover rest 378682 378167 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got378420 : cover rest 378682 378420 253=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got378673 : cover rest 378682 378673 10=true := by decide +kernel

theorem chunk371589 : Safe 371589 7094 :=
  (union (l:=371589) (n:=3542) (j:=375131) (t:=3552) (union (l:=371589) (n:=1771) (j:=373360) (t:=1771) (union (l:=371589) (n:=759) (j:=372348) (t:=1012) (union (l:=371589) (n:=253) (j:=371842) (t:=506) (window (cap:=378682) (l:=371589) (n:=253) clean got371589)
    (union (l:=371842) (n:=253) (j:=372095) (t:=253) (window (cap:=378682) (l:=371842) (n:=253) clean got371842)
    (window (cap:=378682) (l:=372095) (n:=253) clean got372095) (by decide)) (by decide))
    (union (l:=372348) (n:=506) (j:=372854) (t:=506) (union (l:=372348) (n:=253) (j:=372601) (t:=253) (window (cap:=378682) (l:=372348) (n:=253) clean got372348)
    (window (cap:=378682) (l:=372601) (n:=253) clean got372601) (by decide))
    (union (l:=372854) (n:=253) (j:=373107) (t:=253) (window (cap:=378682) (l:=372854) (n:=253) clean got372854)
    (window (cap:=378682) (l:=373107) (n:=253) clean got373107) (by decide)) (by decide)) (by decide))
    (union (l:=373360) (n:=759) (j:=374119) (t:=1012) (union (l:=373360) (n:=253) (j:=373613) (t:=506) (window (cap:=378682) (l:=373360) (n:=253) clean got373360)
    (union (l:=373613) (n:=253) (j:=373866) (t:=253) (window (cap:=378682) (l:=373613) (n:=253) clean got373613)
    (window (cap:=378682) (l:=373866) (n:=253) clean got373866) (by decide)) (by decide))
    (union (l:=374119) (n:=506) (j:=374625) (t:=506) (union (l:=374119) (n:=253) (j:=374372) (t:=253) (window (cap:=378682) (l:=374119) (n:=253) clean got374119)
    (window (cap:=378682) (l:=374372) (n:=253) clean got374372) (by decide))
    (union (l:=374625) (n:=253) (j:=374878) (t:=253) (window (cap:=378682) (l:=374625) (n:=253) clean got374625)
    (window (cap:=378682) (l:=374878) (n:=253) clean got374878) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=375131) (n:=1771) (j:=376902) (t:=1781) (union (l:=375131) (n:=759) (j:=375890) (t:=1012) (union (l:=375131) (n:=253) (j:=375384) (t:=506) (window (cap:=378682) (l:=375131) (n:=253) clean got375131)
    (union (l:=375384) (n:=253) (j:=375637) (t:=253) (window (cap:=378682) (l:=375384) (n:=253) clean got375384)
    (window (cap:=378682) (l:=375637) (n:=253) clean got375637) (by decide)) (by decide))
    (union (l:=375890) (n:=506) (j:=376396) (t:=506) (union (l:=375890) (n:=253) (j:=376143) (t:=253) (window (cap:=378682) (l:=375890) (n:=253) clean got375890)
    (window (cap:=378682) (l:=376143) (n:=253) clean got376143) (by decide))
    (union (l:=376396) (n:=253) (j:=376649) (t:=253) (window (cap:=378682) (l:=376396) (n:=253) clean got376396)
    (window (cap:=378682) (l:=376649) (n:=253) clean got376649) (by decide)) (by decide)) (by decide))
    (union (l:=376902) (n:=1012) (j:=377914) (t:=769) (union (l:=376902) (n:=506) (j:=377408) (t:=506) (union (l:=376902) (n:=253) (j:=377155) (t:=253) (window (cap:=378682) (l:=376902) (n:=253) clean got376902)
    (window (cap:=378682) (l:=377155) (n:=253) clean got377155) (by decide))
    (union (l:=377408) (n:=253) (j:=377661) (t:=253) (window (cap:=378682) (l:=377408) (n:=253) clean got377408)
    (window (cap:=378682) (l:=377661) (n:=253) clean got377661) (by decide)) (by decide))
    (union (l:=377914) (n:=506) (j:=378420) (t:=263) (union (l:=377914) (n:=253) (j:=378167) (t:=253) (window (cap:=378682) (l:=377914) (n:=253) clean got377914)
    (window (cap:=378682) (l:=378167) (n:=253) clean got378167) (by decide))
    (union (l:=378420) (n:=253) (j:=378673) (t:=10) (window (cap:=378682) (l:=378420) (n:=253) clean got378420)
    (window (cap:=378682) (l:=378673) (n:=10) clean got378673) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk371589
