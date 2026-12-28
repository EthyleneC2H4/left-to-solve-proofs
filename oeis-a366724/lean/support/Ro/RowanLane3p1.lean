import RowanSieve
namespace A366724.Rowan

def stored3p1 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p1i0 : stored3p1.all (genuine 96 3)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p1 : Valid 96 3 stored3p1 :=
  convert (portion3p1i0)

def hit3p1 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atn864 : Ark.batch (row 10360000 3 3 hit3p1 stored3p1) (-864) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atn444 : Ark.batch (row 10360000 3 3 hit3p1 stored3p1) (-444) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atn24 : Ark.batch (row 10360000 3 3 hit3p1 stored3p1) (-24) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp396 : Ark.batch (row 10360000 3 3 hit3p1 stored3p1) 396 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p1atp816 : Ark.batch (row 10360000 3 3 hit3p1 stored3p1) 816 49=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p1j0 (X : Verdict) (v : ∀ y ∈ hit3p1, X y.1 y.2.1 y.2.2) : Pane 10360000 3 1 (-864) 1729 X :=
  (stitch (l:=(-864)) (n:=840) (r₀:=(-24)) (m:=889) (j:=1729)
      (stitch (l:=(-864)) (n:=420) (r₀:=(-444)) (m:=420) (j:=840)
      (apply_pane (h:=10360000) (g:=3) (k:=1) (n:=420) (b:=(-864)) (by decide) tested3p1 survey3p1atn864 v)
      (apply_pane (h:=10360000) (g:=3) (k:=1) (n:=420) (b:=(-444)) (by decide) tested3p1 survey3p1atn444 v) (by decide) (by decide))
      (stitch (l:=(-24)) (n:=420) (r₀:=396) (m:=469) (j:=889)
      (apply_pane (h:=10360000) (g:=3) (k:=1) (n:=420) (b:=(-24)) (by decide) tested3p1 survey3p1atn24 v)
      (stitch (l:=396) (n:=420) (r₀:=816) (m:=49) (j:=469)
      (apply_pane (h:=10360000) (g:=3) (k:=1) (n:=420) (b:=396) (by decide) tested3p1 survey3p1atp396 v)
      (apply_pane (h:=10360000) (g:=3) (k:=1) (n:=49) (b:=816) (by decide) tested3p1 survey3p1atp816 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p1 (X : Verdict) (v : ∀ y ∈ hit3p1, X y.1 y.2.1 y.2.2) : Strip 10360000 3 1 1 X :=
  of_pane (span3p1j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset3p1
