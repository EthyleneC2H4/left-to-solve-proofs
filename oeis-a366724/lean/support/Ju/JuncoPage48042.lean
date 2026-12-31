import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at48042 : job kept 48042 = true := by decide +kernel
theorem tested48042 : Done 48042 48043 := one at48042
theorem at48043 : job kept 48043 = true := by decide +kernel
theorem tested48043 : Done 48043 48044 := one at48043
theorem at48044 : batch kept 48044 2 = true := by decide +kernel
theorem tested48044 : Done 48044 48046 := lane at48044
theorem at48046 : job kept 48046 = true := by decide +kernel
theorem tested48046 : Done 48046 48047 := one at48046
theorem at48047 : job kept 48047 = true := by decide +kernel
theorem tested48047 : Done 48047 48048 := one at48047
theorem at48048 : job kept 48048 = true := by decide +kernel
theorem tested48048 : Done 48048 48049 := one at48048
theorem at48049p0 : part 48049 0 = true := by decide +kernel
theorem at48049p1 : part 48049 1 = true := by decide +kernel
theorem at48049p2 : part 48049 2 = true := by decide +kernel
theorem at48049p3 : part 48049 3 = true := by decide +kernel
theorem tested48049 : Done 48049 48050 := one (join at48049p0 at48049p1 at48049p2 at48049p3)
theorem at48050 : batch kept 48050 2 = true := by decide +kernel
theorem tested48050 : Done 48050 48052 := lane at48050
theorem at48052 : job kept 48052 = true := by decide +kernel
theorem tested48052 : Done 48052 48053 := one at48052
theorem at48053 : job kept 48053 = true := by decide +kernel
theorem tested48053 : Done 48053 48054 := one at48053
theorem at48054 : job kept 48054 = true := by decide +kernel
theorem tested48054 : Done 48054 48055 := one at48054
theorem at48055 : job kept 48055 = true := by decide +kernel
theorem tested48055 : Done 48055 48056 := one at48055
theorem at48056 : job kept 48056 = true := by decide +kernel
theorem tested48056 : Done 48056 48057 := one at48056
theorem at48057p0 : part 48057 0 = true := by decide +kernel
theorem at48057p1 : part 48057 1 = true := by decide +kernel
theorem at48057p2 : part 48057 2 = true := by decide +kernel
theorem at48057p3 : part 48057 3 = true := by decide +kernel
theorem tested48057 : Done 48057 48058 := one (join at48057p0 at48057p1 at48057p2 at48057p3)
theorem at48058 : job kept 48058 = true := by decide +kernel
theorem tested48058 : Done 48058 48059 := one at48058
theorem at48059 : job kept 48059 = true := by decide +kernel
theorem tested48059 : Done 48059 48060 := one at48059
theorem at48060 : job kept 48060 = true := by decide +kernel
theorem tested48060 : Done 48060 48061 := one at48060
theorem at48061 : job kept 48061 = true := by decide +kernel
theorem tested48061 : Done 48061 48062 := one at48061
theorem at48062 : batch kept 48062 2 = true := by decide +kernel
theorem tested48062 : Done 48062 48064 := lane at48062
theorem at48064p0 : part 48064 0 = true := by decide +kernel
theorem at48064p1 : part 48064 1 = true := by decide +kernel
theorem at48064p2 : part 48064 2 = true := by decide +kernel
theorem at48064p3 : part 48064 3 = true := by decide +kernel
theorem tested48064 : Done 48064 48065 := one (join at48064p0 at48064p1 at48064p2 at48064p3)
theorem at48065 : job kept 48065 = true := by decide +kernel
theorem tested48065 : Done 48065 48066 := one at48065
theorem at48066 : job kept 48066 = true := by decide +kernel
theorem tested48066 : Done 48066 48067 := one at48066
theorem at48067 : batch kept 48067 2 = true := by decide +kernel
theorem tested48067 : Done 48067 48069 := lane at48067
theorem at48069 : job kept 48069 = true := by decide +kernel
theorem tested48069 : Done 48069 48070 := one at48069
theorem at48070p0 : part 48070 0 = true := by decide +kernel
theorem at48070p1 : part 48070 1 = true := by decide +kernel
theorem at48070p2 : part 48070 2 = true := by decide +kernel
theorem at48070p3 : part 48070 3 = true := by decide +kernel
theorem tested48070 : Done 48070 48071 := one (join at48070p0 at48070p1 at48070p2 at48070p3)
theorem at48071 : batch kept 48071 2 = true := by decide +kernel
theorem tested48071 : Done 48071 48073 := lane at48071
theorem at48073 : job kept 48073 = true := by decide +kernel
theorem tested48073 : Done 48073 48074 := one at48073
theorem at48074 : job kept 48074 = true := by decide +kernel
theorem tested48074 : Done 48074 48075 := one at48074
theorem at48075 : job kept 48075 = true := by decide +kernel
theorem tested48075 : Done 48075 48076 := one at48075
theorem at48076p0 : part 48076 0 = true := by decide +kernel
theorem at48076p1 : part 48076 1 = true := by decide +kernel
theorem at48076p2 : part 48076 2 = true := by decide +kernel
theorem at48076p3 : part 48076 3 = true := by decide +kernel
theorem tested48076 : Done 48076 48077 := one (join at48076p0 at48076p1 at48076p2 at48076p3)
theorem at48077 : batch kept 48077 2 = true := by decide +kernel
theorem tested48077 : Done 48077 48079 := lane at48077
theorem at48079 : job kept 48079 = true := by decide +kernel
theorem tested48079 : Done 48079 48080 := one at48079
theorem at48080 : job kept 48080 = true := by decide +kernel
theorem tested48080 : Done 48080 48081 := one at48080
theorem at48081 : job kept 48081 = true := by decide +kernel
theorem tested48081 : Done 48081 48082 := one at48081
theorem at48082 : job kept 48082 = true := by decide +kernel
theorem tested48082 : Done 48082 48083 := one at48082
theorem at48083 : job kept 48083 = true := by decide +kernel
theorem tested48083 : Done 48083 48084 := one at48083
theorem at48084p0 : part 48084 0 = true := by decide +kernel
theorem at48084p1 : part 48084 1 = true := by decide +kernel
theorem at48084p2 : part 48084 2 = true := by decide +kernel
theorem at48084p3 : part 48084 3 = true := by decide +kernel
theorem tested48084 : Done 48084 48085 := one (join at48084p0 at48084p1 at48084p2 at48084p3)
theorem at48085 : job kept 48085 = true := by decide +kernel
theorem tested48085 : Done 48085 48086 := one at48085
theorem at48086 : batch kept 48086 2 = true := by decide +kernel
theorem tested48086 : Done 48086 48088 := lane at48086
theorem at48088 : job kept 48088 = true := by decide +kernel
theorem tested48088 : Done 48088 48089 := one at48088
theorem at48089 : job kept 48089 = true := by decide +kernel
theorem tested48089 : Done 48089 48090 := one at48089
theorem at48090 : job kept 48090 = true := by decide +kernel
theorem tested48090 : Done 48090 48091 := one at48090
theorem at48091 : job kept 48091 = true := by decide +kernel
theorem tested48091 : Done 48091 48092 := one at48091
theorem at48092 : batch kept 48092 2 = true := by decide +kernel
theorem tested48092 : Done 48092 48094 := lane at48092
theorem at48094 : job kept 48094 = true := by decide +kernel
theorem tested48094 : Done 48094 48095 := one at48094
theorem at48095 : job kept 48095 = true := by decide +kernel
theorem tested48095 : Done 48095 48096 := one at48095
theorem at48096p0 : part 48096 0 = true := by decide +kernel
theorem at48096p1 : part 48096 1 = true := by decide +kernel
theorem at48096p2 : part 48096 2 = true := by decide +kernel
theorem at48096p3 : part 48096 3 = true := by decide +kernel
theorem tested48096 : Done 48096 48097 := one (join at48096p0 at48096p1 at48096p2 at48096p3)
theorem at48097 : job kept 48097 = true := by decide +kernel
theorem tested48097 : Done 48097 48098 := one at48097
theorem at48098 : job kept 48098 = true := by decide +kernel
theorem tested48098 : Done 48098 48099 := one at48098
theorem at48099 : job kept 48099 = true := by decide +kernel
theorem tested48099 : Done 48099 48100 := one at48099
theorem at48100p0 : part 48100 0 = true := by decide +kernel
theorem at48100p1 : part 48100 1 = true := by decide +kernel
theorem at48100p2 : part 48100 2 = true := by decide +kernel
theorem at48100p3 : part 48100 3 = true := by decide +kernel
theorem tested48100 : Done 48100 48101 := one (join at48100p0 at48100p1 at48100p2 at48100p3)
theorem at48101 : batch kept 48101 2 = true := by decide +kernel
theorem tested48101 : Done 48101 48103 := lane at48101
theorem at48103 : job kept 48103 = true := by decide +kernel
theorem tested48103 : Done 48103 48104 := one at48103
theorem at48104 : job kept 48104 = true := by decide +kernel
theorem tested48104 : Done 48104 48105 := one at48104
theorem at48105p0 : part 48105 0 = true := by decide +kernel
theorem at48105p1 : part 48105 1 = true := by decide +kernel
theorem at48105p2 : part 48105 2 = true := by decide +kernel
theorem at48105p3 : part 48105 3 = true := by decide +kernel
theorem tested48105 : Done 48105 48106 := one (join at48105p0 at48105p1 at48105p2 at48105p3)
theorem at48106p0 : part 48106 0 = true := by decide +kernel
theorem at48106p1 : part 48106 1 = true := by decide +kernel
theorem at48106p2 : part 48106 2 = true := by decide +kernel
theorem at48106p3 : part 48106 3 = true := by decide +kernel
theorem tested48106 : Done 48106 48107 := one (join at48106p0 at48106p1 at48106p2 at48106p3)
theorem at48107 : batch kept 48107 2 = true := by decide +kernel
theorem tested48107 : Done 48107 48109 := lane at48107
theorem at48109 : job kept 48109 = true := by decide +kernel
theorem tested48109 : Done 48109 48110 := one at48109
theorem at48110 : job kept 48110 = true := by decide +kernel
theorem tested48110 : Done 48110 48111 := one at48110
theorem at48111 : job kept 48111 = true := by decide +kernel
theorem tested48111 : Done 48111 48112 := one at48111
theorem at48112p0 : part 48112 0 = true := by decide +kernel
theorem at48112p1 : part 48112 1 = true := by decide +kernel
theorem at48112p2 : part 48112 2 = true := by decide +kernel
theorem at48112p3 : part 48112 3 = true := by decide +kernel
theorem tested48112 : Done 48112 48113 := one (join at48112p0 at48112p1 at48112p2 at48112p3)
theorem at48113 : job kept 48113 = true := by decide +kernel
theorem tested48113 : Done 48113 48114 := one at48113
theorem at48114 : job kept 48114 = true := by decide +kernel
theorem tested48114 : Done 48114 48115 := one at48114
theorem at48115 : job kept 48115 = true := by decide +kernel
theorem tested48115 : Done 48115 48116 := one at48115
theorem at48116 : batch kept 48116 2 = true := by decide +kernel
theorem tested48116 : Done 48116 48118 := lane at48116
theorem at48118 : job kept 48118 = true := by decide +kernel
theorem tested48118 : Done 48118 48119 := one at48118
theorem at48119 : job kept 48119 = true := by decide +kernel
theorem tested48119 : Done 48119 48120 := one at48119
theorem at48120p0 : part 48120 0 = true := by decide +kernel
theorem at48120p1 : part 48120 1 = true := by decide +kernel
theorem at48120p2 : part 48120 2 = true := by decide +kernel
theorem at48120p3 : part 48120 3 = true := by decide +kernel
theorem tested48120 : Done 48120 48121 := one (join at48120p0 at48120p1 at48120p2 at48120p3)
theorem at48121p0 : part 48121 0 = true := by decide +kernel
theorem at48121p1 : part 48121 1 = true := by decide +kernel
theorem at48121p2 : part 48121 2 = true := by decide +kernel
theorem at48121p3 : part 48121 3 = true := by decide +kernel
theorem tested48121 : Done 48121 48122 := one (join at48121p0 at48121p1 at48121p2 at48121p3)
theorem at48122 : batch kept 48122 2 = true := by decide +kernel
theorem tested48122 : Done 48122 48124 := lane at48122
theorem at48124p0 : part 48124 0 = true := by decide +kernel
theorem at48124p1 : part 48124 1 = true := by decide +kernel
theorem at48124p2 : part 48124 2 = true := by decide +kernel
theorem at48124p3 : part 48124 3 = true := by decide +kernel
theorem tested48124 : Done 48124 48125 := one (join at48124p0 at48124p1 at48124p2 at48124p3)
theorem at48125 : job kept 48125 = true := by decide +kernel
theorem tested48125 : Done 48125 48126 := one at48125
theorem at48126 : job kept 48126 = true := by decide +kernel
theorem tested48126 : Done 48126 48127 := one at48126
theorem at48127 : job kept 48127 = true := by decide +kernel
theorem tested48127 : Done 48127 48128 := one at48127
theorem at48128 : job kept 48128 = true := by decide +kernel
theorem tested48128 : Done 48128 48129 := one at48128
theorem at48129p0 : part 48129 0 = true := by decide +kernel
theorem at48129p1 : part 48129 1 = true := by decide +kernel
theorem at48129p2 : part 48129 2 = true := by decide +kernel
theorem at48129p3 : part 48129 3 = true := by decide +kernel
theorem tested48129 : Done 48129 48130 := one (join at48129p0 at48129p1 at48129p2 at48129p3)
theorem at48130 : job kept 48130 = true := by decide +kernel
theorem tested48130 : Done 48130 48131 := one at48130
theorem at48131 : job kept 48131 = true := by decide +kernel
theorem tested48131 : Done 48131 48132 := one at48131
theorem at48132 : job kept 48132 = true := by decide +kernel
theorem tested48132 : Done 48132 48133 := one at48132
theorem at48133 : job kept 48133 = true := by decide +kernel
theorem tested48133 : Done 48133 48134 := one at48133
theorem at48134 : batch kept 48134 2 = true := by decide +kernel
theorem tested48134 : Done 48134 48136 := lane at48134
theorem at48136p0 : part 48136 0 = true := by decide +kernel
theorem at48136p1 : part 48136 1 = true := by decide +kernel
theorem at48136p2 : part 48136 2 = true := by decide +kernel
theorem at48136p3 : part 48136 3 = true := by decide +kernel
theorem tested48136 : Done 48136 48137 := one (join at48136p0 at48136p1 at48136p2 at48136p3)
theorem at48137 : job kept 48137 = true := by decide +kernel
theorem tested48137 : Done 48137 48138 := one at48137
theorem at48138 : job kept 48138 = true := by decide +kernel
theorem tested48138 : Done 48138 48139 := one at48138
theorem at48139 : job kept 48139 = true := by decide +kernel
theorem tested48139 : Done 48139 48140 := one at48139
theorem at48140 : job kept 48140 = true := by decide +kernel
theorem tested48140 : Done 48140 48141 := one at48140
theorem at48141 : job kept 48141 = true := by decide +kernel
theorem tested48141 : Done 48141 48142 := one at48141
theorem at48142 : job kept 48142 = true := by decide +kernel
theorem tested48142 : Done 48142 48143 := one at48142
theorem at48143 : job kept 48143 = true := by decide +kernel
theorem tested48143 : Done 48143 48144 := one at48143
theorem at48144 : job kept 48144 = true := by decide +kernel
theorem tested48144 : Done 48144 48145 := one at48144
theorem at48145p0 : part 48145 0 = true := by decide +kernel
theorem at48145p1 : part 48145 1 = true := by decide +kernel
theorem at48145p2 : part 48145 2 = true := by decide +kernel
theorem at48145p3 : part 48145 3 = true := by decide +kernel
theorem tested48145 : Done 48145 48146 := one (join at48145p0 at48145p1 at48145p2 at48145p3)
theorem at48146 : batch kept 48146 2 = true := by decide +kernel
theorem tested48146 : Done 48146 48148 := lane at48146
theorem at48148p0 : part 48148 0 = true := by decide +kernel
theorem at48148p1 : part 48148 1 = true := by decide +kernel
theorem at48148p2 : part 48148 2 = true := by decide +kernel
theorem at48148p3 : part 48148 3 = true := by decide +kernel
theorem tested48148 : Done 48148 48149 := one (join at48148p0 at48148p1 at48148p2 at48148p3)
theorem at48149 : batch kept 48149 2 = true := by decide +kernel
theorem tested48149 : Done 48149 48151 := lane at48149
theorem at48151 : job kept 48151 = true := by decide +kernel
theorem tested48151 : Done 48151 48152 := one at48151
theorem at48152 : job kept 48152 = true := by decide +kernel
theorem tested48152 : Done 48152 48153 := one at48152
theorem at48153 : job kept 48153 = true := by decide +kernel
theorem tested48153 : Done 48153 48154 := one at48153
theorem at48154p0 : part 48154 0 = true := by decide +kernel
theorem at48154p1 : part 48154 1 = true := by decide +kernel
theorem at48154p2 : part 48154 2 = true := by decide +kernel
theorem at48154p3 : part 48154 3 = true := by decide +kernel
theorem tested48154 : Done 48154 48155 := one (join at48154p0 at48154p1 at48154p2 at48154p3)
theorem at48155 : job kept 48155 = true := by decide +kernel
theorem tested48155 : Done 48155 48156 := one at48155
theorem at48156 : job kept 48156 = true := by decide +kernel
theorem tested48156 : Done 48156 48157 := one at48156
theorem at48157 : batch kept 48157 2 = true := by decide +kernel
theorem tested48157 : Done 48157 48159 := lane at48157
theorem at48159 : job kept 48159 = true := by decide +kernel
theorem tested48159 : Done 48159 48160 := one at48159
theorem at48160p0 : part 48160 0 = true := by decide +kernel
theorem at48160p1 : part 48160 1 = true := by decide +kernel
theorem at48160p2 : part 48160 2 = true := by decide +kernel
theorem at48160p3 : part 48160 3 = true := by decide +kernel
theorem tested48160 : Done 48160 48161 := one (join at48160p0 at48160p1 at48160p2 at48160p3)
theorem at48161 : job kept 48161 = true := by decide +kernel
theorem tested48161 : Done 48161 48162 := one at48161
theorem at48162 : job kept 48162 = true := by decide +kernel
theorem tested48162 : Done 48162 48163 := one at48162
theorem at48163 : job kept 48163 = true := by decide +kernel
theorem tested48163 : Done 48163 48164 := one at48163
theorem at48164 : job kept 48164 = true := by decide +kernel
theorem tested48164 : Done 48164 48165 := one at48164
theorem at48165 : job kept 48165 = true := by decide +kernel
theorem tested48165 : Done 48165 48166 := one at48165
theorem at48166p0 : part 48166 0 = true := by decide +kernel
theorem at48166p1 : part 48166 1 = true := by decide +kernel
theorem at48166p2 : part 48166 2 = true := by decide +kernel
theorem at48166p3 : part 48166 3 = true := by decide +kernel
theorem tested48166 : Done 48166 48167 := one (join at48166p0 at48166p1 at48166p2 at48166p3)
theorem at48167 : job kept 48167 = true := by decide +kernel
theorem tested48167 : Done 48167 48168 := one at48167
theorem at48168 : job kept 48168 = true := by decide +kernel
theorem tested48168 : Done 48168 48169 := one at48168
theorem at48169p0 : part 48169 0 = true := by decide +kernel
theorem at48169p1 : part 48169 1 = true := by decide +kernel
theorem at48169p2 : part 48169 2 = true := by decide +kernel
theorem at48169p3 : part 48169 3 = true := by decide +kernel
theorem tested48169 : Done 48169 48170 := one (join at48169p0 at48169p1 at48169p2 at48169p3)
theorem at48170 : batch kept 48170 2 = true := by decide +kernel
theorem tested48170 : Done 48170 48172 := lane at48170
theorem at48172 : job kept 48172 = true := by decide +kernel
theorem tested48172 : Done 48172 48173 := one at48172
theorem at48173 : job kept 48173 = true := by decide +kernel
theorem tested48173 : Done 48173 48174 := one at48173
theorem at48174 : job kept 48174 = true := by decide +kernel
theorem tested48174 : Done 48174 48175 := one at48174
theorem at48175 : job kept 48175 = true := by decide +kernel
theorem tested48175 : Done 48175 48176 := one at48175
theorem at48176 : job kept 48176 = true := by decide +kernel
theorem tested48176 : Done 48176 48177 := one at48176
theorem at48177 : job kept 48177 = true := by decide +kernel
theorem tested48177 : Done 48177 48178 := one at48177
theorem at48178 : job kept 48178 = true := by decide +kernel
theorem tested48178 : Done 48178 48179 := one at48178
theorem at48179 : job kept 48179 = true := by decide +kernel
theorem tested48179 : Done 48179 48180 := one at48179
theorem at48180p0 : part 48180 0 = true := by decide +kernel
theorem at48180p1 : part 48180 1 = true := by decide +kernel
theorem at48180p2 : part 48180 2 = true := by decide +kernel
theorem at48180p3 : part 48180 3 = true := by decide +kernel
theorem tested48180 : Done 48180 48181 := one (join at48180p0 at48180p1 at48180p2 at48180p3)
theorem at48181 : job kept 48181 = true := by decide +kernel
theorem tested48181 : Done 48181 48182 := one at48181
theorem at48182 : batch kept 48182 2 = true := by decide +kernel
theorem tested48182 : Done 48182 48184 := lane at48182
theorem at48184p0 : part 48184 0 = true := by decide +kernel
theorem at48184p1 : part 48184 1 = true := by decide +kernel
theorem at48184p2 : part 48184 2 = true := by decide +kernel
theorem at48184p3 : part 48184 3 = true := by decide +kernel
theorem tested48184 : Done 48184 48185 := one (join at48184p0 at48184p1 at48184p2 at48184p3)
theorem at48185 : job kept 48185 = true := by decide +kernel
theorem tested48185 : Done 48185 48186 := one at48185
theorem at48186 : job kept 48186 = true := by decide +kernel
theorem tested48186 : Done 48186 48187 := one at48186
theorem at48187 : job kept 48187 = true := by decide +kernel
theorem tested48187 : Done 48187 48188 := one at48187
theorem at48188 : job kept 48188 = true := by decide +kernel
theorem tested48188 : Done 48188 48189 := one at48188
theorem at48189 : job kept 48189 = true := by decide +kernel
theorem tested48189 : Done 48189 48190 := one at48189
theorem at48190p0 : part 48190 0 = true := by decide +kernel
theorem at48190p1 : part 48190 1 = true := by decide +kernel
theorem at48190p2 : part 48190 2 = true := by decide +kernel
theorem at48190p3 : part 48190 3 = true := by decide +kernel
theorem tested48190 : Done 48190 48191 := one (join at48190p0 at48190p1 at48190p2 at48190p3)
theorem at48191 : job kept 48191 = true := by decide +kernel
theorem tested48191 : Done 48191 48192 := one at48191
theorem at48192 : job kept 48192 = true := by decide +kernel
theorem tested48192 : Done 48192 48193 := one at48192
theorem at48193 : job kept 48193 = true := by decide +kernel
theorem tested48193 : Done 48193 48194 := one at48193
theorem at48194 : batch kept 48194 2 = true := by decide +kernel
theorem tested48194 : Done 48194 48196 := lane at48194
theorem at48196p0 : part 48196 0 = true := by decide +kernel
theorem at48196p1 : part 48196 1 = true := by decide +kernel
theorem at48196p2 : part 48196 2 = true := by decide +kernel
theorem at48196p3 : part 48196 3 = true := by decide +kernel
theorem tested48196 : Done 48196 48197 := one (join at48196p0 at48196p1 at48196p2 at48196p3)
theorem at48197 : batch kept 48197 2 = true := by decide +kernel
theorem tested48197 : Done 48197 48199 := lane at48197
theorem at48199 : job kept 48199 = true := by decide +kernel
theorem tested48199 : Done 48199 48200 := one at48199
theorem at48200 : job kept 48200 = true := by decide +kernel
theorem tested48200 : Done 48200 48201 := one at48200
theorem at48201p0 : part 48201 0 = true := by decide +kernel
theorem at48201p1 : part 48201 1 = true := by decide +kernel
theorem at48201p2 : part 48201 2 = true := by decide +kernel
theorem at48201p3 : part 48201 3 = true := by decide +kernel
theorem tested48201 : Done 48201 48202 := one (join at48201p0 at48201p1 at48201p2 at48201p3)
theorem at48202 : job kept 48202 = true := by decide +kernel
theorem tested48202 : Done 48202 48203 := one at48202
theorem at48203 : job kept 48203 = true := by decide +kernel
theorem tested48203 : Done 48203 48204 := one at48203
theorem at48204p0 : part 48204 0 = true := by decide +kernel
theorem at48204p1 : part 48204 1 = true := by decide +kernel
theorem at48204p2 : part 48204 2 = true := by decide +kernel
theorem at48204p3 : part 48204 3 = true := by decide +kernel
theorem tested48204 : Done 48204 48205 := one (join at48204p0 at48204p1 at48204p2 at48204p3)
theorem at48205 : job kept 48205 = true := by decide +kernel
theorem tested48205 : Done 48205 48206 := one at48205
theorem at48206 : batch kept 48206 2 = true := by decide +kernel
theorem tested48206 : Done 48206 48208 := lane at48206
theorem at48208p0 : part 48208 0 = true := by decide +kernel
theorem at48208p1 : part 48208 1 = true := by decide +kernel
theorem at48208p2 : part 48208 2 = true := by decide +kernel
theorem at48208p3 : part 48208 3 = true := by decide +kernel
theorem tested48208 : Done 48208 48209 := one (join at48208p0 at48208p1 at48208p2 at48208p3)
theorem at48209 : job kept 48209 = true := by decide +kernel
theorem tested48209 : Done 48209 48210 := one at48209
theorem at48210 : job kept 48210 = true := by decide +kernel
theorem tested48210 : Done 48210 48211 := one at48210
theorem at48211 : job kept 48211 = true := by decide +kernel
theorem tested48211 : Done 48211 48212 := one at48211
theorem at48212 : batch kept 48212 2 = true := by decide +kernel
theorem tested48212 : Done 48212 48214 := lane at48212
theorem at48214 : job kept 48214 = true := by decide +kernel
theorem tested48214 : Done 48214 48215 := one at48214
theorem at48215 : job kept 48215 = true := by decide +kernel
theorem tested48215 : Done 48215 48216 := one at48215
theorem at48216 : job kept 48216 = true := by decide +kernel
theorem tested48216 : Done 48216 48217 := one at48216
theorem at48217p0 : part 48217 0 = true := by decide +kernel
theorem at48217p1 : part 48217 1 = true := by decide +kernel
theorem at48217p2 : part 48217 2 = true := by decide +kernel
theorem at48217p3 : part 48217 3 = true := by decide +kernel
theorem tested48217 : Done 48217 48218 := one (join at48217p0 at48217p1 at48217p2 at48217p3)
theorem at48218 : batch kept 48218 2 = true := by decide +kernel
theorem tested48218 : Done 48218 48220 := lane at48218
theorem at48220p0 : part 48220 0 = true := by decide +kernel
theorem at48220p1 : part 48220 1 = true := by decide +kernel
theorem at48220p2 : part 48220 2 = true := by decide +kernel
theorem at48220p3 : part 48220 3 = true := by decide +kernel
theorem tested48220 : Done 48220 48221 := one (join at48220p0 at48220p1 at48220p2 at48220p3)
theorem at48221 : batch kept 48221 2 = true := by decide +kernel
theorem tested48221 : Done 48221 48223 := lane at48221
theorem at48223 : job kept 48223 = true := by decide +kernel
theorem tested48223 : Done 48223 48224 := one at48223
theorem at48224 : job kept 48224 = true := by decide +kernel
theorem tested48224 : Done 48224 48225 := one at48224
theorem at48225p0 : part 48225 0 = true := by decide +kernel
theorem at48225p1 : part 48225 1 = true := by decide +kernel
theorem at48225p2 : part 48225 2 = true := by decide +kernel
theorem at48225p3 : part 48225 3 = true := by decide +kernel
theorem tested48225 : Done 48225 48226 := one (join at48225p0 at48225p1 at48225p2 at48225p3)
theorem at48226 : job kept 48226 = true := by decide +kernel
theorem tested48226 : Done 48226 48227 := one at48226
theorem at48227 : job kept 48227 = true := by decide +kernel
theorem tested48227 : Done 48227 48228 := one at48227
theorem at48228 : job kept 48228 = true := by decide +kernel
theorem tested48228 : Done 48228 48229 := one at48228
theorem at48229 : job kept 48229 = true := by decide +kernel
theorem tested48229 : Done 48229 48230 := one at48229
theorem at48230 : job kept 48230 = true := by decide +kernel
theorem tested48230 : Done 48230 48231 := one at48230
theorem at48231 : job kept 48231 = true := by decide +kernel
theorem tested48231 : Done 48231 48232 := one at48231
theorem at48232p0 : part 48232 0 = true := by decide +kernel
theorem at48232p1 : part 48232 1 = true := by decide +kernel
theorem at48232p2 : part 48232 2 = true := by decide +kernel
theorem at48232p3 : part 48232 3 = true := by decide +kernel
theorem tested48232 : Done 48232 48233 := one (join at48232p0 at48232p1 at48232p2 at48232p3)
theorem at48233 : job kept 48233 = true := by decide +kernel
theorem tested48233 : Done 48233 48234 := one at48233
theorem at48234 : job kept 48234 = true := by decide +kernel
theorem tested48234 : Done 48234 48235 := one at48234
theorem at48235 : job kept 48235 = true := by decide +kernel
theorem tested48235 : Done 48235 48236 := one at48235
theorem at48236 : job kept 48236 = true := by decide +kernel
theorem tested48236 : Done 48236 48237 := one at48236
theorem at48237 : job kept 48237 = true := by decide +kernel
theorem tested48237 : Done 48237 48238 := one at48237
theorem at48238 : job kept 48238 = true := by decide +kernel
theorem tested48238 : Done 48238 48239 := one at48238
theorem at48239 : job kept 48239 = true := by decide +kernel
theorem tested48239 : Done 48239 48240 := one at48239
theorem at48240 : job kept 48240 = true := by decide +kernel
theorem tested48240 : Done 48240 48241 := one at48240
theorem at48241p0 : part 48241 0 = true := by decide +kernel
theorem at48241p1 : part 48241 1 = true := by decide +kernel
theorem at48241p2 : part 48241 2 = true := by decide +kernel
theorem at48241p3 : part 48241 3 = true := by decide +kernel
theorem tested48241 : Done 48241 48242 := one (join at48241p0 at48241p1 at48241p2 at48241p3)
theorem at48242 : batch kept 48242 2 = true := by decide +kernel
theorem tested48242 : Done 48242 48244 := lane at48242
theorem at48244p0 : part 48244 0 = true := by decide +kernel
theorem at48244p1 : part 48244 1 = true := by decide +kernel
theorem at48244p2 : part 48244 2 = true := by decide +kernel
theorem at48244p3 : part 48244 3 = true := by decide +kernel
theorem tested48244 : Done 48244 48245 := one (join at48244p0 at48244p1 at48244p2 at48244p3)
theorem at48245 : job kept 48245 = true := by decide +kernel
theorem tested48245 : Done 48245 48246 := one at48245
theorem at48246p0 : part 48246 0 = true := by decide +kernel
theorem at48246p1 : part 48246 1 = true := by decide +kernel
theorem at48246p2 : part 48246 2 = true := by decide +kernel
theorem at48246p3 : part 48246 3 = true := by decide +kernel
theorem tested48246 : Done 48246 48247 := one (join at48246p0 at48246p1 at48246p2 at48246p3)
theorem at48247 : batch kept 48247 2 = true := by decide +kernel
theorem tested48247 : Done 48247 48249 := lane at48247
theorem at48249 : job kept 48249 = true := by decide +kernel
theorem tested48249 : Done 48249 48250 := one at48249
theorem at48250p0 : part 48250 0 = true := by decide +kernel
theorem at48250p1 : part 48250 1 = true := by decide +kernel
theorem at48250p2 : part 48250 2 = true := by decide +kernel
theorem at48250p3 : part 48250 3 = true := by decide +kernel
theorem tested48250 : Done 48250 48251 := one (join at48250p0 at48250p1 at48250p2 at48250p3)
theorem at48251 : job kept 48251 = true := by decide +kernel
theorem tested48251 : Done 48251 48252 := one at48251
theorem at48252 : job kept 48252 = true := by decide +kernel
theorem tested48252 : Done 48252 48253 := one at48252
theorem at48253 : job kept 48253 = true := by decide +kernel
theorem tested48253 : Done 48253 48254 := one at48253
theorem at48254 : batch kept 48254 2 = true := by decide +kernel
theorem tested48254 : Done 48254 48256 := lane at48254
theorem at48256p0 : part 48256 0 = true := by decide +kernel
theorem at48256p1 : part 48256 1 = true := by decide +kernel
theorem at48256p2 : part 48256 2 = true := by decide +kernel
theorem at48256p3 : part 48256 3 = true := by decide +kernel
theorem tested48256 : Done 48256 48257 := one (join at48256p0 at48256p1 at48256p2 at48256p3)

