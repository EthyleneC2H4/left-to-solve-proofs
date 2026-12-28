import HazelLane8p1Base
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1160 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1160 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1191 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1191 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1216 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1216 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1247 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1247 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1272 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1272 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1303 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1303 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1328 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1328 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1359 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1359 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1384 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1384 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1415 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1415 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p1atp1440 : Ark.batch (row 19920000 8 8 hit8p1 stored8p1) 1440 222=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span8p1j2 (X : Verdict) (v : ∀ y ∈ hit8p1, X y.1 y.2.1 y.2.2) : Pane 19920000 8 1 1160 502 X :=
  (stitch (l:=1160) (n:=143) (r₀:=1303) (m:=359) (j:=502)
      (stitch (l:=1160) (n:=56) (r₀:=1216) (m:=87) (j:=143)
      (stitch (l:=1160) (n:=31) (r₀:=1191) (m:=25) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=31) (b:=1160) (by decide) tested8p1 survey8p1atp1160 v)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=25) (b:=1191) (by decide) tested8p1 survey8p1atp1191 v) (by decide) (by decide))
      (stitch (l:=1216) (n:=31) (r₀:=1247) (m:=56) (j:=87)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=31) (b:=1216) (by decide) tested8p1 survey8p1atp1216 v)
      (stitch (l:=1247) (n:=25) (r₀:=1272) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=25) (b:=1247) (by decide) tested8p1 survey8p1atp1247 v)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=31) (b:=1272) (by decide) tested8p1 survey8p1atp1272 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1303) (n:=81) (r₀:=1384) (m:=278) (j:=359)
      (stitch (l:=1303) (n:=25) (r₀:=1328) (m:=56) (j:=81)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=25) (b:=1303) (by decide) tested8p1 survey8p1atp1303 v)
      (stitch (l:=1328) (n:=31) (r₀:=1359) (m:=25) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=31) (b:=1328) (by decide) tested8p1 survey8p1atp1328 v)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=25) (b:=1359) (by decide) tested8p1 survey8p1atp1359 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1384) (n:=31) (r₀:=1415) (m:=247) (j:=278)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=31) (b:=1384) (by decide) tested8p1 survey8p1atp1384 v)
      (stitch (l:=1415) (n:=25) (r₀:=1440) (m:=222) (j:=247)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=25) (b:=1415) (by decide) tested8p1 survey8p1atp1415 v)
      (apply_pane (h:=19920000) (g:=8) (k:=1) (n:=222) (b:=1440) (by decide) tested8p1 survey8p1atp1440 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.span8p1j2
