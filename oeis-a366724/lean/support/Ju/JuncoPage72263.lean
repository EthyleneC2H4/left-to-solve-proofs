import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at72263 : job kept 72263 = true := by decide +kernel
theorem tested72263 : Done 72263 72264 := one at72263
theorem at72264 : job kept 72264 = true := by decide +kernel
theorem tested72264 : Done 72264 72265 := one at72264
theorem at72265 : job kept 72265 = true := by decide +kernel
theorem tested72265 : Done 72265 72266 := one at72265
theorem at72266 : batch kept 72266 2 = true := by decide +kernel
theorem tested72266 : Done 72266 72268 := lane at72266
theorem at72268 : job kept 72268 = true := by decide +kernel
theorem tested72268 : Done 72268 72269 := one at72268
theorem at72269 : batch kept 72269 2 = true := by decide +kernel
theorem tested72269 : Done 72269 72271 := lane at72269
theorem at72271 : batch kept 72271 2 = true := by decide +kernel
theorem tested72271 : Done 72271 72273 := lane at72271
theorem at72273 : job kept 72273 = true := by decide +kernel
theorem tested72273 : Done 72273 72274 := one at72273
theorem at72274 : job kept 72274 = true := by decide +kernel
theorem tested72274 : Done 72274 72275 := one at72274
theorem at72275 : job kept 72275 = true := by decide +kernel
theorem tested72275 : Done 72275 72276 := one at72275
theorem at72276p0 : part 72276 0 = true := by decide +kernel
theorem at72276p1 : part 72276 1 = true := by decide +kernel
theorem at72276p2 : part 72276 2 = true := by decide +kernel
theorem at72276p3 : part 72276 3 = true := by decide +kernel
theorem tested72276 : Done 72276 72277 := one (join at72276p0 at72276p1 at72276p2 at72276p3)
theorem at72277 : batch kept 72277 3 = true := by decide +kernel
theorem tested72277 : Done 72277 72280 := lane at72277
theorem at72280 : job kept 72280 = true := by decide +kernel
theorem tested72280 : Done 72280 72281 := one at72280
theorem at72281 : job kept 72281 = true := by decide +kernel
theorem tested72281 : Done 72281 72282 := one at72281
theorem at72282 : batch kept 72282 2 = true := by decide +kernel
theorem tested72282 : Done 72282 72284 := lane at72282
theorem at72284 : batch kept 72284 2 = true := by decide +kernel
theorem tested72284 : Done 72284 72286 := lane at72284
theorem at72286 : job kept 72286 = true := by decide +kernel
theorem tested72286 : Done 72286 72287 := one at72286
theorem at72287 : batch kept 72287 2 = true := by decide +kernel
theorem tested72287 : Done 72287 72289 := lane at72287
theorem at72289p0 : part 72289 0 = true := by decide +kernel
theorem at72289p1 : part 72289 1 = true := by decide +kernel
theorem at72289p2 : part 72289 2 = true := by decide +kernel
theorem at72289p3 : part 72289 3 = true := by decide +kernel
theorem tested72289 : Done 72289 72290 := one (join at72289p0 at72289p1 at72289p2 at72289p3)
theorem at72290 : batch kept 72290 2 = true := by decide +kernel
theorem tested72290 : Done 72290 72292 := lane at72290
theorem at72292 : job kept 72292 = true := by decide +kernel
theorem tested72292 : Done 72292 72293 := one at72292
theorem at72293 : batch kept 72293 2 = true := by decide +kernel
theorem tested72293 : Done 72293 72295 := lane at72293
theorem at72295 : job kept 72295 = true := by decide +kernel
theorem tested72295 : Done 72295 72296 := one at72295
theorem at72296 : job kept 72296 = true := by decide +kernel
theorem tested72296 : Done 72296 72297 := one at72296
theorem at72297 : job kept 72297 = true := by decide +kernel
theorem tested72297 : Done 72297 72298 := one at72297
theorem at72298 : job kept 72298 = true := by decide +kernel
theorem tested72298 : Done 72298 72299 := one at72298
theorem at72299 : batch kept 72299 2 = true := by decide +kernel
theorem tested72299 : Done 72299 72301 := lane at72299
theorem at72301 : batch kept 72301 3 = true := by decide +kernel
theorem tested72301 : Done 72301 72304 := lane at72301
theorem at72304p0 : part 72304 0 = true := by decide +kernel
theorem at72304p1 : part 72304 1 = true := by decide +kernel
theorem at72304p2 : part 72304 2 = true := by decide +kernel
theorem at72304p3 : part 72304 3 = true := by decide +kernel
theorem tested72304 : Done 72304 72305 := one (join at72304p0 at72304p1 at72304p2 at72304p3)
theorem at72305 : job kept 72305 = true := by decide +kernel
theorem tested72305 : Done 72305 72306 := one at72305
theorem at72306 : batch kept 72306 2 = true := by decide +kernel
theorem tested72306 : Done 72306 72308 := lane at72306
theorem at72308 : batch kept 72308 2 = true := by decide +kernel
theorem tested72308 : Done 72308 72310 := lane at72308
theorem at72310 : job kept 72310 = true := by decide +kernel
theorem tested72310 : Done 72310 72311 := one at72310
theorem at72311 : job kept 72311 = true := by decide +kernel
theorem tested72311 : Done 72311 72312 := one at72311
theorem at72312 : job kept 72312 = true := by decide +kernel
theorem tested72312 : Done 72312 72313 := one at72312
theorem at72313 : job kept 72313 = true := by decide +kernel
theorem tested72313 : Done 72313 72314 := one at72313
theorem at72314 : batch kept 72314 2 = true := by decide +kernel
theorem tested72314 : Done 72314 72316 := lane at72314
theorem at72316p0 : part 72316 0 = true := by decide +kernel
theorem at72316p1 : part 72316 1 = true := by decide +kernel
theorem at72316p2 : part 72316 2 = true := by decide +kernel
theorem at72316p3 : part 72316 3 = true := by decide +kernel
theorem tested72316 : Done 72316 72317 := one (join at72316p0 at72316p1 at72316p2 at72316p3)
theorem at72317 : batch kept 72317 2 = true := by decide +kernel
theorem tested72317 : Done 72317 72319 := lane at72317
theorem at72319 : job kept 72319 = true := by decide +kernel
theorem tested72319 : Done 72319 72320 := one at72319
theorem at72320 : job kept 72320 = true := by decide +kernel
theorem tested72320 : Done 72320 72321 := one at72320
theorem at72321 : job kept 72321 = true := by decide +kernel
theorem tested72321 : Done 72321 72322 := one at72321
theorem at72322 : batch kept 72322 2 = true := by decide +kernel
theorem tested72322 : Done 72322 72324 := lane at72322
theorem at72324 : job kept 72324 = true := by decide +kernel
theorem tested72324 : Done 72324 72325 := one at72324
theorem at72325 : job kept 72325 = true := by decide +kernel
theorem tested72325 : Done 72325 72326 := one at72325
theorem at72326 : batch kept 72326 2 = true := by decide +kernel
theorem tested72326 : Done 72326 72328 := lane at72326
theorem at72328 : job kept 72328 = true := by decide +kernel
theorem tested72328 : Done 72328 72329 := one at72328
theorem at72329 : job kept 72329 = true := by decide +kernel
theorem tested72329 : Done 72329 72330 := one at72329
theorem at72330 : job kept 72330 = true := by decide +kernel
theorem tested72330 : Done 72330 72331 := one at72330
theorem at72331 : batch kept 72331 2 = true := by decide +kernel
theorem tested72331 : Done 72331 72333 := lane at72331
theorem at72333 : job kept 72333 = true := by decide +kernel
theorem tested72333 : Done 72333 72334 := one at72333
theorem at72334 : job kept 72334 = true := by decide +kernel
theorem tested72334 : Done 72334 72335 := one at72334
theorem at72335 : job kept 72335 = true := by decide +kernel
theorem tested72335 : Done 72335 72336 := one at72335
theorem at72336 : job kept 72336 = true := by decide +kernel
theorem tested72336 : Done 72336 72337 := one at72336
theorem at72337p0 : part 72337 0 = true := by decide +kernel
theorem at72337p1 : part 72337 1 = true := by decide +kernel
theorem at72337p2 : part 72337 2 = true := by decide +kernel
theorem at72337p3 : part 72337 3 = true := by decide +kernel
theorem tested72337 : Done 72337 72338 := one (join at72337p0 at72337p1 at72337p2 at72337p3)
theorem at72338 : batch kept 72338 2 = true := by decide +kernel
theorem tested72338 : Done 72338 72340 := lane at72338
theorem at72340p0 : part 72340 0 = true := by decide +kernel
theorem at72340p1 : part 72340 1 = true := by decide +kernel
theorem at72340p2 : part 72340 2 = true := by decide +kernel
theorem at72340p3 : part 72340 3 = true := by decide +kernel
theorem tested72340 : Done 72340 72341 := one (join at72340p0 at72340p1 at72340p2 at72340p3)
theorem at72341 : batch kept 72341 3 = true := by decide +kernel
theorem tested72341 : Done 72341 72344 := lane at72341
theorem at72344 : job kept 72344 = true := by decide +kernel
theorem tested72344 : Done 72344 72345 := one at72344
theorem at72345 : job kept 72345 = true := by decide +kernel
theorem tested72345 : Done 72345 72346 := one at72345
theorem at72346 : job kept 72346 = true := by decide +kernel
theorem tested72346 : Done 72346 72347 := one at72346
theorem at72347 : batch kept 72347 2 = true := by decide +kernel
theorem tested72347 : Done 72347 72349 := lane at72347
theorem at72349 : batch kept 72349 2 = true := by decide +kernel
theorem tested72349 : Done 72349 72351 := lane at72349
theorem at72351 : job kept 72351 = true := by decide +kernel
theorem tested72351 : Done 72351 72352 := one at72351
theorem at72352 : job kept 72352 = true := by decide +kernel
theorem tested72352 : Done 72352 72353 := one at72352
theorem at72353 : job kept 72353 = true := by decide +kernel
theorem tested72353 : Done 72353 72354 := one at72353
theorem at72354 : job kept 72354 = true := by decide +kernel
theorem tested72354 : Done 72354 72355 := one at72354
theorem at72355 : batch kept 72355 2 = true := by decide +kernel
theorem tested72355 : Done 72355 72357 := lane at72355
theorem at72357 : job kept 72357 = true := by decide +kernel
theorem tested72357 : Done 72357 72358 := one at72357
theorem at72358 : job kept 72358 = true := by decide +kernel
theorem tested72358 : Done 72358 72359 := one at72358
theorem at72359 : job kept 72359 = true := by decide +kernel
theorem tested72359 : Done 72359 72360 := one at72359
theorem at72360 : job kept 72360 = true := by decide +kernel
theorem tested72360 : Done 72360 72361 := one at72360
theorem at72361p0 : part 72361 0 = true := by decide +kernel
theorem at72361p1 : part 72361 1 = true := by decide +kernel
theorem at72361p2 : part 72361 2 = true := by decide +kernel
theorem at72361p3 : part 72361 3 = true := by decide +kernel
theorem tested72361 : Done 72361 72362 := one (join at72361p0 at72361p1 at72361p2 at72361p3)
theorem at72362 : batch kept 72362 2 = true := by decide +kernel
theorem tested72362 : Done 72362 72364 := lane at72362
theorem at72364 : job kept 72364 = true := by decide +kernel
theorem tested72364 : Done 72364 72365 := one at72364
theorem at72365 : batch kept 72365 2 = true := by decide +kernel
theorem tested72365 : Done 72365 72367 := lane at72365
theorem at72367 : batch kept 72367 2 = true := by decide +kernel
theorem tested72367 : Done 72367 72369 := lane at72367
theorem at72369 : job kept 72369 = true := by decide +kernel
theorem tested72369 : Done 72369 72370 := one at72369
theorem at72370 : job kept 72370 = true := by decide +kernel
theorem tested72370 : Done 72370 72371 := one at72370
theorem at72371 : job kept 72371 = true := by decide +kernel
theorem tested72371 : Done 72371 72372 := one at72371
theorem at72372 : job kept 72372 = true := by decide +kernel
theorem tested72372 : Done 72372 72373 := one at72372
theorem at72373 : batch kept 72373 2 = true := by decide +kernel
theorem tested72373 : Done 72373 72375 := lane at72373
theorem at72375 : job kept 72375 = true := by decide +kernel
theorem tested72375 : Done 72375 72376 := one at72375
theorem at72376 : job kept 72376 = true := by decide +kernel
theorem tested72376 : Done 72376 72377 := one at72376
theorem at72377 : batch kept 72377 2 = true := by decide +kernel
theorem tested72377 : Done 72377 72379 := lane at72377
theorem at72379 : job kept 72379 = true := by decide +kernel
theorem tested72379 : Done 72379 72380 := one at72379
theorem at72380 : batch kept 72380 2 = true := by decide +kernel
theorem tested72380 : Done 72380 72382 := lane at72380
theorem at72382 : job kept 72382 = true := by decide +kernel
theorem tested72382 : Done 72382 72383 := one at72382
theorem at72383 : job kept 72383 = true := by decide +kernel
theorem tested72383 : Done 72383 72384 := one at72383
theorem at72384 : job kept 72384 = true := by decide +kernel
theorem tested72384 : Done 72384 72385 := one at72384
theorem at72385 : job kept 72385 = true := by decide +kernel
theorem tested72385 : Done 72385 72386 := one at72385
theorem at72386 : batch kept 72386 2 = true := by decide +kernel
theorem tested72386 : Done 72386 72388 := lane at72386
theorem at72388 : job kept 72388 = true := by decide +kernel
theorem tested72388 : Done 72388 72389 := one at72388
theorem at72389 : batch kept 72389 2 = true := by decide +kernel
theorem tested72389 : Done 72389 72391 := lane at72389
theorem at72391 : batch kept 72391 2 = true := by decide +kernel
theorem tested72391 : Done 72391 72393 := lane at72391
theorem at72393 : job kept 72393 = true := by decide +kernel
theorem tested72393 : Done 72393 72394 := one at72393
theorem at72394 : job kept 72394 = true := by decide +kernel
theorem tested72394 : Done 72394 72395 := one at72394
theorem at72395 : job kept 72395 = true := by decide +kernel
theorem tested72395 : Done 72395 72396 := one at72395
theorem at72396 : job kept 72396 = true := by decide +kernel
theorem tested72396 : Done 72396 72397 := one at72396
theorem at72397 : batch kept 72397 3 = true := by decide +kernel
theorem tested72397 : Done 72397 72400 := lane at72397
theorem at72400p0 : part 72400 0 = true := by decide +kernel
theorem at72400p1 : part 72400 1 = true := by decide +kernel
theorem at72400p2 : part 72400 2 = true := by decide +kernel
theorem at72400p3 : part 72400 3 = true := by decide +kernel
theorem tested72400 : Done 72400 72401 := one (join at72400p0 at72400p1 at72400p2 at72400p3)
theorem at72401 : job kept 72401 = true := by decide +kernel
theorem tested72401 : Done 72401 72402 := one at72401
theorem at72402 : job kept 72402 = true := by decide +kernel
theorem tested72402 : Done 72402 72403 := one at72402
theorem at72403 : batch kept 72403 2 = true := by decide +kernel
theorem tested72403 : Done 72403 72405 := lane at72403
theorem at72405 : job kept 72405 = true := by decide +kernel
theorem tested72405 : Done 72405 72406 := one at72405
theorem at72406 : job kept 72406 = true := by decide +kernel
theorem tested72406 : Done 72406 72407 := one at72406
theorem at72407 : batch kept 72407 2 = true := by decide +kernel
theorem tested72407 : Done 72407 72409 := lane at72407
theorem at72409p0 : part 72409 0 = true := by decide +kernel
theorem at72409p1 : part 72409 1 = true := by decide +kernel
theorem at72409p2 : part 72409 2 = true := by decide +kernel
theorem at72409p3 : part 72409 3 = true := by decide +kernel
theorem tested72409 : Done 72409 72410 := one (join at72409p0 at72409p1 at72409p2 at72409p3)
theorem at72410 : batch kept 72410 2 = true := by decide +kernel
theorem tested72410 : Done 72410 72412 := lane at72410
theorem at72412 : batch kept 72412 2 = true := by decide +kernel
theorem tested72412 : Done 72412 72414 := lane at72412
theorem at72414 : job kept 72414 = true := by decide +kernel
theorem tested72414 : Done 72414 72415 := one at72414
theorem at72415 : batch kept 72415 2 = true := by decide +kernel
theorem tested72415 : Done 72415 72417 := lane at72415
theorem at72417 : job kept 72417 = true := by decide +kernel
theorem tested72417 : Done 72417 72418 := one at72417
theorem at72418 : batch kept 72418 2 = true := by decide +kernel
theorem tested72418 : Done 72418 72420 := lane at72418
theorem at72420 : job kept 72420 = true := by decide +kernel
theorem tested72420 : Done 72420 72421 := one at72420
theorem at72421 : job kept 72421 = true := by decide +kernel
theorem tested72421 : Done 72421 72422 := one at72421
theorem at72422 : batch kept 72422 2 = true := by decide +kernel
theorem tested72422 : Done 72422 72424 := lane at72422
theorem at72424p0 : part 72424 0 = true := by decide +kernel
theorem at72424p1 : part 72424 1 = true := by decide +kernel
theorem at72424p2 : part 72424 2 = true := by decide +kernel
theorem at72424p3 : part 72424 3 = true := by decide +kernel
theorem tested72424 : Done 72424 72425 := one (join at72424p0 at72424p1 at72424p2 at72424p3)
theorem at72425 : batch kept 72425 2 = true := by decide +kernel
theorem tested72425 : Done 72425 72427 := lane at72425
theorem at72427 : batch kept 72427 3 = true := by decide +kernel
theorem tested72427 : Done 72427 72430 := lane at72427
theorem at72430 : job kept 72430 = true := by decide +kernel
theorem tested72430 : Done 72430 72431 := one at72430
theorem at72431 : batch kept 72431 2 = true := by decide +kernel
theorem tested72431 : Done 72431 72433 := lane at72431
theorem at72433 : job kept 72433 = true := by decide +kernel
theorem tested72433 : Done 72433 72434 := one at72433
theorem at72434 : batch kept 72434 2 = true := by decide +kernel
theorem tested72434 : Done 72434 72436 := lane at72434
theorem at72436p0 : part 72436 0 = true := by decide +kernel
theorem at72436p1 : part 72436 1 = true := by decide +kernel
theorem at72436p2 : part 72436 2 = true := by decide +kernel
theorem at72436p3 : part 72436 3 = true := by decide +kernel
theorem tested72436 : Done 72436 72437 := one (join at72436p0 at72436p1 at72436p2 at72436p3)
theorem at72437 : batch kept 72437 2 = true := by decide +kernel
theorem tested72437 : Done 72437 72439 := lane at72437
theorem at72439 : batch kept 72439 2 = true := by decide +kernel
theorem tested72439 : Done 72439 72441 := lane at72439
theorem at72441 : job kept 72441 = true := by decide +kernel
theorem tested72441 : Done 72441 72442 := one at72441
theorem at72442 : job kept 72442 = true := by decide +kernel
theorem tested72442 : Done 72442 72443 := one at72442
theorem at72443 : job kept 72443 = true := by decide +kernel
theorem tested72443 : Done 72443 72444 := one at72443
theorem at72444 : job kept 72444 = true := by decide +kernel
theorem tested72444 : Done 72444 72445 := one at72444
theorem at72445 : batch kept 72445 2 = true := by decide +kernel
theorem tested72445 : Done 72445 72447 := lane at72445
theorem at72447 : job kept 72447 = true := by decide +kernel
theorem tested72447 : Done 72447 72448 := one at72447
theorem at72448 : job kept 72448 = true := by decide +kernel
theorem tested72448 : Done 72448 72449 := one at72448
theorem at72449 : job kept 72449 = true := by decide +kernel
theorem tested72449 : Done 72449 72450 := one at72449
theorem at72450 : job kept 72450 = true := by decide +kernel
theorem tested72450 : Done 72450 72451 := one at72450
theorem at72451 : job kept 72451 = true := by decide +kernel
theorem tested72451 : Done 72451 72452 := one at72451
theorem at72452 : batch kept 72452 2 = true := by decide +kernel
theorem tested72452 : Done 72452 72454 := lane at72452
theorem at72454 : job kept 72454 = true := by decide +kernel
theorem tested72454 : Done 72454 72455 := one at72454
theorem at72455 : job kept 72455 = true := by decide +kernel
theorem tested72455 : Done 72455 72456 := one at72455
theorem at72456 : job kept 72456 = true := by decide +kernel
theorem tested72456 : Done 72456 72457 := one at72456
theorem at72457 : job kept 72457 = true := by decide +kernel
theorem tested72457 : Done 72457 72458 := one at72457
theorem at72458 : batch kept 72458 2 = true := by decide +kernel
theorem tested72458 : Done 72458 72460 := lane at72458
theorem at72460 : job kept 72460 = true := by decide +kernel
theorem tested72460 : Done 72460 72461 := one at72460
theorem at72461 : batch kept 72461 3 = true := by decide +kernel
theorem tested72461 : Done 72461 72464 := lane at72461
theorem at72464 : job kept 72464 = true := by decide +kernel
theorem tested72464 : Done 72464 72465 := one at72464
theorem at72465p0 : part 72465 0 = true := by decide +kernel
theorem at72465p1 : part 72465 1 = true := by decide +kernel
theorem at72465p2 : part 72465 2 = true := by decide +kernel
theorem at72465p3 : part 72465 3 = true := by decide +kernel
theorem tested72465 : Done 72465 72466 := one (join at72465p0 at72465p1 at72465p2 at72465p3)
theorem at72466 : job kept 72466 = true := by decide +kernel
theorem tested72466 : Done 72466 72467 := one at72466
theorem at72467 : batch kept 72467 2 = true := by decide +kernel
theorem tested72467 : Done 72467 72469 := lane at72467
theorem at72469 : batch kept 72469 2 = true := by decide +kernel
theorem tested72469 : Done 72469 72471 := lane at72469
theorem at72471 : job kept 72471 = true := by decide +kernel
theorem tested72471 : Done 72471 72472 := one at72471
theorem at72472 : job kept 72472 = true := by decide +kernel
theorem tested72472 : Done 72472 72473 := one at72472
theorem at72473 : job kept 72473 = true := by decide +kernel
theorem tested72473 : Done 72473 72474 := one at72473
theorem at72474 : job kept 72474 = true := by decide +kernel
theorem tested72474 : Done 72474 72475 := one at72474
theorem at72475 : batch kept 72475 2 = true := by decide +kernel
theorem tested72475 : Done 72475 72477 := lane at72475
theorem at72477 : batch kept 72477 2 = true := by decide +kernel
theorem tested72477 : Done 72477 72479 := lane at72477
theorem at72479 : job kept 72479 = true := by decide +kernel
theorem tested72479 : Done 72479 72480 := one at72479
theorem at72480 : job kept 72480 = true := by decide +kernel
theorem tested72480 : Done 72480 72481 := one at72480
theorem at72481p0 : part 72481 0 = true := by decide +kernel
theorem at72481p1 : part 72481 1 = true := by decide +kernel
theorem at72481p2 : part 72481 2 = true := by decide +kernel
theorem at72481p3 : part 72481 3 = true := by decide +kernel
theorem tested72481 : Done 72481 72482 := one (join at72481p0 at72481p1 at72481p2 at72481p3)
theorem at72482 : batch kept 72482 2 = true := by decide +kernel
theorem tested72482 : Done 72482 72484 := lane at72482
theorem at72484p0 : part 72484 0 = true := by decide +kernel
theorem at72484p1 : part 72484 1 = true := by decide +kernel
theorem at72484p2 : part 72484 2 = true := by decide +kernel
theorem at72484p3 : part 72484 3 = true := by decide +kernel
theorem tested72484 : Done 72484 72485 := one (join at72484p0 at72484p1 at72484p2 at72484p3)
theorem at72485 : job kept 72485 = true := by decide +kernel
theorem tested72485 : Done 72485 72486 := one at72485
theorem at72486 : job kept 72486 = true := by decide +kernel
theorem tested72486 : Done 72486 72487 := one at72486
theorem at72487 : batch kept 72487 2 = true := by decide +kernel
theorem tested72487 : Done 72487 72489 := lane at72487
theorem at72489 : job kept 72489 = true := by decide +kernel
theorem tested72489 : Done 72489 72490 := one at72489
theorem at72490 : job kept 72490 = true := by decide +kernel
theorem tested72490 : Done 72490 72491 := one at72490
theorem at72491 : batch kept 72491 2 = true := by decide +kernel
theorem tested72491 : Done 72491 72493 := lane at72491
theorem at72493 : batch kept 72493 2 = true := by decide +kernel
theorem tested72493 : Done 72493 72495 := lane at72493
theorem at72495 : job kept 72495 = true := by decide +kernel
theorem tested72495 : Done 72495 72496 := one at72495
theorem at72496 : job kept 72496 = true := by decide +kernel
theorem tested72496 : Done 72496 72497 := one at72496
theorem at72497 : batch kept 72497 2 = true := by decide +kernel
theorem tested72497 : Done 72497 72499 := lane at72497
theorem at72499 : job kept 72499 = true := by decide +kernel
theorem tested72499 : Done 72499 72500 := one at72499
theorem at72500 : job kept 72500 = true := by decide +kernel
theorem tested72500 : Done 72500 72501 := one at72500
theorem at72501 : job kept 72501 = true := by decide +kernel
theorem tested72501 : Done 72501 72502 := one at72501
theorem at72502 : batch kept 72502 2 = true := by decide +kernel
theorem tested72502 : Done 72502 72504 := lane at72502
theorem at72504 : job kept 72504 = true := by decide +kernel
theorem tested72504 : Done 72504 72505 := one at72504
theorem at72505p0 : part 72505 0 = true := by decide +kernel
theorem at72505p1 : part 72505 1 = true := by decide +kernel
theorem at72505p2 : part 72505 2 = true := by decide +kernel
theorem at72505p3 : part 72505 3 = true := by decide +kernel
theorem tested72505 : Done 72505 72506 := one (join at72505p0 at72505p1 at72505p2 at72505p3)
theorem at72506 : batch kept 72506 2 = true := by decide +kernel
theorem tested72506 : Done 72506 72508 := lane at72506
theorem at72508 : job kept 72508 = true := by decide +kernel
theorem tested72508 : Done 72508 72509 := one at72508
theorem at72509 : batch kept 72509 2 = true := by decide +kernel
theorem tested72509 : Done 72509 72511 := lane at72509
theorem at72511 : batch kept 72511 2 = true := by decide +kernel
theorem tested72511 : Done 72511 72513 := lane at72511
theorem at72513 : job kept 72513 = true := by decide +kernel
theorem tested72513 : Done 72513 72514 := one at72513
theorem at72514 : job kept 72514 = true := by decide +kernel
theorem tested72514 : Done 72514 72515 := one at72514
theorem at72515 : job kept 72515 = true := by decide +kernel
theorem tested72515 : Done 72515 72516 := one at72515
theorem at72516 : job kept 72516 = true := by decide +kernel
theorem tested72516 : Done 72516 72517 := one at72516
theorem at72517 : batch kept 72517 2 = true := by decide +kernel
theorem tested72517 : Done 72517 72519 := lane at72517
theorem at72519 : job kept 72519 = true := by decide +kernel
theorem tested72519 : Done 72519 72520 := one at72519
theorem at72520 : job kept 72520 = true := by decide +kernel
theorem tested72520 : Done 72520 72521 := one at72520
theorem at72521 : job kept 72521 = true := by decide +kernel
theorem tested72521 : Done 72521 72522 := one at72521
theorem at72522 : batch kept 72522 2 = true := by decide +kernel
theorem tested72522 : Done 72522 72524 := lane at72522
theorem at72524 : batch kept 72524 2 = true := by decide +kernel
theorem tested72524 : Done 72524 72526 := lane at72524
theorem at72526 : job kept 72526 = true := by decide +kernel
theorem tested72526 : Done 72526 72527 := one at72526
theorem at72527 : job kept 72527 = true := by decide +kernel
theorem tested72527 : Done 72527 72528 := one at72527
theorem at72528 : job kept 72528 = true := by decide +kernel
theorem tested72528 : Done 72528 72529 := one at72528
theorem at72529p0 : part 72529 0 = true := by decide +kernel
theorem at72529p1 : part 72529 1 = true := by decide +kernel
theorem at72529p2 : part 72529 2 = true := by decide +kernel
theorem at72529p3 : part 72529 3 = true := by decide +kernel
theorem tested72529 : Done 72529 72530 := one (join at72529p0 at72529p1 at72529p2 at72529p3)
theorem at72530 : batch kept 72530 2 = true := by decide +kernel
theorem tested72530 : Done 72530 72532 := lane at72530
theorem at72532 : job kept 72532 = true := by decide +kernel
theorem tested72532 : Done 72532 72533 := one at72532
theorem at72533 : batch kept 72533 2 = true := by decide +kernel
theorem tested72533 : Done 72533 72535 := lane at72533
theorem at72535 : job kept 72535 = true := by decide +kernel
theorem tested72535 : Done 72535 72536 := one at72535
theorem at72536 : job kept 72536 = true := by decide +kernel
theorem tested72536 : Done 72536 72537 := one at72536
theorem at72537 : job kept 72537 = true := by decide +kernel
theorem tested72537 : Done 72537 72538 := one at72537
theorem at72538 : batch kept 72538 2 = true := by decide +kernel
theorem tested72538 : Done 72538 72540 := lane at72538
theorem at72540 : job kept 72540 = true := by decide +kernel
theorem tested72540 : Done 72540 72541 := one at72540
theorem at72541 : batch kept 72541 2 = true := by decide +kernel
theorem tested72541 : Done 72541 72543 := lane at72541
theorem at72543 : job kept 72543 = true := by decide +kernel
theorem tested72543 : Done 72543 72544 := one at72543
theorem at72544 : job kept 72544 = true := by decide +kernel
theorem tested72544 : Done 72544 72545 := one at72544
theorem at72545 : job kept 72545 = true := by decide +kernel
theorem tested72545 : Done 72545 72546 := one at72545
theorem at72546 : job kept 72546 = true := by decide +kernel
theorem tested72546 : Done 72546 72547 := one at72546
theorem at72547 : batch kept 72547 2 = true := by decide +kernel
theorem tested72547 : Done 72547 72549 := lane at72547
theorem at72549 : job kept 72549 = true := by decide +kernel
theorem tested72549 : Done 72549 72550 := one at72549
theorem at72550 : job kept 72550 = true := by decide +kernel
theorem tested72550 : Done 72550 72551 := one at72550
theorem at72551 : batch kept 72551 2 = true := by decide +kernel
theorem tested72551 : Done 72551 72553 := lane at72551
theorem at72553 : job kept 72553 = true := by decide +kernel
theorem tested72553 : Done 72553 72554 := one at72553
theorem at72554 : batch kept 72554 2 = true := by decide +kernel
theorem tested72554 : Done 72554 72556 := lane at72554
theorem at72556p0 : part 72556 0 = true := by decide +kernel
theorem at72556p1 : part 72556 1 = true := by decide +kernel
theorem at72556p2 : part 72556 2 = true := by decide +kernel
theorem at72556p3 : part 72556 3 = true := by decide +kernel
theorem tested72556 : Done 72556 72557 := one (join at72556p0 at72556p1 at72556p2 at72556p3)
theorem at72557 : batch kept 72557 2 = true := by decide +kernel
theorem tested72557 : Done 72557 72559 := lane at72557
theorem at72559 : batch kept 72559 2 = true := by decide +kernel
theorem tested72559 : Done 72559 72561 := lane at72559
theorem at72561p0 : part 72561 0 = true := by decide +kernel
theorem at72561p1 : part 72561 1 = true := by decide +kernel
theorem at72561p2 : part 72561 2 = true := by decide +kernel
theorem at72561p3 : part 72561 3 = true := by decide +kernel
theorem tested72561 : Done 72561 72562 := one (join at72561p0 at72561p1 at72561p2 at72561p3)
theorem at72562 : batch kept 72562 2 = true := by decide +kernel
theorem tested72562 : Done 72562 72564 := lane at72562
theorem at72564p0 : part 72564 0 = true := by decide +kernel
theorem at72564p1 : part 72564 1 = true := by decide +kernel
theorem at72564p2 : part 72564 2 = true := by decide +kernel
theorem at72564p3 : part 72564 3 = true := by decide +kernel
theorem tested72564 : Done 72564 72565 := one (join at72564p0 at72564p1 at72564p2 at72564p3)
theorem at72565 : batch kept 72565 3 = true := by decide +kernel
theorem tested72565 : Done 72565 72568 := lane at72565
theorem at72568 : job kept 72568 = true := by decide +kernel
theorem tested72568 : Done 72568 72569 := one at72568
theorem at72569 : job kept 72569 = true := by decide +kernel
theorem tested72569 : Done 72569 72570 := one at72569
theorem at72570 : job kept 72570 = true := by decide +kernel
theorem tested72570 : Done 72570 72571 := one at72570
theorem at72571 : job kept 72571 = true := by decide +kernel
theorem tested72571 : Done 72571 72572 := one at72571
theorem at72572 : batch kept 72572 2 = true := by decide +kernel
theorem tested72572 : Done 72572 72574 := lane at72572
theorem at72574 : job kept 72574 = true := by decide +kernel
theorem tested72574 : Done 72574 72575 := one at72574
theorem at72575 : job kept 72575 = true := by decide +kernel
theorem tested72575 : Done 72575 72576 := one at72575
theorem at72576 : job kept 72576 = true := by decide +kernel
theorem tested72576 : Done 72576 72577 := one at72576
theorem at72577p0 : part 72577 0 = true := by decide +kernel
theorem at72577p1 : part 72577 1 = true := by decide +kernel
theorem at72577p2 : part 72577 2 = true := by decide +kernel
theorem at72577p3 : part 72577 3 = true := by decide +kernel
theorem tested72577 : Done 72577 72578 := one (join at72577p0 at72577p1 at72577p2 at72577p3)
theorem at72578 : batch kept 72578 2 = true := by decide +kernel
theorem tested72578 : Done 72578 72580 := lane at72578
theorem at72580 : job kept 72580 = true := by decide +kernel
theorem tested72580 : Done 72580 72581 := one at72580
theorem at72581 : batch kept 72581 2 = true := by decide +kernel
theorem tested72581 : Done 72581 72583 := lane at72581
theorem at72583 : batch kept 72583 2 = true := by decide +kernel
theorem tested72583 : Done 72583 72585 := lane at72583
theorem at72585 : job kept 72585 = true := by decide +kernel
theorem tested72585 : Done 72585 72586 := one at72585
theorem at72586 : job kept 72586 = true := by decide +kernel
theorem tested72586 : Done 72586 72587 := one at72586
theorem at72587 : batch kept 72587 2 = true := by decide +kernel
theorem tested72587 : Done 72587 72589 := lane at72587
theorem at72589 : job kept 72589 = true := by decide +kernel
theorem tested72589 : Done 72589 72590 := one at72589
theorem at72590 : batch kept 72590 2 = true := by decide +kernel
theorem tested72590 : Done 72590 72592 := lane at72590
theorem at72592 : job kept 72592 = true := by decide +kernel
theorem tested72592 : Done 72592 72593 := one at72592
theorem at72593 : batch kept 72593 2 = true := by decide +kernel
theorem tested72593 : Done 72593 72595 := lane at72593
theorem at72595 : job kept 72595 = true := by decide +kernel
theorem tested72595 : Done 72595 72596 := one at72595
theorem at72596 : batch kept 72596 2 = true := by decide +kernel
theorem tested72596 : Done 72596 72598 := lane at72596
theorem at72598 : job kept 72598 = true := by decide +kernel
theorem tested72598 : Done 72598 72599 := one at72598

