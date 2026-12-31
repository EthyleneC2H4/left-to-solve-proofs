import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at7970 : job kept 7970 = true := by decide +kernel
theorem tested7970 : Done 7970 7971 := one at7970
theorem at7971 : job kept 7971 = true := by decide +kernel
theorem tested7971 : Done 7971 7972 := one at7971
theorem at7972p0 : part 7972 0 = true := by decide +kernel
theorem at7972p1 : part 7972 1 = true := by decide +kernel
theorem at7972p2 : part 7972 2 = true := by decide +kernel
theorem at7972p3 : part 7972 3 = true := by decide +kernel
theorem tested7972 : Done 7972 7973 := one (join at7972p0 at7972p1 at7972p2 at7972p3)
theorem at7973 : job kept 7973 = true := by decide +kernel
theorem tested7973 : Done 7973 7974 := one at7973
theorem at7974 : job kept 7974 = true := by decide +kernel
theorem tested7974 : Done 7974 7975 := one at7974
theorem at7975 : job kept 7975 = true := by decide +kernel
theorem tested7975 : Done 7975 7976 := one at7975
theorem at7976 : job kept 7976 = true := by decide +kernel
theorem tested7976 : Done 7976 7977 := one at7976
theorem at7977 : job kept 7977 = true := by decide +kernel
theorem tested7977 : Done 7977 7978 := one at7977
theorem at7978 : job kept 7978 = true := by decide +kernel
theorem tested7978 : Done 7978 7979 := one at7978
theorem at7979 : job kept 7979 = true := by decide +kernel
theorem tested7979 : Done 7979 7980 := one at7979
theorem at7980 : job kept 7980 = true := by decide +kernel
theorem tested7980 : Done 7980 7981 := one at7980
theorem at7981 : job kept 7981 = true := by decide +kernel
theorem tested7981 : Done 7981 7982 := one at7981
theorem at7982 : batch kept 7982 2 = true := by decide +kernel
theorem tested7982 : Done 7982 7984 := lane at7982
theorem at7984p0 : part 7984 0 = true := by decide +kernel
theorem at7984p1 : part 7984 1 = true := by decide +kernel
theorem at7984p2 : part 7984 2 = true := by decide +kernel
theorem at7984p3 : part 7984 3 = true := by decide +kernel
theorem tested7984 : Done 7984 7985 := one (join at7984p0 at7984p1 at7984p2 at7984p3)
theorem at7985 : job kept 7985 = true := by decide +kernel
theorem tested7985 : Done 7985 7986 := one at7985
theorem at7986 : job kept 7986 = true := by decide +kernel
theorem tested7986 : Done 7986 7987 := one at7986
theorem at7987 : job kept 7987 = true := by decide +kernel
theorem tested7987 : Done 7987 7988 := one at7987
theorem at7988 : job kept 7988 = true := by decide +kernel
theorem tested7988 : Done 7988 7989 := one at7988
theorem at7989 : job kept 7989 = true := by decide +kernel
theorem tested7989 : Done 7989 7990 := one at7989
theorem at7990 : job kept 7990 = true := by decide +kernel
theorem tested7990 : Done 7990 7991 := one at7990
theorem at7991 : job kept 7991 = true := by decide +kernel
theorem tested7991 : Done 7991 7992 := one at7991
theorem at7992 : job kept 7992 = true := by decide +kernel
theorem tested7992 : Done 7992 7993 := one at7992
theorem at7993p0 : part 7993 0 = true := by decide +kernel
theorem at7993p1 : part 7993 1 = true := by decide +kernel
theorem at7993p2 : part 7993 2 = true := by decide +kernel
theorem at7993p3 : part 7993 3 = true := by decide +kernel
theorem tested7993 : Done 7993 7994 := one (join at7993p0 at7993p1 at7993p2 at7993p3)
theorem at7994 : job kept 7994 = true := by decide +kernel
theorem tested7994 : Done 7994 7995 := one at7994
theorem at7995 : job kept 7995 = true := by decide +kernel
theorem tested7995 : Done 7995 7996 := one at7995
theorem at7996p0 : part 7996 0 = true := by decide +kernel
theorem at7996p1 : part 7996 1 = true := by decide +kernel
theorem at7996p2 : part 7996 2 = true := by decide +kernel
theorem at7996p3 : part 7996 3 = true := by decide +kernel
theorem tested7996 : Done 7996 7997 := one (join at7996p0 at7996p1 at7996p2 at7996p3)
theorem at7997 : batch kept 7997 2 = true := by decide +kernel
theorem tested7997 : Done 7997 7999 := lane at7997
theorem at7999 : job kept 7999 = true := by decide +kernel
theorem tested7999 : Done 7999 8000 := one at7999
theorem at8000 : job kept 8000 = true := by decide +kernel
theorem tested8000 : Done 8000 8001 := one at8000
theorem at8001p0 : part 8001 0 = true := by decide +kernel
theorem at8001p1 : part 8001 1 = true := by decide +kernel
theorem at8001p2 : part 8001 2 = true := by decide +kernel
theorem at8001p3 : part 8001 3 = true := by decide +kernel
theorem tested8001 : Done 8001 8002 := one (join at8001p0 at8001p1 at8001p2 at8001p3)
theorem at8002 : job kept 8002 = true := by decide +kernel
theorem tested8002 : Done 8002 8003 := one at8002
theorem at8003 : job kept 8003 = true := by decide +kernel
theorem tested8003 : Done 8003 8004 := one at8003
theorem at8004 : job kept 8004 = true := by decide +kernel
theorem tested8004 : Done 8004 8005 := one at8004
theorem at8005 : job kept 8005 = true := by decide +kernel
theorem tested8005 : Done 8005 8006 := one at8005
theorem at8006 : batch kept 8006 2 = true := by decide +kernel
theorem tested8006 : Done 8006 8008 := lane at8006
theorem at8008 : job kept 8008 = true := by decide +kernel
theorem tested8008 : Done 8008 8009 := one at8008
theorem at8009 : job kept 8009 = true := by decide +kernel
theorem tested8009 : Done 8009 8010 := one at8009
theorem at8010 : job kept 8010 = true := by decide +kernel
theorem tested8010 : Done 8010 8011 := one at8010
theorem at8011 : job kept 8011 = true := by decide +kernel
theorem tested8011 : Done 8011 8012 := one at8011
theorem at8012 : batch kept 8012 2 = true := by decide +kernel
theorem tested8012 : Done 8012 8014 := lane at8012
theorem at8014p0 : part 8014 0 = true := by decide +kernel
theorem at8014p1 : part 8014 1 = true := by decide +kernel
theorem at8014p2 : part 8014 2 = true := by decide +kernel
theorem at8014p3 : part 8014 3 = true := by decide +kernel
theorem tested8014 : Done 8014 8015 := one (join at8014p0 at8014p1 at8014p2 at8014p3)
theorem at8015 : job kept 8015 = true := by decide +kernel
theorem tested8015 : Done 8015 8016 := one at8015
theorem at8016p0 : part 8016 0 = true := by decide +kernel
theorem at8016p1 : part 8016 1 = true := by decide +kernel
theorem at8016p2 : part 8016 2 = true := by decide +kernel
theorem at8016p3 : part 8016 3 = true := by decide +kernel
theorem tested8016 : Done 8016 8017 := one (join at8016p0 at8016p1 at8016p2 at8016p3)
theorem at8017p0 : part 8017 0 = true := by decide +kernel
theorem at8017p1 : part 8017 1 = true := by decide +kernel
theorem at8017p2 : part 8017 2 = true := by decide +kernel
theorem at8017p3 : part 8017 3 = true := by decide +kernel
theorem tested8017 : Done 8017 8018 := one (join at8017p0 at8017p1 at8017p2 at8017p3)
theorem at8018 : batch kept 8018 2 = true := by decide +kernel
theorem tested8018 : Done 8018 8020 := lane at8018
theorem at8020p0 : part 8020 0 = true := by decide +kernel
theorem at8020p1 : part 8020 1 = true := by decide +kernel
theorem at8020p2 : part 8020 2 = true := by decide +kernel
theorem at8020p3 : part 8020 3 = true := by decide +kernel
theorem tested8020 : Done 8020 8021 := one (join at8020p0 at8020p1 at8020p2 at8020p3)
theorem at8021 : batch kept 8021 2 = true := by decide +kernel
theorem tested8021 : Done 8021 8023 := lane at8021
theorem at8023 : job kept 8023 = true := by decide +kernel
theorem tested8023 : Done 8023 8024 := one at8023
theorem at8024 : job kept 8024 = true := by decide +kernel
theorem tested8024 : Done 8024 8025 := one at8024
theorem at8025p0 : part 8025 0 = true := by decide +kernel
theorem at8025p1 : part 8025 1 = true := by decide +kernel
theorem at8025p2 : part 8025 2 = true := by decide +kernel
theorem at8025p3 : part 8025 3 = true := by decide +kernel
theorem tested8025 : Done 8025 8026 := one (join at8025p0 at8025p1 at8025p2 at8025p3)
theorem at8026p0 : part 8026 0 = true := by decide +kernel
theorem at8026p1 : part 8026 1 = true := by decide +kernel
theorem at8026p2 : part 8026 2 = true := by decide +kernel
theorem at8026p3 : part 8026 3 = true := by decide +kernel
theorem tested8026 : Done 8026 8027 := one (join at8026p0 at8026p1 at8026p2 at8026p3)
theorem at8027 : job kept 8027 = true := by decide +kernel
theorem tested8027 : Done 8027 8028 := one at8027
theorem at8028 : job kept 8028 = true := by decide +kernel
theorem tested8028 : Done 8028 8029 := one at8028
theorem at8029 : job kept 8029 = true := by decide +kernel
theorem tested8029 : Done 8029 8030 := one at8029
theorem at8030 : job kept 8030 = true := by decide +kernel
theorem tested8030 : Done 8030 8031 := one at8030
theorem at8031 : job kept 8031 = true := by decide +kernel
theorem tested8031 : Done 8031 8032 := one at8031
theorem at8032 : job kept 8032 = true := by decide +kernel
theorem tested8032 : Done 8032 8033 := one at8032
theorem at8033 : job kept 8033 = true := by decide +kernel
theorem tested8033 : Done 8033 8034 := one at8033
theorem at8034 : job kept 8034 = true := by decide +kernel
theorem tested8034 : Done 8034 8035 := one at8034
theorem at8035 : job kept 8035 = true := by decide +kernel
theorem tested8035 : Done 8035 8036 := one at8035
theorem at8036 : job kept 8036 = true := by decide +kernel
theorem tested8036 : Done 8036 8037 := one at8036
theorem at8037 : job kept 8037 = true := by decide +kernel
theorem tested8037 : Done 8037 8038 := one at8037
theorem at8038 : job kept 8038 = true := by decide +kernel
theorem tested8038 : Done 8038 8039 := one at8038
theorem at8039 : job kept 8039 = true := by decide +kernel
theorem tested8039 : Done 8039 8040 := one at8039
theorem at8040 : job kept 8040 = true := by decide +kernel
theorem tested8040 : Done 8040 8041 := one at8040
theorem at8041p0 : part 8041 0 = true := by decide +kernel
theorem at8041p1 : part 8041 1 = true := by decide +kernel
theorem at8041p2 : part 8041 2 = true := by decide +kernel
theorem at8041p3 : part 8041 3 = true := by decide +kernel
theorem tested8041 : Done 8041 8042 := one (join at8041p0 at8041p1 at8041p2 at8041p3)
theorem at8042 : batch kept 8042 2 = true := by decide +kernel
theorem tested8042 : Done 8042 8044 := lane at8042
theorem at8044p0 : part 8044 0 = true := by decide +kernel
theorem at8044p1 : part 8044 1 = true := by decide +kernel
theorem at8044p2 : part 8044 2 = true := by decide +kernel
theorem at8044p3 : part 8044 3 = true := by decide +kernel
theorem tested8044 : Done 8044 8045 := one (join at8044p0 at8044p1 at8044p2 at8044p3)
theorem at8045 : job kept 8045 = true := by decide +kernel
theorem tested8045 : Done 8045 8046 := one at8045
theorem at8046 : job kept 8046 = true := by decide +kernel
theorem tested8046 : Done 8046 8047 := one at8046
theorem at8047 : batch kept 8047 2 = true := by decide +kernel
theorem tested8047 : Done 8047 8049 := lane at8047
theorem at8049p0 : part 8049 0 = true := by decide +kernel
theorem at8049p1 : part 8049 1 = true := by decide +kernel
theorem at8049p2 : part 8049 2 = true := by decide +kernel
theorem at8049p3 : part 8049 3 = true := by decide +kernel
theorem tested8049 : Done 8049 8050 := one (join at8049p0 at8049p1 at8049p2 at8049p3)
theorem at8050 : job kept 8050 = true := by decide +kernel
theorem tested8050 : Done 8050 8051 := one at8050
theorem at8051 : job kept 8051 = true := by decide +kernel
theorem tested8051 : Done 8051 8052 := one at8051
theorem at8052p0 : part 8052 0 = true := by decide +kernel
theorem at8052p1 : part 8052 1 = true := by decide +kernel
theorem at8052p2 : part 8052 2 = true := by decide +kernel
theorem at8052p3 : part 8052 3 = true := by decide +kernel
theorem tested8052 : Done 8052 8053 := one (join at8052p0 at8052p1 at8052p2 at8052p3)
theorem at8053 : batch kept 8053 2 = true := by decide +kernel
theorem tested8053 : Done 8053 8055 := lane at8053
theorem at8055 : job kept 8055 = true := by decide +kernel
theorem tested8055 : Done 8055 8056 := one at8055
theorem at8056p0 : part 8056 0 = true := by decide +kernel
theorem at8056p1 : part 8056 1 = true := by decide +kernel
theorem at8056p2 : part 8056 2 = true := by decide +kernel
theorem at8056p3 : part 8056 3 = true := by decide +kernel
theorem tested8056 : Done 8056 8057 := one (join at8056p0 at8056p1 at8056p2 at8056p3)
theorem at8057 : job kept 8057 = true := by decide +kernel
theorem tested8057 : Done 8057 8058 := one at8057
theorem at8058 : job kept 8058 = true := by decide +kernel
theorem tested8058 : Done 8058 8059 := one at8058
theorem at8059 : job kept 8059 = true := by decide +kernel
theorem tested8059 : Done 8059 8060 := one at8059
theorem at8060 : job kept 8060 = true := by decide +kernel
theorem tested8060 : Done 8060 8061 := one at8060
theorem at8061 : job kept 8061 = true := by decide +kernel
theorem tested8061 : Done 8061 8062 := one at8061
theorem at8062 : job kept 8062 = true := by decide +kernel
theorem tested8062 : Done 8062 8063 := one at8062
theorem at8063 : job kept 8063 = true := by decide +kernel
theorem tested8063 : Done 8063 8064 := one at8063
theorem at8064 : job kept 8064 = true := by decide +kernel
theorem tested8064 : Done 8064 8065 := one at8064
theorem at8065p0 : part 8065 0 = true := by decide +kernel
theorem at8065p1 : part 8065 1 = true := by decide +kernel
theorem at8065p2 : part 8065 2 = true := by decide +kernel
theorem at8065p3 : part 8065 3 = true := by decide +kernel
theorem tested8065 : Done 8065 8066 := one (join at8065p0 at8065p1 at8065p2 at8065p3)
theorem at8066 : batch kept 8066 2 = true := by decide +kernel
theorem tested8066 : Done 8066 8068 := lane at8066
theorem at8068 : job kept 8068 = true := by decide +kernel
theorem tested8068 : Done 8068 8069 := one at8068
theorem at8069 : job kept 8069 = true := by decide +kernel
theorem tested8069 : Done 8069 8070 := one at8069
theorem at8070 : job kept 8070 = true := by decide +kernel
theorem tested8070 : Done 8070 8071 := one at8070
theorem at8071 : job kept 8071 = true := by decide +kernel
theorem tested8071 : Done 8071 8072 := one at8071
theorem at8072 : job kept 8072 = true := by decide +kernel
theorem tested8072 : Done 8072 8073 := one at8072
theorem at8073 : job kept 8073 = true := by decide +kernel
theorem tested8073 : Done 8073 8074 := one at8073
theorem at8074p0 : part 8074 0 = true := by decide +kernel
theorem at8074p1 : part 8074 1 = true := by decide +kernel
theorem at8074p2 : part 8074 2 = true := by decide +kernel
theorem at8074p3 : part 8074 3 = true := by decide +kernel
theorem tested8074 : Done 8074 8075 := one (join at8074p0 at8074p1 at8074p2 at8074p3)
theorem at8075 : job kept 8075 = true := by decide +kernel
theorem tested8075 : Done 8075 8076 := one at8075
theorem at8076 : job kept 8076 = true := by decide +kernel
theorem tested8076 : Done 8076 8077 := one at8076
theorem at8077 : job kept 8077 = true := by decide +kernel
theorem tested8077 : Done 8077 8078 := one at8077
theorem at8078 : job kept 8078 = true := by decide +kernel
theorem tested8078 : Done 8078 8079 := one at8078
theorem at8079 : job kept 8079 = true := by decide +kernel
theorem tested8079 : Done 8079 8080 := one at8079
theorem at8080p0 : part 8080 0 = true := by decide +kernel
theorem at8080p1 : part 8080 1 = true := by decide +kernel
theorem at8080p2 : part 8080 2 = true := by decide +kernel
theorem at8080p3 : part 8080 3 = true := by decide +kernel
theorem tested8080 : Done 8080 8081 := one (join at8080p0 at8080p1 at8080p2 at8080p3)
theorem at8081 : job kept 8081 = true := by decide +kernel
theorem tested8081 : Done 8081 8082 := one at8081
theorem at8082 : job kept 8082 = true := by decide +kernel
theorem tested8082 : Done 8082 8083 := one at8082
theorem at8083 : job kept 8083 = true := by decide +kernel
theorem tested8083 : Done 8083 8084 := one at8083
theorem at8084 : job kept 8084 = true := by decide +kernel
theorem tested8084 : Done 8084 8085 := one at8084
theorem at8085 : job kept 8085 = true := by decide +kernel
theorem tested8085 : Done 8085 8086 := one at8085
theorem at8086p0 : part 8086 0 = true := by decide +kernel
theorem at8086p1 : part 8086 1 = true := by decide +kernel
theorem at8086p2 : part 8086 2 = true := by decide +kernel
theorem at8086p3 : part 8086 3 = true := by decide +kernel
theorem tested8086 : Done 8086 8087 := one (join at8086p0 at8086p1 at8086p2 at8086p3)
theorem at8087 : job kept 8087 = true := by decide +kernel
theorem tested8087 : Done 8087 8088 := one at8087
theorem at8088 : job kept 8088 = true := by decide +kernel
theorem tested8088 : Done 8088 8089 := one at8088
theorem at8089p0 : part 8089 0 = true := by decide +kernel
theorem at8089p1 : part 8089 1 = true := by decide +kernel
theorem at8089p2 : part 8089 2 = true := by decide +kernel
theorem at8089p3 : part 8089 3 = true := by decide +kernel
theorem tested8089 : Done 8089 8090 := one (join at8089p0 at8089p1 at8089p2 at8089p3)
theorem at8090 : job kept 8090 = true := by decide +kernel
theorem tested8090 : Done 8090 8091 := one at8090
theorem at8091 : job kept 8091 = true := by decide +kernel
theorem tested8091 : Done 8091 8092 := one at8091
theorem at8092 : job kept 8092 = true := by decide +kernel
theorem tested8092 : Done 8092 8093 := one at8092
theorem at8093 : job kept 8093 = true := by decide +kernel
theorem tested8093 : Done 8093 8094 := one at8093
theorem at8094 : job kept 8094 = true := by decide +kernel
theorem tested8094 : Done 8094 8095 := one at8094
theorem at8095 : job kept 8095 = true := by decide +kernel
theorem tested8095 : Done 8095 8096 := one at8095
theorem at8096 : job kept 8096 = true := by decide +kernel
theorem tested8096 : Done 8096 8097 := one at8096
theorem at8097 : job kept 8097 = true := by decide +kernel
theorem tested8097 : Done 8097 8098 := one at8097
theorem at8098 : job kept 8098 = true := by decide +kernel
theorem tested8098 : Done 8098 8099 := one at8098
theorem at8099 : job kept 8099 = true := by decide +kernel
theorem tested8099 : Done 8099 8100 := one at8099
theorem at8100p0 : part 8100 0 = true := by decide +kernel
theorem at8100p1 : part 8100 1 = true := by decide +kernel
theorem at8100p2 : part 8100 2 = true := by decide +kernel
theorem at8100p3 : part 8100 3 = true := by decide +kernel
theorem tested8100 : Done 8100 8101 := one (join at8100p0 at8100p1 at8100p2 at8100p3)
theorem at8101 : job kept 8101 = true := by decide +kernel
theorem tested8101 : Done 8101 8102 := one at8101
theorem at8102 : batch kept 8102 2 = true := by decide +kernel
theorem tested8102 : Done 8102 8104 := lane at8102
theorem at8104p0 : part 8104 0 = true := by decide +kernel
theorem at8104p1 : part 8104 1 = true := by decide +kernel
theorem at8104p2 : part 8104 2 = true := by decide +kernel
theorem at8104p3 : part 8104 3 = true := by decide +kernel
theorem tested8104 : Done 8104 8105 := one (join at8104p0 at8104p1 at8104p2 at8104p3)
theorem at8105 : job kept 8105 = true := by decide +kernel
theorem tested8105 : Done 8105 8106 := one at8105
theorem at8106 : job kept 8106 = true := by decide +kernel
theorem tested8106 : Done 8106 8107 := one at8106
theorem at8107 : job kept 8107 = true := by decide +kernel
theorem tested8107 : Done 8107 8108 := one at8107
theorem at8108 : job kept 8108 = true := by decide +kernel
theorem tested8108 : Done 8108 8109 := one at8108
theorem at8109 : job kept 8109 = true := by decide +kernel
theorem tested8109 : Done 8109 8110 := one at8109
theorem at8110 : job kept 8110 = true := by decide +kernel
theorem tested8110 : Done 8110 8111 := one at8110
theorem at8111 : job kept 8111 = true := by decide +kernel
theorem tested8111 : Done 8111 8112 := one at8111
theorem at8112 : job kept 8112 = true := by decide +kernel
theorem tested8112 : Done 8112 8113 := one at8112
theorem at8113p0 : part 8113 0 = true := by decide +kernel
theorem at8113p1 : part 8113 1 = true := by decide +kernel
theorem at8113p2 : part 8113 2 = true := by decide +kernel
theorem at8113p3 : part 8113 3 = true := by decide +kernel
theorem tested8113 : Done 8113 8114 := one (join at8113p0 at8113p1 at8113p2 at8113p3)
theorem at8114 : job kept 8114 = true := by decide +kernel
theorem tested8114 : Done 8114 8115 := one at8114
theorem at8115 : job kept 8115 = true := by decide +kernel
theorem tested8115 : Done 8115 8116 := one at8115
theorem at8116p0 : part 8116 0 = true := by decide +kernel
theorem at8116p1 : part 8116 1 = true := by decide +kernel
theorem at8116p2 : part 8116 2 = true := by decide +kernel
theorem at8116p3 : part 8116 3 = true := by decide +kernel
theorem tested8116 : Done 8116 8117 := one (join at8116p0 at8116p1 at8116p2 at8116p3)
theorem at8117 : batch kept 8117 2 = true := by decide +kernel
theorem tested8117 : Done 8117 8119 := lane at8117
theorem at8119 : job kept 8119 = true := by decide +kernel
theorem tested8119 : Done 8119 8120 := one at8119
theorem at8120 : job kept 8120 = true := by decide +kernel
theorem tested8120 : Done 8120 8121 := one at8120
theorem at8121p0 : part 8121 0 = true := by decide +kernel
theorem at8121p1 : part 8121 1 = true := by decide +kernel
theorem at8121p2 : part 8121 2 = true := by decide +kernel
theorem at8121p3 : part 8121 3 = true := by decide +kernel
theorem tested8121 : Done 8121 8122 := one (join at8121p0 at8121p1 at8121p2 at8121p3)
theorem at8122 : job kept 8122 = true := by decide +kernel
theorem tested8122 : Done 8122 8123 := one at8122
theorem at8123 : job kept 8123 = true := by decide +kernel
theorem tested8123 : Done 8123 8124 := one at8123
theorem at8124p0 : part 8124 0 = true := by decide +kernel
theorem at8124p1 : part 8124 1 = true := by decide +kernel
theorem at8124p2 : part 8124 2 = true := by decide +kernel
theorem at8124p3 : part 8124 3 = true := by decide +kernel
theorem tested8124 : Done 8124 8125 := one (join at8124p0 at8124p1 at8124p2 at8124p3)
theorem at8125 : job kept 8125 = true := by decide +kernel
theorem tested8125 : Done 8125 8126 := one at8125
theorem at8126 : batch kept 8126 2 = true := by decide +kernel
theorem tested8126 : Done 8126 8128 := lane at8126
theorem at8128p0 : part 8128 0 = true := by decide +kernel
theorem at8128p1 : part 8128 1 = true := by decide +kernel
theorem at8128p2 : part 8128 2 = true := by decide +kernel
theorem at8128p3 : part 8128 3 = true := by decide +kernel
theorem tested8128 : Done 8128 8129 := one (join at8128p0 at8128p1 at8128p2 at8128p3)
theorem at8129 : job kept 8129 = true := by decide +kernel
theorem tested8129 : Done 8129 8130 := one at8129
theorem at8130 : job kept 8130 = true := by decide +kernel
theorem tested8130 : Done 8130 8131 := one at8130
theorem at8131 : job kept 8131 = true := by decide +kernel
theorem tested8131 : Done 8131 8132 := one at8131
theorem at8132 : batch kept 8132 2 = true := by decide +kernel
theorem tested8132 : Done 8132 8134 := lane at8132
theorem at8134p0 : part 8134 0 = true := by decide +kernel
theorem at8134p1 : part 8134 1 = true := by decide +kernel
theorem at8134p2 : part 8134 2 = true := by decide +kernel
theorem at8134p3 : part 8134 3 = true := by decide +kernel
theorem tested8134 : Done 8134 8135 := one (join at8134p0 at8134p1 at8134p2 at8134p3)
theorem at8135 : job kept 8135 = true := by decide +kernel
theorem tested8135 : Done 8135 8136 := one at8135
theorem at8136p0 : part 8136 0 = true := by decide +kernel
theorem at8136p1 : part 8136 1 = true := by decide +kernel
theorem at8136p2 : part 8136 2 = true := by decide +kernel
theorem at8136p3 : part 8136 3 = true := by decide +kernel
theorem tested8136 : Done 8136 8137 := one (join at8136p0 at8136p1 at8136p2 at8136p3)
theorem at8137p0 : part 8137 0 = true := by decide +kernel
theorem at8137p1 : part 8137 1 = true := by decide +kernel
theorem at8137p2 : part 8137 2 = true := by decide +kernel
theorem at8137p3 : part 8137 3 = true := by decide +kernel
theorem tested8137 : Done 8137 8138 := one (join at8137p0 at8137p1 at8137p2 at8137p3)
theorem at8138 : batch kept 8138 2 = true := by decide +kernel
theorem tested8138 : Done 8138 8140 := lane at8138
theorem at8140p0 : part 8140 0 = true := by decide +kernel
theorem at8140p1 : part 8140 1 = true := by decide +kernel
theorem at8140p2 : part 8140 2 = true := by decide +kernel
theorem at8140p3 : part 8140 3 = true := by decide +kernel
theorem tested8140 : Done 8140 8141 := one (join at8140p0 at8140p1 at8140p2 at8140p3)
theorem at8141 : job kept 8141 = true := by decide +kernel
theorem tested8141 : Done 8141 8142 := one at8141
theorem at8142 : job kept 8142 = true := by decide +kernel
theorem tested8142 : Done 8142 8143 := one at8142
theorem at8143 : job kept 8143 = true := by decide +kernel
theorem tested8143 : Done 8143 8144 := one at8143
theorem at8144 : job kept 8144 = true := by decide +kernel
theorem tested8144 : Done 8144 8145 := one at8144
theorem at8145 : job kept 8145 = true := by decide +kernel
theorem tested8145 : Done 8145 8146 := one at8145
theorem at8146p0 : part 8146 0 = true := by decide +kernel
theorem at8146p1 : part 8146 1 = true := by decide +kernel
theorem at8146p2 : part 8146 2 = true := by decide +kernel
theorem at8146p3 : part 8146 3 = true := by decide +kernel
theorem tested8146 : Done 8146 8147 := one (join at8146p0 at8146p1 at8146p2 at8146p3)
theorem at8147 : job kept 8147 = true := by decide +kernel
theorem tested8147 : Done 8147 8148 := one at8147
theorem at8148 : job kept 8148 = true := by decide +kernel
theorem tested8148 : Done 8148 8149 := one at8148
theorem at8149 : job kept 8149 = true := by decide +kernel
theorem tested8149 : Done 8149 8150 := one at8149
theorem at8150 : job kept 8150 = true := by decide +kernel
theorem tested8150 : Done 8150 8151 := one at8150
theorem at8151 : job kept 8151 = true := by decide +kernel
theorem tested8151 : Done 8151 8152 := one at8151
theorem at8152 : job kept 8152 = true := by decide +kernel
theorem tested8152 : Done 8152 8153 := one at8152
theorem at8153 : job kept 8153 = true := by decide +kernel
theorem tested8153 : Done 8153 8154 := one at8153
theorem at8154 : job kept 8154 = true := by decide +kernel
theorem tested8154 : Done 8154 8155 := one at8154
theorem at8155 : job kept 8155 = true := by decide +kernel
theorem tested8155 : Done 8155 8156 := one at8155
theorem at8156 : job kept 8156 = true := by decide +kernel
theorem tested8156 : Done 8156 8157 := one at8156
theorem at8157 : job kept 8157 = true := by decide +kernel
theorem tested8157 : Done 8157 8158 := one at8157
theorem at8158 : job kept 8158 = true := by decide +kernel
theorem tested8158 : Done 8158 8159 := one at8158
theorem at8159 : job kept 8159 = true := by decide +kernel
theorem tested8159 : Done 8159 8160 := one at8159
theorem at8160 : job kept 8160 = true := by decide +kernel
theorem tested8160 : Done 8160 8161 := one at8160
theorem at8161p0 : part 8161 0 = true := by decide +kernel
theorem at8161p1 : part 8161 1 = true := by decide +kernel
theorem at8161p2 : part 8161 2 = true := by decide +kernel
theorem at8161p3 : part 8161 3 = true := by decide +kernel
theorem tested8161 : Done 8161 8162 := one (join at8161p0 at8161p1 at8161p2 at8161p3)

