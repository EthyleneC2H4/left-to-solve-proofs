import CycleRise
import CycleR13
import CycleR163
import CycleR31
import CycleR379
import CycleR19
import CycleR277
import CycleR283
import CycleR79
import CycleR103
import CycleR97
import CycleR349
import CycleR4519
import CycleR211
import CycleR61
import CycleR139
import CycleR151

namespace A366724.Bay.Cycle.CloseB3

def group1 : Family := []
theorem usable1 : Complete (Goal.line 1 5 0) 3 group1 := (nil (Goal.line 1 5 0) 3)

def cases1 : Cases := [
  (0,0),(0,1),(1,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks (Goal.line 1 5 0) 3 2 cases1 :=
  Tracks.step (k:=2) (unit (Goal.line 1 5 0) 3) usable1 (by decide +kernel)

def f2p13 : Rule := ⟨⟨4,1,0⟩,0xe⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p13 : Fits (Goal.line 1 5 0) 3 f2p13 :=
  Fits.project vrB3p13 (by decide +kernel)

def group2 : Family := [f2p13]
theorem usable2 : Complete (Goal.line 1 5 0) 3 group2 := (add passf2p13 (nil (Goal.line 1 5 0) 3))

def cases2 : Cases := [
  (2,0),(2,2),(2,1),(2,3),(1,0),(1,2),
  (3,0),(3,2),(1,1),(1,3),(3,1),(3,3)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks (Goal.line 1 5 0) 3 4 cases2 :=
  Tracks.step (k:=2) stage1 usable2 (by decide +kernel)

def f3p13 : Rule := ⟨⟨12,1,0⟩,0xc22⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p13 : Fits (Goal.line 1 5 0) 3 f3p13 :=
  Fits.project vrB3p13 (by decide +kernel)

def f3p163 : Rule := ⟨⟨12,1,3⟩,0xaaf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p163 : Fits (Goal.line 1 5 0) 3 f3p163 :=
  Fits.project vrB3p163 (by decide +kernel)

def f3p31 : Rule := ⟨⟨12,1,11⟩,0x3ff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p31 : Fits (Goal.line 1 5 0) 3 f3p31 :=
  Fits.project vrB3p31 (by decide +kernel)

def f3p379 : Rule := ⟨⟨12,3,0⟩,0xfffbb6ffa⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p379 : Fits (Goal.line 1 5 0) 3 f3p379 :=
  Fits.project vrB3p379 (by decide +kernel)

def group3 : Family := [f3p13,f3p163,f3p31,f3p379]
theorem usable3 : Complete (Goal.line 1 5 0) 3 group3 := (add passf3p13 (add passf3p163 (add passf3p31 (add passf3p379 (nil (Goal.line 1 5 0) 3)))))

def cases3 : Cases := [
  (10,5),(10,9),(10,3),(1,0),(1,4),(1,8),
  (5,0),(5,4),(5,8),(1,6),(1,10),(5,2),
  (5,10),(11,4),(11,8),(11,2),(11,6),(11,10),
  (5,3),(5,11),(11,5),(11,9)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage3 : Tracks (Goal.line 1 5 0) 3 12 cases3 :=
  Tracks.step (k:=3) stage2 usable3 (by decide +kernel)

def f4p379 : Rule := ⟨⟨60,3,48⟩,0x3e281b480b651fa060843908008a0b12e300628300ca⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p379 : Fits (Goal.line 1 5 0) 3 f4p379 :=
  Fits.project vrB3p379 (by decide +kernel)

def f4p19 : Rule := ⟨⟨5,1,2⟩,0x6⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p19 : Fits (Goal.line 1 5 0) 3 f4p19 :=
  Fits.project vrB3p19 (by decide +kernel)

def f4p277 : Rule := ⟨⟨30,1,29⟩,0x3e6fbd1a⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p277 : Fits (Goal.line 1 5 0) 3 f4p277 :=
  Fits.project vrB3p277 (by decide +kernel)

def f4p283 : Rule := ⟨⟨20,1,15⟩,0xfffd6⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p283 : Fits (Goal.line 1 5 0) 3 f4p283 :=
  Fits.project vrB3p283 (by decide +kernel)

def f4p79 : Rule := ⟨⟨10,1,8⟩,0x3bf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p79 : Fits (Goal.line 1 5 0) 3 f4p79 :=
  Fits.project vrB3p79 (by decide +kernel)

def group4 : Family := [f4p379,f4p19,f4p277,f4p283,f4p79]
theorem usable4 : Complete (Goal.line 1 5 0) 3 group4 := (add passf4p379 (add passf4p19 (add passf4p277 (add passf4p283 (add passf4p79 (nil (Goal.line 1 5 0) 3))))))

def cases4 : Cases := [
  (22,5),(58,29),(10,51),(1,0),(1,48),(13,12),
  (37,12),(49,36),(13,52),(49,16),(1,20),(13,32),
  (17,0),(41,0),(53,24),(41,40),(17,32),(29,56),
  (41,8),(53,32),(1,18),(1,30),(25,6),(37,42),
  (49,6),(49,46),(17,2),(29,26),(41,38),(5,46),
  (41,10),(11,28),(47,52),(59,16),(47,20),(47,50),
  (23,54),(47,30),(11,58),(23,22),(23,34),(47,22),
  (59,46),(41,3),(41,15),(29,11),(41,23),(47,5),
  (11,33)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage4 : Tracks (Goal.line 1 5 0) 3 60 cases4 :=
  Tracks.step (k:=5) stage3 usable4 (by decide +kernel)

def f5p103 : Rule := ⟨⟨14,1,1⟩,0x905⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p103 : Fits (Goal.line 1 5 0) 3 f5p103 :=
  Fits.project vrB3p103 (by decide +kernel)

def f5p97 : Rule := ⟨⟨4,21,0⟩,0x9051424904286301b4bd0⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p97 : Fits (Goal.line 1 5 0) 3 f5p97 :=
  Fits.project vrB3p97 (by decide +kernel)

def f5p283 : Rule := ⟨⟨140,1,55⟩,0x210d488c0641b8053256a14406400259004⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p283 : Fits (Goal.line 1 5 0) 3 f5p283 :=
  Fits.project vrB3p283 (by decide +kernel)

def f5p79 : Rule := ⟨⟨10,7,6⟩,0x8603cd8862687012⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p79 : Fits (Goal.line 1 5 0) 3 f5p79 :=
  Fits.project vrB3p79 (by decide +kernel)

def f5p349 : Rule := ⟨⟨84,1,35⟩,0x57df5eefdfedaffff5fff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p349 : Fits (Goal.line 1 5 0) 3 f5p349 :=
  Fits.project vrB3p349 (by decide +kernel)

def group5 : Family := [f5p103,f5p97,f5p283,f5p79,f5p349]
theorem usable5 : Complete (Goal.line 1 5 0) 3 group5 := (add passf5p103 (add passf5p97 (add passf5p283 (add passf5p79 (add passf5p349 (nil (Goal.line 1 5 0) 3))))))

def cases5 : Cases := [
  (262,365),(238,389),(70,291),(133,172),(17,120),(401,128),
  (149,86),(401,338),(281,15),(329,71),(41,23),(341,23),
  (47,65),(167,65),(131,93),(251,93)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage5 : Tracks (Goal.line 1 5 0) 3 420 cases5 :=
  Tracks.step (k:=7) stage4 usable5 (by decide +kernel)

def f6p31 : Rule := ⟨⟨36,1,35⟩,0x31110c0e2⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p31 : Fits (Goal.line 1 5 0) 3 f6p31 :=
  Fits.project vrB3p31 (by decide +kernel)

def f6p277 : Rule := ⟨⟨90,1,89⟩,0x864a800d08cd06060ab912⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p277 : Fits (Goal.line 1 5 0) 3 f6p277 :=
  Fits.project vrB3p277 (by decide +kernel)

def f6p4519 : Rule := ⟨⟨45,2,42⟩,0x2fffefffff9feff7fffffff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p4519 : Fits (Goal.line 1 5 0) 3 f6p4519 :=
  Fits.project vrB3p4519 (by decide +kernel)

def f6p211 : Rule := ⟨⟨18,1,13⟩,0x3ffdf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p211 : Fits (Goal.line 1 5 0) 3 f6p211 :=
  Fits.project vrB3p211 (by decide +kernel)

def group6 : Family := [f6p31,f6p277,f6p4519,f6p211]
theorem usable6 : Complete (Goal.line 1 5 0) 3 group6 := (add passf6p31 (add passf6p277 (add passf6p4519 (add passf6p211 (nil (Goal.line 1 5 0) 3)))))

def cases6 : Cases := [
  (238,809),(658,1229),(1078,389),(133,172),(401,548),(821,968),
  (1241,128),(149,926),(569,86),(989,506),(401,1178),(821,338),
  (1241,758),(329,71),(749,491),(1169,911),(41,863),(461,23),
  (881,443),(341,443),(761,863),(1181,23),(47,905),(467,65),
  (887,485),(167,485),(587,905),(1007,65)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage6 : Tracks (Goal.line 1 5 0) 3 1260 cases6 :=
  Tracks.step (k:=3) stage5 usable6 (by decide +kernel)

def f7p61 : Rule := ⟨⟨22,3,12⟩,0x20111aa0404580d07⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p61 : Fits (Goal.line 1 5 0) 3 f7p61 :=
  Fits.project vrB3p61 (by decide +kernel)

def f7p139 : Rule := ⟨⟨132,1,88⟩,0x2541c8918044c001c142050a5a4c71040⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p139 : Fits (Goal.line 1 5 0) 3 f7p139 :=
  Fits.project vrB3p139 (by decide +kernel)

def f7p151 : Rule := ⟨⟨132,1,4⟩,0x706e619d0015694991d141070e02001ab⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p151 : Fits (Goal.line 1 5 0) 3 f7p151 :=
  Fits.project vrB3p151 (by decide +kernel)

def f7p211 : Rule := ⟨⟨198,1,49⟩,0x3094200e43221d1852e080945f515cc0db343710068c334296⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p211 : Fits (Goal.line 1 5 0) 3 f7p211 :=
  Fits.project vrB3p211 (by decide +kernel)

def group7 : Family := [f7p61,f7p139,f7p151,f7p211]
theorem usable7 : Complete (Goal.line 1 5 0) 3 group7 := (add passf7p61 (add passf7p139 (add passf7p151 (add passf7p211 (nil (Goal.line 1 5 0) 3)))))

def cases7 : Cases := [
  (1307,5945),(8867,10985),(4247,7625),(10547,1325),(10547,2585),(5927,10565),
  (5927,11825),(3947,10565),(3947,11825),(6887,10985),(13187,5945),(2267,7625),
  (8567,1325),(8567,2585)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage7 : Tracks (Goal.line 1 5 0) 3 13860 cases7 :=
  Tracks.step (k:=11) stage6 usable7 (by decide +kernel)

def f8p163 : Rule := ⟨⟨24,1,15⟩,0xaa520a⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p163 : Fits (Goal.line 1 5 0) 3 f8p163 :=
  Fits.project vrB3p163 (by decide +kernel)

def f8p349 : Rule := ⟨⟨168,1,119⟩,0x57995cc7db6589eb05dcd46574eea04eca79ef5336⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p349 : Fits (Goal.line 1 5 0) 3 f8p349 :=
  Fits.project vrB3p349 (by decide +kernel)

def group8 : Family := [f8p163,f8p349]
theorem usable8 : Complete (Goal.line 1 5 0) 3 group8 := (add passf8p163 (add passf8p349 (nil (Goal.line 1 5 0) 3)))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage8 : Tracks (Goal.line 1 5 0) 3 27720 [] :=
  Tracks.step (k:=2) stage7 usable8 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits (Goal.line 1 5 0) 3 x m :=
  Tracks.end_game stage8 e s

end A366724.Bay.Cycle.CloseB3

#print axioms A366724.Bay.Cycle.CloseB3.done
