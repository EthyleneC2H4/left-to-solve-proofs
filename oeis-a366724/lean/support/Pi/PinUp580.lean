import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v580r0 : scan ⟨580,true⟩ 0 408 = true := by decide +kernel
theorem v580r1 : scan ⟨580,true⟩ 408 22 = true := by decide +kernel
theorem v580r2 : scan ⟨580,true⟩ 430 25 = true := by decide +kernel
theorem v580r3 : scan ⟨580,true⟩ 455 125 = true := by decide +kernel
theorem v580 : run ⟨580,true⟩ = true :=
  (join (join v580r0 v580r1) (join v580r2 v580r3))
theorem v581r0 : scan ⟨581,true⟩ 0 408 = true := by decide +kernel
theorem v581r1 : scan ⟨581,true⟩ 408 22 = true := by decide +kernel
theorem v581r2 : scan ⟨581,true⟩ 430 25 = true := by decide +kernel
theorem v581r3 : scan ⟨581,true⟩ 455 126 = true := by decide +kernel
theorem v581 : run ⟨581,true⟩ = true :=
  (join (join v581r0 v581r1) (join v581r2 v581r3))
theorem v582r0 : scan ⟨582,true⟩ 0 409 = true := by decide +kernel
theorem v582r1 : scan ⟨582,true⟩ 409 22 = true := by decide +kernel
theorem v582r2 : scan ⟨582,true⟩ 431 25 = true := by decide +kernel
theorem v582r3 : scan ⟨582,true⟩ 456 126 = true := by decide +kernel
theorem v582 : run ⟨582,true⟩ = true :=
  (join (join v582r0 v582r1) (join v582r2 v582r3))
theorem v583r0 : scan ⟨583,true⟩ 0 410 = true := by decide +kernel
theorem v583r1 : scan ⟨583,true⟩ 410 21 = true := by decide +kernel
theorem v583r2 : scan ⟨583,true⟩ 431 25 = true := by decide +kernel
theorem v583r3 : scan ⟨583,true⟩ 456 127 = true := by decide +kernel
theorem v583 : run ⟨583,true⟩ = true :=
  (join (join v583r0 v583r1) (join v583r2 v583r3))
theorem v584r0 : scan ⟨584,true⟩ 0 410 = true := by decide +kernel
theorem v584r1 : scan ⟨584,true⟩ 410 21 = true := by decide +kernel
theorem v584r2 : scan ⟨584,true⟩ 431 25 = true := by decide +kernel
theorem v584r3 : scan ⟨584,true⟩ 456 128 = true := by decide +kernel
theorem v584 : run ⟨584,true⟩ = true :=
  (join (join v584r0 v584r1) (join v584r2 v584r3))
theorem v585r0 : scan ⟨585,true⟩ 0 411 = true := by decide +kernel
theorem v585r1 : scan ⟨585,true⟩ 411 21 = true := by decide +kernel
theorem v585r2 : scan ⟨585,true⟩ 432 24 = true := by decide +kernel
theorem v585r3 : scan ⟨585,true⟩ 456 129 = true := by decide +kernel
theorem v585 : run ⟨585,true⟩ = true :=
  (join (join v585r0 v585r1) (join v585r2 v585r3))
theorem v586r0 : scan ⟨586,true⟩ 0 412 = true := by decide +kernel
theorem v586r1 : scan ⟨586,true⟩ 412 21 = true := by decide +kernel
theorem v586r2 : scan ⟨586,true⟩ 433 24 = true := by decide +kernel
theorem v586r3 : scan ⟨586,true⟩ 457 129 = true := by decide +kernel
theorem v586 : run ⟨586,true⟩ = true :=
  (join (join v586r0 v586r1) (join v586r2 v586r3))
theorem v587r0 : scan ⟨587,true⟩ 0 412 = true := by decide +kernel
theorem v587r1 : scan ⟨587,true⟩ 412 21 = true := by decide +kernel
theorem v587r2 : scan ⟨587,true⟩ 433 24 = true := by decide +kernel
theorem v587r3 : scan ⟨587,true⟩ 457 130 = true := by decide +kernel
theorem v587 : run ⟨587,true⟩ = true :=
  (join (join v587r0 v587r1) (join v587r2 v587r3))
