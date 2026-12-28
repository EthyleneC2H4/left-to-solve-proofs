import BriarSieve
namespace A366724.Briar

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
theorem survey1n5atn1517 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atn1097 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atn677 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) (-677) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atn257 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) (-257) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atp163 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) 163 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atp583 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) 583 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atp1003 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) 1003 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n5atp1423 : Ark.batch (row 8340000 1 (-5) hit1n5 stored1n5) 1423 95=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n5j0 (X : Verdict) (v : ∀ y ∈ hit1n5, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-5) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1680) (r₀:=163) (m:=1355) (j:=3035)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=840) (j:=1680)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=420) (b:=(-1517)) (by decide) tested1n5 survey1n5atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=420) (b:=(-1097)) (by decide) tested1n5 survey1n5atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=420) (r₀:=(-257)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=420) (b:=(-677)) (by decide) tested1n5 survey1n5atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=420) (b:=(-257)) (by decide) tested1n5 survey1n5atn257 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=163) (n:=840) (r₀:=1003) (m:=515) (j:=1355)
      (stitch (l:=163) (n:=420) (r₀:=583) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=420) (b:=163) (by decide) tested1n5 survey1n5atp163 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=420) (b:=583) (by decide) tested1n5 survey1n5atp583 v) (by decide) (by decide))
      (stitch (l:=1003) (n:=420) (r₀:=1423) (m:=95) (j:=515)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=420) (b:=1003) (by decide) tested1n5 survey1n5atp1003 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-5)) (n:=95) (b:=1423) (by decide) tested1n5 survey1n5atp1423 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n5 (X : Verdict) (v : ∀ y ∈ hit1n5, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-5) 1 X :=
  of_pane (span1n5j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n5
