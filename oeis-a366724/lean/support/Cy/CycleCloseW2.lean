import CycleRise
import CycleR5
import CycleR47
import CycleR13
import CycleR23
import CycleR137
import CycleR31
import CycleR29
import CycleR19
import CycleR197
import CycleR487
import CycleR113
import CycleR97
import CycleR173
import CycleR79
import CycleR103
import CycleR349
import CycleR751
import CycleR4567
import CycleR467
import CycleR151
import CycleR139
import CycleR383
import CycleR83
import CycleR7
import CycleR4519
import CycleR43

namespace A366724.Bay.Cycle.CloseW2

def group1 : Family := []
theorem usable1 : Complete Goal.date 2 group1 := (nil Goal.date 2)

def cases1 : Cases := [
  (0,0),(0,1),(1,0),(1,1)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage1 : Tracks Goal.date 2 2 cases1 :=
  Tracks.step (k:=2) (unit Goal.date 2) usable1 (by decide +kernel)

def f2p5 : Rule := ⟨⟨6,1,3⟩,0x2c⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p5 : Fits Goal.date 2 f2p5 :=
  Fits.project vrW2p5 (by decide +kernel)

def f2p47 : Rule := ⟨⟨6,1,2⟩,0x1b⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p47 : Fits Goal.date 2 f2p47 :=
  Fits.project vrW2p47 (by decide +kernel)

def f2p13 : Rule := ⟨⟨6,1,0⟩,0x3e⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p13 : Fits Goal.date 2 f2p13 :=
  Fits.project vrW2p13 (by decide +kernel)

def f2p23 : Rule := ⟨⟨6,1,3⟩,0x1f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf2p23 : Fits Goal.date 2 f2p23 :=
  Fits.project vrW2p23 (by decide +kernel)

def group2 : Family := [f2p5,f2p47,f2p13,f2p23]
theorem usable2 : Complete Goal.date 2 group2 := (add passf2p5 (add passf2p47 (add passf2p13 (add passf2p23 (nil Goal.date 2)))))

def cases2 : Cases := [
  (2,2),(2,4),(3,0),(3,2),(5,1),(5,5)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage2 : Tracks Goal.date 2 6 cases2 :=
  Tracks.step (k:=3) stage1 usable2 (by decide +kernel)

def f3p13 : Rule := ⟨⟨12,1,0⟩,0xf22⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p13 : Fits Goal.date 2 f3p13 :=
  Fits.project vrW2p13 (by decide +kernel)

def f3p137 : Rule := ⟨⟨12,1,4⟩,0xddf⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p137 : Fits Goal.date 2 f3p137 :=
  Fits.project vrW2p137 (by decide +kernel)

def f3p31 : Rule := ⟨⟨12,1,11⟩,0xfef⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf3p31 : Fits Goal.date 2 f3p31 :=
  Fits.project vrW2p31 (by decide +kernel)

def group3 : Family := [f3p13,f3p137,f3p31]
theorem usable3 : Complete Goal.date 2 group3 := (add passf3p13 (add passf3p137 (add passf3p31 (nil Goal.date 2))))

def cases3 : Cases := [
  (8,2),(8,8),(8,10),(11,1),(5,5),(5,11),
  (11,5),(11,11)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage3 : Tracks Goal.date 2 12 cases3 :=
  Tracks.step (k:=2) stage2 usable3 (by decide +kernel)

def f4p29 : Rule := ⟨⟨5,2,3⟩,0x308⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p29 : Fits Goal.date 2 f4p29 :=
  Fits.project vrW2p29 (by decide +kernel)

def f4p19 : Rule := ⟨⟨5,1,2⟩,0x6⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p19 : Fits Goal.date 2 f4p19 :=
  Fits.project vrW2p19 (by decide +kernel)

def f4p197 : Rule := ⟨⟨30,1,7⟩,0x37feffff⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf4p197 : Fits Goal.date 2 f4p197 :=
  Fits.project vrW2p197 (by decide +kernel)

def group4 : Family := [f4p29,f4p19,f4p197]
theorem usable4 : Complete Goal.date 2 group4 := (add passf4p29 (add passf4p19 (add passf4p197 (nil Goal.date 2))))

def cases4 : Cases := [
  (56,38),(56,8),(44,46),(56,58),(11,13),(35,13),
  (47,25),(59,1),(17,5),(41,53),(17,35),(41,23),
  (11,53),(47,5),(11,23),(47,35)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage4 : Tracks Goal.date 2 60 cases4 :=
  Tracks.step (k:=5) stage3 usable4 (by decide +kernel)

def f5p137 : Rule := ⟨⟨24,1,4⟩,0xd5d8cb⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p137 : Fits Goal.date 2 f5p137 :=
  Fits.project vrW2p137 (by decide +kernel)

def f5p487 : Rule := ⟨⟨24,5,9⟩,0xffff7ffbeffffffffffbffdfefeffd⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf5p487 : Fits Goal.date 2 f5p487 :=
  Fits.project vrW2p487 (by decide +kernel)

def group5 : Family := [f5p137,f5p487]
theorem usable5 : Complete Goal.date 2 group5 := (add passf5p137 (add passf5p487 (nil Goal.date 2)))

def cases5 : Cases := [
  (56,38),(56,98),(56,8),(56,68),(44,106),(104,46),
  (56,58),(56,118),(116,58),(116,118),(11,13),(11,73),
  (71,13),(71,73),(35,13),(35,73),(95,13),(95,73),
  (47,85),(107,25),(59,1),(59,61),(119,1),(119,61),
  (77,5),(77,65),(101,53),(101,113),(77,95),(101,23),
  (101,83),(11,53),(11,113),(107,65),(11,23),(11,83),
  (107,35),(107,95)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage5 : Tracks Goal.date 2 120 cases5 :=
  Tracks.step (k:=2) stage4 usable5 (by decide +kernel)

def f6p113 : Rule := ⟨⟨3,35,1⟩,0x1d82580e923e3941a5270259ca5⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p113 : Fits Goal.date 2 f6p113 :=
  Fits.project vrW2p113 (by decide +kernel)

def f6p97 : Rule := ⟨⟨4,21,0⟩,0x14ffb67de06c0688a1117⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p97 : Fits Goal.date 2 f6p97 :=
  Fits.project vrW2p97 (by decide +kernel)

def f6p173 : Rule := ⟨⟨84,2,45⟩,0xdd5e03146ef2b571da8acf488d7aa1d66b51db3ba2⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p173 : Fits Goal.date 2 f6p173 :=
  Fits.project vrW2p173 (by decide +kernel)

def f6p79 : Rule := ⟨⟨10,7,6⟩,0x2e4e5f8c762bfbdc05⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p79 : Fits Goal.date 2 f6p79 :=
  Fits.project vrW2p79 (by decide +kernel)

def f6p103 : Rule := ⟨⟨14,1,1⟩,0x313b⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p103 : Fits Goal.date 2 f6p103 :=
  Fits.project vrW2p103 (by decide +kernel)

def f6p349 : Rule := ⟨⟨168,1,119⟩,0xeffb26bf373f7efccfffdd3efd23d9fdafef2fdafe⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf6p349 : Fits Goal.date 2 f6p349 :=
  Fits.project vrW2p349 (by decide +kernel)

def group6 : Family := [f6p113,f6p97,f6p173,f6p79,f6p103,f6p349]
theorem usable6 : Complete Goal.date 2 group6 := (add passf6p113 (add passf6p97 (add passf6p173 (add passf6p79 (add passf6p103 (add passf6p349 (nil Goal.date 2)))))))

def cases6 : Cases := [
  (524,106),(104,526),(704,526),(416,58),(176,118),(656,118),
  (656,478),(776,118),(776,478),(596,538),(236,118),(236,478),
  (356,118),(356,478),(836,478),(11,613),(11,193),(251,793),
  (491,433),(71,13),(431,613),(311,193),(311,793),(431,193),
  (671,793),(791,193),(515,613),(515,193),(755,793),(95,613),
  (95,193),(335,793),(455,193),(815,193),(815,793),(419,121),
  (479,121),(839,121)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage6 : Tracks Goal.date 2 840 cases6 :=
  Tracks.step (k:=7) stage5 usable6 (by decide +kernel)

def f7p197 : Rule := ⟨⟨90,1,37⟩,0x368a4b0b0991f37a79ca6ae⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p197 : Fits Goal.date 2 f7p197 :=
  Fits.project vrW2p197 (by decide +kernel)

def f7p751 : Rule := ⟨⟨90,4,69⟩,0xbb431edff504c3baff560b94c475538259c55c9d4684ad3f189c54b9df7c48ac2359da1b6e18f116b1c966704b⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p751 : Fits Goal.date 2 f7p751 :=
  Fits.project vrW2p751 (by decide +kernel)

def f7p31 : Rule := ⟨⟨36,1,35⟩,0x4ed5cab6f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p31 : Fits Goal.date 2 f7p31 :=
  Fits.project vrW2p31 (by decide +kernel)

def f7p4567 : Rule := ⟨⟨63,1,17⟩,0x777fffffeffdfb7f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf7p4567 : Fits Goal.date 2 f7p4567 :=
  Fits.project vrW2p4567 (by decide +kernel)

def group7 : Family := [f7p197,f7p751,f7p31,f7p4567]
theorem usable7 : Complete Goal.date 2 group7 := (add passf7p197 (add passf7p751 (add passf7p31 (add passf7p4567 (nil Goal.date 2)))))

def cases7 : Cases := [
  (524,106),(2204,946),(944,2206),(1784,1366),(704,1366),(416,58),
  (596,2218),(11,1453),(11,193),(1091,1633),(2171,1273),(911,13),
  (1271,1453),(1991,193),(1991,1633),(1271,193),(2351,1633),(1631,193),
  (515,2293),(2195,1873),(755,793),(1775,2293),(935,1873),(2015,793),
  (1295,1873),(1655,1873),(1655,793),(1259,1801),(2159,1801),(2519,1801)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage7 : Tracks Goal.date 2 2520 cases7 :=
  Tracks.step (k:=3) stage6 usable7 (by decide +kernel)

def f8p349 : Rule := ⟨⟨336,1,287⟩,0xe88b20b7323632d4cadfd5368900d9d40e2a2cdaf2e7782699153d7eec0f601c1cfd23082dabed034a1e⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p349 : Fits Goal.date 2 f8p349 :=
  Fits.project vrW2p349 (by decide +kernel)

def f8p487 : Rule := ⟨⟨48,5,9⟩,0x6dbd7f9be77779eddfa2efebfedddfefbefefbdf573affdcaea9f9efc7fd⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf8p487 : Fits Goal.date 2 f8p487 :=
  Fits.project vrW2p487 (by decide +kernel)

def group8 : Family := [f8p349,f8p487]
theorem usable8 : Complete Goal.date 2 group8 := (add passf8p349 (add passf8p487 (nil Goal.date 2)))

def cases8 : Cases := [
  (524,2626),(3044,106),(2204,946),(4724,3466),(944,4726),(3464,2206),
  (1784,3886),(4304,1366),(704,3886),(3224,1366),(416,58),(416,2578),
  (2936,58),(2936,2578),(596,2218),(3116,4738),(11,3973),(2531,1453),
  (1091,4153),(3611,1633),(2171,3793),(4691,1273),(911,13),(3431,2533),
  (1271,3973),(3791,1453),(1991,2713),(4511,193),(1991,4153),(4511,1633),
  (515,4813),(3035,2293),(755,793),(3275,3313),(1775,4813),(4295,2293),
  (1655,4393),(4175,1873),(1655,793),(4175,3313),(1259,4321),(3779,1801),
  (2159,4321),(4679,1801)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage8 : Tracks Goal.date 2 5040 cases8 :=
  Tracks.step (k:=2) stage7 usable8 (by decide +kernel)

def f9p487 : Rule := ⟨⟨96,5,57⟩,0x5a1359be06769bc4b02c73379ed49a0efca7161d62242a92acc8b043efefe1ddceb965cd1de17109a58fac5562a7d9ca6a98164463caea979cb81c5⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf9p487 : Fits Goal.date 2 f9p487 :=
  Fits.project vrW2p487 (by decide +kernel)

def group9 : Family := [f9p487]
theorem usable9 : Complete Goal.date 2 group9 := (add passf9p487 (nil Goal.date 2))

def cases9 : Cases := [
  (524,2626),(5564,7666),(3044,106),(8084,5146),(2204,946),(7244,5986),
  (4724,8506),(9764,3466),(944,9766),(5984,4726),(3464,7246),(8504,2206),
  (1784,8926),(6824,3886),(4304,6406),(9344,1366),(704,8926),(5744,3886),
  (3224,6406),(8264,1366),(416,58),(5456,5098),(416,7618),(5456,2578),
  (2936,5098),(7976,58),(2936,7618),(7976,2578),(596,7258),(5636,2218),
  (3116,4738),(8156,9778),(11,9013),(5051,3973),(2531,6493),(7571,1453),
  (1091,4153),(6131,9193),(3611,1633),(8651,6673),(2171,8833),(7211,3793),
  (4691,6313),(9731,1273),(911,5053),(5951,13),(3431,2533),(8471,7573),
  (1271,9013),(6311,3973),(3791,6493),(8831,1453),(1991,7753),(7031,2713),
  (4511,5233),(9551,193),(1991,9193),(7031,4153),(4511,6673),(9551,1633),
  (515,9853),(5555,4813),(3035,7333),(8075,2293),(755,5833),(5795,793),
  (3275,3313),(8315,8353),(1775,9853),(6815,4813),(4295,7333),(9335,2293),
  (1655,9433),(6695,4393),(4175,6913),(9215,1873),(1655,793),(6695,5833),
  (4175,8353),(9215,3313),(1259,4321),(1259,9361),(6299,4321),(6299,9361),
  (3779,1801),(3779,6841),(8819,1801),(8819,6841),(2159,4321),(2159,9361),
  (7199,4321),(7199,9361),(4679,1801),(4679,6841),(9719,1801),(9719,6841)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage9 : Tracks Goal.date 2 10080 cases9 :=
  Tracks.step (k:=2) stage8 usable9 (by decide +kernel)

def f10p467 : Rule := ⟨⟨432,1,101⟩,0x478863962dae508f60b0aa08428d4597b804729fa59b5cb5a3ab6dd6fa5a06b205683f44a524fbe7e099c738426135331e28e1ee1c56⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf10p467 : Fits Goal.date 2 f10p467 :=
  Fits.project vrW2p467 (by decide +kernel)

def f10p4567 : Rule := ⟨⟨189,1,80⟩,0x18c0c783daff6658fb2efabbf26a981b82753cdb89185339⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf10p4567 : Fits Goal.date 2 f10p4567 :=
  Fits.project vrW2p4567 (by decide +kernel)

def group10 : Family := [f10p467,f10p4567]
theorem usable10 : Complete Goal.date 2 group10 := (add passf10p467 (add passf10p4567 (nil Goal.date 2)))

def cases10 : Cases := [
  (524,22786),(10604,2626),(20684,12706),(5564,27826),(15644,7666),(25724,17746),
  (3044,10186),(13124,20266),(23204,106),(8084,15226),(18164,25306),(28244,5146),
  (1784,8926),(11864,19006),(21944,29086),(6824,13966),(16904,24046),(26984,3886),
  (4304,26566),(14384,6406),(24464,16486),(9344,1366),(19424,11446),(29504,21526),
  (704,8926),(10784,19006),(20864,29086),(5744,13966),(15824,24046),(25904,3886),
  (3224,26566),(13304,6406),(23384,16486),(8264,1366),(18344,11446),(28424,21526),
  (416,7618),(10496,17698),(20576,27778),(5456,12658),(15536,22738),(25616,2578),
  (2936,25258),(13016,5098),(23096,15178),(7976,58),(18056,10138),(28136,20218),
  (11,29173),(10091,9013),(20171,19093),(5051,3973),(15131,14053),(25211,24133),
  (2531,16573),(12611,26653),(22691,6493),(7571,21613),(17651,1453),(27731,11533),
  (1271,9013),(11351,19093),(21431,29173),(6311,14053),(16391,24133),(26471,3973),
  (3791,26653),(13871,6493),(23951,16573),(8831,1453),(18911,11533),(28991,21613),
  (1991,7753),(12071,17833),(22151,27913),(7031,12793),(17111,22873),(27191,2713),
  (4511,25393),(14591,5233),(24671,15313),(9551,193),(19631,10273),(29711,20353),
  (1991,19273),(12071,29353),(22151,9193),(7031,24313),(17111,4153),(27191,14233),
  (4511,6673),(14591,16753),(24671,26833),(9551,11713),(19631,21793),(29711,1633),
  (515,30013),(10595,9853),(20675,19933),(5555,4813),(15635,14893),(25715,24973),
  (3035,17413),(13115,27493),(23195,7333),(8075,22453),(18155,2293),(28235,12373),
  (755,15913),(10835,25993),(20915,5833),(5795,20953),(15875,793),(25955,10873),
  (3275,3313),(13355,13393),(23435,23473),(8315,8353),(18395,18433),(28475,28513),
  (1655,29593),(11735,9433),(21815,19513),(6695,4393),(16775,14473),(26855,24553),
  (4175,16993),(14255,27073),(24335,6913),(9215,22033),(19295,1873),(29375,11953),
  (1655,793),(1655,20953),(11735,793),(11735,10873),(21815,10873),(21815,20953),
  (6695,5833),(6695,25993),(16775,5833),(16775,15913),(26855,15913),(26855,25993),
  (4175,8353),(4175,18433),(14255,18433),(14255,28513),(24335,8353),(24335,28513),
  (9215,13393),(9215,23473),(19295,3313),(19295,23473),(29375,3313),(29375,13393),
  (1259,4321),(11339,14401),(21419,24481),(1259,19441),(11339,29521),(21419,9361),
  (6299,24481),(16379,4321),(26459,14401),(6299,9361),(16379,19441),(26459,29521),
  (3779,21961),(13859,1801),(23939,11881),(3779,6841),(13859,16921),(23939,27001),
  (8819,11881),(18899,21961),(28979,1801),(8819,27001),(18899,6841),(28979,16921),
  (2159,4321),(2159,24481),(12239,4321),(12239,14401),(22319,14401),(22319,24481),
  (2159,9361),(2159,19441),(12239,19441),(12239,29521),(22319,9361),(22319,29521),
  (7199,14401),(7199,24481),(17279,4321),(17279,24481),(27359,4321),(27359,14401),
  (7199,9361),(7199,29521),(17279,9361),(17279,19441),(27359,19441),(27359,29521),
  (4679,11881),(4679,21961),(14759,1801),(14759,21961),(24839,1801),(24839,11881),
  (4679,6841),(4679,27001),(14759,6841),(14759,16921),(24839,16921),(24839,27001),
  (9719,1801),(9719,11881),(19799,11881),(19799,21961),(29879,1801),(29879,21961),
  (9719,16921),(9719,27001),(19799,6841),(19799,27001),(29879,6841),(29879,16921)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage10 : Tracks Goal.date 2 30240 cases10 :=
  Tracks.step (k:=3) stage9 usable10 (by decide +kernel)

def f11p151 : Rule := ⟨⟨132,1,4⟩,0x514fc34905129911f60978c5d949f4229⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf11p151 : Fits Goal.date 2 f11p151 :=
  Fits.project vrW2p151 (by decide +kernel)

def f11p139 : Rule := ⟨⟨132,1,88⟩,0x6849337d6a776750eac74c6e6b19234c8⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf11p139 : Fits Goal.date 2 f11p139 :=
  Fits.project vrW2p139 (by decide +kernel)

def f11p383 : Rule := ⟨⟨77,5,22⟩,0x1bef2ca4e542277cd925c44a76cbca816b58d3a3220471df467ff5ecfec2eefb02e9c53eb1c324edc73f1fe846a7ea415⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf11p383 : Fits Goal.date 2 f11p383 :=
  Fits.project vrW2p383 (by decide +kernel)

def f11p83 : Rule := ⟨⟨44,2,15⟩,0xa3057f589f97bfbfea978c⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf11p83 : Fits Goal.date 2 f11p83 :=
  Fits.project vrW2p83 (by decide +kernel)

def f11p7 : Rule := ⟨⟨11,1,0⟩,0x567⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf11p7 : Fits Goal.date 2 f11p7 :=
  Fits.project vrW2p7 (by decide +kernel)

def group11 : Family := [f11p151,f11p139,f11p383,f11p83,f11p7]
theorem usable11 : Complete Goal.date 2 group11 := (add passf11p151 (add passf11p139 (add passf11p383 (add passf11p83 (add passf11p7 (nil Goal.date 2))))))

def cases11 : Cases := [
  (181964,22786),(181964,53026),(181964,234466),(181964,294946),(71084,123586),(71084,184066),
  (71084,244546),(71084,274786),(292844,12706),(292844,73186),(292844,133666),(292844,163906),
  (126524,179026),(126524,239506),(126524,299986),(126524,330226),(15644,68146),(15644,128626),
  (15644,189106),(15644,219346),(237404,17746),(237404,78226),(237404,108466),(237404,289906),
  (154244,40426),(154244,100906),(154244,161386),(154244,191626),(43364,50506),(43364,80746),
  (43364,262186),(43364,322666),(265124,151306),(265124,211786),(265124,272266),(265124,302506),
  (98804,45466),(98804,105946),(98804,136186),(98804,317626),(320564,25306),(320564,206746),
  (320564,267226),(320564,327706),(209684,95866),(209684,156346),(209684,216826),(209684,247066),
  (1784,39166),(1784,160126),(1784,220606),(1784,281086),(223544,49246),(223544,109726),
  (223544,170206),(223544,260926),(112664,59326),(112664,150046),(112664,271006),(112664,331486),
  (278984,104686),(278984,165166),(278984,225646),(278984,316366),(168104,54286),(168104,114766),
  (168104,205486),(168104,326446),(57224,3886),(57224,94606),(57224,215566),(57224,276046),
  (306704,26566),(306704,87046),(306704,177766),(306704,298726),(195824,66886),(195824,187846),
  (195824,248326),(195824,308806),(84944,76966),(84944,137446),(84944,197926),(84944,288646),
  (251264,31606),(251264,122326),(251264,243286),(251264,303766),(140384,11446),(140384,132406),
  (140384,192886),(140384,253366),(29504,21526),(29504,82006),(29504,142486),(29504,233206),
  (61184,39166),(61184,160126),(61184,220606),(61184,281086),(182144,190366),(182144,250846),
  (182144,311326),(71264,79486),(71264,139966),(71264,200446),(282944,49246),(282944,109726),
  (282944,170206),(282944,260926),(172064,59326),(172064,150046),(172064,271006),(172064,331486),
  (293024,29086),(293024,89566),(293024,301246),(5744,104686),(5744,165166),(5744,225646),
  (5744,316366),(126704,134926),(126704,195406),(126704,255886),(15824,24046),(15824,84526),
  (15824,145006),(227504,54286),(227504,114766),(227504,205486),(227504,326446),(116624,3886),
  (116624,94606),(116624,215566),(116624,276046),(237584,34126),(237584,245806),(237584,306286),
  (33464,26566),(33464,87046),(33464,177766),(33464,298726),(154424,56806),(154424,117286),
  (154424,328966),(43544,6406),(43544,218086),(43544,278566),(255224,66886),(255224,187846),
  (255224,248326),(255224,308806),(144344,76966),(144344,137446),(144344,197926),(144344,288646),
  (265304,107206),(265304,167686),(265304,228166),(98984,1366),(98984,61846),(98984,273526),
  (310664,31606),(310664,122326),(310664,243286),(310664,303766),(199784,11446),(199784,132406),
  (199784,192886),(199784,253366),(320744,162646),(320744,223126),(320744,283606),(88904,21526),
  (88904,82006),(88904,142486),(88904,233206),(209864,51766),(209864,112246),(209864,172726)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage11 : Tracks Goal.date 2 332640 cases11 :=
  Tracks.step (k:=11) stage10 usable11 (by decide +kernel)

def f12p4519 : Rule := ⟨⟨225,2,87⟩,0x34de8ba3352184fef09ec6937a7d20d82e0295f9a588046e72d3c83de13af0fca510a1bd66fcc86443c957afcbe88d03dd8f81ac430f9519f⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf12p4519 : Fits Goal.date 2 f12p4519 :=
  Fits.project vrW2p4519 (by decide +kernel)

def f12p43 : Rule := ⟨⟨25,1,11⟩,0x19c95dc⟩
set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem passf12p43 : Fits Goal.date 2 f12p43 :=
  Fits.project vrW2p43 (by decide +kernel)

def group12 : Family := [f12p4519,f12p43]
theorem usable12 : Complete Goal.date 2 group12 := (add passf12p4519 (add passf12p43 (nil Goal.date 2)))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 50000000 in
theorem stage12 : Tracks Goal.date 2 1663200 [] :=
  Tracks.step (k:=5) stage11 usable12 (by decide +kernel)

theorem done {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) : ¬ Goal.Fits Goal.date 2 x m :=
  Tracks.end_game stage12 e s

end A366724.Bay.Cycle.CloseW2

#print axioms A366724.Bay.Cycle.CloseW2.done
