import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at92147 : batch kept 92147 3 = true := by decide +kernel
theorem tested92147 : Done 92147 92150 := lane at92147
theorem at92150 : batch kept 92150 4 = true := by decide +kernel
theorem tested92150 : Done 92150 92154 := lane at92150
theorem at92154 : batch kept 92154 3 = true := by decide +kernel
theorem tested92154 : Done 92154 92157 := lane at92154
theorem at92157 : batch kept 92157 4 = true := by decide +kernel
theorem tested92157 : Done 92157 92161 := lane at92157
theorem at92161p0 : part 92161 0 = true := by decide +kernel
theorem at92161p1 : part 92161 1 = true := by decide +kernel
theorem at92161p2 : part 92161 2 = true := by decide +kernel
theorem at92161p3 : part 92161 3 = true := by decide +kernel
theorem tested92161 : Done 92161 92162 := one (join at92161p0 at92161p1 at92161p2 at92161p3)
theorem at92162 : batch kept 92162 2 = true := by decide +kernel
theorem tested92162 : Done 92162 92164 := lane at92162
theorem at92164 : job kept 92164 = true := by decide +kernel
theorem tested92164 : Done 92164 92165 := one at92164
theorem at92165 : batch kept 92165 4 = true := by decide +kernel
theorem tested92165 : Done 92165 92169 := lane at92165
theorem at92169 : job kept 92169 = true := by decide +kernel
theorem tested92169 : Done 92169 92170 := one at92169
theorem at92170 : batch kept 92170 2 = true := by decide +kernel
theorem tested92170 : Done 92170 92172 := lane at92170
theorem at92172 : batch kept 92172 4 = true := by decide +kernel
theorem tested92172 : Done 92172 92176 := lane at92172
theorem at92176 : job kept 92176 = true := by decide +kernel
theorem tested92176 : Done 92176 92177 := one at92176
theorem at92177 : batch kept 92177 4 = true := by decide +kernel
theorem tested92177 : Done 92177 92181 := lane at92177
theorem at92181 : batch kept 92181 3 = true := by decide +kernel
theorem tested92181 : Done 92181 92184 := lane at92181
theorem at92184 : job kept 92184 = true := by decide +kernel
theorem tested92184 : Done 92184 92185 := one at92184
theorem at92185 : job kept 92185 = true := by decide +kernel
theorem tested92185 : Done 92185 92186 := one at92185
theorem at92186 : batch kept 92186 5 = true := by decide +kernel
theorem tested92186 : Done 92186 92191 := lane at92186
theorem at92191 : batch kept 92191 2 = true := by decide +kernel
theorem tested92191 : Done 92191 92193 := lane at92191
theorem at92193 : job kept 92193 = true := by decide +kernel
theorem tested92193 : Done 92193 92194 := one at92193
theorem at92194 : batch kept 92194 2 = true := by decide +kernel
theorem tested92194 : Done 92194 92196 := lane at92194
theorem at92196 : job kept 92196 = true := by decide +kernel
theorem tested92196 : Done 92196 92197 := one at92196
theorem at92197 : batch kept 92197 3 = true := by decide +kernel
theorem tested92197 : Done 92197 92200 := lane at92197
theorem at92200 : batch kept 92200 2 = true := by decide +kernel
theorem tested92200 : Done 92200 92202 := lane at92200
theorem at92202 : batch kept 92202 4 = true := by decide +kernel
theorem tested92202 : Done 92202 92206 := lane at92202
theorem at92206 : job kept 92206 = true := by decide +kernel
theorem tested92206 : Done 92206 92207 := one at92206
theorem at92207 : batch kept 92207 2 = true := by decide +kernel
theorem tested92207 : Done 92207 92209 := lane at92207
theorem at92209 : job kept 92209 = true := by decide +kernel
theorem tested92209 : Done 92209 92210 := one at92209
theorem at92210 : batch kept 92210 2 = true := by decide +kernel
theorem tested92210 : Done 92210 92212 := lane at92210
theorem at92212 : batch kept 92212 2 = true := by decide +kernel
theorem tested92212 : Done 92212 92214 := lane at92212
theorem at92214 : batch kept 92214 3 = true := by decide +kernel
theorem tested92214 : Done 92214 92217 := lane at92214
theorem at92217 : batch kept 92217 3 = true := by decide +kernel
theorem tested92217 : Done 92217 92220 := lane at92217
theorem at92220 : job kept 92220 = true := by decide +kernel
theorem tested92220 : Done 92220 92221 := one at92220
theorem at92221 : batch kept 92221 3 = true := by decide +kernel
theorem tested92221 : Done 92221 92224 := lane at92221
theorem at92224 : job kept 92224 = true := by decide +kernel
theorem tested92224 : Done 92224 92225 := one at92224
theorem at92225 : batch kept 92225 3 = true := by decide +kernel
theorem tested92225 : Done 92225 92228 := lane at92225
theorem at92228 : batch kept 92228 4 = true := by decide +kernel
theorem tested92228 : Done 92228 92232 := lane at92228
theorem at92232 : job kept 92232 = true := by decide +kernel
theorem tested92232 : Done 92232 92233 := one at92232
theorem at92233 : job kept 92233 = true := by decide +kernel
theorem tested92233 : Done 92233 92234 := one at92233
theorem at92234 : batch kept 92234 2 = true := by decide +kernel
theorem tested92234 : Done 92234 92236 := lane at92234
theorem at92236 : batch kept 92236 2 = true := by decide +kernel
theorem tested92236 : Done 92236 92238 := lane at92236
theorem at92238 : batch kept 92238 3 = true := by decide +kernel
theorem tested92238 : Done 92238 92241 := lane at92238
theorem at92241 : job kept 92241 = true := by decide +kernel
theorem tested92241 : Done 92241 92242 := one at92241
theorem at92242 : batch kept 92242 3 = true := by decide +kernel
theorem tested92242 : Done 92242 92245 := lane at92242
theorem at92245 : batch kept 92245 3 = true := by decide +kernel
theorem tested92245 : Done 92245 92248 := lane at92245
theorem at92248 : batch kept 92248 2 = true := by decide +kernel
theorem tested92248 : Done 92248 92250 := lane at92248
theorem at92250 : batch kept 92250 4 = true := by decide +kernel
theorem tested92250 : Done 92250 92254 := lane at92250
theorem at92254 : job kept 92254 = true := by decide +kernel
theorem tested92254 : Done 92254 92255 := one at92254
theorem at92255 : batch kept 92255 2 = true := by decide +kernel
theorem tested92255 : Done 92255 92257 := lane at92255
theorem at92257 : batch kept 92257 3 = true := by decide +kernel
theorem tested92257 : Done 92257 92260 := lane at92257
theorem at92260 : batch kept 92260 2 = true := by decide +kernel
theorem tested92260 : Done 92260 92262 := lane at92260
theorem at92262 : batch kept 92262 3 = true := by decide +kernel
theorem tested92262 : Done 92262 92265 := lane at92262
theorem at92265 : job kept 92265 = true := by decide +kernel
theorem tested92265 : Done 92265 92266 := one at92265
theorem at92266 : job kept 92266 = true := by decide +kernel
theorem tested92266 : Done 92266 92267 := one at92266
theorem at92267 : batch kept 92267 4 = true := by decide +kernel
theorem tested92267 : Done 92267 92271 := lane at92267
theorem at92271 : batch kept 92271 3 = true := by decide +kernel
theorem tested92271 : Done 92271 92274 := lane at92271
theorem at92274 : batch kept 92274 2 = true := by decide +kernel
theorem tested92274 : Done 92274 92276 := lane at92274
theorem at92276 : batch kept 92276 4 = true := by decide +kernel
theorem tested92276 : Done 92276 92280 := lane at92276
theorem at92280 : job kept 92280 = true := by decide +kernel
theorem tested92280 : Done 92280 92281 := one at92280
theorem at92281 : job kept 92281 = true := by decide +kernel
theorem tested92281 : Done 92281 92282 := one at92281
theorem at92282 : batch kept 92282 2 = true := by decide +kernel
theorem tested92282 : Done 92282 92284 := lane at92282
theorem at92284 : batch kept 92284 2 = true := by decide +kernel
theorem tested92284 : Done 92284 92286 := lane at92284
theorem at92286 : batch kept 92286 3 = true := by decide +kernel
theorem tested92286 : Done 92286 92289 := lane at92286
theorem at92289 : job kept 92289 = true := by decide +kernel
theorem tested92289 : Done 92289 92290 := one at92289
theorem at92290 : batch kept 92290 2 = true := by decide +kernel
theorem tested92290 : Done 92290 92292 := lane at92290
theorem at92292 : batch kept 92292 4 = true := by decide +kernel
theorem tested92292 : Done 92292 92296 := lane at92292
theorem at92296 : job kept 92296 = true := by decide +kernel
theorem tested92296 : Done 92296 92297 := one at92296
theorem at92297 : batch kept 92297 4 = true := by decide +kernel
theorem tested92297 : Done 92297 92301 := lane at92297
theorem at92301 : batch kept 92301 3 = true := by decide +kernel
theorem tested92301 : Done 92301 92304 := lane at92301
theorem at92304 : job kept 92304 = true := by decide +kernel
theorem tested92304 : Done 92304 92305 := one at92304
theorem at92305 : job kept 92305 = true := by decide +kernel
theorem tested92305 : Done 92305 92306 := one at92305
theorem at92306 : batch kept 92306 2 = true := by decide +kernel
theorem tested92306 : Done 92306 92308 := lane at92306
theorem at92308 : batch kept 92308 2 = true := by decide +kernel
theorem tested92308 : Done 92308 92310 := lane at92308
theorem at92310 : job kept 92310 = true := by decide +kernel
theorem tested92310 : Done 92310 92311 := one at92310
theorem at92311 : batch kept 92311 3 = true := by decide +kernel
theorem tested92311 : Done 92311 92314 := lane at92311
theorem at92314 : batch kept 92314 2 = true := by decide +kernel
theorem tested92314 : Done 92314 92316 := lane at92314
theorem at92316 : batch kept 92316 4 = true := by decide +kernel
theorem tested92316 : Done 92316 92320 := lane at92316
theorem at92320 : batch kept 92320 2 = true := by decide +kernel
theorem tested92320 : Done 92320 92322 := lane at92320
theorem at92322 : batch kept 92322 4 = true := by decide +kernel
theorem tested92322 : Done 92322 92326 := lane at92322
theorem at92326 : batch kept 92326 3 = true := by decide +kernel
theorem tested92326 : Done 92326 92329 := lane at92326
theorem at92329p0 : part 92329 0 = true := by decide +kernel
theorem at92329p1 : part 92329 1 = true := by decide +kernel
theorem at92329p2 : part 92329 2 = true := by decide +kernel
theorem at92329p3 : part 92329 3 = true := by decide +kernel
theorem tested92329 : Done 92329 92330 := one (join at92329p0 at92329p1 at92329p2 at92329p3)
theorem at92330 : batch kept 92330 2 = true := by decide +kernel
theorem tested92330 : Done 92330 92332 := lane at92330
theorem at92332 : batch kept 92332 2 = true := by decide +kernel
theorem tested92332 : Done 92332 92334 := lane at92332
theorem at92334 : batch kept 92334 3 = true := by decide +kernel
theorem tested92334 : Done 92334 92337 := lane at92334
theorem at92337 : batch kept 92337 2 = true := by decide +kernel
theorem tested92337 : Done 92337 92339 := lane at92337
theorem at92339 : batch kept 92339 5 = true := by decide +kernel
theorem tested92339 : Done 92339 92344 := lane at92339
theorem at92344 : job kept 92344 = true := by decide +kernel
theorem tested92344 : Done 92344 92345 := one at92344
theorem at92345 : batch kept 92345 2 = true := by decide +kernel
theorem tested92345 : Done 92345 92347 := lane at92345
theorem at92347 : batch kept 92347 3 = true := by decide +kernel
theorem tested92347 : Done 92347 92350 := lane at92347
theorem at92350 : batch kept 92350 2 = true := by decide +kernel
theorem tested92350 : Done 92350 92352 := lane at92350
theorem at92352 : job kept 92352 = true := by decide +kernel
theorem tested92352 : Done 92352 92353 := one at92352
theorem at92353 : job kept 92353 = true := by decide +kernel
theorem tested92353 : Done 92353 92354 := one at92353
theorem at92354 : batch kept 92354 2 = true := by decide +kernel
theorem tested92354 : Done 92354 92356 := lane at92354
theorem at92356 : job kept 92356 = true := by decide +kernel
theorem tested92356 : Done 92356 92357 := one at92356
theorem at92357 : batch kept 92357 4 = true := by decide +kernel
theorem tested92357 : Done 92357 92361 := lane at92357
theorem at92361 : batch kept 92361 3 = true := by decide +kernel
theorem tested92361 : Done 92361 92364 := lane at92361
theorem at92364 : job kept 92364 = true := by decide +kernel
theorem tested92364 : Done 92364 92365 := one at92364
theorem at92365 : batch kept 92365 4 = true := by decide +kernel
theorem tested92365 : Done 92365 92369 := lane at92365
theorem at92369 : batch kept 92369 3 = true := by decide +kernel
theorem tested92369 : Done 92369 92372 := lane at92369
theorem at92372 : batch kept 92372 2 = true := by decide +kernel
theorem tested92372 : Done 92372 92374 := lane at92372
theorem at92374 : job kept 92374 = true := by decide +kernel
theorem tested92374 : Done 92374 92375 := one at92374
theorem at92375 : batch kept 92375 2 = true := by decide +kernel
theorem tested92375 : Done 92375 92377 := lane at92375
theorem at92377 : batch kept 92377 3 = true := by decide +kernel
theorem tested92377 : Done 92377 92380 := lane at92377
theorem at92380 : job kept 92380 = true := by decide +kernel
theorem tested92380 : Done 92380 92381 := one at92380
theorem at92381 : batch kept 92381 4 = true := by decide +kernel
theorem tested92381 : Done 92381 92385 := lane at92381
theorem at92385 : job kept 92385 = true := by decide +kernel
theorem tested92385 : Done 92385 92386 := one at92385
theorem at92386 : batch kept 92386 2 = true := by decide +kernel
theorem tested92386 : Done 92386 92388 := lane at92386
theorem at92388 : batch kept 92388 3 = true := by decide +kernel
theorem tested92388 : Done 92388 92391 := lane at92388
theorem at92391 : batch kept 92391 2 = true := by decide +kernel
theorem tested92391 : Done 92391 92393 := lane at92391
theorem at92393 : batch kept 92393 3 = true := by decide +kernel
theorem tested92393 : Done 92393 92396 := lane at92393
theorem at92396 : batch kept 92396 4 = true := by decide +kernel
theorem tested92396 : Done 92396 92400 := lane at92396
theorem at92400 : job kept 92400 = true := by decide +kernel
theorem tested92400 : Done 92400 92401 := one at92400
theorem at92401p0 : part 92401 0 = true := by decide +kernel
theorem at92401p1 : part 92401 1 = true := by decide +kernel
theorem at92401p2 : part 92401 2 = true := by decide +kernel
theorem at92401p3 : part 92401 3 = true := by decide +kernel
theorem tested92401 : Done 92401 92402 := one (join at92401p0 at92401p1 at92401p2 at92401p3)
theorem at92402 : batch kept 92402 2 = true := by decide +kernel
theorem tested92402 : Done 92402 92404 := lane at92402
theorem at92404 : job kept 92404 = true := by decide +kernel
theorem tested92404 : Done 92404 92405 := one at92404
theorem at92405 : batch kept 92405 4 = true := by decide +kernel
theorem tested92405 : Done 92405 92409 := lane at92405
theorem at92409 : job kept 92409 = true := by decide +kernel
theorem tested92409 : Done 92409 92410 := one at92409
theorem at92410 : batch kept 92410 4 = true := by decide +kernel
theorem tested92410 : Done 92410 92414 := lane at92410
theorem at92414 : batch kept 92414 2 = true := by decide +kernel
theorem tested92414 : Done 92414 92416 := lane at92414
theorem at92416 : job kept 92416 = true := by decide +kernel
theorem tested92416 : Done 92416 92417 := one at92416
theorem at92417 : batch kept 92417 5 = true := by decide +kernel
theorem tested92417 : Done 92417 92422 := lane at92417
theorem at92422 : batch kept 92422 3 = true := by decide +kernel
theorem tested92422 : Done 92422 92425 := lane at92422
theorem at92425 : job kept 92425 = true := by decide +kernel
theorem tested92425 : Done 92425 92426 := one at92425
theorem at92426 : batch kept 92426 4 = true := by decide +kernel
theorem tested92426 : Done 92426 92430 := lane at92426
theorem at92430 : batch kept 92430 3 = true := by decide +kernel
theorem tested92430 : Done 92430 92433 := lane at92430
theorem at92433 : job kept 92433 = true := by decide +kernel
theorem tested92433 : Done 92433 92434 := one at92433
theorem at92434 : job kept 92434 = true := by decide +kernel
theorem tested92434 : Done 92434 92435 := one at92434
theorem at92435 : job kept 92435 = true := by decide +kernel
theorem tested92435 : Done 92435 92436 := one at92435
theorem at92436 : job kept 92436 = true := by decide +kernel
theorem tested92436 : Done 92436 92437 := one at92436
theorem at92437 : batch kept 92437 3 = true := by decide +kernel
theorem tested92437 : Done 92437 92440 := lane at92437
theorem at92440 : job kept 92440 = true := by decide +kernel
theorem tested92440 : Done 92440 92441 := one at92440
theorem at92441 : batch kept 92441 3 = true := by decide +kernel
theorem tested92441 : Done 92441 92444 := lane at92441
theorem at92444 : batch kept 92444 3 = true := by decide +kernel
theorem tested92444 : Done 92444 92447 := lane at92444
theorem at92447 : batch kept 92447 2 = true := by decide +kernel
theorem tested92447 : Done 92447 92449 := lane at92447
theorem at92449 : job kept 92449 = true := by decide +kernel
theorem tested92449 : Done 92449 92450 := one at92449
theorem at92450 : batch kept 92450 4 = true := by decide +kernel
theorem tested92450 : Done 92450 92454 := lane at92450
theorem at92454 : batch kept 92454 3 = true := by decide +kernel
theorem tested92454 : Done 92454 92457 := lane at92454
theorem at92457 : job kept 92457 = true := by decide +kernel
theorem tested92457 : Done 92457 92458 := one at92457
theorem at92458 : batch kept 92458 3 = true := by decide +kernel
theorem tested92458 : Done 92458 92461 := lane at92458
theorem at92461 : batch kept 92461 3 = true := by decide +kernel
theorem tested92461 : Done 92461 92464 := lane at92461
theorem at92464 : job kept 92464 = true := by decide +kernel
theorem tested92464 : Done 92464 92465 := one at92464
theorem at92465 : batch kept 92465 4 = true := by decide +kernel
theorem tested92465 : Done 92465 92469 := lane at92465
theorem at92469 : batch kept 92469 3 = true := by decide +kernel
theorem tested92469 : Done 92469 92472 := lane at92469
theorem at92472 : job kept 92472 = true := by decide +kernel
theorem tested92472 : Done 92472 92473 := one at92472
theorem at92473 : batch kept 92473 3 = true := by decide +kernel
theorem tested92473 : Done 92473 92476 := lane at92473
theorem at92476 : job kept 92476 = true := by decide +kernel
theorem tested92476 : Done 92476 92477 := one at92476
theorem at92477 : batch kept 92477 4 = true := by decide +kernel
theorem tested92477 : Done 92477 92481 := lane at92477
theorem at92481 : job kept 92481 = true := by decide +kernel
theorem tested92481 : Done 92481 92482 := one at92481
theorem at92482 : batch kept 92482 3 = true := by decide +kernel
theorem tested92482 : Done 92482 92485 := lane at92482
theorem at92485 : batch kept 92485 3 = true := by decide +kernel
theorem tested92485 : Done 92485 92488 := lane at92485
theorem at92488 : batch kept 92488 2 = true := by decide +kernel
theorem tested92488 : Done 92488 92490 := lane at92488
theorem at92490 : batch kept 92490 3 = true := by decide +kernel
theorem tested92490 : Done 92490 92493 := lane at92490
theorem at92493 : batch kept 92493 3 = true := by decide +kernel
theorem tested92493 : Done 92493 92496 := lane at92493
theorem at92496 : job kept 92496 = true := by decide +kernel
theorem tested92496 : Done 92496 92497 := one at92496
theorem at92497 : job kept 92497 = true := by decide +kernel
theorem tested92497 : Done 92497 92498 := one at92497
theorem at92498 : batch kept 92498 2 = true := by decide +kernel
theorem tested92498 : Done 92498 92500 := lane at92498
theorem at92500 : job kept 92500 = true := by decide +kernel
theorem tested92500 : Done 92500 92501 := one at92500
theorem at92501 : batch kept 92501 4 = true := by decide +kernel
theorem tested92501 : Done 92501 92505 := lane at92501
theorem at92505 : job kept 92505 = true := by decide +kernel
theorem tested92505 : Done 92505 92506 := one at92505
theorem at92506 : job kept 92506 = true := by decide +kernel
theorem tested92506 : Done 92506 92507 := one at92506
theorem at92507 : batch kept 92507 5 = true := by decide +kernel
theorem tested92507 : Done 92507 92512 := lane at92507
theorem at92512 : batch kept 92512 2 = true := by decide +kernel
theorem tested92512 : Done 92512 92514 := lane at92512
theorem at92514 : batch kept 92514 4 = true := by decide +kernel
theorem tested92514 : Done 92514 92518 := lane at92514
theorem at92518 : batch kept 92518 2 = true := by decide +kernel
theorem tested92518 : Done 92518 92520 := lane at92518
theorem at92520 : job kept 92520 = true := by decide +kernel
theorem tested92520 : Done 92520 92521 := one at92520
theorem at92521p0 : part 92521 0 = true := by decide +kernel
theorem at92521p1 : part 92521 1 = true := by decide +kernel
theorem at92521p2 : part 92521 2 = true := by decide +kernel
theorem at92521p3 : part 92521 3 = true := by decide +kernel
theorem tested92521 : Done 92521 92522 := one (join at92521p0 at92521p1 at92521p2 at92521p3)
theorem at92522 : batch kept 92522 2 = true := by decide +kernel
theorem tested92522 : Done 92522 92524 := lane at92522
theorem at92524 : batch kept 92524 2 = true := by decide +kernel
theorem tested92524 : Done 92524 92526 := lane at92524
theorem at92526 : batch kept 92526 3 = true := by decide +kernel
theorem tested92526 : Done 92526 92529 := lane at92526
theorem at92529 : job kept 92529 = true := by decide +kernel
theorem tested92529 : Done 92529 92530 := one at92529
theorem at92530 : batch kept 92530 3 = true := by decide +kernel
theorem tested92530 : Done 92530 92533 := lane at92530
theorem at92533 : batch kept 92533 3 = true := by decide +kernel
theorem tested92533 : Done 92533 92536 := lane at92533
theorem at92536 : batch kept 92536 2 = true := by decide +kernel
theorem tested92536 : Done 92536 92538 := lane at92536
theorem at92538 : batch kept 92538 3 = true := by decide +kernel
theorem tested92538 : Done 92538 92541 := lane at92538
theorem at92541 : batch kept 92541 3 = true := by decide +kernel
theorem tested92541 : Done 92541 92544 := lane at92541
theorem at92544 : job kept 92544 = true := by decide +kernel
theorem tested92544 : Done 92544 92545 := one at92544
theorem at92545 : job kept 92545 = true := by decide +kernel
theorem tested92545 : Done 92545 92546 := one at92545
theorem at92546 : batch kept 92546 2 = true := by decide +kernel
theorem tested92546 : Done 92546 92548 := lane at92546
theorem at92548 : batch kept 92548 2 = true := by decide +kernel
theorem tested92548 : Done 92548 92550 := lane at92548
theorem at92550 : batch kept 92550 3 = true := by decide +kernel
theorem tested92550 : Done 92550 92553 := lane at92550
theorem at92553 : job kept 92553 = true := by decide +kernel
theorem tested92553 : Done 92553 92554 := one at92553
theorem at92554 : batch kept 92554 2 = true := by decide +kernel
theorem tested92554 : Done 92554 92556 := lane at92554
theorem at92556 : batch kept 92556 3 = true := by decide +kernel
theorem tested92556 : Done 92556 92559 := lane at92556
theorem at92559 : job kept 92559 = true := by decide +kernel
theorem tested92559 : Done 92559 92560 := one at92559
theorem at92560 : job kept 92560 = true := by decide +kernel
theorem tested92560 : Done 92560 92561 := one at92560
theorem at92561 : batch kept 92561 4 = true := by decide +kernel
theorem tested92561 : Done 92561 92565 := lane at92561
theorem at92565 : batch kept 92565 4 = true := by decide +kernel
theorem tested92565 : Done 92565 92569 := lane at92565
theorem at92569p0 : part 92569 0 = true := by decide +kernel
theorem at92569p1 : part 92569 1 = true := by decide +kernel
theorem at92569p2 : part 92569 2 = true := by decide +kernel
theorem at92569p3 : part 92569 3 = true := by decide +kernel
theorem tested92569 : Done 92569 92570 := one (join at92569p0 at92569p1 at92569p2 at92569p3)
theorem at92570 : batch kept 92570 4 = true := by decide +kernel
theorem tested92570 : Done 92570 92574 := lane at92570
theorem at92574 : batch kept 92574 3 = true := by decide +kernel
theorem tested92574 : Done 92574 92577 := lane at92574
theorem at92577 : batch kept 92577 3 = true := by decide +kernel
theorem tested92577 : Done 92577 92580 := lane at92577
theorem at92580 : job kept 92580 = true := by decide +kernel
theorem tested92580 : Done 92580 92581 := one at92580
theorem at92581 : batch kept 92581 3 = true := by decide +kernel
theorem tested92581 : Done 92581 92584 := lane at92581
theorem at92584 : job kept 92584 = true := by decide +kernel
theorem tested92584 : Done 92584 92585 := one at92584
theorem at92585 : batch kept 92585 5 = true := by decide +kernel
theorem tested92585 : Done 92585 92590 := lane at92585
theorem at92590 : batch kept 92590 2 = true := by decide +kernel
theorem tested92590 : Done 92590 92592 := lane at92590
theorem at92592 : batch kept 92592 3 = true := by decide +kernel
theorem tested92592 : Done 92592 92595 := lane at92592
theorem at92595 : job kept 92595 = true := by decide +kernel
theorem tested92595 : Done 92595 92596 := one at92595
theorem at92596 : job kept 92596 = true := by decide +kernel
theorem tested92596 : Done 92596 92597 := one at92596
theorem at92597 : batch kept 92597 4 = true := by decide +kernel
theorem tested92597 : Done 92597 92601 := lane at92597
theorem at92601 : job kept 92601 = true := by decide +kernel
theorem tested92601 : Done 92601 92602 := one at92601
theorem at92602 : batch kept 92602 2 = true := by decide +kernel
theorem tested92602 : Done 92602 92604 := lane at92602
theorem at92604 : job kept 92604 = true := by decide +kernel
theorem tested92604 : Done 92604 92605 := one at92604
theorem at92605 : batch kept 92605 3 = true := by decide +kernel
theorem tested92605 : Done 92605 92608 := lane at92605
theorem at92608 : batch kept 92608 2 = true := by decide +kernel
theorem tested92608 : Done 92608 92610 := lane at92608
theorem at92610 : batch kept 92610 4 = true := by decide +kernel
theorem tested92610 : Done 92610 92614 := lane at92610
theorem at92614 : batch kept 92614 2 = true := by decide +kernel
theorem tested92614 : Done 92614 92616 := lane at92614
theorem at92616 : job kept 92616 = true := by decide +kernel
theorem tested92616 : Done 92616 92617 := one at92616
theorem at92617 : batch kept 92617 3 = true := by decide +kernel
theorem tested92617 : Done 92617 92620 := lane at92617
theorem at92620 : batch kept 92620 3 = true := by decide +kernel
theorem tested92620 : Done 92620 92623 := lane at92620
theorem at92623 : batch kept 92623 2 = true := by decide +kernel
theorem tested92623 : Done 92623 92625 := lane at92623
theorem at92625 : job kept 92625 = true := by decide +kernel
theorem tested92625 : Done 92625 92626 := one at92625
theorem at92626 : job kept 92626 = true := by decide +kernel
theorem tested92626 : Done 92626 92627 := one at92626

