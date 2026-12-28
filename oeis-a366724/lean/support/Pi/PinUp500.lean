import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v500r0 : scan ⟨500,true⟩ 0 348 = true := by decide +kernel
theorem v500r1 : scan ⟨500,true⟩ 348 35 = true := by decide +kernel
theorem v500r2 : scan ⟨500,true⟩ 383 117 = true := by decide +kernel
theorem v500 : run ⟨500,true⟩ = true :=
  (join v500r0 (join v500r1 v500r2))
theorem v501r0 : scan ⟨501,true⟩ 0 349 = true := by decide +kernel
theorem v501r1 : scan ⟨501,true⟩ 349 35 = true := by decide +kernel
theorem v501r2 : scan ⟨501,true⟩ 384 117 = true := by decide +kernel
theorem v501 : run ⟨501,true⟩ = true :=
  (join v501r0 (join v501r1 v501r2))
theorem v502r0 : scan ⟨502,true⟩ 0 349 = true := by decide +kernel
theorem v502r1 : scan ⟨502,true⟩ 349 34 = true := by decide +kernel
theorem v502r2 : scan ⟨502,true⟩ 383 119 = true := by decide +kernel
theorem v502 : run ⟨502,true⟩ = true :=
  (join v502r0 (join v502r1 v502r2))
theorem v503r0 : scan ⟨503,true⟩ 0 350 = true := by decide +kernel
theorem v503r1 : scan ⟨503,true⟩ 350 34 = true := by decide +kernel
theorem v503r2 : scan ⟨503,true⟩ 384 119 = true := by decide +kernel
theorem v503 : run ⟨503,true⟩ = true :=
  (join v503r0 (join v503r1 v503r2))
theorem v504r0 : scan ⟨504,true⟩ 0 351 = true := by decide +kernel
theorem v504r1 : scan ⟨504,true⟩ 351 34 = true := by decide +kernel
theorem v504r2 : scan ⟨504,true⟩ 385 119 = true := by decide +kernel
theorem v504 : run ⟨504,true⟩ = true :=
  (join v504r0 (join v504r1 v504r2))
theorem v505r0 : scan ⟨505,true⟩ 0 350 = true := by decide +kernel
theorem v505r1 : scan ⟨505,true⟩ 350 33 = true := by decide +kernel
theorem v505r2 : scan ⟨505,true⟩ 383 122 = true := by decide +kernel
theorem v505 : run ⟨505,true⟩ = true :=
  (join v505r0 (join v505r1 v505r2))
theorem v506r0 : scan ⟨506,true⟩ 0 351 = true := by decide +kernel
theorem v506r1 : scan ⟨506,true⟩ 351 33 = true := by decide +kernel
theorem v506r2 : scan ⟨506,true⟩ 384 122 = true := by decide +kernel
theorem v506 : run ⟨506,true⟩ = true :=
  (join v506r0 (join v506r1 v506r2))
theorem v507r0 : scan ⟨507,true⟩ 0 352 = true := by decide +kernel
theorem v507r1 : scan ⟨507,true⟩ 352 33 = true := by decide +kernel
theorem v507r2 : scan ⟨507,true⟩ 385 122 = true := by decide +kernel
theorem v507 : run ⟨507,true⟩ = true :=
  (join v507r0 (join v507r1 v507r2))
theorem v508r0 : scan ⟨508,true⟩ 0 352 = true := by decide +kernel
theorem v508r1 : scan ⟨508,true⟩ 352 32 = true := by decide +kernel
theorem v508r2 : scan ⟨508,true⟩ 384 124 = true := by decide +kernel
theorem v508 : run ⟨508,true⟩ = true :=
  (join v508r0 (join v508r1 v508r2))
theorem v509r0 : scan ⟨509,true⟩ 0 353 = true := by decide +kernel
theorem v509r1 : scan ⟨509,true⟩ 353 32 = true := by decide +kernel
theorem v509r2 : scan ⟨509,true⟩ 385 124 = true := by decide +kernel
theorem v509 : run ⟨509,true⟩ = true :=
  (join v509r0 (join v509r1 v509r2))
theorem v510r0 : scan ⟨510,true⟩ 0 371 = true := by decide +kernel
theorem v510r1 : scan ⟨510,true⟩ 371 139 = true := by decide +kernel
theorem v510 : run ⟨510,true⟩ = true :=
  (join v510r0 v510r1)
