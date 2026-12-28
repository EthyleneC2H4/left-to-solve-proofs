import CedarLane3p5Base
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp9 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 9 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp46 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 46 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp86 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 86 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp125 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 125 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp165 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 165 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp202 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 202 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp241 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 241 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp281 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 281 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp320 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 320 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp361 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 361 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp398 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 398 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp438 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 438 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp477 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 477 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp517 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 517 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp937 : Ark.batch (row 32511000 3 15 hit3p5 stored3p5) 937 419=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p5j1 (X : Verdict) (v : ∀ y ∈ hit3p5, X y.1 y.2.1 y.2.2) : Pane 32511000 3 5 9 1347 X :=
  (stitch (l:=9) (n:=272) (r₀:=281) (m:=1075) (j:=1347)
      (stitch (l:=9) (n:=116) (r₀:=125) (m:=156) (j:=272)
      (stitch (l:=9) (n:=37) (r₀:=46) (m:=79) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=37) (b:=9) (by decide) tested3p5 survey3p5atp9 v)
      (stitch (l:=46) (n:=40) (r₀:=86) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=40) (b:=46) (by decide) tested3p5 survey3p5atp46 v)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=39) (b:=86) (by decide) tested3p5 survey3p5atp86 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=125) (n:=77) (r₀:=202) (m:=79) (j:=156)
      (stitch (l:=125) (n:=40) (r₀:=165) (m:=37) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=40) (b:=125) (by decide) tested3p5 survey3p5atp125 v)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=37) (b:=165) (by decide) tested3p5 survey3p5atp165 v) (by decide) (by decide))
      (stitch (l:=202) (n:=39) (r₀:=241) (m:=40) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=39) (b:=202) (by decide) tested3p5 survey3p5atp202 v)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=40) (b:=241) (by decide) tested3p5 survey3p5atp241 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=281) (n:=157) (r₀:=438) (m:=918) (j:=1075)
      (stitch (l:=281) (n:=80) (r₀:=361) (m:=77) (j:=157)
      (stitch (l:=281) (n:=39) (r₀:=320) (m:=41) (j:=80)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=39) (b:=281) (by decide) tested3p5 survey3p5atp281 v)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=41) (b:=320) (by decide) tested3p5 survey3p5atp320 v) (by decide) (by decide))
      (stitch (l:=361) (n:=37) (r₀:=398) (m:=40) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=37) (b:=361) (by decide) tested3p5 survey3p5atp361 v)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=40) (b:=398) (by decide) tested3p5 survey3p5atp398 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=438) (n:=79) (r₀:=517) (m:=839) (j:=918)
      (stitch (l:=438) (n:=39) (r₀:=477) (m:=40) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=39) (b:=438) (by decide) tested3p5 survey3p5atp438 v)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=40) (b:=477) (by decide) tested3p5 survey3p5atp477 v) (by decide) (by decide))
      (stitch (l:=517) (n:=420) (r₀:=937) (m:=419) (j:=839)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=420) (b:=517) (by decide) tested3p5 survey3p5atp517 v)
      (apply_pane (h:=32511000) (g:=3) (k:=5) (n:=419) (b:=937) (by decide) tested3p5 survey3p5atp937 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.span3p5j1
