import CedarSieve
namespace A366724.Cedar

def stored1n18 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n18i0 : stored1n18.all (genuine 32 (-18))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n18 : Valid 32 (-18) stored1n18 :=
  convert (portion1n18i0)

def hit1n18 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n18atn652 : Ark.batch (row 15630000 1 (-18) hit1n18 stored1n18) (-652) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n18atn232 : Ark.batch (row 15630000 1 (-18) hit1n18 stored1n18) (-232) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n18atp188 : Ark.batch (row 15630000 1 (-18) hit1n18 stored1n18) 188 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n18atp608 : Ark.batch (row 15630000 1 (-18) hit1n18 stored1n18) 608 45=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n18j0 (X : Verdict) (v : ∀ y ∈ hit1n18, X y.1 y.2.1 y.2.2) : Pane 15630000 1 (-18) (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=840) (r₀:=188) (m:=465) (j:=1305)
      (stitch (l:=(-652)) (n:=420) (r₀:=(-232)) (m:=420) (j:=840)
      (apply_pane (h:=15630000) (g:=1) (k:=(-18)) (n:=420) (b:=(-652)) (by decide) tested1n18 survey1n18atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-18)) (n:=420) (b:=(-232)) (by decide) tested1n18 survey1n18atn232 v) (by decide) (by decide))
      (stitch (l:=188) (n:=420) (r₀:=608) (m:=45) (j:=465)
      (apply_pane (h:=15630000) (g:=1) (k:=(-18)) (n:=420) (b:=188) (by decide) tested1n18 survey1n18atp188 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-18)) (n:=45) (b:=608) (by decide) tested1n18 survey1n18atp608 v) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n18 (X : Verdict) (v : ∀ y ∈ hit1n18, X y.1 y.2.1 y.2.2) : Strip 15630000 1 (-18) 1 X :=
  of_pane (span1n18j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1n18
