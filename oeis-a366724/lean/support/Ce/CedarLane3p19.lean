import CedarSieve
namespace A366724.Cedar

def stored3p19 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p19i0 : stored3p19.all (genuine 96 57)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p19 : Valid 96 57 stored3p19 :=
  convert (portion3p19i0)

def hit3p19 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p19atn1355 : Ark.batch (row 32511000 3 57 hit3p19 stored3p19) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p19atn935 : Ark.batch (row 32511000 3 57 hit3p19 stored3p19) (-935) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p19atn515 : Ark.batch (row 32511000 3 57 hit3p19 stored3p19) (-515) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p19atn95 : Ark.batch (row 32511000 3 57 hit3p19 stored3p19) (-95) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p19atp325 : Ark.batch (row 32511000 3 57 hit3p19 stored3p19) 325 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p19atp745 : Ark.batch (row 32511000 3 57 hit3p19 stored3p19) 745 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p19atp1165 : Ark.batch (row 32511000 3 57 hit3p19 stored3p19) 1165 191=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p19j0 (X : Verdict) (v : ∀ y ∈ hit3p19, X y.1 y.2.1 y.2.2) : Pane 32511000 3 19 (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1260) (r₀:=(-95)) (m:=1451) (j:=2711)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=840) (j:=1260)
      (apply_pane (h:=32511000) (g:=3) (k:=19) (n:=420) (b:=(-1355)) (by decide) tested3p19 survey3p19atn1355 v)
      (stitch (l:=(-935)) (n:=420) (r₀:=(-515)) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=19) (n:=420) (b:=(-935)) (by decide) tested3p19 survey3p19atn935 v)
      (apply_pane (h:=32511000) (g:=3) (k:=19) (n:=420) (b:=(-515)) (by decide) tested3p19 survey3p19atn515 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-95)) (n:=840) (r₀:=745) (m:=611) (j:=1451)
      (stitch (l:=(-95)) (n:=420) (r₀:=325) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=19) (n:=420) (b:=(-95)) (by decide) tested3p19 survey3p19atn95 v)
      (apply_pane (h:=32511000) (g:=3) (k:=19) (n:=420) (b:=325) (by decide) tested3p19 survey3p19atp325 v) (by decide) (by decide))
      (stitch (l:=745) (n:=420) (r₀:=1165) (m:=191) (j:=611)
      (apply_pane (h:=32511000) (g:=3) (k:=19) (n:=420) (b:=745) (by decide) tested3p19 survey3p19atp745 v)
      (apply_pane (h:=32511000) (g:=3) (k:=19) (n:=191) (b:=1165) (by decide) tested3p19 survey3p19atp1165 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p19 (X : Verdict) (v : ∀ y ∈ hit3p19, X y.1 y.2.1 y.2.2) : Strip 32511000 3 19 1 X :=
  of_pane (span3p19j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p19
