import CedarSieve
namespace A366724.Cedar

def stored3p23 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p23i0 : stored3p23.all (genuine 96 69)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p23 : Valid 96 69 stored3p23 :=
  convert (portion3p23i0)

def hit3p23 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p23atn1355 : Ark.batch (row 32511000 3 69 hit3p23 stored3p23) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p23atn935 : Ark.batch (row 32511000 3 69 hit3p23 stored3p23) (-935) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p23atn515 : Ark.batch (row 32511000 3 69 hit3p23 stored3p23) (-515) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p23atn95 : Ark.batch (row 32511000 3 69 hit3p23 stored3p23) (-95) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p23atp325 : Ark.batch (row 32511000 3 69 hit3p23 stored3p23) 325 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p23atp745 : Ark.batch (row 32511000 3 69 hit3p23 stored3p23) 745 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p23atp1165 : Ark.batch (row 32511000 3 69 hit3p23 stored3p23) 1165 191=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p23j0 (X : Verdict) (v : ∀ y ∈ hit3p23, X y.1 y.2.1 y.2.2) : Pane 32511000 3 23 (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1260) (r₀:=(-95)) (m:=1451) (j:=2711)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=840) (j:=1260)
      (apply_pane (h:=32511000) (g:=3) (k:=23) (n:=420) (b:=(-1355)) (by decide) tested3p23 survey3p23atn1355 v)
      (stitch (l:=(-935)) (n:=420) (r₀:=(-515)) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=23) (n:=420) (b:=(-935)) (by decide) tested3p23 survey3p23atn935 v)
      (apply_pane (h:=32511000) (g:=3) (k:=23) (n:=420) (b:=(-515)) (by decide) tested3p23 survey3p23atn515 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-95)) (n:=840) (r₀:=745) (m:=611) (j:=1451)
      (stitch (l:=(-95)) (n:=420) (r₀:=325) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=23) (n:=420) (b:=(-95)) (by decide) tested3p23 survey3p23atn95 v)
      (apply_pane (h:=32511000) (g:=3) (k:=23) (n:=420) (b:=325) (by decide) tested3p23 survey3p23atp325 v) (by decide) (by decide))
      (stitch (l:=745) (n:=420) (r₀:=1165) (m:=191) (j:=611)
      (apply_pane (h:=32511000) (g:=3) (k:=23) (n:=420) (b:=745) (by decide) tested3p23 survey3p23atp745 v)
      (apply_pane (h:=32511000) (g:=3) (k:=23) (n:=191) (b:=1165) (by decide) tested3p23 survey3p23atp1165 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p23 (X : Verdict) (v : ∀ y ∈ hit3p23, X y.1 y.2.1 y.2.2) : Strip 32511000 3 23 1 X :=
  of_pane (span3p23j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p23
