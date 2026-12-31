import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at26354 : job kept 26354 = true := by decide +kernel
theorem tested26354 : Done 26354 26355 := one at26354
theorem at26355 : job kept 26355 = true := by decide +kernel
theorem tested26355 : Done 26355 26356 := one at26355
theorem at26356p0 : part 26356 0 = true := by decide +kernel
theorem at26356p1 : part 26356 1 = true := by decide +kernel
theorem at26356p2 : part 26356 2 = true := by decide +kernel
theorem at26356p3 : part 26356 3 = true := by decide +kernel
theorem tested26356 : Done 26356 26357 := one (join at26356p0 at26356p1 at26356p2 at26356p3)
theorem at26357 : batch kept 26357 2 = true := by decide +kernel
theorem tested26357 : Done 26357 26359 := lane at26357
theorem at26359 : job kept 26359 = true := by decide +kernel
theorem tested26359 : Done 26359 26360 := one at26359
theorem at26360 : job kept 26360 = true := by decide +kernel
theorem tested26360 : Done 26360 26361 := one at26360
theorem at26361p0 : part 26361 0 = true := by decide +kernel
theorem at26361p1 : part 26361 1 = true := by decide +kernel
theorem at26361p2 : part 26361 2 = true := by decide +kernel
theorem at26361p3 : part 26361 3 = true := by decide +kernel
theorem tested26361 : Done 26361 26362 := one (join at26361p0 at26361p1 at26361p2 at26361p3)
theorem at26362 : job kept 26362 = true := by decide +kernel
theorem tested26362 : Done 26362 26363 := one at26362
theorem at26363 : job kept 26363 = true := by decide +kernel
theorem tested26363 : Done 26363 26364 := one at26363
theorem at26364p0 : part 26364 0 = true := by decide +kernel
theorem at26364p1 : part 26364 1 = true := by decide +kernel
theorem at26364p2 : part 26364 2 = true := by decide +kernel
theorem at26364p3 : part 26364 3 = true := by decide +kernel
theorem tested26364 : Done 26364 26365 := one (join at26364p0 at26364p1 at26364p2 at26364p3)
theorem at26365 : job kept 26365 = true := by decide +kernel
theorem tested26365 : Done 26365 26366 := one at26365
theorem at26366 : batch kept 26366 2 = true := by decide +kernel
theorem tested26366 : Done 26366 26368 := lane at26366
theorem at26368p0 : part 26368 0 = true := by decide +kernel
theorem at26368p1 : part 26368 1 = true := by decide +kernel
theorem at26368p2 : part 26368 2 = true := by decide +kernel
theorem at26368p3 : part 26368 3 = true := by decide +kernel
theorem tested26368 : Done 26368 26369 := one (join at26368p0 at26368p1 at26368p2 at26368p3)
theorem at26369 : job kept 26369 = true := by decide +kernel
theorem tested26369 : Done 26369 26370 := one at26369
theorem at26370 : job kept 26370 = true := by decide +kernel
theorem tested26370 : Done 26370 26371 := one at26370
theorem at26371 : job kept 26371 = true := by decide +kernel
theorem tested26371 : Done 26371 26372 := one at26371
theorem at26372 : batch kept 26372 2 = true := by decide +kernel
theorem tested26372 : Done 26372 26374 := lane at26372
theorem at26374p0 : part 26374 0 = true := by decide +kernel
theorem at26374p1 : part 26374 1 = true := by decide +kernel
theorem at26374p2 : part 26374 2 = true := by decide +kernel
theorem at26374p3 : part 26374 3 = true := by decide +kernel
theorem tested26374 : Done 26374 26375 := one (join at26374p0 at26374p1 at26374p2 at26374p3)
theorem at26375 : job kept 26375 = true := by decide +kernel
theorem tested26375 : Done 26375 26376 := one at26375
theorem at26376p0 : part 26376 0 = true := by decide +kernel
theorem at26376p1 : part 26376 1 = true := by decide +kernel
theorem at26376p2 : part 26376 2 = true := by decide +kernel
theorem at26376p3 : part 26376 3 = true := by decide +kernel
theorem tested26376 : Done 26376 26377 := one (join at26376p0 at26376p1 at26376p2 at26376p3)
theorem at26377p0 : part 26377 0 = true := by decide +kernel
theorem at26377p1 : part 26377 1 = true := by decide +kernel
theorem at26377p2 : part 26377 2 = true := by decide +kernel
theorem at26377p3 : part 26377 3 = true := by decide +kernel
theorem tested26377 : Done 26377 26378 := one (join at26377p0 at26377p1 at26377p2 at26377p3)
theorem at26378 : batch kept 26378 2 = true := by decide +kernel
theorem tested26378 : Done 26378 26380 := lane at26378
theorem at26380p0 : part 26380 0 = true := by decide +kernel
theorem at26380p1 : part 26380 1 = true := by decide +kernel
theorem at26380p2 : part 26380 2 = true := by decide +kernel
theorem at26380p3 : part 26380 3 = true := by decide +kernel
theorem tested26380 : Done 26380 26381 := one (join at26380p0 at26380p1 at26380p2 at26380p3)
theorem at26381 : job kept 26381 = true := by decide +kernel
theorem tested26381 : Done 26381 26382 := one at26381
theorem at26382 : job kept 26382 = true := by decide +kernel
theorem tested26382 : Done 26382 26383 := one at26382
theorem at26383 : job kept 26383 = true := by decide +kernel
theorem tested26383 : Done 26383 26384 := one at26383
theorem at26384 : job kept 26384 = true := by decide +kernel
theorem tested26384 : Done 26384 26385 := one at26384
theorem at26385p0 : part 26385 0 = true := by decide +kernel
theorem at26385p1 : part 26385 1 = true := by decide +kernel
theorem at26385p2 : part 26385 2 = true := by decide +kernel
theorem at26385p3 : part 26385 3 = true := by decide +kernel
theorem tested26385 : Done 26385 26386 := one (join at26385p0 at26385p1 at26385p2 at26385p3)
theorem at26386p0 : part 26386 0 = true := by decide +kernel
theorem at26386p1 : part 26386 1 = true := by decide +kernel
theorem at26386p2 : part 26386 2 = true := by decide +kernel
theorem at26386p3 : part 26386 3 = true := by decide +kernel
theorem tested26386 : Done 26386 26387 := one (join at26386p0 at26386p1 at26386p2 at26386p3)
theorem at26387 : job kept 26387 = true := by decide +kernel
theorem tested26387 : Done 26387 26388 := one at26387
theorem at26388 : job kept 26388 = true := by decide +kernel
theorem tested26388 : Done 26388 26389 := one at26388
theorem at26389 : job kept 26389 = true := by decide +kernel
theorem tested26389 : Done 26389 26390 := one at26389
theorem at26390 : job kept 26390 = true := by decide +kernel
theorem tested26390 : Done 26390 26391 := one at26390
theorem at26391 : job kept 26391 = true := by decide +kernel
theorem tested26391 : Done 26391 26392 := one at26391
theorem at26392p0 : part 26392 0 = true := by decide +kernel
theorem at26392p1 : part 26392 1 = true := by decide +kernel
theorem at26392p2 : part 26392 2 = true := by decide +kernel
theorem at26392p3 : part 26392 3 = true := by decide +kernel
theorem tested26392 : Done 26392 26393 := one (join at26392p0 at26392p1 at26392p2 at26392p3)
theorem at26393 : job kept 26393 = true := by decide +kernel
theorem tested26393 : Done 26393 26394 := one at26393
theorem at26394 : job kept 26394 = true := by decide +kernel
theorem tested26394 : Done 26394 26395 := one at26394
theorem at26395 : job kept 26395 = true := by decide +kernel
theorem tested26395 : Done 26395 26396 := one at26395
theorem at26396 : job kept 26396 = true := by decide +kernel
theorem tested26396 : Done 26396 26397 := one at26396
theorem at26397 : job kept 26397 = true := by decide +kernel
theorem tested26397 : Done 26397 26398 := one at26397
theorem at26398 : job kept 26398 = true := by decide +kernel
theorem tested26398 : Done 26398 26399 := one at26398
theorem at26399 : job kept 26399 = true := by decide +kernel
theorem tested26399 : Done 26399 26400 := one at26399
theorem at26400 : job kept 26400 = true := by decide +kernel
theorem tested26400 : Done 26400 26401 := one at26400
theorem at26401p0 : part 26401 0 = true := by decide +kernel
theorem at26401p1 : part 26401 1 = true := by decide +kernel
theorem at26401p2 : part 26401 2 = true := by decide +kernel
theorem at26401p3 : part 26401 3 = true := by decide +kernel
theorem tested26401 : Done 26401 26402 := one (join at26401p0 at26401p1 at26401p2 at26401p3)
theorem at26402 : batch kept 26402 2 = true := by decide +kernel
theorem tested26402 : Done 26402 26404 := lane at26402
theorem at26404p0 : part 26404 0 = true := by decide +kernel
theorem at26404p1 : part 26404 1 = true := by decide +kernel
theorem at26404p2 : part 26404 2 = true := by decide +kernel
theorem at26404p3 : part 26404 3 = true := by decide +kernel
theorem tested26404 : Done 26404 26405 := one (join at26404p0 at26404p1 at26404p2 at26404p3)
theorem at26405 : job kept 26405 = true := by decide +kernel
theorem tested26405 : Done 26405 26406 := one at26405
theorem at26406 : job kept 26406 = true := by decide +kernel
theorem tested26406 : Done 26406 26407 := one at26406
theorem at26407 : batch kept 26407 2 = true := by decide +kernel
theorem tested26407 : Done 26407 26409 := lane at26407
theorem at26409p0 : part 26409 0 = true := by decide +kernel
theorem at26409p1 : part 26409 1 = true := by decide +kernel
theorem at26409p2 : part 26409 2 = true := by decide +kernel
theorem at26409p3 : part 26409 3 = true := by decide +kernel
theorem tested26409 : Done 26409 26410 := one (join at26409p0 at26409p1 at26409p2 at26409p3)
theorem at26410p0 : part 26410 0 = true := by decide +kernel
theorem at26410p1 : part 26410 1 = true := by decide +kernel
theorem at26410p2 : part 26410 2 = true := by decide +kernel
theorem at26410p3 : part 26410 3 = true := by decide +kernel
theorem tested26410 : Done 26410 26411 := one (join at26410p0 at26410p1 at26410p2 at26410p3)
theorem at26411 : job kept 26411 = true := by decide +kernel
theorem tested26411 : Done 26411 26412 := one at26411
theorem at26412 : job kept 26412 = true := by decide +kernel
theorem tested26412 : Done 26412 26413 := one at26412
theorem at26413 : job kept 26413 = true := by decide +kernel
theorem tested26413 : Done 26413 26414 := one at26413
theorem at26414 : batch kept 26414 2 = true := by decide +kernel
theorem tested26414 : Done 26414 26416 := lane at26414
theorem at26416p0 : part 26416 0 = true := by decide +kernel
theorem at26416p1 : part 26416 1 = true := by decide +kernel
theorem at26416p2 : part 26416 2 = true := by decide +kernel
theorem at26416p3 : part 26416 3 = true := by decide +kernel
theorem tested26416 : Done 26416 26417 := one (join at26416p0 at26416p1 at26416p2 at26416p3)
theorem at26417 : job kept 26417 = true := by decide +kernel
theorem tested26417 : Done 26417 26418 := one at26417
theorem at26418 : job kept 26418 = true := by decide +kernel
theorem tested26418 : Done 26418 26419 := one at26418
theorem at26419 : job kept 26419 = true := by decide +kernel
theorem tested26419 : Done 26419 26420 := one at26419
theorem at26420 : job kept 26420 = true := by decide +kernel
theorem tested26420 : Done 26420 26421 := one at26420
theorem at26421 : job kept 26421 = true := by decide +kernel
theorem tested26421 : Done 26421 26422 := one at26421
theorem at26422 : job kept 26422 = true := by decide +kernel
theorem tested26422 : Done 26422 26423 := one at26422
theorem at26423 : job kept 26423 = true := by decide +kernel
theorem tested26423 : Done 26423 26424 := one at26423
theorem at26424p0 : part 26424 0 = true := by decide +kernel
theorem at26424p1 : part 26424 1 = true := by decide +kernel
theorem at26424p2 : part 26424 2 = true := by decide +kernel
theorem at26424p3 : part 26424 3 = true := by decide +kernel
theorem tested26424 : Done 26424 26425 := one (join at26424p0 at26424p1 at26424p2 at26424p3)
theorem at26425p0 : part 26425 0 = true := by decide +kernel
theorem at26425p1 : part 26425 1 = true := by decide +kernel
theorem at26425p2 : part 26425 2 = true := by decide +kernel
theorem at26425p3 : part 26425 3 = true := by decide +kernel
theorem tested26425 : Done 26425 26426 := one (join at26425p0 at26425p1 at26425p2 at26425p3)
theorem at26426 : job kept 26426 = true := by decide +kernel
theorem tested26426 : Done 26426 26427 := one at26426
theorem at26427 : job kept 26427 = true := by decide +kernel
theorem tested26427 : Done 26427 26428 := one at26427
theorem at26428 : job kept 26428 = true := by decide +kernel
theorem tested26428 : Done 26428 26429 := one at26428
theorem at26429 : job kept 26429 = true := by decide +kernel
theorem tested26429 : Done 26429 26430 := one at26429
theorem at26430 : job kept 26430 = true := by decide +kernel
theorem tested26430 : Done 26430 26431 := one at26430
theorem at26431 : job kept 26431 = true := by decide +kernel
theorem tested26431 : Done 26431 26432 := one at26431
theorem at26432 : job kept 26432 = true := by decide +kernel
theorem tested26432 : Done 26432 26433 := one at26432
theorem at26433p0 : part 26433 0 = true := by decide +kernel
theorem at26433p1 : part 26433 1 = true := by decide +kernel
theorem at26433p2 : part 26433 2 = true := by decide +kernel
theorem at26433p3 : part 26433 3 = true := by decide +kernel
theorem tested26433 : Done 26433 26434 := one (join at26433p0 at26433p1 at26433p2 at26433p3)
theorem at26434p0 : part 26434 0 = true := by decide +kernel
theorem at26434p1 : part 26434 1 = true := by decide +kernel
theorem at26434p2 : part 26434 2 = true := by decide +kernel
theorem at26434p3 : part 26434 3 = true := by decide +kernel
theorem tested26434 : Done 26434 26435 := one (join at26434p0 at26434p1 at26434p2 at26434p3)
theorem at26435 : job kept 26435 = true := by decide +kernel
theorem tested26435 : Done 26435 26436 := one at26435
theorem at26436 : job kept 26436 = true := by decide +kernel
theorem tested26436 : Done 26436 26437 := one at26436
theorem at26437 : batch kept 26437 2 = true := by decide +kernel
theorem tested26437 : Done 26437 26439 := lane at26437
theorem at26439 : job kept 26439 = true := by decide +kernel
theorem tested26439 : Done 26439 26440 := one at26439
theorem at26440p0 : part 26440 0 = true := by decide +kernel
theorem at26440p1 : part 26440 1 = true := by decide +kernel
theorem at26440p2 : part 26440 2 = true := by decide +kernel
theorem at26440p3 : part 26440 3 = true := by decide +kernel
theorem tested26440 : Done 26440 26441 := one (join at26440p0 at26440p1 at26440p2 at26440p3)
theorem at26441 : job kept 26441 = true := by decide +kernel
theorem tested26441 : Done 26441 26442 := one at26441
theorem at26442 : job kept 26442 = true := by decide +kernel
theorem tested26442 : Done 26442 26443 := one at26442
theorem at26443 : job kept 26443 = true := by decide +kernel
theorem tested26443 : Done 26443 26444 := one at26443
theorem at26444 : job kept 26444 = true := by decide +kernel
theorem tested26444 : Done 26444 26445 := one at26444
theorem at26445 : job kept 26445 = true := by decide +kernel
theorem tested26445 : Done 26445 26446 := one at26445
theorem at26446p0 : part 26446 0 = true := by decide +kernel
theorem at26446p1 : part 26446 1 = true := by decide +kernel
theorem at26446p2 : part 26446 2 = true := by decide +kernel
theorem at26446p3 : part 26446 3 = true := by decide +kernel
theorem tested26446 : Done 26446 26447 := one (join at26446p0 at26446p1 at26446p2 at26446p3)
theorem at26447 : job kept 26447 = true := by decide +kernel
theorem tested26447 : Done 26447 26448 := one at26447
theorem at26448 : job kept 26448 = true := by decide +kernel
theorem tested26448 : Done 26448 26449 := one at26448
theorem at26449p0 : part 26449 0 = true := by decide +kernel
theorem at26449p1 : part 26449 1 = true := by decide +kernel
theorem at26449p2 : part 26449 2 = true := by decide +kernel
theorem at26449p3 : part 26449 3 = true := by decide +kernel
theorem tested26449 : Done 26449 26450 := one (join at26449p0 at26449p1 at26449p2 at26449p3)
theorem at26450 : batch kept 26450 2 = true := by decide +kernel
theorem tested26450 : Done 26450 26452 := lane at26450
theorem at26452p0 : part 26452 0 = true := by decide +kernel
theorem at26452p1 : part 26452 1 = true := by decide +kernel
theorem at26452p2 : part 26452 2 = true := by decide +kernel
theorem at26452p3 : part 26452 3 = true := by decide +kernel
theorem tested26452 : Done 26452 26453 := one (join at26452p0 at26452p1 at26452p2 at26452p3)
theorem at26453 : job kept 26453 = true := by decide +kernel
theorem tested26453 : Done 26453 26454 := one at26453
theorem at26454 : job kept 26454 = true := by decide +kernel
theorem tested26454 : Done 26454 26455 := one at26454
theorem at26455 : job kept 26455 = true := by decide +kernel
theorem tested26455 : Done 26455 26456 := one at26455
theorem at26456 : job kept 26456 = true := by decide +kernel
theorem tested26456 : Done 26456 26457 := one at26456
theorem at26457 : job kept 26457 = true := by decide +kernel
theorem tested26457 : Done 26457 26458 := one at26457
theorem at26458 : job kept 26458 = true := by decide +kernel
theorem tested26458 : Done 26458 26459 := one at26458
theorem at26459 : job kept 26459 = true := by decide +kernel
theorem tested26459 : Done 26459 26460 := one at26459
theorem at26460 : job kept 26460 = true := by decide +kernel
theorem tested26460 : Done 26460 26461 := one at26460
theorem at26461 : job kept 26461 = true := by decide +kernel
theorem tested26461 : Done 26461 26462 := one at26461
theorem at26462 : batch kept 26462 2 = true := by decide +kernel
theorem tested26462 : Done 26462 26464 := lane at26462
theorem at26464p0 : part 26464 0 = true := by decide +kernel
theorem at26464p1 : part 26464 1 = true := by decide +kernel
theorem at26464p2 : part 26464 2 = true := by decide +kernel
theorem at26464p3 : part 26464 3 = true := by decide +kernel
theorem tested26464 : Done 26464 26465 := one (join at26464p0 at26464p1 at26464p2 at26464p3)
theorem at26465 : job kept 26465 = true := by decide +kernel
theorem tested26465 : Done 26465 26466 := one at26465
theorem at26466p0 : part 26466 0 = true := by decide +kernel
theorem at26466p1 : part 26466 1 = true := by decide +kernel
theorem at26466p2 : part 26466 2 = true := by decide +kernel
theorem at26466p3 : part 26466 3 = true := by decide +kernel
theorem tested26466 : Done 26466 26467 := one (join at26466p0 at26466p1 at26466p2 at26466p3)
theorem at26467 : job kept 26467 = true := by decide +kernel
theorem tested26467 : Done 26467 26468 := one at26467
theorem at26468 : job kept 26468 = true := by decide +kernel
theorem tested26468 : Done 26468 26469 := one at26468
theorem at26469 : job kept 26469 = true := by decide +kernel
theorem tested26469 : Done 26469 26470 := one at26469
theorem at26470 : job kept 26470 = true := by decide +kernel
theorem tested26470 : Done 26470 26471 := one at26470
theorem at26471 : job kept 26471 = true := by decide +kernel
theorem tested26471 : Done 26471 26472 := one at26471
theorem at26472 : job kept 26472 = true := by decide +kernel
theorem tested26472 : Done 26472 26473 := one at26472
theorem at26473p0 : part 26473 0 = true := by decide +kernel
theorem at26473p1 : part 26473 1 = true := by decide +kernel
theorem at26473p2 : part 26473 2 = true := by decide +kernel
theorem at26473p3 : part 26473 3 = true := by decide +kernel
theorem tested26473 : Done 26473 26474 := one (join at26473p0 at26473p1 at26473p2 at26473p3)
theorem at26474 : job kept 26474 = true := by decide +kernel
theorem tested26474 : Done 26474 26475 := one at26474
theorem at26475 : job kept 26475 = true := by decide +kernel
theorem tested26475 : Done 26475 26476 := one at26475
theorem at26476p0 : part 26476 0 = true := by decide +kernel
theorem at26476p1 : part 26476 1 = true := by decide +kernel
theorem at26476p2 : part 26476 2 = true := by decide +kernel
theorem at26476p3 : part 26476 3 = true := by decide +kernel
theorem tested26476 : Done 26476 26477 := one (join at26476p0 at26476p1 at26476p2 at26476p3)
theorem at26477 : batch kept 26477 2 = true := by decide +kernel
theorem tested26477 : Done 26477 26479 := lane at26477
theorem at26479 : job kept 26479 = true := by decide +kernel
theorem tested26479 : Done 26479 26480 := one at26479
theorem at26480 : job kept 26480 = true := by decide +kernel
theorem tested26480 : Done 26480 26481 := one at26480
theorem at26481p0 : part 26481 0 = true := by decide +kernel
theorem at26481p1 : part 26481 1 = true := by decide +kernel
theorem at26481p2 : part 26481 2 = true := by decide +kernel
theorem at26481p3 : part 26481 3 = true := by decide +kernel
theorem tested26481 : Done 26481 26482 := one (join at26481p0 at26481p1 at26481p2 at26481p3)
theorem at26482 : job kept 26482 = true := by decide +kernel
theorem tested26482 : Done 26482 26483 := one at26482
theorem at26483 : job kept 26483 = true := by decide +kernel
theorem tested26483 : Done 26483 26484 := one at26483
theorem at26484p0 : part 26484 0 = true := by decide +kernel
theorem at26484p1 : part 26484 1 = true := by decide +kernel
theorem at26484p2 : part 26484 2 = true := by decide +kernel
theorem at26484p3 : part 26484 3 = true := by decide +kernel
theorem tested26484 : Done 26484 26485 := one (join at26484p0 at26484p1 at26484p2 at26484p3)
theorem at26485 : job kept 26485 = true := by decide +kernel
theorem tested26485 : Done 26485 26486 := one at26485
theorem at26486 : batch kept 26486 2 = true := by decide +kernel
theorem tested26486 : Done 26486 26488 := lane at26486
theorem at26488 : job kept 26488 = true := by decide +kernel
theorem tested26488 : Done 26488 26489 := one at26488
theorem at26489 : job kept 26489 = true := by decide +kernel
theorem tested26489 : Done 26489 26490 := one at26489
theorem at26490 : job kept 26490 = true := by decide +kernel
theorem tested26490 : Done 26490 26491 := one at26490
theorem at26491 : job kept 26491 = true := by decide +kernel
theorem tested26491 : Done 26491 26492 := one at26491
theorem at26492 : batch kept 26492 2 = true := by decide +kernel
theorem tested26492 : Done 26492 26494 := lane at26492
theorem at26494p0 : part 26494 0 = true := by decide +kernel
theorem at26494p1 : part 26494 1 = true := by decide +kernel
theorem at26494p2 : part 26494 2 = true := by decide +kernel
theorem at26494p3 : part 26494 3 = true := by decide +kernel
theorem tested26494 : Done 26494 26495 := one (join at26494p0 at26494p1 at26494p2 at26494p3)
theorem at26495 : job kept 26495 = true := by decide +kernel
theorem tested26495 : Done 26495 26496 := one at26495
theorem at26496p0 : part 26496 0 = true := by decide +kernel
theorem at26496p1 : part 26496 1 = true := by decide +kernel
theorem at26496p2 : part 26496 2 = true := by decide +kernel
theorem at26496p3 : part 26496 3 = true := by decide +kernel
theorem tested26496 : Done 26496 26497 := one (join at26496p0 at26496p1 at26496p2 at26496p3)
theorem at26497p0 : part 26497 0 = true := by decide +kernel
theorem at26497p1 : part 26497 1 = true := by decide +kernel
theorem at26497p2 : part 26497 2 = true := by decide +kernel
theorem at26497p3 : part 26497 3 = true := by decide +kernel
theorem tested26497 : Done 26497 26498 := one (join at26497p0 at26497p1 at26497p2 at26497p3)
theorem at26498 : batch kept 26498 2 = true := by decide +kernel
theorem tested26498 : Done 26498 26500 := lane at26498
theorem at26500p0 : part 26500 0 = true := by decide +kernel
theorem at26500p1 : part 26500 1 = true := by decide +kernel
theorem at26500p2 : part 26500 2 = true := by decide +kernel
theorem at26500p3 : part 26500 3 = true := by decide +kernel
theorem tested26500 : Done 26500 26501 := one (join at26500p0 at26500p1 at26500p2 at26500p3)
theorem at26501 : job kept 26501 = true := by decide +kernel
theorem tested26501 : Done 26501 26502 := one at26501
theorem at26502 : job kept 26502 = true := by decide +kernel
theorem tested26502 : Done 26502 26503 := one at26502
theorem at26503 : job kept 26503 = true := by decide +kernel
theorem tested26503 : Done 26503 26504 := one at26503
theorem at26504 : job kept 26504 = true := by decide +kernel
theorem tested26504 : Done 26504 26505 := one at26504
theorem at26505 : job kept 26505 = true := by decide +kernel
theorem tested26505 : Done 26505 26506 := one at26505
theorem at26506p0 : part 26506 0 = true := by decide +kernel
theorem at26506p1 : part 26506 1 = true := by decide +kernel
theorem at26506p2 : part 26506 2 = true := by decide +kernel
theorem at26506p3 : part 26506 3 = true := by decide +kernel
theorem tested26506 : Done 26506 26507 := one (join at26506p0 at26506p1 at26506p2 at26506p3)
theorem at26507 : job kept 26507 = true := by decide +kernel
theorem tested26507 : Done 26507 26508 := one at26507
theorem at26508 : job kept 26508 = true := by decide +kernel
theorem tested26508 : Done 26508 26509 := one at26508
theorem at26509 : job kept 26509 = true := by decide +kernel
theorem tested26509 : Done 26509 26510 := one at26509
theorem at26510 : job kept 26510 = true := by decide +kernel
theorem tested26510 : Done 26510 26511 := one at26510
theorem at26511 : job kept 26511 = true := by decide +kernel
theorem tested26511 : Done 26511 26512 := one at26511
theorem at26512 : job kept 26512 = true := by decide +kernel
theorem tested26512 : Done 26512 26513 := one at26512
theorem at26513 : job kept 26513 = true := by decide +kernel
theorem tested26513 : Done 26513 26514 := one at26513
theorem at26514 : job kept 26514 = true := by decide +kernel
theorem tested26514 : Done 26514 26515 := one at26514
theorem at26515 : job kept 26515 = true := by decide +kernel
theorem tested26515 : Done 26515 26516 := one at26515
theorem at26516 : job kept 26516 = true := by decide +kernel
theorem tested26516 : Done 26516 26517 := one at26516
theorem at26517 : job kept 26517 = true := by decide +kernel
theorem tested26517 : Done 26517 26518 := one at26517
theorem at26518 : job kept 26518 = true := by decide +kernel
theorem tested26518 : Done 26518 26519 := one at26518
theorem at26519 : job kept 26519 = true := by decide +kernel
theorem tested26519 : Done 26519 26520 := one at26519
theorem at26520 : job kept 26520 = true := by decide +kernel
theorem tested26520 : Done 26520 26521 := one at26520
theorem at26521p0 : part 26521 0 = true := by decide +kernel
theorem at26521p1 : part 26521 1 = true := by decide +kernel
theorem at26521p2 : part 26521 2 = true := by decide +kernel
theorem at26521p3 : part 26521 3 = true := by decide +kernel
theorem tested26521 : Done 26521 26522 := one (join at26521p0 at26521p1 at26521p2 at26521p3)
theorem at26522 : batch kept 26522 2 = true := by decide +kernel
theorem tested26522 : Done 26522 26524 := lane at26522
theorem at26524p0 : part 26524 0 = true := by decide +kernel
theorem at26524p1 : part 26524 1 = true := by decide +kernel
theorem at26524p2 : part 26524 2 = true := by decide +kernel
theorem at26524p3 : part 26524 3 = true := by decide +kernel
theorem tested26524 : Done 26524 26525 := one (join at26524p0 at26524p1 at26524p2 at26524p3)
theorem at26525 : job kept 26525 = true := by decide +kernel
theorem tested26525 : Done 26525 26526 := one at26525
theorem at26526 : job kept 26526 = true := by decide +kernel
theorem tested26526 : Done 26526 26527 := one at26526
theorem at26527 : batch kept 26527 2 = true := by decide +kernel
theorem tested26527 : Done 26527 26529 := lane at26527
theorem at26529p0 : part 26529 0 = true := by decide +kernel
theorem at26529p1 : part 26529 1 = true := by decide +kernel
theorem at26529p2 : part 26529 2 = true := by decide +kernel
theorem at26529p3 : part 26529 3 = true := by decide +kernel
theorem tested26529 : Done 26529 26530 := one (join at26529p0 at26529p1 at26529p2 at26529p3)

