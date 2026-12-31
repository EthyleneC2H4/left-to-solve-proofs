import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at14618 : batch kept 14618 2 = true := by decide +kernel
theorem tested14618 : Done 14618 14620 := lane at14618
theorem at14620p0 : part 14620 0 = true := by decide +kernel
theorem at14620p1 : part 14620 1 = true := by decide +kernel
theorem at14620p2 : part 14620 2 = true := by decide +kernel
theorem at14620p3 : part 14620 3 = true := by decide +kernel
theorem tested14620 : Done 14620 14621 := one (join at14620p0 at14620p1 at14620p2 at14620p3)
theorem at14621 : job kept 14621 = true := by decide +kernel
theorem tested14621 : Done 14621 14622 := one at14621
theorem at14622 : job kept 14622 = true := by decide +kernel
theorem tested14622 : Done 14622 14623 := one at14622
theorem at14623 : job kept 14623 = true := by decide +kernel
theorem tested14623 : Done 14623 14624 := one at14623
theorem at14624 : job kept 14624 = true := by decide +kernel
theorem tested14624 : Done 14624 14625 := one at14624
theorem at14625p0 : part 14625 0 = true := by decide +kernel
theorem at14625p1 : part 14625 1 = true := by decide +kernel
theorem at14625p2 : part 14625 2 = true := by decide +kernel
theorem at14625p3 : part 14625 3 = true := by decide +kernel
theorem tested14625 : Done 14625 14626 := one (join at14625p0 at14625p1 at14625p2 at14625p3)
theorem at14626p0 : part 14626 0 = true := by decide +kernel
theorem at14626p1 : part 14626 1 = true := by decide +kernel
theorem at14626p2 : part 14626 2 = true := by decide +kernel
theorem at14626p3 : part 14626 3 = true := by decide +kernel
theorem tested14626 : Done 14626 14627 := one (join at14626p0 at14626p1 at14626p2 at14626p3)
theorem at14627 : job kept 14627 = true := by decide +kernel
theorem tested14627 : Done 14627 14628 := one at14627
theorem at14628 : job kept 14628 = true := by decide +kernel
theorem tested14628 : Done 14628 14629 := one at14628
theorem at14629 : job kept 14629 = true := by decide +kernel
theorem tested14629 : Done 14629 14630 := one at14629
theorem at14630 : job kept 14630 = true := by decide +kernel
theorem tested14630 : Done 14630 14631 := one at14630
theorem at14631 : job kept 14631 = true := by decide +kernel
theorem tested14631 : Done 14631 14632 := one at14631
theorem at14632p0 : part 14632 0 = true := by decide +kernel
theorem at14632p1 : part 14632 1 = true := by decide +kernel
theorem at14632p2 : part 14632 2 = true := by decide +kernel
theorem at14632p3 : part 14632 3 = true := by decide +kernel
theorem tested14632 : Done 14632 14633 := one (join at14632p0 at14632p1 at14632p2 at14632p3)
theorem at14633 : job kept 14633 = true := by decide +kernel
theorem tested14633 : Done 14633 14634 := one at14633
theorem at14634 : job kept 14634 = true := by decide +kernel
theorem tested14634 : Done 14634 14635 := one at14634
theorem at14635 : job kept 14635 = true := by decide +kernel
theorem tested14635 : Done 14635 14636 := one at14635
theorem at14636 : job kept 14636 = true := by decide +kernel
theorem tested14636 : Done 14636 14637 := one at14636
theorem at14637 : job kept 14637 = true := by decide +kernel
theorem tested14637 : Done 14637 14638 := one at14637
theorem at14638 : job kept 14638 = true := by decide +kernel
theorem tested14638 : Done 14638 14639 := one at14638
theorem at14639 : job kept 14639 = true := by decide +kernel
theorem tested14639 : Done 14639 14640 := one at14639
theorem at14640 : job kept 14640 = true := by decide +kernel
theorem tested14640 : Done 14640 14641 := one at14640
theorem at14641p0 : part 14641 0 = true := by decide +kernel
theorem at14641p1 : part 14641 1 = true := by decide +kernel
theorem at14641p2 : part 14641 2 = true := by decide +kernel
theorem at14641p3 : part 14641 3 = true := by decide +kernel
theorem tested14641 : Done 14641 14642 := one (join at14641p0 at14641p1 at14641p2 at14641p3)
theorem at14642 : batch kept 14642 2 = true := by decide +kernel
theorem tested14642 : Done 14642 14644 := lane at14642
theorem at14644p0 : part 14644 0 = true := by decide +kernel
theorem at14644p1 : part 14644 1 = true := by decide +kernel
theorem at14644p2 : part 14644 2 = true := by decide +kernel
theorem at14644p3 : part 14644 3 = true := by decide +kernel
theorem tested14644 : Done 14644 14645 := one (join at14644p0 at14644p1 at14644p2 at14644p3)
theorem at14645 : job kept 14645 = true := by decide +kernel
theorem tested14645 : Done 14645 14646 := one at14645
theorem at14646 : job kept 14646 = true := by decide +kernel
theorem tested14646 : Done 14646 14647 := one at14646
theorem at14647 : batch kept 14647 2 = true := by decide +kernel
theorem tested14647 : Done 14647 14649 := lane at14647
theorem at14649p0 : part 14649 0 = true := by decide +kernel
theorem at14649p1 : part 14649 1 = true := by decide +kernel
theorem at14649p2 : part 14649 2 = true := by decide +kernel
theorem at14649p3 : part 14649 3 = true := by decide +kernel
theorem tested14649 : Done 14649 14650 := one (join at14649p0 at14649p1 at14649p2 at14649p3)
theorem at14650p0 : part 14650 0 = true := by decide +kernel
theorem at14650p1 : part 14650 1 = true := by decide +kernel
theorem at14650p2 : part 14650 2 = true := by decide +kernel
theorem at14650p3 : part 14650 3 = true := by decide +kernel
theorem tested14650 : Done 14650 14651 := one (join at14650p0 at14650p1 at14650p2 at14650p3)
theorem at14651 : job kept 14651 = true := by decide +kernel
theorem tested14651 : Done 14651 14652 := one at14651
theorem at14652 : job kept 14652 = true := by decide +kernel
theorem tested14652 : Done 14652 14653 := one at14652
theorem at14653 : job kept 14653 = true := by decide +kernel
theorem tested14653 : Done 14653 14654 := one at14653
theorem at14654 : batch kept 14654 2 = true := by decide +kernel
theorem tested14654 : Done 14654 14656 := lane at14654
theorem at14656p0 : part 14656 0 = true := by decide +kernel
theorem at14656p1 : part 14656 1 = true := by decide +kernel
theorem at14656p2 : part 14656 2 = true := by decide +kernel
theorem at14656p3 : part 14656 3 = true := by decide +kernel
theorem tested14656 : Done 14656 14657 := one (join at14656p0 at14656p1 at14656p2 at14656p3)
theorem at14657 : job kept 14657 = true := by decide +kernel
theorem tested14657 : Done 14657 14658 := one at14657
theorem at14658 : job kept 14658 = true := by decide +kernel
theorem tested14658 : Done 14658 14659 := one at14658
theorem at14659 : job kept 14659 = true := by decide +kernel
theorem tested14659 : Done 14659 14660 := one at14659
theorem at14660 : job kept 14660 = true := by decide +kernel
theorem tested14660 : Done 14660 14661 := one at14660
theorem at14661 : job kept 14661 = true := by decide +kernel
theorem tested14661 : Done 14661 14662 := one at14661
theorem at14662 : job kept 14662 = true := by decide +kernel
theorem tested14662 : Done 14662 14663 := one at14662
theorem at14663 : job kept 14663 = true := by decide +kernel
theorem tested14663 : Done 14663 14664 := one at14663
theorem at14664p0 : part 14664 0 = true := by decide +kernel
theorem at14664p1 : part 14664 1 = true := by decide +kernel
theorem at14664p2 : part 14664 2 = true := by decide +kernel
theorem at14664p3 : part 14664 3 = true := by decide +kernel
theorem tested14664 : Done 14664 14665 := one (join at14664p0 at14664p1 at14664p2 at14664p3)
theorem at14665p0 : part 14665 0 = true := by decide +kernel
theorem at14665p1 : part 14665 1 = true := by decide +kernel
theorem at14665p2 : part 14665 2 = true := by decide +kernel
theorem at14665p3 : part 14665 3 = true := by decide +kernel
theorem tested14665 : Done 14665 14666 := one (join at14665p0 at14665p1 at14665p2 at14665p3)
theorem at14666 : job kept 14666 = true := by decide +kernel
theorem tested14666 : Done 14666 14667 := one at14666
theorem at14667 : job kept 14667 = true := by decide +kernel
theorem tested14667 : Done 14667 14668 := one at14667
theorem at14668 : job kept 14668 = true := by decide +kernel
theorem tested14668 : Done 14668 14669 := one at14668
theorem at14669 : job kept 14669 = true := by decide +kernel
theorem tested14669 : Done 14669 14670 := one at14669
theorem at14670 : job kept 14670 = true := by decide +kernel
theorem tested14670 : Done 14670 14671 := one at14670
theorem at14671 : job kept 14671 = true := by decide +kernel
theorem tested14671 : Done 14671 14672 := one at14671
theorem at14672 : job kept 14672 = true := by decide +kernel
theorem tested14672 : Done 14672 14673 := one at14672
theorem at14673p0 : part 14673 0 = true := by decide +kernel
theorem at14673p1 : part 14673 1 = true := by decide +kernel
theorem at14673p2 : part 14673 2 = true := by decide +kernel
theorem at14673p3 : part 14673 3 = true := by decide +kernel
theorem tested14673 : Done 14673 14674 := one (join at14673p0 at14673p1 at14673p2 at14673p3)
theorem at14674p0 : part 14674 0 = true := by decide +kernel
theorem at14674p1 : part 14674 1 = true := by decide +kernel
theorem at14674p2 : part 14674 2 = true := by decide +kernel
theorem at14674p3 : part 14674 3 = true := by decide +kernel
theorem tested14674 : Done 14674 14675 := one (join at14674p0 at14674p1 at14674p2 at14674p3)
theorem at14675 : job kept 14675 = true := by decide +kernel
theorem tested14675 : Done 14675 14676 := one at14675
theorem at14676p0 : part 14676 0 = true := by decide +kernel
theorem at14676p1 : part 14676 1 = true := by decide +kernel
theorem at14676p2 : part 14676 2 = true := by decide +kernel
theorem at14676p3 : part 14676 3 = true := by decide +kernel
theorem tested14676 : Done 14676 14677 := one (join at14676p0 at14676p1 at14676p2 at14676p3)
theorem at14677 : batch kept 14677 2 = true := by decide +kernel
theorem tested14677 : Done 14677 14679 := lane at14677
theorem at14679 : job kept 14679 = true := by decide +kernel
theorem tested14679 : Done 14679 14680 := one at14679
theorem at14680p0 : part 14680 0 = true := by decide +kernel
theorem at14680p1 : part 14680 1 = true := by decide +kernel
theorem at14680p2 : part 14680 2 = true := by decide +kernel
theorem at14680p3 : part 14680 3 = true := by decide +kernel
theorem tested14680 : Done 14680 14681 := one (join at14680p0 at14680p1 at14680p2 at14680p3)
theorem at14681 : job kept 14681 = true := by decide +kernel
theorem tested14681 : Done 14681 14682 := one at14681
theorem at14682 : job kept 14682 = true := by decide +kernel
theorem tested14682 : Done 14682 14683 := one at14682
theorem at14683 : job kept 14683 = true := by decide +kernel
theorem tested14683 : Done 14683 14684 := one at14683
theorem at14684 : job kept 14684 = true := by decide +kernel
theorem tested14684 : Done 14684 14685 := one at14684
theorem at14685 : job kept 14685 = true := by decide +kernel
theorem tested14685 : Done 14685 14686 := one at14685
theorem at14686p0 : part 14686 0 = true := by decide +kernel
theorem at14686p1 : part 14686 1 = true := by decide +kernel
theorem at14686p2 : part 14686 2 = true := by decide +kernel
theorem at14686p3 : part 14686 3 = true := by decide +kernel
theorem tested14686 : Done 14686 14687 := one (join at14686p0 at14686p1 at14686p2 at14686p3)
theorem at14687 : job kept 14687 = true := by decide +kernel
theorem tested14687 : Done 14687 14688 := one at14687
theorem at14688 : job kept 14688 = true := by decide +kernel
theorem tested14688 : Done 14688 14689 := one at14688
theorem at14689p0 : part 14689 0 = true := by decide +kernel
theorem at14689p1 : part 14689 1 = true := by decide +kernel
theorem at14689p2 : part 14689 2 = true := by decide +kernel
theorem at14689p3 : part 14689 3 = true := by decide +kernel
theorem tested14689 : Done 14689 14690 := one (join at14689p0 at14689p1 at14689p2 at14689p3)
theorem at14690 : batch kept 14690 2 = true := by decide +kernel
theorem tested14690 : Done 14690 14692 := lane at14690
theorem at14692p0 : part 14692 0 = true := by decide +kernel
theorem at14692p1 : part 14692 1 = true := by decide +kernel
theorem at14692p2 : part 14692 2 = true := by decide +kernel
theorem at14692p3 : part 14692 3 = true := by decide +kernel
theorem tested14692 : Done 14692 14693 := one (join at14692p0 at14692p1 at14692p2 at14692p3)
theorem at14693 : job kept 14693 = true := by decide +kernel
theorem tested14693 : Done 14693 14694 := one at14693
theorem at14694p0 : part 14694 0 = true := by decide +kernel
theorem at14694p1 : part 14694 1 = true := by decide +kernel
theorem at14694p2 : part 14694 2 = true := by decide +kernel
theorem at14694p3 : part 14694 3 = true := by decide +kernel
theorem tested14694 : Done 14694 14695 := one (join at14694p0 at14694p1 at14694p2 at14694p3)
theorem at14695 : job kept 14695 = true := by decide +kernel
theorem tested14695 : Done 14695 14696 := one at14695
theorem at14696 : job kept 14696 = true := by decide +kernel
theorem tested14696 : Done 14696 14697 := one at14696
theorem at14697 : job kept 14697 = true := by decide +kernel
theorem tested14697 : Done 14697 14698 := one at14697
theorem at14698 : job kept 14698 = true := by decide +kernel
theorem tested14698 : Done 14698 14699 := one at14698
theorem at14699 : job kept 14699 = true := by decide +kernel
theorem tested14699 : Done 14699 14700 := one at14699
theorem at14700 : job kept 14700 = true := by decide +kernel
theorem tested14700 : Done 14700 14701 := one at14700
theorem at14701 : job kept 14701 = true := by decide +kernel
theorem tested14701 : Done 14701 14702 := one at14701
theorem at14702 : batch kept 14702 2 = true := by decide +kernel
theorem tested14702 : Done 14702 14704 := lane at14702
theorem at14704p0 : part 14704 0 = true := by decide +kernel
theorem at14704p1 : part 14704 1 = true := by decide +kernel
theorem at14704p2 : part 14704 2 = true := by decide +kernel
theorem at14704p3 : part 14704 3 = true := by decide +kernel
theorem tested14704 : Done 14704 14705 := one (join at14704p0 at14704p1 at14704p2 at14704p3)
theorem at14705 : job kept 14705 = true := by decide +kernel
theorem tested14705 : Done 14705 14706 := one at14705
theorem at14706 : job kept 14706 = true := by decide +kernel
theorem tested14706 : Done 14706 14707 := one at14706
theorem at14707 : job kept 14707 = true := by decide +kernel
theorem tested14707 : Done 14707 14708 := one at14707
theorem at14708 : job kept 14708 = true := by decide +kernel
theorem tested14708 : Done 14708 14709 := one at14708
theorem at14709 : job kept 14709 = true := by decide +kernel
theorem tested14709 : Done 14709 14710 := one at14709
theorem at14710 : job kept 14710 = true := by decide +kernel
theorem tested14710 : Done 14710 14711 := one at14710
theorem at14711 : job kept 14711 = true := by decide +kernel
theorem tested14711 : Done 14711 14712 := one at14711
theorem at14712 : job kept 14712 = true := by decide +kernel
theorem tested14712 : Done 14712 14713 := one at14712
theorem at14713p0 : part 14713 0 = true := by decide +kernel
theorem at14713p1 : part 14713 1 = true := by decide +kernel
theorem at14713p2 : part 14713 2 = true := by decide +kernel
theorem at14713p3 : part 14713 3 = true := by decide +kernel
theorem tested14713 : Done 14713 14714 := one (join at14713p0 at14713p1 at14713p2 at14713p3)
theorem at14714 : job kept 14714 = true := by decide +kernel
theorem tested14714 : Done 14714 14715 := one at14714
theorem at14715 : job kept 14715 = true := by decide +kernel
theorem tested14715 : Done 14715 14716 := one at14715
theorem at14716p0 : part 14716 0 = true := by decide +kernel
theorem at14716p1 : part 14716 1 = true := by decide +kernel
theorem at14716p2 : part 14716 2 = true := by decide +kernel
theorem at14716p3 : part 14716 3 = true := by decide +kernel
theorem tested14716 : Done 14716 14717 := one (join at14716p0 at14716p1 at14716p2 at14716p3)
theorem at14717 : batch kept 14717 2 = true := by decide +kernel
theorem tested14717 : Done 14717 14719 := lane at14717
theorem at14719 : job kept 14719 = true := by decide +kernel
theorem tested14719 : Done 14719 14720 := one at14719
theorem at14720 : job kept 14720 = true := by decide +kernel
theorem tested14720 : Done 14720 14721 := one at14720
theorem at14721p0 : part 14721 0 = true := by decide +kernel
theorem at14721p1 : part 14721 1 = true := by decide +kernel
theorem at14721p2 : part 14721 2 = true := by decide +kernel
theorem at14721p3 : part 14721 3 = true := by decide +kernel
theorem tested14721 : Done 14721 14722 := one (join at14721p0 at14721p1 at14721p2 at14721p3)
theorem at14722 : job kept 14722 = true := by decide +kernel
theorem tested14722 : Done 14722 14723 := one at14722
theorem at14723 : job kept 14723 = true := by decide +kernel
theorem tested14723 : Done 14723 14724 := one at14723
theorem at14724p0 : part 14724 0 = true := by decide +kernel
theorem at14724p1 : part 14724 1 = true := by decide +kernel
theorem at14724p2 : part 14724 2 = true := by decide +kernel
theorem at14724p3 : part 14724 3 = true := by decide +kernel
theorem tested14724 : Done 14724 14725 := one (join at14724p0 at14724p1 at14724p2 at14724p3)
theorem at14725 : job kept 14725 = true := by decide +kernel
theorem tested14725 : Done 14725 14726 := one at14725
theorem at14726 : batch kept 14726 2 = true := by decide +kernel
theorem tested14726 : Done 14726 14728 := lane at14726
theorem at14728 : job kept 14728 = true := by decide +kernel
theorem tested14728 : Done 14728 14729 := one at14728
theorem at14729 : job kept 14729 = true := by decide +kernel
theorem tested14729 : Done 14729 14730 := one at14729
theorem at14730 : job kept 14730 = true := by decide +kernel
theorem tested14730 : Done 14730 14731 := one at14730
theorem at14731 : job kept 14731 = true := by decide +kernel
theorem tested14731 : Done 14731 14732 := one at14731
theorem at14732 : batch kept 14732 2 = true := by decide +kernel
theorem tested14732 : Done 14732 14734 := lane at14732
theorem at14734p0 : part 14734 0 = true := by decide +kernel
theorem at14734p1 : part 14734 1 = true := by decide +kernel
theorem at14734p2 : part 14734 2 = true := by decide +kernel
theorem at14734p3 : part 14734 3 = true := by decide +kernel
theorem tested14734 : Done 14734 14735 := one (join at14734p0 at14734p1 at14734p2 at14734p3)
theorem at14735 : job kept 14735 = true := by decide +kernel
theorem tested14735 : Done 14735 14736 := one at14735
theorem at14736p0 : part 14736 0 = true := by decide +kernel
theorem at14736p1 : part 14736 1 = true := by decide +kernel
theorem at14736p2 : part 14736 2 = true := by decide +kernel
theorem at14736p3 : part 14736 3 = true := by decide +kernel
theorem tested14736 : Done 14736 14737 := one (join at14736p0 at14736p1 at14736p2 at14736p3)
theorem at14737p0 : part 14737 0 = true := by decide +kernel
theorem at14737p1 : part 14737 1 = true := by decide +kernel
theorem at14737p2 : part 14737 2 = true := by decide +kernel
theorem at14737p3 : part 14737 3 = true := by decide +kernel
theorem tested14737 : Done 14737 14738 := one (join at14737p0 at14737p1 at14737p2 at14737p3)
theorem at14738 : job kept 14738 = true := by decide +kernel
theorem tested14738 : Done 14738 14739 := one at14738
theorem at14739 : job kept 14739 = true := by decide +kernel
theorem tested14739 : Done 14739 14740 := one at14739
theorem at14740p0 : part 14740 0 = true := by decide +kernel
theorem at14740p1 : part 14740 1 = true := by decide +kernel
theorem at14740p2 : part 14740 2 = true := by decide +kernel
theorem at14740p3 : part 14740 3 = true := by decide +kernel
theorem tested14740 : Done 14740 14741 := one (join at14740p0 at14740p1 at14740p2 at14740p3)
theorem at14741 : batch kept 14741 2 = true := by decide +kernel
theorem tested14741 : Done 14741 14743 := lane at14741
theorem at14743 : job kept 14743 = true := by decide +kernel
theorem tested14743 : Done 14743 14744 := one at14743
theorem at14744 : job kept 14744 = true := by decide +kernel
theorem tested14744 : Done 14744 14745 := one at14744
theorem at14745 : job kept 14745 = true := by decide +kernel
theorem tested14745 : Done 14745 14746 := one at14745
theorem at14746p0 : part 14746 0 = true := by decide +kernel
theorem at14746p1 : part 14746 1 = true := by decide +kernel
theorem at14746p2 : part 14746 2 = true := by decide +kernel
theorem at14746p3 : part 14746 3 = true := by decide +kernel
theorem tested14746 : Done 14746 14747 := one (join at14746p0 at14746p1 at14746p2 at14746p3)
theorem at14747 : job kept 14747 = true := by decide +kernel
theorem tested14747 : Done 14747 14748 := one at14747
theorem at14748 : job kept 14748 = true := by decide +kernel
theorem tested14748 : Done 14748 14749 := one at14748
theorem at14749 : job kept 14749 = true := by decide +kernel
theorem tested14749 : Done 14749 14750 := one at14749
theorem at14750 : job kept 14750 = true := by decide +kernel
theorem tested14750 : Done 14750 14751 := one at14750
theorem at14751 : job kept 14751 = true := by decide +kernel
theorem tested14751 : Done 14751 14752 := one at14751
theorem at14752 : job kept 14752 = true := by decide +kernel
theorem tested14752 : Done 14752 14753 := one at14752
theorem at14753 : job kept 14753 = true := by decide +kernel
theorem tested14753 : Done 14753 14754 := one at14753
theorem at14754 : job kept 14754 = true := by decide +kernel
theorem tested14754 : Done 14754 14755 := one at14754
theorem at14755 : job kept 14755 = true := by decide +kernel
theorem tested14755 : Done 14755 14756 := one at14755
theorem at14756 : job kept 14756 = true := by decide +kernel
theorem tested14756 : Done 14756 14757 := one at14756
theorem at14757 : job kept 14757 = true := by decide +kernel
theorem tested14757 : Done 14757 14758 := one at14757
theorem at14758 : job kept 14758 = true := by decide +kernel
theorem tested14758 : Done 14758 14759 := one at14758
theorem at14759 : job kept 14759 = true := by decide +kernel
theorem tested14759 : Done 14759 14760 := one at14759
theorem at14760 : job kept 14760 = true := by decide +kernel
theorem tested14760 : Done 14760 14761 := one at14760
theorem at14761p0 : part 14761 0 = true := by decide +kernel
theorem at14761p1 : part 14761 1 = true := by decide +kernel
theorem at14761p2 : part 14761 2 = true := by decide +kernel
theorem at14761p3 : part 14761 3 = true := by decide +kernel
theorem tested14761 : Done 14761 14762 := one (join at14761p0 at14761p1 at14761p2 at14761p3)
theorem at14762 : batch kept 14762 2 = true := by decide +kernel
theorem tested14762 : Done 14762 14764 := lane at14762
theorem at14764p0 : part 14764 0 = true := by decide +kernel
theorem at14764p1 : part 14764 1 = true := by decide +kernel
theorem at14764p2 : part 14764 2 = true := by decide +kernel
theorem at14764p3 : part 14764 3 = true := by decide +kernel
theorem tested14764 : Done 14764 14765 := one (join at14764p0 at14764p1 at14764p2 at14764p3)
theorem at14765 : job kept 14765 = true := by decide +kernel
theorem tested14765 : Done 14765 14766 := one at14765
theorem at14766 : job kept 14766 = true := by decide +kernel
theorem tested14766 : Done 14766 14767 := one at14766
theorem at14767 : batch kept 14767 2 = true := by decide +kernel
theorem tested14767 : Done 14767 14769 := lane at14767
theorem at14769p0 : part 14769 0 = true := by decide +kernel
theorem at14769p1 : part 14769 1 = true := by decide +kernel
theorem at14769p2 : part 14769 2 = true := by decide +kernel
theorem at14769p3 : part 14769 3 = true := by decide +kernel
theorem tested14769 : Done 14769 14770 := one (join at14769p0 at14769p1 at14769p2 at14769p3)
theorem at14770 : job kept 14770 = true := by decide +kernel
theorem tested14770 : Done 14770 14771 := one at14770
theorem at14771 : job kept 14771 = true := by decide +kernel
theorem tested14771 : Done 14771 14772 := one at14771
theorem at14772 : job kept 14772 = true := by decide +kernel
theorem tested14772 : Done 14772 14773 := one at14772
theorem at14773 : job kept 14773 = true := by decide +kernel
theorem tested14773 : Done 14773 14774 := one at14773
theorem at14774 : job kept 14774 = true := by decide +kernel
theorem tested14774 : Done 14774 14775 := one at14774
theorem at14775 : job kept 14775 = true := by decide +kernel
theorem tested14775 : Done 14775 14776 := one at14775
theorem at14776p0 : part 14776 0 = true := by decide +kernel
theorem at14776p1 : part 14776 1 = true := by decide +kernel
theorem at14776p2 : part 14776 2 = true := by decide +kernel
theorem at14776p3 : part 14776 3 = true := by decide +kernel
theorem tested14776 : Done 14776 14777 := one (join at14776p0 at14776p1 at14776p2 at14776p3)
theorem at14777 : job kept 14777 = true := by decide +kernel
theorem tested14777 : Done 14777 14778 := one at14777
theorem at14778 : job kept 14778 = true := by decide +kernel
theorem tested14778 : Done 14778 14779 := one at14778
theorem at14779 : job kept 14779 = true := by decide +kernel
theorem tested14779 : Done 14779 14780 := one at14779
theorem at14780 : job kept 14780 = true := by decide +kernel
theorem tested14780 : Done 14780 14781 := one at14780
theorem at14781 : job kept 14781 = true := by decide +kernel
theorem tested14781 : Done 14781 14782 := one at14781
theorem at14782 : job kept 14782 = true := by decide +kernel
theorem tested14782 : Done 14782 14783 := one at14782
theorem at14783 : job kept 14783 = true := by decide +kernel
theorem tested14783 : Done 14783 14784 := one at14783
theorem at14784p0 : part 14784 0 = true := by decide +kernel
theorem at14784p1 : part 14784 1 = true := by decide +kernel
theorem at14784p2 : part 14784 2 = true := by decide +kernel
theorem at14784p3 : part 14784 3 = true := by decide +kernel
theorem tested14784 : Done 14784 14785 := one (join at14784p0 at14784p1 at14784p2 at14784p3)
theorem at14785p0 : part 14785 0 = true := by decide +kernel
theorem at14785p1 : part 14785 1 = true := by decide +kernel
theorem at14785p2 : part 14785 2 = true := by decide +kernel
theorem at14785p3 : part 14785 3 = true := by decide +kernel
theorem tested14785 : Done 14785 14786 := one (join at14785p0 at14785p1 at14785p2 at14785p3)

