import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at56756 : batch kept 56756 2 = true := by decide +kernel
theorem tested56756 : Done 56756 56758 := lane at56756
theorem at56758 : job kept 56758 = true := by decide +kernel
theorem tested56758 : Done 56758 56759 := one at56758
theorem at56759 : job kept 56759 = true := by decide +kernel
theorem tested56759 : Done 56759 56760 := one at56759
theorem at56760 : job kept 56760 = true := by decide +kernel
theorem tested56760 : Done 56760 56761 := one at56760
theorem at56761p0 : part 56761 0 = true := by decide +kernel
theorem at56761p1 : part 56761 1 = true := by decide +kernel
theorem at56761p2 : part 56761 2 = true := by decide +kernel
theorem at56761p3 : part 56761 3 = true := by decide +kernel
theorem tested56761 : Done 56761 56762 := one (join at56761p0 at56761p1 at56761p2 at56761p3)
theorem at56762 : batch kept 56762 2 = true := by decide +kernel
theorem tested56762 : Done 56762 56764 := lane at56762
theorem at56764p0 : part 56764 0 = true := by decide +kernel
theorem at56764p1 : part 56764 1 = true := by decide +kernel
theorem at56764p2 : part 56764 2 = true := by decide +kernel
theorem at56764p3 : part 56764 3 = true := by decide +kernel
theorem tested56764 : Done 56764 56765 := one (join at56764p0 at56764p1 at56764p2 at56764p3)
theorem at56765 : job kept 56765 = true := by decide +kernel
theorem tested56765 : Done 56765 56766 := one at56765
theorem at56766 : job kept 56766 = true := by decide +kernel
theorem tested56766 : Done 56766 56767 := one at56766
theorem at56767 : batch kept 56767 2 = true := by decide +kernel
theorem tested56767 : Done 56767 56769 := lane at56767
theorem at56769p0 : part 56769 0 = true := by decide +kernel
theorem at56769p1 : part 56769 1 = true := by decide +kernel
theorem at56769p2 : part 56769 2 = true := by decide +kernel
theorem at56769p3 : part 56769 3 = true := by decide +kernel
theorem tested56769 : Done 56769 56770 := one (join at56769p0 at56769p1 at56769p2 at56769p3)
theorem at56770 : job kept 56770 = true := by decide +kernel
theorem tested56770 : Done 56770 56771 := one at56770
theorem at56771 : job kept 56771 = true := by decide +kernel
theorem tested56771 : Done 56771 56772 := one at56771
theorem at56772 : job kept 56772 = true := by decide +kernel
theorem tested56772 : Done 56772 56773 := one at56772
theorem at56773 : batch kept 56773 2 = true := by decide +kernel
theorem tested56773 : Done 56773 56775 := lane at56773
theorem at56775 : job kept 56775 = true := by decide +kernel
theorem tested56775 : Done 56775 56776 := one at56775
theorem at56776p0 : part 56776 0 = true := by decide +kernel
theorem at56776p1 : part 56776 1 = true := by decide +kernel
theorem at56776p2 : part 56776 2 = true := by decide +kernel
theorem at56776p3 : part 56776 3 = true := by decide +kernel
theorem tested56776 : Done 56776 56777 := one (join at56776p0 at56776p1 at56776p2 at56776p3)
theorem at56777 : job kept 56777 = true := by decide +kernel
theorem tested56777 : Done 56777 56778 := one at56777
theorem at56778 : job kept 56778 = true := by decide +kernel
theorem tested56778 : Done 56778 56779 := one at56778
theorem at56779 : job kept 56779 = true := by decide +kernel
theorem tested56779 : Done 56779 56780 := one at56779
theorem at56780 : batch kept 56780 2 = true := by decide +kernel
theorem tested56780 : Done 56780 56782 := lane at56780
theorem at56782 : batch kept 56782 2 = true := by decide +kernel
theorem tested56782 : Done 56782 56784 := lane at56782
theorem at56784 : job kept 56784 = true := by decide +kernel
theorem tested56784 : Done 56784 56785 := one at56784
theorem at56785p0 : part 56785 0 = true := by decide +kernel
theorem at56785p1 : part 56785 1 = true := by decide +kernel
theorem at56785p2 : part 56785 2 = true := by decide +kernel
theorem at56785p3 : part 56785 3 = true := by decide +kernel
theorem tested56785 : Done 56785 56786 := one (join at56785p0 at56785p1 at56785p2 at56785p3)
theorem at56786 : batch kept 56786 2 = true := by decide +kernel
theorem tested56786 : Done 56786 56788 := lane at56786
theorem at56788 : job kept 56788 = true := by decide +kernel
theorem tested56788 : Done 56788 56789 := one at56788
theorem at56789 : job kept 56789 = true := by decide +kernel
theorem tested56789 : Done 56789 56790 := one at56789
theorem at56790 : job kept 56790 = true := by decide +kernel
theorem tested56790 : Done 56790 56791 := one at56790
theorem at56791 : job kept 56791 = true := by decide +kernel
theorem tested56791 : Done 56791 56792 := one at56791
theorem at56792 : job kept 56792 = true := by decide +kernel
theorem tested56792 : Done 56792 56793 := one at56792
theorem at56793 : job kept 56793 = true := by decide +kernel
theorem tested56793 : Done 56793 56794 := one at56793
theorem at56794 : job kept 56794 = true := by decide +kernel
theorem tested56794 : Done 56794 56795 := one at56794
theorem at56795 : job kept 56795 = true := by decide +kernel
theorem tested56795 : Done 56795 56796 := one at56795
theorem at56796 : job kept 56796 = true := by decide +kernel
theorem tested56796 : Done 56796 56797 := one at56796
theorem at56797 : batch kept 56797 2 = true := by decide +kernel
theorem tested56797 : Done 56797 56799 := lane at56797
theorem at56799 : job kept 56799 = true := by decide +kernel
theorem tested56799 : Done 56799 56800 := one at56799
theorem at56800p0 : part 56800 0 = true := by decide +kernel
theorem at56800p1 : part 56800 1 = true := by decide +kernel
theorem at56800p2 : part 56800 2 = true := by decide +kernel
theorem at56800p3 : part 56800 3 = true := by decide +kernel
theorem tested56800 : Done 56800 56801 := one (join at56800p0 at56800p1 at56800p2 at56800p3)
theorem at56801 : job kept 56801 = true := by decide +kernel
theorem tested56801 : Done 56801 56802 := one at56801
theorem at56802 : batch kept 56802 2 = true := by decide +kernel
theorem tested56802 : Done 56802 56804 := lane at56802
theorem at56804 : job kept 56804 = true := by decide +kernel
theorem tested56804 : Done 56804 56805 := one at56804
theorem at56805 : job kept 56805 = true := by decide +kernel
theorem tested56805 : Done 56805 56806 := one at56805
theorem at56806p0 : part 56806 0 = true := by decide +kernel
theorem at56806p1 : part 56806 1 = true := by decide +kernel
theorem at56806p2 : part 56806 2 = true := by decide +kernel
theorem at56806p3 : part 56806 3 = true := by decide +kernel
theorem tested56806 : Done 56806 56807 := one (join at56806p0 at56806p1 at56806p2 at56806p3)
theorem at56807 : batch kept 56807 2 = true := by decide +kernel
theorem tested56807 : Done 56807 56809 := lane at56807
theorem at56809p0 : part 56809 0 = true := by decide +kernel
theorem at56809p1 : part 56809 1 = true := by decide +kernel
theorem at56809p2 : part 56809 2 = true := by decide +kernel
theorem at56809p3 : part 56809 3 = true := by decide +kernel
theorem tested56809 : Done 56809 56810 := one (join at56809p0 at56809p1 at56809p2 at56809p3)
theorem at56810 : batch kept 56810 2 = true := by decide +kernel
theorem tested56810 : Done 56810 56812 := lane at56810
theorem at56812 : job kept 56812 = true := by decide +kernel
theorem tested56812 : Done 56812 56813 := one at56812
theorem at56813 : job kept 56813 = true := by decide +kernel
theorem tested56813 : Done 56813 56814 := one at56813
theorem at56814 : job kept 56814 = true := by decide +kernel
theorem tested56814 : Done 56814 56815 := one at56814
theorem at56815 : job kept 56815 = true := by decide +kernel
theorem tested56815 : Done 56815 56816 := one at56815
theorem at56816 : job kept 56816 = true := by decide +kernel
theorem tested56816 : Done 56816 56817 := one at56816
theorem at56817 : job kept 56817 = true := by decide +kernel
theorem tested56817 : Done 56817 56818 := one at56817
theorem at56818 : job kept 56818 = true := by decide +kernel
theorem tested56818 : Done 56818 56819 := one at56818
theorem at56819 : job kept 56819 = true := by decide +kernel
theorem tested56819 : Done 56819 56820 := one at56819
theorem at56820 : job kept 56820 = true := by decide +kernel
theorem tested56820 : Done 56820 56821 := one at56820
theorem at56821 : job kept 56821 = true := by decide +kernel
theorem tested56821 : Done 56821 56822 := one at56821
theorem at56822 : batch kept 56822 2 = true := by decide +kernel
theorem tested56822 : Done 56822 56824 := lane at56822
theorem at56824p0 : part 56824 0 = true := by decide +kernel
theorem at56824p1 : part 56824 1 = true := by decide +kernel
theorem at56824p2 : part 56824 2 = true := by decide +kernel
theorem at56824p3 : part 56824 3 = true := by decide +kernel
theorem tested56824 : Done 56824 56825 := one (join at56824p0 at56824p1 at56824p2 at56824p3)
theorem at56825 : job kept 56825 = true := by decide +kernel
theorem tested56825 : Done 56825 56826 := one at56825
theorem at56826 : job kept 56826 = true := by decide +kernel
theorem tested56826 : Done 56826 56827 := one at56826
theorem at56827 : job kept 56827 = true := by decide +kernel
theorem tested56827 : Done 56827 56828 := one at56827
theorem at56828 : batch kept 56828 2 = true := by decide +kernel
theorem tested56828 : Done 56828 56830 := lane at56828
theorem at56830 : job kept 56830 = true := by decide +kernel
theorem tested56830 : Done 56830 56831 := one at56830
theorem at56831 : job kept 56831 = true := by decide +kernel
theorem tested56831 : Done 56831 56832 := one at56831
theorem at56832 : job kept 56832 = true := by decide +kernel
theorem tested56832 : Done 56832 56833 := one at56832
theorem at56833 : job kept 56833 = true := by decide +kernel
theorem tested56833 : Done 56833 56834 := one at56833
theorem at56834 : batch kept 56834 2 = true := by decide +kernel
theorem tested56834 : Done 56834 56836 := lane at56834
theorem at56836p0 : part 56836 0 = true := by decide +kernel
theorem at56836p1 : part 56836 1 = true := by decide +kernel
theorem at56836p2 : part 56836 2 = true := by decide +kernel
theorem at56836p3 : part 56836 3 = true := by decide +kernel
theorem tested56836 : Done 56836 56837 := one (join at56836p0 at56836p1 at56836p2 at56836p3)
theorem at56837 : batch kept 56837 2 = true := by decide +kernel
theorem tested56837 : Done 56837 56839 := lane at56837
theorem at56839 : job kept 56839 = true := by decide +kernel
theorem tested56839 : Done 56839 56840 := one at56839
theorem at56840 : job kept 56840 = true := by decide +kernel
theorem tested56840 : Done 56840 56841 := one at56840
theorem at56841p0 : part 56841 0 = true := by decide +kernel
theorem at56841p1 : part 56841 1 = true := by decide +kernel
theorem at56841p2 : part 56841 2 = true := by decide +kernel
theorem at56841p3 : part 56841 3 = true := by decide +kernel
theorem tested56841 : Done 56841 56842 := one (join at56841p0 at56841p1 at56841p2 at56841p3)
theorem at56842 : job kept 56842 = true := by decide +kernel
theorem tested56842 : Done 56842 56843 := one at56842
theorem at56843 : job kept 56843 = true := by decide +kernel
theorem tested56843 : Done 56843 56844 := one at56843
theorem at56844 : job kept 56844 = true := by decide +kernel
theorem tested56844 : Done 56844 56845 := one at56844
theorem at56845 : job kept 56845 = true := by decide +kernel
theorem tested56845 : Done 56845 56846 := one at56845
theorem at56846 : batch kept 56846 2 = true := by decide +kernel
theorem tested56846 : Done 56846 56848 := lane at56846
theorem at56848p0 : part 56848 0 = true := by decide +kernel
theorem at56848p1 : part 56848 1 = true := by decide +kernel
theorem at56848p2 : part 56848 2 = true := by decide +kernel
theorem at56848p3 : part 56848 3 = true := by decide +kernel
theorem tested56848 : Done 56848 56849 := one (join at56848p0 at56848p1 at56848p2 at56848p3)
theorem at56849 : job kept 56849 = true := by decide +kernel
theorem tested56849 : Done 56849 56850 := one at56849
theorem at56850 : job kept 56850 = true := by decide +kernel
theorem tested56850 : Done 56850 56851 := one at56850
theorem at56851 : job kept 56851 = true := by decide +kernel
theorem tested56851 : Done 56851 56852 := one at56851
theorem at56852 : batch kept 56852 2 = true := by decide +kernel
theorem tested56852 : Done 56852 56854 := lane at56852
theorem at56854 : job kept 56854 = true := by decide +kernel
theorem tested56854 : Done 56854 56855 := one at56854
theorem at56855 : job kept 56855 = true := by decide +kernel
theorem tested56855 : Done 56855 56856 := one at56855
theorem at56856p0 : part 56856 0 = true := by decide +kernel
theorem at56856p1 : part 56856 1 = true := by decide +kernel
theorem at56856p2 : part 56856 2 = true := by decide +kernel
theorem at56856p3 : part 56856 3 = true := by decide +kernel
theorem tested56856 : Done 56856 56857 := one (join at56856p0 at56856p1 at56856p2 at56856p3)
theorem at56857 : job kept 56857 = true := by decide +kernel
theorem tested56857 : Done 56857 56858 := one at56857
theorem at56858 : batch kept 56858 2 = true := by decide +kernel
theorem tested56858 : Done 56858 56860 := lane at56858
theorem at56860p0 : part 56860 0 = true := by decide +kernel
theorem at56860p1 : part 56860 1 = true := by decide +kernel
theorem at56860p2 : part 56860 2 = true := by decide +kernel
theorem at56860p3 : part 56860 3 = true := by decide +kernel
theorem tested56860 : Done 56860 56861 := one (join at56860p0 at56860p1 at56860p2 at56860p3)
theorem at56861 : batch kept 56861 2 = true := by decide +kernel
theorem tested56861 : Done 56861 56863 := lane at56861
theorem at56863 : job kept 56863 = true := by decide +kernel
theorem tested56863 : Done 56863 56864 := one at56863
theorem at56864 : job kept 56864 = true := by decide +kernel
theorem tested56864 : Done 56864 56865 := one at56864
theorem at56865 : job kept 56865 = true := by decide +kernel
theorem tested56865 : Done 56865 56866 := one at56865
theorem at56866 : job kept 56866 = true := by decide +kernel
theorem tested56866 : Done 56866 56867 := one at56866
theorem at56867 : job kept 56867 = true := by decide +kernel
theorem tested56867 : Done 56867 56868 := one at56867
theorem at56868 : job kept 56868 = true := by decide +kernel
theorem tested56868 : Done 56868 56869 := one at56868
theorem at56869 : job kept 56869 = true := by decide +kernel
theorem tested56869 : Done 56869 56870 := one at56869
theorem at56870 : batch kept 56870 2 = true := by decide +kernel
theorem tested56870 : Done 56870 56872 := lane at56870
theorem at56872 : job kept 56872 = true := by decide +kernel
theorem tested56872 : Done 56872 56873 := one at56872
theorem at56873 : job kept 56873 = true := by decide +kernel
theorem tested56873 : Done 56873 56874 := one at56873
theorem at56874 : job kept 56874 = true := by decide +kernel
theorem tested56874 : Done 56874 56875 := one at56874
theorem at56875 : job kept 56875 = true := by decide +kernel
theorem tested56875 : Done 56875 56876 := one at56875
theorem at56876 : job kept 56876 = true := by decide +kernel
theorem tested56876 : Done 56876 56877 := one at56876
theorem at56877 : job kept 56877 = true := by decide +kernel
theorem tested56877 : Done 56877 56878 := one at56877
theorem at56878 : batch kept 56878 2 = true := by decide +kernel
theorem tested56878 : Done 56878 56880 := lane at56878
theorem at56880 : job kept 56880 = true := by decide +kernel
theorem tested56880 : Done 56880 56881 := one at56880
theorem at56881p0 : part 56881 0 = true := by decide +kernel
theorem at56881p1 : part 56881 1 = true := by decide +kernel
theorem at56881p2 : part 56881 2 = true := by decide +kernel
theorem at56881p3 : part 56881 3 = true := by decide +kernel
theorem tested56881 : Done 56881 56882 := one (join at56881p0 at56881p1 at56881p2 at56881p3)
theorem at56882 : batch kept 56882 2 = true := by decide +kernel
theorem tested56882 : Done 56882 56884 := lane at56882
theorem at56884p0 : part 56884 0 = true := by decide +kernel
theorem at56884p1 : part 56884 1 = true := by decide +kernel
theorem at56884p2 : part 56884 2 = true := by decide +kernel
theorem at56884p3 : part 56884 3 = true := by decide +kernel
theorem tested56884 : Done 56884 56885 := one (join at56884p0 at56884p1 at56884p2 at56884p3)
theorem at56885 : job kept 56885 = true := by decide +kernel
theorem tested56885 : Done 56885 56886 := one at56885
theorem at56886 : job kept 56886 = true := by decide +kernel
theorem tested56886 : Done 56886 56887 := one at56886
theorem at56887 : batch kept 56887 2 = true := by decide +kernel
theorem tested56887 : Done 56887 56889 := lane at56887
theorem at56889 : job kept 56889 = true := by decide +kernel
theorem tested56889 : Done 56889 56890 := one at56889
theorem at56890p0 : part 56890 0 = true := by decide +kernel
theorem at56890p1 : part 56890 1 = true := by decide +kernel
theorem at56890p2 : part 56890 2 = true := by decide +kernel
theorem at56890p3 : part 56890 3 = true := by decide +kernel
theorem tested56890 : Done 56890 56891 := one (join at56890p0 at56890p1 at56890p2 at56890p3)
theorem at56891 : batch kept 56891 2 = true := by decide +kernel
theorem tested56891 : Done 56891 56893 := lane at56891
theorem at56893 : batch kept 56893 2 = true := by decide +kernel
theorem tested56893 : Done 56893 56895 := lane at56893
theorem at56895 : job kept 56895 = true := by decide +kernel
theorem tested56895 : Done 56895 56896 := one at56895
theorem at56896p0 : part 56896 0 = true := by decide +kernel
theorem at56896p1 : part 56896 1 = true := by decide +kernel
theorem at56896p2 : part 56896 2 = true := by decide +kernel
theorem at56896p3 : part 56896 3 = true := by decide +kernel
theorem tested56896 : Done 56896 56897 := one (join at56896p0 at56896p1 at56896p2 at56896p3)
theorem at56897 : job kept 56897 = true := by decide +kernel
theorem tested56897 : Done 56897 56898 := one at56897
theorem at56898 : job kept 56898 = true := by decide +kernel
theorem tested56898 : Done 56898 56899 := one at56898
theorem at56899 : job kept 56899 = true := by decide +kernel
theorem tested56899 : Done 56899 56900 := one at56899
theorem at56900 : batch kept 56900 2 = true := by decide +kernel
theorem tested56900 : Done 56900 56902 := lane at56900
theorem at56902 : job kept 56902 = true := by decide +kernel
theorem tested56902 : Done 56902 56903 := one at56902
theorem at56903 : job kept 56903 = true := by decide +kernel
theorem tested56903 : Done 56903 56904 := one at56903
theorem at56904p0 : part 56904 0 = true := by decide +kernel
theorem at56904p1 : part 56904 1 = true := by decide +kernel
theorem at56904p2 : part 56904 2 = true := by decide +kernel
theorem at56904p3 : part 56904 3 = true := by decide +kernel
theorem tested56904 : Done 56904 56905 := one (join at56904p0 at56904p1 at56904p2 at56904p3)
theorem at56905p0 : part 56905 0 = true := by decide +kernel
theorem at56905p1 : part 56905 1 = true := by decide +kernel
theorem at56905p2 : part 56905 2 = true := by decide +kernel
theorem at56905p3 : part 56905 3 = true := by decide +kernel
theorem tested56905 : Done 56905 56906 := one (join at56905p0 at56905p1 at56905p2 at56905p3)
theorem at56906 : batch kept 56906 2 = true := by decide +kernel
theorem tested56906 : Done 56906 56908 := lane at56906
theorem at56908 : job kept 56908 = true := by decide +kernel
theorem tested56908 : Done 56908 56909 := one at56908
theorem at56909 : batch kept 56909 2 = true := by decide +kernel
theorem tested56909 : Done 56909 56911 := lane at56909
theorem at56911 : job kept 56911 = true := by decide +kernel
theorem tested56911 : Done 56911 56912 := one at56911
theorem at56912 : job kept 56912 = true := by decide +kernel
theorem tested56912 : Done 56912 56913 := one at56912
theorem at56913 : job kept 56913 = true := by decide +kernel
theorem tested56913 : Done 56913 56914 := one at56913
theorem at56914 : job kept 56914 = true := by decide +kernel
theorem tested56914 : Done 56914 56915 := one at56914
theorem at56915 : job kept 56915 = true := by decide +kernel
theorem tested56915 : Done 56915 56916 := one at56915
theorem at56916p0 : part 56916 0 = true := by decide +kernel
theorem at56916p1 : part 56916 1 = true := by decide +kernel
theorem at56916p2 : part 56916 2 = true := by decide +kernel
theorem at56916p3 : part 56916 3 = true := by decide +kernel
theorem tested56916 : Done 56916 56917 := one (join at56916p0 at56916p1 at56916p2 at56916p3)
theorem at56917 : batch kept 56917 2 = true := by decide +kernel
theorem tested56917 : Done 56917 56919 := lane at56917
theorem at56919 : job kept 56919 = true := by decide +kernel
theorem tested56919 : Done 56919 56920 := one at56919
theorem at56920 : job kept 56920 = true := by decide +kernel
theorem tested56920 : Done 56920 56921 := one at56920
theorem at56921 : job kept 56921 = true := by decide +kernel
theorem tested56921 : Done 56921 56922 := one at56921
theorem at56922 : job kept 56922 = true := by decide +kernel
theorem tested56922 : Done 56922 56923 := one at56922
theorem at56923 : job kept 56923 = true := by decide +kernel
theorem tested56923 : Done 56923 56924 := one at56923
theorem at56924 : batch kept 56924 2 = true := by decide +kernel
theorem tested56924 : Done 56924 56926 := lane at56924
theorem at56926p0 : part 56926 0 = true := by decide +kernel
theorem at56926p1 : part 56926 1 = true := by decide +kernel
theorem at56926p2 : part 56926 2 = true := by decide +kernel
theorem at56926p3 : part 56926 3 = true := by decide +kernel
theorem tested56926 : Done 56926 56927 := one (join at56926p0 at56926p1 at56926p2 at56926p3)
theorem at56927 : batch kept 56927 2 = true := by decide +kernel
theorem tested56927 : Done 56927 56929 := lane at56927
theorem at56929p0 : part 56929 0 = true := by decide +kernel
theorem at56929p1 : part 56929 1 = true := by decide +kernel
theorem at56929p2 : part 56929 2 = true := by decide +kernel
theorem at56929p3 : part 56929 3 = true := by decide +kernel
theorem tested56929 : Done 56929 56930 := one (join at56929p0 at56929p1 at56929p2 at56929p3)
theorem at56930 : batch kept 56930 2 = true := by decide +kernel
theorem tested56930 : Done 56930 56932 := lane at56930
theorem at56932p0 : part 56932 0 = true := by decide +kernel
theorem at56932p1 : part 56932 1 = true := by decide +kernel
theorem at56932p2 : part 56932 2 = true := by decide +kernel
theorem at56932p3 : part 56932 3 = true := by decide +kernel
theorem tested56932 : Done 56932 56933 := one (join at56932p0 at56932p1 at56932p2 at56932p3)
theorem at56933 : batch kept 56933 2 = true := by decide +kernel
theorem tested56933 : Done 56933 56935 := lane at56933
theorem at56935 : job kept 56935 = true := by decide +kernel
theorem tested56935 : Done 56935 56936 := one at56935
theorem at56936 : job kept 56936 = true := by decide +kernel
theorem tested56936 : Done 56936 56937 := one at56936
theorem at56937 : job kept 56937 = true := by decide +kernel
theorem tested56937 : Done 56937 56938 := one at56937
theorem at56938 : job kept 56938 = true := by decide +kernel
theorem tested56938 : Done 56938 56939 := one at56938
theorem at56939 : job kept 56939 = true := by decide +kernel
theorem tested56939 : Done 56939 56940 := one at56939
theorem at56940p0 : part 56940 0 = true := by decide +kernel
theorem at56940p1 : part 56940 1 = true := by decide +kernel
theorem at56940p2 : part 56940 2 = true := by decide +kernel
theorem at56940p3 : part 56940 3 = true := by decide +kernel
theorem tested56940 : Done 56940 56941 := one (join at56940p0 at56940p1 at56940p2 at56940p3)
theorem at56941 : batch kept 56941 2 = true := by decide +kernel
theorem tested56941 : Done 56941 56943 := lane at56941
theorem at56943 : job kept 56943 = true := by decide +kernel
theorem tested56943 : Done 56943 56944 := one at56943
theorem at56944p0 : part 56944 0 = true := by decide +kernel
theorem at56944p1 : part 56944 1 = true := by decide +kernel
theorem at56944p2 : part 56944 2 = true := by decide +kernel
theorem at56944p3 : part 56944 3 = true := by decide +kernel
theorem tested56944 : Done 56944 56945 := one (join at56944p0 at56944p1 at56944p2 at56944p3)
theorem at56945 : job kept 56945 = true := by decide +kernel
theorem tested56945 : Done 56945 56946 := one at56945
theorem at56946 : job kept 56946 = true := by decide +kernel
theorem tested56946 : Done 56946 56947 := one at56946
theorem at56947 : batch kept 56947 2 = true := by decide +kernel
theorem tested56947 : Done 56947 56949 := lane at56947
theorem at56949 : job kept 56949 = true := by decide +kernel
theorem tested56949 : Done 56949 56950 := one at56949
theorem at56950 : job kept 56950 = true := by decide +kernel
theorem tested56950 : Done 56950 56951 := one at56950
theorem at56951 : batch kept 56951 2 = true := by decide +kernel
theorem tested56951 : Done 56951 56953 := lane at56951
theorem at56953p0 : part 56953 0 = true := by decide +kernel
theorem at56953p1 : part 56953 1 = true := by decide +kernel
theorem at56953p2 : part 56953 2 = true := by decide +kernel
theorem at56953p3 : part 56953 3 = true := by decide +kernel
theorem tested56953 : Done 56953 56954 := one (join at56953p0 at56953p1 at56953p2 at56953p3)
theorem at56954 : batch kept 56954 2 = true := by decide +kernel
theorem tested56954 : Done 56954 56956 := lane at56954
theorem at56956p0 : part 56956 0 = true := by decide +kernel
theorem at56956p1 : part 56956 1 = true := by decide +kernel
theorem at56956p2 : part 56956 2 = true := by decide +kernel
theorem at56956p3 : part 56956 3 = true := by decide +kernel
theorem tested56956 : Done 56956 56957 := one (join at56956p0 at56956p1 at56956p2 at56956p3)
theorem at56957 : job kept 56957 = true := by decide +kernel
theorem tested56957 : Done 56957 56958 := one at56957
theorem at56958 : job kept 56958 = true := by decide +kernel
theorem tested56958 : Done 56958 56959 := one at56958
theorem at56959 : job kept 56959 = true := by decide +kernel
theorem tested56959 : Done 56959 56960 := one at56959
theorem at56960 : job kept 56960 = true := by decide +kernel
theorem tested56960 : Done 56960 56961 := one at56960
theorem at56961p0 : part 56961 0 = true := by decide +kernel
theorem at56961p1 : part 56961 1 = true := by decide +kernel
theorem at56961p2 : part 56961 2 = true := by decide +kernel
theorem at56961p3 : part 56961 3 = true := by decide +kernel
theorem tested56961 : Done 56961 56962 := one (join at56961p0 at56961p1 at56961p2 at56961p3)
theorem at56962 : batch kept 56962 2 = true := by decide +kernel
theorem tested56962 : Done 56962 56964 := lane at56962
theorem at56964 : job kept 56964 = true := by decide +kernel
theorem tested56964 : Done 56964 56965 := one at56964
theorem at56965 : job kept 56965 = true := by decide +kernel
theorem tested56965 : Done 56965 56966 := one at56965
theorem at56966 : batch kept 56966 2 = true := by decide +kernel
theorem tested56966 : Done 56966 56968 := lane at56966
theorem at56968p0 : part 56968 0 = true := by decide +kernel
theorem at56968p1 : part 56968 1 = true := by decide +kernel
theorem at56968p2 : part 56968 2 = true := by decide +kernel
theorem at56968p3 : part 56968 3 = true := by decide +kernel
theorem tested56968 : Done 56968 56969 := one (join at56968p0 at56968p1 at56968p2 at56968p3)
theorem at56969 : job kept 56969 = true := by decide +kernel
theorem tested56969 : Done 56969 56970 := one at56969
theorem at56970 : job kept 56970 = true := by decide +kernel
theorem tested56970 : Done 56970 56971 := one at56970
theorem at56971 : job kept 56971 = true := by decide +kernel
theorem tested56971 : Done 56971 56972 := one at56971
theorem at56972 : batch kept 56972 2 = true := by decide +kernel
theorem tested56972 : Done 56972 56974 := lane at56972
theorem at56974p0 : part 56974 0 = true := by decide +kernel
theorem at56974p1 : part 56974 1 = true := by decide +kernel
theorem at56974p2 : part 56974 2 = true := by decide +kernel
theorem at56974p3 : part 56974 3 = true := by decide +kernel
theorem tested56974 : Done 56974 56975 := one (join at56974p0 at56974p1 at56974p2 at56974p3)
theorem at56975 : job kept 56975 = true := by decide +kernel
theorem tested56975 : Done 56975 56976 := one at56975
theorem at56976 : job kept 56976 = true := by decide +kernel
theorem tested56976 : Done 56976 56977 := one at56976
theorem at56977 : job kept 56977 = true := by decide +kernel
theorem tested56977 : Done 56977 56978 := one at56977
theorem at56978 : batch kept 56978 2 = true := by decide +kernel
theorem tested56978 : Done 56978 56980 := lane at56978
theorem at56980p0 : part 56980 0 = true := by decide +kernel
theorem at56980p1 : part 56980 1 = true := by decide +kernel
theorem at56980p2 : part 56980 2 = true := by decide +kernel
theorem at56980p3 : part 56980 3 = true := by decide +kernel
theorem tested56980 : Done 56980 56981 := one (join at56980p0 at56980p1 at56980p2 at56980p3)
theorem at56981 : batch kept 56981 2 = true := by decide +kernel
theorem tested56981 : Done 56981 56983 := lane at56981
theorem at56983 : batch kept 56983 2 = true := by decide +kernel
theorem tested56983 : Done 56983 56985 := lane at56983
theorem at56985 : job kept 56985 = true := by decide +kernel
theorem tested56985 : Done 56985 56986 := one at56985
theorem at56986p0 : part 56986 0 = true := by decide +kernel
theorem at56986p1 : part 56986 1 = true := by decide +kernel
theorem at56986p2 : part 56986 2 = true := by decide +kernel
theorem at56986p3 : part 56986 3 = true := by decide +kernel
theorem tested56986 : Done 56986 56987 := one (join at56986p0 at56986p1 at56986p2 at56986p3)
theorem at56987 : job kept 56987 = true := by decide +kernel
theorem tested56987 : Done 56987 56988 := one at56987
theorem at56988 : job kept 56988 = true := by decide +kernel
theorem tested56988 : Done 56988 56989 := one at56988
theorem at56989 : job kept 56989 = true := by decide +kernel
theorem tested56989 : Done 56989 56990 := one at56989
theorem at56990 : batch kept 56990 2 = true := by decide +kernel
theorem tested56990 : Done 56990 56992 := lane at56990
theorem at56992 : job kept 56992 = true := by decide +kernel
theorem tested56992 : Done 56992 56993 := one at56992
theorem at56993 : job kept 56993 = true := by decide +kernel
theorem tested56993 : Done 56993 56994 := one at56993
theorem at56994 : job kept 56994 = true := by decide +kernel
theorem tested56994 : Done 56994 56995 := one at56994
theorem at56995 : job kept 56995 = true := by decide +kernel
theorem tested56995 : Done 56995 56996 := one at56995
theorem at56996 : job kept 56996 = true := by decide +kernel
theorem tested56996 : Done 56996 56997 := one at56996
theorem at56997 : job kept 56997 = true := by decide +kernel
theorem tested56997 : Done 56997 56998 := one at56997
theorem at56998 : batch kept 56998 2 = true := by decide +kernel
theorem tested56998 : Done 56998 57000 := lane at56998
theorem at57000 : job kept 57000 = true := by decide +kernel
theorem tested57000 : Done 57000 57001 := one at57000

