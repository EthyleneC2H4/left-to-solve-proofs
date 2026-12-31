import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at35593p0 : part 35593 0 = true := by decide +kernel
theorem at35593p1 : part 35593 1 = true := by decide +kernel
theorem at35593p2 : part 35593 2 = true := by decide +kernel
theorem at35593p3 : part 35593 3 = true := by decide +kernel
theorem tested35593 : Done 35593 35594 := one (join at35593p0 at35593p1 at35593p2 at35593p3)
theorem at35594 : job kept 35594 = true := by decide +kernel
theorem tested35594 : Done 35594 35595 := one at35594
theorem at35595 : job kept 35595 = true := by decide +kernel
theorem tested35595 : Done 35595 35596 := one at35595
theorem at35596p0 : part 35596 0 = true := by decide +kernel
theorem at35596p1 : part 35596 1 = true := by decide +kernel
theorem at35596p2 : part 35596 2 = true := by decide +kernel
theorem at35596p3 : part 35596 3 = true := by decide +kernel
theorem tested35596 : Done 35596 35597 := one (join at35596p0 at35596p1 at35596p2 at35596p3)
theorem at35597 : batch kept 35597 2 = true := by decide +kernel
theorem tested35597 : Done 35597 35599 := lane at35597
theorem at35599 : job kept 35599 = true := by decide +kernel
theorem tested35599 : Done 35599 35600 := one at35599
theorem at35600 : job kept 35600 = true := by decide +kernel
theorem tested35600 : Done 35600 35601 := one at35600
theorem at35601p0 : part 35601 0 = true := by decide +kernel
theorem at35601p1 : part 35601 1 = true := by decide +kernel
theorem at35601p2 : part 35601 2 = true := by decide +kernel
theorem at35601p3 : part 35601 3 = true := by decide +kernel
theorem tested35601 : Done 35601 35602 := one (join at35601p0 at35601p1 at35601p2 at35601p3)
theorem at35602 : job kept 35602 = true := by decide +kernel
theorem tested35602 : Done 35602 35603 := one at35602
theorem at35603 : job kept 35603 = true := by decide +kernel
theorem tested35603 : Done 35603 35604 := one at35603
theorem at35604p0 : part 35604 0 = true := by decide +kernel
theorem at35604p1 : part 35604 1 = true := by decide +kernel
theorem at35604p2 : part 35604 2 = true := by decide +kernel
theorem at35604p3 : part 35604 3 = true := by decide +kernel
theorem tested35604 : Done 35604 35605 := one (join at35604p0 at35604p1 at35604p2 at35604p3)
theorem at35605 : job kept 35605 = true := by decide +kernel
theorem tested35605 : Done 35605 35606 := one at35605
theorem at35606 : batch kept 35606 2 = true := by decide +kernel
theorem tested35606 : Done 35606 35608 := lane at35606
theorem at35608p0 : part 35608 0 = true := by decide +kernel
theorem at35608p1 : part 35608 1 = true := by decide +kernel
theorem at35608p2 : part 35608 2 = true := by decide +kernel
theorem at35608p3 : part 35608 3 = true := by decide +kernel
theorem tested35608 : Done 35608 35609 := one (join at35608p0 at35608p1 at35608p2 at35608p3)
theorem at35609 : job kept 35609 = true := by decide +kernel
theorem tested35609 : Done 35609 35610 := one at35609
theorem at35610 : job kept 35610 = true := by decide +kernel
theorem tested35610 : Done 35610 35611 := one at35610
theorem at35611 : job kept 35611 = true := by decide +kernel
theorem tested35611 : Done 35611 35612 := one at35611
theorem at35612 : batch kept 35612 2 = true := by decide +kernel
theorem tested35612 : Done 35612 35614 := lane at35612
theorem at35614p0 : part 35614 0 = true := by decide +kernel
theorem at35614p1 : part 35614 1 = true := by decide +kernel
theorem at35614p2 : part 35614 2 = true := by decide +kernel
theorem at35614p3 : part 35614 3 = true := by decide +kernel
theorem tested35614 : Done 35614 35615 := one (join at35614p0 at35614p1 at35614p2 at35614p3)
theorem at35615 : job kept 35615 = true := by decide +kernel
theorem tested35615 : Done 35615 35616 := one at35615
theorem at35616 : job kept 35616 = true := by decide +kernel
theorem tested35616 : Done 35616 35617 := one at35616
theorem at35617p0 : part 35617 0 = true := by decide +kernel
theorem at35617p1 : part 35617 1 = true := by decide +kernel
theorem at35617p2 : part 35617 2 = true := by decide +kernel
theorem at35617p3 : part 35617 3 = true := by decide +kernel
theorem tested35617 : Done 35617 35618 := one (join at35617p0 at35617p1 at35617p2 at35617p3)
theorem at35618 : job kept 35618 = true := by decide +kernel
theorem tested35618 : Done 35618 35619 := one at35618
theorem at35619 : job kept 35619 = true := by decide +kernel
theorem tested35619 : Done 35619 35620 := one at35619
theorem at35620p0 : part 35620 0 = true := by decide +kernel
theorem at35620p1 : part 35620 1 = true := by decide +kernel
theorem at35620p2 : part 35620 2 = true := by decide +kernel
theorem at35620p3 : part 35620 3 = true := by decide +kernel
theorem tested35620 : Done 35620 35621 := one (join at35620p0 at35620p1 at35620p2 at35620p3)
theorem at35621 : job kept 35621 = true := by decide +kernel
theorem tested35621 : Done 35621 35622 := one at35621
theorem at35622 : job kept 35622 = true := by decide +kernel
theorem tested35622 : Done 35622 35623 := one at35622
theorem at35623 : job kept 35623 = true := by decide +kernel
theorem tested35623 : Done 35623 35624 := one at35623
theorem at35624 : job kept 35624 = true := by decide +kernel
theorem tested35624 : Done 35624 35625 := one at35624
theorem at35625p0 : part 35625 0 = true := by decide +kernel
theorem at35625p1 : part 35625 1 = true := by decide +kernel
theorem at35625p2 : part 35625 2 = true := by decide +kernel
theorem at35625p3 : part 35625 3 = true := by decide +kernel
theorem tested35625 : Done 35625 35626 := one (join at35625p0 at35625p1 at35625p2 at35625p3)
theorem at35626p0 : part 35626 0 = true := by decide +kernel
theorem at35626p1 : part 35626 1 = true := by decide +kernel
theorem at35626p2 : part 35626 2 = true := by decide +kernel
theorem at35626p3 : part 35626 3 = true := by decide +kernel
theorem tested35626 : Done 35626 35627 := one (join at35626p0 at35626p1 at35626p2 at35626p3)
theorem at35627 : job kept 35627 = true := by decide +kernel
theorem tested35627 : Done 35627 35628 := one at35627
theorem at35628 : job kept 35628 = true := by decide +kernel
theorem tested35628 : Done 35628 35629 := one at35628
theorem at35629 : job kept 35629 = true := by decide +kernel
theorem tested35629 : Done 35629 35630 := one at35629
theorem at35630 : job kept 35630 = true := by decide +kernel
theorem tested35630 : Done 35630 35631 := one at35630
theorem at35631 : job kept 35631 = true := by decide +kernel
theorem tested35631 : Done 35631 35632 := one at35631
theorem at35632p0 : part 35632 0 = true := by decide +kernel
theorem at35632p1 : part 35632 1 = true := by decide +kernel
theorem at35632p2 : part 35632 2 = true := by decide +kernel
theorem at35632p3 : part 35632 3 = true := by decide +kernel
theorem tested35632 : Done 35632 35633 := one (join at35632p0 at35632p1 at35632p2 at35632p3)
theorem at35633 : job kept 35633 = true := by decide +kernel
theorem tested35633 : Done 35633 35634 := one at35633
theorem at35634 : job kept 35634 = true := by decide +kernel
theorem tested35634 : Done 35634 35635 := one at35634
theorem at35635 : job kept 35635 = true := by decide +kernel
theorem tested35635 : Done 35635 35636 := one at35635
theorem at35636 : job kept 35636 = true := by decide +kernel
theorem tested35636 : Done 35636 35637 := one at35636
theorem at35637 : job kept 35637 = true := by decide +kernel
theorem tested35637 : Done 35637 35638 := one at35637
theorem at35638 : job kept 35638 = true := by decide +kernel
theorem tested35638 : Done 35638 35639 := one at35638
theorem at35639 : job kept 35639 = true := by decide +kernel
theorem tested35639 : Done 35639 35640 := one at35639
theorem at35640 : job kept 35640 = true := by decide +kernel
theorem tested35640 : Done 35640 35641 := one at35640
theorem at35641p0 : part 35641 0 = true := by decide +kernel
theorem at35641p1 : part 35641 1 = true := by decide +kernel
theorem at35641p2 : part 35641 2 = true := by decide +kernel
theorem at35641p3 : part 35641 3 = true := by decide +kernel
theorem tested35641 : Done 35641 35642 := one (join at35641p0 at35641p1 at35641p2 at35641p3)
theorem at35642 : batch kept 35642 2 = true := by decide +kernel
theorem tested35642 : Done 35642 35644 := lane at35642
theorem at35644p0 : part 35644 0 = true := by decide +kernel
theorem at35644p1 : part 35644 1 = true := by decide +kernel
theorem at35644p2 : part 35644 2 = true := by decide +kernel
theorem at35644p3 : part 35644 3 = true := by decide +kernel
theorem tested35644 : Done 35644 35645 := one (join at35644p0 at35644p1 at35644p2 at35644p3)
theorem at35645 : job kept 35645 = true := by decide +kernel
theorem tested35645 : Done 35645 35646 := one at35645
theorem at35646p0 : part 35646 0 = true := by decide +kernel
theorem at35646p1 : part 35646 1 = true := by decide +kernel
theorem at35646p2 : part 35646 2 = true := by decide +kernel
theorem at35646p3 : part 35646 3 = true := by decide +kernel
theorem tested35646 : Done 35646 35647 := one (join at35646p0 at35646p1 at35646p2 at35646p3)
theorem at35647 : batch kept 35647 2 = true := by decide +kernel
theorem tested35647 : Done 35647 35649 := lane at35647
theorem at35649p0 : part 35649 0 = true := by decide +kernel
theorem at35649p1 : part 35649 1 = true := by decide +kernel
theorem at35649p2 : part 35649 2 = true := by decide +kernel
theorem at35649p3 : part 35649 3 = true := by decide +kernel
theorem tested35649 : Done 35649 35650 := one (join at35649p0 at35649p1 at35649p2 at35649p3)
theorem at35650p0 : part 35650 0 = true := by decide +kernel
theorem at35650p1 : part 35650 1 = true := by decide +kernel
theorem at35650p2 : part 35650 2 = true := by decide +kernel
theorem at35650p3 : part 35650 3 = true := by decide +kernel
theorem tested35650 : Done 35650 35651 := one (join at35650p0 at35650p1 at35650p2 at35650p3)
theorem at35651 : job kept 35651 = true := by decide +kernel
theorem tested35651 : Done 35651 35652 := one at35651
theorem at35652 : job kept 35652 = true := by decide +kernel
theorem tested35652 : Done 35652 35653 := one at35652
theorem at35653 : job kept 35653 = true := by decide +kernel
theorem tested35653 : Done 35653 35654 := one at35653
theorem at35654 : batch kept 35654 2 = true := by decide +kernel
theorem tested35654 : Done 35654 35656 := lane at35654
theorem at35656p0 : part 35656 0 = true := by decide +kernel
theorem at35656p1 : part 35656 1 = true := by decide +kernel
theorem at35656p2 : part 35656 2 = true := by decide +kernel
theorem at35656p3 : part 35656 3 = true := by decide +kernel
theorem tested35656 : Done 35656 35657 := one (join at35656p0 at35656p1 at35656p2 at35656p3)
theorem at35657 : job kept 35657 = true := by decide +kernel
theorem tested35657 : Done 35657 35658 := one at35657
theorem at35658 : job kept 35658 = true := by decide +kernel
theorem tested35658 : Done 35658 35659 := one at35658
theorem at35659 : job kept 35659 = true := by decide +kernel
theorem tested35659 : Done 35659 35660 := one at35659
theorem at35660 : job kept 35660 = true := by decide +kernel
theorem tested35660 : Done 35660 35661 := one at35660
theorem at35661 : job kept 35661 = true := by decide +kernel
theorem tested35661 : Done 35661 35662 := one at35661
theorem at35662 : job kept 35662 = true := by decide +kernel
theorem tested35662 : Done 35662 35663 := one at35662
theorem at35663 : job kept 35663 = true := by decide +kernel
theorem tested35663 : Done 35663 35664 := one at35663
theorem at35664p0 : part 35664 0 = true := by decide +kernel
theorem at35664p1 : part 35664 1 = true := by decide +kernel
theorem at35664p2 : part 35664 2 = true := by decide +kernel
theorem at35664p3 : part 35664 3 = true := by decide +kernel
theorem tested35664 : Done 35664 35665 := one (join at35664p0 at35664p1 at35664p2 at35664p3)
theorem at35665p0 : part 35665 0 = true := by decide +kernel
theorem at35665p1 : part 35665 1 = true := by decide +kernel
theorem at35665p2 : part 35665 2 = true := by decide +kernel
theorem at35665p3 : part 35665 3 = true := by decide +kernel
theorem tested35665 : Done 35665 35666 := one (join at35665p0 at35665p1 at35665p2 at35665p3)
theorem at35666 : job kept 35666 = true := by decide +kernel
theorem tested35666 : Done 35666 35667 := one at35666
theorem at35667 : job kept 35667 = true := by decide +kernel
theorem tested35667 : Done 35667 35668 := one at35667
theorem at35668 : job kept 35668 = true := by decide +kernel
theorem tested35668 : Done 35668 35669 := one at35668
theorem at35669 : job kept 35669 = true := by decide +kernel
theorem tested35669 : Done 35669 35670 := one at35669
theorem at35670 : job kept 35670 = true := by decide +kernel
theorem tested35670 : Done 35670 35671 := one at35670
theorem at35671 : job kept 35671 = true := by decide +kernel
theorem tested35671 : Done 35671 35672 := one at35671
theorem at35672 : job kept 35672 = true := by decide +kernel
theorem tested35672 : Done 35672 35673 := one at35672
theorem at35673p0 : part 35673 0 = true := by decide +kernel
theorem at35673p1 : part 35673 1 = true := by decide +kernel
theorem at35673p2 : part 35673 2 = true := by decide +kernel
theorem at35673p3 : part 35673 3 = true := by decide +kernel
theorem tested35673 : Done 35673 35674 := one (join at35673p0 at35673p1 at35673p2 at35673p3)
theorem at35674p0 : part 35674 0 = true := by decide +kernel
theorem at35674p1 : part 35674 1 = true := by decide +kernel
theorem at35674p2 : part 35674 2 = true := by decide +kernel
theorem at35674p3 : part 35674 3 = true := by decide +kernel
theorem tested35674 : Done 35674 35675 := one (join at35674p0 at35674p1 at35674p2 at35674p3)
theorem at35675 : job kept 35675 = true := by decide +kernel
theorem tested35675 : Done 35675 35676 := one at35675
theorem at35676 : job kept 35676 = true := by decide +kernel
theorem tested35676 : Done 35676 35677 := one at35676
theorem at35677 : batch kept 35677 2 = true := by decide +kernel
theorem tested35677 : Done 35677 35679 := lane at35677
theorem at35679 : job kept 35679 = true := by decide +kernel
theorem tested35679 : Done 35679 35680 := one at35679
theorem at35680p0 : part 35680 0 = true := by decide +kernel
theorem at35680p1 : part 35680 1 = true := by decide +kernel
theorem at35680p2 : part 35680 2 = true := by decide +kernel
theorem at35680p3 : part 35680 3 = true := by decide +kernel
theorem tested35680 : Done 35680 35681 := one (join at35680p0 at35680p1 at35680p2 at35680p3)
theorem at35681 : job kept 35681 = true := by decide +kernel
theorem tested35681 : Done 35681 35682 := one at35681
theorem at35682 : job kept 35682 = true := by decide +kernel
theorem tested35682 : Done 35682 35683 := one at35682
theorem at35683 : job kept 35683 = true := by decide +kernel
theorem tested35683 : Done 35683 35684 := one at35683
theorem at35684 : job kept 35684 = true := by decide +kernel
theorem tested35684 : Done 35684 35685 := one at35684
theorem at35685 : job kept 35685 = true := by decide +kernel
theorem tested35685 : Done 35685 35686 := one at35685
theorem at35686p0 : part 35686 0 = true := by decide +kernel
theorem at35686p1 : part 35686 1 = true := by decide +kernel
theorem at35686p2 : part 35686 2 = true := by decide +kernel
theorem at35686p3 : part 35686 3 = true := by decide +kernel
theorem tested35686 : Done 35686 35687 := one (join at35686p0 at35686p1 at35686p2 at35686p3)
theorem at35687 : job kept 35687 = true := by decide +kernel
theorem tested35687 : Done 35687 35688 := one at35687
theorem at35688 : job kept 35688 = true := by decide +kernel
theorem tested35688 : Done 35688 35689 := one at35688
theorem at35689p0 : part 35689 0 = true := by decide +kernel
theorem at35689p1 : part 35689 1 = true := by decide +kernel
theorem at35689p2 : part 35689 2 = true := by decide +kernel
theorem at35689p3 : part 35689 3 = true := by decide +kernel
theorem tested35689 : Done 35689 35690 := one (join at35689p0 at35689p1 at35689p2 at35689p3)
theorem at35690 : job kept 35690 = true := by decide +kernel
theorem tested35690 : Done 35690 35691 := one at35690
theorem at35691 : job kept 35691 = true := by decide +kernel
theorem tested35691 : Done 35691 35692 := one at35691
theorem at35692p0 : part 35692 0 = true := by decide +kernel
theorem at35692p1 : part 35692 1 = true := by decide +kernel
theorem at35692p2 : part 35692 2 = true := by decide +kernel
theorem at35692p3 : part 35692 3 = true := by decide +kernel
theorem tested35692 : Done 35692 35693 := one (join at35692p0 at35692p1 at35692p2 at35692p3)
theorem at35693 : job kept 35693 = true := by decide +kernel
theorem tested35693 : Done 35693 35694 := one at35693
theorem at35694 : job kept 35694 = true := by decide +kernel
theorem tested35694 : Done 35694 35695 := one at35694
theorem at35695 : job kept 35695 = true := by decide +kernel
theorem tested35695 : Done 35695 35696 := one at35695
theorem at35696 : job kept 35696 = true := by decide +kernel
theorem tested35696 : Done 35696 35697 := one at35696
theorem at35697 : job kept 35697 = true := by decide +kernel
theorem tested35697 : Done 35697 35698 := one at35697
theorem at35698 : job kept 35698 = true := by decide +kernel
theorem tested35698 : Done 35698 35699 := one at35698
theorem at35699 : job kept 35699 = true := by decide +kernel
theorem tested35699 : Done 35699 35700 := one at35699
theorem at35700 : job kept 35700 = true := by decide +kernel
theorem tested35700 : Done 35700 35701 := one at35700
theorem at35701 : job kept 35701 = true := by decide +kernel
theorem tested35701 : Done 35701 35702 := one at35701
theorem at35702 : batch kept 35702 2 = true := by decide +kernel
theorem tested35702 : Done 35702 35704 := lane at35702
theorem at35704p0 : part 35704 0 = true := by decide +kernel
theorem at35704p1 : part 35704 1 = true := by decide +kernel
theorem at35704p2 : part 35704 2 = true := by decide +kernel
theorem at35704p3 : part 35704 3 = true := by decide +kernel
theorem tested35704 : Done 35704 35705 := one (join at35704p0 at35704p1 at35704p2 at35704p3)
theorem at35705 : job kept 35705 = true := by decide +kernel
theorem tested35705 : Done 35705 35706 := one at35705
theorem at35706 : job kept 35706 = true := by decide +kernel
theorem tested35706 : Done 35706 35707 := one at35706
theorem at35707 : job kept 35707 = true := by decide +kernel
theorem tested35707 : Done 35707 35708 := one at35707
theorem at35708 : job kept 35708 = true := by decide +kernel
theorem tested35708 : Done 35708 35709 := one at35708
theorem at35709 : job kept 35709 = true := by decide +kernel
theorem tested35709 : Done 35709 35710 := one at35709
theorem at35710 : job kept 35710 = true := by decide +kernel
theorem tested35710 : Done 35710 35711 := one at35710
theorem at35711 : job kept 35711 = true := by decide +kernel
theorem tested35711 : Done 35711 35712 := one at35711
theorem at35712 : job kept 35712 = true := by decide +kernel
theorem tested35712 : Done 35712 35713 := one at35712
theorem at35713p0 : part 35713 0 = true := by decide +kernel
theorem at35713p1 : part 35713 1 = true := by decide +kernel
theorem at35713p2 : part 35713 2 = true := by decide +kernel
theorem at35713p3 : part 35713 3 = true := by decide +kernel
theorem tested35713 : Done 35713 35714 := one (join at35713p0 at35713p1 at35713p2 at35713p3)
theorem at35714 : job kept 35714 = true := by decide +kernel
theorem tested35714 : Done 35714 35715 := one at35714
theorem at35715 : job kept 35715 = true := by decide +kernel
theorem tested35715 : Done 35715 35716 := one at35715
theorem at35716p0 : part 35716 0 = true := by decide +kernel
theorem at35716p1 : part 35716 1 = true := by decide +kernel
theorem at35716p2 : part 35716 2 = true := by decide +kernel
theorem at35716p3 : part 35716 3 = true := by decide +kernel
theorem tested35716 : Done 35716 35717 := one (join at35716p0 at35716p1 at35716p2 at35716p3)
theorem at35717 : batch kept 35717 2 = true := by decide +kernel
theorem tested35717 : Done 35717 35719 := lane at35717
theorem at35719 : job kept 35719 = true := by decide +kernel
theorem tested35719 : Done 35719 35720 := one at35719
theorem at35720 : job kept 35720 = true := by decide +kernel
theorem tested35720 : Done 35720 35721 := one at35720
theorem at35721p0 : part 35721 0 = true := by decide +kernel
theorem at35721p1 : part 35721 1 = true := by decide +kernel
theorem at35721p2 : part 35721 2 = true := by decide +kernel
theorem at35721p3 : part 35721 3 = true := by decide +kernel
theorem tested35721 : Done 35721 35722 := one (join at35721p0 at35721p1 at35721p2 at35721p3)
theorem at35722 : job kept 35722 = true := by decide +kernel
theorem tested35722 : Done 35722 35723 := one at35722
theorem at35723 : job kept 35723 = true := by decide +kernel
theorem tested35723 : Done 35723 35724 := one at35723
theorem at35724 : job kept 35724 = true := by decide +kernel
theorem tested35724 : Done 35724 35725 := one at35724
theorem at35725 : job kept 35725 = true := by decide +kernel
theorem tested35725 : Done 35725 35726 := one at35725
theorem at35726 : batch kept 35726 2 = true := by decide +kernel
theorem tested35726 : Done 35726 35728 := lane at35726
theorem at35728 : job kept 35728 = true := by decide +kernel
theorem tested35728 : Done 35728 35729 := one at35728
theorem at35729 : job kept 35729 = true := by decide +kernel
theorem tested35729 : Done 35729 35730 := one at35729
theorem at35730 : job kept 35730 = true := by decide +kernel
theorem tested35730 : Done 35730 35731 := one at35730
theorem at35731 : job kept 35731 = true := by decide +kernel
theorem tested35731 : Done 35731 35732 := one at35731
theorem at35732 : batch kept 35732 2 = true := by decide +kernel
theorem tested35732 : Done 35732 35734 := lane at35732
theorem at35734p0 : part 35734 0 = true := by decide +kernel
theorem at35734p1 : part 35734 1 = true := by decide +kernel
theorem at35734p2 : part 35734 2 = true := by decide +kernel
theorem at35734p3 : part 35734 3 = true := by decide +kernel
theorem tested35734 : Done 35734 35735 := one (join at35734p0 at35734p1 at35734p2 at35734p3)
theorem at35735 : job kept 35735 = true := by decide +kernel
theorem tested35735 : Done 35735 35736 := one at35735
theorem at35736p0 : part 35736 0 = true := by decide +kernel
theorem at35736p1 : part 35736 1 = true := by decide +kernel
theorem at35736p2 : part 35736 2 = true := by decide +kernel
theorem at35736p3 : part 35736 3 = true := by decide +kernel
theorem tested35736 : Done 35736 35737 := one (join at35736p0 at35736p1 at35736p2 at35736p3)
theorem at35737p0 : part 35737 0 = true := by decide +kernel
theorem at35737p1 : part 35737 1 = true := by decide +kernel
theorem at35737p2 : part 35737 2 = true := by decide +kernel
theorem at35737p3 : part 35737 3 = true := by decide +kernel
theorem tested35737 : Done 35737 35738 := one (join at35737p0 at35737p1 at35737p2 at35737p3)
theorem at35738 : batch kept 35738 2 = true := by decide +kernel
theorem tested35738 : Done 35738 35740 := lane at35738
theorem at35740p0 : part 35740 0 = true := by decide +kernel
theorem at35740p1 : part 35740 1 = true := by decide +kernel
theorem at35740p2 : part 35740 2 = true := by decide +kernel
theorem at35740p3 : part 35740 3 = true := by decide +kernel
theorem tested35740 : Done 35740 35741 := one (join at35740p0 at35740p1 at35740p2 at35740p3)
theorem at35741 : batch kept 35741 2 = true := by decide +kernel
theorem tested35741 : Done 35741 35743 := lane at35741
theorem at35743 : job kept 35743 = true := by decide +kernel
theorem tested35743 : Done 35743 35744 := one at35743
theorem at35744 : job kept 35744 = true := by decide +kernel
theorem tested35744 : Done 35744 35745 := one at35744
theorem at35745p0 : part 35745 0 = true := by decide +kernel
theorem at35745p1 : part 35745 1 = true := by decide +kernel
theorem at35745p2 : part 35745 2 = true := by decide +kernel
theorem at35745p3 : part 35745 3 = true := by decide +kernel
theorem tested35745 : Done 35745 35746 := one (join at35745p0 at35745p1 at35745p2 at35745p3)
theorem at35746p0 : part 35746 0 = true := by decide +kernel
theorem at35746p1 : part 35746 1 = true := by decide +kernel
theorem at35746p2 : part 35746 2 = true := by decide +kernel
theorem at35746p3 : part 35746 3 = true := by decide +kernel
theorem tested35746 : Done 35746 35747 := one (join at35746p0 at35746p1 at35746p2 at35746p3)
theorem at35747 : job kept 35747 = true := by decide +kernel
theorem tested35747 : Done 35747 35748 := one at35747
theorem at35748 : job kept 35748 = true := by decide +kernel
theorem tested35748 : Done 35748 35749 := one at35748
theorem at35749 : job kept 35749 = true := by decide +kernel
theorem tested35749 : Done 35749 35750 := one at35749
theorem at35750 : job kept 35750 = true := by decide +kernel
theorem tested35750 : Done 35750 35751 := one at35750
theorem at35751 : job kept 35751 = true := by decide +kernel
theorem tested35751 : Done 35751 35752 := one at35751
theorem at35752 : job kept 35752 = true := by decide +kernel
theorem tested35752 : Done 35752 35753 := one at35752
theorem at35753 : job kept 35753 = true := by decide +kernel
theorem tested35753 : Done 35753 35754 := one at35753
theorem at35754 : job kept 35754 = true := by decide +kernel
theorem tested35754 : Done 35754 35755 := one at35754
theorem at35755 : job kept 35755 = true := by decide +kernel
theorem tested35755 : Done 35755 35756 := one at35755
theorem at35756 : job kept 35756 = true := by decide +kernel
theorem tested35756 : Done 35756 35757 := one at35756
theorem at35757 : job kept 35757 = true := by decide +kernel
theorem tested35757 : Done 35757 35758 := one at35757
theorem at35758 : job kept 35758 = true := by decide +kernel
theorem tested35758 : Done 35758 35759 := one at35758
theorem at35759 : job kept 35759 = true := by decide +kernel
theorem tested35759 : Done 35759 35760 := one at35759
theorem at35760 : job kept 35760 = true := by decide +kernel
theorem tested35760 : Done 35760 35761 := one at35760
theorem at35761p0 : part 35761 0 = true := by decide +kernel
theorem at35761p1 : part 35761 1 = true := by decide +kernel
theorem at35761p2 : part 35761 2 = true := by decide +kernel
theorem at35761p3 : part 35761 3 = true := by decide +kernel
theorem tested35761 : Done 35761 35762 := one (join at35761p0 at35761p1 at35761p2 at35761p3)
theorem at35762 : batch kept 35762 2 = true := by decide +kernel
theorem tested35762 : Done 35762 35764 := lane at35762
theorem at35764p0 : part 35764 0 = true := by decide +kernel
theorem at35764p1 : part 35764 1 = true := by decide +kernel
theorem at35764p2 : part 35764 2 = true := by decide +kernel
theorem at35764p3 : part 35764 3 = true := by decide +kernel
theorem tested35764 : Done 35764 35765 := one (join at35764p0 at35764p1 at35764p2 at35764p3)
theorem at35765 : job kept 35765 = true := by decide +kernel
theorem tested35765 : Done 35765 35766 := one at35765
theorem at35766 : job kept 35766 = true := by decide +kernel
theorem tested35766 : Done 35766 35767 := one at35766
theorem at35767 : batch kept 35767 2 = true := by decide +kernel
theorem tested35767 : Done 35767 35769 := lane at35767
theorem at35769p0 : part 35769 0 = true := by decide +kernel
theorem at35769p1 : part 35769 1 = true := by decide +kernel
theorem at35769p2 : part 35769 2 = true := by decide +kernel
theorem at35769p3 : part 35769 3 = true := by decide +kernel
theorem tested35769 : Done 35769 35770 := one (join at35769p0 at35769p1 at35769p2 at35769p3)
theorem at35770 : job kept 35770 = true := by decide +kernel
theorem tested35770 : Done 35770 35771 := one at35770
theorem at35771 : job kept 35771 = true := by decide +kernel
theorem tested35771 : Done 35771 35772 := one at35771
theorem at35772 : job kept 35772 = true := by decide +kernel
theorem tested35772 : Done 35772 35773 := one at35772
theorem at35773 : batch kept 35773 2 = true := by decide +kernel
theorem tested35773 : Done 35773 35775 := lane at35773
theorem at35775 : job kept 35775 = true := by decide +kernel
theorem tested35775 : Done 35775 35776 := one at35775
theorem at35776p0 : part 35776 0 = true := by decide +kernel
theorem at35776p1 : part 35776 1 = true := by decide +kernel
theorem at35776p2 : part 35776 2 = true := by decide +kernel
theorem at35776p3 : part 35776 3 = true := by decide +kernel
theorem tested35776 : Done 35776 35777 := one (join at35776p0 at35776p1 at35776p2 at35776p3)
theorem at35777 : job kept 35777 = true := by decide +kernel
theorem tested35777 : Done 35777 35778 := one at35777
theorem at35778 : job kept 35778 = true := by decide +kernel
theorem tested35778 : Done 35778 35779 := one at35778

