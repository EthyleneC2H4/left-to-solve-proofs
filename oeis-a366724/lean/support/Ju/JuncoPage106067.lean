import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at106067 : batch kept 106067 14 = true := by decide +kernel
theorem tested106067 : Done 106067 106081 := lane at106067
theorem at106081 : batch kept 106081 8 = true := by decide +kernel
theorem tested106081 : Done 106081 106089 := lane at106081
theorem at106089 : batch kept 106089 13 = true := by decide +kernel
theorem tested106089 : Done 106089 106102 := lane at106089
theorem at106102 : batch kept 106102 11 = true := by decide +kernel
theorem tested106102 : Done 106102 106113 := lane at106102
theorem at106113 : batch kept 106113 13 = true := by decide +kernel
theorem tested106113 : Done 106113 106126 := lane at106113
theorem at106126 : batch kept 106126 8 = true := by decide +kernel
theorem tested106126 : Done 106126 106134 := lane at106126
theorem at106134 : batch kept 106134 14 = true := by decide +kernel
theorem tested106134 : Done 106134 106148 := lane at106134
theorem at106148 : batch kept 106148 12 = true := by decide +kernel
theorem tested106148 : Done 106148 106160 := lane at106148
theorem at106160 : batch kept 106160 10 = true := by decide +kernel
theorem tested106160 : Done 106160 106170 := lane at106160
theorem at106170 : batch kept 106170 12 = true := by decide +kernel
theorem tested106170 : Done 106170 106182 := lane at106170
theorem at106182 : batch kept 106182 13 = true := by decide +kernel
theorem tested106182 : Done 106182 106195 := lane at106182
theorem at106195 : batch kept 106195 11 = true := by decide +kernel
theorem tested106195 : Done 106195 106206 := lane at106195
theorem at106206 : batch kept 106206 13 = true := by decide +kernel
theorem tested106206 : Done 106206 106219 := lane at106206
theorem at106219 : batch kept 106219 12 = true := by decide +kernel
theorem tested106219 : Done 106219 106231 := lane at106219
theorem at106231 : batch kept 106231 10 = true := by decide +kernel
theorem tested106231 : Done 106231 106241 := lane at106231
theorem at106241 : batch kept 106241 13 = true := by decide +kernel
theorem tested106241 : Done 106241 106254 := lane at106241
theorem at106254 : batch kept 106254 13 = true := by decide +kernel
theorem tested106254 : Done 106254 106267 := lane at106254
theorem at106267 : batch kept 106267 11 = true := by decide +kernel
theorem tested106267 : Done 106267 106278 := lane at106267
theorem at106278 : batch kept 106278 16 = true := by decide +kernel
theorem tested106278 : Done 106278 106294 := lane at106278
theorem at106294 : batch kept 106294 10 = true := by decide +kernel
theorem tested106294 : Done 106294 106304 := lane at106294
theorem at106304 : batch kept 106304 14 = true := by decide +kernel
theorem tested106304 : Done 106304 106318 := lane at106304
theorem at106318 : batch kept 106318 10 = true := by decide +kernel
theorem tested106318 : Done 106318 106328 := lane at106318
theorem at106328 : batch kept 106328 11 = true := by decide +kernel
theorem tested106328 : Done 106328 106339 := lane at106328
theorem at106339 : batch kept 106339 12 = true := by decide +kernel
theorem tested106339 : Done 106339 106351 := lane at106339
theorem at106351 : batch kept 106351 14 = true := by decide +kernel
theorem tested106351 : Done 106351 106365 := lane at106351
theorem at106365 : batch kept 106365 12 = true := by decide +kernel
theorem tested106365 : Done 106365 106377 := lane at106365
theorem at106377 : batch kept 106377 13 = true := by decide +kernel
theorem tested106377 : Done 106377 106390 := lane at106377
theorem at106390 : batch kept 106390 12 = true := by decide +kernel
theorem tested106390 : Done 106390 106402 := lane at106390
theorem at106402 : batch kept 106402 14 = true := by decide +kernel
theorem tested106402 : Done 106402 106416 := lane at106402
theorem at106416 : batch kept 106416 10 = true := by decide +kernel
theorem tested106416 : Done 106416 106426 := lane at106416
theorem at106426 : batch kept 106426 15 = true := by decide +kernel
theorem tested106426 : Done 106426 106441 := lane at106426
theorem at106441 : batch kept 106441 8 = true := by decide +kernel
theorem tested106441 : Done 106441 106449 := lane at106441
theorem at106449 : batch kept 106449 13 = true := by decide +kernel
theorem tested106449 : Done 106449 106462 := lane at106449
theorem at106462 : batch kept 106462 11 = true := by decide +kernel
theorem tested106462 : Done 106462 106473 := lane at106462
theorem at106473 : batch kept 106473 13 = true := by decide +kernel
theorem tested106473 : Done 106473 106486 := lane at106473
theorem at106486 : batch kept 106486 11 = true := by decide +kernel
theorem tested106486 : Done 106486 106497 := lane at106486
theorem at106497 : batch kept 106497 13 = true := by decide +kernel
theorem tested106497 : Done 106497 106510 := lane at106497
theorem at106510 : batch kept 106510 11 = true := by decide +kernel
theorem tested106510 : Done 106510 106521 := lane at106510
theorem at106521 : batch kept 106521 13 = true := by decide +kernel
theorem tested106521 : Done 106521 106534 := lane at106521
theorem at106534 : batch kept 106534 12 = true := by decide +kernel
theorem tested106534 : Done 106534 106546 := lane at106534
theorem at106546 : job kept 106546 = true := by decide +kernel
theorem tested106546 : Done 106546 106547 := one at106546

theorem page106067 : Done 106067 106547 :=
  (pair (pair (pair (pair (pair tested106067 tested106081) (pair tested106089 (pair tested106102 tested106113))) (pair (pair tested106126 tested106134) (pair tested106148 (pair tested106160 tested106170)))) (pair (pair (pair tested106182 tested106195) (pair tested106206 (pair tested106219 tested106231))) (pair (pair tested106241 tested106254) (pair tested106267 (pair tested106278 tested106294))))) (pair (pair (pair (pair tested106304 tested106318) (pair tested106328 (pair tested106339 tested106351))) (pair (pair tested106365 tested106377) (pair tested106390 (pair tested106402 tested106416)))) (pair (pair (pair tested106426 tested106441) (pair tested106449 (pair tested106462 tested106473))) (pair (pair tested106486 (pair tested106497 tested106510)) (pair tested106521 (pair tested106534 tested106546))))))

end A366724.Junco
#print axioms A366724.Junco.page106067
