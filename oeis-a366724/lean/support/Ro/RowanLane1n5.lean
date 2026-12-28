import RowanSieve
namespace A366724.Rowan

def stored1n5 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n5i0 : stored1n5.all (genuine 32 (-5))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n5 : Valid 32 (-5) stored1n5 :=
  convert (portion1n5i0)

def hit1n5 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atn416 : Ark.batch (row 4980000 1 (-5) hit1n5 stored1n5) (-416) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atp4 : Ark.batch (row 4980000 1 (-5) hit1n5 stored1n5) 4 413=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n5j0 (X : Verdict) (v : ∀ y ∈ hit1n5, X y.1 y.2.1 y.2.2) : Pane 4980000 1 (-5) (-416) 833 X :=
  (stitch (l:=(-416)) (n:=420) (r₀:=4) (m:=413) (j:=833)
      (apply_pane (h:=4980000) (g:=1) (k:=(-5)) (n:=420) (b:=(-416)) (by decide) tested1n5 survey1n5atn416 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-5)) (n:=413) (b:=4) (by decide) tested1n5 survey1n5atp4 v) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n5 (X : Verdict) (v : ∀ y ∈ hit1n5, X y.1 y.2.1 y.2.2) : Strip 4980000 1 (-5) 1 X :=
  of_pane (span1n5j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset1n5
