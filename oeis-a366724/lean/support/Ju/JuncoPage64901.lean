import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at64901 : batch kept 64901 2 = true := by decide +kernel
theorem tested64901 : Done 64901 64903 := lane at64901
theorem at64903 : batch kept 64903 2 = true := by decide +kernel
theorem tested64903 : Done 64903 64905 := lane at64903
theorem at64905p0 : part 64905 0 = true := by decide +kernel
theorem at64905p1 : part 64905 1 = true := by decide +kernel
theorem at64905p2 : part 64905 2 = true := by decide +kernel
theorem at64905p3 : part 64905 3 = true := by decide +kernel
theorem tested64905 : Done 64905 64906 := one (join at64905p0 at64905p1 at64905p2 at64905p3)
theorem at64906p0 : part 64906 0 = true := by decide +kernel
theorem at64906p1 : part 64906 1 = true := by decide +kernel
theorem at64906p2 : part 64906 2 = true := by decide +kernel
theorem at64906p3 : part 64906 3 = true := by decide +kernel
theorem tested64906 : Done 64906 64907 := one (join at64906p0 at64906p1 at64906p2 at64906p3)
theorem at64907 : batch kept 64907 2 = true := by decide +kernel
theorem tested64907 : Done 64907 64909 := lane at64907
theorem at64909 : job kept 64909 = true := by decide +kernel
theorem tested64909 : Done 64909 64910 := one at64909
theorem at64910 : batch kept 64910 2 = true := by decide +kernel
theorem tested64910 : Done 64910 64912 := lane at64910
theorem at64912 : job kept 64912 = true := by decide +kernel
theorem tested64912 : Done 64912 64913 := one at64912
theorem at64913 : job kept 64913 = true := by decide +kernel
theorem tested64913 : Done 64913 64914 := one at64913
theorem at64914 : job kept 64914 = true := by decide +kernel
theorem tested64914 : Done 64914 64915 := one at64914
theorem at64915 : batch kept 64915 2 = true := by decide +kernel
theorem tested64915 : Done 64915 64917 := lane at64915
theorem at64917 : job kept 64917 = true := by decide +kernel
theorem tested64917 : Done 64917 64918 := one at64917
theorem at64918 : batch kept 64918 2 = true := by decide +kernel
theorem tested64918 : Done 64918 64920 := lane at64918
theorem at64920 : job kept 64920 = true := by decide +kernel
theorem tested64920 : Done 64920 64921 := one at64920
theorem at64921p0 : part 64921 0 = true := by decide +kernel
theorem at64921p1 : part 64921 1 = true := by decide +kernel
theorem at64921p2 : part 64921 2 = true := by decide +kernel
theorem at64921p3 : part 64921 3 = true := by decide +kernel
theorem tested64921 : Done 64921 64922 := one (join at64921p0 at64921p1 at64921p2 at64921p3)
theorem at64922 : batch kept 64922 2 = true := by decide +kernel
theorem tested64922 : Done 64922 64924 := lane at64922
theorem at64924p0 : part 64924 0 = true := by decide +kernel
theorem at64924p1 : part 64924 1 = true := by decide +kernel
theorem at64924p2 : part 64924 2 = true := by decide +kernel
theorem at64924p3 : part 64924 3 = true := by decide +kernel
theorem tested64924 : Done 64924 64925 := one (join at64924p0 at64924p1 at64924p2 at64924p3)
theorem at64925 : job kept 64925 = true := by decide +kernel
theorem tested64925 : Done 64925 64926 := one at64925
theorem at64926 : job kept 64926 = true := by decide +kernel
theorem tested64926 : Done 64926 64927 := one at64926
theorem at64927 : batch kept 64927 2 = true := by decide +kernel
theorem tested64927 : Done 64927 64929 := lane at64927
theorem at64929 : job kept 64929 = true := by decide +kernel
theorem tested64929 : Done 64929 64930 := one at64929
theorem at64930 : job kept 64930 = true := by decide +kernel
theorem tested64930 : Done 64930 64931 := one at64930
theorem at64931 : job kept 64931 = true := by decide +kernel
theorem tested64931 : Done 64931 64932 := one at64931
theorem at64932 : job kept 64932 = true := by decide +kernel
theorem tested64932 : Done 64932 64933 := one at64932
theorem at64933 : job kept 64933 = true := by decide +kernel
theorem tested64933 : Done 64933 64934 := one at64933
theorem at64934 : batch kept 64934 2 = true := by decide +kernel
theorem tested64934 : Done 64934 64936 := lane at64934
theorem at64936p0 : part 64936 0 = true := by decide +kernel
theorem at64936p1 : part 64936 1 = true := by decide +kernel
theorem at64936p2 : part 64936 2 = true := by decide +kernel
theorem at64936p3 : part 64936 3 = true := by decide +kernel
theorem tested64936 : Done 64936 64937 := one (join at64936p0 at64936p1 at64936p2 at64936p3)
theorem at64937 : batch kept 64937 2 = true := by decide +kernel
theorem tested64937 : Done 64937 64939 := lane at64937
theorem at64939 : job kept 64939 = true := by decide +kernel
theorem tested64939 : Done 64939 64940 := one at64939
theorem at64940 : job kept 64940 = true := by decide +kernel
theorem tested64940 : Done 64940 64941 := one at64940
theorem at64941 : job kept 64941 = true := by decide +kernel
theorem tested64941 : Done 64941 64942 := one at64941
theorem at64942 : batch kept 64942 2 = true := by decide +kernel
theorem tested64942 : Done 64942 64944 := lane at64942
theorem at64944 : job kept 64944 = true := by decide +kernel
theorem tested64944 : Done 64944 64945 := one at64944
theorem at64945p0 : part 64945 0 = true := by decide +kernel
theorem at64945p1 : part 64945 1 = true := by decide +kernel
theorem at64945p2 : part 64945 2 = true := by decide +kernel
theorem at64945p3 : part 64945 3 = true := by decide +kernel
theorem tested64945 : Done 64945 64946 := one (join at64945p0 at64945p1 at64945p2 at64945p3)
theorem at64946 : batch kept 64946 2 = true := by decide +kernel
theorem tested64946 : Done 64946 64948 := lane at64946
theorem at64948p0 : part 64948 0 = true := by decide +kernel
theorem at64948p1 : part 64948 1 = true := by decide +kernel
theorem at64948p2 : part 64948 2 = true := by decide +kernel
theorem at64948p3 : part 64948 3 = true := by decide +kernel
theorem tested64948 : Done 64948 64949 := one (join at64948p0 at64948p1 at64948p2 at64948p3)
theorem at64949 : batch kept 64949 2 = true := by decide +kernel
theorem tested64949 : Done 64949 64951 := lane at64949
theorem at64951 : job kept 64951 = true := by decide +kernel
theorem tested64951 : Done 64951 64952 := one at64951
theorem at64952 : job kept 64952 = true := by decide +kernel
theorem tested64952 : Done 64952 64953 := one at64952
theorem at64953 : job kept 64953 = true := by decide +kernel
theorem tested64953 : Done 64953 64954 := one at64953
theorem at64954p0 : part 64954 0 = true := by decide +kernel
theorem at64954p1 : part 64954 1 = true := by decide +kernel
theorem at64954p2 : part 64954 2 = true := by decide +kernel
theorem at64954p3 : part 64954 3 = true := by decide +kernel
theorem tested64954 : Done 64954 64955 := one (join at64954p0 at64954p1 at64954p2 at64954p3)
theorem at64955 : job kept 64955 = true := by decide +kernel
theorem tested64955 : Done 64955 64956 := one at64955
theorem at64956 : job kept 64956 = true := by decide +kernel
theorem tested64956 : Done 64956 64957 := one at64956
theorem at64957 : batch kept 64957 2 = true := by decide +kernel
theorem tested64957 : Done 64957 64959 := lane at64957
theorem at64959 : job kept 64959 = true := by decide +kernel
theorem tested64959 : Done 64959 64960 := one at64959
theorem at64960 : job kept 64960 = true := by decide +kernel
theorem tested64960 : Done 64960 64961 := one at64960
theorem at64961 : job kept 64961 = true := by decide +kernel
theorem tested64961 : Done 64961 64962 := one at64961
theorem at64962 : batch kept 64962 2 = true := by decide +kernel
theorem tested64962 : Done 64962 64964 := lane at64962
theorem at64964 : batch kept 64964 2 = true := by decide +kernel
theorem tested64964 : Done 64964 64966 := lane at64964
theorem at64966p0 : part 64966 0 = true := by decide +kernel
theorem at64966p1 : part 64966 1 = true := by decide +kernel
theorem at64966p2 : part 64966 2 = true := by decide +kernel
theorem at64966p3 : part 64966 3 = true := by decide +kernel
theorem tested64966 : Done 64966 64967 := one (join at64966p0 at64966p1 at64966p2 at64966p3)
theorem at64967 : job kept 64967 = true := by decide +kernel
theorem tested64967 : Done 64967 64968 := one at64967
theorem at64968 : job kept 64968 = true := by decide +kernel
theorem tested64968 : Done 64968 64969 := one at64968
theorem at64969p0 : part 64969 0 = true := by decide +kernel
theorem at64969p1 : part 64969 1 = true := by decide +kernel
theorem at64969p2 : part 64969 2 = true := by decide +kernel
theorem at64969p3 : part 64969 3 = true := by decide +kernel
theorem tested64969 : Done 64969 64970 := one (join at64969p0 at64969p1 at64969p2 at64969p3)
theorem at64970 : batch kept 64970 2 = true := by decide +kernel
theorem tested64970 : Done 64970 64972 := lane at64970
theorem at64972 : job kept 64972 = true := by decide +kernel
theorem tested64972 : Done 64972 64973 := one at64972
theorem at64973 : batch kept 64973 2 = true := by decide +kernel
theorem tested64973 : Done 64973 64975 := lane at64973
theorem at64975 : job kept 64975 = true := by decide +kernel
theorem tested64975 : Done 64975 64976 := one at64975
theorem at64976 : job kept 64976 = true := by decide +kernel
theorem tested64976 : Done 64976 64977 := one at64976
theorem at64977 : job kept 64977 = true := by decide +kernel
theorem tested64977 : Done 64977 64978 := one at64977
theorem at64978 : batch kept 64978 2 = true := by decide +kernel
theorem tested64978 : Done 64978 64980 := lane at64978
theorem at64980 : job kept 64980 = true := by decide +kernel
theorem tested64980 : Done 64980 64981 := one at64980
theorem at64981 : batch kept 64981 2 = true := by decide +kernel
theorem tested64981 : Done 64981 64983 := lane at64981
theorem at64983 : job kept 64983 = true := by decide +kernel
theorem tested64983 : Done 64983 64984 := one at64983
theorem at64984p0 : part 64984 0 = true := by decide +kernel
theorem at64984p1 : part 64984 1 = true := by decide +kernel
theorem at64984p2 : part 64984 2 = true := by decide +kernel
theorem at64984p3 : part 64984 3 = true := by decide +kernel
theorem tested64984 : Done 64984 64985 := one (join at64984p0 at64984p1 at64984p2 at64984p3)
theorem at64985 : job kept 64985 = true := by decide +kernel
theorem tested64985 : Done 64985 64986 := one at64985
theorem at64986 : job kept 64986 = true := by decide +kernel
theorem tested64986 : Done 64986 64987 := one at64986
theorem at64987 : batch kept 64987 2 = true := by decide +kernel
theorem tested64987 : Done 64987 64989 := lane at64987
theorem at64989 : job kept 64989 = true := by decide +kernel
theorem tested64989 : Done 64989 64990 := one at64989
theorem at64990 : job kept 64990 = true := by decide +kernel
theorem tested64990 : Done 64990 64991 := one at64990
theorem at64991 : batch kept 64991 2 = true := by decide +kernel
theorem tested64991 : Done 64991 64993 := lane at64991
theorem at64993 : job kept 64993 = true := by decide +kernel
theorem tested64993 : Done 64993 64994 := one at64993
theorem at64994 : batch kept 64994 2 = true := by decide +kernel
theorem tested64994 : Done 64994 64996 := lane at64994
theorem at64996p0 : part 64996 0 = true := by decide +kernel
theorem at64996p1 : part 64996 1 = true := by decide +kernel
theorem at64996p2 : part 64996 2 = true := by decide +kernel
theorem at64996p3 : part 64996 3 = true := by decide +kernel
theorem tested64996 : Done 64996 64997 := one (join at64996p0 at64996p1 at64996p2 at64996p3)
theorem at64997 : batch kept 64997 2 = true := by decide +kernel
theorem tested64997 : Done 64997 64999 := lane at64997
theorem at64999 : job kept 64999 = true := by decide +kernel
theorem tested64999 : Done 64999 65000 := one at64999
theorem at65000 : job kept 65000 = true := by decide +kernel
theorem tested65000 : Done 65000 65001 := one at65000
theorem at65001p0 : part 65001 0 = true := by decide +kernel
theorem at65001p1 : part 65001 1 = true := by decide +kernel
theorem at65001p2 : part 65001 2 = true := by decide +kernel
theorem at65001p3 : part 65001 3 = true := by decide +kernel
theorem tested65001 : Done 65001 65002 := one (join at65001p0 at65001p1 at65001p2 at65001p3)
theorem at65002 : batch kept 65002 2 = true := by decide +kernel
theorem tested65002 : Done 65002 65004 := lane at65002
theorem at65004p0 : part 65004 0 = true := by decide +kernel
theorem at65004p1 : part 65004 1 = true := by decide +kernel
theorem at65004p2 : part 65004 2 = true := by decide +kernel
theorem at65004p3 : part 65004 3 = true := by decide +kernel
theorem tested65004 : Done 65004 65005 := one (join at65004p0 at65004p1 at65004p2 at65004p3)
theorem at65005 : batch kept 65005 3 = true := by decide +kernel
theorem tested65005 : Done 65005 65008 := lane at65005
theorem at65008 : job kept 65008 = true := by decide +kernel
theorem tested65008 : Done 65008 65009 := one at65008
theorem at65009 : job kept 65009 = true := by decide +kernel
theorem tested65009 : Done 65009 65010 := one at65009
theorem at65010 : job kept 65010 = true := by decide +kernel
theorem tested65010 : Done 65010 65011 := one at65010
theorem at65011 : job kept 65011 = true := by decide +kernel
theorem tested65011 : Done 65011 65012 := one at65011
theorem at65012 : batch kept 65012 2 = true := by decide +kernel
theorem tested65012 : Done 65012 65014 := lane at65012
theorem at65014 : job kept 65014 = true := by decide +kernel
theorem tested65014 : Done 65014 65015 := one at65014
theorem at65015 : job kept 65015 = true := by decide +kernel
theorem tested65015 : Done 65015 65016 := one at65015
theorem at65016 : job kept 65016 = true := by decide +kernel
theorem tested65016 : Done 65016 65017 := one at65016
theorem at65017p0 : part 65017 0 = true := by decide +kernel
theorem at65017p1 : part 65017 1 = true := by decide +kernel
theorem at65017p2 : part 65017 2 = true := by decide +kernel
theorem at65017p3 : part 65017 3 = true := by decide +kernel
theorem tested65017 : Done 65017 65018 := one (join at65017p0 at65017p1 at65017p2 at65017p3)
theorem at65018 : batch kept 65018 2 = true := by decide +kernel
theorem tested65018 : Done 65018 65020 := lane at65018
theorem at65020 : job kept 65020 = true := by decide +kernel
theorem tested65020 : Done 65020 65021 := one at65020
theorem at65021 : batch kept 65021 2 = true := by decide +kernel
theorem tested65021 : Done 65021 65023 := lane at65021
theorem at65023 : batch kept 65023 2 = true := by decide +kernel
theorem tested65023 : Done 65023 65025 := lane at65023
theorem at65025 : job kept 65025 = true := by decide +kernel
theorem tested65025 : Done 65025 65026 := one at65025
theorem at65026 : job kept 65026 = true := by decide +kernel
theorem tested65026 : Done 65026 65027 := one at65026
theorem at65027 : batch kept 65027 2 = true := by decide +kernel
theorem tested65027 : Done 65027 65029 := lane at65027
theorem at65029 : job kept 65029 = true := by decide +kernel
theorem tested65029 : Done 65029 65030 := one at65029
theorem at65030 : batch kept 65030 2 = true := by decide +kernel
theorem tested65030 : Done 65030 65032 := lane at65030
theorem at65032 : job kept 65032 = true := by decide +kernel
theorem tested65032 : Done 65032 65033 := one at65032
theorem at65033 : batch kept 65033 2 = true := by decide +kernel
theorem tested65033 : Done 65033 65035 := lane at65033
theorem at65035 : job kept 65035 = true := by decide +kernel
theorem tested65035 : Done 65035 65036 := one at65035
theorem at65036 : batch kept 65036 2 = true := by decide +kernel
theorem tested65036 : Done 65036 65038 := lane at65036
theorem at65038 : job kept 65038 = true := by decide +kernel
theorem tested65038 : Done 65038 65039 := one at65038
theorem at65039 : job kept 65039 = true := by decide +kernel
theorem tested65039 : Done 65039 65040 := one at65039
theorem at65040 : job kept 65040 = true := by decide +kernel
theorem tested65040 : Done 65040 65041 := one at65040
theorem at65041p0 : part 65041 0 = true := by decide +kernel
theorem at65041p1 : part 65041 1 = true := by decide +kernel
theorem at65041p2 : part 65041 2 = true := by decide +kernel
theorem at65041p3 : part 65041 3 = true := by decide +kernel
theorem tested65041 : Done 65041 65042 := one (join at65041p0 at65041p1 at65041p2 at65041p3)
theorem at65042 : batch kept 65042 2 = true := by decide +kernel
theorem tested65042 : Done 65042 65044 := lane at65042
theorem at65044p0 : part 65044 0 = true := by decide +kernel
theorem at65044p1 : part 65044 1 = true := by decide +kernel
theorem at65044p2 : part 65044 2 = true := by decide +kernel
theorem at65044p3 : part 65044 3 = true := by decide +kernel
theorem tested65044 : Done 65044 65045 := one (join at65044p0 at65044p1 at65044p2 at65044p3)
theorem at65045 : job kept 65045 = true := by decide +kernel
theorem tested65045 : Done 65045 65046 := one at65045
theorem at65046 : job kept 65046 = true := by decide +kernel
theorem tested65046 : Done 65046 65047 := one at65046
theorem at65047 : batch kept 65047 2 = true := by decide +kernel
theorem tested65047 : Done 65047 65049 := lane at65047
theorem at65049 : job kept 65049 = true := by decide +kernel
theorem tested65049 : Done 65049 65050 := one at65049
theorem at65050 : job kept 65050 = true := by decide +kernel
theorem tested65050 : Done 65050 65051 := one at65050
theorem at65051 : job kept 65051 = true := by decide +kernel
theorem tested65051 : Done 65051 65052 := one at65051
theorem at65052 : job kept 65052 = true := by decide +kernel
theorem tested65052 : Done 65052 65053 := one at65052
theorem at65053 : batch kept 65053 2 = true := by decide +kernel
theorem tested65053 : Done 65053 65055 := lane at65053
theorem at65055 : job kept 65055 = true := by decide +kernel
theorem tested65055 : Done 65055 65056 := one at65055
theorem at65056p0 : part 65056 0 = true := by decide +kernel
theorem at65056p1 : part 65056 1 = true := by decide +kernel
theorem at65056p2 : part 65056 2 = true := by decide +kernel
theorem at65056p3 : part 65056 3 = true := by decide +kernel
theorem tested65056 : Done 65056 65057 := one (join at65056p0 at65056p1 at65056p2 at65056p3)
theorem at65057 : batch kept 65057 2 = true := by decide +kernel
theorem tested65057 : Done 65057 65059 := lane at65057
theorem at65059 : job kept 65059 = true := by decide +kernel
theorem tested65059 : Done 65059 65060 := one at65059
theorem at65060 : batch kept 65060 2 = true := by decide +kernel
theorem tested65060 : Done 65060 65062 := lane at65060
theorem at65062 : batch kept 65062 2 = true := by decide +kernel
theorem tested65062 : Done 65062 65064 := lane at65062
theorem at65064 : job kept 65064 = true := by decide +kernel
theorem tested65064 : Done 65064 65065 := one at65064
theorem at65065p0 : part 65065 0 = true := by decide +kernel
theorem at65065p1 : part 65065 1 = true := by decide +kernel
theorem at65065p2 : part 65065 2 = true := by decide +kernel
theorem at65065p3 : part 65065 3 = true := by decide +kernel
theorem tested65065 : Done 65065 65066 := one (join at65065p0 at65065p1 at65065p2 at65065p3)
theorem at65066 : batch kept 65066 2 = true := by decide +kernel
theorem tested65066 : Done 65066 65068 := lane at65066
theorem at65068 : job kept 65068 = true := by decide +kernel
theorem tested65068 : Done 65068 65069 := one at65068
theorem at65069 : batch kept 65069 2 = true := by decide +kernel
theorem tested65069 : Done 65069 65071 := lane at65069
theorem at65071 : job kept 65071 = true := by decide +kernel
theorem tested65071 : Done 65071 65072 := one at65071
theorem at65072 : job kept 65072 = true := by decide +kernel
theorem tested65072 : Done 65072 65073 := one at65072
theorem at65073 : job kept 65073 = true := by decide +kernel
theorem tested65073 : Done 65073 65074 := one at65073
theorem at65074p0 : part 65074 0 = true := by decide +kernel
theorem at65074p1 : part 65074 1 = true := by decide +kernel
theorem at65074p2 : part 65074 2 = true := by decide +kernel
theorem at65074p3 : part 65074 3 = true := by decide +kernel
theorem tested65074 : Done 65074 65075 := one (join at65074p0 at65074p1 at65074p2 at65074p3)
theorem at65075 : job kept 65075 = true := by decide +kernel
theorem tested65075 : Done 65075 65076 := one at65075
theorem at65076 : job kept 65076 = true := by decide +kernel
theorem tested65076 : Done 65076 65077 := one at65076
theorem at65077 : batch kept 65077 3 = true := by decide +kernel
theorem tested65077 : Done 65077 65080 := lane at65077
theorem at65080p0 : part 65080 0 = true := by decide +kernel
theorem at65080p1 : part 65080 1 = true := by decide +kernel
theorem at65080p2 : part 65080 2 = true := by decide +kernel
theorem at65080p3 : part 65080 3 = true := by decide +kernel
theorem tested65080 : Done 65080 65081 := one (join at65080p0 at65080p1 at65080p2 at65080p3)
theorem at65081 : job kept 65081 = true := by decide +kernel
theorem tested65081 : Done 65081 65082 := one at65081
theorem at65082 : batch kept 65082 2 = true := by decide +kernel
theorem tested65082 : Done 65082 65084 := lane at65082
theorem at65084 : batch kept 65084 2 = true := by decide +kernel
theorem tested65084 : Done 65084 65086 := lane at65084
theorem at65086 : job kept 65086 = true := by decide +kernel
theorem tested65086 : Done 65086 65087 := one at65086
theorem at65087 : job kept 65087 = true := by decide +kernel
theorem tested65087 : Done 65087 65088 := one at65087
theorem at65088 : job kept 65088 = true := by decide +kernel
theorem tested65088 : Done 65088 65089 := one at65088
theorem at65089p0 : part 65089 0 = true := by decide +kernel
theorem at65089p1 : part 65089 1 = true := by decide +kernel
theorem at65089p2 : part 65089 2 = true := by decide +kernel
theorem at65089p3 : part 65089 3 = true := by decide +kernel
theorem tested65089 : Done 65089 65090 := one (join at65089p0 at65089p1 at65089p2 at65089p3)
theorem at65090 : batch kept 65090 2 = true := by decide +kernel
theorem tested65090 : Done 65090 65092 := lane at65090
theorem at65092p0 : part 65092 0 = true := by decide +kernel
theorem at65092p1 : part 65092 1 = true := by decide +kernel
theorem at65092p2 : part 65092 2 = true := by decide +kernel
theorem at65092p3 : part 65092 3 = true := by decide +kernel
theorem tested65092 : Done 65092 65093 := one (join at65092p0 at65092p1 at65092p2 at65092p3)
theorem at65093 : job kept 65093 = true := by decide +kernel
theorem tested65093 : Done 65093 65094 := one at65093
theorem at65094 : job kept 65094 = true := by decide +kernel
theorem tested65094 : Done 65094 65095 := one at65094
theorem at65095 : job kept 65095 = true := by decide +kernel
theorem tested65095 : Done 65095 65096 := one at65095
theorem at65096 : job kept 65096 = true := by decide +kernel
theorem tested65096 : Done 65096 65097 := one at65096
theorem at65097 : job kept 65097 = true := by decide +kernel
theorem tested65097 : Done 65097 65098 := one at65097
theorem at65098 : batch kept 65098 2 = true := by decide +kernel
theorem tested65098 : Done 65098 65100 := lane at65098
theorem at65100 : job kept 65100 = true := by decide +kernel
theorem tested65100 : Done 65100 65101 := one at65100
theorem at65101 : job kept 65101 = true := by decide +kernel
theorem tested65101 : Done 65101 65102 := one at65101
theorem at65102 : batch kept 65102 2 = true := by decide +kernel
theorem tested65102 : Done 65102 65104 := lane at65102
theorem at65104p0 : part 65104 0 = true := by decide +kernel
theorem at65104p1 : part 65104 1 = true := by decide +kernel
theorem at65104p2 : part 65104 2 = true := by decide +kernel
theorem at65104p3 : part 65104 3 = true := by decide +kernel
theorem tested65104 : Done 65104 65105 := one (join at65104p0 at65104p1 at65104p2 at65104p3)
theorem at65105 : job kept 65105 = true := by decide +kernel
theorem tested65105 : Done 65105 65106 := one at65105
theorem at65106 : job kept 65106 = true := by decide +kernel
theorem tested65106 : Done 65106 65107 := one at65106
theorem at65107 : batch kept 65107 2 = true := by decide +kernel
theorem tested65107 : Done 65107 65109 := lane at65107
theorem at65109 : job kept 65109 = true := by decide +kernel
theorem tested65109 : Done 65109 65110 := one at65109
theorem at65110 : job kept 65110 = true := by decide +kernel
theorem tested65110 : Done 65110 65111 := one at65110
theorem at65111 : batch kept 65111 2 = true := by decide +kernel
theorem tested65111 : Done 65111 65113 := lane at65111
theorem at65113p0 : part 65113 0 = true := by decide +kernel
theorem at65113p1 : part 65113 1 = true := by decide +kernel
theorem at65113p2 : part 65113 2 = true := by decide +kernel
theorem at65113p3 : part 65113 3 = true := by decide +kernel
theorem tested65113 : Done 65113 65114 := one (join at65113p0 at65113p1 at65113p2 at65113p3)
theorem at65114 : batch kept 65114 2 = true := by decide +kernel
theorem tested65114 : Done 65114 65116 := lane at65114
theorem at65116p0 : part 65116 0 = true := by decide +kernel
theorem at65116p1 : part 65116 1 = true := by decide +kernel
theorem at65116p2 : part 65116 2 = true := by decide +kernel
theorem at65116p3 : part 65116 3 = true := by decide +kernel
theorem tested65116 : Done 65116 65117 := one (join at65116p0 at65116p1 at65116p2 at65116p3)
theorem at65117 : batch kept 65117 2 = true := by decide +kernel
theorem tested65117 : Done 65117 65119 := lane at65117
theorem at65119 : job kept 65119 = true := by decide +kernel
theorem tested65119 : Done 65119 65120 := one at65119
theorem at65120 : job kept 65120 = true := by decide +kernel
theorem tested65120 : Done 65120 65121 := one at65120
theorem at65121 : job kept 65121 = true := by decide +kernel
theorem tested65121 : Done 65121 65122 := one at65121
theorem at65122 : job kept 65122 = true := by decide +kernel
theorem tested65122 : Done 65122 65123 := one at65122
theorem at65123 : job kept 65123 = true := by decide +kernel
theorem tested65123 : Done 65123 65124 := one at65123
theorem at65124 : job kept 65124 = true := by decide +kernel
theorem tested65124 : Done 65124 65125 := one at65124
theorem at65125 : batch kept 65125 2 = true := by decide +kernel
theorem tested65125 : Done 65125 65127 := lane at65125
theorem at65127 : job kept 65127 = true := by decide +kernel
theorem tested65127 : Done 65127 65128 := one at65127
theorem at65128 : job kept 65128 = true := by decide +kernel
theorem tested65128 : Done 65128 65129 := one at65128
theorem at65129 : job kept 65129 = true := by decide +kernel
theorem tested65129 : Done 65129 65130 := one at65129
theorem at65130 : job kept 65130 = true := by decide +kernel
theorem tested65130 : Done 65130 65131 := one at65130
theorem at65131 : batch kept 65131 2 = true := by decide +kernel
theorem tested65131 : Done 65131 65133 := lane at65131
theorem at65133 : job kept 65133 = true := by decide +kernel
theorem tested65133 : Done 65133 65134 := one at65133
theorem at65134p0 : part 65134 0 = true := by decide +kernel
theorem at65134p1 : part 65134 1 = true := by decide +kernel
theorem at65134p2 : part 65134 2 = true := by decide +kernel
theorem at65134p3 : part 65134 3 = true := by decide +kernel
theorem tested65134 : Done 65134 65135 := one (join at65134p0 at65134p1 at65134p2 at65134p3)
theorem at65135 : job kept 65135 = true := by decide +kernel
theorem tested65135 : Done 65135 65136 := one at65135
theorem at65136 : job kept 65136 = true := by decide +kernel
theorem tested65136 : Done 65136 65137 := one at65136
theorem at65137p0 : part 65137 0 = true := by decide +kernel
theorem at65137p1 : part 65137 1 = true := by decide +kernel
theorem at65137p2 : part 65137 2 = true := by decide +kernel
theorem at65137p3 : part 65137 3 = true := by decide +kernel
theorem tested65137 : Done 65137 65138 := one (join at65137p0 at65137p1 at65137p2 at65137p3)
theorem at65138 : batch kept 65138 2 = true := by decide +kernel
theorem tested65138 : Done 65138 65140 := lane at65138
theorem at65140 : job kept 65140 = true := by decide +kernel
theorem tested65140 : Done 65140 65141 := one at65140
theorem at65141 : batch kept 65141 2 = true := by decide +kernel
theorem tested65141 : Done 65141 65143 := lane at65141
theorem at65143 : job kept 65143 = true := by decide +kernel
theorem tested65143 : Done 65143 65144 := one at65143
theorem at65144 : job kept 65144 = true := by decide +kernel
theorem tested65144 : Done 65144 65145 := one at65144
theorem at65145 : job kept 65145 = true := by decide +kernel
theorem tested65145 : Done 65145 65146 := one at65145
theorem at65146 : job kept 65146 = true := by decide +kernel
theorem tested65146 : Done 65146 65147 := one at65146
theorem at65147 : job kept 65147 = true := by decide +kernel
theorem tested65147 : Done 65147 65148 := one at65147
theorem at65148 : job kept 65148 = true := by decide +kernel
theorem tested65148 : Done 65148 65149 := one at65148
theorem at65149 : job kept 65149 = true := by decide +kernel
theorem tested65149 : Done 65149 65150 := one at65149
theorem at65150 : batch kept 65150 2 = true := by decide +kernel
theorem tested65150 : Done 65150 65152 := lane at65150
theorem at65152 : job kept 65152 = true := by decide +kernel
theorem tested65152 : Done 65152 65153 := one at65152
theorem at65153 : batch kept 65153 2 = true := by decide +kernel
theorem tested65153 : Done 65153 65155 := lane at65153
theorem at65155 : job kept 65155 = true := by decide +kernel
theorem tested65155 : Done 65155 65156 := one at65155
theorem at65156 : batch kept 65156 2 = true := by decide +kernel
theorem tested65156 : Done 65156 65158 := lane at65156
theorem at65158 : job kept 65158 = true := by decide +kernel
theorem tested65158 : Done 65158 65159 := one at65158
theorem at65159 : batch kept 65159 2 = true := by decide +kernel
theorem tested65159 : Done 65159 65161 := lane at65159
theorem at65161p0 : part 65161 0 = true := by decide +kernel
theorem at65161p1 : part 65161 1 = true := by decide +kernel
theorem at65161p2 : part 65161 2 = true := by decide +kernel
theorem at65161p3 : part 65161 3 = true := by decide +kernel
theorem tested65161 : Done 65161 65162 := one (join at65161p0 at65161p1 at65161p2 at65161p3)
theorem at65162 : batch kept 65162 2 = true := by decide +kernel
theorem tested65162 : Done 65162 65164 := lane at65162
theorem at65164p0 : part 65164 0 = true := by decide +kernel
theorem at65164p1 : part 65164 1 = true := by decide +kernel
theorem at65164p2 : part 65164 2 = true := by decide +kernel
theorem at65164p3 : part 65164 3 = true := by decide +kernel
theorem tested65164 : Done 65164 65165 := one (join at65164p0 at65164p1 at65164p2 at65164p3)
theorem at65165 : job kept 65165 = true := by decide +kernel
theorem tested65165 : Done 65165 65166 := one at65165
theorem at65166 : job kept 65166 = true := by decide +kernel
theorem tested65166 : Done 65166 65167 := one at65166
theorem at65167 : batch kept 65167 2 = true := by decide +kernel
theorem tested65167 : Done 65167 65169 := lane at65167
theorem at65169p0 : part 65169 0 = true := by decide +kernel
theorem at65169p1 : part 65169 1 = true := by decide +kernel
theorem at65169p2 : part 65169 2 = true := by decide +kernel
theorem at65169p3 : part 65169 3 = true := by decide +kernel
theorem tested65169 : Done 65169 65170 := one (join at65169p0 at65169p1 at65169p2 at65169p3)
theorem at65170 : job kept 65170 = true := by decide +kernel
theorem tested65170 : Done 65170 65171 := one at65170
theorem at65171 : job kept 65171 = true := by decide +kernel
theorem tested65171 : Done 65171 65172 := one at65171
theorem at65172 : job kept 65172 = true := by decide +kernel
theorem tested65172 : Done 65172 65173 := one at65172
theorem at65173 : batch kept 65173 3 = true := by decide +kernel
theorem tested65173 : Done 65173 65176 := lane at65173
theorem at65176p0 : part 65176 0 = true := by decide +kernel
theorem at65176p1 : part 65176 1 = true := by decide +kernel
theorem at65176p2 : part 65176 2 = true := by decide +kernel
theorem at65176p3 : part 65176 3 = true := by decide +kernel
theorem tested65176 : Done 65176 65177 := one (join at65176p0 at65176p1 at65176p2 at65176p3)
theorem at65177 : batch kept 65177 2 = true := by decide +kernel
theorem tested65177 : Done 65177 65179 := lane at65177
theorem at65179 : job kept 65179 = true := by decide +kernel
theorem tested65179 : Done 65179 65180 := one at65179
theorem at65180 : batch kept 65180 2 = true := by decide +kernel
theorem tested65180 : Done 65180 65182 := lane at65180
theorem at65182 : batch kept 65182 2 = true := by decide +kernel
theorem tested65182 : Done 65182 65184 := lane at65182
theorem at65184 : job kept 65184 = true := by decide +kernel
theorem tested65184 : Done 65184 65185 := one at65184
theorem at65185p0 : part 65185 0 = true := by decide +kernel
theorem at65185p1 : part 65185 1 = true := by decide +kernel
theorem at65185p2 : part 65185 2 = true := by decide +kernel
theorem at65185p3 : part 65185 3 = true := by decide +kernel
theorem tested65185 : Done 65185 65186 := one (join at65185p0 at65185p1 at65185p2 at65185p3)

