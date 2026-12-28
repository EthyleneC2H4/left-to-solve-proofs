import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v560r0 : scan ⟨560,true⟩ 0 397 = true := by decide +kernel
theorem v560r1 : scan ⟨560,true⟩ 397 25 = true := by decide +kernel
theorem v560r2 : scan ⟨560,true⟩ 422 138 = true := by decide +kernel
theorem v560 : run ⟨560,true⟩ = true :=
  (join v560r0 (join v560r1 v560r2))
theorem v561r0 : scan ⟨561,true⟩ 0 398 = true := by decide +kernel
theorem v561r1 : scan ⟨561,true⟩ 398 25 = true := by decide +kernel
theorem v561r2 : scan ⟨561,true⟩ 423 138 = true := by decide +kernel
theorem v561 : run ⟨561,true⟩ = true :=
  (join v561r0 (join v561r1 v561r2))
theorem v562r0 : scan ⟨562,true⟩ 0 398 = true := by decide +kernel
theorem v562r1 : scan ⟨562,true⟩ 398 25 = true := by decide +kernel
theorem v562r2 : scan ⟨562,true⟩ 423 139 = true := by decide +kernel
theorem v562 : run ⟨562,true⟩ = true :=
  (join v562r0 (join v562r1 v562r2))
theorem v563r0 : scan ⟨563,true⟩ 0 398 = true := by decide +kernel
theorem v563r1 : scan ⟨563,true⟩ 398 24 = true := by decide +kernel
theorem v563r2 : scan ⟨563,true⟩ 422 141 = true := by decide +kernel
theorem v563 : run ⟨563,true⟩ = true :=
  (join v563r0 (join v563r1 v563r2))
theorem v564r0 : scan ⟨564,true⟩ 0 399 = true := by decide +kernel
theorem v564r1 : scan ⟨564,true⟩ 399 24 = true := by decide +kernel
theorem v564r2 : scan ⟨564,true⟩ 423 141 = true := by decide +kernel
theorem v564 : run ⟨564,true⟩ = true :=
  (join v564r0 (join v564r1 v564r2))
theorem v565r0 : scan ⟨565,true⟩ 0 400 = true := by decide +kernel
theorem v565r1 : scan ⟨565,true⟩ 400 24 = true := by decide +kernel
theorem v565r2 : scan ⟨565,true⟩ 424 141 = true := by decide +kernel
theorem v565 : run ⟨565,true⟩ = true :=
  (join v565r0 (join v565r1 v565r2))
theorem v566r0 : scan ⟨566,true⟩ 0 400 = true := by decide +kernel
theorem v566r1 : scan ⟨566,true⟩ 400 24 = true := by decide +kernel
theorem v566r2 : scan ⟨566,true⟩ 424 142 = true := by decide +kernel
theorem v566 : run ⟨566,true⟩ = true :=
  (join v566r0 (join v566r1 v566r2))
theorem v567r0 : scan ⟨567,true⟩ 0 401 = true := by decide +kernel
theorem v567r1 : scan ⟨567,true⟩ 401 24 = true := by decide +kernel
theorem v567r2 : scan ⟨567,true⟩ 425 142 = true := by decide +kernel
theorem v567 : run ⟨567,true⟩ = true :=
  (join v567r0 (join v567r1 v567r2))
theorem v568r0 : scan ⟨568,true⟩ 0 402 = true := by decide +kernel
theorem v568r1 : scan ⟨568,true⟩ 402 24 = true := by decide +kernel
theorem v568r2 : scan ⟨568,true⟩ 426 28 = true := by decide +kernel
theorem v568r3 : scan ⟨568,true⟩ 454 114 = true := by decide +kernel
theorem v568 : run ⟨568,true⟩ = true :=
  (join (join v568r0 v568r1) (join v568r2 v568r3))
theorem v569r0 : scan ⟨569,true⟩ 0 402 = true := by decide +kernel
theorem v569r1 : scan ⟨569,true⟩ 402 23 = true := by decide +kernel
theorem v569r2 : scan ⟨569,true⟩ 425 28 = true := by decide +kernel
theorem v569r3 : scan ⟨569,true⟩ 453 116 = true := by decide +kernel
theorem v569 : run ⟨569,true⟩ = true :=
  (join (join v569r0 v569r1) (join v569r2 v569r3))
theorem v570r0 : scan ⟨570,true⟩ 0 403 = true := by decide +kernel
theorem v570r1 : scan ⟨570,true⟩ 403 23 = true := by decide +kernel
theorem v570r2 : scan ⟨570,true⟩ 426 28 = true := by decide +kernel
theorem v570r3 : scan ⟨570,true⟩ 454 116 = true := by decide +kernel
theorem v570 : run ⟨570,true⟩ = true :=
  (join (join v570r0 v570r1) (join v570r2 v570r3))
