import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at32618 : job kept 32618 = true := by decide +kernel
theorem tested32618 : Done 32618 32619 := one at32618
theorem at32619 : job kept 32619 = true := by decide +kernel
theorem tested32619 : Done 32619 32620 := one at32619
theorem at32620p0 : part 32620 0 = true := by decide +kernel
theorem at32620p1 : part 32620 1 = true := by decide +kernel
theorem at32620p2 : part 32620 2 = true := by decide +kernel
theorem at32620p3 : part 32620 3 = true := by decide +kernel
theorem tested32620 : Done 32620 32621 := one (join at32620p0 at32620p1 at32620p2 at32620p3)
theorem at32621 : job kept 32621 = true := by decide +kernel
theorem tested32621 : Done 32621 32622 := one at32621
theorem at32622 : job kept 32622 = true := by decide +kernel
theorem tested32622 : Done 32622 32623 := one at32622
theorem at32623 : job kept 32623 = true := by decide +kernel
theorem tested32623 : Done 32623 32624 := one at32623
theorem at32624 : job kept 32624 = true := by decide +kernel
theorem tested32624 : Done 32624 32625 := one at32624
theorem at32625 : job kept 32625 = true := by decide +kernel
theorem tested32625 : Done 32625 32626 := one at32625
theorem at32626p0 : part 32626 0 = true := by decide +kernel
theorem at32626p1 : part 32626 1 = true := by decide +kernel
theorem at32626p2 : part 32626 2 = true := by decide +kernel
theorem at32626p3 : part 32626 3 = true := by decide +kernel
theorem tested32626 : Done 32626 32627 := one (join at32626p0 at32626p1 at32626p2 at32626p3)
theorem at32627 : job kept 32627 = true := by decide +kernel
theorem tested32627 : Done 32627 32628 := one at32627
theorem at32628 : job kept 32628 = true := by decide +kernel
theorem tested32628 : Done 32628 32629 := one at32628
theorem at32629 : job kept 32629 = true := by decide +kernel
theorem tested32629 : Done 32629 32630 := one at32629
theorem at32630 : job kept 32630 = true := by decide +kernel
theorem tested32630 : Done 32630 32631 := one at32630
theorem at32631 : job kept 32631 = true := by decide +kernel
theorem tested32631 : Done 32631 32632 := one at32631
theorem at32632 : job kept 32632 = true := by decide +kernel
theorem tested32632 : Done 32632 32633 := one at32632
theorem at32633 : job kept 32633 = true := by decide +kernel
theorem tested32633 : Done 32633 32634 := one at32633
theorem at32634 : job kept 32634 = true := by decide +kernel
theorem tested32634 : Done 32634 32635 := one at32634
theorem at32635 : job kept 32635 = true := by decide +kernel
theorem tested32635 : Done 32635 32636 := one at32635
theorem at32636 : job kept 32636 = true := by decide +kernel
theorem tested32636 : Done 32636 32637 := one at32636
theorem at32637 : job kept 32637 = true := by decide +kernel
theorem tested32637 : Done 32637 32638 := one at32637
theorem at32638 : job kept 32638 = true := by decide +kernel
theorem tested32638 : Done 32638 32639 := one at32638
theorem at32639 : job kept 32639 = true := by decide +kernel
theorem tested32639 : Done 32639 32640 := one at32639
theorem at32640p0 : part 32640 0 = true := by decide +kernel
theorem at32640p1 : part 32640 1 = true := by decide +kernel
theorem at32640p2 : part 32640 2 = true := by decide +kernel
theorem at32640p3 : part 32640 3 = true := by decide +kernel
theorem tested32640 : Done 32640 32641 := one (join at32640p0 at32640p1 at32640p2 at32640p3)
theorem at32641p0 : part 32641 0 = true := by decide +kernel
theorem at32641p1 : part 32641 1 = true := by decide +kernel
theorem at32641p2 : part 32641 2 = true := by decide +kernel
theorem at32641p3 : part 32641 3 = true := by decide +kernel
theorem tested32641 : Done 32641 32642 := one (join at32641p0 at32641p1 at32641p2 at32641p3)
theorem at32642 : batch kept 32642 2 = true := by decide +kernel
theorem tested32642 : Done 32642 32644 := lane at32642
theorem at32644p0 : part 32644 0 = true := by decide +kernel
theorem at32644p1 : part 32644 1 = true := by decide +kernel
theorem at32644p2 : part 32644 2 = true := by decide +kernel
theorem at32644p3 : part 32644 3 = true := by decide +kernel
theorem tested32644 : Done 32644 32645 := one (join at32644p0 at32644p1 at32644p2 at32644p3)
theorem at32645 : job kept 32645 = true := by decide +kernel
theorem tested32645 : Done 32645 32646 := one at32645
theorem at32646 : job kept 32646 = true := by decide +kernel
theorem tested32646 : Done 32646 32647 := one at32646
theorem at32647 : job kept 32647 = true := by decide +kernel
theorem tested32647 : Done 32647 32648 := one at32647
theorem at32648 : job kept 32648 = true := by decide +kernel
theorem tested32648 : Done 32648 32649 := one at32648
theorem at32649p0 : part 32649 0 = true := by decide +kernel
theorem at32649p1 : part 32649 1 = true := by decide +kernel
theorem at32649p2 : part 32649 2 = true := by decide +kernel
theorem at32649p3 : part 32649 3 = true := by decide +kernel
theorem tested32649 : Done 32649 32650 := one (join at32649p0 at32649p1 at32649p2 at32649p3)
theorem at32650p0 : part 32650 0 = true := by decide +kernel
theorem at32650p1 : part 32650 1 = true := by decide +kernel
theorem at32650p2 : part 32650 2 = true := by decide +kernel
theorem at32650p3 : part 32650 3 = true := by decide +kernel
theorem tested32650 : Done 32650 32651 := one (join at32650p0 at32650p1 at32650p2 at32650p3)
theorem at32651 : job kept 32651 = true := by decide +kernel
theorem tested32651 : Done 32651 32652 := one at32651
theorem at32652 : job kept 32652 = true := by decide +kernel
theorem tested32652 : Done 32652 32653 := one at32652
theorem at32653 : job kept 32653 = true := by decide +kernel
theorem tested32653 : Done 32653 32654 := one at32653
theorem at32654 : job kept 32654 = true := by decide +kernel
theorem tested32654 : Done 32654 32655 := one at32654
theorem at32655 : job kept 32655 = true := by decide +kernel
theorem tested32655 : Done 32655 32656 := one at32655
theorem at32656p0 : part 32656 0 = true := by decide +kernel
theorem at32656p1 : part 32656 1 = true := by decide +kernel
theorem at32656p2 : part 32656 2 = true := by decide +kernel
theorem at32656p3 : part 32656 3 = true := by decide +kernel
theorem tested32656 : Done 32656 32657 := one (join at32656p0 at32656p1 at32656p2 at32656p3)
theorem at32657 : job kept 32657 = true := by decide +kernel
theorem tested32657 : Done 32657 32658 := one at32657
theorem at32658 : job kept 32658 = true := by decide +kernel
theorem tested32658 : Done 32658 32659 := one at32658
theorem at32659 : job kept 32659 = true := by decide +kernel
theorem tested32659 : Done 32659 32660 := one at32659
theorem at32660 : job kept 32660 = true := by decide +kernel
theorem tested32660 : Done 32660 32661 := one at32660
theorem at32661 : job kept 32661 = true := by decide +kernel
theorem tested32661 : Done 32661 32662 := one at32661
theorem at32662 : job kept 32662 = true := by decide +kernel
theorem tested32662 : Done 32662 32663 := one at32662
theorem at32663 : job kept 32663 = true := by decide +kernel
theorem tested32663 : Done 32663 32664 := one at32663
theorem at32664p0 : part 32664 0 = true := by decide +kernel
theorem at32664p1 : part 32664 1 = true := by decide +kernel
theorem at32664p2 : part 32664 2 = true := by decide +kernel
theorem at32664p3 : part 32664 3 = true := by decide +kernel
theorem tested32664 : Done 32664 32665 := one (join at32664p0 at32664p1 at32664p2 at32664p3)
theorem at32665p0 : part 32665 0 = true := by decide +kernel
theorem at32665p1 : part 32665 1 = true := by decide +kernel
theorem at32665p2 : part 32665 2 = true := by decide +kernel
theorem at32665p3 : part 32665 3 = true := by decide +kernel
theorem tested32665 : Done 32665 32666 := one (join at32665p0 at32665p1 at32665p2 at32665p3)
theorem at32666 : batch kept 32666 2 = true := by decide +kernel
theorem tested32666 : Done 32666 32668 := lane at32666
theorem at32668p0 : part 32668 0 = true := by decide +kernel
theorem at32668p1 : part 32668 1 = true := by decide +kernel
theorem at32668p2 : part 32668 2 = true := by decide +kernel
theorem at32668p3 : part 32668 3 = true := by decide +kernel
theorem tested32668 : Done 32668 32669 := one (join at32668p0 at32668p1 at32668p2 at32668p3)
theorem at32669 : job kept 32669 = true := by decide +kernel
theorem tested32669 : Done 32669 32670 := one at32669
theorem at32670 : job kept 32670 = true := by decide +kernel
theorem tested32670 : Done 32670 32671 := one at32670
theorem at32671 : job kept 32671 = true := by decide +kernel
theorem tested32671 : Done 32671 32672 := one at32671
theorem at32672 : job kept 32672 = true := by decide +kernel
theorem tested32672 : Done 32672 32673 := one at32672
theorem at32673 : job kept 32673 = true := by decide +kernel
theorem tested32673 : Done 32673 32674 := one at32673
theorem at32674p0 : part 32674 0 = true := by decide +kernel
theorem at32674p1 : part 32674 1 = true := by decide +kernel
theorem at32674p2 : part 32674 2 = true := by decide +kernel
theorem at32674p3 : part 32674 3 = true := by decide +kernel
theorem tested32674 : Done 32674 32675 := one (join at32674p0 at32674p1 at32674p2 at32674p3)
theorem at32675 : job kept 32675 = true := by decide +kernel
theorem tested32675 : Done 32675 32676 := one at32675
theorem at32676p0 : part 32676 0 = true := by decide +kernel
theorem at32676p1 : part 32676 1 = true := by decide +kernel
theorem at32676p2 : part 32676 2 = true := by decide +kernel
theorem at32676p3 : part 32676 3 = true := by decide +kernel
theorem tested32676 : Done 32676 32677 := one (join at32676p0 at32676p1 at32676p2 at32676p3)
theorem at32677 : job kept 32677 = true := by decide +kernel
theorem tested32677 : Done 32677 32678 := one at32677
theorem at32678 : batch kept 32678 2 = true := by decide +kernel
theorem tested32678 : Done 32678 32680 := lane at32678
theorem at32680p0 : part 32680 0 = true := by decide +kernel
theorem at32680p1 : part 32680 1 = true := by decide +kernel
theorem at32680p2 : part 32680 2 = true := by decide +kernel
theorem at32680p3 : part 32680 3 = true := by decide +kernel
theorem tested32680 : Done 32680 32681 := one (join at32680p0 at32680p1 at32680p2 at32680p3)
theorem at32681 : job kept 32681 = true := by decide +kernel
theorem tested32681 : Done 32681 32682 := one at32681
theorem at32682 : job kept 32682 = true := by decide +kernel
theorem tested32682 : Done 32682 32683 := one at32682
theorem at32683 : job kept 32683 = true := by decide +kernel
theorem tested32683 : Done 32683 32684 := one at32683
theorem at32684 : job kept 32684 = true := by decide +kernel
theorem tested32684 : Done 32684 32685 := one at32684
theorem at32685 : job kept 32685 = true := by decide +kernel
theorem tested32685 : Done 32685 32686 := one at32685
theorem at32686p0 : part 32686 0 = true := by decide +kernel
theorem at32686p1 : part 32686 1 = true := by decide +kernel
theorem at32686p2 : part 32686 2 = true := by decide +kernel
theorem at32686p3 : part 32686 3 = true := by decide +kernel
theorem tested32686 : Done 32686 32687 := one (join at32686p0 at32686p1 at32686p2 at32686p3)
theorem at32687 : batch kept 32687 2 = true := by decide +kernel
theorem tested32687 : Done 32687 32689 := lane at32687
theorem at32689p0 : part 32689 0 = true := by decide +kernel
theorem at32689p1 : part 32689 1 = true := by decide +kernel
theorem at32689p2 : part 32689 2 = true := by decide +kernel
theorem at32689p3 : part 32689 3 = true := by decide +kernel
theorem tested32689 : Done 32689 32690 := one (join at32689p0 at32689p1 at32689p2 at32689p3)
theorem at32690 : job kept 32690 = true := by decide +kernel
theorem tested32690 : Done 32690 32691 := one at32690
theorem at32691 : job kept 32691 = true := by decide +kernel
theorem tested32691 : Done 32691 32692 := one at32691
theorem at32692p0 : part 32692 0 = true := by decide +kernel
theorem at32692p1 : part 32692 1 = true := by decide +kernel
theorem at32692p2 : part 32692 2 = true := by decide +kernel
theorem at32692p3 : part 32692 3 = true := by decide +kernel
theorem tested32692 : Done 32692 32693 := one (join at32692p0 at32692p1 at32692p2 at32692p3)
theorem at32693 : job kept 32693 = true := by decide +kernel
theorem tested32693 : Done 32693 32694 := one at32693
theorem at32694 : job kept 32694 = true := by decide +kernel
theorem tested32694 : Done 32694 32695 := one at32694
theorem at32695 : job kept 32695 = true := by decide +kernel
theorem tested32695 : Done 32695 32696 := one at32695
theorem at32696 : job kept 32696 = true := by decide +kernel
theorem tested32696 : Done 32696 32697 := one at32696
theorem at32697 : job kept 32697 = true := by decide +kernel
theorem tested32697 : Done 32697 32698 := one at32697
theorem at32698 : job kept 32698 = true := by decide +kernel
theorem tested32698 : Done 32698 32699 := one at32698
theorem at32699 : job kept 32699 = true := by decide +kernel
theorem tested32699 : Done 32699 32700 := one at32699
theorem at32700 : job kept 32700 = true := by decide +kernel
theorem tested32700 : Done 32700 32701 := one at32700
theorem at32701 : job kept 32701 = true := by decide +kernel
theorem tested32701 : Done 32701 32702 := one at32701
theorem at32702 : batch kept 32702 2 = true := by decide +kernel
theorem tested32702 : Done 32702 32704 := lane at32702
theorem at32704p0 : part 32704 0 = true := by decide +kernel
theorem at32704p1 : part 32704 1 = true := by decide +kernel
theorem at32704p2 : part 32704 2 = true := by decide +kernel
theorem at32704p3 : part 32704 3 = true := by decide +kernel
theorem tested32704 : Done 32704 32705 := one (join at32704p0 at32704p1 at32704p2 at32704p3)
theorem at32705 : job kept 32705 = true := by decide +kernel
theorem tested32705 : Done 32705 32706 := one at32705
theorem at32706 : job kept 32706 = true := by decide +kernel
theorem tested32706 : Done 32706 32707 := one at32706
theorem at32707 : batch kept 32707 2 = true := by decide +kernel
theorem tested32707 : Done 32707 32709 := lane at32707
theorem at32709 : job kept 32709 = true := by decide +kernel
theorem tested32709 : Done 32709 32710 := one at32709
theorem at32710p0 : part 32710 0 = true := by decide +kernel
theorem at32710p1 : part 32710 1 = true := by decide +kernel
theorem at32710p2 : part 32710 2 = true := by decide +kernel
theorem at32710p3 : part 32710 3 = true := by decide +kernel
theorem tested32710 : Done 32710 32711 := one (join at32710p0 at32710p1 at32710p2 at32710p3)
theorem at32711 : job kept 32711 = true := by decide +kernel
theorem tested32711 : Done 32711 32712 := one at32711
theorem at32712 : job kept 32712 = true := by decide +kernel
theorem tested32712 : Done 32712 32713 := one at32712
theorem at32713p0 : part 32713 0 = true := by decide +kernel
theorem at32713p1 : part 32713 1 = true := by decide +kernel
theorem at32713p2 : part 32713 2 = true := by decide +kernel
theorem at32713p3 : part 32713 3 = true := by decide +kernel
theorem tested32713 : Done 32713 32714 := one (join at32713p0 at32713p1 at32713p2 at32713p3)
theorem at32714 : batch kept 32714 2 = true := by decide +kernel
theorem tested32714 : Done 32714 32716 := lane at32714
theorem at32716p0 : part 32716 0 = true := by decide +kernel
theorem at32716p1 : part 32716 1 = true := by decide +kernel
theorem at32716p2 : part 32716 2 = true := by decide +kernel
theorem at32716p3 : part 32716 3 = true := by decide +kernel
theorem tested32716 : Done 32716 32717 := one (join at32716p0 at32716p1 at32716p2 at32716p3)
theorem at32717 : batch kept 32717 2 = true := by decide +kernel
theorem tested32717 : Done 32717 32719 := lane at32717
theorem at32719 : job kept 32719 = true := by decide +kernel
theorem tested32719 : Done 32719 32720 := one at32719
theorem at32720 : job kept 32720 = true := by decide +kernel
theorem tested32720 : Done 32720 32721 := one at32720
theorem at32721p0 : part 32721 0 = true := by decide +kernel
theorem at32721p1 : part 32721 1 = true := by decide +kernel
theorem at32721p2 : part 32721 2 = true := by decide +kernel
theorem at32721p3 : part 32721 3 = true := by decide +kernel
theorem tested32721 : Done 32721 32722 := one (join at32721p0 at32721p1 at32721p2 at32721p3)
theorem at32722 : job kept 32722 = true := by decide +kernel
theorem tested32722 : Done 32722 32723 := one at32722
theorem at32723 : job kept 32723 = true := by decide +kernel
theorem tested32723 : Done 32723 32724 := one at32723
theorem at32724p0 : part 32724 0 = true := by decide +kernel
theorem at32724p1 : part 32724 1 = true := by decide +kernel
theorem at32724p2 : part 32724 2 = true := by decide +kernel
theorem at32724p3 : part 32724 3 = true := by decide +kernel
theorem tested32724 : Done 32724 32725 := one (join at32724p0 at32724p1 at32724p2 at32724p3)
theorem at32725 : job kept 32725 = true := by decide +kernel
theorem tested32725 : Done 32725 32726 := one at32725
theorem at32726 : job kept 32726 = true := by decide +kernel
theorem tested32726 : Done 32726 32727 := one at32726
theorem at32727 : job kept 32727 = true := by decide +kernel
theorem tested32727 : Done 32727 32728 := one at32727
theorem at32728 : job kept 32728 = true := by decide +kernel
theorem tested32728 : Done 32728 32729 := one at32728
theorem at32729 : job kept 32729 = true := by decide +kernel
theorem tested32729 : Done 32729 32730 := one at32729
theorem at32730 : job kept 32730 = true := by decide +kernel
theorem tested32730 : Done 32730 32731 := one at32730
theorem at32731 : job kept 32731 = true := by decide +kernel
theorem tested32731 : Done 32731 32732 := one at32731
theorem at32732 : batch kept 32732 2 = true := by decide +kernel
theorem tested32732 : Done 32732 32734 := lane at32732
theorem at32734p0 : part 32734 0 = true := by decide +kernel
theorem at32734p1 : part 32734 1 = true := by decide +kernel
theorem at32734p2 : part 32734 2 = true := by decide +kernel
theorem at32734p3 : part 32734 3 = true := by decide +kernel
theorem tested32734 : Done 32734 32735 := one (join at32734p0 at32734p1 at32734p2 at32734p3)
theorem at32735 : job kept 32735 = true := by decide +kernel
theorem tested32735 : Done 32735 32736 := one at32735
theorem at32736 : job kept 32736 = true := by decide +kernel
theorem tested32736 : Done 32736 32737 := one at32736
theorem at32737p0 : part 32737 0 = true := by decide +kernel
theorem at32737p1 : part 32737 1 = true := by decide +kernel
theorem at32737p2 : part 32737 2 = true := by decide +kernel
theorem at32737p3 : part 32737 3 = true := by decide +kernel
theorem tested32737 : Done 32737 32738 := one (join at32737p0 at32737p1 at32737p2 at32737p3)
theorem at32738 : job kept 32738 = true := by decide +kernel
theorem tested32738 : Done 32738 32739 := one at32738
theorem at32739 : job kept 32739 = true := by decide +kernel
theorem tested32739 : Done 32739 32740 := one at32739
theorem at32740p0 : part 32740 0 = true := by decide +kernel
theorem at32740p1 : part 32740 1 = true := by decide +kernel
theorem at32740p2 : part 32740 2 = true := by decide +kernel
theorem at32740p3 : part 32740 3 = true := by decide +kernel
theorem tested32740 : Done 32740 32741 := one (join at32740p0 at32740p1 at32740p2 at32740p3)
theorem at32741 : batch kept 32741 2 = true := by decide +kernel
theorem tested32741 : Done 32741 32743 := lane at32741
theorem at32743 : job kept 32743 = true := by decide +kernel
theorem tested32743 : Done 32743 32744 := one at32743
theorem at32744 : job kept 32744 = true := by decide +kernel
theorem tested32744 : Done 32744 32745 := one at32744
theorem at32745p0 : part 32745 0 = true := by decide +kernel
theorem at32745p1 : part 32745 1 = true := by decide +kernel
theorem at32745p2 : part 32745 2 = true := by decide +kernel
theorem at32745p3 : part 32745 3 = true := by decide +kernel
theorem tested32745 : Done 32745 32746 := one (join at32745p0 at32745p1 at32745p2 at32745p3)
theorem at32746p0 : part 32746 0 = true := by decide +kernel
theorem at32746p1 : part 32746 1 = true := by decide +kernel
theorem at32746p2 : part 32746 2 = true := by decide +kernel
theorem at32746p3 : part 32746 3 = true := by decide +kernel
theorem tested32746 : Done 32746 32747 := one (join at32746p0 at32746p1 at32746p2 at32746p3)
theorem at32747 : job kept 32747 = true := by decide +kernel
theorem tested32747 : Done 32747 32748 := one at32747
theorem at32748 : job kept 32748 = true := by decide +kernel
theorem tested32748 : Done 32748 32749 := one at32748
theorem at32749 : job kept 32749 = true := by decide +kernel
theorem tested32749 : Done 32749 32750 := one at32749
theorem at32750 : batch kept 32750 2 = true := by decide +kernel
theorem tested32750 : Done 32750 32752 := lane at32750
theorem at32752p0 : part 32752 0 = true := by decide +kernel
theorem at32752p1 : part 32752 1 = true := by decide +kernel
theorem at32752p2 : part 32752 2 = true := by decide +kernel
theorem at32752p3 : part 32752 3 = true := by decide +kernel
theorem tested32752 : Done 32752 32753 := one (join at32752p0 at32752p1 at32752p2 at32752p3)
theorem at32753 : job kept 32753 = true := by decide +kernel
theorem tested32753 : Done 32753 32754 := one at32753
theorem at32754 : job kept 32754 = true := by decide +kernel
theorem tested32754 : Done 32754 32755 := one at32754
theorem at32755 : job kept 32755 = true := by decide +kernel
theorem tested32755 : Done 32755 32756 := one at32755
theorem at32756 : job kept 32756 = true := by decide +kernel
theorem tested32756 : Done 32756 32757 := one at32756
theorem at32757 : job kept 32757 = true := by decide +kernel
theorem tested32757 : Done 32757 32758 := one at32757
theorem at32758 : job kept 32758 = true := by decide +kernel
theorem tested32758 : Done 32758 32759 := one at32758
theorem at32759 : job kept 32759 = true := by decide +kernel
theorem tested32759 : Done 32759 32760 := one at32759
theorem at32760 : job kept 32760 = true := by decide +kernel
theorem tested32760 : Done 32760 32761 := one at32760
theorem at32761p0 : part 32761 0 = true := by decide +kernel
theorem at32761p1 : part 32761 1 = true := by decide +kernel
theorem at32761p2 : part 32761 2 = true := by decide +kernel
theorem at32761p3 : part 32761 3 = true := by decide +kernel
theorem tested32761 : Done 32761 32762 := one (join at32761p0 at32761p1 at32761p2 at32761p3)
theorem at32762 : batch kept 32762 2 = true := by decide +kernel
theorem tested32762 : Done 32762 32764 := lane at32762
theorem at32764p0 : part 32764 0 = true := by decide +kernel
theorem at32764p1 : part 32764 1 = true := by decide +kernel
theorem at32764p2 : part 32764 2 = true := by decide +kernel
theorem at32764p3 : part 32764 3 = true := by decide +kernel
theorem tested32764 : Done 32764 32765 := one (join at32764p0 at32764p1 at32764p2 at32764p3)
theorem at32765 : job kept 32765 = true := by decide +kernel
theorem tested32765 : Done 32765 32766 := one at32765
theorem at32766p0 : part 32766 0 = true := by decide +kernel
theorem at32766p1 : part 32766 1 = true := by decide +kernel
theorem at32766p2 : part 32766 2 = true := by decide +kernel
theorem at32766p3 : part 32766 3 = true := by decide +kernel
theorem tested32766 : Done 32766 32767 := one (join at32766p0 at32766p1 at32766p2 at32766p3)
theorem at32767 : job kept 32767 = true := by decide +kernel
theorem tested32767 : Done 32767 32768 := one at32767
theorem at32768 : job kept 32768 = true := by decide +kernel
theorem tested32768 : Done 32768 32769 := one at32768
theorem at32769p0 : part 32769 0 = true := by decide +kernel
theorem at32769p1 : part 32769 1 = true := by decide +kernel
theorem at32769p2 : part 32769 2 = true := by decide +kernel
theorem at32769p3 : part 32769 3 = true := by decide +kernel
theorem tested32769 : Done 32769 32770 := one (join at32769p0 at32769p1 at32769p2 at32769p3)
theorem at32770 : job kept 32770 = true := by decide +kernel
theorem tested32770 : Done 32770 32771 := one at32770
theorem at32771 : job kept 32771 = true := by decide +kernel
theorem tested32771 : Done 32771 32772 := one at32771
theorem at32772 : job kept 32772 = true := by decide +kernel
theorem tested32772 : Done 32772 32773 := one at32772
theorem at32773 : job kept 32773 = true := by decide +kernel
theorem tested32773 : Done 32773 32774 := one at32773
theorem at32774 : job kept 32774 = true := by decide +kernel
theorem tested32774 : Done 32774 32775 := one at32774
theorem at32775 : job kept 32775 = true := by decide +kernel
theorem tested32775 : Done 32775 32776 := one at32775
theorem at32776p0 : part 32776 0 = true := by decide +kernel
theorem at32776p1 : part 32776 1 = true := by decide +kernel
theorem at32776p2 : part 32776 2 = true := by decide +kernel
theorem at32776p3 : part 32776 3 = true := by decide +kernel
theorem tested32776 : Done 32776 32777 := one (join at32776p0 at32776p1 at32776p2 at32776p3)
theorem at32777 : batch kept 32777 2 = true := by decide +kernel
theorem tested32777 : Done 32777 32779 := lane at32777
theorem at32779 : job kept 32779 = true := by decide +kernel
theorem tested32779 : Done 32779 32780 := one at32779
theorem at32780 : job kept 32780 = true := by decide +kernel
theorem tested32780 : Done 32780 32781 := one at32780
theorem at32781 : job kept 32781 = true := by decide +kernel
theorem tested32781 : Done 32781 32782 := one at32781
theorem at32782 : job kept 32782 = true := by decide +kernel
theorem tested32782 : Done 32782 32783 := one at32782
theorem at32783 : job kept 32783 = true := by decide +kernel
theorem tested32783 : Done 32783 32784 := one at32783
theorem at32784p0 : part 32784 0 = true := by decide +kernel
theorem at32784p1 : part 32784 1 = true := by decide +kernel
theorem at32784p2 : part 32784 2 = true := by decide +kernel
theorem at32784p3 : part 32784 3 = true := by decide +kernel
theorem tested32784 : Done 32784 32785 := one (join at32784p0 at32784p1 at32784p2 at32784p3)
theorem at32785p0 : part 32785 0 = true := by decide +kernel
theorem at32785p1 : part 32785 1 = true := by decide +kernel
theorem at32785p2 : part 32785 2 = true := by decide +kernel
theorem at32785p3 : part 32785 3 = true := by decide +kernel
theorem tested32785 : Done 32785 32786 := one (join at32785p0 at32785p1 at32785p2 at32785p3)
theorem at32786 : batch kept 32786 2 = true := by decide +kernel
theorem tested32786 : Done 32786 32788 := lane at32786
theorem at32788 : job kept 32788 = true := by decide +kernel
theorem tested32788 : Done 32788 32789 := one at32788
theorem at32789 : job kept 32789 = true := by decide +kernel
theorem tested32789 : Done 32789 32790 := one at32789
theorem at32790 : job kept 32790 = true := by decide +kernel
theorem tested32790 : Done 32790 32791 := one at32790
theorem at32791 : job kept 32791 = true := by decide +kernel
theorem tested32791 : Done 32791 32792 := one at32791
theorem at32792 : job kept 32792 = true := by decide +kernel
theorem tested32792 : Done 32792 32793 := one at32792
theorem at32793 : job kept 32793 = true := by decide +kernel
theorem tested32793 : Done 32793 32794 := one at32793
theorem at32794p0 : part 32794 0 = true := by decide +kernel
theorem at32794p1 : part 32794 1 = true := by decide +kernel
theorem at32794p2 : part 32794 2 = true := by decide +kernel
theorem at32794p3 : part 32794 3 = true := by decide +kernel
theorem tested32794 : Done 32794 32795 := one (join at32794p0 at32794p1 at32794p2 at32794p3)
theorem at32795 : job kept 32795 = true := by decide +kernel
theorem tested32795 : Done 32795 32796 := one at32795
theorem at32796p0 : part 32796 0 = true := by decide +kernel
theorem at32796p1 : part 32796 1 = true := by decide +kernel
theorem at32796p2 : part 32796 2 = true := by decide +kernel
theorem at32796p3 : part 32796 3 = true := by decide +kernel
theorem tested32796 : Done 32796 32797 := one (join at32796p0 at32796p1 at32796p2 at32796p3)
theorem at32797 : job kept 32797 = true := by decide +kernel
theorem tested32797 : Done 32797 32798 := one at32797
theorem at32798 : batch kept 32798 2 = true := by decide +kernel
theorem tested32798 : Done 32798 32800 := lane at32798
theorem at32800p0 : part 32800 0 = true := by decide +kernel
theorem at32800p1 : part 32800 1 = true := by decide +kernel
theorem at32800p2 : part 32800 2 = true := by decide +kernel
theorem at32800p3 : part 32800 3 = true := by decide +kernel
theorem tested32800 : Done 32800 32801 := one (join at32800p0 at32800p1 at32800p2 at32800p3)

