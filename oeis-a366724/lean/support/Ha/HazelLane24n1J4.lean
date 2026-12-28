import HazelLane24n1Base
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2352 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2352 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2383 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2383 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2408 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2408 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2439 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2439 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2464 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2464 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2495 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2495 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2520 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2520 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2551 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2551 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2576 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2576 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp2996 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 2996 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n1atp3416 : Ark.batch (row 41430000 24 (-24) hit24n1 stored24n1) 3416 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span24n1j4 (X : Verdict) (v : ∀ y ∈ hit24n1, X y.1 y.2.1 y.2.2) : Pane 41430000 24 (-1) 2352 1102 X :=
  (stitch (l:=2352) (n:=143) (r₀:=2495) (m:=959) (j:=1102)
      (stitch (l:=2352) (n:=56) (r₀:=2408) (m:=87) (j:=143)
      (stitch (l:=2352) (n:=31) (r₀:=2383) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=31) (b:=2352) (by decide) tested24n1 survey24n1atp2352 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=25) (b:=2383) (by decide) tested24n1 survey24n1atp2383 v) (by decide) (by decide))
      (stitch (l:=2408) (n:=31) (r₀:=2439) (m:=56) (j:=87)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=31) (b:=2408) (by decide) tested24n1 survey24n1atp2408 v)
      (stitch (l:=2439) (n:=25) (r₀:=2464) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=25) (b:=2439) (by decide) tested24n1 survey24n1atp2439 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=31) (b:=2464) (by decide) tested24n1 survey24n1atp2464 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2495) (n:=81) (r₀:=2576) (m:=878) (j:=959)
      (stitch (l:=2495) (n:=25) (r₀:=2520) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=25) (b:=2495) (by decide) tested24n1 survey24n1atp2495 v)
      (stitch (l:=2520) (n:=31) (r₀:=2551) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=31) (b:=2520) (by decide) tested24n1 survey24n1atp2520 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=25) (b:=2551) (by decide) tested24n1 survey24n1atp2551 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2576) (n:=420) (r₀:=2996) (m:=458) (j:=878)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=420) (b:=2576) (by decide) tested24n1 survey24n1atp2576 v)
      (stitch (l:=2996) (n:=420) (r₀:=3416) (m:=38) (j:=458)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=420) (b:=2996) (by decide) tested24n1 survey24n1atp2996 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-1)) (n:=38) (b:=3416) (by decide) tested24n1 survey24n1atp3416 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.span24n1j4
