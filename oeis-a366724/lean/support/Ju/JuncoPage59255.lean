import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at59255 : job kept 59255 = true := by decide +kernel
theorem tested59255 : Done 59255 59256 := one at59255
theorem at59256 : job kept 59256 = true := by decide +kernel
theorem tested59256 : Done 59256 59257 := one at59256
theorem at59257p0 : part 59257 0 = true := by decide +kernel
theorem at59257p1 : part 59257 1 = true := by decide +kernel
theorem at59257p2 : part 59257 2 = true := by decide +kernel
theorem at59257p3 : part 59257 3 = true := by decide +kernel
theorem tested59257 : Done 59257 59258 := one (join at59257p0 at59257p1 at59257p2 at59257p3)
theorem at59258 : batch kept 59258 2 = true := by decide +kernel
theorem tested59258 : Done 59258 59260 := lane at59258
theorem at59260 : job kept 59260 = true := by decide +kernel
theorem tested59260 : Done 59260 59261 := one at59260
theorem at59261 : batch kept 59261 2 = true := by decide +kernel
theorem tested59261 : Done 59261 59263 := lane at59261
theorem at59263 : job kept 59263 = true := by decide +kernel
theorem tested59263 : Done 59263 59264 := one at59263
theorem at59264 : job kept 59264 = true := by decide +kernel
theorem tested59264 : Done 59264 59265 := one at59264
theorem at59265 : job kept 59265 = true := by decide +kernel
theorem tested59265 : Done 59265 59266 := one at59265
theorem at59266 : job kept 59266 = true := by decide +kernel
theorem tested59266 : Done 59266 59267 := one at59266
theorem at59267 : job kept 59267 = true := by decide +kernel
theorem tested59267 : Done 59267 59268 := one at59267
theorem at59268 : job kept 59268 = true := by decide +kernel
theorem tested59268 : Done 59268 59269 := one at59268
theorem at59269 : job kept 59269 = true := by decide +kernel
theorem tested59269 : Done 59269 59270 := one at59269
theorem at59270 : job kept 59270 = true := by decide +kernel
theorem tested59270 : Done 59270 59271 := one at59270
theorem at59271 : job kept 59271 = true := by decide +kernel
theorem tested59271 : Done 59271 59272 := one at59271
theorem at59272 : job kept 59272 = true := by decide +kernel
theorem tested59272 : Done 59272 59273 := one at59272
theorem at59273 : job kept 59273 = true := by decide +kernel
theorem tested59273 : Done 59273 59274 := one at59273
theorem at59274 : job kept 59274 = true := by decide +kernel
theorem tested59274 : Done 59274 59275 := one at59274
theorem at59275 : job kept 59275 = true := by decide +kernel
theorem tested59275 : Done 59275 59276 := one at59275
theorem at59276 : batch kept 59276 2 = true := by decide +kernel
theorem tested59276 : Done 59276 59278 := lane at59276
theorem at59278 : job kept 59278 = true := by decide +kernel
theorem tested59278 : Done 59278 59279 := one at59278
theorem at59279 : job kept 59279 = true := by decide +kernel
theorem tested59279 : Done 59279 59280 := one at59279
theorem at59280 : job kept 59280 = true := by decide +kernel
theorem tested59280 : Done 59280 59281 := one at59280
theorem at59281p0 : part 59281 0 = true := by decide +kernel
theorem at59281p1 : part 59281 1 = true := by decide +kernel
theorem at59281p2 : part 59281 2 = true := by decide +kernel
theorem at59281p3 : part 59281 3 = true := by decide +kernel
theorem tested59281 : Done 59281 59282 := one (join at59281p0 at59281p1 at59281p2 at59281p3)
theorem at59282 : batch kept 59282 2 = true := by decide +kernel
theorem tested59282 : Done 59282 59284 := lane at59282
theorem at59284p0 : part 59284 0 = true := by decide +kernel
theorem at59284p1 : part 59284 1 = true := by decide +kernel
theorem at59284p2 : part 59284 2 = true := by decide +kernel
theorem at59284p3 : part 59284 3 = true := by decide +kernel
theorem tested59284 : Done 59284 59285 := one (join at59284p0 at59284p1 at59284p2 at59284p3)
theorem at59285 : batch kept 59285 2 = true := by decide +kernel
theorem tested59285 : Done 59285 59287 := lane at59285
theorem at59287 : batch kept 59287 2 = true := by decide +kernel
theorem tested59287 : Done 59287 59289 := lane at59287
theorem at59289p0 : part 59289 0 = true := by decide +kernel
theorem at59289p1 : part 59289 1 = true := by decide +kernel
theorem at59289p2 : part 59289 2 = true := by decide +kernel
theorem at59289p3 : part 59289 3 = true := by decide +kernel
theorem tested59289 : Done 59289 59290 := one (join at59289p0 at59289p1 at59289p2 at59289p3)
theorem at59290 : job kept 59290 = true := by decide +kernel
theorem tested59290 : Done 59290 59291 := one at59290
theorem at59291 : job kept 59291 = true := by decide +kernel
theorem tested59291 : Done 59291 59292 := one at59291
theorem at59292 : job kept 59292 = true := by decide +kernel
theorem tested59292 : Done 59292 59293 := one at59292
theorem at59293 : batch kept 59293 3 = true := by decide +kernel
theorem tested59293 : Done 59293 59296 := lane at59293
theorem at59296p0 : part 59296 0 = true := by decide +kernel
theorem at59296p1 : part 59296 1 = true := by decide +kernel
theorem at59296p2 : part 59296 2 = true := by decide +kernel
theorem at59296p3 : part 59296 3 = true := by decide +kernel
theorem tested59296 : Done 59296 59297 := one (join at59296p0 at59296p1 at59296p2 at59296p3)
theorem at59297 : job kept 59297 = true := by decide +kernel
theorem tested59297 : Done 59297 59298 := one at59297
theorem at59298 : job kept 59298 = true := by decide +kernel
theorem tested59298 : Done 59298 59299 := one at59298
theorem at59299 : job kept 59299 = true := by decide +kernel
theorem tested59299 : Done 59299 59300 := one at59299
theorem at59300 : batch kept 59300 2 = true := by decide +kernel
theorem tested59300 : Done 59300 59302 := lane at59300
theorem at59302 : batch kept 59302 2 = true := by decide +kernel
theorem tested59302 : Done 59302 59304 := lane at59302
theorem at59304 : job kept 59304 = true := by decide +kernel
theorem tested59304 : Done 59304 59305 := one at59304
theorem at59305p0 : part 59305 0 = true := by decide +kernel
theorem at59305p1 : part 59305 1 = true := by decide +kernel
theorem at59305p2 : part 59305 2 = true := by decide +kernel
theorem at59305p3 : part 59305 3 = true := by decide +kernel
theorem tested59305 : Done 59305 59306 := one (join at59305p0 at59305p1 at59305p2 at59305p3)
theorem at59306 : batch kept 59306 2 = true := by decide +kernel
theorem tested59306 : Done 59306 59308 := lane at59306
theorem at59308 : job kept 59308 = true := by decide +kernel
theorem tested59308 : Done 59308 59309 := one at59308
theorem at59309 : job kept 59309 = true := by decide +kernel
theorem tested59309 : Done 59309 59310 := one at59309
theorem at59310 : job kept 59310 = true := by decide +kernel
theorem tested59310 : Done 59310 59311 := one at59310
theorem at59311 : job kept 59311 = true := by decide +kernel
theorem tested59311 : Done 59311 59312 := one at59311
theorem at59312 : job kept 59312 = true := by decide +kernel
theorem tested59312 : Done 59312 59313 := one at59312
theorem at59313 : job kept 59313 = true := by decide +kernel
theorem tested59313 : Done 59313 59314 := one at59313
theorem at59314 : job kept 59314 = true := by decide +kernel
theorem tested59314 : Done 59314 59315 := one at59314
theorem at59315 : job kept 59315 = true := by decide +kernel
theorem tested59315 : Done 59315 59316 := one at59315
theorem at59316 : job kept 59316 = true := by decide +kernel
theorem tested59316 : Done 59316 59317 := one at59316
theorem at59317 : batch kept 59317 2 = true := by decide +kernel
theorem tested59317 : Done 59317 59319 := lane at59317
theorem at59319 : job kept 59319 = true := by decide +kernel
theorem tested59319 : Done 59319 59320 := one at59319
theorem at59320p0 : part 59320 0 = true := by decide +kernel
theorem at59320p1 : part 59320 1 = true := by decide +kernel
theorem at59320p2 : part 59320 2 = true := by decide +kernel
theorem at59320p3 : part 59320 3 = true := by decide +kernel
theorem tested59320 : Done 59320 59321 := one (join at59320p0 at59320p1 at59320p2 at59320p3)
theorem at59321 : batch kept 59321 2 = true := by decide +kernel
theorem tested59321 : Done 59321 59323 := lane at59321
theorem at59323 : job kept 59323 = true := by decide +kernel
theorem tested59323 : Done 59323 59324 := one at59323
theorem at59324 : job kept 59324 = true := by decide +kernel
theorem tested59324 : Done 59324 59325 := one at59324
theorem at59325 : job kept 59325 = true := by decide +kernel
theorem tested59325 : Done 59325 59326 := one at59325
theorem at59326p0 : part 59326 0 = true := by decide +kernel
theorem at59326p1 : part 59326 1 = true := by decide +kernel
theorem at59326p2 : part 59326 2 = true := by decide +kernel
theorem at59326p3 : part 59326 3 = true := by decide +kernel
theorem tested59326 : Done 59326 59327 := one (join at59326p0 at59326p1 at59326p2 at59326p3)
theorem at59327 : batch kept 59327 2 = true := by decide +kernel
theorem tested59327 : Done 59327 59329 := lane at59327
theorem at59329p0 : part 59329 0 = true := by decide +kernel
theorem at59329p1 : part 59329 1 = true := by decide +kernel
theorem at59329p2 : part 59329 2 = true := by decide +kernel
theorem at59329p3 : part 59329 3 = true := by decide +kernel
theorem tested59329 : Done 59329 59330 := one (join at59329p0 at59329p1 at59329p2 at59329p3)
theorem at59330 : batch kept 59330 2 = true := by decide +kernel
theorem tested59330 : Done 59330 59332 := lane at59330
theorem at59332 : job kept 59332 = true := by decide +kernel
theorem tested59332 : Done 59332 59333 := one at59332
theorem at59333 : job kept 59333 = true := by decide +kernel
theorem tested59333 : Done 59333 59334 := one at59333
theorem at59334 : job kept 59334 = true := by decide +kernel
theorem tested59334 : Done 59334 59335 := one at59334
theorem at59335 : job kept 59335 = true := by decide +kernel
theorem tested59335 : Done 59335 59336 := one at59335
theorem at59336 : job kept 59336 = true := by decide +kernel
theorem tested59336 : Done 59336 59337 := one at59336
theorem at59337 : job kept 59337 = true := by decide +kernel
theorem tested59337 : Done 59337 59338 := one at59337
theorem at59338 : job kept 59338 = true := by decide +kernel
theorem tested59338 : Done 59338 59339 := one at59338
theorem at59339 : job kept 59339 = true := by decide +kernel
theorem tested59339 : Done 59339 59340 := one at59339
theorem at59340 : job kept 59340 = true := by decide +kernel
theorem tested59340 : Done 59340 59341 := one at59340
theorem at59341 : job kept 59341 = true := by decide +kernel
theorem tested59341 : Done 59341 59342 := one at59341
theorem at59342 : batch kept 59342 2 = true := by decide +kernel
theorem tested59342 : Done 59342 59344 := lane at59342
theorem at59344p0 : part 59344 0 = true := by decide +kernel
theorem at59344p1 : part 59344 1 = true := by decide +kernel
theorem at59344p2 : part 59344 2 = true := by decide +kernel
theorem at59344p3 : part 59344 3 = true := by decide +kernel
theorem tested59344 : Done 59344 59345 := one (join at59344p0 at59344p1 at59344p2 at59344p3)
theorem at59345 : job kept 59345 = true := by decide +kernel
theorem tested59345 : Done 59345 59346 := one at59345
theorem at59346 : job kept 59346 = true := by decide +kernel
theorem tested59346 : Done 59346 59347 := one at59346
theorem at59347 : job kept 59347 = true := by decide +kernel
theorem tested59347 : Done 59347 59348 := one at59347
theorem at59348 : batch kept 59348 2 = true := by decide +kernel
theorem tested59348 : Done 59348 59350 := lane at59348
theorem at59350 : job kept 59350 = true := by decide +kernel
theorem tested59350 : Done 59350 59351 := one at59350
theorem at59351 : job kept 59351 = true := by decide +kernel
theorem tested59351 : Done 59351 59352 := one at59351
theorem at59352 : job kept 59352 = true := by decide +kernel
theorem tested59352 : Done 59352 59353 := one at59352
theorem at59353 : job kept 59353 = true := by decide +kernel
theorem tested59353 : Done 59353 59354 := one at59353
theorem at59354 : batch kept 59354 2 = true := by decide +kernel
theorem tested59354 : Done 59354 59356 := lane at59354
theorem at59356p0 : part 59356 0 = true := by decide +kernel
theorem at59356p1 : part 59356 1 = true := by decide +kernel
theorem at59356p2 : part 59356 2 = true := by decide +kernel
theorem at59356p3 : part 59356 3 = true := by decide +kernel
theorem tested59356 : Done 59356 59357 := one (join at59356p0 at59356p1 at59356p2 at59356p3)
theorem at59357 : batch kept 59357 2 = true := by decide +kernel
theorem tested59357 : Done 59357 59359 := lane at59357
theorem at59359 : job kept 59359 = true := by decide +kernel
theorem tested59359 : Done 59359 59360 := one at59359
theorem at59360 : job kept 59360 = true := by decide +kernel
theorem tested59360 : Done 59360 59361 := one at59360
theorem at59361p0 : part 59361 0 = true := by decide +kernel
theorem at59361p1 : part 59361 1 = true := by decide +kernel
theorem at59361p2 : part 59361 2 = true := by decide +kernel
theorem at59361p3 : part 59361 3 = true := by decide +kernel
theorem tested59361 : Done 59361 59362 := one (join at59361p0 at59361p1 at59361p2 at59361p3)
theorem at59362 : job kept 59362 = true := by decide +kernel
theorem tested59362 : Done 59362 59363 := one at59362
theorem at59363 : job kept 59363 = true := by decide +kernel
theorem tested59363 : Done 59363 59364 := one at59363
theorem at59364 : job kept 59364 = true := by decide +kernel
theorem tested59364 : Done 59364 59365 := one at59364
theorem at59365 : job kept 59365 = true := by decide +kernel
theorem tested59365 : Done 59365 59366 := one at59365
theorem at59366 : batch kept 59366 2 = true := by decide +kernel
theorem tested59366 : Done 59366 59368 := lane at59366
theorem at59368 : job kept 59368 = true := by decide +kernel
theorem tested59368 : Done 59368 59369 := one at59368
theorem at59369 : job kept 59369 = true := by decide +kernel
theorem tested59369 : Done 59369 59370 := one at59369
theorem at59370 : job kept 59370 = true := by decide +kernel
theorem tested59370 : Done 59370 59371 := one at59370
theorem at59371 : job kept 59371 = true := by decide +kernel
theorem tested59371 : Done 59371 59372 := one at59371
theorem at59372 : batch kept 59372 2 = true := by decide +kernel
theorem tested59372 : Done 59372 59374 := lane at59372
theorem at59374 : job kept 59374 = true := by decide +kernel
theorem tested59374 : Done 59374 59375 := one at59374
theorem at59375 : job kept 59375 = true := by decide +kernel
theorem tested59375 : Done 59375 59376 := one at59375
theorem at59376 : job kept 59376 = true := by decide +kernel
theorem tested59376 : Done 59376 59377 := one at59376
theorem at59377 : job kept 59377 = true := by decide +kernel
theorem tested59377 : Done 59377 59378 := one at59377
theorem at59378 : batch kept 59378 2 = true := by decide +kernel
theorem tested59378 : Done 59378 59380 := lane at59378
theorem at59380p0 : part 59380 0 = true := by decide +kernel
theorem at59380p1 : part 59380 1 = true := by decide +kernel
theorem at59380p2 : part 59380 2 = true := by decide +kernel
theorem at59380p3 : part 59380 3 = true := by decide +kernel
theorem tested59380 : Done 59380 59381 := one (join at59380p0 at59380p1 at59380p2 at59380p3)
theorem at59381 : batch kept 59381 2 = true := by decide +kernel
theorem tested59381 : Done 59381 59383 := lane at59381
theorem at59383 : job kept 59383 = true := by decide +kernel
theorem tested59383 : Done 59383 59384 := one at59383
theorem at59384 : job kept 59384 = true := by decide +kernel
theorem tested59384 : Done 59384 59385 := one at59384
theorem at59385 : job kept 59385 = true := by decide +kernel
theorem tested59385 : Done 59385 59386 := one at59385
theorem at59386 : job kept 59386 = true := by decide +kernel
theorem tested59386 : Done 59386 59387 := one at59386
theorem at59387 : batch kept 59387 2 = true := by decide +kernel
theorem tested59387 : Done 59387 59389 := lane at59387
theorem at59389 : job kept 59389 = true := by decide +kernel
theorem tested59389 : Done 59389 59390 := one at59389
theorem at59390 : batch kept 59390 2 = true := by decide +kernel
theorem tested59390 : Done 59390 59392 := lane at59390
theorem at59392 : job kept 59392 = true := by decide +kernel
theorem tested59392 : Done 59392 59393 := one at59392
theorem at59393 : job kept 59393 = true := by decide +kernel
theorem tested59393 : Done 59393 59394 := one at59393
theorem at59394 : job kept 59394 = true := by decide +kernel
theorem tested59394 : Done 59394 59395 := one at59394
theorem at59395 : job kept 59395 = true := by decide +kernel
theorem tested59395 : Done 59395 59396 := one at59395
theorem at59396 : job kept 59396 = true := by decide +kernel
theorem tested59396 : Done 59396 59397 := one at59396
theorem at59397 : job kept 59397 = true := by decide +kernel
theorem tested59397 : Done 59397 59398 := one at59397
theorem at59398 : batch kept 59398 2 = true := by decide +kernel
theorem tested59398 : Done 59398 59400 := lane at59398
theorem at59400 : job kept 59400 = true := by decide +kernel
theorem tested59400 : Done 59400 59401 := one at59400
theorem at59401p0 : part 59401 0 = true := by decide +kernel
theorem at59401p1 : part 59401 1 = true := by decide +kernel
theorem at59401p2 : part 59401 2 = true := by decide +kernel
theorem at59401p3 : part 59401 3 = true := by decide +kernel
theorem tested59401 : Done 59401 59402 := one (join at59401p0 at59401p1 at59401p2 at59401p3)
theorem at59402 : batch kept 59402 2 = true := by decide +kernel
theorem tested59402 : Done 59402 59404 := lane at59402
theorem at59404p0 : part 59404 0 = true := by decide +kernel
theorem at59404p1 : part 59404 1 = true := by decide +kernel
theorem at59404p2 : part 59404 2 = true := by decide +kernel
theorem at59404p3 : part 59404 3 = true := by decide +kernel
theorem tested59404 : Done 59404 59405 := one (join at59404p0 at59404p1 at59404p2 at59404p3)
theorem at59405 : job kept 59405 = true := by decide +kernel
theorem tested59405 : Done 59405 59406 := one at59405
theorem at59406 : job kept 59406 = true := by decide +kernel
theorem tested59406 : Done 59406 59407 := one at59406
theorem at59407 : batch kept 59407 2 = true := by decide +kernel
theorem tested59407 : Done 59407 59409 := lane at59407
theorem at59409 : job kept 59409 = true := by decide +kernel
theorem tested59409 : Done 59409 59410 := one at59409
theorem at59410 : job kept 59410 = true := by decide +kernel
theorem tested59410 : Done 59410 59411 := one at59410
theorem at59411 : batch kept 59411 2 = true := by decide +kernel
theorem tested59411 : Done 59411 59413 := lane at59411
theorem at59413 : batch kept 59413 2 = true := by decide +kernel
theorem tested59413 : Done 59413 59415 := lane at59413
theorem at59415 : job kept 59415 = true := by decide +kernel
theorem tested59415 : Done 59415 59416 := one at59415
theorem at59416p0 : part 59416 0 = true := by decide +kernel
theorem at59416p1 : part 59416 1 = true := by decide +kernel
theorem at59416p2 : part 59416 2 = true := by decide +kernel
theorem at59416p3 : part 59416 3 = true := by decide +kernel
theorem tested59416 : Done 59416 59417 := one (join at59416p0 at59416p1 at59416p2 at59416p3)
theorem at59417 : job kept 59417 = true := by decide +kernel
theorem tested59417 : Done 59417 59418 := one at59417
theorem at59418 : job kept 59418 = true := by decide +kernel
theorem tested59418 : Done 59418 59419 := one at59418
theorem at59419 : job kept 59419 = true := by decide +kernel
theorem tested59419 : Done 59419 59420 := one at59419
theorem at59420 : batch kept 59420 2 = true := by decide +kernel
theorem tested59420 : Done 59420 59422 := lane at59420
theorem at59422 : job kept 59422 = true := by decide +kernel
theorem tested59422 : Done 59422 59423 := one at59422
theorem at59423 : job kept 59423 = true := by decide +kernel
theorem tested59423 : Done 59423 59424 := one at59423
theorem at59424p0 : part 59424 0 = true := by decide +kernel
theorem at59424p1 : part 59424 1 = true := by decide +kernel
theorem at59424p2 : part 59424 2 = true := by decide +kernel
theorem at59424p3 : part 59424 3 = true := by decide +kernel
theorem tested59424 : Done 59424 59425 := one (join at59424p0 at59424p1 at59424p2 at59424p3)
theorem at59425p0 : part 59425 0 = true := by decide +kernel
theorem at59425p1 : part 59425 1 = true := by decide +kernel
theorem at59425p2 : part 59425 2 = true := by decide +kernel
theorem at59425p3 : part 59425 3 = true := by decide +kernel
theorem tested59425 : Done 59425 59426 := one (join at59425p0 at59425p1 at59425p2 at59425p3)
theorem at59426 : batch kept 59426 2 = true := by decide +kernel
theorem tested59426 : Done 59426 59428 := lane at59426
theorem at59428 : job kept 59428 = true := by decide +kernel
theorem tested59428 : Done 59428 59429 := one at59428
theorem at59429 : batch kept 59429 2 = true := by decide +kernel
theorem tested59429 : Done 59429 59431 := lane at59429
theorem at59431 : job kept 59431 = true := by decide +kernel
theorem tested59431 : Done 59431 59432 := one at59431
theorem at59432 : job kept 59432 = true := by decide +kernel
theorem tested59432 : Done 59432 59433 := one at59432
theorem at59433 : job kept 59433 = true := by decide +kernel
theorem tested59433 : Done 59433 59434 := one at59433
theorem at59434 : job kept 59434 = true := by decide +kernel
theorem tested59434 : Done 59434 59435 := one at59434
theorem at59435 : job kept 59435 = true := by decide +kernel
theorem tested59435 : Done 59435 59436 := one at59435
theorem at59436 : job kept 59436 = true := by decide +kernel
theorem tested59436 : Done 59436 59437 := one at59436
theorem at59437 : batch kept 59437 2 = true := by decide +kernel
theorem tested59437 : Done 59437 59439 := lane at59437
theorem at59439 : job kept 59439 = true := by decide +kernel
theorem tested59439 : Done 59439 59440 := one at59439
theorem at59440 : job kept 59440 = true := by decide +kernel
theorem tested59440 : Done 59440 59441 := one at59440
theorem at59441 : job kept 59441 = true := by decide +kernel
theorem tested59441 : Done 59441 59442 := one at59441
theorem at59442 : job kept 59442 = true := by decide +kernel
theorem tested59442 : Done 59442 59443 := one at59442
theorem at59443 : job kept 59443 = true := by decide +kernel
theorem tested59443 : Done 59443 59444 := one at59443
theorem at59444 : batch kept 59444 2 = true := by decide +kernel
theorem tested59444 : Done 59444 59446 := lane at59444
theorem at59446p0 : part 59446 0 = true := by decide +kernel
theorem at59446p1 : part 59446 1 = true := by decide +kernel
theorem at59446p2 : part 59446 2 = true := by decide +kernel
theorem at59446p3 : part 59446 3 = true := by decide +kernel
theorem tested59446 : Done 59446 59447 := one (join at59446p0 at59446p1 at59446p2 at59446p3)
theorem at59447 : batch kept 59447 2 = true := by decide +kernel
theorem tested59447 : Done 59447 59449 := lane at59447
theorem at59449p0 : part 59449 0 = true := by decide +kernel
theorem at59449p1 : part 59449 1 = true := by decide +kernel
theorem at59449p2 : part 59449 2 = true := by decide +kernel
theorem at59449p3 : part 59449 3 = true := by decide +kernel
theorem tested59449 : Done 59449 59450 := one (join at59449p0 at59449p1 at59449p2 at59449p3)
theorem at59450 : batch kept 59450 2 = true := by decide +kernel
theorem tested59450 : Done 59450 59452 := lane at59450
theorem at59452 : job kept 59452 = true := by decide +kernel
theorem tested59452 : Done 59452 59453 := one at59452
theorem at59453 : batch kept 59453 2 = true := by decide +kernel
theorem tested59453 : Done 59453 59455 := lane at59453
theorem at59455 : job kept 59455 = true := by decide +kernel
theorem tested59455 : Done 59455 59456 := one at59455
theorem at59456 : job kept 59456 = true := by decide +kernel
theorem tested59456 : Done 59456 59457 := one at59456
theorem at59457 : job kept 59457 = true := by decide +kernel
theorem tested59457 : Done 59457 59458 := one at59457
theorem at59458 : job kept 59458 = true := by decide +kernel
theorem tested59458 : Done 59458 59459 := one at59458
theorem at59459 : job kept 59459 = true := by decide +kernel
theorem tested59459 : Done 59459 59460 := one at59459
theorem at59460p0 : part 59460 0 = true := by decide +kernel
theorem at59460p1 : part 59460 1 = true := by decide +kernel
theorem at59460p2 : part 59460 2 = true := by decide +kernel
theorem at59460p3 : part 59460 3 = true := by decide +kernel
theorem tested59460 : Done 59460 59461 := one (join at59460p0 at59460p1 at59460p2 at59460p3)
theorem at59461 : batch kept 59461 2 = true := by decide +kernel
theorem tested59461 : Done 59461 59463 := lane at59461
theorem at59463 : job kept 59463 = true := by decide +kernel
theorem tested59463 : Done 59463 59464 := one at59463
theorem at59464p0 : part 59464 0 = true := by decide +kernel
theorem at59464p1 : part 59464 1 = true := by decide +kernel
theorem at59464p2 : part 59464 2 = true := by decide +kernel
theorem at59464p3 : part 59464 3 = true := by decide +kernel
theorem tested59464 : Done 59464 59465 := one (join at59464p0 at59464p1 at59464p2 at59464p3)
theorem at59465 : job kept 59465 = true := by decide +kernel
theorem tested59465 : Done 59465 59466 := one at59465
theorem at59466 : job kept 59466 = true := by decide +kernel
theorem tested59466 : Done 59466 59467 := one at59466
theorem at59467 : batch kept 59467 2 = true := by decide +kernel
theorem tested59467 : Done 59467 59469 := lane at59467
theorem at59469 : job kept 59469 = true := by decide +kernel
theorem tested59469 : Done 59469 59470 := one at59469
theorem at59470 : job kept 59470 = true := by decide +kernel
theorem tested59470 : Done 59470 59471 := one at59470
theorem at59471 : batch kept 59471 2 = true := by decide +kernel
theorem tested59471 : Done 59471 59473 := lane at59471
theorem at59473p0 : part 59473 0 = true := by decide +kernel
theorem at59473p1 : part 59473 1 = true := by decide +kernel
theorem at59473p2 : part 59473 2 = true := by decide +kernel
theorem at59473p3 : part 59473 3 = true := by decide +kernel
theorem tested59473 : Done 59473 59474 := one (join at59473p0 at59473p1 at59473p2 at59473p3)
theorem at59474 : batch kept 59474 2 = true := by decide +kernel
theorem tested59474 : Done 59474 59476 := lane at59474
theorem at59476p0 : part 59476 0 = true := by decide +kernel
theorem at59476p1 : part 59476 1 = true := by decide +kernel
theorem at59476p2 : part 59476 2 = true := by decide +kernel
theorem at59476p3 : part 59476 3 = true := by decide +kernel
theorem tested59476 : Done 59476 59477 := one (join at59476p0 at59476p1 at59476p2 at59476p3)
theorem at59477 : batch kept 59477 2 = true := by decide +kernel
theorem tested59477 : Done 59477 59479 := lane at59477
theorem at59479 : job kept 59479 = true := by decide +kernel
theorem tested59479 : Done 59479 59480 := one at59479
theorem at59480 : job kept 59480 = true := by decide +kernel
theorem tested59480 : Done 59480 59481 := one at59480
theorem at59481p0 : part 59481 0 = true := by decide +kernel
theorem at59481p1 : part 59481 1 = true := by decide +kernel
theorem at59481p2 : part 59481 2 = true := by decide +kernel
theorem at59481p3 : part 59481 3 = true := by decide +kernel
theorem tested59481 : Done 59481 59482 := one (join at59481p0 at59481p1 at59481p2 at59481p3)
theorem at59482 : batch kept 59482 2 = true := by decide +kernel
theorem tested59482 : Done 59482 59484 := lane at59482
theorem at59484 : job kept 59484 = true := by decide +kernel
theorem tested59484 : Done 59484 59485 := one at59484
theorem at59485 : job kept 59485 = true := by decide +kernel
theorem tested59485 : Done 59485 59486 := one at59485
theorem at59486 : batch kept 59486 2 = true := by decide +kernel
theorem tested59486 : Done 59486 59488 := lane at59486
theorem at59488 : job kept 59488 = true := by decide +kernel
theorem tested59488 : Done 59488 59489 := one at59488
theorem at59489 : job kept 59489 = true := by decide +kernel
theorem tested59489 : Done 59489 59490 := one at59489
theorem at59490 : job kept 59490 = true := by decide +kernel
theorem tested59490 : Done 59490 59491 := one at59490
theorem at59491 : job kept 59491 = true := by decide +kernel
theorem tested59491 : Done 59491 59492 := one at59491
theorem at59492 : batch kept 59492 2 = true := by decide +kernel
theorem tested59492 : Done 59492 59494 := lane at59492
theorem at59494p0 : part 59494 0 = true := by decide +kernel
theorem at59494p1 : part 59494 1 = true := by decide +kernel
theorem at59494p2 : part 59494 2 = true := by decide +kernel
theorem at59494p3 : part 59494 3 = true := by decide +kernel
theorem tested59494 : Done 59494 59495 := one (join at59494p0 at59494p1 at59494p2 at59494p3)
theorem at59495 : job kept 59495 = true := by decide +kernel
theorem tested59495 : Done 59495 59496 := one at59495
theorem at59496 : job kept 59496 = true := by decide +kernel
theorem tested59496 : Done 59496 59497 := one at59496
theorem at59497 : job kept 59497 = true := by decide +kernel
theorem tested59497 : Done 59497 59498 := one at59497
theorem at59498 : batch kept 59498 2 = true := by decide +kernel
theorem tested59498 : Done 59498 59500 := lane at59498
theorem at59500 : job kept 59500 = true := by decide +kernel
theorem tested59500 : Done 59500 59501 := one at59500
theorem at59501 : batch kept 59501 2 = true := by decide +kernel
theorem tested59501 : Done 59501 59503 := lane at59501
theorem at59503 : batch kept 59503 2 = true := by decide +kernel
theorem tested59503 : Done 59503 59505 := lane at59503
theorem at59505 : job kept 59505 = true := by decide +kernel
theorem tested59505 : Done 59505 59506 := one at59505
theorem at59506p0 : part 59506 0 = true := by decide +kernel
theorem at59506p1 : part 59506 1 = true := by decide +kernel
theorem at59506p2 : part 59506 2 = true := by decide +kernel
theorem at59506p3 : part 59506 3 = true := by decide +kernel
theorem tested59506 : Done 59506 59507 := one (join at59506p0 at59506p1 at59506p2 at59506p3)
theorem at59507 : job kept 59507 = true := by decide +kernel
theorem tested59507 : Done 59507 59508 := one at59507
theorem at59508 : job kept 59508 = true := by decide +kernel
theorem tested59508 : Done 59508 59509 := one at59508
theorem at59509 : job kept 59509 = true := by decide +kernel
theorem tested59509 : Done 59509 59510 := one at59509

