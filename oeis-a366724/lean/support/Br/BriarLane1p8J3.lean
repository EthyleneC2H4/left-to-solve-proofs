import BriarLane1p8Base
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp812 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 812 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp826 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 826 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp840 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 840 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp853 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 853 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp867 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 867 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp880 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 880 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp894 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 894 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp908 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 908 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp922 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 922 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p8atp1342 : Ark.batch (row 8340000 1 8 hit1p8 stored1p8) 1342 176=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p8j3 (X : Verdict) (v : ∀ y ∈ hit1p8, X y.1 y.2.1 y.2.2) : Pane 8340000 1 8 812 706 X :=
  (stitch (l:=812) (n:=68) (r₀:=880) (m:=638) (j:=706)
      (stitch (l:=812) (n:=28) (r₀:=840) (m:=40) (j:=68)
      (stitch (l:=812) (n:=14) (r₀:=826) (m:=14) (j:=28)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=14) (b:=812) (by decide) tested1p8 survey1p8atp812 v)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=14) (b:=826) (by decide) tested1p8 survey1p8atp826 v) (by decide) (by decide))
      (stitch (l:=840) (n:=13) (r₀:=853) (m:=27) (j:=40)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=13) (b:=840) (by decide) tested1p8 survey1p8atp840 v)
      (stitch (l:=853) (n:=14) (r₀:=867) (m:=13) (j:=27)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=14) (b:=853) (by decide) tested1p8 survey1p8atp853 v)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=13) (b:=867) (by decide) tested1p8 survey1p8atp867 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=880) (n:=28) (r₀:=908) (m:=610) (j:=638)
      (stitch (l:=880) (n:=14) (r₀:=894) (m:=14) (j:=28)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=14) (b:=880) (by decide) tested1p8 survey1p8atp880 v)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=14) (b:=894) (by decide) tested1p8 survey1p8atp894 v) (by decide) (by decide))
      (stitch (l:=908) (n:=14) (r₀:=922) (m:=596) (j:=610)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=14) (b:=908) (by decide) tested1p8 survey1p8atp908 v)
      (stitch (l:=922) (n:=420) (r₀:=1342) (m:=176) (j:=596)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=420) (b:=922) (by decide) tested1p8 survey1p8atp922 v)
      (apply_pane (h:=8340000) (g:=1) (k:=8) (n:=176) (b:=1342) (by decide) tested1p8 survey1p8atp1342 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.span1p8j3
