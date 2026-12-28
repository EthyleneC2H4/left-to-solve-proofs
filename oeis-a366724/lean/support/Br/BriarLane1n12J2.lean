import BriarLane1n12Base
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp884 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 884 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp898 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 898 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp912 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 912 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp926 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 926 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp940 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 940 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp954 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 954 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp968 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 968 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp982 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 982 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp996 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 996 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n12atp1416 : Ark.batch (row 8340000 1 (-12) hit1n12 stored1n12) 1416 102=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n12j2 (X : Verdict) (v : ∀ y ∈ hit1n12, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-12) 884 634 X :=
  (stitch (l:=884) (n:=70) (r₀:=954) (m:=564) (j:=634)
      (stitch (l:=884) (n:=28) (r₀:=912) (m:=42) (j:=70)
      (stitch (l:=884) (n:=14) (r₀:=898) (m:=14) (j:=28)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=884) (by decide) tested1n12 survey1n12atp884 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=898) (by decide) tested1n12 survey1n12atp898 v) (by decide) (by decide))
      (stitch (l:=912) (n:=14) (r₀:=926) (m:=28) (j:=42)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=912) (by decide) tested1n12 survey1n12atp912 v)
      (stitch (l:=926) (n:=14) (r₀:=940) (m:=14) (j:=28)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=926) (by decide) tested1n12 survey1n12atp926 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=940) (by decide) tested1n12 survey1n12atp940 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=954) (n:=28) (r₀:=982) (m:=536) (j:=564)
      (stitch (l:=954) (n:=14) (r₀:=968) (m:=14) (j:=28)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=954) (by decide) tested1n12 survey1n12atp954 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=968) (by decide) tested1n12 survey1n12atp968 v) (by decide) (by decide))
      (stitch (l:=982) (n:=14) (r₀:=996) (m:=522) (j:=536)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=14) (b:=982) (by decide) tested1n12 survey1n12atp982 v)
      (stitch (l:=996) (n:=420) (r₀:=1416) (m:=102) (j:=522)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=420) (b:=996) (by decide) tested1n12 survey1n12atp996 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-12)) (n:=102) (b:=1416) (by decide) tested1n12 survey1n12atp1416 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.span1n12j2
