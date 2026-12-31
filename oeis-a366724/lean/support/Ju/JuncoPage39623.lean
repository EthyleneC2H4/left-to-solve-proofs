import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at39623 : job kept 39623 = true := by decide +kernel
theorem tested39623 : Done 39623 39624 := one at39623
theorem at39624p0 : part 39624 0 = true := by decide +kernel
theorem at39624p1 : part 39624 1 = true := by decide +kernel
theorem at39624p2 : part 39624 2 = true := by decide +kernel
theorem at39624p3 : part 39624 3 = true := by decide +kernel
theorem tested39624 : Done 39624 39625 := one (join at39624p0 at39624p1 at39624p2 at39624p3)
theorem at39625p0 : part 39625 0 = true := by decide +kernel
theorem at39625p1 : part 39625 1 = true := by decide +kernel
theorem at39625p2 : part 39625 2 = true := by decide +kernel
theorem at39625p3 : part 39625 3 = true := by decide +kernel
theorem tested39625 : Done 39625 39626 := one (join at39625p0 at39625p1 at39625p2 at39625p3)
theorem at39626 : batch kept 39626 2 = true := by decide +kernel
theorem tested39626 : Done 39626 39628 := lane at39626
theorem at39628p0 : part 39628 0 = true := by decide +kernel
theorem at39628p1 : part 39628 1 = true := by decide +kernel
theorem at39628p2 : part 39628 2 = true := by decide +kernel
theorem at39628p3 : part 39628 3 = true := by decide +kernel
theorem tested39628 : Done 39628 39629 := one (join at39628p0 at39628p1 at39628p2 at39628p3)
theorem at39629 : job kept 39629 = true := by decide +kernel
theorem tested39629 : Done 39629 39630 := one at39629
theorem at39630 : job kept 39630 = true := by decide +kernel
theorem tested39630 : Done 39630 39631 := one at39630
theorem at39631 : job kept 39631 = true := by decide +kernel
theorem tested39631 : Done 39631 39632 := one at39631
theorem at39632 : job kept 39632 = true := by decide +kernel
theorem tested39632 : Done 39632 39633 := one at39632
theorem at39633p0 : part 39633 0 = true := by decide +kernel
theorem at39633p1 : part 39633 1 = true := by decide +kernel
theorem at39633p2 : part 39633 2 = true := by decide +kernel
theorem at39633p3 : part 39633 3 = true := by decide +kernel
theorem tested39633 : Done 39633 39634 := one (join at39633p0 at39633p1 at39633p2 at39633p3)
theorem at39634p0 : part 39634 0 = true := by decide +kernel
theorem at39634p1 : part 39634 1 = true := by decide +kernel
theorem at39634p2 : part 39634 2 = true := by decide +kernel
theorem at39634p3 : part 39634 3 = true := by decide +kernel
theorem tested39634 : Done 39634 39635 := one (join at39634p0 at39634p1 at39634p2 at39634p3)
theorem at39635 : job kept 39635 = true := by decide +kernel
theorem tested39635 : Done 39635 39636 := one at39635
theorem at39636p0 : part 39636 0 = true := by decide +kernel
theorem at39636p1 : part 39636 1 = true := by decide +kernel
theorem at39636p2 : part 39636 2 = true := by decide +kernel
theorem at39636p3 : part 39636 3 = true := by decide +kernel
theorem tested39636 : Done 39636 39637 := one (join at39636p0 at39636p1 at39636p2 at39636p3)
theorem at39637 : batch kept 39637 2 = true := by decide +kernel
theorem tested39637 : Done 39637 39639 := lane at39637
theorem at39639 : job kept 39639 = true := by decide +kernel
theorem tested39639 : Done 39639 39640 := one at39639
theorem at39640p0 : part 39640 0 = true := by decide +kernel
theorem at39640p1 : part 39640 1 = true := by decide +kernel
theorem at39640p2 : part 39640 2 = true := by decide +kernel
theorem at39640p3 : part 39640 3 = true := by decide +kernel
theorem tested39640 : Done 39640 39641 := one (join at39640p0 at39640p1 at39640p2 at39640p3)
theorem at39641 : job kept 39641 = true := by decide +kernel
theorem tested39641 : Done 39641 39642 := one at39641
theorem at39642 : job kept 39642 = true := by decide +kernel
theorem tested39642 : Done 39642 39643 := one at39642
theorem at39643 : job kept 39643 = true := by decide +kernel
theorem tested39643 : Done 39643 39644 := one at39643
theorem at39644 : batch kept 39644 2 = true := by decide +kernel
theorem tested39644 : Done 39644 39646 := lane at39644
theorem at39646p0 : part 39646 0 = true := by decide +kernel
theorem at39646p1 : part 39646 1 = true := by decide +kernel
theorem at39646p2 : part 39646 2 = true := by decide +kernel
theorem at39646p3 : part 39646 3 = true := by decide +kernel
theorem tested39646 : Done 39646 39647 := one (join at39646p0 at39646p1 at39646p2 at39646p3)
theorem at39647 : batch kept 39647 2 = true := by decide +kernel
theorem tested39647 : Done 39647 39649 := lane at39647
theorem at39649p0 : part 39649 0 = true := by decide +kernel
theorem at39649p1 : part 39649 1 = true := by decide +kernel
theorem at39649p2 : part 39649 2 = true := by decide +kernel
theorem at39649p3 : part 39649 3 = true := by decide +kernel
theorem tested39649 : Done 39649 39650 := one (join at39649p0 at39649p1 at39649p2 at39649p3)
theorem at39650 : job kept 39650 = true := by decide +kernel
theorem tested39650 : Done 39650 39651 := one at39650
theorem at39651 : job kept 39651 = true := by decide +kernel
theorem tested39651 : Done 39651 39652 := one at39651
theorem at39652 : job kept 39652 = true := by decide +kernel
theorem tested39652 : Done 39652 39653 := one at39652
theorem at39653 : job kept 39653 = true := by decide +kernel
theorem tested39653 : Done 39653 39654 := one at39653
theorem at39654 : job kept 39654 = true := by decide +kernel
theorem tested39654 : Done 39654 39655 := one at39654
theorem at39655 : job kept 39655 = true := by decide +kernel
theorem tested39655 : Done 39655 39656 := one at39655
theorem at39656 : job kept 39656 = true := by decide +kernel
theorem tested39656 : Done 39656 39657 := one at39656
theorem at39657 : job kept 39657 = true := by decide +kernel
theorem tested39657 : Done 39657 39658 := one at39657
theorem at39658 : job kept 39658 = true := by decide +kernel
theorem tested39658 : Done 39658 39659 := one at39658
theorem at39659 : job kept 39659 = true := by decide +kernel
theorem tested39659 : Done 39659 39660 := one at39659
theorem at39660 : job kept 39660 = true := by decide +kernel
theorem tested39660 : Done 39660 39661 := one at39660
theorem at39661 : job kept 39661 = true := by decide +kernel
theorem tested39661 : Done 39661 39662 := one at39661
theorem at39662 : batch kept 39662 2 = true := by decide +kernel
theorem tested39662 : Done 39662 39664 := lane at39662
theorem at39664p0 : part 39664 0 = true := by decide +kernel
theorem at39664p1 : part 39664 1 = true := by decide +kernel
theorem at39664p2 : part 39664 2 = true := by decide +kernel
theorem at39664p3 : part 39664 3 = true := by decide +kernel
theorem tested39664 : Done 39664 39665 := one (join at39664p0 at39664p1 at39664p2 at39664p3)
theorem at39665 : job kept 39665 = true := by decide +kernel
theorem tested39665 : Done 39665 39666 := one at39665
theorem at39666 : job kept 39666 = true := by decide +kernel
theorem tested39666 : Done 39666 39667 := one at39666
theorem at39667 : job kept 39667 = true := by decide +kernel
theorem tested39667 : Done 39667 39668 := one at39667
theorem at39668 : job kept 39668 = true := by decide +kernel
theorem tested39668 : Done 39668 39669 := one at39668
theorem at39669 : job kept 39669 = true := by decide +kernel
theorem tested39669 : Done 39669 39670 := one at39669
theorem at39670p0 : part 39670 0 = true := by decide +kernel
theorem at39670p1 : part 39670 1 = true := by decide +kernel
theorem at39670p2 : part 39670 2 = true := by decide +kernel
theorem at39670p3 : part 39670 3 = true := by decide +kernel
theorem tested39670 : Done 39670 39671 := one (join at39670p0 at39670p1 at39670p2 at39670p3)
theorem at39671 : job kept 39671 = true := by decide +kernel
theorem tested39671 : Done 39671 39672 := one at39671
theorem at39672 : job kept 39672 = true := by decide +kernel
theorem tested39672 : Done 39672 39673 := one at39672
theorem at39673p0 : part 39673 0 = true := by decide +kernel
theorem at39673p1 : part 39673 1 = true := by decide +kernel
theorem at39673p2 : part 39673 2 = true := by decide +kernel
theorem at39673p3 : part 39673 3 = true := by decide +kernel
theorem tested39673 : Done 39673 39674 := one (join at39673p0 at39673p1 at39673p2 at39673p3)
theorem at39674 : job kept 39674 = true := by decide +kernel
theorem tested39674 : Done 39674 39675 := one at39674
theorem at39675 : job kept 39675 = true := by decide +kernel
theorem tested39675 : Done 39675 39676 := one at39675
theorem at39676p0 : part 39676 0 = true := by decide +kernel
theorem at39676p1 : part 39676 1 = true := by decide +kernel
theorem at39676p2 : part 39676 2 = true := by decide +kernel
theorem at39676p3 : part 39676 3 = true := by decide +kernel
theorem tested39676 : Done 39676 39677 := one (join at39676p0 at39676p1 at39676p2 at39676p3)
theorem at39677 : job kept 39677 = true := by decide +kernel
theorem tested39677 : Done 39677 39678 := one at39677
theorem at39678 : job kept 39678 = true := by decide +kernel
theorem tested39678 : Done 39678 39679 := one at39678
theorem at39679 : job kept 39679 = true := by decide +kernel
theorem tested39679 : Done 39679 39680 := one at39679
theorem at39680 : job kept 39680 = true := by decide +kernel
theorem tested39680 : Done 39680 39681 := one at39680
theorem at39681p0 : part 39681 0 = true := by decide +kernel
theorem at39681p1 : part 39681 1 = true := by decide +kernel
theorem at39681p2 : part 39681 2 = true := by decide +kernel
theorem at39681p3 : part 39681 3 = true := by decide +kernel
theorem tested39681 : Done 39681 39682 := one (join at39681p0 at39681p1 at39681p2 at39681p3)
theorem at39682 : job kept 39682 = true := by decide +kernel
theorem tested39682 : Done 39682 39683 := one at39682
theorem at39683 : job kept 39683 = true := by decide +kernel
theorem tested39683 : Done 39683 39684 := one at39683
theorem at39684p0 : part 39684 0 = true := by decide +kernel
theorem at39684p1 : part 39684 1 = true := by decide +kernel
theorem at39684p2 : part 39684 2 = true := by decide +kernel
theorem at39684p3 : part 39684 3 = true := by decide +kernel
theorem tested39684 : Done 39684 39685 := one (join at39684p0 at39684p1 at39684p2 at39684p3)
theorem at39685 : job kept 39685 = true := by decide +kernel
theorem tested39685 : Done 39685 39686 := one at39685
theorem at39686 : batch kept 39686 2 = true := by decide +kernel
theorem tested39686 : Done 39686 39688 := lane at39686
theorem at39688 : job kept 39688 = true := by decide +kernel
theorem tested39688 : Done 39688 39689 := one at39688
theorem at39689 : job kept 39689 = true := by decide +kernel
theorem tested39689 : Done 39689 39690 := one at39689
theorem at39690 : job kept 39690 = true := by decide +kernel
theorem tested39690 : Done 39690 39691 := one at39690
theorem at39691 : job kept 39691 = true := by decide +kernel
theorem tested39691 : Done 39691 39692 := one at39691
theorem at39692 : batch kept 39692 2 = true := by decide +kernel
theorem tested39692 : Done 39692 39694 := lane at39692
theorem at39694p0 : part 39694 0 = true := by decide +kernel
theorem at39694p1 : part 39694 1 = true := by decide +kernel
theorem at39694p2 : part 39694 2 = true := by decide +kernel
theorem at39694p3 : part 39694 3 = true := by decide +kernel
theorem tested39694 : Done 39694 39695 := one (join at39694p0 at39694p1 at39694p2 at39694p3)
theorem at39695 : job kept 39695 = true := by decide +kernel
theorem tested39695 : Done 39695 39696 := one at39695
theorem at39696p0 : part 39696 0 = true := by decide +kernel
theorem at39696p1 : part 39696 1 = true := by decide +kernel
theorem at39696p2 : part 39696 2 = true := by decide +kernel
theorem at39696p3 : part 39696 3 = true := by decide +kernel
theorem tested39696 : Done 39696 39697 := one (join at39696p0 at39696p1 at39696p2 at39696p3)
theorem at39697p0 : part 39697 0 = true := by decide +kernel
theorem at39697p1 : part 39697 1 = true := by decide +kernel
theorem at39697p2 : part 39697 2 = true := by decide +kernel
theorem at39697p3 : part 39697 3 = true := by decide +kernel
theorem tested39697 : Done 39697 39698 := one (join at39697p0 at39697p1 at39697p2 at39697p3)
theorem at39698 : job kept 39698 = true := by decide +kernel
theorem tested39698 : Done 39698 39699 := one at39698
theorem at39699 : job kept 39699 = true := by decide +kernel
theorem tested39699 : Done 39699 39700 := one at39699
theorem at39700p0 : part 39700 0 = true := by decide +kernel
theorem at39700p1 : part 39700 1 = true := by decide +kernel
theorem at39700p2 : part 39700 2 = true := by decide +kernel
theorem at39700p3 : part 39700 3 = true := by decide +kernel
theorem tested39700 : Done 39700 39701 := one (join at39700p0 at39700p1 at39700p2 at39700p3)
theorem at39701 : batch kept 39701 2 = true := by decide +kernel
theorem tested39701 : Done 39701 39703 := lane at39701
theorem at39703 : job kept 39703 = true := by decide +kernel
theorem tested39703 : Done 39703 39704 := one at39703
theorem at39704 : job kept 39704 = true := by decide +kernel
theorem tested39704 : Done 39704 39705 := one at39704
theorem at39705p0 : part 39705 0 = true := by decide +kernel
theorem at39705p1 : part 39705 1 = true := by decide +kernel
theorem at39705p2 : part 39705 2 = true := by decide +kernel
theorem at39705p3 : part 39705 3 = true := by decide +kernel
theorem tested39705 : Done 39705 39706 := one (join at39705p0 at39705p1 at39705p2 at39705p3)
theorem at39706p0 : part 39706 0 = true := by decide +kernel
theorem at39706p1 : part 39706 1 = true := by decide +kernel
theorem at39706p2 : part 39706 2 = true := by decide +kernel
theorem at39706p3 : part 39706 3 = true := by decide +kernel
theorem tested39706 : Done 39706 39707 := one (join at39706p0 at39706p1 at39706p2 at39706p3)
theorem at39707 : batch kept 39707 2 = true := by decide +kernel
theorem tested39707 : Done 39707 39709 := lane at39707
theorem at39709 : job kept 39709 = true := by decide +kernel
theorem tested39709 : Done 39709 39710 := one at39709
theorem at39710 : batch kept 39710 2 = true := by decide +kernel
theorem tested39710 : Done 39710 39712 := lane at39710
theorem at39712p0 : part 39712 0 = true := by decide +kernel
theorem at39712p1 : part 39712 1 = true := by decide +kernel
theorem at39712p2 : part 39712 2 = true := by decide +kernel
theorem at39712p3 : part 39712 3 = true := by decide +kernel
theorem tested39712 : Done 39712 39713 := one (join at39712p0 at39712p1 at39712p2 at39712p3)
theorem at39713 : job kept 39713 = true := by decide +kernel
theorem tested39713 : Done 39713 39714 := one at39713
theorem at39714 : job kept 39714 = true := by decide +kernel
theorem tested39714 : Done 39714 39715 := one at39714
theorem at39715 : job kept 39715 = true := by decide +kernel
theorem tested39715 : Done 39715 39716 := one at39715
theorem at39716 : job kept 39716 = true := by decide +kernel
theorem tested39716 : Done 39716 39717 := one at39716
theorem at39717 : job kept 39717 = true := by decide +kernel
theorem tested39717 : Done 39717 39718 := one at39717
theorem at39718 : job kept 39718 = true := by decide +kernel
theorem tested39718 : Done 39718 39719 := one at39718
theorem at39719 : job kept 39719 = true := by decide +kernel
theorem tested39719 : Done 39719 39720 := one at39719
theorem at39720 : job kept 39720 = true := by decide +kernel
theorem tested39720 : Done 39720 39721 := one at39720
theorem at39721p0 : part 39721 0 = true := by decide +kernel
theorem at39721p1 : part 39721 1 = true := by decide +kernel
theorem at39721p2 : part 39721 2 = true := by decide +kernel
theorem at39721p3 : part 39721 3 = true := by decide +kernel
theorem tested39721 : Done 39721 39722 := one (join at39721p0 at39721p1 at39721p2 at39721p3)
theorem at39722 : batch kept 39722 2 = true := by decide +kernel
theorem tested39722 : Done 39722 39724 := lane at39722
theorem at39724p0 : part 39724 0 = true := by decide +kernel
theorem at39724p1 : part 39724 1 = true := by decide +kernel
theorem at39724p2 : part 39724 2 = true := by decide +kernel
theorem at39724p3 : part 39724 3 = true := by decide +kernel
theorem tested39724 : Done 39724 39725 := one (join at39724p0 at39724p1 at39724p2 at39724p3)
theorem at39725 : job kept 39725 = true := by decide +kernel
theorem tested39725 : Done 39725 39726 := one at39725
theorem at39726 : job kept 39726 = true := by decide +kernel
theorem tested39726 : Done 39726 39727 := one at39726
theorem at39727 : job kept 39727 = true := by decide +kernel
theorem tested39727 : Done 39727 39728 := one at39727
theorem at39728 : job kept 39728 = true := by decide +kernel
theorem tested39728 : Done 39728 39729 := one at39728
theorem at39729p0 : part 39729 0 = true := by decide +kernel
theorem at39729p1 : part 39729 1 = true := by decide +kernel
theorem at39729p2 : part 39729 2 = true := by decide +kernel
theorem at39729p3 : part 39729 3 = true := by decide +kernel
theorem tested39729 : Done 39729 39730 := one (join at39729p0 at39729p1 at39729p2 at39729p3)
theorem at39730 : job kept 39730 = true := by decide +kernel
theorem tested39730 : Done 39730 39731 := one at39730
theorem at39731 : job kept 39731 = true := by decide +kernel
theorem tested39731 : Done 39731 39732 := one at39731
theorem at39732 : job kept 39732 = true := by decide +kernel
theorem tested39732 : Done 39732 39733 := one at39732
theorem at39733 : job kept 39733 = true := by decide +kernel
theorem tested39733 : Done 39733 39734 := one at39733
theorem at39734 : batch kept 39734 2 = true := by decide +kernel
theorem tested39734 : Done 39734 39736 := lane at39734
theorem at39736p0 : part 39736 0 = true := by decide +kernel
theorem at39736p1 : part 39736 1 = true := by decide +kernel
theorem at39736p2 : part 39736 2 = true := by decide +kernel
theorem at39736p3 : part 39736 3 = true := by decide +kernel
theorem tested39736 : Done 39736 39737 := one (join at39736p0 at39736p1 at39736p2 at39736p3)
theorem at39737 : job kept 39737 = true := by decide +kernel
theorem tested39737 : Done 39737 39738 := one at39737
theorem at39738 : job kept 39738 = true := by decide +kernel
theorem tested39738 : Done 39738 39739 := one at39738
theorem at39739 : job kept 39739 = true := by decide +kernel
theorem tested39739 : Done 39739 39740 := one at39739
theorem at39740 : job kept 39740 = true := by decide +kernel
theorem tested39740 : Done 39740 39741 := one at39740
theorem at39741 : job kept 39741 = true := by decide +kernel
theorem tested39741 : Done 39741 39742 := one at39741
theorem at39742 : job kept 39742 = true := by decide +kernel
theorem tested39742 : Done 39742 39743 := one at39742
theorem at39743 : job kept 39743 = true := by decide +kernel
theorem tested39743 : Done 39743 39744 := one at39743
theorem at39744 : job kept 39744 = true := by decide +kernel
theorem tested39744 : Done 39744 39745 := one at39744
theorem at39745p0 : part 39745 0 = true := by decide +kernel
theorem at39745p1 : part 39745 1 = true := by decide +kernel
theorem at39745p2 : part 39745 2 = true := by decide +kernel
theorem at39745p3 : part 39745 3 = true := by decide +kernel
theorem tested39745 : Done 39745 39746 := one (join at39745p0 at39745p1 at39745p2 at39745p3)
theorem at39746 : batch kept 39746 2 = true := by decide +kernel
theorem tested39746 : Done 39746 39748 := lane at39746
theorem at39748p0 : part 39748 0 = true := by decide +kernel
theorem at39748p1 : part 39748 1 = true := by decide +kernel
theorem at39748p2 : part 39748 2 = true := by decide +kernel
theorem at39748p3 : part 39748 3 = true := by decide +kernel
theorem tested39748 : Done 39748 39749 := one (join at39748p0 at39748p1 at39748p2 at39748p3)
theorem at39749 : job kept 39749 = true := by decide +kernel
theorem tested39749 : Done 39749 39750 := one at39749
theorem at39750 : job kept 39750 = true := by decide +kernel
theorem tested39750 : Done 39750 39751 := one at39750
theorem at39751 : job kept 39751 = true := by decide +kernel
theorem tested39751 : Done 39751 39752 := one at39751
theorem at39752 : job kept 39752 = true := by decide +kernel
theorem tested39752 : Done 39752 39753 := one at39752
theorem at39753 : job kept 39753 = true := by decide +kernel
theorem tested39753 : Done 39753 39754 := one at39753
theorem at39754p0 : part 39754 0 = true := by decide +kernel
theorem at39754p1 : part 39754 1 = true := by decide +kernel
theorem at39754p2 : part 39754 2 = true := by decide +kernel
theorem at39754p3 : part 39754 3 = true := by decide +kernel
theorem tested39754 : Done 39754 39755 := one (join at39754p0 at39754p1 at39754p2 at39754p3)
theorem at39755 : job kept 39755 = true := by decide +kernel
theorem tested39755 : Done 39755 39756 := one at39755
theorem at39756 : job kept 39756 = true := by decide +kernel
theorem tested39756 : Done 39756 39757 := one at39756
theorem at39757 : batch kept 39757 2 = true := by decide +kernel
theorem tested39757 : Done 39757 39759 := lane at39757
theorem at39759 : job kept 39759 = true := by decide +kernel
theorem tested39759 : Done 39759 39760 := one at39759
theorem at39760p0 : part 39760 0 = true := by decide +kernel
theorem at39760p1 : part 39760 1 = true := by decide +kernel
theorem at39760p2 : part 39760 2 = true := by decide +kernel
theorem at39760p3 : part 39760 3 = true := by decide +kernel
theorem tested39760 : Done 39760 39761 := one (join at39760p0 at39760p1 at39760p2 at39760p3)
theorem at39761 : job kept 39761 = true := by decide +kernel
theorem tested39761 : Done 39761 39762 := one at39761
theorem at39762 : job kept 39762 = true := by decide +kernel
theorem tested39762 : Done 39762 39763 := one at39762
theorem at39763 : job kept 39763 = true := by decide +kernel
theorem tested39763 : Done 39763 39764 := one at39763
theorem at39764 : job kept 39764 = true := by decide +kernel
theorem tested39764 : Done 39764 39765 := one at39764
theorem at39765 : job kept 39765 = true := by decide +kernel
theorem tested39765 : Done 39765 39766 := one at39765
theorem at39766p0 : part 39766 0 = true := by decide +kernel
theorem at39766p1 : part 39766 1 = true := by decide +kernel
theorem at39766p2 : part 39766 2 = true := by decide +kernel
theorem at39766p3 : part 39766 3 = true := by decide +kernel
theorem tested39766 : Done 39766 39767 := one (join at39766p0 at39766p1 at39766p2 at39766p3)
theorem at39767 : job kept 39767 = true := by decide +kernel
theorem tested39767 : Done 39767 39768 := one at39767
theorem at39768 : job kept 39768 = true := by decide +kernel
theorem tested39768 : Done 39768 39769 := one at39768
theorem at39769p0 : part 39769 0 = true := by decide +kernel
theorem at39769p1 : part 39769 1 = true := by decide +kernel
theorem at39769p2 : part 39769 2 = true := by decide +kernel
theorem at39769p3 : part 39769 3 = true := by decide +kernel
theorem tested39769 : Done 39769 39770 := one (join at39769p0 at39769p1 at39769p2 at39769p3)
theorem at39770 : batch kept 39770 2 = true := by decide +kernel
theorem tested39770 : Done 39770 39772 := lane at39770
theorem at39772 : job kept 39772 = true := by decide +kernel
theorem tested39772 : Done 39772 39773 := one at39772
theorem at39773 : job kept 39773 = true := by decide +kernel
theorem tested39773 : Done 39773 39774 := one at39773
theorem at39774 : job kept 39774 = true := by decide +kernel
theorem tested39774 : Done 39774 39775 := one at39774
theorem at39775 : job kept 39775 = true := by decide +kernel
theorem tested39775 : Done 39775 39776 := one at39775
theorem at39776 : job kept 39776 = true := by decide +kernel
theorem tested39776 : Done 39776 39777 := one at39776
theorem at39777 : job kept 39777 = true := by decide +kernel
theorem tested39777 : Done 39777 39778 := one at39777
theorem at39778 : job kept 39778 = true := by decide +kernel
theorem tested39778 : Done 39778 39779 := one at39778
theorem at39779 : job kept 39779 = true := by decide +kernel
theorem tested39779 : Done 39779 39780 := one at39779
theorem at39780p0 : part 39780 0 = true := by decide +kernel
theorem at39780p1 : part 39780 1 = true := by decide +kernel
theorem at39780p2 : part 39780 2 = true := by decide +kernel
theorem at39780p3 : part 39780 3 = true := by decide +kernel
theorem tested39780 : Done 39780 39781 := one (join at39780p0 at39780p1 at39780p2 at39780p3)
theorem at39781 : job kept 39781 = true := by decide +kernel
theorem tested39781 : Done 39781 39782 := one at39781
theorem at39782 : batch kept 39782 2 = true := by decide +kernel
theorem tested39782 : Done 39782 39784 := lane at39782
theorem at39784p0 : part 39784 0 = true := by decide +kernel
theorem at39784p1 : part 39784 1 = true := by decide +kernel
theorem at39784p2 : part 39784 2 = true := by decide +kernel
theorem at39784p3 : part 39784 3 = true := by decide +kernel
theorem tested39784 : Done 39784 39785 := one (join at39784p0 at39784p1 at39784p2 at39784p3)
theorem at39785 : job kept 39785 = true := by decide +kernel
theorem tested39785 : Done 39785 39786 := one at39785
theorem at39786 : job kept 39786 = true := by decide +kernel
theorem tested39786 : Done 39786 39787 := one at39786
theorem at39787 : job kept 39787 = true := by decide +kernel
theorem tested39787 : Done 39787 39788 := one at39787
theorem at39788 : job kept 39788 = true := by decide +kernel
theorem tested39788 : Done 39788 39789 := one at39788
theorem at39789 : job kept 39789 = true := by decide +kernel
theorem tested39789 : Done 39789 39790 := one at39789
theorem at39790p0 : part 39790 0 = true := by decide +kernel
theorem at39790p1 : part 39790 1 = true := by decide +kernel
theorem at39790p2 : part 39790 2 = true := by decide +kernel
theorem at39790p3 : part 39790 3 = true := by decide +kernel
theorem tested39790 : Done 39790 39791 := one (join at39790p0 at39790p1 at39790p2 at39790p3)
theorem at39791 : batch kept 39791 2 = true := by decide +kernel
theorem tested39791 : Done 39791 39793 := lane at39791
theorem at39793p0 : part 39793 0 = true := by decide +kernel
theorem at39793p1 : part 39793 1 = true := by decide +kernel
theorem at39793p2 : part 39793 2 = true := by decide +kernel
theorem at39793p3 : part 39793 3 = true := by decide +kernel
theorem tested39793 : Done 39793 39794 := one (join at39793p0 at39793p1 at39793p2 at39793p3)
theorem at39794 : job kept 39794 = true := by decide +kernel
theorem tested39794 : Done 39794 39795 := one at39794
theorem at39795 : job kept 39795 = true := by decide +kernel
theorem tested39795 : Done 39795 39796 := one at39795
theorem at39796p0 : part 39796 0 = true := by decide +kernel
theorem at39796p1 : part 39796 1 = true := by decide +kernel
theorem at39796p2 : part 39796 2 = true := by decide +kernel
theorem at39796p3 : part 39796 3 = true := by decide +kernel
theorem tested39796 : Done 39796 39797 := one (join at39796p0 at39796p1 at39796p2 at39796p3)
theorem at39797 : batch kept 39797 2 = true := by decide +kernel
theorem tested39797 : Done 39797 39799 := lane at39797
theorem at39799 : job kept 39799 = true := by decide +kernel
theorem tested39799 : Done 39799 39800 := one at39799
theorem at39800 : job kept 39800 = true := by decide +kernel
theorem tested39800 : Done 39800 39801 := one at39800
theorem at39801p0 : part 39801 0 = true := by decide +kernel
theorem at39801p1 : part 39801 1 = true := by decide +kernel
theorem at39801p2 : part 39801 2 = true := by decide +kernel
theorem at39801p3 : part 39801 3 = true := by decide +kernel
theorem tested39801 : Done 39801 39802 := one (join at39801p0 at39801p1 at39801p2 at39801p3)
theorem at39802 : job kept 39802 = true := by decide +kernel
theorem tested39802 : Done 39802 39803 := one at39802
theorem at39803 : job kept 39803 = true := by decide +kernel
theorem tested39803 : Done 39803 39804 := one at39803
theorem at39804p0 : part 39804 0 = true := by decide +kernel
theorem at39804p1 : part 39804 1 = true := by decide +kernel
theorem at39804p2 : part 39804 2 = true := by decide +kernel
theorem at39804p3 : part 39804 3 = true := by decide +kernel
theorem tested39804 : Done 39804 39805 := one (join at39804p0 at39804p1 at39804p2 at39804p3)
theorem at39805 : job kept 39805 = true := by decide +kernel
theorem tested39805 : Done 39805 39806 := one at39805
theorem at39806 : batch kept 39806 2 = true := by decide +kernel
theorem tested39806 : Done 39806 39808 := lane at39806
theorem at39808p0 : part 39808 0 = true := by decide +kernel
theorem at39808p1 : part 39808 1 = true := by decide +kernel
theorem at39808p2 : part 39808 2 = true := by decide +kernel
theorem at39808p3 : part 39808 3 = true := by decide +kernel
theorem tested39808 : Done 39808 39809 := one (join at39808p0 at39808p1 at39808p2 at39808p3)
theorem at39809 : job kept 39809 = true := by decide +kernel
theorem tested39809 : Done 39809 39810 := one at39809
theorem at39810 : job kept 39810 = true := by decide +kernel
theorem tested39810 : Done 39810 39811 := one at39810
theorem at39811 : job kept 39811 = true := by decide +kernel
theorem tested39811 : Done 39811 39812 := one at39811
theorem at39812 : batch kept 39812 2 = true := by decide +kernel
theorem tested39812 : Done 39812 39814 := lane at39812
theorem at39814p0 : part 39814 0 = true := by decide +kernel
theorem at39814p1 : part 39814 1 = true := by decide +kernel
theorem at39814p2 : part 39814 2 = true := by decide +kernel
theorem at39814p3 : part 39814 3 = true := by decide +kernel
theorem tested39814 : Done 39814 39815 := one (join at39814p0 at39814p1 at39814p2 at39814p3)
theorem at39815 : job kept 39815 = true := by decide +kernel
theorem tested39815 : Done 39815 39816 := one at39815
theorem at39816 : job kept 39816 = true := by decide +kernel
theorem tested39816 : Done 39816 39817 := one at39816
theorem at39817p0 : part 39817 0 = true := by decide +kernel
theorem at39817p1 : part 39817 1 = true := by decide +kernel
theorem at39817p2 : part 39817 2 = true := by decide +kernel
theorem at39817p3 : part 39817 3 = true := by decide +kernel
theorem tested39817 : Done 39817 39818 := one (join at39817p0 at39817p1 at39817p2 at39817p3)

