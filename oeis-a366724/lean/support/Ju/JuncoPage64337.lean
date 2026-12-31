import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at64337 : job kept 64337 = true := by decide +kernel
theorem tested64337 : Done 64337 64338 := one at64337
theorem at64338 : job kept 64338 = true := by decide +kernel
theorem tested64338 : Done 64338 64339 := one at64338
theorem at64339 : job kept 64339 = true := by decide +kernel
theorem tested64339 : Done 64339 64340 := one at64339
theorem at64340 : batch kept 64340 2 = true := by decide +kernel
theorem tested64340 : Done 64340 64342 := lane at64340
theorem at64342 : batch kept 64342 2 = true := by decide +kernel
theorem tested64342 : Done 64342 64344 := lane at64342
theorem at64344 : job kept 64344 = true := by decide +kernel
theorem tested64344 : Done 64344 64345 := one at64344
theorem at64345p0 : part 64345 0 = true := by decide +kernel
theorem at64345p1 : part 64345 1 = true := by decide +kernel
theorem at64345p2 : part 64345 2 = true := by decide +kernel
theorem at64345p3 : part 64345 3 = true := by decide +kernel
theorem tested64345 : Done 64345 64346 := one (join at64345p0 at64345p1 at64345p2 at64345p3)
theorem at64346 : batch kept 64346 2 = true := by decide +kernel
theorem tested64346 : Done 64346 64348 := lane at64346
theorem at64348 : job kept 64348 = true := by decide +kernel
theorem tested64348 : Done 64348 64349 := one at64348
theorem at64349 : job kept 64349 = true := by decide +kernel
theorem tested64349 : Done 64349 64350 := one at64349
theorem at64350 : job kept 64350 = true := by decide +kernel
theorem tested64350 : Done 64350 64351 := one at64350
theorem at64351 : job kept 64351 = true := by decide +kernel
theorem tested64351 : Done 64351 64352 := one at64351
theorem at64352 : job kept 64352 = true := by decide +kernel
theorem tested64352 : Done 64352 64353 := one at64352
theorem at64353 : job kept 64353 = true := by decide +kernel
theorem tested64353 : Done 64353 64354 := one at64353
theorem at64354 : job kept 64354 = true := by decide +kernel
theorem tested64354 : Done 64354 64355 := one at64354
theorem at64355 : job kept 64355 = true := by decide +kernel
theorem tested64355 : Done 64355 64356 := one at64355
theorem at64356 : job kept 64356 = true := by decide +kernel
theorem tested64356 : Done 64356 64357 := one at64356
theorem at64357 : batch kept 64357 2 = true := by decide +kernel
theorem tested64357 : Done 64357 64359 := lane at64357
theorem at64359 : job kept 64359 = true := by decide +kernel
theorem tested64359 : Done 64359 64360 := one at64359
theorem at64360p0 : part 64360 0 = true := by decide +kernel
theorem at64360p1 : part 64360 1 = true := by decide +kernel
theorem at64360p2 : part 64360 2 = true := by decide +kernel
theorem at64360p3 : part 64360 3 = true := by decide +kernel
theorem tested64360 : Done 64360 64361 := one (join at64360p0 at64360p1 at64360p2 at64360p3)
theorem at64361 : batch kept 64361 2 = true := by decide +kernel
theorem tested64361 : Done 64361 64363 := lane at64361
theorem at64363 : batch kept 64363 2 = true := by decide +kernel
theorem tested64363 : Done 64363 64365 := lane at64363
theorem at64365 : job kept 64365 = true := by decide +kernel
theorem tested64365 : Done 64365 64366 := one at64365
theorem at64366p0 : part 64366 0 = true := by decide +kernel
theorem at64366p1 : part 64366 1 = true := by decide +kernel
theorem at64366p2 : part 64366 2 = true := by decide +kernel
theorem at64366p3 : part 64366 3 = true := by decide +kernel
theorem tested64366 : Done 64366 64367 := one (join at64366p0 at64366p1 at64366p2 at64366p3)
theorem at64367 : batch kept 64367 2 = true := by decide +kernel
theorem tested64367 : Done 64367 64369 := lane at64367
theorem at64369p0 : part 64369 0 = true := by decide +kernel
theorem at64369p1 : part 64369 1 = true := by decide +kernel
theorem at64369p2 : part 64369 2 = true := by decide +kernel
theorem at64369p3 : part 64369 3 = true := by decide +kernel
theorem tested64369 : Done 64369 64370 := one (join at64369p0 at64369p1 at64369p2 at64369p3)
theorem at64370 : batch kept 64370 2 = true := by decide +kernel
theorem tested64370 : Done 64370 64372 := lane at64370
theorem at64372 : job kept 64372 = true := by decide +kernel
theorem tested64372 : Done 64372 64373 := one at64372
theorem at64373 : job kept 64373 = true := by decide +kernel
theorem tested64373 : Done 64373 64374 := one at64373
theorem at64374 : job kept 64374 = true := by decide +kernel
theorem tested64374 : Done 64374 64375 := one at64374
theorem at64375 : batch kept 64375 2 = true := by decide +kernel
theorem tested64375 : Done 64375 64377 := lane at64375
theorem at64377 : job kept 64377 = true := by decide +kernel
theorem tested64377 : Done 64377 64378 := one at64377
theorem at64378 : job kept 64378 = true := by decide +kernel
theorem tested64378 : Done 64378 64379 := one at64378
theorem at64379 : job kept 64379 = true := by decide +kernel
theorem tested64379 : Done 64379 64380 := one at64379
theorem at64380 : job kept 64380 = true := by decide +kernel
theorem tested64380 : Done 64380 64381 := one at64380
theorem at64381 : job kept 64381 = true := by decide +kernel
theorem tested64381 : Done 64381 64382 := one at64381
theorem at64382 : batch kept 64382 2 = true := by decide +kernel
theorem tested64382 : Done 64382 64384 := lane at64382
theorem at64384p0 : part 64384 0 = true := by decide +kernel
theorem at64384p1 : part 64384 1 = true := by decide +kernel
theorem at64384p2 : part 64384 2 = true := by decide +kernel
theorem at64384p3 : part 64384 3 = true := by decide +kernel
theorem tested64384 : Done 64384 64385 := one (join at64384p0 at64384p1 at64384p2 at64384p3)
theorem at64385 : job kept 64385 = true := by decide +kernel
theorem tested64385 : Done 64385 64386 := one at64385
theorem at64386 : job kept 64386 = true := by decide +kernel
theorem tested64386 : Done 64386 64387 := one at64386
theorem at64387 : batch kept 64387 2 = true := by decide +kernel
theorem tested64387 : Done 64387 64389 := lane at64387
theorem at64389 : job kept 64389 = true := by decide +kernel
theorem tested64389 : Done 64389 64390 := one at64389
theorem at64390 : job kept 64390 = true := by decide +kernel
theorem tested64390 : Done 64390 64391 := one at64390
theorem at64391 : job kept 64391 = true := by decide +kernel
theorem tested64391 : Done 64391 64392 := one at64391
theorem at64392 : job kept 64392 = true := by decide +kernel
theorem tested64392 : Done 64392 64393 := one at64392
theorem at64393 : job kept 64393 = true := by decide +kernel
theorem tested64393 : Done 64393 64394 := one at64393
theorem at64394 : batch kept 64394 2 = true := by decide +kernel
theorem tested64394 : Done 64394 64396 := lane at64394
theorem at64396p0 : part 64396 0 = true := by decide +kernel
theorem at64396p1 : part 64396 1 = true := by decide +kernel
theorem at64396p2 : part 64396 2 = true := by decide +kernel
theorem at64396p3 : part 64396 3 = true := by decide +kernel
theorem tested64396 : Done 64396 64397 := one (join at64396p0 at64396p1 at64396p2 at64396p3)
theorem at64397 : batch kept 64397 2 = true := by decide +kernel
theorem tested64397 : Done 64397 64399 := lane at64397
theorem at64399 : job kept 64399 = true := by decide +kernel
theorem tested64399 : Done 64399 64400 := one at64399
theorem at64400 : job kept 64400 = true := by decide +kernel
theorem tested64400 : Done 64400 64401 := one at64400
theorem at64401p0 : part 64401 0 = true := by decide +kernel
theorem at64401p1 : part 64401 1 = true := by decide +kernel
theorem at64401p2 : part 64401 2 = true := by decide +kernel
theorem at64401p3 : part 64401 3 = true := by decide +kernel
theorem tested64401 : Done 64401 64402 := one (join at64401p0 at64401p1 at64401p2 at64401p3)
theorem at64402 : job kept 64402 = true := by decide +kernel
theorem tested64402 : Done 64402 64403 := one at64402
theorem at64403 : job kept 64403 = true := by decide +kernel
theorem tested64403 : Done 64403 64404 := one at64403
theorem at64404 : job kept 64404 = true := by decide +kernel
theorem tested64404 : Done 64404 64405 := one at64404
theorem at64405 : batch kept 64405 2 = true := by decide +kernel
theorem tested64405 : Done 64405 64407 := lane at64405
theorem at64407 : job kept 64407 = true := by decide +kernel
theorem tested64407 : Done 64407 64408 := one at64407
theorem at64408 : job kept 64408 = true := by decide +kernel
theorem tested64408 : Done 64408 64409 := one at64408
theorem at64409 : job kept 64409 = true := by decide +kernel
theorem tested64409 : Done 64409 64410 := one at64409
theorem at64410 : job kept 64410 = true := by decide +kernel
theorem tested64410 : Done 64410 64411 := one at64410
theorem at64411 : batch kept 64411 2 = true := by decide +kernel
theorem tested64411 : Done 64411 64413 := lane at64411
theorem at64413 : job kept 64413 = true := by decide +kernel
theorem tested64413 : Done 64413 64414 := one at64413
theorem at64414 : job kept 64414 = true := by decide +kernel
theorem tested64414 : Done 64414 64415 := one at64414
theorem at64415 : job kept 64415 = true := by decide +kernel
theorem tested64415 : Done 64415 64416 := one at64415
theorem at64416 : job kept 64416 = true := by decide +kernel
theorem tested64416 : Done 64416 64417 := one at64416
theorem at64417 : job kept 64417 = true := by decide +kernel
theorem tested64417 : Done 64417 64418 := one at64417
theorem at64418 : batch kept 64418 2 = true := by decide +kernel
theorem tested64418 : Done 64418 64420 := lane at64418
theorem at64420p0 : part 64420 0 = true := by decide +kernel
theorem at64420p1 : part 64420 1 = true := by decide +kernel
theorem at64420p2 : part 64420 2 = true := by decide +kernel
theorem at64420p3 : part 64420 3 = true := by decide +kernel
theorem tested64420 : Done 64420 64421 := one (join at64420p0 at64420p1 at64420p2 at64420p3)
theorem at64421 : batch kept 64421 2 = true := by decide +kernel
theorem tested64421 : Done 64421 64423 := lane at64421
theorem at64423 : batch kept 64423 2 = true := by decide +kernel
theorem tested64423 : Done 64423 64425 := lane at64423
theorem at64425 : job kept 64425 = true := by decide +kernel
theorem tested64425 : Done 64425 64426 := one at64425
theorem at64426 : job kept 64426 = true := by decide +kernel
theorem tested64426 : Done 64426 64427 := one at64426
theorem at64427 : batch kept 64427 2 = true := by decide +kernel
theorem tested64427 : Done 64427 64429 := lane at64427
theorem at64429 : job kept 64429 = true := by decide +kernel
theorem tested64429 : Done 64429 64430 := one at64429
theorem at64430 : batch kept 64430 2 = true := by decide +kernel
theorem tested64430 : Done 64430 64432 := lane at64430
theorem at64432 : job kept 64432 = true := by decide +kernel
theorem tested64432 : Done 64432 64433 := one at64432
theorem at64433 : job kept 64433 = true := by decide +kernel
theorem tested64433 : Done 64433 64434 := one at64433
theorem at64434 : job kept 64434 = true := by decide +kernel
theorem tested64434 : Done 64434 64435 := one at64434
theorem at64435 : job kept 64435 = true := by decide +kernel
theorem tested64435 : Done 64435 64436 := one at64435
theorem at64436 : job kept 64436 = true := by decide +kernel
theorem tested64436 : Done 64436 64437 := one at64436
theorem at64437 : job kept 64437 = true := by decide +kernel
theorem tested64437 : Done 64437 64438 := one at64437
theorem at64438 : batch kept 64438 2 = true := by decide +kernel
theorem tested64438 : Done 64438 64440 := lane at64438
theorem at64440 : job kept 64440 = true := by decide +kernel
theorem tested64440 : Done 64440 64441 := one at64440
theorem at64441p0 : part 64441 0 = true := by decide +kernel
theorem at64441p1 : part 64441 1 = true := by decide +kernel
theorem at64441p2 : part 64441 2 = true := by decide +kernel
theorem at64441p3 : part 64441 3 = true := by decide +kernel
theorem tested64441 : Done 64441 64442 := one (join at64441p0 at64441p1 at64441p2 at64441p3)
theorem at64442 : batch kept 64442 2 = true := by decide +kernel
theorem tested64442 : Done 64442 64444 := lane at64442
theorem at64444p0 : part 64444 0 = true := by decide +kernel
theorem at64444p1 : part 64444 1 = true := by decide +kernel
theorem at64444p2 : part 64444 2 = true := by decide +kernel
theorem at64444p3 : part 64444 3 = true := by decide +kernel
theorem tested64444 : Done 64444 64445 := one (join at64444p0 at64444p1 at64444p2 at64444p3)
theorem at64445 : job kept 64445 = true := by decide +kernel
theorem tested64445 : Done 64445 64446 := one at64445
theorem at64446 : job kept 64446 = true := by decide +kernel
theorem tested64446 : Done 64446 64447 := one at64446
theorem at64447 : batch kept 64447 2 = true := by decide +kernel
theorem tested64447 : Done 64447 64449 := lane at64447
theorem at64449 : job kept 64449 = true := by decide +kernel
theorem tested64449 : Done 64449 64450 := one at64449
theorem at64450 : job kept 64450 = true := by decide +kernel
theorem tested64450 : Done 64450 64451 := one at64450
theorem at64451 : batch kept 64451 2 = true := by decide +kernel
theorem tested64451 : Done 64451 64453 := lane at64451
theorem at64453 : batch kept 64453 2 = true := by decide +kernel
theorem tested64453 : Done 64453 64455 := lane at64453
theorem at64455 : job kept 64455 = true := by decide +kernel
theorem tested64455 : Done 64455 64456 := one at64455
theorem at64456p0 : part 64456 0 = true := by decide +kernel
theorem at64456p1 : part 64456 1 = true := by decide +kernel
theorem at64456p2 : part 64456 2 = true := by decide +kernel
theorem at64456p3 : part 64456 3 = true := by decide +kernel
theorem tested64456 : Done 64456 64457 := one (join at64456p0 at64456p1 at64456p2 at64456p3)
theorem at64457 : job kept 64457 = true := by decide +kernel
theorem tested64457 : Done 64457 64458 := one at64457
theorem at64458 : job kept 64458 = true := by decide +kernel
theorem tested64458 : Done 64458 64459 := one at64458
theorem at64459 : job kept 64459 = true := by decide +kernel
theorem tested64459 : Done 64459 64460 := one at64459
theorem at64460 : batch kept 64460 2 = true := by decide +kernel
theorem tested64460 : Done 64460 64462 := lane at64460
theorem at64462 : job kept 64462 = true := by decide +kernel
theorem tested64462 : Done 64462 64463 := one at64462
theorem at64463 : job kept 64463 = true := by decide +kernel
theorem tested64463 : Done 64463 64464 := one at64463
theorem at64464p0 : part 64464 0 = true := by decide +kernel
theorem at64464p1 : part 64464 1 = true := by decide +kernel
theorem at64464p2 : part 64464 2 = true := by decide +kernel
theorem at64464p3 : part 64464 3 = true := by decide +kernel
theorem tested64464 : Done 64464 64465 := one (join at64464p0 at64464p1 at64464p2 at64464p3)
theorem at64465p0 : part 64465 0 = true := by decide +kernel
theorem at64465p1 : part 64465 1 = true := by decide +kernel
theorem at64465p2 : part 64465 2 = true := by decide +kernel
theorem at64465p3 : part 64465 3 = true := by decide +kernel
theorem tested64465 : Done 64465 64466 := one (join at64465p0 at64465p1 at64465p2 at64465p3)
theorem at64466 : batch kept 64466 2 = true := by decide +kernel
theorem tested64466 : Done 64466 64468 := lane at64466
theorem at64468 : job kept 64468 = true := by decide +kernel
theorem tested64468 : Done 64468 64469 := one at64468
theorem at64469 : batch kept 64469 2 = true := by decide +kernel
theorem tested64469 : Done 64469 64471 := lane at64469
theorem at64471 : job kept 64471 = true := by decide +kernel
theorem tested64471 : Done 64471 64472 := one at64471
theorem at64472 : job kept 64472 = true := by decide +kernel
theorem tested64472 : Done 64472 64473 := one at64472
theorem at64473 : job kept 64473 = true := by decide +kernel
theorem tested64473 : Done 64473 64474 := one at64473
theorem at64474 : job kept 64474 = true := by decide +kernel
theorem tested64474 : Done 64474 64475 := one at64474
theorem at64475 : job kept 64475 = true := by decide +kernel
theorem tested64475 : Done 64475 64476 := one at64475
theorem at64476 : job kept 64476 = true := by decide +kernel
theorem tested64476 : Done 64476 64477 := one at64476
theorem at64477 : batch kept 64477 2 = true := by decide +kernel
theorem tested64477 : Done 64477 64479 := lane at64477
theorem at64479 : job kept 64479 = true := by decide +kernel
theorem tested64479 : Done 64479 64480 := one at64479
theorem at64480 : job kept 64480 = true := by decide +kernel
theorem tested64480 : Done 64480 64481 := one at64480
theorem at64481 : job kept 64481 = true := by decide +kernel
theorem tested64481 : Done 64481 64482 := one at64481
theorem at64482 : job kept 64482 = true := by decide +kernel
theorem tested64482 : Done 64482 64483 := one at64482
theorem at64483 : job kept 64483 = true := by decide +kernel
theorem tested64483 : Done 64483 64484 := one at64483
theorem at64484 : batch kept 64484 2 = true := by decide +kernel
theorem tested64484 : Done 64484 64486 := lane at64484
theorem at64486p0 : part 64486 0 = true := by decide +kernel
theorem at64486p1 : part 64486 1 = true := by decide +kernel
theorem at64486p2 : part 64486 2 = true := by decide +kernel
theorem at64486p3 : part 64486 3 = true := by decide +kernel
theorem tested64486 : Done 64486 64487 := one (join at64486p0 at64486p1 at64486p2 at64486p3)
theorem at64487 : batch kept 64487 2 = true := by decide +kernel
theorem tested64487 : Done 64487 64489 := lane at64487
theorem at64489p0 : part 64489 0 = true := by decide +kernel
theorem at64489p1 : part 64489 1 = true := by decide +kernel
theorem at64489p2 : part 64489 2 = true := by decide +kernel
theorem at64489p3 : part 64489 3 = true := by decide +kernel
theorem tested64489 : Done 64489 64490 := one (join at64489p0 at64489p1 at64489p2 at64489p3)
theorem at64490 : batch kept 64490 2 = true := by decide +kernel
theorem tested64490 : Done 64490 64492 := lane at64490
theorem at64492 : job kept 64492 = true := by decide +kernel
theorem tested64492 : Done 64492 64493 := one at64492
theorem at64493 : batch kept 64493 2 = true := by decide +kernel
theorem tested64493 : Done 64493 64495 := lane at64493
theorem at64495 : batch kept 64495 2 = true := by decide +kernel
theorem tested64495 : Done 64495 64497 := lane at64495
theorem at64497 : job kept 64497 = true := by decide +kernel
theorem tested64497 : Done 64497 64498 := one at64497
theorem at64498 : batch kept 64498 2 = true := by decide +kernel
theorem tested64498 : Done 64498 64500 := lane at64498
theorem at64500p0 : part 64500 0 = true := by decide +kernel
theorem at64500p1 : part 64500 1 = true := by decide +kernel
theorem at64500p2 : part 64500 2 = true := by decide +kernel
theorem at64500p3 : part 64500 3 = true := by decide +kernel
theorem tested64500 : Done 64500 64501 := one (join at64500p0 at64500p1 at64500p2 at64500p3)
theorem at64501 : batch kept 64501 2 = true := by decide +kernel
theorem tested64501 : Done 64501 64503 := lane at64501
theorem at64503 : job kept 64503 = true := by decide +kernel
theorem tested64503 : Done 64503 64504 := one at64503
theorem at64504p0 : part 64504 0 = true := by decide +kernel
theorem at64504p1 : part 64504 1 = true := by decide +kernel
theorem at64504p2 : part 64504 2 = true := by decide +kernel
theorem at64504p3 : part 64504 3 = true := by decide +kernel
theorem tested64504 : Done 64504 64505 := one (join at64504p0 at64504p1 at64504p2 at64504p3)
theorem at64505 : job kept 64505 = true := by decide +kernel
theorem tested64505 : Done 64505 64506 := one at64505
theorem at64506 : job kept 64506 = true := by decide +kernel
theorem tested64506 : Done 64506 64507 := one at64506
theorem at64507 : batch kept 64507 2 = true := by decide +kernel
theorem tested64507 : Done 64507 64509 := lane at64507
theorem at64509 : job kept 64509 = true := by decide +kernel
theorem tested64509 : Done 64509 64510 := one at64509
theorem at64510 : job kept 64510 = true := by decide +kernel
theorem tested64510 : Done 64510 64511 := one at64510
theorem at64511 : batch kept 64511 2 = true := by decide +kernel
theorem tested64511 : Done 64511 64513 := lane at64511
theorem at64513p0 : part 64513 0 = true := by decide +kernel
theorem at64513p1 : part 64513 1 = true := by decide +kernel
theorem at64513p2 : part 64513 2 = true := by decide +kernel
theorem at64513p3 : part 64513 3 = true := by decide +kernel
theorem tested64513 : Done 64513 64514 := one (join at64513p0 at64513p1 at64513p2 at64513p3)
theorem at64514 : batch kept 64514 2 = true := by decide +kernel
theorem tested64514 : Done 64514 64516 := lane at64514
theorem at64516p0 : part 64516 0 = true := by decide +kernel
theorem at64516p1 : part 64516 1 = true := by decide +kernel
theorem at64516p2 : part 64516 2 = true := by decide +kernel
theorem at64516p3 : part 64516 3 = true := by decide +kernel
theorem tested64516 : Done 64516 64517 := one (join at64516p0 at64516p1 at64516p2 at64516p3)
theorem at64517 : batch kept 64517 2 = true := by decide +kernel
theorem tested64517 : Done 64517 64519 := lane at64517
theorem at64519 : job kept 64519 = true := by decide +kernel
theorem tested64519 : Done 64519 64520 := one at64519
theorem at64520 : job kept 64520 = true := by decide +kernel
theorem tested64520 : Done 64520 64521 := one at64520
theorem at64521p0 : part 64521 0 = true := by decide +kernel
theorem at64521p1 : part 64521 1 = true := by decide +kernel
theorem at64521p2 : part 64521 2 = true := by decide +kernel
theorem at64521p3 : part 64521 3 = true := by decide +kernel
theorem tested64521 : Done 64521 64522 := one (join at64521p0 at64521p1 at64521p2 at64521p3)
theorem at64522 : batch kept 64522 2 = true := by decide +kernel
theorem tested64522 : Done 64522 64524 := lane at64522
theorem at64524 : job kept 64524 = true := by decide +kernel
theorem tested64524 : Done 64524 64525 := one at64524
theorem at64525 : job kept 64525 = true := by decide +kernel
theorem tested64525 : Done 64525 64526 := one at64525
theorem at64526 : batch kept 64526 2 = true := by decide +kernel
theorem tested64526 : Done 64526 64528 := lane at64526
theorem at64528 : job kept 64528 = true := by decide +kernel
theorem tested64528 : Done 64528 64529 := one at64528
theorem at64529 : job kept 64529 = true := by decide +kernel
theorem tested64529 : Done 64529 64530 := one at64529
theorem at64530 : job kept 64530 = true := by decide +kernel
theorem tested64530 : Done 64530 64531 := one at64530
theorem at64531 : job kept 64531 = true := by decide +kernel
theorem tested64531 : Done 64531 64532 := one at64531
theorem at64532 : batch kept 64532 2 = true := by decide +kernel
theorem tested64532 : Done 64532 64534 := lane at64532
theorem at64534p0 : part 64534 0 = true := by decide +kernel
theorem at64534p1 : part 64534 1 = true := by decide +kernel
theorem at64534p2 : part 64534 2 = true := by decide +kernel
theorem at64534p3 : part 64534 3 = true := by decide +kernel
theorem tested64534 : Done 64534 64535 := one (join at64534p0 at64534p1 at64534p2 at64534p3)
theorem at64535 : job kept 64535 = true := by decide +kernel
theorem tested64535 : Done 64535 64536 := one at64535
theorem at64536 : job kept 64536 = true := by decide +kernel
theorem tested64536 : Done 64536 64537 := one at64536
theorem at64537 : job kept 64537 = true := by decide +kernel
theorem tested64537 : Done 64537 64538 := one at64537
theorem at64538 : batch kept 64538 2 = true := by decide +kernel
theorem tested64538 : Done 64538 64540 := lane at64538
theorem at64540 : job kept 64540 = true := by decide +kernel
theorem tested64540 : Done 64540 64541 := one at64540
theorem at64541 : batch kept 64541 2 = true := by decide +kernel
theorem tested64541 : Done 64541 64543 := lane at64541
theorem at64543 : batch kept 64543 2 = true := by decide +kernel
theorem tested64543 : Done 64543 64545 := lane at64543
theorem at64545 : job kept 64545 = true := by decide +kernel
theorem tested64545 : Done 64545 64546 := one at64545
theorem at64546p0 : part 64546 0 = true := by decide +kernel
theorem at64546p1 : part 64546 1 = true := by decide +kernel
theorem at64546p2 : part 64546 2 = true := by decide +kernel
theorem at64546p3 : part 64546 3 = true := by decide +kernel
theorem tested64546 : Done 64546 64547 := one (join at64546p0 at64546p1 at64546p2 at64546p3)
theorem at64547 : job kept 64547 = true := by decide +kernel
theorem tested64547 : Done 64547 64548 := one at64547
theorem at64548 : job kept 64548 = true := by decide +kernel
theorem tested64548 : Done 64548 64549 := one at64548
theorem at64549 : job kept 64549 = true := by decide +kernel
theorem tested64549 : Done 64549 64550 := one at64549
theorem at64550 : batch kept 64550 2 = true := by decide +kernel
theorem tested64550 : Done 64550 64552 := lane at64550
theorem at64552 : job kept 64552 = true := by decide +kernel
theorem tested64552 : Done 64552 64553 := one at64552
theorem at64553 : job kept 64553 = true := by decide +kernel
theorem tested64553 : Done 64553 64554 := one at64553
theorem at64554 : job kept 64554 = true := by decide +kernel
theorem tested64554 : Done 64554 64555 := one at64554
theorem at64555 : job kept 64555 = true := by decide +kernel
theorem tested64555 : Done 64555 64556 := one at64555
theorem at64556 : batch kept 64556 2 = true := by decide +kernel
theorem tested64556 : Done 64556 64558 := lane at64556
theorem at64558 : batch kept 64558 2 = true := by decide +kernel
theorem tested64558 : Done 64558 64560 := lane at64558
theorem at64560 : job kept 64560 = true := by decide +kernel
theorem tested64560 : Done 64560 64561 := one at64560
theorem at64561p0 : part 64561 0 = true := by decide +kernel
theorem at64561p1 : part 64561 1 = true := by decide +kernel
theorem at64561p2 : part 64561 2 = true := by decide +kernel
theorem at64561p3 : part 64561 3 = true := by decide +kernel
theorem tested64561 : Done 64561 64562 := one (join at64561p0 at64561p1 at64561p2 at64561p3)
theorem at64562 : batch kept 64562 2 = true := by decide +kernel
theorem tested64562 : Done 64562 64564 := lane at64562
theorem at64564p0 : part 64564 0 = true := by decide +kernel
theorem at64564p1 : part 64564 1 = true := by decide +kernel
theorem at64564p2 : part 64564 2 = true := by decide +kernel
theorem at64564p3 : part 64564 3 = true := by decide +kernel
theorem tested64564 : Done 64564 64565 := one (join at64564p0 at64564p1 at64564p2 at64564p3)
theorem at64565 : batch kept 64565 2 = true := by decide +kernel
theorem tested64565 : Done 64565 64567 := lane at64565
theorem at64567 : batch kept 64567 2 = true := by decide +kernel
theorem tested64567 : Done 64567 64569 := lane at64567
theorem at64569p0 : part 64569 0 = true := by decide +kernel
theorem at64569p1 : part 64569 1 = true := by decide +kernel
theorem at64569p2 : part 64569 2 = true := by decide +kernel
theorem at64569p3 : part 64569 3 = true := by decide +kernel
theorem tested64569 : Done 64569 64570 := one (join at64569p0 at64569p1 at64569p2 at64569p3)
theorem at64570 : job kept 64570 = true := by decide +kernel
theorem tested64570 : Done 64570 64571 := one at64570
theorem at64571 : batch kept 64571 2 = true := by decide +kernel
theorem tested64571 : Done 64571 64573 := lane at64571
theorem at64573 : batch kept 64573 2 = true := by decide +kernel
theorem tested64573 : Done 64573 64575 := lane at64573
theorem at64575 : job kept 64575 = true := by decide +kernel
theorem tested64575 : Done 64575 64576 := one at64575
theorem at64576p0 : part 64576 0 = true := by decide +kernel
theorem at64576p1 : part 64576 1 = true := by decide +kernel
theorem at64576p2 : part 64576 2 = true := by decide +kernel
theorem at64576p3 : part 64576 3 = true := by decide +kernel
theorem tested64576 : Done 64576 64577 := one (join at64576p0 at64576p1 at64576p2 at64576p3)
theorem at64577 : batch kept 64577 2 = true := by decide +kernel
theorem tested64577 : Done 64577 64579 := lane at64577
theorem at64579 : job kept 64579 = true := by decide +kernel
theorem tested64579 : Done 64579 64580 := one at64579
theorem at64580 : job kept 64580 = true := by decide +kernel
theorem tested64580 : Done 64580 64581 := one at64580
theorem at64581 : job kept 64581 = true := by decide +kernel
theorem tested64581 : Done 64581 64582 := one at64581
theorem at64582 : batch kept 64582 2 = true := by decide +kernel
theorem tested64582 : Done 64582 64584 := lane at64582
theorem at64584 : job kept 64584 = true := by decide +kernel
theorem tested64584 : Done 64584 64585 := one at64584
theorem at64585p0 : part 64585 0 = true := by decide +kernel
theorem at64585p1 : part 64585 1 = true := by decide +kernel
theorem at64585p2 : part 64585 2 = true := by decide +kernel
theorem at64585p3 : part 64585 3 = true := by decide +kernel
theorem tested64585 : Done 64585 64586 := one (join at64585p0 at64585p1 at64585p2 at64585p3)
theorem at64586 : batch kept 64586 2 = true := by decide +kernel
theorem tested64586 : Done 64586 64588 := lane at64586
theorem at64588 : job kept 64588 = true := by decide +kernel
theorem tested64588 : Done 64588 64589 := one at64588
theorem at64589 : job kept 64589 = true := by decide +kernel
theorem tested64589 : Done 64589 64590 := one at64589
theorem at64590 : job kept 64590 = true := by decide +kernel
theorem tested64590 : Done 64590 64591 := one at64590
theorem at64591 : job kept 64591 = true := by decide +kernel
theorem tested64591 : Done 64591 64592 := one at64591
theorem at64592 : batch kept 64592 2 = true := by decide +kernel
theorem tested64592 : Done 64592 64594 := lane at64592
theorem at64594 : job kept 64594 = true := by decide +kernel
theorem tested64594 : Done 64594 64595 := one at64594
theorem at64595 : job kept 64595 = true := by decide +kernel
theorem tested64595 : Done 64595 64596 := one at64595
theorem at64596 : job kept 64596 = true := by decide +kernel
theorem tested64596 : Done 64596 64597 := one at64596
theorem at64597 : batch kept 64597 2 = true := by decide +kernel
theorem tested64597 : Done 64597 64599 := lane at64597
theorem at64599 : job kept 64599 = true := by decide +kernel
theorem tested64599 : Done 64599 64600 := one at64599
theorem at64600 : job kept 64600 = true := by decide +kernel
theorem tested64600 : Done 64600 64601 := one at64600
theorem at64601 : job kept 64601 = true := by decide +kernel
theorem tested64601 : Done 64601 64602 := one at64601
theorem at64602 : batch kept 64602 2 = true := by decide +kernel
theorem tested64602 : Done 64602 64604 := lane at64602
theorem at64604 : job kept 64604 = true := by decide +kernel
theorem tested64604 : Done 64604 64605 := one at64604
theorem at64605 : job kept 64605 = true := by decide +kernel
theorem tested64605 : Done 64605 64606 := one at64605
theorem at64606 : job kept 64606 = true := by decide +kernel
theorem tested64606 : Done 64606 64607 := one at64606
theorem at64607 : batch kept 64607 2 = true := by decide +kernel
theorem tested64607 : Done 64607 64609 := lane at64607
theorem at64609p0 : part 64609 0 = true := by decide +kernel
theorem at64609p1 : part 64609 1 = true := by decide +kernel
theorem at64609p2 : part 64609 2 = true := by decide +kernel
theorem at64609p3 : part 64609 3 = true := by decide +kernel
theorem tested64609 : Done 64609 64610 := one (join at64609p0 at64609p1 at64609p2 at64609p3)
theorem at64610 : batch kept 64610 2 = true := by decide +kernel
theorem tested64610 : Done 64610 64612 := lane at64610
theorem at64612p0 : part 64612 0 = true := by decide +kernel
theorem at64612p1 : part 64612 1 = true := by decide +kernel
theorem at64612p2 : part 64612 2 = true := by decide +kernel
theorem at64612p3 : part 64612 3 = true := by decide +kernel
theorem tested64612 : Done 64612 64613 := one (join at64612p0 at64612p1 at64612p2 at64612p3)
theorem at64613 : batch kept 64613 2 = true := by decide +kernel
theorem tested64613 : Done 64613 64615 := lane at64613
theorem at64615 : job kept 64615 = true := by decide +kernel
theorem tested64615 : Done 64615 64616 := one at64615
theorem at64616 : job kept 64616 = true := by decide +kernel
theorem tested64616 : Done 64616 64617 := one at64616
theorem at64617 : job kept 64617 = true := by decide +kernel
theorem tested64617 : Done 64617 64618 := one at64617
theorem at64618 : job kept 64618 = true := by decide +kernel
theorem tested64618 : Done 64618 64619 := one at64618

