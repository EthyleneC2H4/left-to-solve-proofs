import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at56509 : job kept 56509 = true := by decide +kernel
theorem tested56509 : Done 56509 56510 := one at56509
theorem at56510 : batch kept 56510 2 = true := by decide +kernel
theorem tested56510 : Done 56510 56512 := lane at56510
theorem at56512p0 : part 56512 0 = true := by decide +kernel
theorem at56512p1 : part 56512 1 = true := by decide +kernel
theorem at56512p2 : part 56512 2 = true := by decide +kernel
theorem at56512p3 : part 56512 3 = true := by decide +kernel
theorem tested56512 : Done 56512 56513 := one (join at56512p0 at56512p1 at56512p2 at56512p3)
theorem at56513 : job kept 56513 = true := by decide +kernel
theorem tested56513 : Done 56513 56514 := one at56513
theorem at56514 : job kept 56514 = true := by decide +kernel
theorem tested56514 : Done 56514 56515 := one at56514
theorem at56515 : job kept 56515 = true := by decide +kernel
theorem tested56515 : Done 56515 56516 := one at56515
theorem at56516 : batch kept 56516 2 = true := by decide +kernel
theorem tested56516 : Done 56516 56518 := lane at56516
theorem at56518 : job kept 56518 = true := by decide +kernel
theorem tested56518 : Done 56518 56519 := one at56518
theorem at56519 : job kept 56519 = true := by decide +kernel
theorem tested56519 : Done 56519 56520 := one at56519
theorem at56520 : job kept 56520 = true := by decide +kernel
theorem tested56520 : Done 56520 56521 := one at56520
theorem at56521p0 : part 56521 0 = true := by decide +kernel
theorem at56521p1 : part 56521 1 = true := by decide +kernel
theorem at56521p2 : part 56521 2 = true := by decide +kernel
theorem at56521p3 : part 56521 3 = true := by decide +kernel
theorem tested56521 : Done 56521 56522 := one (join at56521p0 at56521p1 at56521p2 at56521p3)
theorem at56522 : batch kept 56522 2 = true := by decide +kernel
theorem tested56522 : Done 56522 56524 := lane at56522
theorem at56524p0 : part 56524 0 = true := by decide +kernel
theorem at56524p1 : part 56524 1 = true := by decide +kernel
theorem at56524p2 : part 56524 2 = true := by decide +kernel
theorem at56524p3 : part 56524 3 = true := by decide +kernel
theorem tested56524 : Done 56524 56525 := one (join at56524p0 at56524p1 at56524p2 at56524p3)
theorem at56525 : job kept 56525 = true := by decide +kernel
theorem tested56525 : Done 56525 56526 := one at56525
theorem at56526 : job kept 56526 = true := by decide +kernel
theorem tested56526 : Done 56526 56527 := one at56526
theorem at56527 : batch kept 56527 2 = true := by decide +kernel
theorem tested56527 : Done 56527 56529 := lane at56527
theorem at56529 : job kept 56529 = true := by decide +kernel
theorem tested56529 : Done 56529 56530 := one at56529
theorem at56530 : job kept 56530 = true := by decide +kernel
theorem tested56530 : Done 56530 56531 := one at56530
theorem at56531 : batch kept 56531 2 = true := by decide +kernel
theorem tested56531 : Done 56531 56533 := lane at56531
theorem at56533 : job kept 56533 = true := by decide +kernel
theorem tested56533 : Done 56533 56534 := one at56533
theorem at56534 : batch kept 56534 2 = true := by decide +kernel
theorem tested56534 : Done 56534 56536 := lane at56534
theorem at56536p0 : part 56536 0 = true := by decide +kernel
theorem at56536p1 : part 56536 1 = true := by decide +kernel
theorem at56536p2 : part 56536 2 = true := by decide +kernel
theorem at56536p3 : part 56536 3 = true := by decide +kernel
theorem tested56536 : Done 56536 56537 := one (join at56536p0 at56536p1 at56536p2 at56536p3)
theorem at56537 : job kept 56537 = true := by decide +kernel
theorem tested56537 : Done 56537 56538 := one at56537
theorem at56538 : job kept 56538 = true := by decide +kernel
theorem tested56538 : Done 56538 56539 := one at56538
theorem at56539 : job kept 56539 = true := by decide +kernel
theorem tested56539 : Done 56539 56540 := one at56539
theorem at56540 : job kept 56540 = true := by decide +kernel
theorem tested56540 : Done 56540 56541 := one at56540
theorem at56541 : job kept 56541 = true := by decide +kernel
theorem tested56541 : Done 56541 56542 := one at56541
theorem at56542 : batch kept 56542 2 = true := by decide +kernel
theorem tested56542 : Done 56542 56544 := lane at56542
theorem at56544 : job kept 56544 = true := by decide +kernel
theorem tested56544 : Done 56544 56545 := one at56544
theorem at56545p0 : part 56545 0 = true := by decide +kernel
theorem at56545p1 : part 56545 1 = true := by decide +kernel
theorem at56545p2 : part 56545 2 = true := by decide +kernel
theorem at56545p3 : part 56545 3 = true := by decide +kernel
theorem tested56545 : Done 56545 56546 := one (join at56545p0 at56545p1 at56545p2 at56545p3)
theorem at56546 : batch kept 56546 2 = true := by decide +kernel
theorem tested56546 : Done 56546 56548 := lane at56546
theorem at56548p0 : part 56548 0 = true := by decide +kernel
theorem at56548p1 : part 56548 1 = true := by decide +kernel
theorem at56548p2 : part 56548 2 = true := by decide +kernel
theorem at56548p3 : part 56548 3 = true := by decide +kernel
theorem tested56548 : Done 56548 56549 := one (join at56548p0 at56548p1 at56548p2 at56548p3)
theorem at56549 : batch kept 56549 2 = true := by decide +kernel
theorem tested56549 : Done 56549 56551 := lane at56549
theorem at56551 : job kept 56551 = true := by decide +kernel
theorem tested56551 : Done 56551 56552 := one at56551
theorem at56552 : job kept 56552 = true := by decide +kernel
theorem tested56552 : Done 56552 56553 := one at56552
theorem at56553 : job kept 56553 = true := by decide +kernel
theorem tested56553 : Done 56553 56554 := one at56553
theorem at56554p0 : part 56554 0 = true := by decide +kernel
theorem at56554p1 : part 56554 1 = true := by decide +kernel
theorem at56554p2 : part 56554 2 = true := by decide +kernel
theorem at56554p3 : part 56554 3 = true := by decide +kernel
theorem tested56554 : Done 56554 56555 := one (join at56554p0 at56554p1 at56554p2 at56554p3)
theorem at56555 : job kept 56555 = true := by decide +kernel
theorem tested56555 : Done 56555 56556 := one at56555
theorem at56556 : job kept 56556 = true := by decide +kernel
theorem tested56556 : Done 56556 56557 := one at56556
theorem at56557 : batch kept 56557 2 = true := by decide +kernel
theorem tested56557 : Done 56557 56559 := lane at56557
theorem at56559 : job kept 56559 = true := by decide +kernel
theorem tested56559 : Done 56559 56560 := one at56559
theorem at56560 : job kept 56560 = true := by decide +kernel
theorem tested56560 : Done 56560 56561 := one at56560
theorem at56561 : job kept 56561 = true := by decide +kernel
theorem tested56561 : Done 56561 56562 := one at56561
theorem at56562 : job kept 56562 = true := by decide +kernel
theorem tested56562 : Done 56562 56563 := one at56562
theorem at56563 : batch kept 56563 2 = true := by decide +kernel
theorem tested56563 : Done 56563 56565 := lane at56563
theorem at56565 : job kept 56565 = true := by decide +kernel
theorem tested56565 : Done 56565 56566 := one at56565
theorem at56566p0 : part 56566 0 = true := by decide +kernel
theorem at56566p1 : part 56566 1 = true := by decide +kernel
theorem at56566p2 : part 56566 2 = true := by decide +kernel
theorem at56566p3 : part 56566 3 = true := by decide +kernel
theorem tested56566 : Done 56566 56567 := one (join at56566p0 at56566p1 at56566p2 at56566p3)
theorem at56567 : job kept 56567 = true := by decide +kernel
theorem tested56567 : Done 56567 56568 := one at56567
theorem at56568 : job kept 56568 = true := by decide +kernel
theorem tested56568 : Done 56568 56569 := one at56568
theorem at56569p0 : part 56569 0 = true := by decide +kernel
theorem at56569p1 : part 56569 1 = true := by decide +kernel
theorem at56569p2 : part 56569 2 = true := by decide +kernel
theorem at56569p3 : part 56569 3 = true := by decide +kernel
theorem tested56569 : Done 56569 56570 := one (join at56569p0 at56569p1 at56569p2 at56569p3)
theorem at56570 : batch kept 56570 2 = true := by decide +kernel
theorem tested56570 : Done 56570 56572 := lane at56570
theorem at56572 : job kept 56572 = true := by decide +kernel
theorem tested56572 : Done 56572 56573 := one at56572
theorem at56573 : batch kept 56573 2 = true := by decide +kernel
theorem tested56573 : Done 56573 56575 := lane at56573
theorem at56575 : job kept 56575 = true := by decide +kernel
theorem tested56575 : Done 56575 56576 := one at56575
theorem at56576 : job kept 56576 = true := by decide +kernel
theorem tested56576 : Done 56576 56577 := one at56576
theorem at56577 : job kept 56577 = true := by decide +kernel
theorem tested56577 : Done 56577 56578 := one at56577
theorem at56578 : batch kept 56578 2 = true := by decide +kernel
theorem tested56578 : Done 56578 56580 := lane at56578
theorem at56580p0 : part 56580 0 = true := by decide +kernel
theorem at56580p1 : part 56580 1 = true := by decide +kernel
theorem at56580p2 : part 56580 2 = true := by decide +kernel
theorem at56580p3 : part 56580 3 = true := by decide +kernel
theorem tested56580 : Done 56580 56581 := one (join at56580p0 at56580p1 at56580p2 at56580p3)
theorem at56581 : job kept 56581 = true := by decide +kernel
theorem tested56581 : Done 56581 56582 := one at56581
theorem at56582 : batch kept 56582 2 = true := by decide +kernel
theorem tested56582 : Done 56582 56584 := lane at56582
theorem at56584p0 : part 56584 0 = true := by decide +kernel
theorem at56584p1 : part 56584 1 = true := by decide +kernel
theorem at56584p2 : part 56584 2 = true := by decide +kernel
theorem at56584p3 : part 56584 3 = true := by decide +kernel
theorem tested56584 : Done 56584 56585 := one (join at56584p0 at56584p1 at56584p2 at56584p3)
theorem at56585 : job kept 56585 = true := by decide +kernel
theorem tested56585 : Done 56585 56586 := one at56585
theorem at56586 : job kept 56586 = true := by decide +kernel
theorem tested56586 : Done 56586 56587 := one at56586
theorem at56587 : batch kept 56587 2 = true := by decide +kernel
theorem tested56587 : Done 56587 56589 := lane at56587
theorem at56589 : job kept 56589 = true := by decide +kernel
theorem tested56589 : Done 56589 56590 := one at56589
theorem at56590p0 : part 56590 0 = true := by decide +kernel
theorem at56590p1 : part 56590 1 = true := by decide +kernel
theorem at56590p2 : part 56590 2 = true := by decide +kernel
theorem at56590p3 : part 56590 3 = true := by decide +kernel
theorem tested56590 : Done 56590 56591 := one (join at56590p0 at56590p1 at56590p2 at56590p3)
theorem at56591 : batch kept 56591 2 = true := by decide +kernel
theorem tested56591 : Done 56591 56593 := lane at56591
theorem at56593 : job kept 56593 = true := by decide +kernel
theorem tested56593 : Done 56593 56594 := one at56593
theorem at56594 : batch kept 56594 2 = true := by decide +kernel
theorem tested56594 : Done 56594 56596 := lane at56594
theorem at56596p0 : part 56596 0 = true := by decide +kernel
theorem at56596p1 : part 56596 1 = true := by decide +kernel
theorem at56596p2 : part 56596 2 = true := by decide +kernel
theorem at56596p3 : part 56596 3 = true := by decide +kernel
theorem tested56596 : Done 56596 56597 := one (join at56596p0 at56596p1 at56596p2 at56596p3)
theorem at56597 : batch kept 56597 2 = true := by decide +kernel
theorem tested56597 : Done 56597 56599 := lane at56597
theorem at56599 : job kept 56599 = true := by decide +kernel
theorem tested56599 : Done 56599 56600 := one at56599
theorem at56600 : job kept 56600 = true := by decide +kernel
theorem tested56600 : Done 56600 56601 := one at56600
theorem at56601p0 : part 56601 0 = true := by decide +kernel
theorem at56601p1 : part 56601 1 = true := by decide +kernel
theorem at56601p2 : part 56601 2 = true := by decide +kernel
theorem at56601p3 : part 56601 3 = true := by decide +kernel
theorem tested56601 : Done 56601 56602 := one (join at56601p0 at56601p1 at56601p2 at56601p3)
theorem at56602 : batch kept 56602 2 = true := by decide +kernel
theorem tested56602 : Done 56602 56604 := lane at56602
theorem at56604p0 : part 56604 0 = true := by decide +kernel
theorem at56604p1 : part 56604 1 = true := by decide +kernel
theorem at56604p2 : part 56604 2 = true := by decide +kernel
theorem at56604p3 : part 56604 3 = true := by decide +kernel
theorem tested56604 : Done 56604 56605 := one (join at56604p0 at56604p1 at56604p2 at56604p3)
theorem at56605 : batch kept 56605 2 = true := by decide +kernel
theorem tested56605 : Done 56605 56607 := lane at56605
theorem at56607 : job kept 56607 = true := by decide +kernel
theorem tested56607 : Done 56607 56608 := one at56607
theorem at56608p0 : part 56608 0 = true := by decide +kernel
theorem at56608p1 : part 56608 1 = true := by decide +kernel
theorem at56608p2 : part 56608 2 = true := by decide +kernel
theorem at56608p3 : part 56608 3 = true := by decide +kernel
theorem tested56608 : Done 56608 56609 := one (join at56608p0 at56608p1 at56608p2 at56608p3)
theorem at56609 : job kept 56609 = true := by decide +kernel
theorem tested56609 : Done 56609 56610 := one at56609
theorem at56610 : job kept 56610 = true := by decide +kernel
theorem tested56610 : Done 56610 56611 := one at56610
theorem at56611 : job kept 56611 = true := by decide +kernel
theorem tested56611 : Done 56611 56612 := one at56611
theorem at56612 : batch kept 56612 2 = true := by decide +kernel
theorem tested56612 : Done 56612 56614 := lane at56612
theorem at56614 : job kept 56614 = true := by decide +kernel
theorem tested56614 : Done 56614 56615 := one at56614
theorem at56615 : job kept 56615 = true := by decide +kernel
theorem tested56615 : Done 56615 56616 := one at56615
theorem at56616 : job kept 56616 = true := by decide +kernel
theorem tested56616 : Done 56616 56617 := one at56616
theorem at56617p0 : part 56617 0 = true := by decide +kernel
theorem at56617p1 : part 56617 1 = true := by decide +kernel
theorem at56617p2 : part 56617 2 = true := by decide +kernel
theorem at56617p3 : part 56617 3 = true := by decide +kernel
theorem tested56617 : Done 56617 56618 := one (join at56617p0 at56617p1 at56617p2 at56617p3)
theorem at56618 : batch kept 56618 2 = true := by decide +kernel
theorem tested56618 : Done 56618 56620 := lane at56618
theorem at56620 : job kept 56620 = true := by decide +kernel
theorem tested56620 : Done 56620 56621 := one at56620
theorem at56621 : batch kept 56621 2 = true := by decide +kernel
theorem tested56621 : Done 56621 56623 := lane at56621
theorem at56623 : job kept 56623 = true := by decide +kernel
theorem tested56623 : Done 56623 56624 := one at56623
theorem at56624 : job kept 56624 = true := by decide +kernel
theorem tested56624 : Done 56624 56625 := one at56624
theorem at56625p0 : part 56625 0 = true := by decide +kernel
theorem at56625p1 : part 56625 1 = true := by decide +kernel
theorem at56625p2 : part 56625 2 = true := by decide +kernel
theorem at56625p3 : part 56625 3 = true := by decide +kernel
theorem tested56625 : Done 56625 56626 := one (join at56625p0 at56625p1 at56625p2 at56625p3)
theorem at56626 : job kept 56626 = true := by decide +kernel
theorem tested56626 : Done 56626 56627 := one at56626
theorem at56627 : batch kept 56627 2 = true := by decide +kernel
theorem tested56627 : Done 56627 56629 := lane at56627
theorem at56629 : job kept 56629 = true := by decide +kernel
theorem tested56629 : Done 56629 56630 := one at56629
theorem at56630 : batch kept 56630 2 = true := by decide +kernel
theorem tested56630 : Done 56630 56632 := lane at56630
theorem at56632p0 : part 56632 0 = true := by decide +kernel
theorem at56632p1 : part 56632 1 = true := by decide +kernel
theorem at56632p2 : part 56632 2 = true := by decide +kernel
theorem at56632p3 : part 56632 3 = true := by decide +kernel
theorem tested56632 : Done 56632 56633 := one (join at56632p0 at56632p1 at56632p2 at56632p3)
theorem at56633 : job kept 56633 = true := by decide +kernel
theorem tested56633 : Done 56633 56634 := one at56633
theorem at56634 : job kept 56634 = true := by decide +kernel
theorem tested56634 : Done 56634 56635 := one at56634
theorem at56635 : job kept 56635 = true := by decide +kernel
theorem tested56635 : Done 56635 56636 := one at56635
theorem at56636 : batch kept 56636 2 = true := by decide +kernel
theorem tested56636 : Done 56636 56638 := lane at56636
theorem at56638 : job kept 56638 = true := by decide +kernel
theorem tested56638 : Done 56638 56639 := one at56638
theorem at56639 : job kept 56639 = true := by decide +kernel
theorem tested56639 : Done 56639 56640 := one at56639
theorem at56640 : job kept 56640 = true := by decide +kernel
theorem tested56640 : Done 56640 56641 := one at56640
theorem at56641p0 : part 56641 0 = true := by decide +kernel
theorem at56641p1 : part 56641 1 = true := by decide +kernel
theorem at56641p2 : part 56641 2 = true := by decide +kernel
theorem at56641p3 : part 56641 3 = true := by decide +kernel
theorem tested56641 : Done 56641 56642 := one (join at56641p0 at56641p1 at56641p2 at56641p3)
theorem at56642 : batch kept 56642 2 = true := by decide +kernel
theorem tested56642 : Done 56642 56644 := lane at56642
theorem at56644p0 : part 56644 0 = true := by decide +kernel
theorem at56644p1 : part 56644 1 = true := by decide +kernel
theorem at56644p2 : part 56644 2 = true := by decide +kernel
theorem at56644p3 : part 56644 3 = true := by decide +kernel
theorem tested56644 : Done 56644 56645 := one (join at56644p0 at56644p1 at56644p2 at56644p3)
theorem at56645 : job kept 56645 = true := by decide +kernel
theorem tested56645 : Done 56645 56646 := one at56645
theorem at56646 : job kept 56646 = true := by decide +kernel
theorem tested56646 : Done 56646 56647 := one at56646
theorem at56647 : batch kept 56647 2 = true := by decide +kernel
theorem tested56647 : Done 56647 56649 := lane at56647
theorem at56649 : job kept 56649 = true := by decide +kernel
theorem tested56649 : Done 56649 56650 := one at56649
theorem at56650p0 : part 56650 0 = true := by decide +kernel
theorem at56650p1 : part 56650 1 = true := by decide +kernel
theorem at56650p2 : part 56650 2 = true := by decide +kernel
theorem at56650p3 : part 56650 3 = true := by decide +kernel
theorem tested56650 : Done 56650 56651 := one (join at56650p0 at56650p1 at56650p2 at56650p3)
theorem at56651 : job kept 56651 = true := by decide +kernel
theorem tested56651 : Done 56651 56652 := one at56651
theorem at56652 : job kept 56652 = true := by decide +kernel
theorem tested56652 : Done 56652 56653 := one at56652
theorem at56653 : batch kept 56653 2 = true := by decide +kernel
theorem tested56653 : Done 56653 56655 := lane at56653
theorem at56655 : job kept 56655 = true := by decide +kernel
theorem tested56655 : Done 56655 56656 := one at56655
theorem at56656p0 : part 56656 0 = true := by decide +kernel
theorem at56656p1 : part 56656 1 = true := by decide +kernel
theorem at56656p2 : part 56656 2 = true := by decide +kernel
theorem at56656p3 : part 56656 3 = true := by decide +kernel
theorem tested56656 : Done 56656 56657 := one (join at56656p0 at56656p1 at56656p2 at56656p3)
theorem at56657 : batch kept 56657 2 = true := by decide +kernel
theorem tested56657 : Done 56657 56659 := lane at56657
theorem at56659 : job kept 56659 = true := by decide +kernel
theorem tested56659 : Done 56659 56660 := one at56659
theorem at56660 : job kept 56660 = true := by decide +kernel
theorem tested56660 : Done 56660 56661 := one at56660
theorem at56661 : job kept 56661 = true := by decide +kernel
theorem tested56661 : Done 56661 56662 := one at56661
theorem at56662 : batch kept 56662 2 = true := by decide +kernel
theorem tested56662 : Done 56662 56664 := lane at56662
theorem at56664p0 : part 56664 0 = true := by decide +kernel
theorem at56664p1 : part 56664 1 = true := by decide +kernel
theorem at56664p2 : part 56664 2 = true := by decide +kernel
theorem at56664p3 : part 56664 3 = true := by decide +kernel
theorem tested56664 : Done 56664 56665 := one (join at56664p0 at56664p1 at56664p2 at56664p3)
theorem at56665p0 : part 56665 0 = true := by decide +kernel
theorem at56665p1 : part 56665 1 = true := by decide +kernel
theorem at56665p2 : part 56665 2 = true := by decide +kernel
theorem at56665p3 : part 56665 3 = true := by decide +kernel
theorem tested56665 : Done 56665 56666 := one (join at56665p0 at56665p1 at56665p2 at56665p3)
theorem at56666 : batch kept 56666 2 = true := by decide +kernel
theorem tested56666 : Done 56666 56668 := lane at56666
theorem at56668 : job kept 56668 = true := by decide +kernel
theorem tested56668 : Done 56668 56669 := one at56668
theorem at56669 : batch kept 56669 2 = true := by decide +kernel
theorem tested56669 : Done 56669 56671 := lane at56669
theorem at56671 : job kept 56671 = true := by decide +kernel
theorem tested56671 : Done 56671 56672 := one at56671
theorem at56672 : job kept 56672 = true := by decide +kernel
theorem tested56672 : Done 56672 56673 := one at56672
theorem at56673 : job kept 56673 = true := by decide +kernel
theorem tested56673 : Done 56673 56674 := one at56673
theorem at56674p0 : part 56674 0 = true := by decide +kernel
theorem at56674p1 : part 56674 1 = true := by decide +kernel
theorem at56674p2 : part 56674 2 = true := by decide +kernel
theorem at56674p3 : part 56674 3 = true := by decide +kernel
theorem tested56674 : Done 56674 56675 := one (join at56674p0 at56674p1 at56674p2 at56674p3)
theorem at56675 : job kept 56675 = true := by decide +kernel
theorem tested56675 : Done 56675 56676 := one at56675
theorem at56676 : job kept 56676 = true := by decide +kernel
theorem tested56676 : Done 56676 56677 := one at56676
theorem at56677 : batch kept 56677 2 = true := by decide +kernel
theorem tested56677 : Done 56677 56679 := lane at56677
theorem at56679 : job kept 56679 = true := by decide +kernel
theorem tested56679 : Done 56679 56680 := one at56679
theorem at56680p0 : part 56680 0 = true := by decide +kernel
theorem at56680p1 : part 56680 1 = true := by decide +kernel
theorem at56680p2 : part 56680 2 = true := by decide +kernel
theorem at56680p3 : part 56680 3 = true := by decide +kernel
theorem tested56680 : Done 56680 56681 := one (join at56680p0 at56680p1 at56680p2 at56680p3)
theorem at56681 : job kept 56681 = true := by decide +kernel
theorem tested56681 : Done 56681 56682 := one at56681
theorem at56682 : batch kept 56682 2 = true := by decide +kernel
theorem tested56682 : Done 56682 56684 := lane at56682
theorem at56684 : batch kept 56684 2 = true := by decide +kernel
theorem tested56684 : Done 56684 56686 := lane at56684
theorem at56686 : job kept 56686 = true := by decide +kernel
theorem tested56686 : Done 56686 56687 := one at56686
theorem at56687 : job kept 56687 = true := by decide +kernel
theorem tested56687 : Done 56687 56688 := one at56687
theorem at56688 : job kept 56688 = true := by decide +kernel
theorem tested56688 : Done 56688 56689 := one at56688
theorem at56689p0 : part 56689 0 = true := by decide +kernel
theorem at56689p1 : part 56689 1 = true := by decide +kernel
theorem at56689p2 : part 56689 2 = true := by decide +kernel
theorem at56689p3 : part 56689 3 = true := by decide +kernel
theorem tested56689 : Done 56689 56690 := one (join at56689p0 at56689p1 at56689p2 at56689p3)
theorem at56690 : batch kept 56690 2 = true := by decide +kernel
theorem tested56690 : Done 56690 56692 := lane at56690
theorem at56692p0 : part 56692 0 = true := by decide +kernel
theorem at56692p1 : part 56692 1 = true := by decide +kernel
theorem at56692p2 : part 56692 2 = true := by decide +kernel
theorem at56692p3 : part 56692 3 = true := by decide +kernel
theorem tested56692 : Done 56692 56693 := one (join at56692p0 at56692p1 at56692p2 at56692p3)
theorem at56693 : job kept 56693 = true := by decide +kernel
theorem tested56693 : Done 56693 56694 := one at56693
theorem at56694 : job kept 56694 = true := by decide +kernel
theorem tested56694 : Done 56694 56695 := one at56694
theorem at56695 : job kept 56695 = true := by decide +kernel
theorem tested56695 : Done 56695 56696 := one at56695
theorem at56696 : job kept 56696 = true := by decide +kernel
theorem tested56696 : Done 56696 56697 := one at56696
theorem at56697 : job kept 56697 = true := by decide +kernel
theorem tested56697 : Done 56697 56698 := one at56697
theorem at56698 : job kept 56698 = true := by decide +kernel
theorem tested56698 : Done 56698 56699 := one at56698
theorem at56699 : job kept 56699 = true := by decide +kernel
theorem tested56699 : Done 56699 56700 := one at56699
theorem at56700 : job kept 56700 = true := by decide +kernel
theorem tested56700 : Done 56700 56701 := one at56700
theorem at56701 : job kept 56701 = true := by decide +kernel
theorem tested56701 : Done 56701 56702 := one at56701
theorem at56702 : batch kept 56702 2 = true := by decide +kernel
theorem tested56702 : Done 56702 56704 := lane at56702
theorem at56704p0 : part 56704 0 = true := by decide +kernel
theorem at56704p1 : part 56704 1 = true := by decide +kernel
theorem at56704p2 : part 56704 2 = true := by decide +kernel
theorem at56704p3 : part 56704 3 = true := by decide +kernel
theorem tested56704 : Done 56704 56705 := one (join at56704p0 at56704p1 at56704p2 at56704p3)
theorem at56705 : job kept 56705 = true := by decide +kernel
theorem tested56705 : Done 56705 56706 := one at56705
theorem at56706 : job kept 56706 = true := by decide +kernel
theorem tested56706 : Done 56706 56707 := one at56706
theorem at56707 : batch kept 56707 2 = true := by decide +kernel
theorem tested56707 : Done 56707 56709 := lane at56707
theorem at56709 : job kept 56709 = true := by decide +kernel
theorem tested56709 : Done 56709 56710 := one at56709
theorem at56710 : job kept 56710 = true := by decide +kernel
theorem tested56710 : Done 56710 56711 := one at56710
theorem at56711 : batch kept 56711 2 = true := by decide +kernel
theorem tested56711 : Done 56711 56713 := lane at56711
theorem at56713p0 : part 56713 0 = true := by decide +kernel
theorem at56713p1 : part 56713 1 = true := by decide +kernel
theorem at56713p2 : part 56713 2 = true := by decide +kernel
theorem at56713p3 : part 56713 3 = true := by decide +kernel
theorem tested56713 : Done 56713 56714 := one (join at56713p0 at56713p1 at56713p2 at56713p3)
theorem at56714 : batch kept 56714 2 = true := by decide +kernel
theorem tested56714 : Done 56714 56716 := lane at56714
theorem at56716p0 : part 56716 0 = true := by decide +kernel
theorem at56716p1 : part 56716 1 = true := by decide +kernel
theorem at56716p2 : part 56716 2 = true := by decide +kernel
theorem at56716p3 : part 56716 3 = true := by decide +kernel
theorem tested56716 : Done 56716 56717 := one (join at56716p0 at56716p1 at56716p2 at56716p3)
theorem at56717 : batch kept 56717 2 = true := by decide +kernel
theorem tested56717 : Done 56717 56719 := lane at56717
theorem at56719 : job kept 56719 = true := by decide +kernel
theorem tested56719 : Done 56719 56720 := one at56719
theorem at56720 : job kept 56720 = true := by decide +kernel
theorem tested56720 : Done 56720 56721 := one at56720
theorem at56721 : job kept 56721 = true := by decide +kernel
theorem tested56721 : Done 56721 56722 := one at56721
theorem at56722 : job kept 56722 = true := by decide +kernel
theorem tested56722 : Done 56722 56723 := one at56722
theorem at56723 : job kept 56723 = true := by decide +kernel
theorem tested56723 : Done 56723 56724 := one at56723
theorem at56724 : job kept 56724 = true := by decide +kernel
theorem tested56724 : Done 56724 56725 := one at56724
theorem at56725 : batch kept 56725 2 = true := by decide +kernel
theorem tested56725 : Done 56725 56727 := lane at56725
theorem at56727 : job kept 56727 = true := by decide +kernel
theorem tested56727 : Done 56727 56728 := one at56727
theorem at56728 : job kept 56728 = true := by decide +kernel
theorem tested56728 : Done 56728 56729 := one at56728
theorem at56729 : job kept 56729 = true := by decide +kernel
theorem tested56729 : Done 56729 56730 := one at56729
theorem at56730 : job kept 56730 = true := by decide +kernel
theorem tested56730 : Done 56730 56731 := one at56730
theorem at56731 : job kept 56731 = true := by decide +kernel
theorem tested56731 : Done 56731 56732 := one at56731
theorem at56732 : batch kept 56732 2 = true := by decide +kernel
theorem tested56732 : Done 56732 56734 := lane at56732
theorem at56734p0 : part 56734 0 = true := by decide +kernel
theorem at56734p1 : part 56734 1 = true := by decide +kernel
theorem at56734p2 : part 56734 2 = true := by decide +kernel
theorem at56734p3 : part 56734 3 = true := by decide +kernel
theorem tested56734 : Done 56734 56735 := one (join at56734p0 at56734p1 at56734p2 at56734p3)
theorem at56735 : job kept 56735 = true := by decide +kernel
theorem tested56735 : Done 56735 56736 := one at56735
theorem at56736p0 : part 56736 0 = true := by decide +kernel
theorem at56736p1 : part 56736 1 = true := by decide +kernel
theorem at56736p2 : part 56736 2 = true := by decide +kernel
theorem at56736p3 : part 56736 3 = true := by decide +kernel
theorem tested56736 : Done 56736 56737 := one (join at56736p0 at56736p1 at56736p2 at56736p3)
theorem at56737p0 : part 56737 0 = true := by decide +kernel
theorem at56737p1 : part 56737 1 = true := by decide +kernel
theorem at56737p2 : part 56737 2 = true := by decide +kernel
theorem at56737p3 : part 56737 3 = true := by decide +kernel
theorem tested56737 : Done 56737 56738 := one (join at56737p0 at56737p1 at56737p2 at56737p3)
theorem at56738 : batch kept 56738 2 = true := by decide +kernel
theorem tested56738 : Done 56738 56740 := lane at56738
theorem at56740p0 : part 56740 0 = true := by decide +kernel
theorem at56740p1 : part 56740 1 = true := by decide +kernel
theorem at56740p2 : part 56740 2 = true := by decide +kernel
theorem at56740p3 : part 56740 3 = true := by decide +kernel
theorem tested56740 : Done 56740 56741 := one (join at56740p0 at56740p1 at56740p2 at56740p3)
theorem at56741 : batch kept 56741 2 = true := by decide +kernel
theorem tested56741 : Done 56741 56743 := lane at56741
theorem at56743 : job kept 56743 = true := by decide +kernel
theorem tested56743 : Done 56743 56744 := one at56743
theorem at56744 : job kept 56744 = true := by decide +kernel
theorem tested56744 : Done 56744 56745 := one at56744
theorem at56745 : job kept 56745 = true := by decide +kernel
theorem tested56745 : Done 56745 56746 := one at56745
theorem at56746 : job kept 56746 = true := by decide +kernel
theorem tested56746 : Done 56746 56747 := one at56746
theorem at56747 : job kept 56747 = true := by decide +kernel
theorem tested56747 : Done 56747 56748 := one at56747
theorem at56748 : job kept 56748 = true := by decide +kernel
theorem tested56748 : Done 56748 56749 := one at56748
theorem at56749 : job kept 56749 = true := by decide +kernel
theorem tested56749 : Done 56749 56750 := one at56749
theorem at56750 : job kept 56750 = true := by decide +kernel
theorem tested56750 : Done 56750 56751 := one at56750
theorem at56751 : job kept 56751 = true := by decide +kernel
theorem tested56751 : Done 56751 56752 := one at56751
theorem at56752 : job kept 56752 = true := by decide +kernel
theorem tested56752 : Done 56752 56753 := one at56752
theorem at56753 : job kept 56753 = true := by decide +kernel
theorem tested56753 : Done 56753 56754 := one at56753
theorem at56754 : job kept 56754 = true := by decide +kernel
theorem tested56754 : Done 56754 56755 := one at56754
theorem at56755 : job kept 56755 = true := by decide +kernel
theorem tested56755 : Done 56755 56756 := one at56755

