import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at33910p0 : part 33910 0 = true := by decide +kernel
theorem at33910p1 : part 33910 1 = true := by decide +kernel
theorem at33910p2 : part 33910 2 = true := by decide +kernel
theorem at33910p3 : part 33910 3 = true := by decide +kernel
theorem tested33910 : Done 33910 33911 := one (join at33910p0 at33910p1 at33910p2 at33910p3)
theorem at33911 : job kept 33911 = true := by decide +kernel
theorem tested33911 : Done 33911 33912 := one at33911
theorem at33912 : job kept 33912 = true := by decide +kernel
theorem tested33912 : Done 33912 33913 := one at33912
theorem at33913p0 : part 33913 0 = true := by decide +kernel
theorem at33913p1 : part 33913 1 = true := by decide +kernel
theorem at33913p2 : part 33913 2 = true := by decide +kernel
theorem at33913p3 : part 33913 3 = true := by decide +kernel
theorem tested33913 : Done 33913 33914 := one (join at33913p0 at33913p1 at33913p2 at33913p3)
theorem at33914 : job kept 33914 = true := by decide +kernel
theorem tested33914 : Done 33914 33915 := one at33914
theorem at33915 : job kept 33915 = true := by decide +kernel
theorem tested33915 : Done 33915 33916 := one at33915
theorem at33916p0 : part 33916 0 = true := by decide +kernel
theorem at33916p1 : part 33916 1 = true := by decide +kernel
theorem at33916p2 : part 33916 2 = true := by decide +kernel
theorem at33916p3 : part 33916 3 = true := by decide +kernel
theorem tested33916 : Done 33916 33917 := one (join at33916p0 at33916p1 at33916p2 at33916p3)
theorem at33917 : batch kept 33917 2 = true := by decide +kernel
theorem tested33917 : Done 33917 33919 := lane at33917
theorem at33919 : job kept 33919 = true := by decide +kernel
theorem tested33919 : Done 33919 33920 := one at33919
theorem at33920 : job kept 33920 = true := by decide +kernel
theorem tested33920 : Done 33920 33921 := one at33920
theorem at33921p0 : part 33921 0 = true := by decide +kernel
theorem at33921p1 : part 33921 1 = true := by decide +kernel
theorem at33921p2 : part 33921 2 = true := by decide +kernel
theorem at33921p3 : part 33921 3 = true := by decide +kernel
theorem tested33921 : Done 33921 33922 := one (join at33921p0 at33921p1 at33921p2 at33921p3)
theorem at33922 : job kept 33922 = true := by decide +kernel
theorem tested33922 : Done 33922 33923 := one at33922
theorem at33923 : job kept 33923 = true := by decide +kernel
theorem tested33923 : Done 33923 33924 := one at33923
theorem at33924p0 : part 33924 0 = true := by decide +kernel
theorem at33924p1 : part 33924 1 = true := by decide +kernel
theorem at33924p2 : part 33924 2 = true := by decide +kernel
theorem at33924p3 : part 33924 3 = true := by decide +kernel
theorem tested33924 : Done 33924 33925 := one (join at33924p0 at33924p1 at33924p2 at33924p3)
theorem at33925 : job kept 33925 = true := by decide +kernel
theorem tested33925 : Done 33925 33926 := one at33925
theorem at33926 : batch kept 33926 2 = true := by decide +kernel
theorem tested33926 : Done 33926 33928 := lane at33926
theorem at33928p0 : part 33928 0 = true := by decide +kernel
theorem at33928p1 : part 33928 1 = true := by decide +kernel
theorem at33928p2 : part 33928 2 = true := by decide +kernel
theorem at33928p3 : part 33928 3 = true := by decide +kernel
theorem tested33928 : Done 33928 33929 := one (join at33928p0 at33928p1 at33928p2 at33928p3)
theorem at33929 : job kept 33929 = true := by decide +kernel
theorem tested33929 : Done 33929 33930 := one at33929
theorem at33930 : job kept 33930 = true := by decide +kernel
theorem tested33930 : Done 33930 33931 := one at33930
theorem at33931 : job kept 33931 = true := by decide +kernel
theorem tested33931 : Done 33931 33932 := one at33931
theorem at33932 : batch kept 33932 2 = true := by decide +kernel
theorem tested33932 : Done 33932 33934 := lane at33932
theorem at33934p0 : part 33934 0 = true := by decide +kernel
theorem at33934p1 : part 33934 1 = true := by decide +kernel
theorem at33934p2 : part 33934 2 = true := by decide +kernel
theorem at33934p3 : part 33934 3 = true := by decide +kernel
theorem tested33934 : Done 33934 33935 := one (join at33934p0 at33934p1 at33934p2 at33934p3)
theorem at33935 : job kept 33935 = true := by decide +kernel
theorem tested33935 : Done 33935 33936 := one at33935
theorem at33936p0 : part 33936 0 = true := by decide +kernel
theorem at33936p1 : part 33936 1 = true := by decide +kernel
theorem at33936p2 : part 33936 2 = true := by decide +kernel
theorem at33936p3 : part 33936 3 = true := by decide +kernel
theorem tested33936 : Done 33936 33937 := one (join at33936p0 at33936p1 at33936p2 at33936p3)
theorem at33937p0 : part 33937 0 = true := by decide +kernel
theorem at33937p1 : part 33937 1 = true := by decide +kernel
theorem at33937p2 : part 33937 2 = true := by decide +kernel
theorem at33937p3 : part 33937 3 = true := by decide +kernel
theorem tested33937 : Done 33937 33938 := one (join at33937p0 at33937p1 at33937p2 at33937p3)
theorem at33938 : batch kept 33938 2 = true := by decide +kernel
theorem tested33938 : Done 33938 33940 := lane at33938
theorem at33940p0 : part 33940 0 = true := by decide +kernel
theorem at33940p1 : part 33940 1 = true := by decide +kernel
theorem at33940p2 : part 33940 2 = true := by decide +kernel
theorem at33940p3 : part 33940 3 = true := by decide +kernel
theorem tested33940 : Done 33940 33941 := one (join at33940p0 at33940p1 at33940p2 at33940p3)
theorem at33941 : job kept 33941 = true := by decide +kernel
theorem tested33941 : Done 33941 33942 := one at33941
theorem at33942 : job kept 33942 = true := by decide +kernel
theorem tested33942 : Done 33942 33943 := one at33942
theorem at33943 : job kept 33943 = true := by decide +kernel
theorem tested33943 : Done 33943 33944 := one at33943
theorem at33944 : job kept 33944 = true := by decide +kernel
theorem tested33944 : Done 33944 33945 := one at33944
theorem at33945p0 : part 33945 0 = true := by decide +kernel
theorem at33945p1 : part 33945 1 = true := by decide +kernel
theorem at33945p2 : part 33945 2 = true := by decide +kernel
theorem at33945p3 : part 33945 3 = true := by decide +kernel
theorem tested33945 : Done 33945 33946 := one (join at33945p0 at33945p1 at33945p2 at33945p3)
theorem at33946p0 : part 33946 0 = true := by decide +kernel
theorem at33946p1 : part 33946 1 = true := by decide +kernel
theorem at33946p2 : part 33946 2 = true := by decide +kernel
theorem at33946p3 : part 33946 3 = true := by decide +kernel
theorem tested33946 : Done 33946 33947 := one (join at33946p0 at33946p1 at33946p2 at33946p3)
theorem at33947 : batch kept 33947 2 = true := by decide +kernel
theorem tested33947 : Done 33947 33949 := lane at33947
theorem at33949 : job kept 33949 = true := by decide +kernel
theorem tested33949 : Done 33949 33950 := one at33949
theorem at33950 : job kept 33950 = true := by decide +kernel
theorem tested33950 : Done 33950 33951 := one at33950
theorem at33951 : job kept 33951 = true := by decide +kernel
theorem tested33951 : Done 33951 33952 := one at33951
theorem at33952p0 : part 33952 0 = true := by decide +kernel
theorem at33952p1 : part 33952 1 = true := by decide +kernel
theorem at33952p2 : part 33952 2 = true := by decide +kernel
theorem at33952p3 : part 33952 3 = true := by decide +kernel
theorem tested33952 : Done 33952 33953 := one (join at33952p0 at33952p1 at33952p2 at33952p3)
theorem at33953 : job kept 33953 = true := by decide +kernel
theorem tested33953 : Done 33953 33954 := one at33953
theorem at33954 : job kept 33954 = true := by decide +kernel
theorem tested33954 : Done 33954 33955 := one at33954
theorem at33955 : job kept 33955 = true := by decide +kernel
theorem tested33955 : Done 33955 33956 := one at33955
theorem at33956 : job kept 33956 = true := by decide +kernel
theorem tested33956 : Done 33956 33957 := one at33956
theorem at33957 : job kept 33957 = true := by decide +kernel
theorem tested33957 : Done 33957 33958 := one at33957
theorem at33958 : job kept 33958 = true := by decide +kernel
theorem tested33958 : Done 33958 33959 := one at33958
theorem at33959 : job kept 33959 = true := by decide +kernel
theorem tested33959 : Done 33959 33960 := one at33959
theorem at33960 : job kept 33960 = true := by decide +kernel
theorem tested33960 : Done 33960 33961 := one at33960
theorem at33961p0 : part 33961 0 = true := by decide +kernel
theorem at33961p1 : part 33961 1 = true := by decide +kernel
theorem at33961p2 : part 33961 2 = true := by decide +kernel
theorem at33961p3 : part 33961 3 = true := by decide +kernel
theorem tested33961 : Done 33961 33962 := one (join at33961p0 at33961p1 at33961p2 at33961p3)
theorem at33962 : batch kept 33962 2 = true := by decide +kernel
theorem tested33962 : Done 33962 33964 := lane at33962
theorem at33964p0 : part 33964 0 = true := by decide +kernel
theorem at33964p1 : part 33964 1 = true := by decide +kernel
theorem at33964p2 : part 33964 2 = true := by decide +kernel
theorem at33964p3 : part 33964 3 = true := by decide +kernel
theorem tested33964 : Done 33964 33965 := one (join at33964p0 at33964p1 at33964p2 at33964p3)
theorem at33965 : job kept 33965 = true := by decide +kernel
theorem tested33965 : Done 33965 33966 := one at33965
theorem at33966 : job kept 33966 = true := by decide +kernel
theorem tested33966 : Done 33966 33967 := one at33966
theorem at33967 : batch kept 33967 2 = true := by decide +kernel
theorem tested33967 : Done 33967 33969 := lane at33967
theorem at33969p0 : part 33969 0 = true := by decide +kernel
theorem at33969p1 : part 33969 1 = true := by decide +kernel
theorem at33969p2 : part 33969 2 = true := by decide +kernel
theorem at33969p3 : part 33969 3 = true := by decide +kernel
theorem tested33969 : Done 33969 33970 := one (join at33969p0 at33969p1 at33969p2 at33969p3)
theorem at33970p0 : part 33970 0 = true := by decide +kernel
theorem at33970p1 : part 33970 1 = true := by decide +kernel
theorem at33970p2 : part 33970 2 = true := by decide +kernel
theorem at33970p3 : part 33970 3 = true := by decide +kernel
theorem tested33970 : Done 33970 33971 := one (join at33970p0 at33970p1 at33970p2 at33970p3)
theorem at33971 : job kept 33971 = true := by decide +kernel
theorem tested33971 : Done 33971 33972 := one at33971
theorem at33972p0 : part 33972 0 = true := by decide +kernel
theorem at33972p1 : part 33972 1 = true := by decide +kernel
theorem at33972p2 : part 33972 2 = true := by decide +kernel
theorem at33972p3 : part 33972 3 = true := by decide +kernel
theorem tested33972 : Done 33972 33973 := one (join at33972p0 at33972p1 at33972p2 at33972p3)
theorem at33973 : job kept 33973 = true := by decide +kernel
theorem tested33973 : Done 33973 33974 := one at33973
theorem at33974 : batch kept 33974 2 = true := by decide +kernel
theorem tested33974 : Done 33974 33976 := lane at33974
theorem at33976p0 : part 33976 0 = true := by decide +kernel
theorem at33976p1 : part 33976 1 = true := by decide +kernel
theorem at33976p2 : part 33976 2 = true := by decide +kernel
theorem at33976p3 : part 33976 3 = true := by decide +kernel
theorem tested33976 : Done 33976 33977 := one (join at33976p0 at33976p1 at33976p2 at33976p3)
theorem at33977 : job kept 33977 = true := by decide +kernel
theorem tested33977 : Done 33977 33978 := one at33977
theorem at33978 : job kept 33978 = true := by decide +kernel
theorem tested33978 : Done 33978 33979 := one at33978
theorem at33979 : job kept 33979 = true := by decide +kernel
theorem tested33979 : Done 33979 33980 := one at33979
theorem at33980 : job kept 33980 = true := by decide +kernel
theorem tested33980 : Done 33980 33981 := one at33980
theorem at33981 : job kept 33981 = true := by decide +kernel
theorem tested33981 : Done 33981 33982 := one at33981
theorem at33982 : job kept 33982 = true := by decide +kernel
theorem tested33982 : Done 33982 33983 := one at33982
theorem at33983 : job kept 33983 = true := by decide +kernel
theorem tested33983 : Done 33983 33984 := one at33983
theorem at33984p0 : part 33984 0 = true := by decide +kernel
theorem at33984p1 : part 33984 1 = true := by decide +kernel
theorem at33984p2 : part 33984 2 = true := by decide +kernel
theorem at33984p3 : part 33984 3 = true := by decide +kernel
theorem tested33984 : Done 33984 33985 := one (join at33984p0 at33984p1 at33984p2 at33984p3)
theorem at33985p0 : part 33985 0 = true := by decide +kernel
theorem at33985p1 : part 33985 1 = true := by decide +kernel
theorem at33985p2 : part 33985 2 = true := by decide +kernel
theorem at33985p3 : part 33985 3 = true := by decide +kernel
theorem tested33985 : Done 33985 33986 := one (join at33985p0 at33985p1 at33985p2 at33985p3)
theorem at33986 : job kept 33986 = true := by decide +kernel
theorem tested33986 : Done 33986 33987 := one at33986
theorem at33987 : job kept 33987 = true := by decide +kernel
theorem tested33987 : Done 33987 33988 := one at33987
theorem at33988 : job kept 33988 = true := by decide +kernel
theorem tested33988 : Done 33988 33989 := one at33988
theorem at33989 : job kept 33989 = true := by decide +kernel
theorem tested33989 : Done 33989 33990 := one at33989
theorem at33990 : job kept 33990 = true := by decide +kernel
theorem tested33990 : Done 33990 33991 := one at33990
theorem at33991 : job kept 33991 = true := by decide +kernel
theorem tested33991 : Done 33991 33992 := one at33991
theorem at33992 : job kept 33992 = true := by decide +kernel
theorem tested33992 : Done 33992 33993 := one at33992
theorem at33993 : job kept 33993 = true := by decide +kernel
theorem tested33993 : Done 33993 33994 := one at33993
theorem at33994p0 : part 33994 0 = true := by decide +kernel
theorem at33994p1 : part 33994 1 = true := by decide +kernel
theorem at33994p2 : part 33994 2 = true := by decide +kernel
theorem at33994p3 : part 33994 3 = true := by decide +kernel
theorem tested33994 : Done 33994 33995 := one (join at33994p0 at33994p1 at33994p2 at33994p3)
theorem at33995 : job kept 33995 = true := by decide +kernel
theorem tested33995 : Done 33995 33996 := one at33995
theorem at33996 : job kept 33996 = true := by decide +kernel
theorem tested33996 : Done 33996 33997 := one at33996
theorem at33997 : batch kept 33997 2 = true := by decide +kernel
theorem tested33997 : Done 33997 33999 := lane at33997
theorem at33999 : job kept 33999 = true := by decide +kernel
theorem tested33999 : Done 33999 34000 := one at33999
theorem at34000p0 : part 34000 0 = true := by decide +kernel
theorem at34000p1 : part 34000 1 = true := by decide +kernel
theorem at34000p2 : part 34000 2 = true := by decide +kernel
theorem at34000p3 : part 34000 3 = true := by decide +kernel
theorem tested34000 : Done 34000 34001 := one (join at34000p0 at34000p1 at34000p2 at34000p3)
theorem at34001 : job kept 34001 = true := by decide +kernel
theorem tested34001 : Done 34001 34002 := one at34001
theorem at34002 : job kept 34002 = true := by decide +kernel
theorem tested34002 : Done 34002 34003 := one at34002
theorem at34003 : job kept 34003 = true := by decide +kernel
theorem tested34003 : Done 34003 34004 := one at34003
theorem at34004 : job kept 34004 = true := by decide +kernel
theorem tested34004 : Done 34004 34005 := one at34004
theorem at34005 : job kept 34005 = true := by decide +kernel
theorem tested34005 : Done 34005 34006 := one at34005
theorem at34006p0 : part 34006 0 = true := by decide +kernel
theorem at34006p1 : part 34006 1 = true := by decide +kernel
theorem at34006p2 : part 34006 2 = true := by decide +kernel
theorem at34006p3 : part 34006 3 = true := by decide +kernel
theorem tested34006 : Done 34006 34007 := one (join at34006p0 at34006p1 at34006p2 at34006p3)
theorem at34007 : job kept 34007 = true := by decide +kernel
theorem tested34007 : Done 34007 34008 := one at34007
theorem at34008 : job kept 34008 = true := by decide +kernel
theorem tested34008 : Done 34008 34009 := one at34008
theorem at34009p0 : part 34009 0 = true := by decide +kernel
theorem at34009p1 : part 34009 1 = true := by decide +kernel
theorem at34009p2 : part 34009 2 = true := by decide +kernel
theorem at34009p3 : part 34009 3 = true := by decide +kernel
theorem tested34009 : Done 34009 34010 := one (join at34009p0 at34009p1 at34009p2 at34009p3)
theorem at34010 : batch kept 34010 2 = true := by decide +kernel
theorem tested34010 : Done 34010 34012 := lane at34010
theorem at34012p0 : part 34012 0 = true := by decide +kernel
theorem at34012p1 : part 34012 1 = true := by decide +kernel
theorem at34012p2 : part 34012 2 = true := by decide +kernel
theorem at34012p3 : part 34012 3 = true := by decide +kernel
theorem tested34012 : Done 34012 34013 := one (join at34012p0 at34012p1 at34012p2 at34012p3)
theorem at34013 : job kept 34013 = true := by decide +kernel
theorem tested34013 : Done 34013 34014 := one at34013
theorem at34014 : job kept 34014 = true := by decide +kernel
theorem tested34014 : Done 34014 34015 := one at34014
theorem at34015 : job kept 34015 = true := by decide +kernel
theorem tested34015 : Done 34015 34016 := one at34015
theorem at34016 : job kept 34016 = true := by decide +kernel
theorem tested34016 : Done 34016 34017 := one at34016
theorem at34017 : job kept 34017 = true := by decide +kernel
theorem tested34017 : Done 34017 34018 := one at34017
theorem at34018 : job kept 34018 = true := by decide +kernel
theorem tested34018 : Done 34018 34019 := one at34018
theorem at34019 : job kept 34019 = true := by decide +kernel
theorem tested34019 : Done 34019 34020 := one at34019
theorem at34020 : job kept 34020 = true := by decide +kernel
theorem tested34020 : Done 34020 34021 := one at34020
theorem at34021 : job kept 34021 = true := by decide +kernel
theorem tested34021 : Done 34021 34022 := one at34021
theorem at34022 : batch kept 34022 2 = true := by decide +kernel
theorem tested34022 : Done 34022 34024 := lane at34022
theorem at34024p0 : part 34024 0 = true := by decide +kernel
theorem at34024p1 : part 34024 1 = true := by decide +kernel
theorem at34024p2 : part 34024 2 = true := by decide +kernel
theorem at34024p3 : part 34024 3 = true := by decide +kernel
theorem tested34024 : Done 34024 34025 := one (join at34024p0 at34024p1 at34024p2 at34024p3)
theorem at34025 : job kept 34025 = true := by decide +kernel
theorem tested34025 : Done 34025 34026 := one at34025
theorem at34026p0 : part 34026 0 = true := by decide +kernel
theorem at34026p1 : part 34026 1 = true := by decide +kernel
theorem at34026p2 : part 34026 2 = true := by decide +kernel
theorem at34026p3 : part 34026 3 = true := by decide +kernel
theorem tested34026 : Done 34026 34027 := one (join at34026p0 at34026p1 at34026p2 at34026p3)
theorem at34027 : job kept 34027 = true := by decide +kernel
theorem tested34027 : Done 34027 34028 := one at34027
theorem at34028 : job kept 34028 = true := by decide +kernel
theorem tested34028 : Done 34028 34029 := one at34028
theorem at34029 : job kept 34029 = true := by decide +kernel
theorem tested34029 : Done 34029 34030 := one at34029
theorem at34030 : job kept 34030 = true := by decide +kernel
theorem tested34030 : Done 34030 34031 := one at34030
theorem at34031 : job kept 34031 = true := by decide +kernel
theorem tested34031 : Done 34031 34032 := one at34031
theorem at34032 : job kept 34032 = true := by decide +kernel
theorem tested34032 : Done 34032 34033 := one at34032
theorem at34033p0 : part 34033 0 = true := by decide +kernel
theorem at34033p1 : part 34033 1 = true := by decide +kernel
theorem at34033p2 : part 34033 2 = true := by decide +kernel
theorem at34033p3 : part 34033 3 = true := by decide +kernel
theorem tested34033 : Done 34033 34034 := one (join at34033p0 at34033p1 at34033p2 at34033p3)
theorem at34034 : job kept 34034 = true := by decide +kernel
theorem tested34034 : Done 34034 34035 := one at34034
theorem at34035 : job kept 34035 = true := by decide +kernel
theorem tested34035 : Done 34035 34036 := one at34035
theorem at34036p0 : part 34036 0 = true := by decide +kernel
theorem at34036p1 : part 34036 1 = true := by decide +kernel
theorem at34036p2 : part 34036 2 = true := by decide +kernel
theorem at34036p3 : part 34036 3 = true := by decide +kernel
theorem tested34036 : Done 34036 34037 := one (join at34036p0 at34036p1 at34036p2 at34036p3)
theorem at34037 : batch kept 34037 2 = true := by decide +kernel
theorem tested34037 : Done 34037 34039 := lane at34037
theorem at34039 : job kept 34039 = true := by decide +kernel
theorem tested34039 : Done 34039 34040 := one at34039
theorem at34040 : job kept 34040 = true := by decide +kernel
theorem tested34040 : Done 34040 34041 := one at34040
theorem at34041p0 : part 34041 0 = true := by decide +kernel
theorem at34041p1 : part 34041 1 = true := by decide +kernel
theorem at34041p2 : part 34041 2 = true := by decide +kernel
theorem at34041p3 : part 34041 3 = true := by decide +kernel
theorem tested34041 : Done 34041 34042 := one (join at34041p0 at34041p1 at34041p2 at34041p3)
theorem at34042 : job kept 34042 = true := by decide +kernel
theorem tested34042 : Done 34042 34043 := one at34042
theorem at34043 : job kept 34043 = true := by decide +kernel
theorem tested34043 : Done 34043 34044 := one at34043
theorem at34044p0 : part 34044 0 = true := by decide +kernel
theorem at34044p1 : part 34044 1 = true := by decide +kernel
theorem at34044p2 : part 34044 2 = true := by decide +kernel
theorem at34044p3 : part 34044 3 = true := by decide +kernel
theorem tested34044 : Done 34044 34045 := one (join at34044p0 at34044p1 at34044p2 at34044p3)
theorem at34045 : job kept 34045 = true := by decide +kernel
theorem tested34045 : Done 34045 34046 := one at34045
theorem at34046 : batch kept 34046 2 = true := by decide +kernel
theorem tested34046 : Done 34046 34048 := lane at34046
theorem at34048 : job kept 34048 = true := by decide +kernel
theorem tested34048 : Done 34048 34049 := one at34048
theorem at34049 : job kept 34049 = true := by decide +kernel
theorem tested34049 : Done 34049 34050 := one at34049
theorem at34050 : job kept 34050 = true := by decide +kernel
theorem tested34050 : Done 34050 34051 := one at34050
theorem at34051 : job kept 34051 = true := by decide +kernel
theorem tested34051 : Done 34051 34052 := one at34051
theorem at34052 : batch kept 34052 2 = true := by decide +kernel
theorem tested34052 : Done 34052 34054 := lane at34052
theorem at34054p0 : part 34054 0 = true := by decide +kernel
theorem at34054p1 : part 34054 1 = true := by decide +kernel
theorem at34054p2 : part 34054 2 = true := by decide +kernel
theorem at34054p3 : part 34054 3 = true := by decide +kernel
theorem tested34054 : Done 34054 34055 := one (join at34054p0 at34054p1 at34054p2 at34054p3)
theorem at34055 : job kept 34055 = true := by decide +kernel
theorem tested34055 : Done 34055 34056 := one at34055
theorem at34056p0 : part 34056 0 = true := by decide +kernel
theorem at34056p1 : part 34056 1 = true := by decide +kernel
theorem at34056p2 : part 34056 2 = true := by decide +kernel
theorem at34056p3 : part 34056 3 = true := by decide +kernel
theorem tested34056 : Done 34056 34057 := one (join at34056p0 at34056p1 at34056p2 at34056p3)
theorem at34057p0 : part 34057 0 = true := by decide +kernel
theorem at34057p1 : part 34057 1 = true := by decide +kernel
theorem at34057p2 : part 34057 2 = true := by decide +kernel
theorem at34057p3 : part 34057 3 = true := by decide +kernel
theorem tested34057 : Done 34057 34058 := one (join at34057p0 at34057p1 at34057p2 at34057p3)
theorem at34058 : batch kept 34058 2 = true := by decide +kernel
theorem tested34058 : Done 34058 34060 := lane at34058
theorem at34060p0 : part 34060 0 = true := by decide +kernel
theorem at34060p1 : part 34060 1 = true := by decide +kernel
theorem at34060p2 : part 34060 2 = true := by decide +kernel
theorem at34060p3 : part 34060 3 = true := by decide +kernel
theorem tested34060 : Done 34060 34061 := one (join at34060p0 at34060p1 at34060p2 at34060p3)
theorem at34061 : job kept 34061 = true := by decide +kernel
theorem tested34061 : Done 34061 34062 := one at34061
theorem at34062 : job kept 34062 = true := by decide +kernel
theorem tested34062 : Done 34062 34063 := one at34062
theorem at34063 : job kept 34063 = true := by decide +kernel
theorem tested34063 : Done 34063 34064 := one at34063
theorem at34064 : job kept 34064 = true := by decide +kernel
theorem tested34064 : Done 34064 34065 := one at34064
theorem at34065 : job kept 34065 = true := by decide +kernel
theorem tested34065 : Done 34065 34066 := one at34065
theorem at34066p0 : part 34066 0 = true := by decide +kernel
theorem at34066p1 : part 34066 1 = true := by decide +kernel
theorem at34066p2 : part 34066 2 = true := by decide +kernel
theorem at34066p3 : part 34066 3 = true := by decide +kernel
theorem tested34066 : Done 34066 34067 := one (join at34066p0 at34066p1 at34066p2 at34066p3)
theorem at34067 : job kept 34067 = true := by decide +kernel
theorem tested34067 : Done 34067 34068 := one at34067
theorem at34068 : job kept 34068 = true := by decide +kernel
theorem tested34068 : Done 34068 34069 := one at34068
theorem at34069 : job kept 34069 = true := by decide +kernel
theorem tested34069 : Done 34069 34070 := one at34069
theorem at34070 : job kept 34070 = true := by decide +kernel
theorem tested34070 : Done 34070 34071 := one at34070
theorem at34071 : job kept 34071 = true := by decide +kernel
theorem tested34071 : Done 34071 34072 := one at34071
theorem at34072 : job kept 34072 = true := by decide +kernel
theorem tested34072 : Done 34072 34073 := one at34072
theorem at34073 : job kept 34073 = true := by decide +kernel
theorem tested34073 : Done 34073 34074 := one at34073
theorem at34074 : job kept 34074 = true := by decide +kernel
theorem tested34074 : Done 34074 34075 := one at34074
theorem at34075 : job kept 34075 = true := by decide +kernel
theorem tested34075 : Done 34075 34076 := one at34075
theorem at34076 : job kept 34076 = true := by decide +kernel
theorem tested34076 : Done 34076 34077 := one at34076
theorem at34077 : job kept 34077 = true := by decide +kernel
theorem tested34077 : Done 34077 34078 := one at34077
theorem at34078 : job kept 34078 = true := by decide +kernel
theorem tested34078 : Done 34078 34079 := one at34078
theorem at34079 : job kept 34079 = true := by decide +kernel
theorem tested34079 : Done 34079 34080 := one at34079
theorem at34080 : job kept 34080 = true := by decide +kernel
theorem tested34080 : Done 34080 34081 := one at34080
theorem at34081p0 : part 34081 0 = true := by decide +kernel
theorem at34081p1 : part 34081 1 = true := by decide +kernel
theorem at34081p2 : part 34081 2 = true := by decide +kernel
theorem at34081p3 : part 34081 3 = true := by decide +kernel
theorem tested34081 : Done 34081 34082 := one (join at34081p0 at34081p1 at34081p2 at34081p3)
theorem at34082 : batch kept 34082 2 = true := by decide +kernel
theorem tested34082 : Done 34082 34084 := lane at34082
theorem at34084p0 : part 34084 0 = true := by decide +kernel
theorem at34084p1 : part 34084 1 = true := by decide +kernel
theorem at34084p2 : part 34084 2 = true := by decide +kernel
theorem at34084p3 : part 34084 3 = true := by decide +kernel
theorem tested34084 : Done 34084 34085 := one (join at34084p0 at34084p1 at34084p2 at34084p3)
theorem at34085 : job kept 34085 = true := by decide +kernel
theorem tested34085 : Done 34085 34086 := one at34085
theorem at34086 : job kept 34086 = true := by decide +kernel
theorem tested34086 : Done 34086 34087 := one at34086
theorem at34087 : batch kept 34087 2 = true := by decide +kernel
theorem tested34087 : Done 34087 34089 := lane at34087
theorem at34089p0 : part 34089 0 = true := by decide +kernel
theorem at34089p1 : part 34089 1 = true := by decide +kernel
theorem at34089p2 : part 34089 2 = true := by decide +kernel
theorem at34089p3 : part 34089 3 = true := by decide +kernel
theorem tested34089 : Done 34089 34090 := one (join at34089p0 at34089p1 at34089p2 at34089p3)
theorem at34090 : job kept 34090 = true := by decide +kernel
theorem tested34090 : Done 34090 34091 := one at34090
theorem at34091 : job kept 34091 = true := by decide +kernel
theorem tested34091 : Done 34091 34092 := one at34091
theorem at34092 : job kept 34092 = true := by decide +kernel
theorem tested34092 : Done 34092 34093 := one at34092
theorem at34093 : job kept 34093 = true := by decide +kernel
theorem tested34093 : Done 34093 34094 := one at34093

