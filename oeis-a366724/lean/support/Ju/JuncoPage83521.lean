import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at83521 : job kept 83521 = true := by decide +kernel
theorem tested83521 : Done 83521 83522 := one at83521
theorem at83522 : batch kept 83522 2 = true := by decide +kernel
theorem tested83522 : Done 83522 83524 := lane at83522
theorem at83524 : job kept 83524 = true := by decide +kernel
theorem tested83524 : Done 83524 83525 := one at83524
theorem at83525 : job kept 83525 = true := by decide +kernel
theorem tested83525 : Done 83525 83526 := one at83525
theorem at83526 : job kept 83526 = true := by decide +kernel
theorem tested83526 : Done 83526 83527 := one at83526
theorem at83527 : batch kept 83527 2 = true := by decide +kernel
theorem tested83527 : Done 83527 83529 := lane at83527
theorem at83529 : job kept 83529 = true := by decide +kernel
theorem tested83529 : Done 83529 83530 := one at83529
theorem at83530 : job kept 83530 = true := by decide +kernel
theorem tested83530 : Done 83530 83531 := one at83530
theorem at83531 : batch kept 83531 3 = true := by decide +kernel
theorem tested83531 : Done 83531 83534 := lane at83531
theorem at83534 : batch kept 83534 2 = true := by decide +kernel
theorem tested83534 : Done 83534 83536 := lane at83534
theorem at83536 : job kept 83536 = true := by decide +kernel
theorem tested83536 : Done 83536 83537 := one at83536
theorem at83537 : batch kept 83537 2 = true := by decide +kernel
theorem tested83537 : Done 83537 83539 := lane at83537
theorem at83539 : job kept 83539 = true := by decide +kernel
theorem tested83539 : Done 83539 83540 := one at83539
theorem at83540 : batch kept 83540 3 = true := by decide +kernel
theorem tested83540 : Done 83540 83543 := lane at83540
theorem at83543 : job kept 83543 = true := by decide +kernel
theorem tested83543 : Done 83543 83544 := one at83543
theorem at83544 : job kept 83544 = true := by decide +kernel
theorem tested83544 : Done 83544 83545 := one at83544
theorem at83545 : job kept 83545 = true := by decide +kernel
theorem tested83545 : Done 83545 83546 := one at83545
theorem at83546 : batch kept 83546 2 = true := by decide +kernel
theorem tested83546 : Done 83546 83548 := lane at83546
theorem at83548 : batch kept 83548 2 = true := by decide +kernel
theorem tested83548 : Done 83548 83550 := lane at83548
theorem at83550 : job kept 83550 = true := by decide +kernel
theorem tested83550 : Done 83550 83551 := one at83550
theorem at83551 : batch kept 83551 2 = true := by decide +kernel
theorem tested83551 : Done 83551 83553 := lane at83551
theorem at83553 : job kept 83553 = true := by decide +kernel
theorem tested83553 : Done 83553 83554 := one at83553
theorem at83554 : job kept 83554 = true := by decide +kernel
theorem tested83554 : Done 83554 83555 := one at83554
theorem at83555 : batch kept 83555 2 = true := by decide +kernel
theorem tested83555 : Done 83555 83557 := lane at83555
theorem at83557 : batch kept 83557 3 = true := by decide +kernel
theorem tested83557 : Done 83557 83560 := lane at83557
theorem at83560 : job kept 83560 = true := by decide +kernel
theorem tested83560 : Done 83560 83561 := one at83560
theorem at83561 : batch kept 83561 2 = true := by decide +kernel
theorem tested83561 : Done 83561 83563 := lane at83561
theorem at83563 : batch kept 83563 3 = true := by decide +kernel
theorem tested83563 : Done 83563 83566 := lane at83563
theorem at83566 : batch kept 83566 2 = true := by decide +kernel
theorem tested83566 : Done 83566 83568 := lane at83566
theorem at83568 : job kept 83568 = true := by decide +kernel
theorem tested83568 : Done 83568 83569 := one at83568
theorem at83569 : job kept 83569 = true := by decide +kernel
theorem tested83569 : Done 83569 83570 := one at83569
theorem at83570 : batch kept 83570 2 = true := by decide +kernel
theorem tested83570 : Done 83570 83572 := lane at83570
theorem at83572 : job kept 83572 = true := by decide +kernel
theorem tested83572 : Done 83572 83573 := one at83572
theorem at83573 : batch kept 83573 2 = true := by decide +kernel
theorem tested83573 : Done 83573 83575 := lane at83573
theorem at83575 : batch kept 83575 2 = true := by decide +kernel
theorem tested83575 : Done 83575 83577 := lane at83575
theorem at83577 : batch kept 83577 2 = true := by decide +kernel
theorem tested83577 : Done 83577 83579 := lane at83577
theorem at83579 : batch kept 83579 2 = true := by decide +kernel
theorem tested83579 : Done 83579 83581 := lane at83579
theorem at83581 : batch kept 83581 3 = true := by decide +kernel
theorem tested83581 : Done 83581 83584 := lane at83581
theorem at83584 : job kept 83584 = true := by decide +kernel
theorem tested83584 : Done 83584 83585 := one at83584
theorem at83585 : batch kept 83585 2 = true := by decide +kernel
theorem tested83585 : Done 83585 83587 := lane at83585
theorem at83587 : batch kept 83587 3 = true := by decide +kernel
theorem tested83587 : Done 83587 83590 := lane at83587
theorem at83590 : batch kept 83590 2 = true := by decide +kernel
theorem tested83590 : Done 83590 83592 := lane at83590
theorem at83592 : job kept 83592 = true := by decide +kernel
theorem tested83592 : Done 83592 83593 := one at83592
theorem at83593 : job kept 83593 = true := by decide +kernel
theorem tested83593 : Done 83593 83594 := one at83593
theorem at83594 : batch kept 83594 2 = true := by decide +kernel
theorem tested83594 : Done 83594 83596 := lane at83594
theorem at83596p0 : part 83596 0 = true := by decide +kernel
theorem at83596p1 : part 83596 1 = true := by decide +kernel
theorem at83596p2 : part 83596 2 = true := by decide +kernel
theorem at83596p3 : part 83596 3 = true := by decide +kernel
theorem tested83596 : Done 83596 83597 := one (join at83596p0 at83596p1 at83596p2 at83596p3)
theorem at83597 : batch kept 83597 3 = true := by decide +kernel
theorem tested83597 : Done 83597 83600 := lane at83597
theorem at83600 : job kept 83600 = true := by decide +kernel
theorem tested83600 : Done 83600 83601 := one at83600
theorem at83601 : job kept 83601 = true := by decide +kernel
theorem tested83601 : Done 83601 83602 := one at83601
theorem at83602 : batch kept 83602 2 = true := by decide +kernel
theorem tested83602 : Done 83602 83604 := lane at83602
theorem at83604 : job kept 83604 = true := by decide +kernel
theorem tested83604 : Done 83604 83605 := one at83604
theorem at83605 : batch kept 83605 3 = true := by decide +kernel
theorem tested83605 : Done 83605 83608 := lane at83605
theorem at83608 : job kept 83608 = true := by decide +kernel
theorem tested83608 : Done 83608 83609 := one at83608
theorem at83609 : job kept 83609 = true := by decide +kernel
theorem tested83609 : Done 83609 83610 := one at83609
theorem at83610 : batch kept 83610 2 = true := by decide +kernel
theorem tested83610 : Done 83610 83612 := lane at83610
theorem at83612 : batch kept 83612 2 = true := by decide +kernel
theorem tested83612 : Done 83612 83614 := lane at83612
theorem at83614 : job kept 83614 = true := by decide +kernel
theorem tested83614 : Done 83614 83615 := one at83614
theorem at83615 : job kept 83615 = true := by decide +kernel
theorem tested83615 : Done 83615 83616 := one at83615
theorem at83616 : job kept 83616 = true := by decide +kernel
theorem tested83616 : Done 83616 83617 := one at83616
theorem at83617 : job kept 83617 = true := by decide +kernel
theorem tested83617 : Done 83617 83618 := one at83617
theorem at83618 : batch kept 83618 2 = true := by decide +kernel
theorem tested83618 : Done 83618 83620 := lane at83618
theorem at83620 : job kept 83620 = true := by decide +kernel
theorem tested83620 : Done 83620 83621 := one at83620
theorem at83621 : batch kept 83621 3 = true := by decide +kernel
theorem tested83621 : Done 83621 83624 := lane at83621
theorem at83624 : job kept 83624 = true := by decide +kernel
theorem tested83624 : Done 83624 83625 := one at83624
theorem at83625 : job kept 83625 = true := by decide +kernel
theorem tested83625 : Done 83625 83626 := one at83625
theorem at83626 : batch kept 83626 2 = true := by decide +kernel
theorem tested83626 : Done 83626 83628 := lane at83626
theorem at83628 : batch kept 83628 2 = true := by decide +kernel
theorem tested83628 : Done 83628 83630 := lane at83628
theorem at83630 : batch kept 83630 2 = true := by decide +kernel
theorem tested83630 : Done 83630 83632 := lane at83630
theorem at83632 : batch kept 83632 2 = true := by decide +kernel
theorem tested83632 : Done 83632 83634 := lane at83632
theorem at83634 : job kept 83634 = true := by decide +kernel
theorem tested83634 : Done 83634 83635 := one at83634
theorem at83635 : batch kept 83635 3 = true := by decide +kernel
theorem tested83635 : Done 83635 83638 := lane at83635
theorem at83638 : batch kept 83638 2 = true := by decide +kernel
theorem tested83638 : Done 83638 83640 := lane at83638
theorem at83640 : job kept 83640 = true := by decide +kernel
theorem tested83640 : Done 83640 83641 := one at83640
theorem at83641 : job kept 83641 = true := by decide +kernel
theorem tested83641 : Done 83641 83642 := one at83641
theorem at83642 : batch kept 83642 2 = true := by decide +kernel
theorem tested83642 : Done 83642 83644 := lane at83642
theorem at83644p0 : part 83644 0 = true := by decide +kernel
theorem at83644p1 : part 83644 1 = true := by decide +kernel
theorem at83644p2 : part 83644 2 = true := by decide +kernel
theorem at83644p3 : part 83644 3 = true := by decide +kernel
theorem tested83644 : Done 83644 83645 := one (join at83644p0 at83644p1 at83644p2 at83644p3)
theorem at83645 : batch kept 83645 4 = true := by decide +kernel
theorem tested83645 : Done 83645 83649 := lane at83645
theorem at83649 : job kept 83649 = true := by decide +kernel
theorem tested83649 : Done 83649 83650 := one at83649
theorem at83650 : batch kept 83650 2 = true := by decide +kernel
theorem tested83650 : Done 83650 83652 := lane at83650
theorem at83652 : job kept 83652 = true := by decide +kernel
theorem tested83652 : Done 83652 83653 := one at83652
theorem at83653 : batch kept 83653 3 = true := by decide +kernel
theorem tested83653 : Done 83653 83656 := lane at83653
theorem at83656p0 : part 83656 0 = true := by decide +kernel
theorem at83656p1 : part 83656 1 = true := by decide +kernel
theorem at83656p2 : part 83656 2 = true := by decide +kernel
theorem at83656p3 : part 83656 3 = true := by decide +kernel
theorem tested83656 : Done 83656 83657 := one (join at83656p0 at83656p1 at83656p2 at83656p3)
theorem at83657 : batch kept 83657 2 = true := by decide +kernel
theorem tested83657 : Done 83657 83659 := lane at83657
theorem at83659 : batch kept 83659 2 = true := by decide +kernel
theorem tested83659 : Done 83659 83661 := lane at83659
theorem at83661 : batch kept 83661 3 = true := by decide +kernel
theorem tested83661 : Done 83661 83664 := lane at83661
theorem at83664 : job kept 83664 = true := by decide +kernel
theorem tested83664 : Done 83664 83665 := one at83664
theorem at83665p0 : part 83665 0 = true := by decide +kernel
theorem at83665p1 : part 83665 1 = true := by decide +kernel
theorem at83665p2 : part 83665 2 = true := by decide +kernel
theorem at83665p3 : part 83665 3 = true := by decide +kernel
theorem tested83665 : Done 83665 83666 := one (join at83665p0 at83665p1 at83665p2 at83665p3)
theorem at83666 : batch kept 83666 2 = true := by decide +kernel
theorem tested83666 : Done 83666 83668 := lane at83666
theorem at83668 : batch kept 83668 2 = true := by decide +kernel
theorem tested83668 : Done 83668 83670 := lane at83668
theorem at83670 : job kept 83670 = true := by decide +kernel
theorem tested83670 : Done 83670 83671 := one at83670
theorem at83671 : batch kept 83671 2 = true := by decide +kernel
theorem tested83671 : Done 83671 83673 := lane at83671
theorem at83673 : job kept 83673 = true := by decide +kernel
theorem tested83673 : Done 83673 83674 := one at83673
theorem at83674 : batch kept 83674 2 = true := by decide +kernel
theorem tested83674 : Done 83674 83676 := lane at83674
theorem at83676 : job kept 83676 = true := by decide +kernel
theorem tested83676 : Done 83676 83677 := one at83676
theorem at83677 : batch kept 83677 3 = true := by decide +kernel
theorem tested83677 : Done 83677 83680 := lane at83677
theorem at83680 : job kept 83680 = true := by decide +kernel
theorem tested83680 : Done 83680 83681 := one at83680
theorem at83681 : batch kept 83681 3 = true := by decide +kernel
theorem tested83681 : Done 83681 83684 := lane at83681
theorem at83684 : batch kept 83684 2 = true := by decide +kernel
theorem tested83684 : Done 83684 83686 := lane at83684
theorem at83686 : job kept 83686 = true := by decide +kernel
theorem tested83686 : Done 83686 83687 := one at83686
theorem at83687 : batch kept 83687 2 = true := by decide +kernel
theorem tested83687 : Done 83687 83689 := lane at83687
theorem at83689 : job kept 83689 = true := by decide +kernel
theorem tested83689 : Done 83689 83690 := one at83689
theorem at83690 : batch kept 83690 2 = true := by decide +kernel
theorem tested83690 : Done 83690 83692 := lane at83690
theorem at83692 : batch kept 83692 2 = true := by decide +kernel
theorem tested83692 : Done 83692 83694 := lane at83692
theorem at83694 : job kept 83694 = true := by decide +kernel
theorem tested83694 : Done 83694 83695 := one at83694
theorem at83695 : batch kept 83695 2 = true := by decide +kernel
theorem tested83695 : Done 83695 83697 := lane at83695
theorem at83697 : job kept 83697 = true := by decide +kernel
theorem tested83697 : Done 83697 83698 := one at83697
theorem at83698 : batch kept 83698 2 = true := by decide +kernel
theorem tested83698 : Done 83698 83700 := lane at83698
theorem at83700 : job kept 83700 = true := by decide +kernel
theorem tested83700 : Done 83700 83701 := one at83700
theorem at83701 : batch kept 83701 3 = true := by decide +kernel
theorem tested83701 : Done 83701 83704 := lane at83701
theorem at83704 : job kept 83704 = true := by decide +kernel
theorem tested83704 : Done 83704 83705 := one at83704
theorem at83705 : batch kept 83705 2 = true := by decide +kernel
theorem tested83705 : Done 83705 83707 := lane at83705
theorem at83707 : batch kept 83707 3 = true := by decide +kernel
theorem tested83707 : Done 83707 83710 := lane at83707
theorem at83710 : batch kept 83710 2 = true := by decide +kernel
theorem tested83710 : Done 83710 83712 := lane at83710
theorem at83712 : job kept 83712 = true := by decide +kernel
theorem tested83712 : Done 83712 83713 := one at83712
theorem at83713 : job kept 83713 = true := by decide +kernel
theorem tested83713 : Done 83713 83714 := one at83713
theorem at83714 : batch kept 83714 2 = true := by decide +kernel
theorem tested83714 : Done 83714 83716 := lane at83714
theorem at83716 : job kept 83716 = true := by decide +kernel
theorem tested83716 : Done 83716 83717 := one at83716
theorem at83717 : batch kept 83717 3 = true := by decide +kernel
theorem tested83717 : Done 83717 83720 := lane at83717
theorem at83720 : job kept 83720 = true := by decide +kernel
theorem tested83720 : Done 83720 83721 := one at83720
theorem at83721 : job kept 83721 = true := by decide +kernel
theorem tested83721 : Done 83721 83722 := one at83721
theorem at83722 : batch kept 83722 2 = true := by decide +kernel
theorem tested83722 : Done 83722 83724 := lane at83722
theorem at83724 : job kept 83724 = true := by decide +kernel
theorem tested83724 : Done 83724 83725 := one at83724
theorem at83725 : batch kept 83725 3 = true := by decide +kernel
theorem tested83725 : Done 83725 83728 := lane at83725
theorem at83728 : job kept 83728 = true := by decide +kernel
theorem tested83728 : Done 83728 83729 := one at83728
theorem at83729 : batch kept 83729 2 = true := by decide +kernel
theorem tested83729 : Done 83729 83731 := lane at83729
theorem at83731 : batch kept 83731 3 = true := by decide +kernel
theorem tested83731 : Done 83731 83734 := lane at83731
theorem at83734 : batch kept 83734 2 = true := by decide +kernel
theorem tested83734 : Done 83734 83736 := lane at83734
theorem at83736 : job kept 83736 = true := by decide +kernel
theorem tested83736 : Done 83736 83737 := one at83736
theorem at83737 : job kept 83737 = true := by decide +kernel
theorem tested83737 : Done 83737 83738 := one at83737
theorem at83738 : batch kept 83738 2 = true := by decide +kernel
theorem tested83738 : Done 83738 83740 := lane at83738
theorem at83740 : job kept 83740 = true := by decide +kernel
theorem tested83740 : Done 83740 83741 := one at83740
theorem at83741 : batch kept 83741 3 = true := by decide +kernel
theorem tested83741 : Done 83741 83744 := lane at83741
theorem at83744 : batch kept 83744 2 = true := by decide +kernel
theorem tested83744 : Done 83744 83746 := lane at83744
theorem at83746 : batch kept 83746 2 = true := by decide +kernel
theorem tested83746 : Done 83746 83748 := lane at83746
theorem at83748 : job kept 83748 = true := by decide +kernel
theorem tested83748 : Done 83748 83749 := one at83748
theorem at83749 : batch kept 83749 2 = true := by decide +kernel
theorem tested83749 : Done 83749 83751 := lane at83749
theorem at83751 : batch kept 83751 2 = true := by decide +kernel
theorem tested83751 : Done 83751 83753 := lane at83751
theorem at83753 : batch kept 83753 2 = true := by decide +kernel
theorem tested83753 : Done 83753 83755 := lane at83753
theorem at83755 : batch kept 83755 3 = true := by decide +kernel
theorem tested83755 : Done 83755 83758 := lane at83755
theorem at83758 : batch kept 83758 2 = true := by decide +kernel
theorem tested83758 : Done 83758 83760 := lane at83758
theorem at83760 : job kept 83760 = true := by decide +kernel
theorem tested83760 : Done 83760 83761 := one at83760
theorem at83761p0 : part 83761 0 = true := by decide +kernel
theorem at83761p1 : part 83761 1 = true := by decide +kernel
theorem at83761p2 : part 83761 2 = true := by decide +kernel
theorem at83761p3 : part 83761 3 = true := by decide +kernel
theorem tested83761 : Done 83761 83762 := one (join at83761p0 at83761p1 at83761p2 at83761p3)
theorem at83762 : batch kept 83762 2 = true := by decide +kernel
theorem tested83762 : Done 83762 83764 := lane at83762
theorem at83764p0 : part 83764 0 = true := by decide +kernel
theorem at83764p1 : part 83764 1 = true := by decide +kernel
theorem at83764p2 : part 83764 2 = true := by decide +kernel
theorem at83764p3 : part 83764 3 = true := by decide +kernel
theorem tested83764 : Done 83764 83765 := one (join at83764p0 at83764p1 at83764p2 at83764p3)
theorem at83765 : batch kept 83765 4 = true := by decide +kernel
theorem tested83765 : Done 83765 83769 := lane at83765
theorem at83769 : job kept 83769 = true := by decide +kernel
theorem tested83769 : Done 83769 83770 := one at83769
theorem at83770 : job kept 83770 = true := by decide +kernel
theorem tested83770 : Done 83770 83771 := one at83770
theorem at83771 : batch kept 83771 4 = true := by decide +kernel
theorem tested83771 : Done 83771 83775 := lane at83771
theorem at83775 : job kept 83775 = true := by decide +kernel
theorem tested83775 : Done 83775 83776 := one at83775
theorem at83776 : job kept 83776 = true := by decide +kernel
theorem tested83776 : Done 83776 83777 := one at83776
theorem at83777 : batch kept 83777 2 = true := by decide +kernel
theorem tested83777 : Done 83777 83779 := lane at83777
theorem at83779 : batch kept 83779 3 = true := by decide +kernel
theorem tested83779 : Done 83779 83782 := lane at83779
theorem at83782 : batch kept 83782 2 = true := by decide +kernel
theorem tested83782 : Done 83782 83784 := lane at83782
theorem at83784 : job kept 83784 = true := by decide +kernel
theorem tested83784 : Done 83784 83785 := one at83784
theorem at83785p0 : part 83785 0 = true := by decide +kernel
theorem at83785p1 : part 83785 1 = true := by decide +kernel
theorem at83785p2 : part 83785 2 = true := by decide +kernel
theorem at83785p3 : part 83785 3 = true := by decide +kernel
theorem tested83785 : Done 83785 83786 := one (join at83785p0 at83785p1 at83785p2 at83785p3)
theorem at83786 : batch kept 83786 3 = true := by decide +kernel
theorem tested83786 : Done 83786 83789 := lane at83786
theorem at83789 : batch kept 83789 2 = true := by decide +kernel
theorem tested83789 : Done 83789 83791 := lane at83789
theorem at83791 : batch kept 83791 2 = true := by decide +kernel
theorem tested83791 : Done 83791 83793 := lane at83791
theorem at83793 : job kept 83793 = true := by decide +kernel
theorem tested83793 : Done 83793 83794 := one at83793
theorem at83794 : batch kept 83794 2 = true := by decide +kernel
theorem tested83794 : Done 83794 83796 := lane at83794
theorem at83796 : job kept 83796 = true := by decide +kernel
theorem tested83796 : Done 83796 83797 := one at83796
theorem at83797 : batch kept 83797 3 = true := by decide +kernel
theorem tested83797 : Done 83797 83800 := lane at83797
theorem at83800 : job kept 83800 = true := by decide +kernel
theorem tested83800 : Done 83800 83801 := one at83800
theorem at83801 : batch kept 83801 3 = true := by decide +kernel
theorem tested83801 : Done 83801 83804 := lane at83801
theorem at83804 : batch kept 83804 2 = true := by decide +kernel
theorem tested83804 : Done 83804 83806 := lane at83804
theorem at83806 : job kept 83806 = true := by decide +kernel
theorem tested83806 : Done 83806 83807 := one at83806
theorem at83807 : batch kept 83807 2 = true := by decide +kernel
theorem tested83807 : Done 83807 83809 := lane at83807
theorem at83809 : job kept 83809 = true := by decide +kernel
theorem tested83809 : Done 83809 83810 := one at83809
theorem at83810 : batch kept 83810 2 = true := by decide +kernel
theorem tested83810 : Done 83810 83812 := lane at83810
theorem at83812 : job kept 83812 = true := by decide +kernel
theorem tested83812 : Done 83812 83813 := one at83812
theorem at83813 : batch kept 83813 3 = true := by decide +kernel
theorem tested83813 : Done 83813 83816 := lane at83813
theorem at83816 : batch kept 83816 2 = true := by decide +kernel
theorem tested83816 : Done 83816 83818 := lane at83816
theorem at83818 : batch kept 83818 2 = true := by decide +kernel
theorem tested83818 : Done 83818 83820 := lane at83818
theorem at83820 : job kept 83820 = true := by decide +kernel
theorem tested83820 : Done 83820 83821 := one at83820
theorem at83821 : batch kept 83821 3 = true := by decide +kernel
theorem tested83821 : Done 83821 83824 := lane at83821
theorem at83824p0 : part 83824 0 = true := by decide +kernel
theorem at83824p1 : part 83824 1 = true := by decide +kernel
theorem at83824p2 : part 83824 2 = true := by decide +kernel
theorem at83824p3 : part 83824 3 = true := by decide +kernel
theorem tested83824 : Done 83824 83825 := one (join at83824p0 at83824p1 at83824p2 at83824p3)
theorem at83825 : batch kept 83825 2 = true := by decide +kernel
theorem tested83825 : Done 83825 83827 := lane at83825
theorem at83827 : batch kept 83827 3 = true := by decide +kernel
theorem tested83827 : Done 83827 83830 := lane at83827
theorem at83830 : batch kept 83830 2 = true := by decide +kernel
theorem tested83830 : Done 83830 83832 := lane at83830
theorem at83832 : job kept 83832 = true := by decide +kernel
theorem tested83832 : Done 83832 83833 := one at83832
theorem at83833 : job kept 83833 = true := by decide +kernel
theorem tested83833 : Done 83833 83834 := one at83833
theorem at83834 : batch kept 83834 2 = true := by decide +kernel
theorem tested83834 : Done 83834 83836 := lane at83834
theorem at83836 : job kept 83836 = true := by decide +kernel
theorem tested83836 : Done 83836 83837 := one at83836
theorem at83837 : batch kept 83837 3 = true := by decide +kernel
theorem tested83837 : Done 83837 83840 := lane at83837
theorem at83840 : job kept 83840 = true := by decide +kernel
theorem tested83840 : Done 83840 83841 := one at83840
theorem at83841 : job kept 83841 = true := by decide +kernel
theorem tested83841 : Done 83841 83842 := one at83841
theorem at83842 : batch kept 83842 2 = true := by decide +kernel
theorem tested83842 : Done 83842 83844 := lane at83842
theorem at83844 : job kept 83844 = true := by decide +kernel
theorem tested83844 : Done 83844 83845 := one at83844
theorem at83845 : batch kept 83845 3 = true := by decide +kernel
theorem tested83845 : Done 83845 83848 := lane at83845
theorem at83848 : job kept 83848 = true := by decide +kernel
theorem tested83848 : Done 83848 83849 := one at83848
theorem at83849 : batch kept 83849 2 = true := by decide +kernel
theorem tested83849 : Done 83849 83851 := lane at83849
theorem at83851 : batch kept 83851 3 = true := by decide +kernel
theorem tested83851 : Done 83851 83854 := lane at83851
theorem at83854 : job kept 83854 = true := by decide +kernel
theorem tested83854 : Done 83854 83855 := one at83854
theorem at83855 : batch kept 83855 2 = true := by decide +kernel
theorem tested83855 : Done 83855 83857 := lane at83855
theorem at83857 : job kept 83857 = true := by decide +kernel
theorem tested83857 : Done 83857 83858 := one at83857
theorem at83858 : batch kept 83858 2 = true := by decide +kernel
theorem tested83858 : Done 83858 83860 := lane at83858
theorem at83860 : job kept 83860 = true := by decide +kernel
theorem tested83860 : Done 83860 83861 := one at83860
theorem at83861 : batch kept 83861 4 = true := by decide +kernel
theorem tested83861 : Done 83861 83865 := lane at83861
theorem at83865 : job kept 83865 = true := by decide +kernel
theorem tested83865 : Done 83865 83866 := one at83865
theorem at83866 : job kept 83866 = true := by decide +kernel
theorem tested83866 : Done 83866 83867 := one at83866
theorem at83867 : batch kept 83867 2 = true := by decide +kernel
theorem tested83867 : Done 83867 83869 := lane at83867
theorem at83869 : batch kept 83869 2 = true := by decide +kernel
theorem tested83869 : Done 83869 83871 := lane at83869
theorem at83871 : batch kept 83871 2 = true := by decide +kernel
theorem tested83871 : Done 83871 83873 := lane at83871
theorem at83873 : batch kept 83873 2 = true := by decide +kernel
theorem tested83873 : Done 83873 83875 := lane at83873
theorem at83875 : batch kept 83875 2 = true := by decide +kernel
theorem tested83875 : Done 83875 83877 := lane at83875
theorem at83877 : batch kept 83877 3 = true := by decide +kernel
theorem tested83877 : Done 83877 83880 := lane at83877
theorem at83880 : job kept 83880 = true := by decide +kernel
theorem tested83880 : Done 83880 83881 := one at83880
theorem at83881 : job kept 83881 = true := by decide +kernel
theorem tested83881 : Done 83881 83882 := one at83881
theorem at83882 : batch kept 83882 2 = true := by decide +kernel
theorem tested83882 : Done 83882 83884 := lane at83882
theorem at83884 : job kept 83884 = true := by decide +kernel
theorem tested83884 : Done 83884 83885 := one at83884
theorem at83885 : batch kept 83885 2 = true := by decide +kernel
theorem tested83885 : Done 83885 83887 := lane at83885
theorem at83887 : batch kept 83887 2 = true := by decide +kernel
theorem tested83887 : Done 83887 83889 := lane at83887
theorem at83889 : job kept 83889 = true := by decide +kernel
theorem tested83889 : Done 83889 83890 := one at83889
theorem at83890 : job kept 83890 = true := by decide +kernel
theorem tested83890 : Done 83890 83891 := one at83890
theorem at83891 : batch kept 83891 4 = true := by decide +kernel
theorem tested83891 : Done 83891 83895 := lane at83891
theorem at83895 : job kept 83895 = true := by decide +kernel
theorem tested83895 : Done 83895 83896 := one at83895
theorem at83896p0 : part 83896 0 = true := by decide +kernel
theorem at83896p1 : part 83896 1 = true := by decide +kernel
theorem at83896p2 : part 83896 2 = true := by decide +kernel
theorem at83896p3 : part 83896 3 = true := by decide +kernel
theorem tested83896 : Done 83896 83897 := one (join at83896p0 at83896p1 at83896p2 at83896p3)
theorem at83897 : batch kept 83897 3 = true := by decide +kernel
theorem tested83897 : Done 83897 83900 := lane at83897
theorem at83900 : batch kept 83900 3 = true := by decide +kernel
theorem tested83900 : Done 83900 83903 := lane at83900
theorem at83903 : job kept 83903 = true := by decide +kernel
theorem tested83903 : Done 83903 83904 := one at83903
theorem at83904 : job kept 83904 = true := by decide +kernel
theorem tested83904 : Done 83904 83905 := one at83904
theorem at83905 : job kept 83905 = true := by decide +kernel
theorem tested83905 : Done 83905 83906 := one at83905
theorem at83906 : batch kept 83906 2 = true := by decide +kernel
theorem tested83906 : Done 83906 83908 := lane at83906
theorem at83908 : job kept 83908 = true := by decide +kernel
theorem tested83908 : Done 83908 83909 := one at83908
theorem at83909 : batch kept 83909 2 = true := by decide +kernel
theorem tested83909 : Done 83909 83911 := lane at83909
theorem at83911 : batch kept 83911 2 = true := by decide +kernel
theorem tested83911 : Done 83911 83913 := lane at83911
theorem at83913 : job kept 83913 = true := by decide +kernel
theorem tested83913 : Done 83913 83914 := one at83913
theorem at83914 : batch kept 83914 2 = true := by decide +kernel
theorem tested83914 : Done 83914 83916 := lane at83914
theorem at83916 : job kept 83916 = true := by decide +kernel
theorem tested83916 : Done 83916 83917 := one at83916
theorem at83917 : batch kept 83917 3 = true := by decide +kernel
theorem tested83917 : Done 83917 83920 := lane at83917
theorem at83920 : job kept 83920 = true := by decide +kernel
theorem tested83920 : Done 83920 83921 := one at83920
theorem at83921 : batch kept 83921 2 = true := by decide +kernel
theorem tested83921 : Done 83921 83923 := lane at83921
theorem at83923 : batch kept 83923 3 = true := by decide +kernel
theorem tested83923 : Done 83923 83926 := lane at83923
theorem at83926 : batch kept 83926 2 = true := by decide +kernel
theorem tested83926 : Done 83926 83928 := lane at83926
theorem at83928 : job kept 83928 = true := by decide +kernel
theorem tested83928 : Done 83928 83929 := one at83928
theorem at83929p0 : part 83929 0 = true := by decide +kernel
theorem at83929p1 : part 83929 1 = true := by decide +kernel
theorem at83929p2 : part 83929 2 = true := by decide +kernel
theorem at83929p3 : part 83929 3 = true := by decide +kernel
theorem tested83929 : Done 83929 83930 := one (join at83929p0 at83929p1 at83929p2 at83929p3)
theorem at83930 : batch kept 83930 2 = true := by decide +kernel
theorem tested83930 : Done 83930 83932 := lane at83930
theorem at83932 : job kept 83932 = true := by decide +kernel
theorem tested83932 : Done 83932 83933 := one at83932
theorem at83933 : batch kept 83933 3 = true := by decide +kernel
theorem tested83933 : Done 83933 83936 := lane at83933
theorem at83936 : batch kept 83936 2 = true := by decide +kernel
theorem tested83936 : Done 83936 83938 := lane at83936
theorem at83938 : batch kept 83938 2 = true := by decide +kernel
theorem tested83938 : Done 83938 83940 := lane at83938
theorem at83940 : job kept 83940 = true := by decide +kernel
theorem tested83940 : Done 83940 83941 := one at83940
theorem at83941 : batch kept 83941 3 = true := by decide +kernel
theorem tested83941 : Done 83941 83944 := lane at83941
theorem at83944 : job kept 83944 = true := by decide +kernel
theorem tested83944 : Done 83944 83945 := one at83944
theorem at83945 : job kept 83945 = true := by decide +kernel
theorem tested83945 : Done 83945 83946 := one at83945
theorem at83946 : batch kept 83946 2 = true := by decide +kernel
theorem tested83946 : Done 83946 83948 := lane at83946
theorem at83948 : batch kept 83948 2 = true := by decide +kernel
theorem tested83948 : Done 83948 83950 := lane at83948
theorem at83950 : job kept 83950 = true := by decide +kernel
theorem tested83950 : Done 83950 83951 := one at83950
theorem at83951 : batch kept 83951 2 = true := by decide +kernel
theorem tested83951 : Done 83951 83953 := lane at83951
theorem at83953 : job kept 83953 = true := by decide +kernel
theorem tested83953 : Done 83953 83954 := one at83953
theorem at83954 : batch kept 83954 2 = true := by decide +kernel
theorem tested83954 : Done 83954 83956 := lane at83954
theorem at83956 : job kept 83956 = true := by decide +kernel
theorem tested83956 : Done 83956 83957 := one at83956
theorem at83957 : batch kept 83957 2 = true := by decide +kernel
theorem tested83957 : Done 83957 83959 := lane at83957
theorem at83959 : job kept 83959 = true := by decide +kernel
theorem tested83959 : Done 83959 83960 := one at83959
theorem at83960 : job kept 83960 = true := by decide +kernel
theorem tested83960 : Done 83960 83961 := one at83960
theorem at83961 : job kept 83961 = true := by decide +kernel
theorem tested83961 : Done 83961 83962 := one at83961
theorem at83962 : batch kept 83962 2 = true := by decide +kernel
theorem tested83962 : Done 83962 83964 := lane at83962
theorem at83964 : job kept 83964 = true := by decide +kernel
theorem tested83964 : Done 83964 83965 := one at83964
theorem at83965 : batch kept 83965 3 = true := by decide +kernel
theorem tested83965 : Done 83965 83968 := lane at83965
theorem at83968 : batch kept 83968 2 = true := by decide +kernel
theorem tested83968 : Done 83968 83970 := lane at83968
theorem at83970 : job kept 83970 = true := by decide +kernel
theorem tested83970 : Done 83970 83971 := one at83970
theorem at83971 : batch kept 83971 2 = true := by decide +kernel
theorem tested83971 : Done 83971 83973 := lane at83971
theorem at83973 : job kept 83973 = true := by decide +kernel
theorem tested83973 : Done 83973 83974 := one at83973
theorem at83974 : job kept 83974 = true := by decide +kernel
theorem tested83974 : Done 83974 83975 := one at83974
theorem at83975 : batch kept 83975 2 = true := by decide +kernel
theorem tested83975 : Done 83975 83977 := lane at83975
theorem at83977 : job kept 83977 = true := by decide +kernel
theorem tested83977 : Done 83977 83978 := one at83977
theorem at83978 : batch kept 83978 2 = true := by decide +kernel
theorem tested83978 : Done 83978 83980 := lane at83978
theorem at83980 : job kept 83980 = true := by decide +kernel
theorem tested83980 : Done 83980 83981 := one at83980
theorem at83981 : batch kept 83981 4 = true := by decide +kernel
theorem tested83981 : Done 83981 83985 := lane at83981
theorem at83985 : job kept 83985 = true := by decide +kernel
theorem tested83985 : Done 83985 83986 := one at83985
theorem at83986 : batch kept 83986 2 = true := by decide +kernel
theorem tested83986 : Done 83986 83988 := lane at83986
theorem at83988 : job kept 83988 = true := by decide +kernel
theorem tested83988 : Done 83988 83989 := one at83988

