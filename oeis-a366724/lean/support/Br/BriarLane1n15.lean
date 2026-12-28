import BriarSieve
namespace A366724.Briar

def stored1n15 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n15i0 : stored1n15.all (genuine 32 (-15))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n15 : Valid 32 (-15) stored1n15 :=
  convert (portion1n15i0)

def hit1n15 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atn1517 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atn1097 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atn677 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) (-677) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atn257 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) (-257) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atp163 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) 163 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atp583 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) 583 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atp1003 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) 1003 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n15atp1423 : Ark.batch (row 8340000 1 (-15) hit1n15 stored1n15) 1423 95=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n15j0 (X : Verdict) (v : ∀ y ∈ hit1n15, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-15) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1680) (r₀:=163) (m:=1355) (j:=3035)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=840) (j:=1680)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=420) (b:=(-1517)) (by decide) tested1n15 survey1n15atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=420) (b:=(-1097)) (by decide) tested1n15 survey1n15atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=420) (r₀:=(-257)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=420) (b:=(-677)) (by decide) tested1n15 survey1n15atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=420) (b:=(-257)) (by decide) tested1n15 survey1n15atn257 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=163) (n:=840) (r₀:=1003) (m:=515) (j:=1355)
      (stitch (l:=163) (n:=420) (r₀:=583) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=420) (b:=163) (by decide) tested1n15 survey1n15atp163 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=420) (b:=583) (by decide) tested1n15 survey1n15atp583 v) (by decide) (by decide))
      (stitch (l:=1003) (n:=420) (r₀:=1423) (m:=95) (j:=515)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=420) (b:=1003) (by decide) tested1n15 survey1n15atp1003 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-15)) (n:=95) (b:=1423) (by decide) tested1n15 survey1n15atp1423 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n15 (X : Verdict) (v : ∀ y ∈ hit1n15, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-15) 1 X :=
  of_pane (span1n15j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n15
