import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at70311 : job kept 70311 = true := by decide +kernel
theorem tested70311 : Done 70311 70312 := one at70311
theorem at70312 : job kept 70312 = true := by decide +kernel
theorem tested70312 : Done 70312 70313 := one at70312
theorem at70313 : job kept 70313 = true := by decide +kernel
theorem tested70313 : Done 70313 70314 := one at70313
theorem at70314 : job kept 70314 = true := by decide +kernel
theorem tested70314 : Done 70314 70315 := one at70314
theorem at70315 : job kept 70315 = true := by decide +kernel
theorem tested70315 : Done 70315 70316 := one at70315
theorem at70316 : batch kept 70316 2 = true := by decide +kernel
theorem tested70316 : Done 70316 70318 := lane at70316
theorem at70318 : batch kept 70318 2 = true := by decide +kernel
theorem tested70318 : Done 70318 70320 := lane at70318
theorem at70320 : job kept 70320 = true := by decide +kernel
theorem tested70320 : Done 70320 70321 := one at70320
theorem at70321p0 : part 70321 0 = true := by decide +kernel
theorem at70321p1 : part 70321 1 = true := by decide +kernel
theorem at70321p2 : part 70321 2 = true := by decide +kernel
theorem at70321p3 : part 70321 3 = true := by decide +kernel
theorem tested70321 : Done 70321 70322 := one (join at70321p0 at70321p1 at70321p2 at70321p3)
theorem at70322 : batch kept 70322 2 = true := by decide +kernel
theorem tested70322 : Done 70322 70324 := lane at70322
theorem at70324p0 : part 70324 0 = true := by decide +kernel
theorem at70324p1 : part 70324 1 = true := by decide +kernel
theorem at70324p2 : part 70324 2 = true := by decide +kernel
theorem at70324p3 : part 70324 3 = true := by decide +kernel
theorem tested70324 : Done 70324 70325 := one (join at70324p0 at70324p1 at70324p2 at70324p3)
theorem at70325 : batch kept 70325 2 = true := by decide +kernel
theorem tested70325 : Done 70325 70327 := lane at70325
theorem at70327 : batch kept 70327 2 = true := by decide +kernel
theorem tested70327 : Done 70327 70329 := lane at70327
theorem at70329 : job kept 70329 = true := by decide +kernel
theorem tested70329 : Done 70329 70330 := one at70329
theorem at70330 : job kept 70330 = true := by decide +kernel
theorem tested70330 : Done 70330 70331 := one at70330
theorem at70331 : batch kept 70331 2 = true := by decide +kernel
theorem tested70331 : Done 70331 70333 := lane at70331
theorem at70333 : batch kept 70333 3 = true := by decide +kernel
theorem tested70333 : Done 70333 70336 := lane at70333
theorem at70336 : job kept 70336 = true := by decide +kernel
theorem tested70336 : Done 70336 70337 := one at70336
theorem at70337 : batch kept 70337 2 = true := by decide +kernel
theorem tested70337 : Done 70337 70339 := lane at70337
theorem at70339 : batch kept 70339 2 = true := by decide +kernel
theorem tested70339 : Done 70339 70341 := lane at70339
theorem at70341 : job kept 70341 = true := by decide +kernel
theorem tested70341 : Done 70341 70342 := one at70341
theorem at70342 : job kept 70342 = true := by decide +kernel
theorem tested70342 : Done 70342 70343 := one at70342
theorem at70343 : job kept 70343 = true := by decide +kernel
theorem tested70343 : Done 70343 70344 := one at70343
theorem at70344 : job kept 70344 = true := by decide +kernel
theorem tested70344 : Done 70344 70345 := one at70344
theorem at70345p0 : part 70345 0 = true := by decide +kernel
theorem at70345p1 : part 70345 1 = true := by decide +kernel
theorem at70345p2 : part 70345 2 = true := by decide +kernel
theorem at70345p3 : part 70345 3 = true := by decide +kernel
theorem tested70345 : Done 70345 70346 := one (join at70345p0 at70345p1 at70345p2 at70345p3)
theorem at70346 : batch kept 70346 2 = true := by decide +kernel
theorem tested70346 : Done 70346 70348 := lane at70346
theorem at70348 : job kept 70348 = true := by decide +kernel
theorem tested70348 : Done 70348 70349 := one at70348
theorem at70349 : batch kept 70349 2 = true := by decide +kernel
theorem tested70349 : Done 70349 70351 := lane at70349
theorem at70351 : job kept 70351 = true := by decide +kernel
theorem tested70351 : Done 70351 70352 := one at70351
theorem at70352 : batch kept 70352 2 = true := by decide +kernel
theorem tested70352 : Done 70352 70354 := lane at70352
theorem at70354 : job kept 70354 = true := by decide +kernel
theorem tested70354 : Done 70354 70355 := one at70354
theorem at70355 : job kept 70355 = true := by decide +kernel
theorem tested70355 : Done 70355 70356 := one at70355
theorem at70356 : job kept 70356 = true := by decide +kernel
theorem tested70356 : Done 70356 70357 := one at70356
theorem at70357 : batch kept 70357 2 = true := by decide +kernel
theorem tested70357 : Done 70357 70359 := lane at70357
theorem at70359 : job kept 70359 = true := by decide +kernel
theorem tested70359 : Done 70359 70360 := one at70359
theorem at70360 : job kept 70360 = true := by decide +kernel
theorem tested70360 : Done 70360 70361 := one at70360
theorem at70361 : batch kept 70361 2 = true := by decide +kernel
theorem tested70361 : Done 70361 70363 := lane at70361
theorem at70363 : batch kept 70363 2 = true := by decide +kernel
theorem tested70363 : Done 70363 70365 := lane at70363
theorem at70365 : job kept 70365 = true := by decide +kernel
theorem tested70365 : Done 70365 70366 := one at70365
theorem at70366p0 : part 70366 0 = true := by decide +kernel
theorem at70366p1 : part 70366 1 = true := by decide +kernel
theorem at70366p2 : part 70366 2 = true := by decide +kernel
theorem at70366p3 : part 70366 3 = true := by decide +kernel
theorem tested70366 : Done 70366 70367 := one (join at70366p0 at70366p1 at70366p2 at70366p3)
theorem at70367 : batch kept 70367 2 = true := by decide +kernel
theorem tested70367 : Done 70367 70369 := lane at70367
theorem at70369p0 : part 70369 0 = true := by decide +kernel
theorem at70369p1 : part 70369 1 = true := by decide +kernel
theorem at70369p2 : part 70369 2 = true := by decide +kernel
theorem at70369p3 : part 70369 3 = true := by decide +kernel
theorem tested70369 : Done 70369 70370 := one (join at70369p0 at70369p1 at70369p2 at70369p3)
theorem at70370 : batch kept 70370 2 = true := by decide +kernel
theorem tested70370 : Done 70370 70372 := lane at70370
theorem at70372 : job kept 70372 = true := by decide +kernel
theorem tested70372 : Done 70372 70373 := one at70372
theorem at70373 : batch kept 70373 2 = true := by decide +kernel
theorem tested70373 : Done 70373 70375 := lane at70373
theorem at70375 : batch kept 70375 2 = true := by decide +kernel
theorem tested70375 : Done 70375 70377 := lane at70375
theorem at70377 : job kept 70377 = true := by decide +kernel
theorem tested70377 : Done 70377 70378 := one at70377
theorem at70378 : batch kept 70378 2 = true := by decide +kernel
theorem tested70378 : Done 70378 70380 := lane at70378
theorem at70380 : job kept 70380 = true := by decide +kernel
theorem tested70380 : Done 70380 70381 := one at70380
theorem at70381 : batch kept 70381 3 = true := by decide +kernel
theorem tested70381 : Done 70381 70384 := lane at70381
theorem at70384p0 : part 70384 0 = true := by decide +kernel
theorem at70384p1 : part 70384 1 = true := by decide +kernel
theorem at70384p2 : part 70384 2 = true := by decide +kernel
theorem at70384p3 : part 70384 3 = true := by decide +kernel
theorem tested70384 : Done 70384 70385 := one (join at70384p0 at70384p1 at70384p2 at70384p3)
theorem at70385 : job kept 70385 = true := by decide +kernel
theorem tested70385 : Done 70385 70386 := one at70385
theorem at70386 : job kept 70386 = true := by decide +kernel
theorem tested70386 : Done 70386 70387 := one at70386
theorem at70387 : batch kept 70387 2 = true := by decide +kernel
theorem tested70387 : Done 70387 70389 := lane at70387
theorem at70389 : job kept 70389 = true := by decide +kernel
theorem tested70389 : Done 70389 70390 := one at70389
theorem at70390 : job kept 70390 = true := by decide +kernel
theorem tested70390 : Done 70390 70391 := one at70390
theorem at70391 : batch kept 70391 2 = true := by decide +kernel
theorem tested70391 : Done 70391 70393 := lane at70391
theorem at70393p0 : part 70393 0 = true := by decide +kernel
theorem at70393p1 : part 70393 1 = true := by decide +kernel
theorem at70393p2 : part 70393 2 = true := by decide +kernel
theorem at70393p3 : part 70393 3 = true := by decide +kernel
theorem tested70393 : Done 70393 70394 := one (join at70393p0 at70393p1 at70393p2 at70393p3)
theorem at70394 : batch kept 70394 2 = true := by decide +kernel
theorem tested70394 : Done 70394 70396 := lane at70394
theorem at70396 : job kept 70396 = true := by decide +kernel
theorem tested70396 : Done 70396 70397 := one at70396
theorem at70397 : batch kept 70397 2 = true := by decide +kernel
theorem tested70397 : Done 70397 70399 := lane at70397
theorem at70399 : job kept 70399 = true := by decide +kernel
theorem tested70399 : Done 70399 70400 := one at70399
theorem at70400 : job kept 70400 = true := by decide +kernel
theorem tested70400 : Done 70400 70401 := one at70400
theorem at70401p0 : part 70401 0 = true := by decide +kernel
theorem at70401p1 : part 70401 1 = true := by decide +kernel
theorem at70401p2 : part 70401 2 = true := by decide +kernel
theorem at70401p3 : part 70401 3 = true := by decide +kernel
theorem tested70401 : Done 70401 70402 := one (join at70401p0 at70401p1 at70401p2 at70401p3)
theorem at70402 : batch kept 70402 2 = true := by decide +kernel
theorem tested70402 : Done 70402 70404 := lane at70402
theorem at70404 : job kept 70404 = true := by decide +kernel
theorem tested70404 : Done 70404 70405 := one at70404
theorem at70405 : job kept 70405 = true := by decide +kernel
theorem tested70405 : Done 70405 70406 := one at70405
theorem at70406 : batch kept 70406 2 = true := by decide +kernel
theorem tested70406 : Done 70406 70408 := lane at70406
theorem at70408 : job kept 70408 = true := by decide +kernel
theorem tested70408 : Done 70408 70409 := one at70408
theorem at70409 : batch kept 70409 2 = true := by decide +kernel
theorem tested70409 : Done 70409 70411 := lane at70409
theorem at70411 : batch kept 70411 2 = true := by decide +kernel
theorem tested70411 : Done 70411 70413 := lane at70411
theorem at70413 : job kept 70413 = true := by decide +kernel
theorem tested70413 : Done 70413 70414 := one at70413
theorem at70414p0 : part 70414 0 = true := by decide +kernel
theorem at70414p1 : part 70414 1 = true := by decide +kernel
theorem at70414p2 : part 70414 2 = true := by decide +kernel
theorem at70414p3 : part 70414 3 = true := by decide +kernel
theorem tested70414 : Done 70414 70415 := one (join at70414p0 at70414p1 at70414p2 at70414p3)
theorem at70415 : job kept 70415 = true := by decide +kernel
theorem tested70415 : Done 70415 70416 := one at70415
theorem at70416 : job kept 70416 = true := by decide +kernel
theorem tested70416 : Done 70416 70417 := one at70416
theorem at70417 : job kept 70417 = true := by decide +kernel
theorem tested70417 : Done 70417 70418 := one at70417
theorem at70418 : batch kept 70418 2 = true := by decide +kernel
theorem tested70418 : Done 70418 70420 := lane at70418
theorem at70420 : job kept 70420 = true := by decide +kernel
theorem tested70420 : Done 70420 70421 := one at70420
theorem at70421 : batch kept 70421 2 = true := by decide +kernel
theorem tested70421 : Done 70421 70423 := lane at70421
theorem at70423 : batch kept 70423 2 = true := by decide +kernel
theorem tested70423 : Done 70423 70425 := lane at70423
theorem at70425 : job kept 70425 = true := by decide +kernel
theorem tested70425 : Done 70425 70426 := one at70425
theorem at70426p0 : part 70426 0 = true := by decide +kernel
theorem at70426p1 : part 70426 1 = true := by decide +kernel
theorem at70426p2 : part 70426 2 = true := by decide +kernel
theorem at70426p3 : part 70426 3 = true := by decide +kernel
theorem tested70426 : Done 70426 70427 := one (join at70426p0 at70426p1 at70426p2 at70426p3)
theorem at70427 : batch kept 70427 2 = true := by decide +kernel
theorem tested70427 : Done 70427 70429 := lane at70427
theorem at70429 : job kept 70429 = true := by decide +kernel
theorem tested70429 : Done 70429 70430 := one at70429
theorem at70430 : batch kept 70430 2 = true := by decide +kernel
theorem tested70430 : Done 70430 70432 := lane at70430
theorem at70432 : job kept 70432 = true := by decide +kernel
theorem tested70432 : Done 70432 70433 := one at70432
theorem at70433 : job kept 70433 = true := by decide +kernel
theorem tested70433 : Done 70433 70434 := one at70433
theorem at70434 : job kept 70434 = true := by decide +kernel
theorem tested70434 : Done 70434 70435 := one at70434
theorem at70435 : job kept 70435 = true := by decide +kernel
theorem tested70435 : Done 70435 70436 := one at70435
theorem at70436 : batch kept 70436 2 = true := by decide +kernel
theorem tested70436 : Done 70436 70438 := lane at70436
theorem at70438 : batch kept 70438 2 = true := by decide +kernel
theorem tested70438 : Done 70438 70440 := lane at70438
theorem at70440 : job kept 70440 = true := by decide +kernel
theorem tested70440 : Done 70440 70441 := one at70440
theorem at70441p0 : part 70441 0 = true := by decide +kernel
theorem at70441p1 : part 70441 1 = true := by decide +kernel
theorem at70441p2 : part 70441 2 = true := by decide +kernel
theorem at70441p3 : part 70441 3 = true := by decide +kernel
theorem tested70441 : Done 70441 70442 := one (join at70441p0 at70441p1 at70441p2 at70441p3)
theorem at70442 : batch kept 70442 2 = true := by decide +kernel
theorem tested70442 : Done 70442 70444 := lane at70442
theorem at70444 : job kept 70444 = true := by decide +kernel
theorem tested70444 : Done 70444 70445 := one at70444
theorem at70445 : batch kept 70445 2 = true := by decide +kernel
theorem tested70445 : Done 70445 70447 := lane at70445
theorem at70447 : batch kept 70447 2 = true := by decide +kernel
theorem tested70447 : Done 70447 70449 := lane at70447
theorem at70449p0 : part 70449 0 = true := by decide +kernel
theorem at70449p1 : part 70449 1 = true := by decide +kernel
theorem at70449p2 : part 70449 2 = true := by decide +kernel
theorem at70449p3 : part 70449 3 = true := by decide +kernel
theorem tested70449 : Done 70449 70450 := one (join at70449p0 at70449p1 at70449p2 at70449p3)
theorem at70450 : job kept 70450 = true := by decide +kernel
theorem tested70450 : Done 70450 70451 := one at70450
theorem at70451 : batch kept 70451 3 = true := by decide +kernel
theorem tested70451 : Done 70451 70454 := lane at70451
theorem at70454 : batch kept 70454 2 = true := by decide +kernel
theorem tested70454 : Done 70454 70456 := lane at70454
theorem at70456p0 : part 70456 0 = true := by decide +kernel
theorem at70456p1 : part 70456 1 = true := by decide +kernel
theorem at70456p2 : part 70456 2 = true := by decide +kernel
theorem at70456p3 : part 70456 3 = true := by decide +kernel
theorem tested70456 : Done 70456 70457 := one (join at70456p0 at70456p1 at70456p2 at70456p3)
theorem at70457 : batch kept 70457 2 = true := by decide +kernel
theorem tested70457 : Done 70457 70459 := lane at70457
theorem at70459 : batch kept 70459 2 = true := by decide +kernel
theorem tested70459 : Done 70459 70461 := lane at70459
theorem at70461 : job kept 70461 = true := by decide +kernel
theorem tested70461 : Done 70461 70462 := one at70461
theorem at70462 : batch kept 70462 2 = true := by decide +kernel
theorem tested70462 : Done 70462 70464 := lane at70462
theorem at70464 : job kept 70464 = true := by decide +kernel
theorem tested70464 : Done 70464 70465 := one at70464
theorem at70465 : job kept 70465 = true := by decide +kernel
theorem tested70465 : Done 70465 70466 := one at70465
theorem at70466 : batch kept 70466 2 = true := by decide +kernel
theorem tested70466 : Done 70466 70468 := lane at70466
theorem at70468 : job kept 70468 = true := by decide +kernel
theorem tested70468 : Done 70468 70469 := one at70468
theorem at70469 : batch kept 70469 2 = true := by decide +kernel
theorem tested70469 : Done 70469 70471 := lane at70469
theorem at70471 : job kept 70471 = true := by decide +kernel
theorem tested70471 : Done 70471 70472 := one at70471
theorem at70472 : batch kept 70472 2 = true := by decide +kernel
theorem tested70472 : Done 70472 70474 := lane at70472
theorem at70474 : job kept 70474 = true := by decide +kernel
theorem tested70474 : Done 70474 70475 := one at70474
theorem at70475 : job kept 70475 = true := by decide +kernel
theorem tested70475 : Done 70475 70476 := one at70475
theorem at70476 : job kept 70476 = true := by decide +kernel
theorem tested70476 : Done 70476 70477 := one at70476
theorem at70477 : batch kept 70477 2 = true := by decide +kernel
theorem tested70477 : Done 70477 70479 := lane at70477
theorem at70479 : job kept 70479 = true := by decide +kernel
theorem tested70479 : Done 70479 70480 := one at70479
theorem at70480 : job kept 70480 = true := by decide +kernel
theorem tested70480 : Done 70480 70481 := one at70480
theorem at70481 : batch kept 70481 2 = true := by decide +kernel
theorem tested70481 : Done 70481 70483 := lane at70481
theorem at70483 : batch kept 70483 2 = true := by decide +kernel
theorem tested70483 : Done 70483 70485 := lane at70483
theorem at70485 : job kept 70485 = true := by decide +kernel
theorem tested70485 : Done 70485 70486 := one at70485
theorem at70486 : job kept 70486 = true := by decide +kernel
theorem tested70486 : Done 70486 70487 := one at70486
theorem at70487 : batch kept 70487 2 = true := by decide +kernel
theorem tested70487 : Done 70487 70489 := lane at70487
theorem at70489p0 : part 70489 0 = true := by decide +kernel
theorem at70489p1 : part 70489 1 = true := by decide +kernel
theorem at70489p2 : part 70489 2 = true := by decide +kernel
theorem at70489p3 : part 70489 3 = true := by decide +kernel
theorem tested70489 : Done 70489 70490 := one (join at70489p0 at70489p1 at70489p2 at70489p3)
theorem at70490 : batch kept 70490 2 = true := by decide +kernel
theorem tested70490 : Done 70490 70492 := lane at70490
theorem at70492 : job kept 70492 = true := by decide +kernel
theorem tested70492 : Done 70492 70493 := one at70492
theorem at70493 : batch kept 70493 2 = true := by decide +kernel
theorem tested70493 : Done 70493 70495 := lane at70493
theorem at70495 : job kept 70495 = true := by decide +kernel
theorem tested70495 : Done 70495 70496 := one at70495
theorem at70496 : job kept 70496 = true := by decide +kernel
theorem tested70496 : Done 70496 70497 := one at70496
theorem at70497 : job kept 70497 = true := by decide +kernel
theorem tested70497 : Done 70497 70498 := one at70497
theorem at70498 : job kept 70498 = true := by decide +kernel
theorem tested70498 : Done 70498 70499 := one at70498
theorem at70499 : job kept 70499 = true := by decide +kernel
theorem tested70499 : Done 70499 70500 := one at70499
theorem at70500 : job kept 70500 = true := by decide +kernel
theorem tested70500 : Done 70500 70501 := one at70500
theorem at70501 : batch kept 70501 2 = true := by decide +kernel
theorem tested70501 : Done 70501 70503 := lane at70501
theorem at70503 : job kept 70503 = true := by decide +kernel
theorem tested70503 : Done 70503 70504 := one at70503
theorem at70504 : job kept 70504 = true := by decide +kernel
theorem tested70504 : Done 70504 70505 := one at70504
theorem at70505 : job kept 70505 = true := by decide +kernel
theorem tested70505 : Done 70505 70506 := one at70505
theorem at70506 : job kept 70506 = true := by decide +kernel
theorem tested70506 : Done 70506 70507 := one at70506
theorem at70507 : batch kept 70507 3 = true := by decide +kernel
theorem tested70507 : Done 70507 70510 := lane at70507
theorem at70510 : job kept 70510 = true := by decide +kernel
theorem tested70510 : Done 70510 70511 := one at70510
theorem at70511 : job kept 70511 = true := by decide +kernel
theorem tested70511 : Done 70511 70512 := one at70511
theorem at70512 : job kept 70512 = true := by decide +kernel
theorem tested70512 : Done 70512 70513 := one at70512
theorem at70513p0 : part 70513 0 = true := by decide +kernel
theorem at70513p1 : part 70513 1 = true := by decide +kernel
theorem at70513p2 : part 70513 2 = true := by decide +kernel
theorem at70513p3 : part 70513 3 = true := by decide +kernel
theorem tested70513 : Done 70513 70514 := one (join at70513p0 at70513p1 at70513p2 at70513p3)
theorem at70514 : batch kept 70514 2 = true := by decide +kernel
theorem tested70514 : Done 70514 70516 := lane at70514
theorem at70516p0 : part 70516 0 = true := by decide +kernel
theorem at70516p1 : part 70516 1 = true := by decide +kernel
theorem at70516p2 : part 70516 2 = true := by decide +kernel
theorem at70516p3 : part 70516 3 = true := by decide +kernel
theorem tested70516 : Done 70516 70517 := one (join at70516p0 at70516p1 at70516p2 at70516p3)
theorem at70517 : batch kept 70517 2 = true := by decide +kernel
theorem tested70517 : Done 70517 70519 := lane at70517
theorem at70519 : job kept 70519 = true := by decide +kernel
theorem tested70519 : Done 70519 70520 := one at70519
theorem at70520 : job kept 70520 = true := by decide +kernel
theorem tested70520 : Done 70520 70521 := one at70520
theorem at70521 : job kept 70521 = true := by decide +kernel
theorem tested70521 : Done 70521 70522 := one at70521
theorem at70522 : batch kept 70522 2 = true := by decide +kernel
theorem tested70522 : Done 70522 70524 := lane at70522
theorem at70524 : job kept 70524 = true := by decide +kernel
theorem tested70524 : Done 70524 70525 := one at70524
theorem at70525 : batch kept 70525 2 = true := by decide +kernel
theorem tested70525 : Done 70525 70527 := lane at70525
theorem at70527 : job kept 70527 = true := by decide +kernel
theorem tested70527 : Done 70527 70528 := one at70527
theorem at70528 : job kept 70528 = true := by decide +kernel
theorem tested70528 : Done 70528 70529 := one at70528
theorem at70529 : job kept 70529 = true := by decide +kernel
theorem tested70529 : Done 70529 70530 := one at70529
theorem at70530 : job kept 70530 = true := by decide +kernel
theorem tested70530 : Done 70530 70531 := one at70530
theorem at70531 : job kept 70531 = true := by decide +kernel
theorem tested70531 : Done 70531 70532 := one at70531
theorem at70532 : batch kept 70532 2 = true := by decide +kernel
theorem tested70532 : Done 70532 70534 := lane at70532
theorem at70534p0 : part 70534 0 = true := by decide +kernel
theorem at70534p1 : part 70534 1 = true := by decide +kernel
theorem at70534p2 : part 70534 2 = true := by decide +kernel
theorem at70534p3 : part 70534 3 = true := by decide +kernel
theorem tested70534 : Done 70534 70535 := one (join at70534p0 at70534p1 at70534p2 at70534p3)
theorem at70535 : job kept 70535 = true := by decide +kernel
theorem tested70535 : Done 70535 70536 := one at70535
theorem at70536 : job kept 70536 = true := by decide +kernel
theorem tested70536 : Done 70536 70537 := one at70536
theorem at70537 : job kept 70537 = true := by decide +kernel
theorem tested70537 : Done 70537 70538 := one at70537
theorem at70538 : batch kept 70538 2 = true := by decide +kernel
theorem tested70538 : Done 70538 70540 := lane at70538
theorem at70540p0 : part 70540 0 = true := by decide +kernel
theorem at70540p1 : part 70540 1 = true := by decide +kernel
theorem at70540p2 : part 70540 2 = true := by decide +kernel
theorem at70540p3 : part 70540 3 = true := by decide +kernel
theorem tested70540 : Done 70540 70541 := one (join at70540p0 at70540p1 at70540p2 at70540p3)
theorem at70541 : batch kept 70541 3 = true := by decide +kernel
theorem tested70541 : Done 70541 70544 := lane at70541
theorem at70544 : job kept 70544 = true := by decide +kernel
theorem tested70544 : Done 70544 70545 := one at70544
theorem at70545 : job kept 70545 = true := by decide +kernel
theorem tested70545 : Done 70545 70546 := one at70545
theorem at70546 : job kept 70546 = true := by decide +kernel
theorem tested70546 : Done 70546 70547 := one at70546
theorem at70547 : job kept 70547 = true := by decide +kernel
theorem tested70547 : Done 70547 70548 := one at70547
theorem at70548 : job kept 70548 = true := by decide +kernel
theorem tested70548 : Done 70548 70549 := one at70548
theorem at70549 : batch kept 70549 2 = true := by decide +kernel
theorem tested70549 : Done 70549 70551 := lane at70549
theorem at70551 : job kept 70551 = true := by decide +kernel
theorem tested70551 : Done 70551 70552 := one at70551
theorem at70552 : job kept 70552 = true := by decide +kernel
theorem tested70552 : Done 70552 70553 := one at70552
theorem at70553 : job kept 70553 = true := by decide +kernel
theorem tested70553 : Done 70553 70554 := one at70553
theorem at70554 : job kept 70554 = true := by decide +kernel
theorem tested70554 : Done 70554 70555 := one at70554
theorem at70555 : job kept 70555 = true := by decide +kernel
theorem tested70555 : Done 70555 70556 := one at70555
theorem at70556 : batch kept 70556 2 = true := by decide +kernel
theorem tested70556 : Done 70556 70558 := lane at70556
theorem at70558 : batch kept 70558 2 = true := by decide +kernel
theorem tested70558 : Done 70558 70560 := lane at70558
theorem at70560 : job kept 70560 = true := by decide +kernel
theorem tested70560 : Done 70560 70561 := one at70560
theorem at70561p0 : part 70561 0 = true := by decide +kernel
theorem at70561p1 : part 70561 1 = true := by decide +kernel
theorem at70561p2 : part 70561 2 = true := by decide +kernel
theorem at70561p3 : part 70561 3 = true := by decide +kernel
theorem tested70561 : Done 70561 70562 := one (join at70561p0 at70561p1 at70561p2 at70561p3)
theorem at70562 : batch kept 70562 2 = true := by decide +kernel
theorem tested70562 : Done 70562 70564 := lane at70562
theorem at70564p0 : part 70564 0 = true := by decide +kernel
theorem at70564p1 : part 70564 1 = true := by decide +kernel
theorem at70564p2 : part 70564 2 = true := by decide +kernel
theorem at70564p3 : part 70564 3 = true := by decide +kernel
theorem tested70564 : Done 70564 70565 := one (join at70564p0 at70564p1 at70564p2 at70564p3)
theorem at70565 : job kept 70565 = true := by decide +kernel
theorem tested70565 : Done 70565 70566 := one at70565
theorem at70566 : job kept 70566 = true := by decide +kernel
theorem tested70566 : Done 70566 70567 := one at70566
theorem at70567 : batch kept 70567 2 = true := by decide +kernel
theorem tested70567 : Done 70567 70569 := lane at70567
theorem at70569p0 : part 70569 0 = true := by decide +kernel
theorem at70569p1 : part 70569 1 = true := by decide +kernel
theorem at70569p2 : part 70569 2 = true := by decide +kernel
theorem at70569p3 : part 70569 3 = true := by decide +kernel
theorem tested70569 : Done 70569 70570 := one (join at70569p0 at70569p1 at70569p2 at70569p3)
theorem at70570 : job kept 70570 = true := by decide +kernel
theorem tested70570 : Done 70570 70571 := one at70570
theorem at70571 : batch kept 70571 2 = true := by decide +kernel
theorem tested70571 : Done 70571 70573 := lane at70571
theorem at70573 : batch kept 70573 2 = true := by decide +kernel
theorem tested70573 : Done 70573 70575 := lane at70573
theorem at70575 : job kept 70575 = true := by decide +kernel
theorem tested70575 : Done 70575 70576 := one at70575
theorem at70576p0 : part 70576 0 = true := by decide +kernel
theorem at70576p1 : part 70576 1 = true := by decide +kernel
theorem at70576p2 : part 70576 2 = true := by decide +kernel
theorem at70576p3 : part 70576 3 = true := by decide +kernel
theorem tested70576 : Done 70576 70577 := one (join at70576p0 at70576p1 at70576p2 at70576p3)
theorem at70577 : batch kept 70577 2 = true := by decide +kernel
theorem tested70577 : Done 70577 70579 := lane at70577
theorem at70579 : job kept 70579 = true := by decide +kernel
theorem tested70579 : Done 70579 70580 := one at70579
theorem at70580 : batch kept 70580 2 = true := by decide +kernel
theorem tested70580 : Done 70580 70582 := lane at70580
theorem at70582 : job kept 70582 = true := by decide +kernel
theorem tested70582 : Done 70582 70583 := one at70582
theorem at70583 : job kept 70583 = true := by decide +kernel
theorem tested70583 : Done 70583 70584 := one at70583
theorem at70584 : job kept 70584 = true := by decide +kernel
theorem tested70584 : Done 70584 70585 := one at70584
theorem at70585 : job kept 70585 = true := by decide +kernel
theorem tested70585 : Done 70585 70586 := one at70585
theorem at70586 : batch kept 70586 2 = true := by decide +kernel
theorem tested70586 : Done 70586 70588 := lane at70586
theorem at70588 : job kept 70588 = true := by decide +kernel
theorem tested70588 : Done 70588 70589 := one at70588
theorem at70589 : batch kept 70589 2 = true := by decide +kernel
theorem tested70589 : Done 70589 70591 := lane at70589
theorem at70591 : batch kept 70591 2 = true := by decide +kernel
theorem tested70591 : Done 70591 70593 := lane at70591
theorem at70593 : job kept 70593 = true := by decide +kernel
theorem tested70593 : Done 70593 70594 := one at70593
theorem at70594p0 : part 70594 0 = true := by decide +kernel
theorem at70594p1 : part 70594 1 = true := by decide +kernel
theorem at70594p2 : part 70594 2 = true := by decide +kernel
theorem at70594p3 : part 70594 3 = true := by decide +kernel
theorem tested70594 : Done 70594 70595 := one (join at70594p0 at70594p1 at70594p2 at70594p3)
theorem at70595 : job kept 70595 = true := by decide +kernel
theorem tested70595 : Done 70595 70596 := one at70595
theorem at70596 : job kept 70596 = true := by decide +kernel
theorem tested70596 : Done 70596 70597 := one at70596
theorem at70597 : batch kept 70597 3 = true := by decide +kernel
theorem tested70597 : Done 70597 70600 := lane at70597
theorem at70600 : job kept 70600 = true := by decide +kernel
theorem tested70600 : Done 70600 70601 := one at70600
theorem at70601 : job kept 70601 = true := by decide +kernel
theorem tested70601 : Done 70601 70602 := one at70601
theorem at70602 : batch kept 70602 2 = true := by decide +kernel
theorem tested70602 : Done 70602 70604 := lane at70602
theorem at70604 : batch kept 70604 2 = true := by decide +kernel
theorem tested70604 : Done 70604 70606 := lane at70604
theorem at70606 : job kept 70606 = true := by decide +kernel
theorem tested70606 : Done 70606 70607 := one at70606
theorem at70607 : batch kept 70607 2 = true := by decide +kernel
theorem tested70607 : Done 70607 70609 := lane at70607
theorem at70609p0 : part 70609 0 = true := by decide +kernel
theorem at70609p1 : part 70609 1 = true := by decide +kernel
theorem at70609p2 : part 70609 2 = true := by decide +kernel
theorem at70609p3 : part 70609 3 = true := by decide +kernel
theorem tested70609 : Done 70609 70610 := one (join at70609p0 at70609p1 at70609p2 at70609p3)
theorem at70610 : batch kept 70610 2 = true := by decide +kernel
theorem tested70610 : Done 70610 70612 := lane at70610
theorem at70612 : job kept 70612 = true := by decide +kernel
theorem tested70612 : Done 70612 70613 := one at70612
theorem at70613 : batch kept 70613 2 = true := by decide +kernel
theorem tested70613 : Done 70613 70615 := lane at70613
theorem at70615 : job kept 70615 = true := by decide +kernel
theorem tested70615 : Done 70615 70616 := one at70615
theorem at70616 : job kept 70616 = true := by decide +kernel
theorem tested70616 : Done 70616 70617 := one at70616
theorem at70617 : job kept 70617 = true := by decide +kernel
theorem tested70617 : Done 70617 70618 := one at70617
theorem at70618 : job kept 70618 = true := by decide +kernel
theorem tested70618 : Done 70618 70619 := one at70618
theorem at70619 : job kept 70619 = true := by decide +kernel
theorem tested70619 : Done 70619 70620 := one at70619
theorem at70620 : job kept 70620 = true := by decide +kernel
theorem tested70620 : Done 70620 70621 := one at70620
theorem at70621 : batch kept 70621 3 = true := by decide +kernel
theorem tested70621 : Done 70621 70624 := lane at70621
theorem at70624p0 : part 70624 0 = true := by decide +kernel
theorem at70624p1 : part 70624 1 = true := by decide +kernel
theorem at70624p2 : part 70624 2 = true := by decide +kernel
theorem at70624p3 : part 70624 3 = true := by decide +kernel
theorem tested70624 : Done 70624 70625 := one (join at70624p0 at70624p1 at70624p2 at70624p3)
theorem at70625 : job kept 70625 = true := by decide +kernel
theorem tested70625 : Done 70625 70626 := one at70625
theorem at70626 : batch kept 70626 2 = true := by decide +kernel
theorem tested70626 : Done 70626 70628 := lane at70626

