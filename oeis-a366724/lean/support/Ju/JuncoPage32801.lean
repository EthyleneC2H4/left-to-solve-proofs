import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at32801 : job kept 32801 = true := by decide +kernel
theorem tested32801 : Done 32801 32802 := one at32801
theorem at32802 : job kept 32802 = true := by decide +kernel
theorem tested32802 : Done 32802 32803 := one at32802
theorem at32803 : job kept 32803 = true := by decide +kernel
theorem tested32803 : Done 32803 32804 := one at32803
theorem at32804 : job kept 32804 = true := by decide +kernel
theorem tested32804 : Done 32804 32805 := one at32804
theorem at32805 : job kept 32805 = true := by decide +kernel
theorem tested32805 : Done 32805 32806 := one at32805
theorem at32806p0 : part 32806 0 = true := by decide +kernel
theorem at32806p1 : part 32806 1 = true := by decide +kernel
theorem at32806p2 : part 32806 2 = true := by decide +kernel
theorem at32806p3 : part 32806 3 = true := by decide +kernel
theorem tested32806 : Done 32806 32807 := one (join at32806p0 at32806p1 at32806p2 at32806p3)
theorem at32807 : job kept 32807 = true := by decide +kernel
theorem tested32807 : Done 32807 32808 := one at32807
theorem at32808 : job kept 32808 = true := by decide +kernel
theorem tested32808 : Done 32808 32809 := one at32808
theorem at32809p0 : part 32809 0 = true := by decide +kernel
theorem at32809p1 : part 32809 1 = true := by decide +kernel
theorem at32809p2 : part 32809 2 = true := by decide +kernel
theorem at32809p3 : part 32809 3 = true := by decide +kernel
theorem tested32809 : Done 32809 32810 := one (join at32809p0 at32809p1 at32809p2 at32809p3)
theorem at32810 : job kept 32810 = true := by decide +kernel
theorem tested32810 : Done 32810 32811 := one at32810
theorem at32811 : job kept 32811 = true := by decide +kernel
theorem tested32811 : Done 32811 32812 := one at32811
theorem at32812 : job kept 32812 = true := by decide +kernel
theorem tested32812 : Done 32812 32813 := one at32812
theorem at32813 : job kept 32813 = true := by decide +kernel
theorem tested32813 : Done 32813 32814 := one at32813
theorem at32814 : job kept 32814 = true := by decide +kernel
theorem tested32814 : Done 32814 32815 := one at32814
theorem at32815 : job kept 32815 = true := by decide +kernel
theorem tested32815 : Done 32815 32816 := one at32815
theorem at32816 : job kept 32816 = true := by decide +kernel
theorem tested32816 : Done 32816 32817 := one at32816
theorem at32817 : job kept 32817 = true := by decide +kernel
theorem tested32817 : Done 32817 32818 := one at32817
theorem at32818 : job kept 32818 = true := by decide +kernel
theorem tested32818 : Done 32818 32819 := one at32818
theorem at32819 : job kept 32819 = true := by decide +kernel
theorem tested32819 : Done 32819 32820 := one at32819
theorem at32820 : job kept 32820 = true := by decide +kernel
theorem tested32820 : Done 32820 32821 := one at32820
theorem at32821 : job kept 32821 = true := by decide +kernel
theorem tested32821 : Done 32821 32822 := one at32821
theorem at32822 : batch kept 32822 2 = true := by decide +kernel
theorem tested32822 : Done 32822 32824 := lane at32822
theorem at32824p0 : part 32824 0 = true := by decide +kernel
theorem at32824p1 : part 32824 1 = true := by decide +kernel
theorem at32824p2 : part 32824 2 = true := by decide +kernel
theorem at32824p3 : part 32824 3 = true := by decide +kernel
theorem tested32824 : Done 32824 32825 := one (join at32824p0 at32824p1 at32824p2 at32824p3)
theorem at32825 : job kept 32825 = true := by decide +kernel
theorem tested32825 : Done 32825 32826 := one at32825
theorem at32826 : job kept 32826 = true := by decide +kernel
theorem tested32826 : Done 32826 32827 := one at32826
theorem at32827 : batch kept 32827 2 = true := by decide +kernel
theorem tested32827 : Done 32827 32829 := lane at32827
theorem at32829 : job kept 32829 = true := by decide +kernel
theorem tested32829 : Done 32829 32830 := one at32829
theorem at32830 : job kept 32830 = true := by decide +kernel
theorem tested32830 : Done 32830 32831 := one at32830
theorem at32831 : job kept 32831 = true := by decide +kernel
theorem tested32831 : Done 32831 32832 := one at32831
theorem at32832 : job kept 32832 = true := by decide +kernel
theorem tested32832 : Done 32832 32833 := one at32832
theorem at32833p0 : part 32833 0 = true := by decide +kernel
theorem at32833p1 : part 32833 1 = true := by decide +kernel
theorem at32833p2 : part 32833 2 = true := by decide +kernel
theorem at32833p3 : part 32833 3 = true := by decide +kernel
theorem tested32833 : Done 32833 32834 := one (join at32833p0 at32833p1 at32833p2 at32833p3)
theorem at32834 : batch kept 32834 2 = true := by decide +kernel
theorem tested32834 : Done 32834 32836 := lane at32834
theorem at32836p0 : part 32836 0 = true := by decide +kernel
theorem at32836p1 : part 32836 1 = true := by decide +kernel
theorem at32836p2 : part 32836 2 = true := by decide +kernel
theorem at32836p3 : part 32836 3 = true := by decide +kernel
theorem tested32836 : Done 32836 32837 := one (join at32836p0 at32836p1 at32836p2 at32836p3)
theorem at32837 : job kept 32837 = true := by decide +kernel
theorem tested32837 : Done 32837 32838 := one at32837
theorem at32838 : job kept 32838 = true := by decide +kernel
theorem tested32838 : Done 32838 32839 := one at32838
theorem at32839 : job kept 32839 = true := by decide +kernel
theorem tested32839 : Done 32839 32840 := one at32839
theorem at32840 : job kept 32840 = true := by decide +kernel
theorem tested32840 : Done 32840 32841 := one at32840
theorem at32841p0 : part 32841 0 = true := by decide +kernel
theorem at32841p1 : part 32841 1 = true := by decide +kernel
theorem at32841p2 : part 32841 2 = true := by decide +kernel
theorem at32841p3 : part 32841 3 = true := by decide +kernel
theorem tested32841 : Done 32841 32842 := one (join at32841p0 at32841p1 at32841p2 at32841p3)
theorem at32842 : job kept 32842 = true := by decide +kernel
theorem tested32842 : Done 32842 32843 := one at32842
theorem at32843 : job kept 32843 = true := by decide +kernel
theorem tested32843 : Done 32843 32844 := one at32843
theorem at32844 : job kept 32844 = true := by decide +kernel
theorem tested32844 : Done 32844 32845 := one at32844
theorem at32845 : job kept 32845 = true := by decide +kernel
theorem tested32845 : Done 32845 32846 := one at32845
theorem at32846 : job kept 32846 = true := by decide +kernel
theorem tested32846 : Done 32846 32847 := one at32846
theorem at32847 : job kept 32847 = true := by decide +kernel
theorem tested32847 : Done 32847 32848 := one at32847
theorem at32848 : job kept 32848 = true := by decide +kernel
theorem tested32848 : Done 32848 32849 := one at32848
theorem at32849 : job kept 32849 = true := by decide +kernel
theorem tested32849 : Done 32849 32850 := one at32849
theorem at32850 : job kept 32850 = true := by decide +kernel
theorem tested32850 : Done 32850 32851 := one at32850
theorem at32851 : job kept 32851 = true := by decide +kernel
theorem tested32851 : Done 32851 32852 := one at32851
theorem at32852 : job kept 32852 = true := by decide +kernel
theorem tested32852 : Done 32852 32853 := one at32852
theorem at32853 : job kept 32853 = true := by decide +kernel
theorem tested32853 : Done 32853 32854 := one at32853
theorem at32854p0 : part 32854 0 = true := by decide +kernel
theorem at32854p1 : part 32854 1 = true := by decide +kernel
theorem at32854p2 : part 32854 2 = true := by decide +kernel
theorem at32854p3 : part 32854 3 = true := by decide +kernel
theorem tested32854 : Done 32854 32855 := one (join at32854p0 at32854p1 at32854p2 at32854p3)
theorem at32855 : job kept 32855 = true := by decide +kernel
theorem tested32855 : Done 32855 32856 := one at32855
theorem at32856p0 : part 32856 0 = true := by decide +kernel
theorem at32856p1 : part 32856 1 = true := by decide +kernel
theorem at32856p2 : part 32856 2 = true := by decide +kernel
theorem at32856p3 : part 32856 3 = true := by decide +kernel
theorem tested32856 : Done 32856 32857 := one (join at32856p0 at32856p1 at32856p2 at32856p3)
theorem at32857p0 : part 32857 0 = true := by decide +kernel
theorem at32857p1 : part 32857 1 = true := by decide +kernel
theorem at32857p2 : part 32857 2 = true := by decide +kernel
theorem at32857p3 : part 32857 3 = true := by decide +kernel
theorem tested32857 : Done 32857 32858 := one (join at32857p0 at32857p1 at32857p2 at32857p3)
theorem at32858 : job kept 32858 = true := by decide +kernel
theorem tested32858 : Done 32858 32859 := one at32858
theorem at32859 : job kept 32859 = true := by decide +kernel
theorem tested32859 : Done 32859 32860 := one at32859
theorem at32860p0 : part 32860 0 = true := by decide +kernel
theorem at32860p1 : part 32860 1 = true := by decide +kernel
theorem at32860p2 : part 32860 2 = true := by decide +kernel
theorem at32860p3 : part 32860 3 = true := by decide +kernel
theorem tested32860 : Done 32860 32861 := one (join at32860p0 at32860p1 at32860p2 at32860p3)
theorem at32861 : batch kept 32861 2 = true := by decide +kernel
theorem tested32861 : Done 32861 32863 := lane at32861
theorem at32863 : job kept 32863 = true := by decide +kernel
theorem tested32863 : Done 32863 32864 := one at32863
theorem at32864 : job kept 32864 = true := by decide +kernel
theorem tested32864 : Done 32864 32865 := one at32864
theorem at32865p0 : part 32865 0 = true := by decide +kernel
theorem at32865p1 : part 32865 1 = true := by decide +kernel
theorem at32865p2 : part 32865 2 = true := by decide +kernel
theorem at32865p3 : part 32865 3 = true := by decide +kernel
theorem tested32865 : Done 32865 32866 := one (join at32865p0 at32865p1 at32865p2 at32865p3)
theorem at32866p0 : part 32866 0 = true := by decide +kernel
theorem at32866p1 : part 32866 1 = true := by decide +kernel
theorem at32866p2 : part 32866 2 = true := by decide +kernel
theorem at32866p3 : part 32866 3 = true := by decide +kernel
theorem tested32866 : Done 32866 32867 := one (join at32866p0 at32866p1 at32866p2 at32866p3)
theorem at32867 : job kept 32867 = true := by decide +kernel
theorem tested32867 : Done 32867 32868 := one at32867
theorem at32868 : job kept 32868 = true := by decide +kernel
theorem tested32868 : Done 32868 32869 := one at32868
theorem at32869 : job kept 32869 = true := by decide +kernel
theorem tested32869 : Done 32869 32870 := one at32869
theorem at32870 : job kept 32870 = true := by decide +kernel
theorem tested32870 : Done 32870 32871 := one at32870
theorem at32871 : job kept 32871 = true := by decide +kernel
theorem tested32871 : Done 32871 32872 := one at32871
theorem at32872 : job kept 32872 = true := by decide +kernel
theorem tested32872 : Done 32872 32873 := one at32872
theorem at32873 : job kept 32873 = true := by decide +kernel
theorem tested32873 : Done 32873 32874 := one at32873
theorem at32874p0 : part 32874 0 = true := by decide +kernel
theorem at32874p1 : part 32874 1 = true := by decide +kernel
theorem at32874p2 : part 32874 2 = true := by decide +kernel
theorem at32874p3 : part 32874 3 = true := by decide +kernel
theorem tested32874 : Done 32874 32875 := one (join at32874p0 at32874p1 at32874p2 at32874p3)
theorem at32875 : job kept 32875 = true := by decide +kernel
theorem tested32875 : Done 32875 32876 := one at32875
theorem at32876 : batch kept 32876 2 = true := by decide +kernel
theorem tested32876 : Done 32876 32878 := lane at32876
theorem at32878 : job kept 32878 = true := by decide +kernel
theorem tested32878 : Done 32878 32879 := one at32878
theorem at32879 : job kept 32879 = true := by decide +kernel
theorem tested32879 : Done 32879 32880 := one at32879
theorem at32880p0 : part 32880 0 = true := by decide +kernel
theorem at32880p1 : part 32880 1 = true := by decide +kernel
theorem at32880p2 : part 32880 2 = true := by decide +kernel
theorem at32880p3 : part 32880 3 = true := by decide +kernel
theorem tested32880 : Done 32880 32881 := one (join at32880p0 at32880p1 at32880p2 at32880p3)
theorem at32881p0 : part 32881 0 = true := by decide +kernel
theorem at32881p1 : part 32881 1 = true := by decide +kernel
theorem at32881p2 : part 32881 2 = true := by decide +kernel
theorem at32881p3 : part 32881 3 = true := by decide +kernel
theorem tested32881 : Done 32881 32882 := one (join at32881p0 at32881p1 at32881p2 at32881p3)
theorem at32882 : batch kept 32882 2 = true := by decide +kernel
theorem tested32882 : Done 32882 32884 := lane at32882
theorem at32884p0 : part 32884 0 = true := by decide +kernel
theorem at32884p1 : part 32884 1 = true := by decide +kernel
theorem at32884p2 : part 32884 2 = true := by decide +kernel
theorem at32884p3 : part 32884 3 = true := by decide +kernel
theorem tested32884 : Done 32884 32885 := one (join at32884p0 at32884p1 at32884p2 at32884p3)
theorem at32885 : job kept 32885 = true := by decide +kernel
theorem tested32885 : Done 32885 32886 := one at32885
theorem at32886 : job kept 32886 = true := by decide +kernel
theorem tested32886 : Done 32886 32887 := one at32886
theorem at32887 : job kept 32887 = true := by decide +kernel
theorem tested32887 : Done 32887 32888 := one at32887
theorem at32888 : job kept 32888 = true := by decide +kernel
theorem tested32888 : Done 32888 32889 := one at32888
theorem at32889p0 : part 32889 0 = true := by decide +kernel
theorem at32889p1 : part 32889 1 = true := by decide +kernel
theorem at32889p2 : part 32889 2 = true := by decide +kernel
theorem at32889p3 : part 32889 3 = true := by decide +kernel
theorem tested32889 : Done 32889 32890 := one (join at32889p0 at32889p1 at32889p2 at32889p3)
theorem at32890 : job kept 32890 = true := by decide +kernel
theorem tested32890 : Done 32890 32891 := one at32890
theorem at32891 : job kept 32891 = true := by decide +kernel
theorem tested32891 : Done 32891 32892 := one at32891
theorem at32892 : job kept 32892 = true := by decide +kernel
theorem tested32892 : Done 32892 32893 := one at32892
theorem at32893 : job kept 32893 = true := by decide +kernel
theorem tested32893 : Done 32893 32894 := one at32893
theorem at32894 : job kept 32894 = true := by decide +kernel
theorem tested32894 : Done 32894 32895 := one at32894
theorem at32895 : job kept 32895 = true := by decide +kernel
theorem tested32895 : Done 32895 32896 := one at32895
theorem at32896p0 : part 32896 0 = true := by decide +kernel
theorem at32896p1 : part 32896 1 = true := by decide +kernel
theorem at32896p2 : part 32896 2 = true := by decide +kernel
theorem at32896p3 : part 32896 3 = true := by decide +kernel
theorem tested32896 : Done 32896 32897 := one (join at32896p0 at32896p1 at32896p2 at32896p3)
theorem at32897 : batch kept 32897 2 = true := by decide +kernel
theorem tested32897 : Done 32897 32899 := lane at32897
theorem at32899 : job kept 32899 = true := by decide +kernel
theorem tested32899 : Done 32899 32900 := one at32899
theorem at32900 : job kept 32900 = true := by decide +kernel
theorem tested32900 : Done 32900 32901 := one at32900
theorem at32901 : job kept 32901 = true := by decide +kernel
theorem tested32901 : Done 32901 32902 := one at32901
theorem at32902 : job kept 32902 = true := by decide +kernel
theorem tested32902 : Done 32902 32903 := one at32902
theorem at32903 : job kept 32903 = true := by decide +kernel
theorem tested32903 : Done 32903 32904 := one at32903
theorem at32904 : job kept 32904 = true := by decide +kernel
theorem tested32904 : Done 32904 32905 := one at32904
theorem at32905p0 : part 32905 0 = true := by decide +kernel
theorem at32905p1 : part 32905 1 = true := by decide +kernel
theorem at32905p2 : part 32905 2 = true := by decide +kernel
theorem at32905p3 : part 32905 3 = true := by decide +kernel
theorem tested32905 : Done 32905 32906 := one (join at32905p0 at32905p1 at32905p2 at32905p3)
theorem at32906 : batch kept 32906 2 = true := by decide +kernel
theorem tested32906 : Done 32906 32908 := lane at32906
theorem at32908p0 : part 32908 0 = true := by decide +kernel
theorem at32908p1 : part 32908 1 = true := by decide +kernel
theorem at32908p2 : part 32908 2 = true := by decide +kernel
theorem at32908p3 : part 32908 3 = true := by decide +kernel
theorem tested32908 : Done 32908 32909 := one (join at32908p0 at32908p1 at32908p2 at32908p3)
theorem at32909 : job kept 32909 = true := by decide +kernel
theorem tested32909 : Done 32909 32910 := one at32909
theorem at32910 : job kept 32910 = true := by decide +kernel
theorem tested32910 : Done 32910 32911 := one at32910
theorem at32911 : job kept 32911 = true := by decide +kernel
theorem tested32911 : Done 32911 32912 := one at32911
theorem at32912 : job kept 32912 = true := by decide +kernel
theorem tested32912 : Done 32912 32913 := one at32912
theorem at32913 : job kept 32913 = true := by decide +kernel
theorem tested32913 : Done 32913 32914 := one at32913
theorem at32914p0 : part 32914 0 = true := by decide +kernel
theorem at32914p1 : part 32914 1 = true := by decide +kernel
theorem at32914p2 : part 32914 2 = true := by decide +kernel
theorem at32914p3 : part 32914 3 = true := by decide +kernel
theorem tested32914 : Done 32914 32915 := one (join at32914p0 at32914p1 at32914p2 at32914p3)
theorem at32915 : job kept 32915 = true := by decide +kernel
theorem tested32915 : Done 32915 32916 := one at32915
theorem at32916p0 : part 32916 0 = true := by decide +kernel
theorem at32916p1 : part 32916 1 = true := by decide +kernel
theorem at32916p2 : part 32916 2 = true := by decide +kernel
theorem at32916p3 : part 32916 3 = true := by decide +kernel
theorem tested32916 : Done 32916 32917 := one (join at32916p0 at32916p1 at32916p2 at32916p3)
theorem at32917 : batch kept 32917 2 = true := by decide +kernel
theorem tested32917 : Done 32917 32919 := lane at32917
theorem at32919 : job kept 32919 = true := by decide +kernel
theorem tested32919 : Done 32919 32920 := one at32919
theorem at32920p0 : part 32920 0 = true := by decide +kernel
theorem at32920p1 : part 32920 1 = true := by decide +kernel
theorem at32920p2 : part 32920 2 = true := by decide +kernel
theorem at32920p3 : part 32920 3 = true := by decide +kernel
theorem tested32920 : Done 32920 32921 := one (join at32920p0 at32920p1 at32920p2 at32920p3)
theorem at32921 : job kept 32921 = true := by decide +kernel
theorem tested32921 : Done 32921 32922 := one at32921
theorem at32922 : job kept 32922 = true := by decide +kernel
theorem tested32922 : Done 32922 32923 := one at32922
theorem at32923 : job kept 32923 = true := by decide +kernel
theorem tested32923 : Done 32923 32924 := one at32923
theorem at32924 : batch kept 32924 2 = true := by decide +kernel
theorem tested32924 : Done 32924 32926 := lane at32924
theorem at32926p0 : part 32926 0 = true := by decide +kernel
theorem at32926p1 : part 32926 1 = true := by decide +kernel
theorem at32926p2 : part 32926 2 = true := by decide +kernel
theorem at32926p3 : part 32926 3 = true := by decide +kernel
theorem tested32926 : Done 32926 32927 := one (join at32926p0 at32926p1 at32926p2 at32926p3)
theorem at32927 : job kept 32927 = true := by decide +kernel
theorem tested32927 : Done 32927 32928 := one at32927
theorem at32928 : job kept 32928 = true := by decide +kernel
theorem tested32928 : Done 32928 32929 := one at32928
theorem at32929p0 : part 32929 0 = true := by decide +kernel
theorem at32929p1 : part 32929 1 = true := by decide +kernel
theorem at32929p2 : part 32929 2 = true := by decide +kernel
theorem at32929p3 : part 32929 3 = true := by decide +kernel
theorem tested32929 : Done 32929 32930 := one (join at32929p0 at32929p1 at32929p2 at32929p3)
theorem at32930 : job kept 32930 = true := by decide +kernel
theorem tested32930 : Done 32930 32931 := one at32930
theorem at32931 : job kept 32931 = true := by decide +kernel
theorem tested32931 : Done 32931 32932 := one at32931
theorem at32932 : job kept 32932 = true := by decide +kernel
theorem tested32932 : Done 32932 32933 := one at32932
theorem at32933 : job kept 32933 = true := by decide +kernel
theorem tested32933 : Done 32933 32934 := one at32933
theorem at32934 : job kept 32934 = true := by decide +kernel
theorem tested32934 : Done 32934 32935 := one at32934
theorem at32935 : job kept 32935 = true := by decide +kernel
theorem tested32935 : Done 32935 32936 := one at32935
theorem at32936 : job kept 32936 = true := by decide +kernel
theorem tested32936 : Done 32936 32937 := one at32936
theorem at32937p0 : part 32937 0 = true := by decide +kernel
theorem at32937p1 : part 32937 1 = true := by decide +kernel
theorem at32937p2 : part 32937 2 = true := by decide +kernel
theorem at32937p3 : part 32937 3 = true := by decide +kernel
theorem tested32937 : Done 32937 32938 := one (join at32937p0 at32937p1 at32937p2 at32937p3)
theorem at32938 : job kept 32938 = true := by decide +kernel
theorem tested32938 : Done 32938 32939 := one at32938
theorem at32939 : job kept 32939 = true := by decide +kernel
theorem tested32939 : Done 32939 32940 := one at32939
theorem at32940 : job kept 32940 = true := by decide +kernel
theorem tested32940 : Done 32940 32941 := one at32940
theorem at32941 : job kept 32941 = true := by decide +kernel
theorem tested32941 : Done 32941 32942 := one at32941
theorem at32942 : batch kept 32942 2 = true := by decide +kernel
theorem tested32942 : Done 32942 32944 := lane at32942
theorem at32944p0 : part 32944 0 = true := by decide +kernel
theorem at32944p1 : part 32944 1 = true := by decide +kernel
theorem at32944p2 : part 32944 2 = true := by decide +kernel
theorem at32944p3 : part 32944 3 = true := by decide +kernel
theorem tested32944 : Done 32944 32945 := one (join at32944p0 at32944p1 at32944p2 at32944p3)
theorem at32945 : job kept 32945 = true := by decide +kernel
theorem tested32945 : Done 32945 32946 := one at32945
theorem at32946 : job kept 32946 = true := by decide +kernel
theorem tested32946 : Done 32946 32947 := one at32946
theorem at32947 : job kept 32947 = true := by decide +kernel
theorem tested32947 : Done 32947 32948 := one at32947
theorem at32948 : job kept 32948 = true := by decide +kernel
theorem tested32948 : Done 32948 32949 := one at32948
theorem at32949 : job kept 32949 = true := by decide +kernel
theorem tested32949 : Done 32949 32950 := one at32949
theorem at32950p0 : part 32950 0 = true := by decide +kernel
theorem at32950p1 : part 32950 1 = true := by decide +kernel
theorem at32950p2 : part 32950 2 = true := by decide +kernel
theorem at32950p3 : part 32950 3 = true := by decide +kernel
theorem tested32950 : Done 32950 32951 := one (join at32950p0 at32950p1 at32950p2 at32950p3)
theorem at32951 : job kept 32951 = true := by decide +kernel
theorem tested32951 : Done 32951 32952 := one at32951
theorem at32952 : job kept 32952 = true := by decide +kernel
theorem tested32952 : Done 32952 32953 := one at32952
theorem at32953p0 : part 32953 0 = true := by decide +kernel
theorem at32953p1 : part 32953 1 = true := by decide +kernel
theorem at32953p2 : part 32953 2 = true := by decide +kernel
theorem at32953p3 : part 32953 3 = true := by decide +kernel
theorem tested32953 : Done 32953 32954 := one (join at32953p0 at32953p1 at32953p2 at32953p3)
theorem at32954 : job kept 32954 = true := by decide +kernel
theorem tested32954 : Done 32954 32955 := one at32954
theorem at32955 : job kept 32955 = true := by decide +kernel
theorem tested32955 : Done 32955 32956 := one at32955
theorem at32956p0 : part 32956 0 = true := by decide +kernel
theorem at32956p1 : part 32956 1 = true := by decide +kernel
theorem at32956p2 : part 32956 2 = true := by decide +kernel
theorem at32956p3 : part 32956 3 = true := by decide +kernel
theorem tested32956 : Done 32956 32957 := one (join at32956p0 at32956p1 at32956p2 at32956p3)
theorem at32957 : job kept 32957 = true := by decide +kernel
theorem tested32957 : Done 32957 32958 := one at32957
theorem at32958 : job kept 32958 = true := by decide +kernel
theorem tested32958 : Done 32958 32959 := one at32958
theorem at32959 : job kept 32959 = true := by decide +kernel
theorem tested32959 : Done 32959 32960 := one at32959
theorem at32960 : job kept 32960 = true := by decide +kernel
theorem tested32960 : Done 32960 32961 := one at32960
theorem at32961p0 : part 32961 0 = true := by decide +kernel
theorem at32961p1 : part 32961 1 = true := by decide +kernel
theorem at32961p2 : part 32961 2 = true := by decide +kernel
theorem at32961p3 : part 32961 3 = true := by decide +kernel
theorem tested32961 : Done 32961 32962 := one (join at32961p0 at32961p1 at32961p2 at32961p3)
theorem at32962 : job kept 32962 = true := by decide +kernel
theorem tested32962 : Done 32962 32963 := one at32962
theorem at32963 : job kept 32963 = true := by decide +kernel
theorem tested32963 : Done 32963 32964 := one at32963
theorem at32964p0 : part 32964 0 = true := by decide +kernel
theorem at32964p1 : part 32964 1 = true := by decide +kernel
theorem at32964p2 : part 32964 2 = true := by decide +kernel
theorem at32964p3 : part 32964 3 = true := by decide +kernel
theorem tested32964 : Done 32964 32965 := one (join at32964p0 at32964p1 at32964p2 at32964p3)
theorem at32965 : job kept 32965 = true := by decide +kernel
theorem tested32965 : Done 32965 32966 := one at32965
theorem at32966 : batch kept 32966 2 = true := by decide +kernel
theorem tested32966 : Done 32966 32968 := lane at32966
theorem at32968 : job kept 32968 = true := by decide +kernel
theorem tested32968 : Done 32968 32969 := one at32968
theorem at32969 : job kept 32969 = true := by decide +kernel
theorem tested32969 : Done 32969 32970 := one at32969
theorem at32970 : job kept 32970 = true := by decide +kernel
theorem tested32970 : Done 32970 32971 := one at32970
theorem at32971 : job kept 32971 = true := by decide +kernel
theorem tested32971 : Done 32971 32972 := one at32971
theorem at32972 : batch kept 32972 2 = true := by decide +kernel
theorem tested32972 : Done 32972 32974 := lane at32972
theorem at32974p0 : part 32974 0 = true := by decide +kernel
theorem at32974p1 : part 32974 1 = true := by decide +kernel
theorem at32974p2 : part 32974 2 = true := by decide +kernel
theorem at32974p3 : part 32974 3 = true := by decide +kernel
theorem tested32974 : Done 32974 32975 := one (join at32974p0 at32974p1 at32974p2 at32974p3)
theorem at32975 : job kept 32975 = true := by decide +kernel
theorem tested32975 : Done 32975 32976 := one at32975
theorem at32976p0 : part 32976 0 = true := by decide +kernel
theorem at32976p1 : part 32976 1 = true := by decide +kernel
theorem at32976p2 : part 32976 2 = true := by decide +kernel
theorem at32976p3 : part 32976 3 = true := by decide +kernel
theorem tested32976 : Done 32976 32977 := one (join at32976p0 at32976p1 at32976p2 at32976p3)
theorem at32977p0 : part 32977 0 = true := by decide +kernel
theorem at32977p1 : part 32977 1 = true := by decide +kernel
theorem at32977p2 : part 32977 2 = true := by decide +kernel
theorem at32977p3 : part 32977 3 = true := by decide +kernel
theorem tested32977 : Done 32977 32978 := one (join at32977p0 at32977p1 at32977p2 at32977p3)
theorem at32978 : job kept 32978 = true := by decide +kernel
theorem tested32978 : Done 32978 32979 := one at32978
theorem at32979 : job kept 32979 = true := by decide +kernel
theorem tested32979 : Done 32979 32980 := one at32979
theorem at32980p0 : part 32980 0 = true := by decide +kernel
theorem at32980p1 : part 32980 1 = true := by decide +kernel
theorem at32980p2 : part 32980 2 = true := by decide +kernel
theorem at32980p3 : part 32980 3 = true := by decide +kernel
theorem tested32980 : Done 32980 32981 := one (join at32980p0 at32980p1 at32980p2 at32980p3)
theorem at32981 : batch kept 32981 2 = true := by decide +kernel
theorem tested32981 : Done 32981 32983 := lane at32981
theorem at32983 : job kept 32983 = true := by decide +kernel
theorem tested32983 : Done 32983 32984 := one at32983
theorem at32984 : job kept 32984 = true := by decide +kernel
theorem tested32984 : Done 32984 32985 := one at32984
theorem at32985p0 : part 32985 0 = true := by decide +kernel
theorem at32985p1 : part 32985 1 = true := by decide +kernel
theorem at32985p2 : part 32985 2 = true := by decide +kernel
theorem at32985p3 : part 32985 3 = true := by decide +kernel
theorem tested32985 : Done 32985 32986 := one (join at32985p0 at32985p1 at32985p2 at32985p3)

