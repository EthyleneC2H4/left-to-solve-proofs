import BriarSieve
namespace A366724.Briar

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
theorem survey1n7atn1517 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atn1097 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atn677 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) (-677) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atn257 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) (-257) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atp163 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) 163 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atp583 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) 583 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atp1003 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) 1003 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n7atp1423 : Ark.batch (row 8340000 1 (-7) hit1n7 stored1n7) 1423 95=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n7j0 (X : Verdict) (v : ∀ y ∈ hit1n7, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-7) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1680) (r₀:=163) (m:=1355) (j:=3035)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=840) (j:=1680)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=420) (b:=(-1517)) (by decide) tested1n7 survey1n7atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=420) (b:=(-1097)) (by decide) tested1n7 survey1n7atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=420) (r₀:=(-257)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=420) (b:=(-677)) (by decide) tested1n7 survey1n7atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=420) (b:=(-257)) (by decide) tested1n7 survey1n7atn257 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=163) (n:=840) (r₀:=1003) (m:=515) (j:=1355)
      (stitch (l:=163) (n:=420) (r₀:=583) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=420) (b:=163) (by decide) tested1n7 survey1n7atp163 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=420) (b:=583) (by decide) tested1n7 survey1n7atp583 v) (by decide) (by decide))
      (stitch (l:=1003) (n:=420) (r₀:=1423) (m:=95) (j:=515)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=420) (b:=1003) (by decide) tested1n7 survey1n7atp1003 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-7)) (n:=95) (b:=1423) (by decide) tested1n7 survey1n7atp1423 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n7 (X : Verdict) (v : ∀ y ∈ hit1n7, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-7) 1 X :=
  of_pane (span1n7j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n7
