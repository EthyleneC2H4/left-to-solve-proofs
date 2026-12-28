import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page197 : ℕ := 0xc0000810800a8002411448bb2c000001a08048a0020082b2f82a204c9164200820148c0000080084c201a0080c800101280163c49814001002008d000900404013b08410020844601808004200412478000150940211405c40a56044001c982001040058f126050004008023400240101004ec210400821118060200108010491e0000542500845017102958110007260800410300002042002a0009045122ecb00000068201228008020acbe0a881324590802080523000002002130806802032000404a
def roots197 : Roots := [(18, 93), (76, 152), (104, 148)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone197p0 : sweep 197 page197 roots197 0 65=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone197p1 : sweep 197 page197 roots197 65 66=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone197p2 : sweep 197 page197 roots197 131 66=true := by decide +kernel

theorem book197 : Book 197 page197 :=
  success (combine (k:=197) (check_zone zone197p0) (combine (k:=132) (check_zone zone197p1) (check_zone zone197p2) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=18) (t:=93) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=76) (t:=152) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=104) (t:=148) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 197))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book197
