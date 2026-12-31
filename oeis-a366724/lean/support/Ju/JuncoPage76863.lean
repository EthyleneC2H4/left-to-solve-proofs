import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at76863 : job kept 76863 = true := by decide +kernel
theorem tested76863 : Done 76863 76864 := one at76863
theorem at76864 : job kept 76864 = true := by decide +kernel
theorem tested76864 : Done 76864 76865 := one at76864
theorem at76865 : job kept 76865 = true := by decide +kernel
theorem tested76865 : Done 76865 76866 := one at76865
theorem at76866 : job kept 76866 = true := by decide +kernel
theorem tested76866 : Done 76866 76867 := one at76866
theorem at76867 : batch kept 76867 3 = true := by decide +kernel
theorem tested76867 : Done 76867 76870 := lane at76867
theorem at76870 : batch kept 76870 2 = true := by decide +kernel
theorem tested76870 : Done 76870 76872 := lane at76870
theorem at76872 : job kept 76872 = true := by decide +kernel
theorem tested76872 : Done 76872 76873 := one at76872
theorem at76873 : job kept 76873 = true := by decide +kernel
theorem tested76873 : Done 76873 76874 := one at76873
theorem at76874 : batch kept 76874 2 = true := by decide +kernel
theorem tested76874 : Done 76874 76876 := lane at76874
theorem at76876p0 : part 76876 0 = true := by decide +kernel
theorem at76876p1 : part 76876 1 = true := by decide +kernel
theorem at76876p2 : part 76876 2 = true := by decide +kernel
theorem at76876p3 : part 76876 3 = true := by decide +kernel
theorem tested76876 : Done 76876 76877 := one (join at76876p0 at76876p1 at76876p2 at76876p3)
theorem at76877 : batch kept 76877 3 = true := by decide +kernel
theorem tested76877 : Done 76877 76880 := lane at76877
theorem at76880 : job kept 76880 = true := by decide +kernel
theorem tested76880 : Done 76880 76881 := one at76880
theorem at76881 : job kept 76881 = true := by decide +kernel
theorem tested76881 : Done 76881 76882 := one at76881
theorem at76882 : batch kept 76882 2 = true := by decide +kernel
theorem tested76882 : Done 76882 76884 := lane at76882
theorem at76884 : job kept 76884 = true := by decide +kernel
theorem tested76884 : Done 76884 76885 := one at76884
theorem at76885 : batch kept 76885 3 = true := by decide +kernel
theorem tested76885 : Done 76885 76888 := lane at76885
theorem at76888 : job kept 76888 = true := by decide +kernel
theorem tested76888 : Done 76888 76889 := one at76888
theorem at76889 : job kept 76889 = true := by decide +kernel
theorem tested76889 : Done 76889 76890 := one at76889
theorem at76890 : job kept 76890 = true := by decide +kernel
theorem tested76890 : Done 76890 76891 := one at76890
theorem at76891 : batch kept 76891 3 = true := by decide +kernel
theorem tested76891 : Done 76891 76894 := lane at76891
theorem at76894 : job kept 76894 = true := by decide +kernel
theorem tested76894 : Done 76894 76895 := one at76894
theorem at76895 : job kept 76895 = true := by decide +kernel
theorem tested76895 : Done 76895 76896 := one at76895
theorem at76896 : job kept 76896 = true := by decide +kernel
theorem tested76896 : Done 76896 76897 := one at76896
theorem at76897 : job kept 76897 = true := by decide +kernel
theorem tested76897 : Done 76897 76898 := one at76897
theorem at76898 : batch kept 76898 2 = true := by decide +kernel
theorem tested76898 : Done 76898 76900 := lane at76898
theorem at76900 : job kept 76900 = true := by decide +kernel
theorem tested76900 : Done 76900 76901 := one at76900
theorem at76901 : batch kept 76901 3 = true := by decide +kernel
theorem tested76901 : Done 76901 76904 := lane at76901
theorem at76904 : job kept 76904 = true := by decide +kernel
theorem tested76904 : Done 76904 76905 := one at76904
theorem at76905 : job kept 76905 = true := by decide +kernel
theorem tested76905 : Done 76905 76906 := one at76905
theorem at76906 : job kept 76906 = true := by decide +kernel
theorem tested76906 : Done 76906 76907 := one at76906
theorem at76907 : batch kept 76907 2 = true := by decide +kernel
theorem tested76907 : Done 76907 76909 := lane at76907
theorem at76909 : batch kept 76909 2 = true := by decide +kernel
theorem tested76909 : Done 76909 76911 := lane at76909
theorem at76911 : job kept 76911 = true := by decide +kernel
theorem tested76911 : Done 76911 76912 := one at76911
theorem at76912 : job kept 76912 = true := by decide +kernel
theorem tested76912 : Done 76912 76913 := one at76912
theorem at76913 : batch kept 76913 2 = true := by decide +kernel
theorem tested76913 : Done 76913 76915 := lane at76913
theorem at76915 : job kept 76915 = true := by decide +kernel
theorem tested76915 : Done 76915 76916 := one at76915
theorem at76916 : batch kept 76916 2 = true := by decide +kernel
theorem tested76916 : Done 76916 76918 := lane at76916
theorem at76918 : job kept 76918 = true := by decide +kernel
theorem tested76918 : Done 76918 76919 := one at76918
theorem at76919 : batch kept 76919 2 = true := by decide +kernel
theorem tested76919 : Done 76919 76921 := lane at76919
theorem at76921p0 : part 76921 0 = true := by decide +kernel
theorem at76921p1 : part 76921 1 = true := by decide +kernel
theorem at76921p2 : part 76921 2 = true := by decide +kernel
theorem at76921p3 : part 76921 3 = true := by decide +kernel
theorem tested76921 : Done 76921 76922 := one (join at76921p0 at76921p1 at76921p2 at76921p3)
theorem at76922 : batch kept 76922 2 = true := by decide +kernel
theorem tested76922 : Done 76922 76924 := lane at76922
theorem at76924p0 : part 76924 0 = true := by decide +kernel
theorem at76924p1 : part 76924 1 = true := by decide +kernel
theorem at76924p2 : part 76924 2 = true := by decide +kernel
theorem at76924p3 : part 76924 3 = true := by decide +kernel
theorem tested76924 : Done 76924 76925 := one (join at76924p0 at76924p1 at76924p2 at76924p3)
theorem at76925 : batch kept 76925 3 = true := by decide +kernel
theorem tested76925 : Done 76925 76928 := lane at76925
theorem at76928 : job kept 76928 = true := by decide +kernel
theorem tested76928 : Done 76928 76929 := one at76928
theorem at76929p0 : part 76929 0 = true := by decide +kernel
theorem at76929p1 : part 76929 1 = true := by decide +kernel
theorem at76929p2 : part 76929 2 = true := by decide +kernel
theorem at76929p3 : part 76929 3 = true := by decide +kernel
theorem tested76929 : Done 76929 76930 := one (join at76929p0 at76929p1 at76929p2 at76929p3)
theorem at76930 : batch kept 76930 2 = true := by decide +kernel
theorem tested76930 : Done 76930 76932 := lane at76930
theorem at76932 : job kept 76932 = true := by decide +kernel
theorem tested76932 : Done 76932 76933 := one at76932
theorem at76933 : batch kept 76933 3 = true := by decide +kernel
theorem tested76933 : Done 76933 76936 := lane at76933
theorem at76936p0 : part 76936 0 = true := by decide +kernel
theorem at76936p1 : part 76936 1 = true := by decide +kernel
theorem at76936p2 : part 76936 2 = true := by decide +kernel
theorem at76936p3 : part 76936 3 = true := by decide +kernel
theorem tested76936 : Done 76936 76937 := one (join at76936p0 at76936p1 at76936p2 at76936p3)
theorem at76937 : batch kept 76937 2 = true := by decide +kernel
theorem tested76937 : Done 76937 76939 := lane at76937
theorem at76939 : job kept 76939 = true := by decide +kernel
theorem tested76939 : Done 76939 76940 := one at76939
theorem at76940 : batch kept 76940 2 = true := by decide +kernel
theorem tested76940 : Done 76940 76942 := lane at76940
theorem at76942 : batch kept 76942 2 = true := by decide +kernel
theorem tested76942 : Done 76942 76944 := lane at76942
theorem at76944 : job kept 76944 = true := by decide +kernel
theorem tested76944 : Done 76944 76945 := one at76944
theorem at76945p0 : part 76945 0 = true := by decide +kernel
theorem at76945p1 : part 76945 1 = true := by decide +kernel
theorem at76945p2 : part 76945 2 = true := by decide +kernel
theorem at76945p3 : part 76945 3 = true := by decide +kernel
theorem tested76945 : Done 76945 76946 := one (join at76945p0 at76945p1 at76945p2 at76945p3)
theorem at76946 : batch kept 76946 2 = true := by decide +kernel
theorem tested76946 : Done 76946 76948 := lane at76946
theorem at76948 : job kept 76948 = true := by decide +kernel
theorem tested76948 : Done 76948 76949 := one at76948
theorem at76949 : batch kept 76949 2 = true := by decide +kernel
theorem tested76949 : Done 76949 76951 := lane at76949
theorem at76951 : batch kept 76951 2 = true := by decide +kernel
theorem tested76951 : Done 76951 76953 := lane at76951
theorem at76953 : job kept 76953 = true := by decide +kernel
theorem tested76953 : Done 76953 76954 := one at76953
theorem at76954 : job kept 76954 = true := by decide +kernel
theorem tested76954 : Done 76954 76955 := one at76954
theorem at76955 : job kept 76955 = true := by decide +kernel
theorem tested76955 : Done 76955 76956 := one at76955
theorem at76956 : job kept 76956 = true := by decide +kernel
theorem tested76956 : Done 76956 76957 := one at76956
theorem at76957 : batch kept 76957 2 = true := by decide +kernel
theorem tested76957 : Done 76957 76959 := lane at76957
theorem at76959 : job kept 76959 = true := by decide +kernel
theorem tested76959 : Done 76959 76960 := one at76959
theorem at76960 : job kept 76960 = true := by decide +kernel
theorem tested76960 : Done 76960 76961 := one at76960
theorem at76961 : batch kept 76961 3 = true := by decide +kernel
theorem tested76961 : Done 76961 76964 := lane at76961
theorem at76964 : batch kept 76964 2 = true := by decide +kernel
theorem tested76964 : Done 76964 76966 := lane at76964
theorem at76966 : job kept 76966 = true := by decide +kernel
theorem tested76966 : Done 76966 76967 := one at76966
theorem at76967 : batch kept 76967 2 = true := by decide +kernel
theorem tested76967 : Done 76967 76969 := lane at76967
theorem at76969p0 : part 76969 0 = true := by decide +kernel
theorem at76969p1 : part 76969 1 = true := by decide +kernel
theorem at76969p2 : part 76969 2 = true := by decide +kernel
theorem at76969p3 : part 76969 3 = true := by decide +kernel
theorem tested76969 : Done 76969 76970 := one (join at76969p0 at76969p1 at76969p2 at76969p3)
theorem at76970 : batch kept 76970 2 = true := by decide +kernel
theorem tested76970 : Done 76970 76972 := lane at76970
theorem at76972 : batch kept 76972 2 = true := by decide +kernel
theorem tested76972 : Done 76972 76974 := lane at76972
theorem at76974 : job kept 76974 = true := by decide +kernel
theorem tested76974 : Done 76974 76975 := one at76974
theorem at76975 : batch kept 76975 2 = true := by decide +kernel
theorem tested76975 : Done 76975 76977 := lane at76975
theorem at76977 : job kept 76977 = true := by decide +kernel
theorem tested76977 : Done 76977 76978 := one at76977
theorem at76978 : job kept 76978 = true := by decide +kernel
theorem tested76978 : Done 76978 76979 := one at76978
theorem at76979 : job kept 76979 = true := by decide +kernel
theorem tested76979 : Done 76979 76980 := one at76979
theorem at76980 : job kept 76980 = true := by decide +kernel
theorem tested76980 : Done 76980 76981 := one at76980
theorem at76981 : job kept 76981 = true := by decide +kernel
theorem tested76981 : Done 76981 76982 := one at76981
theorem at76982 : batch kept 76982 2 = true := by decide +kernel
theorem tested76982 : Done 76982 76984 := lane at76982
theorem at76984 : job kept 76984 = true := by decide +kernel
theorem tested76984 : Done 76984 76985 := one at76984
theorem at76985 : job kept 76985 = true := by decide +kernel
theorem tested76985 : Done 76985 76986 := one at76985
theorem at76986 : job kept 76986 = true := by decide +kernel
theorem tested76986 : Done 76986 76987 := one at76986
theorem at76987 : batch kept 76987 3 = true := by decide +kernel
theorem tested76987 : Done 76987 76990 := lane at76987
theorem at76990 : batch kept 76990 2 = true := by decide +kernel
theorem tested76990 : Done 76990 76992 := lane at76990
theorem at76992 : job kept 76992 = true := by decide +kernel
theorem tested76992 : Done 76992 76993 := one at76992
theorem at76993 : job kept 76993 = true := by decide +kernel
theorem tested76993 : Done 76993 76994 := one at76993
theorem at76994 : batch kept 76994 2 = true := by decide +kernel
theorem tested76994 : Done 76994 76996 := lane at76994
theorem at76996 : job kept 76996 = true := by decide +kernel
theorem tested76996 : Done 76996 76997 := one at76996
theorem at76997 : batch kept 76997 2 = true := by decide +kernel
theorem tested76997 : Done 76997 76999 := lane at76997
theorem at76999 : job kept 76999 = true := by decide +kernel
theorem tested76999 : Done 76999 77000 := one at76999
theorem at77000 : job kept 77000 = true := by decide +kernel
theorem tested77000 : Done 77000 77001 := one at77000
theorem at77001p0 : part 77001 0 = true := by decide +kernel
theorem at77001p1 : part 77001 1 = true := by decide +kernel
theorem at77001p2 : part 77001 2 = true := by decide +kernel
theorem at77001p3 : part 77001 3 = true := by decide +kernel
theorem tested77001 : Done 77001 77002 := one (join at77001p0 at77001p1 at77001p2 at77001p3)
theorem at77002 : batch kept 77002 2 = true := by decide +kernel
theorem tested77002 : Done 77002 77004 := lane at77002
theorem at77004 : job kept 77004 = true := by decide +kernel
theorem tested77004 : Done 77004 77005 := one at77004
theorem at77005 : batch kept 77005 3 = true := by decide +kernel
theorem tested77005 : Done 77005 77008 := lane at77005
theorem at77008 : job kept 77008 = true := by decide +kernel
theorem tested77008 : Done 77008 77009 := one at77008
theorem at77009 : job kept 77009 = true := by decide +kernel
theorem tested77009 : Done 77009 77010 := one at77009
theorem at77010 : job kept 77010 = true := by decide +kernel
theorem tested77010 : Done 77010 77011 := one at77010
theorem at77011 : batch kept 77011 3 = true := by decide +kernel
theorem tested77011 : Done 77011 77014 := lane at77011
theorem at77014 : job kept 77014 = true := by decide +kernel
theorem tested77014 : Done 77014 77015 := one at77014
theorem at77015 : job kept 77015 = true := by decide +kernel
theorem tested77015 : Done 77015 77016 := one at77015
theorem at77016 : job kept 77016 = true := by decide +kernel
theorem tested77016 : Done 77016 77017 := one at77016
theorem at77017 : job kept 77017 = true := by decide +kernel
theorem tested77017 : Done 77017 77018 := one at77017
theorem at77018 : batch kept 77018 2 = true := by decide +kernel
theorem tested77018 : Done 77018 77020 := lane at77018
theorem at77020 : job kept 77020 = true := by decide +kernel
theorem tested77020 : Done 77020 77021 := one at77020
theorem at77021 : batch kept 77021 2 = true := by decide +kernel
theorem tested77021 : Done 77021 77023 := lane at77021
theorem at77023 : batch kept 77023 2 = true := by decide +kernel
theorem tested77023 : Done 77023 77025 := lane at77023
theorem at77025 : job kept 77025 = true := by decide +kernel
theorem tested77025 : Done 77025 77026 := one at77025
theorem at77026 : job kept 77026 = true := by decide +kernel
theorem tested77026 : Done 77026 77027 := one at77026
theorem at77027 : batch kept 77027 2 = true := by decide +kernel
theorem tested77027 : Done 77027 77029 := lane at77027
theorem at77029 : job kept 77029 = true := by decide +kernel
theorem tested77029 : Done 77029 77030 := one at77029
theorem at77030 : batch kept 77030 2 = true := by decide +kernel
theorem tested77030 : Done 77030 77032 := lane at77030
theorem at77032 : job kept 77032 = true := by decide +kernel
theorem tested77032 : Done 77032 77033 := one at77032
theorem at77033 : job kept 77033 = true := by decide +kernel
theorem tested77033 : Done 77033 77034 := one at77033
theorem at77034 : job kept 77034 = true := by decide +kernel
theorem tested77034 : Done 77034 77035 := one at77034
theorem at77035 : batch kept 77035 2 = true := by decide +kernel
theorem tested77035 : Done 77035 77037 := lane at77035
theorem at77037 : batch kept 77037 3 = true := by decide +kernel
theorem tested77037 : Done 77037 77040 := lane at77037
theorem at77040 : job kept 77040 = true := by decide +kernel
theorem tested77040 : Done 77040 77041 := one at77040
theorem at77041p0 : part 77041 0 = true := by decide +kernel
theorem at77041p1 : part 77041 1 = true := by decide +kernel
theorem at77041p2 : part 77041 2 = true := by decide +kernel
theorem at77041p3 : part 77041 3 = true := by decide +kernel
theorem tested77041 : Done 77041 77042 := one (join at77041p0 at77041p1 at77041p2 at77041p3)
theorem at77042 : batch kept 77042 2 = true := by decide +kernel
theorem tested77042 : Done 77042 77044 := lane at77042
theorem at77044p0 : part 77044 0 = true := by decide +kernel
theorem at77044p1 : part 77044 1 = true := by decide +kernel
theorem at77044p2 : part 77044 2 = true := by decide +kernel
theorem at77044p3 : part 77044 3 = true := by decide +kernel
theorem tested77044 : Done 77044 77045 := one (join at77044p0 at77044p1 at77044p2 at77044p3)
theorem at77045 : batch kept 77045 2 = true := by decide +kernel
theorem tested77045 : Done 77045 77047 := lane at77045
theorem at77047 : batch kept 77047 2 = true := by decide +kernel
theorem tested77047 : Done 77047 77049 := lane at77047
theorem at77049 : job kept 77049 = true := by decide +kernel
theorem tested77049 : Done 77049 77050 := one at77049
theorem at77050 : job kept 77050 = true := by decide +kernel
theorem tested77050 : Done 77050 77051 := one at77050
theorem at77051 : batch kept 77051 3 = true := by decide +kernel
theorem tested77051 : Done 77051 77054 := lane at77051
theorem at77054 : batch kept 77054 2 = true := by decide +kernel
theorem tested77054 : Done 77054 77056 := lane at77054
theorem at77056 : job kept 77056 = true := by decide +kernel
theorem tested77056 : Done 77056 77057 := one at77056
theorem at77057 : batch kept 77057 2 = true := by decide +kernel
theorem tested77057 : Done 77057 77059 := lane at77057
theorem at77059 : batch kept 77059 2 = true := by decide +kernel
theorem tested77059 : Done 77059 77061 := lane at77059
theorem at77061 : job kept 77061 = true := by decide +kernel
theorem tested77061 : Done 77061 77062 := one at77061
theorem at77062 : batch kept 77062 2 = true := by decide +kernel
theorem tested77062 : Done 77062 77064 := lane at77062
theorem at77064 : job kept 77064 = true := by decide +kernel
theorem tested77064 : Done 77064 77065 := one at77064
theorem at77065p0 : part 77065 0 = true := by decide +kernel
theorem at77065p1 : part 77065 1 = true := by decide +kernel
theorem at77065p2 : part 77065 2 = true := by decide +kernel
theorem at77065p3 : part 77065 3 = true := by decide +kernel
theorem tested77065 : Done 77065 77066 := one (join at77065p0 at77065p1 at77065p2 at77065p3)
theorem at77066 : batch kept 77066 2 = true := by decide +kernel
theorem tested77066 : Done 77066 77068 := lane at77066
theorem at77068 : batch kept 77068 2 = true := by decide +kernel
theorem tested77068 : Done 77068 77070 := lane at77068
theorem at77070 : job kept 77070 = true := by decide +kernel
theorem tested77070 : Done 77070 77071 := one at77070
theorem at77071 : job kept 77071 = true := by decide +kernel
theorem tested77071 : Done 77071 77072 := one at77071
theorem at77072 : job kept 77072 = true := by decide +kernel
theorem tested77072 : Done 77072 77073 := one at77072
theorem at77073 : job kept 77073 = true := by decide +kernel
theorem tested77073 : Done 77073 77074 := one at77073
theorem at77074 : job kept 77074 = true := by decide +kernel
theorem tested77074 : Done 77074 77075 := one at77074
theorem at77075 : job kept 77075 = true := by decide +kernel
theorem tested77075 : Done 77075 77076 := one at77075
theorem at77076 : job kept 77076 = true := by decide +kernel
theorem tested77076 : Done 77076 77077 := one at77076
theorem at77077 : batch kept 77077 3 = true := by decide +kernel
theorem tested77077 : Done 77077 77080 := lane at77077
theorem at77080 : job kept 77080 = true := by decide +kernel
theorem tested77080 : Done 77080 77081 := one at77080
theorem at77081 : batch kept 77081 2 = true := by decide +kernel
theorem tested77081 : Done 77081 77083 := lane at77081
theorem at77083 : batch kept 77083 2 = true := by decide +kernel
theorem tested77083 : Done 77083 77085 := lane at77083
theorem at77085 : job kept 77085 = true := by decide +kernel
theorem tested77085 : Done 77085 77086 := one at77085
theorem at77086 : job kept 77086 = true := by decide +kernel
theorem tested77086 : Done 77086 77087 := one at77086
theorem at77087 : batch kept 77087 2 = true := by decide +kernel
theorem tested77087 : Done 77087 77089 := lane at77087
theorem at77089p0 : part 77089 0 = true := by decide +kernel
theorem at77089p1 : part 77089 1 = true := by decide +kernel
theorem at77089p2 : part 77089 2 = true := by decide +kernel
theorem at77089p3 : part 77089 3 = true := by decide +kernel
theorem tested77089 : Done 77089 77090 := one (join at77089p0 at77089p1 at77089p2 at77089p3)
theorem at77090 : batch kept 77090 2 = true := by decide +kernel
theorem tested77090 : Done 77090 77092 := lane at77090
theorem at77092 : job kept 77092 = true := by decide +kernel
theorem tested77092 : Done 77092 77093 := one at77092
theorem at77093 : batch kept 77093 2 = true := by decide +kernel
theorem tested77093 : Done 77093 77095 := lane at77093
theorem at77095 : batch kept 77095 2 = true := by decide +kernel
theorem tested77095 : Done 77095 77097 := lane at77095
theorem at77097 : job kept 77097 = true := by decide +kernel
theorem tested77097 : Done 77097 77098 := one at77097
theorem at77098 : batch kept 77098 2 = true := by decide +kernel
theorem tested77098 : Done 77098 77100 := lane at77098
theorem at77100 : job kept 77100 = true := by decide +kernel
theorem tested77100 : Done 77100 77101 := one at77100
theorem at77101 : batch kept 77101 3 = true := by decide +kernel
theorem tested77101 : Done 77101 77104 := lane at77101
theorem at77104p0 : part 77104 0 = true := by decide +kernel
theorem at77104p1 : part 77104 1 = true := by decide +kernel
theorem at77104p2 : part 77104 2 = true := by decide +kernel
theorem at77104p3 : part 77104 3 = true := by decide +kernel
theorem tested77104 : Done 77104 77105 := one (join at77104p0 at77104p1 at77104p2 at77104p3)
theorem at77105 : job kept 77105 = true := by decide +kernel
theorem tested77105 : Done 77105 77106 := one at77105
theorem at77106 : job kept 77106 = true := by decide +kernel
theorem tested77106 : Done 77106 77107 := one at77106
theorem at77107 : batch kept 77107 3 = true := by decide +kernel
theorem tested77107 : Done 77107 77110 := lane at77107
theorem at77110 : batch kept 77110 2 = true := by decide +kernel
theorem tested77110 : Done 77110 77112 := lane at77110
theorem at77112 : job kept 77112 = true := by decide +kernel
theorem tested77112 : Done 77112 77113 := one at77112
theorem at77113 : job kept 77113 = true := by decide +kernel
theorem tested77113 : Done 77113 77114 := one at77113
theorem at77114 : batch kept 77114 2 = true := by decide +kernel
theorem tested77114 : Done 77114 77116 := lane at77114
theorem at77116 : job kept 77116 = true := by decide +kernel
theorem tested77116 : Done 77116 77117 := one at77116
theorem at77117 : batch kept 77117 2 = true := by decide +kernel
theorem tested77117 : Done 77117 77119 := lane at77117
theorem at77119 : batch kept 77119 2 = true := by decide +kernel
theorem tested77119 : Done 77119 77121 := lane at77119
theorem at77121 : job kept 77121 = true := by decide +kernel
theorem tested77121 : Done 77121 77122 := one at77121
theorem at77122 : batch kept 77122 2 = true := by decide +kernel
theorem tested77122 : Done 77122 77124 := lane at77122
theorem at77124 : job kept 77124 = true := by decide +kernel
theorem tested77124 : Done 77124 77125 := one at77124
theorem at77125 : batch kept 77125 2 = true := by decide +kernel
theorem tested77125 : Done 77125 77127 := lane at77125
theorem at77127 : job kept 77127 = true := by decide +kernel
theorem tested77127 : Done 77127 77128 := one at77127
theorem at77128 : job kept 77128 = true := by decide +kernel
theorem tested77128 : Done 77128 77129 := one at77128
theorem at77129 : batch kept 77129 2 = true := by decide +kernel
theorem tested77129 : Done 77129 77131 := lane at77129
theorem at77131 : batch kept 77131 3 = true := by decide +kernel
theorem tested77131 : Done 77131 77134 := lane at77131
theorem at77134 : job kept 77134 = true := by decide +kernel
theorem tested77134 : Done 77134 77135 := one at77134
theorem at77135 : job kept 77135 = true := by decide +kernel
theorem tested77135 : Done 77135 77136 := one at77135
theorem at77136 : job kept 77136 = true := by decide +kernel
theorem tested77136 : Done 77136 77137 := one at77136
theorem at77137 : job kept 77137 = true := by decide +kernel
theorem tested77137 : Done 77137 77138 := one at77137
theorem at77138 : batch kept 77138 2 = true := by decide +kernel
theorem tested77138 : Done 77138 77140 := lane at77138
theorem at77140 : job kept 77140 = true := by decide +kernel
theorem tested77140 : Done 77140 77141 := one at77140
theorem at77141 : batch kept 77141 3 = true := by decide +kernel
theorem tested77141 : Done 77141 77144 := lane at77141
theorem at77144 : job kept 77144 = true := by decide +kernel
theorem tested77144 : Done 77144 77145 := one at77144
theorem at77145 : job kept 77145 = true := by decide +kernel
theorem tested77145 : Done 77145 77146 := one at77145
theorem at77146 : job kept 77146 = true := by decide +kernel
theorem tested77146 : Done 77146 77147 := one at77146
theorem at77147 : batch kept 77147 2 = true := by decide +kernel
theorem tested77147 : Done 77147 77149 := lane at77147
theorem at77149 : job kept 77149 = true := by decide +kernel
theorem tested77149 : Done 77149 77150 := one at77149
theorem at77150 : batch kept 77150 2 = true := by decide +kernel
theorem tested77150 : Done 77150 77152 := lane at77150
theorem at77152 : job kept 77152 = true := by decide +kernel
theorem tested77152 : Done 77152 77153 := one at77152
theorem at77153 : job kept 77153 = true := by decide +kernel
theorem tested77153 : Done 77153 77154 := one at77153
theorem at77154 : job kept 77154 = true := by decide +kernel
theorem tested77154 : Done 77154 77155 := one at77154
theorem at77155 : job kept 77155 = true := by decide +kernel
theorem tested77155 : Done 77155 77156 := one at77155
theorem at77156 : batch kept 77156 2 = true := by decide +kernel
theorem tested77156 : Done 77156 77158 := lane at77156
theorem at77158 : batch kept 77158 2 = true := by decide +kernel
theorem tested77158 : Done 77158 77160 := lane at77158
theorem at77160 : job kept 77160 = true := by decide +kernel
theorem tested77160 : Done 77160 77161 := one at77160
theorem at77161p0 : part 77161 0 = true := by decide +kernel
theorem at77161p1 : part 77161 1 = true := by decide +kernel
theorem at77161p2 : part 77161 2 = true := by decide +kernel
theorem at77161p3 : part 77161 3 = true := by decide +kernel
theorem tested77161 : Done 77161 77162 := one (join at77161p0 at77161p1 at77161p2 at77161p3)
theorem at77162 : batch kept 77162 2 = true := by decide +kernel
theorem tested77162 : Done 77162 77164 := lane at77162
theorem at77164 : job kept 77164 = true := by decide +kernel
theorem tested77164 : Done 77164 77165 := one at77164
theorem at77165 : batch kept 77165 2 = true := by decide +kernel
theorem tested77165 : Done 77165 77167 := lane at77165
theorem at77167 : batch kept 77167 2 = true := by decide +kernel
theorem tested77167 : Done 77167 77169 := lane at77167
theorem at77169 : job kept 77169 = true := by decide +kernel
theorem tested77169 : Done 77169 77170 := one at77169
theorem at77170 : job kept 77170 = true := by decide +kernel
theorem tested77170 : Done 77170 77171 := one at77170
theorem at77171 : batch kept 77171 3 = true := by decide +kernel
theorem tested77171 : Done 77171 77174 := lane at77171
theorem at77174 : batch kept 77174 2 = true := by decide +kernel
theorem tested77174 : Done 77174 77176 := lane at77174
theorem at77176p0 : part 77176 0 = true := by decide +kernel
theorem at77176p1 : part 77176 1 = true := by decide +kernel
theorem at77176p2 : part 77176 2 = true := by decide +kernel
theorem at77176p3 : part 77176 3 = true := by decide +kernel
theorem tested77176 : Done 77176 77177 := one (join at77176p0 at77176p1 at77176p2 at77176p3)
theorem at77177 : batch kept 77177 2 = true := by decide +kernel
theorem tested77177 : Done 77177 77179 := lane at77177
theorem at77179 : batch kept 77179 2 = true := by decide +kernel
theorem tested77179 : Done 77179 77181 := lane at77179
theorem at77181 : job kept 77181 = true := by decide +kernel
theorem tested77181 : Done 77181 77182 := one at77181
theorem at77182 : batch kept 77182 2 = true := by decide +kernel
theorem tested77182 : Done 77182 77184 := lane at77182
theorem at77184 : job kept 77184 = true := by decide +kernel
theorem tested77184 : Done 77184 77185 := one at77184
theorem at77185 : job kept 77185 = true := by decide +kernel
theorem tested77185 : Done 77185 77186 := one at77185
theorem at77186 : batch kept 77186 2 = true := by decide +kernel
theorem tested77186 : Done 77186 77188 := lane at77186
theorem at77188 : job kept 77188 = true := by decide +kernel
theorem tested77188 : Done 77188 77189 := one at77188
theorem at77189 : batch kept 77189 2 = true := by decide +kernel
theorem tested77189 : Done 77189 77191 := lane at77189
theorem at77191 : job kept 77191 = true := by decide +kernel
theorem tested77191 : Done 77191 77192 := one at77191
theorem at77192 : batch kept 77192 2 = true := by decide +kernel
theorem tested77192 : Done 77192 77194 := lane at77192
theorem at77194 : job kept 77194 = true := by decide +kernel
theorem tested77194 : Done 77194 77195 := one at77194
theorem at77195 : batch kept 77195 2 = true := by decide +kernel
theorem tested77195 : Done 77195 77197 := lane at77195
theorem at77197 : batch kept 77197 3 = true := by decide +kernel
theorem tested77197 : Done 77197 77200 := lane at77197
theorem at77200 : job kept 77200 = true := by decide +kernel
theorem tested77200 : Done 77200 77201 := one at77200
theorem at77201 : batch kept 77201 2 = true := by decide +kernel
theorem tested77201 : Done 77201 77203 := lane at77201
theorem at77203 : batch kept 77203 2 = true := by decide +kernel
theorem tested77203 : Done 77203 77205 := lane at77203
theorem at77205 : job kept 77205 = true := by decide +kernel
theorem tested77205 : Done 77205 77206 := one at77205
theorem at77206 : job kept 77206 = true := by decide +kernel
theorem tested77206 : Done 77206 77207 := one at77206
theorem at77207 : batch kept 77207 2 = true := by decide +kernel
theorem tested77207 : Done 77207 77209 := lane at77207
theorem at77209p0 : part 77209 0 = true := by decide +kernel
theorem at77209p1 : part 77209 1 = true := by decide +kernel
theorem at77209p2 : part 77209 2 = true := by decide +kernel
theorem at77209p3 : part 77209 3 = true := by decide +kernel
theorem tested77209 : Done 77209 77210 := one (join at77209p0 at77209p1 at77209p2 at77209p3)
theorem at77210 : batch kept 77210 2 = true := by decide +kernel
theorem tested77210 : Done 77210 77212 := lane at77210
theorem at77212 : job kept 77212 = true := by decide +kernel
theorem tested77212 : Done 77212 77213 := one at77212
theorem at77213 : batch kept 77213 3 = true := by decide +kernel
theorem tested77213 : Done 77213 77216 := lane at77213
theorem at77216 : job kept 77216 = true := by decide +kernel
theorem tested77216 : Done 77216 77217 := one at77216
theorem at77217 : job kept 77217 = true := by decide +kernel
theorem tested77217 : Done 77217 77218 := one at77217
theorem at77218 : job kept 77218 = true := by decide +kernel
theorem tested77218 : Done 77218 77219 := one at77218
theorem at77219 : batch kept 77219 2 = true := by decide +kernel
theorem tested77219 : Done 77219 77221 := lane at77219
theorem at77221 : batch kept 77221 3 = true := by decide +kernel
theorem tested77221 : Done 77221 77224 := lane at77221
theorem at77224 : job kept 77224 = true := by decide +kernel
theorem tested77224 : Done 77224 77225 := one at77224
theorem at77225 : job kept 77225 = true := by decide +kernel
theorem tested77225 : Done 77225 77226 := one at77225
theorem at77226 : job kept 77226 = true := by decide +kernel
theorem tested77226 : Done 77226 77227 := one at77226
theorem at77227 : batch kept 77227 3 = true := by decide +kernel
theorem tested77227 : Done 77227 77230 := lane at77227
theorem at77230 : job kept 77230 = true := by decide +kernel
theorem tested77230 : Done 77230 77231 := one at77230
theorem at77231 : batch kept 77231 2 = true := by decide +kernel
theorem tested77231 : Done 77231 77233 := lane at77231
theorem at77233 : job kept 77233 = true := by decide +kernel
theorem tested77233 : Done 77233 77234 := one at77233
theorem at77234 : batch kept 77234 2 = true := by decide +kernel
theorem tested77234 : Done 77234 77236 := lane at77234
theorem at77236 : job kept 77236 = true := by decide +kernel
theorem tested77236 : Done 77236 77237 := one at77236
theorem at77237 : batch kept 77237 2 = true := by decide +kernel
theorem tested77237 : Done 77237 77239 := lane at77237
theorem at77239 : job kept 77239 = true := by decide +kernel
theorem tested77239 : Done 77239 77240 := one at77239

