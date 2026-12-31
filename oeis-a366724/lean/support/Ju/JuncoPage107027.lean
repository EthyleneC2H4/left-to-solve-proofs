import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at107027 : batch kept 107027 16 = true := by decide +kernel
theorem tested107027 : Done 107027 107043 := lane at107027
theorem at107043 : batch kept 107043 16 = true := by decide +kernel
theorem tested107043 : Done 107043 107059 := lane at107043
theorem at107059 : batch kept 107059 15 = true := by decide +kernel
theorem tested107059 : Done 107059 107074 := lane at107059
theorem at107074 : batch kept 107074 15 = true := by decide +kernel
theorem tested107074 : Done 107074 107089 := lane at107074
theorem at107089 : batch kept 107089 15 = true := by decide +kernel
theorem tested107089 : Done 107089 107104 := lane at107089
theorem at107104 : batch kept 107104 12 = true := by decide +kernel
theorem tested107104 : Done 107104 107116 := lane at107104
theorem at107116 : batch kept 107116 15 = true := by decide +kernel
theorem tested107116 : Done 107116 107131 := lane at107116
theorem at107131 : batch kept 107131 15 = true := by decide +kernel
theorem tested107131 : Done 107131 107146 := lane at107131
theorem at107146 : batch kept 107146 16 = true := by decide +kernel
theorem tested107146 : Done 107146 107162 := lane at107146
theorem at107162 : batch kept 107162 14 = true := by decide +kernel
theorem tested107162 : Done 107162 107176 := lane at107162
theorem at107176 : batch kept 107176 14 = true := by decide +kernel
theorem tested107176 : Done 107176 107190 := lane at107176
theorem at107190 : batch kept 107190 16 = true := by decide +kernel
theorem tested107190 : Done 107190 107206 := lane at107190
theorem at107206 : batch kept 107206 15 = true := by decide +kernel
theorem tested107206 : Done 107206 107221 := lane at107206
theorem at107221 : batch kept 107221 16 = true := by decide +kernel
theorem tested107221 : Done 107221 107237 := lane at107221
theorem at107237 : batch kept 107237 16 = true := by decide +kernel
theorem tested107237 : Done 107237 107253 := lane at107237
theorem at107253 : batch kept 107253 16 = true := by decide +kernel
theorem tested107253 : Done 107253 107269 := lane at107253
theorem at107269 : batch kept 107269 15 = true := by decide +kernel
theorem tested107269 : Done 107269 107284 := lane at107269
theorem at107284 : batch kept 107284 15 = true := by decide +kernel
theorem tested107284 : Done 107284 107299 := lane at107284
theorem at107299 : batch kept 107299 15 = true := by decide +kernel
theorem tested107299 : Done 107299 107314 := lane at107299
theorem at107314 : batch kept 107314 16 = true := by decide +kernel
theorem tested107314 : Done 107314 107330 := lane at107314
theorem at107330 : batch kept 107330 16 = true := by decide +kernel
theorem tested107330 : Done 107330 107346 := lane at107330
theorem at107346 : batch kept 107346 16 = true := by decide +kernel
theorem tested107346 : Done 107346 107362 := lane at107346
theorem at107362 : batch kept 107362 16 = true := by decide +kernel
theorem tested107362 : Done 107362 107378 := lane at107362
theorem at107378 : batch kept 107378 16 = true := by decide +kernel
theorem tested107378 : Done 107378 107394 := lane at107378
theorem at107394 : batch kept 107394 16 = true := by decide +kernel
theorem tested107394 : Done 107394 107410 := lane at107394
theorem at107410 : batch kept 107410 16 = true := by decide +kernel
theorem tested107410 : Done 107410 107426 := lane at107410
theorem at107426 : batch kept 107426 16 = true := by decide +kernel
theorem tested107426 : Done 107426 107442 := lane at107426
theorem at107442 : batch kept 107442 16 = true := by decide +kernel
theorem tested107442 : Done 107442 107458 := lane at107442
theorem at107458 : batch kept 107458 16 = true := by decide +kernel
theorem tested107458 : Done 107458 107474 := lane at107458
theorem at107474 : batch kept 107474 16 = true := by decide +kernel
theorem tested107474 : Done 107474 107490 := lane at107474
theorem at107490 : batch kept 107490 16 = true := by decide +kernel
theorem tested107490 : Done 107490 107506 := lane at107490
theorem at107506 : job kept 107506 = true := by decide +kernel
theorem tested107506 : Done 107506 107507 := one at107506

theorem page107027 : Done 107027 107507 :=
  (pair (pair (pair (pair (pair tested107027 tested107043) (pair tested107059 tested107074)) (pair (pair tested107089 tested107104) (pair tested107116 tested107131))) (pair (pair (pair tested107146 tested107162) (pair tested107176 tested107190)) (pair (pair tested107206 tested107221) (pair tested107237 tested107253)))) (pair (pair (pair (pair tested107269 tested107284) (pair tested107299 tested107314)) (pair (pair tested107330 tested107346) (pair tested107362 tested107378))) (pair (pair (pair tested107394 tested107410) (pair tested107426 tested107442)) (pair (pair tested107458 tested107474) (pair tested107490 tested107506)))))

end A366724.Junco
#print axioms A366724.Junco.page107027