theorem page35593 : Done 35593 35779 :=
  (pair (pair (pair (pair (pair (pair (pair tested35593 tested35594) (pair tested35595 (pair tested35596 tested35597))) (pair (pair tested35599 tested35600) (pair tested35601 (pair tested35602 tested35603)))) (pair (pair (pair tested35604 tested35605) (pair tested35606 (pair tested35608 tested35609))) (pair (pair tested35610 (pair tested35611 tested35612)) (pair tested35614 (pair tested35615 tested35616))))) (pair (pair (pair (pair tested35617 tested35618) (pair tested35619 (pair tested35620 tested35621))) (pair (pair tested35622 tested35623) (pair tested35624 (pair tested35625 tested35626)))) (pair (pair (pair tested35627 tested35628) (pair tested35629 (pair tested35630 tested35631))) (pair (pair tested35632 (pair tested35633 tested35634)) (pair tested35635 (pair tested35636 tested35637)))))) (pair (pair (pair (pair (pair tested35638 tested35639) (pair tested35640 (pair tested35641 tested35642))) (pair (pair tested35644 tested35645) (pair tested35646 (pair tested35647 tested35649)))) (pair (pair (pair tested35650 tested35651) (pair tested35652 (pair tested35653 tested35654))) (pair (pair tested35656 (pair tested35657 tested35658)) (pair tested35659 (pair tested35660 tested35661))))) (pair (pair (pair (pair tested35662 tested35663) (pair tested35664 (pair tested35665 tested35666))) (pair (pair tested35667 (pair tested35668 tested35669)) (pair tested35670 (pair tested35671 tested35672)))) (pair (pair (pair tested35673 tested35674) (pair tested35675 (pair tested35676 tested35677))) (pair (pair tested35679 (pair tested35680 tested35681)) (pair tested35682 (pair tested35683 tested35684))))))) (pair (pair (pair (pair (pair (pair tested35685 tested35686) (pair tested35687 (pair tested35688 tested35689))) (pair (pair tested35690 tested35691) (pair tested35692 (pair tested35693 tested35694)))) (pair (pair (pair tested35695 tested35696) (pair tested35697 (pair tested35698 tested35699))) (pair (pair tested35700 (pair tested35701 tested35702)) (pair tested35704 (pair tested35705 tested35706))))) (pair (pair (pair (pair tested35707 tested35708) (pair tested35709 (pair tested35710 tested35711))) (pair (pair tested35712 tested35713) (pair tested35714 (pair tested35715 tested35716)))) (pair (pair (pair tested35717 tested35719) (pair tested35720 (pair tested35721 tested35722))) (pair (pair tested35723 (pair tested35724 tested35725)) (pair tested35726 (pair tested35728 tested35729)))))) (pair (pair (pair (pair (pair tested35730 tested35731) (pair tested35732 (pair tested35734 tested35735))) (pair (pair tested35736 tested35737) (pair tested35738 (pair tested35740 tested35741)))) (pair (pair (pair tested35743 tested35744) (pair tested35745 (pair tested35746 tested35747))) (pair (pair tested35748 (pair tested35749 tested35750)) (pair tested35751 (pair tested35752 tested35753))))) (pair (pair (pair (pair tested35754 tested35755) (pair tested35756 (pair tested35757 tested35758))) (pair (pair tested35759 (pair tested35760 tested35761)) (pair tested35762 (pair tested35764 tested35765)))) (pair (pair (pair tested35766 tested35767) (pair tested35769 (pair tested35770 tested35771))) (pair (pair tested35772 (pair tested35773 tested35775)) (pair tested35776 (pair tested35777 tested35778))))))))

end A366724.Junco
#print axioms A366724.Junco.page35593