theorem page39623 : Done 39623 39818 :=
  (pair (pair (pair (pair (pair (pair (pair tested39623 tested39624) (pair tested39625 (pair tested39626 tested39628))) (pair (pair tested39629 tested39630) (pair tested39631 (pair tested39632 tested39633)))) (pair (pair (pair tested39634 tested39635) (pair tested39636 (pair tested39637 tested39639))) (pair (pair tested39640 (pair tested39641 tested39642)) (pair tested39643 (pair tested39644 tested39646))))) (pair (pair (pair (pair tested39647 tested39649) (pair tested39650 (pair tested39651 tested39652))) (pair (pair tested39653 (pair tested39654 tested39655)) (pair tested39656 (pair tested39657 tested39658)))) (pair (pair (pair tested39659 tested39660) (pair tested39661 (pair tested39662 tested39664))) (pair (pair tested39665 (pair tested39666 tested39667)) (pair tested39668 (pair tested39669 tested39670)))))) (pair (pair (pair (pair (pair tested39671 tested39672) (pair tested39673 (pair tested39674 tested39675))) (pair (pair tested39676 (pair tested39677 tested39678)) (pair tested39679 (pair tested39680 tested39681)))) (pair (pair (pair tested39682 tested39683) (pair tested39684 (pair tested39685 tested39686))) (pair (pair tested39688 (pair tested39689 tested39690)) (pair tested39691 (pair tested39692 tested39694))))) (pair (pair (pair (pair tested39695 tested39696) (pair tested39697 (pair tested39698 tested39699))) (pair (pair tested39700 (pair tested39701 tested39703)) (pair tested39704 (pair tested39705 tested39706)))) (pair (pair (pair tested39707 tested39709) (pair tested39710 (pair tested39712 tested39713))) (pair (pair tested39714 (pair tested39715 tested39716)) (pair tested39717 (pair tested39718 tested39719))))))) (pair (pair (pair (pair (pair (pair tested39720 tested39721) (pair tested39722 (pair tested39724 tested39725))) (pair (pair tested39726 (pair tested39727 tested39728)) (pair tested39729 (pair tested39730 tested39731)))) (pair (pair (pair tested39732 tested39733) (pair tested39734 (pair tested39736 tested39737))) (pair (pair tested39738 (pair tested39739 tested39740)) (pair tested39741 (pair tested39742 tested39743))))) (pair (pair (pair (pair tested39744 tested39745) (pair tested39746 (pair tested39748 tested39749))) (pair (pair tested39750 (pair tested39751 tested39752)) (pair tested39753 (pair tested39754 tested39755)))) (pair (pair (pair tested39756 tested39757) (pair tested39759 (pair tested39760 tested39761))) (pair (pair tested39762 (pair tested39763 tested39764)) (pair tested39765 (pair tested39766 tested39767)))))) (pair (pair (pair (pair (pair tested39768 tested39769) (pair tested39770 (pair tested39772 tested39773))) (pair (pair tested39774 (pair tested39775 tested39776)) (pair tested39777 (pair tested39778 tested39779)))) (pair (pair (pair tested39780 tested39781) (pair tested39782 (pair tested39784 tested39785))) (pair (pair tested39786 (pair tested39787 tested39788)) (pair tested39789 (pair tested39790 tested39791))))) (pair (pair (pair (pair tested39793 tested39794) (pair tested39795 (pair tested39796 tested39797))) (pair (pair tested39799 (pair tested39800 tested39801)) (pair tested39802 (pair tested39803 tested39804)))) (pair (pair (pair tested39805 tested39806) (pair tested39808 (pair tested39809 tested39810))) (pair (pair tested39811 (pair tested39812 tested39814)) (pair tested39815 (pair tested39816 tested39817))))))))

end A366724.Junco
#print axioms A366724.Junco.page39623
