import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at72599 : job kept 72599 = true := by decide +kernel
theorem tested72599 : Done 72599 72600 := one at72599
theorem at72600 : job kept 72600 = true := by decide +kernel
theorem tested72600 : Done 72600 72601 := one at72600
theorem at72601p0 : part 72601 0 = true := by decide +kernel
theorem at72601p1 : part 72601 1 = true := by decide +kernel
theorem at72601p2 : part 72601 2 = true := by decide +kernel
theorem at72601p3 : part 72601 3 = true := by decide +kernel
theorem tested72601 : Done 72601 72602 := one (join at72601p0 at72601p1 at72601p2 at72601p3)
theorem at72602 : batch kept 72602 2 = true := by decide +kernel
theorem tested72602 : Done 72602 72604 := lane at72602
theorem at72604 : job kept 72604 = true := by decide +kernel
theorem tested72604 : Done 72604 72605 := one at72604
theorem at72605 : job kept 72605 = true := by decide +kernel
theorem tested72605 : Done 72605 72606 := one at72605
theorem at72606 : job kept 72606 = true := by decide +kernel
theorem tested72606 : Done 72606 72607 := one at72606
theorem at72607 : batch kept 72607 2 = true := by decide +kernel
theorem tested72607 : Done 72607 72609 := lane at72607
theorem at72609 : job kept 72609 = true := by decide +kernel
theorem tested72609 : Done 72609 72610 := one at72609
theorem at72610 : job kept 72610 = true := by decide +kernel
theorem tested72610 : Done 72610 72611 := one at72610
theorem at72611 : batch kept 72611 2 = true := by decide +kernel
theorem tested72611 : Done 72611 72613 := lane at72611
theorem at72613 : batch kept 72613 3 = true := by decide +kernel
theorem tested72613 : Done 72613 72616 := lane at72613
theorem at72616 : job kept 72616 = true := by decide +kernel
theorem tested72616 : Done 72616 72617 := one at72616
theorem at72617 : batch kept 72617 2 = true := by decide +kernel
theorem tested72617 : Done 72617 72619 := lane at72617
theorem at72619 : job kept 72619 = true := by decide +kernel
theorem tested72619 : Done 72619 72620 := one at72619
theorem at72620 : batch kept 72620 2 = true := by decide +kernel
theorem tested72620 : Done 72620 72622 := lane at72620
theorem at72622 : batch kept 72622 2 = true := by decide +kernel
theorem tested72622 : Done 72622 72624 := lane at72622
theorem at72624 : job kept 72624 = true := by decide +kernel
theorem tested72624 : Done 72624 72625 := one at72624
theorem at72625 : job kept 72625 = true := by decide +kernel
theorem tested72625 : Done 72625 72626 := one at72625
theorem at72626 : batch kept 72626 2 = true := by decide +kernel
theorem tested72626 : Done 72626 72628 := lane at72626
theorem at72628 : job kept 72628 = true := by decide +kernel
theorem tested72628 : Done 72628 72629 := one at72628
theorem at72629 : batch kept 72629 2 = true := by decide +kernel
theorem tested72629 : Done 72629 72631 := lane at72629
theorem at72631 : job kept 72631 = true := by decide +kernel
theorem tested72631 : Done 72631 72632 := one at72631
theorem at72632 : job kept 72632 = true := by decide +kernel
theorem tested72632 : Done 72632 72633 := one at72632
theorem at72633 : job kept 72633 = true := by decide +kernel
theorem tested72633 : Done 72633 72634 := one at72633
theorem at72634 : job kept 72634 = true := by decide +kernel
theorem tested72634 : Done 72634 72635 := one at72634
theorem at72635 : job kept 72635 = true := by decide +kernel
theorem tested72635 : Done 72635 72636 := one at72635
theorem at72636 : job kept 72636 = true := by decide +kernel
theorem tested72636 : Done 72636 72637 := one at72636
theorem at72637 : batch kept 72637 3 = true := by decide +kernel
theorem tested72637 : Done 72637 72640 := lane at72637
theorem at72640p0 : part 72640 0 = true := by decide +kernel
theorem at72640p1 : part 72640 1 = true := by decide +kernel
theorem at72640p2 : part 72640 2 = true := by decide +kernel
theorem at72640p3 : part 72640 3 = true := by decide +kernel
theorem tested72640 : Done 72640 72641 := one (join at72640p0 at72640p1 at72640p2 at72640p3)
theorem at72641 : job kept 72641 = true := by decide +kernel
theorem tested72641 : Done 72641 72642 := one at72641
theorem at72642 : batch kept 72642 3 = true := by decide +kernel
theorem tested72642 : Done 72642 72645 := lane at72642
theorem at72645 : job kept 72645 = true := by decide +kernel
theorem tested72645 : Done 72645 72646 := one at72645
theorem at72646 : job kept 72646 = true := by decide +kernel
theorem tested72646 : Done 72646 72647 := one at72646
theorem at72647 : batch kept 72647 2 = true := by decide +kernel
theorem tested72647 : Done 72647 72649 := lane at72647
theorem at72649p0 : part 72649 0 = true := by decide +kernel
theorem at72649p1 : part 72649 1 = true := by decide +kernel
theorem at72649p2 : part 72649 2 = true := by decide +kernel
theorem at72649p3 : part 72649 3 = true := by decide +kernel
theorem tested72649 : Done 72649 72650 := one (join at72649p0 at72649p1 at72649p2 at72649p3)
theorem at72650 : batch kept 72650 2 = true := by decide +kernel
theorem tested72650 : Done 72650 72652 := lane at72650
theorem at72652 : job kept 72652 = true := by decide +kernel
theorem tested72652 : Done 72652 72653 := one at72652
theorem at72653 : job kept 72653 = true := by decide +kernel
theorem tested72653 : Done 72653 72654 := one at72653
theorem at72654 : job kept 72654 = true := by decide +kernel
theorem tested72654 : Done 72654 72655 := one at72654
theorem at72655 : job kept 72655 = true := by decide +kernel
theorem tested72655 : Done 72655 72656 := one at72655
theorem at72656 : batch kept 72656 2 = true := by decide +kernel
theorem tested72656 : Done 72656 72658 := lane at72656
theorem at72658 : batch kept 72658 2 = true := by decide +kernel
theorem tested72658 : Done 72658 72660 := lane at72658
theorem at72660 : job kept 72660 = true := by decide +kernel
theorem tested72660 : Done 72660 72661 := one at72660
theorem at72661 : job kept 72661 = true := by decide +kernel
theorem tested72661 : Done 72661 72662 := one at72661
theorem at72662 : batch kept 72662 2 = true := by decide +kernel
theorem tested72662 : Done 72662 72664 := lane at72662
theorem at72664 : job kept 72664 = true := by decide +kernel
theorem tested72664 : Done 72664 72665 := one at72664
theorem at72665 : job kept 72665 = true := by decide +kernel
theorem tested72665 : Done 72665 72666 := one at72665
theorem at72666 : job kept 72666 = true := by decide +kernel
theorem tested72666 : Done 72666 72667 := one at72666
theorem at72667 : batch kept 72667 2 = true := by decide +kernel
theorem tested72667 : Done 72667 72669 := lane at72667
theorem at72669 : job kept 72669 = true := by decide +kernel
theorem tested72669 : Done 72669 72670 := one at72669
theorem at72670 : job kept 72670 = true := by decide +kernel
theorem tested72670 : Done 72670 72671 := one at72670
theorem at72671 : batch kept 72671 2 = true := by decide +kernel
theorem tested72671 : Done 72671 72673 := lane at72671
theorem at72673p0 : part 72673 0 = true := by decide +kernel
theorem at72673p1 : part 72673 1 = true := by decide +kernel
theorem at72673p2 : part 72673 2 = true := by decide +kernel
theorem at72673p3 : part 72673 3 = true := by decide +kernel
theorem tested72673 : Done 72673 72674 := one (join at72673p0 at72673p1 at72673p2 at72673p3)
theorem at72674 : batch kept 72674 2 = true := by decide +kernel
theorem tested72674 : Done 72674 72676 := lane at72674
theorem at72676p0 : part 72676 0 = true := by decide +kernel
theorem at72676p1 : part 72676 1 = true := by decide +kernel
theorem at72676p2 : part 72676 2 = true := by decide +kernel
theorem at72676p3 : part 72676 3 = true := by decide +kernel
theorem tested72676 : Done 72676 72677 := one (join at72676p0 at72676p1 at72676p2 at72676p3)
theorem at72677 : batch kept 72677 3 = true := by decide +kernel
theorem tested72677 : Done 72677 72680 := lane at72677
theorem at72680 : job kept 72680 = true := by decide +kernel
theorem tested72680 : Done 72680 72681 := one at72680
theorem at72681 : job kept 72681 = true := by decide +kernel
theorem tested72681 : Done 72681 72682 := one at72681
theorem at72682 : job kept 72682 = true := by decide +kernel
theorem tested72682 : Done 72682 72683 := one at72682
theorem at72683 : job kept 72683 = true := by decide +kernel
theorem tested72683 : Done 72683 72684 := one at72683
theorem at72684 : job kept 72684 = true := by decide +kernel
theorem tested72684 : Done 72684 72685 := one at72684
theorem at72685 : batch kept 72685 3 = true := by decide +kernel
theorem tested72685 : Done 72685 72688 := lane at72685
theorem at72688 : job kept 72688 = true := by decide +kernel
theorem tested72688 : Done 72688 72689 := one at72688
theorem at72689 : job kept 72689 = true := by decide +kernel
theorem tested72689 : Done 72689 72690 := one at72689
theorem at72690 : job kept 72690 = true := by decide +kernel
theorem tested72690 : Done 72690 72691 := one at72690
theorem at72691 : batch kept 72691 3 = true := by decide +kernel
theorem tested72691 : Done 72691 72694 := lane at72691
theorem at72694 : job kept 72694 = true := by decide +kernel
theorem tested72694 : Done 72694 72695 := one at72694
theorem at72695 : job kept 72695 = true := by decide +kernel
theorem tested72695 : Done 72695 72696 := one at72695
theorem at72696 : job kept 72696 = true := by decide +kernel
theorem tested72696 : Done 72696 72697 := one at72696
theorem at72697p0 : part 72697 0 = true := by decide +kernel
theorem at72697p1 : part 72697 1 = true := by decide +kernel
theorem at72697p2 : part 72697 2 = true := by decide +kernel
theorem at72697p3 : part 72697 3 = true := by decide +kernel
theorem tested72697 : Done 72697 72698 := one (join at72697p0 at72697p1 at72697p2 at72697p3)
theorem at72698 : batch kept 72698 2 = true := by decide +kernel
theorem tested72698 : Done 72698 72700 := lane at72698
theorem at72700 : job kept 72700 = true := by decide +kernel
theorem tested72700 : Done 72700 72701 := one at72700
theorem at72701 : batch kept 72701 3 = true := by decide +kernel
theorem tested72701 : Done 72701 72704 := lane at72701
theorem at72704 : job kept 72704 = true := by decide +kernel
theorem tested72704 : Done 72704 72705 := one at72704
theorem at72705 : job kept 72705 = true := by decide +kernel
theorem tested72705 : Done 72705 72706 := one at72705
theorem at72706 : job kept 72706 = true := by decide +kernel
theorem tested72706 : Done 72706 72707 := one at72706
theorem at72707 : job kept 72707 = true := by decide +kernel
theorem tested72707 : Done 72707 72708 := one at72707
theorem at72708 : job kept 72708 = true := by decide +kernel
theorem tested72708 : Done 72708 72709 := one at72708
theorem at72709 : batch kept 72709 2 = true := by decide +kernel
theorem tested72709 : Done 72709 72711 := lane at72709
theorem at72711 : job kept 72711 = true := by decide +kernel
theorem tested72711 : Done 72711 72712 := one at72711
theorem at72712 : job kept 72712 = true := by decide +kernel
theorem tested72712 : Done 72712 72713 := one at72712
theorem at72713 : batch kept 72713 2 = true := by decide +kernel
theorem tested72713 : Done 72713 72715 := lane at72713
theorem at72715 : job kept 72715 = true := by decide +kernel
theorem tested72715 : Done 72715 72716 := one at72715
theorem at72716 : batch kept 72716 2 = true := by decide +kernel
theorem tested72716 : Done 72716 72718 := lane at72716
theorem at72718 : job kept 72718 = true := by decide +kernel
theorem tested72718 : Done 72718 72719 := one at72718
theorem at72719 : batch kept 72719 2 = true := by decide +kernel
theorem tested72719 : Done 72719 72721 := lane at72719
theorem at72721p0 : part 72721 0 = true := by decide +kernel
theorem at72721p1 : part 72721 1 = true := by decide +kernel
theorem at72721p2 : part 72721 2 = true := by decide +kernel
theorem at72721p3 : part 72721 3 = true := by decide +kernel
theorem tested72721 : Done 72721 72722 := one (join at72721p0 at72721p1 at72721p2 at72721p3)
theorem at72722 : batch kept 72722 2 = true := by decide +kernel
theorem tested72722 : Done 72722 72724 := lane at72722
theorem at72724p0 : part 72724 0 = true := by decide +kernel
theorem at72724p1 : part 72724 1 = true := by decide +kernel
theorem at72724p2 : part 72724 2 = true := by decide +kernel
theorem at72724p3 : part 72724 3 = true := by decide +kernel
theorem tested72724 : Done 72724 72725 := one (join at72724p0 at72724p1 at72724p2 at72724p3)
theorem at72725 : batch kept 72725 2 = true := by decide +kernel
theorem tested72725 : Done 72725 72727 := lane at72725
theorem at72727 : batch kept 72727 2 = true := by decide +kernel
theorem tested72727 : Done 72727 72729 := lane at72727
theorem at72729p0 : part 72729 0 = true := by decide +kernel
theorem at72729p1 : part 72729 1 = true := by decide +kernel
theorem at72729p2 : part 72729 2 = true := by decide +kernel
theorem at72729p3 : part 72729 3 = true := by decide +kernel
theorem tested72729 : Done 72729 72730 := one (join at72729p0 at72729p1 at72729p2 at72729p3)
theorem at72730 : job kept 72730 = true := by decide +kernel
theorem tested72730 : Done 72730 72731 := one at72730
theorem at72731 : batch kept 72731 2 = true := by decide +kernel
theorem tested72731 : Done 72731 72733 := lane at72731
theorem at72733 : batch kept 72733 3 = true := by decide +kernel
theorem tested72733 : Done 72733 72736 := lane at72733
theorem at72736p0 : part 72736 0 = true := by decide +kernel
theorem at72736p1 : part 72736 1 = true := by decide +kernel
theorem at72736p2 : part 72736 2 = true := by decide +kernel
theorem at72736p3 : part 72736 3 = true := by decide +kernel
theorem tested72736 : Done 72736 72737 := one (join at72736p0 at72736p1 at72736p2 at72736p3)
theorem at72737 : batch kept 72737 2 = true := by decide +kernel
theorem tested72737 : Done 72737 72739 := lane at72737
theorem at72739 : job kept 72739 = true := by decide +kernel
theorem tested72739 : Done 72739 72740 := one at72739
theorem at72740 : batch kept 72740 2 = true := by decide +kernel
theorem tested72740 : Done 72740 72742 := lane at72740
theorem at72742 : batch kept 72742 2 = true := by decide +kernel
theorem tested72742 : Done 72742 72744 := lane at72742
theorem at72744 : job kept 72744 = true := by decide +kernel
theorem tested72744 : Done 72744 72745 := one at72744
theorem at72745p0 : part 72745 0 = true := by decide +kernel
theorem at72745p1 : part 72745 1 = true := by decide +kernel
theorem at72745p2 : part 72745 2 = true := by decide +kernel
theorem at72745p3 : part 72745 3 = true := by decide +kernel
theorem tested72745 : Done 72745 72746 := one (join at72745p0 at72745p1 at72745p2 at72745p3)
theorem at72746 : batch kept 72746 2 = true := by decide +kernel
theorem tested72746 : Done 72746 72748 := lane at72746
theorem at72748 : job kept 72748 = true := by decide +kernel
theorem tested72748 : Done 72748 72749 := one at72748
theorem at72749 : batch kept 72749 2 = true := by decide +kernel
theorem tested72749 : Done 72749 72751 := lane at72749
theorem at72751 : batch kept 72751 2 = true := by decide +kernel
theorem tested72751 : Done 72751 72753 := lane at72751
theorem at72753 : job kept 72753 = true := by decide +kernel
theorem tested72753 : Done 72753 72754 := one at72753
theorem at72754 : job kept 72754 = true := by decide +kernel
theorem tested72754 : Done 72754 72755 := one at72754
theorem at72755 : job kept 72755 = true := by decide +kernel
theorem tested72755 : Done 72755 72756 := one at72755
theorem at72756 : job kept 72756 = true := by decide +kernel
theorem tested72756 : Done 72756 72757 := one at72756
theorem at72757 : batch kept 72757 2 = true := by decide +kernel
theorem tested72757 : Done 72757 72759 := lane at72757
theorem at72759 : job kept 72759 = true := by decide +kernel
theorem tested72759 : Done 72759 72760 := one at72759
theorem at72760p0 : part 72760 0 = true := by decide +kernel
theorem at72760p1 : part 72760 1 = true := by decide +kernel
theorem at72760p2 : part 72760 2 = true := by decide +kernel
theorem at72760p3 : part 72760 3 = true := by decide +kernel
theorem tested72760 : Done 72760 72761 := one (join at72760p0 at72760p1 at72760p2 at72760p3)
theorem at72761 : batch kept 72761 2 = true := by decide +kernel
theorem tested72761 : Done 72761 72763 := lane at72761
theorem at72763 : batch kept 72763 2 = true := by decide +kernel
theorem tested72763 : Done 72763 72765 := lane at72763
theorem at72765 : job kept 72765 = true := by decide +kernel
theorem tested72765 : Done 72765 72766 := one at72765
theorem at72766 : job kept 72766 = true := by decide +kernel
theorem tested72766 : Done 72766 72767 := one at72766
theorem at72767 : batch kept 72767 2 = true := by decide +kernel
theorem tested72767 : Done 72767 72769 := lane at72767
theorem at72769p0 : part 72769 0 = true := by decide +kernel
theorem at72769p1 : part 72769 1 = true := by decide +kernel
theorem at72769p2 : part 72769 2 = true := by decide +kernel
theorem at72769p3 : part 72769 3 = true := by decide +kernel
theorem tested72769 : Done 72769 72770 := one (join at72769p0 at72769p1 at72769p2 at72769p3)
theorem at72770 : batch kept 72770 2 = true := by decide +kernel
theorem tested72770 : Done 72770 72772 := lane at72770
theorem at72772 : job kept 72772 = true := by decide +kernel
theorem tested72772 : Done 72772 72773 := one at72772
theorem at72773 : job kept 72773 = true := by decide +kernel
theorem tested72773 : Done 72773 72774 := one at72773
theorem at72774 : job kept 72774 = true := by decide +kernel
theorem tested72774 : Done 72774 72775 := one at72774
theorem at72775 : batch kept 72775 2 = true := by decide +kernel
theorem tested72775 : Done 72775 72777 := lane at72775
theorem at72777 : job kept 72777 = true := by decide +kernel
theorem tested72777 : Done 72777 72778 := one at72777
theorem at72778 : job kept 72778 = true := by decide +kernel
theorem tested72778 : Done 72778 72779 := one at72778
theorem at72779 : job kept 72779 = true := by decide +kernel
theorem tested72779 : Done 72779 72780 := one at72779
theorem at72780 : job kept 72780 = true := by decide +kernel
theorem tested72780 : Done 72780 72781 := one at72780
theorem at72781 : job kept 72781 = true := by decide +kernel
theorem tested72781 : Done 72781 72782 := one at72781
theorem at72782 : batch kept 72782 2 = true := by decide +kernel
theorem tested72782 : Done 72782 72784 := lane at72782
theorem at72784 : job kept 72784 = true := by decide +kernel
theorem tested72784 : Done 72784 72785 := one at72784
theorem at72785 : job kept 72785 = true := by decide +kernel
theorem tested72785 : Done 72785 72786 := one at72785
theorem at72786 : job kept 72786 = true := by decide +kernel
theorem tested72786 : Done 72786 72787 := one at72786
theorem at72787 : batch kept 72787 2 = true := by decide +kernel
theorem tested72787 : Done 72787 72789 := lane at72787
theorem at72789 : job kept 72789 = true := by decide +kernel
theorem tested72789 : Done 72789 72790 := one at72789
theorem at72790 : job kept 72790 = true := by decide +kernel
theorem tested72790 : Done 72790 72791 := one at72790
theorem at72791 : batch kept 72791 2 = true := by decide +kernel
theorem tested72791 : Done 72791 72793 := lane at72791
theorem at72793 : job kept 72793 = true := by decide +kernel
theorem tested72793 : Done 72793 72794 := one at72793
theorem at72794 : batch kept 72794 2 = true := by decide +kernel
theorem tested72794 : Done 72794 72796 := lane at72794
theorem at72796 : job kept 72796 = true := by decide +kernel
theorem tested72796 : Done 72796 72797 := one at72796
theorem at72797 : batch kept 72797 2 = true := by decide +kernel
theorem tested72797 : Done 72797 72799 := lane at72797
theorem at72799 : job kept 72799 = true := by decide +kernel
theorem tested72799 : Done 72799 72800 := one at72799
theorem at72800 : job kept 72800 = true := by decide +kernel
theorem tested72800 : Done 72800 72801 := one at72800
theorem at72801p0 : part 72801 0 = true := by decide +kernel
theorem at72801p1 : part 72801 1 = true := by decide +kernel
theorem at72801p2 : part 72801 2 = true := by decide +kernel
theorem at72801p3 : part 72801 3 = true := by decide +kernel
theorem tested72801 : Done 72801 72802 := one (join at72801p0 at72801p1 at72801p2 at72801p3)
theorem at72802 : job kept 72802 = true := by decide +kernel
theorem tested72802 : Done 72802 72803 := one at72802
theorem at72803 : job kept 72803 = true := by decide +kernel
theorem tested72803 : Done 72803 72804 := one at72803
theorem at72804 : job kept 72804 = true := by decide +kernel
theorem tested72804 : Done 72804 72805 := one at72804
theorem at72805 : batch kept 72805 2 = true := by decide +kernel
theorem tested72805 : Done 72805 72807 := lane at72805
theorem at72807 : job kept 72807 = true := by decide +kernel
theorem tested72807 : Done 72807 72808 := one at72807
theorem at72808 : job kept 72808 = true := by decide +kernel
theorem tested72808 : Done 72808 72809 := one at72808
theorem at72809 : job kept 72809 = true := by decide +kernel
theorem tested72809 : Done 72809 72810 := one at72809
theorem at72810 : job kept 72810 = true := by decide +kernel
theorem tested72810 : Done 72810 72811 := one at72810
theorem at72811 : batch kept 72811 2 = true := by decide +kernel
theorem tested72811 : Done 72811 72813 := lane at72811
theorem at72813 : job kept 72813 = true := by decide +kernel
theorem tested72813 : Done 72813 72814 := one at72813
theorem at72814 : job kept 72814 = true := by decide +kernel
theorem tested72814 : Done 72814 72815 := one at72814
theorem at72815 : job kept 72815 = true := by decide +kernel
theorem tested72815 : Done 72815 72816 := one at72815
theorem at72816 : job kept 72816 = true := by decide +kernel
theorem tested72816 : Done 72816 72817 := one at72816
theorem at72817 : job kept 72817 = true := by decide +kernel
theorem tested72817 : Done 72817 72818 := one at72817
theorem at72818 : batch kept 72818 2 = true := by decide +kernel
theorem tested72818 : Done 72818 72820 := lane at72818
theorem at72820p0 : part 72820 0 = true := by decide +kernel
theorem at72820p1 : part 72820 1 = true := by decide +kernel
theorem at72820p2 : part 72820 2 = true := by decide +kernel
theorem at72820p3 : part 72820 3 = true := by decide +kernel
theorem tested72820 : Done 72820 72821 := one (join at72820p0 at72820p1 at72820p2 at72820p3)
theorem at72821 : batch kept 72821 2 = true := by decide +kernel
theorem tested72821 : Done 72821 72823 := lane at72821
theorem at72823 : batch kept 72823 2 = true := by decide +kernel
theorem tested72823 : Done 72823 72825 := lane at72823
theorem at72825 : job kept 72825 = true := by decide +kernel
theorem tested72825 : Done 72825 72826 := one at72825
theorem at72826 : job kept 72826 = true := by decide +kernel
theorem tested72826 : Done 72826 72827 := one at72826
theorem at72827 : batch kept 72827 2 = true := by decide +kernel
theorem tested72827 : Done 72827 72829 := lane at72827
theorem at72829 : job kept 72829 = true := by decide +kernel
theorem tested72829 : Done 72829 72830 := one at72829
theorem at72830 : batch kept 72830 2 = true := by decide +kernel
theorem tested72830 : Done 72830 72832 := lane at72830
theorem at72832 : job kept 72832 = true := by decide +kernel
theorem tested72832 : Done 72832 72833 := one at72832
theorem at72833 : job kept 72833 = true := by decide +kernel
theorem tested72833 : Done 72833 72834 := one at72833
theorem at72834 : job kept 72834 = true := by decide +kernel
theorem tested72834 : Done 72834 72835 := one at72834
theorem at72835 : job kept 72835 = true := by decide +kernel
theorem tested72835 : Done 72835 72836 := one at72835
theorem at72836 : batch kept 72836 2 = true := by decide +kernel
theorem tested72836 : Done 72836 72838 := lane at72836
theorem at72838 : batch kept 72838 2 = true := by decide +kernel
theorem tested72838 : Done 72838 72840 := lane at72838
theorem at72840 : job kept 72840 = true := by decide +kernel
theorem tested72840 : Done 72840 72841 := one at72840
theorem at72841p0 : part 72841 0 = true := by decide +kernel
theorem at72841p1 : part 72841 1 = true := by decide +kernel
theorem at72841p2 : part 72841 2 = true := by decide +kernel
theorem at72841p3 : part 72841 3 = true := by decide +kernel
theorem tested72841 : Done 72841 72842 := one (join at72841p0 at72841p1 at72841p2 at72841p3)
theorem at72842 : batch kept 72842 2 = true := by decide +kernel
theorem tested72842 : Done 72842 72844 := lane at72842
theorem at72844p0 : part 72844 0 = true := by decide +kernel
theorem at72844p1 : part 72844 1 = true := by decide +kernel
theorem at72844p2 : part 72844 2 = true := by decide +kernel
theorem at72844p3 : part 72844 3 = true := by decide +kernel
theorem tested72844 : Done 72844 72845 := one (join at72844p0 at72844p1 at72844p2 at72844p3)
theorem at72845 : batch kept 72845 3 = true := by decide +kernel
theorem tested72845 : Done 72845 72848 := lane at72845
theorem at72848 : job kept 72848 = true := by decide +kernel
theorem tested72848 : Done 72848 72849 := one at72848
theorem at72849 : job kept 72849 = true := by decide +kernel
theorem tested72849 : Done 72849 72850 := one at72849
theorem at72850 : job kept 72850 = true := by decide +kernel
theorem tested72850 : Done 72850 72851 := one at72850
theorem at72851 : batch kept 72851 2 = true := by decide +kernel
theorem tested72851 : Done 72851 72853 := lane at72851
theorem at72853 : batch kept 72853 3 = true := by decide +kernel
theorem tested72853 : Done 72853 72856 := lane at72853
theorem at72856 : job kept 72856 = true := by decide +kernel
theorem tested72856 : Done 72856 72857 := one at72856
theorem at72857 : batch kept 72857 2 = true := by decide +kernel
theorem tested72857 : Done 72857 72859 := lane at72857
theorem at72859 : batch kept 72859 2 = true := by decide +kernel
theorem tested72859 : Done 72859 72861 := lane at72859
theorem at72861 : job kept 72861 = true := by decide +kernel
theorem tested72861 : Done 72861 72862 := one at72861
theorem at72862 : job kept 72862 = true := by decide +kernel
theorem tested72862 : Done 72862 72863 := one at72862
theorem at72863 : job kept 72863 = true := by decide +kernel
theorem tested72863 : Done 72863 72864 := one at72863
theorem at72864 : job kept 72864 = true := by decide +kernel
theorem tested72864 : Done 72864 72865 := one at72864
theorem at72865p0 : part 72865 0 = true := by decide +kernel
theorem at72865p1 : part 72865 1 = true := by decide +kernel
theorem at72865p2 : part 72865 2 = true := by decide +kernel
theorem at72865p3 : part 72865 3 = true := by decide +kernel
theorem tested72865 : Done 72865 72866 := one (join at72865p0 at72865p1 at72865p2 at72865p3)
theorem at72866 : batch kept 72866 2 = true := by decide +kernel
theorem tested72866 : Done 72866 72868 := lane at72866
theorem at72868 : job kept 72868 = true := by decide +kernel
theorem tested72868 : Done 72868 72869 := one at72868
theorem at72869 : batch kept 72869 2 = true := by decide +kernel
theorem tested72869 : Done 72869 72871 := lane at72869
theorem at72871 : job kept 72871 = true := by decide +kernel
theorem tested72871 : Done 72871 72872 := one at72871
theorem at72872 : batch kept 72872 2 = true := by decide +kernel
theorem tested72872 : Done 72872 72874 := lane at72872
theorem at72874 : job kept 72874 = true := by decide +kernel
theorem tested72874 : Done 72874 72875 := one at72874
theorem at72875 : job kept 72875 = true := by decide +kernel
theorem tested72875 : Done 72875 72876 := one at72875
theorem at72876 : job kept 72876 = true := by decide +kernel
theorem tested72876 : Done 72876 72877 := one at72876
theorem at72877 : batch kept 72877 2 = true := by decide +kernel
theorem tested72877 : Done 72877 72879 := lane at72877
theorem at72879 : job kept 72879 = true := by decide +kernel
theorem tested72879 : Done 72879 72880 := one at72879
theorem at72880 : job kept 72880 = true := by decide +kernel
theorem tested72880 : Done 72880 72881 := one at72880
theorem at72881 : batch kept 72881 2 = true := by decide +kernel
theorem tested72881 : Done 72881 72883 := lane at72881
theorem at72883 : batch kept 72883 2 = true := by decide +kernel
theorem tested72883 : Done 72883 72885 := lane at72883
theorem at72885 : job kept 72885 = true := by decide +kernel
theorem tested72885 : Done 72885 72886 := one at72885
theorem at72886 : job kept 72886 = true := by decide +kernel
theorem tested72886 : Done 72886 72887 := one at72886
theorem at72887 : batch kept 72887 2 = true := by decide +kernel
theorem tested72887 : Done 72887 72889 := lane at72887
theorem at72889p0 : part 72889 0 = true := by decide +kernel
theorem at72889p1 : part 72889 1 = true := by decide +kernel
theorem at72889p2 : part 72889 2 = true := by decide +kernel
theorem at72889p3 : part 72889 3 = true := by decide +kernel
theorem tested72889 : Done 72889 72890 := one (join at72889p0 at72889p1 at72889p2 at72889p3)
theorem at72890 : batch kept 72890 2 = true := by decide +kernel
theorem tested72890 : Done 72890 72892 := lane at72890
theorem at72892 : job kept 72892 = true := by decide +kernel
theorem tested72892 : Done 72892 72893 := one at72892
theorem at72893 : batch kept 72893 2 = true := by decide +kernel
theorem tested72893 : Done 72893 72895 := lane at72893
theorem at72895 : batch kept 72895 2 = true := by decide +kernel
theorem tested72895 : Done 72895 72897 := lane at72895
theorem at72897 : job kept 72897 = true := by decide +kernel
theorem tested72897 : Done 72897 72898 := one at72897
theorem at72898 : batch kept 72898 2 = true := by decide +kernel
theorem tested72898 : Done 72898 72900 := lane at72898
theorem at72900 : job kept 72900 = true := by decide +kernel
theorem tested72900 : Done 72900 72901 := one at72900
theorem at72901 : batch kept 72901 3 = true := by decide +kernel
theorem tested72901 : Done 72901 72904 := lane at72901
theorem at72904p0 : part 72904 0 = true := by decide +kernel
theorem at72904p1 : part 72904 1 = true := by decide +kernel
theorem at72904p2 : part 72904 2 = true := by decide +kernel
theorem at72904p3 : part 72904 3 = true := by decide +kernel
theorem tested72904 : Done 72904 72905 := one (join at72904p0 at72904p1 at72904p2 at72904p3)
theorem at72905 : job kept 72905 = true := by decide +kernel
theorem tested72905 : Done 72905 72906 := one at72905
theorem at72906 : job kept 72906 = true := by decide +kernel
theorem tested72906 : Done 72906 72907 := one at72906
theorem at72907 : batch kept 72907 3 = true := by decide +kernel
theorem tested72907 : Done 72907 72910 := lane at72907
theorem at72910 : job kept 72910 = true := by decide +kernel
theorem tested72910 : Done 72910 72911 := one at72910
theorem at72911 : batch kept 72911 2 = true := by decide +kernel
theorem tested72911 : Done 72911 72913 := lane at72911
theorem at72913p0 : part 72913 0 = true := by decide +kernel
theorem at72913p1 : part 72913 1 = true := by decide +kernel
theorem at72913p2 : part 72913 2 = true := by decide +kernel
theorem at72913p3 : part 72913 3 = true := by decide +kernel
theorem tested72913 : Done 72913 72914 := one (join at72913p0 at72913p1 at72913p2 at72913p3)
theorem at72914 : batch kept 72914 2 = true := by decide +kernel
theorem tested72914 : Done 72914 72916 := lane at72914
theorem at72916p0 : part 72916 0 = true := by decide +kernel
theorem at72916p1 : part 72916 1 = true := by decide +kernel
theorem at72916p2 : part 72916 2 = true := by decide +kernel
theorem at72916p3 : part 72916 3 = true := by decide +kernel
theorem tested72916 : Done 72916 72917 := one (join at72916p0 at72916p1 at72916p2 at72916p3)
theorem at72917 : batch kept 72917 2 = true := by decide +kernel
theorem tested72917 : Done 72917 72919 := lane at72917
theorem at72919 : batch kept 72919 2 = true := by decide +kernel
theorem tested72919 : Done 72919 72921 := lane at72919
theorem at72921p0 : part 72921 0 = true := by decide +kernel
theorem at72921p1 : part 72921 1 = true := by decide +kernel
theorem at72921p2 : part 72921 2 = true := by decide +kernel
theorem at72921p3 : part 72921 3 = true := by decide +kernel
theorem tested72921 : Done 72921 72922 := one (join at72921p0 at72921p1 at72921p2 at72921p3)
theorem at72922 : batch kept 72922 2 = true := by decide +kernel
theorem tested72922 : Done 72922 72924 := lane at72922
theorem at72924 : job kept 72924 = true := by decide +kernel
theorem tested72924 : Done 72924 72925 := one at72924
theorem at72925 : batch kept 72925 2 = true := by decide +kernel
theorem tested72925 : Done 72925 72927 := lane at72925
theorem at72927 : job kept 72927 = true := by decide +kernel
theorem tested72927 : Done 72927 72928 := one at72927
theorem at72928 : job kept 72928 = true := by decide +kernel
theorem tested72928 : Done 72928 72929 := one at72928
theorem at72929 : batch kept 72929 2 = true := by decide +kernel
theorem tested72929 : Done 72929 72931 := lane at72929
theorem at72931 : batch kept 72931 2 = true := by decide +kernel
theorem tested72931 : Done 72931 72933 := lane at72931
theorem at72933 : job kept 72933 = true := by decide +kernel
theorem tested72933 : Done 72933 72934 := one at72933
theorem at72934 : job kept 72934 = true := by decide +kernel
theorem tested72934 : Done 72934 72935 := one at72934
theorem at72935 : job kept 72935 = true := by decide +kernel
theorem tested72935 : Done 72935 72936 := one at72935
theorem at72936 : job kept 72936 = true := by decide +kernel
theorem tested72936 : Done 72936 72937 := one at72936

