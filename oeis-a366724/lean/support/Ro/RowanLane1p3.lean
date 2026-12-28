import RowanSieve
namespace A366724.Rowan

def stored1p3 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p3i0 : stored1p3.all (genuine 32 3)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p3 : Valid 32 3 stored1p3 :=
  convert (portion1p3i0)

def hit1p3 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn416 : Ark.batch (row 4980000 1 3 hit1p3 stored1p3) (-416) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp4 : Ark.batch (row 4980000 1 3 hit1p3 stored1p3) 4 413=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p3j0 (X : Verdict) (v : ∀ y ∈ hit1p3, X y.1 y.2.1 y.2.2) : Pane 4980000 1 3 (-416) 833 X :=
  (stitch (l:=(-416)) (n:=420) (r₀:=4) (m:=413) (j:=833)
      (apply_pane (h:=4980000) (g:=1) (k:=3) (n:=420) (b:=(-416)) (by decide) tested1p3 survey1p3atn416 v)
      (apply_pane (h:=4980000) (g:=1) (k:=3) (n:=413) (b:=4) (by decide) tested1p3 survey1p3atp4 v) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p3 (X : Verdict) (v : ∀ y ∈ hit1p3, X y.1 y.2.1 y.2.2) : Strip 4980000 1 3 1 X :=
  of_pane (span1p3j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset1p3
