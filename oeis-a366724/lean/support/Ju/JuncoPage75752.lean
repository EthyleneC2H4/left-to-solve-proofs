import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at75752 : job kept 75752 = true := by decide +kernel
theorem tested75752 : Done 75752 75753 := one at75752
theorem at75753 : job kept 75753 = true := by decide +kernel
theorem tested75753 : Done 75753 75754 := one at75753
theorem at75754 : job kept 75754 = true := by decide +kernel
theorem tested75754 : Done 75754 75755 := one at75754
theorem at75755 : job kept 75755 = true := by decide +kernel
theorem tested75755 : Done 75755 75756 := one at75755
theorem at75756 : job kept 75756 = true := by decide +kernel
theorem tested75756 : Done 75756 75757 := one at75756
theorem at75757 : batch kept 75757 3 = true := by decide +kernel
theorem tested75757 : Done 75757 75760 := lane at75757
theorem at75760p0 : part 75760 0 = true := by decide +kernel
theorem at75760p1 : part 75760 1 = true := by decide +kernel
theorem at75760p2 : part 75760 2 = true := by decide +kernel
theorem at75760p3 : part 75760 3 = true := by decide +kernel
theorem tested75760 : Done 75760 75761 := one (join at75760p0 at75760p1 at75760p2 at75760p3)
theorem at75761 : batch kept 75761 2 = true := by decide +kernel
theorem tested75761 : Done 75761 75763 := lane at75761
theorem at75763 : batch kept 75763 2 = true := by decide +kernel
theorem tested75763 : Done 75763 75765 := lane at75763
theorem at75765 : job kept 75765 = true := by decide +kernel
theorem tested75765 : Done 75765 75766 := one at75765
theorem at75766 : job kept 75766 = true := by decide +kernel
theorem tested75766 : Done 75766 75767 := one at75766
theorem at75767 : batch kept 75767 2 = true := by decide +kernel
theorem tested75767 : Done 75767 75769 := lane at75767
theorem at75769p0 : part 75769 0 = true := by decide +kernel
theorem at75769p1 : part 75769 1 = true := by decide +kernel
theorem at75769p2 : part 75769 2 = true := by decide +kernel
theorem at75769p3 : part 75769 3 = true := by decide +kernel
theorem tested75769 : Done 75769 75770 := one (join at75769p0 at75769p1 at75769p2 at75769p3)
theorem at75770 : batch kept 75770 2 = true := by decide +kernel
theorem tested75770 : Done 75770 75772 := lane at75770
theorem at75772 : batch kept 75772 2 = true := by decide +kernel
theorem tested75772 : Done 75772 75774 := lane at75772
theorem at75774 : job kept 75774 = true := by decide +kernel
theorem tested75774 : Done 75774 75775 := one at75774
theorem at75775 : batch kept 75775 2 = true := by decide +kernel
theorem tested75775 : Done 75775 75777 := lane at75775
theorem at75777 : job kept 75777 = true := by decide +kernel
theorem tested75777 : Done 75777 75778 := one at75777
theorem at75778 : batch kept 75778 2 = true := by decide +kernel
theorem tested75778 : Done 75778 75780 := lane at75778
theorem at75780 : job kept 75780 = true := by decide +kernel
theorem tested75780 : Done 75780 75781 := one at75780
theorem at75781 : job kept 75781 = true := by decide +kernel
theorem tested75781 : Done 75781 75782 := one at75781
theorem at75782 : batch kept 75782 2 = true := by decide +kernel
theorem tested75782 : Done 75782 75784 := lane at75782
theorem at75784p0 : part 75784 0 = true := by decide +kernel
theorem at75784p1 : part 75784 1 = true := by decide +kernel
theorem at75784p2 : part 75784 2 = true := by decide +kernel
theorem at75784p3 : part 75784 3 = true := by decide +kernel
theorem tested75784 : Done 75784 75785 := one (join at75784p0 at75784p1 at75784p2 at75784p3)
theorem at75785 : job kept 75785 = true := by decide +kernel
theorem tested75785 : Done 75785 75786 := one at75785
theorem at75786 : job kept 75786 = true := by decide +kernel
theorem tested75786 : Done 75786 75787 := one at75786
theorem at75787 : batch kept 75787 3 = true := by decide +kernel
theorem tested75787 : Done 75787 75790 := lane at75787
theorem at75790 : job kept 75790 = true := by decide +kernel
theorem tested75790 : Done 75790 75791 := one at75790
theorem at75791 : batch kept 75791 2 = true := by decide +kernel
theorem tested75791 : Done 75791 75793 := lane at75791
theorem at75793 : job kept 75793 = true := by decide +kernel
theorem tested75793 : Done 75793 75794 := one at75793
theorem at75794 : batch kept 75794 2 = true := by decide +kernel
theorem tested75794 : Done 75794 75796 := lane at75794
theorem at75796 : job kept 75796 = true := by decide +kernel
theorem tested75796 : Done 75796 75797 := one at75796
theorem at75797 : batch kept 75797 2 = true := by decide +kernel
theorem tested75797 : Done 75797 75799 := lane at75797
theorem at75799 : batch kept 75799 2 = true := by decide +kernel
theorem tested75799 : Done 75799 75801 := lane at75799
theorem at75801 : job kept 75801 = true := by decide +kernel
theorem tested75801 : Done 75801 75802 := one at75801
theorem at75802 : batch kept 75802 2 = true := by decide +kernel
theorem tested75802 : Done 75802 75804 := lane at75802
theorem at75804 : job kept 75804 = true := by decide +kernel
theorem tested75804 : Done 75804 75805 := one at75804
theorem at75805 : batch kept 75805 2 = true := by decide +kernel
theorem tested75805 : Done 75805 75807 := lane at75805
theorem at75807 : batch kept 75807 2 = true := by decide +kernel
theorem tested75807 : Done 75807 75809 := lane at75807
theorem at75809 : job kept 75809 = true := by decide +kernel
theorem tested75809 : Done 75809 75810 := one at75809
theorem at75810 : job kept 75810 = true := by decide +kernel
theorem tested75810 : Done 75810 75811 := one at75810
theorem at75811 : job kept 75811 = true := by decide +kernel
theorem tested75811 : Done 75811 75812 := one at75811
theorem at75812 : batch kept 75812 2 = true := by decide +kernel
theorem tested75812 : Done 75812 75814 := lane at75812
theorem at75814 : job kept 75814 = true := by decide +kernel
theorem tested75814 : Done 75814 75815 := one at75814
theorem at75815 : job kept 75815 = true := by decide +kernel
theorem tested75815 : Done 75815 75816 := one at75815
theorem at75816 : job kept 75816 = true := by decide +kernel
theorem tested75816 : Done 75816 75817 := one at75816
theorem at75817 : job kept 75817 = true := by decide +kernel
theorem tested75817 : Done 75817 75818 := one at75817
theorem at75818 : batch kept 75818 2 = true := by decide +kernel
theorem tested75818 : Done 75818 75820 := lane at75818
theorem at75820 : job kept 75820 = true := by decide +kernel
theorem tested75820 : Done 75820 75821 := one at75820
theorem at75821 : batch kept 75821 3 = true := by decide +kernel
theorem tested75821 : Done 75821 75824 := lane at75821
theorem at75824 : job kept 75824 = true := by decide +kernel
theorem tested75824 : Done 75824 75825 := one at75824
theorem at75825 : job kept 75825 = true := by decide +kernel
theorem tested75825 : Done 75825 75826 := one at75825
theorem at75826 : job kept 75826 = true := by decide +kernel
theorem tested75826 : Done 75826 75827 := one at75826
theorem at75827 : batch kept 75827 2 = true := by decide +kernel
theorem tested75827 : Done 75827 75829 := lane at75827
theorem at75829 : batch kept 75829 2 = true := by decide +kernel
theorem tested75829 : Done 75829 75831 := lane at75829
theorem at75831 : job kept 75831 = true := by decide +kernel
theorem tested75831 : Done 75831 75832 := one at75831
theorem at75832 : job kept 75832 = true := by decide +kernel
theorem tested75832 : Done 75832 75833 := one at75832
theorem at75833 : batch kept 75833 2 = true := by decide +kernel
theorem tested75833 : Done 75833 75835 := lane at75833
theorem at75835 : batch kept 75835 3 = true := by decide +kernel
theorem tested75835 : Done 75835 75838 := lane at75835
theorem at75838 : batch kept 75838 2 = true := by decide +kernel
theorem tested75838 : Done 75838 75840 := lane at75838
theorem at75840 : job kept 75840 = true := by decide +kernel
theorem tested75840 : Done 75840 75841 := one at75840
theorem at75841p0 : part 75841 0 = true := by decide +kernel
theorem at75841p1 : part 75841 1 = true := by decide +kernel
theorem at75841p2 : part 75841 2 = true := by decide +kernel
theorem at75841p3 : part 75841 3 = true := by decide +kernel
theorem tested75841 : Done 75841 75842 := one (join at75841p0 at75841p1 at75841p2 at75841p3)
theorem at75842 : batch kept 75842 2 = true := by decide +kernel
theorem tested75842 : Done 75842 75844 := lane at75842
theorem at75844p0 : part 75844 0 = true := by decide +kernel
theorem at75844p1 : part 75844 1 = true := by decide +kernel
theorem at75844p2 : part 75844 2 = true := by decide +kernel
theorem at75844p3 : part 75844 3 = true := by decide +kernel
theorem tested75844 : Done 75844 75845 := one (join at75844p0 at75844p1 at75844p2 at75844p3)
theorem at75845 : job kept 75845 = true := by decide +kernel
theorem tested75845 : Done 75845 75846 := one at75845
theorem at75846 : job kept 75846 = true := by decide +kernel
theorem tested75846 : Done 75846 75847 := one at75846
theorem at75847 : batch kept 75847 2 = true := by decide +kernel
theorem tested75847 : Done 75847 75849 := lane at75847
theorem at75849 : job kept 75849 = true := by decide +kernel
theorem tested75849 : Done 75849 75850 := one at75849
theorem at75850 : job kept 75850 = true := by decide +kernel
theorem tested75850 : Done 75850 75851 := one at75850
theorem at75851 : batch kept 75851 2 = true := by decide +kernel
theorem tested75851 : Done 75851 75853 := lane at75851
theorem at75853 : batch kept 75853 3 = true := by decide +kernel
theorem tested75853 : Done 75853 75856 := lane at75853
theorem at75856 : job kept 75856 = true := by decide +kernel
theorem tested75856 : Done 75856 75857 := one at75856
theorem at75857 : batch kept 75857 2 = true := by decide +kernel
theorem tested75857 : Done 75857 75859 := lane at75857
theorem at75859 : batch kept 75859 2 = true := by decide +kernel
theorem tested75859 : Done 75859 75861 := lane at75859
theorem at75861 : job kept 75861 = true := by decide +kernel
theorem tested75861 : Done 75861 75862 := one at75861
theorem at75862 : batch kept 75862 2 = true := by decide +kernel
theorem tested75862 : Done 75862 75864 := lane at75862
theorem at75864 : job kept 75864 = true := by decide +kernel
theorem tested75864 : Done 75864 75865 := one at75864
theorem at75865p0 : part 75865 0 = true := by decide +kernel
theorem at75865p1 : part 75865 1 = true := by decide +kernel
theorem at75865p2 : part 75865 2 = true := by decide +kernel
theorem at75865p3 : part 75865 3 = true := by decide +kernel
theorem tested75865 : Done 75865 75866 := one (join at75865p0 at75865p1 at75865p2 at75865p3)
theorem at75866 : batch kept 75866 2 = true := by decide +kernel
theorem tested75866 : Done 75866 75868 := lane at75866
theorem at75868 : job kept 75868 = true := by decide +kernel
theorem tested75868 : Done 75868 75869 := one at75868
theorem at75869 : batch kept 75869 2 = true := by decide +kernel
theorem tested75869 : Done 75869 75871 := lane at75869
theorem at75871 : batch kept 75871 2 = true := by decide +kernel
theorem tested75871 : Done 75871 75873 := lane at75871
theorem at75873 : job kept 75873 = true := by decide +kernel
theorem tested75873 : Done 75873 75874 := one at75873
theorem at75874 : job kept 75874 = true := by decide +kernel
theorem tested75874 : Done 75874 75875 := one at75874
theorem at75875 : job kept 75875 = true := by decide +kernel
theorem tested75875 : Done 75875 75876 := one at75875
theorem at75876 : job kept 75876 = true := by decide +kernel
theorem tested75876 : Done 75876 75877 := one at75876
theorem at75877 : batch kept 75877 3 = true := by decide +kernel
theorem tested75877 : Done 75877 75880 := lane at75877
theorem at75880 : job kept 75880 = true := by decide +kernel
theorem tested75880 : Done 75880 75881 := one at75880
theorem at75881 : job kept 75881 = true := by decide +kernel
theorem tested75881 : Done 75881 75882 := one at75881
theorem at75882 : batch kept 75882 2 = true := by decide +kernel
theorem tested75882 : Done 75882 75884 := lane at75882
theorem at75884 : batch kept 75884 2 = true := by decide +kernel
theorem tested75884 : Done 75884 75886 := lane at75884
theorem at75886 : job kept 75886 = true := by decide +kernel
theorem tested75886 : Done 75886 75887 := one at75886
theorem at75887 : batch kept 75887 2 = true := by decide +kernel
theorem tested75887 : Done 75887 75889 := lane at75887
theorem at75889p0 : part 75889 0 = true := by decide +kernel
theorem at75889p1 : part 75889 1 = true := by decide +kernel
theorem at75889p2 : part 75889 2 = true := by decide +kernel
theorem at75889p3 : part 75889 3 = true := by decide +kernel
theorem tested75889 : Done 75889 75890 := one (join at75889p0 at75889p1 at75889p2 at75889p3)
theorem at75890 : batch kept 75890 2 = true := by decide +kernel
theorem tested75890 : Done 75890 75892 := lane at75890
theorem at75892 : job kept 75892 = true := by decide +kernel
theorem tested75892 : Done 75892 75893 := one at75892
theorem at75893 : batch kept 75893 2 = true := by decide +kernel
theorem tested75893 : Done 75893 75895 := lane at75893
theorem at75895 : job kept 75895 = true := by decide +kernel
theorem tested75895 : Done 75895 75896 := one at75895
theorem at75896 : job kept 75896 = true := by decide +kernel
theorem tested75896 : Done 75896 75897 := one at75896
theorem at75897 : job kept 75897 = true := by decide +kernel
theorem tested75897 : Done 75897 75898 := one at75897
theorem at75898 : batch kept 75898 2 = true := by decide +kernel
theorem tested75898 : Done 75898 75900 := lane at75898
theorem at75900 : job kept 75900 = true := by decide +kernel
theorem tested75900 : Done 75900 75901 := one at75900
theorem at75901 : batch kept 75901 2 = true := by decide +kernel
theorem tested75901 : Done 75901 75903 := lane at75901
theorem at75903 : job kept 75903 = true := by decide +kernel
theorem tested75903 : Done 75903 75904 := one at75903
theorem at75904 : job kept 75904 = true := by decide +kernel
theorem tested75904 : Done 75904 75905 := one at75904
theorem at75905 : batch kept 75905 2 = true := by decide +kernel
theorem tested75905 : Done 75905 75907 := lane at75905
theorem at75907 : batch kept 75907 2 = true := by decide +kernel
theorem tested75907 : Done 75907 75909 := lane at75907
theorem at75909 : job kept 75909 = true := by decide +kernel
theorem tested75909 : Done 75909 75910 := one at75909
theorem at75910 : job kept 75910 = true := by decide +kernel
theorem tested75910 : Done 75910 75911 := one at75910
theorem at75911 : batch kept 75911 2 = true := by decide +kernel
theorem tested75911 : Done 75911 75913 := lane at75911
theorem at75913 : job kept 75913 = true := by decide +kernel
theorem tested75913 : Done 75913 75914 := one at75913
theorem at75914 : batch kept 75914 2 = true := by decide +kernel
theorem tested75914 : Done 75914 75916 := lane at75914
theorem at75916p0 : part 75916 0 = true := by decide +kernel
theorem at75916p1 : part 75916 1 = true := by decide +kernel
theorem at75916p2 : part 75916 2 = true := by decide +kernel
theorem at75916p3 : part 75916 3 = true := by decide +kernel
theorem tested75916 : Done 75916 75917 := one (join at75916p0 at75916p1 at75916p2 at75916p3)
theorem at75917 : batch kept 75917 3 = true := by decide +kernel
theorem tested75917 : Done 75917 75920 := lane at75917
theorem at75920 : job kept 75920 = true := by decide +kernel
theorem tested75920 : Done 75920 75921 := one at75920
theorem at75921p0 : part 75921 0 = true := by decide +kernel
theorem at75921p1 : part 75921 1 = true := by decide +kernel
theorem at75921p2 : part 75921 2 = true := by decide +kernel
theorem at75921p3 : part 75921 3 = true := by decide +kernel
theorem tested75921 : Done 75921 75922 := one (join at75921p0 at75921p1 at75921p2 at75921p3)
theorem at75922 : batch kept 75922 2 = true := by decide +kernel
theorem tested75922 : Done 75922 75924 := lane at75922
theorem at75924 : job kept 75924 = true := by decide +kernel
theorem tested75924 : Done 75924 75925 := one at75924
theorem at75925 : batch kept 75925 3 = true := by decide +kernel
theorem tested75925 : Done 75925 75928 := lane at75925
theorem at75928 : job kept 75928 = true := by decide +kernel
theorem tested75928 : Done 75928 75929 := one at75928
theorem at75929 : job kept 75929 = true := by decide +kernel
theorem tested75929 : Done 75929 75930 := one at75929
theorem at75930 : job kept 75930 = true := by decide +kernel
theorem tested75930 : Done 75930 75931 := one at75930
theorem at75931 : job kept 75931 = true := by decide +kernel
theorem tested75931 : Done 75931 75932 := one at75931
theorem at75932 : batch kept 75932 2 = true := by decide +kernel
theorem tested75932 : Done 75932 75934 := lane at75932
theorem at75934 : job kept 75934 = true := by decide +kernel
theorem tested75934 : Done 75934 75935 := one at75934
theorem at75935 : batch kept 75935 2 = true := by decide +kernel
theorem tested75935 : Done 75935 75937 := lane at75935
theorem at75937 : job kept 75937 = true := by decide +kernel
theorem tested75937 : Done 75937 75938 := one at75937
theorem at75938 : batch kept 75938 2 = true := by decide +kernel
theorem tested75938 : Done 75938 75940 := lane at75938
theorem at75940 : job kept 75940 = true := by decide +kernel
theorem tested75940 : Done 75940 75941 := one at75940
theorem at75941 : batch kept 75941 3 = true := by decide +kernel
theorem tested75941 : Done 75941 75944 := lane at75941
theorem at75944 : job kept 75944 = true := by decide +kernel
theorem tested75944 : Done 75944 75945 := one at75944
theorem at75945 : job kept 75945 = true := by decide +kernel
theorem tested75945 : Done 75945 75946 := one at75945
theorem at75946 : job kept 75946 = true := by decide +kernel
theorem tested75946 : Done 75946 75947 := one at75946
theorem at75947 : batch kept 75947 2 = true := by decide +kernel
theorem tested75947 : Done 75947 75949 := lane at75947
theorem at75949 : job kept 75949 = true := by decide +kernel
theorem tested75949 : Done 75949 75950 := one at75949
theorem at75950 : batch kept 75950 2 = true := by decide +kernel
theorem tested75950 : Done 75950 75952 := lane at75950
theorem at75952 : job kept 75952 = true := by decide +kernel
theorem tested75952 : Done 75952 75953 := one at75952
theorem at75953 : batch kept 75953 2 = true := by decide +kernel
theorem tested75953 : Done 75953 75955 := lane at75953
theorem at75955 : batch kept 75955 2 = true := by decide +kernel
theorem tested75955 : Done 75955 75957 := lane at75955
theorem at75957 : job kept 75957 = true := by decide +kernel
theorem tested75957 : Done 75957 75958 := one at75957
theorem at75958 : job kept 75958 = true := by decide +kernel
theorem tested75958 : Done 75958 75959 := one at75958
theorem at75959 : batch kept 75959 2 = true := by decide +kernel
theorem tested75959 : Done 75959 75961 := lane at75959
theorem at75961p0 : part 75961 0 = true := by decide +kernel
theorem at75961p1 : part 75961 1 = true := by decide +kernel
theorem at75961p2 : part 75961 2 = true := by decide +kernel
theorem at75961p3 : part 75961 3 = true := by decide +kernel
theorem tested75961 : Done 75961 75962 := one (join at75961p0 at75961p1 at75961p2 at75961p3)
theorem at75962 : batch kept 75962 2 = true := by decide +kernel
theorem tested75962 : Done 75962 75964 := lane at75962
theorem at75964 : job kept 75964 = true := by decide +kernel
theorem tested75964 : Done 75964 75965 := one at75964
theorem at75965 : job kept 75965 = true := by decide +kernel
theorem tested75965 : Done 75965 75966 := one at75965
theorem at75966 : job kept 75966 = true := by decide +kernel
theorem tested75966 : Done 75966 75967 := one at75966
theorem at75967 : batch kept 75967 2 = true := by decide +kernel
theorem tested75967 : Done 75967 75969 := lane at75967
theorem at75969 : job kept 75969 = true := by decide +kernel
theorem tested75969 : Done 75969 75970 := one at75969
theorem at75970 : job kept 75970 = true := by decide +kernel
theorem tested75970 : Done 75970 75971 := one at75970
theorem at75971 : batch kept 75971 2 = true := by decide +kernel
theorem tested75971 : Done 75971 75973 := lane at75971
theorem at75973 : batch kept 75973 3 = true := by decide +kernel
theorem tested75973 : Done 75973 75976 := lane at75973
theorem at75976 : job kept 75976 = true := by decide +kernel
theorem tested75976 : Done 75976 75977 := one at75976
theorem at75977 : batch kept 75977 2 = true := by decide +kernel
theorem tested75977 : Done 75977 75979 := lane at75977
theorem at75979 : job kept 75979 = true := by decide +kernel
theorem tested75979 : Done 75979 75980 := one at75979
theorem at75980 : batch kept 75980 2 = true := by decide +kernel
theorem tested75980 : Done 75980 75982 := lane at75980
theorem at75982 : batch kept 75982 2 = true := by decide +kernel
theorem tested75982 : Done 75982 75984 := lane at75982
theorem at75984 : job kept 75984 = true := by decide +kernel
theorem tested75984 : Done 75984 75985 := one at75984
theorem at75985 : job kept 75985 = true := by decide +kernel
theorem tested75985 : Done 75985 75986 := one at75985
theorem at75986 : batch kept 75986 2 = true := by decide +kernel
theorem tested75986 : Done 75986 75988 := lane at75986
theorem at75988 : job kept 75988 = true := by decide +kernel
theorem tested75988 : Done 75988 75989 := one at75988
theorem at75989 : batch kept 75989 2 = true := by decide +kernel
theorem tested75989 : Done 75989 75991 := lane at75989
theorem at75991 : job kept 75991 = true := by decide +kernel
theorem tested75991 : Done 75991 75992 := one at75991
theorem at75992 : job kept 75992 = true := by decide +kernel
theorem tested75992 : Done 75992 75993 := one at75992
theorem at75993 : job kept 75993 = true := by decide +kernel
theorem tested75993 : Done 75993 75994 := one at75993
theorem at75994 : job kept 75994 = true := by decide +kernel
theorem tested75994 : Done 75994 75995 := one at75994
theorem at75995 : batch kept 75995 2 = true := by decide +kernel
theorem tested75995 : Done 75995 75997 := lane at75995
theorem at75997 : batch kept 75997 3 = true := by decide +kernel
theorem tested75997 : Done 75997 76000 := lane at75997
theorem at76000p0 : part 76000 0 = true := by decide +kernel
theorem at76000p1 : part 76000 1 = true := by decide +kernel
theorem at76000p2 : part 76000 2 = true := by decide +kernel
theorem at76000p3 : part 76000 3 = true := by decide +kernel
theorem tested76000 : Done 76000 76001 := one (join at76000p0 at76000p1 at76000p2 at76000p3)
theorem at76001 : job kept 76001 = true := by decide +kernel
theorem tested76001 : Done 76001 76002 := one at76001
theorem at76002 : batch kept 76002 3 = true := by decide +kernel
theorem tested76002 : Done 76002 76005 := lane at76002
theorem at76005 : job kept 76005 = true := by decide +kernel
theorem tested76005 : Done 76005 76006 := one at76005
theorem at76006 : job kept 76006 = true := by decide +kernel
theorem tested76006 : Done 76006 76007 := one at76006
theorem at76007 : batch kept 76007 2 = true := by decide +kernel
theorem tested76007 : Done 76007 76009 := lane at76007
theorem at76009p0 : part 76009 0 = true := by decide +kernel
theorem at76009p1 : part 76009 1 = true := by decide +kernel
theorem at76009p2 : part 76009 2 = true := by decide +kernel
theorem at76009p3 : part 76009 3 = true := by decide +kernel
theorem tested76009 : Done 76009 76010 := one (join at76009p0 at76009p1 at76009p2 at76009p3)
theorem at76010 : batch kept 76010 2 = true := by decide +kernel
theorem tested76010 : Done 76010 76012 := lane at76010
theorem at76012 : job kept 76012 = true := by decide +kernel
theorem tested76012 : Done 76012 76013 := one at76012
theorem at76013 : batch kept 76013 2 = true := by decide +kernel
theorem tested76013 : Done 76013 76015 := lane at76013
theorem at76015 : batch kept 76015 2 = true := by decide +kernel
theorem tested76015 : Done 76015 76017 := lane at76015
theorem at76017 : job kept 76017 = true := by decide +kernel
theorem tested76017 : Done 76017 76018 := one at76017
theorem at76018 : batch kept 76018 2 = true := by decide +kernel
theorem tested76018 : Done 76018 76020 := lane at76018
theorem at76020 : job kept 76020 = true := by decide +kernel
theorem tested76020 : Done 76020 76021 := one at76020
theorem at76021 : job kept 76021 = true := by decide +kernel
theorem tested76021 : Done 76021 76022 := one at76021
theorem at76022 : batch kept 76022 2 = true := by decide +kernel
theorem tested76022 : Done 76022 76024 := lane at76022
theorem at76024 : job kept 76024 = true := by decide +kernel
theorem tested76024 : Done 76024 76025 := one at76024
theorem at76025 : job kept 76025 = true := by decide +kernel
theorem tested76025 : Done 76025 76026 := one at76025
theorem at76026 : job kept 76026 = true := by decide +kernel
theorem tested76026 : Done 76026 76027 := one at76026
theorem at76027 : batch kept 76027 2 = true := by decide +kernel
theorem tested76027 : Done 76027 76029 := lane at76027
theorem at76029 : job kept 76029 = true := by decide +kernel
theorem tested76029 : Done 76029 76030 := one at76029
theorem at76030 : batch kept 76030 2 = true := by decide +kernel
theorem tested76030 : Done 76030 76032 := lane at76030
theorem at76032 : job kept 76032 = true := by decide +kernel
theorem tested76032 : Done 76032 76033 := one at76032
theorem at76033 : job kept 76033 = true := by decide +kernel
theorem tested76033 : Done 76033 76034 := one at76033
theorem at76034 : batch kept 76034 2 = true := by decide +kernel
theorem tested76034 : Done 76034 76036 := lane at76034
theorem at76036p0 : part 76036 0 = true := by decide +kernel
theorem at76036p1 : part 76036 1 = true := by decide +kernel
theorem at76036p2 : part 76036 2 = true := by decide +kernel
theorem at76036p3 : part 76036 3 = true := by decide +kernel
theorem tested76036 : Done 76036 76037 := one (join at76036p0 at76036p1 at76036p2 at76036p3)
theorem at76037 : batch kept 76037 3 = true := by decide +kernel
theorem tested76037 : Done 76037 76040 := lane at76037
theorem at76040 : job kept 76040 = true := by decide +kernel
theorem tested76040 : Done 76040 76041 := one at76040
theorem at76041 : job kept 76041 = true := by decide +kernel
theorem tested76041 : Done 76041 76042 := one at76041
theorem at76042 : job kept 76042 = true := by decide +kernel
theorem tested76042 : Done 76042 76043 := one at76042
theorem at76043 : batch kept 76043 2 = true := by decide +kernel
theorem tested76043 : Done 76043 76045 := lane at76043
theorem at76045 : batch kept 76045 3 = true := by decide +kernel
theorem tested76045 : Done 76045 76048 := lane at76045
theorem at76048 : job kept 76048 = true := by decide +kernel
theorem tested76048 : Done 76048 76049 := one at76048
theorem at76049 : job kept 76049 = true := by decide +kernel
theorem tested76049 : Done 76049 76050 := one at76049
theorem at76050 : job kept 76050 = true := by decide +kernel
theorem tested76050 : Done 76050 76051 := one at76050
theorem at76051 : batch kept 76051 3 = true := by decide +kernel
theorem tested76051 : Done 76051 76054 := lane at76051
theorem at76054 : job kept 76054 = true := by decide +kernel
theorem tested76054 : Done 76054 76055 := one at76054
theorem at76055 : job kept 76055 = true := by decide +kernel
theorem tested76055 : Done 76055 76056 := one at76055
theorem at76056 : job kept 76056 = true := by decide +kernel
theorem tested76056 : Done 76056 76057 := one at76056
theorem at76057 : job kept 76057 = true := by decide +kernel
theorem tested76057 : Done 76057 76058 := one at76057
theorem at76058 : batch kept 76058 2 = true := by decide +kernel
theorem tested76058 : Done 76058 76060 := lane at76058
theorem at76060 : job kept 76060 = true := by decide +kernel
theorem tested76060 : Done 76060 76061 := one at76060
theorem at76061 : batch kept 76061 3 = true := by decide +kernel
theorem tested76061 : Done 76061 76064 := lane at76061
theorem at76064 : job kept 76064 = true := by decide +kernel
theorem tested76064 : Done 76064 76065 := one at76064
theorem at76065 : job kept 76065 = true := by decide +kernel
theorem tested76065 : Done 76065 76066 := one at76065
theorem at76066 : job kept 76066 = true := by decide +kernel
theorem tested76066 : Done 76066 76067 := one at76066
theorem at76067 : batch kept 76067 2 = true := by decide +kernel
theorem tested76067 : Done 76067 76069 := lane at76067
theorem at76069 : batch kept 76069 2 = true := by decide +kernel
theorem tested76069 : Done 76069 76071 := lane at76069
theorem at76071 : job kept 76071 = true := by decide +kernel
theorem tested76071 : Done 76071 76072 := one at76071
theorem at76072 : job kept 76072 = true := by decide +kernel
theorem tested76072 : Done 76072 76073 := one at76072
theorem at76073 : batch kept 76073 2 = true := by decide +kernel
theorem tested76073 : Done 76073 76075 := lane at76073
theorem at76075 : batch kept 76075 2 = true := by decide +kernel
theorem tested76075 : Done 76075 76077 := lane at76075
theorem at76077 : job kept 76077 = true := by decide +kernel
theorem tested76077 : Done 76077 76078 := one at76077
theorem at76078 : job kept 76078 = true := by decide +kernel
theorem tested76078 : Done 76078 76079 := one at76078
theorem at76079 : batch kept 76079 2 = true := by decide +kernel
theorem tested76079 : Done 76079 76081 := lane at76079
theorem at76081p0 : part 76081 0 = true := by decide +kernel
theorem at76081p1 : part 76081 1 = true := by decide +kernel
theorem at76081p2 : part 76081 2 = true := by decide +kernel
theorem at76081p3 : part 76081 3 = true := by decide +kernel
theorem tested76081 : Done 76081 76082 := one (join at76081p0 at76081p1 at76081p2 at76081p3)
theorem at76082 : batch kept 76082 2 = true := by decide +kernel
theorem tested76082 : Done 76082 76084 := lane at76082
theorem at76084p0 : part 76084 0 = true := by decide +kernel
theorem at76084p1 : part 76084 1 = true := by decide +kernel
theorem at76084p2 : part 76084 2 = true := by decide +kernel
theorem at76084p3 : part 76084 3 = true := by decide +kernel
theorem tested76084 : Done 76084 76085 := one (join at76084p0 at76084p1 at76084p2 at76084p3)
theorem at76085 : batch kept 76085 3 = true := by decide +kernel
theorem tested76085 : Done 76085 76088 := lane at76085
theorem at76088 : job kept 76088 = true := by decide +kernel
theorem tested76088 : Done 76088 76089 := one at76088
theorem at76089 : job kept 76089 = true := by decide +kernel
theorem tested76089 : Done 76089 76090 := one at76089
theorem at76090 : batch kept 76090 2 = true := by decide +kernel
theorem tested76090 : Done 76090 76092 := lane at76090
theorem at76092 : job kept 76092 = true := by decide +kernel
theorem tested76092 : Done 76092 76093 := one at76092
theorem at76093 : batch kept 76093 3 = true := by decide +kernel
theorem tested76093 : Done 76093 76096 := lane at76093
theorem at76096p0 : part 76096 0 = true := by decide +kernel
theorem at76096p1 : part 76096 1 = true := by decide +kernel
theorem at76096p2 : part 76096 2 = true := by decide +kernel
theorem at76096p3 : part 76096 3 = true := by decide +kernel
theorem tested76096 : Done 76096 76097 := one (join at76096p0 at76096p1 at76096p2 at76096p3)
theorem at76097 : batch kept 76097 2 = true := by decide +kernel
theorem tested76097 : Done 76097 76099 := lane at76097
theorem at76099 : job kept 76099 = true := by decide +kernel
theorem tested76099 : Done 76099 76100 := one at76099
theorem at76100 : batch kept 76100 2 = true := by decide +kernel
theorem tested76100 : Done 76100 76102 := lane at76100
theorem at76102 : batch kept 76102 2 = true := by decide +kernel
theorem tested76102 : Done 76102 76104 := lane at76102
theorem at76104 : job kept 76104 = true := by decide +kernel
theorem tested76104 : Done 76104 76105 := one at76104
theorem at76105p0 : part 76105 0 = true := by decide +kernel
theorem at76105p1 : part 76105 1 = true := by decide +kernel
theorem at76105p2 : part 76105 2 = true := by decide +kernel
theorem at76105p3 : part 76105 3 = true := by decide +kernel
theorem tested76105 : Done 76105 76106 := one (join at76105p0 at76105p1 at76105p2 at76105p3)
theorem at76106 : batch kept 76106 2 = true := by decide +kernel
theorem tested76106 : Done 76106 76108 := lane at76106
theorem at76108 : batch kept 76108 2 = true := by decide +kernel
theorem tested76108 : Done 76108 76110 := lane at76108
theorem at76110 : job kept 76110 = true := by decide +kernel
theorem tested76110 : Done 76110 76111 := one at76110
theorem at76111 : batch kept 76111 2 = true := by decide +kernel
theorem tested76111 : Done 76111 76113 := lane at76111
theorem at76113 : job kept 76113 = true := by decide +kernel
theorem tested76113 : Done 76113 76114 := one at76113
theorem at76114 : job kept 76114 = true := by decide +kernel
theorem tested76114 : Done 76114 76115 := one at76114
theorem at76115 : job kept 76115 = true := by decide +kernel
theorem tested76115 : Done 76115 76116 := one at76115
theorem at76116 : job kept 76116 = true := by decide +kernel
theorem tested76116 : Done 76116 76117 := one at76116