theorem page72599 : Done 72599 72937 :=
  (pair (pair (pair (pair (pair (pair (pair tested72599 (pair tested72600 tested72601)) (pair (pair tested72602 tested72604) (pair tested72605 tested72606))) (pair (pair (pair tested72607 tested72609) (pair tested72610 tested72611)) (pair (pair tested72613 tested72616) (pair tested72617 tested72619)))) (pair (pair (pair tested72620 (pair tested72622 tested72624)) (pair (pair tested72625 tested72626) (pair tested72628 tested72629))) (pair (pair (pair tested72631 tested72632) (pair tested72633 tested72634)) (pair (pair tested72635 tested72636) (pair tested72637 tested72640))))) (pair (pair (pair (pair tested72641 (pair tested72642 tested72645)) (pair (pair tested72646 tested72647) (pair tested72649 tested72650))) (pair (pair (pair tested72652 tested72653) (pair tested72654 tested72655)) (pair (pair tested72656 tested72658) (pair tested72660 tested72661)))) (pair (pair (pair tested72662 (pair tested72664 tested72665)) (pair (pair tested72666 tested72667) (pair tested72669 tested72670))) (pair (pair (pair tested72671 tested72673) (pair tested72674 tested72676)) (pair (pair tested72677 tested72680) (pair tested72681 tested72682)))))) (pair (pair (pair (pair (pair tested72683 (pair tested72684 tested72685)) (pair (pair tested72688 tested72689) (pair tested72690 tested72691))) (pair (pair (pair tested72694 tested72695) (pair tested72696 tested72697)) (pair (pair tested72698 tested72700) (pair tested72701 tested72704)))) (pair (pair (pair tested72705 (pair tested72706 tested72707)) (pair (pair tested72708 tested72709) (pair tested72711 tested72712))) (pair (pair (pair tested72713 tested72715) (pair tested72716 tested72718)) (pair (pair tested72719 tested72721) (pair tested72722 tested72724))))) (pair (pair (pair (pair tested72725 (pair tested72727 tested72729)) (pair (pair tested72730 tested72731) (pair tested72733 tested72736))) (pair (pair (pair tested72737 tested72739) (pair tested72740 tested72742)) (pair (pair tested72744 tested72745) (pair tested72746 tested72748)))) (pair (pair (pair tested72749 (pair tested72751 tested72753)) (pair (pair tested72754 tested72755) (pair tested72756 tested72757))) (pair (pair (pair tested72759 tested72760) (pair tested72761 tested72763)) (pair (pair tested72765 tested72766) (pair tested72767 tested72769))))))) (pair (pair (pair (pair (pair (pair tested72770 (pair tested72772 tested72773)) (pair (pair tested72774 tested72775) (pair tested72777 tested72778))) (pair (pair (pair tested72779 tested72780) (pair tested72781 tested72782)) (pair (pair tested72784 tested72785) (pair tested72786 tested72787)))) (pair (pair (pair tested72789 (pair tested72790 tested72791)) (pair (pair tested72793 tested72794) (pair tested72796 tested72797))) (pair (pair (pair tested72799 tested72800) (pair tested72801 tested72802)) (pair (pair tested72803 tested72804) (pair tested72805 tested72807))))) (pair (pair (pair (pair tested72808 (pair tested72809 tested72810)) (pair (pair tested72811 tested72813) (pair tested72814 tested72815))) (pair (pair (pair tested72816 tested72817) (pair tested72818 tested72820)) (pair (pair tested72821 tested72823) (pair tested72825 tested72826)))) (pair (pair (pair tested72827 (pair tested72829 tested72830)) (pair (pair tested72832 tested72833) (pair tested72834 tested72835))) (pair (pair (pair tested72836 tested72838) (pair tested72840 tested72841)) (pair (pair tested72842 tested72844) (pair tested72845 tested72848)))))) (pair (pair (pair (pair (pair tested72849 (pair tested72850 tested72851)) (pair (pair tested72853 tested72856) (pair tested72857 tested72859))) (pair (pair (pair tested72861 tested72862) (pair tested72863 tested72864)) (pair (pair tested72865 tested72866) (pair tested72868 tested72869)))) (pair (pair (pair tested72871 (pair tested72872 tested72874)) (pair (pair tested72875 tested72876) (pair tested72877 tested72879))) (pair (pair (pair tested72880 tested72881) (pair tested72883 tested72885)) (pair (pair tested72886 tested72887) (pair tested72889 tested72890))))) (pair (pair (pair (pair tested72892 (pair tested72893 tested72895)) (pair (pair tested72897 tested72898) (pair tested72900 tested72901))) (pair (pair (pair tested72904 tested72905) (pair tested72906 tested72907)) (pair (pair tested72910 tested72911) (pair tested72913 tested72914)))) (pair (pair (pair tested72916 (pair tested72917 tested72919)) (pair (pair tested72921 tested72922) (pair tested72924 tested72925))) (pair (pair (pair tested72927 tested72928) (pair tested72929 tested72931)) (pair (pair tested72933 tested72934) (pair tested72935 tested72936))))))))

end A366724.Junco
#print axioms A366724.Junco.page72599