theorem page56509 : Done 56509 56756 :=
  (pair (pair (pair (pair (pair (pair (pair tested56509 (pair tested56510 tested56512)) (pair tested56513 (pair tested56514 tested56515))) (pair (pair tested56516 (pair tested56518 tested56519)) (pair tested56520 (pair tested56521 tested56522)))) (pair (pair (pair tested56524 (pair tested56525 tested56526)) (pair tested56527 (pair tested56529 tested56530))) (pair (pair tested56531 (pair tested56533 tested56534)) (pair (pair tested56536 tested56537) (pair tested56538 tested56539))))) (pair (pair (pair (pair tested56540 (pair tested56541 tested56542)) (pair tested56544 (pair tested56545 tested56546))) (pair (pair tested56548 (pair tested56549 tested56551)) (pair tested56552 (pair tested56553 tested56554)))) (pair (pair (pair tested56555 (pair tested56556 tested56557)) (pair tested56559 (pair tested56560 tested56561))) (pair (pair tested56562 (pair tested56563 tested56565)) (pair (pair tested56566 tested56567) (pair tested56568 tested56569)))))) (pair (pair (pair (pair (pair tested56570 (pair tested56572 tested56573)) (pair tested56575 (pair tested56576 tested56577))) (pair (pair tested56578 (pair tested56580 tested56581)) (pair tested56582 (pair tested56584 tested56585)))) (pair (pair (pair tested56586 (pair tested56587 tested56589)) (pair tested56590 (pair tested56591 tested56593))) (pair (pair tested56594 (pair tested56596 tested56597)) (pair (pair tested56599 tested56600) (pair tested56601 tested56602))))) (pair (pair (pair (pair tested56604 (pair tested56605 tested56607)) (pair tested56608 (pair tested56609 tested56610))) (pair (pair tested56611 (pair tested56612 tested56614)) (pair tested56615 (pair tested56616 tested56617)))) (pair (pair (pair tested56618 (pair tested56620 tested56621)) (pair tested56623 (pair tested56624 tested56625))) (pair (pair tested56626 (pair tested56627 tested56629)) (pair (pair tested56630 tested56632) (pair tested56633 tested56634))))))) (pair (pair (pair (pair (pair (pair tested56635 (pair tested56636 tested56638)) (pair tested56639 (pair tested56640 tested56641))) (pair (pair tested56642 (pair tested56644 tested56645)) (pair tested56646 (pair tested56647 tested56649)))) (pair (pair (pair tested56650 (pair tested56651 tested56652)) (pair tested56653 (pair tested56655 tested56656))) (pair (pair tested56657 (pair tested56659 tested56660)) (pair (pair tested56661 tested56662) (pair tested56664 tested56665))))) (pair (pair (pair (pair tested56666 (pair tested56668 tested56669)) (pair tested56671 (pair tested56672 tested56673))) (pair (pair tested56674 (pair tested56675 tested56676)) (pair tested56677 (pair tested56679 tested56680)))) (pair (pair (pair tested56681 (pair tested56682 tested56684)) (pair tested56686 (pair tested56687 tested56688))) (pair (pair tested56689 (pair tested56690 tested56692)) (pair (pair tested56693 tested56694) (pair tested56695 tested56696)))))) (pair (pair (pair (pair (pair tested56697 (pair tested56698 tested56699)) (pair tested56700 (pair tested56701 tested56702))) (pair (pair tested56704 (pair tested56705 tested56706)) (pair tested56707 (pair tested56709 tested56710)))) (pair (pair (pair tested56711 (pair tested56713 tested56714)) (pair tested56716 (pair tested56717 tested56719))) (pair (pair tested56720 (pair tested56721 tested56722)) (pair (pair tested56723 tested56724) (pair tested56725 tested56727))))) (pair (pair (pair (pair tested56728 (pair tested56729 tested56730)) (pair tested56731 (pair tested56732 tested56734))) (pair (pair tested56735 (pair tested56736 tested56737)) (pair tested56738 (pair tested56740 tested56741)))) (pair (pair (pair tested56743 (pair tested56744 tested56745)) (pair tested56746 (pair tested56747 tested56748))) (pair (pair tested56749 (pair tested56750 tested56751)) (pair (pair tested56752 tested56753) (pair tested56754 tested56755))))))))

end A366724.Junco
#print axioms A366724.Junco.page56509
