import LyricCore
namespace A366724.Lyric.At5

def roots : Series.Poly := [1,2,-6,28,-154,924,-5852,38456,-259578,1788204,-12517428,88759944,-636112932,4599585816,-33511268088,245749299312]

def weights : Stencil :=
  [(0,0,90145070682),
  (0,1,2089577261056),
  (0,2,-64669640369184),
  (0,3,169113747065856),
  (0,4,-104509044555814),
  (1,1,-4940052306528),
  (1,2,80997267557376),
  (1,3,-253160015344144),
  (1,4,169113747065856),
  (2,2,-7693028658558),
  (2,3,80997267557376),
  (2,4,-64669640369184),
  (3,3,-4940052306528),
  (3,4,2089577261056),
  (4,4,90145070682)]

set_option maxRecDepth 120000 in
set_option maxHeartbeats 15000000 in
theorem proof : tested 7 4 (10^24) (2^173) roots weights := by decide +kernel

theorem exists_check : ∃ s, Fits 7 4 (10^24) s :=
  ⟨weights,_,_,proof⟩

end A366724.Lyric.At5
#print axioms A366724.Lyric.At5.proof
#print axioms A366724.Lyric.At5.exists_check
