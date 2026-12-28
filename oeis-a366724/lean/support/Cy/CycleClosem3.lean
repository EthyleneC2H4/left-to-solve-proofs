import CycleRise
import CycleR13
import CycleR31
import CycleR163
import CycleR7
import CycleR151
import CycleR139
import CycleR61
import CycleR211
import CycleR277
import CycleR19
import CycleR379
import CycleR283

namespace A366724.Bay.Cycle.Closem3

def group1 : Family := []
theorem usable1 : Complete (Goal.line 0 1 0) 3 group1 := (nil (Goal.line 0 1 0) 3)

def cases1 : Cases := [
  (0,0),(0,1),(1,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks (Goal.line 0 1 0) 3 2 cases1 :=
  Tracks.step (k:=2) (unit (Goal.line 0 1 0) 3) usable1 (by decide +kernel)

def f2p13 : Rule := ⟨⟨4,1,0⟩,0x6⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p13 : Fits (Goal.line 0 1 0) 3 f2p13 :=
  Fits.project vrm3p13 (by decide +kernel)

def group2 : Family := [f2p13]
theorem usable2 : Complete (Goal.line 0 1 0) 3 group2 := (add passf2p13 (nil (Goal.line 0 1 0) 3))

def cases2 : Cases := [
  (2,0),(2,2),(2,1),(2,3),(1,0),(1,2),
  (1,1),(1,3)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks (Goal.line 0 1 0) 3 4 cases2 :=
  Tracks.step (k:=2) stage1 usable2 (by decide +kernel)

def f3p13 : Rule := ⟨⟨12,1,0⟩,0x600⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p13 : Fits (Goal.line 0 1 0) 3 f3p13 :=
  Fits.project vrm3p13 (by decide +kernel)

def f3p31 : Rule := ⟨⟨12,1,11⟩,0xc27⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p31 : Fits (Goal.line 0 1 0) 3 f3p31 :=
  Fits.project vrm3p31 (by decide +kernel)

def f3p163 : Rule := ⟨⟨12,1,3⟩,0xa9c⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p163 : Fits (Goal.line 0 1 0) 3 f3p163 :=
  Fits.project vrm3p163 (by decide +kernel)

def group3 : Family := [f3p13,f3p31,f3p163]
theorem usable3 : Complete (Goal.line 0 1 0) 3 group3 := (add passf3p13 (add passf3p31 (add passf3p163 (nil (Goal.line 0 1 0) 3))))

def cases3 : Cases := [
  (10,10),(10,11),(9,4),(9,8),(9,10)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage3 : Tracks (Goal.line 0 1 0) 3 12 cases3 :=
  Tracks.step (k:=3) stage2 usable3 (by decide +kernel)

def f4p7 : Rule := ⟨⟨11,1,0⟩,0x104⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p7 : Fits (Goal.line 0 1 0) 3 f4p7 :=
  Fits.project vrm3p7 (by decide +kernel)

def f4p151 : Rule := ⟨⟨132,1,4⟩,0x800442ca6204a410012984c5f86c60cf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p151 : Fits (Goal.line 0 1 0) 3 f4p151 :=
  Fits.project vrm3p151 (by decide +kernel)

def f4p139 : Rule := ⟨⟨132,1,88⟩,0x149cc04982bd4112f22c89b1725902208⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p139 : Fits (Goal.line 0 1 0) 3 f4p139 :=
  Fits.project vrm3p139 (by decide +kernel)

def f4p61 : Rule := ⟨⟨22,3,12⟩,0x41c2890dc212e86d⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p61 : Fits (Goal.line 0 1 0) 3 f4p61 :=
  Fits.project vrm3p61 (by decide +kernel)

def f4p211 : Rule := ⟨⟨66,1,49⟩,0x1affdaf3eab4643f8⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p211 : Fits (Goal.line 0 1 0) 3 f4p211 :=
  Fits.project vrm3p211 (by decide +kernel)

def group4 : Family := [f4p7,f4p151,f4p139,f4p61,f4p211]
theorem usable4 : Complete (Goal.line 0 1 0) 3 group4 := (add passf4p7 (add passf4p151 (add passf4p139 (add passf4p61 (add passf4p211 (nil (Goal.line 0 1 0) 3))))))

def cases4 : Cases := [
  (129,20)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage4 : Tracks (Goal.line 0 1 0) 3 132 cases4 :=
  Tracks.step (k:=11) stage3 usable4 (by decide +kernel)

def f5p31 : Rule := ⟨⟨36,1,35⟩,0x821806c02⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p31 : Fits (Goal.line 0 1 0) 3 f5p31 :=
  Fits.project vrm3p31 (by decide +kernel)

def f5p277 : Rule := ⟨⟨18,1,17⟩,0x3dfff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p277 : Fits (Goal.line 0 1 0) 3 f5p277 :=
  Fits.project vrm3p277 (by decide +kernel)

def group5 : Family := [f5p31,f5p277]
theorem usable5 : Complete (Goal.line 0 1 0) 3 group5 := (add passf5p31 (add passf5p277 (nil (Goal.line 0 1 0) 3)))

def cases5 : Cases := [
  (129,20),(261,152),(393,284)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage5 : Tracks (Goal.line 0 1 0) 3 396 cases5 :=
  Tracks.step (k:=3) stage4 usable5 (by decide +kernel)

def f6p277 : Rule := ⟨⟨90,1,89⟩,0x2900442a46190e54a80d46a⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p277 : Fits (Goal.line 0 1 0) 3 f6p277 :=
  Fits.project vrm3p277 (by decide +kernel)

def f6p19 : Rule := ⟨⟨5,1,2⟩,0xa⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p19 : Fits (Goal.line 0 1 0) 3 f6p19 :=
  Fits.project vrm3p19 (by decide +kernel)

def f6p379 : Rule := ⟨⟨60,3,48⟩,0xc40d54845387d40bca0a921c5e8d644540018cb889a28⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p379 : Fits (Goal.line 0 1 0) 3 f6p379 :=
  Fits.project vrm3p379 (by decide +kernel)

def f6p283 : Rule := ⟨⟨20,1,15⟩,0xfefdf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p283 : Fits (Goal.line 0 1 0) 3 f6p283 :=
  Fits.project vrm3p283 (by decide +kernel)

def group6 : Family := [f6p277,f6p19,f6p379,f6p283]
theorem usable6 : Complete (Goal.line 0 1 0) 3 group6 := (add passf6p277 (add passf6p19 (add passf6p379 (add passf6p283 (nil (Goal.line 0 1 0) 3)))))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage6 : Tracks (Goal.line 0 1 0) 3 1980 [] :=
  Tracks.step (k:=5) stage5 usable6 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits (Goal.line 0 1 0) 3 x m :=
  Tracks.end_game stage6 e s

end A366724.Bay.Cycle.Closem3

#print axioms A366724.Bay.Cycle.Closem3.done
