import BriarLane1n4Base
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp1274 : Ark.batch (row 8340000 1 (-4) hit1n4 stored1n4) 1274 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp1288 : Ark.batch (row 8340000 1 (-4) hit1n4 stored1n4) 1288 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp1302 : Ark.batch (row 8340000 1 (-4) hit1n4 stored1n4) 1302 216=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n4j3 (X : Verdict) (v : ∀ y ∈ hit1n4, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-4) 1274 244 X :=
  (stitch (l:=1274) (n:=14) (r₀:=1288) (m:=230) (j:=244)
      (apply_pane (h:=8340000) (g:=1) (k:=(-4)) (n:=14) (b:=1274) (by decide) tested1n4 survey1n4atp1274 v)
      (stitch (l:=1288) (n:=14) (r₀:=1302) (m:=216) (j:=230)
      (apply_pane (h:=8340000) (g:=1) (k:=(-4)) (n:=14) (b:=1288) (by decide) tested1n4 survey1n4atp1288 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-4)) (n:=216) (b:=1302) (by decide) tested1n4 survey1n4atp1302 v) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.span1n4j3
