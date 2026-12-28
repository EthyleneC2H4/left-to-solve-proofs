import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v480r0 : scan ⟨480,true⟩ 0 339 = true := by decide +kernel
theorem v480r1 : scan ⟨480,true⟩ 339 141 = true := by decide +kernel
theorem v480 : run ⟨480,true⟩ = true :=
  (join v480r0 v480r1)
theorem v481r0 : scan ⟨481,true⟩ 0 340 = true := by decide +kernel
theorem v481r1 : scan ⟨481,true⟩ 340 141 = true := by decide +kernel
theorem v481 : run ⟨481,true⟩ = true :=
  (join v481r0 v481r1)
theorem v482r0 : scan ⟨482,true⟩ 0 341 = true := by decide +kernel
theorem v482r1 : scan ⟨482,true⟩ 341 141 = true := by decide +kernel
theorem v482 : run ⟨482,true⟩ = true :=
  (join v482r0 v482r1)
theorem v483r0 : scan ⟨483,true⟩ 0 341 = true := by decide +kernel
theorem v483r1 : scan ⟨483,true⟩ 341 142 = true := by decide +kernel
theorem v483 : run ⟨483,true⟩ = true :=
  (join v483r0 v483r1)
theorem v484r0 : scan ⟨484,true⟩ 0 342 = true := by decide +kernel
theorem v484r1 : scan ⟨484,true⟩ 342 142 = true := by decide +kernel
theorem v484 : run ⟨484,true⟩ = true :=
  (join v484r0 v484r1)
theorem v485r0 : scan ⟨485,true⟩ 0 341 = true := by decide +kernel
theorem v485r1 : scan ⟨485,true⟩ 341 144 = true := by decide +kernel
theorem v485 : run ⟨485,true⟩ = true :=
  (join v485r0 v485r1)
theorem v486r0 : scan ⟨486,true⟩ 0 342 = true := by decide +kernel
theorem v486r1 : scan ⟨486,true⟩ 342 144 = true := by decide +kernel
theorem v486 : run ⟨486,true⟩ = true :=
  (join v486r0 v486r1)
theorem v487r0 : scan ⟨487,true⟩ 0 343 = true := by decide +kernel
theorem v487r1 : scan ⟨487,true⟩ 343 144 = true := by decide +kernel
theorem v487 : run ⟨487,true⟩ = true :=
  (join v487r0 v487r1)
theorem v488r0 : scan ⟨488,true⟩ 0 343 = true := by decide +kernel
theorem v488r1 : scan ⟨488,true⟩ 343 39 = true := by decide +kernel
theorem v488r2 : scan ⟨488,true⟩ 382 106 = true := by decide +kernel
theorem v488 : run ⟨488,true⟩ = true :=
  (join v488r0 (join v488r1 v488r2))
theorem v489r0 : scan ⟨489,true⟩ 0 344 = true := by decide +kernel
theorem v489r1 : scan ⟨489,true⟩ 344 39 = true := by decide +kernel
theorem v489r2 : scan ⟨489,true⟩ 383 106 = true := by decide +kernel
theorem v489 : run ⟨489,true⟩ = true :=
  (join v489r0 (join v489r1 v489r2))
theorem v490r0 : scan ⟨490,true⟩ 0 344 = true := by decide +kernel
theorem v490r1 : scan ⟨490,true⟩ 344 38 = true := by decide +kernel
theorem v490r2 : scan ⟨490,true⟩ 382 108 = true := by decide +kernel
theorem v490 : run ⟨490,true⟩ = true :=
  (join v490r0 (join v490r1 v490r2))
theorem v491r0 : scan ⟨491,true⟩ 0 344 = true := by decide +kernel
theorem v491r1 : scan ⟨491,true⟩ 344 38 = true := by decide +kernel
theorem v491r2 : scan ⟨491,true⟩ 382 109 = true := by decide +kernel
theorem v491 : run ⟨491,true⟩ = true :=
  (join v491r0 (join v491r1 v491r2))
