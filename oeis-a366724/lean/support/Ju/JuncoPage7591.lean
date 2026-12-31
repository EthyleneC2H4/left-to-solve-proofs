import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at7591 : job kept 7591 = true := by decide +kernel
theorem tested7591 : Done 7591 7592 := one at7591
theorem at7592 : job kept 7592 = true := by decide +kernel
theorem tested7592 : Done 7592 7593 := one at7592
theorem at7593 : job kept 7593 = true := by decide +kernel
theorem tested7593 : Done 7593 7594 := one at7593
theorem at7594p0 : part 7594 0 = true := by decide +kernel
theorem at7594p1 : part 7594 1 = true := by decide +kernel
theorem at7594p2 : part 7594 2 = true := by decide +kernel
theorem at7594p3 : part 7594 3 = true := by decide +kernel
theorem tested7594 : Done 7594 7595 := one (join at7594p0 at7594p1 at7594p2 at7594p3)
theorem at7595 : job kept 7595 = true := by decide +kernel
theorem tested7595 : Done 7595 7596 := one at7595
theorem at7596p0 : part 7596 0 = true := by decide +kernel
theorem at7596p1 : part 7596 1 = true := by decide +kernel
theorem at7596p2 : part 7596 2 = true := by decide +kernel
theorem at7596p3 : part 7596 3 = true := by decide +kernel
theorem tested7596 : Done 7596 7597 := one (join at7596p0 at7596p1 at7596p2 at7596p3)
theorem at7597 : job kept 7597 = true := by decide +kernel
theorem tested7597 : Done 7597 7598 := one at7597
theorem at7598 : batch kept 7598 2 = true := by decide +kernel
theorem tested7598 : Done 7598 7600 := lane at7598
theorem at7600p0 : part 7600 0 = true := by decide +kernel
theorem at7600p1 : part 7600 1 = true := by decide +kernel
theorem at7600p2 : part 7600 2 = true := by decide +kernel
theorem at7600p3 : part 7600 3 = true := by decide +kernel
theorem tested7600 : Done 7600 7601 := one (join at7600p0 at7600p1 at7600p2 at7600p3)
theorem at7601 : job kept 7601 = true := by decide +kernel
theorem tested7601 : Done 7601 7602 := one at7601
theorem at7602 : job kept 7602 = true := by decide +kernel
theorem tested7602 : Done 7602 7603 := one at7602
theorem at7603 : job kept 7603 = true := by decide +kernel
theorem tested7603 : Done 7603 7604 := one at7603
theorem at7604 : job kept 7604 = true := by decide +kernel
theorem tested7604 : Done 7604 7605 := one at7604
theorem at7605 : job kept 7605 = true := by decide +kernel
theorem tested7605 : Done 7605 7606 := one at7605
theorem at7606p0 : part 7606 0 = true := by decide +kernel
theorem at7606p1 : part 7606 1 = true := by decide +kernel
theorem at7606p2 : part 7606 2 = true := by decide +kernel
theorem at7606p3 : part 7606 3 = true := by decide +kernel
theorem tested7606 : Done 7606 7607 := one (join at7606p0 at7606p1 at7606p2 at7606p3)
theorem at7607 : job kept 7607 = true := by decide +kernel
theorem tested7607 : Done 7607 7608 := one at7607
theorem at7608 : job kept 7608 = true := by decide +kernel
theorem tested7608 : Done 7608 7609 := one at7608
theorem at7609p0 : part 7609 0 = true := by decide +kernel
theorem at7609p1 : part 7609 1 = true := by decide +kernel
theorem at7609p2 : part 7609 2 = true := by decide +kernel
theorem at7609p3 : part 7609 3 = true := by decide +kernel
theorem tested7609 : Done 7609 7610 := one (join at7609p0 at7609p1 at7609p2 at7609p3)
theorem at7610 : job kept 7610 = true := by decide +kernel
theorem tested7610 : Done 7610 7611 := one at7610
theorem at7611 : job kept 7611 = true := by decide +kernel
theorem tested7611 : Done 7611 7612 := one at7611
theorem at7612 : job kept 7612 = true := by decide +kernel
theorem tested7612 : Done 7612 7613 := one at7612
theorem at7613 : job kept 7613 = true := by decide +kernel
theorem tested7613 : Done 7613 7614 := one at7613
theorem at7614 : job kept 7614 = true := by decide +kernel
theorem tested7614 : Done 7614 7615 := one at7614
theorem at7615 : job kept 7615 = true := by decide +kernel
theorem tested7615 : Done 7615 7616 := one at7615
theorem at7616 : job kept 7616 = true := by decide +kernel
theorem tested7616 : Done 7616 7617 := one at7616
theorem at7617 : job kept 7617 = true := by decide +kernel
theorem tested7617 : Done 7617 7618 := one at7617
theorem at7618 : job kept 7618 = true := by decide +kernel
theorem tested7618 : Done 7618 7619 := one at7618
theorem at7619 : job kept 7619 = true := by decide +kernel
theorem tested7619 : Done 7619 7620 := one at7619
theorem at7620 : job kept 7620 = true := by decide +kernel
theorem tested7620 : Done 7620 7621 := one at7620
theorem at7621 : job kept 7621 = true := by decide +kernel
theorem tested7621 : Done 7621 7622 := one at7621
theorem at7622 : batch kept 7622 2 = true := by decide +kernel
theorem tested7622 : Done 7622 7624 := lane at7622
theorem at7624p0 : part 7624 0 = true := by decide +kernel
theorem at7624p1 : part 7624 1 = true := by decide +kernel
theorem at7624p2 : part 7624 2 = true := by decide +kernel
theorem at7624p3 : part 7624 3 = true := by decide +kernel
theorem tested7624 : Done 7624 7625 := one (join at7624p0 at7624p1 at7624p2 at7624p3)
theorem at7625 : job kept 7625 = true := by decide +kernel
theorem tested7625 : Done 7625 7626 := one at7625
theorem at7626 : job kept 7626 = true := by decide +kernel
theorem tested7626 : Done 7626 7627 := one at7626
theorem at7627 : batch kept 7627 2 = true := by decide +kernel
theorem tested7627 : Done 7627 7629 := lane at7627
theorem at7629 : job kept 7629 = true := by decide +kernel
theorem tested7629 : Done 7629 7630 := one at7629
theorem at7630 : job kept 7630 = true := by decide +kernel
theorem tested7630 : Done 7630 7631 := one at7630
theorem at7631 : job kept 7631 = true := by decide +kernel
theorem tested7631 : Done 7631 7632 := one at7631
theorem at7632 : job kept 7632 = true := by decide +kernel
theorem tested7632 : Done 7632 7633 := one at7632
theorem at7633p0 : part 7633 0 = true := by decide +kernel
theorem at7633p1 : part 7633 1 = true := by decide +kernel
theorem at7633p2 : part 7633 2 = true := by decide +kernel
theorem at7633p3 : part 7633 3 = true := by decide +kernel
theorem tested7633 : Done 7633 7634 := one (join at7633p0 at7633p1 at7633p2 at7633p3)
theorem at7634 : batch kept 7634 2 = true := by decide +kernel
theorem tested7634 : Done 7634 7636 := lane at7634
theorem at7636p0 : part 7636 0 = true := by decide +kernel
theorem at7636p1 : part 7636 1 = true := by decide +kernel
theorem at7636p2 : part 7636 2 = true := by decide +kernel
theorem at7636p3 : part 7636 3 = true := by decide +kernel
theorem tested7636 : Done 7636 7637 := one (join at7636p0 at7636p1 at7636p2 at7636p3)
theorem at7637 : job kept 7637 = true := by decide +kernel
theorem tested7637 : Done 7637 7638 := one at7637
theorem at7638 : job kept 7638 = true := by decide +kernel
theorem tested7638 : Done 7638 7639 := one at7638
theorem at7639 : job kept 7639 = true := by decide +kernel
theorem tested7639 : Done 7639 7640 := one at7639
theorem at7640 : job kept 7640 = true := by decide +kernel
theorem tested7640 : Done 7640 7641 := one at7640
theorem at7641p0 : part 7641 0 = true := by decide +kernel
theorem at7641p1 : part 7641 1 = true := by decide +kernel
theorem at7641p2 : part 7641 2 = true := by decide +kernel
theorem at7641p3 : part 7641 3 = true := by decide +kernel
theorem tested7641 : Done 7641 7642 := one (join at7641p0 at7641p1 at7641p2 at7641p3)
theorem at7642 : job kept 7642 = true := by decide +kernel
theorem tested7642 : Done 7642 7643 := one at7642
theorem at7643 : job kept 7643 = true := by decide +kernel
theorem tested7643 : Done 7643 7644 := one at7643
theorem at7644 : job kept 7644 = true := by decide +kernel
theorem tested7644 : Done 7644 7645 := one at7644
theorem at7645 : job kept 7645 = true := by decide +kernel
theorem tested7645 : Done 7645 7646 := one at7645
theorem at7646 : batch kept 7646 2 = true := by decide +kernel
theorem tested7646 : Done 7646 7648 := lane at7646
theorem at7648 : job kept 7648 = true := by decide +kernel
theorem tested7648 : Done 7648 7649 := one at7648
theorem at7649 : job kept 7649 = true := by decide +kernel
theorem tested7649 : Done 7649 7650 := one at7649
theorem at7650 : job kept 7650 = true := by decide +kernel
theorem tested7650 : Done 7650 7651 := one at7650
theorem at7651 : job kept 7651 = true := by decide +kernel
theorem tested7651 : Done 7651 7652 := one at7651
theorem at7652 : batch kept 7652 2 = true := by decide +kernel
theorem tested7652 : Done 7652 7654 := lane at7652
theorem at7654p0 : part 7654 0 = true := by decide +kernel
theorem at7654p1 : part 7654 1 = true := by decide +kernel
theorem at7654p2 : part 7654 2 = true := by decide +kernel
theorem at7654p3 : part 7654 3 = true := by decide +kernel
theorem tested7654 : Done 7654 7655 := one (join at7654p0 at7654p1 at7654p2 at7654p3)
theorem at7655 : job kept 7655 = true := by decide +kernel
theorem tested7655 : Done 7655 7656 := one at7655
theorem at7656p0 : part 7656 0 = true := by decide +kernel
theorem at7656p1 : part 7656 1 = true := by decide +kernel
theorem at7656p2 : part 7656 2 = true := by decide +kernel
theorem at7656p3 : part 7656 3 = true := by decide +kernel
theorem tested7656 : Done 7656 7657 := one (join at7656p0 at7656p1 at7656p2 at7656p3)
theorem at7657p0 : part 7657 0 = true := by decide +kernel
theorem at7657p1 : part 7657 1 = true := by decide +kernel
theorem at7657p2 : part 7657 2 = true := by decide +kernel
theorem at7657p3 : part 7657 3 = true := by decide +kernel
theorem tested7657 : Done 7657 7658 := one (join at7657p0 at7657p1 at7657p2 at7657p3)
theorem at7658 : job kept 7658 = true := by decide +kernel
theorem tested7658 : Done 7658 7659 := one at7658
theorem at7659 : job kept 7659 = true := by decide +kernel
theorem tested7659 : Done 7659 7660 := one at7659
theorem at7660p0 : part 7660 0 = true := by decide +kernel
theorem at7660p1 : part 7660 1 = true := by decide +kernel
theorem at7660p2 : part 7660 2 = true := by decide +kernel
theorem at7660p3 : part 7660 3 = true := by decide +kernel
theorem tested7660 : Done 7660 7661 := one (join at7660p0 at7660p1 at7660p2 at7660p3)
theorem at7661 : batch kept 7661 2 = true := by decide +kernel
theorem tested7661 : Done 7661 7663 := lane at7661
theorem at7663 : job kept 7663 = true := by decide +kernel
theorem tested7663 : Done 7663 7664 := one at7663
theorem at7664 : job kept 7664 = true := by decide +kernel
theorem tested7664 : Done 7664 7665 := one at7664
theorem at7665p0 : part 7665 0 = true := by decide +kernel
theorem at7665p1 : part 7665 1 = true := by decide +kernel
theorem at7665p2 : part 7665 2 = true := by decide +kernel
theorem at7665p3 : part 7665 3 = true := by decide +kernel
theorem tested7665 : Done 7665 7666 := one (join at7665p0 at7665p1 at7665p2 at7665p3)
theorem at7666p0 : part 7666 0 = true := by decide +kernel
theorem at7666p1 : part 7666 1 = true := by decide +kernel
theorem at7666p2 : part 7666 2 = true := by decide +kernel
theorem at7666p3 : part 7666 3 = true := by decide +kernel
theorem tested7666 : Done 7666 7667 := one (join at7666p0 at7666p1 at7666p2 at7666p3)
theorem at7667 : job kept 7667 = true := by decide +kernel
theorem tested7667 : Done 7667 7668 := one at7667
theorem at7668 : job kept 7668 = true := by decide +kernel
theorem tested7668 : Done 7668 7669 := one at7668
theorem at7669 : job kept 7669 = true := by decide +kernel
theorem tested7669 : Done 7669 7670 := one at7669
theorem at7670 : job kept 7670 = true := by decide +kernel
theorem tested7670 : Done 7670 7671 := one at7670
theorem at7671 : job kept 7671 = true := by decide +kernel
theorem tested7671 : Done 7671 7672 := one at7671
theorem at7672 : job kept 7672 = true := by decide +kernel
theorem tested7672 : Done 7672 7673 := one at7672
theorem at7673 : job kept 7673 = true := by decide +kernel
theorem tested7673 : Done 7673 7674 := one at7673
theorem at7674p0 : part 7674 0 = true := by decide +kernel
theorem at7674p1 : part 7674 1 = true := by decide +kernel
theorem at7674p2 : part 7674 2 = true := by decide +kernel
theorem at7674p3 : part 7674 3 = true := by decide +kernel
theorem tested7674 : Done 7674 7675 := one (join at7674p0 at7674p1 at7674p2 at7674p3)
theorem at7675 : job kept 7675 = true := by decide +kernel
theorem tested7675 : Done 7675 7676 := one at7675
theorem at7676 : batch kept 7676 2 = true := by decide +kernel
theorem tested7676 : Done 7676 7678 := lane at7676
theorem at7678 : job kept 7678 = true := by decide +kernel
theorem tested7678 : Done 7678 7679 := one at7678
theorem at7679 : job kept 7679 = true := by decide +kernel
theorem tested7679 : Done 7679 7680 := one at7679
theorem at7680 : job kept 7680 = true := by decide +kernel
theorem tested7680 : Done 7680 7681 := one at7680
theorem at7681p0 : part 7681 0 = true := by decide +kernel
theorem at7681p1 : part 7681 1 = true := by decide +kernel
theorem at7681p2 : part 7681 2 = true := by decide +kernel
theorem at7681p3 : part 7681 3 = true := by decide +kernel
theorem tested7681 : Done 7681 7682 := one (join at7681p0 at7681p1 at7681p2 at7681p3)
theorem at7682 : batch kept 7682 2 = true := by decide +kernel
theorem tested7682 : Done 7682 7684 := lane at7682
theorem at7684p0 : part 7684 0 = true := by decide +kernel
theorem at7684p1 : part 7684 1 = true := by decide +kernel
theorem at7684p2 : part 7684 2 = true := by decide +kernel
theorem at7684p3 : part 7684 3 = true := by decide +kernel
theorem tested7684 : Done 7684 7685 := one (join at7684p0 at7684p1 at7684p2 at7684p3)
theorem at7685 : job kept 7685 = true := by decide +kernel
theorem tested7685 : Done 7685 7686 := one at7685
theorem at7686 : job kept 7686 = true := by decide +kernel
theorem tested7686 : Done 7686 7687 := one at7686
theorem at7687 : job kept 7687 = true := by decide +kernel
theorem tested7687 : Done 7687 7688 := one at7687
theorem at7688 : job kept 7688 = true := by decide +kernel
theorem tested7688 : Done 7688 7689 := one at7688
theorem at7689p0 : part 7689 0 = true := by decide +kernel
theorem at7689p1 : part 7689 1 = true := by decide +kernel
theorem at7689p2 : part 7689 2 = true := by decide +kernel
theorem at7689p3 : part 7689 3 = true := by decide +kernel
theorem tested7689 : Done 7689 7690 := one (join at7689p0 at7689p1 at7689p2 at7689p3)
theorem at7690 : job kept 7690 = true := by decide +kernel
theorem tested7690 : Done 7690 7691 := one at7690
theorem at7691 : job kept 7691 = true := by decide +kernel
theorem tested7691 : Done 7691 7692 := one at7691
theorem at7692 : job kept 7692 = true := by decide +kernel
theorem tested7692 : Done 7692 7693 := one at7692
theorem at7693 : job kept 7693 = true := by decide +kernel
theorem tested7693 : Done 7693 7694 := one at7693
theorem at7694 : job kept 7694 = true := by decide +kernel
theorem tested7694 : Done 7694 7695 := one at7694
theorem at7695 : job kept 7695 = true := by decide +kernel
theorem tested7695 : Done 7695 7696 := one at7695
theorem at7696p0 : part 7696 0 = true := by decide +kernel
theorem at7696p1 : part 7696 1 = true := by decide +kernel
theorem at7696p2 : part 7696 2 = true := by decide +kernel
theorem at7696p3 : part 7696 3 = true := by decide +kernel
theorem tested7696 : Done 7696 7697 := one (join at7696p0 at7696p1 at7696p2 at7696p3)
theorem at7697 : batch kept 7697 2 = true := by decide +kernel
theorem tested7697 : Done 7697 7699 := lane at7697
theorem at7699 : job kept 7699 = true := by decide +kernel
theorem tested7699 : Done 7699 7700 := one at7699
theorem at7700 : job kept 7700 = true := by decide +kernel
theorem tested7700 : Done 7700 7701 := one at7700
theorem at7701 : job kept 7701 = true := by decide +kernel
theorem tested7701 : Done 7701 7702 := one at7701
theorem at7702 : job kept 7702 = true := by decide +kernel
theorem tested7702 : Done 7702 7703 := one at7702
theorem at7703 : job kept 7703 = true := by decide +kernel
theorem tested7703 : Done 7703 7704 := one at7703
theorem at7704 : job kept 7704 = true := by decide +kernel
theorem tested7704 : Done 7704 7705 := one at7704
theorem at7705p0 : part 7705 0 = true := by decide +kernel
theorem at7705p1 : part 7705 1 = true := by decide +kernel
theorem at7705p2 : part 7705 2 = true := by decide +kernel
theorem at7705p3 : part 7705 3 = true := by decide +kernel
theorem tested7705 : Done 7705 7706 := one (join at7705p0 at7705p1 at7705p2 at7705p3)
theorem at7706 : batch kept 7706 2 = true := by decide +kernel
theorem tested7706 : Done 7706 7708 := lane at7706
theorem at7708p0 : part 7708 0 = true := by decide +kernel
theorem at7708p1 : part 7708 1 = true := by decide +kernel
theorem at7708p2 : part 7708 2 = true := by decide +kernel
theorem at7708p3 : part 7708 3 = true := by decide +kernel
theorem tested7708 : Done 7708 7709 := one (join at7708p0 at7708p1 at7708p2 at7708p3)
theorem at7709 : job kept 7709 = true := by decide +kernel
theorem tested7709 : Done 7709 7710 := one at7709
theorem at7710 : job kept 7710 = true := by decide +kernel
theorem tested7710 : Done 7710 7711 := one at7710
theorem at7711 : job kept 7711 = true := by decide +kernel
theorem tested7711 : Done 7711 7712 := one at7711
theorem at7712 : job kept 7712 = true := by decide +kernel
theorem tested7712 : Done 7712 7713 := one at7712
theorem at7713 : job kept 7713 = true := by decide +kernel
theorem tested7713 : Done 7713 7714 := one at7713
theorem at7714p0 : part 7714 0 = true := by decide +kernel
theorem at7714p1 : part 7714 1 = true := by decide +kernel
theorem at7714p2 : part 7714 2 = true := by decide +kernel
theorem at7714p3 : part 7714 3 = true := by decide +kernel
theorem tested7714 : Done 7714 7715 := one (join at7714p0 at7714p1 at7714p2 at7714p3)
theorem at7715 : job kept 7715 = true := by decide +kernel
theorem tested7715 : Done 7715 7716 := one at7715
theorem at7716p0 : part 7716 0 = true := by decide +kernel
theorem at7716p1 : part 7716 1 = true := by decide +kernel
theorem at7716p2 : part 7716 2 = true := by decide +kernel
theorem at7716p3 : part 7716 3 = true := by decide +kernel
theorem tested7716 : Done 7716 7717 := one (join at7716p0 at7716p1 at7716p2 at7716p3)
theorem at7717 : batch kept 7717 2 = true := by decide +kernel
theorem tested7717 : Done 7717 7719 := lane at7717
theorem at7719 : job kept 7719 = true := by decide +kernel
theorem tested7719 : Done 7719 7720 := one at7719
theorem at7720p0 : part 7720 0 = true := by decide +kernel
theorem at7720p1 : part 7720 1 = true := by decide +kernel
theorem at7720p2 : part 7720 2 = true := by decide +kernel
theorem at7720p3 : part 7720 3 = true := by decide +kernel
theorem tested7720 : Done 7720 7721 := one (join at7720p0 at7720p1 at7720p2 at7720p3)
theorem at7721 : job kept 7721 = true := by decide +kernel
theorem tested7721 : Done 7721 7722 := one at7721
theorem at7722 : job kept 7722 = true := by decide +kernel
theorem tested7722 : Done 7722 7723 := one at7722
theorem at7723 : job kept 7723 = true := by decide +kernel
theorem tested7723 : Done 7723 7724 := one at7723
theorem at7724 : batch kept 7724 2 = true := by decide +kernel
theorem tested7724 : Done 7724 7726 := lane at7724
theorem at7726p0 : part 7726 0 = true := by decide +kernel
theorem at7726p1 : part 7726 1 = true := by decide +kernel
theorem at7726p2 : part 7726 2 = true := by decide +kernel
theorem at7726p3 : part 7726 3 = true := by decide +kernel
theorem tested7726 : Done 7726 7727 := one (join at7726p0 at7726p1 at7726p2 at7726p3)
theorem at7727 : job kept 7727 = true := by decide +kernel
theorem tested7727 : Done 7727 7728 := one at7727
theorem at7728 : job kept 7728 = true := by decide +kernel
theorem tested7728 : Done 7728 7729 := one at7728
theorem at7729p0 : part 7729 0 = true := by decide +kernel
theorem at7729p1 : part 7729 1 = true := by decide +kernel
theorem at7729p2 : part 7729 2 = true := by decide +kernel
theorem at7729p3 : part 7729 3 = true := by decide +kernel
theorem tested7729 : Done 7729 7730 := one (join at7729p0 at7729p1 at7729p2 at7729p3)
theorem at7730 : batch kept 7730 2 = true := by decide +kernel
theorem tested7730 : Done 7730 7732 := lane at7730
theorem at7732 : job kept 7732 = true := by decide +kernel
theorem tested7732 : Done 7732 7733 := one at7732
theorem at7733 : job kept 7733 = true := by decide +kernel
theorem tested7733 : Done 7733 7734 := one at7733
theorem at7734 : job kept 7734 = true := by decide +kernel
theorem tested7734 : Done 7734 7735 := one at7734
theorem at7735 : job kept 7735 = true := by decide +kernel
theorem tested7735 : Done 7735 7736 := one at7735
theorem at7736 : job kept 7736 = true := by decide +kernel
theorem tested7736 : Done 7736 7737 := one at7736
theorem at7737p0 : part 7737 0 = true := by decide +kernel
theorem at7737p1 : part 7737 1 = true := by decide +kernel
theorem at7737p2 : part 7737 2 = true := by decide +kernel
theorem at7737p3 : part 7737 3 = true := by decide +kernel
theorem tested7737 : Done 7737 7738 := one (join at7737p0 at7737p1 at7737p2 at7737p3)
theorem at7738 : job kept 7738 = true := by decide +kernel
theorem tested7738 : Done 7738 7739 := one at7738
theorem at7739 : job kept 7739 = true := by decide +kernel
theorem tested7739 : Done 7739 7740 := one at7739
theorem at7740 : job kept 7740 = true := by decide +kernel
theorem tested7740 : Done 7740 7741 := one at7740
theorem at7741 : job kept 7741 = true := by decide +kernel
theorem tested7741 : Done 7741 7742 := one at7741
theorem at7742 : batch kept 7742 2 = true := by decide +kernel
theorem tested7742 : Done 7742 7744 := lane at7742
theorem at7744p0 : part 7744 0 = true := by decide +kernel
theorem at7744p1 : part 7744 1 = true := by decide +kernel
theorem at7744p2 : part 7744 2 = true := by decide +kernel
theorem at7744p3 : part 7744 3 = true := by decide +kernel
theorem tested7744 : Done 7744 7745 := one (join at7744p0 at7744p1 at7744p2 at7744p3)
theorem at7745 : job kept 7745 = true := by decide +kernel
theorem tested7745 : Done 7745 7746 := one at7745
theorem at7746 : job kept 7746 = true := by decide +kernel
theorem tested7746 : Done 7746 7747 := one at7746
theorem at7747 : job kept 7747 = true := by decide +kernel
theorem tested7747 : Done 7747 7748 := one at7747
theorem at7748 : job kept 7748 = true := by decide +kernel
theorem tested7748 : Done 7748 7749 := one at7748
theorem at7749 : job kept 7749 = true := by decide +kernel
theorem tested7749 : Done 7749 7750 := one at7749
theorem at7750p0 : part 7750 0 = true := by decide +kernel
theorem at7750p1 : part 7750 1 = true := by decide +kernel
theorem at7750p2 : part 7750 2 = true := by decide +kernel
theorem at7750p3 : part 7750 3 = true := by decide +kernel
theorem tested7750 : Done 7750 7751 := one (join at7750p0 at7750p1 at7750p2 at7750p3)
theorem at7751 : job kept 7751 = true := by decide +kernel
theorem tested7751 : Done 7751 7752 := one at7751
theorem at7752 : job kept 7752 = true := by decide +kernel
theorem tested7752 : Done 7752 7753 := one at7752
theorem at7753p0 : part 7753 0 = true := by decide +kernel
theorem at7753p1 : part 7753 1 = true := by decide +kernel
theorem at7753p2 : part 7753 2 = true := by decide +kernel
theorem at7753p3 : part 7753 3 = true := by decide +kernel
theorem tested7753 : Done 7753 7754 := one (join at7753p0 at7753p1 at7753p2 at7753p3)
theorem at7754 : job kept 7754 = true := by decide +kernel
theorem tested7754 : Done 7754 7755 := one at7754
theorem at7755 : job kept 7755 = true := by decide +kernel
theorem tested7755 : Done 7755 7756 := one at7755
theorem at7756p0 : part 7756 0 = true := by decide +kernel
theorem at7756p1 : part 7756 1 = true := by decide +kernel
theorem at7756p2 : part 7756 2 = true := by decide +kernel
theorem at7756p3 : part 7756 3 = true := by decide +kernel
theorem tested7756 : Done 7756 7757 := one (join at7756p0 at7756p1 at7756p2 at7756p3)
theorem at7757 : job kept 7757 = true := by decide +kernel
theorem tested7757 : Done 7757 7758 := one at7757
theorem at7758 : job kept 7758 = true := by decide +kernel
theorem tested7758 : Done 7758 7759 := one at7758
theorem at7759 : job kept 7759 = true := by decide +kernel
theorem tested7759 : Done 7759 7760 := one at7759
theorem at7760 : job kept 7760 = true := by decide +kernel
theorem tested7760 : Done 7760 7761 := one at7760
theorem at7761p0 : part 7761 0 = true := by decide +kernel
theorem at7761p1 : part 7761 1 = true := by decide +kernel
theorem at7761p2 : part 7761 2 = true := by decide +kernel
theorem at7761p3 : part 7761 3 = true := by decide +kernel
theorem tested7761 : Done 7761 7762 := one (join at7761p0 at7761p1 at7761p2 at7761p3)
theorem at7762 : job kept 7762 = true := by decide +kernel
theorem tested7762 : Done 7762 7763 := one at7762
theorem at7763 : job kept 7763 = true := by decide +kernel
theorem tested7763 : Done 7763 7764 := one at7763
theorem at7764p0 : part 7764 0 = true := by decide +kernel
theorem at7764p1 : part 7764 1 = true := by decide +kernel
theorem at7764p2 : part 7764 2 = true := by decide +kernel
theorem at7764p3 : part 7764 3 = true := by decide +kernel
theorem tested7764 : Done 7764 7765 := one (join at7764p0 at7764p1 at7764p2 at7764p3)
theorem at7765 : job kept 7765 = true := by decide +kernel
theorem tested7765 : Done 7765 7766 := one at7765
theorem at7766 : batch kept 7766 2 = true := by decide +kernel
theorem tested7766 : Done 7766 7768 := lane at7766
theorem at7768 : job kept 7768 = true := by decide +kernel
theorem tested7768 : Done 7768 7769 := one at7768
theorem at7769 : job kept 7769 = true := by decide +kernel
theorem tested7769 : Done 7769 7770 := one at7769
theorem at7770 : job kept 7770 = true := by decide +kernel
theorem tested7770 : Done 7770 7771 := one at7770
theorem at7771 : job kept 7771 = true := by decide +kernel
theorem tested7771 : Done 7771 7772 := one at7771
theorem at7772 : batch kept 7772 2 = true := by decide +kernel
theorem tested7772 : Done 7772 7774 := lane at7772
theorem at7774p0 : part 7774 0 = true := by decide +kernel
theorem at7774p1 : part 7774 1 = true := by decide +kernel
theorem at7774p2 : part 7774 2 = true := by decide +kernel
theorem at7774p3 : part 7774 3 = true := by decide +kernel
theorem tested7774 : Done 7774 7775 := one (join at7774p0 at7774p1 at7774p2 at7774p3)
theorem at7775 : job kept 7775 = true := by decide +kernel
theorem tested7775 : Done 7775 7776 := one at7775
theorem at7776p0 : part 7776 0 = true := by decide +kernel
theorem at7776p1 : part 7776 1 = true := by decide +kernel
theorem at7776p2 : part 7776 2 = true := by decide +kernel
theorem at7776p3 : part 7776 3 = true := by decide +kernel
theorem tested7776 : Done 7776 7777 := one (join at7776p0 at7776p1 at7776p2 at7776p3)
theorem at7777p0 : part 7777 0 = true := by decide +kernel
theorem at7777p1 : part 7777 1 = true := by decide +kernel
theorem at7777p2 : part 7777 2 = true := by decide +kernel
theorem at7777p3 : part 7777 3 = true := by decide +kernel
theorem tested7777 : Done 7777 7778 := one (join at7777p0 at7777p1 at7777p2 at7777p3)
theorem at7778 : job kept 7778 = true := by decide +kernel
theorem tested7778 : Done 7778 7779 := one at7778
theorem at7779 : job kept 7779 = true := by decide +kernel
theorem tested7779 : Done 7779 7780 := one at7779
theorem at7780p0 : part 7780 0 = true := by decide +kernel
theorem at7780p1 : part 7780 1 = true := by decide +kernel
theorem at7780p2 : part 7780 2 = true := by decide +kernel
theorem at7780p3 : part 7780 3 = true := by decide +kernel
theorem tested7780 : Done 7780 7781 := one (join at7780p0 at7780p1 at7780p2 at7780p3)
theorem at7781 : batch kept 7781 2 = true := by decide +kernel
theorem tested7781 : Done 7781 7783 := lane at7781

