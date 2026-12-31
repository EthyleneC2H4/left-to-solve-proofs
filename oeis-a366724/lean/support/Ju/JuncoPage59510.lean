import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at59510 : batch kept 59510 2 = true := by decide +kernel
theorem tested59510 : Done 59510 59512 := lane at59510
theorem at59512 : job kept 59512 = true := by decide +kernel
theorem tested59512 : Done 59512 59513 := one at59512
theorem at59513 : job kept 59513 = true := by decide +kernel
theorem tested59513 : Done 59513 59514 := one at59513
theorem at59514 : job kept 59514 = true := by decide +kernel
theorem tested59514 : Done 59514 59515 := one at59514
theorem at59515 : job kept 59515 = true := by decide +kernel
theorem tested59515 : Done 59515 59516 := one at59515
theorem at59516 : batch kept 59516 2 = true := by decide +kernel
theorem tested59516 : Done 59516 59518 := lane at59516
theorem at59518 : batch kept 59518 2 = true := by decide +kernel
theorem tested59518 : Done 59518 59520 := lane at59518
theorem at59520 : job kept 59520 = true := by decide +kernel
theorem tested59520 : Done 59520 59521 := one at59520
theorem at59521p0 : part 59521 0 = true := by decide +kernel
theorem at59521p1 : part 59521 1 = true := by decide +kernel
theorem at59521p2 : part 59521 2 = true := by decide +kernel
theorem at59521p3 : part 59521 3 = true := by decide +kernel
theorem tested59521 : Done 59521 59522 := one (join at59521p0 at59521p1 at59521p2 at59521p3)
theorem at59522 : batch kept 59522 2 = true := by decide +kernel
theorem tested59522 : Done 59522 59524 := lane at59522
theorem at59524p0 : part 59524 0 = true := by decide +kernel
theorem at59524p1 : part 59524 1 = true := by decide +kernel
theorem at59524p2 : part 59524 2 = true := by decide +kernel
theorem at59524p3 : part 59524 3 = true := by decide +kernel
theorem tested59524 : Done 59524 59525 := one (join at59524p0 at59524p1 at59524p2 at59524p3)
theorem at59525 : batch kept 59525 2 = true := by decide +kernel
theorem tested59525 : Done 59525 59527 := lane at59525
theorem at59527 : batch kept 59527 2 = true := by decide +kernel
theorem tested59527 : Done 59527 59529 := lane at59527
theorem at59529p0 : part 59529 0 = true := by decide +kernel
theorem at59529p1 : part 59529 1 = true := by decide +kernel
theorem at59529p2 : part 59529 2 = true := by decide +kernel
theorem at59529p3 : part 59529 3 = true := by decide +kernel
theorem tested59529 : Done 59529 59530 := one (join at59529p0 at59529p1 at59529p2 at59529p3)
theorem at59530 : job kept 59530 = true := by decide +kernel
theorem tested59530 : Done 59530 59531 := one at59530
theorem at59531 : batch kept 59531 2 = true := by decide +kernel
theorem tested59531 : Done 59531 59533 := lane at59531
theorem at59533 : batch kept 59533 2 = true := by decide +kernel
theorem tested59533 : Done 59533 59535 := lane at59533
theorem at59535 : job kept 59535 = true := by decide +kernel
theorem tested59535 : Done 59535 59536 := one at59535
theorem at59536p0 : part 59536 0 = true := by decide +kernel
theorem at59536p1 : part 59536 1 = true := by decide +kernel
theorem at59536p2 : part 59536 2 = true := by decide +kernel
theorem at59536p3 : part 59536 3 = true := by decide +kernel
theorem tested59536 : Done 59536 59537 := one (join at59536p0 at59536p1 at59536p2 at59536p3)
theorem at59537 : batch kept 59537 2 = true := by decide +kernel
theorem tested59537 : Done 59537 59539 := lane at59537
theorem at59539 : job kept 59539 = true := by decide +kernel
theorem tested59539 : Done 59539 59540 := one at59539
theorem at59540 : job kept 59540 = true := by decide +kernel
theorem tested59540 : Done 59540 59541 := one at59540
theorem at59541 : job kept 59541 = true := by decide +kernel
theorem tested59541 : Done 59541 59542 := one at59541
theorem at59542 : batch kept 59542 2 = true := by decide +kernel
theorem tested59542 : Done 59542 59544 := lane at59542
theorem at59544 : job kept 59544 = true := by decide +kernel
theorem tested59544 : Done 59544 59545 := one at59544
theorem at59545p0 : part 59545 0 = true := by decide +kernel
theorem at59545p1 : part 59545 1 = true := by decide +kernel
theorem at59545p2 : part 59545 2 = true := by decide +kernel
theorem at59545p3 : part 59545 3 = true := by decide +kernel
theorem tested59545 : Done 59545 59546 := one (join at59545p0 at59545p1 at59545p2 at59545p3)
theorem at59546 : batch kept 59546 2 = true := by decide +kernel
theorem tested59546 : Done 59546 59548 := lane at59546
theorem at59548 : job kept 59548 = true := by decide +kernel
theorem tested59548 : Done 59548 59549 := one at59548
theorem at59549 : job kept 59549 = true := by decide +kernel
theorem tested59549 : Done 59549 59550 := one at59549
theorem at59550 : job kept 59550 = true := by decide +kernel
theorem tested59550 : Done 59550 59551 := one at59550
theorem at59551 : job kept 59551 = true := by decide +kernel
theorem tested59551 : Done 59551 59552 := one at59551
theorem at59552 : job kept 59552 = true := by decide +kernel
theorem tested59552 : Done 59552 59553 := one at59552
theorem at59553 : job kept 59553 = true := by decide +kernel
theorem tested59553 : Done 59553 59554 := one at59553
theorem at59554 : job kept 59554 = true := by decide +kernel
theorem tested59554 : Done 59554 59555 := one at59554
theorem at59555 : job kept 59555 = true := by decide +kernel
theorem tested59555 : Done 59555 59556 := one at59555
theorem at59556 : job kept 59556 = true := by decide +kernel
theorem tested59556 : Done 59556 59557 := one at59556
theorem at59557 : batch kept 59557 2 = true := by decide +kernel
theorem tested59557 : Done 59557 59559 := lane at59557
theorem at59559 : job kept 59559 = true := by decide +kernel
theorem tested59559 : Done 59559 59560 := one at59559
theorem at59560 : job kept 59560 = true := by decide +kernel
theorem tested59560 : Done 59560 59561 := one at59560
theorem at59561 : job kept 59561 = true := by decide +kernel
theorem tested59561 : Done 59561 59562 := one at59561
theorem at59562 : job kept 59562 = true := by decide +kernel
theorem tested59562 : Done 59562 59563 := one at59562
theorem at59563 : job kept 59563 = true := by decide +kernel
theorem tested59563 : Done 59563 59564 := one at59563
theorem at59564 : job kept 59564 = true := by decide +kernel
theorem tested59564 : Done 59564 59565 := one at59564
theorem at59565 : job kept 59565 = true := by decide +kernel
theorem tested59565 : Done 59565 59566 := one at59565
theorem at59566 : job kept 59566 = true := by decide +kernel
theorem tested59566 : Done 59566 59567 := one at59566
theorem at59567 : batch kept 59567 2 = true := by decide +kernel
theorem tested59567 : Done 59567 59569 := lane at59567
theorem at59569p0 : part 59569 0 = true := by decide +kernel
theorem at59569p1 : part 59569 1 = true := by decide +kernel
theorem at59569p2 : part 59569 2 = true := by decide +kernel
theorem at59569p3 : part 59569 3 = true := by decide +kernel
theorem tested59569 : Done 59569 59570 := one (join at59569p0 at59569p1 at59569p2 at59569p3)
theorem at59570 : batch kept 59570 2 = true := by decide +kernel
theorem tested59570 : Done 59570 59572 := lane at59570
theorem at59572p0 : part 59572 0 = true := by decide +kernel
theorem at59572p1 : part 59572 1 = true := by decide +kernel
theorem at59572p2 : part 59572 2 = true := by decide +kernel
theorem at59572p3 : part 59572 3 = true := by decide +kernel
theorem tested59572 : Done 59572 59573 := one (join at59572p0 at59572p1 at59572p2 at59572p3)
theorem at59573 : batch kept 59573 2 = true := by decide +kernel
theorem tested59573 : Done 59573 59575 := lane at59573
theorem at59575 : job kept 59575 = true := by decide +kernel
theorem tested59575 : Done 59575 59576 := one at59575
theorem at59576 : job kept 59576 = true := by decide +kernel
theorem tested59576 : Done 59576 59577 := one at59576
theorem at59577 : job kept 59577 = true := by decide +kernel
theorem tested59577 : Done 59577 59578 := one at59577
theorem at59578 : job kept 59578 = true := by decide +kernel
theorem tested59578 : Done 59578 59579 := one at59578
theorem at59579 : job kept 59579 = true := by decide +kernel
theorem tested59579 : Done 59579 59580 := one at59579
theorem at59580 : job kept 59580 = true := by decide +kernel
theorem tested59580 : Done 59580 59581 := one at59580
theorem at59581 : batch kept 59581 2 = true := by decide +kernel
theorem tested59581 : Done 59581 59583 := lane at59581
theorem at59583 : job kept 59583 = true := by decide +kernel
theorem tested59583 : Done 59583 59584 := one at59583
theorem at59584p0 : part 59584 0 = true := by decide +kernel
theorem at59584p1 : part 59584 1 = true := by decide +kernel
theorem at59584p2 : part 59584 2 = true := by decide +kernel
theorem at59584p3 : part 59584 3 = true := by decide +kernel
theorem tested59584 : Done 59584 59585 := one (join at59584p0 at59584p1 at59584p2 at59584p3)
theorem at59585 : job kept 59585 = true := by decide +kernel
theorem tested59585 : Done 59585 59586 := one at59585
theorem at59586 : job kept 59586 = true := by decide +kernel
theorem tested59586 : Done 59586 59587 := one at59586
theorem at59587 : batch kept 59587 2 = true := by decide +kernel
theorem tested59587 : Done 59587 59589 := lane at59587
theorem at59589 : job kept 59589 = true := by decide +kernel
theorem tested59589 : Done 59589 59590 := one at59589
theorem at59590 : job kept 59590 = true := by decide +kernel
theorem tested59590 : Done 59590 59591 := one at59590
theorem at59591 : job kept 59591 = true := by decide +kernel
theorem tested59591 : Done 59591 59592 := one at59591
theorem at59592 : job kept 59592 = true := by decide +kernel
theorem tested59592 : Done 59592 59593 := one at59592
theorem at59593p0 : part 59593 0 = true := by decide +kernel
theorem at59593p1 : part 59593 1 = true := by decide +kernel
theorem at59593p2 : part 59593 2 = true := by decide +kernel
theorem at59593p3 : part 59593 3 = true := by decide +kernel
theorem tested59593 : Done 59593 59594 := one (join at59593p0 at59593p1 at59593p2 at59593p3)
theorem at59594 : batch kept 59594 2 = true := by decide +kernel
theorem tested59594 : Done 59594 59596 := lane at59594
theorem at59596p0 : part 59596 0 = true := by decide +kernel
theorem at59596p1 : part 59596 1 = true := by decide +kernel
theorem at59596p2 : part 59596 2 = true := by decide +kernel
theorem at59596p3 : part 59596 3 = true := by decide +kernel
theorem tested59596 : Done 59596 59597 := one (join at59596p0 at59596p1 at59596p2 at59596p3)
theorem at59597 : batch kept 59597 2 = true := by decide +kernel
theorem tested59597 : Done 59597 59599 := lane at59597
theorem at59599 : job kept 59599 = true := by decide +kernel
theorem tested59599 : Done 59599 59600 := one at59599
theorem at59600 : job kept 59600 = true := by decide +kernel
theorem tested59600 : Done 59600 59601 := one at59600
theorem at59601 : job kept 59601 = true := by decide +kernel
theorem tested59601 : Done 59601 59602 := one at59601
theorem at59602 : batch kept 59602 2 = true := by decide +kernel
theorem tested59602 : Done 59602 59604 := lane at59602
theorem at59604p0 : part 59604 0 = true := by decide +kernel
theorem at59604p1 : part 59604 1 = true := by decide +kernel
theorem at59604p2 : part 59604 2 = true := by decide +kernel
theorem at59604p3 : part 59604 3 = true := by decide +kernel
theorem tested59604 : Done 59604 59605 := one (join at59604p0 at59604p1 at59604p2 at59604p3)
theorem at59605 : job kept 59605 = true := by decide +kernel
theorem tested59605 : Done 59605 59606 := one at59605
theorem at59606 : batch kept 59606 2 = true := by decide +kernel
theorem tested59606 : Done 59606 59608 := lane at59606
theorem at59608 : job kept 59608 = true := by decide +kernel
theorem tested59608 : Done 59608 59609 := one at59608
theorem at59609 : job kept 59609 = true := by decide +kernel
theorem tested59609 : Done 59609 59610 := one at59609
theorem at59610 : job kept 59610 = true := by decide +kernel
theorem tested59610 : Done 59610 59611 := one at59610
theorem at59611 : job kept 59611 = true := by decide +kernel
theorem tested59611 : Done 59611 59612 := one at59611
theorem at59612 : batch kept 59612 2 = true := by decide +kernel
theorem tested59612 : Done 59612 59614 := lane at59612
theorem at59614p0 : part 59614 0 = true := by decide +kernel
theorem at59614p1 : part 59614 1 = true := by decide +kernel
theorem at59614p2 : part 59614 2 = true := by decide +kernel
theorem at59614p3 : part 59614 3 = true := by decide +kernel
theorem tested59614 : Done 59614 59615 := one (join at59614p0 at59614p1 at59614p2 at59614p3)
theorem at59615 : job kept 59615 = true := by decide +kernel
theorem tested59615 : Done 59615 59616 := one at59615
theorem at59616 : job kept 59616 = true := by decide +kernel
theorem tested59616 : Done 59616 59617 := one at59616
theorem at59617 : job kept 59617 = true := by decide +kernel
theorem tested59617 : Done 59617 59618 := one at59617
theorem at59618 : batch kept 59618 2 = true := by decide +kernel
theorem tested59618 : Done 59618 59620 := lane at59618
theorem at59620p0 : part 59620 0 = true := by decide +kernel
theorem at59620p1 : part 59620 1 = true := by decide +kernel
theorem at59620p2 : part 59620 2 = true := by decide +kernel
theorem at59620p3 : part 59620 3 = true := by decide +kernel
theorem tested59620 : Done 59620 59621 := one (join at59620p0 at59620p1 at59620p2 at59620p3)
theorem at59621 : batch kept 59621 2 = true := by decide +kernel
theorem tested59621 : Done 59621 59623 := lane at59621
theorem at59623 : batch kept 59623 2 = true := by decide +kernel
theorem tested59623 : Done 59623 59625 := lane at59623
theorem at59625p0 : part 59625 0 = true := by decide +kernel
theorem at59625p1 : part 59625 1 = true := by decide +kernel
theorem at59625p2 : part 59625 2 = true := by decide +kernel
theorem at59625p3 : part 59625 3 = true := by decide +kernel
theorem tested59625 : Done 59625 59626 := one (join at59625p0 at59625p1 at59625p2 at59625p3)
theorem at59626 : job kept 59626 = true := by decide +kernel
theorem tested59626 : Done 59626 59627 := one at59626
theorem at59627 : job kept 59627 = true := by decide +kernel
theorem tested59627 : Done 59627 59628 := one at59627
theorem at59628 : job kept 59628 = true := by decide +kernel
theorem tested59628 : Done 59628 59629 := one at59628
theorem at59629 : job kept 59629 = true := by decide +kernel
theorem tested59629 : Done 59629 59630 := one at59629
theorem at59630 : batch kept 59630 2 = true := by decide +kernel
theorem tested59630 : Done 59630 59632 := lane at59630
theorem at59632 : job kept 59632 = true := by decide +kernel
theorem tested59632 : Done 59632 59633 := one at59632
theorem at59633 : job kept 59633 = true := by decide +kernel
theorem tested59633 : Done 59633 59634 := one at59633
theorem at59634 : job kept 59634 = true := by decide +kernel
theorem tested59634 : Done 59634 59635 := one at59634
theorem at59635 : job kept 59635 = true := by decide +kernel
theorem tested59635 : Done 59635 59636 := one at59635
theorem at59636 : batch kept 59636 2 = true := by decide +kernel
theorem tested59636 : Done 59636 59638 := lane at59636
theorem at59638 : job kept 59638 = true := by decide +kernel
theorem tested59638 : Done 59638 59639 := one at59638
theorem at59639 : job kept 59639 = true := by decide +kernel
theorem tested59639 : Done 59639 59640 := one at59639
theorem at59640 : job kept 59640 = true := by decide +kernel
theorem tested59640 : Done 59640 59641 := one at59640
theorem at59641p0 : part 59641 0 = true := by decide +kernel
theorem at59641p1 : part 59641 1 = true := by decide +kernel
theorem at59641p2 : part 59641 2 = true := by decide +kernel
theorem at59641p3 : part 59641 3 = true := by decide +kernel
theorem tested59641 : Done 59641 59642 := one (join at59641p0 at59641p1 at59641p2 at59641p3)
theorem at59642 : batch kept 59642 2 = true := by decide +kernel
theorem tested59642 : Done 59642 59644 := lane at59642
theorem at59644p0 : part 59644 0 = true := by decide +kernel
theorem at59644p1 : part 59644 1 = true := by decide +kernel
theorem at59644p2 : part 59644 2 = true := by decide +kernel
theorem at59644p3 : part 59644 3 = true := by decide +kernel
theorem tested59644 : Done 59644 59645 := one (join at59644p0 at59644p1 at59644p2 at59644p3)
theorem at59645 : job kept 59645 = true := by decide +kernel
theorem tested59645 : Done 59645 59646 := one at59645
theorem at59646 : job kept 59646 = true := by decide +kernel
theorem tested59646 : Done 59646 59647 := one at59646
theorem at59647 : batch kept 59647 2 = true := by decide +kernel
theorem tested59647 : Done 59647 59649 := lane at59647
theorem at59649p0 : part 59649 0 = true := by decide +kernel
theorem at59649p1 : part 59649 1 = true := by decide +kernel
theorem at59649p2 : part 59649 2 = true := by decide +kernel
theorem at59649p3 : part 59649 3 = true := by decide +kernel
theorem tested59649 : Done 59649 59650 := one (join at59649p0 at59649p1 at59649p2 at59649p3)
theorem at59650 : job kept 59650 = true := by decide +kernel
theorem tested59650 : Done 59650 59651 := one at59650
theorem at59651 : batch kept 59651 2 = true := by decide +kernel
theorem tested59651 : Done 59651 59653 := lane at59651
theorem at59653 : batch kept 59653 2 = true := by decide +kernel
theorem tested59653 : Done 59653 59655 := lane at59653
theorem at59655 : job kept 59655 = true := by decide +kernel
theorem tested59655 : Done 59655 59656 := one at59655
theorem at59656p0 : part 59656 0 = true := by decide +kernel
theorem at59656p1 : part 59656 1 = true := by decide +kernel
theorem at59656p2 : part 59656 2 = true := by decide +kernel
theorem at59656p3 : part 59656 3 = true := by decide +kernel
theorem tested59656 : Done 59656 59657 := one (join at59656p0 at59656p1 at59656p2 at59656p3)
theorem at59657 : batch kept 59657 2 = true := by decide +kernel
theorem tested59657 : Done 59657 59659 := lane at59657
theorem at59659 : job kept 59659 = true := by decide +kernel
theorem tested59659 : Done 59659 59660 := one at59659
theorem at59660 : batch kept 59660 2 = true := by decide +kernel
theorem tested59660 : Done 59660 59662 := lane at59660
theorem at59662 : job kept 59662 = true := by decide +kernel
theorem tested59662 : Done 59662 59663 := one at59662
theorem at59663 : job kept 59663 = true := by decide +kernel
theorem tested59663 : Done 59663 59664 := one at59663
theorem at59664 : job kept 59664 = true := by decide +kernel
theorem tested59664 : Done 59664 59665 := one at59664
theorem at59665p0 : part 59665 0 = true := by decide +kernel
theorem at59665p1 : part 59665 1 = true := by decide +kernel
theorem at59665p2 : part 59665 2 = true := by decide +kernel
theorem at59665p3 : part 59665 3 = true := by decide +kernel
theorem tested59665 : Done 59665 59666 := one (join at59665p0 at59665p1 at59665p2 at59665p3)
theorem at59666 : batch kept 59666 2 = true := by decide +kernel
theorem tested59666 : Done 59666 59668 := lane at59666
theorem at59668 : job kept 59668 = true := by decide +kernel
theorem tested59668 : Done 59668 59669 := one at59668
theorem at59669 : job kept 59669 = true := by decide +kernel
theorem tested59669 : Done 59669 59670 := one at59669
theorem at59670 : job kept 59670 = true := by decide +kernel
theorem tested59670 : Done 59670 59671 := one at59670
theorem at59671 : job kept 59671 = true := by decide +kernel
theorem tested59671 : Done 59671 59672 := one at59671
theorem at59672 : job kept 59672 = true := by decide +kernel
theorem tested59672 : Done 59672 59673 := one at59672
theorem at59673 : job kept 59673 = true := by decide +kernel
theorem tested59673 : Done 59673 59674 := one at59673
theorem at59674p0 : part 59674 0 = true := by decide +kernel
theorem at59674p1 : part 59674 1 = true := by decide +kernel
theorem at59674p2 : part 59674 2 = true := by decide +kernel
theorem at59674p3 : part 59674 3 = true := by decide +kernel
theorem tested59674 : Done 59674 59675 := one (join at59674p0 at59674p1 at59674p2 at59674p3)
theorem at59675 : job kept 59675 = true := by decide +kernel
theorem tested59675 : Done 59675 59676 := one at59675
theorem at59676p0 : part 59676 0 = true := by decide +kernel
theorem at59676p1 : part 59676 1 = true := by decide +kernel
theorem at59676p2 : part 59676 2 = true := by decide +kernel
theorem at59676p3 : part 59676 3 = true := by decide +kernel
theorem tested59676 : Done 59676 59677 := one (join at59676p0 at59676p1 at59676p2 at59676p3)
theorem at59677 : batch kept 59677 2 = true := by decide +kernel
theorem tested59677 : Done 59677 59679 := lane at59677
theorem at59679 : job kept 59679 = true := by decide +kernel
theorem tested59679 : Done 59679 59680 := one at59679
theorem at59680 : job kept 59680 = true := by decide +kernel
theorem tested59680 : Done 59680 59681 := one at59680
theorem at59681 : job kept 59681 = true := by decide +kernel
theorem tested59681 : Done 59681 59682 := one at59681
theorem at59682 : job kept 59682 = true := by decide +kernel
theorem tested59682 : Done 59682 59683 := one at59682
theorem at59683 : job kept 59683 = true := by decide +kernel
theorem tested59683 : Done 59683 59684 := one at59683
theorem at59684 : job kept 59684 = true := by decide +kernel
theorem tested59684 : Done 59684 59685 := one at59684
theorem at59685 : job kept 59685 = true := by decide +kernel
theorem tested59685 : Done 59685 59686 := one at59685
theorem at59686 : job kept 59686 = true := by decide +kernel
theorem tested59686 : Done 59686 59687 := one at59686
theorem at59687 : job kept 59687 = true := by decide +kernel
theorem tested59687 : Done 59687 59688 := one at59687
theorem at59688 : job kept 59688 = true := by decide +kernel
theorem tested59688 : Done 59688 59689 := one at59688
theorem at59689p0 : part 59689 0 = true := by decide +kernel
theorem at59689p1 : part 59689 1 = true := by decide +kernel
theorem at59689p2 : part 59689 2 = true := by decide +kernel
theorem at59689p3 : part 59689 3 = true := by decide +kernel
theorem tested59689 : Done 59689 59690 := one (join at59689p0 at59689p1 at59689p2 at59689p3)
theorem at59690 : job kept 59690 = true := by decide +kernel
theorem tested59690 : Done 59690 59691 := one at59690
theorem at59691 : job kept 59691 = true := by decide +kernel
theorem tested59691 : Done 59691 59692 := one at59691
theorem at59692 : job kept 59692 = true := by decide +kernel
theorem tested59692 : Done 59692 59693 := one at59692
theorem at59693 : job kept 59693 = true := by decide +kernel
theorem tested59693 : Done 59693 59694 := one at59693
theorem at59694 : job kept 59694 = true := by decide +kernel
theorem tested59694 : Done 59694 59695 := one at59694
theorem at59695 : job kept 59695 = true := by decide +kernel
theorem tested59695 : Done 59695 59696 := one at59695
theorem at59696 : job kept 59696 = true := by decide +kernel
theorem tested59696 : Done 59696 59697 := one at59696
theorem at59697 : job kept 59697 = true := by decide +kernel
theorem tested59697 : Done 59697 59698 := one at59697
theorem at59698 : job kept 59698 = true := by decide +kernel
theorem tested59698 : Done 59698 59699 := one at59698
theorem at59699 : job kept 59699 = true := by decide +kernel
theorem tested59699 : Done 59699 59700 := one at59699
theorem at59700 : job kept 59700 = true := by decide +kernel
theorem tested59700 : Done 59700 59701 := one at59700
theorem at59701 : job kept 59701 = true := by decide +kernel
theorem tested59701 : Done 59701 59702 := one at59701
theorem at59702 : batch kept 59702 2 = true := by decide +kernel
theorem tested59702 : Done 59702 59704 := lane at59702
theorem at59704p0 : part 59704 0 = true := by decide +kernel
theorem at59704p1 : part 59704 1 = true := by decide +kernel
theorem at59704p2 : part 59704 2 = true := by decide +kernel
theorem at59704p3 : part 59704 3 = true := by decide +kernel
theorem tested59704 : Done 59704 59705 := one (join at59704p0 at59704p1 at59704p2 at59704p3)
theorem at59705 : job kept 59705 = true := by decide +kernel
theorem tested59705 : Done 59705 59706 := one at59705
theorem at59706 : job kept 59706 = true := by decide +kernel
theorem tested59706 : Done 59706 59707 := one at59706
theorem at59707 : batch kept 59707 2 = true := by decide +kernel
theorem tested59707 : Done 59707 59709 := lane at59707
theorem at59709 : job kept 59709 = true := by decide +kernel
theorem tested59709 : Done 59709 59710 := one at59709
theorem at59710 : job kept 59710 = true := by decide +kernel
theorem tested59710 : Done 59710 59711 := one at59710
theorem at59711 : job kept 59711 = true := by decide +kernel
theorem tested59711 : Done 59711 59712 := one at59711
theorem at59712 : job kept 59712 = true := by decide +kernel
theorem tested59712 : Done 59712 59713 := one at59712
theorem at59713 : job kept 59713 = true := by decide +kernel
theorem tested59713 : Done 59713 59714 := one at59713
theorem at59714 : batch kept 59714 2 = true := by decide +kernel
theorem tested59714 : Done 59714 59716 := lane at59714
theorem at59716p0 : part 59716 0 = true := by decide +kernel
theorem at59716p1 : part 59716 1 = true := by decide +kernel
theorem at59716p2 : part 59716 2 = true := by decide +kernel
theorem at59716p3 : part 59716 3 = true := by decide +kernel
theorem tested59716 : Done 59716 59717 := one (join at59716p0 at59716p1 at59716p2 at59716p3)
theorem at59717 : batch kept 59717 2 = true := by decide +kernel
theorem tested59717 : Done 59717 59719 := lane at59717
theorem at59719 : job kept 59719 = true := by decide +kernel
theorem tested59719 : Done 59719 59720 := one at59719
theorem at59720 : job kept 59720 = true := by decide +kernel
theorem tested59720 : Done 59720 59721 := one at59720
theorem at59721p0 : part 59721 0 = true := by decide +kernel
theorem at59721p1 : part 59721 1 = true := by decide +kernel
theorem at59721p2 : part 59721 2 = true := by decide +kernel
theorem at59721p3 : part 59721 3 = true := by decide +kernel
theorem tested59721 : Done 59721 59722 := one (join at59721p0 at59721p1 at59721p2 at59721p3)
theorem at59722 : batch kept 59722 2 = true := by decide +kernel
theorem tested59722 : Done 59722 59724 := lane at59722
theorem at59724 : job kept 59724 = true := by decide +kernel
theorem tested59724 : Done 59724 59725 := one at59724
theorem at59725 : job kept 59725 = true := by decide +kernel
theorem tested59725 : Done 59725 59726 := one at59725
theorem at59726 : batch kept 59726 2 = true := by decide +kernel
theorem tested59726 : Done 59726 59728 := lane at59726
theorem at59728 : job kept 59728 = true := by decide +kernel
theorem tested59728 : Done 59728 59729 := one at59728
theorem at59729 : job kept 59729 = true := by decide +kernel
theorem tested59729 : Done 59729 59730 := one at59729
theorem at59730 : job kept 59730 = true := by decide +kernel
theorem tested59730 : Done 59730 59731 := one at59730
theorem at59731 : job kept 59731 = true := by decide +kernel
theorem tested59731 : Done 59731 59732 := one at59731
theorem at59732 : batch kept 59732 2 = true := by decide +kernel
theorem tested59732 : Done 59732 59734 := lane at59732
theorem at59734 : job kept 59734 = true := by decide +kernel
theorem tested59734 : Done 59734 59735 := one at59734
theorem at59735 : job kept 59735 = true := by decide +kernel
theorem tested59735 : Done 59735 59736 := one at59735
theorem at59736 : job kept 59736 = true := by decide +kernel
theorem tested59736 : Done 59736 59737 := one at59736
theorem at59737p0 : part 59737 0 = true := by decide +kernel
theorem at59737p1 : part 59737 1 = true := by decide +kernel
theorem at59737p2 : part 59737 2 = true := by decide +kernel
theorem at59737p3 : part 59737 3 = true := by decide +kernel
theorem tested59737 : Done 59737 59738 := one (join at59737p0 at59737p1 at59737p2 at59737p3)
theorem at59738 : job kept 59738 = true := by decide +kernel
theorem tested59738 : Done 59738 59739 := one at59738
theorem at59739 : job kept 59739 = true := by decide +kernel
theorem tested59739 : Done 59739 59740 := one at59739
theorem at59740p0 : part 59740 0 = true := by decide +kernel
theorem at59740p1 : part 59740 1 = true := by decide +kernel
theorem at59740p2 : part 59740 2 = true := by decide +kernel
theorem at59740p3 : part 59740 3 = true := by decide +kernel
theorem tested59740 : Done 59740 59741 := one (join at59740p0 at59740p1 at59740p2 at59740p3)
theorem at59741 : batch kept 59741 3 = true := by decide +kernel
theorem tested59741 : Done 59741 59744 := lane at59741
theorem at59744 : job kept 59744 = true := by decide +kernel
theorem tested59744 : Done 59744 59745 := one at59744
theorem at59745 : job kept 59745 = true := by decide +kernel
theorem tested59745 : Done 59745 59746 := one at59745
theorem at59746p0 : part 59746 0 = true := by decide +kernel
theorem at59746p1 : part 59746 1 = true := by decide +kernel
theorem at59746p2 : part 59746 2 = true := by decide +kernel
theorem at59746p3 : part 59746 3 = true := by decide +kernel
theorem tested59746 : Done 59746 59747 := one (join at59746p0 at59746p1 at59746p2 at59746p3)
theorem at59747 : job kept 59747 = true := by decide +kernel
theorem tested59747 : Done 59747 59748 := one at59747
theorem at59748 : job kept 59748 = true := by decide +kernel
theorem tested59748 : Done 59748 59749 := one at59748
theorem at59749 : job kept 59749 = true := by decide +kernel
theorem tested59749 : Done 59749 59750 := one at59749
theorem at59750 : batch kept 59750 2 = true := by decide +kernel
theorem tested59750 : Done 59750 59752 := lane at59750
theorem at59752 : job kept 59752 = true := by decide +kernel
theorem tested59752 : Done 59752 59753 := one at59752
theorem at59753 : job kept 59753 = true := by decide +kernel
theorem tested59753 : Done 59753 59754 := one at59753
theorem at59754 : job kept 59754 = true := by decide +kernel
theorem tested59754 : Done 59754 59755 := one at59754
theorem at59755 : job kept 59755 = true := by decide +kernel
theorem tested59755 : Done 59755 59756 := one at59755
theorem at59756 : batch kept 59756 2 = true := by decide +kernel
theorem tested59756 : Done 59756 59758 := lane at59756
theorem at59758 : job kept 59758 = true := by decide +kernel
theorem tested59758 : Done 59758 59759 := one at59758
theorem at59759 : job kept 59759 = true := by decide +kernel
theorem tested59759 : Done 59759 59760 := one at59759
theorem at59760 : job kept 59760 = true := by decide +kernel
theorem tested59760 : Done 59760 59761 := one at59760
theorem at59761p0 : part 59761 0 = true := by decide +kernel
theorem at59761p1 : part 59761 1 = true := by decide +kernel
theorem at59761p2 : part 59761 2 = true := by decide +kernel
theorem at59761p3 : part 59761 3 = true := by decide +kernel
theorem tested59761 : Done 59761 59762 := one (join at59761p0 at59761p1 at59761p2 at59761p3)
theorem at59762 : batch kept 59762 2 = true := by decide +kernel
theorem tested59762 : Done 59762 59764 := lane at59762
theorem at59764p0 : part 59764 0 = true := by decide +kernel
theorem at59764p1 : part 59764 1 = true := by decide +kernel
theorem at59764p2 : part 59764 2 = true := by decide +kernel
theorem at59764p3 : part 59764 3 = true := by decide +kernel
theorem tested59764 : Done 59764 59765 := one (join at59764p0 at59764p1 at59764p2 at59764p3)

