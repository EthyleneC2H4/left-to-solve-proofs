import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at78402 : batch kept 78402 2 = true := by decide +kernel
theorem tested78402 : Done 78402 78404 := lane at78402
theorem at78404 : batch kept 78404 2 = true := by decide +kernel
theorem tested78404 : Done 78404 78406 := lane at78404
theorem at78406 : job kept 78406 = true := by decide +kernel
theorem tested78406 : Done 78406 78407 := one at78406
theorem at78407 : batch kept 78407 2 = true := by decide +kernel
theorem tested78407 : Done 78407 78409 := lane at78407
theorem at78409p0 : part 78409 0 = true := by decide +kernel
theorem at78409p1 : part 78409 1 = true := by decide +kernel
theorem at78409p2 : part 78409 2 = true := by decide +kernel
theorem at78409p3 : part 78409 3 = true := by decide +kernel
theorem tested78409 : Done 78409 78410 := one (join at78409p0 at78409p1 at78409p2 at78409p3)
theorem at78410 : batch kept 78410 2 = true := by decide +kernel
theorem tested78410 : Done 78410 78412 := lane at78410
theorem at78412 : batch kept 78412 2 = true := by decide +kernel
theorem tested78412 : Done 78412 78414 := lane at78412
theorem at78414 : job kept 78414 = true := by decide +kernel
theorem tested78414 : Done 78414 78415 := one at78414
theorem at78415 : job kept 78415 = true := by decide +kernel
theorem tested78415 : Done 78415 78416 := one at78415
theorem at78416 : batch kept 78416 2 = true := by decide +kernel
theorem tested78416 : Done 78416 78418 := lane at78416
theorem at78418 : batch kept 78418 2 = true := by decide +kernel
theorem tested78418 : Done 78418 78420 := lane at78418
theorem at78420 : job kept 78420 = true := by decide +kernel
theorem tested78420 : Done 78420 78421 := one at78420
theorem at78421 : batch kept 78421 3 = true := by decide +kernel
theorem tested78421 : Done 78421 78424 := lane at78421
theorem at78424 : job kept 78424 = true := by decide +kernel
theorem tested78424 : Done 78424 78425 := one at78424
theorem at78425 : batch kept 78425 2 = true := by decide +kernel
theorem tested78425 : Done 78425 78427 := lane at78425
theorem at78427 : batch kept 78427 2 = true := by decide +kernel
theorem tested78427 : Done 78427 78429 := lane at78427
theorem at78429 : job kept 78429 = true := by decide +kernel
theorem tested78429 : Done 78429 78430 := one at78429
theorem at78430 : job kept 78430 = true := by decide +kernel
theorem tested78430 : Done 78430 78431 := one at78430
theorem at78431 : batch kept 78431 2 = true := by decide +kernel
theorem tested78431 : Done 78431 78433 := lane at78431
theorem at78433 : job kept 78433 = true := by decide +kernel
theorem tested78433 : Done 78433 78434 := one at78433
theorem at78434 : batch kept 78434 2 = true := by decide +kernel
theorem tested78434 : Done 78434 78436 := lane at78434
theorem at78436p0 : part 78436 0 = true := by decide +kernel
theorem at78436p1 : part 78436 1 = true := by decide +kernel
theorem at78436p2 : part 78436 2 = true := by decide +kernel
theorem at78436p3 : part 78436 3 = true := by decide +kernel
theorem tested78436 : Done 78436 78437 := one (join at78436p0 at78436p1 at78436p2 at78436p3)
theorem at78437 : batch kept 78437 3 = true := by decide +kernel
theorem tested78437 : Done 78437 78440 := lane at78437
theorem at78440 : job kept 78440 = true := by decide +kernel
theorem tested78440 : Done 78440 78441 := one at78440
theorem at78441p0 : part 78441 0 = true := by decide +kernel
theorem at78441p1 : part 78441 1 = true := by decide +kernel
theorem at78441p2 : part 78441 2 = true := by decide +kernel
theorem at78441p3 : part 78441 3 = true := by decide +kernel
theorem tested78441 : Done 78441 78442 := one (join at78441p0 at78441p1 at78441p2 at78441p3)
theorem at78442 : batch kept 78442 2 = true := by decide +kernel
theorem tested78442 : Done 78442 78444 := lane at78442
theorem at78444 : job kept 78444 = true := by decide +kernel
theorem tested78444 : Done 78444 78445 := one at78444
theorem at78445 : batch kept 78445 3 = true := by decide +kernel
theorem tested78445 : Done 78445 78448 := lane at78445
theorem at78448 : job kept 78448 = true := by decide +kernel
theorem tested78448 : Done 78448 78449 := one at78448
theorem at78449 : job kept 78449 = true := by decide +kernel
theorem tested78449 : Done 78449 78450 := one at78449
theorem at78450 : job kept 78450 = true := by decide +kernel
theorem tested78450 : Done 78450 78451 := one at78450
theorem at78451 : job kept 78451 = true := by decide +kernel
theorem tested78451 : Done 78451 78452 := one at78451
theorem at78452 : batch kept 78452 2 = true := by decide +kernel
theorem tested78452 : Done 78452 78454 := lane at78452
theorem at78454 : job kept 78454 = true := by decide +kernel
theorem tested78454 : Done 78454 78455 := one at78454
theorem at78455 : batch kept 78455 2 = true := by decide +kernel
theorem tested78455 : Done 78455 78457 := lane at78455
theorem at78457 : job kept 78457 = true := by decide +kernel
theorem tested78457 : Done 78457 78458 := one at78457
theorem at78458 : batch kept 78458 2 = true := by decide +kernel
theorem tested78458 : Done 78458 78460 := lane at78458
theorem at78460 : job kept 78460 = true := by decide +kernel
theorem tested78460 : Done 78460 78461 := one at78460
theorem at78461 : batch kept 78461 3 = true := by decide +kernel
theorem tested78461 : Done 78461 78464 := lane at78461
theorem at78464 : job kept 78464 = true := by decide +kernel
theorem tested78464 : Done 78464 78465 := one at78464
theorem at78465 : job kept 78465 = true := by decide +kernel
theorem tested78465 : Done 78465 78466 := one at78465
theorem at78466 : job kept 78466 = true := by decide +kernel
theorem tested78466 : Done 78466 78467 := one at78466
theorem at78467 : batch kept 78467 2 = true := by decide +kernel
theorem tested78467 : Done 78467 78469 := lane at78467
theorem at78469 : job kept 78469 = true := by decide +kernel
theorem tested78469 : Done 78469 78470 := one at78469
theorem at78470 : batch kept 78470 2 = true := by decide +kernel
theorem tested78470 : Done 78470 78472 := lane at78470
theorem at78472 : job kept 78472 = true := by decide +kernel
theorem tested78472 : Done 78472 78473 := one at78472
theorem at78473 : batch kept 78473 2 = true := by decide +kernel
theorem tested78473 : Done 78473 78475 := lane at78473
theorem at78475 : batch kept 78475 2 = true := by decide +kernel
theorem tested78475 : Done 78475 78477 := lane at78475
theorem at78477 : job kept 78477 = true := by decide +kernel
theorem tested78477 : Done 78477 78478 := one at78477
theorem at78478 : job kept 78478 = true := by decide +kernel
theorem tested78478 : Done 78478 78479 := one at78478
theorem at78479 : batch kept 78479 2 = true := by decide +kernel
theorem tested78479 : Done 78479 78481 := lane at78479
theorem at78481p0 : part 78481 0 = true := by decide +kernel
theorem at78481p1 : part 78481 1 = true := by decide +kernel
theorem at78481p2 : part 78481 2 = true := by decide +kernel
theorem at78481p3 : part 78481 3 = true := by decide +kernel
theorem tested78481 : Done 78481 78482 := one (join at78481p0 at78481p1 at78481p2 at78481p3)
theorem at78482 : batch kept 78482 2 = true := by decide +kernel
theorem tested78482 : Done 78482 78484 := lane at78482
theorem at78484 : job kept 78484 = true := by decide +kernel
theorem tested78484 : Done 78484 78485 := one at78484
theorem at78485 : job kept 78485 = true := by decide +kernel
theorem tested78485 : Done 78485 78486 := one at78485
theorem at78486 : job kept 78486 = true := by decide +kernel
theorem tested78486 : Done 78486 78487 := one at78486
theorem at78487 : batch kept 78487 2 = true := by decide +kernel
theorem tested78487 : Done 78487 78489 := lane at78487
theorem at78489 : job kept 78489 = true := by decide +kernel
theorem tested78489 : Done 78489 78490 := one at78489
theorem at78490 : job kept 78490 = true := by decide +kernel
theorem tested78490 : Done 78490 78491 := one at78490
theorem at78491 : batch kept 78491 2 = true := by decide +kernel
theorem tested78491 : Done 78491 78493 := lane at78491
theorem at78493 : batch kept 78493 3 = true := by decide +kernel
theorem tested78493 : Done 78493 78496 := lane at78493
theorem at78496 : job kept 78496 = true := by decide +kernel
theorem tested78496 : Done 78496 78497 := one at78496
theorem at78497 : batch kept 78497 2 = true := by decide +kernel
theorem tested78497 : Done 78497 78499 := lane at78497
theorem at78499 : job kept 78499 = true := by decide +kernel
theorem tested78499 : Done 78499 78500 := one at78499
theorem at78500 : batch kept 78500 2 = true := by decide +kernel
theorem tested78500 : Done 78500 78502 := lane at78500
theorem at78502 : batch kept 78502 2 = true := by decide +kernel
theorem tested78502 : Done 78502 78504 := lane at78502
theorem at78504 : job kept 78504 = true := by decide +kernel
theorem tested78504 : Done 78504 78505 := one at78504
theorem at78505 : job kept 78505 = true := by decide +kernel
theorem tested78505 : Done 78505 78506 := one at78505
theorem at78506 : batch kept 78506 2 = true := by decide +kernel
theorem tested78506 : Done 78506 78508 := lane at78506
theorem at78508 : batch kept 78508 2 = true := by decide +kernel
theorem tested78508 : Done 78508 78510 := lane at78508
theorem at78510 : job kept 78510 = true := by decide +kernel
theorem tested78510 : Done 78510 78511 := one at78510
theorem at78511 : job kept 78511 = true := by decide +kernel
theorem tested78511 : Done 78511 78512 := one at78511
theorem at78512 : job kept 78512 = true := by decide +kernel
theorem tested78512 : Done 78512 78513 := one at78512
theorem at78513 : job kept 78513 = true := by decide +kernel
theorem tested78513 : Done 78513 78514 := one at78513
theorem at78514 : job kept 78514 = true := by decide +kernel
theorem tested78514 : Done 78514 78515 := one at78514
theorem at78515 : batch kept 78515 2 = true := by decide +kernel
theorem tested78515 : Done 78515 78517 := lane at78515
theorem at78517 : batch kept 78517 3 = true := by decide +kernel
theorem tested78517 : Done 78517 78520 := lane at78517
theorem at78520 : job kept 78520 = true := by decide +kernel
theorem tested78520 : Done 78520 78521 := one at78520
theorem at78521 : batch kept 78521 2 = true := by decide +kernel
theorem tested78521 : Done 78521 78523 := lane at78521
theorem at78523 : batch kept 78523 3 = true := by decide +kernel
theorem tested78523 : Done 78523 78526 := lane at78523
theorem at78526 : job kept 78526 = true := by decide +kernel
theorem tested78526 : Done 78526 78527 := one at78526
theorem at78527 : batch kept 78527 2 = true := by decide +kernel
theorem tested78527 : Done 78527 78529 := lane at78527
theorem at78529p0 : part 78529 0 = true := by decide +kernel
theorem at78529p1 : part 78529 1 = true := by decide +kernel
theorem at78529p2 : part 78529 2 = true := by decide +kernel
theorem at78529p3 : part 78529 3 = true := by decide +kernel
theorem tested78529 : Done 78529 78530 := one (join at78529p0 at78529p1 at78529p2 at78529p3)
theorem at78530 : batch kept 78530 2 = true := by decide +kernel
theorem tested78530 : Done 78530 78532 := lane at78530
theorem at78532 : job kept 78532 = true := by decide +kernel
theorem tested78532 : Done 78532 78533 := one at78532
theorem at78533 : batch kept 78533 2 = true := by decide +kernel
theorem tested78533 : Done 78533 78535 := lane at78533
theorem at78535 : batch kept 78535 2 = true := by decide +kernel
theorem tested78535 : Done 78535 78537 := lane at78535
theorem at78537 : job kept 78537 = true := by decide +kernel
theorem tested78537 : Done 78537 78538 := one at78537
theorem at78538 : batch kept 78538 2 = true := by decide +kernel
theorem tested78538 : Done 78538 78540 := lane at78538
theorem at78540 : job kept 78540 = true := by decide +kernel
theorem tested78540 : Done 78540 78541 := one at78540
theorem at78541 : job kept 78541 = true := by decide +kernel
theorem tested78541 : Done 78541 78542 := one at78541
theorem at78542 : batch kept 78542 2 = true := by decide +kernel
theorem tested78542 : Done 78542 78544 := lane at78542
theorem at78544 : job kept 78544 = true := by decide +kernel
theorem tested78544 : Done 78544 78545 := one at78544
theorem at78545 : job kept 78545 = true := by decide +kernel
theorem tested78545 : Done 78545 78546 := one at78545
theorem at78546 : job kept 78546 = true := by decide +kernel
theorem tested78546 : Done 78546 78547 := one at78546
theorem at78547 : batch kept 78547 2 = true := by decide +kernel
theorem tested78547 : Done 78547 78549 := lane at78547
theorem at78549 : job kept 78549 = true := by decide +kernel
theorem tested78549 : Done 78549 78550 := one at78549
theorem at78550 : batch kept 78550 2 = true := by decide +kernel
theorem tested78550 : Done 78550 78552 := lane at78550
theorem at78552 : job kept 78552 = true := by decide +kernel
theorem tested78552 : Done 78552 78553 := one at78552
theorem at78553 : job kept 78553 = true := by decide +kernel
theorem tested78553 : Done 78553 78554 := one at78553
theorem at78554 : batch kept 78554 2 = true := by decide +kernel
theorem tested78554 : Done 78554 78556 := lane at78554
theorem at78556p0 : part 78556 0 = true := by decide +kernel
theorem at78556p1 : part 78556 1 = true := by decide +kernel
theorem at78556p2 : part 78556 2 = true := by decide +kernel
theorem at78556p3 : part 78556 3 = true := by decide +kernel
theorem tested78556 : Done 78556 78557 := one (join at78556p0 at78556p1 at78556p2 at78556p3)
theorem at78557 : batch kept 78557 3 = true := by decide +kernel
theorem tested78557 : Done 78557 78560 := lane at78557
theorem at78560 : job kept 78560 = true := by decide +kernel
theorem tested78560 : Done 78560 78561 := one at78560
theorem at78561 : job kept 78561 = true := by decide +kernel
theorem tested78561 : Done 78561 78562 := one at78561
theorem at78562 : batch kept 78562 2 = true := by decide +kernel
theorem tested78562 : Done 78562 78564 := lane at78562
theorem at78564 : job kept 78564 = true := by decide +kernel
theorem tested78564 : Done 78564 78565 := one at78564
theorem at78565 : batch kept 78565 3 = true := by decide +kernel
theorem tested78565 : Done 78565 78568 := lane at78565
theorem at78568 : job kept 78568 = true := by decide +kernel
theorem tested78568 : Done 78568 78569 := one at78568
theorem at78569 : job kept 78569 = true := by decide +kernel
theorem tested78569 : Done 78569 78570 := one at78569
theorem at78570 : job kept 78570 = true := by decide +kernel
theorem tested78570 : Done 78570 78571 := one at78570
theorem at78571 : batch kept 78571 3 = true := by decide +kernel
theorem tested78571 : Done 78571 78574 := lane at78571
theorem at78574 : job kept 78574 = true := by decide +kernel
theorem tested78574 : Done 78574 78575 := one at78574
theorem at78575 : job kept 78575 = true := by decide +kernel
theorem tested78575 : Done 78575 78576 := one at78575
theorem at78576 : job kept 78576 = true := by decide +kernel
theorem tested78576 : Done 78576 78577 := one at78576
theorem at78577 : job kept 78577 = true := by decide +kernel
theorem tested78577 : Done 78577 78578 := one at78577
theorem at78578 : batch kept 78578 2 = true := by decide +kernel
theorem tested78578 : Done 78578 78580 := lane at78578
theorem at78580 : job kept 78580 = true := by decide +kernel
theorem tested78580 : Done 78580 78581 := one at78580
theorem at78581 : batch kept 78581 3 = true := by decide +kernel
theorem tested78581 : Done 78581 78584 := lane at78581
theorem at78584 : job kept 78584 = true := by decide +kernel
theorem tested78584 : Done 78584 78585 := one at78584
theorem at78585 : job kept 78585 = true := by decide +kernel
theorem tested78585 : Done 78585 78586 := one at78585
theorem at78586 : job kept 78586 = true := by decide +kernel
theorem tested78586 : Done 78586 78587 := one at78586
theorem at78587 : batch kept 78587 2 = true := by decide +kernel
theorem tested78587 : Done 78587 78589 := lane at78587
theorem at78589 : batch kept 78589 2 = true := by decide +kernel
theorem tested78589 : Done 78589 78591 := lane at78589
theorem at78591 : job kept 78591 = true := by decide +kernel
theorem tested78591 : Done 78591 78592 := one at78591
theorem at78592 : batch kept 78592 2 = true := by decide +kernel
theorem tested78592 : Done 78592 78594 := lane at78592
theorem at78594 : job kept 78594 = true := by decide +kernel
theorem tested78594 : Done 78594 78595 := one at78594
theorem at78595 : batch kept 78595 2 = true := by decide +kernel
theorem tested78595 : Done 78595 78597 := lane at78595
theorem at78597 : job kept 78597 = true := by decide +kernel
theorem tested78597 : Done 78597 78598 := one at78597
theorem at78598 : batch kept 78598 2 = true := by decide +kernel
theorem tested78598 : Done 78598 78600 := lane at78598
theorem at78600 : job kept 78600 = true := by decide +kernel
theorem tested78600 : Done 78600 78601 := one at78600
theorem at78601p0 : part 78601 0 = true := by decide +kernel
theorem at78601p1 : part 78601 1 = true := by decide +kernel
theorem at78601p2 : part 78601 2 = true := by decide +kernel
theorem at78601p3 : part 78601 3 = true := by decide +kernel
theorem tested78601 : Done 78601 78602 := one (join at78601p0 at78601p1 at78601p2 at78601p3)
theorem at78602 : batch kept 78602 2 = true := by decide +kernel
theorem tested78602 : Done 78602 78604 := lane at78602
theorem at78604p0 : part 78604 0 = true := by decide +kernel
theorem at78604p1 : part 78604 1 = true := by decide +kernel
theorem at78604p2 : part 78604 2 = true := by decide +kernel
theorem at78604p3 : part 78604 3 = true := by decide +kernel
theorem tested78604 : Done 78604 78605 := one (join at78604p0 at78604p1 at78604p2 at78604p3)
theorem at78605 : batch kept 78605 3 = true := by decide +kernel
theorem tested78605 : Done 78605 78608 := lane at78605
theorem at78608 : job kept 78608 = true := by decide +kernel
theorem tested78608 : Done 78608 78609 := one at78608
theorem at78609 : job kept 78609 = true := by decide +kernel
theorem tested78609 : Done 78609 78610 := one at78609
theorem at78610 : batch kept 78610 2 = true := by decide +kernel
theorem tested78610 : Done 78610 78612 := lane at78610
theorem at78612 : job kept 78612 = true := by decide +kernel
theorem tested78612 : Done 78612 78613 := one at78612
theorem at78613 : batch kept 78613 3 = true := by decide +kernel
theorem tested78613 : Done 78613 78616 := lane at78613
theorem at78616p0 : part 78616 0 = true := by decide +kernel
theorem at78616p1 : part 78616 1 = true := by decide +kernel
theorem at78616p2 : part 78616 2 = true := by decide +kernel
theorem at78616p3 : part 78616 3 = true := by decide +kernel
theorem tested78616 : Done 78616 78617 := one (join at78616p0 at78616p1 at78616p2 at78616p3)
theorem at78617 : batch kept 78617 2 = true := by decide +kernel
theorem tested78617 : Done 78617 78619 := lane at78617
theorem at78619 : job kept 78619 = true := by decide +kernel
theorem tested78619 : Done 78619 78620 := one at78619
theorem at78620 : batch kept 78620 2 = true := by decide +kernel
theorem tested78620 : Done 78620 78622 := lane at78620
theorem at78622 : batch kept 78622 2 = true := by decide +kernel
theorem tested78622 : Done 78622 78624 := lane at78622
theorem at78624 : job kept 78624 = true := by decide +kernel
theorem tested78624 : Done 78624 78625 := one at78624
theorem at78625p0 : part 78625 0 = true := by decide +kernel
theorem at78625p1 : part 78625 1 = true := by decide +kernel
theorem at78625p2 : part 78625 2 = true := by decide +kernel
theorem at78625p3 : part 78625 3 = true := by decide +kernel
theorem tested78625 : Done 78625 78626 := one (join at78625p0 at78625p1 at78625p2 at78625p3)
theorem at78626 : batch kept 78626 2 = true := by decide +kernel
theorem tested78626 : Done 78626 78628 := lane at78626
theorem at78628 : job kept 78628 = true := by decide +kernel
theorem tested78628 : Done 78628 78629 := one at78628
theorem at78629 : batch kept 78629 2 = true := by decide +kernel
theorem tested78629 : Done 78629 78631 := lane at78629
theorem at78631 : batch kept 78631 2 = true := by decide +kernel
theorem tested78631 : Done 78631 78633 := lane at78631
theorem at78633 : job kept 78633 = true := by decide +kernel
theorem tested78633 : Done 78633 78634 := one at78633
theorem at78634 : job kept 78634 = true := by decide +kernel
theorem tested78634 : Done 78634 78635 := one at78634
theorem at78635 : batch kept 78635 2 = true := by decide +kernel
theorem tested78635 : Done 78635 78637 := lane at78635
theorem at78637 : batch kept 78637 2 = true := by decide +kernel
theorem tested78637 : Done 78637 78639 := lane at78637
theorem at78639 : job kept 78639 = true := by decide +kernel
theorem tested78639 : Done 78639 78640 := one at78639
theorem at78640 : job kept 78640 = true := by decide +kernel
theorem tested78640 : Done 78640 78641 := one at78640
theorem at78641 : batch kept 78641 3 = true := by decide +kernel
theorem tested78641 : Done 78641 78644 := lane at78641
theorem at78644 : batch kept 78644 2 = true := by decide +kernel
theorem tested78644 : Done 78644 78646 := lane at78644
theorem at78646 : job kept 78646 = true := by decide +kernel
theorem tested78646 : Done 78646 78647 := one at78646
theorem at78647 : batch kept 78647 2 = true := by decide +kernel
theorem tested78647 : Done 78647 78649 := lane at78647
theorem at78649p0 : part 78649 0 = true := by decide +kernel
theorem at78649p1 : part 78649 1 = true := by decide +kernel
theorem at78649p2 : part 78649 2 = true := by decide +kernel
theorem at78649p3 : part 78649 3 = true := by decide +kernel
theorem tested78649 : Done 78649 78650 := one (join at78649p0 at78649p1 at78649p2 at78649p3)
theorem at78650 : batch kept 78650 2 = true := by decide +kernel
theorem tested78650 : Done 78650 78652 := lane at78650
theorem at78652 : batch kept 78652 2 = true := by decide +kernel
theorem tested78652 : Done 78652 78654 := lane at78652
theorem at78654 : job kept 78654 = true := by decide +kernel
theorem tested78654 : Done 78654 78655 := one at78654
theorem at78655 : batch kept 78655 2 = true := by decide +kernel
theorem tested78655 : Done 78655 78657 := lane at78655
theorem at78657 : job kept 78657 = true := by decide +kernel
theorem tested78657 : Done 78657 78658 := one at78657
theorem at78658 : batch kept 78658 2 = true := by decide +kernel
theorem tested78658 : Done 78658 78660 := lane at78658
theorem at78660 : job kept 78660 = true := by decide +kernel
theorem tested78660 : Done 78660 78661 := one at78660
theorem at78661 : batch kept 78661 2 = true := by decide +kernel
theorem tested78661 : Done 78661 78663 := lane at78661
theorem at78663 : job kept 78663 = true := by decide +kernel
theorem tested78663 : Done 78663 78664 := one at78663
theorem at78664 : job kept 78664 = true := by decide +kernel
theorem tested78664 : Done 78664 78665 := one at78664
theorem at78665 : job kept 78665 = true := by decide +kernel
theorem tested78665 : Done 78665 78666 := one at78665
theorem at78666 : job kept 78666 = true := by decide +kernel
theorem tested78666 : Done 78666 78667 := one at78666
theorem at78667 : batch kept 78667 3 = true := by decide +kernel
theorem tested78667 : Done 78667 78670 := lane at78667
theorem at78670 : batch kept 78670 2 = true := by decide +kernel
theorem tested78670 : Done 78670 78672 := lane at78670
theorem at78672 : job kept 78672 = true := by decide +kernel
theorem tested78672 : Done 78672 78673 := one at78672
theorem at78673 : job kept 78673 = true := by decide +kernel
theorem tested78673 : Done 78673 78674 := one at78673
theorem at78674 : batch kept 78674 2 = true := by decide +kernel
theorem tested78674 : Done 78674 78676 := lane at78674
theorem at78676 : job kept 78676 = true := by decide +kernel
theorem tested78676 : Done 78676 78677 := one at78676
theorem at78677 : batch kept 78677 2 = true := by decide +kernel
theorem tested78677 : Done 78677 78679 := lane at78677
theorem at78679 : job kept 78679 = true := by decide +kernel
theorem tested78679 : Done 78679 78680 := one at78679
theorem at78680 : job kept 78680 = true := by decide +kernel
theorem tested78680 : Done 78680 78681 := one at78680
theorem at78681 : job kept 78681 = true := by decide +kernel
theorem tested78681 : Done 78681 78682 := one at78681
theorem at78682 : batch kept 78682 2 = true := by decide +kernel
theorem tested78682 : Done 78682 78684 := lane at78682
theorem at78684 : job kept 78684 = true := by decide +kernel
theorem tested78684 : Done 78684 78685 := one at78684
theorem at78685 : batch kept 78685 3 = true := by decide +kernel
theorem tested78685 : Done 78685 78688 := lane at78685
theorem at78688 : job kept 78688 = true := by decide +kernel
theorem tested78688 : Done 78688 78689 := one at78688
theorem at78689 : job kept 78689 = true := by decide +kernel
theorem tested78689 : Done 78689 78690 := one at78689
theorem at78690 : batch kept 78690 2 = true := by decide +kernel
theorem tested78690 : Done 78690 78692 := lane at78690
theorem at78692 : batch kept 78692 2 = true := by decide +kernel
theorem tested78692 : Done 78692 78694 := lane at78692
theorem at78694 : job kept 78694 = true := by decide +kernel
theorem tested78694 : Done 78694 78695 := one at78694
theorem at78695 : job kept 78695 = true := by decide +kernel
theorem tested78695 : Done 78695 78696 := one at78695
theorem at78696 : job kept 78696 = true := by decide +kernel
theorem tested78696 : Done 78696 78697 := one at78696
theorem at78697 : job kept 78697 = true := by decide +kernel
theorem tested78697 : Done 78697 78698 := one at78697
theorem at78698 : batch kept 78698 2 = true := by decide +kernel
theorem tested78698 : Done 78698 78700 := lane at78698
theorem at78700 : job kept 78700 = true := by decide +kernel
theorem tested78700 : Done 78700 78701 := one at78700
theorem at78701 : batch kept 78701 2 = true := by decide +kernel
theorem tested78701 : Done 78701 78703 := lane at78701
theorem at78703 : batch kept 78703 2 = true := by decide +kernel
theorem tested78703 : Done 78703 78705 := lane at78703
theorem at78705 : job kept 78705 = true := by decide +kernel
theorem tested78705 : Done 78705 78706 := one at78705
theorem at78706 : job kept 78706 = true := by decide +kernel
theorem tested78706 : Done 78706 78707 := one at78706
theorem at78707 : batch kept 78707 2 = true := by decide +kernel
theorem tested78707 : Done 78707 78709 := lane at78707
theorem at78709 : job kept 78709 = true := by decide +kernel
theorem tested78709 : Done 78709 78710 := one at78709
theorem at78710 : batch kept 78710 2 = true := by decide +kernel
theorem tested78710 : Done 78710 78712 := lane at78710
theorem at78712 : batch kept 78712 2 = true := by decide +kernel
theorem tested78712 : Done 78712 78714 := lane at78712
theorem at78714 : job kept 78714 = true := by decide +kernel
theorem tested78714 : Done 78714 78715 := one at78714
theorem at78715 : batch kept 78715 2 = true := by decide +kernel
theorem tested78715 : Done 78715 78717 := lane at78715
theorem at78717 : batch kept 78717 3 = true := by decide +kernel
theorem tested78717 : Done 78717 78720 := lane at78717
theorem at78720 : job kept 78720 = true := by decide +kernel
theorem tested78720 : Done 78720 78721 := one at78720
theorem at78721p0 : part 78721 0 = true := by decide +kernel
theorem at78721p1 : part 78721 1 = true := by decide +kernel
theorem at78721p2 : part 78721 2 = true := by decide +kernel
theorem at78721p3 : part 78721 3 = true := by decide +kernel
theorem tested78721 : Done 78721 78722 := one (join at78721p0 at78721p1 at78721p2 at78721p3)
theorem at78722 : batch kept 78722 2 = true := by decide +kernel
theorem tested78722 : Done 78722 78724 := lane at78722
theorem at78724p0 : part 78724 0 = true := by decide +kernel
theorem at78724p1 : part 78724 1 = true := by decide +kernel
theorem at78724p2 : part 78724 2 = true := by decide +kernel
theorem at78724p3 : part 78724 3 = true := by decide +kernel
theorem tested78724 : Done 78724 78725 := one (join at78724p0 at78724p1 at78724p2 at78724p3)
theorem at78725 : batch kept 78725 3 = true := by decide +kernel
theorem tested78725 : Done 78725 78728 := lane at78725
theorem at78728 : job kept 78728 = true := by decide +kernel
theorem tested78728 : Done 78728 78729 := one at78728
theorem at78729 : job kept 78729 = true := by decide +kernel
theorem tested78729 : Done 78729 78730 := one at78729
theorem at78730 : job kept 78730 = true := by decide +kernel
theorem tested78730 : Done 78730 78731 := one at78730
theorem at78731 : batch kept 78731 4 = true := by decide +kernel
theorem tested78731 : Done 78731 78735 := lane at78731
theorem at78735 : job kept 78735 = true := by decide +kernel
theorem tested78735 : Done 78735 78736 := one at78735
theorem at78736 : job kept 78736 = true := by decide +kernel
theorem tested78736 : Done 78736 78737 := one at78736
theorem at78737 : batch kept 78737 2 = true := by decide +kernel
theorem tested78737 : Done 78737 78739 := lane at78737
theorem at78739 : batch kept 78739 2 = true := by decide +kernel
theorem tested78739 : Done 78739 78741 := lane at78739
theorem at78741 : job kept 78741 = true := by decide +kernel
theorem tested78741 : Done 78741 78742 := one at78741
theorem at78742 : batch kept 78742 2 = true := by decide +kernel
theorem tested78742 : Done 78742 78744 := lane at78742
theorem at78744 : job kept 78744 = true := by decide +kernel
theorem tested78744 : Done 78744 78745 := one at78744
theorem at78745p0 : part 78745 0 = true := by decide +kernel
theorem at78745p1 : part 78745 1 = true := by decide +kernel
theorem at78745p2 : part 78745 2 = true := by decide +kernel
theorem at78745p3 : part 78745 3 = true := by decide +kernel
theorem tested78745 : Done 78745 78746 := one (join at78745p0 at78745p1 at78745p2 at78745p3)
theorem at78746 : batch kept 78746 2 = true := by decide +kernel
theorem tested78746 : Done 78746 78748 := lane at78746
theorem at78748 : batch kept 78748 2 = true := by decide +kernel
theorem tested78748 : Done 78748 78750 := lane at78748
theorem at78750 : job kept 78750 = true := by decide +kernel
theorem tested78750 : Done 78750 78751 := one at78750
theorem at78751 : job kept 78751 = true := by decide +kernel
theorem tested78751 : Done 78751 78752 := one at78751
theorem at78752 : batch kept 78752 2 = true := by decide +kernel
theorem tested78752 : Done 78752 78754 := lane at78752
theorem at78754 : job kept 78754 = true := by decide +kernel
theorem tested78754 : Done 78754 78755 := one at78754
theorem at78755 : job kept 78755 = true := by decide +kernel
theorem tested78755 : Done 78755 78756 := one at78755
theorem at78756 : job kept 78756 = true := by decide +kernel
theorem tested78756 : Done 78756 78757 := one at78756
theorem at78757 : batch kept 78757 3 = true := by decide +kernel
theorem tested78757 : Done 78757 78760 := lane at78757
theorem at78760 : job kept 78760 = true := by decide +kernel
theorem tested78760 : Done 78760 78761 := one at78760
theorem at78761 : batch kept 78761 2 = true := by decide +kernel
theorem tested78761 : Done 78761 78763 := lane at78761
theorem at78763 : batch kept 78763 2 = true := by decide +kernel
theorem tested78763 : Done 78763 78765 := lane at78763
theorem at78765 : job kept 78765 = true := by decide +kernel
theorem tested78765 : Done 78765 78766 := one at78765
theorem at78766 : job kept 78766 = true := by decide +kernel
theorem tested78766 : Done 78766 78767 := one at78766
theorem at78767 : batch kept 78767 2 = true := by decide +kernel
theorem tested78767 : Done 78767 78769 := lane at78767
theorem at78769p0 : part 78769 0 = true := by decide +kernel
theorem at78769p1 : part 78769 1 = true := by decide +kernel
theorem at78769p2 : part 78769 2 = true := by decide +kernel
theorem at78769p3 : part 78769 3 = true := by decide +kernel
theorem tested78769 : Done 78769 78770 := one (join at78769p0 at78769p1 at78769p2 at78769p3)
theorem at78770 : batch kept 78770 2 = true := by decide +kernel
theorem tested78770 : Done 78770 78772 := lane at78770
theorem at78772 : job kept 78772 = true := by decide +kernel
theorem tested78772 : Done 78772 78773 := one at78772
theorem at78773 : batch kept 78773 2 = true := by decide +kernel
theorem tested78773 : Done 78773 78775 := lane at78773
theorem at78775 : batch kept 78775 2 = true := by decide +kernel
theorem tested78775 : Done 78775 78777 := lane at78775
theorem at78777 : job kept 78777 = true := by decide +kernel
theorem tested78777 : Done 78777 78778 := one at78777
theorem at78778 : batch kept 78778 2 = true := by decide +kernel
theorem tested78778 : Done 78778 78780 := lane at78778
theorem at78780 : job kept 78780 = true := by decide +kernel
theorem tested78780 : Done 78780 78781 := one at78780
theorem at78781 : batch kept 78781 3 = true := by decide +kernel
theorem tested78781 : Done 78781 78784 := lane at78781
theorem at78784p0 : part 78784 0 = true := by decide +kernel
theorem at78784p1 : part 78784 1 = true := by decide +kernel
theorem at78784p2 : part 78784 2 = true := by decide +kernel
theorem at78784p3 : part 78784 3 = true := by decide +kernel
theorem tested78784 : Done 78784 78785 := one (join at78784p0 at78784p1 at78784p2 at78784p3)
theorem at78785 : job kept 78785 = true := by decide +kernel
theorem tested78785 : Done 78785 78786 := one at78785
theorem at78786 : job kept 78786 = true := by decide +kernel
theorem tested78786 : Done 78786 78787 := one at78786
theorem at78787 : batch kept 78787 3 = true := by decide +kernel
theorem tested78787 : Done 78787 78790 := lane at78787
theorem at78790 : batch kept 78790 2 = true := by decide +kernel
theorem tested78790 : Done 78790 78792 := lane at78790
theorem at78792 : job kept 78792 = true := by decide +kernel
theorem tested78792 : Done 78792 78793 := one at78792
theorem at78793 : job kept 78793 = true := by decide +kernel
theorem tested78793 : Done 78793 78794 := one at78793
theorem at78794 : batch kept 78794 2 = true := by decide +kernel
theorem tested78794 : Done 78794 78796 := lane at78794
theorem at78796 : job kept 78796 = true := by decide +kernel
theorem tested78796 : Done 78796 78797 := one at78796

