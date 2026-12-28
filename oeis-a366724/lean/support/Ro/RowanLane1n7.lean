import RowanSieve
namespace A366724.Rowan

def stored1n7 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n7i0 : stored1n7.all (genuine 32 (-7))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n7 : Valid 32 (-7) stored1n7 :=
  convert (portion1n7i0)

def hit1n7 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atn416 : Ark.batch (row 4980000 1 (-7) hit1n7 stored1n7) (-416) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atp4 : Ark.batch (row 4980000 1 (-7) hit1n7 stored1n7) 4 413=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n7j0 (X : Verdict) (v : ∀ y ∈ hit1n7, X y.1 y.2.1 y.2.2) : Pane 4980000 1 (-7) (-416) 833 X :=
  (stitch (l:=(-416)) (n:=420) (r₀:=4) (m:=413) (j:=833)
      (apply_pane (h:=4980000) (g:=1) (k:=(-7)) (n:=420) (b:=(-416)) (by decide) tested1n7 survey1n7atn416 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-7)) (n:=413) (b:=4) (by decide) tested1n7 survey1n7atp4 v) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n7 (X : Verdict) (v : ∀ y ∈ hit1n7, X y.1 y.2.1 y.2.2) : Strip 4980000 1 (-7) 1 X :=
  of_pane (span1n7j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset1n7
