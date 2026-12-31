import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at61874 : batch kept 61874 2 = true := by decide +kernel
theorem tested61874 : Done 61874 61876 := lane at61874
theorem at61876p0 : part 61876 0 = true := by decide +kernel
theorem at61876p1 : part 61876 1 = true := by decide +kernel
theorem at61876p2 : part 61876 2 = true := by decide +kernel
theorem at61876p3 : part 61876 3 = true := by decide +kernel
theorem tested61876 : Done 61876 61877 := one (join at61876p0 at61876p1 at61876p2 at61876p3)
theorem at61877 : batch kept 61877 2 = true := by decide +kernel
theorem tested61877 : Done 61877 61879 := lane at61877
theorem at61879 : job kept 61879 = true := by decide +kernel
theorem tested61879 : Done 61879 61880 := one at61879
theorem at61880 : job kept 61880 = true := by decide +kernel
theorem tested61880 : Done 61880 61881 := one at61880
theorem at61881p0 : part 61881 0 = true := by decide +kernel
theorem at61881p1 : part 61881 1 = true := by decide +kernel
theorem at61881p2 : part 61881 2 = true := by decide +kernel
theorem at61881p3 : part 61881 3 = true := by decide +kernel
theorem tested61881 : Done 61881 61882 := one (join at61881p0 at61881p1 at61881p2 at61881p3)
theorem at61882 : job kept 61882 = true := by decide +kernel
theorem tested61882 : Done 61882 61883 := one at61882
theorem at61883 : job kept 61883 = true := by decide +kernel
theorem tested61883 : Done 61883 61884 := one at61883
theorem at61884 : job kept 61884 = true := by decide +kernel
theorem tested61884 : Done 61884 61885 := one at61884
theorem at61885 : job kept 61885 = true := by decide +kernel
theorem tested61885 : Done 61885 61886 := one at61885
theorem at61886 : batch kept 61886 2 = true := by decide +kernel
theorem tested61886 : Done 61886 61888 := lane at61886
theorem at61888 : job kept 61888 = true := by decide +kernel
theorem tested61888 : Done 61888 61889 := one at61888
theorem at61889 : job kept 61889 = true := by decide +kernel
theorem tested61889 : Done 61889 61890 := one at61889
theorem at61890 : job kept 61890 = true := by decide +kernel
theorem tested61890 : Done 61890 61891 := one at61890
theorem at61891 : batch kept 61891 2 = true := by decide +kernel
theorem tested61891 : Done 61891 61893 := lane at61891
theorem at61893 : job kept 61893 = true := by decide +kernel
theorem tested61893 : Done 61893 61894 := one at61893
theorem at61894 : job kept 61894 = true := by decide +kernel
theorem tested61894 : Done 61894 61895 := one at61894
theorem at61895 : job kept 61895 = true := by decide +kernel
theorem tested61895 : Done 61895 61896 := one at61895
theorem at61896 : job kept 61896 = true := by decide +kernel
theorem tested61896 : Done 61896 61897 := one at61896
theorem at61897 : job kept 61897 = true := by decide +kernel
theorem tested61897 : Done 61897 61898 := one at61897
theorem at61898 : batch kept 61898 2 = true := by decide +kernel
theorem tested61898 : Done 61898 61900 := lane at61898
theorem at61900p0 : part 61900 0 = true := by decide +kernel
theorem at61900p1 : part 61900 1 = true := by decide +kernel
theorem at61900p2 : part 61900 2 = true := by decide +kernel
theorem at61900p3 : part 61900 3 = true := by decide +kernel
theorem tested61900 : Done 61900 61901 := one (join at61900p0 at61900p1 at61900p2 at61900p3)
theorem at61901 : batch kept 61901 2 = true := by decide +kernel
theorem tested61901 : Done 61901 61903 := lane at61901
theorem at61903 : job kept 61903 = true := by decide +kernel
theorem tested61903 : Done 61903 61904 := one at61903
theorem at61904 : job kept 61904 = true := by decide +kernel
theorem tested61904 : Done 61904 61905 := one at61904
theorem at61905 : job kept 61905 = true := by decide +kernel
theorem tested61905 : Done 61905 61906 := one at61905
theorem at61906 : job kept 61906 = true := by decide +kernel
theorem tested61906 : Done 61906 61907 := one at61906
theorem at61907 : job kept 61907 = true := by decide +kernel
theorem tested61907 : Done 61907 61908 := one at61907
theorem at61908 : job kept 61908 = true := by decide +kernel
theorem tested61908 : Done 61908 61909 := one at61908
theorem at61909 : job kept 61909 = true := by decide +kernel
theorem tested61909 : Done 61909 61910 := one at61909
theorem at61910 : batch kept 61910 2 = true := by decide +kernel
theorem tested61910 : Done 61910 61912 := lane at61910
theorem at61912 : job kept 61912 = true := by decide +kernel
theorem tested61912 : Done 61912 61913 := one at61912
theorem at61913 : job kept 61913 = true := by decide +kernel
theorem tested61913 : Done 61913 61914 := one at61913
theorem at61914 : job kept 61914 = true := by decide +kernel
theorem tested61914 : Done 61914 61915 := one at61914
theorem at61915 : job kept 61915 = true := by decide +kernel
theorem tested61915 : Done 61915 61916 := one at61915
theorem at61916 : job kept 61916 = true := by decide +kernel
theorem tested61916 : Done 61916 61917 := one at61916
theorem at61917 : job kept 61917 = true := by decide +kernel
theorem tested61917 : Done 61917 61918 := one at61917
theorem at61918 : batch kept 61918 2 = true := by decide +kernel
theorem tested61918 : Done 61918 61920 := lane at61918
theorem at61920 : job kept 61920 = true := by decide +kernel
theorem tested61920 : Done 61920 61921 := one at61920
theorem at61921p0 : part 61921 0 = true := by decide +kernel
theorem at61921p1 : part 61921 1 = true := by decide +kernel
theorem at61921p2 : part 61921 2 = true := by decide +kernel
theorem at61921p3 : part 61921 3 = true := by decide +kernel
theorem tested61921 : Done 61921 61922 := one (join at61921p0 at61921p1 at61921p2 at61921p3)
theorem at61922 : batch kept 61922 2 = true := by decide +kernel
theorem tested61922 : Done 61922 61924 := lane at61922
theorem at61924p0 : part 61924 0 = true := by decide +kernel
theorem at61924p1 : part 61924 1 = true := by decide +kernel
theorem at61924p2 : part 61924 2 = true := by decide +kernel
theorem at61924p3 : part 61924 3 = true := by decide +kernel
theorem tested61924 : Done 61924 61925 := one (join at61924p0 at61924p1 at61924p2 at61924p3)
theorem at61925 : job kept 61925 = true := by decide +kernel
theorem tested61925 : Done 61925 61926 := one at61925
theorem at61926 : job kept 61926 = true := by decide +kernel
theorem tested61926 : Done 61926 61927 := one at61926
theorem at61927 : batch kept 61927 2 = true := by decide +kernel
theorem tested61927 : Done 61927 61929 := lane at61927
theorem at61929 : job kept 61929 = true := by decide +kernel
theorem tested61929 : Done 61929 61930 := one at61929
theorem at61930 : job kept 61930 = true := by decide +kernel
theorem tested61930 : Done 61930 61931 := one at61930
theorem at61931 : batch kept 61931 2 = true := by decide +kernel
theorem tested61931 : Done 61931 61933 := lane at61931
theorem at61933 : batch kept 61933 2 = true := by decide +kernel
theorem tested61933 : Done 61933 61935 := lane at61933
theorem at61935 : job kept 61935 = true := by decide +kernel
theorem tested61935 : Done 61935 61936 := one at61935
theorem at61936p0 : part 61936 0 = true := by decide +kernel
theorem at61936p1 : part 61936 1 = true := by decide +kernel
theorem at61936p2 : part 61936 2 = true := by decide +kernel
theorem at61936p3 : part 61936 3 = true := by decide +kernel
theorem tested61936 : Done 61936 61937 := one (join at61936p0 at61936p1 at61936p2 at61936p3)
theorem at61937 : job kept 61937 = true := by decide +kernel
theorem tested61937 : Done 61937 61938 := one at61937
theorem at61938 : job kept 61938 = true := by decide +kernel
theorem tested61938 : Done 61938 61939 := one at61938
theorem at61939 : job kept 61939 = true := by decide +kernel
theorem tested61939 : Done 61939 61940 := one at61939
theorem at61940 : batch kept 61940 2 = true := by decide +kernel
theorem tested61940 : Done 61940 61942 := lane at61940
theorem at61942 : job kept 61942 = true := by decide +kernel
theorem tested61942 : Done 61942 61943 := one at61942
theorem at61943 : job kept 61943 = true := by decide +kernel
theorem tested61943 : Done 61943 61944 := one at61943
theorem at61944p0 : part 61944 0 = true := by decide +kernel
theorem at61944p1 : part 61944 1 = true := by decide +kernel
theorem at61944p2 : part 61944 2 = true := by decide +kernel
theorem at61944p3 : part 61944 3 = true := by decide +kernel
theorem tested61944 : Done 61944 61945 := one (join at61944p0 at61944p1 at61944p2 at61944p3)
theorem at61945p0 : part 61945 0 = true := by decide +kernel
theorem at61945p1 : part 61945 1 = true := by decide +kernel
theorem at61945p2 : part 61945 2 = true := by decide +kernel
theorem at61945p3 : part 61945 3 = true := by decide +kernel
theorem tested61945 : Done 61945 61946 := one (join at61945p0 at61945p1 at61945p2 at61945p3)
theorem at61946 : batch kept 61946 2 = true := by decide +kernel
theorem tested61946 : Done 61946 61948 := lane at61946
theorem at61948 : job kept 61948 = true := by decide +kernel
theorem tested61948 : Done 61948 61949 := one at61948
theorem at61949 : batch kept 61949 2 = true := by decide +kernel
theorem tested61949 : Done 61949 61951 := lane at61949
theorem at61951 : job kept 61951 = true := by decide +kernel
theorem tested61951 : Done 61951 61952 := one at61951
theorem at61952 : job kept 61952 = true := by decide +kernel
theorem tested61952 : Done 61952 61953 := one at61952
theorem at61953 : job kept 61953 = true := by decide +kernel
theorem tested61953 : Done 61953 61954 := one at61953
theorem at61954 : job kept 61954 = true := by decide +kernel
theorem tested61954 : Done 61954 61955 := one at61954
theorem at61955 : job kept 61955 = true := by decide +kernel
theorem tested61955 : Done 61955 61956 := one at61955
theorem at61956p0 : part 61956 0 = true := by decide +kernel
theorem at61956p1 : part 61956 1 = true := by decide +kernel
theorem at61956p2 : part 61956 2 = true := by decide +kernel
theorem at61956p3 : part 61956 3 = true := by decide +kernel
theorem tested61956 : Done 61956 61957 := one (join at61956p0 at61956p1 at61956p2 at61956p3)
theorem at61957 : batch kept 61957 2 = true := by decide +kernel
theorem tested61957 : Done 61957 61959 := lane at61957
theorem at61959 : job kept 61959 = true := by decide +kernel
theorem tested61959 : Done 61959 61960 := one at61959
theorem at61960 : job kept 61960 = true := by decide +kernel
theorem tested61960 : Done 61960 61961 := one at61960
theorem at61961 : job kept 61961 = true := by decide +kernel
theorem tested61961 : Done 61961 61962 := one at61961
theorem at61962 : job kept 61962 = true := by decide +kernel
theorem tested61962 : Done 61962 61963 := one at61962
theorem at61963 : job kept 61963 = true := by decide +kernel
theorem tested61963 : Done 61963 61964 := one at61963
theorem at61964 : batch kept 61964 2 = true := by decide +kernel
theorem tested61964 : Done 61964 61966 := lane at61964
theorem at61966p0 : part 61966 0 = true := by decide +kernel
theorem at61966p1 : part 61966 1 = true := by decide +kernel
theorem at61966p2 : part 61966 2 = true := by decide +kernel
theorem at61966p3 : part 61966 3 = true := by decide +kernel
theorem tested61966 : Done 61966 61967 := one (join at61966p0 at61966p1 at61966p2 at61966p3)
theorem at61967 : batch kept 61967 2 = true := by decide +kernel
theorem tested61967 : Done 61967 61969 := lane at61967
theorem at61969p0 : part 61969 0 = true := by decide +kernel
theorem at61969p1 : part 61969 1 = true := by decide +kernel
theorem at61969p2 : part 61969 2 = true := by decide +kernel
theorem at61969p3 : part 61969 3 = true := by decide +kernel
theorem tested61969 : Done 61969 61970 := one (join at61969p0 at61969p1 at61969p2 at61969p3)
theorem at61970 : batch kept 61970 2 = true := by decide +kernel
theorem tested61970 : Done 61970 61972 := lane at61970
theorem at61972p0 : part 61972 0 = true := by decide +kernel
theorem at61972p1 : part 61972 1 = true := by decide +kernel
theorem at61972p2 : part 61972 2 = true := by decide +kernel
theorem at61972p3 : part 61972 3 = true := by decide +kernel
theorem tested61972 : Done 61972 61973 := one (join at61972p0 at61972p1 at61972p2 at61972p3)
theorem at61973 : batch kept 61973 2 = true := by decide +kernel
theorem tested61973 : Done 61973 61975 := lane at61973
theorem at61975 : batch kept 61975 2 = true := by decide +kernel
theorem tested61975 : Done 61975 61977 := lane at61975
theorem at61977 : job kept 61977 = true := by decide +kernel
theorem tested61977 : Done 61977 61978 := one at61977
theorem at61978 : batch kept 61978 2 = true := by decide +kernel
theorem tested61978 : Done 61978 61980 := lane at61978
theorem at61980 : job kept 61980 = true := by decide +kernel
theorem tested61980 : Done 61980 61981 := one at61980
theorem at61981 : batch kept 61981 2 = true := by decide +kernel
theorem tested61981 : Done 61981 61983 := lane at61981
theorem at61983 : job kept 61983 = true := by decide +kernel
theorem tested61983 : Done 61983 61984 := one at61983
theorem at61984p0 : part 61984 0 = true := by decide +kernel
theorem at61984p1 : part 61984 1 = true := by decide +kernel
theorem at61984p2 : part 61984 2 = true := by decide +kernel
theorem at61984p3 : part 61984 3 = true := by decide +kernel
theorem tested61984 : Done 61984 61985 := one (join at61984p0 at61984p1 at61984p2 at61984p3)
theorem at61985 : job kept 61985 = true := by decide +kernel
theorem tested61985 : Done 61985 61986 := one at61985
theorem at61986 : job kept 61986 = true := by decide +kernel
theorem tested61986 : Done 61986 61987 := one at61986
theorem at61987 : batch kept 61987 2 = true := by decide +kernel
theorem tested61987 : Done 61987 61989 := lane at61987
theorem at61989 : job kept 61989 = true := by decide +kernel
theorem tested61989 : Done 61989 61990 := one at61989
theorem at61990 : job kept 61990 = true := by decide +kernel
theorem tested61990 : Done 61990 61991 := one at61990
theorem at61991 : batch kept 61991 2 = true := by decide +kernel
theorem tested61991 : Done 61991 61993 := lane at61991
theorem at61993p0 : part 61993 0 = true := by decide +kernel
theorem at61993p1 : part 61993 1 = true := by decide +kernel
theorem at61993p2 : part 61993 2 = true := by decide +kernel
theorem at61993p3 : part 61993 3 = true := by decide +kernel
theorem tested61993 : Done 61993 61994 := one (join at61993p0 at61993p1 at61993p2 at61993p3)
theorem at61994 : batch kept 61994 2 = true := by decide +kernel
theorem tested61994 : Done 61994 61996 := lane at61994
theorem at61996p0 : part 61996 0 = true := by decide +kernel
theorem at61996p1 : part 61996 1 = true := by decide +kernel
theorem at61996p2 : part 61996 2 = true := by decide +kernel
theorem at61996p3 : part 61996 3 = true := by decide +kernel
theorem tested61996 : Done 61996 61997 := one (join at61996p0 at61996p1 at61996p2 at61996p3)
theorem at61997 : batch kept 61997 2 = true := by decide +kernel
theorem tested61997 : Done 61997 61999 := lane at61997
theorem at61999 : job kept 61999 = true := by decide +kernel
theorem tested61999 : Done 61999 62000 := one at61999
theorem at62000 : job kept 62000 = true := by decide +kernel
theorem tested62000 : Done 62000 62001 := one at62000
theorem at62001p0 : part 62001 0 = true := by decide +kernel
theorem at62001p1 : part 62001 1 = true := by decide +kernel
theorem at62001p2 : part 62001 2 = true := by decide +kernel
theorem at62001p3 : part 62001 3 = true := by decide +kernel
theorem tested62001 : Done 62001 62002 := one (join at62001p0 at62001p1 at62001p2 at62001p3)
theorem at62002 : batch kept 62002 2 = true := by decide +kernel
theorem tested62002 : Done 62002 62004 := lane at62002
theorem at62004 : job kept 62004 = true := by decide +kernel
theorem tested62004 : Done 62004 62005 := one at62004
theorem at62005 : job kept 62005 = true := by decide +kernel
theorem tested62005 : Done 62005 62006 := one at62005
theorem at62006 : batch kept 62006 2 = true := by decide +kernel
theorem tested62006 : Done 62006 62008 := lane at62006
theorem at62008 : job kept 62008 = true := by decide +kernel
theorem tested62008 : Done 62008 62009 := one at62008
theorem at62009 : job kept 62009 = true := by decide +kernel
theorem tested62009 : Done 62009 62010 := one at62009
theorem at62010 : job kept 62010 = true := by decide +kernel
theorem tested62010 : Done 62010 62011 := one at62010
theorem at62011 : job kept 62011 = true := by decide +kernel
theorem tested62011 : Done 62011 62012 := one at62011
theorem at62012 : batch kept 62012 2 = true := by decide +kernel
theorem tested62012 : Done 62012 62014 := lane at62012
theorem at62014p0 : part 62014 0 = true := by decide +kernel
theorem at62014p1 : part 62014 1 = true := by decide +kernel
theorem at62014p2 : part 62014 2 = true := by decide +kernel
theorem at62014p3 : part 62014 3 = true := by decide +kernel
theorem tested62014 : Done 62014 62015 := one (join at62014p0 at62014p1 at62014p2 at62014p3)
theorem at62015 : job kept 62015 = true := by decide +kernel
theorem tested62015 : Done 62015 62016 := one at62015
theorem at62016 : job kept 62016 = true := by decide +kernel
theorem tested62016 : Done 62016 62017 := one at62016
theorem at62017 : job kept 62017 = true := by decide +kernel
theorem tested62017 : Done 62017 62018 := one at62017
theorem at62018 : batch kept 62018 2 = true := by decide +kernel
theorem tested62018 : Done 62018 62020 := lane at62018
theorem at62020 : job kept 62020 = true := by decide +kernel
theorem tested62020 : Done 62020 62021 := one at62020
theorem at62021 : batch kept 62021 2 = true := by decide +kernel
theorem tested62021 : Done 62021 62023 := lane at62021
theorem at62023 : batch kept 62023 2 = true := by decide +kernel
theorem tested62023 : Done 62023 62025 := lane at62023
theorem at62025 : job kept 62025 = true := by decide +kernel
theorem tested62025 : Done 62025 62026 := one at62025
theorem at62026p0 : part 62026 0 = true := by decide +kernel
theorem at62026p1 : part 62026 1 = true := by decide +kernel
theorem at62026p2 : part 62026 2 = true := by decide +kernel
theorem at62026p3 : part 62026 3 = true := by decide +kernel
theorem tested62026 : Done 62026 62027 := one (join at62026p0 at62026p1 at62026p2 at62026p3)
theorem at62027 : job kept 62027 = true := by decide +kernel
theorem tested62027 : Done 62027 62028 := one at62027
theorem at62028 : job kept 62028 = true := by decide +kernel
theorem tested62028 : Done 62028 62029 := one at62028
theorem at62029 : job kept 62029 = true := by decide +kernel
theorem tested62029 : Done 62029 62030 := one at62029
theorem at62030 : batch kept 62030 2 = true := by decide +kernel
theorem tested62030 : Done 62030 62032 := lane at62030
theorem at62032 : job kept 62032 = true := by decide +kernel
theorem tested62032 : Done 62032 62033 := one at62032
theorem at62033 : job kept 62033 = true := by decide +kernel
theorem tested62033 : Done 62033 62034 := one at62033
theorem at62034 : job kept 62034 = true := by decide +kernel
theorem tested62034 : Done 62034 62035 := one at62034
theorem at62035 : job kept 62035 = true := by decide +kernel
theorem tested62035 : Done 62035 62036 := one at62035
theorem at62036 : batch kept 62036 2 = true := by decide +kernel
theorem tested62036 : Done 62036 62038 := lane at62036
theorem at62038 : batch kept 62038 2 = true := by decide +kernel
theorem tested62038 : Done 62038 62040 := lane at62038
theorem at62040 : job kept 62040 = true := by decide +kernel
theorem tested62040 : Done 62040 62041 := one at62040
theorem at62041p0 : part 62041 0 = true := by decide +kernel
theorem at62041p1 : part 62041 1 = true := by decide +kernel
theorem at62041p2 : part 62041 2 = true := by decide +kernel
theorem at62041p3 : part 62041 3 = true := by decide +kernel
theorem tested62041 : Done 62041 62042 := one (join at62041p0 at62041p1 at62041p2 at62041p3)
theorem at62042 : batch kept 62042 2 = true := by decide +kernel
theorem tested62042 : Done 62042 62044 := lane at62042
theorem at62044p0 : part 62044 0 = true := by decide +kernel
theorem at62044p1 : part 62044 1 = true := by decide +kernel
theorem at62044p2 : part 62044 2 = true := by decide +kernel
theorem at62044p3 : part 62044 3 = true := by decide +kernel
theorem tested62044 : Done 62044 62045 := one (join at62044p0 at62044p1 at62044p2 at62044p3)
theorem at62045 : batch kept 62045 2 = true := by decide +kernel
theorem tested62045 : Done 62045 62047 := lane at62045
theorem at62047 : batch kept 62047 2 = true := by decide +kernel
theorem tested62047 : Done 62047 62049 := lane at62047
theorem at62049p0 : part 62049 0 = true := by decide +kernel
theorem at62049p1 : part 62049 1 = true := by decide +kernel
theorem at62049p2 : part 62049 2 = true := by decide +kernel
theorem at62049p3 : part 62049 3 = true := by decide +kernel
theorem tested62049 : Done 62049 62050 := one (join at62049p0 at62049p1 at62049p2 at62049p3)
theorem at62050 : job kept 62050 = true := by decide +kernel
theorem tested62050 : Done 62050 62051 := one at62050
theorem at62051 : job kept 62051 = true := by decide +kernel
theorem tested62051 : Done 62051 62052 := one at62051
theorem at62052 : job kept 62052 = true := by decide +kernel
theorem tested62052 : Done 62052 62053 := one at62052
theorem at62053 : batch kept 62053 2 = true := by decide +kernel
theorem tested62053 : Done 62053 62055 := lane at62053
theorem at62055 : job kept 62055 = true := by decide +kernel
theorem tested62055 : Done 62055 62056 := one at62055
theorem at62056p0 : part 62056 0 = true := by decide +kernel
theorem at62056p1 : part 62056 1 = true := by decide +kernel
theorem at62056p2 : part 62056 2 = true := by decide +kernel
theorem at62056p3 : part 62056 3 = true := by decide +kernel
theorem tested62056 : Done 62056 62057 := one (join at62056p0 at62056p1 at62056p2 at62056p3)
theorem at62057 : batch kept 62057 2 = true := by decide +kernel
theorem tested62057 : Done 62057 62059 := lane at62057
theorem at62059 : job kept 62059 = true := by decide +kernel
theorem tested62059 : Done 62059 62060 := one at62059
theorem at62060 : job kept 62060 = true := by decide +kernel
theorem tested62060 : Done 62060 62061 := one at62060
theorem at62061 : job kept 62061 = true := by decide +kernel
theorem tested62061 : Done 62061 62062 := one at62061
theorem at62062 : batch kept 62062 2 = true := by decide +kernel
theorem tested62062 : Done 62062 62064 := lane at62062
theorem at62064 : job kept 62064 = true := by decide +kernel
theorem tested62064 : Done 62064 62065 := one at62064
theorem at62065p0 : part 62065 0 = true := by decide +kernel
theorem at62065p1 : part 62065 1 = true := by decide +kernel
theorem at62065p2 : part 62065 2 = true := by decide +kernel
theorem at62065p3 : part 62065 3 = true := by decide +kernel
theorem tested62065 : Done 62065 62066 := one (join at62065p0 at62065p1 at62065p2 at62065p3)
theorem at62066 : batch kept 62066 2 = true := by decide +kernel
theorem tested62066 : Done 62066 62068 := lane at62066
theorem at62068p0 : part 62068 0 = true := by decide +kernel
theorem at62068p1 : part 62068 1 = true := by decide +kernel
theorem at62068p2 : part 62068 2 = true := by decide +kernel
theorem at62068p3 : part 62068 3 = true := by decide +kernel
theorem tested62068 : Done 62068 62069 := one (join at62068p0 at62068p1 at62068p2 at62068p3)
theorem at62069 : job kept 62069 = true := by decide +kernel
theorem tested62069 : Done 62069 62070 := one at62069
theorem at62070 : job kept 62070 = true := by decide +kernel
theorem tested62070 : Done 62070 62071 := one at62070
theorem at62071 : job kept 62071 = true := by decide +kernel
theorem tested62071 : Done 62071 62072 := one at62071
theorem at62072 : job kept 62072 = true := by decide +kernel
theorem tested62072 : Done 62072 62073 := one at62072
theorem at62073 : job kept 62073 = true := by decide +kernel
theorem tested62073 : Done 62073 62074 := one at62073
theorem at62074 : job kept 62074 = true := by decide +kernel
theorem tested62074 : Done 62074 62075 := one at62074
theorem at62075 : job kept 62075 = true := by decide +kernel
theorem tested62075 : Done 62075 62076 := one at62075
theorem at62076 : job kept 62076 = true := by decide +kernel
theorem tested62076 : Done 62076 62077 := one at62076
theorem at62077 : batch kept 62077 2 = true := by decide +kernel
theorem tested62077 : Done 62077 62079 := lane at62077
theorem at62079 : job kept 62079 = true := by decide +kernel
theorem tested62079 : Done 62079 62080 := one at62079
theorem at62080 : job kept 62080 = true := by decide +kernel
theorem tested62080 : Done 62080 62081 := one at62080
theorem at62081 : job kept 62081 = true := by decide +kernel
theorem tested62081 : Done 62081 62082 := one at62081
theorem at62082 : job kept 62082 = true := by decide +kernel
theorem tested62082 : Done 62082 62083 := one at62082
theorem at62083 : job kept 62083 = true := by decide +kernel
theorem tested62083 : Done 62083 62084 := one at62083
theorem at62084 : job kept 62084 = true := by decide +kernel
theorem tested62084 : Done 62084 62085 := one at62084
theorem at62085 : job kept 62085 = true := by decide +kernel
theorem tested62085 : Done 62085 62086 := one at62085
theorem at62086 : job kept 62086 = true := by decide +kernel
theorem tested62086 : Done 62086 62087 := one at62086
theorem at62087 : batch kept 62087 2 = true := by decide +kernel
theorem tested62087 : Done 62087 62089 := lane at62087
theorem at62089p0 : part 62089 0 = true := by decide +kernel
theorem at62089p1 : part 62089 1 = true := by decide +kernel
theorem at62089p2 : part 62089 2 = true := by decide +kernel
theorem at62089p3 : part 62089 3 = true := by decide +kernel
theorem tested62089 : Done 62089 62090 := one (join at62089p0 at62089p1 at62089p2 at62089p3)
theorem at62090 : batch kept 62090 2 = true := by decide +kernel
theorem tested62090 : Done 62090 62092 := lane at62090
theorem at62092 : job kept 62092 = true := by decide +kernel
theorem tested62092 : Done 62092 62093 := one at62092
theorem at62093 : batch kept 62093 2 = true := by decide +kernel
theorem tested62093 : Done 62093 62095 := lane at62093
theorem at62095 : job kept 62095 = true := by decide +kernel
theorem tested62095 : Done 62095 62096 := one at62095
theorem at62096 : job kept 62096 = true := by decide +kernel
theorem tested62096 : Done 62096 62097 := one at62096
theorem at62097 : job kept 62097 = true := by decide +kernel
theorem tested62097 : Done 62097 62098 := one at62097
theorem at62098 : job kept 62098 = true := by decide +kernel
theorem tested62098 : Done 62098 62099 := one at62098
theorem at62099 : job kept 62099 = true := by decide +kernel
theorem tested62099 : Done 62099 62100 := one at62099
theorem at62100 : job kept 62100 = true := by decide +kernel
theorem tested62100 : Done 62100 62101 := one at62100
theorem at62101 : batch kept 62101 2 = true := by decide +kernel
theorem tested62101 : Done 62101 62103 := lane at62101
theorem at62103 : job kept 62103 = true := by decide +kernel
theorem tested62103 : Done 62103 62104 := one at62103
theorem at62104p0 : part 62104 0 = true := by decide +kernel
theorem at62104p1 : part 62104 1 = true := by decide +kernel
theorem at62104p2 : part 62104 2 = true := by decide +kernel
theorem at62104p3 : part 62104 3 = true := by decide +kernel
theorem tested62104 : Done 62104 62105 := one (join at62104p0 at62104p1 at62104p2 at62104p3)
theorem at62105 : job kept 62105 = true := by decide +kernel
theorem tested62105 : Done 62105 62106 := one at62105
theorem at62106 : job kept 62106 = true := by decide +kernel
theorem tested62106 : Done 62106 62107 := one at62106
theorem at62107 : batch kept 62107 3 = true := by decide +kernel
theorem tested62107 : Done 62107 62110 := lane at62107
theorem at62110 : job kept 62110 = true := by decide +kernel
theorem tested62110 : Done 62110 62111 := one at62110
theorem at62111 : job kept 62111 = true := by decide +kernel
theorem tested62111 : Done 62111 62112 := one at62111
theorem at62112 : job kept 62112 = true := by decide +kernel
theorem tested62112 : Done 62112 62113 := one at62112
theorem at62113p0 : part 62113 0 = true := by decide +kernel
theorem at62113p1 : part 62113 1 = true := by decide +kernel
theorem at62113p2 : part 62113 2 = true := by decide +kernel
theorem at62113p3 : part 62113 3 = true := by decide +kernel
theorem tested62113 : Done 62113 62114 := one (join at62113p0 at62113p1 at62113p2 at62113p3)
theorem at62114 : batch kept 62114 2 = true := by decide +kernel
theorem tested62114 : Done 62114 62116 := lane at62114
theorem at62116p0 : part 62116 0 = true := by decide +kernel
theorem at62116p1 : part 62116 1 = true := by decide +kernel
theorem at62116p2 : part 62116 2 = true := by decide +kernel
theorem at62116p3 : part 62116 3 = true := by decide +kernel
theorem tested62116 : Done 62116 62117 := one (join at62116p0 at62116p1 at62116p2 at62116p3)
theorem at62117 : batch kept 62117 2 = true := by decide +kernel
theorem tested62117 : Done 62117 62119 := lane at62117
theorem at62119 : job kept 62119 = true := by decide +kernel
theorem tested62119 : Done 62119 62120 := one at62119
theorem at62120 : job kept 62120 = true := by decide +kernel
theorem tested62120 : Done 62120 62121 := one at62120
theorem at62121 : job kept 62121 = true := by decide +kernel
theorem tested62121 : Done 62121 62122 := one at62121
theorem at62122 : batch kept 62122 2 = true := by decide +kernel
theorem tested62122 : Done 62122 62124 := lane at62122
theorem at62124p0 : part 62124 0 = true := by decide +kernel
theorem at62124p1 : part 62124 1 = true := by decide +kernel
theorem at62124p2 : part 62124 2 = true := by decide +kernel
theorem at62124p3 : part 62124 3 = true := by decide +kernel
theorem tested62124 : Done 62124 62125 := one (join at62124p0 at62124p1 at62124p2 at62124p3)
theorem at62125 : job kept 62125 = true := by decide +kernel
theorem tested62125 : Done 62125 62126 := one at62125
theorem at62126 : batch kept 62126 2 = true := by decide +kernel
theorem tested62126 : Done 62126 62128 := lane at62126
theorem at62128 : job kept 62128 = true := by decide +kernel
theorem tested62128 : Done 62128 62129 := one at62128
theorem at62129 : job kept 62129 = true := by decide +kernel
theorem tested62129 : Done 62129 62130 := one at62129
theorem at62130 : job kept 62130 = true := by decide +kernel
theorem tested62130 : Done 62130 62131 := one at62130
theorem at62131 : job kept 62131 = true := by decide +kernel
theorem tested62131 : Done 62131 62132 := one at62131
theorem at62132 : batch kept 62132 2 = true := by decide +kernel
theorem tested62132 : Done 62132 62134 := lane at62132
theorem at62134p0 : part 62134 0 = true := by decide +kernel
theorem at62134p1 : part 62134 1 = true := by decide +kernel
theorem at62134p2 : part 62134 2 = true := by decide +kernel
theorem at62134p3 : part 62134 3 = true := by decide +kernel
theorem tested62134 : Done 62134 62135 := one (join at62134p0 at62134p1 at62134p2 at62134p3)
theorem at62135 : job kept 62135 = true := by decide +kernel
theorem tested62135 : Done 62135 62136 := one at62135
theorem at62136 : job kept 62136 = true := by decide +kernel
theorem tested62136 : Done 62136 62137 := one at62136
theorem at62137 : job kept 62137 = true := by decide +kernel
theorem tested62137 : Done 62137 62138 := one at62137
theorem at62138 : batch kept 62138 2 = true := by decide +kernel
theorem tested62138 : Done 62138 62140 := lane at62138
theorem at62140p0 : part 62140 0 = true := by decide +kernel
theorem at62140p1 : part 62140 1 = true := by decide +kernel
theorem at62140p2 : part 62140 2 = true := by decide +kernel
theorem at62140p3 : part 62140 3 = true := by decide +kernel
theorem tested62140 : Done 62140 62141 := one (join at62140p0 at62140p1 at62140p2 at62140p3)

