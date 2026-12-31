import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at60287 : batch kept 60287 2 = true := by decide +kernel
theorem tested60287 : Done 60287 60289 := lane at60287
theorem at60289p0 : part 60289 0 = true := by decide +kernel
theorem at60289p1 : part 60289 1 = true := by decide +kernel
theorem at60289p2 : part 60289 2 = true := by decide +kernel
theorem at60289p3 : part 60289 3 = true := by decide +kernel
theorem tested60289 : Done 60289 60290 := one (join at60289p0 at60289p1 at60289p2 at60289p3)
theorem at60290 : batch kept 60290 2 = true := by decide +kernel
theorem tested60290 : Done 60290 60292 := lane at60290
theorem at60292p0 : part 60292 0 = true := by decide +kernel
theorem at60292p1 : part 60292 1 = true := by decide +kernel
theorem at60292p2 : part 60292 2 = true := by decide +kernel
theorem at60292p3 : part 60292 3 = true := by decide +kernel
theorem tested60292 : Done 60292 60293 := one (join at60292p0 at60292p1 at60292p2 at60292p3)
theorem at60293 : batch kept 60293 2 = true := by decide +kernel
theorem tested60293 : Done 60293 60295 := lane at60293
theorem at60295 : batch kept 60295 2 = true := by decide +kernel
theorem tested60295 : Done 60295 60297 := lane at60295
theorem at60297 : job kept 60297 = true := by decide +kernel
theorem tested60297 : Done 60297 60298 := one at60297
theorem at60298 : job kept 60298 = true := by decide +kernel
theorem tested60298 : Done 60298 60299 := one at60298
theorem at60299 : job kept 60299 = true := by decide +kernel
theorem tested60299 : Done 60299 60300 := one at60299
theorem at60300 : job kept 60300 = true := by decide +kernel
theorem tested60300 : Done 60300 60301 := one at60300
theorem at60301 : batch kept 60301 2 = true := by decide +kernel
theorem tested60301 : Done 60301 60303 := lane at60301
theorem at60303 : job kept 60303 = true := by decide +kernel
theorem tested60303 : Done 60303 60304 := one at60303
theorem at60304p0 : part 60304 0 = true := by decide +kernel
theorem at60304p1 : part 60304 1 = true := by decide +kernel
theorem at60304p2 : part 60304 2 = true := by decide +kernel
theorem at60304p3 : part 60304 3 = true := by decide +kernel
theorem tested60304 : Done 60304 60305 := one (join at60304p0 at60304p1 at60304p2 at60304p3)
theorem at60305 : job kept 60305 = true := by decide +kernel
theorem tested60305 : Done 60305 60306 := one at60305
theorem at60306 : job kept 60306 = true := by decide +kernel
theorem tested60306 : Done 60306 60307 := one at60306
theorem at60307 : batch kept 60307 2 = true := by decide +kernel
theorem tested60307 : Done 60307 60309 := lane at60307
theorem at60309 : job kept 60309 = true := by decide +kernel
theorem tested60309 : Done 60309 60310 := one at60309
theorem at60310 : job kept 60310 = true := by decide +kernel
theorem tested60310 : Done 60310 60311 := one at60310
theorem at60311 : batch kept 60311 2 = true := by decide +kernel
theorem tested60311 : Done 60311 60313 := lane at60311
theorem at60313p0 : part 60313 0 = true := by decide +kernel
theorem at60313p1 : part 60313 1 = true := by decide +kernel
theorem at60313p2 : part 60313 2 = true := by decide +kernel
theorem at60313p3 : part 60313 3 = true := by decide +kernel
theorem tested60313 : Done 60313 60314 := one (join at60313p0 at60313p1 at60313p2 at60313p3)
theorem at60314 : batch kept 60314 2 = true := by decide +kernel
theorem tested60314 : Done 60314 60316 := lane at60314
theorem at60316p0 : part 60316 0 = true := by decide +kernel
theorem at60316p1 : part 60316 1 = true := by decide +kernel
theorem at60316p2 : part 60316 2 = true := by decide +kernel
theorem at60316p3 : part 60316 3 = true := by decide +kernel
theorem tested60316 : Done 60316 60317 := one (join at60316p0 at60316p1 at60316p2 at60316p3)
theorem at60317 : batch kept 60317 2 = true := by decide +kernel
theorem tested60317 : Done 60317 60319 := lane at60317
theorem at60319 : job kept 60319 = true := by decide +kernel
theorem tested60319 : Done 60319 60320 := one at60319
theorem at60320 : job kept 60320 = true := by decide +kernel
theorem tested60320 : Done 60320 60321 := one at60320
theorem at60321p0 : part 60321 0 = true := by decide +kernel
theorem at60321p1 : part 60321 1 = true := by decide +kernel
theorem at60321p2 : part 60321 2 = true := by decide +kernel
theorem at60321p3 : part 60321 3 = true := by decide +kernel
theorem tested60321 : Done 60321 60322 := one (join at60321p0 at60321p1 at60321p2 at60321p3)
theorem at60322 : batch kept 60322 2 = true := by decide +kernel
theorem tested60322 : Done 60322 60324 := lane at60322
theorem at60324 : job kept 60324 = true := by decide +kernel
theorem tested60324 : Done 60324 60325 := one at60324
theorem at60325 : job kept 60325 = true := by decide +kernel
theorem tested60325 : Done 60325 60326 := one at60325
theorem at60326 : batch kept 60326 2 = true := by decide +kernel
theorem tested60326 : Done 60326 60328 := lane at60326
theorem at60328 : job kept 60328 = true := by decide +kernel
theorem tested60328 : Done 60328 60329 := one at60328
theorem at60329 : job kept 60329 = true := by decide +kernel
theorem tested60329 : Done 60329 60330 := one at60329
theorem at60330 : job kept 60330 = true := by decide +kernel
theorem tested60330 : Done 60330 60331 := one at60330
theorem at60331 : job kept 60331 = true := by decide +kernel
theorem tested60331 : Done 60331 60332 := one at60331
theorem at60332 : batch kept 60332 2 = true := by decide +kernel
theorem tested60332 : Done 60332 60334 := lane at60332
theorem at60334p0 : part 60334 0 = true := by decide +kernel
theorem at60334p1 : part 60334 1 = true := by decide +kernel
theorem at60334p2 : part 60334 2 = true := by decide +kernel
theorem at60334p3 : part 60334 3 = true := by decide +kernel
theorem tested60334 : Done 60334 60335 := one (join at60334p0 at60334p1 at60334p2 at60334p3)
theorem at60335 : job kept 60335 = true := by decide +kernel
theorem tested60335 : Done 60335 60336 := one at60335
theorem at60336 : job kept 60336 = true := by decide +kernel
theorem tested60336 : Done 60336 60337 := one at60336
theorem at60337 : job kept 60337 = true := by decide +kernel
theorem tested60337 : Done 60337 60338 := one at60337
theorem at60338 : batch kept 60338 2 = true := by decide +kernel
theorem tested60338 : Done 60338 60340 := lane at60338
theorem at60340p0 : part 60340 0 = true := by decide +kernel
theorem at60340p1 : part 60340 1 = true := by decide +kernel
theorem at60340p2 : part 60340 2 = true := by decide +kernel
theorem at60340p3 : part 60340 3 = true := by decide +kernel
theorem tested60340 : Done 60340 60341 := one (join at60340p0 at60340p1 at60340p2 at60340p3)
theorem at60341 : job kept 60341 = true := by decide +kernel
theorem tested60341 : Done 60341 60342 := one at60341
theorem at60342 : job kept 60342 = true := by decide +kernel
theorem tested60342 : Done 60342 60343 := one at60342
theorem at60343 : batch kept 60343 2 = true := by decide +kernel
theorem tested60343 : Done 60343 60345 := lane at60343
theorem at60345 : job kept 60345 = true := by decide +kernel
theorem tested60345 : Done 60345 60346 := one at60345
theorem at60346p0 : part 60346 0 = true := by decide +kernel
theorem at60346p1 : part 60346 1 = true := by decide +kernel
theorem at60346p2 : part 60346 2 = true := by decide +kernel
theorem at60346p3 : part 60346 3 = true := by decide +kernel
theorem tested60346 : Done 60346 60347 := one (join at60346p0 at60346p1 at60346p2 at60346p3)
theorem at60347 : job kept 60347 = true := by decide +kernel
theorem tested60347 : Done 60347 60348 := one at60347
theorem at60348 : job kept 60348 = true := by decide +kernel
theorem tested60348 : Done 60348 60349 := one at60348
theorem at60349 : job kept 60349 = true := by decide +kernel
theorem tested60349 : Done 60349 60350 := one at60349
theorem at60350 : batch kept 60350 2 = true := by decide +kernel
theorem tested60350 : Done 60350 60352 := lane at60350
theorem at60352 : job kept 60352 = true := by decide +kernel
theorem tested60352 : Done 60352 60353 := one at60352
theorem at60353 : job kept 60353 = true := by decide +kernel
theorem tested60353 : Done 60353 60354 := one at60353
theorem at60354 : job kept 60354 = true := by decide +kernel
theorem tested60354 : Done 60354 60355 := one at60354
theorem at60355 : job kept 60355 = true := by decide +kernel
theorem tested60355 : Done 60355 60356 := one at60355
theorem at60356 : batch kept 60356 2 = true := by decide +kernel
theorem tested60356 : Done 60356 60358 := lane at60356
theorem at60358 : batch kept 60358 2 = true := by decide +kernel
theorem tested60358 : Done 60358 60360 := lane at60358
theorem at60360 : job kept 60360 = true := by decide +kernel
theorem tested60360 : Done 60360 60361 := one at60360
theorem at60361p0 : part 60361 0 = true := by decide +kernel
theorem at60361p1 : part 60361 1 = true := by decide +kernel
theorem at60361p2 : part 60361 2 = true := by decide +kernel
theorem at60361p3 : part 60361 3 = true := by decide +kernel
theorem tested60361 : Done 60361 60362 := one (join at60361p0 at60361p1 at60361p2 at60361p3)
theorem at60362 : batch kept 60362 2 = true := by decide +kernel
theorem tested60362 : Done 60362 60364 := lane at60362
theorem at60364p0 : part 60364 0 = true := by decide +kernel
theorem at60364p1 : part 60364 1 = true := by decide +kernel
theorem at60364p2 : part 60364 2 = true := by decide +kernel
theorem at60364p3 : part 60364 3 = true := by decide +kernel
theorem tested60364 : Done 60364 60365 := one (join at60364p0 at60364p1 at60364p2 at60364p3)
theorem at60365 : batch kept 60365 2 = true := by decide +kernel
theorem tested60365 : Done 60365 60367 := lane at60365
theorem at60367 : batch kept 60367 2 = true := by decide +kernel
theorem tested60367 : Done 60367 60369 := lane at60367
theorem at60369p0 : part 60369 0 = true := by decide +kernel
theorem at60369p1 : part 60369 1 = true := by decide +kernel
theorem at60369p2 : part 60369 2 = true := by decide +kernel
theorem at60369p3 : part 60369 3 = true := by decide +kernel
theorem tested60369 : Done 60369 60370 := one (join at60369p0 at60369p1 at60369p2 at60369p3)
theorem at60370 : job kept 60370 = true := by decide +kernel
theorem tested60370 : Done 60370 60371 := one at60370
theorem at60371 : batch kept 60371 2 = true := by decide +kernel
theorem tested60371 : Done 60371 60373 := lane at60371
theorem at60373 : batch kept 60373 2 = true := by decide +kernel
theorem tested60373 : Done 60373 60375 := lane at60373
theorem at60375 : job kept 60375 = true := by decide +kernel
theorem tested60375 : Done 60375 60376 := one at60375
theorem at60376p0 : part 60376 0 = true := by decide +kernel
theorem at60376p1 : part 60376 1 = true := by decide +kernel
theorem at60376p2 : part 60376 2 = true := by decide +kernel
theorem at60376p3 : part 60376 3 = true := by decide +kernel
theorem tested60376 : Done 60376 60377 := one (join at60376p0 at60376p1 at60376p2 at60376p3)
theorem at60377 : batch kept 60377 2 = true := by decide +kernel
theorem tested60377 : Done 60377 60379 := lane at60377
theorem at60379 : job kept 60379 = true := by decide +kernel
theorem tested60379 : Done 60379 60380 := one at60379
theorem at60380 : batch kept 60380 2 = true := by decide +kernel
theorem tested60380 : Done 60380 60382 := lane at60380
theorem at60382 : batch kept 60382 2 = true := by decide +kernel
theorem tested60382 : Done 60382 60384 := lane at60382
theorem at60384 : job kept 60384 = true := by decide +kernel
theorem tested60384 : Done 60384 60385 := one at60384
theorem at60385p0 : part 60385 0 = true := by decide +kernel
theorem at60385p1 : part 60385 1 = true := by decide +kernel
theorem at60385p2 : part 60385 2 = true := by decide +kernel
theorem at60385p3 : part 60385 3 = true := by decide +kernel
theorem tested60385 : Done 60385 60386 := one (join at60385p0 at60385p1 at60385p2 at60385p3)
theorem at60386 : batch kept 60386 2 = true := by decide +kernel
theorem tested60386 : Done 60386 60388 := lane at60386
theorem at60388p0 : part 60388 0 = true := by decide +kernel
theorem at60388p1 : part 60388 1 = true := by decide +kernel
theorem at60388p2 : part 60388 2 = true := by decide +kernel
theorem at60388p3 : part 60388 3 = true := by decide +kernel
theorem tested60388 : Done 60388 60389 := one (join at60388p0 at60388p1 at60388p2 at60388p3)
theorem at60389 : job kept 60389 = true := by decide +kernel
theorem tested60389 : Done 60389 60390 := one at60389
theorem at60390 : job kept 60390 = true := by decide +kernel
theorem tested60390 : Done 60390 60391 := one at60390
theorem at60391 : job kept 60391 = true := by decide +kernel
theorem tested60391 : Done 60391 60392 := one at60391
theorem at60392 : job kept 60392 = true := by decide +kernel
theorem tested60392 : Done 60392 60393 := one at60392
theorem at60393 : job kept 60393 = true := by decide +kernel
theorem tested60393 : Done 60393 60394 := one at60393
theorem at60394 : job kept 60394 = true := by decide +kernel
theorem tested60394 : Done 60394 60395 := one at60394
theorem at60395 : job kept 60395 = true := by decide +kernel
theorem tested60395 : Done 60395 60396 := one at60395
theorem at60396 : job kept 60396 = true := by decide +kernel
theorem tested60396 : Done 60396 60397 := one at60396
theorem at60397 : batch kept 60397 2 = true := by decide +kernel
theorem tested60397 : Done 60397 60399 := lane at60397
theorem at60399 : job kept 60399 = true := by decide +kernel
theorem tested60399 : Done 60399 60400 := one at60399
theorem at60400 : job kept 60400 = true := by decide +kernel
theorem tested60400 : Done 60400 60401 := one at60400
theorem at60401 : job kept 60401 = true := by decide +kernel
theorem tested60401 : Done 60401 60402 := one at60401
theorem at60402 : job kept 60402 = true := by decide +kernel
theorem tested60402 : Done 60402 60403 := one at60402
theorem at60403 : job kept 60403 = true := by decide +kernel
theorem tested60403 : Done 60403 60404 := one at60403
theorem at60404 : job kept 60404 = true := by decide +kernel
theorem tested60404 : Done 60404 60405 := one at60404
theorem at60405 : job kept 60405 = true := by decide +kernel
theorem tested60405 : Done 60405 60406 := one at60405
theorem at60406 : job kept 60406 = true := by decide +kernel
theorem tested60406 : Done 60406 60407 := one at60406
theorem at60407 : batch kept 60407 2 = true := by decide +kernel
theorem tested60407 : Done 60407 60409 := lane at60407
theorem at60409p0 : part 60409 0 = true := by decide +kernel
theorem at60409p1 : part 60409 1 = true := by decide +kernel
theorem at60409p2 : part 60409 2 = true := by decide +kernel
theorem at60409p3 : part 60409 3 = true := by decide +kernel
theorem tested60409 : Done 60409 60410 := one (join at60409p0 at60409p1 at60409p2 at60409p3)
theorem at60410 : batch kept 60410 2 = true := by decide +kernel
theorem tested60410 : Done 60410 60412 := lane at60410
theorem at60412 : job kept 60412 = true := by decide +kernel
theorem tested60412 : Done 60412 60413 := one at60412
theorem at60413 : job kept 60413 = true := by decide +kernel
theorem tested60413 : Done 60413 60414 := one at60413
theorem at60414 : job kept 60414 = true := by decide +kernel
theorem tested60414 : Done 60414 60415 := one at60414
theorem at60415 : job kept 60415 = true := by decide +kernel
theorem tested60415 : Done 60415 60416 := one at60415
theorem at60416 : job kept 60416 = true := by decide +kernel
theorem tested60416 : Done 60416 60417 := one at60416
theorem at60417 : job kept 60417 = true := by decide +kernel
theorem tested60417 : Done 60417 60418 := one at60417
theorem at60418 : job kept 60418 = true := by decide +kernel
theorem tested60418 : Done 60418 60419 := one at60418
theorem at60419 : job kept 60419 = true := by decide +kernel
theorem tested60419 : Done 60419 60420 := one at60419
theorem at60420 : job kept 60420 = true := by decide +kernel
theorem tested60420 : Done 60420 60421 := one at60420
theorem at60421 : batch kept 60421 2 = true := by decide +kernel
theorem tested60421 : Done 60421 60423 := lane at60421
theorem at60423 : job kept 60423 = true := by decide +kernel
theorem tested60423 : Done 60423 60424 := one at60423
theorem at60424p0 : part 60424 0 = true := by decide +kernel
theorem at60424p1 : part 60424 1 = true := by decide +kernel
theorem at60424p2 : part 60424 2 = true := by decide +kernel
theorem at60424p3 : part 60424 3 = true := by decide +kernel
theorem tested60424 : Done 60424 60425 := one (join at60424p0 at60424p1 at60424p2 at60424p3)
theorem at60425 : job kept 60425 = true := by decide +kernel
theorem tested60425 : Done 60425 60426 := one at60425
theorem at60426 : job kept 60426 = true := by decide +kernel
theorem tested60426 : Done 60426 60427 := one at60426
theorem at60427 : batch kept 60427 3 = true := by decide +kernel
theorem tested60427 : Done 60427 60430 := lane at60427
theorem at60430 : job kept 60430 = true := by decide +kernel
theorem tested60430 : Done 60430 60431 := one at60430
theorem at60431 : job kept 60431 = true := by decide +kernel
theorem tested60431 : Done 60431 60432 := one at60431
theorem at60432 : job kept 60432 = true := by decide +kernel
theorem tested60432 : Done 60432 60433 := one at60432
theorem at60433p0 : part 60433 0 = true := by decide +kernel
theorem at60433p1 : part 60433 1 = true := by decide +kernel
theorem at60433p2 : part 60433 2 = true := by decide +kernel
theorem at60433p3 : part 60433 3 = true := by decide +kernel
theorem tested60433 : Done 60433 60434 := one (join at60433p0 at60433p1 at60433p2 at60433p3)
theorem at60434 : batch kept 60434 2 = true := by decide +kernel
theorem tested60434 : Done 60434 60436 := lane at60434
theorem at60436p0 : part 60436 0 = true := by decide +kernel
theorem at60436p1 : part 60436 1 = true := by decide +kernel
theorem at60436p2 : part 60436 2 = true := by decide +kernel
theorem at60436p3 : part 60436 3 = true := by decide +kernel
theorem tested60436 : Done 60436 60437 := one (join at60436p0 at60436p1 at60436p2 at60436p3)
theorem at60437 : batch kept 60437 2 = true := by decide +kernel
theorem tested60437 : Done 60437 60439 := lane at60437
theorem at60439 : job kept 60439 = true := by decide +kernel
theorem tested60439 : Done 60439 60440 := one at60439
theorem at60440 : job kept 60440 = true := by decide +kernel
theorem tested60440 : Done 60440 60441 := one at60440
theorem at60441p0 : part 60441 0 = true := by decide +kernel
theorem at60441p1 : part 60441 1 = true := by decide +kernel
theorem at60441p2 : part 60441 2 = true := by decide +kernel
theorem at60441p3 : part 60441 3 = true := by decide +kernel
theorem tested60441 : Done 60441 60442 := one (join at60441p0 at60441p1 at60441p2 at60441p3)
theorem at60442 : batch kept 60442 2 = true := by decide +kernel
theorem tested60442 : Done 60442 60444 := lane at60442
theorem at60444 : job kept 60444 = true := by decide +kernel
theorem tested60444 : Done 60444 60445 := one at60444
theorem at60445 : job kept 60445 = true := by decide +kernel
theorem tested60445 : Done 60445 60446 := one at60445
theorem at60446 : batch kept 60446 2 = true := by decide +kernel
theorem tested60446 : Done 60446 60448 := lane at60446
theorem at60448 : job kept 60448 = true := by decide +kernel
theorem tested60448 : Done 60448 60449 := one at60448
theorem at60449 : job kept 60449 = true := by decide +kernel
theorem tested60449 : Done 60449 60450 := one at60449
theorem at60450 : job kept 60450 = true := by decide +kernel
theorem tested60450 : Done 60450 60451 := one at60450
theorem at60451 : job kept 60451 = true := by decide +kernel
theorem tested60451 : Done 60451 60452 := one at60451
theorem at60452 : batch kept 60452 2 = true := by decide +kernel
theorem tested60452 : Done 60452 60454 := lane at60452
theorem at60454p0 : part 60454 0 = true := by decide +kernel
theorem at60454p1 : part 60454 1 = true := by decide +kernel
theorem at60454p2 : part 60454 2 = true := by decide +kernel
theorem at60454p3 : part 60454 3 = true := by decide +kernel
theorem tested60454 : Done 60454 60455 := one (join at60454p0 at60454p1 at60454p2 at60454p3)
theorem at60455 : job kept 60455 = true := by decide +kernel
theorem tested60455 : Done 60455 60456 := one at60455
theorem at60456 : job kept 60456 = true := by decide +kernel
theorem tested60456 : Done 60456 60457 := one at60456
theorem at60457 : job kept 60457 = true := by decide +kernel
theorem tested60457 : Done 60457 60458 := one at60457
theorem at60458 : batch kept 60458 2 = true := by decide +kernel
theorem tested60458 : Done 60458 60460 := lane at60458
theorem at60460p0 : part 60460 0 = true := by decide +kernel
theorem at60460p1 : part 60460 1 = true := by decide +kernel
theorem at60460p2 : part 60460 2 = true := by decide +kernel
theorem at60460p3 : part 60460 3 = true := by decide +kernel
theorem tested60460 : Done 60460 60461 := one (join at60460p0 at60460p1 at60460p2 at60460p3)
theorem at60461 : batch kept 60461 2 = true := by decide +kernel
theorem tested60461 : Done 60461 60463 := lane at60461
theorem at60463 : batch kept 60463 2 = true := by decide +kernel
theorem tested60463 : Done 60463 60465 := lane at60463
theorem at60465p0 : part 60465 0 = true := by decide +kernel
theorem at60465p1 : part 60465 1 = true := by decide +kernel
theorem at60465p2 : part 60465 2 = true := by decide +kernel
theorem at60465p3 : part 60465 3 = true := by decide +kernel
theorem tested60465 : Done 60465 60466 := one (join at60465p0 at60465p1 at60465p2 at60465p3)
theorem at60466 : job kept 60466 = true := by decide +kernel
theorem tested60466 : Done 60466 60467 := one at60466
theorem at60467 : job kept 60467 = true := by decide +kernel
theorem tested60467 : Done 60467 60468 := one at60467
theorem at60468 : job kept 60468 = true := by decide +kernel
theorem tested60468 : Done 60468 60469 := one at60468
theorem at60469 : batch kept 60469 2 = true := by decide +kernel
theorem tested60469 : Done 60469 60471 := lane at60469
theorem at60471 : job kept 60471 = true := by decide +kernel
theorem tested60471 : Done 60471 60472 := one at60471
theorem at60472 : job kept 60472 = true := by decide +kernel
theorem tested60472 : Done 60472 60473 := one at60472
theorem at60473 : job kept 60473 = true := by decide +kernel
theorem tested60473 : Done 60473 60474 := one at60473
theorem at60474 : job kept 60474 = true := by decide +kernel
theorem tested60474 : Done 60474 60475 := one at60474
theorem at60475 : job kept 60475 = true := by decide +kernel
theorem tested60475 : Done 60475 60476 := one at60475
theorem at60476 : batch kept 60476 2 = true := by decide +kernel
theorem tested60476 : Done 60476 60478 := lane at60476
theorem at60478 : job kept 60478 = true := by decide +kernel
theorem tested60478 : Done 60478 60479 := one at60478
theorem at60479 : job kept 60479 = true := by decide +kernel
theorem tested60479 : Done 60479 60480 := one at60479
theorem at60480 : job kept 60480 = true := by decide +kernel
theorem tested60480 : Done 60480 60481 := one at60480
theorem at60481p0 : part 60481 0 = true := by decide +kernel
theorem at60481p1 : part 60481 1 = true := by decide +kernel
theorem at60481p2 : part 60481 2 = true := by decide +kernel
theorem at60481p3 : part 60481 3 = true := by decide +kernel
theorem tested60481 : Done 60481 60482 := one (join at60481p0 at60481p1 at60481p2 at60481p3)
theorem at60482 : batch kept 60482 2 = true := by decide +kernel
theorem tested60482 : Done 60482 60484 := lane at60482
theorem at60484p0 : part 60484 0 = true := by decide +kernel
theorem at60484p1 : part 60484 1 = true := by decide +kernel
theorem at60484p2 : part 60484 2 = true := by decide +kernel
theorem at60484p3 : part 60484 3 = true := by decide +kernel
theorem tested60484 : Done 60484 60485 := one (join at60484p0 at60484p1 at60484p2 at60484p3)
theorem at60485 : job kept 60485 = true := by decide +kernel
theorem tested60485 : Done 60485 60486 := one at60485
theorem at60486 : job kept 60486 = true := by decide +kernel
theorem tested60486 : Done 60486 60487 := one at60486
theorem at60487 : batch kept 60487 2 = true := by decide +kernel
theorem tested60487 : Done 60487 60489 := lane at60487
theorem at60489p0 : part 60489 0 = true := by decide +kernel
theorem at60489p1 : part 60489 1 = true := by decide +kernel
theorem at60489p2 : part 60489 2 = true := by decide +kernel
theorem at60489p3 : part 60489 3 = true := by decide +kernel
theorem tested60489 : Done 60489 60490 := one (join at60489p0 at60489p1 at60489p2 at60489p3)
theorem at60490 : job kept 60490 = true := by decide +kernel
theorem tested60490 : Done 60490 60491 := one at60490
theorem at60491 : batch kept 60491 2 = true := by decide +kernel
theorem tested60491 : Done 60491 60493 := lane at60491
theorem at60493 : batch kept 60493 2 = true := by decide +kernel
theorem tested60493 : Done 60493 60495 := lane at60493
theorem at60495 : job kept 60495 = true := by decide +kernel
theorem tested60495 : Done 60495 60496 := one at60495
theorem at60496p0 : part 60496 0 = true := by decide +kernel
theorem at60496p1 : part 60496 1 = true := by decide +kernel
theorem at60496p2 : part 60496 2 = true := by decide +kernel
theorem at60496p3 : part 60496 3 = true := by decide +kernel
theorem tested60496 : Done 60496 60497 := one (join at60496p0 at60496p1 at60496p2 at60496p3)
theorem at60497 : batch kept 60497 2 = true := by decide +kernel
theorem tested60497 : Done 60497 60499 := lane at60497
theorem at60499 : job kept 60499 = true := by decide +kernel
theorem tested60499 : Done 60499 60500 := one at60499
theorem at60500 : batch kept 60500 2 = true := by decide +kernel
theorem tested60500 : Done 60500 60502 := lane at60500
theorem at60502 : job kept 60502 = true := by decide +kernel
theorem tested60502 : Done 60502 60503 := one at60502
theorem at60503 : job kept 60503 = true := by decide +kernel
theorem tested60503 : Done 60503 60504 := one at60503
theorem at60504 : job kept 60504 = true := by decide +kernel
theorem tested60504 : Done 60504 60505 := one at60504
theorem at60505p0 : part 60505 0 = true := by decide +kernel
theorem at60505p1 : part 60505 1 = true := by decide +kernel
theorem at60505p2 : part 60505 2 = true := by decide +kernel
theorem at60505p3 : part 60505 3 = true := by decide +kernel
theorem tested60505 : Done 60505 60506 := one (join at60505p0 at60505p1 at60505p2 at60505p3)
theorem at60506 : batch kept 60506 2 = true := by decide +kernel
theorem tested60506 : Done 60506 60508 := lane at60506
theorem at60508 : job kept 60508 = true := by decide +kernel
theorem tested60508 : Done 60508 60509 := one at60508
theorem at60509 : job kept 60509 = true := by decide +kernel
theorem tested60509 : Done 60509 60510 := one at60509
theorem at60510 : job kept 60510 = true := by decide +kernel
theorem tested60510 : Done 60510 60511 := one at60510
theorem at60511 : batch kept 60511 2 = true := by decide +kernel
theorem tested60511 : Done 60511 60513 := lane at60511
theorem at60513 : job kept 60513 = true := by decide +kernel
theorem tested60513 : Done 60513 60514 := one at60513
theorem at60514p0 : part 60514 0 = true := by decide +kernel
theorem at60514p1 : part 60514 1 = true := by decide +kernel
theorem at60514p2 : part 60514 2 = true := by decide +kernel
theorem at60514p3 : part 60514 3 = true := by decide +kernel
theorem tested60514 : Done 60514 60515 := one (join at60514p0 at60514p1 at60514p2 at60514p3)
theorem at60515 : job kept 60515 = true := by decide +kernel
theorem tested60515 : Done 60515 60516 := one at60515
theorem at60516p0 : part 60516 0 = true := by decide +kernel
theorem at60516p1 : part 60516 1 = true := by decide +kernel
theorem at60516p2 : part 60516 2 = true := by decide +kernel
theorem at60516p3 : part 60516 3 = true := by decide +kernel
theorem tested60516 : Done 60516 60517 := one (join at60516p0 at60516p1 at60516p2 at60516p3)
theorem at60517 : batch kept 60517 2 = true := by decide +kernel
theorem tested60517 : Done 60517 60519 := lane at60517
theorem at60519 : job kept 60519 = true := by decide +kernel
theorem tested60519 : Done 60519 60520 := one at60519
theorem at60520 : job kept 60520 = true := by decide +kernel
theorem tested60520 : Done 60520 60521 := one at60520
theorem at60521 : job kept 60521 = true := by decide +kernel
theorem tested60521 : Done 60521 60522 := one at60521
theorem at60522 : job kept 60522 = true := by decide +kernel
theorem tested60522 : Done 60522 60523 := one at60522
theorem at60523 : job kept 60523 = true := by decide +kernel
theorem tested60523 : Done 60523 60524 := one at60523
theorem at60524 : batch kept 60524 2 = true := by decide +kernel
theorem tested60524 : Done 60524 60526 := lane at60524
theorem at60526 : job kept 60526 = true := by decide +kernel
theorem tested60526 : Done 60526 60527 := one at60526
theorem at60527 : job kept 60527 = true := by decide +kernel
theorem tested60527 : Done 60527 60528 := one at60527
theorem at60528 : job kept 60528 = true := by decide +kernel
theorem tested60528 : Done 60528 60529 := one at60528
theorem at60529p0 : part 60529 0 = true := by decide +kernel
theorem at60529p1 : part 60529 1 = true := by decide +kernel
theorem at60529p2 : part 60529 2 = true := by decide +kernel
theorem at60529p3 : part 60529 3 = true := by decide +kernel
theorem tested60529 : Done 60529 60530 := one (join at60529p0 at60529p1 at60529p2 at60529p3)
theorem at60530 : job kept 60530 = true := by decide +kernel
theorem tested60530 : Done 60530 60531 := one at60530
theorem at60531 : job kept 60531 = true := by decide +kernel
theorem tested60531 : Done 60531 60532 := one at60531
theorem at60532 : job kept 60532 = true := by decide +kernel
theorem tested60532 : Done 60532 60533 := one at60532
theorem at60533 : batch kept 60533 2 = true := by decide +kernel
theorem tested60533 : Done 60533 60535 := lane at60533
theorem at60535 : job kept 60535 = true := by decide +kernel
theorem tested60535 : Done 60535 60536 := one at60535
theorem at60536 : job kept 60536 = true := by decide +kernel
theorem tested60536 : Done 60536 60537 := one at60536
theorem at60537 : job kept 60537 = true := by decide +kernel
theorem tested60537 : Done 60537 60538 := one at60537
theorem at60538 : job kept 60538 = true := by decide +kernel
theorem tested60538 : Done 60538 60539 := one at60538
theorem at60539 : job kept 60539 = true := by decide +kernel
theorem tested60539 : Done 60539 60540 := one at60539
theorem at60540 : job kept 60540 = true := by decide +kernel
theorem tested60540 : Done 60540 60541 := one at60540
theorem at60541 : job kept 60541 = true := by decide +kernel
theorem tested60541 : Done 60541 60542 := one at60541
theorem at60542 : batch kept 60542 2 = true := by decide +kernel
theorem tested60542 : Done 60542 60544 := lane at60542
theorem at60544p0 : part 60544 0 = true := by decide +kernel
theorem at60544p1 : part 60544 1 = true := by decide +kernel
theorem at60544p2 : part 60544 2 = true := by decide +kernel
theorem at60544p3 : part 60544 3 = true := by decide +kernel
theorem tested60544 : Done 60544 60545 := one (join at60544p0 at60544p1 at60544p2 at60544p3)
theorem at60545 : job kept 60545 = true := by decide +kernel
theorem tested60545 : Done 60545 60546 := one at60545
theorem at60546 : job kept 60546 = true := by decide +kernel
theorem tested60546 : Done 60546 60547 := one at60546

