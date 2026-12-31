import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at9583 : job kept 9583 = true := by decide +kernel
theorem tested9583 : Done 9583 9584 := one at9583
theorem at9584 : job kept 9584 = true := by decide +kernel
theorem tested9584 : Done 9584 9585 := one at9584
theorem at9585p0 : part 9585 0 = true := by decide +kernel
theorem at9585p1 : part 9585 1 = true := by decide +kernel
theorem at9585p2 : part 9585 2 = true := by decide +kernel
theorem at9585p3 : part 9585 3 = true := by decide +kernel
theorem tested9585 : Done 9585 9586 := one (join at9585p0 at9585p1 at9585p2 at9585p3)
theorem at9586p0 : part 9586 0 = true := by decide +kernel
theorem at9586p1 : part 9586 1 = true := by decide +kernel
theorem at9586p2 : part 9586 2 = true := by decide +kernel
theorem at9586p3 : part 9586 3 = true := by decide +kernel
theorem tested9586 : Done 9586 9587 := one (join at9586p0 at9586p1 at9586p2 at9586p3)
theorem at9587 : job kept 9587 = true := by decide +kernel
theorem tested9587 : Done 9587 9588 := one at9587
theorem at9588 : job kept 9588 = true := by decide +kernel
theorem tested9588 : Done 9588 9589 := one at9588
theorem at9589 : job kept 9589 = true := by decide +kernel
theorem tested9589 : Done 9589 9590 := one at9589
theorem at9590 : job kept 9590 = true := by decide +kernel
theorem tested9590 : Done 9590 9591 := one at9590
theorem at9591 : job kept 9591 = true := by decide +kernel
theorem tested9591 : Done 9591 9592 := one at9591
theorem at9592p0 : part 9592 0 = true := by decide +kernel
theorem at9592p1 : part 9592 1 = true := by decide +kernel
theorem at9592p2 : part 9592 2 = true := by decide +kernel
theorem at9592p3 : part 9592 3 = true := by decide +kernel
theorem tested9592 : Done 9592 9593 := one (join at9592p0 at9592p1 at9592p2 at9592p3)
theorem at9593 : job kept 9593 = true := by decide +kernel
theorem tested9593 : Done 9593 9594 := one at9593
theorem at9594 : job kept 9594 = true := by decide +kernel
theorem tested9594 : Done 9594 9595 := one at9594
theorem at9595 : job kept 9595 = true := by decide +kernel
theorem tested9595 : Done 9595 9596 := one at9595
theorem at9596 : job kept 9596 = true := by decide +kernel
theorem tested9596 : Done 9596 9597 := one at9596
theorem at9597 : job kept 9597 = true := by decide +kernel
theorem tested9597 : Done 9597 9598 := one at9597
theorem at9598 : job kept 9598 = true := by decide +kernel
theorem tested9598 : Done 9598 9599 := one at9598
theorem at9599 : job kept 9599 = true := by decide +kernel
theorem tested9599 : Done 9599 9600 := one at9599
theorem at9600 : job kept 9600 = true := by decide +kernel
theorem tested9600 : Done 9600 9601 := one at9600
theorem at9601p0 : part 9601 0 = true := by decide +kernel
theorem at9601p1 : part 9601 1 = true := by decide +kernel
theorem at9601p2 : part 9601 2 = true := by decide +kernel
theorem at9601p3 : part 9601 3 = true := by decide +kernel
theorem tested9601 : Done 9601 9602 := one (join at9601p0 at9601p1 at9601p2 at9601p3)
theorem at9602 : batch kept 9602 2 = true := by decide +kernel
theorem tested9602 : Done 9602 9604 := lane at9602
theorem at9604p0 : part 9604 0 = true := by decide +kernel
theorem at9604p1 : part 9604 1 = true := by decide +kernel
theorem at9604p2 : part 9604 2 = true := by decide +kernel
theorem at9604p3 : part 9604 3 = true := by decide +kernel
theorem tested9604 : Done 9604 9605 := one (join at9604p0 at9604p1 at9604p2 at9604p3)
theorem at9605 : job kept 9605 = true := by decide +kernel
theorem tested9605 : Done 9605 9606 := one at9605
theorem at9606 : job kept 9606 = true := by decide +kernel
theorem tested9606 : Done 9606 9607 := one at9606
theorem at9607 : batch kept 9607 2 = true := by decide +kernel
theorem tested9607 : Done 9607 9609 := lane at9607
theorem at9609p0 : part 9609 0 = true := by decide +kernel
theorem at9609p1 : part 9609 1 = true := by decide +kernel
theorem at9609p2 : part 9609 2 = true := by decide +kernel
theorem at9609p3 : part 9609 3 = true := by decide +kernel
theorem tested9609 : Done 9609 9610 := one (join at9609p0 at9609p1 at9609p2 at9609p3)
theorem at9610p0 : part 9610 0 = true := by decide +kernel
theorem at9610p1 : part 9610 1 = true := by decide +kernel
theorem at9610p2 : part 9610 2 = true := by decide +kernel
theorem at9610p3 : part 9610 3 = true := by decide +kernel
theorem tested9610 : Done 9610 9611 := one (join at9610p0 at9610p1 at9610p2 at9610p3)
theorem at9611 : job kept 9611 = true := by decide +kernel
theorem tested9611 : Done 9611 9612 := one at9611
theorem at9612 : job kept 9612 = true := by decide +kernel
theorem tested9612 : Done 9612 9613 := one at9612
theorem at9613 : job kept 9613 = true := by decide +kernel
theorem tested9613 : Done 9613 9614 := one at9613
theorem at9614 : batch kept 9614 2 = true := by decide +kernel
theorem tested9614 : Done 9614 9616 := lane at9614
theorem at9616p0 : part 9616 0 = true := by decide +kernel
theorem at9616p1 : part 9616 1 = true := by decide +kernel
theorem at9616p2 : part 9616 2 = true := by decide +kernel
theorem at9616p3 : part 9616 3 = true := by decide +kernel
theorem tested9616 : Done 9616 9617 := one (join at9616p0 at9616p1 at9616p2 at9616p3)
theorem at9617 : job kept 9617 = true := by decide +kernel
theorem tested9617 : Done 9617 9618 := one at9617
theorem at9618 : job kept 9618 = true := by decide +kernel
theorem tested9618 : Done 9618 9619 := one at9618
theorem at9619 : job kept 9619 = true := by decide +kernel
theorem tested9619 : Done 9619 9620 := one at9619
theorem at9620 : job kept 9620 = true := by decide +kernel
theorem tested9620 : Done 9620 9621 := one at9620
theorem at9621 : job kept 9621 = true := by decide +kernel
theorem tested9621 : Done 9621 9622 := one at9621
theorem at9622 : job kept 9622 = true := by decide +kernel
theorem tested9622 : Done 9622 9623 := one at9622
theorem at9623 : job kept 9623 = true := by decide +kernel
theorem tested9623 : Done 9623 9624 := one at9623
theorem at9624p0 : part 9624 0 = true := by decide +kernel
theorem at9624p1 : part 9624 1 = true := by decide +kernel
theorem at9624p2 : part 9624 2 = true := by decide +kernel
theorem at9624p3 : part 9624 3 = true := by decide +kernel
theorem tested9624 : Done 9624 9625 := one (join at9624p0 at9624p1 at9624p2 at9624p3)
theorem at9625p0 : part 9625 0 = true := by decide +kernel
theorem at9625p1 : part 9625 1 = true := by decide +kernel
theorem at9625p2 : part 9625 2 = true := by decide +kernel
theorem at9625p3 : part 9625 3 = true := by decide +kernel
theorem tested9625 : Done 9625 9626 := one (join at9625p0 at9625p1 at9625p2 at9625p3)
theorem at9626 : job kept 9626 = true := by decide +kernel
theorem tested9626 : Done 9626 9627 := one at9626
theorem at9627 : job kept 9627 = true := by decide +kernel
theorem tested9627 : Done 9627 9628 := one at9627
theorem at9628 : job kept 9628 = true := by decide +kernel
theorem tested9628 : Done 9628 9629 := one at9628
theorem at9629 : job kept 9629 = true := by decide +kernel
theorem tested9629 : Done 9629 9630 := one at9629
theorem at9630 : job kept 9630 = true := by decide +kernel
theorem tested9630 : Done 9630 9631 := one at9630
theorem at9631 : job kept 9631 = true := by decide +kernel
theorem tested9631 : Done 9631 9632 := one at9631
theorem at9632 : job kept 9632 = true := by decide +kernel
theorem tested9632 : Done 9632 9633 := one at9632
theorem at9633p0 : part 9633 0 = true := by decide +kernel
theorem at9633p1 : part 9633 1 = true := by decide +kernel
theorem at9633p2 : part 9633 2 = true := by decide +kernel
theorem at9633p3 : part 9633 3 = true := by decide +kernel
theorem tested9633 : Done 9633 9634 := one (join at9633p0 at9633p1 at9633p2 at9633p3)
theorem at9634p0 : part 9634 0 = true := by decide +kernel
theorem at9634p1 : part 9634 1 = true := by decide +kernel
theorem at9634p2 : part 9634 2 = true := by decide +kernel
theorem at9634p3 : part 9634 3 = true := by decide +kernel
theorem tested9634 : Done 9634 9635 := one (join at9634p0 at9634p1 at9634p2 at9634p3)
theorem at9635 : job kept 9635 = true := by decide +kernel
theorem tested9635 : Done 9635 9636 := one at9635
theorem at9636p0 : part 9636 0 = true := by decide +kernel
theorem at9636p1 : part 9636 1 = true := by decide +kernel
theorem at9636p2 : part 9636 2 = true := by decide +kernel
theorem at9636p3 : part 9636 3 = true := by decide +kernel
theorem tested9636 : Done 9636 9637 := one (join at9636p0 at9636p1 at9636p2 at9636p3)
theorem at9637 : batch kept 9637 2 = true := by decide +kernel
theorem tested9637 : Done 9637 9639 := lane at9637
theorem at9639 : job kept 9639 = true := by decide +kernel
theorem tested9639 : Done 9639 9640 := one at9639
theorem at9640p0 : part 9640 0 = true := by decide +kernel
theorem at9640p1 : part 9640 1 = true := by decide +kernel
theorem at9640p2 : part 9640 2 = true := by decide +kernel
theorem at9640p3 : part 9640 3 = true := by decide +kernel
theorem tested9640 : Done 9640 9641 := one (join at9640p0 at9640p1 at9640p2 at9640p3)
theorem at9641 : job kept 9641 = true := by decide +kernel
theorem tested9641 : Done 9641 9642 := one at9641
theorem at9642 : job kept 9642 = true := by decide +kernel
theorem tested9642 : Done 9642 9643 := one at9642
theorem at9643 : job kept 9643 = true := by decide +kernel
theorem tested9643 : Done 9643 9644 := one at9643
theorem at9644 : job kept 9644 = true := by decide +kernel
theorem tested9644 : Done 9644 9645 := one at9644
theorem at9645 : job kept 9645 = true := by decide +kernel
theorem tested9645 : Done 9645 9646 := one at9645
theorem at9646p0 : part 9646 0 = true := by decide +kernel
theorem at9646p1 : part 9646 1 = true := by decide +kernel
theorem at9646p2 : part 9646 2 = true := by decide +kernel
theorem at9646p3 : part 9646 3 = true := by decide +kernel
theorem tested9646 : Done 9646 9647 := one (join at9646p0 at9646p1 at9646p2 at9646p3)
theorem at9647 : job kept 9647 = true := by decide +kernel
theorem tested9647 : Done 9647 9648 := one at9647
theorem at9648 : job kept 9648 = true := by decide +kernel
theorem tested9648 : Done 9648 9649 := one at9648
theorem at9649p0 : part 9649 0 = true := by decide +kernel
theorem at9649p1 : part 9649 1 = true := by decide +kernel
theorem at9649p2 : part 9649 2 = true := by decide +kernel
theorem at9649p3 : part 9649 3 = true := by decide +kernel
theorem tested9649 : Done 9649 9650 := one (join at9649p0 at9649p1 at9649p2 at9649p3)
theorem at9650 : batch kept 9650 2 = true := by decide +kernel
theorem tested9650 : Done 9650 9652 := lane at9650
theorem at9652p0 : part 9652 0 = true := by decide +kernel
theorem at9652p1 : part 9652 1 = true := by decide +kernel
theorem at9652p2 : part 9652 2 = true := by decide +kernel
theorem at9652p3 : part 9652 3 = true := by decide +kernel
theorem tested9652 : Done 9652 9653 := one (join at9652p0 at9652p1 at9652p2 at9652p3)
theorem at9653 : job kept 9653 = true := by decide +kernel
theorem tested9653 : Done 9653 9654 := one at9653
theorem at9654p0 : part 9654 0 = true := by decide +kernel
theorem at9654p1 : part 9654 1 = true := by decide +kernel
theorem at9654p2 : part 9654 2 = true := by decide +kernel
theorem at9654p3 : part 9654 3 = true := by decide +kernel
theorem tested9654 : Done 9654 9655 := one (join at9654p0 at9654p1 at9654p2 at9654p3)
theorem at9655 : job kept 9655 = true := by decide +kernel
theorem tested9655 : Done 9655 9656 := one at9655
theorem at9656 : job kept 9656 = true := by decide +kernel
theorem tested9656 : Done 9656 9657 := one at9656
theorem at9657 : job kept 9657 = true := by decide +kernel
theorem tested9657 : Done 9657 9658 := one at9657
theorem at9658 : job kept 9658 = true := by decide +kernel
theorem tested9658 : Done 9658 9659 := one at9658
theorem at9659 : job kept 9659 = true := by decide +kernel
theorem tested9659 : Done 9659 9660 := one at9659
theorem at9660 : job kept 9660 = true := by decide +kernel
theorem tested9660 : Done 9660 9661 := one at9660
theorem at9661 : job kept 9661 = true := by decide +kernel
theorem tested9661 : Done 9661 9662 := one at9661
theorem at9662 : batch kept 9662 2 = true := by decide +kernel
theorem tested9662 : Done 9662 9664 := lane at9662
theorem at9664p0 : part 9664 0 = true := by decide +kernel
theorem at9664p1 : part 9664 1 = true := by decide +kernel
theorem at9664p2 : part 9664 2 = true := by decide +kernel
theorem at9664p3 : part 9664 3 = true := by decide +kernel
theorem tested9664 : Done 9664 9665 := one (join at9664p0 at9664p1 at9664p2 at9664p3)
theorem at9665 : job kept 9665 = true := by decide +kernel
theorem tested9665 : Done 9665 9666 := one at9665
theorem at9666 : job kept 9666 = true := by decide +kernel
theorem tested9666 : Done 9666 9667 := one at9666
theorem at9667 : job kept 9667 = true := by decide +kernel
theorem tested9667 : Done 9667 9668 := one at9667
theorem at9668 : job kept 9668 = true := by decide +kernel
theorem tested9668 : Done 9668 9669 := one at9668
theorem at9669 : job kept 9669 = true := by decide +kernel
theorem tested9669 : Done 9669 9670 := one at9669
theorem at9670 : job kept 9670 = true := by decide +kernel
theorem tested9670 : Done 9670 9671 := one at9670
theorem at9671 : job kept 9671 = true := by decide +kernel
theorem tested9671 : Done 9671 9672 := one at9671
theorem at9672 : job kept 9672 = true := by decide +kernel
theorem tested9672 : Done 9672 9673 := one at9672
theorem at9673p0 : part 9673 0 = true := by decide +kernel
theorem at9673p1 : part 9673 1 = true := by decide +kernel
theorem at9673p2 : part 9673 2 = true := by decide +kernel
theorem at9673p3 : part 9673 3 = true := by decide +kernel
theorem tested9673 : Done 9673 9674 := one (join at9673p0 at9673p1 at9673p2 at9673p3)
theorem at9674 : job kept 9674 = true := by decide +kernel
theorem tested9674 : Done 9674 9675 := one at9674
theorem at9675 : job kept 9675 = true := by decide +kernel
theorem tested9675 : Done 9675 9676 := one at9675
theorem at9676p0 : part 9676 0 = true := by decide +kernel
theorem at9676p1 : part 9676 1 = true := by decide +kernel
theorem at9676p2 : part 9676 2 = true := by decide +kernel
theorem at9676p3 : part 9676 3 = true := by decide +kernel
theorem tested9676 : Done 9676 9677 := one (join at9676p0 at9676p1 at9676p2 at9676p3)
theorem at9677 : batch kept 9677 2 = true := by decide +kernel
theorem tested9677 : Done 9677 9679 := lane at9677
theorem at9679 : job kept 9679 = true := by decide +kernel
theorem tested9679 : Done 9679 9680 := one at9679
theorem at9680 : job kept 9680 = true := by decide +kernel
theorem tested9680 : Done 9680 9681 := one at9680
theorem at9681p0 : part 9681 0 = true := by decide +kernel
theorem at9681p1 : part 9681 1 = true := by decide +kernel
theorem at9681p2 : part 9681 2 = true := by decide +kernel
theorem at9681p3 : part 9681 3 = true := by decide +kernel
theorem tested9681 : Done 9681 9682 := one (join at9681p0 at9681p1 at9681p2 at9681p3)
theorem at9682 : job kept 9682 = true := by decide +kernel
theorem tested9682 : Done 9682 9683 := one at9682
theorem at9683 : job kept 9683 = true := by decide +kernel
theorem tested9683 : Done 9683 9684 := one at9683
theorem at9684p0 : part 9684 0 = true := by decide +kernel
theorem at9684p1 : part 9684 1 = true := by decide +kernel
theorem at9684p2 : part 9684 2 = true := by decide +kernel
theorem at9684p3 : part 9684 3 = true := by decide +kernel
theorem tested9684 : Done 9684 9685 := one (join at9684p0 at9684p1 at9684p2 at9684p3)
theorem at9685 : job kept 9685 = true := by decide +kernel
theorem tested9685 : Done 9685 9686 := one at9685
theorem at9686 : batch kept 9686 2 = true := by decide +kernel
theorem tested9686 : Done 9686 9688 := lane at9686
theorem at9688 : job kept 9688 = true := by decide +kernel
theorem tested9688 : Done 9688 9689 := one at9688
theorem at9689 : job kept 9689 = true := by decide +kernel
theorem tested9689 : Done 9689 9690 := one at9689
theorem at9690 : job kept 9690 = true := by decide +kernel
theorem tested9690 : Done 9690 9691 := one at9690
theorem at9691 : job kept 9691 = true := by decide +kernel
theorem tested9691 : Done 9691 9692 := one at9691
theorem at9692 : batch kept 9692 2 = true := by decide +kernel
theorem tested9692 : Done 9692 9694 := lane at9692
theorem at9694p0 : part 9694 0 = true := by decide +kernel
theorem at9694p1 : part 9694 1 = true := by decide +kernel
theorem at9694p2 : part 9694 2 = true := by decide +kernel
theorem at9694p3 : part 9694 3 = true := by decide +kernel
theorem tested9694 : Done 9694 9695 := one (join at9694p0 at9694p1 at9694p2 at9694p3)
theorem at9695 : job kept 9695 = true := by decide +kernel
theorem tested9695 : Done 9695 9696 := one at9695
theorem at9696p0 : part 9696 0 = true := by decide +kernel
theorem at9696p1 : part 9696 1 = true := by decide +kernel
theorem at9696p2 : part 9696 2 = true := by decide +kernel
theorem at9696p3 : part 9696 3 = true := by decide +kernel
theorem tested9696 : Done 9696 9697 := one (join at9696p0 at9696p1 at9696p2 at9696p3)
theorem at9697p0 : part 9697 0 = true := by decide +kernel
theorem at9697p1 : part 9697 1 = true := by decide +kernel
theorem at9697p2 : part 9697 2 = true := by decide +kernel
theorem at9697p3 : part 9697 3 = true := by decide +kernel
theorem tested9697 : Done 9697 9698 := one (join at9697p0 at9697p1 at9697p2 at9697p3)
theorem at9698 : job kept 9698 = true := by decide +kernel
theorem tested9698 : Done 9698 9699 := one at9698
theorem at9699 : job kept 9699 = true := by decide +kernel
theorem tested9699 : Done 9699 9700 := one at9699
theorem at9700p0 : part 9700 0 = true := by decide +kernel
theorem at9700p1 : part 9700 1 = true := by decide +kernel
theorem at9700p2 : part 9700 2 = true := by decide +kernel
theorem at9700p3 : part 9700 3 = true := by decide +kernel
theorem tested9700 : Done 9700 9701 := one (join at9700p0 at9700p1 at9700p2 at9700p3)
theorem at9701 : batch kept 9701 2 = true := by decide +kernel
theorem tested9701 : Done 9701 9703 := lane at9701
theorem at9703 : job kept 9703 = true := by decide +kernel
theorem tested9703 : Done 9703 9704 := one at9703
theorem at9704 : job kept 9704 = true := by decide +kernel
theorem tested9704 : Done 9704 9705 := one at9704
theorem at9705 : job kept 9705 = true := by decide +kernel
theorem tested9705 : Done 9705 9706 := one at9705
theorem at9706p0 : part 9706 0 = true := by decide +kernel
theorem at9706p1 : part 9706 1 = true := by decide +kernel
theorem at9706p2 : part 9706 2 = true := by decide +kernel
theorem at9706p3 : part 9706 3 = true := by decide +kernel
theorem tested9706 : Done 9706 9707 := one (join at9706p0 at9706p1 at9706p2 at9706p3)
theorem at9707 : job kept 9707 = true := by decide +kernel
theorem tested9707 : Done 9707 9708 := one at9707
theorem at9708 : job kept 9708 = true := by decide +kernel
theorem tested9708 : Done 9708 9709 := one at9708
theorem at9709 : job kept 9709 = true := by decide +kernel
theorem tested9709 : Done 9709 9710 := one at9709
theorem at9710 : job kept 9710 = true := by decide +kernel
theorem tested9710 : Done 9710 9711 := one at9710
theorem at9711 : job kept 9711 = true := by decide +kernel
theorem tested9711 : Done 9711 9712 := one at9711
theorem at9712 : job kept 9712 = true := by decide +kernel
theorem tested9712 : Done 9712 9713 := one at9712
theorem at9713 : job kept 9713 = true := by decide +kernel
theorem tested9713 : Done 9713 9714 := one at9713
theorem at9714 : job kept 9714 = true := by decide +kernel
theorem tested9714 : Done 9714 9715 := one at9714
theorem at9715 : job kept 9715 = true := by decide +kernel
theorem tested9715 : Done 9715 9716 := one at9715
theorem at9716 : job kept 9716 = true := by decide +kernel
theorem tested9716 : Done 9716 9717 := one at9716
theorem at9717 : job kept 9717 = true := by decide +kernel
theorem tested9717 : Done 9717 9718 := one at9717
theorem at9718 : job kept 9718 = true := by decide +kernel
theorem tested9718 : Done 9718 9719 := one at9718
theorem at9719 : job kept 9719 = true := by decide +kernel
theorem tested9719 : Done 9719 9720 := one at9719
theorem at9720 : job kept 9720 = true := by decide +kernel
theorem tested9720 : Done 9720 9721 := one at9720
theorem at9721p0 : part 9721 0 = true := by decide +kernel
theorem at9721p1 : part 9721 1 = true := by decide +kernel
theorem at9721p2 : part 9721 2 = true := by decide +kernel
theorem at9721p3 : part 9721 3 = true := by decide +kernel
theorem tested9721 : Done 9721 9722 := one (join at9721p0 at9721p1 at9721p2 at9721p3)
theorem at9722 : batch kept 9722 2 = true := by decide +kernel
theorem tested9722 : Done 9722 9724 := lane at9722
theorem at9724p0 : part 9724 0 = true := by decide +kernel
theorem at9724p1 : part 9724 1 = true := by decide +kernel
theorem at9724p2 : part 9724 2 = true := by decide +kernel
theorem at9724p3 : part 9724 3 = true := by decide +kernel
theorem tested9724 : Done 9724 9725 := one (join at9724p0 at9724p1 at9724p2 at9724p3)
theorem at9725 : job kept 9725 = true := by decide +kernel
theorem tested9725 : Done 9725 9726 := one at9725
theorem at9726 : job kept 9726 = true := by decide +kernel
theorem tested9726 : Done 9726 9727 := one at9726
theorem at9727 : batch kept 9727 2 = true := by decide +kernel
theorem tested9727 : Done 9727 9729 := lane at9727
theorem at9729p0 : part 9729 0 = true := by decide +kernel
theorem at9729p1 : part 9729 1 = true := by decide +kernel
theorem at9729p2 : part 9729 2 = true := by decide +kernel
theorem at9729p3 : part 9729 3 = true := by decide +kernel
theorem tested9729 : Done 9729 9730 := one (join at9729p0 at9729p1 at9729p2 at9729p3)
theorem at9730 : job kept 9730 = true := by decide +kernel
theorem tested9730 : Done 9730 9731 := one at9730
theorem at9731 : job kept 9731 = true := by decide +kernel
theorem tested9731 : Done 9731 9732 := one at9731
theorem at9732 : job kept 9732 = true := by decide +kernel
theorem tested9732 : Done 9732 9733 := one at9732
theorem at9733 : job kept 9733 = true := by decide +kernel
theorem tested9733 : Done 9733 9734 := one at9733
theorem at9734 : job kept 9734 = true := by decide +kernel
theorem tested9734 : Done 9734 9735 := one at9734
theorem at9735 : job kept 9735 = true := by decide +kernel
theorem tested9735 : Done 9735 9736 := one at9735
theorem at9736p0 : part 9736 0 = true := by decide +kernel
theorem at9736p1 : part 9736 1 = true := by decide +kernel
theorem at9736p2 : part 9736 2 = true := by decide +kernel
theorem at9736p3 : part 9736 3 = true := by decide +kernel
theorem tested9736 : Done 9736 9737 := one (join at9736p0 at9736p1 at9736p2 at9736p3)
theorem at9737 : job kept 9737 = true := by decide +kernel
theorem tested9737 : Done 9737 9738 := one at9737
theorem at9738 : job kept 9738 = true := by decide +kernel
theorem tested9738 : Done 9738 9739 := one at9738
theorem at9739 : job kept 9739 = true := by decide +kernel
theorem tested9739 : Done 9739 9740 := one at9739
theorem at9740 : job kept 9740 = true := by decide +kernel
theorem tested9740 : Done 9740 9741 := one at9740
theorem at9741 : job kept 9741 = true := by decide +kernel
theorem tested9741 : Done 9741 9742 := one at9741
theorem at9742 : job kept 9742 = true := by decide +kernel
theorem tested9742 : Done 9742 9743 := one at9742
theorem at9743 : job kept 9743 = true := by decide +kernel
theorem tested9743 : Done 9743 9744 := one at9743
theorem at9744p0 : part 9744 0 = true := by decide +kernel
theorem at9744p1 : part 9744 1 = true := by decide +kernel
theorem at9744p2 : part 9744 2 = true := by decide +kernel
theorem at9744p3 : part 9744 3 = true := by decide +kernel
theorem tested9744 : Done 9744 9745 := one (join at9744p0 at9744p1 at9744p2 at9744p3)
theorem at9745p0 : part 9745 0 = true := by decide +kernel
theorem at9745p1 : part 9745 1 = true := by decide +kernel
theorem at9745p2 : part 9745 2 = true := by decide +kernel
theorem at9745p3 : part 9745 3 = true := by decide +kernel
theorem tested9745 : Done 9745 9746 := one (join at9745p0 at9745p1 at9745p2 at9745p3)
theorem at9746 : batch kept 9746 2 = true := by decide +kernel
theorem tested9746 : Done 9746 9748 := lane at9746
theorem at9748p0 : part 9748 0 = true := by decide +kernel
theorem at9748p1 : part 9748 1 = true := by decide +kernel
theorem at9748p2 : part 9748 2 = true := by decide +kernel
theorem at9748p3 : part 9748 3 = true := by decide +kernel
theorem tested9748 : Done 9748 9749 := one (join at9748p0 at9748p1 at9748p2 at9748p3)
theorem at9749 : job kept 9749 = true := by decide +kernel
theorem tested9749 : Done 9749 9750 := one at9749
theorem at9750 : job kept 9750 = true := by decide +kernel
theorem tested9750 : Done 9750 9751 := one at9750
theorem at9751 : job kept 9751 = true := by decide +kernel
theorem tested9751 : Done 9751 9752 := one at9751
theorem at9752 : job kept 9752 = true := by decide +kernel
theorem tested9752 : Done 9752 9753 := one at9752
theorem at9753p0 : part 9753 0 = true := by decide +kernel
theorem at9753p1 : part 9753 1 = true := by decide +kernel
theorem at9753p2 : part 9753 2 = true := by decide +kernel
theorem at9753p3 : part 9753 3 = true := by decide +kernel
theorem tested9753 : Done 9753 9754 := one (join at9753p0 at9753p1 at9753p2 at9753p3)

