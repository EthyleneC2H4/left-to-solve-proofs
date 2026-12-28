import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v520r0 : scan ⟨520,true⟩ 0 375 = true := by decide +kernel
theorem v520r1 : scan ⟨520,true⟩ 375 34 = true := by decide +kernel
theorem v520r2 : scan ⟨520,true⟩ 409 111 = true := by decide +kernel
theorem v520 : run ⟨520,true⟩ = true :=
  (join v520r0 (join v520r1 v520r2))
theorem v521r0 : scan ⟨521,true⟩ 0 376 = true := by decide +kernel
theorem v521r1 : scan ⟨521,true⟩ 376 34 = true := by decide +kernel
theorem v521r2 : scan ⟨521,true⟩ 410 111 = true := by decide +kernel
theorem v521 : run ⟨521,true⟩ = true :=
  (join v521r0 (join v521r1 v521r2))
theorem v522r0 : scan ⟨522,true⟩ 0 377 = true := by decide +kernel
theorem v522r1 : scan ⟨522,true⟩ 377 34 = true := by decide +kernel
theorem v522r2 : scan ⟨522,true⟩ 411 111 = true := by decide +kernel
theorem v522 : run ⟨522,true⟩ = true :=
  (join v522r0 (join v522r1 v522r2))
theorem v523r0 : scan ⟨523,true⟩ 0 377 = true := by decide +kernel
theorem v523r1 : scan ⟨523,true⟩ 377 33 = true := by decide +kernel
theorem v523r2 : scan ⟨523,true⟩ 410 113 = true := by decide +kernel
theorem v523 : run ⟨523,true⟩ = true :=
  (join v523r0 (join v523r1 v523r2))
theorem v524r0 : scan ⟨524,true⟩ 0 378 = true := by decide +kernel
theorem v524r1 : scan ⟨524,true⟩ 378 33 = true := by decide +kernel
theorem v524r2 : scan ⟨524,true⟩ 411 113 = true := by decide +kernel
theorem v524 : run ⟨524,true⟩ = true :=
  (join v524r0 (join v524r1 v524r2))
theorem v525r0 : scan ⟨525,true⟩ 0 379 = true := by decide +kernel
theorem v525r1 : scan ⟨525,true⟩ 379 33 = true := by decide +kernel
theorem v525r2 : scan ⟨525,true⟩ 412 113 = true := by decide +kernel
theorem v525 : run ⟨525,true⟩ = true :=
  (join v525r0 (join v525r1 v525r2))
theorem v526r0 : scan ⟨526,true⟩ 0 378 = true := by decide +kernel
theorem v526r1 : scan ⟨526,true⟩ 378 32 = true := by decide +kernel
theorem v526r2 : scan ⟨526,true⟩ 410 116 = true := by decide +kernel
theorem v526 : run ⟨526,true⟩ = true :=
  (join v526r0 (join v526r1 v526r2))
theorem v527r0 : scan ⟨527,true⟩ 0 379 = true := by decide +kernel
theorem v527r1 : scan ⟨527,true⟩ 379 32 = true := by decide +kernel
theorem v527r2 : scan ⟨527,true⟩ 411 116 = true := by decide +kernel
theorem v527 : run ⟨527,true⟩ = true :=
  (join v527r0 (join v527r1 v527r2))
theorem v528r0 : scan ⟨528,true⟩ 0 380 = true := by decide +kernel
theorem v528r1 : scan ⟨528,true⟩ 380 32 = true := by decide +kernel
theorem v528r2 : scan ⟨528,true⟩ 412 116 = true := by decide +kernel
theorem v528 : run ⟨528,true⟩ = true :=
  (join v528r0 (join v528r1 v528r2))
theorem v529r0 : scan ⟨529,true⟩ 0 380 = true := by decide +kernel
theorem v529r1 : scan ⟨529,true⟩ 380 31 = true := by decide +kernel
theorem v529r2 : scan ⟨529,true⟩ 411 118 = true := by decide +kernel
theorem v529 : run ⟨529,true⟩ = true :=
  (join v529r0 (join v529r1 v529r2))
theorem v530r0 : scan ⟨530,true⟩ 0 381 = true := by decide +kernel
theorem v530r1 : scan ⟨530,true⟩ 381 31 = true := by decide +kernel
theorem v530r2 : scan ⟨530,true⟩ 412 118 = true := by decide +kernel
theorem v530 : run ⟨530,true⟩ = true :=
  (join v530r0 (join v530r1 v530r2))