theorem page61874 : Done 61874 62141 :=
  (pair (pair (pair (pair (pair (pair (pair tested61874 (pair tested61876 tested61877)) (pair tested61879 (pair tested61880 tested61881))) (pair (pair tested61882 (pair tested61883 tested61884)) (pair (pair tested61885 tested61886) (pair tested61888 tested61889)))) (pair (pair (pair tested61890 (pair tested61891 tested61893)) (pair tested61894 (pair tested61895 tested61896))) (pair (pair tested61897 (pair tested61898 tested61900)) (pair (pair tested61901 tested61903) (pair tested61904 tested61905))))) (pair (pair (pair (pair tested61906 (pair tested61907 tested61908)) (pair tested61909 (pair tested61910 tested61912))) (pair (pair tested61913 (pair tested61914 tested61915)) (pair (pair tested61916 tested61917) (pair tested61918 tested61920)))) (pair (pair (pair tested61921 (pair tested61922 tested61924)) (pair tested61925 (pair tested61926 tested61927))) (pair (pair tested61929 (pair tested61930 tested61931)) (pair (pair tested61933 tested61935) (pair tested61936 tested61937)))))) (pair (pair (pair (pair (pair tested61938 (pair tested61939 tested61940)) (pair tested61942 (pair tested61943 tested61944))) (pair (pair tested61945 (pair tested61946 tested61948)) (pair (pair tested61949 tested61951) (pair tested61952 tested61953)))) (pair (pair (pair tested61954 (pair tested61955 tested61956)) (pair tested61957 (pair tested61959 tested61960))) (pair (pair tested61961 (pair tested61962 tested61963)) (pair (pair tested61964 tested61966) (pair tested61967 tested61969))))) (pair (pair (pair (pair tested61970 (pair tested61972 tested61973)) (pair tested61975 (pair tested61977 tested61978))) (pair (pair tested61980 (pair tested61981 tested61983)) (pair (pair tested61984 tested61985) (pair tested61986 tested61987)))) (pair (pair (pair tested61989 (pair tested61990 tested61991)) (pair (pair tested61993 tested61994) (pair tested61996 tested61997))) (pair (pair tested61999 (pair tested62000 tested62001)) (pair (pair tested62002 tested62004) (pair tested62005 tested62006))))))) (pair (pair (pair (pair (pair (pair tested62008 (pair tested62009 tested62010)) (pair tested62011 (pair tested62012 tested62014))) (pair (pair tested62015 (pair tested62016 tested62017)) (pair (pair tested62018 tested62020) (pair tested62021 tested62023)))) (pair (pair (pair tested62025 (pair tested62026 tested62027)) (pair tested62028 (pair tested62029 tested62030))) (pair (pair tested62032 (pair tested62033 tested62034)) (pair (pair tested62035 tested62036) (pair tested62038 tested62040))))) (pair (pair (pair (pair tested62041 (pair tested62042 tested62044)) (pair tested62045 (pair tested62047 tested62049))) (pair (pair tested62050 (pair tested62051 tested62052)) (pair (pair tested62053 tested62055) (pair tested62056 tested62057)))) (pair (pair (pair tested62059 (pair tested62060 tested62061)) (pair (pair tested62062 tested62064) (pair tested62065 tested62066))) (pair (pair tested62068 (pair tested62069 tested62070)) (pair (pair tested62071 tested62072) (pair tested62073 tested62074)))))) (pair (pair (pair (pair (pair tested62075 (pair tested62076 tested62077)) (pair tested62079 (pair tested62080 tested62081))) (pair (pair tested62082 (pair tested62083 tested62084)) (pair (pair tested62085 tested62086) (pair tested62087 tested62089)))) (pair (pair (pair tested62090 (pair tested62092 tested62093)) (pair tested62095 (pair tested62096 tested62097))) (pair (pair tested62098 (pair tested62099 tested62100)) (pair (pair tested62101 tested62103) (pair tested62104 tested62105))))) (pair (pair (pair (pair tested62106 (pair tested62107 tested62110)) (pair tested62111 (pair tested62112 tested62113))) (pair (pair tested62114 (pair tested62116 tested62117)) (pair (pair tested62119 tested62120) (pair tested62121 tested62122)))) (pair (pair (pair tested62124 (pair tested62125 tested62126)) (pair (pair tested62128 tested62129) (pair tested62130 tested62131))) (pair (pair tested62132 (pair tested62134 tested62135)) (pair (pair tested62136 tested62137) (pair tested62138 tested62140))))))))

end A366724.Junco
#print axioms A366724.Junco.page61874
