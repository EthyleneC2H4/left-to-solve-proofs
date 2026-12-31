import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at42605 : job kept 42605 = true := by decide +kernel
theorem tested42605 : Done 42605 42606 := one at42605
theorem at42606 : job kept 42606 = true := by decide +kernel
theorem tested42606 : Done 42606 42607 := one at42606
theorem at42607 : batch kept 42607 2 = true := by decide +kernel
theorem tested42607 : Done 42607 42609 := lane at42607
theorem at42609p0 : part 42609 0 = true := by decide +kernel
theorem at42609p1 : part 42609 1 = true := by decide +kernel
theorem at42609p2 : part 42609 2 = true := by decide +kernel
theorem at42609p3 : part 42609 3 = true := by decide +kernel
theorem tested42609 : Done 42609 42610 := one (join at42609p0 at42609p1 at42609p2 at42609p3)
theorem at42610p0 : part 42610 0 = true := by decide +kernel
theorem at42610p1 : part 42610 1 = true := by decide +kernel
theorem at42610p2 : part 42610 2 = true := by decide +kernel
theorem at42610p3 : part 42610 3 = true := by decide +kernel
theorem tested42610 : Done 42610 42611 := one (join at42610p0 at42610p1 at42610p2 at42610p3)
theorem at42611 : job kept 42611 = true := by decide +kernel
theorem tested42611 : Done 42611 42612 := one at42611
theorem at42612 : job kept 42612 = true := by decide +kernel
theorem tested42612 : Done 42612 42613 := one at42612
theorem at42613 : batch kept 42613 2 = true := by decide +kernel
theorem tested42613 : Done 42613 42615 := lane at42613
theorem at42615 : job kept 42615 = true := by decide +kernel
theorem tested42615 : Done 42615 42616 := one at42615
theorem at42616p0 : part 42616 0 = true := by decide +kernel
theorem at42616p1 : part 42616 1 = true := by decide +kernel
theorem at42616p2 : part 42616 2 = true := by decide +kernel
theorem at42616p3 : part 42616 3 = true := by decide +kernel
theorem tested42616 : Done 42616 42617 := one (join at42616p0 at42616p1 at42616p2 at42616p3)
theorem at42617 : job kept 42617 = true := by decide +kernel
theorem tested42617 : Done 42617 42618 := one at42617
theorem at42618 : job kept 42618 = true := by decide +kernel
theorem tested42618 : Done 42618 42619 := one at42618
theorem at42619 : job kept 42619 = true := by decide +kernel
theorem tested42619 : Done 42619 42620 := one at42619
theorem at42620 : job kept 42620 = true := by decide +kernel
theorem tested42620 : Done 42620 42621 := one at42620
theorem at42621 : job kept 42621 = true := by decide +kernel
theorem tested42621 : Done 42621 42622 := one at42621
theorem at42622 : job kept 42622 = true := by decide +kernel
theorem tested42622 : Done 42622 42623 := one at42622
theorem at42623 : job kept 42623 = true := by decide +kernel
theorem tested42623 : Done 42623 42624 := one at42623
theorem at42624p0 : part 42624 0 = true := by decide +kernel
theorem at42624p1 : part 42624 1 = true := by decide +kernel
theorem at42624p2 : part 42624 2 = true := by decide +kernel
theorem at42624p3 : part 42624 3 = true := by decide +kernel
theorem tested42624 : Done 42624 42625 := one (join at42624p0 at42624p1 at42624p2 at42624p3)
theorem at42625p0 : part 42625 0 = true := by decide +kernel
theorem at42625p1 : part 42625 1 = true := by decide +kernel
theorem at42625p2 : part 42625 2 = true := by decide +kernel
theorem at42625p3 : part 42625 3 = true := by decide +kernel
theorem tested42625 : Done 42625 42626 := one (join at42625p0 at42625p1 at42625p2 at42625p3)
theorem at42626 : batch kept 42626 2 = true := by decide +kernel
theorem tested42626 : Done 42626 42628 := lane at42626
theorem at42628 : job kept 42628 = true := by decide +kernel
theorem tested42628 : Done 42628 42629 := one at42628
theorem at42629 : job kept 42629 = true := by decide +kernel
theorem tested42629 : Done 42629 42630 := one at42629
theorem at42630 : job kept 42630 = true := by decide +kernel
theorem tested42630 : Done 42630 42631 := one at42630
theorem at42631 : job kept 42631 = true := by decide +kernel
theorem tested42631 : Done 42631 42632 := one at42631
theorem at42632 : job kept 42632 = true := by decide +kernel
theorem tested42632 : Done 42632 42633 := one at42632
theorem at42633 : job kept 42633 = true := by decide +kernel
theorem tested42633 : Done 42633 42634 := one at42633
theorem at42634 : job kept 42634 = true := by decide +kernel
theorem tested42634 : Done 42634 42635 := one at42634
theorem at42635 : job kept 42635 = true := by decide +kernel
theorem tested42635 : Done 42635 42636 := one at42635
theorem at42636p0 : part 42636 0 = true := by decide +kernel
theorem at42636p1 : part 42636 1 = true := by decide +kernel
theorem at42636p2 : part 42636 2 = true := by decide +kernel
theorem at42636p3 : part 42636 3 = true := by decide +kernel
theorem tested42636 : Done 42636 42637 := one (join at42636p0 at42636p1 at42636p2 at42636p3)
theorem at42637 : batch kept 42637 2 = true := by decide +kernel
theorem tested42637 : Done 42637 42639 := lane at42637
theorem at42639 : job kept 42639 = true := by decide +kernel
theorem tested42639 : Done 42639 42640 := one at42639
theorem at42640p0 : part 42640 0 = true := by decide +kernel
theorem at42640p1 : part 42640 1 = true := by decide +kernel
theorem at42640p2 : part 42640 2 = true := by decide +kernel
theorem at42640p3 : part 42640 3 = true := by decide +kernel
theorem tested42640 : Done 42640 42641 := one (join at42640p0 at42640p1 at42640p2 at42640p3)
theorem at42641 : job kept 42641 = true := by decide +kernel
theorem tested42641 : Done 42641 42642 := one at42641
theorem at42642 : job kept 42642 = true := by decide +kernel
theorem tested42642 : Done 42642 42643 := one at42642
theorem at42643 : job kept 42643 = true := by decide +kernel
theorem tested42643 : Done 42643 42644 := one at42643
theorem at42644 : job kept 42644 = true := by decide +kernel
theorem tested42644 : Done 42644 42645 := one at42644
theorem at42645 : job kept 42645 = true := by decide +kernel
theorem tested42645 : Done 42645 42646 := one at42645
theorem at42646p0 : part 42646 0 = true := by decide +kernel
theorem at42646p1 : part 42646 1 = true := by decide +kernel
theorem at42646p2 : part 42646 2 = true := by decide +kernel
theorem at42646p3 : part 42646 3 = true := by decide +kernel
theorem tested42646 : Done 42646 42647 := one (join at42646p0 at42646p1 at42646p2 at42646p3)
theorem at42647 : job kept 42647 = true := by decide +kernel
theorem tested42647 : Done 42647 42648 := one at42647
theorem at42648 : job kept 42648 = true := by decide +kernel
theorem tested42648 : Done 42648 42649 := one at42648
theorem at42649p0 : part 42649 0 = true := by decide +kernel
theorem at42649p1 : part 42649 1 = true := by decide +kernel
theorem at42649p2 : part 42649 2 = true := by decide +kernel
theorem at42649p3 : part 42649 3 = true := by decide +kernel
theorem tested42649 : Done 42649 42650 := one (join at42649p0 at42649p1 at42649p2 at42649p3)
theorem at42650 : batch kept 42650 2 = true := by decide +kernel
theorem tested42650 : Done 42650 42652 := lane at42650
theorem at42652p0 : part 42652 0 = true := by decide +kernel
theorem at42652p1 : part 42652 1 = true := by decide +kernel
theorem at42652p2 : part 42652 2 = true := by decide +kernel
theorem at42652p3 : part 42652 3 = true := by decide +kernel
theorem tested42652 : Done 42652 42653 := one (join at42652p0 at42652p1 at42652p2 at42652p3)
theorem at42653 : job kept 42653 = true := by decide +kernel
theorem tested42653 : Done 42653 42654 := one at42653
theorem at42654 : job kept 42654 = true := by decide +kernel
theorem tested42654 : Done 42654 42655 := one at42654
theorem at42655 : job kept 42655 = true := by decide +kernel
theorem tested42655 : Done 42655 42656 := one at42655
theorem at42656 : job kept 42656 = true := by decide +kernel
theorem tested42656 : Done 42656 42657 := one at42656
theorem at42657p0 : part 42657 0 = true := by decide +kernel
theorem at42657p1 : part 42657 1 = true := by decide +kernel
theorem at42657p2 : part 42657 2 = true := by decide +kernel
theorem at42657p3 : part 42657 3 = true := by decide +kernel
theorem tested42657 : Done 42657 42658 := one (join at42657p0 at42657p1 at42657p2 at42657p3)
theorem at42658 : job kept 42658 = true := by decide +kernel
theorem tested42658 : Done 42658 42659 := one at42658
theorem at42659 : job kept 42659 = true := by decide +kernel
theorem tested42659 : Done 42659 42660 := one at42659
theorem at42660p0 : part 42660 0 = true := by decide +kernel
theorem at42660p1 : part 42660 1 = true := by decide +kernel
theorem at42660p2 : part 42660 2 = true := by decide +kernel
theorem at42660p3 : part 42660 3 = true := by decide +kernel
theorem tested42660 : Done 42660 42661 := one (join at42660p0 at42660p1 at42660p2 at42660p3)
theorem at42661 : job kept 42661 = true := by decide +kernel
theorem tested42661 : Done 42661 42662 := one at42661
theorem at42662 : batch kept 42662 2 = true := by decide +kernel
theorem tested42662 : Done 42662 42664 := lane at42662
theorem at42664p0 : part 42664 0 = true := by decide +kernel
theorem at42664p1 : part 42664 1 = true := by decide +kernel
theorem at42664p2 : part 42664 2 = true := by decide +kernel
theorem at42664p3 : part 42664 3 = true := by decide +kernel
theorem tested42664 : Done 42664 42665 := one (join at42664p0 at42664p1 at42664p2 at42664p3)
theorem at42665 : job kept 42665 = true := by decide +kernel
theorem tested42665 : Done 42665 42666 := one at42665
theorem at42666p0 : part 42666 0 = true := by decide +kernel
theorem at42666p1 : part 42666 1 = true := by decide +kernel
theorem at42666p2 : part 42666 2 = true := by decide +kernel
theorem at42666p3 : part 42666 3 = true := by decide +kernel
theorem tested42666 : Done 42666 42667 := one (join at42666p0 at42666p1 at42666p2 at42666p3)
theorem at42667 : job kept 42667 = true := by decide +kernel
theorem tested42667 : Done 42667 42668 := one at42667
theorem at42668 : batch kept 42668 2 = true := by decide +kernel
theorem tested42668 : Done 42668 42670 := lane at42668
theorem at42670 : job kept 42670 = true := by decide +kernel
theorem tested42670 : Done 42670 42671 := one at42670
theorem at42671 : job kept 42671 = true := by decide +kernel
theorem tested42671 : Done 42671 42672 := one at42671
theorem at42672 : job kept 42672 = true := by decide +kernel
theorem tested42672 : Done 42672 42673 := one at42672
theorem at42673p0 : part 42673 0 = true := by decide +kernel
theorem at42673p1 : part 42673 1 = true := by decide +kernel
theorem at42673p2 : part 42673 2 = true := by decide +kernel
theorem at42673p3 : part 42673 3 = true := by decide +kernel
theorem tested42673 : Done 42673 42674 := one (join at42673p0 at42673p1 at42673p2 at42673p3)
theorem at42674 : job kept 42674 = true := by decide +kernel
theorem tested42674 : Done 42674 42675 := one at42674
theorem at42675 : job kept 42675 = true := by decide +kernel
theorem tested42675 : Done 42675 42676 := one at42675
theorem at42676p0 : part 42676 0 = true := by decide +kernel
theorem at42676p1 : part 42676 1 = true := by decide +kernel
theorem at42676p2 : part 42676 2 = true := by decide +kernel
theorem at42676p3 : part 42676 3 = true := by decide +kernel
theorem tested42676 : Done 42676 42677 := one (join at42676p0 at42676p1 at42676p2 at42676p3)
theorem at42677 : batch kept 42677 2 = true := by decide +kernel
theorem tested42677 : Done 42677 42679 := lane at42677
theorem at42679 : job kept 42679 = true := by decide +kernel
theorem tested42679 : Done 42679 42680 := one at42679
theorem at42680 : job kept 42680 = true := by decide +kernel
theorem tested42680 : Done 42680 42681 := one at42680
theorem at42681p0 : part 42681 0 = true := by decide +kernel
theorem at42681p1 : part 42681 1 = true := by decide +kernel
theorem at42681p2 : part 42681 2 = true := by decide +kernel
theorem at42681p3 : part 42681 3 = true := by decide +kernel
theorem tested42681 : Done 42681 42682 := one (join at42681p0 at42681p1 at42681p2 at42681p3)
theorem at42682 : job kept 42682 = true := by decide +kernel
theorem tested42682 : Done 42682 42683 := one at42682
theorem at42683 : job kept 42683 = true := by decide +kernel
theorem tested42683 : Done 42683 42684 := one at42683
theorem at42684 : job kept 42684 = true := by decide +kernel
theorem tested42684 : Done 42684 42685 := one at42684
theorem at42685 : job kept 42685 = true := by decide +kernel
theorem tested42685 : Done 42685 42686 := one at42685
theorem at42686 : batch kept 42686 2 = true := by decide +kernel
theorem tested42686 : Done 42686 42688 := lane at42686
theorem at42688p0 : part 42688 0 = true := by decide +kernel
theorem at42688p1 : part 42688 1 = true := by decide +kernel
theorem at42688p2 : part 42688 2 = true := by decide +kernel
theorem at42688p3 : part 42688 3 = true := by decide +kernel
theorem tested42688 : Done 42688 42689 := one (join at42688p0 at42688p1 at42688p2 at42688p3)
theorem at42689 : job kept 42689 = true := by decide +kernel
theorem tested42689 : Done 42689 42690 := one at42689
theorem at42690 : job kept 42690 = true := by decide +kernel
theorem tested42690 : Done 42690 42691 := one at42690
theorem at42691 : job kept 42691 = true := by decide +kernel
theorem tested42691 : Done 42691 42692 := one at42691
theorem at42692 : batch kept 42692 2 = true := by decide +kernel
theorem tested42692 : Done 42692 42694 := lane at42692
theorem at42694p0 : part 42694 0 = true := by decide +kernel
theorem at42694p1 : part 42694 1 = true := by decide +kernel
theorem at42694p2 : part 42694 2 = true := by decide +kernel
theorem at42694p3 : part 42694 3 = true := by decide +kernel
theorem tested42694 : Done 42694 42695 := one (join at42694p0 at42694p1 at42694p2 at42694p3)
theorem at42695 : job kept 42695 = true := by decide +kernel
theorem tested42695 : Done 42695 42696 := one at42695
theorem at42696 : job kept 42696 = true := by decide +kernel
theorem tested42696 : Done 42696 42697 := one at42696
theorem at42697p0 : part 42697 0 = true := by decide +kernel
theorem at42697p1 : part 42697 1 = true := by decide +kernel
theorem at42697p2 : part 42697 2 = true := by decide +kernel
theorem at42697p3 : part 42697 3 = true := by decide +kernel
theorem tested42697 : Done 42697 42698 := one (join at42697p0 at42697p1 at42697p2 at42697p3)
theorem at42698 : job kept 42698 = true := by decide +kernel
theorem tested42698 : Done 42698 42699 := one at42698
theorem at42699 : job kept 42699 = true := by decide +kernel
theorem tested42699 : Done 42699 42700 := one at42699
theorem at42700p0 : part 42700 0 = true := by decide +kernel
theorem at42700p1 : part 42700 1 = true := by decide +kernel
theorem at42700p2 : part 42700 2 = true := by decide +kernel
theorem at42700p3 : part 42700 3 = true := by decide +kernel
theorem tested42700 : Done 42700 42701 := one (join at42700p0 at42700p1 at42700p2 at42700p3)
theorem at42701 : job kept 42701 = true := by decide +kernel
theorem tested42701 : Done 42701 42702 := one at42701
theorem at42702 : job kept 42702 = true := by decide +kernel
theorem tested42702 : Done 42702 42703 := one at42702
theorem at42703 : job kept 42703 = true := by decide +kernel
theorem tested42703 : Done 42703 42704 := one at42703
theorem at42704 : job kept 42704 = true := by decide +kernel
theorem tested42704 : Done 42704 42705 := one at42704
theorem at42705 : job kept 42705 = true := by decide +kernel
theorem tested42705 : Done 42705 42706 := one at42705
theorem at42706p0 : part 42706 0 = true := by decide +kernel
theorem at42706p1 : part 42706 1 = true := by decide +kernel
theorem at42706p2 : part 42706 2 = true := by decide +kernel
theorem at42706p3 : part 42706 3 = true := by decide +kernel
theorem tested42706 : Done 42706 42707 := one (join at42706p0 at42706p1 at42706p2 at42706p3)
theorem at42707 : job kept 42707 = true := by decide +kernel
theorem tested42707 : Done 42707 42708 := one at42707
theorem at42708 : job kept 42708 = true := by decide +kernel
theorem tested42708 : Done 42708 42709 := one at42708
theorem at42709 : job kept 42709 = true := by decide +kernel
theorem tested42709 : Done 42709 42710 := one at42709
theorem at42710 : batch kept 42710 2 = true := by decide +kernel
theorem tested42710 : Done 42710 42712 := lane at42710
theorem at42712 : job kept 42712 = true := by decide +kernel
theorem tested42712 : Done 42712 42713 := one at42712
theorem at42713 : job kept 42713 = true := by decide +kernel
theorem tested42713 : Done 42713 42714 := one at42713
theorem at42714 : job kept 42714 = true := by decide +kernel
theorem tested42714 : Done 42714 42715 := one at42714
theorem at42715 : job kept 42715 = true := by decide +kernel
theorem tested42715 : Done 42715 42716 := one at42715
theorem at42716 : job kept 42716 = true := by decide +kernel
theorem tested42716 : Done 42716 42717 := one at42716
theorem at42717 : job kept 42717 = true := by decide +kernel
theorem tested42717 : Done 42717 42718 := one at42717
theorem at42718 : job kept 42718 = true := by decide +kernel
theorem tested42718 : Done 42718 42719 := one at42718
theorem at42719 : job kept 42719 = true := by decide +kernel
theorem tested42719 : Done 42719 42720 := one at42719
theorem at42720p0 : part 42720 0 = true := by decide +kernel
theorem at42720p1 : part 42720 1 = true := by decide +kernel
theorem at42720p2 : part 42720 2 = true := by decide +kernel
theorem at42720p3 : part 42720 3 = true := by decide +kernel
theorem tested42720 : Done 42720 42721 := one (join at42720p0 at42720p1 at42720p2 at42720p3)
theorem at42721p0 : part 42721 0 = true := by decide +kernel
theorem at42721p1 : part 42721 1 = true := by decide +kernel
theorem at42721p2 : part 42721 2 = true := by decide +kernel
theorem at42721p3 : part 42721 3 = true := by decide +kernel
theorem tested42721 : Done 42721 42722 := one (join at42721p0 at42721p1 at42721p2 at42721p3)
theorem at42722 : batch kept 42722 2 = true := by decide +kernel
theorem tested42722 : Done 42722 42724 := lane at42722
theorem at42724p0 : part 42724 0 = true := by decide +kernel
theorem at42724p1 : part 42724 1 = true := by decide +kernel
theorem at42724p2 : part 42724 2 = true := by decide +kernel
theorem at42724p3 : part 42724 3 = true := by decide +kernel
theorem tested42724 : Done 42724 42725 := one (join at42724p0 at42724p1 at42724p2 at42724p3)
theorem at42725 : job kept 42725 = true := by decide +kernel
theorem tested42725 : Done 42725 42726 := one at42725
theorem at42726 : job kept 42726 = true := by decide +kernel
theorem tested42726 : Done 42726 42727 := one at42726
theorem at42727 : job kept 42727 = true := by decide +kernel
theorem tested42727 : Done 42727 42728 := one at42727
theorem at42728 : job kept 42728 = true := by decide +kernel
theorem tested42728 : Done 42728 42729 := one at42728
theorem at42729p0 : part 42729 0 = true := by decide +kernel
theorem at42729p1 : part 42729 1 = true := by decide +kernel
theorem at42729p2 : part 42729 2 = true := by decide +kernel
theorem at42729p3 : part 42729 3 = true := by decide +kernel
theorem tested42729 : Done 42729 42730 := one (join at42729p0 at42729p1 at42729p2 at42729p3)
theorem at42730p0 : part 42730 0 = true := by decide +kernel
theorem at42730p1 : part 42730 1 = true := by decide +kernel
theorem at42730p2 : part 42730 2 = true := by decide +kernel
theorem at42730p3 : part 42730 3 = true := by decide +kernel
theorem tested42730 : Done 42730 42731 := one (join at42730p0 at42730p1 at42730p2 at42730p3)
theorem at42731 : batch kept 42731 2 = true := by decide +kernel
theorem tested42731 : Done 42731 42733 := lane at42731
theorem at42733 : job kept 42733 = true := by decide +kernel
theorem tested42733 : Done 42733 42734 := one at42733
theorem at42734 : batch kept 42734 2 = true := by decide +kernel
theorem tested42734 : Done 42734 42736 := lane at42734
theorem at42736p0 : part 42736 0 = true := by decide +kernel
theorem at42736p1 : part 42736 1 = true := by decide +kernel
theorem at42736p2 : part 42736 2 = true := by decide +kernel
theorem at42736p3 : part 42736 3 = true := by decide +kernel
theorem tested42736 : Done 42736 42737 := one (join at42736p0 at42736p1 at42736p2 at42736p3)
theorem at42737 : job kept 42737 = true := by decide +kernel
theorem tested42737 : Done 42737 42738 := one at42737
theorem at42738 : job kept 42738 = true := by decide +kernel
theorem tested42738 : Done 42738 42739 := one at42738
theorem at42739 : job kept 42739 = true := by decide +kernel
theorem tested42739 : Done 42739 42740 := one at42739
theorem at42740 : job kept 42740 = true := by decide +kernel
theorem tested42740 : Done 42740 42741 := one at42740
theorem at42741 : job kept 42741 = true := by decide +kernel
theorem tested42741 : Done 42741 42742 := one at42741
theorem at42742 : job kept 42742 = true := by decide +kernel
theorem tested42742 : Done 42742 42743 := one at42742
theorem at42743 : job kept 42743 = true := by decide +kernel
theorem tested42743 : Done 42743 42744 := one at42743
theorem at42744p0 : part 42744 0 = true := by decide +kernel
theorem at42744p1 : part 42744 1 = true := by decide +kernel
theorem at42744p2 : part 42744 2 = true := by decide +kernel
theorem at42744p3 : part 42744 3 = true := by decide +kernel
theorem tested42744 : Done 42744 42745 := one (join at42744p0 at42744p1 at42744p2 at42744p3)
theorem at42745p0 : part 42745 0 = true := by decide +kernel
theorem at42745p1 : part 42745 1 = true := by decide +kernel
theorem at42745p2 : part 42745 2 = true := by decide +kernel
theorem at42745p3 : part 42745 3 = true := by decide +kernel
theorem tested42745 : Done 42745 42746 := one (join at42745p0 at42745p1 at42745p2 at42745p3)
theorem at42746 : batch kept 42746 2 = true := by decide +kernel
theorem tested42746 : Done 42746 42748 := lane at42746
theorem at42748p0 : part 42748 0 = true := by decide +kernel
theorem at42748p1 : part 42748 1 = true := by decide +kernel
theorem at42748p2 : part 42748 2 = true := by decide +kernel
theorem at42748p3 : part 42748 3 = true := by decide +kernel
theorem tested42748 : Done 42748 42749 := one (join at42748p0 at42748p1 at42748p2 at42748p3)
theorem at42749 : job kept 42749 = true := by decide +kernel
theorem tested42749 : Done 42749 42750 := one at42749
theorem at42750 : job kept 42750 = true := by decide +kernel
theorem tested42750 : Done 42750 42751 := one at42750
theorem at42751 : job kept 42751 = true := by decide +kernel
theorem tested42751 : Done 42751 42752 := one at42751
theorem at42752 : job kept 42752 = true := by decide +kernel
theorem tested42752 : Done 42752 42753 := one at42752
theorem at42753 : job kept 42753 = true := by decide +kernel
theorem tested42753 : Done 42753 42754 := one at42753
theorem at42754 : job kept 42754 = true := by decide +kernel
theorem tested42754 : Done 42754 42755 := one at42754
theorem at42755 : job kept 42755 = true := by decide +kernel
theorem tested42755 : Done 42755 42756 := one at42755
theorem at42756p0 : part 42756 0 = true := by decide +kernel
theorem at42756p1 : part 42756 1 = true := by decide +kernel
theorem at42756p2 : part 42756 2 = true := by decide +kernel
theorem at42756p3 : part 42756 3 = true := by decide +kernel
theorem tested42756 : Done 42756 42757 := one (join at42756p0 at42756p1 at42756p2 at42756p3)
theorem at42757 : job kept 42757 = true := by decide +kernel
theorem tested42757 : Done 42757 42758 := one at42757
theorem at42758 : batch kept 42758 2 = true := by decide +kernel
theorem tested42758 : Done 42758 42760 := lane at42758
theorem at42760p0 : part 42760 0 = true := by decide +kernel
theorem at42760p1 : part 42760 1 = true := by decide +kernel
theorem at42760p2 : part 42760 2 = true := by decide +kernel
theorem at42760p3 : part 42760 3 = true := by decide +kernel
theorem tested42760 : Done 42760 42761 := one (join at42760p0 at42760p1 at42760p2 at42760p3)
theorem at42761 : job kept 42761 = true := by decide +kernel
theorem tested42761 : Done 42761 42762 := one at42761
theorem at42762 : job kept 42762 = true := by decide +kernel
theorem tested42762 : Done 42762 42763 := one at42762
theorem at42763 : job kept 42763 = true := by decide +kernel
theorem tested42763 : Done 42763 42764 := one at42763
theorem at42764 : job kept 42764 = true := by decide +kernel
theorem tested42764 : Done 42764 42765 := one at42764
theorem at42765 : job kept 42765 = true := by decide +kernel
theorem tested42765 : Done 42765 42766 := one at42765
theorem at42766 : job kept 42766 = true := by decide +kernel
theorem tested42766 : Done 42766 42767 := one at42766
theorem at42767 : batch kept 42767 2 = true := by decide +kernel
theorem tested42767 : Done 42767 42769 := lane at42767
theorem at42769p0 : part 42769 0 = true := by decide +kernel
theorem at42769p1 : part 42769 1 = true := by decide +kernel
theorem at42769p2 : part 42769 2 = true := by decide +kernel
theorem at42769p3 : part 42769 3 = true := by decide +kernel
theorem tested42769 : Done 42769 42770 := one (join at42769p0 at42769p1 at42769p2 at42769p3)
theorem at42770 : job kept 42770 = true := by decide +kernel
theorem tested42770 : Done 42770 42771 := one at42770
theorem at42771 : job kept 42771 = true := by decide +kernel
theorem tested42771 : Done 42771 42772 := one at42771
theorem at42772p0 : part 42772 0 = true := by decide +kernel
theorem at42772p1 : part 42772 1 = true := by decide +kernel
theorem at42772p2 : part 42772 2 = true := by decide +kernel
theorem at42772p3 : part 42772 3 = true := by decide +kernel
theorem tested42772 : Done 42772 42773 := one (join at42772p0 at42772p1 at42772p2 at42772p3)
theorem at42773 : job kept 42773 = true := by decide +kernel
theorem tested42773 : Done 42773 42774 := one at42773
theorem at42774 : job kept 42774 = true := by decide +kernel
theorem tested42774 : Done 42774 42775 := one at42774
theorem at42775 : job kept 42775 = true := by decide +kernel
theorem tested42775 : Done 42775 42776 := one at42775
theorem at42776 : job kept 42776 = true := by decide +kernel
theorem tested42776 : Done 42776 42777 := one at42776
theorem at42777 : job kept 42777 = true := by decide +kernel
theorem tested42777 : Done 42777 42778 := one at42777
theorem at42778 : job kept 42778 = true := by decide +kernel
theorem tested42778 : Done 42778 42779 := one at42778
theorem at42779 : job kept 42779 = true := by decide +kernel
theorem tested42779 : Done 42779 42780 := one at42779
theorem at42780 : job kept 42780 = true := by decide +kernel
theorem tested42780 : Done 42780 42781 := one at42780
theorem at42781 : job kept 42781 = true := by decide +kernel
theorem tested42781 : Done 42781 42782 := one at42781
theorem at42782 : batch kept 42782 2 = true := by decide +kernel
theorem tested42782 : Done 42782 42784 := lane at42782
theorem at42784p0 : part 42784 0 = true := by decide +kernel
theorem at42784p1 : part 42784 1 = true := by decide +kernel
theorem at42784p2 : part 42784 2 = true := by decide +kernel
theorem at42784p3 : part 42784 3 = true := by decide +kernel
theorem tested42784 : Done 42784 42785 := one (join at42784p0 at42784p1 at42784p2 at42784p3)
theorem at42785 : job kept 42785 = true := by decide +kernel
theorem tested42785 : Done 42785 42786 := one at42785
theorem at42786 : job kept 42786 = true := by decide +kernel
theorem tested42786 : Done 42786 42787 := one at42786
theorem at42787 : batch kept 42787 2 = true := by decide +kernel
theorem tested42787 : Done 42787 42789 := lane at42787
theorem at42789 : job kept 42789 = true := by decide +kernel
theorem tested42789 : Done 42789 42790 := one at42789
theorem at42790p0 : part 42790 0 = true := by decide +kernel
theorem at42790p1 : part 42790 1 = true := by decide +kernel
theorem at42790p2 : part 42790 2 = true := by decide +kernel
theorem at42790p3 : part 42790 3 = true := by decide +kernel
theorem tested42790 : Done 42790 42791 := one (join at42790p0 at42790p1 at42790p2 at42790p3)
theorem at42791 : job kept 42791 = true := by decide +kernel
theorem tested42791 : Done 42791 42792 := one at42791
theorem at42792 : job kept 42792 = true := by decide +kernel
theorem tested42792 : Done 42792 42793 := one at42792
theorem at42793p0 : part 42793 0 = true := by decide +kernel
theorem at42793p1 : part 42793 1 = true := by decide +kernel
theorem at42793p2 : part 42793 2 = true := by decide +kernel
theorem at42793p3 : part 42793 3 = true := by decide +kernel
theorem tested42793 : Done 42793 42794 := one (join at42793p0 at42793p1 at42793p2 at42793p3)
theorem at42794 : batch kept 42794 2 = true := by decide +kernel
theorem tested42794 : Done 42794 42796 := lane at42794
theorem at42796p0 : part 42796 0 = true := by decide +kernel
theorem at42796p1 : part 42796 1 = true := by decide +kernel
theorem at42796p2 : part 42796 2 = true := by decide +kernel
theorem at42796p3 : part 42796 3 = true := by decide +kernel
theorem tested42796 : Done 42796 42797 := one (join at42796p0 at42796p1 at42796p2 at42796p3)
theorem at42797 : batch kept 42797 2 = true := by decide +kernel
theorem tested42797 : Done 42797 42799 := lane at42797
theorem at42799 : job kept 42799 = true := by decide +kernel
theorem tested42799 : Done 42799 42800 := one at42799
theorem at42800 : job kept 42800 = true := by decide +kernel
theorem tested42800 : Done 42800 42801 := one at42800
theorem at42801p0 : part 42801 0 = true := by decide +kernel
theorem at42801p1 : part 42801 1 = true := by decide +kernel
theorem at42801p2 : part 42801 2 = true := by decide +kernel
theorem at42801p3 : part 42801 3 = true := by decide +kernel
theorem tested42801 : Done 42801 42802 := one (join at42801p0 at42801p1 at42801p2 at42801p3)
theorem at42802 : job kept 42802 = true := by decide +kernel
theorem tested42802 : Done 42802 42803 := one at42802
theorem at42803 : job kept 42803 = true := by decide +kernel
theorem tested42803 : Done 42803 42804 := one at42803
theorem at42804p0 : part 42804 0 = true := by decide +kernel
theorem at42804p1 : part 42804 1 = true := by decide +kernel
theorem at42804p2 : part 42804 2 = true := by decide +kernel
theorem at42804p3 : part 42804 3 = true := by decide +kernel
theorem tested42804 : Done 42804 42805 := one (join at42804p0 at42804p1 at42804p2 at42804p3)
theorem at42805 : job kept 42805 = true := by decide +kernel
theorem tested42805 : Done 42805 42806 := one at42805
theorem at42806 : batch kept 42806 2 = true := by decide +kernel
theorem tested42806 : Done 42806 42808 := lane at42806
theorem at42808 : job kept 42808 = true := by decide +kernel
theorem tested42808 : Done 42808 42809 := one at42808
theorem at42809 : job kept 42809 = true := by decide +kernel
theorem tested42809 : Done 42809 42810 := one at42809

