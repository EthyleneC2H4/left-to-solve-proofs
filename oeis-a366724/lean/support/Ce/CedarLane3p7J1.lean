import CedarLane3p7Base
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p7atp207 : Ark.batch (row 32511000 3 21 hit3p7 stored3p7) 207 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p7atp246 : Ark.batch (row 32511000 3 21 hit3p7 stored3p7) 246 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p7atp286 : Ark.batch (row 32511000 3 21 hit3p7 stored3p7) 286 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p7atp325 : Ark.batch (row 32511000 3 21 hit3p7 stored3p7) 325 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p7atp366 : Ark.batch (row 32511000 3 21 hit3p7 stored3p7) 366 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p7atp786 : Ark.batch (row 32511000 3 21 hit3p7 stored3p7) 786 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p7atp1206 : Ark.batch (row 32511000 3 21 hit3p7 stored3p7) 1206 150=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p7j1 (X : Verdict) (v : ∀ y ∈ hit3p7, X y.1 y.2.1 y.2.2) : Pane 32511000 3 7 207 1149 X :=
  (stitch (l:=207) (n:=118) (r₀:=325) (m:=1031) (j:=1149)
      (stitch (l:=207) (n:=39) (r₀:=246) (m:=79) (j:=118)
      (apply_pane (h:=32511000) (g:=3) (k:=7) (n:=39) (b:=207) (by decide) tested3p7 survey3p7atp207 v)
      (stitch (l:=246) (n:=40) (r₀:=286) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=7) (n:=40) (b:=246) (by decide) tested3p7 survey3p7atp246 v)
      (apply_pane (h:=32511000) (g:=3) (k:=7) (n:=39) (b:=286) (by decide) tested3p7 survey3p7atp286 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=325) (n:=461) (r₀:=786) (m:=570) (j:=1031)
      (stitch (l:=325) (n:=41) (r₀:=366) (m:=420) (j:=461)
      (apply_pane (h:=32511000) (g:=3) (k:=7) (n:=41) (b:=325) (by decide) tested3p7 survey3p7atp325 v)
      (apply_pane (h:=32511000) (g:=3) (k:=7) (n:=420) (b:=366) (by decide) tested3p7 survey3p7atp366 v) (by decide) (by decide))
      (stitch (l:=786) (n:=420) (r₀:=1206) (m:=150) (j:=570)
      (apply_pane (h:=32511000) (g:=3) (k:=7) (n:=420) (b:=786) (by decide) tested3p7 survey3p7atp786 v)
      (apply_pane (h:=32511000) (g:=3) (k:=7) (n:=150) (b:=1206) (by decide) tested3p7 survey3p7atp1206 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.span3p7j1