theorem v511r0 : scan ⟨511,true⟩ 0 371 = true := by decide +kernel
theorem v511r1 : scan ⟨511,true⟩ 371 37 = true := by decide +kernel
theorem v511r2 : scan ⟨511,true⟩ 408 103 = true := by decide +kernel
theorem v511 : run ⟨511,true⟩ = true :=
  (join v511r0 (join v511r1 v511r2))
theorem v512r0 : scan ⟨512,true⟩ 0 372 = true := by decide +kernel
theorem v512r1 : scan ⟨512,true⟩ 372 37 = true := by decide +kernel
theorem v512r2 : scan ⟨512,true⟩ 409 103 = true := by decide +kernel
theorem v512 : run ⟨512,true⟩ = true :=
  (join v512r0 (join v512r1 v512r2))
theorem v513r0 : scan ⟨513,true⟩ 0 373 = true := by decide +kernel
theorem v513r1 : scan ⟨513,true⟩ 373 36 = true := by decide +kernel
theorem v513r2 : scan ⟨513,true⟩ 409 104 = true := by decide +kernel
theorem v513 : run ⟨513,true⟩ = true :=
  (join v513r0 (join v513r1 v513r2))
theorem v514r0 : scan ⟨514,true⟩ 0 373 = true := by decide +kernel
theorem v514r1 : scan ⟨514,true⟩ 373 36 = true := by decide +kernel
theorem v514r2 : scan ⟨514,true⟩ 409 105 = true := by decide +kernel
theorem v514 : run ⟨514,true⟩ = true :=
  (join v514r0 (join v514r1 v514r2))
theorem v515r0 : scan ⟨515,true⟩ 0 373 = true := by decide +kernel
theorem v515r1 : scan ⟨515,true⟩ 373 35 = true := by decide +kernel
theorem v515r2 : scan ⟨515,true⟩ 408 107 = true := by decide +kernel
theorem v515 : run ⟨515,true⟩ = true :=
  (join v515r0 (join v515r1 v515r2))
theorem v516r0 : scan ⟨516,true⟩ 0 374 = true := by decide +kernel
theorem v516r1 : scan ⟨516,true⟩ 374 35 = true := by decide +kernel
theorem v516r2 : scan ⟨516,true⟩ 409 107 = true := by decide +kernel
theorem v516 : run ⟨516,true⟩ = true :=
  (join v516r0 (join v516r1 v516r2))
theorem v517r0 : scan ⟨517,true⟩ 0 374 = true := by decide +kernel
theorem v517r1 : scan ⟨517,true⟩ 374 35 = true := by decide +kernel
theorem v517r2 : scan ⟨517,true⟩ 409 108 = true := by decide +kernel
theorem v517 : run ⟨517,true⟩ = true :=
  (join v517r0 (join v517r1 v517r2))
theorem v518r0 : scan ⟨518,true⟩ 0 375 = true := by decide +kernel
theorem v518r1 : scan ⟨518,true⟩ 375 35 = true := by decide +kernel
theorem v518r2 : scan ⟨518,true⟩ 410 108 = true := by decide +kernel
theorem v518 : run ⟨518,true⟩ = true :=
  (join v518r0 (join v518r1 v518r2))
theorem v519r0 : scan ⟨519,true⟩ 0 376 = true := by decide +kernel
theorem v519r1 : scan ⟨519,true⟩ 376 35 = true := by decide +kernel
theorem v519r2 : scan ⟨519,true⟩ 411 108 = true := by decide +kernel
theorem v519 : run ⟨519,true⟩ = true :=
  (join v519r0 (join v519r1 v519r2))
theorem batchUp500 : Band true 500 520 :=
  (joinB (joinB (joinB (joinB (unitB v500) (unitB v501)) (joinB (unitB v502) (joinB (unitB v503) (unitB v504)))) (joinB (joinB (unitB v505) (unitB v506)) (joinB (unitB v507) (joinB (unitB v508) (unitB v509))))) (joinB (joinB (joinB (unitB v510) (unitB v511)) (joinB (unitB v512) (joinB (unitB v513) (unitB v514)))) (joinB (joinB (unitB v515) (unitB v516)) (joinB (unitB v517) (joinB (unitB v518) (unitB v519))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp500