theorem page92147 : Done 92147 92627 :=
  (pair (pair (pair (pair (pair (pair (pair tested92147 (pair tested92150 tested92154)) (pair tested92157 (pair tested92161 tested92162))) (pair (pair tested92164 (pair tested92165 tested92169)) (pair (pair tested92170 tested92172) (pair tested92176 tested92177)))) (pair (pair (pair tested92181 (pair tested92184 tested92185)) (pair tested92186 (pair tested92191 tested92193))) (pair (pair tested92194 (pair tested92196 tested92197)) (pair (pair tested92200 tested92202) (pair tested92206 tested92207))))) (pair (pair (pair (pair tested92209 (pair tested92210 tested92212)) (pair tested92214 (pair tested92217 tested92220))) (pair (pair tested92221 (pair tested92224 tested92225)) (pair (pair tested92228 tested92232) (pair tested92233 tested92234)))) (pair (pair (pair tested92236 (pair tested92238 tested92241)) (pair (pair tested92242 tested92245) (pair tested92248 tested92250))) (pair (pair tested92254 (pair tested92255 tested92257)) (pair (pair tested92260 tested92262) (pair tested92265 tested92266)))))) (pair (pair (pair (pair (pair tested92267 (pair tested92271 tested92274)) (pair tested92276 (pair tested92280 tested92281))) (pair (pair tested92282 (pair tested92284 tested92286)) (pair (pair tested92289 tested92290) (pair tested92292 tested92296)))) (pair (pair (pair tested92297 (pair tested92301 tested92304)) (pair tested92305 (pair tested92306 tested92308))) (pair (pair tested92310 (pair tested92311 tested92314)) (pair (pair tested92316 tested92320) (pair tested92322 tested92326))))) (pair (pair (pair (pair tested92329 (pair tested92330 tested92332)) (pair tested92334 (pair tested92337 tested92339))) (pair (pair tested92344 (pair tested92345 tested92347)) (pair (pair tested92350 tested92352) (pair tested92353 tested92354)))) (pair (pair (pair tested92356 (pair tested92357 tested92361)) (pair (pair tested92364 tested92365) (pair tested92369 tested92372))) (pair (pair tested92374 (pair tested92375 tested92377)) (pair (pair tested92380 tested92381) (pair tested92385 tested92386))))))) (pair (pair (pair (pair (pair (pair tested92388 (pair tested92391 tested92393)) (pair tested92396 (pair tested92400 tested92401))) (pair (pair tested92402 (pair tested92404 tested92405)) (pair (pair tested92409 tested92410) (pair tested92414 tested92416)))) (pair (pair (pair tested92417 (pair tested92422 tested92425)) (pair tested92426 (pair tested92430 tested92433))) (pair (pair tested92434 (pair tested92435 tested92436)) (pair (pair tested92437 tested92440) (pair tested92441 tested92444))))) (pair (pair (pair (pair tested92447 (pair tested92449 tested92450)) (pair tested92454 (pair tested92457 tested92458))) (pair (pair tested92461 (pair tested92464 tested92465)) (pair (pair tested92469 tested92472) (pair tested92473 tested92476)))) (pair (pair (pair tested92477 (pair tested92481 tested92482)) (pair (pair tested92485 tested92488) (pair tested92490 tested92493))) (pair (pair tested92496 (pair tested92497 tested92498)) (pair (pair tested92500 tested92501) (pair tested92505 tested92506)))))) (pair (pair (pair (pair (pair tested92507 (pair tested92512 tested92514)) (pair tested92518 (pair tested92520 tested92521))) (pair (pair tested92522 (pair tested92524 tested92526)) (pair (pair tested92529 tested92530) (pair tested92533 tested92536)))) (pair (pair (pair tested92538 (pair tested92541 tested92544)) (pair tested92545 (pair tested92546 tested92548))) (pair (pair tested92550 (pair tested92553 tested92554)) (pair (pair tested92556 tested92559) (pair tested92560 tested92561))))) (pair (pair (pair (pair tested92565 (pair tested92569 tested92570)) (pair tested92574 (pair tested92577 tested92580))) (pair (pair tested92581 (pair tested92584 tested92585)) (pair (pair tested92590 tested92592) (pair tested92595 tested92596)))) (pair (pair (pair tested92597 (pair tested92601 tested92602)) (pair (pair tested92604 tested92605) (pair tested92608 tested92610))) (pair (pair tested92614 (pair tested92616 tested92617)) (pair (pair tested92620 tested92623) (pair tested92625 tested92626))))))))

end A366724.Junco
#print axioms A366724.Junco.page92147
