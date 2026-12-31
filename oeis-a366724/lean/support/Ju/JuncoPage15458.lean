import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at15458 : job kept 15458 = true := by decide +kernel
theorem tested15458 : Done 15458 15459 := one at15458
theorem at15459 : job kept 15459 = true := by decide +kernel
theorem tested15459 : Done 15459 15460 := one at15459
theorem at15460p0 : part 15460 0 = true := by decide +kernel
theorem at15460p1 : part 15460 1 = true := by decide +kernel
theorem at15460p2 : part 15460 2 = true := by decide +kernel
theorem at15460p3 : part 15460 3 = true := by decide +kernel
theorem tested15460 : Done 15460 15461 := one (join at15460p0 at15460p1 at15460p2 at15460p3)
theorem at15461 : job kept 15461 = true := by decide +kernel
theorem tested15461 : Done 15461 15462 := one at15461
theorem at15462 : job kept 15462 = true := by decide +kernel
theorem tested15462 : Done 15462 15463 := one at15462
theorem at15463 : job kept 15463 = true := by decide +kernel
theorem tested15463 : Done 15463 15464 := one at15463
theorem at15464 : job kept 15464 = true := by decide +kernel
theorem tested15464 : Done 15464 15465 := one at15464
theorem at15465p0 : part 15465 0 = true := by decide +kernel
theorem at15465p1 : part 15465 1 = true := by decide +kernel
theorem at15465p2 : part 15465 2 = true := by decide +kernel
theorem at15465p3 : part 15465 3 = true := by decide +kernel
theorem tested15465 : Done 15465 15466 := one (join at15465p0 at15465p1 at15465p2 at15465p3)
theorem at15466p0 : part 15466 0 = true := by decide +kernel
theorem at15466p1 : part 15466 1 = true := by decide +kernel
theorem at15466p2 : part 15466 2 = true := by decide +kernel
theorem at15466p3 : part 15466 3 = true := by decide +kernel
theorem tested15466 : Done 15466 15467 := one (join at15466p0 at15466p1 at15466p2 at15466p3)
theorem at15467 : job kept 15467 = true := by decide +kernel
theorem tested15467 : Done 15467 15468 := one at15467
theorem at15468 : job kept 15468 = true := by decide +kernel
theorem tested15468 : Done 15468 15469 := one at15468
theorem at15469 : job kept 15469 = true := by decide +kernel
theorem tested15469 : Done 15469 15470 := one at15469
theorem at15470 : job kept 15470 = true := by decide +kernel
theorem tested15470 : Done 15470 15471 := one at15470
theorem at15471 : job kept 15471 = true := by decide +kernel
theorem tested15471 : Done 15471 15472 := one at15471
theorem at15472p0 : part 15472 0 = true := by decide +kernel
theorem at15472p1 : part 15472 1 = true := by decide +kernel
theorem at15472p2 : part 15472 2 = true := by decide +kernel
theorem at15472p3 : part 15472 3 = true := by decide +kernel
theorem tested15472 : Done 15472 15473 := one (join at15472p0 at15472p1 at15472p2 at15472p3)
theorem at15473 : job kept 15473 = true := by decide +kernel
theorem tested15473 : Done 15473 15474 := one at15473
theorem at15474 : job kept 15474 = true := by decide +kernel
theorem tested15474 : Done 15474 15475 := one at15474
theorem at15475 : job kept 15475 = true := by decide +kernel
theorem tested15475 : Done 15475 15476 := one at15475
theorem at15476 : job kept 15476 = true := by decide +kernel
theorem tested15476 : Done 15476 15477 := one at15476
theorem at15477 : job kept 15477 = true := by decide +kernel
theorem tested15477 : Done 15477 15478 := one at15477
theorem at15478 : job kept 15478 = true := by decide +kernel
theorem tested15478 : Done 15478 15479 := one at15478
theorem at15479 : job kept 15479 = true := by decide +kernel
theorem tested15479 : Done 15479 15480 := one at15479
theorem at15480 : job kept 15480 = true := by decide +kernel
theorem tested15480 : Done 15480 15481 := one at15480
theorem at15481p0 : part 15481 0 = true := by decide +kernel
theorem at15481p1 : part 15481 1 = true := by decide +kernel
theorem at15481p2 : part 15481 2 = true := by decide +kernel
theorem at15481p3 : part 15481 3 = true := by decide +kernel
theorem tested15481 : Done 15481 15482 := one (join at15481p0 at15481p1 at15481p2 at15481p3)
theorem at15482 : batch kept 15482 2 = true := by decide +kernel
theorem tested15482 : Done 15482 15484 := lane at15482
theorem at15484p0 : part 15484 0 = true := by decide +kernel
theorem at15484p1 : part 15484 1 = true := by decide +kernel
theorem at15484p2 : part 15484 2 = true := by decide +kernel
theorem at15484p3 : part 15484 3 = true := by decide +kernel
theorem tested15484 : Done 15484 15485 := one (join at15484p0 at15484p1 at15484p2 at15484p3)
theorem at15485 : job kept 15485 = true := by decide +kernel
theorem tested15485 : Done 15485 15486 := one at15485
theorem at15486p0 : part 15486 0 = true := by decide +kernel
theorem at15486p1 : part 15486 1 = true := by decide +kernel
theorem at15486p2 : part 15486 2 = true := by decide +kernel
theorem at15486p3 : part 15486 3 = true := by decide +kernel
theorem tested15486 : Done 15486 15487 := one (join at15486p0 at15486p1 at15486p2 at15486p3)
theorem at15487 : batch kept 15487 2 = true := by decide +kernel
theorem tested15487 : Done 15487 15489 := lane at15487
theorem at15489p0 : part 15489 0 = true := by decide +kernel
theorem at15489p1 : part 15489 1 = true := by decide +kernel
theorem at15489p2 : part 15489 2 = true := by decide +kernel
theorem at15489p3 : part 15489 3 = true := by decide +kernel
theorem tested15489 : Done 15489 15490 := one (join at15489p0 at15489p1 at15489p2 at15489p3)
theorem at15490p0 : part 15490 0 = true := by decide +kernel
theorem at15490p1 : part 15490 1 = true := by decide +kernel
theorem at15490p2 : part 15490 2 = true := by decide +kernel
theorem at15490p3 : part 15490 3 = true := by decide +kernel
theorem tested15490 : Done 15490 15491 := one (join at15490p0 at15490p1 at15490p2 at15490p3)
theorem at15491 : job kept 15491 = true := by decide +kernel
theorem tested15491 : Done 15491 15492 := one at15491
theorem at15492 : job kept 15492 = true := by decide +kernel
theorem tested15492 : Done 15492 15493 := one at15492
theorem at15493 : job kept 15493 = true := by decide +kernel
theorem tested15493 : Done 15493 15494 := one at15493
theorem at15494 : job kept 15494 = true := by decide +kernel
theorem tested15494 : Done 15494 15495 := one at15494
theorem at15495 : job kept 15495 = true := by decide +kernel
theorem tested15495 : Done 15495 15496 := one at15495
theorem at15496p0 : part 15496 0 = true := by decide +kernel
theorem at15496p1 : part 15496 1 = true := by decide +kernel
theorem at15496p2 : part 15496 2 = true := by decide +kernel
theorem at15496p3 : part 15496 3 = true := by decide +kernel
theorem tested15496 : Done 15496 15497 := one (join at15496p0 at15496p1 at15496p2 at15496p3)
theorem at15497 : job kept 15497 = true := by decide +kernel
theorem tested15497 : Done 15497 15498 := one at15497
theorem at15498 : job kept 15498 = true := by decide +kernel
theorem tested15498 : Done 15498 15499 := one at15498
theorem at15499 : job kept 15499 = true := by decide +kernel
theorem tested15499 : Done 15499 15500 := one at15499
theorem at15500 : job kept 15500 = true := by decide +kernel
theorem tested15500 : Done 15500 15501 := one at15500
theorem at15501 : job kept 15501 = true := by decide +kernel
theorem tested15501 : Done 15501 15502 := one at15501
theorem at15502 : job kept 15502 = true := by decide +kernel
theorem tested15502 : Done 15502 15503 := one at15502
theorem at15503 : job kept 15503 = true := by decide +kernel
theorem tested15503 : Done 15503 15504 := one at15503
theorem at15504p0 : part 15504 0 = true := by decide +kernel
theorem at15504p1 : part 15504 1 = true := by decide +kernel
theorem at15504p2 : part 15504 2 = true := by decide +kernel
theorem at15504p3 : part 15504 3 = true := by decide +kernel
theorem tested15504 : Done 15504 15505 := one (join at15504p0 at15504p1 at15504p2 at15504p3)
theorem at15505p0 : part 15505 0 = true := by decide +kernel
theorem at15505p1 : part 15505 1 = true := by decide +kernel
theorem at15505p2 : part 15505 2 = true := by decide +kernel
theorem at15505p3 : part 15505 3 = true := by decide +kernel
theorem tested15505 : Done 15505 15506 := one (join at15505p0 at15505p1 at15505p2 at15505p3)
theorem at15506 : job kept 15506 = true := by decide +kernel
theorem tested15506 : Done 15506 15507 := one at15506
theorem at15507 : job kept 15507 = true := by decide +kernel
theorem tested15507 : Done 15507 15508 := one at15507
theorem at15508p0 : part 15508 0 = true := by decide +kernel
theorem at15508p1 : part 15508 1 = true := by decide +kernel
theorem at15508p2 : part 15508 2 = true := by decide +kernel
theorem at15508p3 : part 15508 3 = true := by decide +kernel
theorem tested15508 : Done 15508 15509 := one (join at15508p0 at15508p1 at15508p2 at15508p3)
theorem at15509 : job kept 15509 = true := by decide +kernel
theorem tested15509 : Done 15509 15510 := one at15509
theorem at15510 : job kept 15510 = true := by decide +kernel
theorem tested15510 : Done 15510 15511 := one at15510
theorem at15511 : job kept 15511 = true := by decide +kernel
theorem tested15511 : Done 15511 15512 := one at15511
theorem at15512 : job kept 15512 = true := by decide +kernel
theorem tested15512 : Done 15512 15513 := one at15512
theorem at15513p0 : part 15513 0 = true := by decide +kernel
theorem at15513p1 : part 15513 1 = true := by decide +kernel
theorem at15513p2 : part 15513 2 = true := by decide +kernel
theorem at15513p3 : part 15513 3 = true := by decide +kernel
theorem tested15513 : Done 15513 15514 := one (join at15513p0 at15513p1 at15513p2 at15513p3)
theorem at15514p0 : part 15514 0 = true := by decide +kernel
theorem at15514p1 : part 15514 1 = true := by decide +kernel
theorem at15514p2 : part 15514 2 = true := by decide +kernel
theorem at15514p3 : part 15514 3 = true := by decide +kernel
theorem tested15514 : Done 15514 15515 := one (join at15514p0 at15514p1 at15514p2 at15514p3)
theorem at15515 : job kept 15515 = true := by decide +kernel
theorem tested15515 : Done 15515 15516 := one at15515
theorem at15516 : job kept 15516 = true := by decide +kernel
theorem tested15516 : Done 15516 15517 := one at15516
theorem at15517 : batch kept 15517 2 = true := by decide +kernel
theorem tested15517 : Done 15517 15519 := lane at15517
theorem at15519 : job kept 15519 = true := by decide +kernel
theorem tested15519 : Done 15519 15520 := one at15519
theorem at15520p0 : part 15520 0 = true := by decide +kernel
theorem at15520p1 : part 15520 1 = true := by decide +kernel
theorem at15520p2 : part 15520 2 = true := by decide +kernel
theorem at15520p3 : part 15520 3 = true := by decide +kernel
theorem tested15520 : Done 15520 15521 := one (join at15520p0 at15520p1 at15520p2 at15520p3)
theorem at15521 : job kept 15521 = true := by decide +kernel
theorem tested15521 : Done 15521 15522 := one at15521
theorem at15522 : job kept 15522 = true := by decide +kernel
theorem tested15522 : Done 15522 15523 := one at15522
theorem at15523 : job kept 15523 = true := by decide +kernel
theorem tested15523 : Done 15523 15524 := one at15523
theorem at15524 : job kept 15524 = true := by decide +kernel
theorem tested15524 : Done 15524 15525 := one at15524
theorem at15525 : job kept 15525 = true := by decide +kernel
theorem tested15525 : Done 15525 15526 := one at15525
theorem at15526p0 : part 15526 0 = true := by decide +kernel
theorem at15526p1 : part 15526 1 = true := by decide +kernel
theorem at15526p2 : part 15526 2 = true := by decide +kernel
theorem at15526p3 : part 15526 3 = true := by decide +kernel
theorem tested15526 : Done 15526 15527 := one (join at15526p0 at15526p1 at15526p2 at15526p3)
theorem at15527 : job kept 15527 = true := by decide +kernel
theorem tested15527 : Done 15527 15528 := one at15527
theorem at15528 : job kept 15528 = true := by decide +kernel
theorem tested15528 : Done 15528 15529 := one at15528
theorem at15529p0 : part 15529 0 = true := by decide +kernel
theorem at15529p1 : part 15529 1 = true := by decide +kernel
theorem at15529p2 : part 15529 2 = true := by decide +kernel
theorem at15529p3 : part 15529 3 = true := by decide +kernel
theorem tested15529 : Done 15529 15530 := one (join at15529p0 at15529p1 at15529p2 at15529p3)
theorem at15530 : job kept 15530 = true := by decide +kernel
theorem tested15530 : Done 15530 15531 := one at15530
theorem at15531 : job kept 15531 = true := by decide +kernel
theorem tested15531 : Done 15531 15532 := one at15531
theorem at15532p0 : part 15532 0 = true := by decide +kernel
theorem at15532p1 : part 15532 1 = true := by decide +kernel
theorem at15532p2 : part 15532 2 = true := by decide +kernel
theorem at15532p3 : part 15532 3 = true := by decide +kernel
theorem tested15532 : Done 15532 15533 := one (join at15532p0 at15532p1 at15532p2 at15532p3)
theorem at15533 : job kept 15533 = true := by decide +kernel
theorem tested15533 : Done 15533 15534 := one at15533
theorem at15534 : job kept 15534 = true := by decide +kernel
theorem tested15534 : Done 15534 15535 := one at15534
theorem at15535 : job kept 15535 = true := by decide +kernel
theorem tested15535 : Done 15535 15536 := one at15535
theorem at15536 : job kept 15536 = true := by decide +kernel
theorem tested15536 : Done 15536 15537 := one at15536
theorem at15537 : job kept 15537 = true := by decide +kernel
theorem tested15537 : Done 15537 15538 := one at15537
theorem at15538 : job kept 15538 = true := by decide +kernel
theorem tested15538 : Done 15538 15539 := one at15538
theorem at15539 : job kept 15539 = true := by decide +kernel
theorem tested15539 : Done 15539 15540 := one at15539
theorem at15540p0 : part 15540 0 = true := by decide +kernel
theorem at15540p1 : part 15540 1 = true := by decide +kernel
theorem at15540p2 : part 15540 2 = true := by decide +kernel
theorem at15540p3 : part 15540 3 = true := by decide +kernel
theorem tested15540 : Done 15540 15541 := one (join at15540p0 at15540p1 at15540p2 at15540p3)
theorem at15541 : job kept 15541 = true := by decide +kernel
theorem tested15541 : Done 15541 15542 := one at15541
theorem at15542 : batch kept 15542 2 = true := by decide +kernel
theorem tested15542 : Done 15542 15544 := lane at15542
theorem at15544p0 : part 15544 0 = true := by decide +kernel
theorem at15544p1 : part 15544 1 = true := by decide +kernel
theorem at15544p2 : part 15544 2 = true := by decide +kernel
theorem at15544p3 : part 15544 3 = true := by decide +kernel
theorem tested15544 : Done 15544 15545 := one (join at15544p0 at15544p1 at15544p2 at15544p3)
theorem at15545 : job kept 15545 = true := by decide +kernel
theorem tested15545 : Done 15545 15546 := one at15545
theorem at15546 : job kept 15546 = true := by decide +kernel
theorem tested15546 : Done 15546 15547 := one at15546
theorem at15547 : job kept 15547 = true := by decide +kernel
theorem tested15547 : Done 15547 15548 := one at15547
theorem at15548 : job kept 15548 = true := by decide +kernel
theorem tested15548 : Done 15548 15549 := one at15548
theorem at15549 : job kept 15549 = true := by decide +kernel
theorem tested15549 : Done 15549 15550 := one at15549
theorem at15550 : job kept 15550 = true := by decide +kernel
theorem tested15550 : Done 15550 15551 := one at15550
theorem at15551 : job kept 15551 = true := by decide +kernel
theorem tested15551 : Done 15551 15552 := one at15551
theorem at15552 : job kept 15552 = true := by decide +kernel
theorem tested15552 : Done 15552 15553 := one at15552
theorem at15553p0 : part 15553 0 = true := by decide +kernel
theorem at15553p1 : part 15553 1 = true := by decide +kernel
theorem at15553p2 : part 15553 2 = true := by decide +kernel
theorem at15553p3 : part 15553 3 = true := by decide +kernel
theorem tested15553 : Done 15553 15554 := one (join at15553p0 at15553p1 at15553p2 at15553p3)
theorem at15554 : job kept 15554 = true := by decide +kernel
theorem tested15554 : Done 15554 15555 := one at15554
theorem at15555 : job kept 15555 = true := by decide +kernel
theorem tested15555 : Done 15555 15556 := one at15555
theorem at15556p0 : part 15556 0 = true := by decide +kernel
theorem at15556p1 : part 15556 1 = true := by decide +kernel
theorem at15556p2 : part 15556 2 = true := by decide +kernel
theorem at15556p3 : part 15556 3 = true := by decide +kernel
theorem tested15556 : Done 15556 15557 := one (join at15556p0 at15556p1 at15556p2 at15556p3)
theorem at15557 : batch kept 15557 2 = true := by decide +kernel
theorem tested15557 : Done 15557 15559 := lane at15557
theorem at15559 : job kept 15559 = true := by decide +kernel
theorem tested15559 : Done 15559 15560 := one at15559
theorem at15560 : job kept 15560 = true := by decide +kernel
theorem tested15560 : Done 15560 15561 := one at15560
theorem at15561p0 : part 15561 0 = true := by decide +kernel
theorem at15561p1 : part 15561 1 = true := by decide +kernel
theorem at15561p2 : part 15561 2 = true := by decide +kernel
theorem at15561p3 : part 15561 3 = true := by decide +kernel
theorem tested15561 : Done 15561 15562 := one (join at15561p0 at15561p1 at15561p2 at15561p3)
theorem at15562 : job kept 15562 = true := by decide +kernel
theorem tested15562 : Done 15562 15563 := one at15562
theorem at15563 : job kept 15563 = true := by decide +kernel
theorem tested15563 : Done 15563 15564 := one at15563
theorem at15564 : job kept 15564 = true := by decide +kernel
theorem tested15564 : Done 15564 15565 := one at15564
theorem at15565 : job kept 15565 = true := by decide +kernel
theorem tested15565 : Done 15565 15566 := one at15565
theorem at15566 : job kept 15566 = true := by decide +kernel
theorem tested15566 : Done 15566 15567 := one at15566
theorem at15567 : job kept 15567 = true := by decide +kernel
theorem tested15567 : Done 15567 15568 := one at15567
theorem at15568 : job kept 15568 = true := by decide +kernel
theorem tested15568 : Done 15568 15569 := one at15568
theorem at15569 : job kept 15569 = true := by decide +kernel
theorem tested15569 : Done 15569 15570 := one at15569
theorem at15570 : job kept 15570 = true := by decide +kernel
theorem tested15570 : Done 15570 15571 := one at15570
theorem at15571 : job kept 15571 = true := by decide +kernel
theorem tested15571 : Done 15571 15572 := one at15571
theorem at15572 : batch kept 15572 2 = true := by decide +kernel
theorem tested15572 : Done 15572 15574 := lane at15572
theorem at15574p0 : part 15574 0 = true := by decide +kernel
theorem at15574p1 : part 15574 1 = true := by decide +kernel
theorem at15574p2 : part 15574 2 = true := by decide +kernel
theorem at15574p3 : part 15574 3 = true := by decide +kernel
theorem tested15574 : Done 15574 15575 := one (join at15574p0 at15574p1 at15574p2 at15574p3)
theorem at15575 : job kept 15575 = true := by decide +kernel
theorem tested15575 : Done 15575 15576 := one at15575
theorem at15576p0 : part 15576 0 = true := by decide +kernel
theorem at15576p1 : part 15576 1 = true := by decide +kernel
theorem at15576p2 : part 15576 2 = true := by decide +kernel
theorem at15576p3 : part 15576 3 = true := by decide +kernel
theorem tested15576 : Done 15576 15577 := one (join at15576p0 at15576p1 at15576p2 at15576p3)
theorem at15577p0 : part 15577 0 = true := by decide +kernel
theorem at15577p1 : part 15577 1 = true := by decide +kernel
theorem at15577p2 : part 15577 2 = true := by decide +kernel
theorem at15577p3 : part 15577 3 = true := by decide +kernel
theorem tested15577 : Done 15577 15578 := one (join at15577p0 at15577p1 at15577p2 at15577p3)
theorem at15578 : batch kept 15578 2 = true := by decide +kernel
theorem tested15578 : Done 15578 15580 := lane at15578
theorem at15580p0 : part 15580 0 = true := by decide +kernel
theorem at15580p1 : part 15580 1 = true := by decide +kernel
theorem at15580p2 : part 15580 2 = true := by decide +kernel
theorem at15580p3 : part 15580 3 = true := by decide +kernel
theorem tested15580 : Done 15580 15581 := one (join at15580p0 at15580p1 at15580p2 at15580p3)
theorem at15581 : batch kept 15581 2 = true := by decide +kernel
theorem tested15581 : Done 15581 15583 := lane at15581
theorem at15583 : job kept 15583 = true := by decide +kernel
theorem tested15583 : Done 15583 15584 := one at15583
theorem at15584 : job kept 15584 = true := by decide +kernel
theorem tested15584 : Done 15584 15585 := one at15584
theorem at15585p0 : part 15585 0 = true := by decide +kernel
theorem at15585p1 : part 15585 1 = true := by decide +kernel
theorem at15585p2 : part 15585 2 = true := by decide +kernel
theorem at15585p3 : part 15585 3 = true := by decide +kernel
theorem tested15585 : Done 15585 15586 := one (join at15585p0 at15585p1 at15585p2 at15585p3)
theorem at15586p0 : part 15586 0 = true := by decide +kernel
theorem at15586p1 : part 15586 1 = true := by decide +kernel
theorem at15586p2 : part 15586 2 = true := by decide +kernel
theorem at15586p3 : part 15586 3 = true := by decide +kernel
theorem tested15586 : Done 15586 15587 := one (join at15586p0 at15586p1 at15586p2 at15586p3)
theorem at15587 : job kept 15587 = true := by decide +kernel
theorem tested15587 : Done 15587 15588 := one at15587
theorem at15588 : job kept 15588 = true := by decide +kernel
theorem tested15588 : Done 15588 15589 := one at15588
theorem at15589 : job kept 15589 = true := by decide +kernel
theorem tested15589 : Done 15589 15590 := one at15589
theorem at15590 : job kept 15590 = true := by decide +kernel
theorem tested15590 : Done 15590 15591 := one at15590
theorem at15591 : job kept 15591 = true := by decide +kernel
theorem tested15591 : Done 15591 15592 := one at15591
theorem at15592 : job kept 15592 = true := by decide +kernel
theorem tested15592 : Done 15592 15593 := one at15592
theorem at15593 : job kept 15593 = true := by decide +kernel
theorem tested15593 : Done 15593 15594 := one at15593
theorem at15594 : job kept 15594 = true := by decide +kernel
theorem tested15594 : Done 15594 15595 := one at15594
theorem at15595 : job kept 15595 = true := by decide +kernel
theorem tested15595 : Done 15595 15596 := one at15595
theorem at15596 : job kept 15596 = true := by decide +kernel
theorem tested15596 : Done 15596 15597 := one at15596
theorem at15597 : job kept 15597 = true := by decide +kernel
theorem tested15597 : Done 15597 15598 := one at15597
theorem at15598 : job kept 15598 = true := by decide +kernel
theorem tested15598 : Done 15598 15599 := one at15598
theorem at15599 : job kept 15599 = true := by decide +kernel
theorem tested15599 : Done 15599 15600 := one at15599
theorem at15600 : job kept 15600 = true := by decide +kernel
theorem tested15600 : Done 15600 15601 := one at15600
theorem at15601p0 : part 15601 0 = true := by decide +kernel
theorem at15601p1 : part 15601 1 = true := by decide +kernel
theorem at15601p2 : part 15601 2 = true := by decide +kernel
theorem at15601p3 : part 15601 3 = true := by decide +kernel
theorem tested15601 : Done 15601 15602 := one (join at15601p0 at15601p1 at15601p2 at15601p3)
theorem at15602 : batch kept 15602 2 = true := by decide +kernel
theorem tested15602 : Done 15602 15604 := lane at15602
theorem at15604p0 : part 15604 0 = true := by decide +kernel
theorem at15604p1 : part 15604 1 = true := by decide +kernel
theorem at15604p2 : part 15604 2 = true := by decide +kernel
theorem at15604p3 : part 15604 3 = true := by decide +kernel
theorem tested15604 : Done 15604 15605 := one (join at15604p0 at15604p1 at15604p2 at15604p3)
theorem at15605 : job kept 15605 = true := by decide +kernel
theorem tested15605 : Done 15605 15606 := one at15605
theorem at15606 : job kept 15606 = true := by decide +kernel
theorem tested15606 : Done 15606 15607 := one at15606
theorem at15607 : batch kept 15607 2 = true := by decide +kernel
theorem tested15607 : Done 15607 15609 := lane at15607
theorem at15609p0 : part 15609 0 = true := by decide +kernel
theorem at15609p1 : part 15609 1 = true := by decide +kernel
theorem at15609p2 : part 15609 2 = true := by decide +kernel
theorem at15609p3 : part 15609 3 = true := by decide +kernel
theorem tested15609 : Done 15609 15610 := one (join at15609p0 at15609p1 at15609p2 at15609p3)
theorem at15610 : job kept 15610 = true := by decide +kernel
theorem tested15610 : Done 15610 15611 := one at15610
theorem at15611 : job kept 15611 = true := by decide +kernel
theorem tested15611 : Done 15611 15612 := one at15611
theorem at15612 : job kept 15612 = true := by decide +kernel
theorem tested15612 : Done 15612 15613 := one at15612
theorem at15613 : job kept 15613 = true := by decide +kernel
theorem tested15613 : Done 15613 15614 := one at15613
theorem at15614 : batch kept 15614 2 = true := by decide +kernel
theorem tested15614 : Done 15614 15616 := lane at15614
theorem at15616p0 : part 15616 0 = true := by decide +kernel
theorem at15616p1 : part 15616 1 = true := by decide +kernel
theorem at15616p2 : part 15616 2 = true := by decide +kernel
theorem at15616p3 : part 15616 3 = true := by decide +kernel
theorem tested15616 : Done 15616 15617 := one (join at15616p0 at15616p1 at15616p2 at15616p3)
theorem at15617 : job kept 15617 = true := by decide +kernel
theorem tested15617 : Done 15617 15618 := one at15617
theorem at15618 : job kept 15618 = true := by decide +kernel
theorem tested15618 : Done 15618 15619 := one at15618
theorem at15619 : job kept 15619 = true := by decide +kernel
theorem tested15619 : Done 15619 15620 := one at15619
theorem at15620 : job kept 15620 = true := by decide +kernel
theorem tested15620 : Done 15620 15621 := one at15620
theorem at15621 : job kept 15621 = true := by decide +kernel
theorem tested15621 : Done 15621 15622 := one at15621
theorem at15622 : job kept 15622 = true := by decide +kernel
theorem tested15622 : Done 15622 15623 := one at15622
theorem at15623 : job kept 15623 = true := by decide +kernel
theorem tested15623 : Done 15623 15624 := one at15623
theorem at15624 : job kept 15624 = true := by decide +kernel
theorem tested15624 : Done 15624 15625 := one at15624
theorem at15625p0 : part 15625 0 = true := by decide +kernel
theorem at15625p1 : part 15625 1 = true := by decide +kernel
theorem at15625p2 : part 15625 2 = true := by decide +kernel
theorem at15625p3 : part 15625 3 = true := by decide +kernel
theorem tested15625 : Done 15625 15626 := one (join at15625p0 at15625p1 at15625p2 at15625p3)