theorem page48042 : Done 48042 48257 :=
  (pair (pair (pair (pair (pair (pair (pair tested48042 tested48043) (pair tested48044 (pair tested48046 tested48047))) (pair (pair tested48048 (pair tested48049 tested48050)) (pair tested48052 (pair tested48053 tested48054)))) (pair (pair (pair tested48055 (pair tested48056 tested48057)) (pair tested48058 (pair tested48059 tested48060))) (pair (pair tested48061 (pair tested48062 tested48064)) (pair tested48065 (pair tested48066 tested48067))))) (pair (pair (pair (pair tested48069 (pair tested48070 tested48071)) (pair tested48073 (pair tested48074 tested48075))) (pair (pair tested48076 (pair tested48077 tested48079)) (pair tested48080 (pair tested48081 tested48082)))) (pair (pair (pair tested48083 (pair tested48084 tested48085)) (pair tested48086 (pair tested48088 tested48089))) (pair (pair tested48090 (pair tested48091 tested48092)) (pair tested48094 (pair tested48095 tested48096)))))) (pair (pair (pair (pair (pair tested48097 tested48098) (pair tested48099 (pair tested48100 tested48101))) (pair (pair tested48103 (pair tested48104 tested48105)) (pair tested48106 (pair tested48107 tested48109)))) (pair (pair (pair tested48110 (pair tested48111 tested48112)) (pair tested48113 (pair tested48114 tested48115))) (pair (pair tested48116 (pair tested48118 tested48119)) (pair tested48120 (pair tested48121 tested48122))))) (pair (pair (pair (pair tested48124 (pair tested48125 tested48126)) (pair tested48127 (pair tested48128 tested48129))) (pair (pair tested48130 (pair tested48131 tested48132)) (pair tested48133 (pair tested48134 tested48136)))) (pair (pair (pair tested48137 (pair tested48138 tested48139)) (pair tested48140 (pair tested48141 tested48142))) (pair (pair tested48143 (pair tested48144 tested48145)) (pair tested48146 (pair tested48148 tested48149))))))) (pair (pair (pair (pair (pair (pair tested48151 tested48152) (pair tested48153 (pair tested48154 tested48155))) (pair (pair tested48156 (pair tested48157 tested48159)) (pair tested48160 (pair tested48161 tested48162)))) (pair (pair (pair tested48163 (pair tested48164 tested48165)) (pair tested48166 (pair tested48167 tested48168))) (pair (pair tested48169 (pair tested48170 tested48172)) (pair tested48173 (pair tested48174 tested48175))))) (pair (pair (pair (pair tested48176 (pair tested48177 tested48178)) (pair tested48179 (pair tested48180 tested48181))) (pair (pair tested48182 (pair tested48184 tested48185)) (pair tested48186 (pair tested48187 tested48188)))) (pair (pair (pair tested48189 (pair tested48190 tested48191)) (pair tested48192 (pair tested48193 tested48194))) (pair (pair tested48196 (pair tested48197 tested48199)) (pair tested48200 (pair tested48201 tested48202)))))) (pair (pair (pair (pair (pair tested48203 tested48204) (pair tested48205 (pair tested48206 tested48208))) (pair (pair tested48209 (pair tested48210 tested48211)) (pair tested48212 (pair tested48214 tested48215)))) (pair (pair (pair tested48216 (pair tested48217 tested48218)) (pair tested48220 (pair tested48221 tested48223))) (pair (pair tested48224 (pair tested48225 tested48226)) (pair tested48227 (pair tested48228 tested48229))))) (pair (pair (pair (pair tested48230 (pair tested48231 tested48232)) (pair tested48233 (pair tested48234 tested48235))) (pair (pair tested48236 (pair tested48237 tested48238)) (pair tested48239 (pair tested48240 tested48241)))) (pair (pair (pair tested48242 (pair tested48244 tested48245)) (pair tested48246 (pair tested48247 tested48249))) (pair (pair tested48250 (pair tested48251 tested48252)) (pair tested48253 (pair tested48254 tested48256))))))))

end A366724.Junco
#print axioms A366724.Junco.page48042
