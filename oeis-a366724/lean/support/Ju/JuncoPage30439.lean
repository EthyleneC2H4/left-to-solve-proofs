import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at30439 : job kept 30439 = true := by decide +kernel
theorem tested30439 : Done 30439 30440 := one at30439
theorem at30440 : job kept 30440 = true := by decide +kernel
theorem tested30440 : Done 30440 30441 := one at30440
theorem at30441p0 : part 30441 0 = true := by decide +kernel
theorem at30441p1 : part 30441 1 = true := by decide +kernel
theorem at30441p2 : part 30441 2 = true := by decide +kernel
theorem at30441p3 : part 30441 3 = true := by decide +kernel
theorem tested30441 : Done 30441 30442 := one (join at30441p0 at30441p1 at30441p2 at30441p3)
theorem at30442 : job kept 30442 = true := by decide +kernel
theorem tested30442 : Done 30442 30443 := one at30442
theorem at30443 : job kept 30443 = true := by decide +kernel
theorem tested30443 : Done 30443 30444 := one at30443
theorem at30444p0 : part 30444 0 = true := by decide +kernel
theorem at30444p1 : part 30444 1 = true := by decide +kernel
theorem at30444p2 : part 30444 2 = true := by decide +kernel
theorem at30444p3 : part 30444 3 = true := by decide +kernel
theorem tested30444 : Done 30444 30445 := one (join at30444p0 at30444p1 at30444p2 at30444p3)
theorem at30445 : job kept 30445 = true := by decide +kernel
theorem tested30445 : Done 30445 30446 := one at30445
theorem at30446 : batch kept 30446 2 = true := by decide +kernel
theorem tested30446 : Done 30446 30448 := lane at30446
theorem at30448 : job kept 30448 = true := by decide +kernel
theorem tested30448 : Done 30448 30449 := one at30448
theorem at30449 : job kept 30449 = true := by decide +kernel
theorem tested30449 : Done 30449 30450 := one at30449
theorem at30450 : job kept 30450 = true := by decide +kernel
theorem tested30450 : Done 30450 30451 := one at30450
theorem at30451 : job kept 30451 = true := by decide +kernel
theorem tested30451 : Done 30451 30452 := one at30451
theorem at30452 : batch kept 30452 2 = true := by decide +kernel
theorem tested30452 : Done 30452 30454 := lane at30452
theorem at30454p0 : part 30454 0 = true := by decide +kernel
theorem at30454p1 : part 30454 1 = true := by decide +kernel
theorem at30454p2 : part 30454 2 = true := by decide +kernel
theorem at30454p3 : part 30454 3 = true := by decide +kernel
theorem tested30454 : Done 30454 30455 := one (join at30454p0 at30454p1 at30454p2 at30454p3)
theorem at30455 : job kept 30455 = true := by decide +kernel
theorem tested30455 : Done 30455 30456 := one at30455
theorem at30456p0 : part 30456 0 = true := by decide +kernel
theorem at30456p1 : part 30456 1 = true := by decide +kernel
theorem at30456p2 : part 30456 2 = true := by decide +kernel
theorem at30456p3 : part 30456 3 = true := by decide +kernel
theorem tested30456 : Done 30456 30457 := one (join at30456p0 at30456p1 at30456p2 at30456p3)
theorem at30457p0 : part 30457 0 = true := by decide +kernel
theorem at30457p1 : part 30457 1 = true := by decide +kernel
theorem at30457p2 : part 30457 2 = true := by decide +kernel
theorem at30457p3 : part 30457 3 = true := by decide +kernel
theorem tested30457 : Done 30457 30458 := one (join at30457p0 at30457p1 at30457p2 at30457p3)
theorem at30458 : job kept 30458 = true := by decide +kernel
theorem tested30458 : Done 30458 30459 := one at30458
theorem at30459 : job kept 30459 = true := by decide +kernel
theorem tested30459 : Done 30459 30460 := one at30459
theorem at30460p0 : part 30460 0 = true := by decide +kernel
theorem at30460p1 : part 30460 1 = true := by decide +kernel
theorem at30460p2 : part 30460 2 = true := by decide +kernel
theorem at30460p3 : part 30460 3 = true := by decide +kernel
theorem tested30460 : Done 30460 30461 := one (join at30460p0 at30460p1 at30460p2 at30460p3)
theorem at30461 : batch kept 30461 2 = true := by decide +kernel
theorem tested30461 : Done 30461 30463 := lane at30461
theorem at30463 : job kept 30463 = true := by decide +kernel
theorem tested30463 : Done 30463 30464 := one at30463
theorem at30464 : job kept 30464 = true := by decide +kernel
theorem tested30464 : Done 30464 30465 := one at30464
theorem at30465p0 : part 30465 0 = true := by decide +kernel
theorem at30465p1 : part 30465 1 = true := by decide +kernel
theorem at30465p2 : part 30465 2 = true := by decide +kernel
theorem at30465p3 : part 30465 3 = true := by decide +kernel
theorem tested30465 : Done 30465 30466 := one (join at30465p0 at30465p1 at30465p2 at30465p3)
theorem at30466p0 : part 30466 0 = true := by decide +kernel
theorem at30466p1 : part 30466 1 = true := by decide +kernel
theorem at30466p2 : part 30466 2 = true := by decide +kernel
theorem at30466p3 : part 30466 3 = true := by decide +kernel
theorem tested30466 : Done 30466 30467 := one (join at30466p0 at30466p1 at30466p2 at30466p3)
theorem at30467 : job kept 30467 = true := by decide +kernel
theorem tested30467 : Done 30467 30468 := one at30467
theorem at30468 : job kept 30468 = true := by decide +kernel
theorem tested30468 : Done 30468 30469 := one at30468
theorem at30469 : job kept 30469 = true := by decide +kernel
theorem tested30469 : Done 30469 30470 := one at30469
theorem at30470 : job kept 30470 = true := by decide +kernel
theorem tested30470 : Done 30470 30471 := one at30470
theorem at30471 : job kept 30471 = true := by decide +kernel
theorem tested30471 : Done 30471 30472 := one at30471
theorem at30472p0 : part 30472 0 = true := by decide +kernel
theorem at30472p1 : part 30472 1 = true := by decide +kernel
theorem at30472p2 : part 30472 2 = true := by decide +kernel
theorem at30472p3 : part 30472 3 = true := by decide +kernel
theorem tested30472 : Done 30472 30473 := one (join at30472p0 at30472p1 at30472p2 at30472p3)
theorem at30473 : job kept 30473 = true := by decide +kernel
theorem tested30473 : Done 30473 30474 := one at30473
theorem at30474 : job kept 30474 = true := by decide +kernel
theorem tested30474 : Done 30474 30475 := one at30474
theorem at30475 : job kept 30475 = true := by decide +kernel
theorem tested30475 : Done 30475 30476 := one at30475
theorem at30476 : job kept 30476 = true := by decide +kernel
theorem tested30476 : Done 30476 30477 := one at30476
theorem at30477 : job kept 30477 = true := by decide +kernel
theorem tested30477 : Done 30477 30478 := one at30477
theorem at30478 : job kept 30478 = true := by decide +kernel
theorem tested30478 : Done 30478 30479 := one at30478
theorem at30479 : job kept 30479 = true := by decide +kernel
theorem tested30479 : Done 30479 30480 := one at30479
theorem at30480p0 : part 30480 0 = true := by decide +kernel
theorem at30480p1 : part 30480 1 = true := by decide +kernel
theorem at30480p2 : part 30480 2 = true := by decide +kernel
theorem at30480p3 : part 30480 3 = true := by decide +kernel
theorem tested30480 : Done 30480 30481 := one (join at30480p0 at30480p1 at30480p2 at30480p3)
theorem at30481p0 : part 30481 0 = true := by decide +kernel
theorem at30481p1 : part 30481 1 = true := by decide +kernel
theorem at30481p2 : part 30481 2 = true := by decide +kernel
theorem at30481p3 : part 30481 3 = true := by decide +kernel
theorem tested30481 : Done 30481 30482 := one (join at30481p0 at30481p1 at30481p2 at30481p3)
theorem at30482 : batch kept 30482 2 = true := by decide +kernel
theorem tested30482 : Done 30482 30484 := lane at30482
theorem at30484p0 : part 30484 0 = true := by decide +kernel
theorem at30484p1 : part 30484 1 = true := by decide +kernel
theorem at30484p2 : part 30484 2 = true := by decide +kernel
theorem at30484p3 : part 30484 3 = true := by decide +kernel
theorem tested30484 : Done 30484 30485 := one (join at30484p0 at30484p1 at30484p2 at30484p3)
theorem at30485 : job kept 30485 = true := by decide +kernel
theorem tested30485 : Done 30485 30486 := one at30485
theorem at30486 : job kept 30486 = true := by decide +kernel
theorem tested30486 : Done 30486 30487 := one at30486
theorem at30487 : job kept 30487 = true := by decide +kernel
theorem tested30487 : Done 30487 30488 := one at30487
theorem at30488 : job kept 30488 = true := by decide +kernel
theorem tested30488 : Done 30488 30489 := one at30488
theorem at30489p0 : part 30489 0 = true := by decide +kernel
theorem at30489p1 : part 30489 1 = true := by decide +kernel
theorem at30489p2 : part 30489 2 = true := by decide +kernel
theorem at30489p3 : part 30489 3 = true := by decide +kernel
theorem tested30489 : Done 30489 30490 := one (join at30489p0 at30489p1 at30489p2 at30489p3)
theorem at30490 : job kept 30490 = true := by decide +kernel
theorem tested30490 : Done 30490 30491 := one at30490
theorem at30491 : job kept 30491 = true := by decide +kernel
theorem tested30491 : Done 30491 30492 := one at30491
theorem at30492 : job kept 30492 = true := by decide +kernel
theorem tested30492 : Done 30492 30493 := one at30492
theorem at30493 : job kept 30493 = true := by decide +kernel
theorem tested30493 : Done 30493 30494 := one at30493
theorem at30494 : job kept 30494 = true := by decide +kernel
theorem tested30494 : Done 30494 30495 := one at30494
theorem at30495 : job kept 30495 = true := by decide +kernel
theorem tested30495 : Done 30495 30496 := one at30495
theorem at30496p0 : part 30496 0 = true := by decide +kernel
theorem at30496p1 : part 30496 1 = true := by decide +kernel
theorem at30496p2 : part 30496 2 = true := by decide +kernel
theorem at30496p3 : part 30496 3 = true := by decide +kernel
theorem tested30496 : Done 30496 30497 := one (join at30496p0 at30496p1 at30496p2 at30496p3)
theorem at30497 : job kept 30497 = true := by decide +kernel
theorem tested30497 : Done 30497 30498 := one at30497
theorem at30498 : job kept 30498 = true := by decide +kernel
theorem tested30498 : Done 30498 30499 := one at30498
theorem at30499 : job kept 30499 = true := by decide +kernel
theorem tested30499 : Done 30499 30500 := one at30499
theorem at30500 : job kept 30500 = true := by decide +kernel
theorem tested30500 : Done 30500 30501 := one at30500
theorem at30501 : job kept 30501 = true := by decide +kernel
theorem tested30501 : Done 30501 30502 := one at30501
theorem at30502 : job kept 30502 = true := by decide +kernel
theorem tested30502 : Done 30502 30503 := one at30502
theorem at30503 : job kept 30503 = true := by decide +kernel
theorem tested30503 : Done 30503 30504 := one at30503
theorem at30504 : job kept 30504 = true := by decide +kernel
theorem tested30504 : Done 30504 30505 := one at30504
theorem at30505p0 : part 30505 0 = true := by decide +kernel
theorem at30505p1 : part 30505 1 = true := by decide +kernel
theorem at30505p2 : part 30505 2 = true := by decide +kernel
theorem at30505p3 : part 30505 3 = true := by decide +kernel
theorem tested30505 : Done 30505 30506 := one (join at30505p0 at30505p1 at30505p2 at30505p3)
theorem at30506 : job kept 30506 = true := by decide +kernel
theorem tested30506 : Done 30506 30507 := one at30506
theorem at30507 : job kept 30507 = true := by decide +kernel
theorem tested30507 : Done 30507 30508 := one at30507
theorem at30508p0 : part 30508 0 = true := by decide +kernel
theorem at30508p1 : part 30508 1 = true := by decide +kernel
theorem at30508p2 : part 30508 2 = true := by decide +kernel
theorem at30508p3 : part 30508 3 = true := by decide +kernel
theorem tested30508 : Done 30508 30509 := one (join at30508p0 at30508p1 at30508p2 at30508p3)
theorem at30509 : job kept 30509 = true := by decide +kernel
theorem tested30509 : Done 30509 30510 := one at30509
theorem at30510 : job kept 30510 = true := by decide +kernel
theorem tested30510 : Done 30510 30511 := one at30510
theorem at30511 : job kept 30511 = true := by decide +kernel
theorem tested30511 : Done 30511 30512 := one at30511
theorem at30512 : job kept 30512 = true := by decide +kernel
theorem tested30512 : Done 30512 30513 := one at30512
theorem at30513 : job kept 30513 = true := by decide +kernel
theorem tested30513 : Done 30513 30514 := one at30513
theorem at30514p0 : part 30514 0 = true := by decide +kernel
theorem at30514p1 : part 30514 1 = true := by decide +kernel
theorem at30514p2 : part 30514 2 = true := by decide +kernel
theorem at30514p3 : part 30514 3 = true := by decide +kernel
theorem tested30514 : Done 30514 30515 := one (join at30514p0 at30514p1 at30514p2 at30514p3)
theorem at30515 : job kept 30515 = true := by decide +kernel
theorem tested30515 : Done 30515 30516 := one at30515
theorem at30516p0 : part 30516 0 = true := by decide +kernel
theorem at30516p1 : part 30516 1 = true := by decide +kernel
theorem at30516p2 : part 30516 2 = true := by decide +kernel
theorem at30516p3 : part 30516 3 = true := by decide +kernel
theorem tested30516 : Done 30516 30517 := one (join at30516p0 at30516p1 at30516p2 at30516p3)
theorem at30517 : batch kept 30517 2 = true := by decide +kernel
theorem tested30517 : Done 30517 30519 := lane at30517
theorem at30519 : job kept 30519 = true := by decide +kernel
theorem tested30519 : Done 30519 30520 := one at30519
theorem at30520p0 : part 30520 0 = true := by decide +kernel
theorem at30520p1 : part 30520 1 = true := by decide +kernel
theorem at30520p2 : part 30520 2 = true := by decide +kernel
theorem at30520p3 : part 30520 3 = true := by decide +kernel
theorem tested30520 : Done 30520 30521 := one (join at30520p0 at30520p1 at30520p2 at30520p3)
theorem at30521 : job kept 30521 = true := by decide +kernel
theorem tested30521 : Done 30521 30522 := one at30521
theorem at30522 : job kept 30522 = true := by decide +kernel
theorem tested30522 : Done 30522 30523 := one at30522
theorem at30523 : job kept 30523 = true := by decide +kernel
theorem tested30523 : Done 30523 30524 := one at30523
theorem at30524 : job kept 30524 = true := by decide +kernel
theorem tested30524 : Done 30524 30525 := one at30524
theorem at30525 : job kept 30525 = true := by decide +kernel
theorem tested30525 : Done 30525 30526 := one at30525
theorem at30526p0 : part 30526 0 = true := by decide +kernel
theorem at30526p1 : part 30526 1 = true := by decide +kernel
theorem at30526p2 : part 30526 2 = true := by decide +kernel
theorem at30526p3 : part 30526 3 = true := by decide +kernel
theorem tested30526 : Done 30526 30527 := one (join at30526p0 at30526p1 at30526p2 at30526p3)
theorem at30527 : job kept 30527 = true := by decide +kernel
theorem tested30527 : Done 30527 30528 := one at30527
theorem at30528 : job kept 30528 = true := by decide +kernel
theorem tested30528 : Done 30528 30529 := one at30528
theorem at30529p0 : part 30529 0 = true := by decide +kernel
theorem at30529p1 : part 30529 1 = true := by decide +kernel
theorem at30529p2 : part 30529 2 = true := by decide +kernel
theorem at30529p3 : part 30529 3 = true := by decide +kernel
theorem tested30529 : Done 30529 30530 := one (join at30529p0 at30529p1 at30529p2 at30529p3)
theorem at30530 : batch kept 30530 2 = true := by decide +kernel
theorem tested30530 : Done 30530 30532 := lane at30530
theorem at30532 : job kept 30532 = true := by decide +kernel
theorem tested30532 : Done 30532 30533 := one at30532
theorem at30533 : job kept 30533 = true := by decide +kernel
theorem tested30533 : Done 30533 30534 := one at30533
theorem at30534 : job kept 30534 = true := by decide +kernel
theorem tested30534 : Done 30534 30535 := one at30534
theorem at30535 : job kept 30535 = true := by decide +kernel
theorem tested30535 : Done 30535 30536 := one at30535
theorem at30536 : job kept 30536 = true := by decide +kernel
theorem tested30536 : Done 30536 30537 := one at30536
theorem at30537 : job kept 30537 = true := by decide +kernel
theorem tested30537 : Done 30537 30538 := one at30537
theorem at30538 : job kept 30538 = true := by decide +kernel
theorem tested30538 : Done 30538 30539 := one at30538
theorem at30539 : job kept 30539 = true := by decide +kernel
theorem tested30539 : Done 30539 30540 := one at30539
theorem at30540p0 : part 30540 0 = true := by decide +kernel
theorem at30540p1 : part 30540 1 = true := by decide +kernel
theorem at30540p2 : part 30540 2 = true := by decide +kernel
theorem at30540p3 : part 30540 3 = true := by decide +kernel
theorem tested30540 : Done 30540 30541 := one (join at30540p0 at30540p1 at30540p2 at30540p3)
theorem at30541 : job kept 30541 = true := by decide +kernel
theorem tested30541 : Done 30541 30542 := one at30541
theorem at30542 : batch kept 30542 2 = true := by decide +kernel
theorem tested30542 : Done 30542 30544 := lane at30542
theorem at30544p0 : part 30544 0 = true := by decide +kernel
theorem at30544p1 : part 30544 1 = true := by decide +kernel
theorem at30544p2 : part 30544 2 = true := by decide +kernel
theorem at30544p3 : part 30544 3 = true := by decide +kernel
theorem tested30544 : Done 30544 30545 := one (join at30544p0 at30544p1 at30544p2 at30544p3)
theorem at30545 : job kept 30545 = true := by decide +kernel
theorem tested30545 : Done 30545 30546 := one at30545
theorem at30546 : job kept 30546 = true := by decide +kernel
theorem tested30546 : Done 30546 30547 := one at30546
theorem at30547 : job kept 30547 = true := by decide +kernel
theorem tested30547 : Done 30547 30548 := one at30547
theorem at30548 : job kept 30548 = true := by decide +kernel
theorem tested30548 : Done 30548 30549 := one at30548
theorem at30549 : job kept 30549 = true := by decide +kernel
theorem tested30549 : Done 30549 30550 := one at30549
theorem at30550p0 : part 30550 0 = true := by decide +kernel
theorem at30550p1 : part 30550 1 = true := by decide +kernel
theorem at30550p2 : part 30550 2 = true := by decide +kernel
theorem at30550p3 : part 30550 3 = true := by decide +kernel
theorem tested30550 : Done 30550 30551 := one (join at30550p0 at30550p1 at30550p2 at30550p3)
theorem at30551 : job kept 30551 = true := by decide +kernel
theorem tested30551 : Done 30551 30552 := one at30551
theorem at30552 : job kept 30552 = true := by decide +kernel
theorem tested30552 : Done 30552 30553 := one at30552
theorem at30553p0 : part 30553 0 = true := by decide +kernel
theorem at30553p1 : part 30553 1 = true := by decide +kernel
theorem at30553p2 : part 30553 2 = true := by decide +kernel
theorem at30553p3 : part 30553 3 = true := by decide +kernel
theorem tested30553 : Done 30553 30554 := one (join at30553p0 at30553p1 at30553p2 at30553p3)
theorem at30554 : job kept 30554 = true := by decide +kernel
theorem tested30554 : Done 30554 30555 := one at30554
theorem at30555 : job kept 30555 = true := by decide +kernel
theorem tested30555 : Done 30555 30556 := one at30555
theorem at30556p0 : part 30556 0 = true := by decide +kernel
theorem at30556p1 : part 30556 1 = true := by decide +kernel
theorem at30556p2 : part 30556 2 = true := by decide +kernel
theorem at30556p3 : part 30556 3 = true := by decide +kernel
theorem tested30556 : Done 30556 30557 := one (join at30556p0 at30556p1 at30556p2 at30556p3)
theorem at30557 : batch kept 30557 2 = true := by decide +kernel
theorem tested30557 : Done 30557 30559 := lane at30557
theorem at30559 : job kept 30559 = true := by decide +kernel
theorem tested30559 : Done 30559 30560 := one at30559
theorem at30560 : job kept 30560 = true := by decide +kernel
theorem tested30560 : Done 30560 30561 := one at30560
theorem at30561p0 : part 30561 0 = true := by decide +kernel
theorem at30561p1 : part 30561 1 = true := by decide +kernel
theorem at30561p2 : part 30561 2 = true := by decide +kernel
theorem at30561p3 : part 30561 3 = true := by decide +kernel
theorem tested30561 : Done 30561 30562 := one (join at30561p0 at30561p1 at30561p2 at30561p3)
theorem at30562 : job kept 30562 = true := by decide +kernel
theorem tested30562 : Done 30562 30563 := one at30562
theorem at30563 : job kept 30563 = true := by decide +kernel
theorem tested30563 : Done 30563 30564 := one at30563
theorem at30564p0 : part 30564 0 = true := by decide +kernel
theorem at30564p1 : part 30564 1 = true := by decide +kernel
theorem at30564p2 : part 30564 2 = true := by decide +kernel
theorem at30564p3 : part 30564 3 = true := by decide +kernel
theorem tested30564 : Done 30564 30565 := one (join at30564p0 at30564p1 at30564p2 at30564p3)
theorem at30565 : job kept 30565 = true := by decide +kernel
theorem tested30565 : Done 30565 30566 := one at30565
theorem at30566 : batch kept 30566 2 = true := by decide +kernel
theorem tested30566 : Done 30566 30568 := lane at30566
theorem at30568p0 : part 30568 0 = true := by decide +kernel
theorem at30568p1 : part 30568 1 = true := by decide +kernel
theorem at30568p2 : part 30568 2 = true := by decide +kernel
theorem at30568p3 : part 30568 3 = true := by decide +kernel
theorem tested30568 : Done 30568 30569 := one (join at30568p0 at30568p1 at30568p2 at30568p3)
theorem at30569 : job kept 30569 = true := by decide +kernel
theorem tested30569 : Done 30569 30570 := one at30569
theorem at30570 : job kept 30570 = true := by decide +kernel
theorem tested30570 : Done 30570 30571 := one at30570
theorem at30571 : job kept 30571 = true := by decide +kernel
theorem tested30571 : Done 30571 30572 := one at30571
theorem at30572 : batch kept 30572 2 = true := by decide +kernel
theorem tested30572 : Done 30572 30574 := lane at30572
theorem at30574p0 : part 30574 0 = true := by decide +kernel
theorem at30574p1 : part 30574 1 = true := by decide +kernel
theorem at30574p2 : part 30574 2 = true := by decide +kernel
theorem at30574p3 : part 30574 3 = true := by decide +kernel
theorem tested30574 : Done 30574 30575 := one (join at30574p0 at30574p1 at30574p2 at30574p3)
theorem at30575 : job kept 30575 = true := by decide +kernel
theorem tested30575 : Done 30575 30576 := one at30575
theorem at30576 : job kept 30576 = true := by decide +kernel
theorem tested30576 : Done 30576 30577 := one at30576
theorem at30577p0 : part 30577 0 = true := by decide +kernel
theorem at30577p1 : part 30577 1 = true := by decide +kernel
theorem at30577p2 : part 30577 2 = true := by decide +kernel
theorem at30577p3 : part 30577 3 = true := by decide +kernel
theorem tested30577 : Done 30577 30578 := one (join at30577p0 at30577p1 at30577p2 at30577p3)
theorem at30578 : job kept 30578 = true := by decide +kernel
theorem tested30578 : Done 30578 30579 := one at30578
theorem at30579 : job kept 30579 = true := by decide +kernel
theorem tested30579 : Done 30579 30580 := one at30579
theorem at30580p0 : part 30580 0 = true := by decide +kernel
theorem at30580p1 : part 30580 1 = true := by decide +kernel
theorem at30580p2 : part 30580 2 = true := by decide +kernel
theorem at30580p3 : part 30580 3 = true := by decide +kernel
theorem tested30580 : Done 30580 30581 := one (join at30580p0 at30580p1 at30580p2 at30580p3)
theorem at30581 : job kept 30581 = true := by decide +kernel
theorem tested30581 : Done 30581 30582 := one at30581
theorem at30582 : job kept 30582 = true := by decide +kernel
theorem tested30582 : Done 30582 30583 := one at30582
theorem at30583 : job kept 30583 = true := by decide +kernel
theorem tested30583 : Done 30583 30584 := one at30583
theorem at30584 : job kept 30584 = true := by decide +kernel
theorem tested30584 : Done 30584 30585 := one at30584
theorem at30585p0 : part 30585 0 = true := by decide +kernel
theorem at30585p1 : part 30585 1 = true := by decide +kernel
theorem at30585p2 : part 30585 2 = true := by decide +kernel
theorem at30585p3 : part 30585 3 = true := by decide +kernel
theorem tested30585 : Done 30585 30586 := one (join at30585p0 at30585p1 at30585p2 at30585p3)
theorem at30586p0 : part 30586 0 = true := by decide +kernel
theorem at30586p1 : part 30586 1 = true := by decide +kernel
theorem at30586p2 : part 30586 2 = true := by decide +kernel
theorem at30586p3 : part 30586 3 = true := by decide +kernel
theorem tested30586 : Done 30586 30587 := one (join at30586p0 at30586p1 at30586p2 at30586p3)
theorem at30587 : job kept 30587 = true := by decide +kernel
theorem tested30587 : Done 30587 30588 := one at30587
theorem at30588 : job kept 30588 = true := by decide +kernel
theorem tested30588 : Done 30588 30589 := one at30588
theorem at30589 : job kept 30589 = true := by decide +kernel
theorem tested30589 : Done 30589 30590 := one at30589
theorem at30590 : job kept 30590 = true := by decide +kernel
theorem tested30590 : Done 30590 30591 := one at30590
theorem at30591 : job kept 30591 = true := by decide +kernel
theorem tested30591 : Done 30591 30592 := one at30591
theorem at30592p0 : part 30592 0 = true := by decide +kernel
theorem at30592p1 : part 30592 1 = true := by decide +kernel
theorem at30592p2 : part 30592 2 = true := by decide +kernel
theorem at30592p3 : part 30592 3 = true := by decide +kernel
theorem tested30592 : Done 30592 30593 := one (join at30592p0 at30592p1 at30592p2 at30592p3)
theorem at30593 : job kept 30593 = true := by decide +kernel
theorem tested30593 : Done 30593 30594 := one at30593
theorem at30594 : job kept 30594 = true := by decide +kernel
theorem tested30594 : Done 30594 30595 := one at30594
theorem at30595 : job kept 30595 = true := by decide +kernel
theorem tested30595 : Done 30595 30596 := one at30595
theorem at30596 : job kept 30596 = true := by decide +kernel
theorem tested30596 : Done 30596 30597 := one at30596
theorem at30597 : job kept 30597 = true := by decide +kernel
theorem tested30597 : Done 30597 30598 := one at30597
theorem at30598 : job kept 30598 = true := by decide +kernel
theorem tested30598 : Done 30598 30599 := one at30598
theorem at30599 : job kept 30599 = true := by decide +kernel
theorem tested30599 : Done 30599 30600 := one at30599
theorem at30600 : job kept 30600 = true := by decide +kernel
theorem tested30600 : Done 30600 30601 := one at30600
theorem at30601p0 : part 30601 0 = true := by decide +kernel
theorem at30601p1 : part 30601 1 = true := by decide +kernel
theorem at30601p2 : part 30601 2 = true := by decide +kernel
theorem at30601p3 : part 30601 3 = true := by decide +kernel
theorem tested30601 : Done 30601 30602 := one (join at30601p0 at30601p1 at30601p2 at30601p3)
theorem at30602 : batch kept 30602 2 = true := by decide +kernel
theorem tested30602 : Done 30602 30604 := lane at30602
theorem at30604p0 : part 30604 0 = true := by decide +kernel
theorem at30604p1 : part 30604 1 = true := by decide +kernel
theorem at30604p2 : part 30604 2 = true := by decide +kernel
theorem at30604p3 : part 30604 3 = true := by decide +kernel
theorem tested30604 : Done 30604 30605 := one (join at30604p0 at30604p1 at30604p2 at30604p3)
theorem at30605 : job kept 30605 = true := by decide +kernel
theorem tested30605 : Done 30605 30606 := one at30605
theorem at30606p0 : part 30606 0 = true := by decide +kernel
theorem at30606p1 : part 30606 1 = true := by decide +kernel
theorem at30606p2 : part 30606 2 = true := by decide +kernel
theorem at30606p3 : part 30606 3 = true := by decide +kernel
theorem tested30606 : Done 30606 30607 := one (join at30606p0 at30606p1 at30606p2 at30606p3)
theorem at30607 : batch kept 30607 2 = true := by decide +kernel
theorem tested30607 : Done 30607 30609 := lane at30607
theorem at30609p0 : part 30609 0 = true := by decide +kernel
theorem at30609p1 : part 30609 1 = true := by decide +kernel
theorem at30609p2 : part 30609 2 = true := by decide +kernel
theorem at30609p3 : part 30609 3 = true := by decide +kernel
theorem tested30609 : Done 30609 30610 := one (join at30609p0 at30609p1 at30609p2 at30609p3)
theorem at30610p0 : part 30610 0 = true := by decide +kernel
theorem at30610p1 : part 30610 1 = true := by decide +kernel
theorem at30610p2 : part 30610 2 = true := by decide +kernel
theorem at30610p3 : part 30610 3 = true := by decide +kernel
theorem tested30610 : Done 30610 30611 := one (join at30610p0 at30610p1 at30610p2 at30610p3)
theorem at30611 : job kept 30611 = true := by decide +kernel
theorem tested30611 : Done 30611 30612 := one at30611
theorem at30612 : job kept 30612 = true := by decide +kernel
theorem tested30612 : Done 30612 30613 := one at30612
theorem at30613 : job kept 30613 = true := by decide +kernel
theorem tested30613 : Done 30613 30614 := one at30613
theorem at30614 : batch kept 30614 2 = true := by decide +kernel
theorem tested30614 : Done 30614 30616 := lane at30614
theorem at30616p0 : part 30616 0 = true := by decide +kernel
theorem at30616p1 : part 30616 1 = true := by decide +kernel
theorem at30616p2 : part 30616 2 = true := by decide +kernel
theorem at30616p3 : part 30616 3 = true := by decide +kernel
theorem tested30616 : Done 30616 30617 := one (join at30616p0 at30616p1 at30616p2 at30616p3)
theorem at30617 : job kept 30617 = true := by decide +kernel
theorem tested30617 : Done 30617 30618 := one at30617
theorem at30618 : job kept 30618 = true := by decide +kernel
theorem tested30618 : Done 30618 30619 := one at30618

