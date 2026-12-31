import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at41801 : job kept 41801 = true := by decide +kernel
theorem tested41801 : Done 41801 41802 := one at41801
theorem at41802 : job kept 41802 = true := by decide +kernel
theorem tested41802 : Done 41802 41803 := one at41802
theorem at41803 : job kept 41803 = true := by decide +kernel
theorem tested41803 : Done 41803 41804 := one at41803
theorem at41804 : job kept 41804 = true := by decide +kernel
theorem tested41804 : Done 41804 41805 := one at41804
theorem at41805 : job kept 41805 = true := by decide +kernel
theorem tested41805 : Done 41805 41806 := one at41805
theorem at41806p0 : part 41806 0 = true := by decide +kernel
theorem at41806p1 : part 41806 1 = true := by decide +kernel
theorem at41806p2 : part 41806 2 = true := by decide +kernel
theorem at41806p3 : part 41806 3 = true := by decide +kernel
theorem tested41806 : Done 41806 41807 := one (join at41806p0 at41806p1 at41806p2 at41806p3)
theorem at41807 : batch kept 41807 2 = true := by decide +kernel
theorem tested41807 : Done 41807 41809 := lane at41807
theorem at41809p0 : part 41809 0 = true := by decide +kernel
theorem at41809p1 : part 41809 1 = true := by decide +kernel
theorem at41809p2 : part 41809 2 = true := by decide +kernel
theorem at41809p3 : part 41809 3 = true := by decide +kernel
theorem tested41809 : Done 41809 41810 := one (join at41809p0 at41809p1 at41809p2 at41809p3)
theorem at41810 : job kept 41810 = true := by decide +kernel
theorem tested41810 : Done 41810 41811 := one at41810
theorem at41811 : job kept 41811 = true := by decide +kernel
theorem tested41811 : Done 41811 41812 := one at41811
theorem at41812p0 : part 41812 0 = true := by decide +kernel
theorem at41812p1 : part 41812 1 = true := by decide +kernel
theorem at41812p2 : part 41812 2 = true := by decide +kernel
theorem at41812p3 : part 41812 3 = true := by decide +kernel
theorem tested41812 : Done 41812 41813 := one (join at41812p0 at41812p1 at41812p2 at41812p3)
theorem at41813 : job kept 41813 = true := by decide +kernel
theorem tested41813 : Done 41813 41814 := one at41813
theorem at41814 : job kept 41814 = true := by decide +kernel
theorem tested41814 : Done 41814 41815 := one at41814
theorem at41815 : job kept 41815 = true := by decide +kernel
theorem tested41815 : Done 41815 41816 := one at41815
theorem at41816 : job kept 41816 = true := by decide +kernel
theorem tested41816 : Done 41816 41817 := one at41816
theorem at41817 : job kept 41817 = true := by decide +kernel
theorem tested41817 : Done 41817 41818 := one at41817
theorem at41818 : job kept 41818 = true := by decide +kernel
theorem tested41818 : Done 41818 41819 := one at41818
theorem at41819 : job kept 41819 = true := by decide +kernel
theorem tested41819 : Done 41819 41820 := one at41819
theorem at41820p0 : part 41820 0 = true := by decide +kernel
theorem at41820p1 : part 41820 1 = true := by decide +kernel
theorem at41820p2 : part 41820 2 = true := by decide +kernel
theorem at41820p3 : part 41820 3 = true := by decide +kernel
theorem tested41820 : Done 41820 41821 := one (join at41820p0 at41820p1 at41820p2 at41820p3)
theorem at41821 : job kept 41821 = true := by decide +kernel
theorem tested41821 : Done 41821 41822 := one at41821
theorem at41822 : batch kept 41822 2 = true := by decide +kernel
theorem tested41822 : Done 41822 41824 := lane at41822
theorem at41824p0 : part 41824 0 = true := by decide +kernel
theorem at41824p1 : part 41824 1 = true := by decide +kernel
theorem at41824p2 : part 41824 2 = true := by decide +kernel
theorem at41824p3 : part 41824 3 = true := by decide +kernel
theorem tested41824 : Done 41824 41825 := one (join at41824p0 at41824p1 at41824p2 at41824p3)
theorem at41825 : job kept 41825 = true := by decide +kernel
theorem tested41825 : Done 41825 41826 := one at41825
theorem at41826 : job kept 41826 = true := by decide +kernel
theorem tested41826 : Done 41826 41827 := one at41826
theorem at41827 : job kept 41827 = true := by decide +kernel
theorem tested41827 : Done 41827 41828 := one at41827
theorem at41828 : batch kept 41828 2 = true := by decide +kernel
theorem tested41828 : Done 41828 41830 := lane at41828
theorem at41830 : job kept 41830 = true := by decide +kernel
theorem tested41830 : Done 41830 41831 := one at41830
theorem at41831 : job kept 41831 = true := by decide +kernel
theorem tested41831 : Done 41831 41832 := one at41831
theorem at41832 : job kept 41832 = true := by decide +kernel
theorem tested41832 : Done 41832 41833 := one at41832
theorem at41833p0 : part 41833 0 = true := by decide +kernel
theorem at41833p1 : part 41833 1 = true := by decide +kernel
theorem at41833p2 : part 41833 2 = true := by decide +kernel
theorem at41833p3 : part 41833 3 = true := by decide +kernel
theorem tested41833 : Done 41833 41834 := one (join at41833p0 at41833p1 at41833p2 at41833p3)
theorem at41834 : batch kept 41834 2 = true := by decide +kernel
theorem tested41834 : Done 41834 41836 := lane at41834
theorem at41836p0 : part 41836 0 = true := by decide +kernel
theorem at41836p1 : part 41836 1 = true := by decide +kernel
theorem at41836p2 : part 41836 2 = true := by decide +kernel
theorem at41836p3 : part 41836 3 = true := by decide +kernel
theorem tested41836 : Done 41836 41837 := one (join at41836p0 at41836p1 at41836p2 at41836p3)
theorem at41837 : job kept 41837 = true := by decide +kernel
theorem tested41837 : Done 41837 41838 := one at41837
theorem at41838 : job kept 41838 = true := by decide +kernel
theorem tested41838 : Done 41838 41839 := one at41838
theorem at41839 : job kept 41839 = true := by decide +kernel
theorem tested41839 : Done 41839 41840 := one at41839
theorem at41840 : job kept 41840 = true := by decide +kernel
theorem tested41840 : Done 41840 41841 := one at41840
theorem at41841p0 : part 41841 0 = true := by decide +kernel
theorem at41841p1 : part 41841 1 = true := by decide +kernel
theorem at41841p2 : part 41841 2 = true := by decide +kernel
theorem at41841p3 : part 41841 3 = true := by decide +kernel
theorem tested41841 : Done 41841 41842 := one (join at41841p0 at41841p1 at41841p2 at41841p3)
theorem at41842 : job kept 41842 = true := by decide +kernel
theorem tested41842 : Done 41842 41843 := one at41842
theorem at41843 : job kept 41843 = true := by decide +kernel
theorem tested41843 : Done 41843 41844 := one at41843
theorem at41844 : job kept 41844 = true := by decide +kernel
theorem tested41844 : Done 41844 41845 := one at41844
theorem at41845 : job kept 41845 = true := by decide +kernel
theorem tested41845 : Done 41845 41846 := one at41845
theorem at41846 : batch kept 41846 2 = true := by decide +kernel
theorem tested41846 : Done 41846 41848 := lane at41846
theorem at41848p0 : part 41848 0 = true := by decide +kernel
theorem at41848p1 : part 41848 1 = true := by decide +kernel
theorem at41848p2 : part 41848 2 = true := by decide +kernel
theorem at41848p3 : part 41848 3 = true := by decide +kernel
theorem tested41848 : Done 41848 41849 := one (join at41848p0 at41848p1 at41848p2 at41848p3)
theorem at41849 : job kept 41849 = true := by decide +kernel
theorem tested41849 : Done 41849 41850 := one at41849
theorem at41850 : job kept 41850 = true := by decide +kernel
theorem tested41850 : Done 41850 41851 := one at41850
theorem at41851 : job kept 41851 = true := by decide +kernel
theorem tested41851 : Done 41851 41852 := one at41851
theorem at41852 : batch kept 41852 2 = true := by decide +kernel
theorem tested41852 : Done 41852 41854 := lane at41852
theorem at41854p0 : part 41854 0 = true := by decide +kernel
theorem at41854p1 : part 41854 1 = true := by decide +kernel
theorem at41854p2 : part 41854 2 = true := by decide +kernel
theorem at41854p3 : part 41854 3 = true := by decide +kernel
theorem tested41854 : Done 41854 41855 := one (join at41854p0 at41854p1 at41854p2 at41854p3)
theorem at41855 : job kept 41855 = true := by decide +kernel
theorem tested41855 : Done 41855 41856 := one at41855
theorem at41856 : job kept 41856 = true := by decide +kernel
theorem tested41856 : Done 41856 41857 := one at41856
theorem at41857p0 : part 41857 0 = true := by decide +kernel
theorem at41857p1 : part 41857 1 = true := by decide +kernel
theorem at41857p2 : part 41857 2 = true := by decide +kernel
theorem at41857p3 : part 41857 3 = true := by decide +kernel
theorem tested41857 : Done 41857 41858 := one (join at41857p0 at41857p1 at41857p2 at41857p3)
theorem at41858 : job kept 41858 = true := by decide +kernel
theorem tested41858 : Done 41858 41859 := one at41858
theorem at41859 : job kept 41859 = true := by decide +kernel
theorem tested41859 : Done 41859 41860 := one at41859
theorem at41860p0 : part 41860 0 = true := by decide +kernel
theorem at41860p1 : part 41860 1 = true := by decide +kernel
theorem at41860p2 : part 41860 2 = true := by decide +kernel
theorem at41860p3 : part 41860 3 = true := by decide +kernel
theorem tested41860 : Done 41860 41861 := one (join at41860p0 at41860p1 at41860p2 at41860p3)
theorem at41861 : job kept 41861 = true := by decide +kernel
theorem tested41861 : Done 41861 41862 := one at41861
theorem at41862 : job kept 41862 = true := by decide +kernel
theorem tested41862 : Done 41862 41863 := one at41862
theorem at41863 : job kept 41863 = true := by decide +kernel
theorem tested41863 : Done 41863 41864 := one at41863
theorem at41864 : job kept 41864 = true := by decide +kernel
theorem tested41864 : Done 41864 41865 := one at41864
theorem at41865p0 : part 41865 0 = true := by decide +kernel
theorem at41865p1 : part 41865 1 = true := by decide +kernel
theorem at41865p2 : part 41865 2 = true := by decide +kernel
theorem at41865p3 : part 41865 3 = true := by decide +kernel
theorem tested41865 : Done 41865 41866 := one (join at41865p0 at41865p1 at41865p2 at41865p3)
theorem at41866p0 : part 41866 0 = true := by decide +kernel
theorem at41866p1 : part 41866 1 = true := by decide +kernel
theorem at41866p2 : part 41866 2 = true := by decide +kernel
theorem at41866p3 : part 41866 3 = true := by decide +kernel
theorem tested41866 : Done 41866 41867 := one (join at41866p0 at41866p1 at41866p2 at41866p3)
theorem at41867 : job kept 41867 = true := by decide +kernel
theorem tested41867 : Done 41867 41868 := one at41867
theorem at41868 : job kept 41868 = true := by decide +kernel
theorem tested41868 : Done 41868 41869 := one at41868
theorem at41869 : job kept 41869 = true := by decide +kernel
theorem tested41869 : Done 41869 41870 := one at41869
theorem at41870 : batch kept 41870 2 = true := by decide +kernel
theorem tested41870 : Done 41870 41872 := lane at41870
theorem at41872 : job kept 41872 = true := by decide +kernel
theorem tested41872 : Done 41872 41873 := one at41872
theorem at41873 : job kept 41873 = true := by decide +kernel
theorem tested41873 : Done 41873 41874 := one at41873
theorem at41874 : job kept 41874 = true := by decide +kernel
theorem tested41874 : Done 41874 41875 := one at41874
theorem at41875 : job kept 41875 = true := by decide +kernel
theorem tested41875 : Done 41875 41876 := one at41875
theorem at41876 : job kept 41876 = true := by decide +kernel
theorem tested41876 : Done 41876 41877 := one at41876
theorem at41877 : job kept 41877 = true := by decide +kernel
theorem tested41877 : Done 41877 41878 := one at41877
theorem at41878 : job kept 41878 = true := by decide +kernel
theorem tested41878 : Done 41878 41879 := one at41878
theorem at41879 : job kept 41879 = true := by decide +kernel
theorem tested41879 : Done 41879 41880 := one at41879
theorem at41880 : job kept 41880 = true := by decide +kernel
theorem tested41880 : Done 41880 41881 := one at41880
theorem at41881p0 : part 41881 0 = true := by decide +kernel
theorem at41881p1 : part 41881 1 = true := by decide +kernel
theorem at41881p2 : part 41881 2 = true := by decide +kernel
theorem at41881p3 : part 41881 3 = true := by decide +kernel
theorem tested41881 : Done 41881 41882 := one (join at41881p0 at41881p1 at41881p2 at41881p3)
theorem at41882 : batch kept 41882 2 = true := by decide +kernel
theorem tested41882 : Done 41882 41884 := lane at41882
theorem at41884p0 : part 41884 0 = true := by decide +kernel
theorem at41884p1 : part 41884 1 = true := by decide +kernel
theorem at41884p2 : part 41884 2 = true := by decide +kernel
theorem at41884p3 : part 41884 3 = true := by decide +kernel
theorem tested41884 : Done 41884 41885 := one (join at41884p0 at41884p1 at41884p2 at41884p3)
theorem at41885 : job kept 41885 = true := by decide +kernel
theorem tested41885 : Done 41885 41886 := one at41885
theorem at41886 : job kept 41886 = true := by decide +kernel
theorem tested41886 : Done 41886 41887 := one at41886
theorem at41887 : job kept 41887 = true := by decide +kernel
theorem tested41887 : Done 41887 41888 := one at41887
theorem at41888 : job kept 41888 = true := by decide +kernel
theorem tested41888 : Done 41888 41889 := one at41888
theorem at41889p0 : part 41889 0 = true := by decide +kernel
theorem at41889p1 : part 41889 1 = true := by decide +kernel
theorem at41889p2 : part 41889 2 = true := by decide +kernel
theorem at41889p3 : part 41889 3 = true := by decide +kernel
theorem tested41889 : Done 41889 41890 := one (join at41889p0 at41889p1 at41889p2 at41889p3)
theorem at41890p0 : part 41890 0 = true := by decide +kernel
theorem at41890p1 : part 41890 1 = true := by decide +kernel
theorem at41890p2 : part 41890 2 = true := by decide +kernel
theorem at41890p3 : part 41890 3 = true := by decide +kernel
theorem tested41890 : Done 41890 41891 := one (join at41890p0 at41890p1 at41890p2 at41890p3)
theorem at41891 : job kept 41891 = true := by decide +kernel
theorem tested41891 : Done 41891 41892 := one at41891
theorem at41892 : job kept 41892 = true := by decide +kernel
theorem tested41892 : Done 41892 41893 := one at41892
theorem at41893 : job kept 41893 = true := by decide +kernel
theorem tested41893 : Done 41893 41894 := one at41893
theorem at41894 : batch kept 41894 2 = true := by decide +kernel
theorem tested41894 : Done 41894 41896 := lane at41894
theorem at41896p0 : part 41896 0 = true := by decide +kernel
theorem at41896p1 : part 41896 1 = true := by decide +kernel
theorem at41896p2 : part 41896 2 = true := by decide +kernel
theorem at41896p3 : part 41896 3 = true := by decide +kernel
theorem tested41896 : Done 41896 41897 := one (join at41896p0 at41896p1 at41896p2 at41896p3)
theorem at41897 : job kept 41897 = true := by decide +kernel
theorem tested41897 : Done 41897 41898 := one at41897
theorem at41898 : job kept 41898 = true := by decide +kernel
theorem tested41898 : Done 41898 41899 := one at41898
theorem at41899 : job kept 41899 = true := by decide +kernel
theorem tested41899 : Done 41899 41900 := one at41899
theorem at41900 : job kept 41900 = true := by decide +kernel
theorem tested41900 : Done 41900 41901 := one at41900
theorem at41901 : job kept 41901 = true := by decide +kernel
theorem tested41901 : Done 41901 41902 := one at41901
theorem at41902 : job kept 41902 = true := by decide +kernel
theorem tested41902 : Done 41902 41903 := one at41902
theorem at41903 : job kept 41903 = true := by decide +kernel
theorem tested41903 : Done 41903 41904 := one at41903
theorem at41904p0 : part 41904 0 = true := by decide +kernel
theorem at41904p1 : part 41904 1 = true := by decide +kernel
theorem at41904p2 : part 41904 2 = true := by decide +kernel
theorem at41904p3 : part 41904 3 = true := by decide +kernel
theorem tested41904 : Done 41904 41905 := one (join at41904p0 at41904p1 at41904p2 at41904p3)
theorem at41905p0 : part 41905 0 = true := by decide +kernel
theorem at41905p1 : part 41905 1 = true := by decide +kernel
theorem at41905p2 : part 41905 2 = true := by decide +kernel
theorem at41905p3 : part 41905 3 = true := by decide +kernel
theorem tested41905 : Done 41905 41906 := one (join at41905p0 at41905p1 at41905p2 at41905p3)
theorem at41906 : batch kept 41906 2 = true := by decide +kernel
theorem tested41906 : Done 41906 41908 := lane at41906
theorem at41908p0 : part 41908 0 = true := by decide +kernel
theorem at41908p1 : part 41908 1 = true := by decide +kernel
theorem at41908p2 : part 41908 2 = true := by decide +kernel
theorem at41908p3 : part 41908 3 = true := by decide +kernel
theorem tested41908 : Done 41908 41909 := one (join at41908p0 at41908p1 at41908p2 at41908p3)
theorem at41909 : job kept 41909 = true := by decide +kernel
theorem tested41909 : Done 41909 41910 := one at41909
theorem at41910 : job kept 41910 = true := by decide +kernel
theorem tested41910 : Done 41910 41911 := one at41910
theorem at41911 : job kept 41911 = true := by decide +kernel
theorem tested41911 : Done 41911 41912 := one at41911
theorem at41912 : job kept 41912 = true := by decide +kernel
theorem tested41912 : Done 41912 41913 := one at41912
theorem at41913 : job kept 41913 = true := by decide +kernel
theorem tested41913 : Done 41913 41914 := one at41913
theorem at41914 : job kept 41914 = true := by decide +kernel
theorem tested41914 : Done 41914 41915 := one at41914
theorem at41915 : job kept 41915 = true := by decide +kernel
theorem tested41915 : Done 41915 41916 := one at41915
theorem at41916 : job kept 41916 = true := by decide +kernel
theorem tested41916 : Done 41916 41917 := one at41916
theorem at41917 : job kept 41917 = true := by decide +kernel
theorem tested41917 : Done 41917 41918 := one at41917
theorem at41918 : batch kept 41918 2 = true := by decide +kernel
theorem tested41918 : Done 41918 41920 := lane at41918
theorem at41920p0 : part 41920 0 = true := by decide +kernel
theorem at41920p1 : part 41920 1 = true := by decide +kernel
theorem at41920p2 : part 41920 2 = true := by decide +kernel
theorem at41920p3 : part 41920 3 = true := by decide +kernel
theorem tested41920 : Done 41920 41921 := one (join at41920p0 at41920p1 at41920p2 at41920p3)
theorem at41921 : job kept 41921 = true := by decide +kernel
theorem tested41921 : Done 41921 41922 := one at41921
theorem at41922 : job kept 41922 = true := by decide +kernel
theorem tested41922 : Done 41922 41923 := one at41922
theorem at41923 : job kept 41923 = true := by decide +kernel
theorem tested41923 : Done 41923 41924 := one at41923
theorem at41924 : job kept 41924 = true := by decide +kernel
theorem tested41924 : Done 41924 41925 := one at41924
theorem at41925 : job kept 41925 = true := by decide +kernel
theorem tested41925 : Done 41925 41926 := one at41925
theorem at41926 : job kept 41926 = true := by decide +kernel
theorem tested41926 : Done 41926 41927 := one at41926
theorem at41927 : job kept 41927 = true := by decide +kernel
theorem tested41927 : Done 41927 41928 := one at41927
theorem at41928 : job kept 41928 = true := by decide +kernel
theorem tested41928 : Done 41928 41929 := one at41928
theorem at41929p0 : part 41929 0 = true := by decide +kernel
theorem at41929p1 : part 41929 1 = true := by decide +kernel
theorem at41929p2 : part 41929 2 = true := by decide +kernel
theorem at41929p3 : part 41929 3 = true := by decide +kernel
theorem tested41929 : Done 41929 41930 := one (join at41929p0 at41929p1 at41929p2 at41929p3)
theorem at41930 : job kept 41930 = true := by decide +kernel
theorem tested41930 : Done 41930 41931 := one at41930
theorem at41931 : job kept 41931 = true := by decide +kernel
theorem tested41931 : Done 41931 41932 := one at41931
theorem at41932p0 : part 41932 0 = true := by decide +kernel
theorem at41932p1 : part 41932 1 = true := by decide +kernel
theorem at41932p2 : part 41932 2 = true := by decide +kernel
theorem at41932p3 : part 41932 3 = true := by decide +kernel
theorem tested41932 : Done 41932 41933 := one (join at41932p0 at41932p1 at41932p2 at41932p3)
theorem at41933 : job kept 41933 = true := by decide +kernel
theorem tested41933 : Done 41933 41934 := one at41933
theorem at41934 : job kept 41934 = true := by decide +kernel
theorem tested41934 : Done 41934 41935 := one at41934
theorem at41935 : job kept 41935 = true := by decide +kernel
theorem tested41935 : Done 41935 41936 := one at41935
theorem at41936 : job kept 41936 = true := by decide +kernel
theorem tested41936 : Done 41936 41937 := one at41936
theorem at41937 : job kept 41937 = true := by decide +kernel
theorem tested41937 : Done 41937 41938 := one at41937
theorem at41938 : job kept 41938 = true := by decide +kernel
theorem tested41938 : Done 41938 41939 := one at41938
theorem at41939 : job kept 41939 = true := by decide +kernel
theorem tested41939 : Done 41939 41940 := one at41939
theorem at41940 : job kept 41940 = true := by decide +kernel
theorem tested41940 : Done 41940 41941 := one at41940
theorem at41941 : job kept 41941 = true := by decide +kernel
theorem tested41941 : Done 41941 41942 := one at41941
theorem at41942 : batch kept 41942 2 = true := by decide +kernel
theorem tested41942 : Done 41942 41944 := lane at41942
theorem at41944p0 : part 41944 0 = true := by decide +kernel
theorem at41944p1 : part 41944 1 = true := by decide +kernel
theorem at41944p2 : part 41944 2 = true := by decide +kernel
theorem at41944p3 : part 41944 3 = true := by decide +kernel
theorem tested41944 : Done 41944 41945 := one (join at41944p0 at41944p1 at41944p2 at41944p3)
theorem at41945 : job kept 41945 = true := by decide +kernel
theorem tested41945 : Done 41945 41946 := one at41945
theorem at41946p0 : part 41946 0 = true := by decide +kernel
theorem at41946p1 : part 41946 1 = true := by decide +kernel
theorem at41946p2 : part 41946 2 = true := by decide +kernel
theorem at41946p3 : part 41946 3 = true := by decide +kernel
theorem tested41946 : Done 41946 41947 := one (join at41946p0 at41946p1 at41946p2 at41946p3)
theorem at41947 : batch kept 41947 2 = true := by decide +kernel
theorem tested41947 : Done 41947 41949 := lane at41947
theorem at41949 : job kept 41949 = true := by decide +kernel
theorem tested41949 : Done 41949 41950 := one at41949
theorem at41950p0 : part 41950 0 = true := by decide +kernel
theorem at41950p1 : part 41950 1 = true := by decide +kernel
theorem at41950p2 : part 41950 2 = true := by decide +kernel
theorem at41950p3 : part 41950 3 = true := by decide +kernel
theorem tested41950 : Done 41950 41951 := one (join at41950p0 at41950p1 at41950p2 at41950p3)
theorem at41951 : job kept 41951 = true := by decide +kernel
theorem tested41951 : Done 41951 41952 := one at41951
theorem at41952 : job kept 41952 = true := by decide +kernel
theorem tested41952 : Done 41952 41953 := one at41952
theorem at41953p0 : part 41953 0 = true := by decide +kernel
theorem at41953p1 : part 41953 1 = true := by decide +kernel
theorem at41953p2 : part 41953 2 = true := by decide +kernel
theorem at41953p3 : part 41953 3 = true := by decide +kernel
theorem tested41953 : Done 41953 41954 := one (join at41953p0 at41953p1 at41953p2 at41953p3)
theorem at41954 : batch kept 41954 2 = true := by decide +kernel
theorem tested41954 : Done 41954 41956 := lane at41954
theorem at41956p0 : part 41956 0 = true := by decide +kernel
theorem at41956p1 : part 41956 1 = true := by decide +kernel
theorem at41956p2 : part 41956 2 = true := by decide +kernel
theorem at41956p3 : part 41956 3 = true := by decide +kernel
theorem tested41956 : Done 41956 41957 := one (join at41956p0 at41956p1 at41956p2 at41956p3)
theorem at41957 : batch kept 41957 2 = true := by decide +kernel
theorem tested41957 : Done 41957 41959 := lane at41957
theorem at41959 : job kept 41959 = true := by decide +kernel
theorem tested41959 : Done 41959 41960 := one at41959
theorem at41960 : job kept 41960 = true := by decide +kernel
theorem tested41960 : Done 41960 41961 := one at41960
theorem at41961p0 : part 41961 0 = true := by decide +kernel
theorem at41961p1 : part 41961 1 = true := by decide +kernel
theorem at41961p2 : part 41961 2 = true := by decide +kernel
theorem at41961p3 : part 41961 3 = true := by decide +kernel
theorem tested41961 : Done 41961 41962 := one (join at41961p0 at41961p1 at41961p2 at41961p3)
theorem at41962 : job kept 41962 = true := by decide +kernel
theorem tested41962 : Done 41962 41963 := one at41962
theorem at41963 : job kept 41963 = true := by decide +kernel
theorem tested41963 : Done 41963 41964 := one at41963
theorem at41964p0 : part 41964 0 = true := by decide +kernel
theorem at41964p1 : part 41964 1 = true := by decide +kernel
theorem at41964p2 : part 41964 2 = true := by decide +kernel
theorem at41964p3 : part 41964 3 = true := by decide +kernel
theorem tested41964 : Done 41964 41965 := one (join at41964p0 at41964p1 at41964p2 at41964p3)
theorem at41965 : job kept 41965 = true := by decide +kernel
theorem tested41965 : Done 41965 41966 := one at41965
theorem at41966 : job kept 41966 = true := by decide +kernel
theorem tested41966 : Done 41966 41967 := one at41966
theorem at41967 : job kept 41967 = true := by decide +kernel
theorem tested41967 : Done 41967 41968 := one at41967
theorem at41968 : job kept 41968 = true := by decide +kernel
theorem tested41968 : Done 41968 41969 := one at41968
theorem at41969 : job kept 41969 = true := by decide +kernel
theorem tested41969 : Done 41969 41970 := one at41969
theorem at41970 : job kept 41970 = true := by decide +kernel
theorem tested41970 : Done 41970 41971 := one at41970
theorem at41971 : job kept 41971 = true := by decide +kernel
theorem tested41971 : Done 41971 41972 := one at41971
theorem at41972 : batch kept 41972 2 = true := by decide +kernel
theorem tested41972 : Done 41972 41974 := lane at41972
theorem at41974p0 : part 41974 0 = true := by decide +kernel
theorem at41974p1 : part 41974 1 = true := by decide +kernel
theorem at41974p2 : part 41974 2 = true := by decide +kernel
theorem at41974p3 : part 41974 3 = true := by decide +kernel
theorem tested41974 : Done 41974 41975 := one (join at41974p0 at41974p1 at41974p2 at41974p3)
theorem at41975 : job kept 41975 = true := by decide +kernel
theorem tested41975 : Done 41975 41976 := one at41975
theorem at41976 : job kept 41976 = true := by decide +kernel
theorem tested41976 : Done 41976 41977 := one at41976
theorem at41977p0 : part 41977 0 = true := by decide +kernel
theorem at41977p1 : part 41977 1 = true := by decide +kernel
theorem at41977p2 : part 41977 2 = true := by decide +kernel
theorem at41977p3 : part 41977 3 = true := by decide +kernel
theorem tested41977 : Done 41977 41978 := one (join at41977p0 at41977p1 at41977p2 at41977p3)
theorem at41978 : batch kept 41978 2 = true := by decide +kernel
theorem tested41978 : Done 41978 41980 := lane at41978
theorem at41980p0 : part 41980 0 = true := by decide +kernel
theorem at41980p1 : part 41980 1 = true := by decide +kernel
theorem at41980p2 : part 41980 2 = true := by decide +kernel
theorem at41980p3 : part 41980 3 = true := by decide +kernel
theorem tested41980 : Done 41980 41981 := one (join at41980p0 at41980p1 at41980p2 at41980p3)
theorem at41981 : batch kept 41981 2 = true := by decide +kernel
theorem tested41981 : Done 41981 41983 := lane at41981
theorem at41983 : job kept 41983 = true := by decide +kernel
theorem tested41983 : Done 41983 41984 := one at41983
theorem at41984 : job kept 41984 = true := by decide +kernel
theorem tested41984 : Done 41984 41985 := one at41984
theorem at41985p0 : part 41985 0 = true := by decide +kernel
theorem at41985p1 : part 41985 1 = true := by decide +kernel
theorem at41985p2 : part 41985 2 = true := by decide +kernel
theorem at41985p3 : part 41985 3 = true := by decide +kernel
theorem tested41985 : Done 41985 41986 := one (join at41985p0 at41985p1 at41985p2 at41985p3)
theorem at41986 : job kept 41986 = true := by decide +kernel
theorem tested41986 : Done 41986 41987 := one at41986
theorem at41987 : job kept 41987 = true := by decide +kernel
theorem tested41987 : Done 41987 41988 := one at41987
theorem at41988 : job kept 41988 = true := by decide +kernel
theorem tested41988 : Done 41988 41989 := one at41988
theorem at41989 : job kept 41989 = true := by decide +kernel
theorem tested41989 : Done 41989 41990 := one at41989
theorem at41990 : batch kept 41990 2 = true := by decide +kernel
theorem tested41990 : Done 41990 41992 := lane at41990
theorem at41992p0 : part 41992 0 = true := by decide +kernel
theorem at41992p1 : part 41992 1 = true := by decide +kernel
theorem at41992p2 : part 41992 2 = true := by decide +kernel
theorem at41992p3 : part 41992 3 = true := by decide +kernel
theorem tested41992 : Done 41992 41993 := one (join at41992p0 at41992p1 at41992p2 at41992p3)
theorem at41993 : job kept 41993 = true := by decide +kernel
theorem tested41993 : Done 41993 41994 := one at41993
theorem at41994 : job kept 41994 = true := by decide +kernel
theorem tested41994 : Done 41994 41995 := one at41994
theorem at41995 : job kept 41995 = true := by decide +kernel
theorem tested41995 : Done 41995 41996 := one at41995
theorem at41996 : batch kept 41996 2 = true := by decide +kernel
theorem tested41996 : Done 41996 41998 := lane at41996
theorem at41998 : job kept 41998 = true := by decide +kernel
theorem tested41998 : Done 41998 41999 := one at41998
theorem at41999 : job kept 41999 = true := by decide +kernel
theorem tested41999 : Done 41999 42000 := one at41999
theorem at42000 : job kept 42000 = true := by decide +kernel
theorem tested42000 : Done 42000 42001 := one at42000
theorem at42001p0 : part 42001 0 = true := by decide +kernel
theorem at42001p1 : part 42001 1 = true := by decide +kernel
theorem at42001p2 : part 42001 2 = true := by decide +kernel
theorem at42001p3 : part 42001 3 = true := by decide +kernel
theorem tested42001 : Done 42001 42002 := one (join at42001p0 at42001p1 at42001p2 at42001p3)