theorem page59510 : Done 59510 59765 :=
  (pair (pair (pair (pair (pair (pair (pair tested59510 (pair tested59512 tested59513)) (pair tested59514 (pair tested59515 tested59516))) (pair (pair tested59518 (pair tested59520 tested59521)) (pair (pair tested59522 tested59524) (pair tested59525 tested59527)))) (pair (pair (pair tested59529 (pair tested59530 tested59531)) (pair tested59533 (pair tested59535 tested59536))) (pair (pair tested59537 (pair tested59539 tested59540)) (pair (pair tested59541 tested59542) (pair tested59544 tested59545))))) (pair (pair (pair (pair tested59546 (pair tested59548 tested59549)) (pair tested59550 (pair tested59551 tested59552))) (pair (pair tested59553 (pair tested59554 tested59555)) (pair (pair tested59556 tested59557) (pair tested59559 tested59560)))) (pair (pair (pair tested59561 (pair tested59562 tested59563)) (pair tested59564 (pair tested59565 tested59566))) (pair (pair tested59567 (pair tested59569 tested59570)) (pair (pair tested59572 tested59573) (pair tested59575 tested59576)))))) (pair (pair (pair (pair (pair tested59577 (pair tested59578 tested59579)) (pair tested59580 (pair tested59581 tested59583))) (pair (pair tested59584 (pair tested59585 tested59586)) (pair (pair tested59587 tested59589) (pair tested59590 tested59591)))) (pair (pair (pair tested59592 (pair tested59593 tested59594)) (pair tested59596 (pair tested59597 tested59599))) (pair (pair tested59600 (pair tested59601 tested59602)) (pair (pair tested59604 tested59605) (pair tested59606 tested59608))))) (pair (pair (pair (pair tested59609 (pair tested59610 tested59611)) (pair tested59612 (pair tested59614 tested59615))) (pair (pair tested59616 (pair tested59617 tested59618)) (pair (pair tested59620 tested59621) (pair tested59623 tested59625)))) (pair (pair (pair tested59626 (pair tested59627 tested59628)) (pair tested59629 (pair tested59630 tested59632))) (pair (pair tested59633 (pair tested59634 tested59635)) (pair (pair tested59636 tested59638) (pair tested59639 tested59640))))))) (pair (pair (pair (pair (pair (pair tested59641 (pair tested59642 tested59644)) (pair tested59645 (pair tested59646 tested59647))) (pair (pair tested59649 (pair tested59650 tested59651)) (pair (pair tested59653 tested59655) (pair tested59656 tested59657)))) (pair (pair (pair tested59659 (pair tested59660 tested59662)) (pair tested59663 (pair tested59664 tested59665))) (pair (pair tested59666 (pair tested59668 tested59669)) (pair (pair tested59670 tested59671) (pair tested59672 tested59673))))) (pair (pair (pair (pair tested59674 (pair tested59675 tested59676)) (pair tested59677 (pair tested59679 tested59680))) (pair (pair tested59681 (pair tested59682 tested59683)) (pair (pair tested59684 tested59685) (pair tested59686 tested59687)))) (pair (pair (pair tested59688 (pair tested59689 tested59690)) (pair tested59691 (pair tested59692 tested59693))) (pair (pair tested59694 (pair tested59695 tested59696)) (pair (pair tested59697 tested59698) (pair tested59699 tested59700)))))) (pair (pair (pair (pair (pair tested59701 (pair tested59702 tested59704)) (pair tested59705 (pair tested59706 tested59707))) (pair (pair tested59709 (pair tested59710 tested59711)) (pair (pair tested59712 tested59713) (pair tested59714 tested59716)))) (pair (pair (pair tested59717 (pair tested59719 tested59720)) (pair tested59721 (pair tested59722 tested59724))) (pair (pair tested59725 (pair tested59726 tested59728)) (pair (pair tested59729 tested59730) (pair tested59731 tested59732))))) (pair (pair (pair (pair tested59734 (pair tested59735 tested59736)) (pair tested59737 (pair tested59738 tested59739))) (pair (pair tested59740 (pair tested59741 tested59744)) (pair (pair tested59745 tested59746) (pair tested59747 tested59748)))) (pair (pair (pair tested59749 (pair tested59750 tested59752)) (pair tested59753 (pair tested59754 tested59755))) (pair (pair tested59756 (pair tested59758 tested59759)) (pair (pair tested59760 tested59761) (pair tested59762 tested59764))))))))

end A366724.Junco
#print axioms A366724.Junco.page59510
