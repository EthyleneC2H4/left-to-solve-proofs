import CycleRise
import CycleR31
import CycleR5
import CycleR61
import CycleR151
import CycleR13
import CycleR101
import CycleR131
import CycleR2441
import CycleR3571
import CycleR331
import CycleR1181
import CycleR1511
import CycleR211

namespace A366724.Bay.Cycle.Closem5

def group1 : Family := []
theorem usable1 : Complete (Goal.line 0 1 0) 5 group1 := (nil (Goal.line 0 1 0) 5)

def cases1 : Cases := [
  (0,0),(0,1),(1,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks (Goal.line 0 1 0) 5 2 cases1 :=
  Tracks.step (k:=2) (unit (Goal.line 0 1 0) 5) usable1 (by decide +kernel)

def f2p31 : Rule := ⟨⟨4,1,3⟩,0x7⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p31 : Fits (Goal.line 0 1 0) 5 f2p31 :=
  Fits.project vrm5p31 (by decide +kernel)

def group2 : Family := [f2p31]
theorem usable2 : Complete (Goal.line 0 1 0) 5 group2 := (add passf2p31 (nil (Goal.line 0 1 0) 5))

def cases2 : Cases := [
  (0,0),(0,2),(2,0),(2,2),(0,3),(2,1),
  (1,0),(3,2),(1,1),(1,3),(3,1),(3,3)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks (Goal.line 0 1 0) 5 4 cases2 :=
  Tracks.step (k:=2) stage1 usable2 (by decide +kernel)

def f3p31 : Rule := ⟨⟨12,1,11⟩,0x476⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p31 : Fits (Goal.line 0 1 0) 5 f3p31 :=
  Fits.project vrm5p31 (by decide +kernel)

def f3p5 : Rule := ⟨⟨6,1,3⟩,0x2f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p5 : Fits (Goal.line 0 1 0) 5 f3p5 :=
  Fits.project vrm5p5 (by decide +kernel)

def f3p61 : Rule := ⟨⟨2,3,0⟩,0x3d⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p61 : Fits (Goal.line 0 1 0) 5 f3p61 :=
  Fits.project vrm5p61 (by decide +kernel)

def f3p151 : Rule := ⟨⟨12,1,4⟩,0xf9f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p151 : Fits (Goal.line 0 1 0) 5 f3p151 :=
  Fits.project vrm5p151 (by decide +kernel)

def f3p13 : Rule := ⟨⟨12,1,0⟩,0xffb⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p13 : Fits (Goal.line 0 1 0) 5 f3p13 :=
  Fits.project vrm5p13 (by decide +kernel)

def group3 : Family := [f3p31,f3p5,f3p61,f3p151,f3p13]
theorem usable3 : Complete (Goal.line 0 1 0) 5 group3 := (add passf3p31 (add passf3p5 (add passf3p61 (add passf3p151 (add passf3p13 (nil (Goal.line 0 1 0) 5))))))

def cases3 : Cases := [
  (0,8),(8,4),(0,2),(0,6),(0,10),(8,2),
  (8,6),(8,10),(6,4),(6,8),(6,2),(0,7),
  (0,11),(4,3),(4,11),(8,3),(8,7),(6,1),
  (6,5),(10,9),(1,8),(5,4),(9,4),(3,2),
  (3,10),(7,2),(11,10),(5,1),(5,7),(5,11),
  (9,7),(3,1),(3,5),(11,1),(11,5),(3,11),
  (11,7)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage3 : Tracks (Goal.line 0 1 0) 5 12 cases3 :=
  Tracks.step (k:=3) stage2 usable3 (by decide +kernel)

def f4p101 : Rule := ⟨⟨102,1,61⟩,0x7028349010102102841800a4⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p101 : Fits (Goal.line 0 1 0) 5 f4p101 :=
  Fits.project vrm5p101 (by decide +kernel)

def f4p131 : Rule := ⟨⟨17,2,10⟩,0x22a004680⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p131 : Fits (Goal.line 0 1 0) 5 f4p131 :=
  Fits.project vrm5p131 (by decide +kernel)

def f4p2441 : Rule := ⟨⟨204,1,199⟩,0x20140972c8084665480100c617100071542165492d2b105212b⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p2441 : Fits (Goal.line 0 1 0) 5 f4p2441 :=
  Fits.project vrm5p2441 (by decide +kernel)

def f4p3571 : Rule := ⟨⟨204,3,24⟩,0x6840230905afa98e7fa0dcbcbd8518cd8aeee0fc3e830583d3ce90d638995e7856c819e14041aeebce0442c64c69b7bdf2db8f0d4832db58cd1ef72dd3587bb265dfd12ba25e82edbbd7f0a55⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p3571 : Fits (Goal.line 0 1 0) 5 f4p3571 :=
  Fits.project vrm5p3571 (by decide +kernel)

def f4p331 : Rule := ⟨⟨68,1,13⟩,0x7ffdbfffdda26e95a⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p331 : Fits (Goal.line 0 1 0) 5 f4p331 :=
  Fits.project vrm5p331 (by decide +kernel)

def f4p1181 : Rule := ⟨⟨102,1,51⟩,0x3ffff7bfffffbfe77ffffffbff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p1181 : Fits (Goal.line 0 1 0) 5 f4p1181 :=
  Fits.project vrm5p1181 (by decide +kernel)

def f4p1511 : Rule := ⟨⟨34,4,14⟩,0xefedfffdff7fff7ffffffffffffffffddf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p1511 : Fits (Goal.line 0 1 0) 5 f4p1511 :=
  Fits.project vrm5p1511 (by decide +kernel)

def group4 : Family := [f4p101,f4p131,f4p2441,f4p3571,f4p331,f4p1181,f4p1511]
theorem usable4 : Complete (Goal.line 0 1 0) 5 group4 := (add passf4p101 (add passf4p131 (add passf4p2441 (add passf4p3571 (add passf4p331 (add passf4p1181 (add passf4p1511 (nil (Goal.line 0 1 0) 5))))))))

def cases4 : Cases := [
  (48,104),(60,188),(168,128),(104,16),(128,136),(48,2),
  (96,38),(168,26),(192,150),(0,46),(36,118),(48,142),
  (192,82),(80,122),(32,162),(152,138),(164,174),(188,90),
  (200,30),(30,196),(90,184),(102,148),(138,16),(150,40),
  (198,140),(24,127),(96,19),(168,31),(144,131),(28,87),
  (100,99),(160,195),(52,203),(172,23),(184,143),(8,63),
  (176,15),(104,91),(116,7),(188,67),(78,77),(130,45),
  (202,201),(49,80),(97,20),(173,28),(105,100),(177,136),
  (87,50),(151,182),(71,130),(131,190),(101,1),(137,203),
  (93,103),(171,169),(75,5),(123,77),(159,173),(195,29),
  (35,101),(59,137),(87,179),(159,71),(195,23),(203,103)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage4 : Tracks (Goal.line 0 1 0) 5 204 cases4 :=
  Tracks.step (k:=17) stage3 usable4 (by decide +kernel)

def f5p61 : Rule := ⟨⟨22,3,12⟩,0x12200082412044400⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p61 : Fits (Goal.line 0 1 0) 5 f5p61 :=
  Fits.project vrm5p61 (by decide +kernel)

def f5p1181 : Rule := ⟨⟨1122,1,867⟩,0x200282080022b20021811a4010a68c0260000008080b280020042892005005204411100200100142040001818001010c8006228001041035040540282a0c0288028980025002311800fc284242100008008420a000c20030000015108ad1022801102001a00111d0008200010c0223d4a001053001088a23080009116334e180094010491a491e00120801000⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p1181 : Fits (Goal.line 0 1 0) 5 f5p1181 :=
  Fits.project vrm5p1181 (by decide +kernel)

def f5p151 : Rule := ⟨⟨132,1,4⟩,0x80140b402004480914300010492084000⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p151 : Fits (Goal.line 0 1 0) 5 f5p151 :=
  Fits.project vrm5p151 (by decide +kernel)

def f5p1511 : Rule := ⟨⟨374,4,286⟩,0x2058021081007a2100400150800018c02a2884219202129040a02022105130186010100260422c1041000960000040120408185040510e00208000414930200e20110206041b0120001934444080204408040810008209c889008010000246b044a00400400d68c4210ac200538a210028026050402400080502369844008618800048a8032831a40348862c0200c00080680400410a46514200441400e000048861188051200840043822013001000a444232894001c00450801⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p1511 : Fits (Goal.line 0 1 0) 5 f5p1511 :=
  Fits.project vrm5p1511 (by decide +kernel)

def f5p211 : Rule := ⟨⟨66,1,49⟩,0x10ee4fe994472f166⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p211 : Fits (Goal.line 0 1 0) 5 f5p211 :=
  Fits.project vrm5p211 (by decide +kernel)

def group5 : Family := [f5p61,f5p1181,f5p151,f5p1511,f5p211]
theorem usable5 : Complete (Goal.line 0 1 0) 5 group5 := (add passf5p61 (add passf5p1181 (add passf5p151 (add passf5p1511 (add passf5p211 (nil (Goal.line 0 1 0) 5))))))

def cases5 : Cases := [
  (234,1216),(1938,1780),(1120,2139),(1347,1709)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage5 : Tracks (Goal.line 0 1 0) 5 2244 cases5 :=
  Tracks.step (k:=11) stage4 usable5 (by decide +kernel)

def f6p31 : Rule := ⟨⟨36,1,35⟩,0x16040420⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p31 : Fits (Goal.line 0 1 0) 5 f6p31 :=
  Fits.project vrm5p31 (by decide +kernel)

def f6p3571 : Rule := ⟨⟨612,3,432⟩,0x28400100048d08840c0090a42880084000c8a0400e80010343048002209012288083720483c900400400a4600683883008010c000000000004a10258804484bd01108d802840b42002040090c6104028190230024809600001a6024804004444088681a01101a800610085078540018c0004000aa800002020848252412400f410d400800c1800800001400008610600408200211019409a80080020ca088c06970100480812419e0023a24a0089329360250014002405040184221821002a20449d102825880441b061080504083011000102210c5110718024084028000402a082d380000⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p3571 : Fits (Goal.line 0 1 0) 5 f6p3571 :=
  Fits.project vrm5p3571 (by decide +kernel)

def f6p211 : Rule := ⟨⟨198,1,49⟩,0x820b6904000210640b11082001c90010042078094400b060⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p211 : Fits (Goal.line 0 1 0) 5 f6p211 :=
  Fits.project vrm5p211 (by decide +kernel)

def group6 : Family := [f6p31,f6p3571,f6p211]
theorem usable6 : Complete (Goal.line 0 1 0) 5 group6 := (add passf6p31 (add passf6p3571 (add passf6p211 (nil (Goal.line 0 1 0) 5))))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage6 : Tracks (Goal.line 0 1 0) 5 6732 [] :=
  Tracks.step (k:=3) stage5 usable6 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits (Goal.line 0 1 0) 5 x m :=
  Tracks.end_game stage6 e s

end A366724.Bay.Cycle.Closem5

#print axioms A366724.Bay.Cycle.Closem5.done
