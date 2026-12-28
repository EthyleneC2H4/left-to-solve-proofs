import CedarSieve
namespace A366724.Cedar

def stored1p27 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p27i0 : stored1p27.all (genuine 32 27)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p27 : Valid 32 27 stored1p27 :=
  convert (portion1p27i0)

def hit1p27 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p27atn652 : Ark.batch (row 15630000 1 27 hit1p27 stored1p27) (-652) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p27atn232 : Ark.batch (row 15630000 1 27 hit1p27 stored1p27) (-232) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p27atp188 : Ark.batch (row 15630000 1 27 hit1p27 stored1p27) 188 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p27atp608 : Ark.batch (row 15630000 1 27 hit1p27 stored1p27) 608 45=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p27j0 (X : Verdict) (v : ∀ y ∈ hit1p27, X y.1 y.2.1 y.2.2) : Pane 15630000 1 27 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=840) (r₀:=188) (m:=465) (j:=1305)
      (stitch (l:=(-652)) (n:=420) (r₀:=(-232)) (m:=420) (j:=840)
      (apply_pane (h:=15630000) (g:=1) (k:=27) (n:=420) (b:=(-652)) (by decide) tested1p27 survey1p27atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=27) (n:=420) (b:=(-232)) (by decide) tested1p27 survey1p27atn232 v) (by decide) (by decide))
      (stitch (l:=188) (n:=420) (r₀:=608) (m:=45) (j:=465)
      (apply_pane (h:=15630000) (g:=1) (k:=27) (n:=420) (b:=188) (by decide) tested1p27 survey1p27atp188 v)
      (apply_pane (h:=15630000) (g:=1) (k:=27) (n:=45) (b:=608) (by decide) tested1p27 survey1p27atp608 v) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p27 (X : Verdict) (v : ∀ y ∈ hit1p27, X y.1 y.2.1 y.2.2) : Strip 15630000 1 27 1 X :=
  of_pane (span1p27j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p27