theorem v588r0 : scan ⟨588,true⟩ 0 413 = true := by decide +kernel
theorem v588r1 : scan ⟨588,true⟩ 413 21 = true := by decide +kernel
theorem v588r2 : scan ⟨588,true⟩ 434 24 = true := by decide +kernel
theorem v588r3 : scan ⟨588,true⟩ 458 130 = true := by decide +kernel
theorem v588 : run ⟨588,true⟩ = true :=
  (join (join v588r0 v588r1) (join v588r2 v588r3))
theorem v589r0 : scan ⟨589,true⟩ 0 414 = true := by decide +kernel
theorem v589r1 : scan ⟨589,true⟩ 414 21 = true := by decide +kernel
theorem v589r2 : scan ⟨589,true⟩ 435 24 = true := by decide +kernel
theorem v589r3 : scan ⟨589,true⟩ 459 130 = true := by decide +kernel
theorem v589 : run ⟨589,true⟩ = true :=
  (join (join v589r0 v589r1) (join v589r2 v589r3))
theorem v590r0 : scan ⟨590,true⟩ 0 413 = true := by decide +kernel
theorem v590r1 : scan ⟨590,true⟩ 413 20 = true := by decide +kernel
theorem v590r2 : scan ⟨590,true⟩ 433 23 = true := by decide +kernel
theorem v590r3 : scan ⟨590,true⟩ 456 134 = true := by decide +kernel
theorem v590 : run ⟨590,true⟩ = true :=
  (join (join v590r0 v590r1) (join v590r2 v590r3))
theorem v591r0 : scan ⟨591,true⟩ 0 414 = true := by decide +kernel
theorem v591r1 : scan ⟨591,true⟩ 414 20 = true := by decide +kernel
theorem v591r2 : scan ⟨591,true⟩ 434 23 = true := by decide +kernel
theorem v591r3 : scan ⟨591,true⟩ 457 134 = true := by decide +kernel
theorem v591 : run ⟨591,true⟩ = true :=
  (join (join v591r0 v591r1) (join v591r2 v591r3))
theorem v592r0 : scan ⟨592,true⟩ 0 415 = true := by decide +kernel
theorem v592r1 : scan ⟨592,true⟩ 415 20 = true := by decide +kernel
theorem v592r2 : scan ⟨592,true⟩ 435 23 = true := by decide +kernel
theorem v592r3 : scan ⟨592,true⟩ 458 134 = true := by decide +kernel
theorem v592 : run ⟨592,true⟩ = true :=
  (join (join v592r0 v592r1) (join v592r2 v592r3))
theorem v593r0 : scan ⟨593,true⟩ 0 415 = true := by decide +kernel
theorem v593r1 : scan ⟨593,true⟩ 415 20 = true := by decide +kernel
theorem v593r2 : scan ⟨593,true⟩ 435 23 = true := by decide +kernel
theorem v593r3 : scan ⟨593,true⟩ 458 135 = true := by decide +kernel
theorem v593 : run ⟨593,true⟩ = true :=
  (join (join v593r0 v593r1) (join v593r2 v593r3))
theorem v594r0 : scan ⟨594,true⟩ 0 416 = true := by decide +kernel
theorem v594r1 : scan ⟨594,true⟩ 416 20 = true := by decide +kernel
theorem v594r2 : scan ⟨594,true⟩ 436 23 = true := by decide +kernel
theorem v594r3 : scan ⟨594,true⟩ 459 135 = true := by decide +kernel
theorem v594 : run ⟨594,true⟩ = true :=
  (join (join v594r0 v594r1) (join v594r2 v594r3))
theorem v595r0 : scan ⟨595,true⟩ 0 417 = true := by decide +kernel
theorem v595r1 : scan ⟨595,true⟩ 417 20 = true := by decide +kernel
theorem v595r2 : scan ⟨595,true⟩ 437 23 = true := by decide +kernel
theorem v595r3 : scan ⟨595,true⟩ 460 135 = true := by decide +kernel
theorem v595 : run ⟨595,true⟩ = true :=
  (join (join v595r0 v595r1) (join v595r2 v595r3))
theorem batchUp580 : Band true 580 596 :=
  (joinB (joinB (joinB (joinB (unitB v580) (unitB v581)) (joinB (unitB v582) (unitB v583))) (joinB (joinB (unitB v584) (unitB v585)) (joinB (unitB v586) (unitB v587)))) (joinB (joinB (joinB (unitB v588) (unitB v589)) (joinB (unitB v590) (unitB v591))) (joinB (joinB (unitB v592) (unitB v593)) (joinB (unitB v594) (unitB v595)))))
end A366724.Pin
#print axioms A366724.Pin.batchUp580
