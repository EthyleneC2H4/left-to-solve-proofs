import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at57743 : job kept 57743 = true := by decide +kernel
theorem tested57743 : Done 57743 57744 := one at57743
theorem at57744 : job kept 57744 = true := by decide +kernel
theorem tested57744 : Done 57744 57745 := one at57744
theorem at57745p0 : part 57745 0 = true := by decide +kernel
theorem at57745p1 : part 57745 1 = true := by decide +kernel
theorem at57745p2 : part 57745 2 = true := by decide +kernel
theorem at57745p3 : part 57745 3 = true := by decide +kernel
theorem tested57745 : Done 57745 57746 := one (join at57745p0 at57745p1 at57745p2 at57745p3)
theorem at57746 : batch kept 57746 2 = true := by decide +kernel
theorem tested57746 : Done 57746 57748 := lane at57746
theorem at57748 : job kept 57748 = true := by decide +kernel
theorem tested57748 : Done 57748 57749 := one at57748
theorem at57749 : job kept 57749 = true := by decide +kernel
theorem tested57749 : Done 57749 57750 := one at57749
theorem at57750 : job kept 57750 = true := by decide +kernel
theorem tested57750 : Done 57750 57751 := one at57750
theorem at57751 : job kept 57751 = true := by decide +kernel
theorem tested57751 : Done 57751 57752 := one at57751
theorem at57752 : job kept 57752 = true := by decide +kernel
theorem tested57752 : Done 57752 57753 := one at57752
theorem at57753 : job kept 57753 = true := by decide +kernel
theorem tested57753 : Done 57753 57754 := one at57753
theorem at57754 : job kept 57754 = true := by decide +kernel
theorem tested57754 : Done 57754 57755 := one at57754
theorem at57755 : job kept 57755 = true := by decide +kernel
theorem tested57755 : Done 57755 57756 := one at57755
theorem at57756 : job kept 57756 = true := by decide +kernel
theorem tested57756 : Done 57756 57757 := one at57756
theorem at57757 : batch kept 57757 2 = true := by decide +kernel
theorem tested57757 : Done 57757 57759 := lane at57757
theorem at57759 : job kept 57759 = true := by decide +kernel
theorem tested57759 : Done 57759 57760 := one at57759
theorem at57760 : job kept 57760 = true := by decide +kernel
theorem tested57760 : Done 57760 57761 := one at57760
theorem at57761 : job kept 57761 = true := by decide +kernel
theorem tested57761 : Done 57761 57762 := one at57761
theorem at57762 : job kept 57762 = true := by decide +kernel
theorem tested57762 : Done 57762 57763 := one at57762
theorem at57763 : job kept 57763 = true := by decide +kernel
theorem tested57763 : Done 57763 57764 := one at57763
theorem at57764 : job kept 57764 = true := by decide +kernel
theorem tested57764 : Done 57764 57765 := one at57764
theorem at57765 : job kept 57765 = true := by decide +kernel
theorem tested57765 : Done 57765 57766 := one at57765
theorem at57766p0 : part 57766 0 = true := by decide +kernel
theorem at57766p1 : part 57766 1 = true := by decide +kernel
theorem at57766p2 : part 57766 2 = true := by decide +kernel
theorem at57766p3 : part 57766 3 = true := by decide +kernel
theorem tested57766 : Done 57766 57767 := one (join at57766p0 at57766p1 at57766p2 at57766p3)
theorem at57767 : batch kept 57767 2 = true := by decide +kernel
theorem tested57767 : Done 57767 57769 := lane at57767
theorem at57769p0 : part 57769 0 = true := by decide +kernel
theorem at57769p1 : part 57769 1 = true := by decide +kernel
theorem at57769p2 : part 57769 2 = true := by decide +kernel
theorem at57769p3 : part 57769 3 = true := by decide +kernel
theorem tested57769 : Done 57769 57770 := one (join at57769p0 at57769p1 at57769p2 at57769p3)
theorem at57770 : batch kept 57770 2 = true := by decide +kernel
theorem tested57770 : Done 57770 57772 := lane at57770
theorem at57772 : job kept 57772 = true := by decide +kernel
theorem tested57772 : Done 57772 57773 := one at57772
theorem at57773 : batch kept 57773 2 = true := by decide +kernel
theorem tested57773 : Done 57773 57775 := lane at57773
theorem at57775 : job kept 57775 = true := by decide +kernel
theorem tested57775 : Done 57775 57776 := one at57775
theorem at57776 : job kept 57776 = true := by decide +kernel
theorem tested57776 : Done 57776 57777 := one at57776
theorem at57777 : job kept 57777 = true := by decide +kernel
theorem tested57777 : Done 57777 57778 := one at57777
theorem at57778 : job kept 57778 = true := by decide +kernel
theorem tested57778 : Done 57778 57779 := one at57778
theorem at57779 : job kept 57779 = true := by decide +kernel
theorem tested57779 : Done 57779 57780 := one at57779
theorem at57780 : job kept 57780 = true := by decide +kernel
theorem tested57780 : Done 57780 57781 := one at57780
theorem at57781 : batch kept 57781 2 = true := by decide +kernel
theorem tested57781 : Done 57781 57783 := lane at57781
theorem at57783 : job kept 57783 = true := by decide +kernel
theorem tested57783 : Done 57783 57784 := one at57783
theorem at57784p0 : part 57784 0 = true := by decide +kernel
theorem at57784p1 : part 57784 1 = true := by decide +kernel
theorem at57784p2 : part 57784 2 = true := by decide +kernel
theorem at57784p3 : part 57784 3 = true := by decide +kernel
theorem tested57784 : Done 57784 57785 := one (join at57784p0 at57784p1 at57784p2 at57784p3)
theorem at57785 : job kept 57785 = true := by decide +kernel
theorem tested57785 : Done 57785 57786 := one at57785
theorem at57786 : job kept 57786 = true := by decide +kernel
theorem tested57786 : Done 57786 57787 := one at57786
theorem at57787 : batch kept 57787 2 = true := by decide +kernel
theorem tested57787 : Done 57787 57789 := lane at57787
theorem at57789 : job kept 57789 = true := by decide +kernel
theorem tested57789 : Done 57789 57790 := one at57789
theorem at57790 : job kept 57790 = true := by decide +kernel
theorem tested57790 : Done 57790 57791 := one at57790
theorem at57791 : batch kept 57791 2 = true := by decide +kernel
theorem tested57791 : Done 57791 57793 := lane at57791
theorem at57793p0 : part 57793 0 = true := by decide +kernel
theorem at57793p1 : part 57793 1 = true := by decide +kernel
theorem at57793p2 : part 57793 2 = true := by decide +kernel
theorem at57793p3 : part 57793 3 = true := by decide +kernel
theorem tested57793 : Done 57793 57794 := one (join at57793p0 at57793p1 at57793p2 at57793p3)
theorem at57794 : batch kept 57794 2 = true := by decide +kernel
theorem tested57794 : Done 57794 57796 := lane at57794
theorem at57796p0 : part 57796 0 = true := by decide +kernel
theorem at57796p1 : part 57796 1 = true := by decide +kernel
theorem at57796p2 : part 57796 2 = true := by decide +kernel
theorem at57796p3 : part 57796 3 = true := by decide +kernel
theorem tested57796 : Done 57796 57797 := one (join at57796p0 at57796p1 at57796p2 at57796p3)
theorem at57797 : batch kept 57797 2 = true := by decide +kernel
theorem tested57797 : Done 57797 57799 := lane at57797
theorem at57799 : job kept 57799 = true := by decide +kernel
theorem tested57799 : Done 57799 57800 := one at57799
theorem at57800 : job kept 57800 = true := by decide +kernel
theorem tested57800 : Done 57800 57801 := one at57800
theorem at57801p0 : part 57801 0 = true := by decide +kernel
theorem at57801p1 : part 57801 1 = true := by decide +kernel
theorem at57801p2 : part 57801 2 = true := by decide +kernel
theorem at57801p3 : part 57801 3 = true := by decide +kernel
theorem tested57801 : Done 57801 57802 := one (join at57801p0 at57801p1 at57801p2 at57801p3)
theorem at57802 : batch kept 57802 2 = true := by decide +kernel
theorem tested57802 : Done 57802 57804 := lane at57802
theorem at57804 : job kept 57804 = true := by decide +kernel
theorem tested57804 : Done 57804 57805 := one at57804
theorem at57805 : job kept 57805 = true := by decide +kernel
theorem tested57805 : Done 57805 57806 := one at57805
theorem at57806 : batch kept 57806 2 = true := by decide +kernel
theorem tested57806 : Done 57806 57808 := lane at57806
theorem at57808 : job kept 57808 = true := by decide +kernel
theorem tested57808 : Done 57808 57809 := one at57808
theorem at57809 : job kept 57809 = true := by decide +kernel
theorem tested57809 : Done 57809 57810 := one at57809
theorem at57810 : job kept 57810 = true := by decide +kernel
theorem tested57810 : Done 57810 57811 := one at57810
theorem at57811 : job kept 57811 = true := by decide +kernel
theorem tested57811 : Done 57811 57812 := one at57811
theorem at57812 : batch kept 57812 2 = true := by decide +kernel
theorem tested57812 : Done 57812 57814 := lane at57812
theorem at57814p0 : part 57814 0 = true := by decide +kernel
theorem at57814p1 : part 57814 1 = true := by decide +kernel
theorem at57814p2 : part 57814 2 = true := by decide +kernel
theorem at57814p3 : part 57814 3 = true := by decide +kernel
theorem tested57814 : Done 57814 57815 := one (join at57814p0 at57814p1 at57814p2 at57814p3)
theorem at57815 : job kept 57815 = true := by decide +kernel
theorem tested57815 : Done 57815 57816 := one at57815
theorem at57816 : job kept 57816 = true := by decide +kernel
theorem tested57816 : Done 57816 57817 := one at57816
theorem at57817 : job kept 57817 = true := by decide +kernel
theorem tested57817 : Done 57817 57818 := one at57817
theorem at57818 : batch kept 57818 2 = true := by decide +kernel
theorem tested57818 : Done 57818 57820 := lane at57818
theorem at57820 : job kept 57820 = true := by decide +kernel
theorem tested57820 : Done 57820 57821 := one at57820
theorem at57821 : job kept 57821 = true := by decide +kernel
theorem tested57821 : Done 57821 57822 := one at57821
theorem at57822 : job kept 57822 = true := by decide +kernel
theorem tested57822 : Done 57822 57823 := one at57822
theorem at57823 : batch kept 57823 2 = true := by decide +kernel
theorem tested57823 : Done 57823 57825 := lane at57823
theorem at57825 : job kept 57825 = true := by decide +kernel
theorem tested57825 : Done 57825 57826 := one at57825
theorem at57826p0 : part 57826 0 = true := by decide +kernel
theorem at57826p1 : part 57826 1 = true := by decide +kernel
theorem at57826p2 : part 57826 2 = true := by decide +kernel
theorem at57826p3 : part 57826 3 = true := by decide +kernel
theorem tested57826 : Done 57826 57827 := one (join at57826p0 at57826p1 at57826p2 at57826p3)
theorem at57827 : job kept 57827 = true := by decide +kernel
theorem tested57827 : Done 57827 57828 := one at57827
theorem at57828 : job kept 57828 = true := by decide +kernel
theorem tested57828 : Done 57828 57829 := one at57828
theorem at57829 : job kept 57829 = true := by decide +kernel
theorem tested57829 : Done 57829 57830 := one at57829
theorem at57830 : batch kept 57830 2 = true := by decide +kernel
theorem tested57830 : Done 57830 57832 := lane at57830
theorem at57832 : job kept 57832 = true := by decide +kernel
theorem tested57832 : Done 57832 57833 := one at57832
theorem at57833 : job kept 57833 = true := by decide +kernel
theorem tested57833 : Done 57833 57834 := one at57833
theorem at57834 : job kept 57834 = true := by decide +kernel
theorem tested57834 : Done 57834 57835 := one at57834
theorem at57835 : job kept 57835 = true := by decide +kernel
theorem tested57835 : Done 57835 57836 := one at57835
theorem at57836 : batch kept 57836 2 = true := by decide +kernel
theorem tested57836 : Done 57836 57838 := lane at57836
theorem at57838 : batch kept 57838 2 = true := by decide +kernel
theorem tested57838 : Done 57838 57840 := lane at57838
theorem at57840 : job kept 57840 = true := by decide +kernel
theorem tested57840 : Done 57840 57841 := one at57840
theorem at57841p0 : part 57841 0 = true := by decide +kernel
theorem at57841p1 : part 57841 1 = true := by decide +kernel
theorem at57841p2 : part 57841 2 = true := by decide +kernel
theorem at57841p3 : part 57841 3 = true := by decide +kernel
theorem tested57841 : Done 57841 57842 := one (join at57841p0 at57841p1 at57841p2 at57841p3)
theorem at57842 : batch kept 57842 2 = true := by decide +kernel
theorem tested57842 : Done 57842 57844 := lane at57842
theorem at57844p0 : part 57844 0 = true := by decide +kernel
theorem at57844p1 : part 57844 1 = true := by decide +kernel
theorem at57844p2 : part 57844 2 = true := by decide +kernel
theorem at57844p3 : part 57844 3 = true := by decide +kernel
theorem tested57844 : Done 57844 57845 := one (join at57844p0 at57844p1 at57844p2 at57844p3)
theorem at57845 : batch kept 57845 2 = true := by decide +kernel
theorem tested57845 : Done 57845 57847 := lane at57845
theorem at57847 : batch kept 57847 2 = true := by decide +kernel
theorem tested57847 : Done 57847 57849 := lane at57847
theorem at57849p0 : part 57849 0 = true := by decide +kernel
theorem at57849p1 : part 57849 1 = true := by decide +kernel
theorem at57849p2 : part 57849 2 = true := by decide +kernel
theorem at57849p3 : part 57849 3 = true := by decide +kernel
theorem tested57849 : Done 57849 57850 := one (join at57849p0 at57849p1 at57849p2 at57849p3)
theorem at57850 : job kept 57850 = true := by decide +kernel
theorem tested57850 : Done 57850 57851 := one at57850
theorem at57851 : batch kept 57851 2 = true := by decide +kernel
theorem tested57851 : Done 57851 57853 := lane at57851
theorem at57853 : batch kept 57853 2 = true := by decide +kernel
theorem tested57853 : Done 57853 57855 := lane at57853
theorem at57855 : job kept 57855 = true := by decide +kernel
theorem tested57855 : Done 57855 57856 := one at57855
theorem at57856p0 : part 57856 0 = true := by decide +kernel
theorem at57856p1 : part 57856 1 = true := by decide +kernel
theorem at57856p2 : part 57856 2 = true := by decide +kernel
theorem at57856p3 : part 57856 3 = true := by decide +kernel
theorem tested57856 : Done 57856 57857 := one (join at57856p0 at57856p1 at57856p2 at57856p3)
theorem at57857 : job kept 57857 = true := by decide +kernel
theorem tested57857 : Done 57857 57858 := one at57857
theorem at57858 : job kept 57858 = true := by decide +kernel
theorem tested57858 : Done 57858 57859 := one at57858
theorem at57859 : job kept 57859 = true := by decide +kernel
theorem tested57859 : Done 57859 57860 := one at57859
theorem at57860 : job kept 57860 = true := by decide +kernel
theorem tested57860 : Done 57860 57861 := one at57860
theorem at57861 : job kept 57861 = true := by decide +kernel
theorem tested57861 : Done 57861 57862 := one at57861
theorem at57862 : batch kept 57862 2 = true := by decide +kernel
theorem tested57862 : Done 57862 57864 := lane at57862
theorem at57864 : job kept 57864 = true := by decide +kernel
theorem tested57864 : Done 57864 57865 := one at57864
theorem at57865p0 : part 57865 0 = true := by decide +kernel
theorem at57865p1 : part 57865 1 = true := by decide +kernel
theorem at57865p2 : part 57865 2 = true := by decide +kernel
theorem at57865p3 : part 57865 3 = true := by decide +kernel
theorem tested57865 : Done 57865 57866 := one (join at57865p0 at57865p1 at57865p2 at57865p3)
theorem at57866 : batch kept 57866 2 = true := by decide +kernel
theorem tested57866 : Done 57866 57868 := lane at57866
theorem at57868 : job kept 57868 = true := by decide +kernel
theorem tested57868 : Done 57868 57869 := one at57868
theorem at57869 : job kept 57869 = true := by decide +kernel
theorem tested57869 : Done 57869 57870 := one at57869
theorem at57870 : job kept 57870 = true := by decide +kernel
theorem tested57870 : Done 57870 57871 := one at57870
theorem at57871 : job kept 57871 = true := by decide +kernel
theorem tested57871 : Done 57871 57872 := one at57871
theorem at57872 : job kept 57872 = true := by decide +kernel
theorem tested57872 : Done 57872 57873 := one at57872
theorem at57873 : job kept 57873 = true := by decide +kernel
theorem tested57873 : Done 57873 57874 := one at57873
theorem at57874 : job kept 57874 = true := by decide +kernel
theorem tested57874 : Done 57874 57875 := one at57874
theorem at57875 : job kept 57875 = true := by decide +kernel
theorem tested57875 : Done 57875 57876 := one at57875
theorem at57876 : job kept 57876 = true := by decide +kernel
theorem tested57876 : Done 57876 57877 := one at57876
theorem at57877 : batch kept 57877 2 = true := by decide +kernel
theorem tested57877 : Done 57877 57879 := lane at57877
theorem at57879 : job kept 57879 = true := by decide +kernel
theorem tested57879 : Done 57879 57880 := one at57879
theorem at57880 : job kept 57880 = true := by decide +kernel
theorem tested57880 : Done 57880 57881 := one at57880
theorem at57881 : job kept 57881 = true := by decide +kernel
theorem tested57881 : Done 57881 57882 := one at57881
theorem at57882 : job kept 57882 = true := by decide +kernel
theorem tested57882 : Done 57882 57883 := one at57882
theorem at57883 : job kept 57883 = true := by decide +kernel
theorem tested57883 : Done 57883 57884 := one at57883
theorem at57884 : job kept 57884 = true := by decide +kernel
theorem tested57884 : Done 57884 57885 := one at57884
theorem at57885 : job kept 57885 = true := by decide +kernel
theorem tested57885 : Done 57885 57886 := one at57885
theorem at57886 : job kept 57886 = true := by decide +kernel
theorem tested57886 : Done 57886 57887 := one at57886
theorem at57887 : batch kept 57887 2 = true := by decide +kernel
theorem tested57887 : Done 57887 57889 := lane at57887
theorem at57889p0 : part 57889 0 = true := by decide +kernel
theorem at57889p1 : part 57889 1 = true := by decide +kernel
theorem at57889p2 : part 57889 2 = true := by decide +kernel
theorem at57889p3 : part 57889 3 = true := by decide +kernel
theorem tested57889 : Done 57889 57890 := one (join at57889p0 at57889p1 at57889p2 at57889p3)
theorem at57890 : batch kept 57890 2 = true := by decide +kernel
theorem tested57890 : Done 57890 57892 := lane at57890
theorem at57892p0 : part 57892 0 = true := by decide +kernel
theorem at57892p1 : part 57892 1 = true := by decide +kernel
theorem at57892p2 : part 57892 2 = true := by decide +kernel
theorem at57892p3 : part 57892 3 = true := by decide +kernel
theorem tested57892 : Done 57892 57893 := one (join at57892p0 at57892p1 at57892p2 at57892p3)
theorem at57893 : job kept 57893 = true := by decide +kernel
theorem tested57893 : Done 57893 57894 := one at57893
theorem at57894 : job kept 57894 = true := by decide +kernel
theorem tested57894 : Done 57894 57895 := one at57894
theorem at57895 : job kept 57895 = true := by decide +kernel
theorem tested57895 : Done 57895 57896 := one at57895
theorem at57896 : job kept 57896 = true := by decide +kernel
theorem tested57896 : Done 57896 57897 := one at57896
theorem at57897 : job kept 57897 = true := by decide +kernel
theorem tested57897 : Done 57897 57898 := one at57897
theorem at57898 : job kept 57898 = true := by decide +kernel
theorem tested57898 : Done 57898 57899 := one at57898
theorem at57899 : job kept 57899 = true := by decide +kernel
theorem tested57899 : Done 57899 57900 := one at57899
theorem at57900 : job kept 57900 = true := by decide +kernel
theorem tested57900 : Done 57900 57901 := one at57900
theorem at57901 : batch kept 57901 2 = true := by decide +kernel
theorem tested57901 : Done 57901 57903 := lane at57901
theorem at57903 : job kept 57903 = true := by decide +kernel
theorem tested57903 : Done 57903 57904 := one at57903
theorem at57904p0 : part 57904 0 = true := by decide +kernel
theorem at57904p1 : part 57904 1 = true := by decide +kernel
theorem at57904p2 : part 57904 2 = true := by decide +kernel
theorem at57904p3 : part 57904 3 = true := by decide +kernel
theorem tested57904 : Done 57904 57905 := one (join at57904p0 at57904p1 at57904p2 at57904p3)
theorem at57905 : job kept 57905 = true := by decide +kernel
theorem tested57905 : Done 57905 57906 := one at57905
theorem at57906 : job kept 57906 = true := by decide +kernel
theorem tested57906 : Done 57906 57907 := one at57906
theorem at57907 : batch kept 57907 2 = true := by decide +kernel
theorem tested57907 : Done 57907 57909 := lane at57907
theorem at57909 : job kept 57909 = true := by decide +kernel
theorem tested57909 : Done 57909 57910 := one at57909
theorem at57910 : job kept 57910 = true := by decide +kernel
theorem tested57910 : Done 57910 57911 := one at57910
theorem at57911 : job kept 57911 = true := by decide +kernel
theorem tested57911 : Done 57911 57912 := one at57911
theorem at57912 : job kept 57912 = true := by decide +kernel
theorem tested57912 : Done 57912 57913 := one at57912
theorem at57913p0 : part 57913 0 = true := by decide +kernel
theorem at57913p1 : part 57913 1 = true := by decide +kernel
theorem at57913p2 : part 57913 2 = true := by decide +kernel
theorem at57913p3 : part 57913 3 = true := by decide +kernel
theorem tested57913 : Done 57913 57914 := one (join at57913p0 at57913p1 at57913p2 at57913p3)
theorem at57914 : batch kept 57914 2 = true := by decide +kernel
theorem tested57914 : Done 57914 57916 := lane at57914
theorem at57916p0 : part 57916 0 = true := by decide +kernel
theorem at57916p1 : part 57916 1 = true := by decide +kernel
theorem at57916p2 : part 57916 2 = true := by decide +kernel
theorem at57916p3 : part 57916 3 = true := by decide +kernel
theorem tested57916 : Done 57916 57917 := one (join at57916p0 at57916p1 at57916p2 at57916p3)
theorem at57917 : batch kept 57917 2 = true := by decide +kernel
theorem tested57917 : Done 57917 57919 := lane at57917
theorem at57919 : job kept 57919 = true := by decide +kernel
theorem tested57919 : Done 57919 57920 := one at57919
theorem at57920 : job kept 57920 = true := by decide +kernel
theorem tested57920 : Done 57920 57921 := one at57920
theorem at57921p0 : part 57921 0 = true := by decide +kernel
theorem at57921p1 : part 57921 1 = true := by decide +kernel
theorem at57921p2 : part 57921 2 = true := by decide +kernel
theorem at57921p3 : part 57921 3 = true := by decide +kernel
theorem tested57921 : Done 57921 57922 := one (join at57921p0 at57921p1 at57921p2 at57921p3)
theorem at57922 : batch kept 57922 2 = true := by decide +kernel
theorem tested57922 : Done 57922 57924 := lane at57922
theorem at57924p0 : part 57924 0 = true := by decide +kernel
theorem at57924p1 : part 57924 1 = true := by decide +kernel
theorem at57924p2 : part 57924 2 = true := by decide +kernel
theorem at57924p3 : part 57924 3 = true := by decide +kernel
theorem tested57924 : Done 57924 57925 := one (join at57924p0 at57924p1 at57924p2 at57924p3)
theorem at57925 : job kept 57925 = true := by decide +kernel
theorem tested57925 : Done 57925 57926 := one at57925
theorem at57926 : batch kept 57926 2 = true := by decide +kernel
theorem tested57926 : Done 57926 57928 := lane at57926
theorem at57928 : job kept 57928 = true := by decide +kernel
theorem tested57928 : Done 57928 57929 := one at57928
theorem at57929 : job kept 57929 = true := by decide +kernel
theorem tested57929 : Done 57929 57930 := one at57929
theorem at57930 : job kept 57930 = true := by decide +kernel
theorem tested57930 : Done 57930 57931 := one at57930
theorem at57931 : job kept 57931 = true := by decide +kernel
theorem tested57931 : Done 57931 57932 := one at57931
theorem at57932 : batch kept 57932 2 = true := by decide +kernel
theorem tested57932 : Done 57932 57934 := lane at57932
theorem at57934p0 : part 57934 0 = true := by decide +kernel
theorem at57934p1 : part 57934 1 = true := by decide +kernel
theorem at57934p2 : part 57934 2 = true := by decide +kernel
theorem at57934p3 : part 57934 3 = true := by decide +kernel
theorem tested57934 : Done 57934 57935 := one (join at57934p0 at57934p1 at57934p2 at57934p3)
theorem at57935 : job kept 57935 = true := by decide +kernel
theorem tested57935 : Done 57935 57936 := one at57935
theorem at57936 : job kept 57936 = true := by decide +kernel
theorem tested57936 : Done 57936 57937 := one at57936
theorem at57937 : job kept 57937 = true := by decide +kernel
theorem tested57937 : Done 57937 57938 := one at57937
theorem at57938 : batch kept 57938 2 = true := by decide +kernel
theorem tested57938 : Done 57938 57940 := lane at57938
theorem at57940p0 : part 57940 0 = true := by decide +kernel
theorem at57940p1 : part 57940 1 = true := by decide +kernel
theorem at57940p2 : part 57940 2 = true := by decide +kernel
theorem at57940p3 : part 57940 3 = true := by decide +kernel
theorem tested57940 : Done 57940 57941 := one (join at57940p0 at57940p1 at57940p2 at57940p3)
theorem at57941 : batch kept 57941 2 = true := by decide +kernel
theorem tested57941 : Done 57941 57943 := lane at57941
theorem at57943 : batch kept 57943 2 = true := by decide +kernel
theorem tested57943 : Done 57943 57945 := lane at57943
theorem at57945p0 : part 57945 0 = true := by decide +kernel
theorem at57945p1 : part 57945 1 = true := by decide +kernel
theorem at57945p2 : part 57945 2 = true := by decide +kernel
theorem at57945p3 : part 57945 3 = true := by decide +kernel
theorem tested57945 : Done 57945 57946 := one (join at57945p0 at57945p1 at57945p2 at57945p3)
theorem at57946 : job kept 57946 = true := by decide +kernel
theorem tested57946 : Done 57946 57947 := one at57946
theorem at57947 : job kept 57947 = true := by decide +kernel
theorem tested57947 : Done 57947 57948 := one at57947
theorem at57948 : job kept 57948 = true := by decide +kernel
theorem tested57948 : Done 57948 57949 := one at57948
theorem at57949 : job kept 57949 = true := by decide +kernel
theorem tested57949 : Done 57949 57950 := one at57949
theorem at57950 : batch kept 57950 2 = true := by decide +kernel
theorem tested57950 : Done 57950 57952 := lane at57950
theorem at57952 : job kept 57952 = true := by decide +kernel
theorem tested57952 : Done 57952 57953 := one at57952
theorem at57953 : job kept 57953 = true := by decide +kernel
theorem tested57953 : Done 57953 57954 := one at57953
theorem at57954 : job kept 57954 = true := by decide +kernel
theorem tested57954 : Done 57954 57955 := one at57954
theorem at57955 : job kept 57955 = true := by decide +kernel
theorem tested57955 : Done 57955 57956 := one at57955
theorem at57956 : batch kept 57956 2 = true := by decide +kernel
theorem tested57956 : Done 57956 57958 := lane at57956
theorem at57958 : job kept 57958 = true := by decide +kernel
theorem tested57958 : Done 57958 57959 := one at57958
theorem at57959 : job kept 57959 = true := by decide +kernel
theorem tested57959 : Done 57959 57960 := one at57959
theorem at57960 : job kept 57960 = true := by decide +kernel
theorem tested57960 : Done 57960 57961 := one at57960
theorem at57961p0 : part 57961 0 = true := by decide +kernel
theorem at57961p1 : part 57961 1 = true := by decide +kernel
theorem at57961p2 : part 57961 2 = true := by decide +kernel
theorem at57961p3 : part 57961 3 = true := by decide +kernel
theorem tested57961 : Done 57961 57962 := one (join at57961p0 at57961p1 at57961p2 at57961p3)
theorem at57962 : batch kept 57962 2 = true := by decide +kernel
theorem tested57962 : Done 57962 57964 := lane at57962
theorem at57964p0 : part 57964 0 = true := by decide +kernel
theorem at57964p1 : part 57964 1 = true := by decide +kernel
theorem at57964p2 : part 57964 2 = true := by decide +kernel
theorem at57964p3 : part 57964 3 = true := by decide +kernel
theorem tested57964 : Done 57964 57965 := one (join at57964p0 at57964p1 at57964p2 at57964p3)
theorem at57965 : job kept 57965 = true := by decide +kernel
theorem tested57965 : Done 57965 57966 := one at57965
theorem at57966 : job kept 57966 = true := by decide +kernel
theorem tested57966 : Done 57966 57967 := one at57966
theorem at57967 : batch kept 57967 2 = true := by decide +kernel
theorem tested57967 : Done 57967 57969 := lane at57967
theorem at57969p0 : part 57969 0 = true := by decide +kernel
theorem at57969p1 : part 57969 1 = true := by decide +kernel
theorem at57969p2 : part 57969 2 = true := by decide +kernel
theorem at57969p3 : part 57969 3 = true := by decide +kernel
theorem tested57969 : Done 57969 57970 := one (join at57969p0 at57969p1 at57969p2 at57969p3)
theorem at57970 : job kept 57970 = true := by decide +kernel
theorem tested57970 : Done 57970 57971 := one at57970
theorem at57971 : batch kept 57971 2 = true := by decide +kernel
theorem tested57971 : Done 57971 57973 := lane at57971
theorem at57973 : batch kept 57973 2 = true := by decide +kernel
theorem tested57973 : Done 57973 57975 := lane at57973
theorem at57975 : job kept 57975 = true := by decide +kernel
theorem tested57975 : Done 57975 57976 := one at57975
theorem at57976p0 : part 57976 0 = true := by decide +kernel
theorem at57976p1 : part 57976 1 = true := by decide +kernel
theorem at57976p2 : part 57976 2 = true := by decide +kernel
theorem at57976p3 : part 57976 3 = true := by decide +kernel
theorem tested57976 : Done 57976 57977 := one (join at57976p0 at57976p1 at57976p2 at57976p3)
theorem at57977 : batch kept 57977 2 = true := by decide +kernel
theorem tested57977 : Done 57977 57979 := lane at57977
theorem at57979 : job kept 57979 = true := by decide +kernel
theorem tested57979 : Done 57979 57980 := one at57979
theorem at57980 : batch kept 57980 2 = true := by decide +kernel
theorem tested57980 : Done 57980 57982 := lane at57980
theorem at57982 : job kept 57982 = true := by decide +kernel
theorem tested57982 : Done 57982 57983 := one at57982
theorem at57983 : job kept 57983 = true := by decide +kernel
theorem tested57983 : Done 57983 57984 := one at57983
theorem at57984 : job kept 57984 = true := by decide +kernel
theorem tested57984 : Done 57984 57985 := one at57984
theorem at57985p0 : part 57985 0 = true := by decide +kernel
theorem at57985p1 : part 57985 1 = true := by decide +kernel
theorem at57985p2 : part 57985 2 = true := by decide +kernel
theorem at57985p3 : part 57985 3 = true := by decide +kernel
theorem tested57985 : Done 57985 57986 := one (join at57985p0 at57985p1 at57985p2 at57985p3)
theorem at57986 : batch kept 57986 2 = true := by decide +kernel
theorem tested57986 : Done 57986 57988 := lane at57986
theorem at57988 : job kept 57988 = true := by decide +kernel
theorem tested57988 : Done 57988 57989 := one at57988
theorem at57989 : job kept 57989 = true := by decide +kernel
theorem tested57989 : Done 57989 57990 := one at57989
theorem at57990 : job kept 57990 = true := by decide +kernel
theorem tested57990 : Done 57990 57991 := one at57990

