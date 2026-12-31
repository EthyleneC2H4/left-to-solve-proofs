import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at68435 : job kept 68435 = true := by decide +kernel
theorem tested68435 : Done 68435 68436 := one at68435
theorem at68436 : job kept 68436 = true := by decide +kernel
theorem tested68436 : Done 68436 68437 := one at68436
theorem at68437 : batch kept 68437 3 = true := by decide +kernel
theorem tested68437 : Done 68437 68440 := lane at68437
theorem at68440p0 : part 68440 0 = true := by decide +kernel
theorem at68440p1 : part 68440 1 = true := by decide +kernel
theorem at68440p2 : part 68440 2 = true := by decide +kernel
theorem at68440p3 : part 68440 3 = true := by decide +kernel
theorem tested68440 : Done 68440 68441 := one (join at68440p0 at68440p1 at68440p2 at68440p3)
theorem at68441 : job kept 68441 = true := by decide +kernel
theorem tested68441 : Done 68441 68442 := one at68441
theorem at68442 : batch kept 68442 2 = true := by decide +kernel
theorem tested68442 : Done 68442 68444 := lane at68442
theorem at68444 : batch kept 68444 2 = true := by decide +kernel
theorem tested68444 : Done 68444 68446 := lane at68444
theorem at68446 : job kept 68446 = true := by decide +kernel
theorem tested68446 : Done 68446 68447 := one at68446
theorem at68447 : batch kept 68447 2 = true := by decide +kernel
theorem tested68447 : Done 68447 68449 := lane at68447
theorem at68449p0 : part 68449 0 = true := by decide +kernel
theorem at68449p1 : part 68449 1 = true := by decide +kernel
theorem at68449p2 : part 68449 2 = true := by decide +kernel
theorem at68449p3 : part 68449 3 = true := by decide +kernel
theorem tested68449 : Done 68449 68450 := one (join at68449p0 at68449p1 at68449p2 at68449p3)
theorem at68450 : batch kept 68450 2 = true := by decide +kernel
theorem tested68450 : Done 68450 68452 := lane at68450
theorem at68452 : job kept 68452 = true := by decide +kernel
theorem tested68452 : Done 68452 68453 := one at68452
theorem at68453 : job kept 68453 = true := by decide +kernel
theorem tested68453 : Done 68453 68454 := one at68453
theorem at68454 : job kept 68454 = true := by decide +kernel
theorem tested68454 : Done 68454 68455 := one at68454
theorem at68455 : job kept 68455 = true := by decide +kernel
theorem tested68455 : Done 68455 68456 := one at68455
theorem at68456 : job kept 68456 = true := by decide +kernel
theorem tested68456 : Done 68456 68457 := one at68456
theorem at68457 : job kept 68457 = true := by decide +kernel
theorem tested68457 : Done 68457 68458 := one at68457
theorem at68458 : batch kept 68458 2 = true := by decide +kernel
theorem tested68458 : Done 68458 68460 := lane at68458
theorem at68460 : job kept 68460 = true := by decide +kernel
theorem tested68460 : Done 68460 68461 := one at68460
theorem at68461 : job kept 68461 = true := by decide +kernel
theorem tested68461 : Done 68461 68462 := one at68461
theorem at68462 : batch kept 68462 2 = true := by decide +kernel
theorem tested68462 : Done 68462 68464 := lane at68462
theorem at68464 : job kept 68464 = true := by decide +kernel
theorem tested68464 : Done 68464 68465 := one at68464
theorem at68465 : job kept 68465 = true := by decide +kernel
theorem tested68465 : Done 68465 68466 := one at68465
theorem at68466 : job kept 68466 = true := by decide +kernel
theorem tested68466 : Done 68466 68467 := one at68466
theorem at68467 : batch kept 68467 2 = true := by decide +kernel
theorem tested68467 : Done 68467 68469 := lane at68467
theorem at68469 : job kept 68469 = true := by decide +kernel
theorem tested68469 : Done 68469 68470 := one at68469
theorem at68470 : job kept 68470 = true := by decide +kernel
theorem tested68470 : Done 68470 68471 := one at68470
theorem at68471 : batch kept 68471 2 = true := by decide +kernel
theorem tested68471 : Done 68471 68473 := lane at68471
theorem at68473p0 : part 68473 0 = true := by decide +kernel
theorem at68473p1 : part 68473 1 = true := by decide +kernel
theorem at68473p2 : part 68473 2 = true := by decide +kernel
theorem at68473p3 : part 68473 3 = true := by decide +kernel
theorem tested68473 : Done 68473 68474 := one (join at68473p0 at68473p1 at68473p2 at68473p3)
theorem at68474 : batch kept 68474 2 = true := by decide +kernel
theorem tested68474 : Done 68474 68476 := lane at68474
theorem at68476p0 : part 68476 0 = true := by decide +kernel
theorem at68476p1 : part 68476 1 = true := by decide +kernel
theorem at68476p2 : part 68476 2 = true := by decide +kernel
theorem at68476p3 : part 68476 3 = true := by decide +kernel
theorem tested68476 : Done 68476 68477 := one (join at68476p0 at68476p1 at68476p2 at68476p3)
theorem at68477 : batch kept 68477 2 = true := by decide +kernel
theorem tested68477 : Done 68477 68479 := lane at68477
theorem at68479 : job kept 68479 = true := by decide +kernel
theorem tested68479 : Done 68479 68480 := one at68479
theorem at68480 : job kept 68480 = true := by decide +kernel
theorem tested68480 : Done 68480 68481 := one at68480
theorem at68481 : job kept 68481 = true := by decide +kernel
theorem tested68481 : Done 68481 68482 := one at68481
theorem at68482 : job kept 68482 = true := by decide +kernel
theorem tested68482 : Done 68482 68483 := one at68482
theorem at68483 : job kept 68483 = true := by decide +kernel
theorem tested68483 : Done 68483 68484 := one at68483
theorem at68484 : job kept 68484 = true := by decide +kernel
theorem tested68484 : Done 68484 68485 := one at68484
theorem at68485 : batch kept 68485 2 = true := by decide +kernel
theorem tested68485 : Done 68485 68487 := lane at68485
theorem at68487 : job kept 68487 = true := by decide +kernel
theorem tested68487 : Done 68487 68488 := one at68487
theorem at68488 : job kept 68488 = true := by decide +kernel
theorem tested68488 : Done 68488 68489 := one at68488
theorem at68489 : job kept 68489 = true := by decide +kernel
theorem tested68489 : Done 68489 68490 := one at68489
theorem at68490 : job kept 68490 = true := by decide +kernel
theorem tested68490 : Done 68490 68491 := one at68490
theorem at68491 : batch kept 68491 2 = true := by decide +kernel
theorem tested68491 : Done 68491 68493 := lane at68491
theorem at68493 : job kept 68493 = true := by decide +kernel
theorem tested68493 : Done 68493 68494 := one at68493
theorem at68494p0 : part 68494 0 = true := by decide +kernel
theorem at68494p1 : part 68494 1 = true := by decide +kernel
theorem at68494p2 : part 68494 2 = true := by decide +kernel
theorem at68494p3 : part 68494 3 = true := by decide +kernel
theorem tested68494 : Done 68494 68495 := one (join at68494p0 at68494p1 at68494p2 at68494p3)
theorem at68495 : job kept 68495 = true := by decide +kernel
theorem tested68495 : Done 68495 68496 := one at68495
theorem at68496p0 : part 68496 0 = true := by decide +kernel
theorem at68496p1 : part 68496 1 = true := by decide +kernel
theorem at68496p2 : part 68496 2 = true := by decide +kernel
theorem at68496p3 : part 68496 3 = true := by decide +kernel
theorem tested68496 : Done 68496 68497 := one (join at68496p0 at68496p1 at68496p2 at68496p3)
theorem at68497p0 : part 68497 0 = true := by decide +kernel
theorem at68497p1 : part 68497 1 = true := by decide +kernel
theorem at68497p2 : part 68497 2 = true := by decide +kernel
theorem at68497p3 : part 68497 3 = true := by decide +kernel
theorem tested68497 : Done 68497 68498 := one (join at68497p0 at68497p1 at68497p2 at68497p3)
theorem at68498 : batch kept 68498 2 = true := by decide +kernel
theorem tested68498 : Done 68498 68500 := lane at68498
theorem at68500 : job kept 68500 = true := by decide +kernel
theorem tested68500 : Done 68500 68501 := one at68500
theorem at68501 : batch kept 68501 2 = true := by decide +kernel
theorem tested68501 : Done 68501 68503 := lane at68501
theorem at68503 : job kept 68503 = true := by decide +kernel
theorem tested68503 : Done 68503 68504 := one at68503
theorem at68504 : job kept 68504 = true := by decide +kernel
theorem tested68504 : Done 68504 68505 := one at68504
theorem at68505 : job kept 68505 = true := by decide +kernel
theorem tested68505 : Done 68505 68506 := one at68505
theorem at68506 : job kept 68506 = true := by decide +kernel
theorem tested68506 : Done 68506 68507 := one at68506
theorem at68507 : batch kept 68507 2 = true := by decide +kernel
theorem tested68507 : Done 68507 68509 := lane at68507
theorem at68509 : batch kept 68509 2 = true := by decide +kernel
theorem tested68509 : Done 68509 68511 := lane at68509
theorem at68511 : job kept 68511 = true := by decide +kernel
theorem tested68511 : Done 68511 68512 := one at68511
theorem at68512 : job kept 68512 = true := by decide +kernel
theorem tested68512 : Done 68512 68513 := one at68512
theorem at68513 : job kept 68513 = true := by decide +kernel
theorem tested68513 : Done 68513 68514 := one at68513
theorem at68514 : job kept 68514 = true := by decide +kernel
theorem tested68514 : Done 68514 68515 := one at68514
theorem at68515 : job kept 68515 = true := by decide +kernel
theorem tested68515 : Done 68515 68516 := one at68515
theorem at68516 : batch kept 68516 2 = true := by decide +kernel
theorem tested68516 : Done 68516 68518 := lane at68516
theorem at68518 : job kept 68518 = true := by decide +kernel
theorem tested68518 : Done 68518 68519 := one at68518
theorem at68519 : batch kept 68519 2 = true := by decide +kernel
theorem tested68519 : Done 68519 68521 := lane at68519
theorem at68521p0 : part 68521 0 = true := by decide +kernel
theorem at68521p1 : part 68521 1 = true := by decide +kernel
theorem at68521p2 : part 68521 2 = true := by decide +kernel
theorem at68521p3 : part 68521 3 = true := by decide +kernel
theorem tested68521 : Done 68521 68522 := one (join at68521p0 at68521p1 at68521p2 at68521p3)
theorem at68522 : batch kept 68522 2 = true := by decide +kernel
theorem tested68522 : Done 68522 68524 := lane at68522
theorem at68524p0 : part 68524 0 = true := by decide +kernel
theorem at68524p1 : part 68524 1 = true := by decide +kernel
theorem at68524p2 : part 68524 2 = true := by decide +kernel
theorem at68524p3 : part 68524 3 = true := by decide +kernel
theorem tested68524 : Done 68524 68525 := one (join at68524p0 at68524p1 at68524p2 at68524p3)
theorem at68525 : batch kept 68525 2 = true := by decide +kernel
theorem tested68525 : Done 68525 68527 := lane at68525
theorem at68527 : batch kept 68527 2 = true := by decide +kernel
theorem tested68527 : Done 68527 68529 := lane at68527
theorem at68529p0 : part 68529 0 = true := by decide +kernel
theorem at68529p1 : part 68529 1 = true := by decide +kernel
theorem at68529p2 : part 68529 2 = true := by decide +kernel
theorem at68529p3 : part 68529 3 = true := by decide +kernel
theorem tested68529 : Done 68529 68530 := one (join at68529p0 at68529p1 at68529p2 at68529p3)
theorem at68530 : job kept 68530 = true := by decide +kernel
theorem tested68530 : Done 68530 68531 := one at68530
theorem at68531 : job kept 68531 = true := by decide +kernel
theorem tested68531 : Done 68531 68532 := one at68531
theorem at68532 : job kept 68532 = true := by decide +kernel
theorem tested68532 : Done 68532 68533 := one at68532
theorem at68533 : batch kept 68533 3 = true := by decide +kernel
theorem tested68533 : Done 68533 68536 := lane at68533
theorem at68536p0 : part 68536 0 = true := by decide +kernel
theorem at68536p1 : part 68536 1 = true := by decide +kernel
theorem at68536p2 : part 68536 2 = true := by decide +kernel
theorem at68536p3 : part 68536 3 = true := by decide +kernel
theorem tested68536 : Done 68536 68537 := one (join at68536p0 at68536p1 at68536p2 at68536p3)
theorem at68537 : batch kept 68537 2 = true := by decide +kernel
theorem tested68537 : Done 68537 68539 := lane at68537
theorem at68539 : job kept 68539 = true := by decide +kernel
theorem tested68539 : Done 68539 68540 := one at68539
theorem at68540 : batch kept 68540 2 = true := by decide +kernel
theorem tested68540 : Done 68540 68542 := lane at68540
theorem at68542 : batch kept 68542 2 = true := by decide +kernel
theorem tested68542 : Done 68542 68544 := lane at68542
theorem at68544 : job kept 68544 = true := by decide +kernel
theorem tested68544 : Done 68544 68545 := one at68544
theorem at68545p0 : part 68545 0 = true := by decide +kernel
theorem at68545p1 : part 68545 1 = true := by decide +kernel
theorem at68545p2 : part 68545 2 = true := by decide +kernel
theorem at68545p3 : part 68545 3 = true := by decide +kernel
theorem tested68545 : Done 68545 68546 := one (join at68545p0 at68545p1 at68545p2 at68545p3)
theorem at68546 : batch kept 68546 2 = true := by decide +kernel
theorem tested68546 : Done 68546 68548 := lane at68546
theorem at68548 : job kept 68548 = true := by decide +kernel
theorem tested68548 : Done 68548 68549 := one at68548
theorem at68549 : job kept 68549 = true := by decide +kernel
theorem tested68549 : Done 68549 68550 := one at68549
theorem at68550 : job kept 68550 = true := by decide +kernel
theorem tested68550 : Done 68550 68551 := one at68550
theorem at68551 : batch kept 68551 2 = true := by decide +kernel
theorem tested68551 : Done 68551 68553 := lane at68551
theorem at68553 : job kept 68553 = true := by decide +kernel
theorem tested68553 : Done 68553 68554 := one at68553
theorem at68554 : job kept 68554 = true := by decide +kernel
theorem tested68554 : Done 68554 68555 := one at68554
theorem at68555 : job kept 68555 = true := by decide +kernel
theorem tested68555 : Done 68555 68556 := one at68555
theorem at68556 : job kept 68556 = true := by decide +kernel
theorem tested68556 : Done 68556 68557 := one at68556
theorem at68557 : batch kept 68557 2 = true := by decide +kernel
theorem tested68557 : Done 68557 68559 := lane at68557
theorem at68559 : job kept 68559 = true := by decide +kernel
theorem tested68559 : Done 68559 68560 := one at68559
theorem at68560p0 : part 68560 0 = true := by decide +kernel
theorem at68560p1 : part 68560 1 = true := by decide +kernel
theorem at68560p2 : part 68560 2 = true := by decide +kernel
theorem at68560p3 : part 68560 3 = true := by decide +kernel
theorem tested68560 : Done 68560 68561 := one (join at68560p0 at68560p1 at68560p2 at68560p3)
theorem at68561 : batch kept 68561 2 = true := by decide +kernel
theorem tested68561 : Done 68561 68563 := lane at68561
theorem at68563 : batch kept 68563 2 = true := by decide +kernel
theorem tested68563 : Done 68563 68565 := lane at68563
theorem at68565 : job kept 68565 = true := by decide +kernel
theorem tested68565 : Done 68565 68566 := one at68565
theorem at68566p0 : part 68566 0 = true := by decide +kernel
theorem at68566p1 : part 68566 1 = true := by decide +kernel
theorem at68566p2 : part 68566 2 = true := by decide +kernel
theorem at68566p3 : part 68566 3 = true := by decide +kernel
theorem tested68566 : Done 68566 68567 := one (join at68566p0 at68566p1 at68566p2 at68566p3)
theorem at68567 : batch kept 68567 2 = true := by decide +kernel
theorem tested68567 : Done 68567 68569 := lane at68567
theorem at68569p0 : part 68569 0 = true := by decide +kernel
theorem at68569p1 : part 68569 1 = true := by decide +kernel
theorem at68569p2 : part 68569 2 = true := by decide +kernel
theorem at68569p3 : part 68569 3 = true := by decide +kernel
theorem tested68569 : Done 68569 68570 := one (join at68569p0 at68569p1 at68569p2 at68569p3)
theorem at68570 : batch kept 68570 2 = true := by decide +kernel
theorem tested68570 : Done 68570 68572 := lane at68570
theorem at68572 : job kept 68572 = true := by decide +kernel
theorem tested68572 : Done 68572 68573 := one at68572
theorem at68573 : job kept 68573 = true := by decide +kernel
theorem tested68573 : Done 68573 68574 := one at68573
theorem at68574 : job kept 68574 = true := by decide +kernel
theorem tested68574 : Done 68574 68575 := one at68574
theorem at68575 : batch kept 68575 2 = true := by decide +kernel
theorem tested68575 : Done 68575 68577 := lane at68575
theorem at68577 : job kept 68577 = true := by decide +kernel
theorem tested68577 : Done 68577 68578 := one at68577
theorem at68578 : job kept 68578 = true := by decide +kernel
theorem tested68578 : Done 68578 68579 := one at68578
theorem at68579 : job kept 68579 = true := by decide +kernel
theorem tested68579 : Done 68579 68580 := one at68579
theorem at68580 : job kept 68580 = true := by decide +kernel
theorem tested68580 : Done 68580 68581 := one at68580
theorem at68581 : job kept 68581 = true := by decide +kernel
theorem tested68581 : Done 68581 68582 := one at68581
theorem at68582 : batch kept 68582 2 = true := by decide +kernel
theorem tested68582 : Done 68582 68584 := lane at68582
theorem at68584 : job kept 68584 = true := by decide +kernel
theorem tested68584 : Done 68584 68585 := one at68584
theorem at68585 : job kept 68585 = true := by decide +kernel
theorem tested68585 : Done 68585 68586 := one at68585
theorem at68586 : job kept 68586 = true := by decide +kernel
theorem tested68586 : Done 68586 68587 := one at68586
theorem at68587 : batch kept 68587 2 = true := by decide +kernel
theorem tested68587 : Done 68587 68589 := lane at68587
theorem at68589 : job kept 68589 = true := by decide +kernel
theorem tested68589 : Done 68589 68590 := one at68589
theorem at68590 : job kept 68590 = true := by decide +kernel
theorem tested68590 : Done 68590 68591 := one at68590
theorem at68591 : batch kept 68591 2 = true := by decide +kernel
theorem tested68591 : Done 68591 68593 := lane at68591
theorem at68593 : job kept 68593 = true := by decide +kernel
theorem tested68593 : Done 68593 68594 := one at68593
theorem at68594 : batch kept 68594 2 = true := by decide +kernel
theorem tested68594 : Done 68594 68596 := lane at68594
theorem at68596p0 : part 68596 0 = true := by decide +kernel
theorem at68596p1 : part 68596 1 = true := by decide +kernel
theorem at68596p2 : part 68596 2 = true := by decide +kernel
theorem at68596p3 : part 68596 3 = true := by decide +kernel
theorem tested68596 : Done 68596 68597 := one (join at68596p0 at68596p1 at68596p2 at68596p3)
theorem at68597 : batch kept 68597 2 = true := by decide +kernel
theorem tested68597 : Done 68597 68599 := lane at68597
theorem at68599 : job kept 68599 = true := by decide +kernel
theorem tested68599 : Done 68599 68600 := one at68599
theorem at68600 : job kept 68600 = true := by decide +kernel
theorem tested68600 : Done 68600 68601 := one at68600
theorem at68601p0 : part 68601 0 = true := by decide +kernel
theorem at68601p1 : part 68601 1 = true := by decide +kernel
theorem at68601p2 : part 68601 2 = true := by decide +kernel
theorem at68601p3 : part 68601 3 = true := by decide +kernel
theorem tested68601 : Done 68601 68602 := one (join at68601p0 at68601p1 at68601p2 at68601p3)
theorem at68602 : job kept 68602 = true := by decide +kernel
theorem tested68602 : Done 68602 68603 := one at68602
theorem at68603 : job kept 68603 = true := by decide +kernel
theorem tested68603 : Done 68603 68604 := one at68603
theorem at68604 : job kept 68604 = true := by decide +kernel
theorem tested68604 : Done 68604 68605 := one at68604
theorem at68605 : batch kept 68605 2 = true := by decide +kernel
theorem tested68605 : Done 68605 68607 := lane at68605
theorem at68607 : job kept 68607 = true := by decide +kernel
theorem tested68607 : Done 68607 68608 := one at68607
theorem at68608 : job kept 68608 = true := by decide +kernel
theorem tested68608 : Done 68608 68609 := one at68608
theorem at68609 : job kept 68609 = true := by decide +kernel
theorem tested68609 : Done 68609 68610 := one at68609
theorem at68610 : job kept 68610 = true := by decide +kernel
theorem tested68610 : Done 68610 68611 := one at68610
theorem at68611 : batch kept 68611 2 = true := by decide +kernel
theorem tested68611 : Done 68611 68613 := lane at68611
theorem at68613 : job kept 68613 = true := by decide +kernel
theorem tested68613 : Done 68613 68614 := one at68613
theorem at68614 : job kept 68614 = true := by decide +kernel
theorem tested68614 : Done 68614 68615 := one at68614
theorem at68615 : job kept 68615 = true := by decide +kernel
theorem tested68615 : Done 68615 68616 := one at68615
theorem at68616 : job kept 68616 = true := by decide +kernel
theorem tested68616 : Done 68616 68617 := one at68616
theorem at68617 : job kept 68617 = true := by decide +kernel
theorem tested68617 : Done 68617 68618 := one at68617
theorem at68618 : batch kept 68618 2 = true := by decide +kernel
theorem tested68618 : Done 68618 68620 := lane at68618
theorem at68620p0 : part 68620 0 = true := by decide +kernel
theorem at68620p1 : part 68620 1 = true := by decide +kernel
theorem at68620p2 : part 68620 2 = true := by decide +kernel
theorem at68620p3 : part 68620 3 = true := by decide +kernel
theorem tested68620 : Done 68620 68621 := one (join at68620p0 at68620p1 at68620p2 at68620p3)
theorem at68621 : batch kept 68621 2 = true := by decide +kernel
theorem tested68621 : Done 68621 68623 := lane at68621
theorem at68623 : batch kept 68623 2 = true := by decide +kernel
theorem tested68623 : Done 68623 68625 := lane at68623
theorem at68625 : job kept 68625 = true := by decide +kernel
theorem tested68625 : Done 68625 68626 := one at68625
theorem at68626 : job kept 68626 = true := by decide +kernel
theorem tested68626 : Done 68626 68627 := one at68626
theorem at68627 : batch kept 68627 2 = true := by decide +kernel
theorem tested68627 : Done 68627 68629 := lane at68627
theorem at68629 : job kept 68629 = true := by decide +kernel
theorem tested68629 : Done 68629 68630 := one at68629
theorem at68630 : batch kept 68630 2 = true := by decide +kernel
theorem tested68630 : Done 68630 68632 := lane at68630
theorem at68632 : job kept 68632 = true := by decide +kernel
theorem tested68632 : Done 68632 68633 := one at68632
theorem at68633 : job kept 68633 = true := by decide +kernel
theorem tested68633 : Done 68633 68634 := one at68633
theorem at68634 : job kept 68634 = true := by decide +kernel
theorem tested68634 : Done 68634 68635 := one at68634
theorem at68635 : job kept 68635 = true := by decide +kernel
theorem tested68635 : Done 68635 68636 := one at68635
theorem at68636 : batch kept 68636 2 = true := by decide +kernel
theorem tested68636 : Done 68636 68638 := lane at68636
theorem at68638 : batch kept 68638 2 = true := by decide +kernel
theorem tested68638 : Done 68638 68640 := lane at68638
theorem at68640 : job kept 68640 = true := by decide +kernel
theorem tested68640 : Done 68640 68641 := one at68640
theorem at68641p0 : part 68641 0 = true := by decide +kernel
theorem at68641p1 : part 68641 1 = true := by decide +kernel
theorem at68641p2 : part 68641 2 = true := by decide +kernel
theorem at68641p3 : part 68641 3 = true := by decide +kernel
theorem tested68641 : Done 68641 68642 := one (join at68641p0 at68641p1 at68641p2 at68641p3)
theorem at68642 : batch kept 68642 2 = true := by decide +kernel
theorem tested68642 : Done 68642 68644 := lane at68642
theorem at68644p0 : part 68644 0 = true := by decide +kernel
theorem at68644p1 : part 68644 1 = true := by decide +kernel
theorem at68644p2 : part 68644 2 = true := by decide +kernel
theorem at68644p3 : part 68644 3 = true := by decide +kernel
theorem tested68644 : Done 68644 68645 := one (join at68644p0 at68644p1 at68644p2 at68644p3)
theorem at68645 : batch kept 68645 2 = true := by decide +kernel
theorem tested68645 : Done 68645 68647 := lane at68645
theorem at68647 : batch kept 68647 2 = true := by decide +kernel
theorem tested68647 : Done 68647 68649 := lane at68647
theorem at68649 : job kept 68649 = true := by decide +kernel
theorem tested68649 : Done 68649 68650 := one at68649
theorem at68650 : job kept 68650 = true := by decide +kernel
theorem tested68650 : Done 68650 68651 := one at68650
theorem at68651 : batch kept 68651 2 = true := by decide +kernel
theorem tested68651 : Done 68651 68653 := lane at68651
theorem at68653 : batch kept 68653 3 = true := by decide +kernel
theorem tested68653 : Done 68653 68656 := lane at68653
theorem at68656 : job kept 68656 = true := by decide +kernel
theorem tested68656 : Done 68656 68657 := one at68656
theorem at68657 : job kept 68657 = true := by decide +kernel
theorem tested68657 : Done 68657 68658 := one at68657
theorem at68658 : job kept 68658 = true := by decide +kernel
theorem tested68658 : Done 68658 68659 := one at68658
theorem at68659 : batch kept 68659 2 = true := by decide +kernel
theorem tested68659 : Done 68659 68661 := lane at68659
theorem at68661 : job kept 68661 = true := by decide +kernel
theorem tested68661 : Done 68661 68662 := one at68661
theorem at68662 : job kept 68662 = true := by decide +kernel
theorem tested68662 : Done 68662 68663 := one at68662
theorem at68663 : job kept 68663 = true := by decide +kernel
theorem tested68663 : Done 68663 68664 := one at68663
theorem at68664 : job kept 68664 = true := by decide +kernel
theorem tested68664 : Done 68664 68665 := one at68664
theorem at68665p0 : part 68665 0 = true := by decide +kernel
theorem at68665p1 : part 68665 1 = true := by decide +kernel
theorem at68665p2 : part 68665 2 = true := by decide +kernel
theorem at68665p3 : part 68665 3 = true := by decide +kernel
theorem tested68665 : Done 68665 68666 := one (join at68665p0 at68665p1 at68665p2 at68665p3)
theorem at68666 : batch kept 68666 2 = true := by decide +kernel
theorem tested68666 : Done 68666 68668 := lane at68666
theorem at68668 : job kept 68668 = true := by decide +kernel
theorem tested68668 : Done 68668 68669 := one at68668
theorem at68669 : batch kept 68669 2 = true := by decide +kernel
theorem tested68669 : Done 68669 68671 := lane at68669
theorem at68671 : job kept 68671 = true := by decide +kernel
theorem tested68671 : Done 68671 68672 := one at68671
theorem at68672 : batch kept 68672 2 = true := by decide +kernel
theorem tested68672 : Done 68672 68674 := lane at68672
theorem at68674 : job kept 68674 = true := by decide +kernel
theorem tested68674 : Done 68674 68675 := one at68674
theorem at68675 : job kept 68675 = true := by decide +kernel
theorem tested68675 : Done 68675 68676 := one at68675
theorem at68676p0 : part 68676 0 = true := by decide +kernel
theorem at68676p1 : part 68676 1 = true := by decide +kernel
theorem at68676p2 : part 68676 2 = true := by decide +kernel
theorem at68676p3 : part 68676 3 = true := by decide +kernel
theorem tested68676 : Done 68676 68677 := one (join at68676p0 at68676p1 at68676p2 at68676p3)
theorem at68677 : batch kept 68677 2 = true := by decide +kernel
theorem tested68677 : Done 68677 68679 := lane at68677
theorem at68679 : job kept 68679 = true := by decide +kernel
theorem tested68679 : Done 68679 68680 := one at68679
theorem at68680 : job kept 68680 = true := by decide +kernel
theorem tested68680 : Done 68680 68681 := one at68680
theorem at68681 : batch kept 68681 2 = true := by decide +kernel
theorem tested68681 : Done 68681 68683 := lane at68681
theorem at68683 : batch kept 68683 2 = true := by decide +kernel
theorem tested68683 : Done 68683 68685 := lane at68683
theorem at68685 : job kept 68685 = true := by decide +kernel
theorem tested68685 : Done 68685 68686 := one at68685
theorem at68686p0 : part 68686 0 = true := by decide +kernel
theorem at68686p1 : part 68686 1 = true := by decide +kernel
theorem at68686p2 : part 68686 2 = true := by decide +kernel
theorem at68686p3 : part 68686 3 = true := by decide +kernel
theorem tested68686 : Done 68686 68687 := one (join at68686p0 at68686p1 at68686p2 at68686p3)
theorem at68687 : batch kept 68687 2 = true := by decide +kernel
theorem tested68687 : Done 68687 68689 := lane at68687
theorem at68689p0 : part 68689 0 = true := by decide +kernel
theorem at68689p1 : part 68689 1 = true := by decide +kernel
theorem at68689p2 : part 68689 2 = true := by decide +kernel
theorem at68689p3 : part 68689 3 = true := by decide +kernel
theorem tested68689 : Done 68689 68690 := one (join at68689p0 at68689p1 at68689p2 at68689p3)
theorem at68690 : batch kept 68690 2 = true := by decide +kernel
theorem tested68690 : Done 68690 68692 := lane at68690
theorem at68692 : job kept 68692 = true := by decide +kernel
theorem tested68692 : Done 68692 68693 := one at68692
theorem at68693 : batch kept 68693 2 = true := by decide +kernel
theorem tested68693 : Done 68693 68695 := lane at68693
theorem at68695 : batch kept 68695 2 = true := by decide +kernel
theorem tested68695 : Done 68695 68697 := lane at68695
theorem at68697 : job kept 68697 = true := by decide +kernel
theorem tested68697 : Done 68697 68698 := one at68697
theorem at68698 : batch kept 68698 2 = true := by decide +kernel
theorem tested68698 : Done 68698 68700 := lane at68698
theorem at68700 : job kept 68700 = true := by decide +kernel
theorem tested68700 : Done 68700 68701 := one at68700
theorem at68701 : batch kept 68701 2 = true := by decide +kernel
theorem tested68701 : Done 68701 68703 := lane at68701
theorem at68703 : job kept 68703 = true := by decide +kernel
theorem tested68703 : Done 68703 68704 := one at68703
theorem at68704p0 : part 68704 0 = true := by decide +kernel
theorem at68704p1 : part 68704 1 = true := by decide +kernel
theorem at68704p2 : part 68704 2 = true := by decide +kernel
theorem at68704p3 : part 68704 3 = true := by decide +kernel
theorem tested68704 : Done 68704 68705 := one (join at68704p0 at68704p1 at68704p2 at68704p3)
theorem at68705 : job kept 68705 = true := by decide +kernel
theorem tested68705 : Done 68705 68706 := one at68705
theorem at68706 : job kept 68706 = true := by decide +kernel
theorem tested68706 : Done 68706 68707 := one at68706
theorem at68707 : batch kept 68707 2 = true := by decide +kernel
theorem tested68707 : Done 68707 68709 := lane at68707
theorem at68709 : job kept 68709 = true := by decide +kernel
theorem tested68709 : Done 68709 68710 := one at68709
theorem at68710 : job kept 68710 = true := by decide +kernel
theorem tested68710 : Done 68710 68711 := one at68710
theorem at68711 : batch kept 68711 2 = true := by decide +kernel
theorem tested68711 : Done 68711 68713 := lane at68711
theorem at68713p0 : part 68713 0 = true := by decide +kernel
theorem at68713p1 : part 68713 1 = true := by decide +kernel
theorem at68713p2 : part 68713 2 = true := by decide +kernel
theorem at68713p3 : part 68713 3 = true := by decide +kernel
theorem tested68713 : Done 68713 68714 := one (join at68713p0 at68713p1 at68713p2 at68713p3)
theorem at68714 : batch kept 68714 2 = true := by decide +kernel
theorem tested68714 : Done 68714 68716 := lane at68714
theorem at68716 : job kept 68716 = true := by decide +kernel
theorem tested68716 : Done 68716 68717 := one at68716
theorem at68717 : batch kept 68717 2 = true := by decide +kernel
theorem tested68717 : Done 68717 68719 := lane at68717
theorem at68719 : job kept 68719 = true := by decide +kernel
theorem tested68719 : Done 68719 68720 := one at68719
theorem at68720 : job kept 68720 = true := by decide +kernel
theorem tested68720 : Done 68720 68721 := one at68720
theorem at68721p0 : part 68721 0 = true := by decide +kernel
theorem at68721p1 : part 68721 1 = true := by decide +kernel
theorem at68721p2 : part 68721 2 = true := by decide +kernel
theorem at68721p3 : part 68721 3 = true := by decide +kernel
theorem tested68721 : Done 68721 68722 := one (join at68721p0 at68721p1 at68721p2 at68721p3)
theorem at68722 : batch kept 68722 2 = true := by decide +kernel
theorem tested68722 : Done 68722 68724 := lane at68722
theorem at68724 : job kept 68724 = true := by decide +kernel
theorem tested68724 : Done 68724 68725 := one at68724
theorem at68725 : job kept 68725 = true := by decide +kernel
theorem tested68725 : Done 68725 68726 := one at68725
theorem at68726 : batch kept 68726 2 = true := by decide +kernel
theorem tested68726 : Done 68726 68728 := lane at68726
theorem at68728 : job kept 68728 = true := by decide +kernel
theorem tested68728 : Done 68728 68729 := one at68728
theorem at68729 : job kept 68729 = true := by decide +kernel
theorem tested68729 : Done 68729 68730 := one at68729
theorem at68730 : job kept 68730 = true := by decide +kernel
theorem tested68730 : Done 68730 68731 := one at68730
theorem at68731 : batch kept 68731 2 = true := by decide +kernel
theorem tested68731 : Done 68731 68733 := lane at68731
theorem at68733 : job kept 68733 = true := by decide +kernel
theorem tested68733 : Done 68733 68734 := one at68733
theorem at68734p0 : part 68734 0 = true := by decide +kernel
theorem at68734p1 : part 68734 1 = true := by decide +kernel
theorem at68734p2 : part 68734 2 = true := by decide +kernel
theorem at68734p3 : part 68734 3 = true := by decide +kernel
theorem tested68734 : Done 68734 68735 := one (join at68734p0 at68734p1 at68734p2 at68734p3)
theorem at68735 : job kept 68735 = true := by decide +kernel
theorem tested68735 : Done 68735 68736 := one at68735
theorem at68736 : job kept 68736 = true := by decide +kernel
theorem tested68736 : Done 68736 68737 := one at68736
theorem at68737 : job kept 68737 = true := by decide +kernel
theorem tested68737 : Done 68737 68738 := one at68737
theorem at68738 : batch kept 68738 2 = true := by decide +kernel
theorem tested68738 : Done 68738 68740 := lane at68738
theorem at68740 : job kept 68740 = true := by decide +kernel
theorem tested68740 : Done 68740 68741 := one at68740
theorem at68741 : batch kept 68741 2 = true := by decide +kernel
theorem tested68741 : Done 68741 68743 := lane at68741

