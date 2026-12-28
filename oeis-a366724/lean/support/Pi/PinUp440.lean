import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v440r0 : scan ⟨440,true⟩ 0 336 = true := by decide +kernel
theorem v440r1 : scan ⟨440,true⟩ 336 104 = true := by decide +kernel
theorem v440 : run ⟨440,true⟩ = true :=
  (join v440r0 v440r1)
theorem v441r0 : scan ⟨441,true⟩ 0 337 = true := by decide +kernel
theorem v441r1 : scan ⟨441,true⟩ 337 104 = true := by decide +kernel
theorem v441 : run ⟨441,true⟩ = true :=
  (join v441r0 v441r1)
theorem v442r0 : scan ⟨442,true⟩ 0 338 = true := by decide +kernel
theorem v442r1 : scan ⟨442,true⟩ 338 104 = true := by decide +kernel
theorem v442 : run ⟨442,true⟩ = true :=
  (join v442r0 v442r1)
theorem v443r0 : scan ⟨443,true⟩ 0 337 = true := by decide +kernel
theorem v443r1 : scan ⟨443,true⟩ 337 106 = true := by decide +kernel
theorem v443 : run ⟨443,true⟩ = true :=
  (join v443r0 v443r1)
theorem v444r0 : scan ⟨444,true⟩ 0 337 = true := by decide +kernel
theorem v444r1 : scan ⟨444,true⟩ 337 107 = true := by decide +kernel
theorem v444 : run ⟨444,true⟩ = true :=
  (join v444r0 v444r1)
theorem v445r0 : scan ⟨445,true⟩ 0 338 = true := by decide +kernel
theorem v445r1 : scan ⟨445,true⟩ 338 107 = true := by decide +kernel
theorem v445 : run ⟨445,true⟩ = true :=
  (join v445r0 v445r1)
theorem v446r0 : scan ⟨446,true⟩ 0 337 = true := by decide +kernel
theorem v446r1 : scan ⟨446,true⟩ 337 109 = true := by decide +kernel
theorem v446 : run ⟨446,true⟩ = true :=
  (join v446r0 v446r1)
theorem v447r0 : scan ⟨447,true⟩ 0 338 = true := by decide +kernel
theorem v447r1 : scan ⟨447,true⟩ 338 109 = true := by decide +kernel
theorem v447 : run ⟨447,true⟩ = true :=
  (join v447r0 v447r1)
theorem v448r0 : scan ⟨448,true⟩ 0 339 = true := by decide +kernel
theorem v448r1 : scan ⟨448,true⟩ 339 109 = true := by decide +kernel
theorem v448 : run ⟨448,true⟩ = true :=
  (join v448r0 v448r1)
theorem v449r0 : scan ⟨449,true⟩ 0 338 = true := by decide +kernel
theorem v449r1 : scan ⟨449,true⟩ 338 111 = true := by decide +kernel
theorem v449 : run ⟨449,true⟩ = true :=
  (join v449r0 v449r1)
theorem v450r0 : scan ⟨450,true⟩ 0 339 = true := by decide +kernel
theorem v450r1 : scan ⟨450,true⟩ 339 111 = true := by decide +kernel
theorem v450 : run ⟨450,true⟩ = true :=
  (join v450r0 v450r1)
theorem v451r0 : scan ⟨451,true⟩ 0 340 = true := by decide +kernel
theorem v451r1 : scan ⟨451,true⟩ 340 111 = true := by decide +kernel
theorem v451 : run ⟨451,true⟩ = true :=
  (join v451r0 v451r1)
theorem v452r0 : scan ⟨452,true⟩ 0 339 = true := by decide +kernel
theorem v452r1 : scan ⟨452,true⟩ 339 113 = true := by decide +kernel
theorem v452 : run ⟨452,true⟩ = true :=
  (join v452r0 v452r1)
theorem v453r0 : scan ⟨453,true⟩ 0 340 = true := by decide +kernel
theorem v453r1 : scan ⟨453,true⟩ 340 113 = true := by decide +kernel
theorem v453 : run ⟨453,true⟩ = true :=
  (join v453r0 v453r1)
theorem v454r0 : scan ⟨454,true⟩ 0 339 = true := by decide +kernel
theorem v454r1 : scan ⟨454,true⟩ 339 115 = true := by decide +kernel
theorem v454 : run ⟨454,true⟩ = true :=
  (join v454r0 v454r1)
theorem v455r0 : scan ⟨455,true⟩ 0 340 = true := by decide +kernel
theorem v455r1 : scan ⟨455,true⟩ 340 115 = true := by decide +kernel
theorem v455 : run ⟨455,true⟩ = true :=
  (join v455r0 v455r1)
theorem v456r0 : scan ⟨456,true⟩ 0 340 = true := by decide +kernel
theorem v456r1 : scan ⟨456,true⟩ 340 116 = true := by decide +kernel
theorem v456 : run ⟨456,true⟩ = true :=
  (join v456r0 v456r1)
theorem v457r0 : scan ⟨457,true⟩ 0 340 = true := by decide +kernel
theorem v457r1 : scan ⟨457,true⟩ 340 117 = true := by decide +kernel
theorem v457 : run ⟨457,true⟩ = true :=
  (join v457r0 v457r1)
theorem v458r0 : scan ⟨458,true⟩ 0 341 = true := by decide +kernel
theorem v458r1 : scan ⟨458,true⟩ 341 117 = true := by decide +kernel
theorem v458 : run ⟨458,true⟩ = true :=
  (join v458r0 v458r1)
theorem v459r0 : scan ⟨459,true⟩ 0 341 = true := by decide +kernel
theorem v459r1 : scan ⟨459,true⟩ 341 118 = true := by decide +kernel
theorem v459 : run ⟨459,true⟩ = true :=
  (join v459r0 v459r1)
theorem batchUp440 : Band true 440 460 :=
  (joinB (joinB (joinB (joinB (unitB v440) (unitB v441)) (joinB (unitB v442) (joinB (unitB v443) (unitB v444)))) (joinB (joinB (unitB v445) (unitB v446)) (joinB (unitB v447) (joinB (unitB v448) (unitB v449))))) (joinB (joinB (joinB (unitB v450) (unitB v451)) (joinB (unitB v452) (joinB (unitB v453) (unitB v454)))) (joinB (joinB (unitB v455) (unitB v456)) (joinB (unitB v457) (joinB (unitB v458) (unitB v459))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp440
