import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at45911 : job kept 45911 = true := by decide +kernel
theorem tested45911 : Done 45911 45912 := one at45911
theorem at45912 : job kept 45912 = true := by decide +kernel
theorem tested45912 : Done 45912 45913 := one at45912
theorem at45913p0 : part 45913 0 = true := by decide +kernel
theorem at45913p1 : part 45913 1 = true := by decide +kernel
theorem at45913p2 : part 45913 2 = true := by decide +kernel
theorem at45913p3 : part 45913 3 = true := by decide +kernel
theorem tested45913 : Done 45913 45914 := one (join at45913p0 at45913p1 at45913p2 at45913p3)
theorem at45914 : job kept 45914 = true := by decide +kernel
theorem tested45914 : Done 45914 45915 := one at45914
theorem at45915 : job kept 45915 = true := by decide +kernel
theorem tested45915 : Done 45915 45916 := one at45915
theorem at45916p0 : part 45916 0 = true := by decide +kernel
theorem at45916p1 : part 45916 1 = true := by decide +kernel
theorem at45916p2 : part 45916 2 = true := by decide +kernel
theorem at45916p3 : part 45916 3 = true := by decide +kernel
theorem tested45916 : Done 45916 45917 := one (join at45916p0 at45916p1 at45916p2 at45916p3)
theorem at45917 : batch kept 45917 2 = true := by decide +kernel
theorem tested45917 : Done 45917 45919 := lane at45917
theorem at45919 : job kept 45919 = true := by decide +kernel
theorem tested45919 : Done 45919 45920 := one at45919
theorem at45920 : job kept 45920 = true := by decide +kernel
theorem tested45920 : Done 45920 45921 := one at45920
theorem at45921p0 : part 45921 0 = true := by decide +kernel
theorem at45921p1 : part 45921 1 = true := by decide +kernel
theorem at45921p2 : part 45921 2 = true := by decide +kernel
theorem at45921p3 : part 45921 3 = true := by decide +kernel
theorem tested45921 : Done 45921 45922 := one (join at45921p0 at45921p1 at45921p2 at45921p3)
theorem at45922 : job kept 45922 = true := by decide +kernel
theorem tested45922 : Done 45922 45923 := one at45922
theorem at45923 : job kept 45923 = true := by decide +kernel
theorem tested45923 : Done 45923 45924 := one at45923
theorem at45924p0 : part 45924 0 = true := by decide +kernel
theorem at45924p1 : part 45924 1 = true := by decide +kernel
theorem at45924p2 : part 45924 2 = true := by decide +kernel
theorem at45924p3 : part 45924 3 = true := by decide +kernel
theorem tested45924 : Done 45924 45925 := one (join at45924p0 at45924p1 at45924p2 at45924p3)
theorem at45925 : job kept 45925 = true := by decide +kernel
theorem tested45925 : Done 45925 45926 := one at45925
theorem at45926 : batch kept 45926 2 = true := by decide +kernel
theorem tested45926 : Done 45926 45928 := lane at45926
theorem at45928p0 : part 45928 0 = true := by decide +kernel
theorem at45928p1 : part 45928 1 = true := by decide +kernel
theorem at45928p2 : part 45928 2 = true := by decide +kernel
theorem at45928p3 : part 45928 3 = true := by decide +kernel
theorem tested45928 : Done 45928 45929 := one (join at45928p0 at45928p1 at45928p2 at45928p3)
theorem at45929 : job kept 45929 = true := by decide +kernel
theorem tested45929 : Done 45929 45930 := one at45929
theorem at45930 : job kept 45930 = true := by decide +kernel
theorem tested45930 : Done 45930 45931 := one at45930
theorem at45931 : job kept 45931 = true := by decide +kernel
theorem tested45931 : Done 45931 45932 := one at45931
theorem at45932 : batch kept 45932 2 = true := by decide +kernel
theorem tested45932 : Done 45932 45934 := lane at45932
theorem at45934 : job kept 45934 = true := by decide +kernel
theorem tested45934 : Done 45934 45935 := one at45934
theorem at45935 : job kept 45935 = true := by decide +kernel
theorem tested45935 : Done 45935 45936 := one at45935
theorem at45936p0 : part 45936 0 = true := by decide +kernel
theorem at45936p1 : part 45936 1 = true := by decide +kernel
theorem at45936p2 : part 45936 2 = true := by decide +kernel
theorem at45936p3 : part 45936 3 = true := by decide +kernel
theorem tested45936 : Done 45936 45937 := one (join at45936p0 at45936p1 at45936p2 at45936p3)
theorem at45937p0 : part 45937 0 = true := by decide +kernel
theorem at45937p1 : part 45937 1 = true := by decide +kernel
theorem at45937p2 : part 45937 2 = true := by decide +kernel
theorem at45937p3 : part 45937 3 = true := by decide +kernel
theorem tested45937 : Done 45937 45938 := one (join at45937p0 at45937p1 at45937p2 at45937p3)
theorem at45938 : batch kept 45938 2 = true := by decide +kernel
theorem tested45938 : Done 45938 45940 := lane at45938
theorem at45940p0 : part 45940 0 = true := by decide +kernel
theorem at45940p1 : part 45940 1 = true := by decide +kernel
theorem at45940p2 : part 45940 2 = true := by decide +kernel
theorem at45940p3 : part 45940 3 = true := by decide +kernel
theorem tested45940 : Done 45940 45941 := one (join at45940p0 at45940p1 at45940p2 at45940p3)
theorem at45941 : job kept 45941 = true := by decide +kernel
theorem tested45941 : Done 45941 45942 := one at45941
theorem at45942 : job kept 45942 = true := by decide +kernel
theorem tested45942 : Done 45942 45943 := one at45942
theorem at45943 : job kept 45943 = true := by decide +kernel
theorem tested45943 : Done 45943 45944 := one at45943
theorem at45944 : job kept 45944 = true := by decide +kernel
theorem tested45944 : Done 45944 45945 := one at45944
theorem at45945 : job kept 45945 = true := by decide +kernel
theorem tested45945 : Done 45945 45946 := one at45945
theorem at45946 : job kept 45946 = true := by decide +kernel
theorem tested45946 : Done 45946 45947 := one at45946
theorem at45947 : batch kept 45947 2 = true := by decide +kernel
theorem tested45947 : Done 45947 45949 := lane at45947
theorem at45949 : job kept 45949 = true := by decide +kernel
theorem tested45949 : Done 45949 45950 := one at45949
theorem at45950 : job kept 45950 = true := by decide +kernel
theorem tested45950 : Done 45950 45951 := one at45950
theorem at45951 : job kept 45951 = true := by decide +kernel
theorem tested45951 : Done 45951 45952 := one at45951
theorem at45952 : job kept 45952 = true := by decide +kernel
theorem tested45952 : Done 45952 45953 := one at45952
theorem at45953 : job kept 45953 = true := by decide +kernel
theorem tested45953 : Done 45953 45954 := one at45953
theorem at45954 : job kept 45954 = true := by decide +kernel
theorem tested45954 : Done 45954 45955 := one at45954
theorem at45955 : job kept 45955 = true := by decide +kernel
theorem tested45955 : Done 45955 45956 := one at45955
theorem at45956 : job kept 45956 = true := by decide +kernel
theorem tested45956 : Done 45956 45957 := one at45956
theorem at45957 : job kept 45957 = true := by decide +kernel
theorem tested45957 : Done 45957 45958 := one at45957
theorem at45958 : job kept 45958 = true := by decide +kernel
theorem tested45958 : Done 45958 45959 := one at45958
theorem at45959 : job kept 45959 = true := by decide +kernel
theorem tested45959 : Done 45959 45960 := one at45959
theorem at45960 : job kept 45960 = true := by decide +kernel
theorem tested45960 : Done 45960 45961 := one at45960
theorem at45961p0 : part 45961 0 = true := by decide +kernel
theorem at45961p1 : part 45961 1 = true := by decide +kernel
theorem at45961p2 : part 45961 2 = true := by decide +kernel
theorem at45961p3 : part 45961 3 = true := by decide +kernel
theorem tested45961 : Done 45961 45962 := one (join at45961p0 at45961p1 at45961p2 at45961p3)
theorem at45962 : batch kept 45962 2 = true := by decide +kernel
theorem tested45962 : Done 45962 45964 := lane at45962
theorem at45964p0 : part 45964 0 = true := by decide +kernel
theorem at45964p1 : part 45964 1 = true := by decide +kernel
theorem at45964p2 : part 45964 2 = true := by decide +kernel
theorem at45964p3 : part 45964 3 = true := by decide +kernel
theorem tested45964 : Done 45964 45965 := one (join at45964p0 at45964p1 at45964p2 at45964p3)
theorem at45965 : job kept 45965 = true := by decide +kernel
theorem tested45965 : Done 45965 45966 := one at45965
theorem at45966 : job kept 45966 = true := by decide +kernel
theorem tested45966 : Done 45966 45967 := one at45966
theorem at45967 : batch kept 45967 2 = true := by decide +kernel
theorem tested45967 : Done 45967 45969 := lane at45967
theorem at45969p0 : part 45969 0 = true := by decide +kernel
theorem at45969p1 : part 45969 1 = true := by decide +kernel
theorem at45969p2 : part 45969 2 = true := by decide +kernel
theorem at45969p3 : part 45969 3 = true := by decide +kernel
theorem tested45969 : Done 45969 45970 := one (join at45969p0 at45969p1 at45969p2 at45969p3)
theorem at45970p0 : part 45970 0 = true := by decide +kernel
theorem at45970p1 : part 45970 1 = true := by decide +kernel
theorem at45970p2 : part 45970 2 = true := by decide +kernel
theorem at45970p3 : part 45970 3 = true := by decide +kernel
theorem tested45970 : Done 45970 45971 := one (join at45970p0 at45970p1 at45970p2 at45970p3)
theorem at45971 : job kept 45971 = true := by decide +kernel
theorem tested45971 : Done 45971 45972 := one at45971
theorem at45972 : job kept 45972 = true := by decide +kernel
theorem tested45972 : Done 45972 45973 := one at45972
theorem at45973 : batch kept 45973 2 = true := by decide +kernel
theorem tested45973 : Done 45973 45975 := lane at45973
theorem at45975 : job kept 45975 = true := by decide +kernel
theorem tested45975 : Done 45975 45976 := one at45975
theorem at45976p0 : part 45976 0 = true := by decide +kernel
theorem at45976p1 : part 45976 1 = true := by decide +kernel
theorem at45976p2 : part 45976 2 = true := by decide +kernel
theorem at45976p3 : part 45976 3 = true := by decide +kernel
theorem tested45976 : Done 45976 45977 := one (join at45976p0 at45976p1 at45976p2 at45976p3)
theorem at45977 : job kept 45977 = true := by decide +kernel
theorem tested45977 : Done 45977 45978 := one at45977
theorem at45978 : job kept 45978 = true := by decide +kernel
theorem tested45978 : Done 45978 45979 := one at45978
theorem at45979 : job kept 45979 = true := by decide +kernel
theorem tested45979 : Done 45979 45980 := one at45979
theorem at45980 : batch kept 45980 2 = true := by decide +kernel
theorem tested45980 : Done 45980 45982 := lane at45980
theorem at45982 : job kept 45982 = true := by decide +kernel
theorem tested45982 : Done 45982 45983 := one at45982
theorem at45983 : job kept 45983 = true := by decide +kernel
theorem tested45983 : Done 45983 45984 := one at45983
theorem at45984p0 : part 45984 0 = true := by decide +kernel
theorem at45984p1 : part 45984 1 = true := by decide +kernel
theorem at45984p2 : part 45984 2 = true := by decide +kernel
theorem at45984p3 : part 45984 3 = true := by decide +kernel
theorem tested45984 : Done 45984 45985 := one (join at45984p0 at45984p1 at45984p2 at45984p3)
theorem at45985p0 : part 45985 0 = true := by decide +kernel
theorem at45985p1 : part 45985 1 = true := by decide +kernel
theorem at45985p2 : part 45985 2 = true := by decide +kernel
theorem at45985p3 : part 45985 3 = true := by decide +kernel
theorem tested45985 : Done 45985 45986 := one (join at45985p0 at45985p1 at45985p2 at45985p3)
theorem at45986 : batch kept 45986 2 = true := by decide +kernel
theorem tested45986 : Done 45986 45988 := lane at45986
theorem at45988 : job kept 45988 = true := by decide +kernel
theorem tested45988 : Done 45988 45989 := one at45988
theorem at45989 : job kept 45989 = true := by decide +kernel
theorem tested45989 : Done 45989 45990 := one at45989
theorem at45990 : job kept 45990 = true := by decide +kernel
theorem tested45990 : Done 45990 45991 := one at45990
theorem at45991 : job kept 45991 = true := by decide +kernel
theorem tested45991 : Done 45991 45992 := one at45991
theorem at45992 : job kept 45992 = true := by decide +kernel
theorem tested45992 : Done 45992 45993 := one at45992
theorem at45993 : job kept 45993 = true := by decide +kernel
theorem tested45993 : Done 45993 45994 := one at45993
theorem at45994 : job kept 45994 = true := by decide +kernel
theorem tested45994 : Done 45994 45995 := one at45994
theorem at45995 : job kept 45995 = true := by decide +kernel
theorem tested45995 : Done 45995 45996 := one at45995
theorem at45996p0 : part 45996 0 = true := by decide +kernel
theorem at45996p1 : part 45996 1 = true := by decide +kernel
theorem at45996p2 : part 45996 2 = true := by decide +kernel
theorem at45996p3 : part 45996 3 = true := by decide +kernel
theorem tested45996 : Done 45996 45997 := one (join at45996p0 at45996p1 at45996p2 at45996p3)
theorem at45997 : batch kept 45997 2 = true := by decide +kernel
theorem tested45997 : Done 45997 45999 := lane at45997
theorem at45999 : job kept 45999 = true := by decide +kernel
theorem tested45999 : Done 45999 46000 := one at45999
theorem at46000p0 : part 46000 0 = true := by decide +kernel
theorem at46000p1 : part 46000 1 = true := by decide +kernel
theorem at46000p2 : part 46000 2 = true := by decide +kernel
theorem at46000p3 : part 46000 3 = true := by decide +kernel
theorem tested46000 : Done 46000 46001 := one (join at46000p0 at46000p1 at46000p2 at46000p3)
theorem at46001 : job kept 46001 = true := by decide +kernel
theorem tested46001 : Done 46001 46002 := one at46001
theorem at46002 : job kept 46002 = true := by decide +kernel
theorem tested46002 : Done 46002 46003 := one at46002
theorem at46003 : job kept 46003 = true := by decide +kernel
theorem tested46003 : Done 46003 46004 := one at46003
theorem at46004 : job kept 46004 = true := by decide +kernel
theorem tested46004 : Done 46004 46005 := one at46004
theorem at46005 : job kept 46005 = true := by decide +kernel
theorem tested46005 : Done 46005 46006 := one at46005
theorem at46006p0 : part 46006 0 = true := by decide +kernel
theorem at46006p1 : part 46006 1 = true := by decide +kernel
theorem at46006p2 : part 46006 2 = true := by decide +kernel
theorem at46006p3 : part 46006 3 = true := by decide +kernel
theorem tested46006 : Done 46006 46007 := one (join at46006p0 at46006p1 at46006p2 at46006p3)
theorem at46007 : batch kept 46007 2 = true := by decide +kernel
theorem tested46007 : Done 46007 46009 := lane at46007
theorem at46009p0 : part 46009 0 = true := by decide +kernel
theorem at46009p1 : part 46009 1 = true := by decide +kernel
theorem at46009p2 : part 46009 2 = true := by decide +kernel
theorem at46009p3 : part 46009 3 = true := by decide +kernel
theorem tested46009 : Done 46009 46010 := one (join at46009p0 at46009p1 at46009p2 at46009p3)
theorem at46010 : batch kept 46010 2 = true := by decide +kernel
theorem tested46010 : Done 46010 46012 := lane at46010
theorem at46012p0 : part 46012 0 = true := by decide +kernel
theorem at46012p1 : part 46012 1 = true := by decide +kernel
theorem at46012p2 : part 46012 2 = true := by decide +kernel
theorem at46012p3 : part 46012 3 = true := by decide +kernel
theorem tested46012 : Done 46012 46013 := one (join at46012p0 at46012p1 at46012p2 at46012p3)
theorem at46013 : job kept 46013 = true := by decide +kernel
theorem tested46013 : Done 46013 46014 := one at46013
theorem at46014 : job kept 46014 = true := by decide +kernel
theorem tested46014 : Done 46014 46015 := one at46014
theorem at46015 : job kept 46015 = true := by decide +kernel
theorem tested46015 : Done 46015 46016 := one at46015
theorem at46016 : job kept 46016 = true := by decide +kernel
theorem tested46016 : Done 46016 46017 := one at46016
theorem at46017 : job kept 46017 = true := by decide +kernel
theorem tested46017 : Done 46017 46018 := one at46017
theorem at46018 : job kept 46018 = true := by decide +kernel
theorem tested46018 : Done 46018 46019 := one at46018
theorem at46019 : job kept 46019 = true := by decide +kernel
theorem tested46019 : Done 46019 46020 := one at46019
theorem at46020p0 : part 46020 0 = true := by decide +kernel
theorem at46020p1 : part 46020 1 = true := by decide +kernel
theorem at46020p2 : part 46020 2 = true := by decide +kernel
theorem at46020p3 : part 46020 3 = true := by decide +kernel
theorem tested46020 : Done 46020 46021 := one (join at46020p0 at46020p1 at46020p2 at46020p3)
theorem at46021 : job kept 46021 = true := by decide +kernel
theorem tested46021 : Done 46021 46022 := one at46021
theorem at46022 : batch kept 46022 2 = true := by decide +kernel
theorem tested46022 : Done 46022 46024 := lane at46022
theorem at46024p0 : part 46024 0 = true := by decide +kernel
theorem at46024p1 : part 46024 1 = true := by decide +kernel
theorem at46024p2 : part 46024 2 = true := by decide +kernel
theorem at46024p3 : part 46024 3 = true := by decide +kernel
theorem tested46024 : Done 46024 46025 := one (join at46024p0 at46024p1 at46024p2 at46024p3)
theorem at46025 : job kept 46025 = true := by decide +kernel
theorem tested46025 : Done 46025 46026 := one at46025
theorem at46026 : job kept 46026 = true := by decide +kernel
theorem tested46026 : Done 46026 46027 := one at46026
theorem at46027 : job kept 46027 = true := by decide +kernel
theorem tested46027 : Done 46027 46028 := one at46027
theorem at46028 : batch kept 46028 2 = true := by decide +kernel
theorem tested46028 : Done 46028 46030 := lane at46028
theorem at46030 : job kept 46030 = true := by decide +kernel
theorem tested46030 : Done 46030 46031 := one at46030
theorem at46031 : job kept 46031 = true := by decide +kernel
theorem tested46031 : Done 46031 46032 := one at46031
theorem at46032 : job kept 46032 = true := by decide +kernel
theorem tested46032 : Done 46032 46033 := one at46032
theorem at46033p0 : part 46033 0 = true := by decide +kernel
theorem at46033p1 : part 46033 1 = true := by decide +kernel
theorem at46033p2 : part 46033 2 = true := by decide +kernel
theorem at46033p3 : part 46033 3 = true := by decide +kernel
theorem tested46033 : Done 46033 46034 := one (join at46033p0 at46033p1 at46033p2 at46033p3)
theorem at46034 : batch kept 46034 2 = true := by decide +kernel
theorem tested46034 : Done 46034 46036 := lane at46034
theorem at46036p0 : part 46036 0 = true := by decide +kernel
theorem at46036p1 : part 46036 1 = true := by decide +kernel
theorem at46036p2 : part 46036 2 = true := by decide +kernel
theorem at46036p3 : part 46036 3 = true := by decide +kernel
theorem tested46036 : Done 46036 46037 := one (join at46036p0 at46036p1 at46036p2 at46036p3)
theorem at46037 : batch kept 46037 2 = true := by decide +kernel
theorem tested46037 : Done 46037 46039 := lane at46037
theorem at46039 : job kept 46039 = true := by decide +kernel
theorem tested46039 : Done 46039 46040 := one at46039
theorem at46040 : job kept 46040 = true := by decide +kernel
theorem tested46040 : Done 46040 46041 := one at46040
theorem at46041p0 : part 46041 0 = true := by decide +kernel
theorem at46041p1 : part 46041 1 = true := by decide +kernel
theorem at46041p2 : part 46041 2 = true := by decide +kernel
theorem at46041p3 : part 46041 3 = true := by decide +kernel
theorem tested46041 : Done 46041 46042 := one (join at46041p0 at46041p1 at46041p2 at46041p3)
theorem at46042 : job kept 46042 = true := by decide +kernel
theorem tested46042 : Done 46042 46043 := one at46042
theorem at46043 : job kept 46043 = true := by decide +kernel
theorem tested46043 : Done 46043 46044 := one at46043
theorem at46044 : job kept 46044 = true := by decide +kernel
theorem tested46044 : Done 46044 46045 := one at46044
theorem at46045 : job kept 46045 = true := by decide +kernel
theorem tested46045 : Done 46045 46046 := one at46045
theorem at46046 : batch kept 46046 2 = true := by decide +kernel
theorem tested46046 : Done 46046 46048 := lane at46046
theorem at46048p0 : part 46048 0 = true := by decide +kernel
theorem at46048p1 : part 46048 1 = true := by decide +kernel
theorem at46048p2 : part 46048 2 = true := by decide +kernel
theorem at46048p3 : part 46048 3 = true := by decide +kernel
theorem tested46048 : Done 46048 46049 := one (join at46048p0 at46048p1 at46048p2 at46048p3)
theorem at46049 : job kept 46049 = true := by decide +kernel
theorem tested46049 : Done 46049 46050 := one at46049
theorem at46050 : job kept 46050 = true := by decide +kernel
theorem tested46050 : Done 46050 46051 := one at46050
theorem at46051 : job kept 46051 = true := by decide +kernel
theorem tested46051 : Done 46051 46052 := one at46051
theorem at46052 : batch kept 46052 2 = true := by decide +kernel
theorem tested46052 : Done 46052 46054 := lane at46052
theorem at46054p0 : part 46054 0 = true := by decide +kernel
theorem at46054p1 : part 46054 1 = true := by decide +kernel
theorem at46054p2 : part 46054 2 = true := by decide +kernel
theorem at46054p3 : part 46054 3 = true := by decide +kernel
theorem tested46054 : Done 46054 46055 := one (join at46054p0 at46054p1 at46054p2 at46054p3)
theorem at46055 : job kept 46055 = true := by decide +kernel
theorem tested46055 : Done 46055 46056 := one at46055
theorem at46056 : job kept 46056 = true := by decide +kernel
theorem tested46056 : Done 46056 46057 := one at46056
theorem at46057p0 : part 46057 0 = true := by decide +kernel
theorem at46057p1 : part 46057 1 = true := by decide +kernel
theorem at46057p2 : part 46057 2 = true := by decide +kernel
theorem at46057p3 : part 46057 3 = true := by decide +kernel
theorem tested46057 : Done 46057 46058 := one (join at46057p0 at46057p1 at46057p2 at46057p3)
theorem at46058 : job kept 46058 = true := by decide +kernel
theorem tested46058 : Done 46058 46059 := one at46058
theorem at46059 : job kept 46059 = true := by decide +kernel
theorem tested46059 : Done 46059 46060 := one at46059
theorem at46060p0 : part 46060 0 = true := by decide +kernel
theorem at46060p1 : part 46060 1 = true := by decide +kernel
theorem at46060p2 : part 46060 2 = true := by decide +kernel
theorem at46060p3 : part 46060 3 = true := by decide +kernel
theorem tested46060 : Done 46060 46061 := one (join at46060p0 at46060p1 at46060p2 at46060p3)
theorem at46061 : job kept 46061 = true := by decide +kernel
theorem tested46061 : Done 46061 46062 := one at46061
theorem at46062 : job kept 46062 = true := by decide +kernel
theorem tested46062 : Done 46062 46063 := one at46062
theorem at46063 : batch kept 46063 2 = true := by decide +kernel
theorem tested46063 : Done 46063 46065 := lane at46063
theorem at46065 : job kept 46065 = true := by decide +kernel
theorem tested46065 : Done 46065 46066 := one at46065
theorem at46066p0 : part 46066 0 = true := by decide +kernel
theorem at46066p1 : part 46066 1 = true := by decide +kernel
theorem at46066p2 : part 46066 2 = true := by decide +kernel
theorem at46066p3 : part 46066 3 = true := by decide +kernel
theorem tested46066 : Done 46066 46067 := one (join at46066p0 at46066p1 at46066p2 at46066p3)
theorem at46067 : job kept 46067 = true := by decide +kernel
theorem tested46067 : Done 46067 46068 := one at46067
theorem at46068 : job kept 46068 = true := by decide +kernel
theorem tested46068 : Done 46068 46069 := one at46068
theorem at46069 : job kept 46069 = true := by decide +kernel
theorem tested46069 : Done 46069 46070 := one at46069
theorem at46070 : batch kept 46070 2 = true := by decide +kernel
theorem tested46070 : Done 46070 46072 := lane at46070
theorem at46072 : job kept 46072 = true := by decide +kernel
theorem tested46072 : Done 46072 46073 := one at46072
theorem at46073 : job kept 46073 = true := by decide +kernel
theorem tested46073 : Done 46073 46074 := one at46073
theorem at46074 : job kept 46074 = true := by decide +kernel
theorem tested46074 : Done 46074 46075 := one at46074
theorem at46075 : job kept 46075 = true := by decide +kernel
theorem tested46075 : Done 46075 46076 := one at46075
theorem at46076 : job kept 46076 = true := by decide +kernel
theorem tested46076 : Done 46076 46077 := one at46076
theorem at46077 : job kept 46077 = true := by decide +kernel
theorem tested46077 : Done 46077 46078 := one at46077
theorem at46078 : job kept 46078 = true := by decide +kernel
theorem tested46078 : Done 46078 46079 := one at46078
theorem at46079 : job kept 46079 = true := by decide +kernel
theorem tested46079 : Done 46079 46080 := one at46079
theorem at46080 : job kept 46080 = true := by decide +kernel
theorem tested46080 : Done 46080 46081 := one at46080
theorem at46081p0 : part 46081 0 = true := by decide +kernel
theorem at46081p1 : part 46081 1 = true := by decide +kernel
theorem at46081p2 : part 46081 2 = true := by decide +kernel
theorem at46081p3 : part 46081 3 = true := by decide +kernel
theorem tested46081 : Done 46081 46082 := one (join at46081p0 at46081p1 at46081p2 at46081p3)
theorem at46082 : batch kept 46082 2 = true := by decide +kernel
theorem tested46082 : Done 46082 46084 := lane at46082
theorem at46084p0 : part 46084 0 = true := by decide +kernel
theorem at46084p1 : part 46084 1 = true := by decide +kernel
theorem at46084p2 : part 46084 2 = true := by decide +kernel
theorem at46084p3 : part 46084 3 = true := by decide +kernel
theorem tested46084 : Done 46084 46085 := one (join at46084p0 at46084p1 at46084p2 at46084p3)
theorem at46085 : job kept 46085 = true := by decide +kernel
theorem tested46085 : Done 46085 46086 := one at46085
theorem at46086 : job kept 46086 = true := by decide +kernel
theorem tested46086 : Done 46086 46087 := one at46086
theorem at46087 : job kept 46087 = true := by decide +kernel
theorem tested46087 : Done 46087 46088 := one at46087
theorem at46088 : job kept 46088 = true := by decide +kernel
theorem tested46088 : Done 46088 46089 := one at46088
theorem at46089p0 : part 46089 0 = true := by decide +kernel
theorem at46089p1 : part 46089 1 = true := by decide +kernel
theorem at46089p2 : part 46089 2 = true := by decide +kernel
theorem at46089p3 : part 46089 3 = true := by decide +kernel
theorem tested46089 : Done 46089 46090 := one (join at46089p0 at46089p1 at46089p2 at46089p3)
theorem at46090p0 : part 46090 0 = true := by decide +kernel
theorem at46090p1 : part 46090 1 = true := by decide +kernel
theorem at46090p2 : part 46090 2 = true := by decide +kernel
theorem at46090p3 : part 46090 3 = true := by decide +kernel
theorem tested46090 : Done 46090 46091 := one (join at46090p0 at46090p1 at46090p2 at46090p3)
theorem at46091 : batch kept 46091 2 = true := by decide +kernel
theorem tested46091 : Done 46091 46093 := lane at46091
theorem at46093 : job kept 46093 = true := by decide +kernel
theorem tested46093 : Done 46093 46094 := one at46093
theorem at46094 : job kept 46094 = true := by decide +kernel
theorem tested46094 : Done 46094 46095 := one at46094
theorem at46095 : job kept 46095 = true := by decide +kernel
theorem tested46095 : Done 46095 46096 := one at46095
theorem at46096p0 : part 46096 0 = true := by decide +kernel
theorem at46096p1 : part 46096 1 = true := by decide +kernel
theorem at46096p2 : part 46096 2 = true := by decide +kernel
theorem at46096p3 : part 46096 3 = true := by decide +kernel
theorem tested46096 : Done 46096 46097 := one (join at46096p0 at46096p1 at46096p2 at46096p3)
theorem at46097 : job kept 46097 = true := by decide +kernel
theorem tested46097 : Done 46097 46098 := one at46097
theorem at46098 : job kept 46098 = true := by decide +kernel
theorem tested46098 : Done 46098 46099 := one at46098
theorem at46099 : job kept 46099 = true := by decide +kernel
theorem tested46099 : Done 46099 46100 := one at46099
theorem at46100 : job kept 46100 = true := by decide +kernel
theorem tested46100 : Done 46100 46101 := one at46100
theorem at46101 : job kept 46101 = true := by decide +kernel
theorem tested46101 : Done 46101 46102 := one at46101
theorem at46102 : job kept 46102 = true := by decide +kernel
theorem tested46102 : Done 46102 46103 := one at46102
theorem at46103 : job kept 46103 = true := by decide +kernel
theorem tested46103 : Done 46103 46104 := one at46103
theorem at46104p0 : part 46104 0 = true := by decide +kernel
theorem at46104p1 : part 46104 1 = true := by decide +kernel
theorem at46104p2 : part 46104 2 = true := by decide +kernel
theorem at46104p3 : part 46104 3 = true := by decide +kernel
theorem tested46104 : Done 46104 46105 := one (join at46104p0 at46104p1 at46104p2 at46104p3)
theorem at46105p0 : part 46105 0 = true := by decide +kernel
theorem at46105p1 : part 46105 1 = true := by decide +kernel
theorem at46105p2 : part 46105 2 = true := by decide +kernel
theorem at46105p3 : part 46105 3 = true := by decide +kernel
theorem tested46105 : Done 46105 46106 := one (join at46105p0 at46105p1 at46105p2 at46105p3)
theorem at46106 : batch kept 46106 2 = true := by decide +kernel
theorem tested46106 : Done 46106 46108 := lane at46106
theorem at46108p0 : part 46108 0 = true := by decide +kernel
theorem at46108p1 : part 46108 1 = true := by decide +kernel
theorem at46108p2 : part 46108 2 = true := by decide +kernel
theorem at46108p3 : part 46108 3 = true := by decide +kernel
theorem tested46108 : Done 46108 46109 := one (join at46108p0 at46108p1 at46108p2 at46108p3)
theorem at46109 : job kept 46109 = true := by decide +kernel
theorem tested46109 : Done 46109 46110 := one at46109
theorem at46110 : job kept 46110 = true := by decide +kernel
theorem tested46110 : Done 46110 46111 := one at46110
theorem at46111 : job kept 46111 = true := by decide +kernel
theorem tested46111 : Done 46111 46112 := one at46111
theorem at46112 : job kept 46112 = true := by decide +kernel
theorem tested46112 : Done 46112 46113 := one at46112
theorem at46113 : job kept 46113 = true := by decide +kernel
theorem tested46113 : Done 46113 46114 := one at46113
theorem at46114 : job kept 46114 = true := by decide +kernel
theorem tested46114 : Done 46114 46115 := one at46114
theorem at46115 : job kept 46115 = true := by decide +kernel
theorem tested46115 : Done 46115 46116 := one at46115
theorem at46116 : job kept 46116 = true := by decide +kernel
theorem tested46116 : Done 46116 46117 := one at46116
theorem at46117 : job kept 46117 = true := by decide +kernel
theorem tested46117 : Done 46117 46118 := one at46117
theorem at46118 : batch kept 46118 2 = true := by decide +kernel
theorem tested46118 : Done 46118 46120 := lane at46118
theorem at46120p0 : part 46120 0 = true := by decide +kernel
theorem at46120p1 : part 46120 1 = true := by decide +kernel
theorem at46120p2 : part 46120 2 = true := by decide +kernel
theorem at46120p3 : part 46120 3 = true := by decide +kernel
theorem tested46120 : Done 46120 46121 := one (join at46120p0 at46120p1 at46120p2 at46120p3)

