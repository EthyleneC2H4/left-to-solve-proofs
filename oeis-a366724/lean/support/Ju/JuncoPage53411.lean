import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at53411 : job kept 53411 = true := by decide +kernel
theorem tested53411 : Done 53411 53412 := one at53411
theorem at53412 : job kept 53412 = true := by decide +kernel
theorem tested53412 : Done 53412 53413 := one at53412
theorem at53413 : batch kept 53413 2 = true := by decide +kernel
theorem tested53413 : Done 53413 53415 := lane at53413
theorem at53415 : job kept 53415 = true := by decide +kernel
theorem tested53415 : Done 53415 53416 := one at53415
theorem at53416p0 : part 53416 0 = true := by decide +kernel
theorem at53416p1 : part 53416 1 = true := by decide +kernel
theorem at53416p2 : part 53416 2 = true := by decide +kernel
theorem at53416p3 : part 53416 3 = true := by decide +kernel
theorem tested53416 : Done 53416 53417 := one (join at53416p0 at53416p1 at53416p2 at53416p3)
theorem at53417 : job kept 53417 = true := by decide +kernel
theorem tested53417 : Done 53417 53418 := one at53417
theorem at53418 : job kept 53418 = true := by decide +kernel
theorem tested53418 : Done 53418 53419 := one at53418
theorem at53419 : job kept 53419 = true := by decide +kernel
theorem tested53419 : Done 53419 53420 := one at53419
theorem at53420 : batch kept 53420 2 = true := by decide +kernel
theorem tested53420 : Done 53420 53422 := lane at53420
theorem at53422 : job kept 53422 = true := by decide +kernel
theorem tested53422 : Done 53422 53423 := one at53422
theorem at53423 : job kept 53423 = true := by decide +kernel
theorem tested53423 : Done 53423 53424 := one at53423
theorem at53424 : job kept 53424 = true := by decide +kernel
theorem tested53424 : Done 53424 53425 := one at53424
theorem at53425p0 : part 53425 0 = true := by decide +kernel
theorem at53425p1 : part 53425 1 = true := by decide +kernel
theorem at53425p2 : part 53425 2 = true := by decide +kernel
theorem at53425p3 : part 53425 3 = true := by decide +kernel
theorem tested53425 : Done 53425 53426 := one (join at53425p0 at53425p1 at53425p2 at53425p3)
theorem at53426 : batch kept 53426 2 = true := by decide +kernel
theorem tested53426 : Done 53426 53428 := lane at53426
theorem at53428 : job kept 53428 = true := by decide +kernel
theorem tested53428 : Done 53428 53429 := one at53428
theorem at53429 : job kept 53429 = true := by decide +kernel
theorem tested53429 : Done 53429 53430 := one at53429
theorem at53430 : job kept 53430 = true := by decide +kernel
theorem tested53430 : Done 53430 53431 := one at53430
theorem at53431 : job kept 53431 = true := by decide +kernel
theorem tested53431 : Done 53431 53432 := one at53431
theorem at53432 : job kept 53432 = true := by decide +kernel
theorem tested53432 : Done 53432 53433 := one at53432
theorem at53433 : job kept 53433 = true := by decide +kernel
theorem tested53433 : Done 53433 53434 := one at53433
theorem at53434 : job kept 53434 = true := by decide +kernel
theorem tested53434 : Done 53434 53435 := one at53434
theorem at53435 : job kept 53435 = true := by decide +kernel
theorem tested53435 : Done 53435 53436 := one at53435
theorem at53436 : job kept 53436 = true := by decide +kernel
theorem tested53436 : Done 53436 53437 := one at53436
theorem at53437 : batch kept 53437 2 = true := by decide +kernel
theorem tested53437 : Done 53437 53439 := lane at53437
theorem at53439 : job kept 53439 = true := by decide +kernel
theorem tested53439 : Done 53439 53440 := one at53439
theorem at53440p0 : part 53440 0 = true := by decide +kernel
theorem at53440p1 : part 53440 1 = true := by decide +kernel
theorem at53440p2 : part 53440 2 = true := by decide +kernel
theorem at53440p3 : part 53440 3 = true := by decide +kernel
theorem tested53440 : Done 53440 53441 := one (join at53440p0 at53440p1 at53440p2 at53440p3)
theorem at53441 : job kept 53441 = true := by decide +kernel
theorem tested53441 : Done 53441 53442 := one at53441
theorem at53442 : batch kept 53442 2 = true := by decide +kernel
theorem tested53442 : Done 53442 53444 := lane at53442
theorem at53444 : job kept 53444 = true := by decide +kernel
theorem tested53444 : Done 53444 53445 := one at53444
theorem at53445 : job kept 53445 = true := by decide +kernel
theorem tested53445 : Done 53445 53446 := one at53445
theorem at53446p0 : part 53446 0 = true := by decide +kernel
theorem at53446p1 : part 53446 1 = true := by decide +kernel
theorem at53446p2 : part 53446 2 = true := by decide +kernel
theorem at53446p3 : part 53446 3 = true := by decide +kernel
theorem tested53446 : Done 53446 53447 := one (join at53446p0 at53446p1 at53446p2 at53446p3)
theorem at53447 : job kept 53447 = true := by decide +kernel
theorem tested53447 : Done 53447 53448 := one at53447
theorem at53448 : job kept 53448 = true := by decide +kernel
theorem tested53448 : Done 53448 53449 := one at53448
theorem at53449p0 : part 53449 0 = true := by decide +kernel
theorem at53449p1 : part 53449 1 = true := by decide +kernel
theorem at53449p2 : part 53449 2 = true := by decide +kernel
theorem at53449p3 : part 53449 3 = true := by decide +kernel
theorem tested53449 : Done 53449 53450 := one (join at53449p0 at53449p1 at53449p2 at53449p3)
theorem at53450 : batch kept 53450 2 = true := by decide +kernel
theorem tested53450 : Done 53450 53452 := lane at53450
theorem at53452 : job kept 53452 = true := by decide +kernel
theorem tested53452 : Done 53452 53453 := one at53452
theorem at53453 : job kept 53453 = true := by decide +kernel
theorem tested53453 : Done 53453 53454 := one at53453
theorem at53454 : job kept 53454 = true := by decide +kernel
theorem tested53454 : Done 53454 53455 := one at53454
theorem at53455 : job kept 53455 = true := by decide +kernel
theorem tested53455 : Done 53455 53456 := one at53455
theorem at53456 : job kept 53456 = true := by decide +kernel
theorem tested53456 : Done 53456 53457 := one at53456
theorem at53457 : job kept 53457 = true := by decide +kernel
theorem tested53457 : Done 53457 53458 := one at53457
theorem at53458 : job kept 53458 = true := by decide +kernel
theorem tested53458 : Done 53458 53459 := one at53458
theorem at53459 : job kept 53459 = true := by decide +kernel
theorem tested53459 : Done 53459 53460 := one at53459
theorem at53460 : job kept 53460 = true := by decide +kernel
theorem tested53460 : Done 53460 53461 := one at53460
theorem at53461 : job kept 53461 = true := by decide +kernel
theorem tested53461 : Done 53461 53462 := one at53461
theorem at53462 : batch kept 53462 2 = true := by decide +kernel
theorem tested53462 : Done 53462 53464 := lane at53462
theorem at53464p0 : part 53464 0 = true := by decide +kernel
theorem at53464p1 : part 53464 1 = true := by decide +kernel
theorem at53464p2 : part 53464 2 = true := by decide +kernel
theorem at53464p3 : part 53464 3 = true := by decide +kernel
theorem tested53464 : Done 53464 53465 := one (join at53464p0 at53464p1 at53464p2 at53464p3)
theorem at53465 : job kept 53465 = true := by decide +kernel
theorem tested53465 : Done 53465 53466 := one at53465
theorem at53466 : job kept 53466 = true := by decide +kernel
theorem tested53466 : Done 53466 53467 := one at53466
theorem at53467 : job kept 53467 = true := by decide +kernel
theorem tested53467 : Done 53467 53468 := one at53467
theorem at53468 : batch kept 53468 2 = true := by decide +kernel
theorem tested53468 : Done 53468 53470 := lane at53468
theorem at53470 : job kept 53470 = true := by decide +kernel
theorem tested53470 : Done 53470 53471 := one at53470
theorem at53471 : job kept 53471 = true := by decide +kernel
theorem tested53471 : Done 53471 53472 := one at53471
theorem at53472 : job kept 53472 = true := by decide +kernel
theorem tested53472 : Done 53472 53473 := one at53472
theorem at53473 : job kept 53473 = true := by decide +kernel
theorem tested53473 : Done 53473 53474 := one at53473
theorem at53474 : job kept 53474 = true := by decide +kernel
theorem tested53474 : Done 53474 53475 := one at53474
theorem at53475 : job kept 53475 = true := by decide +kernel
theorem tested53475 : Done 53475 53476 := one at53475
theorem at53476p0 : part 53476 0 = true := by decide +kernel
theorem at53476p1 : part 53476 1 = true := by decide +kernel
theorem at53476p2 : part 53476 2 = true := by decide +kernel
theorem at53476p3 : part 53476 3 = true := by decide +kernel
theorem tested53476 : Done 53476 53477 := one (join at53476p0 at53476p1 at53476p2 at53476p3)
theorem at53477 : batch kept 53477 2 = true := by decide +kernel
theorem tested53477 : Done 53477 53479 := lane at53477
theorem at53479 : job kept 53479 = true := by decide +kernel
theorem tested53479 : Done 53479 53480 := one at53479
theorem at53480 : job kept 53480 = true := by decide +kernel
theorem tested53480 : Done 53480 53481 := one at53480
theorem at53481p0 : part 53481 0 = true := by decide +kernel
theorem at53481p1 : part 53481 1 = true := by decide +kernel
theorem at53481p2 : part 53481 2 = true := by decide +kernel
theorem at53481p3 : part 53481 3 = true := by decide +kernel
theorem tested53481 : Done 53481 53482 := one (join at53481p0 at53481p1 at53481p2 at53481p3)
theorem at53482 : job kept 53482 = true := by decide +kernel
theorem tested53482 : Done 53482 53483 := one at53482
theorem at53483 : job kept 53483 = true := by decide +kernel
theorem tested53483 : Done 53483 53484 := one at53483
theorem at53484 : job kept 53484 = true := by decide +kernel
theorem tested53484 : Done 53484 53485 := one at53484
theorem at53485 : job kept 53485 = true := by decide +kernel
theorem tested53485 : Done 53485 53486 := one at53485
theorem at53486 : batch kept 53486 2 = true := by decide +kernel
theorem tested53486 : Done 53486 53488 := lane at53486
theorem at53488p0 : part 53488 0 = true := by decide +kernel
theorem at53488p1 : part 53488 1 = true := by decide +kernel
theorem at53488p2 : part 53488 2 = true := by decide +kernel
theorem at53488p3 : part 53488 3 = true := by decide +kernel
theorem tested53488 : Done 53488 53489 := one (join at53488p0 at53488p1 at53488p2 at53488p3)
theorem at53489 : job kept 53489 = true := by decide +kernel
theorem tested53489 : Done 53489 53490 := one at53489
theorem at53490 : job kept 53490 = true := by decide +kernel
theorem tested53490 : Done 53490 53491 := one at53490
theorem at53491 : job kept 53491 = true := by decide +kernel
theorem tested53491 : Done 53491 53492 := one at53491
theorem at53492 : batch kept 53492 2 = true := by decide +kernel
theorem tested53492 : Done 53492 53494 := lane at53492
theorem at53494 : job kept 53494 = true := by decide +kernel
theorem tested53494 : Done 53494 53495 := one at53494
theorem at53495 : job kept 53495 = true := by decide +kernel
theorem tested53495 : Done 53495 53496 := one at53495
theorem at53496p0 : part 53496 0 = true := by decide +kernel
theorem at53496p1 : part 53496 1 = true := by decide +kernel
theorem at53496p2 : part 53496 2 = true := by decide +kernel
theorem at53496p3 : part 53496 3 = true := by decide +kernel
theorem tested53496 : Done 53496 53497 := one (join at53496p0 at53496p1 at53496p2 at53496p3)
theorem at53497 : job kept 53497 = true := by decide +kernel
theorem tested53497 : Done 53497 53498 := one at53497
theorem at53498 : batch kept 53498 2 = true := by decide +kernel
theorem tested53498 : Done 53498 53500 := lane at53498
theorem at53500p0 : part 53500 0 = true := by decide +kernel
theorem at53500p1 : part 53500 1 = true := by decide +kernel
theorem at53500p2 : part 53500 2 = true := by decide +kernel
theorem at53500p3 : part 53500 3 = true := by decide +kernel
theorem tested53500 : Done 53500 53501 := one (join at53500p0 at53500p1 at53500p2 at53500p3)
theorem at53501 : job kept 53501 = true := by decide +kernel
theorem tested53501 : Done 53501 53502 := one at53501
theorem at53502 : job kept 53502 = true := by decide +kernel
theorem tested53502 : Done 53502 53503 := one at53502
theorem at53503 : job kept 53503 = true := by decide +kernel
theorem tested53503 : Done 53503 53504 := one at53503
theorem at53504 : job kept 53504 = true := by decide +kernel
theorem tested53504 : Done 53504 53505 := one at53504
theorem at53505 : job kept 53505 = true := by decide +kernel
theorem tested53505 : Done 53505 53506 := one at53505
theorem at53506 : job kept 53506 = true := by decide +kernel
theorem tested53506 : Done 53506 53507 := one at53506
theorem at53507 : batch kept 53507 2 = true := by decide +kernel
theorem tested53507 : Done 53507 53509 := lane at53507
theorem at53509 : job kept 53509 = true := by decide +kernel
theorem tested53509 : Done 53509 53510 := one at53509
theorem at53510 : batch kept 53510 2 = true := by decide +kernel
theorem tested53510 : Done 53510 53512 := lane at53510
theorem at53512 : job kept 53512 = true := by decide +kernel
theorem tested53512 : Done 53512 53513 := one at53512
theorem at53513 : job kept 53513 = true := by decide +kernel
theorem tested53513 : Done 53513 53514 := one at53513
theorem at53514 : job kept 53514 = true := by decide +kernel
theorem tested53514 : Done 53514 53515 := one at53514
theorem at53515 : job kept 53515 = true := by decide +kernel
theorem tested53515 : Done 53515 53516 := one at53515
theorem at53516 : job kept 53516 = true := by decide +kernel
theorem tested53516 : Done 53516 53517 := one at53516
theorem at53517 : job kept 53517 = true := by decide +kernel
theorem tested53517 : Done 53517 53518 := one at53517
theorem at53518 : job kept 53518 = true := by decide +kernel
theorem tested53518 : Done 53518 53519 := one at53518
theorem at53519 : job kept 53519 = true := by decide +kernel
theorem tested53519 : Done 53519 53520 := one at53519
theorem at53520 : job kept 53520 = true := by decide +kernel
theorem tested53520 : Done 53520 53521 := one at53520
theorem at53521p0 : part 53521 0 = true := by decide +kernel
theorem at53521p1 : part 53521 1 = true := by decide +kernel
theorem at53521p2 : part 53521 2 = true := by decide +kernel
theorem at53521p3 : part 53521 3 = true := by decide +kernel
theorem tested53521 : Done 53521 53522 := one (join at53521p0 at53521p1 at53521p2 at53521p3)
theorem at53522 : batch kept 53522 2 = true := by decide +kernel
theorem tested53522 : Done 53522 53524 := lane at53522
theorem at53524p0 : part 53524 0 = true := by decide +kernel
theorem at53524p1 : part 53524 1 = true := by decide +kernel
theorem at53524p2 : part 53524 2 = true := by decide +kernel
theorem at53524p3 : part 53524 3 = true := by decide +kernel
theorem tested53524 : Done 53524 53525 := one (join at53524p0 at53524p1 at53524p2 at53524p3)
theorem at53525 : batch kept 53525 2 = true := by decide +kernel
theorem tested53525 : Done 53525 53527 := lane at53525
theorem at53527 : batch kept 53527 2 = true := by decide +kernel
theorem tested53527 : Done 53527 53529 := lane at53527
theorem at53529p0 : part 53529 0 = true := by decide +kernel
theorem at53529p1 : part 53529 1 = true := by decide +kernel
theorem at53529p2 : part 53529 2 = true := by decide +kernel
theorem at53529p3 : part 53529 3 = true := by decide +kernel
theorem tested53529 : Done 53529 53530 := one (join at53529p0 at53529p1 at53529p2 at53529p3)
theorem at53530p0 : part 53530 0 = true := by decide +kernel
theorem at53530p1 : part 53530 1 = true := by decide +kernel
theorem at53530p2 : part 53530 2 = true := by decide +kernel
theorem at53530p3 : part 53530 3 = true := by decide +kernel
theorem tested53530 : Done 53530 53531 := one (join at53530p0 at53530p1 at53530p2 at53530p3)
theorem at53531 : batch kept 53531 2 = true := by decide +kernel
theorem tested53531 : Done 53531 53533 := lane at53531
theorem at53533 : batch kept 53533 2 = true := by decide +kernel
theorem tested53533 : Done 53533 53535 := lane at53533
theorem at53535 : job kept 53535 = true := by decide +kernel
theorem tested53535 : Done 53535 53536 := one at53535
theorem at53536p0 : part 53536 0 = true := by decide +kernel
theorem at53536p1 : part 53536 1 = true := by decide +kernel
theorem at53536p2 : part 53536 2 = true := by decide +kernel
theorem at53536p3 : part 53536 3 = true := by decide +kernel
theorem tested53536 : Done 53536 53537 := one (join at53536p0 at53536p1 at53536p2 at53536p3)
theorem at53537 : job kept 53537 = true := by decide +kernel
theorem tested53537 : Done 53537 53538 := one at53537
theorem at53538 : job kept 53538 = true := by decide +kernel
theorem tested53538 : Done 53538 53539 := one at53538
theorem at53539 : job kept 53539 = true := by decide +kernel
theorem tested53539 : Done 53539 53540 := one at53539
theorem at53540 : batch kept 53540 2 = true := by decide +kernel
theorem tested53540 : Done 53540 53542 := lane at53540
theorem at53542 : job kept 53542 = true := by decide +kernel
theorem tested53542 : Done 53542 53543 := one at53542
theorem at53543 : job kept 53543 = true := by decide +kernel
theorem tested53543 : Done 53543 53544 := one at53543
theorem at53544p0 : part 53544 0 = true := by decide +kernel
theorem at53544p1 : part 53544 1 = true := by decide +kernel
theorem at53544p2 : part 53544 2 = true := by decide +kernel
theorem at53544p3 : part 53544 3 = true := by decide +kernel
theorem tested53544 : Done 53544 53545 := one (join at53544p0 at53544p1 at53544p2 at53544p3)
theorem at53545p0 : part 53545 0 = true := by decide +kernel
theorem at53545p1 : part 53545 1 = true := by decide +kernel
theorem at53545p2 : part 53545 2 = true := by decide +kernel
theorem at53545p3 : part 53545 3 = true := by decide +kernel
theorem tested53545 : Done 53545 53546 := one (join at53545p0 at53545p1 at53545p2 at53545p3)
theorem at53546 : batch kept 53546 2 = true := by decide +kernel
theorem tested53546 : Done 53546 53548 := lane at53546
theorem at53548 : job kept 53548 = true := by decide +kernel
theorem tested53548 : Done 53548 53549 := one at53548
theorem at53549 : batch kept 53549 2 = true := by decide +kernel
theorem tested53549 : Done 53549 53551 := lane at53549
theorem at53551 : job kept 53551 = true := by decide +kernel
theorem tested53551 : Done 53551 53552 := one at53551
theorem at53552 : job kept 53552 = true := by decide +kernel
theorem tested53552 : Done 53552 53553 := one at53552
theorem at53553 : job kept 53553 = true := by decide +kernel
theorem tested53553 : Done 53553 53554 := one at53553
theorem at53554 : job kept 53554 = true := by decide +kernel
theorem tested53554 : Done 53554 53555 := one at53554
theorem at53555 : job kept 53555 = true := by decide +kernel
theorem tested53555 : Done 53555 53556 := one at53555
theorem at53556p0 : part 53556 0 = true := by decide +kernel
theorem at53556p1 : part 53556 1 = true := by decide +kernel
theorem at53556p2 : part 53556 2 = true := by decide +kernel
theorem at53556p3 : part 53556 3 = true := by decide +kernel
theorem tested53556 : Done 53556 53557 := one (join at53556p0 at53556p1 at53556p2 at53556p3)
theorem at53557 : batch kept 53557 2 = true := by decide +kernel
theorem tested53557 : Done 53557 53559 := lane at53557
theorem at53559 : job kept 53559 = true := by decide +kernel
theorem tested53559 : Done 53559 53560 := one at53559
theorem at53560 : job kept 53560 = true := by decide +kernel
theorem tested53560 : Done 53560 53561 := one at53560
theorem at53561 : job kept 53561 = true := by decide +kernel
theorem tested53561 : Done 53561 53562 := one at53561
theorem at53562 : job kept 53562 = true := by decide +kernel
theorem tested53562 : Done 53562 53563 := one at53562
theorem at53563 : job kept 53563 = true := by decide +kernel
theorem tested53563 : Done 53563 53564 := one at53563
theorem at53564 : job kept 53564 = true := by decide +kernel
theorem tested53564 : Done 53564 53565 := one at53564
theorem at53565 : job kept 53565 = true := by decide +kernel
theorem tested53565 : Done 53565 53566 := one at53565
theorem at53566p0 : part 53566 0 = true := by decide +kernel
theorem at53566p1 : part 53566 1 = true := by decide +kernel
theorem at53566p2 : part 53566 2 = true := by decide +kernel
theorem at53566p3 : part 53566 3 = true := by decide +kernel
theorem tested53566 : Done 53566 53567 := one (join at53566p0 at53566p1 at53566p2 at53566p3)
theorem at53567 : batch kept 53567 2 = true := by decide +kernel
theorem tested53567 : Done 53567 53569 := lane at53567
theorem at53569p0 : part 53569 0 = true := by decide +kernel
theorem at53569p1 : part 53569 1 = true := by decide +kernel
theorem at53569p2 : part 53569 2 = true := by decide +kernel
theorem at53569p3 : part 53569 3 = true := by decide +kernel
theorem tested53569 : Done 53569 53570 := one (join at53569p0 at53569p1 at53569p2 at53569p3)
theorem at53570 : batch kept 53570 2 = true := by decide +kernel
theorem tested53570 : Done 53570 53572 := lane at53570
theorem at53572p0 : part 53572 0 = true := by decide +kernel
theorem at53572p1 : part 53572 1 = true := by decide +kernel
theorem at53572p2 : part 53572 2 = true := by decide +kernel
theorem at53572p3 : part 53572 3 = true := by decide +kernel
theorem tested53572 : Done 53572 53573 := one (join at53572p0 at53572p1 at53572p2 at53572p3)
theorem at53573 : job kept 53573 = true := by decide +kernel
theorem tested53573 : Done 53573 53574 := one at53573
theorem at53574 : job kept 53574 = true := by decide +kernel
theorem tested53574 : Done 53574 53575 := one at53574
theorem at53575 : job kept 53575 = true := by decide +kernel
theorem tested53575 : Done 53575 53576 := one at53575
theorem at53576 : job kept 53576 = true := by decide +kernel
theorem tested53576 : Done 53576 53577 := one at53576
theorem at53577 : job kept 53577 = true := by decide +kernel
theorem tested53577 : Done 53577 53578 := one at53577
theorem at53578 : job kept 53578 = true := by decide +kernel
theorem tested53578 : Done 53578 53579 := one at53578
theorem at53579 : job kept 53579 = true := by decide +kernel
theorem tested53579 : Done 53579 53580 := one at53579
theorem at53580 : job kept 53580 = true := by decide +kernel
theorem tested53580 : Done 53580 53581 := one at53580
theorem at53581 : job kept 53581 = true := by decide +kernel
theorem tested53581 : Done 53581 53582 := one at53581
theorem at53582 : batch kept 53582 2 = true := by decide +kernel
theorem tested53582 : Done 53582 53584 := lane at53582
theorem at53584p0 : part 53584 0 = true := by decide +kernel
theorem at53584p1 : part 53584 1 = true := by decide +kernel
theorem at53584p2 : part 53584 2 = true := by decide +kernel
theorem at53584p3 : part 53584 3 = true := by decide +kernel
theorem tested53584 : Done 53584 53585 := one (join at53584p0 at53584p1 at53584p2 at53584p3)
theorem at53585 : job kept 53585 = true := by decide +kernel
theorem tested53585 : Done 53585 53586 := one at53585
theorem at53586 : job kept 53586 = true := by decide +kernel
theorem tested53586 : Done 53586 53587 := one at53586
theorem at53587 : batch kept 53587 2 = true := by decide +kernel
theorem tested53587 : Done 53587 53589 := lane at53587
theorem at53589 : job kept 53589 = true := by decide +kernel
theorem tested53589 : Done 53589 53590 := one at53589
theorem at53590 : job kept 53590 = true := by decide +kernel
theorem tested53590 : Done 53590 53591 := one at53590
theorem at53591 : job kept 53591 = true := by decide +kernel
theorem tested53591 : Done 53591 53592 := one at53591
theorem at53592 : job kept 53592 = true := by decide +kernel
theorem tested53592 : Done 53592 53593 := one at53592
theorem at53593p0 : part 53593 0 = true := by decide +kernel
theorem at53593p1 : part 53593 1 = true := by decide +kernel
theorem at53593p2 : part 53593 2 = true := by decide +kernel
theorem at53593p3 : part 53593 3 = true := by decide +kernel
theorem tested53593 : Done 53593 53594 := one (join at53593p0 at53593p1 at53593p2 at53593p3)
theorem at53594 : batch kept 53594 2 = true := by decide +kernel
theorem tested53594 : Done 53594 53596 := lane at53594
theorem at53596p0 : part 53596 0 = true := by decide +kernel
theorem at53596p1 : part 53596 1 = true := by decide +kernel
theorem at53596p2 : part 53596 2 = true := by decide +kernel
theorem at53596p3 : part 53596 3 = true := by decide +kernel
theorem tested53596 : Done 53596 53597 := one (join at53596p0 at53596p1 at53596p2 at53596p3)
theorem at53597 : batch kept 53597 2 = true := by decide +kernel
theorem tested53597 : Done 53597 53599 := lane at53597
theorem at53599 : job kept 53599 = true := by decide +kernel
theorem tested53599 : Done 53599 53600 := one at53599
theorem at53600 : job kept 53600 = true := by decide +kernel
theorem tested53600 : Done 53600 53601 := one at53600
theorem at53601p0 : part 53601 0 = true := by decide +kernel
theorem at53601p1 : part 53601 1 = true := by decide +kernel
theorem at53601p2 : part 53601 2 = true := by decide +kernel
theorem at53601p3 : part 53601 3 = true := by decide +kernel
theorem tested53601 : Done 53601 53602 := one (join at53601p0 at53601p1 at53601p2 at53601p3)
theorem at53602 : batch kept 53602 2 = true := by decide +kernel
theorem tested53602 : Done 53602 53604 := lane at53602
theorem at53604 : job kept 53604 = true := by decide +kernel
theorem tested53604 : Done 53604 53605 := one at53604
theorem at53605 : job kept 53605 = true := by decide +kernel
theorem tested53605 : Done 53605 53606 := one at53605
theorem at53606 : batch kept 53606 2 = true := by decide +kernel
theorem tested53606 : Done 53606 53608 := lane at53606
theorem at53608p0 : part 53608 0 = true := by decide +kernel
theorem at53608p1 : part 53608 1 = true := by decide +kernel
theorem at53608p2 : part 53608 2 = true := by decide +kernel
theorem at53608p3 : part 53608 3 = true := by decide +kernel
theorem tested53608 : Done 53608 53609 := one (join at53608p0 at53608p1 at53608p2 at53608p3)
theorem at53609 : job kept 53609 = true := by decide +kernel
theorem tested53609 : Done 53609 53610 := one at53609
theorem at53610 : job kept 53610 = true := by decide +kernel
theorem tested53610 : Done 53610 53611 := one at53610
theorem at53611 : job kept 53611 = true := by decide +kernel
theorem tested53611 : Done 53611 53612 := one at53611
theorem at53612 : batch kept 53612 2 = true := by decide +kernel
theorem tested53612 : Done 53612 53614 := lane at53612
theorem at53614p0 : part 53614 0 = true := by decide +kernel
theorem at53614p1 : part 53614 1 = true := by decide +kernel
theorem at53614p2 : part 53614 2 = true := by decide +kernel
theorem at53614p3 : part 53614 3 = true := by decide +kernel
theorem tested53614 : Done 53614 53615 := one (join at53614p0 at53614p1 at53614p2 at53614p3)
theorem at53615 : job kept 53615 = true := by decide +kernel
theorem tested53615 : Done 53615 53616 := one at53615
theorem at53616 : job kept 53616 = true := by decide +kernel
theorem tested53616 : Done 53616 53617 := one at53616
theorem at53617 : job kept 53617 = true := by decide +kernel
theorem tested53617 : Done 53617 53618 := one at53617
theorem at53618 : job kept 53618 = true := by decide +kernel
theorem tested53618 : Done 53618 53619 := one at53618
theorem at53619 : job kept 53619 = true := by decide +kernel
theorem tested53619 : Done 53619 53620 := one at53619
theorem at53620p0 : part 53620 0 = true := by decide +kernel
theorem at53620p1 : part 53620 1 = true := by decide +kernel
theorem at53620p2 : part 53620 2 = true := by decide +kernel
theorem at53620p3 : part 53620 3 = true := by decide +kernel
theorem tested53620 : Done 53620 53621 := one (join at53620p0 at53620p1 at53620p2 at53620p3)
theorem at53621 : batch kept 53621 2 = true := by decide +kernel
theorem tested53621 : Done 53621 53623 := lane at53621
theorem at53623 : batch kept 53623 2 = true := by decide +kernel
theorem tested53623 : Done 53623 53625 := lane at53623
theorem at53625 : job kept 53625 = true := by decide +kernel
theorem tested53625 : Done 53625 53626 := one at53625
theorem at53626p0 : part 53626 0 = true := by decide +kernel
theorem at53626p1 : part 53626 1 = true := by decide +kernel
theorem at53626p2 : part 53626 2 = true := by decide +kernel
theorem at53626p3 : part 53626 3 = true := by decide +kernel
theorem tested53626 : Done 53626 53627 := one (join at53626p0 at53626p1 at53626p2 at53626p3)
theorem at53627 : job kept 53627 = true := by decide +kernel
theorem tested53627 : Done 53627 53628 := one at53627
theorem at53628 : job kept 53628 = true := by decide +kernel
theorem tested53628 : Done 53628 53629 := one at53628
theorem at53629 : job kept 53629 = true := by decide +kernel
theorem tested53629 : Done 53629 53630 := one at53629
theorem at53630 : batch kept 53630 2 = true := by decide +kernel
theorem tested53630 : Done 53630 53632 := lane at53630
theorem at53632 : job kept 53632 = true := by decide +kernel
theorem tested53632 : Done 53632 53633 := one at53632
theorem at53633 : job kept 53633 = true := by decide +kernel
theorem tested53633 : Done 53633 53634 := one at53633
theorem at53634 : job kept 53634 = true := by decide +kernel
theorem tested53634 : Done 53634 53635 := one at53634
theorem at53635 : job kept 53635 = true := by decide +kernel
theorem tested53635 : Done 53635 53636 := one at53635
theorem at53636 : job kept 53636 = true := by decide +kernel
theorem tested53636 : Done 53636 53637 := one at53636
theorem at53637 : job kept 53637 = true := by decide +kernel
theorem tested53637 : Done 53637 53638 := one at53637
theorem at53638 : job kept 53638 = true := by decide +kernel
theorem tested53638 : Done 53638 53639 := one at53638
theorem at53639 : job kept 53639 = true := by decide +kernel
theorem tested53639 : Done 53639 53640 := one at53639
theorem at53640 : job kept 53640 = true := by decide +kernel
theorem tested53640 : Done 53640 53641 := one at53640
theorem at53641p0 : part 53641 0 = true := by decide +kernel
theorem at53641p1 : part 53641 1 = true := by decide +kernel
theorem at53641p2 : part 53641 2 = true := by decide +kernel
theorem at53641p3 : part 53641 3 = true := by decide +kernel
theorem tested53641 : Done 53641 53642 := one (join at53641p0 at53641p1 at53641p2 at53641p3)
theorem at53642 : batch kept 53642 2 = true := by decide +kernel
theorem tested53642 : Done 53642 53644 := lane at53642
theorem at53644p0 : part 53644 0 = true := by decide +kernel
theorem at53644p1 : part 53644 1 = true := by decide +kernel
theorem at53644p2 : part 53644 2 = true := by decide +kernel
theorem at53644p3 : part 53644 3 = true := by decide +kernel
theorem tested53644 : Done 53644 53645 := one (join at53644p0 at53644p1 at53644p2 at53644p3)