theorem page76863 : Done 76863 77240 :=
  (pair (pair (pair (pair (pair (pair (pair tested76863 (pair tested76864 tested76865)) (pair (pair tested76866 tested76867) (pair tested76870 tested76872))) (pair (pair (pair tested76873 tested76874) (pair tested76876 tested76877)) (pair (pair tested76880 tested76881) (pair tested76882 tested76884)))) (pair (pair (pair (pair tested76885 tested76888) (pair tested76889 tested76890)) (pair (pair tested76891 tested76894) (pair tested76895 tested76896))) (pair (pair (pair tested76897 tested76898) (pair tested76900 tested76901)) (pair (pair tested76904 tested76905) (pair tested76906 tested76907))))) (pair (pair (pair (pair tested76909 (pair tested76911 tested76912)) (pair (pair tested76913 tested76915) (pair tested76916 tested76918))) (pair (pair (pair tested76919 tested76921) (pair tested76922 tested76924)) (pair (pair tested76925 tested76928) (pair tested76929 tested76930)))) (pair (pair (pair (pair tested76932 tested76933) (pair tested76936 tested76937)) (pair (pair tested76939 tested76940) (pair tested76942 tested76944))) (pair (pair (pair tested76945 tested76946) (pair tested76948 tested76949)) (pair (pair tested76951 tested76953) (pair tested76954 tested76955)))))) (pair (pair (pair (pair (pair tested76956 (pair tested76957 tested76959)) (pair (pair tested76960 tested76961) (pair tested76964 tested76966))) (pair (pair (pair tested76967 tested76969) (pair tested76970 tested76972)) (pair (pair tested76974 tested76975) (pair tested76977 tested76978)))) (pair (pair (pair (pair tested76979 tested76980) (pair tested76981 tested76982)) (pair (pair tested76984 tested76985) (pair tested76986 tested76987))) (pair (pair (pair tested76990 tested76992) (pair tested76993 tested76994)) (pair (pair tested76996 tested76997) (pair tested76999 tested77000))))) (pair (pair (pair (pair (pair tested77001 tested77002) (pair tested77004 tested77005)) (pair (pair tested77008 tested77009) (pair tested77010 tested77011))) (pair (pair (pair tested77014 tested77015) (pair tested77016 tested77017)) (pair (pair tested77018 tested77020) (pair tested77021 tested77023)))) (pair (pair (pair (pair tested77025 tested77026) (pair tested77027 tested77029)) (pair (pair tested77030 tested77032) (pair tested77033 tested77034))) (pair (pair (pair tested77035 tested77037) (pair tested77040 tested77041)) (pair (pair tested77042 tested77044) (pair tested77045 tested77047))))))) (pair (pair (pair (pair (pair (pair tested77049 (pair tested77050 tested77051)) (pair (pair tested77054 tested77056) (pair tested77057 tested77059))) (pair (pair (pair tested77061 tested77062) (pair tested77064 tested77065)) (pair (pair tested77066 tested77068) (pair tested77070 tested77071)))) (pair (pair (pair (pair tested77072 tested77073) (pair tested77074 tested77075)) (pair (pair tested77076 tested77077) (pair tested77080 tested77081))) (pair (pair (pair tested77083 tested77085) (pair tested77086 tested77087)) (pair (pair tested77089 tested77090) (pair tested77092 tested77093))))) (pair (pair (pair (pair tested77095 (pair tested77097 tested77098)) (pair (pair tested77100 tested77101) (pair tested77104 tested77105))) (pair (pair (pair tested77106 tested77107) (pair tested77110 tested77112)) (pair (pair tested77113 tested77114) (pair tested77116 tested77117)))) (pair (pair (pair (pair tested77119 tested77121) (pair tested77122 tested77124)) (pair (pair tested77125 tested77127) (pair tested77128 tested77129))) (pair (pair (pair tested77131 tested77134) (pair tested77135 tested77136)) (pair (pair tested77137 tested77138) (pair tested77140 tested77141)))))) (pair (pair (pair (pair (pair tested77144 (pair tested77145 tested77146)) (pair (pair tested77147 tested77149) (pair tested77150 tested77152))) (pair (pair (pair tested77153 tested77154) (pair tested77155 tested77156)) (pair (pair tested77158 tested77160) (pair tested77161 tested77162)))) (pair (pair (pair (pair tested77164 tested77165) (pair tested77167 tested77169)) (pair (pair tested77170 tested77171) (pair tested77174 tested77176))) (pair (pair (pair tested77177 tested77179) (pair tested77181 tested77182)) (pair (pair tested77184 tested77185) (pair tested77186 tested77188))))) (pair (pair (pair (pair (pair tested77189 tested77191) (pair tested77192 tested77194)) (pair (pair tested77195 tested77197) (pair tested77200 tested77201))) (pair (pair (pair tested77203 tested77205) (pair tested77206 tested77207)) (pair (pair tested77209 tested77210) (pair tested77212 tested77213)))) (pair (pair (pair (pair tested77216 tested77217) (pair tested77218 tested77219)) (pair (pair tested77221 tested77224) (pair tested77225 tested77226))) (pair (pair (pair tested77227 tested77230) (pair tested77231 tested77233)) (pair (pair tested77234 tested77236) (pair tested77237 tested77239))))))))

end A366724.Junco
#print axioms A366724.Junco.page76863
