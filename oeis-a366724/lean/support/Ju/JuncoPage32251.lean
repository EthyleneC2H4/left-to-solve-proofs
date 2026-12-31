import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at32251 : job kept 32251 = true := by decide +kernel
theorem tested32251 : Done 32251 32252 := one at32251
theorem at32252 : batch kept 32252 2 = true := by decide +kernel
theorem tested32252 : Done 32252 32254 := lane at32252
theorem at32254p0 : part 32254 0 = true := by decide +kernel
theorem at32254p1 : part 32254 1 = true := by decide +kernel
theorem at32254p2 : part 32254 2 = true := by decide +kernel
theorem at32254p3 : part 32254 3 = true := by decide +kernel
theorem tested32254 : Done 32254 32255 := one (join at32254p0 at32254p1 at32254p2 at32254p3)
theorem at32255 : job kept 32255 = true := by decide +kernel
theorem tested32255 : Done 32255 32256 := one at32255
theorem at32256 : job kept 32256 = true := by decide +kernel
theorem tested32256 : Done 32256 32257 := one at32256
theorem at32257p0 : part 32257 0 = true := by decide +kernel
theorem at32257p1 : part 32257 1 = true := by decide +kernel
theorem at32257p2 : part 32257 2 = true := by decide +kernel
theorem at32257p3 : part 32257 3 = true := by decide +kernel
theorem tested32257 : Done 32257 32258 := one (join at32257p0 at32257p1 at32257p2 at32257p3)
theorem at32258 : batch kept 32258 2 = true := by decide +kernel
theorem tested32258 : Done 32258 32260 := lane at32258
theorem at32260p0 : part 32260 0 = true := by decide +kernel
theorem at32260p1 : part 32260 1 = true := by decide +kernel
theorem at32260p2 : part 32260 2 = true := by decide +kernel
theorem at32260p3 : part 32260 3 = true := by decide +kernel
theorem tested32260 : Done 32260 32261 := one (join at32260p0 at32260p1 at32260p2 at32260p3)
theorem at32261 : job kept 32261 = true := by decide +kernel
theorem tested32261 : Done 32261 32262 := one at32261
theorem at32262 : job kept 32262 = true := by decide +kernel
theorem tested32262 : Done 32262 32263 := one at32262
theorem at32263 : job kept 32263 = true := by decide +kernel
theorem tested32263 : Done 32263 32264 := one at32263
theorem at32264 : job kept 32264 = true := by decide +kernel
theorem tested32264 : Done 32264 32265 := one at32264
theorem at32265p0 : part 32265 0 = true := by decide +kernel
theorem at32265p1 : part 32265 1 = true := by decide +kernel
theorem at32265p2 : part 32265 2 = true := by decide +kernel
theorem at32265p3 : part 32265 3 = true := by decide +kernel
theorem tested32265 : Done 32265 32266 := one (join at32265p0 at32265p1 at32265p2 at32265p3)
theorem at32266p0 : part 32266 0 = true := by decide +kernel
theorem at32266p1 : part 32266 1 = true := by decide +kernel
theorem at32266p2 : part 32266 2 = true := by decide +kernel
theorem at32266p3 : part 32266 3 = true := by decide +kernel
theorem tested32266 : Done 32266 32267 := one (join at32266p0 at32266p1 at32266p2 at32266p3)
theorem at32267 : batch kept 32267 2 = true := by decide +kernel
theorem tested32267 : Done 32267 32269 := lane at32267
theorem at32269 : job kept 32269 = true := by decide +kernel
theorem tested32269 : Done 32269 32270 := one at32269
theorem at32270 : job kept 32270 = true := by decide +kernel
theorem tested32270 : Done 32270 32271 := one at32270
theorem at32271 : job kept 32271 = true := by decide +kernel
theorem tested32271 : Done 32271 32272 := one at32271
theorem at32272p0 : part 32272 0 = true := by decide +kernel
theorem at32272p1 : part 32272 1 = true := by decide +kernel
theorem at32272p2 : part 32272 2 = true := by decide +kernel
theorem at32272p3 : part 32272 3 = true := by decide +kernel
theorem tested32272 : Done 32272 32273 := one (join at32272p0 at32272p1 at32272p2 at32272p3)
theorem at32273 : job kept 32273 = true := by decide +kernel
theorem tested32273 : Done 32273 32274 := one at32273
theorem at32274 : job kept 32274 = true := by decide +kernel
theorem tested32274 : Done 32274 32275 := one at32274
theorem at32275 : job kept 32275 = true := by decide +kernel
theorem tested32275 : Done 32275 32276 := one at32275
theorem at32276 : job kept 32276 = true := by decide +kernel
theorem tested32276 : Done 32276 32277 := one at32276
theorem at32277 : job kept 32277 = true := by decide +kernel
theorem tested32277 : Done 32277 32278 := one at32277
theorem at32278 : job kept 32278 = true := by decide +kernel
theorem tested32278 : Done 32278 32279 := one at32278
theorem at32279 : job kept 32279 = true := by decide +kernel
theorem tested32279 : Done 32279 32280 := one at32279
theorem at32280 : job kept 32280 = true := by decide +kernel
theorem tested32280 : Done 32280 32281 := one at32280
theorem at32281p0 : part 32281 0 = true := by decide +kernel
theorem at32281p1 : part 32281 1 = true := by decide +kernel
theorem at32281p2 : part 32281 2 = true := by decide +kernel
theorem at32281p3 : part 32281 3 = true := by decide +kernel
theorem tested32281 : Done 32281 32282 := one (join at32281p0 at32281p1 at32281p2 at32281p3)
theorem at32282 : batch kept 32282 2 = true := by decide +kernel
theorem tested32282 : Done 32282 32284 := lane at32282
theorem at32284p0 : part 32284 0 = true := by decide +kernel
theorem at32284p1 : part 32284 1 = true := by decide +kernel
theorem at32284p2 : part 32284 2 = true := by decide +kernel
theorem at32284p3 : part 32284 3 = true := by decide +kernel
theorem tested32284 : Done 32284 32285 := one (join at32284p0 at32284p1 at32284p2 at32284p3)
theorem at32285 : job kept 32285 = true := by decide +kernel
theorem tested32285 : Done 32285 32286 := one at32285
theorem at32286 : job kept 32286 = true := by decide +kernel
theorem tested32286 : Done 32286 32287 := one at32286
theorem at32287 : batch kept 32287 2 = true := by decide +kernel
theorem tested32287 : Done 32287 32289 := lane at32287
theorem at32289p0 : part 32289 0 = true := by decide +kernel
theorem at32289p1 : part 32289 1 = true := by decide +kernel
theorem at32289p2 : part 32289 2 = true := by decide +kernel
theorem at32289p3 : part 32289 3 = true := by decide +kernel
theorem tested32289 : Done 32289 32290 := one (join at32289p0 at32289p1 at32289p2 at32289p3)
theorem at32290p0 : part 32290 0 = true := by decide +kernel
theorem at32290p1 : part 32290 1 = true := by decide +kernel
theorem at32290p2 : part 32290 2 = true := by decide +kernel
theorem at32290p3 : part 32290 3 = true := by decide +kernel
theorem tested32290 : Done 32290 32291 := one (join at32290p0 at32290p1 at32290p2 at32290p3)
theorem at32291 : job kept 32291 = true := by decide +kernel
theorem tested32291 : Done 32291 32292 := one at32291
theorem at32292 : job kept 32292 = true := by decide +kernel
theorem tested32292 : Done 32292 32293 := one at32292
theorem at32293 : job kept 32293 = true := by decide +kernel
theorem tested32293 : Done 32293 32294 := one at32293
theorem at32294 : batch kept 32294 2 = true := by decide +kernel
theorem tested32294 : Done 32294 32296 := lane at32294
theorem at32296p0 : part 32296 0 = true := by decide +kernel
theorem at32296p1 : part 32296 1 = true := by decide +kernel
theorem at32296p2 : part 32296 2 = true := by decide +kernel
theorem at32296p3 : part 32296 3 = true := by decide +kernel
theorem tested32296 : Done 32296 32297 := one (join at32296p0 at32296p1 at32296p2 at32296p3)
theorem at32297 : job kept 32297 = true := by decide +kernel
theorem tested32297 : Done 32297 32298 := one at32297
theorem at32298 : job kept 32298 = true := by decide +kernel
theorem tested32298 : Done 32298 32299 := one at32298
theorem at32299 : job kept 32299 = true := by decide +kernel
theorem tested32299 : Done 32299 32300 := one at32299
theorem at32300 : job kept 32300 = true := by decide +kernel
theorem tested32300 : Done 32300 32301 := one at32300
theorem at32301 : job kept 32301 = true := by decide +kernel
theorem tested32301 : Done 32301 32302 := one at32301
theorem at32302 : job kept 32302 = true := by decide +kernel
theorem tested32302 : Done 32302 32303 := one at32302
theorem at32303 : job kept 32303 = true := by decide +kernel
theorem tested32303 : Done 32303 32304 := one at32303
theorem at32304p0 : part 32304 0 = true := by decide +kernel
theorem at32304p1 : part 32304 1 = true := by decide +kernel
theorem at32304p2 : part 32304 2 = true := by decide +kernel
theorem at32304p3 : part 32304 3 = true := by decide +kernel
theorem tested32304 : Done 32304 32305 := one (join at32304p0 at32304p1 at32304p2 at32304p3)
theorem at32305p0 : part 32305 0 = true := by decide +kernel
theorem at32305p1 : part 32305 1 = true := by decide +kernel
theorem at32305p2 : part 32305 2 = true := by decide +kernel
theorem at32305p3 : part 32305 3 = true := by decide +kernel
theorem tested32305 : Done 32305 32306 := one (join at32305p0 at32305p1 at32305p2 at32305p3)
theorem at32306 : job kept 32306 = true := by decide +kernel
theorem tested32306 : Done 32306 32307 := one at32306
theorem at32307 : job kept 32307 = true := by decide +kernel
theorem tested32307 : Done 32307 32308 := one at32307
theorem at32308 : job kept 32308 = true := by decide +kernel
theorem tested32308 : Done 32308 32309 := one at32308
theorem at32309 : job kept 32309 = true := by decide +kernel
theorem tested32309 : Done 32309 32310 := one at32309
theorem at32310 : job kept 32310 = true := by decide +kernel
theorem tested32310 : Done 32310 32311 := one at32310
theorem at32311 : job kept 32311 = true := by decide +kernel
theorem tested32311 : Done 32311 32312 := one at32311
theorem at32312 : job kept 32312 = true := by decide +kernel
theorem tested32312 : Done 32312 32313 := one at32312
theorem at32313 : job kept 32313 = true := by decide +kernel
theorem tested32313 : Done 32313 32314 := one at32313
theorem at32314p0 : part 32314 0 = true := by decide +kernel
theorem at32314p1 : part 32314 1 = true := by decide +kernel
theorem at32314p2 : part 32314 2 = true := by decide +kernel
theorem at32314p3 : part 32314 3 = true := by decide +kernel
theorem tested32314 : Done 32314 32315 := one (join at32314p0 at32314p1 at32314p2 at32314p3)
theorem at32315 : job kept 32315 = true := by decide +kernel
theorem tested32315 : Done 32315 32316 := one at32315
theorem at32316p0 : part 32316 0 = true := by decide +kernel
theorem at32316p1 : part 32316 1 = true := by decide +kernel
theorem at32316p2 : part 32316 2 = true := by decide +kernel
theorem at32316p3 : part 32316 3 = true := by decide +kernel
theorem tested32316 : Done 32316 32317 := one (join at32316p0 at32316p1 at32316p2 at32316p3)
theorem at32317 : batch kept 32317 2 = true := by decide +kernel
theorem tested32317 : Done 32317 32319 := lane at32317
theorem at32319 : job kept 32319 = true := by decide +kernel
theorem tested32319 : Done 32319 32320 := one at32319
theorem at32320p0 : part 32320 0 = true := by decide +kernel
theorem at32320p1 : part 32320 1 = true := by decide +kernel
theorem at32320p2 : part 32320 2 = true := by decide +kernel
theorem at32320p3 : part 32320 3 = true := by decide +kernel
theorem tested32320 : Done 32320 32321 := one (join at32320p0 at32320p1 at32320p2 at32320p3)
theorem at32321 : job kept 32321 = true := by decide +kernel
theorem tested32321 : Done 32321 32322 := one at32321
theorem at32322 : job kept 32322 = true := by decide +kernel
theorem tested32322 : Done 32322 32323 := one at32322
theorem at32323 : job kept 32323 = true := by decide +kernel
theorem tested32323 : Done 32323 32324 := one at32323
theorem at32324 : job kept 32324 = true := by decide +kernel
theorem tested32324 : Done 32324 32325 := one at32324
theorem at32325 : job kept 32325 = true := by decide +kernel
theorem tested32325 : Done 32325 32326 := one at32325
theorem at32326p0 : part 32326 0 = true := by decide +kernel
theorem at32326p1 : part 32326 1 = true := by decide +kernel
theorem at32326p2 : part 32326 2 = true := by decide +kernel
theorem at32326p3 : part 32326 3 = true := by decide +kernel
theorem tested32326 : Done 32326 32327 := one (join at32326p0 at32326p1 at32326p2 at32326p3)
theorem at32327 : job kept 32327 = true := by decide +kernel
theorem tested32327 : Done 32327 32328 := one at32327
theorem at32328 : job kept 32328 = true := by decide +kernel
theorem tested32328 : Done 32328 32329 := one at32328
theorem at32329p0 : part 32329 0 = true := by decide +kernel
theorem at32329p1 : part 32329 1 = true := by decide +kernel
theorem at32329p2 : part 32329 2 = true := by decide +kernel
theorem at32329p3 : part 32329 3 = true := by decide +kernel
theorem tested32329 : Done 32329 32330 := one (join at32329p0 at32329p1 at32329p2 at32329p3)
theorem at32330 : batch kept 32330 2 = true := by decide +kernel
theorem tested32330 : Done 32330 32332 := lane at32330
theorem at32332p0 : part 32332 0 = true := by decide +kernel
theorem at32332p1 : part 32332 1 = true := by decide +kernel
theorem at32332p2 : part 32332 2 = true := by decide +kernel
theorem at32332p3 : part 32332 3 = true := by decide +kernel
theorem tested32332 : Done 32332 32333 := one (join at32332p0 at32332p1 at32332p2 at32332p3)
theorem at32333 : job kept 32333 = true := by decide +kernel
theorem tested32333 : Done 32333 32334 := one at32333
theorem at32334p0 : part 32334 0 = true := by decide +kernel
theorem at32334p1 : part 32334 1 = true := by decide +kernel
theorem at32334p2 : part 32334 2 = true := by decide +kernel
theorem at32334p3 : part 32334 3 = true := by decide +kernel
theorem tested32334 : Done 32334 32335 := one (join at32334p0 at32334p1 at32334p2 at32334p3)
theorem at32335 : job kept 32335 = true := by decide +kernel
theorem tested32335 : Done 32335 32336 := one at32335
theorem at32336 : job kept 32336 = true := by decide +kernel
theorem tested32336 : Done 32336 32337 := one at32336
theorem at32337 : job kept 32337 = true := by decide +kernel
theorem tested32337 : Done 32337 32338 := one at32337
theorem at32338 : job kept 32338 = true := by decide +kernel
theorem tested32338 : Done 32338 32339 := one at32338
theorem at32339 : job kept 32339 = true := by decide +kernel
theorem tested32339 : Done 32339 32340 := one at32339
theorem at32340 : job kept 32340 = true := by decide +kernel
theorem tested32340 : Done 32340 32341 := one at32340
theorem at32341 : job kept 32341 = true := by decide +kernel
theorem tested32341 : Done 32341 32342 := one at32341
theorem at32342 : batch kept 32342 2 = true := by decide +kernel
theorem tested32342 : Done 32342 32344 := lane at32342
theorem at32344p0 : part 32344 0 = true := by decide +kernel
theorem at32344p1 : part 32344 1 = true := by decide +kernel
theorem at32344p2 : part 32344 2 = true := by decide +kernel
theorem at32344p3 : part 32344 3 = true := by decide +kernel
theorem tested32344 : Done 32344 32345 := one (join at32344p0 at32344p1 at32344p2 at32344p3)
theorem at32345 : job kept 32345 = true := by decide +kernel
theorem tested32345 : Done 32345 32346 := one at32345
theorem at32346 : job kept 32346 = true := by decide +kernel
theorem tested32346 : Done 32346 32347 := one at32346
theorem at32347 : job kept 32347 = true := by decide +kernel
theorem tested32347 : Done 32347 32348 := one at32347
theorem at32348 : job kept 32348 = true := by decide +kernel
theorem tested32348 : Done 32348 32349 := one at32348
theorem at32349 : job kept 32349 = true := by decide +kernel
theorem tested32349 : Done 32349 32350 := one at32349
theorem at32350 : job kept 32350 = true := by decide +kernel
theorem tested32350 : Done 32350 32351 := one at32350
theorem at32351 : job kept 32351 = true := by decide +kernel
theorem tested32351 : Done 32351 32352 := one at32351
theorem at32352 : job kept 32352 = true := by decide +kernel
theorem tested32352 : Done 32352 32353 := one at32352
theorem at32353p0 : part 32353 0 = true := by decide +kernel
theorem at32353p1 : part 32353 1 = true := by decide +kernel
theorem at32353p2 : part 32353 2 = true := by decide +kernel
theorem at32353p3 : part 32353 3 = true := by decide +kernel
theorem tested32353 : Done 32353 32354 := one (join at32353p0 at32353p1 at32353p2 at32353p3)
theorem at32354 : job kept 32354 = true := by decide +kernel
theorem tested32354 : Done 32354 32355 := one at32354
theorem at32355 : job kept 32355 = true := by decide +kernel
theorem tested32355 : Done 32355 32356 := one at32355
theorem at32356p0 : part 32356 0 = true := by decide +kernel
theorem at32356p1 : part 32356 1 = true := by decide +kernel
theorem at32356p2 : part 32356 2 = true := by decide +kernel
theorem at32356p3 : part 32356 3 = true := by decide +kernel
theorem tested32356 : Done 32356 32357 := one (join at32356p0 at32356p1 at32356p2 at32356p3)
theorem at32357 : batch kept 32357 2 = true := by decide +kernel
theorem tested32357 : Done 32357 32359 := lane at32357
theorem at32359 : job kept 32359 = true := by decide +kernel
theorem tested32359 : Done 32359 32360 := one at32359
theorem at32360 : job kept 32360 = true := by decide +kernel
theorem tested32360 : Done 32360 32361 := one at32360
theorem at32361p0 : part 32361 0 = true := by decide +kernel
theorem at32361p1 : part 32361 1 = true := by decide +kernel
theorem at32361p2 : part 32361 2 = true := by decide +kernel
theorem at32361p3 : part 32361 3 = true := by decide +kernel
theorem tested32361 : Done 32361 32362 := one (join at32361p0 at32361p1 at32361p2 at32361p3)
theorem at32362 : job kept 32362 = true := by decide +kernel
theorem tested32362 : Done 32362 32363 := one at32362
theorem at32363 : job kept 32363 = true := by decide +kernel
theorem tested32363 : Done 32363 32364 := one at32363
theorem at32364 : job kept 32364 = true := by decide +kernel
theorem tested32364 : Done 32364 32365 := one at32364
theorem at32365 : job kept 32365 = true := by decide +kernel
theorem tested32365 : Done 32365 32366 := one at32365
theorem at32366 : batch kept 32366 2 = true := by decide +kernel
theorem tested32366 : Done 32366 32368 := lane at32366
theorem at32368 : job kept 32368 = true := by decide +kernel
theorem tested32368 : Done 32368 32369 := one at32368
theorem at32369 : job kept 32369 = true := by decide +kernel
theorem tested32369 : Done 32369 32370 := one at32369
theorem at32370 : job kept 32370 = true := by decide +kernel
theorem tested32370 : Done 32370 32371 := one at32370
theorem at32371 : job kept 32371 = true := by decide +kernel
theorem tested32371 : Done 32371 32372 := one at32371
theorem at32372 : batch kept 32372 2 = true := by decide +kernel
theorem tested32372 : Done 32372 32374 := lane at32372
theorem at32374p0 : part 32374 0 = true := by decide +kernel
theorem at32374p1 : part 32374 1 = true := by decide +kernel
theorem at32374p2 : part 32374 2 = true := by decide +kernel
theorem at32374p3 : part 32374 3 = true := by decide +kernel
theorem tested32374 : Done 32374 32375 := one (join at32374p0 at32374p1 at32374p2 at32374p3)
theorem at32375 : job kept 32375 = true := by decide +kernel
theorem tested32375 : Done 32375 32376 := one at32375
theorem at32376p0 : part 32376 0 = true := by decide +kernel
theorem at32376p1 : part 32376 1 = true := by decide +kernel
theorem at32376p2 : part 32376 2 = true := by decide +kernel
theorem at32376p3 : part 32376 3 = true := by decide +kernel
theorem tested32376 : Done 32376 32377 := one (join at32376p0 at32376p1 at32376p2 at32376p3)
theorem at32377p0 : part 32377 0 = true := by decide +kernel
theorem at32377p1 : part 32377 1 = true := by decide +kernel
theorem at32377p2 : part 32377 2 = true := by decide +kernel
theorem at32377p3 : part 32377 3 = true := by decide +kernel
theorem tested32377 : Done 32377 32378 := one (join at32377p0 at32377p1 at32377p2 at32377p3)
theorem at32378 : batch kept 32378 2 = true := by decide +kernel
theorem tested32378 : Done 32378 32380 := lane at32378
theorem at32380p0 : part 32380 0 = true := by decide +kernel
theorem at32380p1 : part 32380 1 = true := by decide +kernel
theorem at32380p2 : part 32380 2 = true := by decide +kernel
theorem at32380p3 : part 32380 3 = true := by decide +kernel
theorem tested32380 : Done 32380 32381 := one (join at32380p0 at32380p1 at32380p2 at32380p3)
theorem at32381 : batch kept 32381 2 = true := by decide +kernel
theorem tested32381 : Done 32381 32383 := lane at32381
theorem at32383 : job kept 32383 = true := by decide +kernel
theorem tested32383 : Done 32383 32384 := one at32383
theorem at32384 : job kept 32384 = true := by decide +kernel
theorem tested32384 : Done 32384 32385 := one at32384
theorem at32385 : job kept 32385 = true := by decide +kernel
theorem tested32385 : Done 32385 32386 := one at32385
theorem at32386p0 : part 32386 0 = true := by decide +kernel
theorem at32386p1 : part 32386 1 = true := by decide +kernel
theorem at32386p2 : part 32386 2 = true := by decide +kernel
theorem at32386p3 : part 32386 3 = true := by decide +kernel
theorem tested32386 : Done 32386 32387 := one (join at32386p0 at32386p1 at32386p2 at32386p3)
theorem at32387 : job kept 32387 = true := by decide +kernel
theorem tested32387 : Done 32387 32388 := one at32387
theorem at32388p0 : part 32388 0 = true := by decide +kernel
theorem at32388p1 : part 32388 1 = true := by decide +kernel
theorem at32388p2 : part 32388 2 = true := by decide +kernel
theorem at32388p3 : part 32388 3 = true := by decide +kernel
theorem tested32388 : Done 32388 32389 := one (join at32388p0 at32388p1 at32388p2 at32388p3)
theorem at32389 : job kept 32389 = true := by decide +kernel
theorem tested32389 : Done 32389 32390 := one at32389
theorem at32390 : job kept 32390 = true := by decide +kernel
theorem tested32390 : Done 32390 32391 := one at32390
theorem at32391 : job kept 32391 = true := by decide +kernel
theorem tested32391 : Done 32391 32392 := one at32391
theorem at32392 : job kept 32392 = true := by decide +kernel
theorem tested32392 : Done 32392 32393 := one at32392
theorem at32393 : job kept 32393 = true := by decide +kernel
theorem tested32393 : Done 32393 32394 := one at32393
theorem at32394 : job kept 32394 = true := by decide +kernel
theorem tested32394 : Done 32394 32395 := one at32394
theorem at32395 : job kept 32395 = true := by decide +kernel
theorem tested32395 : Done 32395 32396 := one at32395
theorem at32396 : job kept 32396 = true := by decide +kernel
theorem tested32396 : Done 32396 32397 := one at32396
theorem at32397 : job kept 32397 = true := by decide +kernel
theorem tested32397 : Done 32397 32398 := one at32397
theorem at32398 : job kept 32398 = true := by decide +kernel
theorem tested32398 : Done 32398 32399 := one at32398
theorem at32399 : job kept 32399 = true := by decide +kernel
theorem tested32399 : Done 32399 32400 := one at32399
theorem at32400 : job kept 32400 = true := by decide +kernel
theorem tested32400 : Done 32400 32401 := one at32400
theorem at32401p0 : part 32401 0 = true := by decide +kernel
theorem at32401p1 : part 32401 1 = true := by decide +kernel
theorem at32401p2 : part 32401 2 = true := by decide +kernel
theorem at32401p3 : part 32401 3 = true := by decide +kernel
theorem tested32401 : Done 32401 32402 := one (join at32401p0 at32401p1 at32401p2 at32401p3)
theorem at32402 : batch kept 32402 2 = true := by decide +kernel
theorem tested32402 : Done 32402 32404 := lane at32402
theorem at32404p0 : part 32404 0 = true := by decide +kernel
theorem at32404p1 : part 32404 1 = true := by decide +kernel
theorem at32404p2 : part 32404 2 = true := by decide +kernel
theorem at32404p3 : part 32404 3 = true := by decide +kernel
theorem tested32404 : Done 32404 32405 := one (join at32404p0 at32404p1 at32404p2 at32404p3)
theorem at32405 : job kept 32405 = true := by decide +kernel
theorem tested32405 : Done 32405 32406 := one at32405
theorem at32406 : job kept 32406 = true := by decide +kernel
theorem tested32406 : Done 32406 32407 := one at32406
theorem at32407 : batch kept 32407 2 = true := by decide +kernel
theorem tested32407 : Done 32407 32409 := lane at32407
theorem at32409p0 : part 32409 0 = true := by decide +kernel
theorem at32409p1 : part 32409 1 = true := by decide +kernel
theorem at32409p2 : part 32409 2 = true := by decide +kernel
theorem at32409p3 : part 32409 3 = true := by decide +kernel
theorem tested32409 : Done 32409 32410 := one (join at32409p0 at32409p1 at32409p2 at32409p3)
theorem at32410 : job kept 32410 = true := by decide +kernel
theorem tested32410 : Done 32410 32411 := one at32410
theorem at32411 : job kept 32411 = true := by decide +kernel
theorem tested32411 : Done 32411 32412 := one at32411
theorem at32412 : job kept 32412 = true := by decide +kernel
theorem tested32412 : Done 32412 32413 := one at32412
theorem at32413 : batch kept 32413 2 = true := by decide +kernel
theorem tested32413 : Done 32413 32415 := lane at32413
theorem at32415 : job kept 32415 = true := by decide +kernel
theorem tested32415 : Done 32415 32416 := one at32415
theorem at32416p0 : part 32416 0 = true := by decide +kernel
theorem at32416p1 : part 32416 1 = true := by decide +kernel
theorem at32416p2 : part 32416 2 = true := by decide +kernel
theorem at32416p3 : part 32416 3 = true := by decide +kernel
theorem tested32416 : Done 32416 32417 := one (join at32416p0 at32416p1 at32416p2 at32416p3)
theorem at32417 : job kept 32417 = true := by decide +kernel
theorem tested32417 : Done 32417 32418 := one at32417
theorem at32418 : job kept 32418 = true := by decide +kernel
theorem tested32418 : Done 32418 32419 := one at32418
theorem at32419 : job kept 32419 = true := by decide +kernel
theorem tested32419 : Done 32419 32420 := one at32419
theorem at32420 : job kept 32420 = true := by decide +kernel
theorem tested32420 : Done 32420 32421 := one at32420
theorem at32421 : job kept 32421 = true := by decide +kernel
theorem tested32421 : Done 32421 32422 := one at32421
theorem at32422 : job kept 32422 = true := by decide +kernel
theorem tested32422 : Done 32422 32423 := one at32422
theorem at32423 : job kept 32423 = true := by decide +kernel
theorem tested32423 : Done 32423 32424 := one at32423
theorem at32424p0 : part 32424 0 = true := by decide +kernel
theorem at32424p1 : part 32424 1 = true := by decide +kernel
theorem at32424p2 : part 32424 2 = true := by decide +kernel
theorem at32424p3 : part 32424 3 = true := by decide +kernel
theorem tested32424 : Done 32424 32425 := one (join at32424p0 at32424p1 at32424p2 at32424p3)
theorem at32425p0 : part 32425 0 = true := by decide +kernel
theorem at32425p1 : part 32425 1 = true := by decide +kernel
theorem at32425p2 : part 32425 2 = true := by decide +kernel
theorem at32425p3 : part 32425 3 = true := by decide +kernel
theorem tested32425 : Done 32425 32426 := one (join at32425p0 at32425p1 at32425p2 at32425p3)
theorem at32426 : batch kept 32426 2 = true := by decide +kernel
theorem tested32426 : Done 32426 32428 := lane at32426
theorem at32428 : job kept 32428 = true := by decide +kernel
theorem tested32428 : Done 32428 32429 := one at32428
theorem at32429 : job kept 32429 = true := by decide +kernel
theorem tested32429 : Done 32429 32430 := one at32429
theorem at32430 : job kept 32430 = true := by decide +kernel
theorem tested32430 : Done 32430 32431 := one at32430
theorem at32431 : job kept 32431 = true := by decide +kernel
theorem tested32431 : Done 32431 32432 := one at32431
theorem at32432 : job kept 32432 = true := by decide +kernel
theorem tested32432 : Done 32432 32433 := one at32432
theorem at32433p0 : part 32433 0 = true := by decide +kernel
theorem at32433p1 : part 32433 1 = true := by decide +kernel
theorem at32433p2 : part 32433 2 = true := by decide +kernel
theorem at32433p3 : part 32433 3 = true := by decide +kernel
theorem tested32433 : Done 32433 32434 := one (join at32433p0 at32433p1 at32433p2 at32433p3)

