import BriarLane1n8Base
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1320 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1320 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1333 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1333 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1347 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1347 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1360 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1360 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1374 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1374 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1388 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1388 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1402 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1402 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1416 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1416 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp1429 : Ark.batch (row 8340000 1 (-8) hit1n8 stored1n8) 1429 89=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n8j3 (X : Verdict) (v : ∀ y ∈ hit1n8, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-8) 1320 198 X :=
  (stitch (l:=1320) (n:=54) (r₀:=1374) (m:=144) (j:=198)
      (stitch (l:=1320) (n:=27) (r₀:=1347) (m:=27) (j:=54)
      (stitch (l:=1320) (n:=13) (r₀:=1333) (m:=14) (j:=27)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=13) (b:=1320) (by decide) tested1n8 survey1n8atp1320 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=14) (b:=1333) (by decide) tested1n8 survey1n8atp1333 v) (by decide) (by decide))
      (stitch (l:=1347) (n:=13) (r₀:=1360) (m:=14) (j:=27)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=13) (b:=1347) (by decide) tested1n8 survey1n8atp1347 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=14) (b:=1360) (by decide) tested1n8 survey1n8atp1360 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1374) (n:=28) (r₀:=1402) (m:=116) (j:=144)
      (stitch (l:=1374) (n:=14) (r₀:=1388) (m:=14) (j:=28)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=14) (b:=1374) (by decide) tested1n8 survey1n8atp1374 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=14) (b:=1388) (by decide) tested1n8 survey1n8atp1388 v) (by decide) (by decide))
      (stitch (l:=1402) (n:=14) (r₀:=1416) (m:=102) (j:=116)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=14) (b:=1402) (by decide) tested1n8 survey1n8atp1402 v)
      (stitch (l:=1416) (n:=13) (r₀:=1429) (m:=89) (j:=102)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=13) (b:=1416) (by decide) tested1n8 survey1n8atp1416 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-8)) (n:=89) (b:=1429) (by decide) tested1n8 survey1n8atp1429 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.span1n8j3
