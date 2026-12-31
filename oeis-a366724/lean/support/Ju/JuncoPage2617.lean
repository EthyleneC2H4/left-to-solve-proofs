import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at2617p0 : part 2617 0 = true := by decide +kernel
theorem at2617p1 : part 2617 1 = true := by decide +kernel
theorem at2617p2 : part 2617 2 = true := by decide +kernel
theorem at2617p3 : part 2617 3 = true := by decide +kernel
theorem tested2617 : Done 2617 2618 := one (join at2617p0 at2617p1 at2617p2 at2617p3)
theorem at2618 : batch kept 2618 2 = true := by decide +kernel
theorem tested2618 : Done 2618 2620 := lane at2618
theorem at2620p0 : part 2620 0 = true := by decide +kernel
theorem at2620p1 : part 2620 1 = true := by decide +kernel
theorem at2620p2 : part 2620 2 = true := by decide +kernel
theorem at2620p3 : part 2620 3 = true := by decide +kernel
theorem tested2620 : Done 2620 2621 := one (join at2620p0 at2620p1 at2620p2 at2620p3)
theorem at2621 : batch kept 2621 3 = true := by decide +kernel
theorem tested2621 : Done 2621 2624 := lane at2621
theorem at2624 : job kept 2624 = true := by decide +kernel
theorem tested2624 : Done 2624 2625 := one at2624
theorem at2625 : job kept 2625 = true := by decide +kernel
theorem tested2625 : Done 2625 2626 := one at2625
theorem at2626p0 : part 2626 0 = true := by decide +kernel
theorem at2626p1 : part 2626 1 = true := by decide +kernel
theorem at2626p2 : part 2626 2 = true := by decide +kernel
theorem at2626p3 : part 2626 3 = true := by decide +kernel
theorem tested2626 : Done 2626 2627 := one (join at2626p0 at2626p1 at2626p2 at2626p3)
theorem at2627 : batch kept 2627 2 = true := by decide +kernel
theorem tested2627 : Done 2627 2629 := lane at2627
theorem at2629 : batch kept 2629 2 = true := by decide +kernel
theorem tested2629 : Done 2629 2631 := lane at2629
theorem at2631 : job kept 2631 = true := by decide +kernel
theorem tested2631 : Done 2631 2632 := one at2631
theorem at2632 : job kept 2632 = true := by decide +kernel
theorem tested2632 : Done 2632 2633 := one at2632
theorem at2633 : job kept 2633 = true := by decide +kernel
theorem tested2633 : Done 2633 2634 := one at2633
theorem at2634 : job kept 2634 = true := by decide +kernel
theorem tested2634 : Done 2634 2635 := one at2634
theorem at2635 : batch kept 2635 3 = true := by decide +kernel
theorem tested2635 : Done 2635 2638 := lane at2635
theorem at2638 : job kept 2638 = true := by decide +kernel
theorem tested2638 : Done 2638 2639 := one at2638
theorem at2639 : job kept 2639 = true := by decide +kernel
theorem tested2639 : Done 2639 2640 := one at2639
theorem at2640 : job kept 2640 = true := by decide +kernel
theorem tested2640 : Done 2640 2641 := one at2640
theorem at2641p0 : part 2641 0 = true := by decide +kernel
theorem at2641p1 : part 2641 1 = true := by decide +kernel
theorem at2641p2 : part 2641 2 = true := by decide +kernel
theorem at2641p3 : part 2641 3 = true := by decide +kernel
theorem tested2641 : Done 2641 2642 := one (join at2641p0 at2641p1 at2641p2 at2641p3)
theorem at2642 : batch kept 2642 2 = true := by decide +kernel
theorem tested2642 : Done 2642 2644 := lane at2642
theorem at2644p0 : part 2644 0 = true := by decide +kernel
theorem at2644p1 : part 2644 1 = true := by decide +kernel
theorem at2644p2 : part 2644 2 = true := by decide +kernel
theorem at2644p3 : part 2644 3 = true := by decide +kernel
theorem tested2644 : Done 2644 2645 := one (join at2644p0 at2644p1 at2644p2 at2644p3)
theorem at2645 : batch kept 2645 2 = true := by decide +kernel
theorem tested2645 : Done 2645 2647 := lane at2645
theorem at2647 : batch kept 2647 2 = true := by decide +kernel
theorem tested2647 : Done 2647 2649 := lane at2647
theorem at2649 : job kept 2649 = true := by decide +kernel
theorem tested2649 : Done 2649 2650 := one at2649
theorem at2650 : job kept 2650 = true := by decide +kernel
theorem tested2650 : Done 2650 2651 := one at2650
theorem at2651 : job kept 2651 = true := by decide +kernel
theorem tested2651 : Done 2651 2652 := one at2651
theorem at2652 : job kept 2652 = true := by decide +kernel
theorem tested2652 : Done 2652 2653 := one at2652
theorem at2653 : batch kept 2653 2 = true := by decide +kernel
theorem tested2653 : Done 2653 2655 := lane at2653
theorem at2655 : job kept 2655 = true := by decide +kernel
theorem tested2655 : Done 2655 2656 := one at2655
theorem at2656 : job kept 2656 = true := by decide +kernel
theorem tested2656 : Done 2656 2657 := one at2656
theorem at2657 : batch kept 2657 2 = true := by decide +kernel
theorem tested2657 : Done 2657 2659 := lane at2657
theorem at2659 : job kept 2659 = true := by decide +kernel
theorem tested2659 : Done 2659 2660 := one at2659
theorem at2660 : batch kept 2660 2 = true := by decide +kernel
theorem tested2660 : Done 2660 2662 := lane at2660
theorem at2662 : job kept 2662 = true := by decide +kernel
theorem tested2662 : Done 2662 2663 := one at2662
theorem at2663 : job kept 2663 = true := by decide +kernel
theorem tested2663 : Done 2663 2664 := one at2663
theorem at2664 : job kept 2664 = true := by decide +kernel
theorem tested2664 : Done 2664 2665 := one at2664
theorem at2665 : job kept 2665 = true := by decide +kernel
theorem tested2665 : Done 2665 2666 := one at2665
theorem at2666 : batch kept 2666 2 = true := by decide +kernel
theorem tested2666 : Done 2666 2668 := lane at2666
theorem at2668 : job kept 2668 = true := by decide +kernel
theorem tested2668 : Done 2668 2669 := one at2668
theorem at2669 : batch kept 2669 2 = true := by decide +kernel
theorem tested2669 : Done 2669 2671 := lane at2669
theorem at2671 : batch kept 2671 2 = true := by decide +kernel
theorem tested2671 : Done 2671 2673 := lane at2671
theorem at2673 : job kept 2673 = true := by decide +kernel
theorem tested2673 : Done 2673 2674 := one at2673
theorem at2674 : job kept 2674 = true := by decide +kernel
theorem tested2674 : Done 2674 2675 := one at2674
theorem at2675 : job kept 2675 = true := by decide +kernel
theorem tested2675 : Done 2675 2676 := one at2675
theorem at2676 : job kept 2676 = true := by decide +kernel
theorem tested2676 : Done 2676 2677 := one at2676
theorem at2677 : batch kept 2677 3 = true := by decide +kernel
theorem tested2677 : Done 2677 2680 := lane at2677
theorem at2680p0 : part 2680 0 = true := by decide +kernel
theorem at2680p1 : part 2680 1 = true := by decide +kernel
theorem at2680p2 : part 2680 2 = true := by decide +kernel
theorem at2680p3 : part 2680 3 = true := by decide +kernel
theorem tested2680 : Done 2680 2681 := one (join at2680p0 at2680p1 at2680p2 at2680p3)
theorem at2681 : batch kept 2681 2 = true := by decide +kernel
theorem tested2681 : Done 2681 2683 := lane at2681
theorem at2683 : batch kept 2683 2 = true := by decide +kernel
theorem tested2683 : Done 2683 2685 := lane at2683
theorem at2685 : job kept 2685 = true := by decide +kernel
theorem tested2685 : Done 2685 2686 := one at2685
theorem at2686 : job kept 2686 = true := by decide +kernel
theorem tested2686 : Done 2686 2687 := one at2686
theorem at2687 : batch kept 2687 2 = true := by decide +kernel
theorem tested2687 : Done 2687 2689 := lane at2687
theorem at2689p0 : part 2689 0 = true := by decide +kernel
theorem at2689p1 : part 2689 1 = true := by decide +kernel
theorem at2689p2 : part 2689 2 = true := by decide +kernel
theorem at2689p3 : part 2689 3 = true := by decide +kernel
theorem tested2689 : Done 2689 2690 := one (join at2689p0 at2689p1 at2689p2 at2689p3)
theorem at2690 : batch kept 2690 2 = true := by decide +kernel
theorem tested2690 : Done 2690 2692 := lane at2690
theorem at2692 : job kept 2692 = true := by decide +kernel
theorem tested2692 : Done 2692 2693 := one at2692
theorem at2693 : job kept 2693 = true := by decide +kernel
theorem tested2693 : Done 2693 2694 := one at2693
theorem at2694 : job kept 2694 = true := by decide +kernel
theorem tested2694 : Done 2694 2695 := one at2694
theorem at2695 : job kept 2695 = true := by decide +kernel
theorem tested2695 : Done 2695 2696 := one at2695
theorem at2696 : job kept 2696 = true := by decide +kernel
theorem tested2696 : Done 2696 2697 := one at2696
theorem at2697 : job kept 2697 = true := by decide +kernel
theorem tested2697 : Done 2697 2698 := one at2697
theorem at2698 : batch kept 2698 2 = true := by decide +kernel
theorem tested2698 : Done 2698 2700 := lane at2698
theorem at2700 : job kept 2700 = true := by decide +kernel
theorem tested2700 : Done 2700 2701 := one at2700
theorem at2701 : job kept 2701 = true := by decide +kernel
theorem tested2701 : Done 2701 2702 := one at2701
theorem at2702 : batch kept 2702 2 = true := by decide +kernel
theorem tested2702 : Done 2702 2704 := lane at2702
theorem at2704p0 : part 2704 0 = true := by decide +kernel
theorem at2704p1 : part 2704 1 = true := by decide +kernel
theorem at2704p2 : part 2704 2 = true := by decide +kernel
theorem at2704p3 : part 2704 3 = true := by decide +kernel
theorem tested2704 : Done 2704 2705 := one (join at2704p0 at2704p1 at2704p2 at2704p3)
theorem at2705 : job kept 2705 = true := by decide +kernel
theorem tested2705 : Done 2705 2706 := one at2705
theorem at2706 : job kept 2706 = true := by decide +kernel
theorem tested2706 : Done 2706 2707 := one at2706
theorem at2707 : batch kept 2707 3 = true := by decide +kernel
theorem tested2707 : Done 2707 2710 := lane at2707
theorem at2710 : job kept 2710 = true := by decide +kernel
theorem tested2710 : Done 2710 2711 := one at2710
theorem at2711 : batch kept 2711 2 = true := by decide +kernel
theorem tested2711 : Done 2711 2713 := lane at2711
theorem at2713 : job kept 2713 = true := by decide +kernel
theorem tested2713 : Done 2713 2714 := one at2713
theorem at2714 : batch kept 2714 2 = true := by decide +kernel
theorem tested2714 : Done 2714 2716 := lane at2714
theorem at2716 : job kept 2716 = true := by decide +kernel
theorem tested2716 : Done 2716 2717 := one at2716
theorem at2717 : batch kept 2717 2 = true := by decide +kernel
theorem tested2717 : Done 2717 2719 := lane at2717
theorem at2719 : batch kept 2719 2 = true := by decide +kernel
theorem tested2719 : Done 2719 2721 := lane at2719
theorem at2721 : job kept 2721 = true := by decide +kernel
theorem tested2721 : Done 2721 2722 := one at2721
theorem at2722 : job kept 2722 = true := by decide +kernel
theorem tested2722 : Done 2722 2723 := one at2722
theorem at2723 : job kept 2723 = true := by decide +kernel
theorem tested2723 : Done 2723 2724 := one at2723
theorem at2724p0 : part 2724 0 = true := by decide +kernel
theorem at2724p1 : part 2724 1 = true := by decide +kernel
theorem at2724p2 : part 2724 2 = true := by decide +kernel
theorem at2724p3 : part 2724 3 = true := by decide +kernel
theorem tested2724 : Done 2724 2725 := one (join at2724p0 at2724p1 at2724p2 at2724p3)
theorem at2725 : job kept 2725 = true := by decide +kernel
theorem tested2725 : Done 2725 2726 := one at2725
theorem at2726 : batch kept 2726 2 = true := by decide +kernel
theorem tested2726 : Done 2726 2728 := lane at2726
theorem at2728 : job kept 2728 = true := by decide +kernel
theorem tested2728 : Done 2728 2729 := one at2728
theorem at2729 : job kept 2729 = true := by decide +kernel
theorem tested2729 : Done 2729 2730 := one at2729
theorem at2730 : job kept 2730 = true := by decide +kernel
theorem tested2730 : Done 2730 2731 := one at2730
theorem at2731 : job kept 2731 = true := by decide +kernel
theorem tested2731 : Done 2731 2732 := one at2731
theorem at2732 : batch kept 2732 2 = true := by decide +kernel
theorem tested2732 : Done 2732 2734 := lane at2732
theorem at2734 : job kept 2734 = true := by decide +kernel
theorem tested2734 : Done 2734 2735 := one at2734
theorem at2735 : job kept 2735 = true := by decide +kernel
theorem tested2735 : Done 2735 2736 := one at2735
theorem at2736 : job kept 2736 = true := by decide +kernel
theorem tested2736 : Done 2736 2737 := one at2736
theorem at2737 : job kept 2737 = true := by decide +kernel
theorem tested2737 : Done 2737 2738 := one at2737
theorem at2738 : batch kept 2738 2 = true := by decide +kernel
theorem tested2738 : Done 2738 2740 := lane at2738
theorem at2740 : job kept 2740 = true := by decide +kernel
theorem tested2740 : Done 2740 2741 := one at2740
theorem at2741 : batch kept 2741 2 = true := by decide +kernel
theorem tested2741 : Done 2741 2743 := lane at2741
theorem at2743 : batch kept 2743 2 = true := by decide +kernel
theorem tested2743 : Done 2743 2745 := lane at2743
theorem at2745 : job kept 2745 = true := by decide +kernel
theorem tested2745 : Done 2745 2746 := one at2745
theorem at2746p0 : part 2746 0 = true := by decide +kernel
theorem at2746p1 : part 2746 1 = true := by decide +kernel
theorem at2746p2 : part 2746 2 = true := by decide +kernel
theorem at2746p3 : part 2746 3 = true := by decide +kernel
theorem tested2746 : Done 2746 2747 := one (join at2746p0 at2746p1 at2746p2 at2746p3)
theorem at2747 : batch kept 2747 2 = true := by decide +kernel
theorem tested2747 : Done 2747 2749 := lane at2747
theorem at2749 : batch kept 2749 2 = true := by decide +kernel
theorem tested2749 : Done 2749 2751 := lane at2749
theorem at2751 : job kept 2751 = true := by decide +kernel
theorem tested2751 : Done 2751 2752 := one at2751
theorem at2752 : job kept 2752 = true := by decide +kernel
theorem tested2752 : Done 2752 2753 := one at2752
theorem at2753 : job kept 2753 = true := by decide +kernel
theorem tested2753 : Done 2753 2754 := one at2753
theorem at2754 : job kept 2754 = true := by decide +kernel
theorem tested2754 : Done 2754 2755 := one at2754
theorem at2755 : batch kept 2755 2 = true := by decide +kernel
theorem tested2755 : Done 2755 2757 := lane at2755
theorem at2757 : batch kept 2757 2 = true := by decide +kernel
theorem tested2757 : Done 2757 2759 := lane at2757
theorem at2759 : job kept 2759 = true := by decide +kernel
theorem tested2759 : Done 2759 2760 := one at2759
theorem at2760 : job kept 2760 = true := by decide +kernel
theorem tested2760 : Done 2760 2761 := one at2760
theorem at2761p0 : part 2761 0 = true := by decide +kernel
theorem at2761p1 : part 2761 1 = true := by decide +kernel
theorem at2761p2 : part 2761 2 = true := by decide +kernel
theorem at2761p3 : part 2761 3 = true := by decide +kernel
theorem tested2761 : Done 2761 2762 := one (join at2761p0 at2761p1 at2761p2 at2761p3)
theorem at2762 : batch kept 2762 2 = true := by decide +kernel
theorem tested2762 : Done 2762 2764 := lane at2762
theorem at2764p0 : part 2764 0 = true := by decide +kernel
theorem at2764p1 : part 2764 1 = true := by decide +kernel
theorem at2764p2 : part 2764 2 = true := by decide +kernel
theorem at2764p3 : part 2764 3 = true := by decide +kernel
theorem tested2764 : Done 2764 2765 := one (join at2764p0 at2764p1 at2764p2 at2764p3)
theorem at2765 : job kept 2765 = true := by decide +kernel
theorem tested2765 : Done 2765 2766 := one at2765
theorem at2766 : job kept 2766 = true := by decide +kernel
theorem tested2766 : Done 2766 2767 := one at2766
theorem at2767 : batch kept 2767 2 = true := by decide +kernel
theorem tested2767 : Done 2767 2769 := lane at2767
theorem at2769 : job kept 2769 = true := by decide +kernel
theorem tested2769 : Done 2769 2770 := one at2769
theorem at2770 : job kept 2770 = true := by decide +kernel
theorem tested2770 : Done 2770 2771 := one at2770
theorem at2771 : batch kept 2771 2 = true := by decide +kernel
theorem tested2771 : Done 2771 2773 := lane at2771
theorem at2773 : batch kept 2773 2 = true := by decide +kernel
theorem tested2773 : Done 2773 2775 := lane at2773
theorem at2775 : job kept 2775 = true := by decide +kernel
theorem tested2775 : Done 2775 2776 := one at2775
theorem at2776 : job kept 2776 = true := by decide +kernel
theorem tested2776 : Done 2776 2777 := one at2776
theorem at2777 : batch kept 2777 2 = true := by decide +kernel
theorem tested2777 : Done 2777 2779 := lane at2777
theorem at2779 : job kept 2779 = true := by decide +kernel
theorem tested2779 : Done 2779 2780 := one at2779
theorem at2780 : batch kept 2780 2 = true := by decide +kernel
theorem tested2780 : Done 2780 2782 := lane at2780
theorem at2782 : batch kept 2782 2 = true := by decide +kernel
theorem tested2782 : Done 2782 2784 := lane at2782
theorem at2784 : job kept 2784 = true := by decide +kernel
theorem tested2784 : Done 2784 2785 := one at2784
theorem at2785p0 : part 2785 0 = true := by decide +kernel
theorem at2785p1 : part 2785 1 = true := by decide +kernel
theorem at2785p2 : part 2785 2 = true := by decide +kernel
theorem at2785p3 : part 2785 3 = true := by decide +kernel
theorem tested2785 : Done 2785 2786 := one (join at2785p0 at2785p1 at2785p2 at2785p3)
theorem at2786 : batch kept 2786 2 = true := by decide +kernel
theorem tested2786 : Done 2786 2788 := lane at2786
theorem at2788 : job kept 2788 = true := by decide +kernel
theorem tested2788 : Done 2788 2789 := one at2788
theorem at2789 : batch kept 2789 2 = true := by decide +kernel
theorem tested2789 : Done 2789 2791 := lane at2789
theorem at2791 : batch kept 2791 2 = true := by decide +kernel
theorem tested2791 : Done 2791 2793 := lane at2791
theorem at2793 : job kept 2793 = true := by decide +kernel
theorem tested2793 : Done 2793 2794 := one at2793
theorem at2794p0 : part 2794 0 = true := by decide +kernel
theorem at2794p1 : part 2794 1 = true := by decide +kernel
theorem at2794p2 : part 2794 2 = true := by decide +kernel
theorem at2794p3 : part 2794 3 = true := by decide +kernel
theorem tested2794 : Done 2794 2795 := one (join at2794p0 at2794p1 at2794p2 at2794p3)
theorem at2795 : job kept 2795 = true := by decide +kernel
theorem tested2795 : Done 2795 2796 := one at2795
theorem at2796 : job kept 2796 = true := by decide +kernel
theorem tested2796 : Done 2796 2797 := one at2796
theorem at2797 : batch kept 2797 3 = true := by decide +kernel
theorem tested2797 : Done 2797 2800 := lane at2797
theorem at2800 : job kept 2800 = true := by decide +kernel
theorem tested2800 : Done 2800 2801 := one at2800
theorem at2801 : job kept 2801 = true := by decide +kernel
theorem tested2801 : Done 2801 2802 := one at2801
theorem at2802 : batch kept 2802 2 = true := by decide +kernel
theorem tested2802 : Done 2802 2804 := lane at2802
theorem at2804 : batch kept 2804 2 = true := by decide +kernel
theorem tested2804 : Done 2804 2806 := lane at2804
theorem at2806p0 : part 2806 0 = true := by decide +kernel
theorem at2806p1 : part 2806 1 = true := by decide +kernel
theorem at2806p2 : part 2806 2 = true := by decide +kernel
theorem at2806p3 : part 2806 3 = true := by decide +kernel
theorem tested2806 : Done 2806 2807 := one (join at2806p0 at2806p1 at2806p2 at2806p3)
theorem at2807 : batch kept 2807 2 = true := by decide +kernel
theorem tested2807 : Done 2807 2809 := lane at2807
theorem at2809p0 : part 2809 0 = true := by decide +kernel
theorem at2809p1 : part 2809 1 = true := by decide +kernel
theorem at2809p2 : part 2809 2 = true := by decide +kernel
theorem at2809p3 : part 2809 3 = true := by decide +kernel
theorem tested2809 : Done 2809 2810 := one (join at2809p0 at2809p1 at2809p2 at2809p3)
theorem at2810 : batch kept 2810 2 = true := by decide +kernel
theorem tested2810 : Done 2810 2812 := lane at2810
theorem at2812 : job kept 2812 = true := by decide +kernel
theorem tested2812 : Done 2812 2813 := one at2812
theorem at2813 : batch kept 2813 2 = true := by decide +kernel
theorem tested2813 : Done 2813 2815 := lane at2813
theorem at2815 : job kept 2815 = true := by decide +kernel
theorem tested2815 : Done 2815 2816 := one at2815
theorem at2816 : job kept 2816 = true := by decide +kernel
theorem tested2816 : Done 2816 2817 := one at2816
theorem at2817 : job kept 2817 = true := by decide +kernel
theorem tested2817 : Done 2817 2818 := one at2817
theorem at2818 : batch kept 2818 2 = true := by decide +kernel
theorem tested2818 : Done 2818 2820 := lane at2818
theorem at2820 : job kept 2820 = true := by decide +kernel
theorem tested2820 : Done 2820 2821 := one at2820
theorem at2821 : batch kept 2821 2 = true := by decide +kernel
theorem tested2821 : Done 2821 2823 := lane at2821
theorem at2823 : job kept 2823 = true := by decide +kernel
theorem tested2823 : Done 2823 2824 := one at2823
theorem at2824 : job kept 2824 = true := by decide +kernel
theorem tested2824 : Done 2824 2825 := one at2824
theorem at2825 : job kept 2825 = true := by decide +kernel
theorem tested2825 : Done 2825 2826 := one at2825
theorem at2826 : job kept 2826 = true := by decide +kernel
theorem tested2826 : Done 2826 2827 := one at2826
theorem at2827 : batch kept 2827 2 = true := by decide +kernel
theorem tested2827 : Done 2827 2829 := lane at2827
theorem at2829 : job kept 2829 = true := by decide +kernel
theorem tested2829 : Done 2829 2830 := one at2829
theorem at2830 : job kept 2830 = true := by decide +kernel
theorem tested2830 : Done 2830 2831 := one at2830
theorem at2831 : batch kept 2831 2 = true := by decide +kernel
theorem tested2831 : Done 2831 2833 := lane at2831
theorem at2833 : job kept 2833 = true := by decide +kernel
theorem tested2833 : Done 2833 2834 := one at2833
theorem at2834 : batch kept 2834 2 = true := by decide +kernel
theorem tested2834 : Done 2834 2836 := lane at2834
theorem at2836p0 : part 2836 0 = true := by decide +kernel
theorem at2836p1 : part 2836 1 = true := by decide +kernel
theorem at2836p2 : part 2836 2 = true := by decide +kernel
theorem at2836p3 : part 2836 3 = true := by decide +kernel
theorem tested2836 : Done 2836 2837 := one (join at2836p0 at2836p1 at2836p2 at2836p3)
theorem at2837 : batch kept 2837 2 = true := by decide +kernel
theorem tested2837 : Done 2837 2839 := lane at2837
theorem at2839 : batch kept 2839 2 = true := by decide +kernel
theorem tested2839 : Done 2839 2841 := lane at2839
theorem at2841p0 : part 2841 0 = true := by decide +kernel
theorem at2841p1 : part 2841 1 = true := by decide +kernel
theorem at2841p2 : part 2841 2 = true := by decide +kernel
theorem at2841p3 : part 2841 3 = true := by decide +kernel
theorem tested2841 : Done 2841 2842 := one (join at2841p0 at2841p1 at2841p2 at2841p3)
theorem at2842 : batch kept 2842 2 = true := by decide +kernel
theorem tested2842 : Done 2842 2844 := lane at2842
theorem at2844 : job kept 2844 = true := by decide +kernel
theorem tested2844 : Done 2844 2845 := one at2844
theorem at2845 : batch kept 2845 3 = true := by decide +kernel
theorem tested2845 : Done 2845 2848 := lane at2845
theorem at2848 : job kept 2848 = true := by decide +kernel
theorem tested2848 : Done 2848 2849 := one at2848
theorem at2849 : job kept 2849 = true := by decide +kernel
theorem tested2849 : Done 2849 2850 := one at2849
theorem at2850 : job kept 2850 = true := by decide +kernel
theorem tested2850 : Done 2850 2851 := one at2850
theorem at2851 : job kept 2851 = true := by decide +kernel
theorem tested2851 : Done 2851 2852 := one at2851
theorem at2852 : batch kept 2852 2 = true := by decide +kernel
theorem tested2852 : Done 2852 2854 := lane at2852
theorem at2854 : job kept 2854 = true := by decide +kernel
theorem tested2854 : Done 2854 2855 := one at2854
theorem at2855 : job kept 2855 = true := by decide +kernel
theorem tested2855 : Done 2855 2856 := one at2855
theorem at2856 : job kept 2856 = true := by decide +kernel
theorem tested2856 : Done 2856 2857 := one at2856
theorem at2857p0 : part 2857 0 = true := by decide +kernel
theorem at2857p1 : part 2857 1 = true := by decide +kernel
theorem at2857p2 : part 2857 2 = true := by decide +kernel
theorem at2857p3 : part 2857 3 = true := by decide +kernel
theorem tested2857 : Done 2857 2858 := one (join at2857p0 at2857p1 at2857p2 at2857p3)
theorem at2858 : batch kept 2858 2 = true := by decide +kernel
theorem tested2858 : Done 2858 2860 := lane at2858
theorem at2860 : job kept 2860 = true := by decide +kernel
theorem tested2860 : Done 2860 2861 := one at2860
theorem at2861 : batch kept 2861 3 = true := by decide +kernel
theorem tested2861 : Done 2861 2864 := lane at2861
theorem at2864 : job kept 2864 = true := by decide +kernel
theorem tested2864 : Done 2864 2865 := one at2864
theorem at2865 : job kept 2865 = true := by decide +kernel
theorem tested2865 : Done 2865 2866 := one at2865
theorem at2866 : job kept 2866 = true := by decide +kernel
theorem tested2866 : Done 2866 2867 := one at2866
theorem at2867 : batch kept 2867 2 = true := by decide +kernel
theorem tested2867 : Done 2867 2869 := lane at2867
theorem at2869 : job kept 2869 = true := by decide +kernel
theorem tested2869 : Done 2869 2870 := one at2869
theorem at2870 : batch kept 2870 2 = true := by decide +kernel
theorem tested2870 : Done 2870 2872 := lane at2870
theorem at2872 : job kept 2872 = true := by decide +kernel
theorem tested2872 : Done 2872 2873 := one at2872
theorem at2873 : batch kept 2873 2 = true := by decide +kernel
theorem tested2873 : Done 2873 2875 := lane at2873
theorem at2875 : job kept 2875 = true := by decide +kernel
theorem tested2875 : Done 2875 2876 := one at2875
theorem at2876 : batch kept 2876 2 = true := by decide +kernel
theorem tested2876 : Done 2876 2878 := lane at2876
theorem at2878 : job kept 2878 = true := by decide +kernel
theorem tested2878 : Done 2878 2879 := one at2878
theorem at2879 : batch kept 2879 2 = true := by decide +kernel
theorem tested2879 : Done 2879 2881 := lane at2879
theorem at2881p0 : part 2881 0 = true := by decide +kernel
theorem at2881p1 : part 2881 1 = true := by decide +kernel
theorem at2881p2 : part 2881 2 = true := by decide +kernel
theorem at2881p3 : part 2881 3 = true := by decide +kernel
theorem tested2881 : Done 2881 2882 := one (join at2881p0 at2881p1 at2881p2 at2881p3)
theorem at2882 : batch kept 2882 2 = true := by decide +kernel
theorem tested2882 : Done 2882 2884 := lane at2882
theorem at2884p0 : part 2884 0 = true := by decide +kernel
theorem at2884p1 : part 2884 1 = true := by decide +kernel
theorem at2884p2 : part 2884 2 = true := by decide +kernel
theorem at2884p3 : part 2884 3 = true := by decide +kernel
theorem tested2884 : Done 2884 2885 := one (join at2884p0 at2884p1 at2884p2 at2884p3)
theorem at2885 : job kept 2885 = true := by decide +kernel
theorem tested2885 : Done 2885 2886 := one at2885
theorem at2886 : job kept 2886 = true := by decide +kernel
theorem tested2886 : Done 2886 2887 := one at2886
theorem at2887 : batch kept 2887 2 = true := by decide +kernel
theorem tested2887 : Done 2887 2889 := lane at2887
theorem at2889 : job kept 2889 = true := by decide +kernel
theorem tested2889 : Done 2889 2890 := one at2889
theorem at2890 : job kept 2890 = true := by decide +kernel
theorem tested2890 : Done 2890 2891 := one at2890
theorem at2891 : batch kept 2891 2 = true := by decide +kernel
theorem tested2891 : Done 2891 2893 := lane at2891
theorem at2893 : batch kept 2893 2 = true := by decide +kernel
theorem tested2893 : Done 2893 2895 := lane at2893
theorem at2895 : job kept 2895 = true := by decide +kernel
theorem tested2895 : Done 2895 2896 := one at2895
theorem at2896 : job kept 2896 = true := by decide +kernel
theorem tested2896 : Done 2896 2897 := one at2896
theorem at2897 : batch kept 2897 2 = true := by decide +kernel
theorem tested2897 : Done 2897 2899 := lane at2897
theorem at2899 : job kept 2899 = true := by decide +kernel
theorem tested2899 : Done 2899 2900 := one at2899
theorem at2900 : batch kept 2900 2 = true := by decide +kernel
theorem tested2900 : Done 2900 2902 := lane at2900
theorem at2902 : batch kept 2902 2 = true := by decide +kernel
theorem tested2902 : Done 2902 2904 := lane at2902
theorem at2904p0 : part 2904 0 = true := by decide +kernel
theorem at2904p1 : part 2904 1 = true := by decide +kernel
theorem at2904p2 : part 2904 2 = true := by decide +kernel
theorem at2904p3 : part 2904 3 = true := by decide +kernel
theorem tested2904 : Done 2904 2905 := one (join at2904p0 at2904p1 at2904p2 at2904p3)
theorem at2905p0 : part 2905 0 = true := by decide +kernel
theorem at2905p1 : part 2905 1 = true := by decide +kernel
theorem at2905p2 : part 2905 2 = true := by decide +kernel
theorem at2905p3 : part 2905 3 = true := by decide +kernel
theorem tested2905 : Done 2905 2906 := one (join at2905p0 at2905p1 at2905p2 at2905p3)
theorem at2906 : batch kept 2906 2 = true := by decide +kernel
theorem tested2906 : Done 2906 2908 := lane at2906
theorem at2908 : job kept 2908 = true := by decide +kernel
theorem tested2908 : Done 2908 2909 := one at2908
theorem at2909 : batch kept 2909 2 = true := by decide +kernel
theorem tested2909 : Done 2909 2911 := lane at2909
theorem at2911 : job kept 2911 = true := by decide +kernel
theorem tested2911 : Done 2911 2912 := one at2911
theorem at2912 : job kept 2912 = true := by decide +kernel
theorem tested2912 : Done 2912 2913 := one at2912
theorem at2913 : job kept 2913 = true := by decide +kernel
theorem tested2913 : Done 2913 2914 := one at2913
theorem at2914p0 : part 2914 0 = true := by decide +kernel
theorem at2914p1 : part 2914 1 = true := by decide +kernel
theorem at2914p2 : part 2914 2 = true := by decide +kernel
theorem at2914p3 : part 2914 3 = true := by decide +kernel
theorem tested2914 : Done 2914 2915 := one (join at2914p0 at2914p1 at2914p2 at2914p3)
theorem at2915 : job kept 2915 = true := by decide +kernel
theorem tested2915 : Done 2915 2916 := one at2915
theorem at2916 : job kept 2916 = true := by decide +kernel
theorem tested2916 : Done 2916 2917 := one at2916
theorem at2917 : batch kept 2917 3 = true := by decide +kernel
theorem tested2917 : Done 2917 2920 := lane at2917
theorem at2920p0 : part 2920 0 = true := by decide +kernel
theorem at2920p1 : part 2920 1 = true := by decide +kernel
theorem at2920p2 : part 2920 2 = true := by decide +kernel
theorem at2920p3 : part 2920 3 = true := by decide +kernel
theorem tested2920 : Done 2920 2921 := one (join at2920p0 at2920p1 at2920p2 at2920p3)
theorem at2921 : job kept 2921 = true := by decide +kernel
theorem tested2921 : Done 2921 2922 := one at2921
theorem at2922 : batch kept 2922 2 = true := by decide +kernel
theorem tested2922 : Done 2922 2924 := lane at2922
theorem at2924 : batch kept 2924 2 = true := by decide +kernel
theorem tested2924 : Done 2924 2926 := lane at2924
theorem at2926 : job kept 2926 = true := by decide +kernel
theorem tested2926 : Done 2926 2927 := one at2926
theorem at2927 : batch kept 2927 2 = true := by decide +kernel
theorem tested2927 : Done 2927 2929 := lane at2927
theorem at2929p0 : part 2929 0 = true := by decide +kernel
theorem at2929p1 : part 2929 1 = true := by decide +kernel
theorem at2929p2 : part 2929 2 = true := by decide +kernel
theorem at2929p3 : part 2929 3 = true := by decide +kernel
theorem tested2929 : Done 2929 2930 := one (join at2929p0 at2929p1 at2929p2 at2929p3)
theorem at2930 : batch kept 2930 2 = true := by decide +kernel
theorem tested2930 : Done 2930 2932 := lane at2930
theorem at2932 : job kept 2932 = true := by decide +kernel
theorem tested2932 : Done 2932 2933 := one at2932