theorem page15458 : Done 15458 15626 :=
  (pair (pair (pair (pair (pair (pair (pair tested15458 tested15459) (pair tested15460 tested15461)) (pair (pair tested15462 tested15463) (pair tested15464 (pair tested15465 tested15466)))) (pair (pair (pair tested15467 tested15468) (pair tested15469 (pair tested15470 tested15471))) (pair (pair tested15472 tested15473) (pair tested15474 (pair tested15475 tested15476))))) (pair (pair (pair (pair tested15477 tested15478) (pair tested15479 (pair tested15480 tested15481))) (pair (pair tested15482 tested15484) (pair tested15485 (pair tested15486 tested15487)))) (pair (pair (pair tested15489 tested15490) (pair tested15491 (pair tested15492 tested15493))) (pair (pair tested15494 tested15495) (pair tested15496 (pair tested15497 tested15498)))))) (pair (pair (pair (pair (pair tested15499 tested15500) (pair tested15501 tested15502)) (pair (pair tested15503 tested15504) (pair tested15505 (pair tested15506 tested15507)))) (pair (pair (pair tested15508 tested15509) (pair tested15510 (pair tested15511 tested15512))) (pair (pair tested15513 tested15514) (pair tested15515 (pair tested15516 tested15517))))) (pair (pair (pair (pair tested15519 tested15520) (pair tested15521 (pair tested15522 tested15523))) (pair (pair tested15524 tested15525) (pair tested15526 (pair tested15527 tested15528)))) (pair (pair (pair tested15529 tested15530) (pair tested15531 (pair tested15532 tested15533))) (pair (pair tested15534 tested15535) (pair tested15536 (pair tested15537 tested15538))))))) (pair (pair (pair (pair (pair (pair tested15539 tested15540) (pair tested15541 tested15542)) (pair (pair tested15544 tested15545) (pair tested15546 (pair tested15547 tested15548)))) (pair (pair (pair tested15549 tested15550) (pair tested15551 (pair tested15552 tested15553))) (pair (pair tested15554 tested15555) (pair tested15556 (pair tested15557 tested15559))))) (pair (pair (pair (pair tested15560 tested15561) (pair tested15562 (pair tested15563 tested15564))) (pair (pair tested15565 tested15566) (pair tested15567 (pair tested15568 tested15569)))) (pair (pair (pair tested15570 tested15571) (pair tested15572 (pair tested15574 tested15575))) (pair (pair tested15576 tested15577) (pair tested15578 (pair tested15580 tested15581)))))) (pair (pair (pair (pair (pair tested15583 tested15584) (pair tested15585 (pair tested15586 tested15587))) (pair (pair tested15588 tested15589) (pair tested15590 (pair tested15591 tested15592)))) (pair (pair (pair tested15593 tested15594) (pair tested15595 (pair tested15596 tested15597))) (pair (pair tested15598 tested15599) (pair tested15600 (pair tested15601 tested15602))))) (pair (pair (pair (pair tested15604 tested15605) (pair tested15606 (pair tested15607 tested15609))) (pair (pair tested15610 tested15611) (pair tested15612 (pair tested15613 tested15614)))) (pair (pair (pair tested15616 tested15617) (pair tested15618 (pair tested15619 tested15620))) (pair (pair tested15621 tested15622) (pair tested15623 (pair tested15624 tested15625))))))))

end A366724.Junco
#print axioms A366724.Junco.page15458
