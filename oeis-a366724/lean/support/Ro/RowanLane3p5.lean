import RowanSieve
namespace A366724.Rowan

def stored3p5 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p5i0 : stored3p5.all (genuine 96 15)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p5 : Valid 96 15 stored3p5 :=
  convert (portion3p5i0)

def hit3p5 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atn864 : Ark.batch (row 10360000 3 15 hit3p5 stored3p5) (-864) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atn444 : Ark.batch (row 10360000 3 15 hit3p5 stored3p5) (-444) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atn24 : Ark.batch (row 10360000 3 15 hit3p5 stored3p5) (-24) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp396 : Ark.batch (row 10360000 3 15 hit3p5 stored3p5) 396 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p5atp816 : Ark.batch (row 10360000 3 15 hit3p5 stored3p5) 816 49=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p5j0 (X : Verdict) (v : ∀ y ∈ hit3p5, X y.1 y.2.1 y.2.2) : Pane 10360000 3 5 (-864) 1729 X :=
  (stitch (l:=(-864)) (n:=840) (r₀:=(-24)) (m:=889) (j:=1729)
      (stitch (l:=(-864)) (n:=420) (r₀:=(-444)) (m:=420) (j:=840)
      (apply_pane (h:=10360000) (g:=3) (k:=5) (n:=420) (b:=(-864)) (by decide) tested3p5 survey3p5atn864 v)
      (apply_pane (h:=10360000) (g:=3) (k:=5) (n:=420) (b:=(-444)) (by decide) tested3p5 survey3p5atn444 v) (by decide) (by decide))
      (stitch (l:=(-24)) (n:=420) (r₀:=396) (m:=469) (j:=889)
      (apply_pane (h:=10360000) (g:=3) (k:=5) (n:=420) (b:=(-24)) (by decide) tested3p5 survey3p5atn24 v)
      (stitch (l:=396) (n:=420) (r₀:=816) (m:=49) (j:=469)
      (apply_pane (h:=10360000) (g:=3) (k:=5) (n:=420) (b:=396) (by decide) tested3p5 survey3p5atp396 v)
      (apply_pane (h:=10360000) (g:=3) (k:=5) (n:=49) (b:=816) (by decide) tested3p5 survey3p5atp816 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p5 (X : Verdict) (v : ∀ y ∈ hit3p5, X y.1 y.2.1 y.2.2) : Strip 10360000 3 5 1 X :=
  of_pane (span3p5j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset3p5
