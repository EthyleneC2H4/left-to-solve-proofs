import CycleRise
import CycleR47

namespace A366724.Bay.Cycle.CloseA2

def f0p47 : Rule := ⟨⟨1,1,0⟩,0x0⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf0p47 : Fits (Goal.line 1 1 0) 2 f0p47 :=
  Fits.project vrA2p47 (by decide +kernel)

def group0 : Family := [f0p47]
theorem usable0 : Complete (Goal.line 1 1 0) 2 group0 := (add passf0p47 (nil (Goal.line 1 1 0) 2))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage0 : Tracks (Goal.line 1 1 0) 2 1 [] :=
  Tracks.step (k:=1) (unit (Goal.line 1 1 0) 2) usable0 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits (Goal.line 1 1 0) 2 x m :=
  Tracks.end_game stage0 e s

end A366724.Bay.Cycle.CloseA2

#print axioms A366724.Bay.Cycle.CloseA2.done