theorem page59255 : Done 59255 59510 :=
  (pair (pair (pair (pair (pair (pair (pair tested59255 (pair tested59256 tested59257)) (pair tested59258 (pair tested59260 tested59261))) (pair (pair tested59263 (pair tested59264 tested59265)) (pair tested59266 (pair tested59267 tested59268)))) (pair (pair (pair tested59269 (pair tested59270 tested59271)) (pair tested59272 (pair tested59273 tested59274))) (pair (pair tested59275 (pair tested59276 tested59278)) (pair (pair tested59279 tested59280) (pair tested59281 tested59282))))) (pair (pair (pair (pair tested59284 (pair tested59285 tested59287)) (pair tested59289 (pair tested59290 tested59291))) (pair (pair tested59292 (pair tested59293 tested59296)) (pair (pair tested59297 tested59298) (pair tested59299 tested59300)))) (pair (pair (pair tested59302 (pair tested59304 tested59305)) (pair tested59306 (pair tested59308 tested59309))) (pair (pair tested59310 (pair tested59311 tested59312)) (pair (pair tested59313 tested59314) (pair tested59315 tested59316)))))) (pair (pair (pair (pair (pair tested59317 (pair tested59319 tested59320)) (pair tested59321 (pair tested59323 tested59324))) (pair (pair tested59325 (pair tested59326 tested59327)) (pair (pair tested59329 tested59330) (pair tested59332 tested59333)))) (pair (pair (pair tested59334 (pair tested59335 tested59336)) (pair tested59337 (pair tested59338 tested59339))) (pair (pair tested59340 (pair tested59341 tested59342)) (pair (pair tested59344 tested59345) (pair tested59346 tested59347))))) (pair (pair (pair (pair tested59348 (pair tested59350 tested59351)) (pair tested59352 (pair tested59353 tested59354))) (pair (pair tested59356 (pair tested59357 tested59359)) (pair (pair tested59360 tested59361) (pair tested59362 tested59363)))) (pair (pair (pair tested59364 (pair tested59365 tested59366)) (pair tested59368 (pair tested59369 tested59370))) (pair (pair tested59371 (pair tested59372 tested59374)) (pair (pair tested59375 tested59376) (pair tested59377 tested59378))))))) (pair (pair (pair (pair (pair (pair tested59380 (pair tested59381 tested59383)) (pair tested59384 (pair tested59385 tested59386))) (pair (pair tested59387 (pair tested59389 tested59390)) (pair tested59392 (pair tested59393 tested59394)))) (pair (pair (pair tested59395 (pair tested59396 tested59397)) (pair tested59398 (pair tested59400 tested59401))) (pair (pair tested59402 (pair tested59404 tested59405)) (pair (pair tested59406 tested59407) (pair tested59409 tested59410))))) (pair (pair (pair (pair tested59411 (pair tested59413 tested59415)) (pair tested59416 (pair tested59417 tested59418))) (pair (pair tested59419 (pair tested59420 tested59422)) (pair (pair tested59423 tested59424) (pair tested59425 tested59426)))) (pair (pair (pair tested59428 (pair tested59429 tested59431)) (pair tested59432 (pair tested59433 tested59434))) (pair (pair tested59435 (pair tested59436 tested59437)) (pair (pair tested59439 tested59440) (pair tested59441 tested59442)))))) (pair (pair (pair (pair (pair tested59443 (pair tested59444 tested59446)) (pair tested59447 (pair tested59449 tested59450))) (pair (pair tested59452 (pair tested59453 tested59455)) (pair (pair tested59456 tested59457) (pair tested59458 tested59459)))) (pair (pair (pair tested59460 (pair tested59461 tested59463)) (pair tested59464 (pair tested59465 tested59466))) (pair (pair tested59467 (pair tested59469 tested59470)) (pair (pair tested59471 tested59473) (pair tested59474 tested59476))))) (pair (pair (pair (pair tested59477 (pair tested59479 tested59480)) (pair tested59481 (pair tested59482 tested59484))) (pair (pair tested59485 (pair tested59486 tested59488)) (pair (pair tested59489 tested59490) (pair tested59491 tested59492)))) (pair (pair (pair tested59494 (pair tested59495 tested59496)) (pair tested59497 (pair tested59498 tested59500))) (pair (pair tested59501 (pair tested59503 tested59505)) (pair (pair tested59506 tested59507) (pair tested59508 tested59509))))))))

end A366724.Junco
#print axioms A366724.Junco.page59255
