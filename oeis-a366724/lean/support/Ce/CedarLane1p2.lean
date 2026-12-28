import CedarSieve
namespace A366724.Cedar

def stored1p2 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p2i0 : stored1p2.all (genuine 32 2)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p2 : Valid 32 2 stored1p2 :=
  convert (portion1p2i0)

def hit1p2 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn652 : Ark.batch (row 15630000 1 2 hit1p2 stored1p2) (-652) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn232 : Ark.batch (row 15630000 1 2 hit1p2 stored1p2) (-232) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp188 : Ark.batch (row 15630000 1 2 hit1p2 stored1p2) 188 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp608 : Ark.batch (row 15630000 1 2 hit1p2 stored1p2) 608 45=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p2j0 (X : Verdict) (v : ∀ y ∈ hit1p2, X y.1 y.2.1 y.2.2) : Pane 15630000 1 2 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=840) (r₀:=188) (m:=465) (j:=1305)
      (stitch (l:=(-652)) (n:=420) (r₀:=(-232)) (m:=420) (j:=840)
      (apply_pane (h:=15630000) (g:=1) (k:=2) (n:=420) (b:=(-652)) (by decide) tested1p2 survey1p2atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=2) (n:=420) (b:=(-232)) (by decide) tested1p2 survey1p2atn232 v) (by decide) (by decide))
      (stitch (l:=188) (n:=420) (r₀:=608) (m:=45) (j:=465)
      (apply_pane (h:=15630000) (g:=1) (k:=2) (n:=420) (b:=188) (by decide) tested1p2 survey1p2atp188 v)
      (apply_pane (h:=15630000) (g:=1) (k:=2) (n:=45) (b:=608) (by decide) tested1p2 survey1p2atp608 v) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p2 (X : Verdict) (v : ∀ y ∈ hit1p2, X y.1 y.2.1 y.2.2) : Strip 15630000 1 2 1 X :=
  of_pane (span1p2j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p2
