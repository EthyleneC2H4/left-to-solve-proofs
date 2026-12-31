import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at50011 : job kept 50011 = true := by decide +kernel
theorem tested50011 : Done 50011 50012 := one at50011
theorem at50012 : batch kept 50012 2 = true := by decide +kernel
theorem tested50012 : Done 50012 50014 := lane at50012
theorem at50014p0 : part 50014 0 = true := by decide +kernel
theorem at50014p1 : part 50014 1 = true := by decide +kernel
theorem at50014p2 : part 50014 2 = true := by decide +kernel
theorem at50014p3 : part 50014 3 = true := by decide +kernel
theorem tested50014 : Done 50014 50015 := one (join at50014p0 at50014p1 at50014p2 at50014p3)
theorem at50015 : job kept 50015 = true := by decide +kernel
theorem tested50015 : Done 50015 50016 := one at50015
theorem at50016p0 : part 50016 0 = true := by decide +kernel
theorem at50016p1 : part 50016 1 = true := by decide +kernel
theorem at50016p2 : part 50016 2 = true := by decide +kernel
theorem at50016p3 : part 50016 3 = true := by decide +kernel
theorem tested50016 : Done 50016 50017 := one (join at50016p0 at50016p1 at50016p2 at50016p3)
theorem at50017p0 : part 50017 0 = true := by decide +kernel
theorem at50017p1 : part 50017 1 = true := by decide +kernel
theorem at50017p2 : part 50017 2 = true := by decide +kernel
theorem at50017p3 : part 50017 3 = true := by decide +kernel
theorem tested50017 : Done 50017 50018 := one (join at50017p0 at50017p1 at50017p2 at50017p3)
theorem at50018 : batch kept 50018 2 = true := by decide +kernel
theorem tested50018 : Done 50018 50020 := lane at50018
theorem at50020p0 : part 50020 0 = true := by decide +kernel
theorem at50020p1 : part 50020 1 = true := by decide +kernel
theorem at50020p2 : part 50020 2 = true := by decide +kernel
theorem at50020p3 : part 50020 3 = true := by decide +kernel
theorem tested50020 : Done 50020 50021 := one (join at50020p0 at50020p1 at50020p2 at50020p3)
theorem at50021 : batch kept 50021 2 = true := by decide +kernel
theorem tested50021 : Done 50021 50023 := lane at50021
theorem at50023 : job kept 50023 = true := by decide +kernel
theorem tested50023 : Done 50023 50024 := one at50023
theorem at50024 : job kept 50024 = true := by decide +kernel
theorem tested50024 : Done 50024 50025 := one at50024
theorem at50025 : job kept 50025 = true := by decide +kernel
theorem tested50025 : Done 50025 50026 := one at50025
theorem at50026 : job kept 50026 = true := by decide +kernel
theorem tested50026 : Done 50026 50027 := one at50026
theorem at50027 : job kept 50027 = true := by decide +kernel
theorem tested50027 : Done 50027 50028 := one at50027
theorem at50028 : job kept 50028 = true := by decide +kernel
theorem tested50028 : Done 50028 50029 := one at50028
theorem at50029 : job kept 50029 = true := by decide +kernel
theorem tested50029 : Done 50029 50030 := one at50029
theorem at50030 : job kept 50030 = true := by decide +kernel
theorem tested50030 : Done 50030 50031 := one at50030
theorem at50031 : job kept 50031 = true := by decide +kernel
theorem tested50031 : Done 50031 50032 := one at50031
theorem at50032 : job kept 50032 = true := by decide +kernel
theorem tested50032 : Done 50032 50033 := one at50032
theorem at50033 : job kept 50033 = true := by decide +kernel
theorem tested50033 : Done 50033 50034 := one at50033
theorem at50034 : job kept 50034 = true := by decide +kernel
theorem tested50034 : Done 50034 50035 := one at50034
theorem at50035 : job kept 50035 = true := by decide +kernel
theorem tested50035 : Done 50035 50036 := one at50035
theorem at50036 : job kept 50036 = true := by decide +kernel
theorem tested50036 : Done 50036 50037 := one at50036
theorem at50037 : job kept 50037 = true := by decide +kernel
theorem tested50037 : Done 50037 50038 := one at50037
theorem at50038 : job kept 50038 = true := by decide +kernel
theorem tested50038 : Done 50038 50039 := one at50038
theorem at50039 : job kept 50039 = true := by decide +kernel
theorem tested50039 : Done 50039 50040 := one at50039
theorem at50040 : job kept 50040 = true := by decide +kernel
theorem tested50040 : Done 50040 50041 := one at50040
theorem at50041p0 : part 50041 0 = true := by decide +kernel
theorem at50041p1 : part 50041 1 = true := by decide +kernel
theorem at50041p2 : part 50041 2 = true := by decide +kernel
theorem at50041p3 : part 50041 3 = true := by decide +kernel
theorem tested50041 : Done 50041 50042 := one (join at50041p0 at50041p1 at50041p2 at50041p3)
theorem at50042 : batch kept 50042 2 = true := by decide +kernel
theorem tested50042 : Done 50042 50044 := lane at50042
theorem at50044p0 : part 50044 0 = true := by decide +kernel
theorem at50044p1 : part 50044 1 = true := by decide +kernel
theorem at50044p2 : part 50044 2 = true := by decide +kernel
theorem at50044p3 : part 50044 3 = true := by decide +kernel
theorem tested50044 : Done 50044 50045 := one (join at50044p0 at50044p1 at50044p2 at50044p3)
theorem at50045 : job kept 50045 = true := by decide +kernel
theorem tested50045 : Done 50045 50046 := one at50045
theorem at50046 : job kept 50046 = true := by decide +kernel
theorem tested50046 : Done 50046 50047 := one at50046
theorem at50047 : batch kept 50047 2 = true := by decide +kernel
theorem tested50047 : Done 50047 50049 := lane at50047
theorem at50049p0 : part 50049 0 = true := by decide +kernel
theorem at50049p1 : part 50049 1 = true := by decide +kernel
theorem at50049p2 : part 50049 2 = true := by decide +kernel
theorem at50049p3 : part 50049 3 = true := by decide +kernel
theorem tested50049 : Done 50049 50050 := one (join at50049p0 at50049p1 at50049p2 at50049p3)
theorem at50050 : job kept 50050 = true := by decide +kernel
theorem tested50050 : Done 50050 50051 := one at50050
theorem at50051 : job kept 50051 = true := by decide +kernel
theorem tested50051 : Done 50051 50052 := one at50051
theorem at50052 : job kept 50052 = true := by decide +kernel
theorem tested50052 : Done 50052 50053 := one at50052
theorem at50053 : batch kept 50053 2 = true := by decide +kernel
theorem tested50053 : Done 50053 50055 := lane at50053
theorem at50055 : job kept 50055 = true := by decide +kernel
theorem tested50055 : Done 50055 50056 := one at50055
theorem at50056p0 : part 50056 0 = true := by decide +kernel
theorem at50056p1 : part 50056 1 = true := by decide +kernel
theorem at50056p2 : part 50056 2 = true := by decide +kernel
theorem at50056p3 : part 50056 3 = true := by decide +kernel
theorem tested50056 : Done 50056 50057 := one (join at50056p0 at50056p1 at50056p2 at50056p3)
theorem at50057 : job kept 50057 = true := by decide +kernel
theorem tested50057 : Done 50057 50058 := one at50057
theorem at50058 : job kept 50058 = true := by decide +kernel
theorem tested50058 : Done 50058 50059 := one at50058
theorem at50059 : job kept 50059 = true := by decide +kernel
theorem tested50059 : Done 50059 50060 := one at50059
theorem at50060 : batch kept 50060 2 = true := by decide +kernel
theorem tested50060 : Done 50060 50062 := lane at50060
theorem at50062 : job kept 50062 = true := by decide +kernel
theorem tested50062 : Done 50062 50063 := one at50062
theorem at50063 : job kept 50063 = true := by decide +kernel
theorem tested50063 : Done 50063 50064 := one at50063
theorem at50064 : job kept 50064 = true := by decide +kernel
theorem tested50064 : Done 50064 50065 := one at50064
theorem at50065p0 : part 50065 0 = true := by decide +kernel
theorem at50065p1 : part 50065 1 = true := by decide +kernel
theorem at50065p2 : part 50065 2 = true := by decide +kernel
theorem at50065p3 : part 50065 3 = true := by decide +kernel
theorem tested50065 : Done 50065 50066 := one (join at50065p0 at50065p1 at50065p2 at50065p3)
theorem at50066 : batch kept 50066 2 = true := by decide +kernel
theorem tested50066 : Done 50066 50068 := lane at50066
theorem at50068 : job kept 50068 = true := by decide +kernel
theorem tested50068 : Done 50068 50069 := one at50068
theorem at50069 : job kept 50069 = true := by decide +kernel
theorem tested50069 : Done 50069 50070 := one at50069
theorem at50070 : job kept 50070 = true := by decide +kernel
theorem tested50070 : Done 50070 50071 := one at50070
theorem at50071 : job kept 50071 = true := by decide +kernel
theorem tested50071 : Done 50071 50072 := one at50071
theorem at50072 : job kept 50072 = true := by decide +kernel
theorem tested50072 : Done 50072 50073 := one at50072
theorem at50073p0 : part 50073 0 = true := by decide +kernel
theorem at50073p1 : part 50073 1 = true := by decide +kernel
theorem at50073p2 : part 50073 2 = true := by decide +kernel
theorem at50073p3 : part 50073 3 = true := by decide +kernel
theorem tested50073 : Done 50073 50074 := one (join at50073p0 at50073p1 at50073p2 at50073p3)
theorem at50074 : job kept 50074 = true := by decide +kernel
theorem tested50074 : Done 50074 50075 := one at50074
theorem at50075 : job kept 50075 = true := by decide +kernel
theorem tested50075 : Done 50075 50076 := one at50075
theorem at50076 : job kept 50076 = true := by decide +kernel
theorem tested50076 : Done 50076 50077 := one at50076
theorem at50077 : batch kept 50077 2 = true := by decide +kernel
theorem tested50077 : Done 50077 50079 := lane at50077
theorem at50079 : job kept 50079 = true := by decide +kernel
theorem tested50079 : Done 50079 50080 := one at50079
theorem at50080p0 : part 50080 0 = true := by decide +kernel
theorem at50080p1 : part 50080 1 = true := by decide +kernel
theorem at50080p2 : part 50080 2 = true := by decide +kernel
theorem at50080p3 : part 50080 3 = true := by decide +kernel
theorem tested50080 : Done 50080 50081 := one (join at50080p0 at50080p1 at50080p2 at50080p3)
theorem at50081 : job kept 50081 = true := by decide +kernel
theorem tested50081 : Done 50081 50082 := one at50081
theorem at50082 : job kept 50082 = true := by decide +kernel
theorem tested50082 : Done 50082 50083 := one at50082
theorem at50083 : job kept 50083 = true := by decide +kernel
theorem tested50083 : Done 50083 50084 := one at50083
theorem at50084 : job kept 50084 = true := by decide +kernel
theorem tested50084 : Done 50084 50085 := one at50084
theorem at50085 : job kept 50085 = true := by decide +kernel
theorem tested50085 : Done 50085 50086 := one at50085
theorem at50086p0 : part 50086 0 = true := by decide +kernel
theorem at50086p1 : part 50086 1 = true := by decide +kernel
theorem at50086p2 : part 50086 2 = true := by decide +kernel
theorem at50086p3 : part 50086 3 = true := by decide +kernel
theorem tested50086 : Done 50086 50087 := one (join at50086p0 at50086p1 at50086p2 at50086p3)
theorem at50087 : batch kept 50087 2 = true := by decide +kernel
theorem tested50087 : Done 50087 50089 := lane at50087
theorem at50089p0 : part 50089 0 = true := by decide +kernel
theorem at50089p1 : part 50089 1 = true := by decide +kernel
theorem at50089p2 : part 50089 2 = true := by decide +kernel
theorem at50089p3 : part 50089 3 = true := by decide +kernel
theorem tested50089 : Done 50089 50090 := one (join at50089p0 at50089p1 at50089p2 at50089p3)
theorem at50090 : job kept 50090 = true := by decide +kernel
theorem tested50090 : Done 50090 50091 := one at50090
theorem at50091 : job kept 50091 = true := by decide +kernel
theorem tested50091 : Done 50091 50092 := one at50091
theorem at50092 : job kept 50092 = true := by decide +kernel
theorem tested50092 : Done 50092 50093 := one at50092
theorem at50093 : job kept 50093 = true := by decide +kernel
theorem tested50093 : Done 50093 50094 := one at50093
theorem at50094 : job kept 50094 = true := by decide +kernel
theorem tested50094 : Done 50094 50095 := one at50094
theorem at50095 : job kept 50095 = true := by decide +kernel
theorem tested50095 : Done 50095 50096 := one at50095
theorem at50096 : job kept 50096 = true := by decide +kernel
theorem tested50096 : Done 50096 50097 := one at50096
theorem at50097 : job kept 50097 = true := by decide +kernel
theorem tested50097 : Done 50097 50098 := one at50097
theorem at50098 : job kept 50098 = true := by decide +kernel
theorem tested50098 : Done 50098 50099 := one at50098
theorem at50099 : job kept 50099 = true := by decide +kernel
theorem tested50099 : Done 50099 50100 := one at50099
theorem at50100p0 : part 50100 0 = true := by decide +kernel
theorem at50100p1 : part 50100 1 = true := by decide +kernel
theorem at50100p2 : part 50100 2 = true := by decide +kernel
theorem at50100p3 : part 50100 3 = true := by decide +kernel
theorem tested50100 : Done 50100 50101 := one (join at50100p0 at50100p1 at50100p2 at50100p3)
theorem at50101 : job kept 50101 = true := by decide +kernel
theorem tested50101 : Done 50101 50102 := one at50101
theorem at50102 : batch kept 50102 2 = true := by decide +kernel
theorem tested50102 : Done 50102 50104 := lane at50102
theorem at50104p0 : part 50104 0 = true := by decide +kernel
theorem at50104p1 : part 50104 1 = true := by decide +kernel
theorem at50104p2 : part 50104 2 = true := by decide +kernel
theorem at50104p3 : part 50104 3 = true := by decide +kernel
theorem tested50104 : Done 50104 50105 := one (join at50104p0 at50104p1 at50104p2 at50104p3)
theorem at50105 : job kept 50105 = true := by decide +kernel
theorem tested50105 : Done 50105 50106 := one at50105
theorem at50106 : job kept 50106 = true := by decide +kernel
theorem tested50106 : Done 50106 50107 := one at50106
theorem at50107 : job kept 50107 = true := by decide +kernel
theorem tested50107 : Done 50107 50108 := one at50107
theorem at50108 : job kept 50108 = true := by decide +kernel
theorem tested50108 : Done 50108 50109 := one at50108
theorem at50109 : job kept 50109 = true := by decide +kernel
theorem tested50109 : Done 50109 50110 := one at50109
theorem at50110 : job kept 50110 = true := by decide +kernel
theorem tested50110 : Done 50110 50111 := one at50110
theorem at50111 : job kept 50111 = true := by decide +kernel
theorem tested50111 : Done 50111 50112 := one at50111
theorem at50112 : job kept 50112 = true := by decide +kernel
theorem tested50112 : Done 50112 50113 := one at50112
theorem at50113 : job kept 50113 = true := by decide +kernel
theorem tested50113 : Done 50113 50114 := one at50113
theorem at50114 : job kept 50114 = true := by decide +kernel
theorem tested50114 : Done 50114 50115 := one at50114
theorem at50115 : job kept 50115 = true := by decide +kernel
theorem tested50115 : Done 50115 50116 := one at50115
theorem at50116p0 : part 50116 0 = true := by decide +kernel
theorem at50116p1 : part 50116 1 = true := by decide +kernel
theorem at50116p2 : part 50116 2 = true := by decide +kernel
theorem at50116p3 : part 50116 3 = true := by decide +kernel
theorem tested50116 : Done 50116 50117 := one (join at50116p0 at50116p1 at50116p2 at50116p3)
theorem at50117 : batch kept 50117 2 = true := by decide +kernel
theorem tested50117 : Done 50117 50119 := lane at50117
theorem at50119 : job kept 50119 = true := by decide +kernel
theorem tested50119 : Done 50119 50120 := one at50119
theorem at50120 : job kept 50120 = true := by decide +kernel
theorem tested50120 : Done 50120 50121 := one at50120
theorem at50121p0 : part 50121 0 = true := by decide +kernel
theorem at50121p1 : part 50121 1 = true := by decide +kernel
theorem at50121p2 : part 50121 2 = true := by decide +kernel
theorem at50121p3 : part 50121 3 = true := by decide +kernel
theorem tested50121 : Done 50121 50122 := one (join at50121p0 at50121p1 at50121p2 at50121p3)
theorem at50122 : job kept 50122 = true := by decide +kernel
theorem tested50122 : Done 50122 50123 := one at50122
theorem at50123 : job kept 50123 = true := by decide +kernel
theorem tested50123 : Done 50123 50124 := one at50123
theorem at50124 : job kept 50124 = true := by decide +kernel
theorem tested50124 : Done 50124 50125 := one at50124
theorem at50125 : job kept 50125 = true := by decide +kernel
theorem tested50125 : Done 50125 50126 := one at50125
theorem at50126 : batch kept 50126 2 = true := by decide +kernel
theorem tested50126 : Done 50126 50128 := lane at50126
theorem at50128p0 : part 50128 0 = true := by decide +kernel
theorem at50128p1 : part 50128 1 = true := by decide +kernel
theorem at50128p2 : part 50128 2 = true := by decide +kernel
theorem at50128p3 : part 50128 3 = true := by decide +kernel
theorem tested50128 : Done 50128 50129 := one (join at50128p0 at50128p1 at50128p2 at50128p3)
theorem at50129 : job kept 50129 = true := by decide +kernel
theorem tested50129 : Done 50129 50130 := one at50129
theorem at50130 : job kept 50130 = true := by decide +kernel
theorem tested50130 : Done 50130 50131 := one at50130
theorem at50131 : job kept 50131 = true := by decide +kernel
theorem tested50131 : Done 50131 50132 := one at50131
theorem at50132 : batch kept 50132 2 = true := by decide +kernel
theorem tested50132 : Done 50132 50134 := lane at50132
theorem at50134 : job kept 50134 = true := by decide +kernel
theorem tested50134 : Done 50134 50135 := one at50134
theorem at50135 : job kept 50135 = true := by decide +kernel
theorem tested50135 : Done 50135 50136 := one at50135
theorem at50136p0 : part 50136 0 = true := by decide +kernel
theorem at50136p1 : part 50136 1 = true := by decide +kernel
theorem at50136p2 : part 50136 2 = true := by decide +kernel
theorem at50136p3 : part 50136 3 = true := by decide +kernel
theorem tested50136 : Done 50136 50137 := one (join at50136p0 at50136p1 at50136p2 at50136p3)
theorem at50137 : job kept 50137 = true := by decide +kernel
theorem tested50137 : Done 50137 50138 := one at50137
theorem at50138 : batch kept 50138 2 = true := by decide +kernel
theorem tested50138 : Done 50138 50140 := lane at50138
theorem at50140p0 : part 50140 0 = true := by decide +kernel
theorem at50140p1 : part 50140 1 = true := by decide +kernel
theorem at50140p2 : part 50140 2 = true := by decide +kernel
theorem at50140p3 : part 50140 3 = true := by decide +kernel
theorem tested50140 : Done 50140 50141 := one (join at50140p0 at50140p1 at50140p2 at50140p3)
theorem at50141 : batch kept 50141 2 = true := by decide +kernel
theorem tested50141 : Done 50141 50143 := lane at50141
theorem at50143 : job kept 50143 = true := by decide +kernel
theorem tested50143 : Done 50143 50144 := one at50143
theorem at50144 : job kept 50144 = true := by decide +kernel
theorem tested50144 : Done 50144 50145 := one at50144
theorem at50145 : job kept 50145 = true := by decide +kernel
theorem tested50145 : Done 50145 50146 := one at50145
theorem at50146 : job kept 50146 = true := by decide +kernel
theorem tested50146 : Done 50146 50147 := one at50146
theorem at50147 : batch kept 50147 2 = true := by decide +kernel
theorem tested50147 : Done 50147 50149 := lane at50147
theorem at50149 : job kept 50149 = true := by decide +kernel
theorem tested50149 : Done 50149 50150 := one at50149
theorem at50150 : batch kept 50150 2 = true := by decide +kernel
theorem tested50150 : Done 50150 50152 := lane at50150
theorem at50152 : job kept 50152 = true := by decide +kernel
theorem tested50152 : Done 50152 50153 := one at50152
theorem at50153 : job kept 50153 = true := by decide +kernel
theorem tested50153 : Done 50153 50154 := one at50153
theorem at50154 : job kept 50154 = true := by decide +kernel
theorem tested50154 : Done 50154 50155 := one at50154
theorem at50155 : job kept 50155 = true := by decide +kernel
theorem tested50155 : Done 50155 50156 := one at50155
theorem at50156 : job kept 50156 = true := by decide +kernel
theorem tested50156 : Done 50156 50157 := one at50156
theorem at50157 : job kept 50157 = true := by decide +kernel
theorem tested50157 : Done 50157 50158 := one at50157
theorem at50158 : job kept 50158 = true := by decide +kernel
theorem tested50158 : Done 50158 50159 := one at50158
theorem at50159 : job kept 50159 = true := by decide +kernel
theorem tested50159 : Done 50159 50160 := one at50159
theorem at50160 : job kept 50160 = true := by decide +kernel
theorem tested50160 : Done 50160 50161 := one at50160
theorem at50161p0 : part 50161 0 = true := by decide +kernel
theorem at50161p1 : part 50161 1 = true := by decide +kernel
theorem at50161p2 : part 50161 2 = true := by decide +kernel
theorem at50161p3 : part 50161 3 = true := by decide +kernel
theorem tested50161 : Done 50161 50162 := one (join at50161p0 at50161p1 at50161p2 at50161p3)
theorem at50162 : batch kept 50162 2 = true := by decide +kernel
theorem tested50162 : Done 50162 50164 := lane at50162
theorem at50164p0 : part 50164 0 = true := by decide +kernel
theorem at50164p1 : part 50164 1 = true := by decide +kernel
theorem at50164p2 : part 50164 2 = true := by decide +kernel
theorem at50164p3 : part 50164 3 = true := by decide +kernel
theorem tested50164 : Done 50164 50165 := one (join at50164p0 at50164p1 at50164p2 at50164p3)
theorem at50165 : job kept 50165 = true := by decide +kernel
theorem tested50165 : Done 50165 50166 := one at50165
theorem at50166 : job kept 50166 = true := by decide +kernel
theorem tested50166 : Done 50166 50167 := one at50166
theorem at50167 : batch kept 50167 2 = true := by decide +kernel
theorem tested50167 : Done 50167 50169 := lane at50167
theorem at50169 : job kept 50169 = true := by decide +kernel
theorem tested50169 : Done 50169 50170 := one at50169
theorem at50170p0 : part 50170 0 = true := by decide +kernel
theorem at50170p1 : part 50170 1 = true := by decide +kernel
theorem at50170p2 : part 50170 2 = true := by decide +kernel
theorem at50170p3 : part 50170 3 = true := by decide +kernel
theorem tested50170 : Done 50170 50171 := one (join at50170p0 at50170p1 at50170p2 at50170p3)
theorem at50171 : job kept 50171 = true := by decide +kernel
theorem tested50171 : Done 50171 50172 := one at50171
theorem at50172 : job kept 50172 = true := by decide +kernel
theorem tested50172 : Done 50172 50173 := one at50172
theorem at50173 : batch kept 50173 2 = true := by decide +kernel
theorem tested50173 : Done 50173 50175 := lane at50173
theorem at50175 : job kept 50175 = true := by decide +kernel
theorem tested50175 : Done 50175 50176 := one at50175
theorem at50176p0 : part 50176 0 = true := by decide +kernel
theorem at50176p1 : part 50176 1 = true := by decide +kernel
theorem at50176p2 : part 50176 2 = true := by decide +kernel
theorem at50176p3 : part 50176 3 = true := by decide +kernel
theorem tested50176 : Done 50176 50177 := one (join at50176p0 at50176p1 at50176p2 at50176p3)
theorem at50177 : job kept 50177 = true := by decide +kernel
theorem tested50177 : Done 50177 50178 := one at50177
theorem at50178 : job kept 50178 = true := by decide +kernel
theorem tested50178 : Done 50178 50179 := one at50178
theorem at50179 : job kept 50179 = true := by decide +kernel
theorem tested50179 : Done 50179 50180 := one at50179
theorem at50180 : job kept 50180 = true := by decide +kernel
theorem tested50180 : Done 50180 50181 := one at50180
theorem at50181 : job kept 50181 = true := by decide +kernel
theorem tested50181 : Done 50181 50182 := one at50181
theorem at50182 : job kept 50182 = true := by decide +kernel
theorem tested50182 : Done 50182 50183 := one at50182
theorem at50183 : job kept 50183 = true := by decide +kernel
theorem tested50183 : Done 50183 50184 := one at50183
theorem at50184p0 : part 50184 0 = true := by decide +kernel
theorem at50184p1 : part 50184 1 = true := by decide +kernel
theorem at50184p2 : part 50184 2 = true := by decide +kernel
theorem at50184p3 : part 50184 3 = true := by decide +kernel
theorem tested50184 : Done 50184 50185 := one (join at50184p0 at50184p1 at50184p2 at50184p3)
theorem at50185p0 : part 50185 0 = true := by decide +kernel
theorem at50185p1 : part 50185 1 = true := by decide +kernel
theorem at50185p2 : part 50185 2 = true := by decide +kernel
theorem at50185p3 : part 50185 3 = true := by decide +kernel
theorem tested50185 : Done 50185 50186 := one (join at50185p0 at50185p1 at50185p2 at50185p3)
theorem at50186 : batch kept 50186 2 = true := by decide +kernel
theorem tested50186 : Done 50186 50188 := lane at50186
theorem at50188 : job kept 50188 = true := by decide +kernel
theorem tested50188 : Done 50188 50189 := one at50188
theorem at50189 : job kept 50189 = true := by decide +kernel
theorem tested50189 : Done 50189 50190 := one at50189
theorem at50190 : job kept 50190 = true := by decide +kernel
theorem tested50190 : Done 50190 50191 := one at50190
theorem at50191 : job kept 50191 = true := by decide +kernel
theorem tested50191 : Done 50191 50192 := one at50191
theorem at50192 : job kept 50192 = true := by decide +kernel
theorem tested50192 : Done 50192 50193 := one at50192
theorem at50193 : job kept 50193 = true := by decide +kernel
theorem tested50193 : Done 50193 50194 := one at50193
theorem at50194 : job kept 50194 = true := by decide +kernel
theorem tested50194 : Done 50194 50195 := one at50194
theorem at50195 : job kept 50195 = true := by decide +kernel
theorem tested50195 : Done 50195 50196 := one at50195
theorem at50196p0 : part 50196 0 = true := by decide +kernel
theorem at50196p1 : part 50196 1 = true := by decide +kernel
theorem at50196p2 : part 50196 2 = true := by decide +kernel
theorem at50196p3 : part 50196 3 = true := by decide +kernel
theorem tested50196 : Done 50196 50197 := one (join at50196p0 at50196p1 at50196p2 at50196p3)
theorem at50197 : batch kept 50197 2 = true := by decide +kernel
theorem tested50197 : Done 50197 50199 := lane at50197
theorem at50199 : job kept 50199 = true := by decide +kernel
theorem tested50199 : Done 50199 50200 := one at50199
theorem at50200p0 : part 50200 0 = true := by decide +kernel
theorem at50200p1 : part 50200 1 = true := by decide +kernel
theorem at50200p2 : part 50200 2 = true := by decide +kernel
theorem at50200p3 : part 50200 3 = true := by decide +kernel
theorem tested50200 : Done 50200 50201 := one (join at50200p0 at50200p1 at50200p2 at50200p3)
theorem at50201 : job kept 50201 = true := by decide +kernel
theorem tested50201 : Done 50201 50202 := one at50201
theorem at50202 : job kept 50202 = true := by decide +kernel
theorem tested50202 : Done 50202 50203 := one at50202
theorem at50203 : job kept 50203 = true := by decide +kernel
theorem tested50203 : Done 50203 50204 := one at50203
theorem at50204 : job kept 50204 = true := by decide +kernel
theorem tested50204 : Done 50204 50205 := one at50204
theorem at50205 : job kept 50205 = true := by decide +kernel
theorem tested50205 : Done 50205 50206 := one at50205
theorem at50206p0 : part 50206 0 = true := by decide +kernel
theorem at50206p1 : part 50206 1 = true := by decide +kernel
theorem at50206p2 : part 50206 2 = true := by decide +kernel
theorem at50206p3 : part 50206 3 = true := by decide +kernel
theorem tested50206 : Done 50206 50207 := one (join at50206p0 at50206p1 at50206p2 at50206p3)
theorem at50207 : job kept 50207 = true := by decide +kernel
theorem tested50207 : Done 50207 50208 := one at50207
theorem at50208 : job kept 50208 = true := by decide +kernel
theorem tested50208 : Done 50208 50209 := one at50208
theorem at50209p0 : part 50209 0 = true := by decide +kernel
theorem at50209p1 : part 50209 1 = true := by decide +kernel
theorem at50209p2 : part 50209 2 = true := by decide +kernel
theorem at50209p3 : part 50209 3 = true := by decide +kernel
theorem tested50209 : Done 50209 50210 := one (join at50209p0 at50209p1 at50209p2 at50209p3)
theorem at50210 : batch kept 50210 2 = true := by decide +kernel
theorem tested50210 : Done 50210 50212 := lane at50210
theorem at50212p0 : part 50212 0 = true := by decide +kernel
theorem at50212p1 : part 50212 1 = true := by decide +kernel
theorem at50212p2 : part 50212 2 = true := by decide +kernel
theorem at50212p3 : part 50212 3 = true := by decide +kernel
theorem tested50212 : Done 50212 50213 := one (join at50212p0 at50212p1 at50212p2 at50212p3)
theorem at50213 : job kept 50213 = true := by decide +kernel
theorem tested50213 : Done 50213 50214 := one at50213
theorem at50214 : job kept 50214 = true := by decide +kernel
theorem tested50214 : Done 50214 50215 := one at50214
theorem at50215 : job kept 50215 = true := by decide +kernel
theorem tested50215 : Done 50215 50216 := one at50215
theorem at50216 : job kept 50216 = true := by decide +kernel
theorem tested50216 : Done 50216 50217 := one at50216
theorem at50217p0 : part 50217 0 = true := by decide +kernel
theorem at50217p1 : part 50217 1 = true := by decide +kernel
theorem at50217p2 : part 50217 2 = true := by decide +kernel
theorem at50217p3 : part 50217 3 = true := by decide +kernel
theorem tested50217 : Done 50217 50218 := one (join at50217p0 at50217p1 at50217p2 at50217p3)
theorem at50218 : job kept 50218 = true := by decide +kernel
theorem tested50218 : Done 50218 50219 := one at50218
theorem at50219 : job kept 50219 = true := by decide +kernel
theorem tested50219 : Done 50219 50220 := one at50219
theorem at50220 : job kept 50220 = true := by decide +kernel
theorem tested50220 : Done 50220 50221 := one at50220
theorem at50221 : job kept 50221 = true := by decide +kernel
theorem tested50221 : Done 50221 50222 := one at50221
theorem at50222 : batch kept 50222 2 = true := by decide +kernel
theorem tested50222 : Done 50222 50224 := lane at50222
theorem at50224p0 : part 50224 0 = true := by decide +kernel
theorem at50224p1 : part 50224 1 = true := by decide +kernel
theorem at50224p2 : part 50224 2 = true := by decide +kernel
theorem at50224p3 : part 50224 3 = true := by decide +kernel
theorem tested50224 : Done 50224 50225 := one (join at50224p0 at50224p1 at50224p2 at50224p3)
theorem at50225 : job kept 50225 = true := by decide +kernel
theorem tested50225 : Done 50225 50226 := one at50225
theorem at50226 : job kept 50226 = true := by decide +kernel
theorem tested50226 : Done 50226 50227 := one at50226
theorem at50227 : job kept 50227 = true := by decide +kernel
theorem tested50227 : Done 50227 50228 := one at50227
theorem at50228 : batch kept 50228 2 = true := by decide +kernel
theorem tested50228 : Done 50228 50230 := lane at50228
theorem at50230 : job kept 50230 = true := by decide +kernel
theorem tested50230 : Done 50230 50231 := one at50230
theorem at50231 : job kept 50231 = true := by decide +kernel
theorem tested50231 : Done 50231 50232 := one at50231