theorem page45911 : Done 45911 46121 :=
  (pair (pair (pair (pair (pair (pair (pair tested45911 tested45912) (pair tested45913 (pair tested45914 tested45915))) (pair (pair tested45916 (pair tested45917 tested45919)) (pair tested45920 (pair tested45921 tested45922)))) (pair (pair (pair tested45923 (pair tested45924 tested45925)) (pair tested45926 (pair tested45928 tested45929))) (pair (pair tested45930 (pair tested45931 tested45932)) (pair tested45934 (pair tested45935 tested45936))))) (pair (pair (pair (pair tested45937 tested45938) (pair tested45940 (pair tested45941 tested45942))) (pair (pair tested45943 (pair tested45944 tested45945)) (pair tested45946 (pair tested45947 tested45949)))) (pair (pair (pair tested45950 (pair tested45951 tested45952)) (pair tested45953 (pair tested45954 tested45955))) (pair (pair tested45956 (pair tested45957 tested45958)) (pair tested45959 (pair tested45960 tested45961)))))) (pair (pair (pair (pair (pair tested45962 tested45964) (pair tested45965 (pair tested45966 tested45967))) (pair (pair tested45969 (pair tested45970 tested45971)) (pair tested45972 (pair tested45973 tested45975)))) (pair (pair (pair tested45976 (pair tested45977 tested45978)) (pair tested45979 (pair tested45980 tested45982))) (pair (pair tested45983 (pair tested45984 tested45985)) (pair tested45986 (pair tested45988 tested45989))))) (pair (pair (pair (pair tested45990 tested45991) (pair tested45992 (pair tested45993 tested45994))) (pair (pair tested45995 (pair tested45996 tested45997)) (pair tested45999 (pair tested46000 tested46001)))) (pair (pair (pair tested46002 (pair tested46003 tested46004)) (pair tested46005 (pair tested46006 tested46007))) (pair (pair tested46009 (pair tested46010 tested46012)) (pair tested46013 (pair tested46014 tested46015))))))) (pair (pair (pair (pair (pair (pair tested46016 tested46017) (pair tested46018 (pair tested46019 tested46020))) (pair (pair tested46021 (pair tested46022 tested46024)) (pair tested46025 (pair tested46026 tested46027)))) (pair (pair (pair tested46028 (pair tested46030 tested46031)) (pair tested46032 (pair tested46033 tested46034))) (pair (pair tested46036 (pair tested46037 tested46039)) (pair tested46040 (pair tested46041 tested46042))))) (pair (pair (pair (pair tested46043 tested46044) (pair tested46045 (pair tested46046 tested46048))) (pair (pair tested46049 (pair tested46050 tested46051)) (pair tested46052 (pair tested46054 tested46055)))) (pair (pair (pair tested46056 (pair tested46057 tested46058)) (pair tested46059 (pair tested46060 tested46061))) (pair (pair tested46062 (pair tested46063 tested46065)) (pair tested46066 (pair tested46067 tested46068)))))) (pair (pair (pair (pair (pair tested46069 tested46070) (pair tested46072 (pair tested46073 tested46074))) (pair (pair tested46075 (pair tested46076 tested46077)) (pair tested46078 (pair tested46079 tested46080)))) (pair (pair (pair tested46081 (pair tested46082 tested46084)) (pair tested46085 (pair tested46086 tested46087))) (pair (pair tested46088 (pair tested46089 tested46090)) (pair tested46091 (pair tested46093 tested46094))))) (pair (pair (pair (pair tested46095 (pair tested46096 tested46097)) (pair tested46098 (pair tested46099 tested46100))) (pair (pair tested46101 (pair tested46102 tested46103)) (pair tested46104 (pair tested46105 tested46106)))) (pair (pair (pair tested46108 (pair tested46109 tested46110)) (pair tested46111 (pair tested46112 tested46113))) (pair (pair tested46114 (pair tested46115 tested46116)) (pair tested46117 (pair tested46118 tested46120))))))))

end A366724.Junco
#print axioms A366724.Junco.page45911