theorem v531r0 : scan ⟨531,true⟩ 0 382 = true := by decide +kernel
theorem v531r1 : scan ⟨531,true⟩ 382 31 = true := by decide +kernel
theorem v531r2 : scan ⟨531,true⟩ 413 118 = true := by decide +kernel
theorem v531 : run ⟨531,true⟩ = true :=
  (join v531r0 (join v531r1 v531r2))
theorem v532r0 : scan ⟨532,true⟩ 0 381 = true := by decide +kernel
theorem v532r1 : scan ⟨532,true⟩ 381 31 = true := by decide +kernel
theorem v532r2 : scan ⟨532,true⟩ 412 120 = true := by decide +kernel
theorem v532 : run ⟨532,true⟩ = true :=
  (join v532r0 (join v532r1 v532r2))
theorem v533r0 : scan ⟨533,true⟩ 0 382 = true := by decide +kernel
theorem v533r1 : scan ⟨533,true⟩ 382 30 = true := by decide +kernel
theorem v533r2 : scan ⟨533,true⟩ 412 121 = true := by decide +kernel
theorem v533 : run ⟨533,true⟩ = true :=
  (join v533r0 (join v533r1 v533r2))
theorem v534r0 : scan ⟨534,true⟩ 0 383 = true := by decide +kernel
theorem v534r1 : scan ⟨534,true⟩ 383 30 = true := by decide +kernel
theorem v534r2 : scan ⟨534,true⟩ 413 121 = true := by decide +kernel
theorem v534 : run ⟨534,true⟩ = true :=
  (join v534r0 (join v534r1 v534r2))
theorem v535r0 : scan ⟨535,true⟩ 0 383 = true := by decide +kernel
theorem v535r1 : scan ⟨535,true⟩ 383 30 = true := by decide +kernel
theorem v535r2 : scan ⟨535,true⟩ 413 122 = true := by decide +kernel
theorem v535 : run ⟨535,true⟩ = true :=
  (join v535r0 (join v535r1 v535r2))
theorem v536r0 : scan ⟨536,true⟩ 0 384 = true := by decide +kernel
theorem v536r1 : scan ⟨536,true⟩ 384 30 = true := by decide +kernel
theorem v536r2 : scan ⟨536,true⟩ 414 122 = true := by decide +kernel
theorem v536 : run ⟨536,true⟩ = true :=
  (join v536r0 (join v536r1 v536r2))
theorem v537r0 : scan ⟨537,true⟩ 0 385 = true := by decide +kernel
theorem v537r1 : scan ⟨537,true⟩ 385 30 = true := by decide +kernel
theorem v537r2 : scan ⟨537,true⟩ 415 122 = true := by decide +kernel
theorem v537 : run ⟨537,true⟩ = true :=
  (join v537r0 (join v537r1 v537r2))
theorem v538r0 : scan ⟨538,true⟩ 0 385 = true := by decide +kernel
theorem v538r1 : scan ⟨538,true⟩ 385 29 = true := by decide +kernel
theorem v538r2 : scan ⟨538,true⟩ 414 124 = true := by decide +kernel
theorem v538 : run ⟨538,true⟩ = true :=
  (join v538r0 (join v538r1 v538r2))
theorem v539r0 : scan ⟨539,true⟩ 0 385 = true := by decide +kernel
theorem v539r1 : scan ⟨539,true⟩ 385 29 = true := by decide +kernel
theorem v539r2 : scan ⟨539,true⟩ 414 125 = true := by decide +kernel
theorem v539 : run ⟨539,true⟩ = true :=
  (join v539r0 (join v539r1 v539r2))
theorem batchUp520 : Band true 520 540 :=
  (joinB (joinB (joinB (joinB (unitB v520) (unitB v521)) (joinB (unitB v522) (joinB (unitB v523) (unitB v524)))) (joinB (joinB (unitB v525) (unitB v526)) (joinB (unitB v527) (joinB (unitB v528) (unitB v529))))) (joinB (joinB (joinB (unitB v530) (unitB v531)) (joinB (unitB v532) (joinB (unitB v533) (unitB v534)))) (joinB (joinB (unitB v535) (unitB v536)) (joinB (unitB v537) (joinB (unitB v538) (unitB v539))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp520
