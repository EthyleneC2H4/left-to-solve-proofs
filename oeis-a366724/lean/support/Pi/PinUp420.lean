import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v420 : run ⟨420,true⟩ = true := by decide +kernel
theorem v421 : run ⟨421,true⟩ = true := by decide +kernel
theorem v422 : run ⟨422,true⟩ = true := by decide +kernel
theorem v423 : run ⟨423,true⟩ = true := by decide +kernel
theorem v424 : run ⟨424,true⟩ = true := by decide +kernel
theorem v425 : run ⟨425,true⟩ = true := by decide +kernel
theorem v426 : run ⟨426,true⟩ = true := by decide +kernel
theorem v427 : run ⟨427,true⟩ = true := by decide +kernel
theorem v428 : run ⟨428,true⟩ = true := by decide +kernel
theorem v429r0 : scan ⟨429,true⟩ 0 335 = true := by decide +kernel
theorem v429r1 : scan ⟨429,true⟩ 335 94 = true := by decide +kernel
theorem v429 : run ⟨429,true⟩ = true :=
  (join v429r0 v429r1)
theorem v430r0 : scan ⟨430,true⟩ 0 336 = true := by decide +kernel
theorem v430r1 : scan ⟨430,true⟩ 336 94 = true := by decide +kernel
theorem v430 : run ⟨430,true⟩ = true :=
  (join v430r0 v430r1)
theorem v431r0 : scan ⟨431,true⟩ 0 337 = true := by decide +kernel
theorem v431r1 : scan ⟨431,true⟩ 337 94 = true := by decide +kernel
theorem v431 : run ⟨431,true⟩ = true :=
  (join v431r0 v431r1)
theorem v432r0 : scan ⟨432,true⟩ 0 336 = true := by decide +kernel
theorem v432r1 : scan ⟨432,true⟩ 336 96 = true := by decide +kernel
theorem v432 : run ⟨432,true⟩ = true :=
  (join v432r0 v432r1)
theorem v433r0 : scan ⟨433,true⟩ 0 336 = true := by decide +kernel
theorem v433r1 : scan ⟨433,true⟩ 336 97 = true := by decide +kernel
theorem v433 : run ⟨433,true⟩ = true :=
  (join v433r0 v433r1)
theorem v434r0 : scan ⟨434,true⟩ 0 337 = true := by decide +kernel
theorem v434r1 : scan ⟨434,true⟩ 337 97 = true := by decide +kernel
theorem v434 : run ⟨434,true⟩ = true :=
  (join v434r0 v434r1)
theorem v435r0 : scan ⟨435,true⟩ 0 336 = true := by decide +kernel
theorem v435r1 : scan ⟨435,true⟩ 336 99 = true := by decide +kernel
theorem v435 : run ⟨435,true⟩ = true :=
  (join v435r0 v435r1)
theorem v436r0 : scan ⟨436,true⟩ 0 337 = true := by decide +kernel
theorem v436r1 : scan ⟨436,true⟩ 337 99 = true := by decide +kernel
theorem v436 : run ⟨436,true⟩ = true :=
  (join v436r0 v436r1)
theorem v437r0 : scan ⟨437,true⟩ 0 337 = true := by decide +kernel
theorem v437r1 : scan ⟨437,true⟩ 337 100 = true := by decide +kernel
theorem v437 : run ⟨437,true⟩ = true :=
  (join v437r0 v437r1)
theorem v438r0 : scan ⟨438,true⟩ 0 336 = true := by decide +kernel
theorem v438r1 : scan ⟨438,true⟩ 336 102 = true := by decide +kernel
theorem v438 : run ⟨438,true⟩ = true :=
  (join v438r0 v438r1)
theorem v439r0 : scan ⟨439,true⟩ 0 337 = true := by decide +kernel
theorem v439r1 : scan ⟨439,true⟩ 337 102 = true := by decide +kernel
theorem v439 : run ⟨439,true⟩ = true :=
  (join v439r0 v439r1)
theorem batchUp420 : Band true 420 440 :=
  (joinB (joinB (joinB (joinB (unitB v420) (unitB v421)) (joinB (unitB v422) (joinB (unitB v423) (unitB v424)))) (joinB (joinB (unitB v425) (unitB v426)) (joinB (unitB v427) (joinB (unitB v428) (unitB v429))))) (joinB (joinB (joinB (unitB v430) (unitB v431)) (joinB (unitB v432) (joinB (unitB v433) (unitB v434)))) (joinB (joinB (unitB v435) (unitB v436)) (joinB (unitB v437) (joinB (unitB v438) (unitB v439))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp420
