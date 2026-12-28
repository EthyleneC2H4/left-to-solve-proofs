import CedarLane3p1Base
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atn15 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) (-15) 24=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp9 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 9 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp49 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 49 36=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp85 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 85 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp125 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 125 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp164 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 164 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp205 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 205 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp242 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 242 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp280 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 280 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp321 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 321 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp358 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 358 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp400 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 400 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp437 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 437 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp477 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 477 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp516 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 516 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp557 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 557 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp977 : Ark.batch (row 32511000 3 3 hit3p1 stored3p1) 977 379=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p1j1 (X : Verdict) (v : ∀ y ∈ hit3p1, X y.1 y.2.1 y.2.2) : Pane 32511000 3 1 (-15) 1371 X :=
  (stitch (l:=(-15)) (n:=295) (r₀:=280) (m:=1076) (j:=1371)
      (stitch (l:=(-15)) (n:=140) (r₀:=125) (m:=155) (j:=295)
      (stitch (l:=(-15)) (n:=64) (r₀:=49) (m:=76) (j:=140)
      (stitch (l:=(-15)) (n:=24) (r₀:=9) (m:=40) (j:=64)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=24) (b:=(-15)) (by decide) tested3p1 survey3p1atn15 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=40) (b:=9) (by decide) tested3p1 survey3p1atp9 v) (by decide) (by decide))
      (stitch (l:=49) (n:=36) (r₀:=85) (m:=40) (j:=76)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=36) (b:=49) (by decide) tested3p1 survey3p1atp49 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=40) (b:=85) (by decide) tested3p1 survey3p1atp85 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=125) (n:=80) (r₀:=205) (m:=75) (j:=155)
      (stitch (l:=125) (n:=39) (r₀:=164) (m:=41) (j:=80)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=39) (b:=125) (by decide) tested3p1 survey3p1atp125 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=41) (b:=164) (by decide) tested3p1 survey3p1atp164 v) (by decide) (by decide))
      (stitch (l:=205) (n:=37) (r₀:=242) (m:=38) (j:=75)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=37) (b:=205) (by decide) tested3p1 survey3p1atp205 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=38) (b:=242) (by decide) tested3p1 survey3p1atp242 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=280) (n:=157) (r₀:=437) (m:=919) (j:=1076)
      (stitch (l:=280) (n:=78) (r₀:=358) (m:=79) (j:=157)
      (stitch (l:=280) (n:=41) (r₀:=321) (m:=37) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=41) (b:=280) (by decide) tested3p1 survey3p1atp280 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=37) (b:=321) (by decide) tested3p1 survey3p1atp321 v) (by decide) (by decide))
      (stitch (l:=358) (n:=42) (r₀:=400) (m:=37) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=42) (b:=358) (by decide) tested3p1 survey3p1atp358 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=37) (b:=400) (by decide) tested3p1 survey3p1atp400 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=437) (n:=79) (r₀:=516) (m:=840) (j:=919)
      (stitch (l:=437) (n:=40) (r₀:=477) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=40) (b:=437) (by decide) tested3p1 survey3p1atp437 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=39) (b:=477) (by decide) tested3p1 survey3p1atp477 v) (by decide) (by decide))
      (stitch (l:=516) (n:=41) (r₀:=557) (m:=799) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=41) (b:=516) (by decide) tested3p1 survey3p1atp516 v)
      (stitch (l:=557) (n:=420) (r₀:=977) (m:=379) (j:=799)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=420) (b:=557) (by decide) tested3p1 survey3p1atp557 v)
      (apply_pane (h:=32511000) (g:=3) (k:=1) (n:=379) (b:=977) (by decide) tested3p1 survey3p1atp977 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.span3p1j1
