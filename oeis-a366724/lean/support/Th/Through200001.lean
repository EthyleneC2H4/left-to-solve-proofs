import DeepPrefix
import DeepBatch050001
import DeepBatch066001
import DeepBatch082001
import DeepBatch098001
import DeepBatch114001
import DeepBatch130001
import DeepBatch146001
import DeepBatch162001
import SpanGroup000
import SpanGroup001
import SpanGroup002
import SpanGroup003
import SpanGroup004
import SpanGroup005
import SpanGroup006
import SpanGroup007
import SpanGroup008
import SpanGroup009
import SpanGroup010
import SpanGroup011
import SpanGroup012
import SpanGroup013
import SpanGroup014
import SpanGroup015
import SpanGroup016
import SpanGroup017
import SpanGroup018
import SpanGroup019
import SpanGroup020

namespace A366724
namespace Deep
set_option maxHeartbeats 1800000 in
theorem up200000 : Safe 50001 127789 := (union (l:=50001) (n:=64000) (j:=114001) (t:=63789) (union (l:=50001) (n:=32000) (j:=82001) (t:=32000) (union (l:=50001) (n:=16000) (j:=66001) (t:=16000) chunk50001
    chunk66001 (by decide))
    (union (l:=82001) (n:=16000) (j:=98001) (t:=16000) chunk82001
    chunk98001 (by decide)) (by decide))
    (union (l:=114001) (n:=32000) (j:=146001) (t:=31789) (union (l:=114001) (n:=16000) (j:=130001) (t:=16000) chunk114001
    chunk130001 (by decide))
    (union (l:=146001) (n:=16000) (j:=162001) (t:=15789) chunk146001
    chunk162001 (by decide)) (by decide)) (by decide))
end Deep
namespace Beam
set_option maxHeartbeats 1800000 in
theorem up200000 : Ready 1 11768 := (concat (i:=1) (l:=5432) (j:=5433) (r:=6336) (concat (i:=1) (l:=2552) (j:=2553) (r:=2880) (concat (i:=1) (l:=956) (j:=957) (r:=1596) (concat (i:=1) (l:=444) (j:=445) (r:=512) seg1
    seg445 (by decide))
    (concat (i:=957) (l:=512) (j:=1469) (r:=1084) seg957
    (concat (i:=1469) (l:=512) (j:=1981) (r:=572) seg1469
    seg1981 (by decide)) (by decide)) (by decide))
    (concat (i:=2553) (l:=1152) (j:=3705) (r:=1728) (concat (i:=2553) (l:=576) (j:=3129) (r:=576) seg2553
    seg3129 (by decide))
    (concat (i:=3705) (l:=576) (j:=4281) (r:=1152) seg3705
    (concat (i:=4281) (l:=576) (j:=4857) (r:=576) seg4281
    seg4857 (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=5433) (l:=2880) (j:=8313) (r:=3456) (concat (i:=5433) (l:=1152) (j:=6585) (r:=1728) (concat (i:=5433) (l:=576) (j:=6009) (r:=576) seg5433
    seg6009 (by decide))
    (concat (i:=6585) (l:=576) (j:=7161) (r:=1152) seg6585
    (concat (i:=7161) (l:=576) (j:=7737) (r:=576) seg7161
    seg7737 (by decide)) (by decide)) (by decide))
    (concat (i:=8313) (l:=1728) (j:=10041) (r:=1728) (concat (i:=8313) (l:=576) (j:=8889) (r:=1152) seg8313
    (concat (i:=8889) (l:=576) (j:=9465) (r:=576) seg8889
    seg9465 (by decide)) (by decide))
    (concat (i:=10041) (l:=576) (j:=10617) (r:=1152) seg10041
    (concat (i:=10617) (l:=576) (j:=11193) (r:=576) seg10617
    seg11193 (by decide)) (by decide)) (by decide)) (by decide)) (by decide))
end Beam

namespace Through200001
open Local

theorem verified : safe (start 200001) :=
  Deep.horizon Deep.up200000 Beam.up200000 (n:=200000) (by decide) (by decide)
    (by decide) (by decide)

theorem formula {n : ℕ} (hn : 1 < n) (hi : n ≤ 200001) :
    24*(OMA.S_oeis_a366724.firstIdx n:ℤ) =
      ((n:ℤ)-1)*((n:ℤ)^3+3*(n:ℤ)^2-10*n+72) :=
  Local.horizon hn hi verified

theorem endpoint : OMA.S_oeis_a366724.firstIdx 200001 = 66668666665000550000 := by
  have q := formula (by decide : 1 < 200001) le_rfl
  norm_num at q
  omega

theorem follows {i : ℕ} (hi : i < 66668666665000550000) : Local.pos (OMA.S_oeis_a366724.a (i+1)) i := by
  have e := start_agree (by decide : 2 ≤ 200001)
  norm_num [Quartic.P] at e
  exact actual verified (by omega)

end Through200001
end A366724
#check @A366724.Through200001.formula
#check @A366724.Through200001.endpoint
#print axioms A366724.Through200001.verified
#print axioms A366724.Through200001.formula
#print axioms A366724.Through200001.endpoint
#print axioms A366724.Through200001.follows