theorem page26354 : Done 26354 26530 :=
  (pair (pair (pair (pair (pair (pair (pair tested26354 tested26355) (pair tested26356 (pair tested26357 tested26359))) (pair (pair tested26360 tested26361) (pair tested26362 (pair tested26363 tested26364)))) (pair (pair (pair tested26365 tested26366) (pair tested26368 (pair tested26369 tested26370))) (pair (pair tested26371 tested26372) (pair tested26374 (pair tested26375 tested26376))))) (pair (pair (pair (pair tested26377 tested26378) (pair tested26380 (pair tested26381 tested26382))) (pair (pair tested26383 tested26384) (pair tested26385 (pair tested26386 tested26387)))) (pair (pair (pair tested26388 tested26389) (pair tested26390 (pair tested26391 tested26392))) (pair (pair tested26393 tested26394) (pair tested26395 (pair tested26396 tested26397)))))) (pair (pair (pair (pair (pair tested26398 tested26399) (pair tested26400 (pair tested26401 tested26402))) (pair (pair tested26404 tested26405) (pair tested26406 (pair tested26407 tested26409)))) (pair (pair (pair tested26410 tested26411) (pair tested26412 (pair tested26413 tested26414))) (pair (pair tested26416 tested26417) (pair tested26418 (pair tested26419 tested26420))))) (pair (pair (pair (pair tested26421 tested26422) (pair tested26423 (pair tested26424 tested26425))) (pair (pair tested26426 tested26427) (pair tested26428 (pair tested26429 tested26430)))) (pair (pair (pair tested26431 tested26432) (pair tested26433 (pair tested26434 tested26435))) (pair (pair tested26436 tested26437) (pair tested26439 (pair tested26440 tested26441))))))) (pair (pair (pair (pair (pair (pair tested26442 tested26443) (pair tested26444 (pair tested26445 tested26446))) (pair (pair tested26447 tested26448) (pair tested26449 (pair tested26450 tested26452)))) (pair (pair (pair tested26453 tested26454) (pair tested26455 (pair tested26456 tested26457))) (pair (pair tested26458 tested26459) (pair tested26460 (pair tested26461 tested26462))))) (pair (pair (pair (pair tested26464 tested26465) (pair tested26466 (pair tested26467 tested26468))) (pair (pair tested26469 tested26470) (pair tested26471 (pair tested26472 tested26473)))) (pair (pair (pair tested26474 tested26475) (pair tested26476 (pair tested26477 tested26479))) (pair (pair tested26480 tested26481) (pair tested26482 (pair tested26483 tested26484)))))) (pair (pair (pair (pair (pair tested26485 tested26486) (pair tested26488 (pair tested26489 tested26490))) (pair (pair tested26491 tested26492) (pair tested26494 (pair tested26495 tested26496)))) (pair (pair (pair tested26497 tested26498) (pair tested26500 (pair tested26501 tested26502))) (pair (pair tested26503 tested26504) (pair tested26505 (pair tested26506 tested26507))))) (pair (pair (pair (pair tested26508 tested26509) (pair tested26510 (pair tested26511 tested26512))) (pair (pair tested26513 tested26514) (pair tested26515 (pair tested26516 tested26517)))) (pair (pair (pair tested26518 tested26519) (pair tested26520 (pair tested26521 tested26522))) (pair (pair tested26524 tested26525) (pair tested26526 (pair tested26527 tested26529))))))))

end A366724.Junco
#print axioms A366724.Junco.page26354
