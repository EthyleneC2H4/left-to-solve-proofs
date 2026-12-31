import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at40607 : job kept 40607 = true := by decide +kernel
theorem tested40607 : Done 40607 40608 := one at40607
theorem at40608 : job kept 40608 = true := by decide +kernel
theorem tested40608 : Done 40608 40609 := one at40608
theorem at40609p0 : part 40609 0 = true := by decide +kernel
theorem at40609p1 : part 40609 1 = true := by decide +kernel
theorem at40609p2 : part 40609 2 = true := by decide +kernel
theorem at40609p3 : part 40609 3 = true := by decide +kernel
theorem tested40609 : Done 40609 40610 := one (join at40609p0 at40609p1 at40609p2 at40609p3)
theorem at40610 : batch kept 40610 2 = true := by decide +kernel
theorem tested40610 : Done 40610 40612 := lane at40610
theorem at40612 : job kept 40612 = true := by decide +kernel
theorem tested40612 : Done 40612 40613 := one at40612
theorem at40613 : job kept 40613 = true := by decide +kernel
theorem tested40613 : Done 40613 40614 := one at40613
theorem at40614 : job kept 40614 = true := by decide +kernel
theorem tested40614 : Done 40614 40615 := one at40614
theorem at40615 : job kept 40615 = true := by decide +kernel
theorem tested40615 : Done 40615 40616 := one at40615
theorem at40616 : job kept 40616 = true := by decide +kernel
theorem tested40616 : Done 40616 40617 := one at40616
theorem at40617 : job kept 40617 = true := by decide +kernel
theorem tested40617 : Done 40617 40618 := one at40617
theorem at40618 : job kept 40618 = true := by decide +kernel
theorem tested40618 : Done 40618 40619 := one at40618
theorem at40619 : job kept 40619 = true := by decide +kernel
theorem tested40619 : Done 40619 40620 := one at40619
theorem at40620 : job kept 40620 = true := by decide +kernel
theorem tested40620 : Done 40620 40621 := one at40620
theorem at40621 : job kept 40621 = true := by decide +kernel
theorem tested40621 : Done 40621 40622 := one at40621
theorem at40622 : batch kept 40622 2 = true := by decide +kernel
theorem tested40622 : Done 40622 40624 := lane at40622
theorem at40624p0 : part 40624 0 = true := by decide +kernel
theorem at40624p1 : part 40624 1 = true := by decide +kernel
theorem at40624p2 : part 40624 2 = true := by decide +kernel
theorem at40624p3 : part 40624 3 = true := by decide +kernel
theorem tested40624 : Done 40624 40625 := one (join at40624p0 at40624p1 at40624p2 at40624p3)
theorem at40625 : job kept 40625 = true := by decide +kernel
theorem tested40625 : Done 40625 40626 := one at40625
theorem at40626 : job kept 40626 = true := by decide +kernel
theorem tested40626 : Done 40626 40627 := one at40626
theorem at40627 : job kept 40627 = true := by decide +kernel
theorem tested40627 : Done 40627 40628 := one at40627
theorem at40628 : job kept 40628 = true := by decide +kernel
theorem tested40628 : Done 40628 40629 := one at40628
theorem at40629 : job kept 40629 = true := by decide +kernel
theorem tested40629 : Done 40629 40630 := one at40629
theorem at40630p0 : part 40630 0 = true := by decide +kernel
theorem at40630p1 : part 40630 1 = true := by decide +kernel
theorem at40630p2 : part 40630 2 = true := by decide +kernel
theorem at40630p3 : part 40630 3 = true := by decide +kernel
theorem tested40630 : Done 40630 40631 := one (join at40630p0 at40630p1 at40630p2 at40630p3)
theorem at40631 : job kept 40631 = true := by decide +kernel
theorem tested40631 : Done 40631 40632 := one at40631
theorem at40632 : job kept 40632 = true := by decide +kernel
theorem tested40632 : Done 40632 40633 := one at40632
theorem at40633p0 : part 40633 0 = true := by decide +kernel
theorem at40633p1 : part 40633 1 = true := by decide +kernel
theorem at40633p2 : part 40633 2 = true := by decide +kernel
theorem at40633p3 : part 40633 3 = true := by decide +kernel
theorem tested40633 : Done 40633 40634 := one (join at40633p0 at40633p1 at40633p2 at40633p3)
theorem at40634 : batch kept 40634 2 = true := by decide +kernel
theorem tested40634 : Done 40634 40636 := lane at40634
theorem at40636p0 : part 40636 0 = true := by decide +kernel
theorem at40636p1 : part 40636 1 = true := by decide +kernel
theorem at40636p2 : part 40636 2 = true := by decide +kernel
theorem at40636p3 : part 40636 3 = true := by decide +kernel
theorem tested40636 : Done 40636 40637 := one (join at40636p0 at40636p1 at40636p2 at40636p3)
theorem at40637 : batch kept 40637 2 = true := by decide +kernel
theorem tested40637 : Done 40637 40639 := lane at40637
theorem at40639 : job kept 40639 = true := by decide +kernel
theorem tested40639 : Done 40639 40640 := one at40639
theorem at40640 : job kept 40640 = true := by decide +kernel
theorem tested40640 : Done 40640 40641 := one at40640
theorem at40641p0 : part 40641 0 = true := by decide +kernel
theorem at40641p1 : part 40641 1 = true := by decide +kernel
theorem at40641p2 : part 40641 2 = true := by decide +kernel
theorem at40641p3 : part 40641 3 = true := by decide +kernel
theorem tested40641 : Done 40641 40642 := one (join at40641p0 at40641p1 at40641p2 at40641p3)
theorem at40642 : job kept 40642 = true := by decide +kernel
theorem tested40642 : Done 40642 40643 := one at40642
theorem at40643 : job kept 40643 = true := by decide +kernel
theorem tested40643 : Done 40643 40644 := one at40643
theorem at40644p0 : part 40644 0 = true := by decide +kernel
theorem at40644p1 : part 40644 1 = true := by decide +kernel
theorem at40644p2 : part 40644 2 = true := by decide +kernel
theorem at40644p3 : part 40644 3 = true := by decide +kernel
theorem tested40644 : Done 40644 40645 := one (join at40644p0 at40644p1 at40644p2 at40644p3)
theorem at40645 : job kept 40645 = true := by decide +kernel
theorem tested40645 : Done 40645 40646 := one at40645
theorem at40646 : batch kept 40646 2 = true := by decide +kernel
theorem tested40646 : Done 40646 40648 := lane at40646
theorem at40648p0 : part 40648 0 = true := by decide +kernel
theorem at40648p1 : part 40648 1 = true := by decide +kernel
theorem at40648p2 : part 40648 2 = true := by decide +kernel
theorem at40648p3 : part 40648 3 = true := by decide +kernel
theorem tested40648 : Done 40648 40649 := one (join at40648p0 at40648p1 at40648p2 at40648p3)
theorem at40649 : job kept 40649 = true := by decide +kernel
theorem tested40649 : Done 40649 40650 := one at40649
theorem at40650 : job kept 40650 = true := by decide +kernel
theorem tested40650 : Done 40650 40651 := one at40650
theorem at40651 : job kept 40651 = true := by decide +kernel
theorem tested40651 : Done 40651 40652 := one at40651
theorem at40652 : batch kept 40652 2 = true := by decide +kernel
theorem tested40652 : Done 40652 40654 := lane at40652
theorem at40654p0 : part 40654 0 = true := by decide +kernel
theorem at40654p1 : part 40654 1 = true := by decide +kernel
theorem at40654p2 : part 40654 2 = true := by decide +kernel
theorem at40654p3 : part 40654 3 = true := by decide +kernel
theorem tested40654 : Done 40654 40655 := one (join at40654p0 at40654p1 at40654p2 at40654p3)
theorem at40655 : job kept 40655 = true := by decide +kernel
theorem tested40655 : Done 40655 40656 := one at40655
theorem at40656 : job kept 40656 = true := by decide +kernel
theorem tested40656 : Done 40656 40657 := one at40656
theorem at40657p0 : part 40657 0 = true := by decide +kernel
theorem at40657p1 : part 40657 1 = true := by decide +kernel
theorem at40657p2 : part 40657 2 = true := by decide +kernel
theorem at40657p3 : part 40657 3 = true := by decide +kernel
theorem tested40657 : Done 40657 40658 := one (join at40657p0 at40657p1 at40657p2 at40657p3)
theorem at40658 : batch kept 40658 2 = true := by decide +kernel
theorem tested40658 : Done 40658 40660 := lane at40658
theorem at40660p0 : part 40660 0 = true := by decide +kernel
theorem at40660p1 : part 40660 1 = true := by decide +kernel
theorem at40660p2 : part 40660 2 = true := by decide +kernel
theorem at40660p3 : part 40660 3 = true := by decide +kernel
theorem tested40660 : Done 40660 40661 := one (join at40660p0 at40660p1 at40660p2 at40660p3)
theorem at40661 : job kept 40661 = true := by decide +kernel
theorem tested40661 : Done 40661 40662 := one at40661
theorem at40662 : job kept 40662 = true := by decide +kernel
theorem tested40662 : Done 40662 40663 := one at40662
theorem at40663 : job kept 40663 = true := by decide +kernel
theorem tested40663 : Done 40663 40664 := one at40663
theorem at40664 : job kept 40664 = true := by decide +kernel
theorem tested40664 : Done 40664 40665 := one at40664
theorem at40665p0 : part 40665 0 = true := by decide +kernel
theorem at40665p1 : part 40665 1 = true := by decide +kernel
theorem at40665p2 : part 40665 2 = true := by decide +kernel
theorem at40665p3 : part 40665 3 = true := by decide +kernel
theorem tested40665 : Done 40665 40666 := one (join at40665p0 at40665p1 at40665p2 at40665p3)
theorem at40666p0 : part 40666 0 = true := by decide +kernel
theorem at40666p1 : part 40666 1 = true := by decide +kernel
theorem at40666p2 : part 40666 2 = true := by decide +kernel
theorem at40666p3 : part 40666 3 = true := by decide +kernel
theorem tested40666 : Done 40666 40667 := one (join at40666p0 at40666p1 at40666p2 at40666p3)
theorem at40667 : job kept 40667 = true := by decide +kernel
theorem tested40667 : Done 40667 40668 := one at40667
theorem at40668 : job kept 40668 = true := by decide +kernel
theorem tested40668 : Done 40668 40669 := one at40668
theorem at40669 : job kept 40669 = true := by decide +kernel
theorem tested40669 : Done 40669 40670 := one at40669
theorem at40670 : job kept 40670 = true := by decide +kernel
theorem tested40670 : Done 40670 40671 := one at40670
theorem at40671 : job kept 40671 = true := by decide +kernel
theorem tested40671 : Done 40671 40672 := one at40671
theorem at40672p0 : part 40672 0 = true := by decide +kernel
theorem at40672p1 : part 40672 1 = true := by decide +kernel
theorem at40672p2 : part 40672 2 = true := by decide +kernel
theorem at40672p3 : part 40672 3 = true := by decide +kernel
theorem tested40672 : Done 40672 40673 := one (join at40672p0 at40672p1 at40672p2 at40672p3)
theorem at40673 : job kept 40673 = true := by decide +kernel
theorem tested40673 : Done 40673 40674 := one at40673
theorem at40674 : job kept 40674 = true := by decide +kernel
theorem tested40674 : Done 40674 40675 := one at40674
theorem at40675 : job kept 40675 = true := by decide +kernel
theorem tested40675 : Done 40675 40676 := one at40675
theorem at40676 : job kept 40676 = true := by decide +kernel
theorem tested40676 : Done 40676 40677 := one at40676
theorem at40677 : job kept 40677 = true := by decide +kernel
theorem tested40677 : Done 40677 40678 := one at40677
theorem at40678 : job kept 40678 = true := by decide +kernel
theorem tested40678 : Done 40678 40679 := one at40678
theorem at40679 : job kept 40679 = true := by decide +kernel
theorem tested40679 : Done 40679 40680 := one at40679
theorem at40680 : job kept 40680 = true := by decide +kernel
theorem tested40680 : Done 40680 40681 := one at40680
theorem at40681p0 : part 40681 0 = true := by decide +kernel
theorem at40681p1 : part 40681 1 = true := by decide +kernel
theorem at40681p2 : part 40681 2 = true := by decide +kernel
theorem at40681p3 : part 40681 3 = true := by decide +kernel
theorem tested40681 : Done 40681 40682 := one (join at40681p0 at40681p1 at40681p2 at40681p3)
theorem at40682 : batch kept 40682 2 = true := by decide +kernel
theorem tested40682 : Done 40682 40684 := lane at40682
theorem at40684p0 : part 40684 0 = true := by decide +kernel
theorem at40684p1 : part 40684 1 = true := by decide +kernel
theorem at40684p2 : part 40684 2 = true := by decide +kernel
theorem at40684p3 : part 40684 3 = true := by decide +kernel
theorem tested40684 : Done 40684 40685 := one (join at40684p0 at40684p1 at40684p2 at40684p3)
theorem at40685 : job kept 40685 = true := by decide +kernel
theorem tested40685 : Done 40685 40686 := one at40685
theorem at40686p0 : part 40686 0 = true := by decide +kernel
theorem at40686p1 : part 40686 1 = true := by decide +kernel
theorem at40686p2 : part 40686 2 = true := by decide +kernel
theorem at40686p3 : part 40686 3 = true := by decide +kernel
theorem tested40686 : Done 40686 40687 := one (join at40686p0 at40686p1 at40686p2 at40686p3)
theorem at40687 : batch kept 40687 2 = true := by decide +kernel
theorem tested40687 : Done 40687 40689 := lane at40687
theorem at40689p0 : part 40689 0 = true := by decide +kernel
theorem at40689p1 : part 40689 1 = true := by decide +kernel
theorem at40689p2 : part 40689 2 = true := by decide +kernel
theorem at40689p3 : part 40689 3 = true := by decide +kernel
theorem tested40689 : Done 40689 40690 := one (join at40689p0 at40689p1 at40689p2 at40689p3)
theorem at40690p0 : part 40690 0 = true := by decide +kernel
theorem at40690p1 : part 40690 1 = true := by decide +kernel
theorem at40690p2 : part 40690 2 = true := by decide +kernel
theorem at40690p3 : part 40690 3 = true := by decide +kernel
theorem tested40690 : Done 40690 40691 := one (join at40690p0 at40690p1 at40690p2 at40690p3)
theorem at40691 : job kept 40691 = true := by decide +kernel
theorem tested40691 : Done 40691 40692 := one at40691
theorem at40692 : job kept 40692 = true := by decide +kernel
theorem tested40692 : Done 40692 40693 := one at40692
theorem at40693 : job kept 40693 = true := by decide +kernel
theorem tested40693 : Done 40693 40694 := one at40693
theorem at40694 : batch kept 40694 2 = true := by decide +kernel
theorem tested40694 : Done 40694 40696 := lane at40694
theorem at40696p0 : part 40696 0 = true := by decide +kernel
theorem at40696p1 : part 40696 1 = true := by decide +kernel
theorem at40696p2 : part 40696 2 = true := by decide +kernel
theorem at40696p3 : part 40696 3 = true := by decide +kernel
theorem tested40696 : Done 40696 40697 := one (join at40696p0 at40696p1 at40696p2 at40696p3)
theorem at40697 : job kept 40697 = true := by decide +kernel
theorem tested40697 : Done 40697 40698 := one at40697
theorem at40698 : job kept 40698 = true := by decide +kernel
theorem tested40698 : Done 40698 40699 := one at40698
theorem at40699 : job kept 40699 = true := by decide +kernel
theorem tested40699 : Done 40699 40700 := one at40699
theorem at40700 : job kept 40700 = true := by decide +kernel
theorem tested40700 : Done 40700 40701 := one at40700
theorem at40701 : job kept 40701 = true := by decide +kernel
theorem tested40701 : Done 40701 40702 := one at40701
theorem at40702 : job kept 40702 = true := by decide +kernel
theorem tested40702 : Done 40702 40703 := one at40702
theorem at40703 : job kept 40703 = true := by decide +kernel
theorem tested40703 : Done 40703 40704 := one at40703
theorem at40704p0 : part 40704 0 = true := by decide +kernel
theorem at40704p1 : part 40704 1 = true := by decide +kernel
theorem at40704p2 : part 40704 2 = true := by decide +kernel
theorem at40704p3 : part 40704 3 = true := by decide +kernel
theorem tested40704 : Done 40704 40705 := one (join at40704p0 at40704p1 at40704p2 at40704p3)
theorem at40705p0 : part 40705 0 = true := by decide +kernel
theorem at40705p1 : part 40705 1 = true := by decide +kernel
theorem at40705p2 : part 40705 2 = true := by decide +kernel
theorem at40705p3 : part 40705 3 = true := by decide +kernel
theorem tested40705 : Done 40705 40706 := one (join at40705p0 at40705p1 at40705p2 at40705p3)
theorem at40706 : job kept 40706 = true := by decide +kernel
theorem tested40706 : Done 40706 40707 := one at40706
theorem at40707 : job kept 40707 = true := by decide +kernel
theorem tested40707 : Done 40707 40708 := one at40707
theorem at40708 : job kept 40708 = true := by decide +kernel
theorem tested40708 : Done 40708 40709 := one at40708
theorem at40709 : batch kept 40709 2 = true := by decide +kernel
theorem tested40709 : Done 40709 40711 := lane at40709
theorem at40711 : job kept 40711 = true := by decide +kernel
theorem tested40711 : Done 40711 40712 := one at40711
theorem at40712 : job kept 40712 = true := by decide +kernel
theorem tested40712 : Done 40712 40713 := one at40712
theorem at40713p0 : part 40713 0 = true := by decide +kernel
theorem at40713p1 : part 40713 1 = true := by decide +kernel
theorem at40713p2 : part 40713 2 = true := by decide +kernel
theorem at40713p3 : part 40713 3 = true := by decide +kernel
theorem tested40713 : Done 40713 40714 := one (join at40713p0 at40713p1 at40713p2 at40713p3)
theorem at40714p0 : part 40714 0 = true := by decide +kernel
theorem at40714p1 : part 40714 1 = true := by decide +kernel
theorem at40714p2 : part 40714 2 = true := by decide +kernel
theorem at40714p3 : part 40714 3 = true := by decide +kernel
theorem tested40714 : Done 40714 40715 := one (join at40714p0 at40714p1 at40714p2 at40714p3)
theorem at40715 : job kept 40715 = true := by decide +kernel
theorem tested40715 : Done 40715 40716 := one at40715
theorem at40716 : job kept 40716 = true := by decide +kernel
theorem tested40716 : Done 40716 40717 := one at40716
theorem at40717 : batch kept 40717 2 = true := by decide +kernel
theorem tested40717 : Done 40717 40719 := lane at40717
theorem at40719 : job kept 40719 = true := by decide +kernel
theorem tested40719 : Done 40719 40720 := one at40719
theorem at40720p0 : part 40720 0 = true := by decide +kernel
theorem at40720p1 : part 40720 1 = true := by decide +kernel
theorem at40720p2 : part 40720 2 = true := by decide +kernel
theorem at40720p3 : part 40720 3 = true := by decide +kernel
theorem tested40720 : Done 40720 40721 := one (join at40720p0 at40720p1 at40720p2 at40720p3)
theorem at40721 : job kept 40721 = true := by decide +kernel
theorem tested40721 : Done 40721 40722 := one at40721
theorem at40722 : job kept 40722 = true := by decide +kernel
theorem tested40722 : Done 40722 40723 := one at40722
theorem at40723 : job kept 40723 = true := by decide +kernel
theorem tested40723 : Done 40723 40724 := one at40723
theorem at40724 : job kept 40724 = true := by decide +kernel
theorem tested40724 : Done 40724 40725 := one at40724
theorem at40725 : job kept 40725 = true := by decide +kernel
theorem tested40725 : Done 40725 40726 := one at40725
theorem at40726p0 : part 40726 0 = true := by decide +kernel
theorem at40726p1 : part 40726 1 = true := by decide +kernel
theorem at40726p2 : part 40726 2 = true := by decide +kernel
theorem at40726p3 : part 40726 3 = true := by decide +kernel
theorem tested40726 : Done 40726 40727 := one (join at40726p0 at40726p1 at40726p2 at40726p3)
theorem at40727 : job kept 40727 = true := by decide +kernel
theorem tested40727 : Done 40727 40728 := one at40727
theorem at40728 : job kept 40728 = true := by decide +kernel
theorem tested40728 : Done 40728 40729 := one at40728
theorem at40729p0 : part 40729 0 = true := by decide +kernel
theorem at40729p1 : part 40729 1 = true := by decide +kernel
theorem at40729p2 : part 40729 2 = true := by decide +kernel
theorem at40729p3 : part 40729 3 = true := by decide +kernel
theorem tested40729 : Done 40729 40730 := one (join at40729p0 at40729p1 at40729p2 at40729p3)
theorem at40730 : batch kept 40730 2 = true := by decide +kernel
theorem tested40730 : Done 40730 40732 := lane at40730
theorem at40732p0 : part 40732 0 = true := by decide +kernel
theorem at40732p1 : part 40732 1 = true := by decide +kernel
theorem at40732p2 : part 40732 2 = true := by decide +kernel
theorem at40732p3 : part 40732 3 = true := by decide +kernel
theorem tested40732 : Done 40732 40733 := one (join at40732p0 at40732p1 at40732p2 at40732p3)
theorem at40733 : job kept 40733 = true := by decide +kernel
theorem tested40733 : Done 40733 40734 := one at40733
theorem at40734 : job kept 40734 = true := by decide +kernel
theorem tested40734 : Done 40734 40735 := one at40734
theorem at40735 : job kept 40735 = true := by decide +kernel
theorem tested40735 : Done 40735 40736 := one at40735
theorem at40736 : job kept 40736 = true := by decide +kernel
theorem tested40736 : Done 40736 40737 := one at40736
theorem at40737 : job kept 40737 = true := by decide +kernel
theorem tested40737 : Done 40737 40738 := one at40737
theorem at40738 : job kept 40738 = true := by decide +kernel
theorem tested40738 : Done 40738 40739 := one at40738
theorem at40739 : job kept 40739 = true := by decide +kernel
theorem tested40739 : Done 40739 40740 := one at40739
theorem at40740 : job kept 40740 = true := by decide +kernel
theorem tested40740 : Done 40740 40741 := one at40740
theorem at40741 : job kept 40741 = true := by decide +kernel
theorem tested40741 : Done 40741 40742 := one at40741
theorem at40742 : batch kept 40742 2 = true := by decide +kernel
theorem tested40742 : Done 40742 40744 := lane at40742
theorem at40744p0 : part 40744 0 = true := by decide +kernel
theorem at40744p1 : part 40744 1 = true := by decide +kernel
theorem at40744p2 : part 40744 2 = true := by decide +kernel
theorem at40744p3 : part 40744 3 = true := by decide +kernel
theorem tested40744 : Done 40744 40745 := one (join at40744p0 at40744p1 at40744p2 at40744p3)
theorem at40745 : job kept 40745 = true := by decide +kernel
theorem tested40745 : Done 40745 40746 := one at40745
theorem at40746 : job kept 40746 = true := by decide +kernel
theorem tested40746 : Done 40746 40747 := one at40746
theorem at40747 : batch kept 40747 2 = true := by decide +kernel
theorem tested40747 : Done 40747 40749 := lane at40747
theorem at40749 : job kept 40749 = true := by decide +kernel
theorem tested40749 : Done 40749 40750 := one at40749
theorem at40750 : job kept 40750 = true := by decide +kernel
theorem tested40750 : Done 40750 40751 := one at40750
theorem at40751 : batch kept 40751 2 = true := by decide +kernel
theorem tested40751 : Done 40751 40753 := lane at40751
theorem at40753p0 : part 40753 0 = true := by decide +kernel
theorem at40753p1 : part 40753 1 = true := by decide +kernel
theorem at40753p2 : part 40753 2 = true := by decide +kernel
theorem at40753p3 : part 40753 3 = true := by decide +kernel
theorem tested40753 : Done 40753 40754 := one (join at40753p0 at40753p1 at40753p2 at40753p3)
theorem at40754 : job kept 40754 = true := by decide +kernel
theorem tested40754 : Done 40754 40755 := one at40754
theorem at40755 : job kept 40755 = true := by decide +kernel
theorem tested40755 : Done 40755 40756 := one at40755
theorem at40756p0 : part 40756 0 = true := by decide +kernel
theorem at40756p1 : part 40756 1 = true := by decide +kernel
theorem at40756p2 : part 40756 2 = true := by decide +kernel
theorem at40756p3 : part 40756 3 = true := by decide +kernel
theorem tested40756 : Done 40756 40757 := one (join at40756p0 at40756p1 at40756p2 at40756p3)
theorem at40757 : batch kept 40757 2 = true := by decide +kernel
theorem tested40757 : Done 40757 40759 := lane at40757
theorem at40759 : job kept 40759 = true := by decide +kernel
theorem tested40759 : Done 40759 40760 := one at40759
theorem at40760 : job kept 40760 = true := by decide +kernel
theorem tested40760 : Done 40760 40761 := one at40760
theorem at40761p0 : part 40761 0 = true := by decide +kernel
theorem at40761p1 : part 40761 1 = true := by decide +kernel
theorem at40761p2 : part 40761 2 = true := by decide +kernel
theorem at40761p3 : part 40761 3 = true := by decide +kernel
theorem tested40761 : Done 40761 40762 := one (join at40761p0 at40761p1 at40761p2 at40761p3)
theorem at40762 : job kept 40762 = true := by decide +kernel
theorem tested40762 : Done 40762 40763 := one at40762
theorem at40763 : job kept 40763 = true := by decide +kernel
theorem tested40763 : Done 40763 40764 := one at40763
theorem at40764 : job kept 40764 = true := by decide +kernel
theorem tested40764 : Done 40764 40765 := one at40764
theorem at40765 : job kept 40765 = true := by decide +kernel
theorem tested40765 : Done 40765 40766 := one at40765
theorem at40766 : batch kept 40766 2 = true := by decide +kernel
theorem tested40766 : Done 40766 40768 := lane at40766
theorem at40768 : job kept 40768 = true := by decide +kernel
theorem tested40768 : Done 40768 40769 := one at40768
theorem at40769 : job kept 40769 = true := by decide +kernel
theorem tested40769 : Done 40769 40770 := one at40769
theorem at40770 : job kept 40770 = true := by decide +kernel
theorem tested40770 : Done 40770 40771 := one at40770
theorem at40771 : job kept 40771 = true := by decide +kernel
theorem tested40771 : Done 40771 40772 := one at40771
theorem at40772 : batch kept 40772 2 = true := by decide +kernel
theorem tested40772 : Done 40772 40774 := lane at40772
theorem at40774p0 : part 40774 0 = true := by decide +kernel
theorem at40774p1 : part 40774 1 = true := by decide +kernel
theorem at40774p2 : part 40774 2 = true := by decide +kernel
theorem at40774p3 : part 40774 3 = true := by decide +kernel
theorem tested40774 : Done 40774 40775 := one (join at40774p0 at40774p1 at40774p2 at40774p3)
theorem at40775 : job kept 40775 = true := by decide +kernel
theorem tested40775 : Done 40775 40776 := one at40775
theorem at40776p0 : part 40776 0 = true := by decide +kernel
theorem at40776p1 : part 40776 1 = true := by decide +kernel
theorem at40776p2 : part 40776 2 = true := by decide +kernel
theorem at40776p3 : part 40776 3 = true := by decide +kernel
theorem tested40776 : Done 40776 40777 := one (join at40776p0 at40776p1 at40776p2 at40776p3)
theorem at40777p0 : part 40777 0 = true := by decide +kernel
theorem at40777p1 : part 40777 1 = true := by decide +kernel
theorem at40777p2 : part 40777 2 = true := by decide +kernel
theorem at40777p3 : part 40777 3 = true := by decide +kernel
theorem tested40777 : Done 40777 40778 := one (join at40777p0 at40777p1 at40777p2 at40777p3)
theorem at40778 : batch kept 40778 2 = true := by decide +kernel
theorem tested40778 : Done 40778 40780 := lane at40778
theorem at40780p0 : part 40780 0 = true := by decide +kernel
theorem at40780p1 : part 40780 1 = true := by decide +kernel
theorem at40780p2 : part 40780 2 = true := by decide +kernel
theorem at40780p3 : part 40780 3 = true := by decide +kernel
theorem tested40780 : Done 40780 40781 := one (join at40780p0 at40780p1 at40780p2 at40780p3)
theorem at40781 : batch kept 40781 2 = true := by decide +kernel
theorem tested40781 : Done 40781 40783 := lane at40781
theorem at40783 : job kept 40783 = true := by decide +kernel
theorem tested40783 : Done 40783 40784 := one at40783
theorem at40784 : job kept 40784 = true := by decide +kernel
theorem tested40784 : Done 40784 40785 := one at40784
theorem at40785p0 : part 40785 0 = true := by decide +kernel
theorem at40785p1 : part 40785 1 = true := by decide +kernel
theorem at40785p2 : part 40785 2 = true := by decide +kernel
theorem at40785p3 : part 40785 3 = true := by decide +kernel
theorem tested40785 : Done 40785 40786 := one (join at40785p0 at40785p1 at40785p2 at40785p3)
theorem at40786p0 : part 40786 0 = true := by decide +kernel
theorem at40786p1 : part 40786 1 = true := by decide +kernel
theorem at40786p2 : part 40786 2 = true := by decide +kernel
theorem at40786p3 : part 40786 3 = true := by decide +kernel
theorem tested40786 : Done 40786 40787 := one (join at40786p0 at40786p1 at40786p2 at40786p3)
theorem at40787 : job kept 40787 = true := by decide +kernel
theorem tested40787 : Done 40787 40788 := one at40787
theorem at40788 : job kept 40788 = true := by decide +kernel
theorem tested40788 : Done 40788 40789 := one at40788
theorem at40789 : job kept 40789 = true := by decide +kernel
theorem tested40789 : Done 40789 40790 := one at40789
theorem at40790 : job kept 40790 = true := by decide +kernel
theorem tested40790 : Done 40790 40791 := one at40790
theorem at40791 : job kept 40791 = true := by decide +kernel
theorem tested40791 : Done 40791 40792 := one at40791
theorem at40792 : job kept 40792 = true := by decide +kernel
theorem tested40792 : Done 40792 40793 := one at40792
theorem at40793 : job kept 40793 = true := by decide +kernel
theorem tested40793 : Done 40793 40794 := one at40793
theorem at40794 : job kept 40794 = true := by decide +kernel
theorem tested40794 : Done 40794 40795 := one at40794
theorem at40795 : job kept 40795 = true := by decide +kernel
theorem tested40795 : Done 40795 40796 := one at40795
theorem at40796 : batch kept 40796 2 = true := by decide +kernel
theorem tested40796 : Done 40796 40798 := lane at40796
theorem at40798 : job kept 40798 = true := by decide +kernel
theorem tested40798 : Done 40798 40799 := one at40798
theorem at40799 : job kept 40799 = true := by decide +kernel
theorem tested40799 : Done 40799 40800 := one at40799
theorem at40800 : job kept 40800 = true := by decide +kernel
theorem tested40800 : Done 40800 40801 := one at40800
theorem at40801p0 : part 40801 0 = true := by decide +kernel
theorem at40801p1 : part 40801 1 = true := by decide +kernel
theorem at40801p2 : part 40801 2 = true := by decide +kernel
theorem at40801p3 : part 40801 3 = true := by decide +kernel
theorem tested40801 : Done 40801 40802 := one (join at40801p0 at40801p1 at40801p2 at40801p3)
theorem at40802 : batch kept 40802 2 = true := by decide +kernel
theorem tested40802 : Done 40802 40804 := lane at40802
theorem at40804p0 : part 40804 0 = true := by decide +kernel
theorem at40804p1 : part 40804 1 = true := by decide +kernel
theorem at40804p2 : part 40804 2 = true := by decide +kernel
theorem at40804p3 : part 40804 3 = true := by decide +kernel
theorem tested40804 : Done 40804 40805 := one (join at40804p0 at40804p1 at40804p2 at40804p3)