theorem page78402 : Done 78402 78797 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested78402 tested78404) (pair tested78406 tested78407)) (pair (pair tested78409 tested78410) (pair tested78412 tested78414))) (pair (pair (pair tested78415 tested78416) (pair tested78418 tested78420)) (pair (pair tested78421 tested78424) (pair tested78425 tested78427)))) (pair (pair (pair (pair tested78429 tested78430) (pair tested78431 tested78433)) (pair (pair tested78434 tested78436) (pair tested78437 tested78440))) (pair (pair (pair tested78441 tested78442) (pair tested78444 tested78445)) (pair (pair tested78448 tested78449) (pair tested78450 tested78451))))) (pair (pair (pair (pair (pair tested78452 tested78454) (pair tested78455 tested78457)) (pair (pair tested78458 tested78460) (pair tested78461 tested78464))) (pair (pair (pair tested78465 tested78466) (pair tested78467 tested78469)) (pair (pair tested78470 tested78472) (pair tested78473 tested78475)))) (pair (pair (pair (pair tested78477 tested78478) (pair tested78479 tested78481)) (pair (pair tested78482 tested78484) (pair tested78485 tested78486))) (pair (pair (pair tested78487 tested78489) (pair tested78490 tested78491)) (pair (pair tested78493 tested78496) (pair tested78497 tested78499)))))) (pair (pair (pair (pair (pair (pair tested78500 tested78502) (pair tested78504 tested78505)) (pair (pair tested78506 tested78508) (pair tested78510 tested78511))) (pair (pair (pair tested78512 tested78513) (pair tested78514 tested78515)) (pair (pair tested78517 tested78520) (pair tested78521 tested78523)))) (pair (pair (pair (pair tested78526 tested78527) (pair tested78529 tested78530)) (pair (pair tested78532 tested78533) (pair tested78535 tested78537))) (pair (pair (pair tested78538 tested78540) (pair tested78541 tested78542)) (pair (pair tested78544 tested78545) (pair tested78546 tested78547))))) (pair (pair (pair (pair (pair tested78549 tested78550) (pair tested78552 tested78553)) (pair (pair tested78554 tested78556) (pair tested78557 tested78560))) (pair (pair (pair tested78561 tested78562) (pair tested78564 tested78565)) (pair (pair tested78568 tested78569) (pair tested78570 tested78571)))) (pair (pair (pair (pair tested78574 tested78575) (pair tested78576 tested78577)) (pair (pair tested78578 tested78580) (pair tested78581 tested78584))) (pair (pair (pair tested78585 tested78586) (pair tested78587 tested78589)) (pair (pair tested78591 tested78592) (pair tested78594 (pair tested78595 tested78597)))))))) (pair (pair (pair (pair (pair (pair (pair tested78598 tested78600) (pair tested78601 tested78602)) (pair (pair tested78604 tested78605) (pair tested78608 tested78609))) (pair (pair (pair tested78610 tested78612) (pair tested78613 tested78616)) (pair (pair tested78617 tested78619) (pair tested78620 tested78622)))) (pair (pair (pair (pair tested78624 tested78625) (pair tested78626 tested78628)) (pair (pair tested78629 tested78631) (pair tested78633 tested78634))) (pair (pair (pair tested78635 tested78637) (pair tested78639 tested78640)) (pair (pair tested78641 tested78644) (pair tested78646 tested78647))))) (pair (pair (pair (pair (pair tested78649 tested78650) (pair tested78652 tested78654)) (pair (pair tested78655 tested78657) (pair tested78658 tested78660))) (pair (pair (pair tested78661 tested78663) (pair tested78664 tested78665)) (pair (pair tested78666 tested78667) (pair tested78670 tested78672)))) (pair (pair (pair (pair tested78673 tested78674) (pair tested78676 tested78677)) (pair (pair tested78679 tested78680) (pair tested78681 tested78682))) (pair (pair (pair tested78684 tested78685) (pair tested78688 tested78689)) (pair (pair tested78690 tested78692) (pair tested78694 tested78695)))))) (pair (pair (pair (pair (pair (pair tested78696 tested78697) (pair tested78698 tested78700)) (pair (pair tested78701 tested78703) (pair tested78705 tested78706))) (pair (pair (pair tested78707 tested78709) (pair tested78710 tested78712)) (pair (pair tested78714 tested78715) (pair tested78717 tested78720)))) (pair (pair (pair (pair tested78721 tested78722) (pair tested78724 tested78725)) (pair (pair tested78728 tested78729) (pair tested78730 tested78731))) (pair (pair (pair tested78735 tested78736) (pair tested78737 tested78739)) (pair (pair tested78741 tested78742) (pair tested78744 tested78745))))) (pair (pair (pair (pair (pair tested78746 tested78748) (pair tested78750 tested78751)) (pair (pair tested78752 tested78754) (pair tested78755 tested78756))) (pair (pair (pair tested78757 tested78760) (pair tested78761 tested78763)) (pair (pair tested78765 tested78766) (pair tested78767 tested78769)))) (pair (pair (pair (pair tested78770 tested78772) (pair tested78773 tested78775)) (pair (pair tested78777 tested78778) (pair tested78780 tested78781))) (pair (pair (pair tested78784 tested78785) (pair tested78786 tested78787)) (pair (pair tested78790 tested78792) (pair tested78793 (pair tested78794 tested78796)))))))))

end A366724.Junco
#print axioms A366724.Junco.page78402
