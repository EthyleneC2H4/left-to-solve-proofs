import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at29540 : job kept 29540 = true := by decide +kernel
theorem tested29540 : Done 29540 29541 := one at29540
theorem at29541 : job kept 29541 = true := by decide +kernel
theorem tested29541 : Done 29541 29542 := one at29541
theorem at29542 : job kept 29542 = true := by decide +kernel
theorem tested29542 : Done 29542 29543 := one at29542
theorem at29543 : job kept 29543 = true := by decide +kernel
theorem tested29543 : Done 29543 29544 := one at29543
theorem at29544p0 : part 29544 0 = true := by decide +kernel
theorem at29544p1 : part 29544 1 = true := by decide +kernel
theorem at29544p2 : part 29544 2 = true := by decide +kernel
theorem at29544p3 : part 29544 3 = true := by decide +kernel
theorem tested29544 : Done 29544 29545 := one (join at29544p0 at29544p1 at29544p2 at29544p3)
theorem at29545p0 : part 29545 0 = true := by decide +kernel
theorem at29545p1 : part 29545 1 = true := by decide +kernel
theorem at29545p2 : part 29545 2 = true := by decide +kernel
theorem at29545p3 : part 29545 3 = true := by decide +kernel
theorem tested29545 : Done 29545 29546 := one (join at29545p0 at29545p1 at29545p2 at29545p3)
theorem at29546 : batch kept 29546 2 = true := by decide +kernel
theorem tested29546 : Done 29546 29548 := lane at29546
theorem at29548p0 : part 29548 0 = true := by decide +kernel
theorem at29548p1 : part 29548 1 = true := by decide +kernel
theorem at29548p2 : part 29548 2 = true := by decide +kernel
theorem at29548p3 : part 29548 3 = true := by decide +kernel
theorem tested29548 : Done 29548 29549 := one (join at29548p0 at29548p1 at29548p2 at29548p3)
theorem at29549 : job kept 29549 = true := by decide +kernel
theorem tested29549 : Done 29549 29550 := one at29549
theorem at29550 : job kept 29550 = true := by decide +kernel
theorem tested29550 : Done 29550 29551 := one at29550
theorem at29551 : job kept 29551 = true := by decide +kernel
theorem tested29551 : Done 29551 29552 := one at29551
theorem at29552 : job kept 29552 = true := by decide +kernel
theorem tested29552 : Done 29552 29553 := one at29552
theorem at29553p0 : part 29553 0 = true := by decide +kernel
theorem at29553p1 : part 29553 1 = true := by decide +kernel
theorem at29553p2 : part 29553 2 = true := by decide +kernel
theorem at29553p3 : part 29553 3 = true := by decide +kernel
theorem tested29553 : Done 29553 29554 := one (join at29553p0 at29553p1 at29553p2 at29553p3)
theorem at29554p0 : part 29554 0 = true := by decide +kernel
theorem at29554p1 : part 29554 1 = true := by decide +kernel
theorem at29554p2 : part 29554 2 = true := by decide +kernel
theorem at29554p3 : part 29554 3 = true := by decide +kernel
theorem tested29554 : Done 29554 29555 := one (join at29554p0 at29554p1 at29554p2 at29554p3)
theorem at29555 : job kept 29555 = true := by decide +kernel
theorem tested29555 : Done 29555 29556 := one at29555
theorem at29556p0 : part 29556 0 = true := by decide +kernel
theorem at29556p1 : part 29556 1 = true := by decide +kernel
theorem at29556p2 : part 29556 2 = true := by decide +kernel
theorem at29556p3 : part 29556 3 = true := by decide +kernel
theorem tested29556 : Done 29556 29557 := one (join at29556p0 at29556p1 at29556p2 at29556p3)
theorem at29557 : batch kept 29557 2 = true := by decide +kernel
theorem tested29557 : Done 29557 29559 := lane at29557
theorem at29559 : job kept 29559 = true := by decide +kernel
theorem tested29559 : Done 29559 29560 := one at29559
theorem at29560p0 : part 29560 0 = true := by decide +kernel
theorem at29560p1 : part 29560 1 = true := by decide +kernel
theorem at29560p2 : part 29560 2 = true := by decide +kernel
theorem at29560p3 : part 29560 3 = true := by decide +kernel
theorem tested29560 : Done 29560 29561 := one (join at29560p0 at29560p1 at29560p2 at29560p3)
theorem at29561 : job kept 29561 = true := by decide +kernel
theorem tested29561 : Done 29561 29562 := one at29561
theorem at29562 : job kept 29562 = true := by decide +kernel
theorem tested29562 : Done 29562 29563 := one at29562
theorem at29563 : job kept 29563 = true := by decide +kernel
theorem tested29563 : Done 29563 29564 := one at29563
theorem at29564 : job kept 29564 = true := by decide +kernel
theorem tested29564 : Done 29564 29565 := one at29564
theorem at29565 : job kept 29565 = true := by decide +kernel
theorem tested29565 : Done 29565 29566 := one at29565
theorem at29566p0 : part 29566 0 = true := by decide +kernel
theorem at29566p1 : part 29566 1 = true := by decide +kernel
theorem at29566p2 : part 29566 2 = true := by decide +kernel
theorem at29566p3 : part 29566 3 = true := by decide +kernel
theorem tested29566 : Done 29566 29567 := one (join at29566p0 at29566p1 at29566p2 at29566p3)
theorem at29567 : job kept 29567 = true := by decide +kernel
theorem tested29567 : Done 29567 29568 := one at29567
theorem at29568 : job kept 29568 = true := by decide +kernel
theorem tested29568 : Done 29568 29569 := one at29568
theorem at29569p0 : part 29569 0 = true := by decide +kernel
theorem at29569p1 : part 29569 1 = true := by decide +kernel
theorem at29569p2 : part 29569 2 = true := by decide +kernel
theorem at29569p3 : part 29569 3 = true := by decide +kernel
theorem tested29569 : Done 29569 29570 := one (join at29569p0 at29569p1 at29569p2 at29569p3)
theorem at29570 : job kept 29570 = true := by decide +kernel
theorem tested29570 : Done 29570 29571 := one at29570
theorem at29571 : job kept 29571 = true := by decide +kernel
theorem tested29571 : Done 29571 29572 := one at29571
theorem at29572 : job kept 29572 = true := by decide +kernel
theorem tested29572 : Done 29572 29573 := one at29572
theorem at29573 : job kept 29573 = true := by decide +kernel
theorem tested29573 : Done 29573 29574 := one at29573
theorem at29574 : job kept 29574 = true := by decide +kernel
theorem tested29574 : Done 29574 29575 := one at29574
theorem at29575 : job kept 29575 = true := by decide +kernel
theorem tested29575 : Done 29575 29576 := one at29575
theorem at29576 : job kept 29576 = true := by decide +kernel
theorem tested29576 : Done 29576 29577 := one at29576
theorem at29577 : job kept 29577 = true := by decide +kernel
theorem tested29577 : Done 29577 29578 := one at29577
theorem at29578 : job kept 29578 = true := by decide +kernel
theorem tested29578 : Done 29578 29579 := one at29578
theorem at29579 : job kept 29579 = true := by decide +kernel
theorem tested29579 : Done 29579 29580 := one at29579
theorem at29580 : job kept 29580 = true := by decide +kernel
theorem tested29580 : Done 29580 29581 := one at29580
theorem at29581 : job kept 29581 = true := by decide +kernel
theorem tested29581 : Done 29581 29582 := one at29581
theorem at29582 : batch kept 29582 2 = true := by decide +kernel
theorem tested29582 : Done 29582 29584 := lane at29582
theorem at29584p0 : part 29584 0 = true := by decide +kernel
theorem at29584p1 : part 29584 1 = true := by decide +kernel
theorem at29584p2 : part 29584 2 = true := by decide +kernel
theorem at29584p3 : part 29584 3 = true := by decide +kernel
theorem tested29584 : Done 29584 29585 := one (join at29584p0 at29584p1 at29584p2 at29584p3)
theorem at29585 : job kept 29585 = true := by decide +kernel
theorem tested29585 : Done 29585 29586 := one at29585
theorem at29586 : job kept 29586 = true := by decide +kernel
theorem tested29586 : Done 29586 29587 := one at29586
theorem at29587 : job kept 29587 = true := by decide +kernel
theorem tested29587 : Done 29587 29588 := one at29587
theorem at29588 : job kept 29588 = true := by decide +kernel
theorem tested29588 : Done 29588 29589 := one at29588
theorem at29589 : job kept 29589 = true := by decide +kernel
theorem tested29589 : Done 29589 29590 := one at29589
theorem at29590p0 : part 29590 0 = true := by decide +kernel
theorem at29590p1 : part 29590 1 = true := by decide +kernel
theorem at29590p2 : part 29590 2 = true := by decide +kernel
theorem at29590p3 : part 29590 3 = true := by decide +kernel
theorem tested29590 : Done 29590 29591 := one (join at29590p0 at29590p1 at29590p2 at29590p3)
theorem at29591 : job kept 29591 = true := by decide +kernel
theorem tested29591 : Done 29591 29592 := one at29591
theorem at29592 : job kept 29592 = true := by decide +kernel
theorem tested29592 : Done 29592 29593 := one at29592
theorem at29593p0 : part 29593 0 = true := by decide +kernel
theorem at29593p1 : part 29593 1 = true := by decide +kernel
theorem at29593p2 : part 29593 2 = true := by decide +kernel
theorem at29593p3 : part 29593 3 = true := by decide +kernel
theorem tested29593 : Done 29593 29594 := one (join at29593p0 at29593p1 at29593p2 at29593p3)
theorem at29594 : job kept 29594 = true := by decide +kernel
theorem tested29594 : Done 29594 29595 := one at29594
theorem at29595 : job kept 29595 = true := by decide +kernel
theorem tested29595 : Done 29595 29596 := one at29595
theorem at29596p0 : part 29596 0 = true := by decide +kernel
theorem at29596p1 : part 29596 1 = true := by decide +kernel
theorem at29596p2 : part 29596 2 = true := by decide +kernel
theorem at29596p3 : part 29596 3 = true := by decide +kernel
theorem tested29596 : Done 29596 29597 := one (join at29596p0 at29596p1 at29596p2 at29596p3)
theorem at29597 : job kept 29597 = true := by decide +kernel
theorem tested29597 : Done 29597 29598 := one at29597
theorem at29598 : job kept 29598 = true := by decide +kernel
theorem tested29598 : Done 29598 29599 := one at29598
theorem at29599 : job kept 29599 = true := by decide +kernel
theorem tested29599 : Done 29599 29600 := one at29599
theorem at29600 : job kept 29600 = true := by decide +kernel
theorem tested29600 : Done 29600 29601 := one at29600
theorem at29601p0 : part 29601 0 = true := by decide +kernel
theorem at29601p1 : part 29601 1 = true := by decide +kernel
theorem at29601p2 : part 29601 2 = true := by decide +kernel
theorem at29601p3 : part 29601 3 = true := by decide +kernel
theorem tested29601 : Done 29601 29602 := one (join at29601p0 at29601p1 at29601p2 at29601p3)
theorem at29602 : job kept 29602 = true := by decide +kernel
theorem tested29602 : Done 29602 29603 := one at29602
theorem at29603 : job kept 29603 = true := by decide +kernel
theorem tested29603 : Done 29603 29604 := one at29603
theorem at29604p0 : part 29604 0 = true := by decide +kernel
theorem at29604p1 : part 29604 1 = true := by decide +kernel
theorem at29604p2 : part 29604 2 = true := by decide +kernel
theorem at29604p3 : part 29604 3 = true := by decide +kernel
theorem tested29604 : Done 29604 29605 := one (join at29604p0 at29604p1 at29604p2 at29604p3)
theorem at29605 : job kept 29605 = true := by decide +kernel
theorem tested29605 : Done 29605 29606 := one at29605
theorem at29606 : batch kept 29606 2 = true := by decide +kernel
theorem tested29606 : Done 29606 29608 := lane at29606
theorem at29608 : job kept 29608 = true := by decide +kernel
theorem tested29608 : Done 29608 29609 := one at29608
theorem at29609 : job kept 29609 = true := by decide +kernel
theorem tested29609 : Done 29609 29610 := one at29609
theorem at29610 : job kept 29610 = true := by decide +kernel
theorem tested29610 : Done 29610 29611 := one at29610
theorem at29611 : job kept 29611 = true := by decide +kernel
theorem tested29611 : Done 29611 29612 := one at29611
theorem at29612 : batch kept 29612 2 = true := by decide +kernel
theorem tested29612 : Done 29612 29614 := lane at29612
theorem at29614p0 : part 29614 0 = true := by decide +kernel
theorem at29614p1 : part 29614 1 = true := by decide +kernel
theorem at29614p2 : part 29614 2 = true := by decide +kernel
theorem at29614p3 : part 29614 3 = true := by decide +kernel
theorem tested29614 : Done 29614 29615 := one (join at29614p0 at29614p1 at29614p2 at29614p3)
theorem at29615 : job kept 29615 = true := by decide +kernel
theorem tested29615 : Done 29615 29616 := one at29615
theorem at29616p0 : part 29616 0 = true := by decide +kernel
theorem at29616p1 : part 29616 1 = true := by decide +kernel
theorem at29616p2 : part 29616 2 = true := by decide +kernel
theorem at29616p3 : part 29616 3 = true := by decide +kernel
theorem tested29616 : Done 29616 29617 := one (join at29616p0 at29616p1 at29616p2 at29616p3)
theorem at29617p0 : part 29617 0 = true := by decide +kernel
theorem at29617p1 : part 29617 1 = true := by decide +kernel
theorem at29617p2 : part 29617 2 = true := by decide +kernel
theorem at29617p3 : part 29617 3 = true := by decide +kernel
theorem tested29617 : Done 29617 29618 := one (join at29617p0 at29617p1 at29617p2 at29617p3)
theorem at29618 : job kept 29618 = true := by decide +kernel
theorem tested29618 : Done 29618 29619 := one at29618
theorem at29619 : job kept 29619 = true := by decide +kernel
theorem tested29619 : Done 29619 29620 := one at29619
theorem at29620p0 : part 29620 0 = true := by decide +kernel
theorem at29620p1 : part 29620 1 = true := by decide +kernel
theorem at29620p2 : part 29620 2 = true := by decide +kernel
theorem at29620p3 : part 29620 3 = true := by decide +kernel
theorem tested29620 : Done 29620 29621 := one (join at29620p0 at29620p1 at29620p2 at29620p3)
theorem at29621 : batch kept 29621 2 = true := by decide +kernel
theorem tested29621 : Done 29621 29623 := lane at29621
theorem at29623 : job kept 29623 = true := by decide +kernel
theorem tested29623 : Done 29623 29624 := one at29623
theorem at29624 : job kept 29624 = true := by decide +kernel
theorem tested29624 : Done 29624 29625 := one at29624
theorem at29625p0 : part 29625 0 = true := by decide +kernel
theorem at29625p1 : part 29625 1 = true := by decide +kernel
theorem at29625p2 : part 29625 2 = true := by decide +kernel
theorem at29625p3 : part 29625 3 = true := by decide +kernel
theorem tested29625 : Done 29625 29626 := one (join at29625p0 at29625p1 at29625p2 at29625p3)
theorem at29626p0 : part 29626 0 = true := by decide +kernel
theorem at29626p1 : part 29626 1 = true := by decide +kernel
theorem at29626p2 : part 29626 2 = true := by decide +kernel
theorem at29626p3 : part 29626 3 = true := by decide +kernel
theorem tested29626 : Done 29626 29627 := one (join at29626p0 at29626p1 at29626p2 at29626p3)
theorem at29627 : batch kept 29627 2 = true := by decide +kernel
theorem tested29627 : Done 29627 29629 := lane at29627
theorem at29629 : job kept 29629 = true := by decide +kernel
theorem tested29629 : Done 29629 29630 := one at29629
theorem at29630 : job kept 29630 = true := by decide +kernel
theorem tested29630 : Done 29630 29631 := one at29630
theorem at29631 : job kept 29631 = true := by decide +kernel
theorem tested29631 : Done 29631 29632 := one at29631
theorem at29632p0 : part 29632 0 = true := by decide +kernel
theorem at29632p1 : part 29632 1 = true := by decide +kernel
theorem at29632p2 : part 29632 2 = true := by decide +kernel
theorem at29632p3 : part 29632 3 = true := by decide +kernel
theorem tested29632 : Done 29632 29633 := one (join at29632p0 at29632p1 at29632p2 at29632p3)
theorem at29633 : job kept 29633 = true := by decide +kernel
theorem tested29633 : Done 29633 29634 := one at29633
theorem at29634 : job kept 29634 = true := by decide +kernel
theorem tested29634 : Done 29634 29635 := one at29634
theorem at29635 : job kept 29635 = true := by decide +kernel
theorem tested29635 : Done 29635 29636 := one at29635
theorem at29636 : job kept 29636 = true := by decide +kernel
theorem tested29636 : Done 29636 29637 := one at29636
theorem at29637 : job kept 29637 = true := by decide +kernel
theorem tested29637 : Done 29637 29638 := one at29637
theorem at29638 : job kept 29638 = true := by decide +kernel
theorem tested29638 : Done 29638 29639 := one at29638
theorem at29639 : job kept 29639 = true := by decide +kernel
theorem tested29639 : Done 29639 29640 := one at29639
theorem at29640p0 : part 29640 0 = true := by decide +kernel
theorem at29640p1 : part 29640 1 = true := by decide +kernel
theorem at29640p2 : part 29640 2 = true := by decide +kernel
theorem at29640p3 : part 29640 3 = true := by decide +kernel
theorem tested29640 : Done 29640 29641 := one (join at29640p0 at29640p1 at29640p2 at29640p3)
theorem at29641p0 : part 29641 0 = true := by decide +kernel
theorem at29641p1 : part 29641 1 = true := by decide +kernel
theorem at29641p2 : part 29641 2 = true := by decide +kernel
theorem at29641p3 : part 29641 3 = true := by decide +kernel
theorem tested29641 : Done 29641 29642 := one (join at29641p0 at29641p1 at29641p2 at29641p3)
theorem at29642 : batch kept 29642 2 = true := by decide +kernel
theorem tested29642 : Done 29642 29644 := lane at29642
theorem at29644p0 : part 29644 0 = true := by decide +kernel
theorem at29644p1 : part 29644 1 = true := by decide +kernel
theorem at29644p2 : part 29644 2 = true := by decide +kernel
theorem at29644p3 : part 29644 3 = true := by decide +kernel
theorem tested29644 : Done 29644 29645 := one (join at29644p0 at29644p1 at29644p2 at29644p3)
theorem at29645 : job kept 29645 = true := by decide +kernel
theorem tested29645 : Done 29645 29646 := one at29645
theorem at29646 : job kept 29646 = true := by decide +kernel
theorem tested29646 : Done 29646 29647 := one at29646
theorem at29647 : job kept 29647 = true := by decide +kernel
theorem tested29647 : Done 29647 29648 := one at29647
theorem at29648 : job kept 29648 = true := by decide +kernel
theorem tested29648 : Done 29648 29649 := one at29648
theorem at29649p0 : part 29649 0 = true := by decide +kernel
theorem at29649p1 : part 29649 1 = true := by decide +kernel
theorem at29649p2 : part 29649 2 = true := by decide +kernel
theorem at29649p3 : part 29649 3 = true := by decide +kernel
theorem tested29649 : Done 29649 29650 := one (join at29649p0 at29649p1 at29649p2 at29649p3)
theorem at29650 : job kept 29650 = true := by decide +kernel
theorem tested29650 : Done 29650 29651 := one at29650
theorem at29651 : job kept 29651 = true := by decide +kernel
theorem tested29651 : Done 29651 29652 := one at29651
theorem at29652 : job kept 29652 = true := by decide +kernel
theorem tested29652 : Done 29652 29653 := one at29652
theorem at29653 : job kept 29653 = true := by decide +kernel
theorem tested29653 : Done 29653 29654 := one at29653
theorem at29654 : job kept 29654 = true := by decide +kernel
theorem tested29654 : Done 29654 29655 := one at29654
theorem at29655 : job kept 29655 = true := by decide +kernel
theorem tested29655 : Done 29655 29656 := one at29655
theorem at29656p0 : part 29656 0 = true := by decide +kernel
theorem at29656p1 : part 29656 1 = true := by decide +kernel
theorem at29656p2 : part 29656 2 = true := by decide +kernel
theorem at29656p3 : part 29656 3 = true := by decide +kernel
theorem tested29656 : Done 29656 29657 := one (join at29656p0 at29656p1 at29656p2 at29656p3)
theorem at29657 : job kept 29657 = true := by decide +kernel
theorem tested29657 : Done 29657 29658 := one at29657
theorem at29658 : job kept 29658 = true := by decide +kernel
theorem tested29658 : Done 29658 29659 := one at29658
theorem at29659 : job kept 29659 = true := by decide +kernel
theorem tested29659 : Done 29659 29660 := one at29659
theorem at29660 : job kept 29660 = true := by decide +kernel
theorem tested29660 : Done 29660 29661 := one at29660
theorem at29661 : job kept 29661 = true := by decide +kernel
theorem tested29661 : Done 29661 29662 := one at29661
theorem at29662 : job kept 29662 = true := by decide +kernel
theorem tested29662 : Done 29662 29663 := one at29662
theorem at29663 : job kept 29663 = true := by decide +kernel
theorem tested29663 : Done 29663 29664 := one at29663
theorem at29664 : job kept 29664 = true := by decide +kernel
theorem tested29664 : Done 29664 29665 := one at29664
theorem at29665p0 : part 29665 0 = true := by decide +kernel
theorem at29665p1 : part 29665 1 = true := by decide +kernel
theorem at29665p2 : part 29665 2 = true := by decide +kernel
theorem at29665p3 : part 29665 3 = true := by decide +kernel
theorem tested29665 : Done 29665 29666 := one (join at29665p0 at29665p1 at29665p2 at29665p3)
theorem at29666 : batch kept 29666 2 = true := by decide +kernel
theorem tested29666 : Done 29666 29668 := lane at29666
theorem at29668p0 : part 29668 0 = true := by decide +kernel
theorem at29668p1 : part 29668 1 = true := by decide +kernel
theorem at29668p2 : part 29668 2 = true := by decide +kernel
theorem at29668p3 : part 29668 3 = true := by decide +kernel
theorem tested29668 : Done 29668 29669 := one (join at29668p0 at29668p1 at29668p2 at29668p3)
theorem at29669 : job kept 29669 = true := by decide +kernel
theorem tested29669 : Done 29669 29670 := one at29669
theorem at29670 : job kept 29670 = true := by decide +kernel
theorem tested29670 : Done 29670 29671 := one at29670
theorem at29671 : job kept 29671 = true := by decide +kernel
theorem tested29671 : Done 29671 29672 := one at29671
theorem at29672 : job kept 29672 = true := by decide +kernel
theorem tested29672 : Done 29672 29673 := one at29672
theorem at29673 : job kept 29673 = true := by decide +kernel
theorem tested29673 : Done 29673 29674 := one at29673
theorem at29674p0 : part 29674 0 = true := by decide +kernel
theorem at29674p1 : part 29674 1 = true := by decide +kernel
theorem at29674p2 : part 29674 2 = true := by decide +kernel
theorem at29674p3 : part 29674 3 = true := by decide +kernel
theorem tested29674 : Done 29674 29675 := one (join at29674p0 at29674p1 at29674p2 at29674p3)
theorem at29675 : job kept 29675 = true := by decide +kernel
theorem tested29675 : Done 29675 29676 := one at29675
theorem at29676 : job kept 29676 = true := by decide +kernel
theorem tested29676 : Done 29676 29677 := one at29676
theorem at29677 : batch kept 29677 2 = true := by decide +kernel
theorem tested29677 : Done 29677 29679 := lane at29677
theorem at29679 : job kept 29679 = true := by decide +kernel
theorem tested29679 : Done 29679 29680 := one at29679
theorem at29680p0 : part 29680 0 = true := by decide +kernel
theorem at29680p1 : part 29680 1 = true := by decide +kernel
theorem at29680p2 : part 29680 2 = true := by decide +kernel
theorem at29680p3 : part 29680 3 = true := by decide +kernel
theorem tested29680 : Done 29680 29681 := one (join at29680p0 at29680p1 at29680p2 at29680p3)
theorem at29681 : job kept 29681 = true := by decide +kernel
theorem tested29681 : Done 29681 29682 := one at29681
theorem at29682 : job kept 29682 = true := by decide +kernel
theorem tested29682 : Done 29682 29683 := one at29682
theorem at29683 : job kept 29683 = true := by decide +kernel
theorem tested29683 : Done 29683 29684 := one at29683
theorem at29684 : job kept 29684 = true := by decide +kernel
theorem tested29684 : Done 29684 29685 := one at29684
theorem at29685 : job kept 29685 = true := by decide +kernel
theorem tested29685 : Done 29685 29686 := one at29685
theorem at29686p0 : part 29686 0 = true := by decide +kernel
theorem at29686p1 : part 29686 1 = true := by decide +kernel
theorem at29686p2 : part 29686 2 = true := by decide +kernel
theorem at29686p3 : part 29686 3 = true := by decide +kernel
theorem tested29686 : Done 29686 29687 := one (join at29686p0 at29686p1 at29686p2 at29686p3)
theorem at29687 : job kept 29687 = true := by decide +kernel
theorem tested29687 : Done 29687 29688 := one at29687
theorem at29688 : job kept 29688 = true := by decide +kernel
theorem tested29688 : Done 29688 29689 := one at29688
theorem at29689p0 : part 29689 0 = true := by decide +kernel
theorem at29689p1 : part 29689 1 = true := by decide +kernel
theorem at29689p2 : part 29689 2 = true := by decide +kernel
theorem at29689p3 : part 29689 3 = true := by decide +kernel
theorem tested29689 : Done 29689 29690 := one (join at29689p0 at29689p1 at29689p2 at29689p3)
theorem at29690 : batch kept 29690 2 = true := by decide +kernel
theorem tested29690 : Done 29690 29692 := lane at29690
theorem at29692 : job kept 29692 = true := by decide +kernel
theorem tested29692 : Done 29692 29693 := one at29692
theorem at29693 : job kept 29693 = true := by decide +kernel
theorem tested29693 : Done 29693 29694 := one at29693
theorem at29694 : job kept 29694 = true := by decide +kernel
theorem tested29694 : Done 29694 29695 := one at29694
theorem at29695 : job kept 29695 = true := by decide +kernel
theorem tested29695 : Done 29695 29696 := one at29695
theorem at29696 : job kept 29696 = true := by decide +kernel
theorem tested29696 : Done 29696 29697 := one at29696
theorem at29697 : job kept 29697 = true := by decide +kernel
theorem tested29697 : Done 29697 29698 := one at29697
theorem at29698 : job kept 29698 = true := by decide +kernel
theorem tested29698 : Done 29698 29699 := one at29698
theorem at29699 : job kept 29699 = true := by decide +kernel
theorem tested29699 : Done 29699 29700 := one at29699
theorem at29700p0 : part 29700 0 = true := by decide +kernel
theorem at29700p1 : part 29700 1 = true := by decide +kernel
theorem at29700p2 : part 29700 2 = true := by decide +kernel
theorem at29700p3 : part 29700 3 = true := by decide +kernel
theorem tested29700 : Done 29700 29701 := one (join at29700p0 at29700p1 at29700p2 at29700p3)
theorem at29701 : job kept 29701 = true := by decide +kernel
theorem tested29701 : Done 29701 29702 := one at29701
theorem at29702 : batch kept 29702 2 = true := by decide +kernel
theorem tested29702 : Done 29702 29704 := lane at29702
theorem at29704p0 : part 29704 0 = true := by decide +kernel
theorem at29704p1 : part 29704 1 = true := by decide +kernel
theorem at29704p2 : part 29704 2 = true := by decide +kernel
theorem at29704p3 : part 29704 3 = true := by decide +kernel
theorem tested29704 : Done 29704 29705 := one (join at29704p0 at29704p1 at29704p2 at29704p3)
theorem at29705 : job kept 29705 = true := by decide +kernel
theorem tested29705 : Done 29705 29706 := one at29705
theorem at29706 : job kept 29706 = true := by decide +kernel
theorem tested29706 : Done 29706 29707 := one at29706
theorem at29707 : job kept 29707 = true := by decide +kernel
theorem tested29707 : Done 29707 29708 := one at29707
theorem at29708 : job kept 29708 = true := by decide +kernel
theorem tested29708 : Done 29708 29709 := one at29708
theorem at29709 : job kept 29709 = true := by decide +kernel
theorem tested29709 : Done 29709 29710 := one at29709
theorem at29710p0 : part 29710 0 = true := by decide +kernel
theorem at29710p1 : part 29710 1 = true := by decide +kernel
theorem at29710p2 : part 29710 2 = true := by decide +kernel
theorem at29710p3 : part 29710 3 = true := by decide +kernel
theorem tested29710 : Done 29710 29711 := one (join at29710p0 at29710p1 at29710p2 at29710p3)
theorem at29711 : job kept 29711 = true := by decide +kernel
theorem tested29711 : Done 29711 29712 := one at29711
theorem at29712 : job kept 29712 = true := by decide +kernel
theorem tested29712 : Done 29712 29713 := one at29712
theorem at29713p0 : part 29713 0 = true := by decide +kernel
theorem at29713p1 : part 29713 1 = true := by decide +kernel
theorem at29713p2 : part 29713 2 = true := by decide +kernel
theorem at29713p3 : part 29713 3 = true := by decide +kernel
theorem tested29713 : Done 29713 29714 := one (join at29713p0 at29713p1 at29713p2 at29713p3)
theorem at29714 : job kept 29714 = true := by decide +kernel
theorem tested29714 : Done 29714 29715 := one at29714
theorem at29715 : job kept 29715 = true := by decide +kernel
theorem tested29715 : Done 29715 29716 := one at29715
theorem at29716p0 : part 29716 0 = true := by decide +kernel
theorem at29716p1 : part 29716 1 = true := by decide +kernel
theorem at29716p2 : part 29716 2 = true := by decide +kernel
theorem at29716p3 : part 29716 3 = true := by decide +kernel
theorem tested29716 : Done 29716 29717 := one (join at29716p0 at29716p1 at29716p2 at29716p3)