theorem page40607 : Done 40607 40805 :=
  (pair (pair (pair (pair (pair (pair (pair tested40607 tested40608) (pair tested40609 (pair tested40610 tested40612))) (pair (pair tested40613 tested40614) (pair tested40615 (pair tested40616 tested40617)))) (pair (pair (pair tested40618 tested40619) (pair tested40620 (pair tested40621 tested40622))) (pair (pair tested40624 (pair tested40625 tested40626)) (pair tested40627 (pair tested40628 tested40629))))) (pair (pair (pair (pair tested40630 tested40631) (pair tested40632 (pair tested40633 tested40634))) (pair (pair tested40636 (pair tested40637 tested40639)) (pair tested40640 (pair tested40641 tested40642)))) (pair (pair (pair tested40643 tested40644) (pair tested40645 (pair tested40646 tested40648))) (pair (pair tested40649 (pair tested40650 tested40651)) (pair tested40652 (pair tested40654 tested40655)))))) (pair (pair (pair (pair (pair tested40656 tested40657) (pair tested40658 (pair tested40660 tested40661))) (pair (pair tested40662 (pair tested40663 tested40664)) (pair tested40665 (pair tested40666 tested40667)))) (pair (pair (pair tested40668 tested40669) (pair tested40670 (pair tested40671 tested40672))) (pair (pair tested40673 (pair tested40674 tested40675)) (pair tested40676 (pair tested40677 tested40678))))) (pair (pair (pair (pair tested40679 tested40680) (pair tested40681 (pair tested40682 tested40684))) (pair (pair tested40685 (pair tested40686 tested40687)) (pair tested40689 (pair tested40690 tested40691)))) (pair (pair (pair tested40692 tested40693) (pair tested40694 (pair tested40696 tested40697))) (pair (pair tested40698 (pair tested40699 tested40700)) (pair tested40701 (pair tested40702 tested40703))))))) (pair (pair (pair (pair (pair (pair tested40704 tested40705) (pair tested40706 (pair tested40707 tested40708))) (pair (pair tested40709 (pair tested40711 tested40712)) (pair tested40713 (pair tested40714 tested40715)))) (pair (pair (pair tested40716 tested40717) (pair tested40719 (pair tested40720 tested40721))) (pair (pair tested40722 (pair tested40723 tested40724)) (pair tested40725 (pair tested40726 tested40727))))) (pair (pair (pair (pair tested40728 tested40729) (pair tested40730 (pair tested40732 tested40733))) (pair (pair tested40734 (pair tested40735 tested40736)) (pair tested40737 (pair tested40738 tested40739)))) (pair (pair (pair tested40740 tested40741) (pair tested40742 (pair tested40744 tested40745))) (pair (pair tested40746 (pair tested40747 tested40749)) (pair tested40750 (pair tested40751 tested40753)))))) (pair (pair (pair (pair (pair tested40754 tested40755) (pair tested40756 (pair tested40757 tested40759))) (pair (pair tested40760 (pair tested40761 tested40762)) (pair tested40763 (pair tested40764 tested40765)))) (pair (pair (pair tested40766 tested40768) (pair tested40769 (pair tested40770 tested40771))) (pair (pair tested40772 (pair tested40774 tested40775)) (pair tested40776 (pair tested40777 tested40778))))) (pair (pair (pair (pair tested40780 tested40781) (pair tested40783 (pair tested40784 tested40785))) (pair (pair tested40786 (pair tested40787 tested40788)) (pair tested40789 (pair tested40790 tested40791)))) (pair (pair (pair tested40792 tested40793) (pair tested40794 (pair tested40795 tested40796))) (pair (pair tested40798 (pair tested40799 tested40800)) (pair tested40801 (pair tested40802 tested40804))))))))

end A366724.Junco
#print axioms A366724.Junco.page40607
