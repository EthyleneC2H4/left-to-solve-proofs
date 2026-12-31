import CressEarly1
import DahliaSteps11
import DahliaCases15

namespace A366724.Dahlia

set_option maxRecDepth 42000 in
set_option maxHeartbeats 800000 in
theorem complete : alive.all reject=true := by
  apply extend_list blocked11963
  apply extend_list blocked11971
  apply extend_list blocked11982
  apply extend_list blocked11983
  apply extend_list blocked12009
  apply extend_list blocked12022
  apply extend_list blocked12053
  apply extend_list blocked12134
  apply extend_list blocked12257
  apply extend_list blocked12271
  apply extend_list blocked12302
  apply extend_list blocked12363
  apply extend_list blocked12398
  apply extend_list blocked12467
  apply extend_list blocked12487
  apply extend_list blocked12491
  apply extend_list blocked12523
  apply extend_list blocked12534
  apply extend_list blocked12566
  apply extend_list blocked12602
  apply extend_list blocked12611
  apply extend_list blocked12679
  apply extend_list blocked12682
  apply extend_list blocked12698
  apply extend_list blocked12741
  apply extend_list blocked12787
  apply extend_list blocked12799
  apply extend_list blocked12869
  apply extend_list blocked12907
  apply extend_list blocked12923
  apply extend_list blocked12927
  apply extend_list blocked12941
  apply extend_list blocked12989
  apply extend_list blocked13003
  apply extend_list blocked13126
  apply extend_list blocked13193
  apply extend_list blocked13263
  apply extend_list blocked13307
  apply extend_list blocked13322
  apply extend_list blocked13361
  apply extend_list blocked13371
  apply extend_list blocked13381
  apply extend_list blocked13506
  apply extend_list blocked13526
  apply extend_list blocked13534
  apply extend_list blocked13546
  apply extend_list blocked13547
  apply extend_list blocked13623
  apply extend_list blocked13646
  apply extend_list blocked13679
  apply extend_list blocked13687
  apply extend_list blocked13721
  apply extend_list blocked13763
  apply extend_list blocked13787
  apply extend_list blocked13821
  apply extend_list blocked13829
  apply extend_list blocked13837
  apply extend_list blocked13843
  apply extend_list blocked13873
  apply extend_list blocked13903
  apply extend_list blocked13907
  apply extend_list blocked13933
  apply extend_list blocked13979
  apply extend_list blocked14011
  apply extend_list blocked14107
  apply extend_list blocked14131
  apply extend_list blocked14143
  apply extend_list blocked14203
  apply extend_list blocked14299
  apply extend_list blocked14318
  apply extend_list blocked14331
  apply extend_list blocked14383
  apply extend_list blocked14414
  apply extend_list blocked14669
  apply extend_list blocked14687
  apply extend_list blocked14717
  apply extend_list blocked14734
  apply extend_list blocked14753
  apply extend_list blocked14779
  apply extend_list blocked14889
  apply extend_list blocked14923
  apply extend_list blocked14942
  apply extend_list blocked15011
  apply extend_list blocked15031
  apply extend_list blocked15079
  apply extend_list blocked15113
  apply extend_list blocked15161
  apply extend_list blocked15243
  apply extend_list blocked15251
  apply extend_list blocked15287
  rfl

theorem improve {b c z w n : ℕ} (l : 10≤b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (p : 11962<n) : 15419≤n := by
  by_contra! a
  have t := permits l h e u (at15419 n p a)
  exact ruled_out Chart.complete l h e u (List.all_eq_true.mp complete n t)

theorem lower {b c z w n : ℕ} (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (p : 11962 < n) : 15419 < n := by
  rcases (improve l h e u p).eq_or_lt with r|r
  · subst n
    exact (Cress.ruled_out Chart.complete l h e u Cress.exact15419).elim
  exact r

end A366724.Dahlia
#print axioms A366724.Dahlia.complete
#print axioms A366724.Dahlia.improve
#print axioms A366724.Dahlia.lower
