import CycleRise
import CycleR19

namespace A366724.Bay.Cycle.CloseA3

def f0p19 : Rule := ⟨⟨1,1,0⟩,0x0⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf0p19 : Fits (Goal.line 1 1 0) 3 f0p19 :=
  Fits.project vrA3p19 (by decide +kernel)

def group0 : Family := [f0p19]
theorem usable0 : Complete (Goal.line 1 1 0) 3 group0 := (add passf0p19 (nil (Goal.line 1 1 0) 3))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage0 : Tracks (Goal.line 1 1 0) 3 1 [] :=
  Tracks.step (k:=1) (unit (Goal.line 1 1 0) 3) usable0 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits (Goal.line 1 1 0) 3 x m :=
  Tracks.end_game stage0 e s

end A366724.Bay.Cycle.CloseA3

#print axioms A366724.Bay.Cycle.CloseA3.done