theorem page64337 : Done 64337 64619 :=
  (pair (pair (pair (pair (pair (pair (pair tested64337 (pair tested64338 tested64339)) (pair tested64340 (pair tested64342 tested64344))) (pair (pair tested64345 (pair tested64346 tested64348)) (pair (pair tested64349 tested64350) (pair tested64351 tested64352)))) (pair (pair (pair tested64353 (pair tested64354 tested64355)) (pair (pair tested64356 tested64357) (pair tested64359 tested64360))) (pair (pair tested64361 (pair tested64363 tested64365)) (pair (pair tested64366 tested64367) (pair tested64369 tested64370))))) (pair (pair (pair (pair tested64372 (pair tested64373 tested64374)) (pair tested64375 (pair tested64377 tested64378))) (pair (pair tested64379 (pair tested64380 tested64381)) (pair (pair tested64382 tested64384) (pair tested64385 tested64386)))) (pair (pair (pair tested64387 (pair tested64389 tested64390)) (pair (pair tested64391 tested64392) (pair tested64393 tested64394))) (pair (pair tested64396 (pair tested64397 tested64399)) (pair (pair tested64400 tested64401) (pair tested64402 tested64403)))))) (pair (pair (pair (pair (pair tested64404 (pair tested64405 tested64407)) (pair tested64408 (pair tested64409 tested64410))) (pair (pair tested64411 (pair tested64413 tested64414)) (pair (pair tested64415 tested64416) (pair tested64417 tested64418)))) (pair (pair (pair tested64420 (pair tested64421 tested64423)) (pair (pair tested64425 tested64426) (pair tested64427 tested64429))) (pair (pair tested64430 (pair tested64432 tested64433)) (pair (pair tested64434 tested64435) (pair tested64436 tested64437))))) (pair (pair (pair (pair tested64438 (pair tested64440 tested64441)) (pair (pair tested64442 tested64444) (pair tested64445 tested64446))) (pair (pair tested64447 (pair tested64449 tested64450)) (pair (pair tested64451 tested64453) (pair tested64455 tested64456)))) (pair (pair (pair tested64457 (pair tested64458 tested64459)) (pair (pair tested64460 tested64462) (pair tested64463 tested64464))) (pair (pair tested64465 (pair tested64466 tested64468)) (pair (pair tested64469 tested64471) (pair tested64472 tested64473))))))) (pair (pair (pair (pair (pair (pair tested64474 (pair tested64475 tested64476)) (pair tested64477 (pair tested64479 tested64480))) (pair (pair tested64481 (pair tested64482 tested64483)) (pair (pair tested64484 tested64486) (pair tested64487 tested64489)))) (pair (pair (pair tested64490 (pair tested64492 tested64493)) (pair (pair tested64495 tested64497) (pair tested64498 tested64500))) (pair (pair tested64501 (pair tested64503 tested64504)) (pair (pair tested64505 tested64506) (pair tested64507 tested64509))))) (pair (pair (pair (pair tested64510 (pair tested64511 tested64513)) (pair (pair tested64514 tested64516) (pair tested64517 tested64519))) (pair (pair tested64520 (pair tested64521 tested64522)) (pair (pair tested64524 tested64525) (pair tested64526 tested64528)))) (pair (pair (pair tested64529 (pair tested64530 tested64531)) (pair (pair tested64532 tested64534) (pair tested64535 tested64536))) (pair (pair tested64537 (pair tested64538 tested64540)) (pair (pair tested64541 tested64543) (pair tested64545 tested64546)))))) (pair (pair (pair (pair (pair tested64547 (pair tested64548 tested64549)) (pair tested64550 (pair tested64552 tested64553))) (pair (pair tested64554 (pair tested64555 tested64556)) (pair (pair tested64558 tested64560) (pair tested64561 tested64562)))) (pair (pair (pair tested64564 (pair tested64565 tested64567)) (pair (pair tested64569 tested64570) (pair tested64571 tested64573))) (pair (pair tested64575 (pair tested64576 tested64577)) (pair (pair tested64579 tested64580) (pair tested64581 tested64582))))) (pair (pair (pair (pair tested64584 (pair tested64585 tested64586)) (pair (pair tested64588 tested64589) (pair tested64590 tested64591))) (pair (pair tested64592 (pair tested64594 tested64595)) (pair (pair tested64596 tested64597) (pair tested64599 tested64600)))) (pair (pair (pair tested64601 (pair tested64602 tested64604)) (pair (pair tested64605 tested64606) (pair tested64607 tested64609))) (pair (pair tested64610 (pair tested64612 tested64613)) (pair (pair tested64615 tested64616) (pair tested64617 tested64618))))))))

end A366724.Junco
#print axioms A366724.Junco.page64337
