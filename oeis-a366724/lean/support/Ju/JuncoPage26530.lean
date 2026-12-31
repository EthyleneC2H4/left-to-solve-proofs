import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at26530 : job kept 26530 = true := by decide +kernel
theorem tested26530 : Done 26530 26531 := one at26530
theorem at26531 : job kept 26531 = true := by decide +kernel
theorem tested26531 : Done 26531 26532 := one at26531
theorem at26532 : job kept 26532 = true := by decide +kernel
theorem tested26532 : Done 26532 26533 := one at26532
theorem at26533 : batch kept 26533 2 = true := by decide +kernel
theorem tested26533 : Done 26533 26535 := lane at26533
theorem at26535 : job kept 26535 = true := by decide +kernel
theorem tested26535 : Done 26535 26536 := one at26535
theorem at26536p0 : part 26536 0 = true := by decide +kernel
theorem at26536p1 : part 26536 1 = true := by decide +kernel
theorem at26536p2 : part 26536 2 = true := by decide +kernel
theorem at26536p3 : part 26536 3 = true := by decide +kernel
theorem tested26536 : Done 26536 26537 := one (join at26536p0 at26536p1 at26536p2 at26536p3)
theorem at26537 : job kept 26537 = true := by decide +kernel
theorem tested26537 : Done 26537 26538 := one at26537
theorem at26538 : job kept 26538 = true := by decide +kernel
theorem tested26538 : Done 26538 26539 := one at26538
theorem at26539 : job kept 26539 = true := by decide +kernel
theorem tested26539 : Done 26539 26540 := one at26539
theorem at26540 : job kept 26540 = true := by decide +kernel
theorem tested26540 : Done 26540 26541 := one at26540
theorem at26541 : job kept 26541 = true := by decide +kernel
theorem tested26541 : Done 26541 26542 := one at26541
theorem at26542 : job kept 26542 = true := by decide +kernel
theorem tested26542 : Done 26542 26543 := one at26542
theorem at26543 : job kept 26543 = true := by decide +kernel
theorem tested26543 : Done 26543 26544 := one at26543
theorem at26544 : job kept 26544 = true := by decide +kernel
theorem tested26544 : Done 26544 26545 := one at26544
theorem at26545p0 : part 26545 0 = true := by decide +kernel
theorem at26545p1 : part 26545 1 = true := by decide +kernel
theorem at26545p2 : part 26545 2 = true := by decide +kernel
theorem at26545p3 : part 26545 3 = true := by decide +kernel
theorem tested26545 : Done 26545 26546 := one (join at26545p0 at26545p1 at26545p2 at26545p3)
theorem at26546 : job kept 26546 = true := by decide +kernel
theorem tested26546 : Done 26546 26547 := one at26546
theorem at26547 : job kept 26547 = true := by decide +kernel
theorem tested26547 : Done 26547 26548 := one at26547
theorem at26548 : job kept 26548 = true := by decide +kernel
theorem tested26548 : Done 26548 26549 := one at26548
theorem at26549 : job kept 26549 = true := by decide +kernel
theorem tested26549 : Done 26549 26550 := one at26549
theorem at26550 : job kept 26550 = true := by decide +kernel
theorem tested26550 : Done 26550 26551 := one at26550
theorem at26551 : job kept 26551 = true := by decide +kernel
theorem tested26551 : Done 26551 26552 := one at26551
theorem at26552 : job kept 26552 = true := by decide +kernel
theorem tested26552 : Done 26552 26553 := one at26552
theorem at26553p0 : part 26553 0 = true := by decide +kernel
theorem at26553p1 : part 26553 1 = true := by decide +kernel
theorem at26553p2 : part 26553 2 = true := by decide +kernel
theorem at26553p3 : part 26553 3 = true := by decide +kernel
theorem tested26553 : Done 26553 26554 := one (join at26553p0 at26553p1 at26553p2 at26553p3)
theorem at26554p0 : part 26554 0 = true := by decide +kernel
theorem at26554p1 : part 26554 1 = true := by decide +kernel
theorem at26554p2 : part 26554 2 = true := by decide +kernel
theorem at26554p3 : part 26554 3 = true := by decide +kernel
theorem tested26554 : Done 26554 26555 := one (join at26554p0 at26554p1 at26554p2 at26554p3)
theorem at26555 : job kept 26555 = true := by decide +kernel
theorem tested26555 : Done 26555 26556 := one at26555
theorem at26556p0 : part 26556 0 = true := by decide +kernel
theorem at26556p1 : part 26556 1 = true := by decide +kernel
theorem at26556p2 : part 26556 2 = true := by decide +kernel
theorem at26556p3 : part 26556 3 = true := by decide +kernel
theorem tested26556 : Done 26556 26557 := one (join at26556p0 at26556p1 at26556p2 at26556p3)
theorem at26557 : job kept 26557 = true := by decide +kernel
theorem tested26557 : Done 26557 26558 := one at26557
theorem at26558 : job kept 26558 = true := by decide +kernel
theorem tested26558 : Done 26558 26559 := one at26558
theorem at26559 : job kept 26559 = true := by decide +kernel
theorem tested26559 : Done 26559 26560 := one at26559
theorem at26560p0 : part 26560 0 = true := by decide +kernel
theorem at26560p1 : part 26560 1 = true := by decide +kernel
theorem at26560p2 : part 26560 2 = true := by decide +kernel
theorem at26560p3 : part 26560 3 = true := by decide +kernel
theorem tested26560 : Done 26560 26561 := one (join at26560p0 at26560p1 at26560p2 at26560p3)
theorem at26561 : job kept 26561 = true := by decide +kernel
theorem tested26561 : Done 26561 26562 := one at26561
theorem at26562 : job kept 26562 = true := by decide +kernel
theorem tested26562 : Done 26562 26563 := one at26562
theorem at26563 : job kept 26563 = true := by decide +kernel
theorem tested26563 : Done 26563 26564 := one at26563
theorem at26564 : job kept 26564 = true := by decide +kernel
theorem tested26564 : Done 26564 26565 := one at26564
theorem at26565 : job kept 26565 = true := by decide +kernel
theorem tested26565 : Done 26565 26566 := one at26565
theorem at26566p0 : part 26566 0 = true := by decide +kernel
theorem at26566p1 : part 26566 1 = true := by decide +kernel
theorem at26566p2 : part 26566 2 = true := by decide +kernel
theorem at26566p3 : part 26566 3 = true := by decide +kernel
theorem tested26566 : Done 26566 26567 := one (join at26566p0 at26566p1 at26566p2 at26566p3)
theorem at26567 : job kept 26567 = true := by decide +kernel
theorem tested26567 : Done 26567 26568 := one at26567
theorem at26568 : job kept 26568 = true := by decide +kernel
theorem tested26568 : Done 26568 26569 := one at26568
theorem at26569p0 : part 26569 0 = true := by decide +kernel
theorem at26569p1 : part 26569 1 = true := by decide +kernel
theorem at26569p2 : part 26569 2 = true := by decide +kernel
theorem at26569p3 : part 26569 3 = true := by decide +kernel
theorem tested26569 : Done 26569 26570 := one (join at26569p0 at26569p1 at26569p2 at26569p3)
theorem at26570 : job kept 26570 = true := by decide +kernel
theorem tested26570 : Done 26570 26571 := one at26570
theorem at26571 : job kept 26571 = true := by decide +kernel
theorem tested26571 : Done 26571 26572 := one at26571
theorem at26572 : job kept 26572 = true := by decide +kernel
theorem tested26572 : Done 26572 26573 := one at26572
theorem at26573 : job kept 26573 = true := by decide +kernel
theorem tested26573 : Done 26573 26574 := one at26573
theorem at26574p0 : part 26574 0 = true := by decide +kernel
theorem at26574p1 : part 26574 1 = true := by decide +kernel
theorem at26574p2 : part 26574 2 = true := by decide +kernel
theorem at26574p3 : part 26574 3 = true := by decide +kernel
theorem tested26574 : Done 26574 26575 := one (join at26574p0 at26574p1 at26574p2 at26574p3)
theorem at26575 : job kept 26575 = true := by decide +kernel
theorem tested26575 : Done 26575 26576 := one at26575
theorem at26576 : job kept 26576 = true := by decide +kernel
theorem tested26576 : Done 26576 26577 := one at26576
theorem at26577 : job kept 26577 = true := by decide +kernel
theorem tested26577 : Done 26577 26578 := one at26577
theorem at26578 : job kept 26578 = true := by decide +kernel
theorem tested26578 : Done 26578 26579 := one at26578
theorem at26579 : job kept 26579 = true := by decide +kernel
theorem tested26579 : Done 26579 26580 := one at26579
theorem at26580p0 : part 26580 0 = true := by decide +kernel
theorem at26580p1 : part 26580 1 = true := by decide +kernel
theorem at26580p2 : part 26580 2 = true := by decide +kernel
theorem at26580p3 : part 26580 3 = true := by decide +kernel
theorem tested26580 : Done 26580 26581 := one (join at26580p0 at26580p1 at26580p2 at26580p3)
theorem at26581 : job kept 26581 = true := by decide +kernel
theorem tested26581 : Done 26581 26582 := one at26581
theorem at26582 : batch kept 26582 2 = true := by decide +kernel
theorem tested26582 : Done 26582 26584 := lane at26582
theorem at26584p0 : part 26584 0 = true := by decide +kernel
theorem at26584p1 : part 26584 1 = true := by decide +kernel
theorem at26584p2 : part 26584 2 = true := by decide +kernel
theorem at26584p3 : part 26584 3 = true := by decide +kernel
theorem tested26584 : Done 26584 26585 := one (join at26584p0 at26584p1 at26584p2 at26584p3)
theorem at26585 : job kept 26585 = true := by decide +kernel
theorem tested26585 : Done 26585 26586 := one at26585
theorem at26586 : job kept 26586 = true := by decide +kernel
theorem tested26586 : Done 26586 26587 := one at26586
theorem at26587 : job kept 26587 = true := by decide +kernel
theorem tested26587 : Done 26587 26588 := one at26587
theorem at26588 : job kept 26588 = true := by decide +kernel
theorem tested26588 : Done 26588 26589 := one at26588
theorem at26589 : job kept 26589 = true := by decide +kernel
theorem tested26589 : Done 26589 26590 := one at26589
theorem at26590 : job kept 26590 = true := by decide +kernel
theorem tested26590 : Done 26590 26591 := one at26590
theorem at26591 : job kept 26591 = true := by decide +kernel
theorem tested26591 : Done 26591 26592 := one at26591
theorem at26592 : job kept 26592 = true := by decide +kernel
theorem tested26592 : Done 26592 26593 := one at26592
theorem at26593p0 : part 26593 0 = true := by decide +kernel
theorem at26593p1 : part 26593 1 = true := by decide +kernel
theorem at26593p2 : part 26593 2 = true := by decide +kernel
theorem at26593p3 : part 26593 3 = true := by decide +kernel
theorem tested26593 : Done 26593 26594 := one (join at26593p0 at26593p1 at26593p2 at26593p3)
theorem at26594 : job kept 26594 = true := by decide +kernel
theorem tested26594 : Done 26594 26595 := one at26594
theorem at26595 : job kept 26595 = true := by decide +kernel
theorem tested26595 : Done 26595 26596 := one at26595
theorem at26596p0 : part 26596 0 = true := by decide +kernel
theorem at26596p1 : part 26596 1 = true := by decide +kernel
theorem at26596p2 : part 26596 2 = true := by decide +kernel
theorem at26596p3 : part 26596 3 = true := by decide +kernel
theorem tested26596 : Done 26596 26597 := one (join at26596p0 at26596p1 at26596p2 at26596p3)
theorem at26597 : batch kept 26597 2 = true := by decide +kernel
theorem tested26597 : Done 26597 26599 := lane at26597
theorem at26599 : job kept 26599 = true := by decide +kernel
theorem tested26599 : Done 26599 26600 := one at26599
theorem at26600 : job kept 26600 = true := by decide +kernel
theorem tested26600 : Done 26600 26601 := one at26600
theorem at26601p0 : part 26601 0 = true := by decide +kernel
theorem at26601p1 : part 26601 1 = true := by decide +kernel
theorem at26601p2 : part 26601 2 = true := by decide +kernel
theorem at26601p3 : part 26601 3 = true := by decide +kernel
theorem tested26601 : Done 26601 26602 := one (join at26601p0 at26601p1 at26601p2 at26601p3)
theorem at26602 : job kept 26602 = true := by decide +kernel
theorem tested26602 : Done 26602 26603 := one at26602
theorem at26603 : job kept 26603 = true := by decide +kernel
theorem tested26603 : Done 26603 26604 := one at26603
theorem at26604 : job kept 26604 = true := by decide +kernel
theorem tested26604 : Done 26604 26605 := one at26604
theorem at26605 : job kept 26605 = true := by decide +kernel
theorem tested26605 : Done 26605 26606 := one at26605
theorem at26606 : batch kept 26606 2 = true := by decide +kernel
theorem tested26606 : Done 26606 26608 := lane at26606
theorem at26608p0 : part 26608 0 = true := by decide +kernel
theorem at26608p1 : part 26608 1 = true := by decide +kernel
theorem at26608p2 : part 26608 2 = true := by decide +kernel
theorem at26608p3 : part 26608 3 = true := by decide +kernel
theorem tested26608 : Done 26608 26609 := one (join at26608p0 at26608p1 at26608p2 at26608p3)
theorem at26609 : job kept 26609 = true := by decide +kernel
theorem tested26609 : Done 26609 26610 := one at26609
theorem at26610 : job kept 26610 = true := by decide +kernel
theorem tested26610 : Done 26610 26611 := one at26610
theorem at26611 : job kept 26611 = true := by decide +kernel
theorem tested26611 : Done 26611 26612 := one at26611
theorem at26612 : batch kept 26612 2 = true := by decide +kernel
theorem tested26612 : Done 26612 26614 := lane at26612
theorem at26614p0 : part 26614 0 = true := by decide +kernel
theorem at26614p1 : part 26614 1 = true := by decide +kernel
theorem at26614p2 : part 26614 2 = true := by decide +kernel
theorem at26614p3 : part 26614 3 = true := by decide +kernel
theorem tested26614 : Done 26614 26615 := one (join at26614p0 at26614p1 at26614p2 at26614p3)
theorem at26615 : job kept 26615 = true := by decide +kernel
theorem tested26615 : Done 26615 26616 := one at26615
theorem at26616p0 : part 26616 0 = true := by decide +kernel
theorem at26616p1 : part 26616 1 = true := by decide +kernel
theorem at26616p2 : part 26616 2 = true := by decide +kernel
theorem at26616p3 : part 26616 3 = true := by decide +kernel
theorem tested26616 : Done 26616 26617 := one (join at26616p0 at26616p1 at26616p2 at26616p3)
theorem at26617p0 : part 26617 0 = true := by decide +kernel
theorem at26617p1 : part 26617 1 = true := by decide +kernel
theorem at26617p2 : part 26617 2 = true := by decide +kernel
theorem at26617p3 : part 26617 3 = true := by decide +kernel
theorem tested26617 : Done 26617 26618 := one (join at26617p0 at26617p1 at26617p2 at26617p3)
theorem at26618 : batch kept 26618 2 = true := by decide +kernel
theorem tested26618 : Done 26618 26620 := lane at26618
theorem at26620p0 : part 26620 0 = true := by decide +kernel
theorem at26620p1 : part 26620 1 = true := by decide +kernel
theorem at26620p2 : part 26620 2 = true := by decide +kernel
theorem at26620p3 : part 26620 3 = true := by decide +kernel
theorem tested26620 : Done 26620 26621 := one (join at26620p0 at26620p1 at26620p2 at26620p3)
theorem at26621 : job kept 26621 = true := by decide +kernel
theorem tested26621 : Done 26621 26622 := one at26621
theorem at26622 : job kept 26622 = true := by decide +kernel
theorem tested26622 : Done 26622 26623 := one at26622
theorem at26623 : job kept 26623 = true := by decide +kernel
theorem tested26623 : Done 26623 26624 := one at26623
theorem at26624 : job kept 26624 = true := by decide +kernel
theorem tested26624 : Done 26624 26625 := one at26624
theorem at26625 : job kept 26625 = true := by decide +kernel
theorem tested26625 : Done 26625 26626 := one at26625
theorem at26626p0 : part 26626 0 = true := by decide +kernel
theorem at26626p1 : part 26626 1 = true := by decide +kernel
theorem at26626p2 : part 26626 2 = true := by decide +kernel
theorem at26626p3 : part 26626 3 = true := by decide +kernel
theorem tested26626 : Done 26626 26627 := one (join at26626p0 at26626p1 at26626p2 at26626p3)
theorem at26627 : job kept 26627 = true := by decide +kernel
theorem tested26627 : Done 26627 26628 := one at26627
theorem at26628 : job kept 26628 = true := by decide +kernel
theorem tested26628 : Done 26628 26629 := one at26628
theorem at26629 : job kept 26629 = true := by decide +kernel
theorem tested26629 : Done 26629 26630 := one at26629
theorem at26630 : job kept 26630 = true := by decide +kernel
theorem tested26630 : Done 26630 26631 := one at26630
theorem at26631 : job kept 26631 = true := by decide +kernel
theorem tested26631 : Done 26631 26632 := one at26631
theorem at26632 : job kept 26632 = true := by decide +kernel
theorem tested26632 : Done 26632 26633 := one at26632
theorem at26633 : job kept 26633 = true := by decide +kernel
theorem tested26633 : Done 26633 26634 := one at26633
theorem at26634 : job kept 26634 = true := by decide +kernel
theorem tested26634 : Done 26634 26635 := one at26634
theorem at26635 : job kept 26635 = true := by decide +kernel
theorem tested26635 : Done 26635 26636 := one at26635
theorem at26636 : job kept 26636 = true := by decide +kernel
theorem tested26636 : Done 26636 26637 := one at26636
theorem at26637 : job kept 26637 = true := by decide +kernel
theorem tested26637 : Done 26637 26638 := one at26637
theorem at26638 : job kept 26638 = true := by decide +kernel
theorem tested26638 : Done 26638 26639 := one at26638
theorem at26639 : job kept 26639 = true := by decide +kernel
theorem tested26639 : Done 26639 26640 := one at26639
theorem at26640 : job kept 26640 = true := by decide +kernel
theorem tested26640 : Done 26640 26641 := one at26640
theorem at26641p0 : part 26641 0 = true := by decide +kernel
theorem at26641p1 : part 26641 1 = true := by decide +kernel
theorem at26641p2 : part 26641 2 = true := by decide +kernel
theorem at26641p3 : part 26641 3 = true := by decide +kernel
theorem tested26641 : Done 26641 26642 := one (join at26641p0 at26641p1 at26641p2 at26641p3)
theorem at26642 : batch kept 26642 2 = true := by decide +kernel
theorem tested26642 : Done 26642 26644 := lane at26642
theorem at26644p0 : part 26644 0 = true := by decide +kernel
theorem at26644p1 : part 26644 1 = true := by decide +kernel
theorem at26644p2 : part 26644 2 = true := by decide +kernel
theorem at26644p3 : part 26644 3 = true := by decide +kernel
theorem tested26644 : Done 26644 26645 := one (join at26644p0 at26644p1 at26644p2 at26644p3)
theorem at26645 : job kept 26645 = true := by decide +kernel
theorem tested26645 : Done 26645 26646 := one at26645
theorem at26646 : job kept 26646 = true := by decide +kernel
theorem tested26646 : Done 26646 26647 := one at26646
theorem at26647 : job kept 26647 = true := by decide +kernel
theorem tested26647 : Done 26647 26648 := one at26647
theorem at26648 : job kept 26648 = true := by decide +kernel
theorem tested26648 : Done 26648 26649 := one at26648
theorem at26649p0 : part 26649 0 = true := by decide +kernel
theorem at26649p1 : part 26649 1 = true := by decide +kernel
theorem at26649p2 : part 26649 2 = true := by decide +kernel
theorem at26649p3 : part 26649 3 = true := by decide +kernel
theorem tested26649 : Done 26649 26650 := one (join at26649p0 at26649p1 at26649p2 at26649p3)
theorem at26650p0 : part 26650 0 = true := by decide +kernel
theorem at26650p1 : part 26650 1 = true := by decide +kernel
theorem at26650p2 : part 26650 2 = true := by decide +kernel
theorem at26650p3 : part 26650 3 = true := by decide +kernel
theorem tested26650 : Done 26650 26651 := one (join at26650p0 at26650p1 at26650p2 at26650p3)
theorem at26651 : job kept 26651 = true := by decide +kernel
theorem tested26651 : Done 26651 26652 := one at26651
theorem at26652 : job kept 26652 = true := by decide +kernel
theorem tested26652 : Done 26652 26653 := one at26652
theorem at26653 : batch kept 26653 2 = true := by decide +kernel
theorem tested26653 : Done 26653 26655 := lane at26653
theorem at26655 : job kept 26655 = true := by decide +kernel
theorem tested26655 : Done 26655 26656 := one at26655
theorem at26656p0 : part 26656 0 = true := by decide +kernel
theorem at26656p1 : part 26656 1 = true := by decide +kernel
theorem at26656p2 : part 26656 2 = true := by decide +kernel
theorem at26656p3 : part 26656 3 = true := by decide +kernel
theorem tested26656 : Done 26656 26657 := one (join at26656p0 at26656p1 at26656p2 at26656p3)
theorem at26657 : job kept 26657 = true := by decide +kernel
theorem tested26657 : Done 26657 26658 := one at26657
theorem at26658 : job kept 26658 = true := by decide +kernel
theorem tested26658 : Done 26658 26659 := one at26658
theorem at26659 : job kept 26659 = true := by decide +kernel
theorem tested26659 : Done 26659 26660 := one at26659
theorem at26660 : job kept 26660 = true := by decide +kernel
theorem tested26660 : Done 26660 26661 := one at26660
theorem at26661 : job kept 26661 = true := by decide +kernel
theorem tested26661 : Done 26661 26662 := one at26661
theorem at26662 : job kept 26662 = true := by decide +kernel
theorem tested26662 : Done 26662 26663 := one at26662
theorem at26663 : job kept 26663 = true := by decide +kernel
theorem tested26663 : Done 26663 26664 := one at26663
theorem at26664p0 : part 26664 0 = true := by decide +kernel
theorem at26664p1 : part 26664 1 = true := by decide +kernel
theorem at26664p2 : part 26664 2 = true := by decide +kernel
theorem at26664p3 : part 26664 3 = true := by decide +kernel
theorem tested26664 : Done 26664 26665 := one (join at26664p0 at26664p1 at26664p2 at26664p3)
theorem at26665p0 : part 26665 0 = true := by decide +kernel
theorem at26665p1 : part 26665 1 = true := by decide +kernel
theorem at26665p2 : part 26665 2 = true := by decide +kernel
theorem at26665p3 : part 26665 3 = true := by decide +kernel
theorem tested26665 : Done 26665 26666 := one (join at26665p0 at26665p1 at26665p2 at26665p3)
theorem at26666 : batch kept 26666 2 = true := by decide +kernel
theorem tested26666 : Done 26666 26668 := lane at26666
theorem at26668 : job kept 26668 = true := by decide +kernel
theorem tested26668 : Done 26668 26669 := one at26668
theorem at26669 : job kept 26669 = true := by decide +kernel
theorem tested26669 : Done 26669 26670 := one at26669
theorem at26670 : job kept 26670 = true := by decide +kernel
theorem tested26670 : Done 26670 26671 := one at26670
theorem at26671 : job kept 26671 = true := by decide +kernel
theorem tested26671 : Done 26671 26672 := one at26671
theorem at26672 : job kept 26672 = true := by decide +kernel
theorem tested26672 : Done 26672 26673 := one at26672
theorem at26673 : job kept 26673 = true := by decide +kernel
theorem tested26673 : Done 26673 26674 := one at26673
theorem at26674p0 : part 26674 0 = true := by decide +kernel
theorem at26674p1 : part 26674 1 = true := by decide +kernel
theorem at26674p2 : part 26674 2 = true := by decide +kernel
theorem at26674p3 : part 26674 3 = true := by decide +kernel
theorem tested26674 : Done 26674 26675 := one (join at26674p0 at26674p1 at26674p2 at26674p3)
theorem at26675 : job kept 26675 = true := by decide +kernel
theorem tested26675 : Done 26675 26676 := one at26675
theorem at26676p0 : part 26676 0 = true := by decide +kernel
theorem at26676p1 : part 26676 1 = true := by decide +kernel
theorem at26676p2 : part 26676 2 = true := by decide +kernel
theorem at26676p3 : part 26676 3 = true := by decide +kernel
theorem tested26676 : Done 26676 26677 := one (join at26676p0 at26676p1 at26676p2 at26676p3)
theorem at26677 : batch kept 26677 2 = true := by decide +kernel
theorem tested26677 : Done 26677 26679 := lane at26677
theorem at26679 : job kept 26679 = true := by decide +kernel
theorem tested26679 : Done 26679 26680 := one at26679
theorem at26680p0 : part 26680 0 = true := by decide +kernel
theorem at26680p1 : part 26680 1 = true := by decide +kernel
theorem at26680p2 : part 26680 2 = true := by decide +kernel
theorem at26680p3 : part 26680 3 = true := by decide +kernel
theorem tested26680 : Done 26680 26681 := one (join at26680p0 at26680p1 at26680p2 at26680p3)
theorem at26681 : job kept 26681 = true := by decide +kernel
theorem tested26681 : Done 26681 26682 := one at26681
theorem at26682 : job kept 26682 = true := by decide +kernel
theorem tested26682 : Done 26682 26683 := one at26682
theorem at26683 : job kept 26683 = true := by decide +kernel
theorem tested26683 : Done 26683 26684 := one at26683
theorem at26684 : job kept 26684 = true := by decide +kernel
theorem tested26684 : Done 26684 26685 := one at26684
theorem at26685 : job kept 26685 = true := by decide +kernel
theorem tested26685 : Done 26685 26686 := one at26685
theorem at26686p0 : part 26686 0 = true := by decide +kernel
theorem at26686p1 : part 26686 1 = true := by decide +kernel
theorem at26686p2 : part 26686 2 = true := by decide +kernel
theorem at26686p3 : part 26686 3 = true := by decide +kernel
theorem tested26686 : Done 26686 26687 := one (join at26686p0 at26686p1 at26686p2 at26686p3)
theorem at26687 : batch kept 26687 2 = true := by decide +kernel
theorem tested26687 : Done 26687 26689 := lane at26687
theorem at26689p0 : part 26689 0 = true := by decide +kernel
theorem at26689p1 : part 26689 1 = true := by decide +kernel
theorem at26689p2 : part 26689 2 = true := by decide +kernel
theorem at26689p3 : part 26689 3 = true := by decide +kernel
theorem tested26689 : Done 26689 26690 := one (join at26689p0 at26689p1 at26689p2 at26689p3)
theorem at26690 : job kept 26690 = true := by decide +kernel
theorem tested26690 : Done 26690 26691 := one at26690
theorem at26691 : job kept 26691 = true := by decide +kernel
theorem tested26691 : Done 26691 26692 := one at26691
theorem at26692p0 : part 26692 0 = true := by decide +kernel
theorem at26692p1 : part 26692 1 = true := by decide +kernel
theorem at26692p2 : part 26692 2 = true := by decide +kernel
theorem at26692p3 : part 26692 3 = true := by decide +kernel
theorem tested26692 : Done 26692 26693 := one (join at26692p0 at26692p1 at26692p2 at26692p3)
theorem at26693 : job kept 26693 = true := by decide +kernel
theorem tested26693 : Done 26693 26694 := one at26693
theorem at26694 : job kept 26694 = true := by decide +kernel
theorem tested26694 : Done 26694 26695 := one at26694
theorem at26695 : job kept 26695 = true := by decide +kernel
theorem tested26695 : Done 26695 26696 := one at26695
theorem at26696 : job kept 26696 = true := by decide +kernel
theorem tested26696 : Done 26696 26697 := one at26696
theorem at26697p0 : part 26697 0 = true := by decide +kernel
theorem at26697p1 : part 26697 1 = true := by decide +kernel
theorem at26697p2 : part 26697 2 = true := by decide +kernel
theorem at26697p3 : part 26697 3 = true := by decide +kernel
theorem tested26697 : Done 26697 26698 := one (join at26697p0 at26697p1 at26697p2 at26697p3)
theorem at26698 : job kept 26698 = true := by decide +kernel
theorem tested26698 : Done 26698 26699 := one at26698
theorem at26699 : job kept 26699 = true := by decide +kernel
theorem tested26699 : Done 26699 26700 := one at26699
theorem at26700p0 : part 26700 0 = true := by decide +kernel
theorem at26700p1 : part 26700 1 = true := by decide +kernel
theorem at26700p2 : part 26700 2 = true := by decide +kernel
theorem at26700p3 : part 26700 3 = true := by decide +kernel
theorem tested26700 : Done 26700 26701 := one (join at26700p0 at26700p1 at26700p2 at26700p3)
theorem at26701 : job kept 26701 = true := by decide +kernel
theorem tested26701 : Done 26701 26702 := one at26701
theorem at26702 : batch kept 26702 2 = true := by decide +kernel
theorem tested26702 : Done 26702 26704 := lane at26702
theorem at26704p0 : part 26704 0 = true := by decide +kernel
theorem at26704p1 : part 26704 1 = true := by decide +kernel
theorem at26704p2 : part 26704 2 = true := by decide +kernel
theorem at26704p3 : part 26704 3 = true := by decide +kernel
theorem tested26704 : Done 26704 26705 := one (join at26704p0 at26704p1 at26704p2 at26704p3)