theorem page9583 : Done 9583 9754 :=
  (pair (pair (pair (pair (pair (pair (pair tested9583 tested9584) (pair tested9585 tested9586)) (pair (pair tested9587 tested9588) (pair tested9589 (pair tested9590 tested9591)))) (pair (pair (pair tested9592 tested9593) (pair tested9594 (pair tested9595 tested9596))) (pair (pair tested9597 tested9598) (pair tested9599 (pair tested9600 tested9601))))) (pair (pair (pair (pair tested9602 tested9604) (pair tested9605 (pair tested9606 tested9607))) (pair (pair tested9609 tested9610) (pair tested9611 (pair tested9612 tested9613)))) (pair (pair (pair tested9614 tested9616) (pair tested9617 (pair tested9618 tested9619))) (pair (pair tested9620 tested9621) (pair tested9622 (pair tested9623 tested9624)))))) (pair (pair (pair (pair (pair tested9625 tested9626) (pair tested9627 (pair tested9628 tested9629))) (pair (pair tested9630 tested9631) (pair tested9632 (pair tested9633 tested9634)))) (pair (pair (pair tested9635 tested9636) (pair tested9637 (pair tested9639 tested9640))) (pair (pair tested9641 tested9642) (pair tested9643 (pair tested9644 tested9645))))) (pair (pair (pair (pair tested9646 tested9647) (pair tested9648 (pair tested9649 tested9650))) (pair (pair tested9652 tested9653) (pair tested9654 (pair tested9655 tested9656)))) (pair (pair (pair tested9657 tested9658) (pair tested9659 (pair tested9660 tested9661))) (pair (pair tested9662 tested9664) (pair tested9665 (pair tested9666 tested9667))))))) (pair (pair (pair (pair (pair (pair tested9668 tested9669) (pair tested9670 tested9671)) (pair (pair tested9672 tested9673) (pair tested9674 (pair tested9675 tested9676)))) (pair (pair (pair tested9677 tested9679) (pair tested9680 (pair tested9681 tested9682))) (pair (pair tested9683 tested9684) (pair tested9685 (pair tested9686 tested9688))))) (pair (pair (pair (pair tested9689 tested9690) (pair tested9691 (pair tested9692 tested9694))) (pair (pair tested9695 tested9696) (pair tested9697 (pair tested9698 tested9699)))) (pair (pair (pair tested9700 tested9701) (pair tested9703 (pair tested9704 tested9705))) (pair (pair tested9706 tested9707) (pair tested9708 (pair tested9709 tested9710)))))) (pair (pair (pair (pair (pair tested9711 tested9712) (pair tested9713 (pair tested9714 tested9715))) (pair (pair tested9716 tested9717) (pair tested9718 (pair tested9719 tested9720)))) (pair (pair (pair tested9721 tested9722) (pair tested9724 (pair tested9725 tested9726))) (pair (pair tested9727 tested9729) (pair tested9730 (pair tested9731 tested9732))))) (pair (pair (pair (pair tested9733 tested9734) (pair tested9735 (pair tested9736 tested9737))) (pair (pair tested9738 tested9739) (pair tested9740 (pair tested9741 tested9742)))) (pair (pair (pair tested9743 tested9744) (pair tested9745 (pair tested9746 tested9748))) (pair (pair tested9749 tested9750) (pair tested9751 (pair tested9752 tested9753))))))))

end A366724.Junco
#print axioms A366724.Junco.page9583