theorem page29540 : Done 29540 29717 :=
  (pair (pair (pair (pair (pair (pair (pair tested29540 tested29541) (pair tested29542 (pair tested29543 tested29544))) (pair (pair tested29545 tested29546) (pair tested29548 (pair tested29549 tested29550)))) (pair (pair (pair tested29551 tested29552) (pair tested29553 (pair tested29554 tested29555))) (pair (pair tested29556 tested29557) (pair tested29559 (pair tested29560 tested29561))))) (pair (pair (pair (pair tested29562 tested29563) (pair tested29564 (pair tested29565 tested29566))) (pair (pair tested29567 tested29568) (pair tested29569 (pair tested29570 tested29571)))) (pair (pair (pair tested29572 tested29573) (pair tested29574 (pair tested29575 tested29576))) (pair (pair tested29577 (pair tested29578 tested29579)) (pair tested29580 (pair tested29581 tested29582)))))) (pair (pair (pair (pair (pair tested29584 tested29585) (pair tested29586 (pair tested29587 tested29588))) (pair (pair tested29589 tested29590) (pair tested29591 (pair tested29592 tested29593)))) (pair (pair (pair tested29594 tested29595) (pair tested29596 (pair tested29597 tested29598))) (pair (pair tested29599 tested29600) (pair tested29601 (pair tested29602 tested29603))))) (pair (pair (pair (pair tested29604 tested29605) (pair tested29606 (pair tested29608 tested29609))) (pair (pair tested29610 tested29611) (pair tested29612 (pair tested29614 tested29615)))) (pair (pair (pair tested29616 tested29617) (pair tested29618 (pair tested29619 tested29620))) (pair (pair tested29621 (pair tested29623 tested29624)) (pair tested29625 (pair tested29626 tested29627))))))) (pair (pair (pair (pair (pair (pair tested29629 tested29630) (pair tested29631 (pair tested29632 tested29633))) (pair (pair tested29634 tested29635) (pair tested29636 (pair tested29637 tested29638)))) (pair (pair (pair tested29639 tested29640) (pair tested29641 (pair tested29642 tested29644))) (pair (pair tested29645 tested29646) (pair tested29647 (pair tested29648 tested29649))))) (pair (pair (pair (pair tested29650 tested29651) (pair tested29652 (pair tested29653 tested29654))) (pair (pair tested29655 tested29656) (pair tested29657 (pair tested29658 tested29659)))) (pair (pair (pair tested29660 tested29661) (pair tested29662 (pair tested29663 tested29664))) (pair (pair tested29665 (pair tested29666 tested29668)) (pair tested29669 (pair tested29670 tested29671)))))) (pair (pair (pair (pair (pair tested29672 tested29673) (pair tested29674 (pair tested29675 tested29676))) (pair (pair tested29677 tested29679) (pair tested29680 (pair tested29681 tested29682)))) (pair (pair (pair tested29683 tested29684) (pair tested29685 (pair tested29686 tested29687))) (pair (pair tested29688 (pair tested29689 tested29690)) (pair tested29692 (pair tested29693 tested29694))))) (pair (pair (pair (pair tested29695 tested29696) (pair tested29697 (pair tested29698 tested29699))) (pair (pair tested29700 tested29701) (pair tested29702 (pair tested29704 tested29705)))) (pair (pair (pair tested29706 tested29707) (pair tested29708 (pair tested29709 tested29710))) (pair (pair tested29711 (pair tested29712 tested29713)) (pair tested29714 (pair tested29715 tested29716))))))))

end A366724.Junco
#print axioms A366724.Junco.page29540
