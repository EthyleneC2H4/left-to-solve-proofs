import CycleRise
import CycleR23
import CycleR5

namespace A366724.Bay.Cycle.CloseB2

def f1p23 : Rule := ⟨⟨2,1,1⟩,0x1⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf1p23 : Fits (Goal.line 1 5 0) 2 f1p23 :=
  Fits.project vrB2p23 (by decide +kernel)

def group1 : Family := [f1p23]
theorem usable1 : Complete (Goal.line 1 5 0) 2 group1 := (add passf1p23 (nil (Goal.line 1 5 0) 2))

def cases1 : Cases := [
  (0,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks (Goal.line 1 5 0) 2 2 cases1 :=
  Tracks.step (k:=2) (unit (Goal.line 1 5 0) 2) usable1 (by decide +kernel)

def f2p23 : Rule := ⟨⟨6,1,3⟩,0x1⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p23 : Fits (Goal.line 1 5 0) 2 f2p23 :=
  Fits.project vrB2p23 (by decide +kernel)

def f2p5 : Rule := ⟨⟨6,1,3⟩,0x2c⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p5 : Fits (Goal.line 1 5 0) 2 f2p5 :=
  Fits.project vrB2p5 (by decide +kernel)

def group2 : Family := [f2p23,f2p5]
theorem usable2 : Complete (Goal.line 1 5 0) 2 group2 := (add passf2p23 (add passf2p5 (nil (Goal.line 1 5 0) 2)))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks (Goal.line 1 5 0) 2 6 [] :=
  Tracks.step (k:=3) stage1 usable2 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits (Goal.line 1 5 0) 2 x m :=
  Tracks.end_game stage2 e s

end A366724.Bay.Cycle.CloseB2

#print axioms A366724.Bay.Cycle.CloseB2.done
