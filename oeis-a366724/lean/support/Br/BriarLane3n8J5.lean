import BriarLane3n8Base
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp2214 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 2214 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp2227 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 2227 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp2241 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 2241 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp2255 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 2255 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp2269 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 2269 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp2283 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 2283 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp2703 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 2703 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp3123 : Ark.batch (row 17350000 3 (-24) hit3n8 stored3n8) 3123 33=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n8j5 (X : Verdict) (v : ∀ y ∈ hit3n8, X y.1 y.2.1 y.2.2) : Pane 17350000 3 (-8) 2214 942 X :=
  (stitch (l:=2214) (n:=55) (r₀:=2269) (m:=887) (j:=942)
      (stitch (l:=2214) (n:=27) (r₀:=2241) (m:=28) (j:=55)
      (stitch (l:=2214) (n:=13) (r₀:=2227) (m:=14) (j:=27)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=13) (b:=2214) (by decide) tested3n8 survey3n8atp2214 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=14) (b:=2227) (by decide) tested3n8 survey3n8atp2227 v) (by decide) (by decide))
      (stitch (l:=2241) (n:=14) (r₀:=2255) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=14) (b:=2241) (by decide) tested3n8 survey3n8atp2241 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=14) (b:=2255) (by decide) tested3n8 survey3n8atp2255 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2269) (n:=434) (r₀:=2703) (m:=453) (j:=887)
      (stitch (l:=2269) (n:=14) (r₀:=2283) (m:=420) (j:=434)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=14) (b:=2269) (by decide) tested3n8 survey3n8atp2269 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=420) (b:=2283) (by decide) tested3n8 survey3n8atp2283 v) (by decide) (by decide))
      (stitch (l:=2703) (n:=420) (r₀:=3123) (m:=33) (j:=453)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=420) (b:=2703) (by decide) tested3n8 survey3n8atp2703 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-8)) (n:=33) (b:=3123) (by decide) tested3n8 survey3n8atp3123 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.span3n8j5