theorem page60287 : Done 60287 60547 :=
  (pair (pair (pair (pair (pair (pair (pair tested60287 (pair tested60289 tested60290)) (pair tested60292 (pair tested60293 tested60295))) (pair (pair tested60297 (pair tested60298 tested60299)) (pair tested60300 (pair tested60301 tested60303)))) (pair (pair (pair tested60304 (pair tested60305 tested60306)) (pair tested60307 (pair tested60309 tested60310))) (pair (pair tested60311 (pair tested60313 tested60314)) (pair (pair tested60316 tested60317) (pair tested60319 tested60320))))) (pair (pair (pair (pair tested60321 (pair tested60322 tested60324)) (pair tested60325 (pair tested60326 tested60328))) (pair (pair tested60329 (pair tested60330 tested60331)) (pair (pair tested60332 tested60334) (pair tested60335 tested60336)))) (pair (pair (pair tested60337 (pair tested60338 tested60340)) (pair tested60341 (pair tested60342 tested60343))) (pair (pair tested60345 (pair tested60346 tested60347)) (pair (pair tested60348 tested60349) (pair tested60350 tested60352)))))) (pair (pair (pair (pair (pair tested60353 (pair tested60354 tested60355)) (pair tested60356 (pair tested60358 tested60360))) (pair (pair tested60361 (pair tested60362 tested60364)) (pair (pair tested60365 tested60367) (pair tested60369 tested60370)))) (pair (pair (pair tested60371 (pair tested60373 tested60375)) (pair tested60376 (pair tested60377 tested60379))) (pair (pair tested60380 (pair tested60382 tested60384)) (pair (pair tested60385 tested60386) (pair tested60388 tested60389))))) (pair (pair (pair (pair tested60390 (pair tested60391 tested60392)) (pair tested60393 (pair tested60394 tested60395))) (pair (pair tested60396 (pair tested60397 tested60399)) (pair (pair tested60400 tested60401) (pair tested60402 tested60403)))) (pair (pair (pair tested60404 (pair tested60405 tested60406)) (pair tested60407 (pair tested60409 tested60410))) (pair (pair tested60412 (pair tested60413 tested60414)) (pair (pair tested60415 tested60416) (pair tested60417 tested60418))))))) (pair (pair (pair (pair (pair (pair tested60419 (pair tested60420 tested60421)) (pair tested60423 (pair tested60424 tested60425))) (pair (pair tested60426 (pair tested60427 tested60430)) (pair tested60431 (pair tested60432 tested60433)))) (pair (pair (pair tested60434 (pair tested60436 tested60437)) (pair tested60439 (pair tested60440 tested60441))) (pair (pair tested60442 (pair tested60444 tested60445)) (pair (pair tested60446 tested60448) (pair tested60449 tested60450))))) (pair (pair (pair (pair tested60451 (pair tested60452 tested60454)) (pair tested60455 (pair tested60456 tested60457))) (pair (pair tested60458 (pair tested60460 tested60461)) (pair (pair tested60463 tested60465) (pair tested60466 tested60467)))) (pair (pair (pair tested60468 (pair tested60469 tested60471)) (pair tested60472 (pair tested60473 tested60474))) (pair (pair tested60475 (pair tested60476 tested60478)) (pair (pair tested60479 tested60480) (pair tested60481 tested60482)))))) (pair (pair (pair (pair (pair tested60484 (pair tested60485 tested60486)) (pair tested60487 (pair tested60489 tested60490))) (pair (pair tested60491 (pair tested60493 tested60495)) (pair (pair tested60496 tested60497) (pair tested60499 tested60500)))) (pair (pair (pair tested60502 (pair tested60503 tested60504)) (pair tested60505 (pair tested60506 tested60508))) (pair (pair tested60509 (pair tested60510 tested60511)) (pair (pair tested60513 tested60514) (pair tested60515 tested60516))))) (pair (pair (pair (pair tested60517 (pair tested60519 tested60520)) (pair tested60521 (pair tested60522 tested60523))) (pair (pair tested60524 (pair tested60526 tested60527)) (pair (pair tested60528 tested60529) (pair tested60530 tested60531)))) (pair (pair (pair tested60532 (pair tested60533 tested60535)) (pair tested60536 (pair tested60537 tested60538))) (pair (pair tested60539 (pair tested60540 tested60541)) (pair (pair tested60542 tested60544) (pair tested60545 tested60546))))))))

end A366724.Junco
#print axioms A366724.Junco.page60287
