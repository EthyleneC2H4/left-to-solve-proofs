import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v540r0 : scan ⟨540,true⟩ 0 386 = true := by decide +kernel
theorem v540r1 : scan ⟨540,true⟩ 386 29 = true := by decide +kernel
theorem v540r2 : scan ⟨540,true⟩ 415 125 = true := by decide +kernel
theorem v540 : run ⟨540,true⟩ = true :=
  (join v540r0 (join v540r1 v540r2))
theorem v541r0 : scan ⟨541,true⟩ 0 386 = true := by decide +kernel
theorem v541r1 : scan ⟨541,true⟩ 386 29 = true := by decide +kernel
theorem v541r2 : scan ⟨541,true⟩ 415 126 = true := by decide +kernel
theorem v541 : run ⟨541,true⟩ = true :=
  (join v541r0 (join v541r1 v541r2))
theorem v542r0 : scan ⟨542,true⟩ 0 387 = true := by decide +kernel
theorem v542r1 : scan ⟨542,true⟩ 387 28 = true := by decide +kernel
theorem v542r2 : scan ⟨542,true⟩ 415 127 = true := by decide +kernel
theorem v542 : run ⟨542,true⟩ = true :=
  (join v542r0 (join v542r1 v542r2))
theorem v543r0 : scan ⟨543,true⟩ 0 388 = true := by decide +kernel
theorem v543r1 : scan ⟨543,true⟩ 388 28 = true := by decide +kernel
theorem v543r2 : scan ⟨543,true⟩ 416 127 = true := by decide +kernel
theorem v543 : run ⟨543,true⟩ = true :=
  (join v543r0 (join v543r1 v543r2))
theorem v544r0 : scan ⟨544,true⟩ 0 388 = true := by decide +kernel
theorem v544r1 : scan ⟨544,true⟩ 388 28 = true := by decide +kernel
theorem v544r2 : scan ⟨544,true⟩ 416 128 = true := by decide +kernel
theorem v544 : run ⟨544,true⟩ = true :=
  (join v544r0 (join v544r1 v544r2))
theorem v545r0 : scan ⟨545,true⟩ 0 389 = true := by decide +kernel
theorem v545r1 : scan ⟨545,true⟩ 389 28 = true := by decide +kernel
theorem v545r2 : scan ⟨545,true⟩ 417 128 = true := by decide +kernel
theorem v545 : run ⟨545,true⟩ = true :=
  (join v545r0 (join v545r1 v545r2))
theorem v546r0 : scan ⟨546,true⟩ 0 390 = true := by decide +kernel
theorem v546r1 : scan ⟨546,true⟩ 390 28 = true := by decide +kernel
theorem v546r2 : scan ⟨546,true⟩ 418 128 = true := by decide +kernel
theorem v546 : run ⟨546,true⟩ = true :=
  (join v546r0 (join v546r1 v546r2))
theorem v547r0 : scan ⟨547,true⟩ 0 389 = true := by decide +kernel
theorem v547r1 : scan ⟨547,true⟩ 389 27 = true := by decide +kernel
theorem v547r2 : scan ⟨547,true⟩ 416 131 = true := by decide +kernel
theorem v547 : run ⟨547,true⟩ = true :=
  (join v547r0 (join v547r1 v547r2))
theorem v548r0 : scan ⟨548,true⟩ 0 390 = true := by decide +kernel
theorem v548r1 : scan ⟨548,true⟩ 390 27 = true := by decide +kernel
theorem v548r2 : scan ⟨548,true⟩ 417 131 = true := by decide +kernel
theorem v548 : run ⟨548,true⟩ = true :=
  (join v548r0 (join v548r1 v548r2))
theorem v549r0 : scan ⟨549,true⟩ 0 391 = true := by decide +kernel
theorem v549r1 : scan ⟨549,true⟩ 391 27 = true := by decide +kernel
theorem v549r2 : scan ⟨549,true⟩ 418 131 = true := by decide +kernel
theorem v549 : run ⟨549,true⟩ = true :=
  (join v549r0 (join v549r1 v549r2))
theorem v550r0 : scan ⟨550,true⟩ 0 391 = true := by decide +kernel
theorem v550r1 : scan ⟨550,true⟩ 391 27 = true := by decide +kernel
theorem v550r2 : scan ⟨550,true⟩ 418 132 = true := by decide +kernel
theorem v550 : run ⟨550,true⟩ = true :=
  (join v550r0 (join v550r1 v550r2))