theorem page33910 : Done 33910 34094 :=
  (pair (pair (pair (pair (pair (pair (pair tested33910 tested33911) (pair tested33912 (pair tested33913 tested33914))) (pair (pair tested33915 tested33916) (pair tested33917 (pair tested33919 tested33920)))) (pair (pair (pair tested33921 tested33922) (pair tested33923 (pair tested33924 tested33925))) (pair (pair tested33926 tested33928) (pair tested33929 (pair tested33930 tested33931))))) (pair (pair (pair (pair tested33932 tested33934) (pair tested33935 (pair tested33936 tested33937))) (pair (pair tested33938 tested33940) (pair tested33941 (pair tested33942 tested33943)))) (pair (pair (pair tested33944 tested33945) (pair tested33946 (pair tested33947 tested33949))) (pair (pair tested33950 (pair tested33951 tested33952)) (pair tested33953 (pair tested33954 tested33955)))))) (pair (pair (pair (pair (pair tested33956 tested33957) (pair tested33958 (pair tested33959 tested33960))) (pair (pair tested33961 tested33962) (pair tested33964 (pair tested33965 tested33966)))) (pair (pair (pair tested33967 tested33969) (pair tested33970 (pair tested33971 tested33972))) (pair (pair tested33973 (pair tested33974 tested33976)) (pair tested33977 (pair tested33978 tested33979))))) (pair (pair (pair (pair tested33980 tested33981) (pair tested33982 (pair tested33983 tested33984))) (pair (pair tested33985 tested33986) (pair tested33987 (pair tested33988 tested33989)))) (pair (pair (pair tested33990 tested33991) (pair tested33992 (pair tested33993 tested33994))) (pair (pair tested33995 (pair tested33996 tested33997)) (pair tested33999 (pair tested34000 tested34001))))))) (pair (pair (pair (pair (pair (pair tested34002 tested34003) (pair tested34004 (pair tested34005 tested34006))) (pair (pair tested34007 tested34008) (pair tested34009 (pair tested34010 tested34012)))) (pair (pair (pair tested34013 tested34014) (pair tested34015 (pair tested34016 tested34017))) (pair (pair tested34018 (pair tested34019 tested34020)) (pair tested34021 (pair tested34022 tested34024))))) (pair (pair (pair (pair tested34025 tested34026) (pair tested34027 (pair tested34028 tested34029))) (pair (pair tested34030 tested34031) (pair tested34032 (pair tested34033 tested34034)))) (pair (pair (pair tested34035 tested34036) (pair tested34037 (pair tested34039 tested34040))) (pair (pair tested34041 (pair tested34042 tested34043)) (pair tested34044 (pair tested34045 tested34046)))))) (pair (pair (pair (pair (pair tested34048 tested34049) (pair tested34050 (pair tested34051 tested34052))) (pair (pair tested34054 tested34055) (pair tested34056 (pair tested34057 tested34058)))) (pair (pair (pair tested34060 tested34061) (pair tested34062 (pair tested34063 tested34064))) (pair (pair tested34065 (pair tested34066 tested34067)) (pair tested34068 (pair tested34069 tested34070))))) (pair (pair (pair (pair tested34071 tested34072) (pair tested34073 (pair tested34074 tested34075))) (pair (pair tested34076 tested34077) (pair tested34078 (pair tested34079 tested34080)))) (pair (pair (pair tested34081 tested34082) (pair tested34084 (pair tested34085 tested34086))) (pair (pair tested34087 (pair tested34089 tested34090)) (pair tested34091 (pair tested34092 tested34093))))))))

end A366724.Junco
#print axioms A366724.Junco.page33910
