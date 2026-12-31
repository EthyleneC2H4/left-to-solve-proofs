import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at8707 : job kept 8707 = true := by decide +kernel
theorem tested8707 : Done 8707 8708 := one at8707
theorem at8708 : job kept 8708 = true := by decide +kernel
theorem tested8708 : Done 8708 8709 := one at8708
theorem at8709 : job kept 8709 = true := by decide +kernel
theorem tested8709 : Done 8709 8710 := one at8709
theorem at8710p0 : part 8710 0 = true := by decide +kernel
theorem at8710p1 : part 8710 1 = true := by decide +kernel
theorem at8710p2 : part 8710 2 = true := by decide +kernel
theorem at8710p3 : part 8710 3 = true := by decide +kernel
theorem tested8710 : Done 8710 8711 := one (join at8710p0 at8710p1 at8710p2 at8710p3)
theorem at8711 : job kept 8711 = true := by decide +kernel
theorem tested8711 : Done 8711 8712 := one at8711
theorem at8712 : job kept 8712 = true := by decide +kernel
theorem tested8712 : Done 8712 8713 := one at8712
theorem at8713p0 : part 8713 0 = true := by decide +kernel
theorem at8713p1 : part 8713 1 = true := by decide +kernel
theorem at8713p2 : part 8713 2 = true := by decide +kernel
theorem at8713p3 : part 8713 3 = true := by decide +kernel
theorem tested8713 : Done 8713 8714 := one (join at8713p0 at8713p1 at8713p2 at8713p3)
theorem at8714 : job kept 8714 = true := by decide +kernel
theorem tested8714 : Done 8714 8715 := one at8714
theorem at8715 : job kept 8715 = true := by decide +kernel
theorem tested8715 : Done 8715 8716 := one at8715
theorem at8716p0 : part 8716 0 = true := by decide +kernel
theorem at8716p1 : part 8716 1 = true := by decide +kernel
theorem at8716p2 : part 8716 2 = true := by decide +kernel
theorem at8716p3 : part 8716 3 = true := by decide +kernel
theorem tested8716 : Done 8716 8717 := one (join at8716p0 at8716p1 at8716p2 at8716p3)
theorem at8717 : batch kept 8717 2 = true := by decide +kernel
theorem tested8717 : Done 8717 8719 := lane at8717
theorem at8719 : job kept 8719 = true := by decide +kernel
theorem tested8719 : Done 8719 8720 := one at8719
theorem at8720 : job kept 8720 = true := by decide +kernel
theorem tested8720 : Done 8720 8721 := one at8720
theorem at8721p0 : part 8721 0 = true := by decide +kernel
theorem at8721p1 : part 8721 1 = true := by decide +kernel
theorem at8721p2 : part 8721 2 = true := by decide +kernel
theorem at8721p3 : part 8721 3 = true := by decide +kernel
theorem tested8721 : Done 8721 8722 := one (join at8721p0 at8721p1 at8721p2 at8721p3)
theorem at8722 : job kept 8722 = true := by decide +kernel
theorem tested8722 : Done 8722 8723 := one at8722
theorem at8723 : job kept 8723 = true := by decide +kernel
theorem tested8723 : Done 8723 8724 := one at8723
theorem at8724p0 : part 8724 0 = true := by decide +kernel
theorem at8724p1 : part 8724 1 = true := by decide +kernel
theorem at8724p2 : part 8724 2 = true := by decide +kernel
theorem at8724p3 : part 8724 3 = true := by decide +kernel
theorem tested8724 : Done 8724 8725 := one (join at8724p0 at8724p1 at8724p2 at8724p3)
theorem at8725 : job kept 8725 = true := by decide +kernel
theorem tested8725 : Done 8725 8726 := one at8725
theorem at8726 : batch kept 8726 2 = true := by decide +kernel
theorem tested8726 : Done 8726 8728 := lane at8726
theorem at8728p0 : part 8728 0 = true := by decide +kernel
theorem at8728p1 : part 8728 1 = true := by decide +kernel
theorem at8728p2 : part 8728 2 = true := by decide +kernel
theorem at8728p3 : part 8728 3 = true := by decide +kernel
theorem tested8728 : Done 8728 8729 := one (join at8728p0 at8728p1 at8728p2 at8728p3)
theorem at8729 : job kept 8729 = true := by decide +kernel
theorem tested8729 : Done 8729 8730 := one at8729
theorem at8730 : job kept 8730 = true := by decide +kernel
theorem tested8730 : Done 8730 8731 := one at8730
theorem at8731 : job kept 8731 = true := by decide +kernel
theorem tested8731 : Done 8731 8732 := one at8731
theorem at8732 : batch kept 8732 2 = true := by decide +kernel
theorem tested8732 : Done 8732 8734 := lane at8732
theorem at8734p0 : part 8734 0 = true := by decide +kernel
theorem at8734p1 : part 8734 1 = true := by decide +kernel
theorem at8734p2 : part 8734 2 = true := by decide +kernel
theorem at8734p3 : part 8734 3 = true := by decide +kernel
theorem tested8734 : Done 8734 8735 := one (join at8734p0 at8734p1 at8734p2 at8734p3)
theorem at8735 : job kept 8735 = true := by decide +kernel
theorem tested8735 : Done 8735 8736 := one at8735
theorem at8736p0 : part 8736 0 = true := by decide +kernel
theorem at8736p1 : part 8736 1 = true := by decide +kernel
theorem at8736p2 : part 8736 2 = true := by decide +kernel
theorem at8736p3 : part 8736 3 = true := by decide +kernel
theorem tested8736 : Done 8736 8737 := one (join at8736p0 at8736p1 at8736p2 at8736p3)
theorem at8737p0 : part 8737 0 = true := by decide +kernel
theorem at8737p1 : part 8737 1 = true := by decide +kernel
theorem at8737p2 : part 8737 2 = true := by decide +kernel
theorem at8737p3 : part 8737 3 = true := by decide +kernel
theorem tested8737 : Done 8737 8738 := one (join at8737p0 at8737p1 at8737p2 at8737p3)
theorem at8738 : batch kept 8738 2 = true := by decide +kernel
theorem tested8738 : Done 8738 8740 := lane at8738
theorem at8740p0 : part 8740 0 = true := by decide +kernel
theorem at8740p1 : part 8740 1 = true := by decide +kernel
theorem at8740p2 : part 8740 2 = true := by decide +kernel
theorem at8740p3 : part 8740 3 = true := by decide +kernel
theorem tested8740 : Done 8740 8741 := one (join at8740p0 at8740p1 at8740p2 at8740p3)
theorem at8741 : job kept 8741 = true := by decide +kernel
theorem tested8741 : Done 8741 8742 := one at8741
theorem at8742 : job kept 8742 = true := by decide +kernel
theorem tested8742 : Done 8742 8743 := one at8742
theorem at8743 : job kept 8743 = true := by decide +kernel
theorem tested8743 : Done 8743 8744 := one at8743
theorem at8744 : job kept 8744 = true := by decide +kernel
theorem tested8744 : Done 8744 8745 := one at8744
theorem at8745p0 : part 8745 0 = true := by decide +kernel
theorem at8745p1 : part 8745 1 = true := by decide +kernel
theorem at8745p2 : part 8745 2 = true := by decide +kernel
theorem at8745p3 : part 8745 3 = true := by decide +kernel
theorem tested8745 : Done 8745 8746 := one (join at8745p0 at8745p1 at8745p2 at8745p3)
theorem at8746p0 : part 8746 0 = true := by decide +kernel
theorem at8746p1 : part 8746 1 = true := by decide +kernel
theorem at8746p2 : part 8746 2 = true := by decide +kernel
theorem at8746p3 : part 8746 3 = true := by decide +kernel
theorem tested8746 : Done 8746 8747 := one (join at8746p0 at8746p1 at8746p2 at8746p3)
theorem at8747 : batch kept 8747 2 = true := by decide +kernel
theorem tested8747 : Done 8747 8749 := lane at8747
theorem at8749 : job kept 8749 = true := by decide +kernel
theorem tested8749 : Done 8749 8750 := one at8749
theorem at8750 : job kept 8750 = true := by decide +kernel
theorem tested8750 : Done 8750 8751 := one at8750
theorem at8751 : job kept 8751 = true := by decide +kernel
theorem tested8751 : Done 8751 8752 := one at8751
theorem at8752p0 : part 8752 0 = true := by decide +kernel
theorem at8752p1 : part 8752 1 = true := by decide +kernel
theorem at8752p2 : part 8752 2 = true := by decide +kernel
theorem at8752p3 : part 8752 3 = true := by decide +kernel
theorem tested8752 : Done 8752 8753 := one (join at8752p0 at8752p1 at8752p2 at8752p3)
theorem at8753 : job kept 8753 = true := by decide +kernel
theorem tested8753 : Done 8753 8754 := one at8753
theorem at8754 : job kept 8754 = true := by decide +kernel
theorem tested8754 : Done 8754 8755 := one at8754
theorem at8755 : job kept 8755 = true := by decide +kernel
theorem tested8755 : Done 8755 8756 := one at8755
theorem at8756 : job kept 8756 = true := by decide +kernel
theorem tested8756 : Done 8756 8757 := one at8756
theorem at8757 : job kept 8757 = true := by decide +kernel
theorem tested8757 : Done 8757 8758 := one at8757
theorem at8758 : job kept 8758 = true := by decide +kernel
theorem tested8758 : Done 8758 8759 := one at8758
theorem at8759 : job kept 8759 = true := by decide +kernel
theorem tested8759 : Done 8759 8760 := one at8759
theorem at8760 : job kept 8760 = true := by decide +kernel
theorem tested8760 : Done 8760 8761 := one at8760
theorem at8761p0 : part 8761 0 = true := by decide +kernel
theorem at8761p1 : part 8761 1 = true := by decide +kernel
theorem at8761p2 : part 8761 2 = true := by decide +kernel
theorem at8761p3 : part 8761 3 = true := by decide +kernel
theorem tested8761 : Done 8761 8762 := one (join at8761p0 at8761p1 at8761p2 at8761p3)
theorem at8762 : batch kept 8762 2 = true := by decide +kernel
theorem tested8762 : Done 8762 8764 := lane at8762
theorem at8764p0 : part 8764 0 = true := by decide +kernel
theorem at8764p1 : part 8764 1 = true := by decide +kernel
theorem at8764p2 : part 8764 2 = true := by decide +kernel
theorem at8764p3 : part 8764 3 = true := by decide +kernel
theorem tested8764 : Done 8764 8765 := one (join at8764p0 at8764p1 at8764p2 at8764p3)
theorem at8765 : job kept 8765 = true := by decide +kernel
theorem tested8765 : Done 8765 8766 := one at8765
theorem at8766 : job kept 8766 = true := by decide +kernel
theorem tested8766 : Done 8766 8767 := one at8766
theorem at8767 : batch kept 8767 2 = true := by decide +kernel
theorem tested8767 : Done 8767 8769 := lane at8767
theorem at8769p0 : part 8769 0 = true := by decide +kernel
theorem at8769p1 : part 8769 1 = true := by decide +kernel
theorem at8769p2 : part 8769 2 = true := by decide +kernel
theorem at8769p3 : part 8769 3 = true := by decide +kernel
theorem tested8769 : Done 8769 8770 := one (join at8769p0 at8769p1 at8769p2 at8769p3)
theorem at8770p0 : part 8770 0 = true := by decide +kernel
theorem at8770p1 : part 8770 1 = true := by decide +kernel
theorem at8770p2 : part 8770 2 = true := by decide +kernel
theorem at8770p3 : part 8770 3 = true := by decide +kernel
theorem tested8770 : Done 8770 8771 := one (join at8770p0 at8770p1 at8770p2 at8770p3)
theorem at8771 : job kept 8771 = true := by decide +kernel
theorem tested8771 : Done 8771 8772 := one at8771
theorem at8772p0 : part 8772 0 = true := by decide +kernel
theorem at8772p1 : part 8772 1 = true := by decide +kernel
theorem at8772p2 : part 8772 2 = true := by decide +kernel
theorem at8772p3 : part 8772 3 = true := by decide +kernel
theorem tested8772 : Done 8772 8773 := one (join at8772p0 at8772p1 at8772p2 at8772p3)
theorem at8773 : job kept 8773 = true := by decide +kernel
theorem tested8773 : Done 8773 8774 := one at8773
theorem at8774 : batch kept 8774 2 = true := by decide +kernel
theorem tested8774 : Done 8774 8776 := lane at8774
theorem at8776p0 : part 8776 0 = true := by decide +kernel
theorem at8776p1 : part 8776 1 = true := by decide +kernel
theorem at8776p2 : part 8776 2 = true := by decide +kernel
theorem at8776p3 : part 8776 3 = true := by decide +kernel
theorem tested8776 : Done 8776 8777 := one (join at8776p0 at8776p1 at8776p2 at8776p3)
theorem at8777 : job kept 8777 = true := by decide +kernel
theorem tested8777 : Done 8777 8778 := one at8777
theorem at8778 : job kept 8778 = true := by decide +kernel
theorem tested8778 : Done 8778 8779 := one at8778
theorem at8779 : job kept 8779 = true := by decide +kernel
theorem tested8779 : Done 8779 8780 := one at8779
theorem at8780 : job kept 8780 = true := by decide +kernel
theorem tested8780 : Done 8780 8781 := one at8780
theorem at8781 : job kept 8781 = true := by decide +kernel
theorem tested8781 : Done 8781 8782 := one at8781
theorem at8782 : job kept 8782 = true := by decide +kernel
theorem tested8782 : Done 8782 8783 := one at8782
theorem at8783 : job kept 8783 = true := by decide +kernel
theorem tested8783 : Done 8783 8784 := one at8783
theorem at8784p0 : part 8784 0 = true := by decide +kernel
theorem at8784p1 : part 8784 1 = true := by decide +kernel
theorem at8784p2 : part 8784 2 = true := by decide +kernel
theorem at8784p3 : part 8784 3 = true := by decide +kernel
theorem tested8784 : Done 8784 8785 := one (join at8784p0 at8784p1 at8784p2 at8784p3)
theorem at8785p0 : part 8785 0 = true := by decide +kernel
theorem at8785p1 : part 8785 1 = true := by decide +kernel
theorem at8785p2 : part 8785 2 = true := by decide +kernel
theorem at8785p3 : part 8785 3 = true := by decide +kernel
theorem tested8785 : Done 8785 8786 := one (join at8785p0 at8785p1 at8785p2 at8785p3)
theorem at8786 : job kept 8786 = true := by decide +kernel
theorem tested8786 : Done 8786 8787 := one at8786
theorem at8787 : job kept 8787 = true := by decide +kernel
theorem tested8787 : Done 8787 8788 := one at8787
theorem at8788 : job kept 8788 = true := by decide +kernel
theorem tested8788 : Done 8788 8789 := one at8788
theorem at8789 : job kept 8789 = true := by decide +kernel
theorem tested8789 : Done 8789 8790 := one at8789
theorem at8790 : job kept 8790 = true := by decide +kernel
theorem tested8790 : Done 8790 8791 := one at8790
theorem at8791 : job kept 8791 = true := by decide +kernel
theorem tested8791 : Done 8791 8792 := one at8791
theorem at8792 : job kept 8792 = true := by decide +kernel
theorem tested8792 : Done 8792 8793 := one at8792
theorem at8793 : job kept 8793 = true := by decide +kernel
theorem tested8793 : Done 8793 8794 := one at8793
theorem at8794p0 : part 8794 0 = true := by decide +kernel
theorem at8794p1 : part 8794 1 = true := by decide +kernel
theorem at8794p2 : part 8794 2 = true := by decide +kernel
theorem at8794p3 : part 8794 3 = true := by decide +kernel
theorem tested8794 : Done 8794 8795 := one (join at8794p0 at8794p1 at8794p2 at8794p3)
theorem at8795 : job kept 8795 = true := by decide +kernel
theorem tested8795 : Done 8795 8796 := one at8795
theorem at8796 : job kept 8796 = true := by decide +kernel
theorem tested8796 : Done 8796 8797 := one at8796
theorem at8797 : batch kept 8797 2 = true := by decide +kernel
theorem tested8797 : Done 8797 8799 := lane at8797
theorem at8799 : job kept 8799 = true := by decide +kernel
theorem tested8799 : Done 8799 8800 := one at8799
theorem at8800p0 : part 8800 0 = true := by decide +kernel
theorem at8800p1 : part 8800 1 = true := by decide +kernel
theorem at8800p2 : part 8800 2 = true := by decide +kernel
theorem at8800p3 : part 8800 3 = true := by decide +kernel
theorem tested8800 : Done 8800 8801 := one (join at8800p0 at8800p1 at8800p2 at8800p3)
theorem at8801 : job kept 8801 = true := by decide +kernel
theorem tested8801 : Done 8801 8802 := one at8801
theorem at8802 : job kept 8802 = true := by decide +kernel
theorem tested8802 : Done 8802 8803 := one at8802
theorem at8803 : job kept 8803 = true := by decide +kernel
theorem tested8803 : Done 8803 8804 := one at8803
theorem at8804 : job kept 8804 = true := by decide +kernel
theorem tested8804 : Done 8804 8805 := one at8804
theorem at8805 : job kept 8805 = true := by decide +kernel
theorem tested8805 : Done 8805 8806 := one at8805
theorem at8806p0 : part 8806 0 = true := by decide +kernel
theorem at8806p1 : part 8806 1 = true := by decide +kernel
theorem at8806p2 : part 8806 2 = true := by decide +kernel
theorem at8806p3 : part 8806 3 = true := by decide +kernel
theorem tested8806 : Done 8806 8807 := one (join at8806p0 at8806p1 at8806p2 at8806p3)
theorem at8807 : job kept 8807 = true := by decide +kernel
theorem tested8807 : Done 8807 8808 := one at8807
theorem at8808 : job kept 8808 = true := by decide +kernel
theorem tested8808 : Done 8808 8809 := one at8808
theorem at8809p0 : part 8809 0 = true := by decide +kernel
theorem at8809p1 : part 8809 1 = true := by decide +kernel
theorem at8809p2 : part 8809 2 = true := by decide +kernel
theorem at8809p3 : part 8809 3 = true := by decide +kernel
theorem tested8809 : Done 8809 8810 := one (join at8809p0 at8809p1 at8809p2 at8809p3)
theorem at8810 : batch kept 8810 2 = true := by decide +kernel
theorem tested8810 : Done 8810 8812 := lane at8810
theorem at8812p0 : part 8812 0 = true := by decide +kernel
theorem at8812p1 : part 8812 1 = true := by decide +kernel
theorem at8812p2 : part 8812 2 = true := by decide +kernel
theorem at8812p3 : part 8812 3 = true := by decide +kernel
theorem tested8812 : Done 8812 8813 := one (join at8812p0 at8812p1 at8812p2 at8812p3)
theorem at8813 : job kept 8813 = true := by decide +kernel
theorem tested8813 : Done 8813 8814 := one at8813
theorem at8814 : job kept 8814 = true := by decide +kernel
theorem tested8814 : Done 8814 8815 := one at8814
theorem at8815 : job kept 8815 = true := by decide +kernel
theorem tested8815 : Done 8815 8816 := one at8815
theorem at8816 : job kept 8816 = true := by decide +kernel
theorem tested8816 : Done 8816 8817 := one at8816
theorem at8817 : job kept 8817 = true := by decide +kernel
theorem tested8817 : Done 8817 8818 := one at8817
theorem at8818 : job kept 8818 = true := by decide +kernel
theorem tested8818 : Done 8818 8819 := one at8818
theorem at8819 : job kept 8819 = true := by decide +kernel
theorem tested8819 : Done 8819 8820 := one at8819
theorem at8820 : job kept 8820 = true := by decide +kernel
theorem tested8820 : Done 8820 8821 := one at8820
theorem at8821 : job kept 8821 = true := by decide +kernel
theorem tested8821 : Done 8821 8822 := one at8821
theorem at8822 : batch kept 8822 2 = true := by decide +kernel
theorem tested8822 : Done 8822 8824 := lane at8822
theorem at8824p0 : part 8824 0 = true := by decide +kernel
theorem at8824p1 : part 8824 1 = true := by decide +kernel
theorem at8824p2 : part 8824 2 = true := by decide +kernel
theorem at8824p3 : part 8824 3 = true := by decide +kernel
theorem tested8824 : Done 8824 8825 := one (join at8824p0 at8824p1 at8824p2 at8824p3)
theorem at8825 : job kept 8825 = true := by decide +kernel
theorem tested8825 : Done 8825 8826 := one at8825
theorem at8826p0 : part 8826 0 = true := by decide +kernel
theorem at8826p1 : part 8826 1 = true := by decide +kernel
theorem at8826p2 : part 8826 2 = true := by decide +kernel
theorem at8826p3 : part 8826 3 = true := by decide +kernel
theorem tested8826 : Done 8826 8827 := one (join at8826p0 at8826p1 at8826p2 at8826p3)
theorem at8827 : job kept 8827 = true := by decide +kernel
theorem tested8827 : Done 8827 8828 := one at8827
theorem at8828 : job kept 8828 = true := by decide +kernel
theorem tested8828 : Done 8828 8829 := one at8828
theorem at8829 : job kept 8829 = true := by decide +kernel
theorem tested8829 : Done 8829 8830 := one at8829
theorem at8830 : job kept 8830 = true := by decide +kernel
theorem tested8830 : Done 8830 8831 := one at8830
theorem at8831 : job kept 8831 = true := by decide +kernel
theorem tested8831 : Done 8831 8832 := one at8831
theorem at8832 : job kept 8832 = true := by decide +kernel
theorem tested8832 : Done 8832 8833 := one at8832
theorem at8833p0 : part 8833 0 = true := by decide +kernel
theorem at8833p1 : part 8833 1 = true := by decide +kernel
theorem at8833p2 : part 8833 2 = true := by decide +kernel
theorem at8833p3 : part 8833 3 = true := by decide +kernel
theorem tested8833 : Done 8833 8834 := one (join at8833p0 at8833p1 at8833p2 at8833p3)
theorem at8834 : job kept 8834 = true := by decide +kernel
theorem tested8834 : Done 8834 8835 := one at8834
theorem at8835 : job kept 8835 = true := by decide +kernel
theorem tested8835 : Done 8835 8836 := one at8835
theorem at8836p0 : part 8836 0 = true := by decide +kernel
theorem at8836p1 : part 8836 1 = true := by decide +kernel
theorem at8836p2 : part 8836 2 = true := by decide +kernel
theorem at8836p3 : part 8836 3 = true := by decide +kernel
theorem tested8836 : Done 8836 8837 := one (join at8836p0 at8836p1 at8836p2 at8836p3)
theorem at8837 : batch kept 8837 2 = true := by decide +kernel
theorem tested8837 : Done 8837 8839 := lane at8837
theorem at8839 : job kept 8839 = true := by decide +kernel
theorem tested8839 : Done 8839 8840 := one at8839
theorem at8840 : job kept 8840 = true := by decide +kernel
theorem tested8840 : Done 8840 8841 := one at8840
theorem at8841p0 : part 8841 0 = true := by decide +kernel
theorem at8841p1 : part 8841 1 = true := by decide +kernel
theorem at8841p2 : part 8841 2 = true := by decide +kernel
theorem at8841p3 : part 8841 3 = true := by decide +kernel
theorem tested8841 : Done 8841 8842 := one (join at8841p0 at8841p1 at8841p2 at8841p3)
theorem at8842 : job kept 8842 = true := by decide +kernel
theorem tested8842 : Done 8842 8843 := one at8842
theorem at8843 : job kept 8843 = true := by decide +kernel
theorem tested8843 : Done 8843 8844 := one at8843
theorem at8844p0 : part 8844 0 = true := by decide +kernel
theorem at8844p1 : part 8844 1 = true := by decide +kernel
theorem at8844p2 : part 8844 2 = true := by decide +kernel
theorem at8844p3 : part 8844 3 = true := by decide +kernel
theorem tested8844 : Done 8844 8845 := one (join at8844p0 at8844p1 at8844p2 at8844p3)
theorem at8845 : job kept 8845 = true := by decide +kernel
theorem tested8845 : Done 8845 8846 := one at8845
theorem at8846 : batch kept 8846 2 = true := by decide +kernel
theorem tested8846 : Done 8846 8848 := lane at8846
theorem at8848 : job kept 8848 = true := by decide +kernel
theorem tested8848 : Done 8848 8849 := one at8848
theorem at8849 : job kept 8849 = true := by decide +kernel
theorem tested8849 : Done 8849 8850 := one at8849
theorem at8850 : job kept 8850 = true := by decide +kernel
theorem tested8850 : Done 8850 8851 := one at8850
theorem at8851 : job kept 8851 = true := by decide +kernel
theorem tested8851 : Done 8851 8852 := one at8851
theorem at8852 : batch kept 8852 2 = true := by decide +kernel
theorem tested8852 : Done 8852 8854 := lane at8852
theorem at8854p0 : part 8854 0 = true := by decide +kernel
theorem at8854p1 : part 8854 1 = true := by decide +kernel
theorem at8854p2 : part 8854 2 = true := by decide +kernel
theorem at8854p3 : part 8854 3 = true := by decide +kernel
theorem tested8854 : Done 8854 8855 := one (join at8854p0 at8854p1 at8854p2 at8854p3)
theorem at8855 : job kept 8855 = true := by decide +kernel
theorem tested8855 : Done 8855 8856 := one at8855
theorem at8856p0 : part 8856 0 = true := by decide +kernel
theorem at8856p1 : part 8856 1 = true := by decide +kernel
theorem at8856p2 : part 8856 2 = true := by decide +kernel
theorem at8856p3 : part 8856 3 = true := by decide +kernel
theorem tested8856 : Done 8856 8857 := one (join at8856p0 at8856p1 at8856p2 at8856p3)
theorem at8857p0 : part 8857 0 = true := by decide +kernel
theorem at8857p1 : part 8857 1 = true := by decide +kernel
theorem at8857p2 : part 8857 2 = true := by decide +kernel
theorem at8857p3 : part 8857 3 = true := by decide +kernel
theorem tested8857 : Done 8857 8858 := one (join at8857p0 at8857p1 at8857p2 at8857p3)
theorem at8858 : batch kept 8858 2 = true := by decide +kernel
theorem tested8858 : Done 8858 8860 := lane at8858
theorem at8860p0 : part 8860 0 = true := by decide +kernel
theorem at8860p1 : part 8860 1 = true := by decide +kernel
theorem at8860p2 : part 8860 2 = true := by decide +kernel
theorem at8860p3 : part 8860 3 = true := by decide +kernel
theorem tested8860 : Done 8860 8861 := one (join at8860p0 at8860p1 at8860p2 at8860p3)
theorem at8861 : job kept 8861 = true := by decide +kernel
theorem tested8861 : Done 8861 8862 := one at8861
theorem at8862 : job kept 8862 = true := by decide +kernel
theorem tested8862 : Done 8862 8863 := one at8862
theorem at8863 : job kept 8863 = true := by decide +kernel
theorem tested8863 : Done 8863 8864 := one at8863
theorem at8864 : job kept 8864 = true := by decide +kernel
theorem tested8864 : Done 8864 8865 := one at8864
theorem at8865 : job kept 8865 = true := by decide +kernel
theorem tested8865 : Done 8865 8866 := one at8865
theorem at8866p0 : part 8866 0 = true := by decide +kernel
theorem at8866p1 : part 8866 1 = true := by decide +kernel
theorem at8866p2 : part 8866 2 = true := by decide +kernel
theorem at8866p3 : part 8866 3 = true := by decide +kernel
theorem tested8866 : Done 8866 8867 := one (join at8866p0 at8866p1 at8866p2 at8866p3)
theorem at8867 : job kept 8867 = true := by decide +kernel
theorem tested8867 : Done 8867 8868 := one at8867
theorem at8868 : job kept 8868 = true := by decide +kernel
theorem tested8868 : Done 8868 8869 := one at8868
theorem at8869 : job kept 8869 = true := by decide +kernel
theorem tested8869 : Done 8869 8870 := one at8869
theorem at8870 : job kept 8870 = true := by decide +kernel
theorem tested8870 : Done 8870 8871 := one at8870
theorem at8871 : job kept 8871 = true := by decide +kernel
theorem tested8871 : Done 8871 8872 := one at8871
theorem at8872 : job kept 8872 = true := by decide +kernel
theorem tested8872 : Done 8872 8873 := one at8872
theorem at8873 : job kept 8873 = true := by decide +kernel
theorem tested8873 : Done 8873 8874 := one at8873
theorem at8874 : job kept 8874 = true := by decide +kernel
theorem tested8874 : Done 8874 8875 := one at8874
theorem at8875 : job kept 8875 = true := by decide +kernel
theorem tested8875 : Done 8875 8876 := one at8875
theorem at8876 : job kept 8876 = true := by decide +kernel
theorem tested8876 : Done 8876 8877 := one at8876
theorem at8877 : job kept 8877 = true := by decide +kernel
theorem tested8877 : Done 8877 8878 := one at8877
theorem at8878 : job kept 8878 = true := by decide +kernel
theorem tested8878 : Done 8878 8879 := one at8878
theorem at8879 : job kept 8879 = true := by decide +kernel
theorem tested8879 : Done 8879 8880 := one at8879
theorem at8880 : job kept 8880 = true := by decide +kernel
theorem tested8880 : Done 8880 8881 := one at8880
theorem at8881p0 : part 8881 0 = true := by decide +kernel
theorem at8881p1 : part 8881 1 = true := by decide +kernel
theorem at8881p2 : part 8881 2 = true := by decide +kernel
theorem at8881p3 : part 8881 3 = true := by decide +kernel
theorem tested8881 : Done 8881 8882 := one (join at8881p0 at8881p1 at8881p2 at8881p3)
theorem at8882 : batch kept 8882 2 = true := by decide +kernel
theorem tested8882 : Done 8882 8884 := lane at8882
theorem at8884p0 : part 8884 0 = true := by decide +kernel
theorem at8884p1 : part 8884 1 = true := by decide +kernel
theorem at8884p2 : part 8884 2 = true := by decide +kernel
theorem at8884p3 : part 8884 3 = true := by decide +kernel
theorem tested8884 : Done 8884 8885 := one (join at8884p0 at8884p1 at8884p2 at8884p3)

