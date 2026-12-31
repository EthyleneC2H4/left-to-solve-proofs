import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at47827 : batch kept 47827 2 = true := by decide +kernel
theorem tested47827 : Done 47827 47829 := lane at47827
theorem at47829 : job kept 47829 = true := by decide +kernel
theorem tested47829 : Done 47829 47830 := one at47829
theorem at47830p0 : part 47830 0 = true := by decide +kernel
theorem at47830p1 : part 47830 1 = true := by decide +kernel
theorem at47830p2 : part 47830 2 = true := by decide +kernel
theorem at47830p3 : part 47830 3 = true := by decide +kernel
theorem tested47830 : Done 47830 47831 := one (join at47830p0 at47830p1 at47830p2 at47830p3)
theorem at47831 : job kept 47831 = true := by decide +kernel
theorem tested47831 : Done 47831 47832 := one at47831
theorem at47832 : job kept 47832 = true := by decide +kernel
theorem tested47832 : Done 47832 47833 := one at47832
theorem at47833p0 : part 47833 0 = true := by decide +kernel
theorem at47833p1 : part 47833 1 = true := by decide +kernel
theorem at47833p2 : part 47833 2 = true := by decide +kernel
theorem at47833p3 : part 47833 3 = true := by decide +kernel
theorem tested47833 : Done 47833 47834 := one (join at47833p0 at47833p1 at47833p2 at47833p3)
theorem at47834 : batch kept 47834 2 = true := by decide +kernel
theorem tested47834 : Done 47834 47836 := lane at47834
theorem at47836p0 : part 47836 0 = true := by decide +kernel
theorem at47836p1 : part 47836 1 = true := by decide +kernel
theorem at47836p2 : part 47836 2 = true := by decide +kernel
theorem at47836p3 : part 47836 3 = true := by decide +kernel
theorem tested47836 : Done 47836 47837 := one (join at47836p0 at47836p1 at47836p2 at47836p3)
theorem at47837 : batch kept 47837 2 = true := by decide +kernel
theorem tested47837 : Done 47837 47839 := lane at47837
theorem at47839 : job kept 47839 = true := by decide +kernel
theorem tested47839 : Done 47839 47840 := one at47839
theorem at47840 : job kept 47840 = true := by decide +kernel
theorem tested47840 : Done 47840 47841 := one at47840
theorem at47841p0 : part 47841 0 = true := by decide +kernel
theorem at47841p1 : part 47841 1 = true := by decide +kernel
theorem at47841p2 : part 47841 2 = true := by decide +kernel
theorem at47841p3 : part 47841 3 = true := by decide +kernel
theorem tested47841 : Done 47841 47842 := one (join at47841p0 at47841p1 at47841p2 at47841p3)
theorem at47842 : job kept 47842 = true := by decide +kernel
theorem tested47842 : Done 47842 47843 := one at47842
theorem at47843 : job kept 47843 = true := by decide +kernel
theorem tested47843 : Done 47843 47844 := one at47843
theorem at47844p0 : part 47844 0 = true := by decide +kernel
theorem at47844p1 : part 47844 1 = true := by decide +kernel
theorem at47844p2 : part 47844 2 = true := by decide +kernel
theorem at47844p3 : part 47844 3 = true := by decide +kernel
theorem tested47844 : Done 47844 47845 := one (join at47844p0 at47844p1 at47844p2 at47844p3)
theorem at47845 : job kept 47845 = true := by decide +kernel
theorem tested47845 : Done 47845 47846 := one at47845
theorem at47846 : batch kept 47846 2 = true := by decide +kernel
theorem tested47846 : Done 47846 47848 := lane at47846
theorem at47848 : job kept 47848 = true := by decide +kernel
theorem tested47848 : Done 47848 47849 := one at47848
theorem at47849 : job kept 47849 = true := by decide +kernel
theorem tested47849 : Done 47849 47850 := one at47849
theorem at47850 : job kept 47850 = true := by decide +kernel
theorem tested47850 : Done 47850 47851 := one at47850
theorem at47851 : job kept 47851 = true := by decide +kernel
theorem tested47851 : Done 47851 47852 := one at47851
theorem at47852 : batch kept 47852 2 = true := by decide +kernel
theorem tested47852 : Done 47852 47854 := lane at47852
theorem at47854p0 : part 47854 0 = true := by decide +kernel
theorem at47854p1 : part 47854 1 = true := by decide +kernel
theorem at47854p2 : part 47854 2 = true := by decide +kernel
theorem at47854p3 : part 47854 3 = true := by decide +kernel
theorem tested47854 : Done 47854 47855 := one (join at47854p0 at47854p1 at47854p2 at47854p3)
theorem at47855 : job kept 47855 = true := by decide +kernel
theorem tested47855 : Done 47855 47856 := one at47855
theorem at47856 : job kept 47856 = true := by decide +kernel
theorem tested47856 : Done 47856 47857 := one at47856
theorem at47857 : job kept 47857 = true := by decide +kernel
theorem tested47857 : Done 47857 47858 := one at47857
theorem at47858 : batch kept 47858 2 = true := by decide +kernel
theorem tested47858 : Done 47858 47860 := lane at47858
theorem at47860p0 : part 47860 0 = true := by decide +kernel
theorem at47860p1 : part 47860 1 = true := by decide +kernel
theorem at47860p2 : part 47860 2 = true := by decide +kernel
theorem at47860p3 : part 47860 3 = true := by decide +kernel
theorem tested47860 : Done 47860 47861 := one (join at47860p0 at47860p1 at47860p2 at47860p3)
theorem at47861 : batch kept 47861 2 = true := by decide +kernel
theorem tested47861 : Done 47861 47863 := lane at47861
theorem at47863 : batch kept 47863 2 = true := by decide +kernel
theorem tested47863 : Done 47863 47865 := lane at47863
theorem at47865p0 : part 47865 0 = true := by decide +kernel
theorem at47865p1 : part 47865 1 = true := by decide +kernel
theorem at47865p2 : part 47865 2 = true := by decide +kernel
theorem at47865p3 : part 47865 3 = true := by decide +kernel
theorem tested47865 : Done 47865 47866 := one (join at47865p0 at47865p1 at47865p2 at47865p3)
theorem at47866 : job kept 47866 = true := by decide +kernel
theorem tested47866 : Done 47866 47867 := one at47866
theorem at47867 : job kept 47867 = true := by decide +kernel
theorem tested47867 : Done 47867 47868 := one at47867
theorem at47868 : job kept 47868 = true := by decide +kernel
theorem tested47868 : Done 47868 47869 := one at47868
theorem at47869 : job kept 47869 = true := by decide +kernel
theorem tested47869 : Done 47869 47870 := one at47869
theorem at47870 : batch kept 47870 2 = true := by decide +kernel
theorem tested47870 : Done 47870 47872 := lane at47870
theorem at47872p0 : part 47872 0 = true := by decide +kernel
theorem at47872p1 : part 47872 1 = true := by decide +kernel
theorem at47872p2 : part 47872 2 = true := by decide +kernel
theorem at47872p3 : part 47872 3 = true := by decide +kernel
theorem tested47872 : Done 47872 47873 := one (join at47872p0 at47872p1 at47872p2 at47872p3)
theorem at47873 : job kept 47873 = true := by decide +kernel
theorem tested47873 : Done 47873 47874 := one at47873
theorem at47874 : job kept 47874 = true := by decide +kernel
theorem tested47874 : Done 47874 47875 := one at47874
theorem at47875 : job kept 47875 = true := by decide +kernel
theorem tested47875 : Done 47875 47876 := one at47875
theorem at47876 : batch kept 47876 2 = true := by decide +kernel
theorem tested47876 : Done 47876 47878 := lane at47876
theorem at47878 : job kept 47878 = true := by decide +kernel
theorem tested47878 : Done 47878 47879 := one at47878
theorem at47879 : job kept 47879 = true := by decide +kernel
theorem tested47879 : Done 47879 47880 := one at47879
theorem at47880 : job kept 47880 = true := by decide +kernel
theorem tested47880 : Done 47880 47881 := one at47880
theorem at47881p0 : part 47881 0 = true := by decide +kernel
theorem at47881p1 : part 47881 1 = true := by decide +kernel
theorem at47881p2 : part 47881 2 = true := by decide +kernel
theorem at47881p3 : part 47881 3 = true := by decide +kernel
theorem tested47881 : Done 47881 47882 := one (join at47881p0 at47881p1 at47881p2 at47881p3)
theorem at47882 : batch kept 47882 2 = true := by decide +kernel
theorem tested47882 : Done 47882 47884 := lane at47882
theorem at47884p0 : part 47884 0 = true := by decide +kernel
theorem at47884p1 : part 47884 1 = true := by decide +kernel
theorem at47884p2 : part 47884 2 = true := by decide +kernel
theorem at47884p3 : part 47884 3 = true := by decide +kernel
theorem tested47884 : Done 47884 47885 := one (join at47884p0 at47884p1 at47884p2 at47884p3)
theorem at47885 : job kept 47885 = true := by decide +kernel
theorem tested47885 : Done 47885 47886 := one at47885
theorem at47886p0 : part 47886 0 = true := by decide +kernel
theorem at47886p1 : part 47886 1 = true := by decide +kernel
theorem at47886p2 : part 47886 2 = true := by decide +kernel
theorem at47886p3 : part 47886 3 = true := by decide +kernel
theorem tested47886 : Done 47886 47887 := one (join at47886p0 at47886p1 at47886p2 at47886p3)
theorem at47887 : batch kept 47887 2 = true := by decide +kernel
theorem tested47887 : Done 47887 47889 := lane at47887
theorem at47889p0 : part 47889 0 = true := by decide +kernel
theorem at47889p1 : part 47889 1 = true := by decide +kernel
theorem at47889p2 : part 47889 2 = true := by decide +kernel
theorem at47889p3 : part 47889 3 = true := by decide +kernel
theorem tested47889 : Done 47889 47890 := one (join at47889p0 at47889p1 at47889p2 at47889p3)
theorem at47890 : job kept 47890 = true := by decide +kernel
theorem tested47890 : Done 47890 47891 := one at47890
theorem at47891 : job kept 47891 = true := by decide +kernel
theorem tested47891 : Done 47891 47892 := one at47891
theorem at47892 : job kept 47892 = true := by decide +kernel
theorem tested47892 : Done 47892 47893 := one at47892
theorem at47893 : job kept 47893 = true := by decide +kernel
theorem tested47893 : Done 47893 47894 := one at47893
theorem at47894 : job kept 47894 = true := by decide +kernel
theorem tested47894 : Done 47894 47895 := one at47894
theorem at47895 : job kept 47895 = true := by decide +kernel
theorem tested47895 : Done 47895 47896 := one at47895
theorem at47896p0 : part 47896 0 = true := by decide +kernel
theorem at47896p1 : part 47896 1 = true := by decide +kernel
theorem at47896p2 : part 47896 2 = true := by decide +kernel
theorem at47896p3 : part 47896 3 = true := by decide +kernel
theorem tested47896 : Done 47896 47897 := one (join at47896p0 at47896p1 at47896p2 at47896p3)
theorem at47897 : batch kept 47897 2 = true := by decide +kernel
theorem tested47897 : Done 47897 47899 := lane at47897
theorem at47899 : job kept 47899 = true := by decide +kernel
theorem tested47899 : Done 47899 47900 := one at47899
theorem at47900 : job kept 47900 = true := by decide +kernel
theorem tested47900 : Done 47900 47901 := one at47900
theorem at47901 : job kept 47901 = true := by decide +kernel
theorem tested47901 : Done 47901 47902 := one at47901
theorem at47902 : job kept 47902 = true := by decide +kernel
theorem tested47902 : Done 47902 47903 := one at47902
theorem at47903 : job kept 47903 = true := by decide +kernel
theorem tested47903 : Done 47903 47904 := one at47903
theorem at47904 : job kept 47904 = true := by decide +kernel
theorem tested47904 : Done 47904 47905 := one at47904
theorem at47905p0 : part 47905 0 = true := by decide +kernel
theorem at47905p1 : part 47905 1 = true := by decide +kernel
theorem at47905p2 : part 47905 2 = true := by decide +kernel
theorem at47905p3 : part 47905 3 = true := by decide +kernel
theorem tested47905 : Done 47905 47906 := one (join at47905p0 at47905p1 at47905p2 at47905p3)
theorem at47906 : batch kept 47906 2 = true := by decide +kernel
theorem tested47906 : Done 47906 47908 := lane at47906
theorem at47908 : job kept 47908 = true := by decide +kernel
theorem tested47908 : Done 47908 47909 := one at47908
theorem at47909 : job kept 47909 = true := by decide +kernel
theorem tested47909 : Done 47909 47910 := one at47909
theorem at47910 : job kept 47910 = true := by decide +kernel
theorem tested47910 : Done 47910 47911 := one at47910
theorem at47911 : job kept 47911 = true := by decide +kernel
theorem tested47911 : Done 47911 47912 := one at47911
theorem at47912 : job kept 47912 = true := by decide +kernel
theorem tested47912 : Done 47912 47913 := one at47912
theorem at47913 : job kept 47913 = true := by decide +kernel
theorem tested47913 : Done 47913 47914 := one at47913
theorem at47914p0 : part 47914 0 = true := by decide +kernel
theorem at47914p1 : part 47914 1 = true := by decide +kernel
theorem at47914p2 : part 47914 2 = true := by decide +kernel
theorem at47914p3 : part 47914 3 = true := by decide +kernel
theorem tested47914 : Done 47914 47915 := one (join at47914p0 at47914p1 at47914p2 at47914p3)
theorem at47915 : job kept 47915 = true := by decide +kernel
theorem tested47915 : Done 47915 47916 := one at47915
theorem at47916p0 : part 47916 0 = true := by decide +kernel
theorem at47916p1 : part 47916 1 = true := by decide +kernel
theorem at47916p2 : part 47916 2 = true := by decide +kernel
theorem at47916p3 : part 47916 3 = true := by decide +kernel
theorem tested47916 : Done 47916 47917 := one (join at47916p0 at47916p1 at47916p2 at47916p3)
theorem at47917 : batch kept 47917 2 = true := by decide +kernel
theorem tested47917 : Done 47917 47919 := lane at47917
theorem at47919 : job kept 47919 = true := by decide +kernel
theorem tested47919 : Done 47919 47920 := one at47919
theorem at47920p0 : part 47920 0 = true := by decide +kernel
theorem at47920p1 : part 47920 1 = true := by decide +kernel
theorem at47920p2 : part 47920 2 = true := by decide +kernel
theorem at47920p3 : part 47920 3 = true := by decide +kernel
theorem tested47920 : Done 47920 47921 := one (join at47920p0 at47920p1 at47920p2 at47920p3)
theorem at47921 : job kept 47921 = true := by decide +kernel
theorem tested47921 : Done 47921 47922 := one at47921
theorem at47922 : job kept 47922 = true := by decide +kernel
theorem tested47922 : Done 47922 47923 := one at47922
theorem at47923 : job kept 47923 = true := by decide +kernel
theorem tested47923 : Done 47923 47924 := one at47923
theorem at47924 : job kept 47924 = true := by decide +kernel
theorem tested47924 : Done 47924 47925 := one at47924
theorem at47925 : job kept 47925 = true := by decide +kernel
theorem tested47925 : Done 47925 47926 := one at47925
theorem at47926 : job kept 47926 = true := by decide +kernel
theorem tested47926 : Done 47926 47927 := one at47926
theorem at47927 : job kept 47927 = true := by decide +kernel
theorem tested47927 : Done 47927 47928 := one at47927
theorem at47928 : job kept 47928 = true := by decide +kernel
theorem tested47928 : Done 47928 47929 := one at47928
theorem at47929p0 : part 47929 0 = true := by decide +kernel
theorem at47929p1 : part 47929 1 = true := by decide +kernel
theorem at47929p2 : part 47929 2 = true := by decide +kernel
theorem at47929p3 : part 47929 3 = true := by decide +kernel
theorem tested47929 : Done 47929 47930 := one (join at47929p0 at47929p1 at47929p2 at47929p3)
theorem at47930 : job kept 47930 = true := by decide +kernel
theorem tested47930 : Done 47930 47931 := one at47930
theorem at47931 : job kept 47931 = true := by decide +kernel
theorem tested47931 : Done 47931 47932 := one at47931
theorem at47932 : job kept 47932 = true := by decide +kernel
theorem tested47932 : Done 47932 47933 := one at47932
theorem at47933 : job kept 47933 = true := by decide +kernel
theorem tested47933 : Done 47933 47934 := one at47933
theorem at47934 : job kept 47934 = true := by decide +kernel
theorem tested47934 : Done 47934 47935 := one at47934
theorem at47935 : job kept 47935 = true := by decide +kernel
theorem tested47935 : Done 47935 47936 := one at47935
theorem at47936 : job kept 47936 = true := by decide +kernel
theorem tested47936 : Done 47936 47937 := one at47936
theorem at47937 : job kept 47937 = true := by decide +kernel
theorem tested47937 : Done 47937 47938 := one at47937
theorem at47938 : job kept 47938 = true := by decide +kernel
theorem tested47938 : Done 47938 47939 := one at47938
theorem at47939 : job kept 47939 = true := by decide +kernel
theorem tested47939 : Done 47939 47940 := one at47939
theorem at47940 : job kept 47940 = true := by decide +kernel
theorem tested47940 : Done 47940 47941 := one at47940
theorem at47941 : job kept 47941 = true := by decide +kernel
theorem tested47941 : Done 47941 47942 := one at47941
theorem at47942 : batch kept 47942 2 = true := by decide +kernel
theorem tested47942 : Done 47942 47944 := lane at47942
theorem at47944p0 : part 47944 0 = true := by decide +kernel
theorem at47944p1 : part 47944 1 = true := by decide +kernel
theorem at47944p2 : part 47944 2 = true := by decide +kernel
theorem at47944p3 : part 47944 3 = true := by decide +kernel
theorem tested47944 : Done 47944 47945 := one (join at47944p0 at47944p1 at47944p2 at47944p3)
theorem at47945 : job kept 47945 = true := by decide +kernel
theorem tested47945 : Done 47945 47946 := one at47945
theorem at47946 : job kept 47946 = true := by decide +kernel
theorem tested47946 : Done 47946 47947 := one at47946
theorem at47947 : batch kept 47947 2 = true := by decide +kernel
theorem tested47947 : Done 47947 47949 := lane at47947
theorem at47949 : job kept 47949 = true := by decide +kernel
theorem tested47949 : Done 47949 47950 := one at47949
theorem at47950 : job kept 47950 = true := by decide +kernel
theorem tested47950 : Done 47950 47951 := one at47950
theorem at47951 : job kept 47951 = true := by decide +kernel
theorem tested47951 : Done 47951 47952 := one at47951
theorem at47952 : job kept 47952 = true := by decide +kernel
theorem tested47952 : Done 47952 47953 := one at47952
theorem at47953 : job kept 47953 = true := by decide +kernel
theorem tested47953 : Done 47953 47954 := one at47953
theorem at47954 : batch kept 47954 2 = true := by decide +kernel
theorem tested47954 : Done 47954 47956 := lane at47954
theorem at47956p0 : part 47956 0 = true := by decide +kernel
theorem at47956p1 : part 47956 1 = true := by decide +kernel
theorem at47956p2 : part 47956 2 = true := by decide +kernel
theorem at47956p3 : part 47956 3 = true := by decide +kernel
theorem tested47956 : Done 47956 47957 := one (join at47956p0 at47956p1 at47956p2 at47956p3)
theorem at47957 : job kept 47957 = true := by decide +kernel
theorem tested47957 : Done 47957 47958 := one at47957
theorem at47958 : job kept 47958 = true := by decide +kernel
theorem tested47958 : Done 47958 47959 := one at47958
theorem at47959 : job kept 47959 = true := by decide +kernel
theorem tested47959 : Done 47959 47960 := one at47959
theorem at47960 : job kept 47960 = true := by decide +kernel
theorem tested47960 : Done 47960 47961 := one at47960
theorem at47961 : job kept 47961 = true := by decide +kernel
theorem tested47961 : Done 47961 47962 := one at47961
theorem at47962 : job kept 47962 = true := by decide +kernel
theorem tested47962 : Done 47962 47963 := one at47962
theorem at47963 : job kept 47963 = true := by decide +kernel
theorem tested47963 : Done 47963 47964 := one at47963
theorem at47964 : job kept 47964 = true := by decide +kernel
theorem tested47964 : Done 47964 47965 := one at47964
theorem at47965 : job kept 47965 = true := by decide +kernel
theorem tested47965 : Done 47965 47966 := one at47965
theorem at47966 : batch kept 47966 2 = true := by decide +kernel
theorem tested47966 : Done 47966 47968 := lane at47966
theorem at47968 : job kept 47968 = true := by decide +kernel
theorem tested47968 : Done 47968 47969 := one at47968
theorem at47969 : job kept 47969 = true := by decide +kernel
theorem tested47969 : Done 47969 47970 := one at47969
theorem at47970 : job kept 47970 = true := by decide +kernel
theorem tested47970 : Done 47970 47971 := one at47970
theorem at47971 : job kept 47971 = true := by decide +kernel
theorem tested47971 : Done 47971 47972 := one at47971
theorem at47972 : batch kept 47972 2 = true := by decide +kernel
theorem tested47972 : Done 47972 47974 := lane at47972
theorem at47974 : job kept 47974 = true := by decide +kernel
theorem tested47974 : Done 47974 47975 := one at47974
theorem at47975 : job kept 47975 = true := by decide +kernel
theorem tested47975 : Done 47975 47976 := one at47975
theorem at47976 : job kept 47976 = true := by decide +kernel
theorem tested47976 : Done 47976 47977 := one at47976
theorem at47977p0 : part 47977 0 = true := by decide +kernel
theorem at47977p1 : part 47977 1 = true := by decide +kernel
theorem at47977p2 : part 47977 2 = true := by decide +kernel
theorem at47977p3 : part 47977 3 = true := by decide +kernel
theorem tested47977 : Done 47977 47978 := one (join at47977p0 at47977p1 at47977p2 at47977p3)
theorem at47978 : batch kept 47978 2 = true := by decide +kernel
theorem tested47978 : Done 47978 47980 := lane at47978
theorem at47980p0 : part 47980 0 = true := by decide +kernel
theorem at47980p1 : part 47980 1 = true := by decide +kernel
theorem at47980p2 : part 47980 2 = true := by decide +kernel
theorem at47980p3 : part 47980 3 = true := by decide +kernel
theorem tested47980 : Done 47980 47981 := one (join at47980p0 at47980p1 at47980p2 at47980p3)
theorem at47981 : batch kept 47981 2 = true := by decide +kernel
theorem tested47981 : Done 47981 47983 := lane at47981
theorem at47983 : job kept 47983 = true := by decide +kernel
theorem tested47983 : Done 47983 47984 := one at47983
theorem at47984 : job kept 47984 = true := by decide +kernel
theorem tested47984 : Done 47984 47985 := one at47984
theorem at47985 : job kept 47985 = true := by decide +kernel
theorem tested47985 : Done 47985 47986 := one at47985
theorem at47986p0 : part 47986 0 = true := by decide +kernel
theorem at47986p1 : part 47986 1 = true := by decide +kernel
theorem at47986p2 : part 47986 2 = true := by decide +kernel
theorem at47986p3 : part 47986 3 = true := by decide +kernel
theorem tested47986 : Done 47986 47987 := one (join at47986p0 at47986p1 at47986p2 at47986p3)
theorem at47987 : batch kept 47987 2 = true := by decide +kernel
theorem tested47987 : Done 47987 47989 := lane at47987
theorem at47989 : job kept 47989 = true := by decide +kernel
theorem tested47989 : Done 47989 47990 := one at47989
theorem at47990 : job kept 47990 = true := by decide +kernel
theorem tested47990 : Done 47990 47991 := one at47990
theorem at47991 : job kept 47991 = true := by decide +kernel
theorem tested47991 : Done 47991 47992 := one at47991
theorem at47992 : job kept 47992 = true := by decide +kernel
theorem tested47992 : Done 47992 47993 := one at47992
theorem at47993 : job kept 47993 = true := by decide +kernel
theorem tested47993 : Done 47993 47994 := one at47993
theorem at47994p0 : part 47994 0 = true := by decide +kernel
theorem at47994p1 : part 47994 1 = true := by decide +kernel
theorem at47994p2 : part 47994 2 = true := by decide +kernel
theorem at47994p3 : part 47994 3 = true := by decide +kernel
theorem tested47994 : Done 47994 47995 := one (join at47994p0 at47994p1 at47994p2 at47994p3)
theorem at47995 : job kept 47995 = true := by decide +kernel
theorem tested47995 : Done 47995 47996 := one at47995
theorem at47996 : batch kept 47996 2 = true := by decide +kernel
theorem tested47996 : Done 47996 47998 := lane at47996
theorem at47998 : job kept 47998 = true := by decide +kernel
theorem tested47998 : Done 47998 47999 := one at47998
theorem at47999 : job kept 47999 = true := by decide +kernel
theorem tested47999 : Done 47999 48000 := one at47999
theorem at48000 : job kept 48000 = true := by decide +kernel
theorem tested48000 : Done 48000 48001 := one at48000
theorem at48001p0 : part 48001 0 = true := by decide +kernel
theorem at48001p1 : part 48001 1 = true := by decide +kernel
theorem at48001p2 : part 48001 2 = true := by decide +kernel
theorem at48001p3 : part 48001 3 = true := by decide +kernel
theorem tested48001 : Done 48001 48002 := one (join at48001p0 at48001p1 at48001p2 at48001p3)
theorem at48002 : batch kept 48002 2 = true := by decide +kernel
theorem tested48002 : Done 48002 48004 := lane at48002
theorem at48004p0 : part 48004 0 = true := by decide +kernel
theorem at48004p1 : part 48004 1 = true := by decide +kernel
theorem at48004p2 : part 48004 2 = true := by decide +kernel
theorem at48004p3 : part 48004 3 = true := by decide +kernel
theorem tested48004 : Done 48004 48005 := one (join at48004p0 at48004p1 at48004p2 at48004p3)
theorem at48005 : job kept 48005 = true := by decide +kernel
theorem tested48005 : Done 48005 48006 := one at48005
theorem at48006 : job kept 48006 = true := by decide +kernel
theorem tested48006 : Done 48006 48007 := one at48006
theorem at48007 : job kept 48007 = true := by decide +kernel
theorem tested48007 : Done 48007 48008 := one at48007
theorem at48008 : job kept 48008 = true := by decide +kernel
theorem tested48008 : Done 48008 48009 := one at48008
theorem at48009 : job kept 48009 = true := by decide +kernel
theorem tested48009 : Done 48009 48010 := one at48009
theorem at48010 : job kept 48010 = true := by decide +kernel
theorem tested48010 : Done 48010 48011 := one at48010
theorem at48011 : job kept 48011 = true := by decide +kernel
theorem tested48011 : Done 48011 48012 := one at48011
theorem at48012 : job kept 48012 = true := by decide +kernel
theorem tested48012 : Done 48012 48013 := one at48012
theorem at48013 : job kept 48013 = true := by decide +kernel
theorem tested48013 : Done 48013 48014 := one at48013
theorem at48014 : job kept 48014 = true := by decide +kernel
theorem tested48014 : Done 48014 48015 := one at48014
theorem at48015 : job kept 48015 = true := by decide +kernel
theorem tested48015 : Done 48015 48016 := one at48015
theorem at48016p0 : part 48016 0 = true := by decide +kernel
theorem at48016p1 : part 48016 1 = true := by decide +kernel
theorem at48016p2 : part 48016 2 = true := by decide +kernel
theorem at48016p3 : part 48016 3 = true := by decide +kernel
theorem tested48016 : Done 48016 48017 := one (join at48016p0 at48016p1 at48016p2 at48016p3)
theorem at48017 : batch kept 48017 2 = true := by decide +kernel
theorem tested48017 : Done 48017 48019 := lane at48017
theorem at48019 : job kept 48019 = true := by decide +kernel
theorem tested48019 : Done 48019 48020 := one at48019
theorem at48020 : job kept 48020 = true := by decide +kernel
theorem tested48020 : Done 48020 48021 := one at48020
theorem at48021 : job kept 48021 = true := by decide +kernel
theorem tested48021 : Done 48021 48022 := one at48021
theorem at48022 : job kept 48022 = true := by decide +kernel
theorem tested48022 : Done 48022 48023 := one at48022
theorem at48023 : job kept 48023 = true := by decide +kernel
theorem tested48023 : Done 48023 48024 := one at48023
theorem at48024 : job kept 48024 = true := by decide +kernel
theorem tested48024 : Done 48024 48025 := one at48024
theorem at48025p0 : part 48025 0 = true := by decide +kernel
theorem at48025p1 : part 48025 1 = true := by decide +kernel
theorem at48025p2 : part 48025 2 = true := by decide +kernel
theorem at48025p3 : part 48025 3 = true := by decide +kernel
theorem tested48025 : Done 48025 48026 := one (join at48025p0 at48025p1 at48025p2 at48025p3)
theorem at48026 : batch kept 48026 2 = true := by decide +kernel
theorem tested48026 : Done 48026 48028 := lane at48026
theorem at48028p0 : part 48028 0 = true := by decide +kernel
theorem at48028p1 : part 48028 1 = true := by decide +kernel
theorem at48028p2 : part 48028 2 = true := by decide +kernel
theorem at48028p3 : part 48028 3 = true := by decide +kernel
theorem tested48028 : Done 48028 48029 := one (join at48028p0 at48028p1 at48028p2 at48028p3)
theorem at48029 : job kept 48029 = true := by decide +kernel
theorem tested48029 : Done 48029 48030 := one at48029
theorem at48030 : job kept 48030 = true := by decide +kernel
theorem tested48030 : Done 48030 48031 := one at48030
theorem at48031 : job kept 48031 = true := by decide +kernel
theorem tested48031 : Done 48031 48032 := one at48031
theorem at48032 : job kept 48032 = true := by decide +kernel
theorem tested48032 : Done 48032 48033 := one at48032
theorem at48033 : job kept 48033 = true := by decide +kernel
theorem tested48033 : Done 48033 48034 := one at48033
theorem at48034 : job kept 48034 = true := by decide +kernel
theorem tested48034 : Done 48034 48035 := one at48034
theorem at48035 : job kept 48035 = true := by decide +kernel
theorem tested48035 : Done 48035 48036 := one at48035
theorem at48036p0 : part 48036 0 = true := by decide +kernel
theorem at48036p1 : part 48036 1 = true := by decide +kernel
theorem at48036p2 : part 48036 2 = true := by decide +kernel
theorem at48036p3 : part 48036 3 = true := by decide +kernel
theorem tested48036 : Done 48036 48037 := one (join at48036p0 at48036p1 at48036p2 at48036p3)
theorem at48037 : batch kept 48037 2 = true := by decide +kernel
theorem tested48037 : Done 48037 48039 := lane at48037
theorem at48039 : job kept 48039 = true := by decide +kernel
theorem tested48039 : Done 48039 48040 := one at48039
theorem at48040p0 : part 48040 0 = true := by decide +kernel
theorem at48040p1 : part 48040 1 = true := by decide +kernel
theorem at48040p2 : part 48040 2 = true := by decide +kernel
theorem at48040p3 : part 48040 3 = true := by decide +kernel
theorem tested48040 : Done 48040 48041 := one (join at48040p0 at48040p1 at48040p2 at48040p3)
theorem at48041 : job kept 48041 = true := by decide +kernel
theorem tested48041 : Done 48041 48042 := one at48041

