import CedarSieve
namespace A366724.Cedar

def stored3n21 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n21i0 : stored3n21.all (genuine 96 (-63))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n21 : Valid 96 (-63) stored3n21 :=
  convert (portion3n21i0)

def hit3n21 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n21atn1355 : Ark.batch (row 32511000 3 (-63) hit3n21 stored3n21) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n21atn935 : Ark.batch (row 32511000 3 (-63) hit3n21 stored3n21) (-935) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n21atn515 : Ark.batch (row 32511000 3 (-63) hit3n21 stored3n21) (-515) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n21atn95 : Ark.batch (row 32511000 3 (-63) hit3n21 stored3n21) (-95) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n21atp325 : Ark.batch (row 32511000 3 (-63) hit3n21 stored3n21) 325 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n21atp745 : Ark.batch (row 32511000 3 (-63) hit3n21 stored3n21) 745 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n21atp1165 : Ark.batch (row 32511000 3 (-63) hit3n21 stored3n21) 1165 191=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n21j0 (X : Verdict) (v : ∀ y ∈ hit3n21, X y.1 y.2.1 y.2.2) : Pane 32511000 3 (-21) (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1260) (r₀:=(-95)) (m:=1451) (j:=2711)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=840) (j:=1260)
      (apply_pane (h:=32511000) (g:=3) (k:=(-21)) (n:=420) (b:=(-1355)) (by decide) tested3n21 survey3n21atn1355 v)
      (stitch (l:=(-935)) (n:=420) (r₀:=(-515)) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=(-21)) (n:=420) (b:=(-935)) (by decide) tested3n21 survey3n21atn935 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-21)) (n:=420) (b:=(-515)) (by decide) tested3n21 survey3n21atn515 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-95)) (n:=840) (r₀:=745) (m:=611) (j:=1451)
      (stitch (l:=(-95)) (n:=420) (r₀:=325) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=(-21)) (n:=420) (b:=(-95)) (by decide) tested3n21 survey3n21atn95 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-21)) (n:=420) (b:=325) (by decide) tested3n21 survey3n21atp325 v) (by decide) (by decide))
      (stitch (l:=745) (n:=420) (r₀:=1165) (m:=191) (j:=611)
      (apply_pane (h:=32511000) (g:=3) (k:=(-21)) (n:=420) (b:=745) (by decide) tested3n21 survey3n21atp745 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-21)) (n:=191) (b:=1165) (by decide) tested3n21 survey3n21atp1165 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n21 (X : Verdict) (v : ∀ y ∈ hit3n21, X y.1 y.2.1 y.2.2) : Strip 32511000 3 (-21) 1 X :=
  of_pane (span3n21j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3n21
