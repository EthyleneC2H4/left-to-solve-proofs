import HazelLane48p1Base
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48p1atp3447 : Ark.batch (row 65770000 48 48 hit48p1 stored48p1) 3447 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48p1atp3867 : Ark.batch (row 65770000 48 48 hit48p1 stored48p1) 3867 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48p1atp4287 : Ark.batch (row 65770000 48 48 hit48p1 stored48p1) 4287 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48p1atp4707 : Ark.batch (row 65770000 48 48 hit48p1 stored48p1) 4707 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey48p1atp5127 : Ark.batch (row 65770000 48 48 hit48p1 stored48p1) 5127 355=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span48p1j3 (X : Verdict) (v : ∀ y ∈ hit48p1, X y.1 y.2.1 y.2.2) : Pane 65770000 48 1 3447 2035 X :=
  (stitch (l:=3447) (n:=840) (r₀:=4287) (m:=1195) (j:=2035)
      (stitch (l:=3447) (n:=420) (r₀:=3867) (m:=420) (j:=840)
      (apply_pane (h:=65770000) (g:=48) (k:=1) (n:=420) (b:=3447) (by decide) tested48p1 survey48p1atp3447 v)
      (apply_pane (h:=65770000) (g:=48) (k:=1) (n:=420) (b:=3867) (by decide) tested48p1 survey48p1atp3867 v) (by decide) (by decide))
      (stitch (l:=4287) (n:=420) (r₀:=4707) (m:=775) (j:=1195)
      (apply_pane (h:=65770000) (g:=48) (k:=1) (n:=420) (b:=4287) (by decide) tested48p1 survey48p1atp4287 v)
      (stitch (l:=4707) (n:=420) (r₀:=5127) (m:=355) (j:=775)
      (apply_pane (h:=65770000) (g:=48) (k:=1) (n:=420) (b:=4707) (by decide) tested48p1 survey48p1atp4707 v)
      (apply_pane (h:=65770000) (g:=48) (k:=1) (n:=355) (b:=5127) (by decide) tested48p1 survey48p1atp5127 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.span48p1j3
