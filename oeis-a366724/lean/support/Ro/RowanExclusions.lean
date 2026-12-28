import RowanScreen
namespace A366724.Rowan

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial1p0 : Ark.Hits := [
  (10438,-1,0),
  (41752,-4,0),
  (93942,-9,0),
  (167008,-16,0),
  (260950,-25,0),
  (375768,-36,0),
  (511462,-49,0),
  (668032,-64,0),
  (845478,-81,0),
  (883552,96,0),
  (1043800,-100,0),
  (1262998,-121,0),
  (1503072,-144,0),
  (1764022,-169,0),
  (2045848,-196,0),
  (2348550,-225,0),
  (2672128,-256,0),
  (3016582,-289,0)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness1p0 : rejects 1 trial1p0=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial3n2 : Ark.Hits := [
  (6572756,127,-6)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness3n2 : rejects 3 trial3n2=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial3p0 : Ark.Hits := [
  (10438,-1,0),
  (41752,-4,0),
  (93942,-9,0),
  (167008,-16,0),
  (260950,-25,0),
  (375768,-36,0),
  (511462,-49,0),
  (668032,-64,0),
  (845478,-81,0),
  (1043800,-100,0),
  (1262998,-121,0),
  (1503072,-144,0),
  (1764022,-169,0),
  (2045848,-196,0),
  (2348550,-225,0),
  (2672128,-256,0),
  (3016582,-289,0),
  (3381912,-324,0),
  (3768118,-361,0),
  (3956674,-469,0),
  (4175200,-400,0),
  (4603158,-441,0),
  (5051992,-484,0),
  (5521702,-529,0),
  (6012288,-576,0),
  (6523750,-625,0)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness3p0 : rejects 3 trial3p0=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
def trial3p4 : Ark.Hits := [
  (6206081,115,12)]
set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem witness3p4 : rejects 3 trial3p4=true := by decide +kernel


end A366724.Rowan
#print axioms A366724.Rowan.witness1p0
#print axioms A366724.Rowan.witness3n2
#print axioms A366724.Rowan.witness3p0
#print axioms A366724.Rowan.witness3p4
