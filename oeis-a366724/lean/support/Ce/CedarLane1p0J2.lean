import CedarLane1p0Base
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp85 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 85 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp96 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 96 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp107 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 107 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp117 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 117 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp128 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 128 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp139 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 139 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp149 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 149 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp160 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 160 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp171 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 171 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp181 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 181 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp192 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 192 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp203 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 203 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp213 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 213 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp224 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 224 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp235 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 235 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp245 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 245 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp256 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 256 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp267 : Ark.batch (row 15630000 1 0 hit1p0 stored1p0) 267 386=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p0j2 (X : Verdict) (v : ∀ y ∈ hit1p0, X y.1 y.2.1 y.2.2) : Pane 15630000 1 0 85 568 X :=
  (stitch (l:=85) (n:=96) (r₀:=181) (m:=472) (j:=568)
      (stitch (l:=85) (n:=43) (r₀:=128) (m:=53) (j:=96)
      (stitch (l:=85) (n:=22) (r₀:=107) (m:=21) (j:=43)
      (stitch (l:=85) (n:=11) (r₀:=96) (m:=11) (j:=22)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=85) (by decide) tested1p0 survey1p0atp85 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=96) (by decide) tested1p0 survey1p0atp96 v) (by decide) (by decide))
      (stitch (l:=107) (n:=10) (r₀:=117) (m:=11) (j:=21)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=10) (b:=107) (by decide) tested1p0 survey1p0atp107 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=117) (by decide) tested1p0 survey1p0atp117 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=128) (n:=21) (r₀:=149) (m:=32) (j:=53)
      (stitch (l:=128) (n:=11) (r₀:=139) (m:=10) (j:=21)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=128) (by decide) tested1p0 survey1p0atp128 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=10) (b:=139) (by decide) tested1p0 survey1p0atp139 v) (by decide) (by decide))
      (stitch (l:=149) (n:=11) (r₀:=160) (m:=21) (j:=32)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=149) (by decide) tested1p0 survey1p0atp149 v)
      (stitch (l:=160) (n:=11) (r₀:=171) (m:=10) (j:=21)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=160) (by decide) tested1p0 survey1p0atp160 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=10) (b:=171) (by decide) tested1p0 survey1p0atp171 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=181) (n:=43) (r₀:=224) (m:=429) (j:=472)
      (stitch (l:=181) (n:=22) (r₀:=203) (m:=21) (j:=43)
      (stitch (l:=181) (n:=11) (r₀:=192) (m:=11) (j:=22)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=181) (by decide) tested1p0 survey1p0atp181 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=192) (by decide) tested1p0 survey1p0atp192 v) (by decide) (by decide))
      (stitch (l:=203) (n:=10) (r₀:=213) (m:=11) (j:=21)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=10) (b:=203) (by decide) tested1p0 survey1p0atp203 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=213) (by decide) tested1p0 survey1p0atp213 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=224) (n:=21) (r₀:=245) (m:=408) (j:=429)
      (stitch (l:=224) (n:=11) (r₀:=235) (m:=10) (j:=21)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=224) (by decide) tested1p0 survey1p0atp224 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=10) (b:=235) (by decide) tested1p0 survey1p0atp235 v) (by decide) (by decide))
      (stitch (l:=245) (n:=11) (r₀:=256) (m:=397) (j:=408)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=245) (by decide) tested1p0 survey1p0atp245 v)
      (stitch (l:=256) (n:=11) (r₀:=267) (m:=386) (j:=397)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=11) (b:=256) (by decide) tested1p0 survey1p0atp256 v)
      (apply_pane (h:=15630000) (g:=1) (k:=0) (n:=386) (b:=267) (by decide) tested1p0 survey1p0atp267 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.span1p0j2