theorem page56756 : Done 56756 57001 :=
  (pair (pair (pair (pair (pair (pair (pair tested56756 (pair tested56758 tested56759)) (pair tested56760 (pair tested56761 tested56762))) (pair (pair tested56764 (pair tested56765 tested56766)) (pair tested56767 (pair tested56769 tested56770)))) (pair (pair (pair tested56771 (pair tested56772 tested56773)) (pair tested56775 (pair tested56776 tested56777))) (pair (pair tested56778 (pair tested56779 tested56780)) (pair (pair tested56782 tested56784) (pair tested56785 tested56786))))) (pair (pair (pair (pair tested56788 (pair tested56789 tested56790)) (pair tested56791 (pair tested56792 tested56793))) (pair (pair tested56794 (pair tested56795 tested56796)) (pair tested56797 (pair tested56799 tested56800)))) (pair (pair (pair tested56801 (pair tested56802 tested56804)) (pair tested56805 (pair tested56806 tested56807))) (pair (pair tested56809 (pair tested56810 tested56812)) (pair (pair tested56813 tested56814) (pair tested56815 tested56816)))))) (pair (pair (pair (pair (pair tested56817 (pair tested56818 tested56819)) (pair tested56820 (pair tested56821 tested56822))) (pair (pair tested56824 (pair tested56825 tested56826)) (pair tested56827 (pair tested56828 tested56830)))) (pair (pair (pair tested56831 (pair tested56832 tested56833)) (pair tested56834 (pair tested56836 tested56837))) (pair (pair tested56839 (pair tested56840 tested56841)) (pair (pair tested56842 tested56843) (pair tested56844 tested56845))))) (pair (pair (pair (pair tested56846 (pair tested56848 tested56849)) (pair tested56850 (pair tested56851 tested56852))) (pair (pair tested56854 (pair tested56855 tested56856)) (pair tested56857 (pair tested56858 tested56860)))) (pair (pair (pair tested56861 (pair tested56863 tested56864)) (pair tested56865 (pair tested56866 tested56867))) (pair (pair tested56868 (pair tested56869 tested56870)) (pair (pair tested56872 tested56873) (pair tested56874 tested56875))))))) (pair (pair (pair (pair (pair (pair tested56876 (pair tested56877 tested56878)) (pair tested56880 (pair tested56881 tested56882))) (pair (pair tested56884 (pair tested56885 tested56886)) (pair tested56887 (pair tested56889 tested56890)))) (pair (pair (pair tested56891 (pair tested56893 tested56895)) (pair tested56896 (pair tested56897 tested56898))) (pair (pair tested56899 (pair tested56900 tested56902)) (pair (pair tested56903 tested56904) (pair tested56905 tested56906))))) (pair (pair (pair (pair tested56908 (pair tested56909 tested56911)) (pair tested56912 (pair tested56913 tested56914))) (pair (pair tested56915 (pair tested56916 tested56917)) (pair tested56919 (pair tested56920 tested56921)))) (pair (pair (pair tested56922 (pair tested56923 tested56924)) (pair tested56926 (pair tested56927 tested56929))) (pair (pair tested56930 (pair tested56932 tested56933)) (pair (pair tested56935 tested56936) (pair tested56937 tested56938)))))) (pair (pair (pair (pair (pair tested56939 (pair tested56940 tested56941)) (pair tested56943 (pair tested56944 tested56945))) (pair (pair tested56946 (pair tested56947 tested56949)) (pair tested56950 (pair tested56951 tested56953)))) (pair (pair (pair tested56954 (pair tested56956 tested56957)) (pair tested56958 (pair tested56959 tested56960))) (pair (pair tested56961 (pair tested56962 tested56964)) (pair (pair tested56965 tested56966) (pair tested56968 tested56969))))) (pair (pair (pair (pair tested56970 (pair tested56971 tested56972)) (pair tested56974 (pair tested56975 tested56976))) (pair (pair tested56977 (pair tested56978 tested56980)) (pair tested56981 (pair tested56983 tested56985)))) (pair (pair (pair tested56986 (pair tested56987 tested56988)) (pair tested56989 (pair tested56990 tested56992))) (pair (pair tested56993 (pair tested56994 tested56995)) (pair (pair tested56996 tested56997) (pair tested56998 tested57000))))))))

end A366724.Junco
#print axioms A366724.Junco.page56756