theorem page70311 : Done 70311 70628 :=
  (pair (pair (pair (pair (pair (pair (pair tested70311 (pair tested70312 tested70313)) (pair (pair tested70314 tested70315) (pair tested70316 tested70318))) (pair (pair tested70320 (pair tested70321 tested70322)) (pair (pair tested70324 tested70325) (pair tested70327 tested70329)))) (pair (pair (pair tested70330 (pair tested70331 tested70333)) (pair (pair tested70336 tested70337) (pair tested70339 tested70341))) (pair (pair tested70342 (pair tested70343 tested70344)) (pair (pair tested70345 tested70346) (pair tested70348 tested70349))))) (pair (pair (pair (pair tested70351 (pair tested70352 tested70354)) (pair (pair tested70355 tested70356) (pair tested70357 tested70359))) (pair (pair tested70360 (pair tested70361 tested70363)) (pair (pair tested70365 tested70366) (pair tested70367 tested70369)))) (pair (pair (pair tested70370 (pair tested70372 tested70373)) (pair (pair tested70375 tested70377) (pair tested70378 tested70380))) (pair (pair (pair tested70381 tested70384) (pair tested70385 tested70386)) (pair (pair tested70387 tested70389) (pair tested70390 tested70391)))))) (pair (pair (pair (pair (pair tested70393 (pair tested70394 tested70396)) (pair (pair tested70397 tested70399) (pair tested70400 tested70401))) (pair (pair tested70402 (pair tested70404 tested70405)) (pair (pair tested70406 tested70408) (pair tested70409 tested70411)))) (pair (pair (pair tested70413 (pair tested70414 tested70415)) (pair (pair tested70416 tested70417) (pair tested70418 tested70420))) (pair (pair tested70421 (pair tested70423 tested70425)) (pair (pair tested70426 tested70427) (pair tested70429 tested70430))))) (pair (pair (pair (pair tested70432 (pair tested70433 tested70434)) (pair (pair tested70435 tested70436) (pair tested70438 tested70440))) (pair (pair tested70441 (pair tested70442 tested70444)) (pair (pair tested70445 tested70447) (pair tested70449 tested70450)))) (pair (pair (pair tested70451 (pair tested70454 tested70456)) (pair (pair tested70457 tested70459) (pair tested70461 tested70462))) (pair (pair (pair tested70464 tested70465) (pair tested70466 tested70468)) (pair (pair tested70469 tested70471) (pair tested70472 tested70474))))))) (pair (pair (pair (pair (pair (pair tested70475 (pair tested70476 tested70477)) (pair (pair tested70479 tested70480) (pair tested70481 tested70483))) (pair (pair tested70485 (pair tested70486 tested70487)) (pair (pair tested70489 tested70490) (pair tested70492 tested70493)))) (pair (pair (pair tested70495 (pair tested70496 tested70497)) (pair (pair tested70498 tested70499) (pair tested70500 tested70501))) (pair (pair tested70503 (pair tested70504 tested70505)) (pair (pair tested70506 tested70507) (pair tested70510 tested70511))))) (pair (pair (pair (pair tested70512 (pair tested70513 tested70514)) (pair (pair tested70516 tested70517) (pair tested70519 tested70520))) (pair (pair tested70521 (pair tested70522 tested70524)) (pair (pair tested70525 tested70527) (pair tested70528 tested70529)))) (pair (pair (pair tested70530 (pair tested70531 tested70532)) (pair (pair tested70534 tested70535) (pair tested70536 tested70537))) (pair (pair (pair tested70538 tested70540) (pair tested70541 tested70544)) (pair (pair tested70545 tested70546) (pair tested70547 tested70548)))))) (pair (pair (pair (pair (pair tested70549 (pair tested70551 tested70552)) (pair (pair tested70553 tested70554) (pair tested70555 tested70556))) (pair (pair tested70558 (pair tested70560 tested70561)) (pair (pair tested70562 tested70564) (pair tested70565 tested70566)))) (pair (pair (pair tested70567 (pair tested70569 tested70570)) (pair (pair tested70571 tested70573) (pair tested70575 tested70576))) (pair (pair tested70577 (pair tested70579 tested70580)) (pair (pair tested70582 tested70583) (pair tested70584 tested70585))))) (pair (pair (pair (pair tested70586 (pair tested70588 tested70589)) (pair (pair tested70591 tested70593) (pair tested70594 tested70595))) (pair (pair tested70596 (pair tested70597 tested70600)) (pair (pair tested70601 tested70602) (pair tested70604 tested70606)))) (pair (pair (pair tested70607 (pair tested70609 tested70610)) (pair (pair tested70612 tested70613) (pair tested70615 tested70616))) (pair (pair (pair tested70617 tested70618) (pair tested70619 tested70620)) (pair (pair tested70621 tested70624) (pair tested70625 tested70626))))))))

end A366724.Junco
#print axioms A366724.Junco.page70311