theorem page26530 : Done 26530 26705 :=
  (pair (pair (pair (pair (pair (pair (pair tested26530 tested26531) (pair tested26532 (pair tested26533 tested26535))) (pair (pair tested26536 tested26537) (pair tested26538 (pair tested26539 tested26540)))) (pair (pair (pair tested26541 tested26542) (pair tested26543 (pair tested26544 tested26545))) (pair (pair tested26546 tested26547) (pair tested26548 (pair tested26549 tested26550))))) (pair (pair (pair (pair tested26551 tested26552) (pair tested26553 (pair tested26554 tested26555))) (pair (pair tested26556 tested26557) (pair tested26558 (pair tested26559 tested26560)))) (pair (pair (pair tested26561 tested26562) (pair tested26563 (pair tested26564 tested26565))) (pair (pair tested26566 tested26567) (pair tested26568 (pair tested26569 tested26570)))))) (pair (pair (pair (pair (pair tested26571 tested26572) (pair tested26573 (pair tested26574 tested26575))) (pair (pair tested26576 tested26577) (pair tested26578 (pair tested26579 tested26580)))) (pair (pair (pair tested26581 tested26582) (pair tested26584 (pair tested26585 tested26586))) (pair (pair tested26587 tested26588) (pair tested26589 (pair tested26590 tested26591))))) (pair (pair (pair (pair tested26592 tested26593) (pair tested26594 (pair tested26595 tested26596))) (pair (pair tested26597 tested26599) (pair tested26600 (pair tested26601 tested26602)))) (pair (pair (pair tested26603 tested26604) (pair tested26605 (pair tested26606 tested26608))) (pair (pair tested26609 (pair tested26610 tested26611)) (pair tested26612 (pair tested26614 tested26615))))))) (pair (pair (pair (pair (pair (pair tested26616 tested26617) (pair tested26618 (pair tested26620 tested26621))) (pair (pair tested26622 tested26623) (pair tested26624 (pair tested26625 tested26626)))) (pair (pair (pair tested26627 tested26628) (pair tested26629 (pair tested26630 tested26631))) (pair (pair tested26632 tested26633) (pair tested26634 (pair tested26635 tested26636))))) (pair (pair (pair (pair tested26637 tested26638) (pair tested26639 (pair tested26640 tested26641))) (pair (pair tested26642 tested26644) (pair tested26645 (pair tested26646 tested26647)))) (pair (pair (pair tested26648 tested26649) (pair tested26650 (pair tested26651 tested26652))) (pair (pair tested26653 (pair tested26655 tested26656)) (pair tested26657 (pair tested26658 tested26659)))))) (pair (pair (pair (pair (pair tested26660 tested26661) (pair tested26662 (pair tested26663 tested26664))) (pair (pair tested26665 tested26666) (pair tested26668 (pair tested26669 tested26670)))) (pair (pair (pair tested26671 tested26672) (pair tested26673 (pair tested26674 tested26675))) (pair (pair tested26676 tested26677) (pair tested26679 (pair tested26680 tested26681))))) (pair (pair (pair (pair tested26682 tested26683) (pair tested26684 (pair tested26685 tested26686))) (pair (pair tested26687 tested26689) (pair tested26690 (pair tested26691 tested26692)))) (pair (pair (pair tested26693 tested26694) (pair tested26695 (pair tested26696 tested26697))) (pair (pair tested26698 (pair tested26699 tested26700)) (pair tested26701 (pair tested26702 tested26704))))))))

end A366724.Junco
#print axioms A366724.Junco.page26530