theorem v492r0 : scan ⟨492,true⟩ 0 345 = true := by decide +kernel
theorem v492r1 : scan ⟨492,true⟩ 345 38 = true := by decide +kernel
theorem v492r2 : scan ⟨492,true⟩ 383 109 = true := by decide +kernel
theorem v492 : run ⟨492,true⟩ = true :=
  (join v492r0 (join v492r1 v492r2))
theorem v493r0 : scan ⟨493,true⟩ 0 346 = true := by decide +kernel
theorem v493r1 : scan ⟨493,true⟩ 346 37 = true := by decide +kernel
theorem v493r2 : scan ⟨493,true⟩ 383 110 = true := by decide +kernel
theorem v493 : run ⟨493,true⟩ = true :=
  (join v493r0 (join v493r1 v493r2))
theorem v494r0 : scan ⟨494,true⟩ 0 345 = true := by decide +kernel
theorem v494r1 : scan ⟨494,true⟩ 345 37 = true := by decide +kernel
theorem v494r2 : scan ⟨494,true⟩ 382 112 = true := by decide +kernel
theorem v494 : run ⟨494,true⟩ = true :=
  (join v494r0 (join v494r1 v494r2))
theorem v495r0 : scan ⟨495,true⟩ 0 346 = true := by decide +kernel
theorem v495r1 : scan ⟨495,true⟩ 346 37 = true := by decide +kernel
theorem v495r2 : scan ⟨495,true⟩ 383 112 = true := by decide +kernel
theorem v495 : run ⟨495,true⟩ = true :=
  (join v495r0 (join v495r1 v495r2))
theorem v496r0 : scan ⟨496,true⟩ 0 347 = true := by decide +kernel
theorem v496r1 : scan ⟨496,true⟩ 347 36 = true := by decide +kernel
theorem v496r2 : scan ⟨496,true⟩ 383 113 = true := by decide +kernel
theorem v496 : run ⟨496,true⟩ = true :=
  (join v496r0 (join v496r1 v496r2))
theorem v497r0 : scan ⟨497,true⟩ 0 347 = true := by decide +kernel
theorem v497r1 : scan ⟨497,true⟩ 347 36 = true := by decide +kernel
theorem v497r2 : scan ⟨497,true⟩ 383 114 = true := by decide +kernel
theorem v497 : run ⟨497,true⟩ = true :=
  (join v497r0 (join v497r1 v497r2))
theorem v498r0 : scan ⟨498,true⟩ 0 348 = true := by decide +kernel
theorem v498r1 : scan ⟨498,true⟩ 348 36 = true := by decide +kernel
theorem v498r2 : scan ⟨498,true⟩ 384 114 = true := by decide +kernel
theorem v498 : run ⟨498,true⟩ = true :=
  (join v498r0 (join v498r1 v498r2))
theorem v499r0 : scan ⟨499,true⟩ 0 347 = true := by decide +kernel
theorem v499r1 : scan ⟨499,true⟩ 347 35 = true := by decide +kernel
theorem v499r2 : scan ⟨499,true⟩ 382 117 = true := by decide +kernel
theorem v499 : run ⟨499,true⟩ = true :=
  (join v499r0 (join v499r1 v499r2))
theorem batchUp480 : Band true 480 500 :=
  (joinB (joinB (joinB (joinB (unitB v480) (unitB v481)) (joinB (unitB v482) (joinB (unitB v483) (unitB v484)))) (joinB (joinB (unitB v485) (unitB v486)) (joinB (unitB v487) (joinB (unitB v488) (unitB v489))))) (joinB (joinB (joinB (unitB v490) (unitB v491)) (joinB (unitB v492) (joinB (unitB v493) (unitB v494)))) (joinB (joinB (unitB v495) (unitB v496)) (joinB (unitB v497) (joinB (unitB v498) (unitB v499))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp480