theorem page2617 : Done 2617 2933 :=
  (pair (pair (pair (pair (pair (pair (pair tested2617 (pair tested2618 tested2620)) (pair (pair tested2621 tested2624) (pair tested2625 tested2626))) (pair (pair tested2627 (pair tested2629 tested2631)) (pair (pair tested2632 tested2633) (pair tested2634 tested2635)))) (pair (pair (pair tested2638 (pair tested2639 tested2640)) (pair (pair tested2641 tested2642) (pair tested2644 tested2645))) (pair (pair tested2647 (pair tested2649 tested2650)) (pair (pair tested2651 tested2652) (pair tested2653 tested2655))))) (pair (pair (pair (pair tested2656 (pair tested2657 tested2659)) (pair (pair tested2660 tested2662) (pair tested2663 tested2664))) (pair (pair tested2665 (pair tested2666 tested2668)) (pair (pair tested2669 tested2671) (pair tested2673 tested2674)))) (pair (pair (pair tested2675 (pair tested2676 tested2677)) (pair (pair tested2680 tested2681) (pair tested2683 tested2685))) (pair (pair tested2686 (pair tested2687 tested2689)) (pair (pair tested2690 tested2692) (pair tested2693 tested2694)))))) (pair (pair (pair (pair (pair tested2695 (pair tested2696 tested2697)) (pair (pair tested2698 tested2700) (pair tested2701 tested2702))) (pair (pair tested2704 (pair tested2705 tested2706)) (pair (pair tested2707 tested2710) (pair tested2711 tested2713)))) (pair (pair (pair tested2714 (pair tested2716 tested2717)) (pair (pair tested2719 tested2721) (pair tested2722 tested2723))) (pair (pair tested2724 (pair tested2725 tested2726)) (pair (pair tested2728 tested2729) (pair tested2730 tested2731))))) (pair (pair (pair (pair tested2732 (pair tested2734 tested2735)) (pair (pair tested2736 tested2737) (pair tested2738 tested2740))) (pair (pair tested2741 (pair tested2743 tested2745)) (pair (pair tested2746 tested2747) (pair tested2749 tested2751)))) (pair (pair (pair tested2752 (pair tested2753 tested2754)) (pair (pair tested2755 tested2757) (pair tested2759 tested2760))) (pair (pair (pair tested2761 tested2762) (pair tested2764 tested2765)) (pair (pair tested2766 tested2767) (pair tested2769 tested2770))))))) (pair (pair (pair (pair (pair (pair tested2771 (pair tested2773 tested2775)) (pair (pair tested2776 tested2777) (pair tested2779 tested2780))) (pair (pair tested2782 (pair tested2784 tested2785)) (pair (pair tested2786 tested2788) (pair tested2789 tested2791)))) (pair (pair (pair tested2793 (pair tested2794 tested2795)) (pair (pair tested2796 tested2797) (pair tested2800 tested2801))) (pair (pair tested2802 (pair tested2804 tested2806)) (pair (pair tested2807 tested2809) (pair tested2810 tested2812))))) (pair (pair (pair (pair tested2813 (pair tested2815 tested2816)) (pair (pair tested2817 tested2818) (pair tested2820 tested2821))) (pair (pair tested2823 (pair tested2824 tested2825)) (pair (pair tested2826 tested2827) (pair tested2829 tested2830)))) (pair (pair (pair tested2831 (pair tested2833 tested2834)) (pair (pair tested2836 tested2837) (pair tested2839 tested2841))) (pair (pair tested2842 (pair tested2844 tested2845)) (pair (pair tested2848 tested2849) (pair tested2850 tested2851)))))) (pair (pair (pair (pair (pair tested2852 (pair tested2854 tested2855)) (pair (pair tested2856 tested2857) (pair tested2858 tested2860))) (pair (pair tested2861 (pair tested2864 tested2865)) (pair (pair tested2866 tested2867) (pair tested2869 tested2870)))) (pair (pair (pair tested2872 (pair tested2873 tested2875)) (pair (pair tested2876 tested2878) (pair tested2879 tested2881))) (pair (pair tested2882 (pair tested2884 tested2885)) (pair (pair tested2886 tested2887) (pair tested2889 tested2890))))) (pair (pair (pair (pair tested2891 (pair tested2893 tested2895)) (pair (pair tested2896 tested2897) (pair tested2899 tested2900))) (pair (pair tested2902 (pair tested2904 tested2905)) (pair (pair tested2906 tested2908) (pair tested2909 tested2911)))) (pair (pair (pair tested2912 (pair tested2913 tested2914)) (pair (pair tested2915 tested2916) (pair tested2917 tested2920))) (pair (pair (pair tested2921 tested2922) (pair tested2924 tested2926)) (pair (pair tested2927 tested2929) (pair tested2930 tested2932))))))))

end A366724.Junco
#print axioms A366724.Junco.page2617