theorem v551r0 : scan ⟨551,true⟩ 0 392 = true := by decide +kernel
theorem v551r1 : scan ⟨551,true⟩ 392 27 = true := by decide +kernel
theorem v551r2 : scan ⟨551,true⟩ 419 132 = true := by decide +kernel
theorem v551 : run ⟨551,true⟩ = true :=
  (join v551r0 (join v551r1 v551r2))
theorem v552r0 : scan ⟨552,true⟩ 0 393 = true := by decide +kernel
theorem v552r1 : scan ⟨552,true⟩ 393 26 = true := by decide +kernel
theorem v552r2 : scan ⟨552,true⟩ 419 133 = true := by decide +kernel
theorem v552 : run ⟨552,true⟩ = true :=
  (join v552r0 (join v552r1 v552r2))
theorem v553r0 : scan ⟨553,true⟩ 0 394 = true := by decide +kernel
theorem v553r1 : scan ⟨553,true⟩ 394 26 = true := by decide +kernel
theorem v553r2 : scan ⟨553,true⟩ 420 133 = true := by decide +kernel
theorem v553 : run ⟨553,true⟩ = true :=
  (join v553r0 (join v553r1 v553r2))
theorem v554r0 : scan ⟨554,true⟩ 0 393 = true := by decide +kernel
theorem v554r1 : scan ⟨554,true⟩ 393 26 = true := by decide +kernel
theorem v554r2 : scan ⟨554,true⟩ 419 135 = true := by decide +kernel
theorem v554 : run ⟨554,true⟩ = true :=
  (join v554r0 (join v554r1 v554r2))
theorem v555r0 : scan ⟨555,true⟩ 0 394 = true := by decide +kernel
theorem v555r1 : scan ⟨555,true⟩ 394 26 = true := by decide +kernel
theorem v555r2 : scan ⟨555,true⟩ 420 135 = true := by decide +kernel
theorem v555 : run ⟨555,true⟩ = true :=
  (join v555r0 (join v555r1 v555r2))
theorem v556r0 : scan ⟨556,true⟩ 0 395 = true := by decide +kernel
theorem v556r1 : scan ⟨556,true⟩ 395 26 = true := by decide +kernel
theorem v556r2 : scan ⟨556,true⟩ 421 135 = true := by decide +kernel
theorem v556 : run ⟨556,true⟩ = true :=
  (join v556r0 (join v556r1 v556r2))
theorem v557r0 : scan ⟨557,true⟩ 0 395 = true := by decide +kernel
theorem v557r1 : scan ⟨557,true⟩ 395 25 = true := by decide +kernel
theorem v557r2 : scan ⟨557,true⟩ 420 137 = true := by decide +kernel
theorem v557 : run ⟨557,true⟩ = true :=
  (join v557r0 (join v557r1 v557r2))
theorem v558r0 : scan ⟨558,true⟩ 0 396 = true := by decide +kernel
theorem v558r1 : scan ⟨558,true⟩ 396 25 = true := by decide +kernel
theorem v558r2 : scan ⟨558,true⟩ 421 137 = true := by decide +kernel
theorem v558 : run ⟨558,true⟩ = true :=
  (join v558r0 (join v558r1 v558r2))
theorem v559r0 : scan ⟨559,true⟩ 0 397 = true := by decide +kernel
theorem v559r1 : scan ⟨559,true⟩ 397 25 = true := by decide +kernel
theorem v559r2 : scan ⟨559,true⟩ 422 137 = true := by decide +kernel
theorem v559 : run ⟨559,true⟩ = true :=
  (join v559r0 (join v559r1 v559r2))
theorem batchUp540 : Band true 540 560 :=
  (joinB (joinB (joinB (joinB (unitB v540) (unitB v541)) (joinB (unitB v542) (joinB (unitB v543) (unitB v544)))) (joinB (joinB (unitB v545) (unitB v546)) (joinB (unitB v547) (joinB (unitB v548) (unitB v549))))) (joinB (joinB (joinB (unitB v550) (unitB v551)) (joinB (unitB v552) (joinB (unitB v553) (unitB v554)))) (joinB (joinB (unitB v555) (unitB v556)) (joinB (unitB v557) (joinB (unitB v558) (unitB v559))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp540