theorem page7591 : Done 7591 7783 :=
  (pair (pair (pair (pair (pair (pair (pair tested7591 tested7592) (pair tested7593 (pair tested7594 tested7595))) (pair (pair tested7596 tested7597) (pair tested7598 (pair tested7600 tested7601)))) (pair (pair (pair tested7602 tested7603) (pair tested7604 (pair tested7605 tested7606))) (pair (pair tested7607 (pair tested7608 tested7609)) (pair tested7610 (pair tested7611 tested7612))))) (pair (pair (pair (pair tested7613 tested7614) (pair tested7615 (pair tested7616 tested7617))) (pair (pair tested7618 (pair tested7619 tested7620)) (pair tested7621 (pair tested7622 tested7624)))) (pair (pair (pair tested7625 tested7626) (pair tested7627 (pair tested7629 tested7630))) (pair (pair tested7631 (pair tested7632 tested7633)) (pair tested7634 (pair tested7636 tested7637)))))) (pair (pair (pair (pair (pair tested7638 tested7639) (pair tested7640 (pair tested7641 tested7642))) (pair (pair tested7643 (pair tested7644 tested7645)) (pair tested7646 (pair tested7648 tested7649)))) (pair (pair (pair tested7650 tested7651) (pair tested7652 (pair tested7654 tested7655))) (pair (pair tested7656 (pair tested7657 tested7658)) (pair tested7659 (pair tested7660 tested7661))))) (pair (pair (pair (pair tested7663 tested7664) (pair tested7665 (pair tested7666 tested7667))) (pair (pair tested7668 (pair tested7669 tested7670)) (pair tested7671 (pair tested7672 tested7673)))) (pair (pair (pair tested7674 tested7675) (pair tested7676 (pair tested7678 tested7679))) (pair (pair tested7680 (pair tested7681 tested7682)) (pair tested7684 (pair tested7685 tested7686))))))) (pair (pair (pair (pair (pair (pair tested7687 tested7688) (pair tested7689 (pair tested7690 tested7691))) (pair (pair tested7692 tested7693) (pair tested7694 (pair tested7695 tested7696)))) (pair (pair (pair tested7697 tested7699) (pair tested7700 (pair tested7701 tested7702))) (pair (pair tested7703 (pair tested7704 tested7705)) (pair tested7706 (pair tested7708 tested7709))))) (pair (pair (pair (pair tested7710 tested7711) (pair tested7712 (pair tested7713 tested7714))) (pair (pair tested7715 (pair tested7716 tested7717)) (pair tested7719 (pair tested7720 tested7721)))) (pair (pair (pair tested7722 tested7723) (pair tested7724 (pair tested7726 tested7727))) (pair (pair tested7728 (pair tested7729 tested7730)) (pair tested7732 (pair tested7733 tested7734)))))) (pair (pair (pair (pair (pair tested7735 tested7736) (pair tested7737 (pair tested7738 tested7739))) (pair (pair tested7740 (pair tested7741 tested7742)) (pair tested7744 (pair tested7745 tested7746)))) (pair (pair (pair tested7747 tested7748) (pair tested7749 (pair tested7750 tested7751))) (pair (pair tested7752 (pair tested7753 tested7754)) (pair tested7755 (pair tested7756 tested7757))))) (pair (pair (pair (pair tested7758 tested7759) (pair tested7760 (pair tested7761 tested7762))) (pair (pair tested7763 (pair tested7764 tested7765)) (pair tested7766 (pair tested7768 tested7769)))) (pair (pair (pair tested7770 tested7771) (pair tested7772 (pair tested7774 tested7775))) (pair (pair tested7776 (pair tested7777 tested7778)) (pair tested7779 (pair tested7780 tested7781))))))))

end A366724.Junco
#print axioms A366724.Junco.page7591