theorem page68435 : Done 68435 68743 :=
  (pair (pair (pair (pair (pair (pair (pair tested68435 (pair tested68436 tested68437)) (pair (pair tested68440 tested68441) (pair tested68442 tested68444))) (pair (pair tested68446 (pair tested68447 tested68449)) (pair (pair tested68450 tested68452) (pair tested68453 tested68454)))) (pair (pair (pair tested68455 (pair tested68456 tested68457)) (pair (pair tested68458 tested68460) (pair tested68461 tested68462))) (pair (pair tested68464 (pair tested68465 tested68466)) (pair (pair tested68467 tested68469) (pair tested68470 tested68471))))) (pair (pair (pair (pair tested68473 (pair tested68474 tested68476)) (pair (pair tested68477 tested68479) (pair tested68480 tested68481))) (pair (pair tested68482 (pair tested68483 tested68484)) (pair (pair tested68485 tested68487) (pair tested68488 tested68489)))) (pair (pair (pair tested68490 (pair tested68491 tested68493)) (pair (pair tested68494 tested68495) (pair tested68496 tested68497))) (pair (pair (pair tested68498 tested68500) (pair tested68501 tested68503)) (pair (pair tested68504 tested68505) (pair tested68506 tested68507)))))) (pair (pair (pair (pair (pair tested68509 (pair tested68511 tested68512)) (pair (pair tested68513 tested68514) (pair tested68515 tested68516))) (pair (pair tested68518 (pair tested68519 tested68521)) (pair (pair tested68522 tested68524) (pair tested68525 tested68527)))) (pair (pair (pair tested68529 (pair tested68530 tested68531)) (pair (pair tested68532 tested68533) (pair tested68536 tested68537))) (pair (pair (pair tested68539 tested68540) (pair tested68542 tested68544)) (pair (pair tested68545 tested68546) (pair tested68548 tested68549))))) (pair (pair (pair (pair tested68550 (pair tested68551 tested68553)) (pair (pair tested68554 tested68555) (pair tested68556 tested68557))) (pair (pair tested68559 (pair tested68560 tested68561)) (pair (pair tested68563 tested68565) (pair tested68566 tested68567)))) (pair (pair (pair tested68569 (pair tested68570 tested68572)) (pair (pair tested68573 tested68574) (pair tested68575 tested68577))) (pair (pair (pair tested68578 tested68579) (pair tested68580 tested68581)) (pair (pair tested68582 tested68584) (pair tested68585 tested68586))))))) (pair (pair (pair (pair (pair (pair tested68587 (pair tested68589 tested68590)) (pair (pair tested68591 tested68593) (pair tested68594 tested68596))) (pair (pair tested68597 (pair tested68599 tested68600)) (pair (pair tested68601 tested68602) (pair tested68603 tested68604)))) (pair (pair (pair tested68605 (pair tested68607 tested68608)) (pair (pair tested68609 tested68610) (pair tested68611 tested68613))) (pair (pair tested68614 (pair tested68615 tested68616)) (pair (pair tested68617 tested68618) (pair tested68620 tested68621))))) (pair (pair (pair (pair tested68623 (pair tested68625 tested68626)) (pair (pair tested68627 tested68629) (pair tested68630 tested68632))) (pair (pair tested68633 (pair tested68634 tested68635)) (pair (pair tested68636 tested68638) (pair tested68640 tested68641)))) (pair (pair (pair tested68642 (pair tested68644 tested68645)) (pair (pair tested68647 tested68649) (pair tested68650 tested68651))) (pair (pair (pair tested68653 tested68656) (pair tested68657 tested68658)) (pair (pair tested68659 tested68661) (pair tested68662 tested68663)))))) (pair (pair (pair (pair (pair tested68664 (pair tested68665 tested68666)) (pair (pair tested68668 tested68669) (pair tested68671 tested68672))) (pair (pair tested68674 (pair tested68675 tested68676)) (pair (pair tested68677 tested68679) (pair tested68680 tested68681)))) (pair (pair (pair tested68683 (pair tested68685 tested68686)) (pair (pair tested68687 tested68689) (pair tested68690 tested68692))) (pair (pair (pair tested68693 tested68695) (pair tested68697 tested68698)) (pair (pair tested68700 tested68701) (pair tested68703 tested68704))))) (pair (pair (pair (pair tested68705 (pair tested68706 tested68707)) (pair (pair tested68709 tested68710) (pair tested68711 tested68713))) (pair (pair tested68714 (pair tested68716 tested68717)) (pair (pair tested68719 tested68720) (pair tested68721 tested68722)))) (pair (pair (pair tested68724 (pair tested68725 tested68726)) (pair (pair tested68728 tested68729) (pair tested68730 tested68731))) (pair (pair (pair tested68733 tested68734) (pair tested68735 tested68736)) (pair (pair tested68737 tested68738) (pair tested68740 tested68741))))))))

end A366724.Junco
#print axioms A366724.Junco.page68435
