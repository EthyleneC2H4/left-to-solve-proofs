import HazelScreen
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial8n2 : Ark.Hits := [
  (6161466,-393,-16),
  (6350416,-192,-16),
  (9466442,-49,-16)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness8n2 : rejects 8 trial8n2=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial8n1 : Ark.Hits := [
  (10223440,1244,-8)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness8n1 : rejects 8 trial8n1=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial8p0 : Ark.Hits := [
  (167008,-16,0),
  (220888,24,0),
  (668032,-64,0),
  (883552,96,0),
  (1503072,-144,0),
  (1987992,216,0),
  (2672128,-256,0),
  (3534208,384,0),
  (4175200,-400,0),
  (4444594,-209,0),
  (5522200,600,0),
  (6012288,-576,0),
  (7951968,864,0),
  (8183392,-784,0),
  (10688512,-1024,0)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness8p0 : rejects 8 trial8p0=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial16n1 : Ark.Hits := [
  (6161466,-393,-16),
  (6350416,-192,-16),
  (9466442,-49,-16)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness16n1 : rejects 16 trial16n1=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial16p0 : Ark.Hits := [
  (167008,-16,0),
  (668032,-64,0),
  (883552,96,0),
  (1503072,-144,0),
  (2672128,-256,0),
  (3534208,384,0),
  (4175200,-400,0),
  (6012288,-576,0),
  (7951968,864,0),
  (8183392,-784,0),
  (10688512,-1024,0),
  (13527648,-1296,0),
  (14136832,1536,0),
  (16700800,-1600,0),
  (17778376,-836,0)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness16p0 : rejects 16 trial16p0=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial16p1 : Ark.Hits := [
  (10912208,-1616,16)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness16p1 : rejects 16 trial16p1=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial24n1 : Ark.Hits := [
  (8589056,-584,-24),
  (17966034,-1617,-24),
  (18388384,56,-24),
  (23013858,-1065,-24)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness24n1 : rejects 24 trial24n1=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial24p0 : Ark.Hits := [
  (167008,-16,0),
  (668032,-64,0),
  (1503072,-144,0),
  (1987992,216,0),
  (2672128,-256,0),
  (4175200,-400,0),
  (6012288,-576,0),
  (7951968,864,0),
  (8183392,-784,0),
  (10688512,-1024,0),
  (13527648,-1296,0),
  (15111640,2504,0),
  (16700800,-1600,0),
  (17891928,1944,0),
  (20207968,-1936,0),
  (24049152,-2304,0)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness24p0 : rejects 24 trial24p0=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial24p2 : Ark.Hits := [
  (27428688,768,48)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness24p2 : rejects 24 trial24p2=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial48p0 : Ark.Hits := [
  (167008,-16,0),
  (668032,-64,0),
  (1503072,-144,0),
  (2672128,-256,0),
  (4175200,-400,0),
  (6012288,-576,0),
  (7951968,864,0),
  (8183392,-784,0),
  (10688512,-1024,0),
  (13527648,-1296,0),
  (16700800,-1600,0),
  (20207968,-1936,0),
  (24049152,-2304,0),
  (28224352,-2704,0),
  (31807872,3456,0),
  (32733568,-3136,0),
  (37576800,-3600,0)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness48p0 : rejects 48 trial48p0=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial48p1 : Ark.Hits := [
  (17764112,-3008,48),
  (17954016,-3024,48),
  (18335360,-3056,48),
  (18526800,-3072,48),
  (18911216,-3104,48),
  (19104192,-3120,48),
  (19491680,-3152,48),
  (19686192,-3168,48),
  (20076752,-3200,48),
  (20272800,-3216,48),
  (20666432,-3248,48),
  (20864016,-3264,48),
  (21260720,-3296,48),
  (21459840,-3312,48),
  (21859616,-3344,48),
  (22060272,-3360,48),
  (22463120,-3392,48),
  (22665312,-3408,48),
  (23071232,-3440,48),
  (23274960,-3456,48),
  (23683952,-3488,48),
  (23889216,-3504,48),
  (24301280,-3536,48),
  (24508080,-3552,48),
  (24923216,-3584,48),
  (25131552,-3600,48),
  (25549760,-3632,48),
  (25759632,-3648,48),
  (26113482,-1185,48),
  (26180912,-3680,48),
  (26392320,-3696,48),
  (27428688,768,48),
  (41814074,1879,48)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness48p1 : rejects 48 trial48p1=true := by decide +kernel


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.witness8n2
#print axioms A366724.Rowan.Hazel.witness8n1
#print axioms A366724.Rowan.Hazel.witness8p0
#print axioms A366724.Rowan.Hazel.witness16n1
#print axioms A366724.Rowan.Hazel.witness16p0
#print axioms A366724.Rowan.Hazel.witness16p1
#print axioms A366724.Rowan.Hazel.witness24n1
#print axioms A366724.Rowan.Hazel.witness24p0
#print axioms A366724.Rowan.Hazel.witness24p2
#print axioms A366724.Rowan.Hazel.witness48p0
#print axioms A366724.Rowan.Hazel.witness48p1
