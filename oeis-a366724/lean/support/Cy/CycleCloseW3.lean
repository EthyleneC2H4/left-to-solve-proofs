import CycleRise
import CycleR13
import CycleR31
import CycleR5
import CycleR97
import CycleR163
import CycleR379
import CycleR19
import CycleR277
import CycleR29
import CycleR103
import CycleR79
import CycleR4567

namespace A366724.Bay.Cycle.CloseW3

def group1 : Family := []
theorem usable1 : Complete Goal.date 3 group1 := (nil Goal.date 3)

def cases1 : Cases := [
  (0,0),(0,1),(1,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks Goal.date 3 2 cases1 :=
  Tracks.step (k:=2) (unit Goal.date 3) usable1 (by decide +kernel)

def group2 : Family := []
theorem usable2 : Complete Goal.date 3 group2 := (nil Goal.date 3)

def cases2 : Cases := [
  (0,0),(0,2),(2,0),(2,2),(0,1),(0,3),
  (2,1),(2,3),(1,0),(1,2),(3,0),(3,2),
  (1,1),(1,3),(3,1),(3,3)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks Goal.date 3 4 cases2 :=
  Tracks.step (k:=2) stage1 usable2 (by decide +kernel)

def f3p13 : Rule := ⟨⟨12,1,0⟩,0x6c1⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p13 : Fits Goal.date 3 f3p13 :=
  Fits.project vrW3p13 (by decide +kernel)

def f3p31 : Rule := ⟨⟨12,1,11⟩,0x97c⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p31 : Fits Goal.date 3 f3p31 :=
  Fits.project vrW3p31 (by decide +kernel)

def f3p5 : Rule := ⟨⟨6,1,3⟩,0x2f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p5 : Fits Goal.date 3 f3p5 :=
  Fits.project vrW3p5 (by decide +kernel)

def f3p97 : Rule := ⟨⟨4,3,0⟩,0xfdf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p97 : Fits Goal.date 3 f3p97 :=
  Fits.project vrW3p97 (by decide +kernel)

def f3p163 : Rule := ⟨⟨12,1,3⟩,0xf7f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p163 : Fits Goal.date 3 f3p163 :=
  Fits.project vrW3p163 (by decide +kernel)

def f3p379 : Rule := ⟨⟨12,3,0⟩,0xfffffedff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p379 : Fits Goal.date 3 f3p379 :=
  Fits.project vrW3p379 (by decide +kernel)

def group3 : Family := [f3p13,f3p31,f3p5,f3p97,f3p163,f3p379]
theorem usable3 : Complete Goal.date 3 group3 := (add passf3p13 (add passf3p31 (add passf3p5 (add passf3p97 (add passf3p163 (add passf3p379 (nil Goal.date 3)))))))

def cases3 : Cases := [
  (0,8),(0,6),(6,0),(6,4),(6,2),(6,10),
  (0,9),(6,1),(10,5),(6,3),(6,7),(7,2),
  (9,5)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage3 : Tracks Goal.date 3 12 cases3 :=
  Tracks.step (k:=3) stage2 usable3 (by decide +kernel)

def f4p163 : Rule := ⟨⟨24,1,15⟩,0x76fa10⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p163 : Fits Goal.date 3 f4p163 :=
  Fits.project vrW3p163 (by decide +kernel)

def group4 : Family := [f4p163]
theorem usable4 : Complete Goal.date 3 group4 := (add passf4p163 (nil Goal.date 3))

def cases4 : Cases := [
  (0,20),(12,8),(0,6),(12,18),(6,12),(18,0),
  (6,4),(18,16),(6,2),(18,14),(6,10),(18,22),
  (0,9),(12,21),(6,1),(6,13),(18,1),(18,13),
  (10,5),(22,17),(6,15),(18,3),(6,7),(18,19),
  (7,2),(19,14),(9,5),(21,17)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage4 : Tracks Goal.date 3 24 cases4 :=
  Tracks.step (k:=2) stage3 usable4 (by decide +kernel)

def f5p379 : Rule := ⟨⟨60,3,48⟩,0x952302e9da52d28db082009429876a5019a5028413144⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p379 : Fits Goal.date 3 f5p379 :=
  Fits.project vrW3p379 (by decide +kernel)

def f5p19 : Rule := ⟨⟨5,1,2⟩,0x9⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p19 : Fits Goal.date 3 f5p19 :=
  Fits.project vrW3p19 (by decide +kernel)

def f5p277 : Rule := ⟨⟨30,1,29⟩,0x317ef5fe⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p277 : Fits Goal.date 3 f5p277 :=
  Fits.project vrW3p277 (by decide +kernel)

def f5p29 : Rule := ⟨⟨5,2,3⟩,0x3bf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p29 : Fits Goal.date 3 f5p29 :=
  Fits.project vrW3p29 (by decide +kernel)

def group5 : Family := [f5p379,f5p19,f5p277,f5p29]
theorem usable5 : Complete Goal.date 3 group5 := (add passf5p379 (add passf5p19 (add passf5p277 (add passf5p29 (nil Goal.date 3)))))

def cases5 : Cases := [
  (24,92),(72,44),(12,104),(84,32),(24,78),(24,102),
  (48,30),(72,54),(96,102),(12,114),(36,42),(84,18),
  (84,42),(108,90),(54,12),(102,84),(42,24),(114,72),
  (6,76),(66,16),(30,50),(54,2),(102,74),(102,98),
  (42,14),(42,38),(90,110),(114,62),(6,106),(66,46),
  (24,33),(48,105),(72,9),(12,69),(84,93),(108,45),
  (34,77),(94,17),(102,39),(42,99),(31,2),(91,62),
  (33,5),(57,53),(81,77),(21,17),(93,65),(117,113)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage5 : Tracks Goal.date 3 120 cases5 :=
  Tracks.step (k:=5) stage4 usable5 (by decide +kernel)

def f6p103 : Rule := ⟨⟨14,1,1⟩,0x32⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p103 : Fits Goal.date 3 f6p103 :=
  Fits.project vrW3p103 (by decide +kernel)

def f6p79 : Rule := ⟨⟨10,7,6⟩,0x200847268000b0207⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p79 : Fits Goal.date 3 f6p79 :=
  Fits.project vrW3p79 (by decide +kernel)

def f6p97 : Rule := ⟨⟨4,21,0⟩,0x40a1d271208561fa03305⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p97 : Fits Goal.date 3 f6p97 :=
  Fits.project vrW3p97 (by decide +kernel)

def group6 : Family := [f6p103,f6p79,f6p97]
theorem usable6 : Complete Goal.date 3 group6 := (add passf6p103 (add passf6p79 (add passf6p97 (nil Goal.date 3))))

def cases6 : Cases := [
  (144,812),(564,392),(144,462),(456,822),(816,462),(36,402),
  (396,42),(564,42),(774,252),(354,672),(270,770),(774,602),
  (822,554),(402,134),(690,350),(354,182),(274,77),(754,77),
  (334,497),(694,497),(417,413),(801,197),(381,617),(837,833)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage6 : Tracks Goal.date 3 840 cases6 :=
  Tracks.step (k:=7) stage5 usable6 (by decide +kernel)

def f7p31 : Rule := ⟨⟨36,1,35⟩,0x90005c020⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p31 : Fits Goal.date 3 f7p31 :=
  Fits.project vrW3p31 (by decide +kernel)

def f7p277 : Rule := ⟨⟨90,1,89⟩,0x3100715800d8513206895b6⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p277 : Fits Goal.date 3 f7p277 :=
  Fits.project vrW3p277 (by decide +kernel)

def f7p4567 : Rule := ⟨⟨63,1,17⟩,0x5ffceebbf73b97f8⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p4567 : Fits Goal.date 3 f7p4567 :=
  Fits.project vrW3p4567 (by decide +kernel)

def group7 : Family := [f7p31,f7p277,f7p4567]
theorem usable7 : Complete Goal.date 3 group7 := (add passf7p31 (add passf7p277 (add passf7p4567 (nil Goal.date 3))))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage7 : Tracks Goal.date 3 2520 [] :=
  Tracks.step (k:=3) stage6 usable7 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits Goal.date 3 x m :=
  Tracks.end_game stage7 e s

end A366724.Bay.Cycle.CloseW3

#print axioms A366724.Bay.Cycle.CloseW3.done