theorem page57743 : Done 57743 57991 :=
  (pair (pair (pair (pair (pair (pair (pair tested57743 (pair tested57744 tested57745)) (pair tested57746 (pair tested57748 tested57749))) (pair (pair tested57750 (pair tested57751 tested57752)) (pair tested57753 (pair tested57754 tested57755)))) (pair (pair (pair tested57756 (pair tested57757 tested57759)) (pair tested57760 (pair tested57761 tested57762))) (pair (pair tested57763 (pair tested57764 tested57765)) (pair (pair tested57766 tested57767) (pair tested57769 tested57770))))) (pair (pair (pair (pair tested57772 (pair tested57773 tested57775)) (pair tested57776 (pair tested57777 tested57778))) (pair (pair tested57779 (pair tested57780 tested57781)) (pair tested57783 (pair tested57784 tested57785)))) (pair (pair (pair tested57786 (pair tested57787 tested57789)) (pair tested57790 (pair tested57791 tested57793))) (pair (pair tested57794 (pair tested57796 tested57797)) (pair (pair tested57799 tested57800) (pair tested57801 tested57802)))))) (pair (pair (pair (pair (pair tested57804 (pair tested57805 tested57806)) (pair tested57808 (pair tested57809 tested57810))) (pair (pair tested57811 (pair tested57812 tested57814)) (pair tested57815 (pair tested57816 tested57817)))) (pair (pair (pair tested57818 (pair tested57820 tested57821)) (pair tested57822 (pair tested57823 tested57825))) (pair (pair tested57826 (pair tested57827 tested57828)) (pair (pair tested57829 tested57830) (pair tested57832 tested57833))))) (pair (pair (pair (pair tested57834 (pair tested57835 tested57836)) (pair tested57838 (pair tested57840 tested57841))) (pair (pair tested57842 (pair tested57844 tested57845)) (pair tested57847 (pair tested57849 tested57850)))) (pair (pair (pair tested57851 (pair tested57853 tested57855)) (pair tested57856 (pair tested57857 tested57858))) (pair (pair tested57859 (pair tested57860 tested57861)) (pair (pair tested57862 tested57864) (pair tested57865 tested57866))))))) (pair (pair (pair (pair (pair (pair tested57868 (pair tested57869 tested57870)) (pair tested57871 (pair tested57872 tested57873))) (pair (pair tested57874 (pair tested57875 tested57876)) (pair tested57877 (pair tested57879 tested57880)))) (pair (pair (pair tested57881 (pair tested57882 tested57883)) (pair tested57884 (pair tested57885 tested57886))) (pair (pair tested57887 (pair tested57889 tested57890)) (pair (pair tested57892 tested57893) (pair tested57894 tested57895))))) (pair (pair (pair (pair tested57896 (pair tested57897 tested57898)) (pair tested57899 (pair tested57900 tested57901))) (pair (pair tested57903 (pair tested57904 tested57905)) (pair tested57906 (pair tested57907 tested57909)))) (pair (pair (pair tested57910 (pair tested57911 tested57912)) (pair tested57913 (pair tested57914 tested57916))) (pair (pair tested57917 (pair tested57919 tested57920)) (pair (pair tested57921 tested57922) (pair tested57924 tested57925)))))) (pair (pair (pair (pair (pair tested57926 (pair tested57928 tested57929)) (pair tested57930 (pair tested57931 tested57932))) (pair (pair tested57934 (pair tested57935 tested57936)) (pair tested57937 (pair tested57938 tested57940)))) (pair (pair (pair tested57941 (pair tested57943 tested57945)) (pair tested57946 (pair tested57947 tested57948))) (pair (pair tested57949 (pair tested57950 tested57952)) (pair (pair tested57953 tested57954) (pair tested57955 tested57956))))) (pair (pair (pair (pair tested57958 (pair tested57959 tested57960)) (pair tested57961 (pair tested57962 tested57964))) (pair (pair tested57965 (pair tested57966 tested57967)) (pair (pair tested57969 tested57970) (pair tested57971 tested57973)))) (pair (pair (pair tested57975 (pair tested57976 tested57977)) (pair tested57979 (pair tested57980 tested57982))) (pair (pair tested57983 (pair tested57984 tested57985)) (pair (pair tested57986 tested57988) (pair tested57989 tested57990))))))))

end A366724.Junco
#print axioms A366724.Junco.page57743