theorem page75752 : Done 75752 76117 :=
  (pair (pair (pair (pair (pair (pair (pair tested75752 (pair tested75753 tested75754)) (pair (pair tested75755 tested75756) (pair tested75757 tested75760))) (pair (pair (pair tested75761 tested75763) (pair tested75765 tested75766)) (pair (pair tested75767 tested75769) (pair tested75770 tested75772)))) (pair (pair (pair tested75774 (pair tested75775 tested75777)) (pair (pair tested75778 tested75780) (pair tested75781 tested75782))) (pair (pair (pair tested75784 tested75785) (pair tested75786 tested75787)) (pair (pair tested75790 tested75791) (pair tested75793 tested75794))))) (pair (pair (pair (pair tested75796 (pair tested75797 tested75799)) (pair (pair tested75801 tested75802) (pair tested75804 tested75805))) (pair (pair (pair tested75807 tested75809) (pair tested75810 tested75811)) (pair (pair tested75812 tested75814) (pair tested75815 tested75816)))) (pair (pair (pair (pair tested75817 tested75818) (pair tested75820 tested75821)) (pair (pair tested75824 tested75825) (pair tested75826 tested75827))) (pair (pair (pair tested75829 tested75831) (pair tested75832 tested75833)) (pair (pair tested75835 tested75838) (pair tested75840 tested75841)))))) (pair (pair (pair (pair (pair tested75842 (pair tested75844 tested75845)) (pair (pair tested75846 tested75847) (pair tested75849 tested75850))) (pair (pair (pair tested75851 tested75853) (pair tested75856 tested75857)) (pair (pair tested75859 tested75861) (pair tested75862 tested75864)))) (pair (pair (pair (pair tested75865 tested75866) (pair tested75868 tested75869)) (pair (pair tested75871 tested75873) (pair tested75874 tested75875))) (pair (pair (pair tested75876 tested75877) (pair tested75880 tested75881)) (pair (pair tested75882 tested75884) (pair tested75886 tested75887))))) (pair (pair (pair (pair tested75889 (pair tested75890 tested75892)) (pair (pair tested75893 tested75895) (pair tested75896 tested75897))) (pair (pair (pair tested75898 tested75900) (pair tested75901 tested75903)) (pair (pair tested75904 tested75905) (pair tested75907 tested75909)))) (pair (pair (pair (pair tested75910 tested75911) (pair tested75913 tested75914)) (pair (pair tested75916 tested75917) (pair tested75920 tested75921))) (pair (pair (pair tested75922 tested75924) (pair tested75925 tested75928)) (pair (pair tested75929 tested75930) (pair tested75931 tested75932))))))) (pair (pair (pair (pair (pair (pair tested75934 (pair tested75935 tested75937)) (pair (pair tested75938 tested75940) (pair tested75941 tested75944))) (pair (pair (pair tested75945 tested75946) (pair tested75947 tested75949)) (pair (pair tested75950 tested75952) (pair tested75953 tested75955)))) (pair (pair (pair tested75957 (pair tested75958 tested75959)) (pair (pair tested75961 tested75962) (pair tested75964 tested75965))) (pair (pair (pair tested75966 tested75967) (pair tested75969 tested75970)) (pair (pair tested75971 tested75973) (pair tested75976 tested75977))))) (pair (pair (pair (pair tested75979 (pair tested75980 tested75982)) (pair (pair tested75984 tested75985) (pair tested75986 tested75988))) (pair (pair (pair tested75989 tested75991) (pair tested75992 tested75993)) (pair (pair tested75994 tested75995) (pair tested75997 tested76000)))) (pair (pair (pair (pair tested76001 tested76002) (pair tested76005 tested76006)) (pair (pair tested76007 tested76009) (pair tested76010 tested76012))) (pair (pair (pair tested76013 tested76015) (pair tested76017 tested76018)) (pair (pair tested76020 tested76021) (pair tested76022 tested76024)))))) (pair (pair (pair (pair (pair tested76025 (pair tested76026 tested76027)) (pair (pair tested76029 tested76030) (pair tested76032 tested76033))) (pair (pair (pair tested76034 tested76036) (pair tested76037 tested76040)) (pair (pair tested76041 tested76042) (pair tested76043 tested76045)))) (pair (pair (pair (pair tested76048 tested76049) (pair tested76050 tested76051)) (pair (pair tested76054 tested76055) (pair tested76056 tested76057))) (pair (pair (pair tested76058 tested76060) (pair tested76061 tested76064)) (pair (pair tested76065 tested76066) (pair tested76067 tested76069))))) (pair (pair (pair (pair tested76071 (pair tested76072 tested76073)) (pair (pair tested76075 tested76077) (pair tested76078 tested76079))) (pair (pair (pair tested76081 tested76082) (pair tested76084 tested76085)) (pair (pair tested76088 tested76089) (pair tested76090 tested76092)))) (pair (pair (pair (pair tested76093 tested76096) (pair tested76097 tested76099)) (pair (pair tested76100 tested76102) (pair tested76104 tested76105))) (pair (pair (pair tested76106 tested76108) (pair tested76110 tested76111)) (pair (pair tested76113 tested76114) (pair tested76115 tested76116))))))))

end A366724.Junco
#print axioms A366724.Junco.page75752