theorem page8707 : Done 8707 8885 :=
  (pair (pair (pair (pair (pair (pair (pair tested8707 tested8708) (pair tested8709 (pair tested8710 tested8711))) (pair (pair tested8712 tested8713) (pair tested8714 (pair tested8715 tested8716)))) (pair (pair (pair tested8717 tested8719) (pair tested8720 (pair tested8721 tested8722))) (pair (pair tested8723 tested8724) (pair tested8725 (pair tested8726 tested8728))))) (pair (pair (pair (pair tested8729 tested8730) (pair tested8731 (pair tested8732 tested8734))) (pair (pair tested8735 tested8736) (pair tested8737 (pair tested8738 tested8740)))) (pair (pair (pair tested8741 tested8742) (pair tested8743 (pair tested8744 tested8745))) (pair (pair tested8746 tested8747) (pair tested8749 (pair tested8750 tested8751)))))) (pair (pair (pair (pair (pair tested8752 tested8753) (pair tested8754 (pair tested8755 tested8756))) (pair (pair tested8757 tested8758) (pair tested8759 (pair tested8760 tested8761)))) (pair (pair (pair tested8762 tested8764) (pair tested8765 (pair tested8766 tested8767))) (pair (pair tested8769 tested8770) (pair tested8771 (pair tested8772 tested8773))))) (pair (pair (pair (pair tested8774 tested8776) (pair tested8777 (pair tested8778 tested8779))) (pair (pair tested8780 tested8781) (pair tested8782 (pair tested8783 tested8784)))) (pair (pair (pair tested8785 tested8786) (pair tested8787 (pair tested8788 tested8789))) (pair (pair tested8790 (pair tested8791 tested8792)) (pair tested8793 (pair tested8794 tested8795))))))) (pair (pair (pair (pair (pair (pair tested8796 tested8797) (pair tested8799 (pair tested8800 tested8801))) (pair (pair tested8802 tested8803) (pair tested8804 (pair tested8805 tested8806)))) (pair (pair (pair tested8807 tested8808) (pair tested8809 (pair tested8810 tested8812))) (pair (pair tested8813 tested8814) (pair tested8815 (pair tested8816 tested8817))))) (pair (pair (pair (pair tested8818 tested8819) (pair tested8820 (pair tested8821 tested8822))) (pair (pair tested8824 tested8825) (pair tested8826 (pair tested8827 tested8828)))) (pair (pair (pair tested8829 tested8830) (pair tested8831 (pair tested8832 tested8833))) (pair (pair tested8834 tested8835) (pair tested8836 (pair tested8837 tested8839)))))) (pair (pair (pair (pair (pair tested8840 tested8841) (pair tested8842 (pair tested8843 tested8844))) (pair (pair tested8845 tested8846) (pair tested8848 (pair tested8849 tested8850)))) (pair (pair (pair tested8851 tested8852) (pair tested8854 (pair tested8855 tested8856))) (pair (pair tested8857 tested8858) (pair tested8860 (pair tested8861 tested8862))))) (pair (pair (pair (pair tested8863 tested8864) (pair tested8865 (pair tested8866 tested8867))) (pair (pair tested8868 tested8869) (pair tested8870 (pair tested8871 tested8872)))) (pair (pair (pair tested8873 tested8874) (pair tested8875 (pair tested8876 tested8877))) (pair (pair tested8878 (pair tested8879 tested8880)) (pair tested8881 (pair tested8882 tested8884))))))))

end A366724.Junco
#print axioms A366724.Junco.page8707
