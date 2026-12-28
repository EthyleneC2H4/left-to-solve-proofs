import HazelLane24p1Base
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2343 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2343 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2368 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2368 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2399 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2399 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2424 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2424 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2455 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2455 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2480 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2480 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2511 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2511 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2536 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2536 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2567 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2567 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp2987 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 2987 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p1atp3407 : Ark.batch (row 41430000 24 24 hit24p1 stored24p1) 3407 47=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span24p1j4 (X : Verdict) (v : ∀ y ∈ hit24p1, X y.1 y.2.1 y.2.2) : Pane 41430000 24 1 2343 1111 X :=
  (stitch (l:=2343) (n:=137) (r₀:=2480) (m:=974) (j:=1111)
      (stitch (l:=2343) (n:=56) (r₀:=2399) (m:=81) (j:=137)
      (stitch (l:=2343) (n:=25) (r₀:=2368) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=25) (b:=2343) (by decide) tested24p1 survey24p1atp2343 v)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=31) (b:=2368) (by decide) tested24p1 survey24p1atp2368 v) (by decide) (by decide))
      (stitch (l:=2399) (n:=25) (r₀:=2424) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=25) (b:=2399) (by decide) tested24p1 survey24p1atp2399 v)
      (stitch (l:=2424) (n:=31) (r₀:=2455) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=31) (b:=2424) (by decide) tested24p1 survey24p1atp2424 v)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=25) (b:=2455) (by decide) tested24p1 survey24p1atp2455 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2480) (n:=87) (r₀:=2567) (m:=887) (j:=974)
      (stitch (l:=2480) (n:=31) (r₀:=2511) (m:=56) (j:=87)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=31) (b:=2480) (by decide) tested24p1 survey24p1atp2480 v)
      (stitch (l:=2511) (n:=25) (r₀:=2536) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=25) (b:=2511) (by decide) tested24p1 survey24p1atp2511 v)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=31) (b:=2536) (by decide) tested24p1 survey24p1atp2536 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2567) (n:=420) (r₀:=2987) (m:=467) (j:=887)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=420) (b:=2567) (by decide) tested24p1 survey24p1atp2567 v)
      (stitch (l:=2987) (n:=420) (r₀:=3407) (m:=47) (j:=467)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=420) (b:=2987) (by decide) tested24p1 survey24p1atp2987 v)
      (apply_pane (h:=41430000) (g:=24) (k:=1) (n:=47) (b:=3407) (by decide) tested24p1 survey24p1atp3407 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.span24p1j4