theorem page53411 : Done 53411 53645 :=
  (pair (pair (pair (pair (pair (pair (pair tested53411 (pair tested53412 tested53413)) (pair tested53415 (pair tested53416 tested53417))) (pair (pair tested53418 (pair tested53419 tested53420)) (pair tested53422 (pair tested53423 tested53424)))) (pair (pair (pair tested53425 (pair tested53426 tested53428)) (pair tested53429 (pair tested53430 tested53431))) (pair (pair tested53432 (pair tested53433 tested53434)) (pair tested53435 (pair tested53436 tested53437))))) (pair (pair (pair (pair tested53439 (pair tested53440 tested53441)) (pair tested53442 (pair tested53444 tested53445))) (pair (pair tested53446 (pair tested53447 tested53448)) (pair tested53449 (pair tested53450 tested53452)))) (pair (pair (pair tested53453 (pair tested53454 tested53455)) (pair tested53456 (pair tested53457 tested53458))) (pair (pair tested53459 (pair tested53460 tested53461)) (pair (pair tested53462 tested53464) (pair tested53465 tested53466)))))) (pair (pair (pair (pair (pair tested53467 (pair tested53468 tested53470)) (pair tested53471 (pair tested53472 tested53473))) (pair (pair tested53474 (pair tested53475 tested53476)) (pair tested53477 (pair tested53479 tested53480)))) (pair (pair (pair tested53481 (pair tested53482 tested53483)) (pair tested53484 (pair tested53485 tested53486))) (pair (pair tested53488 (pair tested53489 tested53490)) (pair (pair tested53491 tested53492) (pair tested53494 tested53495))))) (pair (pair (pair (pair tested53496 (pair tested53497 tested53498)) (pair tested53500 (pair tested53501 tested53502))) (pair (pair tested53503 (pair tested53504 tested53505)) (pair tested53506 (pair tested53507 tested53509)))) (pair (pair (pair tested53510 (pair tested53512 tested53513)) (pair tested53514 (pair tested53515 tested53516))) (pair (pair tested53517 (pair tested53518 tested53519)) (pair (pair tested53520 tested53521) (pair tested53522 tested53524))))))) (pair (pair (pair (pair (pair (pair tested53525 (pair tested53527 tested53529)) (pair tested53530 (pair tested53531 tested53533))) (pair (pair tested53535 (pair tested53536 tested53537)) (pair tested53538 (pair tested53539 tested53540)))) (pair (pair (pair tested53542 (pair tested53543 tested53544)) (pair tested53545 (pair tested53546 tested53548))) (pair (pair tested53549 (pair tested53551 tested53552)) (pair tested53553 (pair tested53554 tested53555))))) (pair (pair (pair (pair tested53556 (pair tested53557 tested53559)) (pair tested53560 (pair tested53561 tested53562))) (pair (pair tested53563 (pair tested53564 tested53565)) (pair tested53566 (pair tested53567 tested53569)))) (pair (pair (pair tested53570 (pair tested53572 tested53573)) (pair tested53574 (pair tested53575 tested53576))) (pair (pair tested53577 (pair tested53578 tested53579)) (pair (pair tested53580 tested53581) (pair tested53582 tested53584)))))) (pair (pair (pair (pair (pair tested53585 (pair tested53586 tested53587)) (pair tested53589 (pair tested53590 tested53591))) (pair (pair tested53592 (pair tested53593 tested53594)) (pair tested53596 (pair tested53597 tested53599)))) (pair (pair (pair tested53600 (pair tested53601 tested53602)) (pair tested53604 (pair tested53605 tested53606))) (pair (pair tested53608 (pair tested53609 tested53610)) (pair (pair tested53611 tested53612) (pair tested53614 tested53615))))) (pair (pair (pair (pair tested53616 (pair tested53617 tested53618)) (pair tested53619 (pair tested53620 tested53621))) (pair (pair tested53623 (pair tested53625 tested53626)) (pair tested53627 (pair tested53628 tested53629)))) (pair (pair (pair tested53630 (pair tested53632 tested53633)) (pair tested53634 (pair tested53635 tested53636))) (pair (pair tested53637 (pair tested53638 tested53639)) (pair (pair tested53640 tested53641) (pair tested53642 tested53644))))))))

end A366724.Junco
#print axioms A366724.Junco.page53411
