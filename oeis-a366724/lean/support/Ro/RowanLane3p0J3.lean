import RowanLane3p0Base
namespace A366724.Rowan

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp667 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 667 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp677 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 677 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp688 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 688 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp699 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 699 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp709 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 709 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp720 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 720 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp731 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 731 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp741 : Ark.batch (row 10360000 3 0 hit3p0 stored3p0) 741 124=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p0j3 (X : Verdict) (v : ∀ y ∈ hit3p0, X y.1 y.2.1 y.2.2) : Pane 10360000 3 0 667 198 X :=
  (stitch (l:=667) (n:=42) (r₀:=709) (m:=156) (j:=198)
      (stitch (l:=667) (n:=21) (r₀:=688) (m:=21) (j:=42)
      (stitch (l:=667) (n:=10) (r₀:=677) (m:=11) (j:=21)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=10) (b:=667) (by decide) tested3p0 survey3p0atp667 v)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=11) (b:=677) (by decide) tested3p0 survey3p0atp677 v) (by decide) (by decide))
      (stitch (l:=688) (n:=11) (r₀:=699) (m:=10) (j:=21)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=11) (b:=688) (by decide) tested3p0 survey3p0atp688 v)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=10) (b:=699) (by decide) tested3p0 survey3p0atp699 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=709) (n:=22) (r₀:=731) (m:=134) (j:=156)
      (stitch (l:=709) (n:=11) (r₀:=720) (m:=11) (j:=22)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=11) (b:=709) (by decide) tested3p0 survey3p0atp709 v)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=11) (b:=720) (by decide) tested3p0 survey3p0atp720 v) (by decide) (by decide))
      (stitch (l:=731) (n:=10) (r₀:=741) (m:=124) (j:=134)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=10) (b:=731) (by decide) tested3p0 survey3p0atp731 v)
      (apply_pane (h:=10360000) (g:=3) (k:=0) (n:=124) (b:=741) (by decide) tested3p0 survey3p0atp741 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan
#print axioms A366724.Rowan.span3p0j3
