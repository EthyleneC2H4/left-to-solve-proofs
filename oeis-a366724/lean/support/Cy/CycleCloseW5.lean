import CycleRise
import CycleR31
import CycleR521
import CycleR151
import CycleR61
import CycleR211
import CycleR101
import CycleR131
import CycleR2441
import CycleR331
import CycleR2111
import CycleR11
import CycleR191

namespace A366724.Bay.Cycle.CloseW5

def group1 : Family := []
theorem usable1 : Complete Goal.date 5 group1 := (nil Goal.date 5)

def cases1 : Cases := [
  (0,0),(0,1),(1,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks Goal.date 5 2 cases1 :=
  Tracks.step (k:=2) (unit Goal.date 5) usable1 (by decide +kernel)

def f2p31 : Rule := ⟨⟨6,1,5⟩,0x38⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p31 : Fits Goal.date 5 f2p31 :=
  Fits.project vrW5p31 (by decide +kernel)

def f2p521 : Rule := ⟨⟨6,1,1⟩,0x37⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p521 : Fits Goal.date 5 f2p521 :=
  Fits.project vrW5p521 (by decide +kernel)

def group2 : Family := [f2p31,f2p521]
theorem usable2 : Complete Goal.date 5 group2 := (add passf2p31 (add passf2p521 (nil Goal.date 5)))

def cases2 : Cases := [
  (0,2),(2,4),(4,0),(0,1),(2,3),(2,5),
  (4,1),(1,4),(3,4),(5,0),(5,2),(1,3),
  (3,5),(5,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks Goal.date 5 6 cases2 :=
  Tracks.step (k:=3) stage1 usable2 (by decide +kernel)

def f3p31 : Rule := ⟨⟨12,1,11⟩,0x438⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p31 : Fits Goal.date 5 f3p31 :=
  Fits.project vrW5p31 (by decide +kernel)

def f3p151 : Rule := ⟨⟨12,1,4⟩,0xfa7⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p151 : Fits Goal.date 5 f3p151 :=
  Fits.project vrW5p151 (by decide +kernel)

def f3p521 : Rule := ⟨⟨12,1,7⟩,0x5f5⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p521 : Fits Goal.date 5 f3p521 :=
  Fits.project vrW5p521 (by decide +kernel)

def group3 : Family := [f3p31,f3p151,f3p521]
theorem usable3 : Complete Goal.date 5 group3 := (add passf3p31 (add passf3p151 (add passf3p521 (nil Goal.date 5))))

def cases3 : Cases := [
  (0,2),(0,8),(6,2),(6,8),(8,4),(8,10),
  (10,0),(10,6),(2,9),(8,3),(2,11),(5,0),
  (11,6),(5,2),(11,8),(1,3),(1,9),(7,3),
  (7,9),(3,5),(3,11),(9,5),(9,11),(5,1),
  (5,7)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage3 : Tracks Goal.date 5 12 cases3 :=
  Tracks.step (k:=2) stage2 usable3 (by decide +kernel)

def f4p151 : Rule := ⟨⟨132,1,4⟩,0x820804080280c00000101401004022⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p151 : Fits Goal.date 5 f4p151 :=
  Fits.project vrW5p151 (by decide +kernel)

def f4p61 : Rule := ⟨⟨22,3,12⟩,0x250005280c0c040⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p61 : Fits Goal.date 5 f4p61 :=
  Fits.project vrW5p61 (by decide +kernel)

def f4p211 : Rule := ⟨⟨66,1,49⟩,0x26086e2edf982f3b7⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p211 : Fits Goal.date 5 f4p211 :=
  Fits.project vrW5p211 (by decide +kernel)

def group4 : Family := [f4p151,f4p61,f4p211]
theorem usable4 : Complete Goal.date 5 group4 := (add passf4p151 (add passf4p61 (add passf4p211 (nil Goal.date 5))))

def cases4 : Cases := [
  (2,69),(14,33),(38,93),(50,57),(62,21),(74,117),
  (86,81),(110,9),(5,85),(53,73),(65,37),(89,97),
  (5,19),(53,7),(65,103),(89,31)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage4 : Tracks Goal.date 5 132 cases4 :=
  Tracks.step (k:=11) stage3 usable4 (by decide +kernel)

def f5p31 : Rule := ⟨⟨36,1,35⟩,0x408030000⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p31 : Fits Goal.date 5 f5p31 :=
  Fits.project vrW5p31 (by decide +kernel)

def f5p211 : Rule := ⟨⟨198,1,49⟩,0x26082826c300281910000180850401c8da20042280a9800110⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p211 : Fits Goal.date 5 f5p211 :=
  Fits.project vrW5p211 (by decide +kernel)

def group5 : Family := [f5p31,f5p211]
theorem usable5 : Complete Goal.date 5 group5 := (add passf5p31 (add passf5p211 (nil Goal.date 5)))

def cases5 : Cases := [
  (2,201),(278,297),(38,93),(302,357),(314,189),(326,21),
  (206,117),(338,249),(86,213),(350,81),(110,273),(5,349),
  (185,205),(329,169),(221,97),(353,229),(5,151),(185,7),
  (329,367),(221,295),(353,31)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage5 : Tracks Goal.date 5 396 cases5 :=
  Tracks.step (k:=3) stage4 usable5 (by decide +kernel)

def f6p101 : Rule := ⟨⟨102,1,61⟩,0xa0000302010235c0000480104⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p101 : Fits Goal.date 5 f6p101 :=
  Fits.project vrW5p101 (by decide +kernel)

def f6p131 : Rule := ⟨⟨17,2,10⟩,0x280a00989⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p131 : Fits Goal.date 5 f6p131 :=
  Fits.project vrW5p131 (by decide +kernel)

def f6p2441 : Rule := ⟨⟨204,1,199⟩,0x86ee1c0824e21b5481680c2398b44908130395be4290400bd64⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p2441 : Fits Goal.date 5 f6p2441 :=
  Fits.project vrW5p2441 (by decide +kernel)

def f6p331 : Rule := ⟨⟨68,1,13⟩,0xb13edfa42b9f5796⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p331 : Fits Goal.date 5 f6p331 :=
  Fits.project vrW5p331 (by decide +kernel)

def group6 : Family := [f6p101,f6p131,f6p2441,f6p331]
theorem usable6 : Complete Goal.date 5 group6 := (add passf6p101 (add passf6p131 (add passf6p2441 (add passf6p331 (nil Goal.date 5)))))

def cases6 : Cases := [
  (5150,4557),(1070,1089),(6374,885),(1886,3129),(2294,4149),(2702,5169),
  (5354,1701),(3110,6189),(1274,4965),(3518,477),(2090,273),(3569,5101),
  (3965,5101),(2957,205),(3353,205),(1121,5713),(1517,5713),(4181,3265),
  (4577,3265),(1937,1021),(2333,1021),(401,6487),(1589,3319),(3569,1735),
  (4361,5695),(5945,151),(977,5155),(2957,3571),(3749,799),(5333,1987),
  (6521,1591),(1121,2347),(1913,6307),(3497,763),(4685,367),(5873,3931),
  (1013,4651),(2201,1483),(4181,6631),(4973,3859),(6557,5047),(1937,4387),
  (2729,1615),(4313,2803),(5501,2407),(6689,5971)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage6 : Tracks Goal.date 5 6732 cases6 :=
  Tracks.step (k:=17) stage5 usable6 (by decide +kernel)

def f7p331 : Rule := ⟨⟨68,5,65⟩,0xa50040214440408100802040c2c022080c0004e5008000208008000100008c00504000030828021811410⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p331 : Fits Goal.date 5 f7p331 :=
  Fits.project vrW5p331 (by decide +kernel)

def f7p2111 : Rule := ⟨⟨340,1,233⟩,0xa53140540f72358fe5ee42c670bb2c22f551b01cc212981d20040938308050b9e923618b49c00a16cf8⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p2111 : Fits Goal.date 5 f7p2111 :=
  Fits.project vrW5p2111 (by decide +kernel)

def f7p11 : Rule := ⟨⟨15,1,6⟩,0x1738⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p11 : Fits Goal.date 5 f7p11 :=
  Fits.project vrW5p11 (by decide +kernel)

def f7p191 : Rule := ⟨⟨10,2,5⟩,0x767d6⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p191 : Fits Goal.date 5 f7p191 :=
  Fits.project vrW5p191 (by decide +kernel)

def group7 : Family := [f7p331,f7p2111,f7p11,f7p191]
theorem usable7 : Complete Goal.date 5 group7 := (add passf7p331 (add passf7p2111 (add passf7p11 (add passf7p191 (nil Goal.date 5)))))

def cases7 : Cases := [
  (18614,11289),(14534,1089),(6374,14349),(28814,3129),(2294,4149),(9434,5169),
  (5354,28629),(16574,6189),(1274,18429),(23714,7209),(15554,20469),(401,6487),
  (3569,21931),(10301,8467),(9689,3571),(16421,23767),(6521,21787),(1121,2347),
  (28049,15811),(24881,367),(27941,24847),(4181,26827),(31109,6631),(8669,17851),
  (15401,4387),(5501,2407)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage7 : Tracks Goal.date 5 33660 cases7 :=
  Tracks.step (k:=5) stage6 usable7 (by decide +kernel)

def f8p2111 : Rule := ⟨⟨680,1,573⟩,0x253140140320018bc5cc428050bb28003050b018c20208052000093030004018a0034181490000160b000800000440c523406e422004620880422c50180140012901c00040008008010b14922200b01c00a00c58⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p2111 : Fits Goal.date 5 f8p2111 :=
  Fits.project vrW5p2111 (by decide +kernel)

def f8p2441 : Rule := ⟨⟨408,1,199⟩,0x82100800a01a148148080398a44808010301a80000000ad6486ec0c002462014080200422009049081200951642904001004⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p2441 : Fits Goal.date 5 f8p2441 :=
  Fits.project vrW5p2441 (by decide +kernel)

def group8 : Family := [f8p2111,f8p2441]
theorem usable8 : Complete Goal.date 5 group8 := (add passf8p2111 (add passf8p2441 (nil Goal.date 5)))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage8 : Tracks Goal.date 5 67320 [] :=
  Tracks.step (k:=2) stage7 usable8 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits Goal.date 5 x m :=
  Tracks.end_game stage8 e s

end A366724.Bay.Cycle.CloseW5

#print axioms A366724.Bay.Cycle.CloseW5.done