theorem page32801 : Done 32801 32986 :=
  (pair (pair (pair (pair (pair (pair (pair tested32801 tested32802) (pair tested32803 (pair tested32804 tested32805))) (pair (pair tested32806 tested32807) (pair tested32808 (pair tested32809 tested32810)))) (pair (pair (pair tested32811 tested32812) (pair tested32813 (pair tested32814 tested32815))) (pair (pair tested32816 (pair tested32817 tested32818)) (pair tested32819 (pair tested32820 tested32821))))) (pair (pair (pair (pair tested32822 tested32824) (pair tested32825 (pair tested32826 tested32827))) (pair (pair tested32829 tested32830) (pair tested32831 (pair tested32832 tested32833)))) (pair (pair (pair tested32834 tested32836) (pair tested32837 (pair tested32838 tested32839))) (pair (pair tested32840 (pair tested32841 tested32842)) (pair tested32843 (pair tested32844 tested32845)))))) (pair (pair (pair (pair (pair tested32846 tested32847) (pair tested32848 (pair tested32849 tested32850))) (pair (pair tested32851 tested32852) (pair tested32853 (pair tested32854 tested32855)))) (pair (pair (pair tested32856 tested32857) (pair tested32858 (pair tested32859 tested32860))) (pair (pair tested32861 (pair tested32863 tested32864)) (pair tested32865 (pair tested32866 tested32867))))) (pair (pair (pair (pair tested32868 tested32869) (pair tested32870 (pair tested32871 tested32872))) (pair (pair tested32873 (pair tested32874 tested32875)) (pair tested32876 (pair tested32878 tested32879)))) (pair (pair (pair tested32880 tested32881) (pair tested32882 (pair tested32884 tested32885))) (pair (pair tested32886 (pair tested32887 tested32888)) (pair tested32889 (pair tested32890 tested32891))))))) (pair (pair (pair (pair (pair (pair tested32892 tested32893) (pair tested32894 (pair tested32895 tested32896))) (pair (pair tested32897 tested32899) (pair tested32900 (pair tested32901 tested32902)))) (pair (pair (pair tested32903 tested32904) (pair tested32905 (pair tested32906 tested32908))) (pair (pair tested32909 (pair tested32910 tested32911)) (pair tested32912 (pair tested32913 tested32914))))) (pair (pair (pair (pair tested32915 tested32916) (pair tested32917 (pair tested32919 tested32920))) (pair (pair tested32921 (pair tested32922 tested32923)) (pair tested32924 (pair tested32926 tested32927)))) (pair (pair (pair tested32928 tested32929) (pair tested32930 (pair tested32931 tested32932))) (pair (pair tested32933 (pair tested32934 tested32935)) (pair tested32936 (pair tested32937 tested32938)))))) (pair (pair (pair (pair (pair tested32939 tested32940) (pair tested32941 (pair tested32942 tested32944))) (pair (pair tested32945 tested32946) (pair tested32947 (pair tested32948 tested32949)))) (pair (pair (pair tested32950 tested32951) (pair tested32952 (pair tested32953 tested32954))) (pair (pair tested32955 (pair tested32956 tested32957)) (pair tested32958 (pair tested32959 tested32960))))) (pair (pair (pair (pair tested32961 tested32962) (pair tested32963 (pair tested32964 tested32965))) (pair (pair tested32966 (pair tested32968 tested32969)) (pair tested32970 (pair tested32971 tested32972)))) (pair (pair (pair tested32974 tested32975) (pair tested32976 (pair tested32977 tested32978))) (pair (pair tested32979 (pair tested32980 tested32981)) (pair tested32983 (pair tested32984 tested32985))))))))

end A366724.Junco
#print axioms A366724.Junco.page32801