theorem page7970 : Done 7970 8162 :=
  (pair (pair (pair (pair (pair (pair (pair tested7970 tested7971) (pair tested7972 (pair tested7973 tested7974))) (pair (pair tested7975 (pair tested7976 tested7977)) (pair tested7978 (pair tested7979 tested7980)))) (pair (pair (pair tested7981 tested7982) (pair tested7984 (pair tested7985 tested7986))) (pair (pair tested7987 (pair tested7988 tested7989)) (pair tested7990 (pair tested7991 tested7992))))) (pair (pair (pair (pair tested7993 tested7994) (pair tested7995 (pair tested7996 tested7997))) (pair (pair tested7999 (pair tested8000 tested8001)) (pair tested8002 (pair tested8003 tested8004)))) (pair (pair (pair tested8005 tested8006) (pair tested8008 (pair tested8009 tested8010))) (pair (pair tested8011 (pair tested8012 tested8014)) (pair tested8015 (pair tested8016 tested8017)))))) (pair (pair (pair (pair (pair tested8018 tested8020) (pair tested8021 (pair tested8023 tested8024))) (pair (pair tested8025 (pair tested8026 tested8027)) (pair tested8028 (pair tested8029 tested8030)))) (pair (pair (pair tested8031 tested8032) (pair tested8033 (pair tested8034 tested8035))) (pair (pair tested8036 (pair tested8037 tested8038)) (pair tested8039 (pair tested8040 tested8041))))) (pair (pair (pair (pair tested8042 tested8044) (pair tested8045 (pair tested8046 tested8047))) (pair (pair tested8049 (pair tested8050 tested8051)) (pair tested8052 (pair tested8053 tested8055)))) (pair (pair (pair tested8056 tested8057) (pair tested8058 (pair tested8059 tested8060))) (pair (pair tested8061 (pair tested8062 tested8063)) (pair tested8064 (pair tested8065 tested8066))))))) (pair (pair (pair (pair (pair (pair tested8068 tested8069) (pair tested8070 (pair tested8071 tested8072))) (pair (pair tested8073 (pair tested8074 tested8075)) (pair tested8076 (pair tested8077 tested8078)))) (pair (pair (pair tested8079 tested8080) (pair tested8081 (pair tested8082 tested8083))) (pair (pair tested8084 (pair tested8085 tested8086)) (pair tested8087 (pair tested8088 tested8089))))) (pair (pair (pair (pair tested8090 tested8091) (pair tested8092 (pair tested8093 tested8094))) (pair (pair tested8095 (pair tested8096 tested8097)) (pair tested8098 (pair tested8099 tested8100)))) (pair (pair (pair tested8101 tested8102) (pair tested8104 (pair tested8105 tested8106))) (pair (pair tested8107 (pair tested8108 tested8109)) (pair tested8110 (pair tested8111 tested8112)))))) (pair (pair (pair (pair (pair tested8113 tested8114) (pair tested8115 (pair tested8116 tested8117))) (pair (pair tested8119 (pair tested8120 tested8121)) (pair tested8122 (pair tested8123 tested8124)))) (pair (pair (pair tested8125 tested8126) (pair tested8128 (pair tested8129 tested8130))) (pair (pair tested8131 (pair tested8132 tested8134)) (pair tested8135 (pair tested8136 tested8137))))) (pair (pair (pair (pair tested8138 tested8140) (pair tested8141 (pair tested8142 tested8143))) (pair (pair tested8144 (pair tested8145 tested8146)) (pair tested8147 (pair tested8148 tested8149)))) (pair (pair (pair tested8150 (pair tested8151 tested8152)) (pair tested8153 (pair tested8154 tested8155))) (pair (pair tested8156 (pair tested8157 tested8158)) (pair tested8159 (pair tested8160 tested8161))))))))

end A366724.Junco
#print axioms A366724.Junco.page7970