theorem v571r0 : scan ⟨571,true⟩ 0 403 = true := by decide +kernel
theorem v571r1 : scan ⟨571,true⟩ 403 23 = true := by decide +kernel
theorem v571r2 : scan ⟨571,true⟩ 426 27 = true := by decide +kernel
theorem v571r3 : scan ⟨571,true⟩ 453 118 = true := by decide +kernel
theorem v571 : run ⟨571,true⟩ = true :=
  (join (join v571r0 v571r1) (join v571r2 v571r3))
theorem v572r0 : scan ⟨572,true⟩ 0 403 = true := by decide +kernel
theorem v572r1 : scan ⟨572,true⟩ 403 23 = true := by decide +kernel
theorem v572r2 : scan ⟨572,true⟩ 426 27 = true := by decide +kernel
theorem v572r3 : scan ⟨572,true⟩ 453 119 = true := by decide +kernel
theorem v572 : run ⟨572,true⟩ = true :=
  (join (join v572r0 v572r1) (join v572r2 v572r3))
theorem v573r0 : scan ⟨573,true⟩ 0 404 = true := by decide +kernel
theorem v573r1 : scan ⟨573,true⟩ 404 23 = true := by decide +kernel
theorem v573r2 : scan ⟨573,true⟩ 427 27 = true := by decide +kernel
theorem v573r3 : scan ⟨573,true⟩ 454 119 = true := by decide +kernel
theorem v573 : run ⟨573,true⟩ = true :=
  (join (join v573r0 v573r1) (join v573r2 v573r3))
theorem v574r0 : scan ⟨574,true⟩ 0 405 = true := by decide +kernel
theorem v574r1 : scan ⟨574,true⟩ 405 23 = true := by decide +kernel
theorem v574r2 : scan ⟨574,true⟩ 428 27 = true := by decide +kernel
theorem v574r3 : scan ⟨574,true⟩ 455 119 = true := by decide +kernel
theorem v574 : run ⟨574,true⟩ = true :=
  (join (join v574r0 v574r1) (join v574r2 v574r3))
theorem v575r0 : scan ⟨575,true⟩ 0 405 = true := by decide +kernel
theorem v575r1 : scan ⟨575,true⟩ 405 22 = true := by decide +kernel
theorem v575r2 : scan ⟨575,true⟩ 427 26 = true := by decide +kernel
theorem v575r3 : scan ⟨575,true⟩ 453 122 = true := by decide +kernel
theorem v575 : run ⟨575,true⟩ = true :=
  (join (join v575r0 v575r1) (join v575r2 v575r3))
theorem v576r0 : scan ⟨576,true⟩ 0 406 = true := by decide +kernel
theorem v576r1 : scan ⟨576,true⟩ 406 22 = true := by decide +kernel
theorem v576r2 : scan ⟨576,true⟩ 428 26 = true := by decide +kernel
theorem v576r3 : scan ⟨576,true⟩ 454 122 = true := by decide +kernel
theorem v576 : run ⟨576,true⟩ = true :=
  (join (join v576r0 v576r1) (join v576r2 v576r3))
theorem v577r0 : scan ⟨577,true⟩ 0 407 = true := by decide +kernel
theorem v577r1 : scan ⟨577,true⟩ 407 22 = true := by decide +kernel
theorem v577r2 : scan ⟨577,true⟩ 429 26 = true := by decide +kernel
theorem v577r3 : scan ⟨577,true⟩ 455 122 = true := by decide +kernel
theorem v577 : run ⟨577,true⟩ = true :=
  (join (join v577r0 v577r1) (join v577r2 v577r3))
theorem v578r0 : scan ⟨578,true⟩ 0 407 = true := by decide +kernel
theorem v578r1 : scan ⟨578,true⟩ 407 22 = true := by decide +kernel
theorem v578r2 : scan ⟨578,true⟩ 429 26 = true := by decide +kernel
theorem v578r3 : scan ⟨578,true⟩ 455 123 = true := by decide +kernel
theorem v578 : run ⟨578,true⟩ = true :=
  (join (join v578r0 v578r1) (join v578r2 v578r3))
theorem v579r0 : scan ⟨579,true⟩ 0 408 = true := by decide +kernel
theorem v579r1 : scan ⟨579,true⟩ 408 22 = true := by decide +kernel
theorem v579r2 : scan ⟨579,true⟩ 430 26 = true := by decide +kernel
theorem v579r3 : scan ⟨579,true⟩ 456 123 = true := by decide +kernel
theorem v579 : run ⟨579,true⟩ = true :=
  (join (join v579r0 v579r1) (join v579r2 v579r3))
theorem batchUp560 : Band true 560 580 :=
  (joinB (joinB (joinB (joinB (unitB v560) (unitB v561)) (joinB (unitB v562) (joinB (unitB v563) (unitB v564)))) (joinB (joinB (unitB v565) (unitB v566)) (joinB (unitB v567) (joinB (unitB v568) (unitB v569))))) (joinB (joinB (joinB (unitB v570) (unitB v571)) (joinB (unitB v572) (joinB (unitB v573) (unitB v574)))) (joinB (joinB (unitB v575) (unitB v576)) (joinB (unitB v577) (joinB (unitB v578) (unitB v579))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp560