theorem page14618 : Done 14618 14786 :=
  (pair (pair (pair (pair (pair (pair (pair tested14618 tested14620) (pair tested14621 tested14622)) (pair (pair tested14623 tested14624) (pair tested14625 (pair tested14626 tested14627)))) (pair (pair (pair tested14628 tested14629) (pair tested14630 (pair tested14631 tested14632))) (pair (pair tested14633 tested14634) (pair tested14635 (pair tested14636 tested14637))))) (pair (pair (pair (pair tested14638 tested14639) (pair tested14640 tested14641)) (pair (pair tested14642 tested14644) (pair tested14645 (pair tested14646 tested14647)))) (pair (pair (pair tested14649 tested14650) (pair tested14651 (pair tested14652 tested14653))) (pair (pair tested14654 tested14656) (pair tested14657 (pair tested14658 tested14659)))))) (pair (pair (pair (pair (pair tested14660 tested14661) (pair tested14662 tested14663)) (pair (pair tested14664 tested14665) (pair tested14666 (pair tested14667 tested14668)))) (pair (pair (pair tested14669 tested14670) (pair tested14671 (pair tested14672 tested14673))) (pair (pair tested14674 tested14675) (pair tested14676 (pair tested14677 tested14679))))) (pair (pair (pair (pair tested14680 tested14681) (pair tested14682 (pair tested14683 tested14684))) (pair (pair tested14685 tested14686) (pair tested14687 (pair tested14688 tested14689)))) (pair (pair (pair tested14690 tested14692) (pair tested14693 (pair tested14694 tested14695))) (pair (pair tested14696 tested14697) (pair tested14698 (pair tested14699 tested14700))))))) (pair (pair (pair (pair (pair (pair tested14701 tested14702) (pair tested14704 tested14705)) (pair (pair tested14706 tested14707) (pair tested14708 (pair tested14709 tested14710)))) (pair (pair (pair tested14711 tested14712) (pair tested14713 (pair tested14714 tested14715))) (pair (pair tested14716 tested14717) (pair tested14719 (pair tested14720 tested14721))))) (pair (pair (pair (pair tested14722 tested14723) (pair tested14724 (pair tested14725 tested14726))) (pair (pair tested14728 tested14729) (pair tested14730 (pair tested14731 tested14732)))) (pair (pair (pair tested14734 tested14735) (pair tested14736 (pair tested14737 tested14738))) (pair (pair tested14739 tested14740) (pair tested14741 (pair tested14743 tested14744)))))) (pair (pair (pair (pair (pair tested14745 tested14746) (pair tested14747 tested14748)) (pair (pair tested14749 tested14750) (pair tested14751 (pair tested14752 tested14753)))) (pair (pair (pair tested14754 tested14755) (pair tested14756 (pair tested14757 tested14758))) (pair (pair tested14759 tested14760) (pair tested14761 (pair tested14762 tested14764))))) (pair (pair (pair (pair tested14765 tested14766) (pair tested14767 (pair tested14769 tested14770))) (pair (pair tested14771 tested14772) (pair tested14773 (pair tested14774 tested14775)))) (pair (pair (pair tested14776 tested14777) (pair tested14778 (pair tested14779 tested14780))) (pair (pair tested14781 tested14782) (pair tested14783 (pair tested14784 tested14785))))))))

end A366724.Junco
#print axioms A366724.Junco.page14618