theorem page47827 : Done 47827 48042 :=
  (pair (pair (pair (pair (pair (pair (pair tested47827 tested47829) (pair tested47830 (pair tested47831 tested47832))) (pair (pair tested47833 (pair tested47834 tested47836)) (pair tested47837 (pair tested47839 tested47840)))) (pair (pair (pair tested47841 (pair tested47842 tested47843)) (pair tested47844 (pair tested47845 tested47846))) (pair (pair tested47848 (pair tested47849 tested47850)) (pair tested47851 (pair tested47852 tested47854))))) (pair (pair (pair (pair tested47855 tested47856) (pair tested47857 (pair tested47858 tested47860))) (pair (pair tested47861 (pair tested47863 tested47865)) (pair tested47866 (pair tested47867 tested47868)))) (pair (pair (pair tested47869 (pair tested47870 tested47872)) (pair tested47873 (pair tested47874 tested47875))) (pair (pair tested47876 (pair tested47878 tested47879)) (pair tested47880 (pair tested47881 tested47882)))))) (pair (pair (pair (pair (pair tested47884 tested47885) (pair tested47886 (pair tested47887 tested47889))) (pair (pair tested47890 (pair tested47891 tested47892)) (pair tested47893 (pair tested47894 tested47895)))) (pair (pair (pair tested47896 (pair tested47897 tested47899)) (pair tested47900 (pair tested47901 tested47902))) (pair (pair tested47903 (pair tested47904 tested47905)) (pair tested47906 (pair tested47908 tested47909))))) (pair (pair (pair (pair tested47910 (pair tested47911 tested47912)) (pair tested47913 (pair tested47914 tested47915))) (pair (pair tested47916 (pair tested47917 tested47919)) (pair tested47920 (pair tested47921 tested47922)))) (pair (pair (pair tested47923 (pair tested47924 tested47925)) (pair tested47926 (pair tested47927 tested47928))) (pair (pair tested47929 (pair tested47930 tested47931)) (pair tested47932 (pair tested47933 tested47934))))))) (pair (pair (pair (pair (pair (pair tested47935 tested47936) (pair tested47937 (pair tested47938 tested47939))) (pair (pair tested47940 (pair tested47941 tested47942)) (pair tested47944 (pair tested47945 tested47946)))) (pair (pair (pair tested47947 (pair tested47949 tested47950)) (pair tested47951 (pair tested47952 tested47953))) (pair (pair tested47954 (pair tested47956 tested47957)) (pair tested47958 (pair tested47959 tested47960))))) (pair (pair (pair (pair tested47961 (pair tested47962 tested47963)) (pair tested47964 (pair tested47965 tested47966))) (pair (pair tested47968 (pair tested47969 tested47970)) (pair tested47971 (pair tested47972 tested47974)))) (pair (pair (pair tested47975 (pair tested47976 tested47977)) (pair tested47978 (pair tested47980 tested47981))) (pair (pair tested47983 (pair tested47984 tested47985)) (pair tested47986 (pair tested47987 tested47989)))))) (pair (pair (pair (pair (pair tested47990 tested47991) (pair tested47992 (pair tested47993 tested47994))) (pair (pair tested47995 (pair tested47996 tested47998)) (pair tested47999 (pair tested48000 tested48001)))) (pair (pair (pair tested48002 (pair tested48004 tested48005)) (pair tested48006 (pair tested48007 tested48008))) (pair (pair tested48009 (pair tested48010 tested48011)) (pair tested48012 (pair tested48013 tested48014))))) (pair (pair (pair (pair tested48015 (pair tested48016 tested48017)) (pair tested48019 (pair tested48020 tested48021))) (pair (pair tested48022 (pair tested48023 tested48024)) (pair tested48025 (pair tested48026 tested48028)))) (pair (pair (pair tested48029 (pair tested48030 tested48031)) (pair tested48032 (pair tested48033 tested48034))) (pair (pair tested48035 (pair tested48036 tested48037)) (pair tested48039 (pair tested48040 tested48041))))))))

end A366724.Junco
#print axioms A366724.Junco.page47827