theorem page72263 : Done 72263 72599 :=
  (pair (pair (pair (pair (pair (pair (pair tested72263 (pair tested72264 tested72265)) (pair (pair tested72266 tested72268) (pair tested72269 tested72271))) (pair (pair (pair tested72273 tested72274) (pair tested72275 tested72276)) (pair (pair tested72277 tested72280) (pair tested72281 tested72282)))) (pair (pair (pair tested72284 (pair tested72286 tested72287)) (pair (pair tested72289 tested72290) (pair tested72292 tested72293))) (pair (pair (pair tested72295 tested72296) (pair tested72297 tested72298)) (pair (pair tested72299 tested72301) (pair tested72304 tested72305))))) (pair (pair (pair (pair tested72306 (pair tested72308 tested72310)) (pair (pair tested72311 tested72312) (pair tested72313 tested72314))) (pair (pair (pair tested72316 tested72317) (pair tested72319 tested72320)) (pair (pair tested72321 tested72322) (pair tested72324 tested72325)))) (pair (pair (pair (pair tested72326 tested72328) (pair tested72329 tested72330)) (pair (pair tested72331 tested72333) (pair tested72334 tested72335))) (pair (pair (pair tested72336 tested72337) (pair tested72338 tested72340)) (pair (pair tested72341 tested72344) (pair tested72345 tested72346)))))) (pair (pair (pair (pair (pair tested72347 (pair tested72349 tested72351)) (pair (pair tested72352 tested72353) (pair tested72354 tested72355))) (pair (pair (pair tested72357 tested72358) (pair tested72359 tested72360)) (pair (pair tested72361 tested72362) (pair tested72364 tested72365)))) (pair (pair (pair tested72367 (pair tested72369 tested72370)) (pair (pair tested72371 tested72372) (pair tested72373 tested72375))) (pair (pair (pair tested72376 tested72377) (pair tested72379 tested72380)) (pair (pair tested72382 tested72383) (pair tested72384 tested72385))))) (pair (pair (pair (pair tested72386 (pair tested72388 tested72389)) (pair (pair tested72391 tested72393) (pair tested72394 tested72395))) (pair (pair (pair tested72396 tested72397) (pair tested72400 tested72401)) (pair (pair tested72402 tested72403) (pair tested72405 tested72406)))) (pair (pair (pair (pair tested72407 tested72409) (pair tested72410 tested72412)) (pair (pair tested72414 tested72415) (pair tested72417 tested72418))) (pair (pair (pair tested72420 tested72421) (pair tested72422 tested72424)) (pair (pair tested72425 tested72427) (pair tested72430 tested72431))))))) (pair (pair (pair (pair (pair (pair tested72433 (pair tested72434 tested72436)) (pair (pair tested72437 tested72439) (pair tested72441 tested72442))) (pair (pair (pair tested72443 tested72444) (pair tested72445 tested72447)) (pair (pair tested72448 tested72449) (pair tested72450 tested72451)))) (pair (pair (pair tested72452 (pair tested72454 tested72455)) (pair (pair tested72456 tested72457) (pair tested72458 tested72460))) (pair (pair (pair tested72461 tested72464) (pair tested72465 tested72466)) (pair (pair tested72467 tested72469) (pair tested72471 tested72472))))) (pair (pair (pair (pair tested72473 (pair tested72474 tested72475)) (pair (pair tested72477 tested72479) (pair tested72480 tested72481))) (pair (pair (pair tested72482 tested72484) (pair tested72485 tested72486)) (pair (pair tested72487 tested72489) (pair tested72490 tested72491)))) (pair (pair (pair (pair tested72493 tested72495) (pair tested72496 tested72497)) (pair (pair tested72499 tested72500) (pair tested72501 tested72502))) (pair (pair (pair tested72504 tested72505) (pair tested72506 tested72508)) (pair (pair tested72509 tested72511) (pair tested72513 tested72514)))))) (pair (pair (pair (pair (pair tested72515 (pair tested72516 tested72517)) (pair (pair tested72519 tested72520) (pair tested72521 tested72522))) (pair (pair (pair tested72524 tested72526) (pair tested72527 tested72528)) (pair (pair tested72529 tested72530) (pair tested72532 tested72533)))) (pair (pair (pair tested72535 (pair tested72536 tested72537)) (pair (pair tested72538 tested72540) (pair tested72541 tested72543))) (pair (pair (pair tested72544 tested72545) (pair tested72546 tested72547)) (pair (pair tested72549 tested72550) (pair tested72551 tested72553))))) (pair (pair (pair (pair tested72554 (pair tested72556 tested72557)) (pair (pair tested72559 tested72561) (pair tested72562 tested72564))) (pair (pair (pair tested72565 tested72568) (pair tested72569 tested72570)) (pair (pair tested72571 tested72572) (pair tested72574 tested72575)))) (pair (pair (pair (pair tested72576 tested72577) (pair tested72578 tested72580)) (pair (pair tested72581 tested72583) (pair tested72585 tested72586))) (pair (pair (pair tested72587 tested72589) (pair tested72590 tested72592)) (pair (pair tested72593 tested72595) (pair tested72596 tested72598))))))))

end A366724.Junco
#print axioms A366724.Junco.page72263
