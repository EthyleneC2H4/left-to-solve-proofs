import BriarSieve
namespace A366724.Briar

def stored1p13 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p13i0 : stored1p13.all (genuine 32 13)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p13 : Valid 32 13 stored1p13 :=
  convert (portion1p13i0)

def hit1p13 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn1517 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn1097 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn677 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) (-677) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn257 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) (-257) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atp163 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) 163 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atp583 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) 583 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atp1003 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) 1003 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atp1423 : Ark.batch (row 8340000 1 13 hit1p13 stored1p13) 1423 95=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p13j0 (X : Verdict) (v : ∀ y ∈ hit1p13, X y.1 y.2.1 y.2.2) : Pane 8340000 1 13 (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1680) (r₀:=163) (m:=1355) (j:=3035)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=840) (j:=1680)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=420) (b:=(-1517)) (by decide) tested1p13 survey1p13atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=420) (b:=(-1097)) (by decide) tested1p13 survey1p13atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=420) (r₀:=(-257)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=420) (b:=(-677)) (by decide) tested1p13 survey1p13atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=420) (b:=(-257)) (by decide) tested1p13 survey1p13atn257 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=163) (n:=840) (r₀:=1003) (m:=515) (j:=1355)
      (stitch (l:=163) (n:=420) (r₀:=583) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=420) (b:=163) (by decide) tested1p13 survey1p13atp163 v)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=420) (b:=583) (by decide) tested1p13 survey1p13atp583 v) (by decide) (by decide))
      (stitch (l:=1003) (n:=420) (r₀:=1423) (m:=95) (j:=515)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=420) (b:=1003) (by decide) tested1p13 survey1p13atp1003 v)
      (apply_pane (h:=8340000) (g:=1) (k:=13) (n:=95) (b:=1423) (by decide) tested1p13 survey1p13atp1423 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p13 (X : Verdict) (v : ∀ y ∈ hit1p13, X y.1 y.2.1 y.2.2) : Strip 8340000 1 13 1 X :=
  of_pane (span1p13j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1p13