theorem page42605 : Done 42605 42810 :=
  (pair (pair (pair (pair (pair (pair (pair tested42605 tested42606) (pair tested42607 (pair tested42609 tested42610))) (pair (pair tested42611 (pair tested42612 tested42613)) (pair tested42615 (pair tested42616 tested42617)))) (pair (pair (pair tested42618 tested42619) (pair tested42620 (pair tested42621 tested42622))) (pair (pair tested42623 (pair tested42624 tested42625)) (pair tested42626 (pair tested42628 tested42629))))) (pair (pair (pair (pair tested42630 tested42631) (pair tested42632 (pair tested42633 tested42634))) (pair (pair tested42635 (pair tested42636 tested42637)) (pair tested42639 (pair tested42640 tested42641)))) (pair (pair (pair tested42642 (pair tested42643 tested42644)) (pair tested42645 (pair tested42646 tested42647))) (pair (pair tested42648 (pair tested42649 tested42650)) (pair tested42652 (pair tested42653 tested42654)))))) (pair (pair (pair (pair (pair tested42655 tested42656) (pair tested42657 (pair tested42658 tested42659))) (pair (pair tested42660 (pair tested42661 tested42662)) (pair tested42664 (pair tested42665 tested42666)))) (pair (pair (pair tested42667 (pair tested42668 tested42670)) (pair tested42671 (pair tested42672 tested42673))) (pair (pair tested42674 (pair tested42675 tested42676)) (pair tested42677 (pair tested42679 tested42680))))) (pair (pair (pair (pair tested42681 tested42682) (pair tested42683 (pair tested42684 tested42685))) (pair (pair tested42686 (pair tested42688 tested42689)) (pair tested42690 (pair tested42691 tested42692)))) (pair (pair (pair tested42694 (pair tested42695 tested42696)) (pair tested42697 (pair tested42698 tested42699))) (pair (pair tested42700 (pair tested42701 tested42702)) (pair tested42703 (pair tested42704 tested42705))))))) (pair (pair (pair (pair (pair (pair tested42706 tested42707) (pair tested42708 (pair tested42709 tested42710))) (pair (pair tested42712 (pair tested42713 tested42714)) (pair tested42715 (pair tested42716 tested42717)))) (pair (pair (pair tested42718 (pair tested42719 tested42720)) (pair tested42721 (pair tested42722 tested42724))) (pair (pair tested42725 (pair tested42726 tested42727)) (pair tested42728 (pair tested42729 tested42730))))) (pair (pair (pair (pair tested42731 tested42733) (pair tested42734 (pair tested42736 tested42737))) (pair (pair tested42738 (pair tested42739 tested42740)) (pair tested42741 (pair tested42742 tested42743)))) (pair (pair (pair tested42744 (pair tested42745 tested42746)) (pair tested42748 (pair tested42749 tested42750))) (pair (pair tested42751 (pair tested42752 tested42753)) (pair tested42754 (pair tested42755 tested42756)))))) (pair (pair (pair (pair (pair tested42757 tested42758) (pair tested42760 (pair tested42761 tested42762))) (pair (pair tested42763 (pair tested42764 tested42765)) (pair tested42766 (pair tested42767 tested42769)))) (pair (pair (pair tested42770 (pair tested42771 tested42772)) (pair tested42773 (pair tested42774 tested42775))) (pair (pair tested42776 (pair tested42777 tested42778)) (pair tested42779 (pair tested42780 tested42781))))) (pair (pair (pair (pair tested42782 tested42784) (pair tested42785 (pair tested42786 tested42787))) (pair (pair tested42789 (pair tested42790 tested42791)) (pair tested42792 (pair tested42793 tested42794)))) (pair (pair (pair tested42796 (pair tested42797 tested42799)) (pair tested42800 (pair tested42801 tested42802))) (pair (pair tested42803 (pair tested42804 tested42805)) (pair tested42806 (pair tested42808 tested42809))))))))

end A366724.Junco
#print axioms A366724.Junco.page42605
