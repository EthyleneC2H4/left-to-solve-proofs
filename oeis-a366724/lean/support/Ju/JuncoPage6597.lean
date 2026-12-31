import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at6597 : job kept 6597 = true := by decide +kernel
theorem tested6597 : Done 6597 6598 := one at6597
theorem at6598 : job kept 6598 = true := by decide +kernel
theorem tested6598 : Done 6598 6599 := one at6598
theorem at6599 : job kept 6599 = true := by decide +kernel
theorem tested6599 : Done 6599 6600 := one at6599
theorem at6600 : job kept 6600 = true := by decide +kernel
theorem tested6600 : Done 6600 6601 := one at6600
theorem at6601p0 : part 6601 0 = true := by decide +kernel
theorem at6601p1 : part 6601 1 = true := by decide +kernel
theorem at6601p2 : part 6601 2 = true := by decide +kernel
theorem at6601p3 : part 6601 3 = true := by decide +kernel
theorem tested6601 : Done 6601 6602 := one (join at6601p0 at6601p1 at6601p2 at6601p3)
theorem at6602 : batch kept 6602 2 = true := by decide +kernel
theorem tested6602 : Done 6602 6604 := lane at6602
theorem at6604p0 : part 6604 0 = true := by decide +kernel
theorem at6604p1 : part 6604 1 = true := by decide +kernel
theorem at6604p2 : part 6604 2 = true := by decide +kernel
theorem at6604p3 : part 6604 3 = true := by decide +kernel
theorem tested6604 : Done 6604 6605 := one (join at6604p0 at6604p1 at6604p2 at6604p3)
theorem at6605 : job kept 6605 = true := by decide +kernel
theorem tested6605 : Done 6605 6606 := one at6605
theorem at6606 : job kept 6606 = true := by decide +kernel
theorem tested6606 : Done 6606 6607 := one at6606
theorem at6607 : job kept 6607 = true := by decide +kernel
theorem tested6607 : Done 6607 6608 := one at6607
theorem at6608 : job kept 6608 = true := by decide +kernel
theorem tested6608 : Done 6608 6609 := one at6608
theorem at6609p0 : part 6609 0 = true := by decide +kernel
theorem at6609p1 : part 6609 1 = true := by decide +kernel
theorem at6609p2 : part 6609 2 = true := by decide +kernel
theorem at6609p3 : part 6609 3 = true := by decide +kernel
theorem tested6609 : Done 6609 6610 := one (join at6609p0 at6609p1 at6609p2 at6609p3)
theorem at6610p0 : part 6610 0 = true := by decide +kernel
theorem at6610p1 : part 6610 1 = true := by decide +kernel
theorem at6610p2 : part 6610 2 = true := by decide +kernel
theorem at6610p3 : part 6610 3 = true := by decide +kernel
theorem tested6610 : Done 6610 6611 := one (join at6610p0 at6610p1 at6610p2 at6610p3)
theorem at6611 : job kept 6611 = true := by decide +kernel
theorem tested6611 : Done 6611 6612 := one at6611
theorem at6612 : job kept 6612 = true := by decide +kernel
theorem tested6612 : Done 6612 6613 := one at6612
theorem at6613 : job kept 6613 = true := by decide +kernel
theorem tested6613 : Done 6613 6614 := one at6613
theorem at6614 : batch kept 6614 2 = true := by decide +kernel
theorem tested6614 : Done 6614 6616 := lane at6614
theorem at6616p0 : part 6616 0 = true := by decide +kernel
theorem at6616p1 : part 6616 1 = true := by decide +kernel
theorem at6616p2 : part 6616 2 = true := by decide +kernel
theorem at6616p3 : part 6616 3 = true := by decide +kernel
theorem tested6616 : Done 6616 6617 := one (join at6616p0 at6616p1 at6616p2 at6616p3)
theorem at6617 : job kept 6617 = true := by decide +kernel
theorem tested6617 : Done 6617 6618 := one at6617
theorem at6618 : job kept 6618 = true := by decide +kernel
theorem tested6618 : Done 6618 6619 := one at6618
theorem at6619 : job kept 6619 = true := by decide +kernel
theorem tested6619 : Done 6619 6620 := one at6619
theorem at6620 : job kept 6620 = true := by decide +kernel
theorem tested6620 : Done 6620 6621 := one at6620
theorem at6621 : job kept 6621 = true := by decide +kernel
theorem tested6621 : Done 6621 6622 := one at6621
theorem at6622 : job kept 6622 = true := by decide +kernel
theorem tested6622 : Done 6622 6623 := one at6622
theorem at6623 : job kept 6623 = true := by decide +kernel
theorem tested6623 : Done 6623 6624 := one at6623
theorem at6624p0 : part 6624 0 = true := by decide +kernel
theorem at6624p1 : part 6624 1 = true := by decide +kernel
theorem at6624p2 : part 6624 2 = true := by decide +kernel
theorem at6624p3 : part 6624 3 = true := by decide +kernel
theorem tested6624 : Done 6624 6625 := one (join at6624p0 at6624p1 at6624p2 at6624p3)
theorem at6625p0 : part 6625 0 = true := by decide +kernel
theorem at6625p1 : part 6625 1 = true := by decide +kernel
theorem at6625p2 : part 6625 2 = true := by decide +kernel
theorem at6625p3 : part 6625 3 = true := by decide +kernel
theorem tested6625 : Done 6625 6626 := one (join at6625p0 at6625p1 at6625p2 at6625p3)
theorem at6626 : batch kept 6626 2 = true := by decide +kernel
theorem tested6626 : Done 6626 6628 := lane at6626
theorem at6628p0 : part 6628 0 = true := by decide +kernel
theorem at6628p1 : part 6628 1 = true := by decide +kernel
theorem at6628p2 : part 6628 2 = true := by decide +kernel
theorem at6628p3 : part 6628 3 = true := by decide +kernel
theorem tested6628 : Done 6628 6629 := one (join at6628p0 at6628p1 at6628p2 at6628p3)
theorem at6629 : job kept 6629 = true := by decide +kernel
theorem tested6629 : Done 6629 6630 := one at6629
theorem at6630 : job kept 6630 = true := by decide +kernel
theorem tested6630 : Done 6630 6631 := one at6630
theorem at6631 : job kept 6631 = true := by decide +kernel
theorem tested6631 : Done 6631 6632 := one at6631
theorem at6632 : job kept 6632 = true := by decide +kernel
theorem tested6632 : Done 6632 6633 := one at6632
theorem at6633 : job kept 6633 = true := by decide +kernel
theorem tested6633 : Done 6633 6634 := one at6633
theorem at6634 : job kept 6634 = true := by decide +kernel
theorem tested6634 : Done 6634 6635 := one at6634
theorem at6635 : job kept 6635 = true := by decide +kernel
theorem tested6635 : Done 6635 6636 := one at6635
theorem at6636 : job kept 6636 = true := by decide +kernel
theorem tested6636 : Done 6636 6637 := one at6636
theorem at6637 : job kept 6637 = true := by decide +kernel
theorem tested6637 : Done 6637 6638 := one at6637
theorem at6638 : batch kept 6638 2 = true := by decide +kernel
theorem tested6638 : Done 6638 6640 := lane at6638
theorem at6640p0 : part 6640 0 = true := by decide +kernel
theorem at6640p1 : part 6640 1 = true := by decide +kernel
theorem at6640p2 : part 6640 2 = true := by decide +kernel
theorem at6640p3 : part 6640 3 = true := by decide +kernel
theorem tested6640 : Done 6640 6641 := one (join at6640p0 at6640p1 at6640p2 at6640p3)
theorem at6641 : job kept 6641 = true := by decide +kernel
theorem tested6641 : Done 6641 6642 := one at6641
theorem at6642 : job kept 6642 = true := by decide +kernel
theorem tested6642 : Done 6642 6643 := one at6642
theorem at6643 : job kept 6643 = true := by decide +kernel
theorem tested6643 : Done 6643 6644 := one at6643
theorem at6644 : job kept 6644 = true := by decide +kernel
theorem tested6644 : Done 6644 6645 := one at6644
theorem at6645 : job kept 6645 = true := by decide +kernel
theorem tested6645 : Done 6645 6646 := one at6645
theorem at6646 : job kept 6646 = true := by decide +kernel
theorem tested6646 : Done 6646 6647 := one at6646
theorem at6647 : job kept 6647 = true := by decide +kernel
theorem tested6647 : Done 6647 6648 := one at6647
theorem at6648 : job kept 6648 = true := by decide +kernel
theorem tested6648 : Done 6648 6649 := one at6648
theorem at6649p0 : part 6649 0 = true := by decide +kernel
theorem at6649p1 : part 6649 1 = true := by decide +kernel
theorem at6649p2 : part 6649 2 = true := by decide +kernel
theorem at6649p3 : part 6649 3 = true := by decide +kernel
theorem tested6649 : Done 6649 6650 := one (join at6649p0 at6649p1 at6649p2 at6649p3)
theorem at6650 : job kept 6650 = true := by decide +kernel
theorem tested6650 : Done 6650 6651 := one at6650
theorem at6651 : job kept 6651 = true := by decide +kernel
theorem tested6651 : Done 6651 6652 := one at6651
theorem at6652p0 : part 6652 0 = true := by decide +kernel
theorem at6652p1 : part 6652 1 = true := by decide +kernel
theorem at6652p2 : part 6652 2 = true := by decide +kernel
theorem at6652p3 : part 6652 3 = true := by decide +kernel
theorem tested6652 : Done 6652 6653 := one (join at6652p0 at6652p1 at6652p2 at6652p3)
theorem at6653 : job kept 6653 = true := by decide +kernel
theorem tested6653 : Done 6653 6654 := one at6653
theorem at6654 : job kept 6654 = true := by decide +kernel
theorem tested6654 : Done 6654 6655 := one at6654
theorem at6655 : job kept 6655 = true := by decide +kernel
theorem tested6655 : Done 6655 6656 := one at6655
theorem at6656 : job kept 6656 = true := by decide +kernel
theorem tested6656 : Done 6656 6657 := one at6656
theorem at6657 : job kept 6657 = true := by decide +kernel
theorem tested6657 : Done 6657 6658 := one at6657
theorem at6658 : job kept 6658 = true := by decide +kernel
theorem tested6658 : Done 6658 6659 := one at6658
theorem at6659 : job kept 6659 = true := by decide +kernel
theorem tested6659 : Done 6659 6660 := one at6659
theorem at6660 : job kept 6660 = true := by decide +kernel
theorem tested6660 : Done 6660 6661 := one at6660
theorem at6661 : job kept 6661 = true := by decide +kernel
theorem tested6661 : Done 6661 6662 := one at6661
theorem at6662 : batch kept 6662 2 = true := by decide +kernel
theorem tested6662 : Done 6662 6664 := lane at6662
theorem at6664p0 : part 6664 0 = true := by decide +kernel
theorem at6664p1 : part 6664 1 = true := by decide +kernel
theorem at6664p2 : part 6664 2 = true := by decide +kernel
theorem at6664p3 : part 6664 3 = true := by decide +kernel
theorem tested6664 : Done 6664 6665 := one (join at6664p0 at6664p1 at6664p2 at6664p3)
theorem at6665 : job kept 6665 = true := by decide +kernel
theorem tested6665 : Done 6665 6666 := one at6665
theorem at6666p0 : part 6666 0 = true := by decide +kernel
theorem at6666p1 : part 6666 1 = true := by decide +kernel
theorem at6666p2 : part 6666 2 = true := by decide +kernel
theorem at6666p3 : part 6666 3 = true := by decide +kernel
theorem tested6666 : Done 6666 6667 := one (join at6666p0 at6666p1 at6666p2 at6666p3)
theorem at6667 : batch kept 6667 2 = true := by decide +kernel
theorem tested6667 : Done 6667 6669 := lane at6667
theorem at6669 : job kept 6669 = true := by decide +kernel
theorem tested6669 : Done 6669 6670 := one at6669
theorem at6670p0 : part 6670 0 = true := by decide +kernel
theorem at6670p1 : part 6670 1 = true := by decide +kernel
theorem at6670p2 : part 6670 2 = true := by decide +kernel
theorem at6670p3 : part 6670 3 = true := by decide +kernel
theorem tested6670 : Done 6670 6671 := one (join at6670p0 at6670p1 at6670p2 at6670p3)
theorem at6671 : job kept 6671 = true := by decide +kernel
theorem tested6671 : Done 6671 6672 := one at6671
theorem at6672 : job kept 6672 = true := by decide +kernel
theorem tested6672 : Done 6672 6673 := one at6672
theorem at6673p0 : part 6673 0 = true := by decide +kernel
theorem at6673p1 : part 6673 1 = true := by decide +kernel
theorem at6673p2 : part 6673 2 = true := by decide +kernel
theorem at6673p3 : part 6673 3 = true := by decide +kernel
theorem tested6673 : Done 6673 6674 := one (join at6673p0 at6673p1 at6673p2 at6673p3)
theorem at6674 : batch kept 6674 2 = true := by decide +kernel
theorem tested6674 : Done 6674 6676 := lane at6674
theorem at6676p0 : part 6676 0 = true := by decide +kernel
theorem at6676p1 : part 6676 1 = true := by decide +kernel
theorem at6676p2 : part 6676 2 = true := by decide +kernel
theorem at6676p3 : part 6676 3 = true := by decide +kernel
theorem tested6676 : Done 6676 6677 := one (join at6676p0 at6676p1 at6676p2 at6676p3)
theorem at6677 : batch kept 6677 2 = true := by decide +kernel
theorem tested6677 : Done 6677 6679 := lane at6677
theorem at6679 : job kept 6679 = true := by decide +kernel
theorem tested6679 : Done 6679 6680 := one at6679
theorem at6680 : job kept 6680 = true := by decide +kernel
theorem tested6680 : Done 6680 6681 := one at6680
theorem at6681p0 : part 6681 0 = true := by decide +kernel
theorem at6681p1 : part 6681 1 = true := by decide +kernel
theorem at6681p2 : part 6681 2 = true := by decide +kernel
theorem at6681p3 : part 6681 3 = true := by decide +kernel
theorem tested6681 : Done 6681 6682 := one (join at6681p0 at6681p1 at6681p2 at6681p3)
theorem at6682 : job kept 6682 = true := by decide +kernel
theorem tested6682 : Done 6682 6683 := one at6682
theorem at6683 : job kept 6683 = true := by decide +kernel
theorem tested6683 : Done 6683 6684 := one at6683
theorem at6684p0 : part 6684 0 = true := by decide +kernel
theorem at6684p1 : part 6684 1 = true := by decide +kernel
theorem at6684p2 : part 6684 2 = true := by decide +kernel
theorem at6684p3 : part 6684 3 = true := by decide +kernel
theorem tested6684 : Done 6684 6685 := one (join at6684p0 at6684p1 at6684p2 at6684p3)
theorem at6685 : job kept 6685 = true := by decide +kernel
theorem tested6685 : Done 6685 6686 := one at6685
theorem at6686 : batch kept 6686 2 = true := by decide +kernel
theorem tested6686 : Done 6686 6688 := lane at6686
theorem at6688 : job kept 6688 = true := by decide +kernel
theorem tested6688 : Done 6688 6689 := one at6688
theorem at6689 : job kept 6689 = true := by decide +kernel
theorem tested6689 : Done 6689 6690 := one at6689
theorem at6690 : job kept 6690 = true := by decide +kernel
theorem tested6690 : Done 6690 6691 := one at6690
theorem at6691 : job kept 6691 = true := by decide +kernel
theorem tested6691 : Done 6691 6692 := one at6691
theorem at6692 : batch kept 6692 2 = true := by decide +kernel
theorem tested6692 : Done 6692 6694 := lane at6692
theorem at6694p0 : part 6694 0 = true := by decide +kernel
theorem at6694p1 : part 6694 1 = true := by decide +kernel
theorem at6694p2 : part 6694 2 = true := by decide +kernel
theorem at6694p3 : part 6694 3 = true := by decide +kernel
theorem tested6694 : Done 6694 6695 := one (join at6694p0 at6694p1 at6694p2 at6694p3)
theorem at6695 : job kept 6695 = true := by decide +kernel
theorem tested6695 : Done 6695 6696 := one at6695
theorem at6696 : job kept 6696 = true := by decide +kernel
theorem tested6696 : Done 6696 6697 := one at6696
theorem at6697p0 : part 6697 0 = true := by decide +kernel
theorem at6697p1 : part 6697 1 = true := by decide +kernel
theorem at6697p2 : part 6697 2 = true := by decide +kernel
theorem at6697p3 : part 6697 3 = true := by decide +kernel
theorem tested6697 : Done 6697 6698 := one (join at6697p0 at6697p1 at6697p2 at6697p3)
theorem at6698 : batch kept 6698 2 = true := by decide +kernel
theorem tested6698 : Done 6698 6700 := lane at6698
theorem at6700p0 : part 6700 0 = true := by decide +kernel
theorem at6700p1 : part 6700 1 = true := by decide +kernel
theorem at6700p2 : part 6700 2 = true := by decide +kernel
theorem at6700p3 : part 6700 3 = true := by decide +kernel
theorem tested6700 : Done 6700 6701 := one (join at6700p0 at6700p1 at6700p2 at6700p3)
theorem at6701 : batch kept 6701 2 = true := by decide +kernel
theorem tested6701 : Done 6701 6703 := lane at6701
theorem at6703 : job kept 6703 = true := by decide +kernel
theorem tested6703 : Done 6703 6704 := one at6703
theorem at6704 : job kept 6704 = true := by decide +kernel
theorem tested6704 : Done 6704 6705 := one at6704
theorem at6705p0 : part 6705 0 = true := by decide +kernel
theorem at6705p1 : part 6705 1 = true := by decide +kernel
theorem at6705p2 : part 6705 2 = true := by decide +kernel
theorem at6705p3 : part 6705 3 = true := by decide +kernel
theorem tested6705 : Done 6705 6706 := one (join at6705p0 at6705p1 at6705p2 at6705p3)
theorem at6706 : job kept 6706 = true := by decide +kernel
theorem tested6706 : Done 6706 6707 := one at6706
theorem at6707 : job kept 6707 = true := by decide +kernel
theorem tested6707 : Done 6707 6708 := one at6707
theorem at6708 : job kept 6708 = true := by decide +kernel
theorem tested6708 : Done 6708 6709 := one at6708
theorem at6709 : job kept 6709 = true := by decide +kernel
theorem tested6709 : Done 6709 6710 := one at6709
theorem at6710 : batch kept 6710 2 = true := by decide +kernel
theorem tested6710 : Done 6710 6712 := lane at6710
theorem at6712p0 : part 6712 0 = true := by decide +kernel
theorem at6712p1 : part 6712 1 = true := by decide +kernel
theorem at6712p2 : part 6712 2 = true := by decide +kernel
theorem at6712p3 : part 6712 3 = true := by decide +kernel
theorem tested6712 : Done 6712 6713 := one (join at6712p0 at6712p1 at6712p2 at6712p3)
theorem at6713 : job kept 6713 = true := by decide +kernel
theorem tested6713 : Done 6713 6714 := one at6713
theorem at6714 : job kept 6714 = true := by decide +kernel
theorem tested6714 : Done 6714 6715 := one at6714
theorem at6715 : job kept 6715 = true := by decide +kernel
theorem tested6715 : Done 6715 6716 := one at6715
theorem at6716 : batch kept 6716 2 = true := by decide +kernel
theorem tested6716 : Done 6716 6718 := lane at6716
theorem at6718 : job kept 6718 = true := by decide +kernel
theorem tested6718 : Done 6718 6719 := one at6718
theorem at6719 : job kept 6719 = true := by decide +kernel
theorem tested6719 : Done 6719 6720 := one at6719
theorem at6720 : job kept 6720 = true := by decide +kernel
theorem tested6720 : Done 6720 6721 := one at6720
theorem at6721p0 : part 6721 0 = true := by decide +kernel
theorem at6721p1 : part 6721 1 = true := by decide +kernel
theorem at6721p2 : part 6721 2 = true := by decide +kernel
theorem at6721p3 : part 6721 3 = true := by decide +kernel
theorem tested6721 : Done 6721 6722 := one (join at6721p0 at6721p1 at6721p2 at6721p3)
theorem at6722 : batch kept 6722 2 = true := by decide +kernel
theorem tested6722 : Done 6722 6724 := lane at6722
theorem at6724p0 : part 6724 0 = true := by decide +kernel
theorem at6724p1 : part 6724 1 = true := by decide +kernel
theorem at6724p2 : part 6724 2 = true := by decide +kernel
theorem at6724p3 : part 6724 3 = true := by decide +kernel
theorem tested6724 : Done 6724 6725 := one (join at6724p0 at6724p1 at6724p2 at6724p3)
theorem at6725 : job kept 6725 = true := by decide +kernel
theorem tested6725 : Done 6725 6726 := one at6725
theorem at6726 : job kept 6726 = true := by decide +kernel
theorem tested6726 : Done 6726 6727 := one at6726
theorem at6727 : batch kept 6727 2 = true := by decide +kernel
theorem tested6727 : Done 6727 6729 := lane at6727
theorem at6729p0 : part 6729 0 = true := by decide +kernel
theorem at6729p1 : part 6729 1 = true := by decide +kernel
theorem at6729p2 : part 6729 2 = true := by decide +kernel
theorem at6729p3 : part 6729 3 = true := by decide +kernel
theorem tested6729 : Done 6729 6730 := one (join at6729p0 at6729p1 at6729p2 at6729p3)
theorem at6730 : job kept 6730 = true := by decide +kernel
theorem tested6730 : Done 6730 6731 := one at6730
theorem at6731 : batch kept 6731 2 = true := by decide +kernel
theorem tested6731 : Done 6731 6733 := lane at6731
theorem at6733 : job kept 6733 = true := by decide +kernel
theorem tested6733 : Done 6733 6734 := one at6733
theorem at6734 : batch kept 6734 2 = true := by decide +kernel
theorem tested6734 : Done 6734 6736 := lane at6734
theorem at6736p0 : part 6736 0 = true := by decide +kernel
theorem at6736p1 : part 6736 1 = true := by decide +kernel
theorem at6736p2 : part 6736 2 = true := by decide +kernel
theorem at6736p3 : part 6736 3 = true := by decide +kernel
theorem tested6736 : Done 6736 6737 := one (join at6736p0 at6736p1 at6736p2 at6736p3)
theorem at6737 : job kept 6737 = true := by decide +kernel
theorem tested6737 : Done 6737 6738 := one at6737
theorem at6738 : job kept 6738 = true := by decide +kernel
theorem tested6738 : Done 6738 6739 := one at6738
theorem at6739 : job kept 6739 = true := by decide +kernel
theorem tested6739 : Done 6739 6740 := one at6739
theorem at6740 : job kept 6740 = true := by decide +kernel
theorem tested6740 : Done 6740 6741 := one at6740
theorem at6741 : job kept 6741 = true := by decide +kernel
theorem tested6741 : Done 6741 6742 := one at6741
theorem at6742 : job kept 6742 = true := by decide +kernel
theorem tested6742 : Done 6742 6743 := one at6742
theorem at6743 : job kept 6743 = true := by decide +kernel
theorem tested6743 : Done 6743 6744 := one at6743
theorem at6744 : job kept 6744 = true := by decide +kernel
theorem tested6744 : Done 6744 6745 := one at6744
theorem at6745p0 : part 6745 0 = true := by decide +kernel
theorem at6745p1 : part 6745 1 = true := by decide +kernel
theorem at6745p2 : part 6745 2 = true := by decide +kernel
theorem at6745p3 : part 6745 3 = true := by decide +kernel
theorem tested6745 : Done 6745 6746 := one (join at6745p0 at6745p1 at6745p2 at6745p3)
theorem at6746 : batch kept 6746 2 = true := by decide +kernel
theorem tested6746 : Done 6746 6748 := lane at6746
theorem at6748 : job kept 6748 = true := by decide +kernel
theorem tested6748 : Done 6748 6749 := one at6748
theorem at6749 : job kept 6749 = true := by decide +kernel
theorem tested6749 : Done 6749 6750 := one at6749
theorem at6750 : job kept 6750 = true := by decide +kernel
theorem tested6750 : Done 6750 6751 := one at6750
theorem at6751 : job kept 6751 = true := by decide +kernel
theorem tested6751 : Done 6751 6752 := one at6751
theorem at6752 : job kept 6752 = true := by decide +kernel
theorem tested6752 : Done 6752 6753 := one at6752
theorem at6753 : job kept 6753 = true := by decide +kernel
theorem tested6753 : Done 6753 6754 := one at6753
theorem at6754p0 : part 6754 0 = true := by decide +kernel
theorem at6754p1 : part 6754 1 = true := by decide +kernel
theorem at6754p2 : part 6754 2 = true := by decide +kernel
theorem at6754p3 : part 6754 3 = true := by decide +kernel
theorem tested6754 : Done 6754 6755 := one (join at6754p0 at6754p1 at6754p2 at6754p3)
theorem at6755 : job kept 6755 = true := by decide +kernel
theorem tested6755 : Done 6755 6756 := one at6755
theorem at6756p0 : part 6756 0 = true := by decide +kernel
theorem at6756p1 : part 6756 1 = true := by decide +kernel
theorem at6756p2 : part 6756 2 = true := by decide +kernel
theorem at6756p3 : part 6756 3 = true := by decide +kernel
theorem tested6756 : Done 6756 6757 := one (join at6756p0 at6756p1 at6756p2 at6756p3)
theorem at6757 : job kept 6757 = true := by decide +kernel
theorem tested6757 : Done 6757 6758 := one at6757
theorem at6758 : batch kept 6758 2 = true := by decide +kernel
theorem tested6758 : Done 6758 6760 := lane at6758
theorem at6760p0 : part 6760 0 = true := by decide +kernel
theorem at6760p1 : part 6760 1 = true := by decide +kernel
theorem at6760p2 : part 6760 2 = true := by decide +kernel
theorem at6760p3 : part 6760 3 = true := by decide +kernel
theorem tested6760 : Done 6760 6761 := one (join at6760p0 at6760p1 at6760p2 at6760p3)
theorem at6761 : job kept 6761 = true := by decide +kernel
theorem tested6761 : Done 6761 6762 := one at6761
theorem at6762 : job kept 6762 = true := by decide +kernel
theorem tested6762 : Done 6762 6763 := one at6762
theorem at6763 : job kept 6763 = true := by decide +kernel
theorem tested6763 : Done 6763 6764 := one at6763
theorem at6764 : job kept 6764 = true := by decide +kernel
theorem tested6764 : Done 6764 6765 := one at6764
theorem at6765 : job kept 6765 = true := by decide +kernel
theorem tested6765 : Done 6765 6766 := one at6765
theorem at6766 : job kept 6766 = true := by decide +kernel
theorem tested6766 : Done 6766 6767 := one at6766
theorem at6767 : job kept 6767 = true := by decide +kernel
theorem tested6767 : Done 6767 6768 := one at6767
theorem at6768 : job kept 6768 = true := by decide +kernel
theorem tested6768 : Done 6768 6769 := one at6768
theorem at6769p0 : part 6769 0 = true := by decide +kernel
theorem at6769p1 : part 6769 1 = true := by decide +kernel
theorem at6769p2 : part 6769 2 = true := by decide +kernel
theorem at6769p3 : part 6769 3 = true := by decide +kernel
theorem tested6769 : Done 6769 6770 := one (join at6769p0 at6769p1 at6769p2 at6769p3)
theorem at6770 : job kept 6770 = true := by decide +kernel
theorem tested6770 : Done 6770 6771 := one at6770
theorem at6771 : job kept 6771 = true := by decide +kernel
theorem tested6771 : Done 6771 6772 := one at6771
theorem at6772 : job kept 6772 = true := by decide +kernel
theorem tested6772 : Done 6772 6773 := one at6772
theorem at6773 : job kept 6773 = true := by decide +kernel
theorem tested6773 : Done 6773 6774 := one at6773
theorem at6774 : job kept 6774 = true := by decide +kernel
theorem tested6774 : Done 6774 6775 := one at6774
theorem at6775 : job kept 6775 = true := by decide +kernel
theorem tested6775 : Done 6775 6776 := one at6775
theorem at6776 : job kept 6776 = true := by decide +kernel
theorem tested6776 : Done 6776 6777 := one at6776
theorem at6777 : job kept 6777 = true := by decide +kernel
theorem tested6777 : Done 6777 6778 := one at6777
theorem at6778 : job kept 6778 = true := by decide +kernel
theorem tested6778 : Done 6778 6779 := one at6778
theorem at6779 : job kept 6779 = true := by decide +kernel
theorem tested6779 : Done 6779 6780 := one at6779
theorem at6780 : job kept 6780 = true := by decide +kernel
theorem tested6780 : Done 6780 6781 := one at6780
theorem at6781 : job kept 6781 = true := by decide +kernel
theorem tested6781 : Done 6781 6782 := one at6781
theorem at6782 : batch kept 6782 2 = true := by decide +kernel
theorem tested6782 : Done 6782 6784 := lane at6782
theorem at6784p0 : part 6784 0 = true := by decide +kernel
theorem at6784p1 : part 6784 1 = true := by decide +kernel
theorem at6784p2 : part 6784 2 = true := by decide +kernel
theorem at6784p3 : part 6784 3 = true := by decide +kernel
theorem tested6784 : Done 6784 6785 := one (join at6784p0 at6784p1 at6784p2 at6784p3)
theorem at6785 : job kept 6785 = true := by decide +kernel
theorem tested6785 : Done 6785 6786 := one at6785
theorem at6786 : job kept 6786 = true := by decide +kernel
theorem tested6786 : Done 6786 6787 := one at6786
theorem at6787 : batch kept 6787 2 = true := by decide +kernel
theorem tested6787 : Done 6787 6789 := lane at6787
theorem at6789 : job kept 6789 = true := by decide +kernel
theorem tested6789 : Done 6789 6790 := one at6789
theorem at6790 : job kept 6790 = true := by decide +kernel
theorem tested6790 : Done 6790 6791 := one at6790
theorem at6791 : job kept 6791 = true := by decide +kernel
theorem tested6791 : Done 6791 6792 := one at6791
theorem at6792 : job kept 6792 = true := by decide +kernel
theorem tested6792 : Done 6792 6793 := one at6792
theorem at6793p0 : part 6793 0 = true := by decide +kernel
theorem at6793p1 : part 6793 1 = true := by decide +kernel
theorem at6793p2 : part 6793 2 = true := by decide +kernel
theorem at6793p3 : part 6793 3 = true := by decide +kernel
theorem tested6793 : Done 6793 6794 := one (join at6793p0 at6793p1 at6793p2 at6793p3)
theorem at6794 : batch kept 6794 2 = true := by decide +kernel
theorem tested6794 : Done 6794 6796 := lane at6794
theorem at6796p0 : part 6796 0 = true := by decide +kernel
theorem at6796p1 : part 6796 1 = true := by decide +kernel
theorem at6796p2 : part 6796 2 = true := by decide +kernel
theorem at6796p3 : part 6796 3 = true := by decide +kernel
theorem tested6796 : Done 6796 6797 := one (join at6796p0 at6796p1 at6796p2 at6796p3)
theorem at6797 : batch kept 6797 2 = true := by decide +kernel
theorem tested6797 : Done 6797 6799 := lane at6797
theorem at6799 : job kept 6799 = true := by decide +kernel
theorem tested6799 : Done 6799 6800 := one at6799