theorem page41801 : Done 41801 42002 :=
  (pair (pair (pair (pair (pair (pair (pair tested41801 tested41802) (pair tested41803 (pair tested41804 tested41805))) (pair (pair tested41806 (pair tested41807 tested41809)) (pair tested41810 (pair tested41811 tested41812)))) (pair (pair (pair tested41813 tested41814) (pair tested41815 (pair tested41816 tested41817))) (pair (pair tested41818 (pair tested41819 tested41820)) (pair tested41821 (pair tested41822 tested41824))))) (pair (pair (pair (pair tested41825 tested41826) (pair tested41827 (pair tested41828 tested41830))) (pair (pair tested41831 (pair tested41832 tested41833)) (pair tested41834 (pair tested41836 tested41837)))) (pair (pair (pair tested41838 (pair tested41839 tested41840)) (pair tested41841 (pair tested41842 tested41843))) (pair (pair tested41844 (pair tested41845 tested41846)) (pair tested41848 (pair tested41849 tested41850)))))) (pair (pair (pair (pair (pair tested41851 tested41852) (pair tested41854 (pair tested41855 tested41856))) (pair (pair tested41857 (pair tested41858 tested41859)) (pair tested41860 (pair tested41861 tested41862)))) (pair (pair (pair tested41863 tested41864) (pair tested41865 (pair tested41866 tested41867))) (pair (pair tested41868 (pair tested41869 tested41870)) (pair tested41872 (pair tested41873 tested41874))))) (pair (pair (pair (pair tested41875 tested41876) (pair tested41877 (pair tested41878 tested41879))) (pair (pair tested41880 (pair tested41881 tested41882)) (pair tested41884 (pair tested41885 tested41886)))) (pair (pair (pair tested41887 (pair tested41888 tested41889)) (pair tested41890 (pair tested41891 tested41892))) (pair (pair tested41893 (pair tested41894 tested41896)) (pair tested41897 (pair tested41898 tested41899))))))) (pair (pair (pair (pair (pair (pair tested41900 tested41901) (pair tested41902 (pair tested41903 tested41904))) (pair (pair tested41905 (pair tested41906 tested41908)) (pair tested41909 (pair tested41910 tested41911)))) (pair (pair (pair tested41912 tested41913) (pair tested41914 (pair tested41915 tested41916))) (pair (pair tested41917 (pair tested41918 tested41920)) (pair tested41921 (pair tested41922 tested41923))))) (pair (pair (pair (pair tested41924 tested41925) (pair tested41926 (pair tested41927 tested41928))) (pair (pair tested41929 (pair tested41930 tested41931)) (pair tested41932 (pair tested41933 tested41934)))) (pair (pair (pair tested41935 (pair tested41936 tested41937)) (pair tested41938 (pair tested41939 tested41940))) (pair (pair tested41941 (pair tested41942 tested41944)) (pair tested41945 (pair tested41946 tested41947)))))) (pair (pair (pair (pair (pair tested41949 tested41950) (pair tested41951 (pair tested41952 tested41953))) (pair (pair tested41954 (pair tested41956 tested41957)) (pair tested41959 (pair tested41960 tested41961)))) (pair (pair (pair tested41962 (pair tested41963 tested41964)) (pair tested41965 (pair tested41966 tested41967))) (pair (pair tested41968 (pair tested41969 tested41970)) (pair tested41971 (pair tested41972 tested41974))))) (pair (pair (pair (pair tested41975 tested41976) (pair tested41977 (pair tested41978 tested41980))) (pair (pair tested41981 (pair tested41983 tested41984)) (pair tested41985 (pair tested41986 tested41987)))) (pair (pair (pair tested41988 (pair tested41989 tested41990)) (pair tested41992 (pair tested41993 tested41994))) (pair (pair tested41995 (pair tested41996 tested41998)) (pair tested41999 (pair tested42000 tested42001))))))))

end A366724.Junco
#print axioms A366724.Junco.page41801
