import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at29005 : job kept 29005 = true := by decide +kernel
theorem tested29005 : Done 29005 29006 := one at29005
theorem at29006 : batch kept 29006 2 = true := by decide +kernel
theorem tested29006 : Done 29006 29008 := lane at29006
theorem at29008 : job kept 29008 = true := by decide +kernel
theorem tested29008 : Done 29008 29009 := one at29008
theorem at29009 : job kept 29009 = true := by decide +kernel
theorem tested29009 : Done 29009 29010 := one at29009
theorem at29010 : job kept 29010 = true := by decide +kernel
theorem tested29010 : Done 29010 29011 := one at29010
theorem at29011 : job kept 29011 = true := by decide +kernel
theorem tested29011 : Done 29011 29012 := one at29011
theorem at29012 : batch kept 29012 2 = true := by decide +kernel
theorem tested29012 : Done 29012 29014 := lane at29012
theorem at29014p0 : part 29014 0 = true := by decide +kernel
theorem at29014p1 : part 29014 1 = true := by decide +kernel
theorem at29014p2 : part 29014 2 = true := by decide +kernel
theorem at29014p3 : part 29014 3 = true := by decide +kernel
theorem tested29014 : Done 29014 29015 := one (join at29014p0 at29014p1 at29014p2 at29014p3)
theorem at29015 : job kept 29015 = true := by decide +kernel
theorem tested29015 : Done 29015 29016 := one at29015
theorem at29016p0 : part 29016 0 = true := by decide +kernel
theorem at29016p1 : part 29016 1 = true := by decide +kernel
theorem at29016p2 : part 29016 2 = true := by decide +kernel
theorem at29016p3 : part 29016 3 = true := by decide +kernel
theorem tested29016 : Done 29016 29017 := one (join at29016p0 at29016p1 at29016p2 at29016p3)
theorem at29017p0 : part 29017 0 = true := by decide +kernel
theorem at29017p1 : part 29017 1 = true := by decide +kernel
theorem at29017p2 : part 29017 2 = true := by decide +kernel
theorem at29017p3 : part 29017 3 = true := by decide +kernel
theorem tested29017 : Done 29017 29018 := one (join at29017p0 at29017p1 at29017p2 at29017p3)
theorem at29018 : batch kept 29018 2 = true := by decide +kernel
theorem tested29018 : Done 29018 29020 := lane at29018
theorem at29020p0 : part 29020 0 = true := by decide +kernel
theorem at29020p1 : part 29020 1 = true := by decide +kernel
theorem at29020p2 : part 29020 2 = true := by decide +kernel
theorem at29020p3 : part 29020 3 = true := by decide +kernel
theorem tested29020 : Done 29020 29021 := one (join at29020p0 at29020p1 at29020p2 at29020p3)
theorem at29021 : job kept 29021 = true := by decide +kernel
theorem tested29021 : Done 29021 29022 := one at29021
theorem at29022 : job kept 29022 = true := by decide +kernel
theorem tested29022 : Done 29022 29023 := one at29022
theorem at29023 : job kept 29023 = true := by decide +kernel
theorem tested29023 : Done 29023 29024 := one at29023
theorem at29024 : job kept 29024 = true := by decide +kernel
theorem tested29024 : Done 29024 29025 := one at29024
theorem at29025 : job kept 29025 = true := by decide +kernel
theorem tested29025 : Done 29025 29026 := one at29025
theorem at29026p0 : part 29026 0 = true := by decide +kernel
theorem at29026p1 : part 29026 1 = true := by decide +kernel
theorem at29026p2 : part 29026 2 = true := by decide +kernel
theorem at29026p3 : part 29026 3 = true := by decide +kernel
theorem tested29026 : Done 29026 29027 := one (join at29026p0 at29026p1 at29026p2 at29026p3)
theorem at29027 : job kept 29027 = true := by decide +kernel
theorem tested29027 : Done 29027 29028 := one at29027
theorem at29028 : job kept 29028 = true := by decide +kernel
theorem tested29028 : Done 29028 29029 := one at29028
theorem at29029 : job kept 29029 = true := by decide +kernel
theorem tested29029 : Done 29029 29030 := one at29029
theorem at29030 : job kept 29030 = true := by decide +kernel
theorem tested29030 : Done 29030 29031 := one at29030
theorem at29031 : job kept 29031 = true := by decide +kernel
theorem tested29031 : Done 29031 29032 := one at29031
theorem at29032 : job kept 29032 = true := by decide +kernel
theorem tested29032 : Done 29032 29033 := one at29032
theorem at29033 : job kept 29033 = true := by decide +kernel
theorem tested29033 : Done 29033 29034 := one at29033
theorem at29034 : job kept 29034 = true := by decide +kernel
theorem tested29034 : Done 29034 29035 := one at29034
theorem at29035 : job kept 29035 = true := by decide +kernel
theorem tested29035 : Done 29035 29036 := one at29035
theorem at29036 : job kept 29036 = true := by decide +kernel
theorem tested29036 : Done 29036 29037 := one at29036
theorem at29037 : job kept 29037 = true := by decide +kernel
theorem tested29037 : Done 29037 29038 := one at29037
theorem at29038 : job kept 29038 = true := by decide +kernel
theorem tested29038 : Done 29038 29039 := one at29038
theorem at29039 : job kept 29039 = true := by decide +kernel
theorem tested29039 : Done 29039 29040 := one at29039
theorem at29040 : job kept 29040 = true := by decide +kernel
theorem tested29040 : Done 29040 29041 := one at29040
theorem at29041p0 : part 29041 0 = true := by decide +kernel
theorem at29041p1 : part 29041 1 = true := by decide +kernel
theorem at29041p2 : part 29041 2 = true := by decide +kernel
theorem at29041p3 : part 29041 3 = true := by decide +kernel
theorem tested29041 : Done 29041 29042 := one (join at29041p0 at29041p1 at29041p2 at29041p3)
theorem at29042 : batch kept 29042 2 = true := by decide +kernel
theorem tested29042 : Done 29042 29044 := lane at29042
theorem at29044p0 : part 29044 0 = true := by decide +kernel
theorem at29044p1 : part 29044 1 = true := by decide +kernel
theorem at29044p2 : part 29044 2 = true := by decide +kernel
theorem at29044p3 : part 29044 3 = true := by decide +kernel
theorem tested29044 : Done 29044 29045 := one (join at29044p0 at29044p1 at29044p2 at29044p3)
theorem at29045 : job kept 29045 = true := by decide +kernel
theorem tested29045 : Done 29045 29046 := one at29045
theorem at29046 : job kept 29046 = true := by decide +kernel
theorem tested29046 : Done 29046 29047 := one at29046
theorem at29047 : batch kept 29047 2 = true := by decide +kernel
theorem tested29047 : Done 29047 29049 := lane at29047
theorem at29049p0 : part 29049 0 = true := by decide +kernel
theorem at29049p1 : part 29049 1 = true := by decide +kernel
theorem at29049p2 : part 29049 2 = true := by decide +kernel
theorem at29049p3 : part 29049 3 = true := by decide +kernel
theorem tested29049 : Done 29049 29050 := one (join at29049p0 at29049p1 at29049p2 at29049p3)
theorem at29050 : job kept 29050 = true := by decide +kernel
theorem tested29050 : Done 29050 29051 := one at29050
theorem at29051 : job kept 29051 = true := by decide +kernel
theorem tested29051 : Done 29051 29052 := one at29051
theorem at29052 : job kept 29052 = true := by decide +kernel
theorem tested29052 : Done 29052 29053 := one at29052
theorem at29053 : batch kept 29053 2 = true := by decide +kernel
theorem tested29053 : Done 29053 29055 := lane at29053
theorem at29055 : job kept 29055 = true := by decide +kernel
theorem tested29055 : Done 29055 29056 := one at29055
theorem at29056p0 : part 29056 0 = true := by decide +kernel
theorem at29056p1 : part 29056 1 = true := by decide +kernel
theorem at29056p2 : part 29056 2 = true := by decide +kernel
theorem at29056p3 : part 29056 3 = true := by decide +kernel
theorem tested29056 : Done 29056 29057 := one (join at29056p0 at29056p1 at29056p2 at29056p3)
theorem at29057 : job kept 29057 = true := by decide +kernel
theorem tested29057 : Done 29057 29058 := one at29057
theorem at29058 : job kept 29058 = true := by decide +kernel
theorem tested29058 : Done 29058 29059 := one at29058
theorem at29059 : job kept 29059 = true := by decide +kernel
theorem tested29059 : Done 29059 29060 := one at29059
theorem at29060 : job kept 29060 = true := by decide +kernel
theorem tested29060 : Done 29060 29061 := one at29060
theorem at29061 : job kept 29061 = true := by decide +kernel
theorem tested29061 : Done 29061 29062 := one at29061
theorem at29062 : job kept 29062 = true := by decide +kernel
theorem tested29062 : Done 29062 29063 := one at29062
theorem at29063 : job kept 29063 = true := by decide +kernel
theorem tested29063 : Done 29063 29064 := one at29063
theorem at29064 : job kept 29064 = true := by decide +kernel
theorem tested29064 : Done 29064 29065 := one at29064
theorem at29065p0 : part 29065 0 = true := by decide +kernel
theorem at29065p1 : part 29065 1 = true := by decide +kernel
theorem at29065p2 : part 29065 2 = true := by decide +kernel
theorem at29065p3 : part 29065 3 = true := by decide +kernel
theorem tested29065 : Done 29065 29066 := one (join at29065p0 at29065p1 at29065p2 at29065p3)
theorem at29066 : job kept 29066 = true := by decide +kernel
theorem tested29066 : Done 29066 29067 := one at29066
theorem at29067 : job kept 29067 = true := by decide +kernel
theorem tested29067 : Done 29067 29068 := one at29067
theorem at29068 : job kept 29068 = true := by decide +kernel
theorem tested29068 : Done 29068 29069 := one at29068
theorem at29069 : job kept 29069 = true := by decide +kernel
theorem tested29069 : Done 29069 29070 := one at29069
theorem at29070 : job kept 29070 = true := by decide +kernel
theorem tested29070 : Done 29070 29071 := one at29070
theorem at29071 : job kept 29071 = true := by decide +kernel
theorem tested29071 : Done 29071 29072 := one at29071
theorem at29072 : job kept 29072 = true := by decide +kernel
theorem tested29072 : Done 29072 29073 := one at29072
theorem at29073 : job kept 29073 = true := by decide +kernel
theorem tested29073 : Done 29073 29074 := one at29073
theorem at29074p0 : part 29074 0 = true := by decide +kernel
theorem at29074p1 : part 29074 1 = true := by decide +kernel
theorem at29074p2 : part 29074 2 = true := by decide +kernel
theorem at29074p3 : part 29074 3 = true := by decide +kernel
theorem tested29074 : Done 29074 29075 := one (join at29074p0 at29074p1 at29074p2 at29074p3)
theorem at29075 : job kept 29075 = true := by decide +kernel
theorem tested29075 : Done 29075 29076 := one at29075
theorem at29076p0 : part 29076 0 = true := by decide +kernel
theorem at29076p1 : part 29076 1 = true := by decide +kernel
theorem at29076p2 : part 29076 2 = true := by decide +kernel
theorem at29076p3 : part 29076 3 = true := by decide +kernel
theorem tested29076 : Done 29076 29077 := one (join at29076p0 at29076p1 at29076p2 at29076p3)
theorem at29077 : job kept 29077 = true := by decide +kernel
theorem tested29077 : Done 29077 29078 := one at29077
theorem at29078 : job kept 29078 = true := by decide +kernel
theorem tested29078 : Done 29078 29079 := one at29078
theorem at29079 : job kept 29079 = true := by decide +kernel
theorem tested29079 : Done 29079 29080 := one at29079
theorem at29080p0 : part 29080 0 = true := by decide +kernel
theorem at29080p1 : part 29080 1 = true := by decide +kernel
theorem at29080p2 : part 29080 2 = true := by decide +kernel
theorem at29080p3 : part 29080 3 = true := by decide +kernel
theorem tested29080 : Done 29080 29081 := one (join at29080p0 at29080p1 at29080p2 at29080p3)
theorem at29081 : job kept 29081 = true := by decide +kernel
theorem tested29081 : Done 29081 29082 := one at29081
theorem at29082 : job kept 29082 = true := by decide +kernel
theorem tested29082 : Done 29082 29083 := one at29082
theorem at29083 : job kept 29083 = true := by decide +kernel
theorem tested29083 : Done 29083 29084 := one at29083
theorem at29084 : job kept 29084 = true := by decide +kernel
theorem tested29084 : Done 29084 29085 := one at29084
theorem at29085 : job kept 29085 = true := by decide +kernel
theorem tested29085 : Done 29085 29086 := one at29085
theorem at29086p0 : part 29086 0 = true := by decide +kernel
theorem at29086p1 : part 29086 1 = true := by decide +kernel
theorem at29086p2 : part 29086 2 = true := by decide +kernel
theorem at29086p3 : part 29086 3 = true := by decide +kernel
theorem tested29086 : Done 29086 29087 := one (join at29086p0 at29086p1 at29086p2 at29086p3)
theorem at29087 : job kept 29087 = true := by decide +kernel
theorem tested29087 : Done 29087 29088 := one at29087
theorem at29088 : job kept 29088 = true := by decide +kernel
theorem tested29088 : Done 29088 29089 := one at29088
theorem at29089p0 : part 29089 0 = true := by decide +kernel
theorem at29089p1 : part 29089 1 = true := by decide +kernel
theorem at29089p2 : part 29089 2 = true := by decide +kernel
theorem at29089p3 : part 29089 3 = true := by decide +kernel
theorem tested29089 : Done 29089 29090 := one (join at29089p0 at29089p1 at29089p2 at29089p3)
theorem at29090 : job kept 29090 = true := by decide +kernel
theorem tested29090 : Done 29090 29091 := one at29090
theorem at29091 : job kept 29091 = true := by decide +kernel
theorem tested29091 : Done 29091 29092 := one at29091
theorem at29092 : job kept 29092 = true := by decide +kernel
theorem tested29092 : Done 29092 29093 := one at29092
theorem at29093 : job kept 29093 = true := by decide +kernel
theorem tested29093 : Done 29093 29094 := one at29093
theorem at29094p0 : part 29094 0 = true := by decide +kernel
theorem at29094p1 : part 29094 1 = true := by decide +kernel
theorem at29094p2 : part 29094 2 = true := by decide +kernel
theorem at29094p3 : part 29094 3 = true := by decide +kernel
theorem tested29094 : Done 29094 29095 := one (join at29094p0 at29094p1 at29094p2 at29094p3)
theorem at29095 : job kept 29095 = true := by decide +kernel
theorem tested29095 : Done 29095 29096 := one at29095
theorem at29096 : job kept 29096 = true := by decide +kernel
theorem tested29096 : Done 29096 29097 := one at29096
theorem at29097 : job kept 29097 = true := by decide +kernel
theorem tested29097 : Done 29097 29098 := one at29097
theorem at29098 : job kept 29098 = true := by decide +kernel
theorem tested29098 : Done 29098 29099 := one at29098
theorem at29099 : job kept 29099 = true := by decide +kernel
theorem tested29099 : Done 29099 29100 := one at29099
theorem at29100p0 : part 29100 0 = true := by decide +kernel
theorem at29100p1 : part 29100 1 = true := by decide +kernel
theorem at29100p2 : part 29100 2 = true := by decide +kernel
theorem at29100p3 : part 29100 3 = true := by decide +kernel
theorem tested29100 : Done 29100 29101 := one (join at29100p0 at29100p1 at29100p2 at29100p3)
theorem at29101 : job kept 29101 = true := by decide +kernel
theorem tested29101 : Done 29101 29102 := one at29101
theorem at29102 : batch kept 29102 2 = true := by decide +kernel
theorem tested29102 : Done 29102 29104 := lane at29102
theorem at29104p0 : part 29104 0 = true := by decide +kernel
theorem at29104p1 : part 29104 1 = true := by decide +kernel
theorem at29104p2 : part 29104 2 = true := by decide +kernel
theorem at29104p3 : part 29104 3 = true := by decide +kernel
theorem tested29104 : Done 29104 29105 := one (join at29104p0 at29104p1 at29104p2 at29104p3)
theorem at29105 : job kept 29105 = true := by decide +kernel
theorem tested29105 : Done 29105 29106 := one at29105
theorem at29106 : job kept 29106 = true := by decide +kernel
theorem tested29106 : Done 29106 29107 := one at29106
theorem at29107 : job kept 29107 = true := by decide +kernel
theorem tested29107 : Done 29107 29108 := one at29107
theorem at29108 : job kept 29108 = true := by decide +kernel
theorem tested29108 : Done 29108 29109 := one at29108
theorem at29109 : job kept 29109 = true := by decide +kernel
theorem tested29109 : Done 29109 29110 := one at29109
theorem at29110 : job kept 29110 = true := by decide +kernel
theorem tested29110 : Done 29110 29111 := one at29110
theorem at29111 : job kept 29111 = true := by decide +kernel
theorem tested29111 : Done 29111 29112 := one at29111
theorem at29112 : job kept 29112 = true := by decide +kernel
theorem tested29112 : Done 29112 29113 := one at29112
theorem at29113p0 : part 29113 0 = true := by decide +kernel
theorem at29113p1 : part 29113 1 = true := by decide +kernel
theorem at29113p2 : part 29113 2 = true := by decide +kernel
theorem at29113p3 : part 29113 3 = true := by decide +kernel
theorem tested29113 : Done 29113 29114 := one (join at29113p0 at29113p1 at29113p2 at29113p3)
theorem at29114 : job kept 29114 = true := by decide +kernel
theorem tested29114 : Done 29114 29115 := one at29114
theorem at29115 : job kept 29115 = true := by decide +kernel
theorem tested29115 : Done 29115 29116 := one at29115
theorem at29116p0 : part 29116 0 = true := by decide +kernel
theorem at29116p1 : part 29116 1 = true := by decide +kernel
theorem at29116p2 : part 29116 2 = true := by decide +kernel
theorem at29116p3 : part 29116 3 = true := by decide +kernel
theorem tested29116 : Done 29116 29117 := one (join at29116p0 at29116p1 at29116p2 at29116p3)
theorem at29117 : batch kept 29117 2 = true := by decide +kernel
theorem tested29117 : Done 29117 29119 := lane at29117
theorem at29119 : job kept 29119 = true := by decide +kernel
theorem tested29119 : Done 29119 29120 := one at29119
theorem at29120 : job kept 29120 = true := by decide +kernel
theorem tested29120 : Done 29120 29121 := one at29120
theorem at29121p0 : part 29121 0 = true := by decide +kernel
theorem at29121p1 : part 29121 1 = true := by decide +kernel
theorem at29121p2 : part 29121 2 = true := by decide +kernel
theorem at29121p3 : part 29121 3 = true := by decide +kernel
theorem tested29121 : Done 29121 29122 := one (join at29121p0 at29121p1 at29121p2 at29121p3)
theorem at29122 : job kept 29122 = true := by decide +kernel
theorem tested29122 : Done 29122 29123 := one at29122
theorem at29123 : job kept 29123 = true := by decide +kernel
theorem tested29123 : Done 29123 29124 := one at29123
theorem at29124 : job kept 29124 = true := by decide +kernel
theorem tested29124 : Done 29124 29125 := one at29124
theorem at29125 : job kept 29125 = true := by decide +kernel
theorem tested29125 : Done 29125 29126 := one at29125
theorem at29126 : batch kept 29126 2 = true := by decide +kernel
theorem tested29126 : Done 29126 29128 := lane at29126
theorem at29128p0 : part 29128 0 = true := by decide +kernel
theorem at29128p1 : part 29128 1 = true := by decide +kernel
theorem at29128p2 : part 29128 2 = true := by decide +kernel
theorem at29128p3 : part 29128 3 = true := by decide +kernel
theorem tested29128 : Done 29128 29129 := one (join at29128p0 at29128p1 at29128p2 at29128p3)
theorem at29129 : job kept 29129 = true := by decide +kernel
theorem tested29129 : Done 29129 29130 := one at29129
theorem at29130 : job kept 29130 = true := by decide +kernel
theorem tested29130 : Done 29130 29131 := one at29130
theorem at29131 : job kept 29131 = true := by decide +kernel
theorem tested29131 : Done 29131 29132 := one at29131
theorem at29132 : batch kept 29132 2 = true := by decide +kernel
theorem tested29132 : Done 29132 29134 := lane at29132
theorem at29134p0 : part 29134 0 = true := by decide +kernel
theorem at29134p1 : part 29134 1 = true := by decide +kernel
theorem at29134p2 : part 29134 2 = true := by decide +kernel
theorem at29134p3 : part 29134 3 = true := by decide +kernel
theorem tested29134 : Done 29134 29135 := one (join at29134p0 at29134p1 at29134p2 at29134p3)
theorem at29135 : job kept 29135 = true := by decide +kernel
theorem tested29135 : Done 29135 29136 := one at29135
theorem at29136p0 : part 29136 0 = true := by decide +kernel
theorem at29136p1 : part 29136 1 = true := by decide +kernel
theorem at29136p2 : part 29136 2 = true := by decide +kernel
theorem at29136p3 : part 29136 3 = true := by decide +kernel
theorem tested29136 : Done 29136 29137 := one (join at29136p0 at29136p1 at29136p2 at29136p3)
theorem at29137p0 : part 29137 0 = true := by decide +kernel
theorem at29137p1 : part 29137 1 = true := by decide +kernel
theorem at29137p2 : part 29137 2 = true := by decide +kernel
theorem at29137p3 : part 29137 3 = true := by decide +kernel
theorem tested29137 : Done 29137 29138 := one (join at29137p0 at29137p1 at29137p2 at29137p3)
theorem at29138 : batch kept 29138 2 = true := by decide +kernel
theorem tested29138 : Done 29138 29140 := lane at29138
theorem at29140p0 : part 29140 0 = true := by decide +kernel
theorem at29140p1 : part 29140 1 = true := by decide +kernel
theorem at29140p2 : part 29140 2 = true := by decide +kernel
theorem at29140p3 : part 29140 3 = true := by decide +kernel
theorem tested29140 : Done 29140 29141 := one (join at29140p0 at29140p1 at29140p2 at29140p3)
theorem at29141 : job kept 29141 = true := by decide +kernel
theorem tested29141 : Done 29141 29142 := one at29141
theorem at29142 : job kept 29142 = true := by decide +kernel
theorem tested29142 : Done 29142 29143 := one at29142
theorem at29143 : job kept 29143 = true := by decide +kernel
theorem tested29143 : Done 29143 29144 := one at29143
theorem at29144 : job kept 29144 = true := by decide +kernel
theorem tested29144 : Done 29144 29145 := one at29144
theorem at29145 : job kept 29145 = true := by decide +kernel
theorem tested29145 : Done 29145 29146 := one at29145
theorem at29146p0 : part 29146 0 = true := by decide +kernel
theorem at29146p1 : part 29146 1 = true := by decide +kernel
theorem at29146p2 : part 29146 2 = true := by decide +kernel
theorem at29146p3 : part 29146 3 = true := by decide +kernel
theorem tested29146 : Done 29146 29147 := one (join at29146p0 at29146p1 at29146p2 at29146p3)
theorem at29147 : job kept 29147 = true := by decide +kernel
theorem tested29147 : Done 29147 29148 := one at29147
theorem at29148 : job kept 29148 = true := by decide +kernel
theorem tested29148 : Done 29148 29149 := one at29148
theorem at29149 : job kept 29149 = true := by decide +kernel
theorem tested29149 : Done 29149 29150 := one at29149
theorem at29150 : job kept 29150 = true := by decide +kernel
theorem tested29150 : Done 29150 29151 := one at29150
theorem at29151 : job kept 29151 = true := by decide +kernel
theorem tested29151 : Done 29151 29152 := one at29151
theorem at29152 : job kept 29152 = true := by decide +kernel
theorem tested29152 : Done 29152 29153 := one at29152
theorem at29153 : job kept 29153 = true := by decide +kernel
theorem tested29153 : Done 29153 29154 := one at29153
theorem at29154 : job kept 29154 = true := by decide +kernel
theorem tested29154 : Done 29154 29155 := one at29154
theorem at29155 : job kept 29155 = true := by decide +kernel
theorem tested29155 : Done 29155 29156 := one at29155
theorem at29156 : job kept 29156 = true := by decide +kernel
theorem tested29156 : Done 29156 29157 := one at29156
theorem at29157 : job kept 29157 = true := by decide +kernel
theorem tested29157 : Done 29157 29158 := one at29157
theorem at29158 : job kept 29158 = true := by decide +kernel
theorem tested29158 : Done 29158 29159 := one at29158
theorem at29159 : job kept 29159 = true := by decide +kernel
theorem tested29159 : Done 29159 29160 := one at29159
theorem at29160 : job kept 29160 = true := by decide +kernel
theorem tested29160 : Done 29160 29161 := one at29160
theorem at29161p0 : part 29161 0 = true := by decide +kernel
theorem at29161p1 : part 29161 1 = true := by decide +kernel
theorem at29161p2 : part 29161 2 = true := by decide +kernel
theorem at29161p3 : part 29161 3 = true := by decide +kernel
theorem tested29161 : Done 29161 29162 := one (join at29161p0 at29161p1 at29161p2 at29161p3)
theorem at29162 : batch kept 29162 2 = true := by decide +kernel
theorem tested29162 : Done 29162 29164 := lane at29162
theorem at29164p0 : part 29164 0 = true := by decide +kernel
theorem at29164p1 : part 29164 1 = true := by decide +kernel
theorem at29164p2 : part 29164 2 = true := by decide +kernel
theorem at29164p3 : part 29164 3 = true := by decide +kernel
theorem tested29164 : Done 29164 29165 := one (join at29164p0 at29164p1 at29164p2 at29164p3)
theorem at29165 : job kept 29165 = true := by decide +kernel
theorem tested29165 : Done 29165 29166 := one at29165
theorem at29166 : job kept 29166 = true := by decide +kernel
theorem tested29166 : Done 29166 29167 := one at29166
theorem at29167 : job kept 29167 = true := by decide +kernel
theorem tested29167 : Done 29167 29168 := one at29167
theorem at29168 : job kept 29168 = true := by decide +kernel
theorem tested29168 : Done 29168 29169 := one at29168
theorem at29169p0 : part 29169 0 = true := by decide +kernel
theorem at29169p1 : part 29169 1 = true := by decide +kernel
theorem at29169p2 : part 29169 2 = true := by decide +kernel
theorem at29169p3 : part 29169 3 = true := by decide +kernel
theorem tested29169 : Done 29169 29170 := one (join at29169p0 at29169p1 at29169p2 at29169p3)
theorem at29170p0 : part 29170 0 = true := by decide +kernel
theorem at29170p1 : part 29170 1 = true := by decide +kernel
theorem at29170p2 : part 29170 2 = true := by decide +kernel
theorem at29170p3 : part 29170 3 = true := by decide +kernel
theorem tested29170 : Done 29170 29171 := one (join at29170p0 at29170p1 at29170p2 at29170p3)
theorem at29171 : job kept 29171 = true := by decide +kernel
theorem tested29171 : Done 29171 29172 := one at29171
theorem at29172 : job kept 29172 = true := by decide +kernel
theorem tested29172 : Done 29172 29173 := one at29172
theorem at29173 : batch kept 29173 2 = true := by decide +kernel
theorem tested29173 : Done 29173 29175 := lane at29173
theorem at29175 : job kept 29175 = true := by decide +kernel
theorem tested29175 : Done 29175 29176 := one at29175
theorem at29176p0 : part 29176 0 = true := by decide +kernel
theorem at29176p1 : part 29176 1 = true := by decide +kernel
theorem at29176p2 : part 29176 2 = true := by decide +kernel
theorem at29176p3 : part 29176 3 = true := by decide +kernel
theorem tested29176 : Done 29176 29177 := one (join at29176p0 at29176p1 at29176p2 at29176p3)
theorem at29177 : job kept 29177 = true := by decide +kernel
theorem tested29177 : Done 29177 29178 := one at29177
theorem at29178 : job kept 29178 = true := by decide +kernel
theorem tested29178 : Done 29178 29179 := one at29178
theorem at29179 : job kept 29179 = true := by decide +kernel
theorem tested29179 : Done 29179 29180 := one at29179
theorem at29180 : job kept 29180 = true := by decide +kernel
theorem tested29180 : Done 29180 29181 := one at29180
theorem at29181 : job kept 29181 = true := by decide +kernel
theorem tested29181 : Done 29181 29182 := one at29181
theorem at29182 : job kept 29182 = true := by decide +kernel
theorem tested29182 : Done 29182 29183 := one at29182
theorem at29183 : job kept 29183 = true := by decide +kernel
theorem tested29183 : Done 29183 29184 := one at29183
theorem at29184p0 : part 29184 0 = true := by decide +kernel
theorem at29184p1 : part 29184 1 = true := by decide +kernel
theorem at29184p2 : part 29184 2 = true := by decide +kernel
theorem at29184p3 : part 29184 3 = true := by decide +kernel
theorem tested29184 : Done 29184 29185 := one (join at29184p0 at29184p1 at29184p2 at29184p3)

