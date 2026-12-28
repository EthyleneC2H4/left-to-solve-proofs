import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v460r0 : scan ⟨460,true⟩ 0 341 = true := by decide +kernel
theorem v460r1 : scan ⟨460,true⟩ 341 119 = true := by decide +kernel
theorem v460 : run ⟨460,true⟩ = true :=
  (join v460r0 v460r1)
theorem v461r0 : scan ⟨461,true⟩ 0 341 = true := by decide +kernel
theorem v461r1 : scan ⟨461,true⟩ 341 120 = true := by decide +kernel
theorem v461 : run ⟨461,true⟩ = true :=
  (join v461r0 v461r1)
theorem v462r0 : scan ⟨462,true⟩ 0 342 = true := by decide +kernel
theorem v462r1 : scan ⟨462,true⟩ 342 120 = true := by decide +kernel
theorem v462 : run ⟨462,true⟩ = true :=
  (join v462r0 v462r1)
theorem v463r0 : scan ⟨463,true⟩ 0 342 = true := by decide +kernel
theorem v463r1 : scan ⟨463,true⟩ 342 121 = true := by decide +kernel
theorem v463 : run ⟨463,true⟩ = true :=
  (join v463r0 v463r1)
theorem v464r0 : scan ⟨464,true⟩ 0 342 = true := by decide +kernel
theorem v464r1 : scan ⟨464,true⟩ 342 122 = true := by decide +kernel
theorem v464 : run ⟨464,true⟩ = true :=
  (join v464r0 v464r1)
theorem v465r0 : scan ⟨465,true⟩ 0 343 = true := by decide +kernel
theorem v465r1 : scan ⟨465,true⟩ 343 122 = true := by decide +kernel
theorem v465 : run ⟨465,true⟩ = true :=
  (join v465r0 v465r1)
theorem v466r0 : scan ⟨466,true⟩ 0 343 = true := by decide +kernel
theorem v466r1 : scan ⟨466,true⟩ 343 123 = true := by decide +kernel
theorem v466 : run ⟨466,true⟩ = true :=
  (join v466r0 v466r1)
theorem v467r0 : scan ⟨467,true⟩ 0 343 = true := by decide +kernel
theorem v467r1 : scan ⟨467,true⟩ 343 124 = true := by decide +kernel
theorem v467 : run ⟨467,true⟩ = true :=
  (join v467r0 v467r1)
theorem v468r0 : scan ⟨468,true⟩ 0 343 = true := by decide +kernel
theorem v468r1 : scan ⟨468,true⟩ 343 125 = true := by decide +kernel
theorem v468 : run ⟨468,true⟩ = true :=
  (join v468r0 v468r1)
theorem v469r0 : scan ⟨469,true⟩ 0 344 = true := by decide +kernel
theorem v469r1 : scan ⟨469,true⟩ 344 125 = true := by decide +kernel
theorem v469 : run ⟨469,true⟩ = true :=
  (join v469r0 v469r1)
theorem v470r0 : scan ⟨470,true⟩ 0 336 = true := by decide +kernel
theorem v470r1 : scan ⟨470,true⟩ 336 134 = true := by decide +kernel
theorem v470 : run ⟨470,true⟩ = true :=
  (join v470r0 v470r1)
theorem v471r0 : scan ⟨471,true⟩ 0 336 = true := by decide +kernel
theorem v471r1 : scan ⟨471,true⟩ 336 135 = true := by decide +kernel
theorem v471 : run ⟨471,true⟩ = true :=
  (join v471r0 v471r1)
theorem v472r0 : scan ⟨472,true⟩ 0 336 = true := by decide +kernel
theorem v472r1 : scan ⟨472,true⟩ 336 136 = true := by decide +kernel
theorem v472 : run ⟨472,true⟩ = true :=
  (join v472r0 v472r1)
theorem v473r0 : scan ⟨473,true⟩ 0 337 = true := by decide +kernel
theorem v473r1 : scan ⟨473,true⟩ 337 136 = true := by decide +kernel
theorem v473 : run ⟨473,true⟩ = true :=
  (join v473r0 v473r1)
theorem v474r0 : scan ⟨474,true⟩ 0 337 = true := by decide +kernel
theorem v474r1 : scan ⟨474,true⟩ 337 137 = true := by decide +kernel
theorem v474 : run ⟨474,true⟩ = true :=
  (join v474r0 v474r1)
theorem v475r0 : scan ⟨475,true⟩ 0 338 = true := by decide +kernel
theorem v475r1 : scan ⟨475,true⟩ 338 137 = true := by decide +kernel
theorem v475 : run ⟨475,true⟩ = true :=
  (join v475r0 v475r1)
theorem v476r0 : scan ⟨476,true⟩ 0 339 = true := by decide +kernel
theorem v476r1 : scan ⟨476,true⟩ 339 137 = true := by decide +kernel
theorem v476 : run ⟨476,true⟩ = true :=
  (join v476r0 v476r1)
theorem v477r0 : scan ⟨477,true⟩ 0 338 = true := by decide +kernel
theorem v477r1 : scan ⟨477,true⟩ 338 139 = true := by decide +kernel
theorem v477 : run ⟨477,true⟩ = true :=
  (join v477r0 v477r1)
theorem v478r0 : scan ⟨478,true⟩ 0 339 = true := by decide +kernel
theorem v478r1 : scan ⟨478,true⟩ 339 139 = true := by decide +kernel
theorem v478 : run ⟨478,true⟩ = true :=
  (join v478r0 v478r1)
theorem v479r0 : scan ⟨479,true⟩ 0 340 = true := by decide +kernel
theorem v479r1 : scan ⟨479,true⟩ 340 139 = true := by decide +kernel
theorem v479 : run ⟨479,true⟩ = true :=
  (join v479r0 v479r1)
theorem batchUp460 : Band true 460 480 :=
  (joinB (joinB (joinB (joinB (unitB v460) (unitB v461)) (joinB (unitB v462) (joinB (unitB v463) (unitB v464)))) (joinB (joinB (unitB v465) (unitB v466)) (joinB (unitB v467) (joinB (unitB v468) (unitB v469))))) (joinB (joinB (joinB (unitB v470) (unitB v471)) (joinB (unitB v472) (joinB (unitB v473) (unitB v474)))) (joinB (joinB (unitB v475) (unitB v476)) (joinB (unitB v477) (joinB (unitB v478) (unitB v479))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp460
