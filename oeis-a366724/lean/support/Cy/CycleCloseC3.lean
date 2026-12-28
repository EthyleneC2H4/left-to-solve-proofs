import CycleRise
import CycleR13
import CycleR163
import CycleR31
import CycleR379
import CycleR19
import CycleR277
import CycleR307
import CycleR271
import CycleR283
import CycleR103
import CycleR97
import CycleR79
import CycleR43

namespace A366724.Bay.Cycle.CloseC3

def group1 : Family := []
theorem usable1 : Complete (Goal.line 1 7 0) 3 group1 := (nil (Goal.line 1 7 0) 3)

def cases1 : Cases := [
  (0,0),(0,1),(1,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks (Goal.line 1 7 0) 3 2 cases1 :=
  Tracks.step (k:=2) (unit (Goal.line 1 7 0) 3) usable1 (by decide +kernel)

def f2p13 : Rule := ⟨⟨4,1,0⟩,0xb⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p13 : Fits (Goal.line 1 7 0) 3 f2p13 :=
  Fits.project vrC3p13 (by decide +kernel)

def f2p163 : Rule := ⟨⟨4,1,3⟩,0xd⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p163 : Fits (Goal.line 1 7 0) 3 f2p163 :=
  Fits.project vrC3p163 (by decide +kernel)

def group2 : Family := [f2p13,f2p163]
theorem usable2 : Complete (Goal.line 1 7 0) 3 group2 := (add passf2p13 (add passf2p163 (nil (Goal.line 1 7 0) 3)))

def cases2 : Cases := [
  (0,0),(0,2),(0,1),(1,2),(3,0),(1,1),
  (1,3),(3,1),(3,3)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks (Goal.line 1 7 0) 3 4 cases2 :=
  Tracks.step (k:=2) stage1 usable2 (by decide +kernel)

def f3p13 : Rule := ⟨⟨12,1,0⟩,0x138⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p13 : Fits (Goal.line 1 7 0) 3 f3p13 :=
  Fits.project vrC3p13 (by decide +kernel)

def f3p163 : Rule := ⟨⟨12,1,3⟩,0x9c⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p163 : Fits (Goal.line 1 7 0) 3 f3p163 :=
  Fits.project vrC3p163 (by decide +kernel)

def f3p31 : Rule := ⟨⟨12,1,11⟩,0x5d3⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p31 : Fits (Goal.line 1 7 0) 3 f3p31 :=
  Fits.project vrC3p31 (by decide +kernel)

def f3p379 : Rule := ⟨⟨12,3,0⟩,0xffefeffff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p379 : Fits (Goal.line 1 7 0) 3 f3p379 :=
  Fits.project vrC3p379 (by decide +kernel)

def group3 : Family := [f3p13,f3p163,f3p31,f3p379]
theorem usable3 : Complete (Goal.line 1 7 0) 3 group3 := (add passf3p13 (add passf3p163 (add passf3p31 (add passf3p379 (nil (Goal.line 1 7 0) 3)))))

def cases3 : Cases := [
  (4,0),(4,8),(8,2),(8,10),(4,9),(3,8),
  (5,7),(5,11)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage3 : Tracks (Goal.line 1 7 0) 3 12 cases3 :=
  Tracks.step (k:=3) stage2 usable3 (by decide +kernel)

def f4p379 : Rule := ⟨⟨60,3,48⟩,0x13ad28640198d5696c0072e0de412065278043da00200⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p379 : Fits (Goal.line 1 7 0) 3 f4p379 :=
  Fits.project vrC3p379 (by decide +kernel)

def f4p19 : Rule := ⟨⟨5,1,2⟩,0x6⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p19 : Fits (Goal.line 1 7 0) 3 f4p19 :=
  Fits.project vrC3p19 (by decide +kernel)

def f4p277 : Rule := ⟨⟨30,1,29⟩,0x178ed3ea⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p277 : Fits (Goal.line 1 7 0) 3 f4p277 :=
  Fits.project vrC3p277 (by decide +kernel)

def f4p307 : Rule := ⟨⟨30,2,25⟩,0xff9f7fffdfed6ff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p307 : Fits (Goal.line 1 7 0) 3 f4p307 :=
  Fits.project vrC3p307 (by decide +kernel)

def f4p271 : Rule := ⟨⟨60,1,13⟩,0xdf6ffffffdfee7f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p271 : Fits (Goal.line 1 7 0) 3 f4p271 :=
  Fits.project vrC3p271 (by decide +kernel)

def f4p283 : Rule := ⟨⟨20,1,15⟩,0xfff7f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p283 : Fits (Goal.line 1 7 0) 3 f4p283 :=
  Fits.project vrC3p283 (by decide +kernel)

def group4 : Family := [f4p379,f4p19,f4p277,f4p307,f4p271,f4p283]
theorem usable4 : Complete (Goal.line 1 7 0) 3 group4 := (add passf4p379 (add passf4p19 (add passf4p277 (add passf4p307 (add passf4p271 (add passf4p283 (nil (Goal.line 1 7 0) 3)))))))

def cases4 : Cases := [
  (16,8),(16,20),(8,2),(8,14),(20,26),(20,38),
  (32,50),(44,26),(56,50),(56,58),(4,9),(28,9),
  (39,44),(51,20),(41,43),(5,23),(29,11),(53,47)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage4 : Tracks (Goal.line 1 7 0) 3 60 cases4 :=
  Tracks.step (k:=5) stage3 usable4 (by decide +kernel)

def f5p103 : Rule := ⟨⟨14,1,1⟩,0x3201⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p103 : Fits (Goal.line 1 7 0) 3 f5p103 :=
  Fits.project vrC3p103 (by decide +kernel)

def f5p283 : Rule := ⟨⟨140,1,55⟩,0x50060c02020148c107fc57446480852800⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p283 : Fits (Goal.line 1 7 0) 3 f5p283 :=
  Fits.project vrC3p283 (by decide +kernel)

def f5p97 : Rule := ⟨⟨4,21,0⟩,0x213c0704607d40bc1a582⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p97 : Fits (Goal.line 1 7 0) 3 f5p97 :=
  Fits.project vrC3p97 (by decide +kernel)

def f5p79 : Rule := ⟨⟨10,7,6⟩,0x18f181198a5809bd02⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p79 : Fits (Goal.line 1 7 0) 3 f5p79 :=
  Fits.project vrC3p79 (by decide +kernel)

def group5 : Family := [f5p103,f5p283,f5p97,f5p79]
theorem usable5 : Complete (Goal.line 1 7 0) 3 group5 := (add passf5p103 (add passf5p283 (add passf5p97 (add passf5p79 (nil (Goal.line 1 7 0) 3)))))

def cases5 : Cases := [
  (68,2),(248,2),(80,338),(176,298),(148,309),(113,167)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage5 : Tracks (Goal.line 1 7 0) 3 420 cases5 :=
  Tracks.step (k:=7) stage4 usable5 (by decide +kernel)

def f6p43 : Rule := ⟨⟨25,1,11⟩,0x602f04⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p43 : Fits (Goal.line 1 7 0) 3 f6p43 :=
  Fits.project vrC3p43 (by decide +kernel)

def f6p307 : Rule := ⟨⟨150,2,25⟩,0x820c03804e581cf74865848a2059a86c88281a408441995890901814002792020211880122b⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p307 : Fits (Goal.line 1 7 0) 3 f6p307 :=
  Fits.project vrC3p307 (by decide +kernel)

def f6p271 : Rule := ⟨⟨300,1,73⟩,0xc622914c9818e10cd081f9085a4048074c3094c46845754005c83bc8c8040201006c407203b⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p271 : Fits (Goal.line 1 7 0) 3 f6p271 :=
  Fits.project vrC3p271 (by decide +kernel)

def group6 : Family := [f6p43,f6p307,f6p271]
theorem usable6 : Complete (Goal.line 1 7 0) 3 group6 := (add passf6p43 (add passf6p307 (add passf6p271 (nil (Goal.line 1 7 0) 3))))

def cases6 : Cases := [
  (176,1978),(1436,718),(953,587)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage6 : Tracks (Goal.line 1 7 0) 3 2100 cases6 :=
  Tracks.step (k:=5) stage5 usable6 (by decide +kernel)

def f7p163 : Rule := ⟨⟨24,1,15⟩,0x1c080⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p163 : Fits (Goal.line 1 7 0) 3 f7p163 :=
  Fits.project vrC3p163 (by decide +kernel)

def group7 : Family := [f7p163]
theorem usable7 : Complete (Goal.line 1 7 0) 3 group7 := (add passf7p163 (nil (Goal.line 1 7 0) 3))

def cases7 : Cases := [
  (176,1978),(2276,4078),(1436,718),(3536,2818),(953,587),(3053,2687)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage7 : Tracks (Goal.line 1 7 0) 3 4200 cases7 :=
  Tracks.step (k:=2) stage6 usable7 (by decide +kernel)

def f8p31 : Rule := ⟨⟨36,1,35⟩,0x900c3510⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p31 : Fits (Goal.line 1 7 0) 3 f8p31 :=
  Fits.project vrC3p31 (by decide +kernel)

def f8p277 : Rule := ⟨⟨90,1,89⟩,0x100292c84639060860e03e0⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p277 : Fits (Goal.line 1 7 0) 3 f8p277 :=
  Fits.project vrC3p277 (by decide +kernel)

def group8 : Family := [f8p31,f8p277]
theorem usable8 : Complete (Goal.line 1 7 0) 3 group8 := (add passf8p31 (add passf8p277 (nil (Goal.line 1 7 0) 3)))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage8 : Tracks (Goal.line 1 7 0) 3 12600 [] :=
  Tracks.step (k:=3) stage7 usable8 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits (Goal.line 1 7 0) 3 x m :=
  Tracks.end_game stage8 e s

end A366724.Bay.Cycle.CloseC3

#print axioms A366724.Bay.Cycle.CloseC3.done
