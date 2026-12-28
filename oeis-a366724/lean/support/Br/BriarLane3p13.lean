import BriarSieve
namespace A366724.Briar

def stored3p13 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p13i0 : stored3p13.all (genuine 96 39)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p13 : Valid 96 39 stored3p13 :=
  convert (portion3p13i0)

def hit3p13 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn3155 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-3155) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn2735 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-2735) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn2315 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-2315) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn1895 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-1895) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn1475 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-1475) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn1055 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-1055) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn635 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-635) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atn215 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) (-215) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp205 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 205 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp625 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 625 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp1045 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 1045 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp1465 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 1465 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp1885 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 1885 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp2305 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 2305 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp2725 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 2725 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p13atp3145 : Ark.batch (row 17350000 3 39 hit3p13 stored3p13) 3145 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p13j0 (X : Verdict) (v : ∀ y ∈ hit3p13, X y.1 y.2.1 y.2.2) : Pane 17350000 3 13 (-3155) 6311 X :=
  (stitch (l:=(-3155)) (n:=3360) (r₀:=205) (m:=2951) (j:=6311)
      (stitch (l:=(-3155)) (n:=1680) (r₀:=(-1475)) (m:=1680) (j:=3360)
      (stitch (l:=(-3155)) (n:=840) (r₀:=(-2315)) (m:=840) (j:=1680)
      (stitch (l:=(-3155)) (n:=420) (r₀:=(-2735)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-3155)) (by decide) tested3p13 survey3p13atn3155 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-2735)) (by decide) tested3p13 survey3p13atn2735 v) (by decide) (by decide))
      (stitch (l:=(-2315)) (n:=420) (r₀:=(-1895)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-2315)) (by decide) tested3p13 survey3p13atn2315 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-1895)) (by decide) tested3p13 survey3p13atn1895 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1475)) (n:=840) (r₀:=(-635)) (m:=840) (j:=1680)
      (stitch (l:=(-1475)) (n:=420) (r₀:=(-1055)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-1475)) (by decide) tested3p13 survey3p13atn1475 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-1055)) (by decide) tested3p13 survey3p13atn1055 v) (by decide) (by decide))
      (stitch (l:=(-635)) (n:=420) (r₀:=(-215)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-635)) (by decide) tested3p13 survey3p13atn635 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=(-215)) (by decide) tested3p13 survey3p13atn215 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=205) (n:=1680) (r₀:=1885) (m:=1271) (j:=2951)
      (stitch (l:=205) (n:=840) (r₀:=1045) (m:=840) (j:=1680)
      (stitch (l:=205) (n:=420) (r₀:=625) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=205) (by decide) tested3p13 survey3p13atp205 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=625) (by decide) tested3p13 survey3p13atp625 v) (by decide) (by decide))
      (stitch (l:=1045) (n:=420) (r₀:=1465) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=1045) (by decide) tested3p13 survey3p13atp1045 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=1465) (by decide) tested3p13 survey3p13atp1465 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1885) (n:=840) (r₀:=2725) (m:=431) (j:=1271)
      (stitch (l:=1885) (n:=420) (r₀:=2305) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=1885) (by decide) tested3p13 survey3p13atp1885 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=2305) (by decide) tested3p13 survey3p13atp2305 v) (by decide) (by decide))
      (stitch (l:=2725) (n:=420) (r₀:=3145) (m:=11) (j:=431)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=420) (b:=2725) (by decide) tested3p13 survey3p13atp2725 v)
      (apply_pane (h:=17350000) (g:=3) (k:=13) (n:=11) (b:=3145) (by decide) tested3p13 survey3p13atp3145 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p13 (X : Verdict) (v : ∀ y ∈ hit3p13, X y.1 y.2.1 y.2.2) : Strip 17350000 3 13 1 X :=
  of_pane (span3p13j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset3p13
