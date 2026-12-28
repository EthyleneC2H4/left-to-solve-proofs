import CedarSieve
namespace A366724.Cedar

def stored1n20 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n20i0 : stored1n20.all (genuine 32 (-20))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n20 : Valid 32 (-20) stored1n20 :=
  convert (portion1n20i0)

def hit1n20 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n20atn652 : Ark.batch (row 15630000 1 (-20) hit1n20 stored1n20) (-652) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n20atn232 : Ark.batch (row 15630000 1 (-20) hit1n20 stored1n20) (-232) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n20atp188 : Ark.batch (row 15630000 1 (-20) hit1n20 stored1n20) 188 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n20atp608 : Ark.batch (row 15630000 1 (-20) hit1n20 stored1n20) 608 45=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n20j0 (X : Verdict) (v : ∀ y ∈ hit1n20, X y.1 y.2.1 y.2.2) : Pane 15630000 1 (-20) (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=840) (r₀:=188) (m:=465) (j:=1305)
      (stitch (l:=(-652)) (n:=420) (r₀:=(-232)) (m:=420) (j:=840)
      (apply_pane (h:=15630000) (g:=1) (k:=(-20)) (n:=420) (b:=(-652)) (by decide) tested1n20 survey1n20atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-20)) (n:=420) (b:=(-232)) (by decide) tested1n20 survey1n20atn232 v) (by decide) (by decide))
      (stitch (l:=188) (n:=420) (r₀:=608) (m:=45) (j:=465)
      (apply_pane (h:=15630000) (g:=1) (k:=(-20)) (n:=420) (b:=188) (by decide) tested1n20 survey1n20atp188 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-20)) (n:=45) (b:=608) (by decide) tested1n20 survey1n20atp608 v) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n20 (X : Verdict) (v : ∀ y ∈ hit1n20, X y.1 y.2.1 y.2.2) : Strip 15630000 1 (-20) 1 X :=
  of_pane (span1n20j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1n20
