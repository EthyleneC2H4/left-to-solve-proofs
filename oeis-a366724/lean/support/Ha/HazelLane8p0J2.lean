import HazelLane8p0Base
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1032 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1032 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1063 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1063 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1088 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1088 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1119 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1119 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1144 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1144 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1175 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1175 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1200 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1200 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1231 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1231 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1256 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1256 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1287 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1287 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1312 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1312 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1343 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1343 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1368 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1368 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1399 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1399 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8p0atp1424 : Ark.batch (row 19920000 8 0 hit8p0 stored8p0) 1424 238=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span8p0j2 (X : Verdict) (v : ∀ y ∈ hit8p0, X y.1 y.2.1 y.2.2) : Pane 19920000 8 0 1032 630 X :=
  (stitch (l:=1032) (n:=199) (r₀:=1231) (m:=431) (j:=630)
      (stitch (l:=1032) (n:=87) (r₀:=1119) (m:=112) (j:=199)
      (stitch (l:=1032) (n:=31) (r₀:=1063) (m:=56) (j:=87)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=31) (b:=1032) (by decide) tested8p0 survey8p0atp1032 v)
      (stitch (l:=1063) (n:=25) (r₀:=1088) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=25) (b:=1063) (by decide) tested8p0 survey8p0atp1063 v)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=31) (b:=1088) (by decide) tested8p0 survey8p0atp1088 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1119) (n:=56) (r₀:=1175) (m:=56) (j:=112)
      (stitch (l:=1119) (n:=25) (r₀:=1144) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=25) (b:=1119) (by decide) tested8p0 survey8p0atp1119 v)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=31) (b:=1144) (by decide) tested8p0 survey8p0atp1144 v) (by decide) (by decide))
      (stitch (l:=1175) (n:=25) (r₀:=1200) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=25) (b:=1175) (by decide) tested8p0 survey8p0atp1175 v)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=31) (b:=1200) (by decide) tested8p0 survey8p0atp1200 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1231) (n:=112) (r₀:=1343) (m:=319) (j:=431)
      (stitch (l:=1231) (n:=56) (r₀:=1287) (m:=56) (j:=112)
      (stitch (l:=1231) (n:=25) (r₀:=1256) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=25) (b:=1231) (by decide) tested8p0 survey8p0atp1231 v)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=31) (b:=1256) (by decide) tested8p0 survey8p0atp1256 v) (by decide) (by decide))
      (stitch (l:=1287) (n:=25) (r₀:=1312) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=25) (b:=1287) (by decide) tested8p0 survey8p0atp1287 v)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=31) (b:=1312) (by decide) tested8p0 survey8p0atp1312 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1343) (n:=56) (r₀:=1399) (m:=263) (j:=319)
      (stitch (l:=1343) (n:=25) (r₀:=1368) (m:=31) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=25) (b:=1343) (by decide) tested8p0 survey8p0atp1343 v)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=31) (b:=1368) (by decide) tested8p0 survey8p0atp1368 v) (by decide) (by decide))
      (stitch (l:=1399) (n:=25) (r₀:=1424) (m:=238) (j:=263)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=25) (b:=1399) (by decide) tested8p0 survey8p0atp1399 v)
      (apply_pane (h:=19920000) (g:=8) (k:=0) (n:=238) (b:=1424) (by decide) tested8p0 survey8p0atp1424 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.span8p0j2