theorem page6597 : Done 6597 6800 :=
  (pair (pair (pair (pair (pair (pair (pair tested6597 tested6598) (pair tested6599 (pair tested6600 tested6601))) (pair (pair tested6602 (pair tested6604 tested6605)) (pair tested6606 (pair tested6607 tested6608)))) (pair (pair (pair tested6609 tested6610) (pair tested6611 (pair tested6612 tested6613))) (pair (pair tested6614 (pair tested6616 tested6617)) (pair tested6618 (pair tested6619 tested6620))))) (pair (pair (pair (pair tested6621 tested6622) (pair tested6623 (pair tested6624 tested6625))) (pair (pair tested6626 (pair tested6628 tested6629)) (pair tested6630 (pair tested6631 tested6632)))) (pair (pair (pair tested6633 tested6634) (pair tested6635 (pair tested6636 tested6637))) (pair (pair tested6638 (pair tested6640 tested6641)) (pair tested6642 (pair tested6643 tested6644)))))) (pair (pair (pair (pair (pair tested6645 tested6646) (pair tested6647 (pair tested6648 tested6649))) (pair (pair tested6650 (pair tested6651 tested6652)) (pair tested6653 (pair tested6654 tested6655)))) (pair (pair (pair tested6656 tested6657) (pair tested6658 (pair tested6659 tested6660))) (pair (pair tested6661 (pair tested6662 tested6664)) (pair tested6665 (pair tested6666 tested6667))))) (pair (pair (pair (pair tested6669 tested6670) (pair tested6671 (pair tested6672 tested6673))) (pair (pair tested6674 (pair tested6676 tested6677)) (pair tested6679 (pair tested6680 tested6681)))) (pair (pair (pair tested6682 (pair tested6683 tested6684)) (pair tested6685 (pair tested6686 tested6688))) (pair (pair tested6689 (pair tested6690 tested6691)) (pair tested6692 (pair tested6694 tested6695))))))) (pair (pair (pair (pair (pair (pair tested6696 tested6697) (pair tested6698 (pair tested6700 tested6701))) (pair (pair tested6703 (pair tested6704 tested6705)) (pair tested6706 (pair tested6707 tested6708)))) (pair (pair (pair tested6709 tested6710) (pair tested6712 (pair tested6713 tested6714))) (pair (pair tested6715 (pair tested6716 tested6718)) (pair tested6719 (pair tested6720 tested6721))))) (pair (pair (pair (pair tested6722 tested6724) (pair tested6725 (pair tested6726 tested6727))) (pair (pair tested6729 (pair tested6730 tested6731)) (pair tested6733 (pair tested6734 tested6736)))) (pair (pair (pair tested6737 (pair tested6738 tested6739)) (pair tested6740 (pair tested6741 tested6742))) (pair (pair tested6743 (pair tested6744 tested6745)) (pair tested6746 (pair tested6748 tested6749)))))) (pair (pair (pair (pair (pair tested6750 tested6751) (pair tested6752 (pair tested6753 tested6754))) (pair (pair tested6755 (pair tested6756 tested6757)) (pair tested6758 (pair tested6760 tested6761)))) (pair (pair (pair tested6762 tested6763) (pair tested6764 (pair tested6765 tested6766))) (pair (pair tested6767 (pair tested6768 tested6769)) (pair tested6770 (pair tested6771 tested6772))))) (pair (pair (pair (pair tested6773 tested6774) (pair tested6775 (pair tested6776 tested6777))) (pair (pair tested6778 (pair tested6779 tested6780)) (pair tested6781 (pair tested6782 tested6784)))) (pair (pair (pair tested6785 (pair tested6786 tested6787)) (pair tested6789 (pair tested6790 tested6791))) (pair (pair tested6792 (pair tested6793 tested6794)) (pair tested6796 (pair tested6797 tested6799))))))))

end A366724.Junco
#print axioms A366724.Junco.page6597