theorem page83521 : Done 83521 83989 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested83521 tested83522) (pair tested83524 tested83525)) (pair (pair tested83526 tested83527) (pair tested83529 tested83530))) (pair (pair (pair tested83531 tested83534) (pair tested83536 tested83537)) (pair (pair tested83539 tested83540) (pair tested83543 (pair tested83544 tested83545))))) (pair (pair (pair (pair tested83546 tested83548) (pair tested83550 tested83551)) (pair (pair tested83553 tested83554) (pair tested83555 tested83557))) (pair (pair (pair tested83560 tested83561) (pair tested83563 tested83566)) (pair (pair tested83568 tested83569) (pair tested83570 (pair tested83572 tested83573)))))) (pair (pair (pair (pair (pair tested83575 tested83577) (pair tested83579 tested83581)) (pair (pair tested83584 tested83585) (pair tested83587 tested83590))) (pair (pair (pair tested83592 tested83593) (pair tested83594 tested83596)) (pair (pair tested83597 tested83600) (pair tested83601 (pair tested83602 tested83604))))) (pair (pair (pair (pair tested83605 tested83608) (pair tested83609 tested83610)) (pair (pair tested83612 tested83614) (pair tested83615 tested83616))) (pair (pair (pair tested83617 tested83618) (pair tested83620 tested83621)) (pair (pair tested83624 tested83625) (pair tested83626 (pair tested83628 tested83630))))))) (pair (pair (pair (pair (pair (pair tested83632 tested83634) (pair tested83635 tested83638)) (pair (pair tested83640 tested83641) (pair tested83642 tested83644))) (pair (pair (pair tested83645 tested83649) (pair tested83650 tested83652)) (pair (pair tested83653 tested83656) (pair tested83657 (pair tested83659 tested83661))))) (pair (pair (pair (pair tested83664 tested83665) (pair tested83666 tested83668)) (pair (pair tested83670 tested83671) (pair tested83673 tested83674))) (pair (pair (pair tested83676 tested83677) (pair tested83680 tested83681)) (pair (pair tested83684 tested83686) (pair tested83687 (pair tested83689 tested83690)))))) (pair (pair (pair (pair (pair tested83692 tested83694) (pair tested83695 tested83697)) (pair (pair tested83698 tested83700) (pair tested83701 tested83704))) (pair (pair (pair tested83705 tested83707) (pair tested83710 tested83712)) (pair (pair tested83713 tested83714) (pair tested83716 (pair tested83717 tested83720))))) (pair (pair (pair (pair tested83721 tested83722) (pair tested83724 tested83725)) (pair (pair tested83728 tested83729) (pair tested83731 tested83734))) (pair (pair (pair tested83736 tested83737) (pair tested83738 tested83740)) (pair (pair tested83741 tested83744) (pair tested83746 (pair tested83748 tested83749)))))))) (pair (pair (pair (pair (pair (pair (pair tested83751 tested83753) (pair tested83755 tested83758)) (pair (pair tested83760 tested83761) (pair tested83762 tested83764))) (pair (pair (pair tested83765 tested83769) (pair tested83770 tested83771)) (pair (pair tested83775 tested83776) (pair tested83777 (pair tested83779 tested83782))))) (pair (pair (pair (pair tested83784 tested83785) (pair tested83786 tested83789)) (pair (pair tested83791 tested83793) (pair tested83794 tested83796))) (pair (pair (pair tested83797 tested83800) (pair tested83801 tested83804)) (pair (pair tested83806 tested83807) (pair tested83809 (pair tested83810 tested83812)))))) (pair (pair (pair (pair (pair tested83813 tested83816) (pair tested83818 tested83820)) (pair (pair tested83821 tested83824) (pair tested83825 tested83827))) (pair (pair (pair tested83830 tested83832) (pair tested83833 tested83834)) (pair (pair tested83836 tested83837) (pair tested83840 (pair tested83841 tested83842))))) (pair (pair (pair (pair tested83844 tested83845) (pair tested83848 tested83849)) (pair (pair tested83851 tested83854) (pair tested83855 tested83857))) (pair (pair (pair tested83858 tested83860) (pair tested83861 tested83865)) (pair (pair tested83866 tested83867) (pair tested83869 (pair tested83871 tested83873))))))) (pair (pair (pair (pair (pair (pair tested83875 tested83877) (pair tested83880 tested83881)) (pair (pair tested83882 tested83884) (pair tested83885 tested83887))) (pair (pair (pair tested83889 tested83890) (pair tested83891 tested83895)) (pair (pair tested83896 tested83897) (pair tested83900 (pair tested83903 tested83904))))) (pair (pair (pair (pair tested83905 tested83906) (pair tested83908 tested83909)) (pair (pair tested83911 tested83913) (pair tested83914 tested83916))) (pair (pair (pair tested83917 tested83920) (pair tested83921 tested83923)) (pair (pair tested83926 tested83928) (pair tested83929 (pair tested83930 tested83932)))))) (pair (pair (pair (pair (pair tested83933 tested83936) (pair tested83938 tested83940)) (pair (pair tested83941 tested83944) (pair tested83945 tested83946))) (pair (pair (pair tested83948 tested83950) (pair tested83951 tested83953)) (pair (pair tested83954 tested83956) (pair tested83957 (pair tested83959 tested83960))))) (pair (pair (pair (pair tested83961 tested83962) (pair tested83964 tested83965)) (pair (pair tested83968 tested83970) (pair tested83971 tested83973))) (pair (pair (pair tested83974 tested83975) (pair tested83977 tested83978)) (pair (pair tested83980 tested83981) (pair tested83985 (pair tested83986 tested83988)))))))))

end A366724.Junco
#print axioms A366724.Junco.page83521