theorem page29005 : Done 29005 29185 :=
  (pair (pair (pair (pair (pair (pair (pair tested29005 tested29006) (pair tested29008 (pair tested29009 tested29010))) (pair (pair tested29011 tested29012) (pair tested29014 (pair tested29015 tested29016)))) (pair (pair (pair tested29017 tested29018) (pair tested29020 (pair tested29021 tested29022))) (pair (pair tested29023 tested29024) (pair tested29025 (pair tested29026 tested29027))))) (pair (pair (pair (pair tested29028 tested29029) (pair tested29030 (pair tested29031 tested29032))) (pair (pair tested29033 tested29034) (pair tested29035 (pair tested29036 tested29037)))) (pair (pair (pair tested29038 tested29039) (pair tested29040 (pair tested29041 tested29042))) (pair (pair tested29044 (pair tested29045 tested29046)) (pair tested29047 (pair tested29049 tested29050)))))) (pair (pair (pair (pair (pair tested29051 tested29052) (pair tested29053 (pair tested29055 tested29056))) (pair (pair tested29057 tested29058) (pair tested29059 (pair tested29060 tested29061)))) (pair (pair (pair tested29062 tested29063) (pair tested29064 (pair tested29065 tested29066))) (pair (pair tested29067 (pair tested29068 tested29069)) (pair tested29070 (pair tested29071 tested29072))))) (pair (pair (pair (pair tested29073 tested29074) (pair tested29075 (pair tested29076 tested29077))) (pair (pair tested29078 tested29079) (pair tested29080 (pair tested29081 tested29082)))) (pair (pair (pair tested29083 tested29084) (pair tested29085 (pair tested29086 tested29087))) (pair (pair tested29088 (pair tested29089 tested29090)) (pair tested29091 (pair tested29092 tested29093))))))) (pair (pair (pair (pair (pair (pair tested29094 tested29095) (pair tested29096 (pair tested29097 tested29098))) (pair (pair tested29099 tested29100) (pair tested29101 (pair tested29102 tested29104)))) (pair (pair (pair tested29105 tested29106) (pair tested29107 (pair tested29108 tested29109))) (pair (pair tested29110 (pair tested29111 tested29112)) (pair tested29113 (pair tested29114 tested29115))))) (pair (pair (pair (pair tested29116 tested29117) (pair tested29119 (pair tested29120 tested29121))) (pair (pair tested29122 tested29123) (pair tested29124 (pair tested29125 tested29126)))) (pair (pair (pair tested29128 tested29129) (pair tested29130 (pair tested29131 tested29132))) (pair (pair tested29134 (pair tested29135 tested29136)) (pair tested29137 (pair tested29138 tested29140)))))) (pair (pair (pair (pair (pair tested29141 tested29142) (pair tested29143 (pair tested29144 tested29145))) (pair (pair tested29146 tested29147) (pair tested29148 (pair tested29149 tested29150)))) (pair (pair (pair tested29151 tested29152) (pair tested29153 (pair tested29154 tested29155))) (pair (pair tested29156 (pair tested29157 tested29158)) (pair tested29159 (pair tested29160 tested29161))))) (pair (pair (pair (pair tested29162 tested29164) (pair tested29165 (pair tested29166 tested29167))) (pair (pair tested29168 tested29169) (pair tested29170 (pair tested29171 tested29172)))) (pair (pair (pair tested29173 tested29175) (pair tested29176 (pair tested29177 tested29178))) (pair (pair tested29179 (pair tested29180 tested29181)) (pair tested29182 (pair tested29183 tested29184))))))))

end A366724.Junco
#print axioms A366724.Junco.page29005