theorem page32251 : Done 32251 32434 :=
  (pair (pair (pair (pair (pair (pair (pair tested32251 tested32252) (pair tested32254 (pair tested32255 tested32256))) (pair (pair tested32257 tested32258) (pair tested32260 (pair tested32261 tested32262)))) (pair (pair (pair tested32263 tested32264) (pair tested32265 (pair tested32266 tested32267))) (pair (pair tested32269 tested32270) (pair tested32271 (pair tested32272 tested32273))))) (pair (pair (pair (pair tested32274 tested32275) (pair tested32276 (pair tested32277 tested32278))) (pair (pair tested32279 tested32280) (pair tested32281 (pair tested32282 tested32284)))) (pair (pair (pair tested32285 tested32286) (pair tested32287 (pair tested32289 tested32290))) (pair (pair tested32291 (pair tested32292 tested32293)) (pair tested32294 (pair tested32296 tested32297)))))) (pair (pair (pair (pair (pair tested32298 tested32299) (pair tested32300 (pair tested32301 tested32302))) (pair (pair tested32303 tested32304) (pair tested32305 (pair tested32306 tested32307)))) (pair (pair (pair tested32308 tested32309) (pair tested32310 (pair tested32311 tested32312))) (pair (pair tested32313 tested32314) (pair tested32315 (pair tested32316 tested32317))))) (pair (pair (pair (pair tested32319 tested32320) (pair tested32321 (pair tested32322 tested32323))) (pair (pair tested32324 tested32325) (pair tested32326 (pair tested32327 tested32328)))) (pair (pair (pair tested32329 tested32330) (pair tested32332 (pair tested32333 tested32334))) (pair (pair tested32335 (pair tested32336 tested32337)) (pair tested32338 (pair tested32339 tested32340))))))) (pair (pair (pair (pair (pair (pair tested32341 tested32342) (pair tested32344 (pair tested32345 tested32346))) (pair (pair tested32347 tested32348) (pair tested32349 (pair tested32350 tested32351)))) (pair (pair (pair tested32352 tested32353) (pair tested32354 (pair tested32355 tested32356))) (pair (pair tested32357 tested32359) (pair tested32360 (pair tested32361 tested32362))))) (pair (pair (pair (pair tested32363 tested32364) (pair tested32365 (pair tested32366 tested32368))) (pair (pair tested32369 tested32370) (pair tested32371 (pair tested32372 tested32374)))) (pair (pair (pair tested32375 tested32376) (pair tested32377 (pair tested32378 tested32380))) (pair (pair tested32381 (pair tested32383 tested32384)) (pair tested32385 (pair tested32386 tested32387)))))) (pair (pair (pair (pair (pair tested32388 tested32389) (pair tested32390 (pair tested32391 tested32392))) (pair (pair tested32393 tested32394) (pair tested32395 (pair tested32396 tested32397)))) (pair (pair (pair tested32398 tested32399) (pair tested32400 (pair tested32401 tested32402))) (pair (pair tested32404 (pair tested32405 tested32406)) (pair tested32407 (pair tested32409 tested32410))))) (pair (pair (pair (pair tested32411 tested32412) (pair tested32413 (pair tested32415 tested32416))) (pair (pair tested32417 tested32418) (pair tested32419 (pair tested32420 tested32421)))) (pair (pair (pair tested32422 tested32423) (pair tested32424 (pair tested32425 tested32426))) (pair (pair tested32428 (pair tested32429 tested32430)) (pair tested32431 (pair tested32432 tested32433))))))))

end A366724.Junco
#print axioms A366724.Junco.page32251
