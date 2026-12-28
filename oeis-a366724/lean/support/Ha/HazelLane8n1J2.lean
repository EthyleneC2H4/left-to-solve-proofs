import HazelLane8n1Base
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1007 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1007 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1032 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1032 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1063 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1063 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1088 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1088 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1119 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1119 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1144 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1144 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1175 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1175 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1200 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1200 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1231 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1231 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1256 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1256 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n1atp1287 : Ark.batch (row 19920000 8 (-8) hit8n1 stored8n1) 1287 375=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span8n1j2 (X : Verdict) (v : ∀ y ∈ hit8n1, X y.1 y.2.1 y.2.2) : Pane 19920000 8 (-1) 1007 655 X :=
  (stitch (l:=1007) (n:=137) (r₀:=1144) (m:=518) (j:=655)
      (stitch (l:=1007) (n:=56) (r₀:=1063) (m:=81) (j:=137)
      (stitch (l:=1007) (n:=25) (r₀:=1032) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=25) (b:=1007) (by decide) tested8n1 survey8n1atp1007 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=31) (b:=1032) (by decide) tested8n1 survey8n1atp1032 v) (by decide) (by decide))
      (stitch (l:=1063) (n:=25) (r₀:=1088) (m:=56) (j:=81)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=25) (b:=1063) (by decide) tested8n1 survey8n1atp1063 v)
      (stitch (l:=1088) (n:=31) (r₀:=1119) (m:=25) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=31) (b:=1088) (by decide) tested8n1 survey8n1atp1088 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=25) (b:=1119) (by decide) tested8n1 survey8n1atp1119 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1144) (n:=87) (r₀:=1231) (m:=431) (j:=518)
      (stitch (l:=1144) (n:=31) (r₀:=1175) (m:=56) (j:=87)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=31) (b:=1144) (by decide) tested8n1 survey8n1atp1144 v)
      (stitch (l:=1175) (n:=25) (r₀:=1200) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=25) (b:=1175) (by decide) tested8n1 survey8n1atp1175 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=31) (b:=1200) (by decide) tested8n1 survey8n1atp1200 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1231) (n:=25) (r₀:=1256) (m:=406) (j:=431)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=25) (b:=1231) (by decide) tested8n1 survey8n1atp1231 v)
      (stitch (l:=1256) (n:=31) (r₀:=1287) (m:=375) (j:=406)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=31) (b:=1256) (by decide) tested8n1 survey8n1atp1256 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-1)) (n:=375) (b:=1287) (by decide) tested8n1 survey8n1atp1287 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.span8n1j2