theorem page64901 : Done 64901 65186 :=
  (pair (pair (pair (pair (pair (pair (pair tested64901 (pair tested64903 tested64905)) (pair tested64906 (pair tested64907 tested64909))) (pair (pair tested64910 (pair tested64912 tested64913)) (pair (pair tested64914 tested64915) (pair tested64917 tested64918)))) (pair (pair (pair tested64920 (pair tested64921 tested64922)) (pair (pair tested64924 tested64925) (pair tested64926 tested64927))) (pair (pair tested64929 (pair tested64930 tested64931)) (pair (pair tested64932 tested64933) (pair tested64934 tested64936))))) (pair (pair (pair (pair tested64937 (pair tested64939 tested64940)) (pair tested64941 (pair tested64942 tested64944))) (pair (pair tested64945 (pair tested64946 tested64948)) (pair (pair tested64949 tested64951) (pair tested64952 tested64953)))) (pair (pair (pair tested64954 (pair tested64955 tested64956)) (pair (pair tested64957 tested64959) (pair tested64960 tested64961))) (pair (pair tested64962 (pair tested64964 tested64966)) (pair (pair tested64967 tested64968) (pair tested64969 tested64970)))))) (pair (pair (pair (pair (pair tested64972 (pair tested64973 tested64975)) (pair tested64976 (pair tested64977 tested64978))) (pair (pair tested64980 (pair tested64981 tested64983)) (pair (pair tested64984 tested64985) (pair tested64986 tested64987)))) (pair (pair (pair tested64989 (pair tested64990 tested64991)) (pair (pair tested64993 tested64994) (pair tested64996 tested64997))) (pair (pair tested64999 (pair tested65000 tested65001)) (pair (pair tested65002 tested65004) (pair tested65005 tested65008))))) (pair (pair (pair (pair tested65009 (pair tested65010 tested65011)) (pair tested65012 (pair tested65014 tested65015))) (pair (pair tested65016 (pair tested65017 tested65018)) (pair (pair tested65020 tested65021) (pair tested65023 tested65025)))) (pair (pair (pair tested65026 (pair tested65027 tested65029)) (pair (pair tested65030 tested65032) (pair tested65033 tested65035))) (pair (pair tested65036 (pair tested65038 tested65039)) (pair (pair tested65040 tested65041) (pair tested65042 tested65044))))))) (pair (pair (pair (pair (pair (pair tested65045 (pair tested65046 tested65047)) (pair tested65049 (pair tested65050 tested65051))) (pair (pair tested65052 (pair tested65053 tested65055)) (pair (pair tested65056 tested65057) (pair tested65059 tested65060)))) (pair (pair (pair tested65062 (pair tested65064 tested65065)) (pair (pair tested65066 tested65068) (pair tested65069 tested65071))) (pair (pair tested65072 (pair tested65073 tested65074)) (pair (pair tested65075 tested65076) (pair tested65077 tested65080))))) (pair (pair (pair (pair tested65081 (pair tested65082 tested65084)) (pair tested65086 (pair tested65087 tested65088))) (pair (pair tested65089 (pair tested65090 tested65092)) (pair (pair tested65093 tested65094) (pair tested65095 tested65096)))) (pair (pair (pair tested65097 (pair tested65098 tested65100)) (pair (pair tested65101 tested65102) (pair tested65104 tested65105))) (pair (pair tested65106 (pair tested65107 tested65109)) (pair (pair tested65110 tested65111) (pair tested65113 tested65114)))))) (pair (pair (pair (pair (pair tested65116 (pair tested65117 tested65119)) (pair tested65120 (pair tested65121 tested65122))) (pair (pair tested65123 (pair tested65124 tested65125)) (pair (pair tested65127 tested65128) (pair tested65129 tested65130)))) (pair (pair (pair tested65131 (pair tested65133 tested65134)) (pair (pair tested65135 tested65136) (pair tested65137 tested65138))) (pair (pair tested65140 (pair tested65141 tested65143)) (pair (pair tested65144 tested65145) (pair tested65146 tested65147))))) (pair (pair (pair (pair tested65148 (pair tested65149 tested65150)) (pair tested65152 (pair tested65153 tested65155))) (pair (pair tested65156 (pair tested65158 tested65159)) (pair (pair tested65161 tested65162) (pair tested65164 tested65165)))) (pair (pair (pair tested65166 (pair tested65167 tested65169)) (pair (pair tested65170 tested65171) (pair tested65172 tested65173))) (pair (pair tested65176 (pair tested65177 tested65179)) (pair (pair tested65180 tested65182) (pair tested65184 tested65185))))))))

end A366724.Junco
#print axioms A366724.Junco.page64901
