import CedarSieve
namespace A366724.Cedar

def stored1p35 : List Ark.Mod := [
 ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p35i0 : stored1p35.all (genuine 32 35)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p35 : Valid 32 35 stored1p35 :=
  convert (portion1p35i0)

def hit1p35 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p35atn652 : Ark.batch (row 15630000 1 35 hit1p35 stored1p35) (-652) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p35atn232 : Ark.batch (row 15630000 1 35 hit1p35 stored1p35) (-232) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p35atp188 : Ark.batch (row 15630000 1 35 hit1p35 stored1p35) 188 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p35atp608 : Ark.batch (row 15630000 1 35 hit1p35 stored1p35) 608 45=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p35j0 (X : Verdict) (v : ∀ y ∈ hit1p35, X y.1 y.2.1 y.2.2) : Pane 15630000 1 35 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=840) (r₀:=188) (m:=465) (j:=1305)
      (stitch (l:=(-652)) (n:=420) (r₀:=(-232)) (m:=420) (j:=840)
      (apply_pane (h:=15630000) (g:=1) (k:=35) (n:=420) (b:=(-652)) (by decide) tested1p35 survey1p35atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=35) (n:=420) (b:=(-232)) (by decide) tested1p35 survey1p35atn232 v) (by decide) (by decide))
      (stitch (l:=188) (n:=420) (r₀:=608) (m:=45) (j:=465)
      (apply_pane (h:=15630000) (g:=1) (k:=35) (n:=420) (b:=188) (by decide) tested1p35 survey1p35atp188 v)
      (apply_pane (h:=15630000) (g:=1) (k:=35) (n:=45) (b:=608) (by decide) tested1p35 survey1p35atp608 v) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p35 (X : Verdict) (v : ∀ y ∈ hit1p35, X y.1 y.2.1 y.2.2) : Strip 15630000 1 35 1 X :=
  of_pane (span1p35j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p35