theorem page30439 : Done 30439 30619 :=
  (pair (pair (pair (pair (pair (pair (pair tested30439 tested30440) (pair tested30441 (pair tested30442 tested30443))) (pair (pair tested30444 tested30445) (pair tested30446 (pair tested30448 tested30449)))) (pair (pair (pair tested30450 tested30451) (pair tested30452 (pair tested30454 tested30455))) (pair (pair tested30456 tested30457) (pair tested30458 (pair tested30459 tested30460))))) (pair (pair (pair (pair tested30461 tested30463) (pair tested30464 (pair tested30465 tested30466))) (pair (pair tested30467 tested30468) (pair tested30469 (pair tested30470 tested30471)))) (pair (pair (pair tested30472 tested30473) (pair tested30474 (pair tested30475 tested30476))) (pair (pair tested30477 (pair tested30478 tested30479)) (pair tested30480 (pair tested30481 tested30482)))))) (pair (pair (pair (pair (pair tested30484 tested30485) (pair tested30486 (pair tested30487 tested30488))) (pair (pair tested30489 tested30490) (pair tested30491 (pair tested30492 tested30493)))) (pair (pair (pair tested30494 tested30495) (pair tested30496 (pair tested30497 tested30498))) (pair (pair tested30499 (pair tested30500 tested30501)) (pair tested30502 (pair tested30503 tested30504))))) (pair (pair (pair (pair tested30505 tested30506) (pair tested30507 (pair tested30508 tested30509))) (pair (pair tested30510 tested30511) (pair tested30512 (pair tested30513 tested30514)))) (pair (pair (pair tested30515 tested30516) (pair tested30517 (pair tested30519 tested30520))) (pair (pair tested30521 (pair tested30522 tested30523)) (pair tested30524 (pair tested30525 tested30526))))))) (pair (pair (pair (pair (pair (pair tested30527 tested30528) (pair tested30529 (pair tested30530 tested30532))) (pair (pair tested30533 tested30534) (pair tested30535 (pair tested30536 tested30537)))) (pair (pair (pair tested30538 tested30539) (pair tested30540 (pair tested30541 tested30542))) (pair (pair tested30544 (pair tested30545 tested30546)) (pair tested30547 (pair tested30548 tested30549))))) (pair (pair (pair (pair tested30550 tested30551) (pair tested30552 (pair tested30553 tested30554))) (pair (pair tested30555 tested30556) (pair tested30557 (pair tested30559 tested30560)))) (pair (pair (pair tested30561 tested30562) (pair tested30563 (pair tested30564 tested30565))) (pair (pair tested30566 (pair tested30568 tested30569)) (pair tested30570 (pair tested30571 tested30572)))))) (pair (pair (pair (pair (pair tested30574 tested30575) (pair tested30576 (pair tested30577 tested30578))) (pair (pair tested30579 tested30580) (pair tested30581 (pair tested30582 tested30583)))) (pair (pair (pair tested30584 tested30585) (pair tested30586 (pair tested30587 tested30588))) (pair (pair tested30589 (pair tested30590 tested30591)) (pair tested30592 (pair tested30593 tested30594))))) (pair (pair (pair (pair tested30595 tested30596) (pair tested30597 (pair tested30598 tested30599))) (pair (pair tested30600 tested30601) (pair tested30602 (pair tested30604 tested30605)))) (pair (pair (pair tested30606 tested30607) (pair tested30609 (pair tested30610 tested30611))) (pair (pair tested30612 (pair tested30613 tested30614)) (pair tested30616 (pair tested30617 tested30618))))))))

end A366724.Junco
#print axioms A366724.Junco.page30439