theorem page50011 : Done 50011 50232 :=
  (pair (pair (pair (pair (pair (pair (pair tested50011 (pair tested50012 tested50014)) (pair tested50015 (pair tested50016 tested50017))) (pair (pair tested50018 (pair tested50020 tested50021)) (pair tested50023 (pair tested50024 tested50025)))) (pair (pair (pair tested50026 (pair tested50027 tested50028)) (pair tested50029 (pair tested50030 tested50031))) (pair (pair tested50032 (pair tested50033 tested50034)) (pair tested50035 (pair tested50036 tested50037))))) (pair (pair (pair (pair tested50038 (pair tested50039 tested50040)) (pair tested50041 (pair tested50042 tested50044))) (pair (pair tested50045 (pair tested50046 tested50047)) (pair tested50049 (pair tested50050 tested50051)))) (pair (pair (pair tested50052 (pair tested50053 tested50055)) (pair tested50056 (pair tested50057 tested50058))) (pair (pair tested50059 (pair tested50060 tested50062)) (pair tested50063 (pair tested50064 tested50065)))))) (pair (pair (pair (pair (pair tested50066 (pair tested50068 tested50069)) (pair tested50070 (pair tested50071 tested50072))) (pair (pair tested50073 (pair tested50074 tested50075)) (pair tested50076 (pair tested50077 tested50079)))) (pair (pair (pair tested50080 (pair tested50081 tested50082)) (pair tested50083 (pair tested50084 tested50085))) (pair (pair tested50086 (pair tested50087 tested50089)) (pair tested50090 (pair tested50091 tested50092))))) (pair (pair (pair (pair tested50093 (pair tested50094 tested50095)) (pair tested50096 (pair tested50097 tested50098))) (pair (pair tested50099 (pair tested50100 tested50101)) (pair tested50102 (pair tested50104 tested50105)))) (pair (pair (pair tested50106 (pair tested50107 tested50108)) (pair tested50109 (pair tested50110 tested50111))) (pair (pair tested50112 (pair tested50113 tested50114)) (pair (pair tested50115 tested50116) (pair tested50117 tested50119))))))) (pair (pair (pair (pair (pair (pair tested50120 (pair tested50121 tested50122)) (pair tested50123 (pair tested50124 tested50125))) (pair (pair tested50126 (pair tested50128 tested50129)) (pair tested50130 (pair tested50131 tested50132)))) (pair (pair (pair tested50134 (pair tested50135 tested50136)) (pair tested50137 (pair tested50138 tested50140))) (pair (pair tested50141 (pair tested50143 tested50144)) (pair tested50145 (pair tested50146 tested50147))))) (pair (pair (pair (pair tested50149 (pair tested50150 tested50152)) (pair tested50153 (pair tested50154 tested50155))) (pair (pair tested50156 (pair tested50157 tested50158)) (pair tested50159 (pair tested50160 tested50161)))) (pair (pair (pair tested50162 (pair tested50164 tested50165)) (pair tested50166 (pair tested50167 tested50169))) (pair (pair tested50170 (pair tested50171 tested50172)) (pair (pair tested50173 tested50175) (pair tested50176 tested50177)))))) (pair (pair (pair (pair (pair tested50178 (pair tested50179 tested50180)) (pair tested50181 (pair tested50182 tested50183))) (pair (pair tested50184 (pair tested50185 tested50186)) (pair tested50188 (pair tested50189 tested50190)))) (pair (pair (pair tested50191 (pair tested50192 tested50193)) (pair tested50194 (pair tested50195 tested50196))) (pair (pair tested50197 (pair tested50199 tested50200)) (pair tested50201 (pair tested50202 tested50203))))) (pair (pair (pair (pair tested50204 (pair tested50205 tested50206)) (pair tested50207 (pair tested50208 tested50209))) (pair (pair tested50210 (pair tested50212 tested50213)) (pair tested50214 (pair tested50215 tested50216)))) (pair (pair (pair tested50217 (pair tested50218 tested50219)) (pair tested50220 (pair tested50221 tested50222))) (pair (pair tested50224 (pair tested50225 tested50226)) (pair (pair tested50227 tested50228) (pair tested50230 tested50231))))))))

end A366724.Junco
#print axioms A366724.Junco.page50011
