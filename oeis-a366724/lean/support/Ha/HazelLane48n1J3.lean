import HazelLane48n1Base
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48n1atp3927 : Ark.batch (row 65770000 48 (-48) hit48n1 stored48n1) 3927 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48n1atp4347 : Ark.batch (row 65770000 48 (-48) hit48n1 stored48n1) 4347 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48n1atp4767 : Ark.batch (row 65770000 48 (-48) hit48n1 stored48n1) 4767 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48n1atp5187 : Ark.batch (row 65770000 48 (-48) hit48n1 stored48n1) 5187 295=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span48n1j3 (X : Verdict) (v : ∀ y ∈ hit48n1, X y.1 y.2.1 y.2.2) : Pane 65770000 48 (-1) 3927 1555 X :=
  (stitch (l:=3927) (n:=840) (r₀:=4767) (m:=715) (j:=1555)
      (stitch (l:=3927) (n:=420) (r₀:=4347) (m:=420) (j:=840)
      (apply_pane (h:=65770000) (g:=48) (k:=(-1)) (n:=420) (b:=3927) (by decide) tested48n1 survey48n1atp3927 v)
      (apply_pane (h:=65770000) (g:=48) (k:=(-1)) (n:=420) (b:=4347) (by decide) tested48n1 survey48n1atp4347 v) (by decide) (by decide))
      (stitch (l:=4767) (n:=420) (r₀:=5187) (m:=295) (j:=715)
      (apply_pane (h:=65770000) (g:=48) (k:=(-1)) (n:=420) (b:=4767) (by decide) tested48n1 survey48n1atp4767 v)
      (apply_pane (h:=65770000) (g:=48) (k:=(-1)) (n:=295) (b:=5187) (by decide) tested48n1 survey48n1atp5187 v) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.span48n1j3