theorem page32618 : Done 32618 32801 :=
  (pair (pair (pair (pair (pair (pair (pair tested32618 tested32619) (pair tested32620 (pair tested32621 tested32622))) (pair (pair tested32623 tested32624) (pair tested32625 (pair tested32626 tested32627)))) (pair (pair (pair tested32628 tested32629) (pair tested32630 (pair tested32631 tested32632))) (pair (pair tested32633 (pair tested32634 tested32635)) (pair tested32636 (pair tested32637 tested32638))))) (pair (pair (pair (pair tested32639 tested32640) (pair tested32641 (pair tested32642 tested32644))) (pair (pair tested32645 tested32646) (pair tested32647 (pair tested32648 tested32649)))) (pair (pair (pair tested32650 tested32651) (pair tested32652 (pair tested32653 tested32654))) (pair (pair tested32655 (pair tested32656 tested32657)) (pair tested32658 (pair tested32659 tested32660)))))) (pair (pair (pair (pair (pair tested32661 tested32662) (pair tested32663 (pair tested32664 tested32665))) (pair (pair tested32666 tested32668) (pair tested32669 (pair tested32670 tested32671)))) (pair (pair (pair tested32672 tested32673) (pair tested32674 (pair tested32675 tested32676))) (pair (pair tested32677 (pair tested32678 tested32680)) (pair tested32681 (pair tested32682 tested32683))))) (pair (pair (pair (pair tested32684 tested32685) (pair tested32686 (pair tested32687 tested32689))) (pair (pair tested32690 tested32691) (pair tested32692 (pair tested32693 tested32694)))) (pair (pair (pair tested32695 tested32696) (pair tested32697 (pair tested32698 tested32699))) (pair (pair tested32700 (pair tested32701 tested32702)) (pair tested32704 (pair tested32705 tested32706))))))) (pair (pair (pair (pair (pair (pair tested32707 tested32709) (pair tested32710 (pair tested32711 tested32712))) (pair (pair tested32713 tested32714) (pair tested32716 (pair tested32717 tested32719)))) (pair (pair (pair tested32720 tested32721) (pair tested32722 (pair tested32723 tested32724))) (pair (pair tested32725 (pair tested32726 tested32727)) (pair tested32728 (pair tested32729 tested32730))))) (pair (pair (pair (pair tested32731 tested32732) (pair tested32734 (pair tested32735 tested32736))) (pair (pair tested32737 tested32738) (pair tested32739 (pair tested32740 tested32741)))) (pair (pair (pair tested32743 tested32744) (pair tested32745 (pair tested32746 tested32747))) (pair (pair tested32748 (pair tested32749 tested32750)) (pair tested32752 (pair tested32753 tested32754)))))) (pair (pair (pair (pair (pair tested32755 tested32756) (pair tested32757 (pair tested32758 tested32759))) (pair (pair tested32760 tested32761) (pair tested32762 (pair tested32764 tested32765)))) (pair (pair (pair tested32766 tested32767) (pair tested32768 (pair tested32769 tested32770))) (pair (pair tested32771 (pair tested32772 tested32773)) (pair tested32774 (pair tested32775 tested32776))))) (pair (pair (pair (pair tested32777 tested32779) (pair tested32780 (pair tested32781 tested32782))) (pair (pair tested32783 tested32784) (pair tested32785 (pair tested32786 tested32788)))) (pair (pair (pair tested32789 tested32790) (pair tested32791 (pair tested32792 tested32793))) (pair (pair tested32794 (pair tested32795 tested32796)) (pair tested32797 (pair tested32798 tested32800))))))))

end A366724.Junco
#print axioms A366724.Junco.page32618
