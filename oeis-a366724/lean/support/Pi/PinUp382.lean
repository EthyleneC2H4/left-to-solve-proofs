import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v382 : run ⟨382,true⟩ = true := by decide +kernel
theorem v383 : run ⟨383,true⟩ = true := by decide +kernel
theorem v384 : run ⟨384,true⟩ = true := by decide +kernel
theorem v385 : run ⟨385,true⟩ = true := by decide +kernel
theorem v386 : run ⟨386,true⟩ = true := by decide +kernel
theorem v387 : run ⟨387,true⟩ = true := by decide +kernel
theorem v388 : run ⟨388,true⟩ = true := by decide +kernel
theorem v389 : run ⟨389,true⟩ = true := by decide +kernel
theorem v390 : run ⟨390,true⟩ = true := by decide +kernel
theorem v391 : run ⟨391,true⟩ = true := by decide +kernel
theorem v392 : run ⟨392,true⟩ = true := by decide +kernel
theorem v393 : run ⟨393,true⟩ = true := by decide +kernel
theorem v394 : run ⟨394,true⟩ = true := by decide +kernel
theorem v395 : run ⟨395,true⟩ = true := by decide +kernel
theorem v396 : run ⟨396,true⟩ = true := by decide +kernel
theorem v397 : run ⟨397,true⟩ = true := by decide +kernel
theorem v398 : run ⟨398,true⟩ = true := by decide +kernel
theorem v399 : run ⟨399,true⟩ = true := by decide +kernel
theorem batchUp382 : Band true 382 400 :=
  (joinB (joinB (joinB (joinB (unitB v382) (unitB v383)) (joinB (unitB v384) (unitB v385))) (joinB (joinB (unitB v386) (unitB v387)) (joinB (unitB v388) (joinB (unitB v389) (unitB v390))))) (joinB (joinB (joinB (unitB v391) (unitB v392)) (joinB (unitB v393) (unitB v394))) (joinB (joinB (unitB v395) (unitB v396)) (joinB (unitB v397) (joinB (unitB v398) (unitB v399))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp382
