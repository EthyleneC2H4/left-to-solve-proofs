import CedarLane3p3Base
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atn23 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) (-23) 24=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp1 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 1 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp38 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 38 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp79 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 79 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp117 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 117 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp158 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 158 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp195 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 195 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp237 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 237 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp274 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 274 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp313 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 313 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp353 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 353 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp390 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 390 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp431 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 431 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp469 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 469 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp510 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 510 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp547 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 547 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p3atp967 : Ark.batch (row 32511000 3 9 hit3p3 stored3p3) 967 389=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p3j1 (X : Verdict) (v : ∀ y ∈ hit3p3, X y.1 y.2.1 y.2.2) : Pane 32511000 3 3 (-23) 1379 X :=
  (stitch (l:=(-23)) (n:=297) (r₀:=274) (m:=1082) (j:=1379)
      (stitch (l:=(-23)) (n:=140) (r₀:=117) (m:=157) (j:=297)
      (stitch (l:=(-23)) (n:=61) (r₀:=38) (m:=79) (j:=140)
      (stitch (l:=(-23)) (n:=24) (r₀:=1) (m:=37) (j:=61)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=24) (b:=(-23)) (by decide) tested3p3 survey3p3atn23 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=37) (b:=1) (by decide) tested3p3 survey3p3atp1 v) (by decide) (by decide))
      (stitch (l:=38) (n:=41) (r₀:=79) (m:=38) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=41) (b:=38) (by decide) tested3p3 survey3p3atp38 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=38) (b:=79) (by decide) tested3p3 survey3p3atp79 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=117) (n:=78) (r₀:=195) (m:=79) (j:=157)
      (stitch (l:=117) (n:=41) (r₀:=158) (m:=37) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=41) (b:=117) (by decide) tested3p3 survey3p3atp117 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=37) (b:=158) (by decide) tested3p3 survey3p3atp158 v) (by decide) (by decide))
      (stitch (l:=195) (n:=42) (r₀:=237) (m:=37) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=42) (b:=195) (by decide) tested3p3 survey3p3atp195 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=37) (b:=237) (by decide) tested3p3 survey3p3atp237 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=274) (n:=157) (r₀:=431) (m:=925) (j:=1082)
      (stitch (l:=274) (n:=79) (r₀:=353) (m:=78) (j:=157)
      (stitch (l:=274) (n:=39) (r₀:=313) (m:=40) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=39) (b:=274) (by decide) tested3p3 survey3p3atp274 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=40) (b:=313) (by decide) tested3p3 survey3p3atp313 v) (by decide) (by decide))
      (stitch (l:=353) (n:=37) (r₀:=390) (m:=41) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=37) (b:=353) (by decide) tested3p3 survey3p3atp353 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=41) (b:=390) (by decide) tested3p3 survey3p3atp390 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=431) (n:=79) (r₀:=510) (m:=846) (j:=925)
      (stitch (l:=431) (n:=38) (r₀:=469) (m:=41) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=38) (b:=431) (by decide) tested3p3 survey3p3atp431 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=41) (b:=469) (by decide) tested3p3 survey3p3atp469 v) (by decide) (by decide))
      (stitch (l:=510) (n:=37) (r₀:=547) (m:=809) (j:=846)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=37) (b:=510) (by decide) tested3p3 survey3p3atp510 v)
      (stitch (l:=547) (n:=420) (r₀:=967) (m:=389) (j:=809)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=420) (b:=547) (by decide) tested3p3 survey3p3atp547 v)
      (apply_pane (h:=32511000) (g:=3) (k:=3) (n:=389) (b:=967) (by decide) tested3p3 survey3p3atp967 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.span3p3j1
