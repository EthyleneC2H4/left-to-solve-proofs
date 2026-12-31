import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at52033p0 : part 52033 0 = true := by decide +kernel
theorem at52033p1 : part 52033 1 = true := by decide +kernel
theorem at52033p2 : part 52033 2 = true := by decide +kernel
theorem at52033p3 : part 52033 3 = true := by decide +kernel
theorem tested52033 : Done 52033 52034 := one (join at52033p0 at52033p1 at52033p2 at52033p3)
theorem at52034 : batch kept 52034 2 = true := by decide +kernel
theorem tested52034 : Done 52034 52036 := lane at52034
theorem at52036p0 : part 52036 0 = true := by decide +kernel
theorem at52036p1 : part 52036 1 = true := by decide +kernel
theorem at52036p2 : part 52036 2 = true := by decide +kernel
theorem at52036p3 : part 52036 3 = true := by decide +kernel
theorem tested52036 : Done 52036 52037 := one (join at52036p0 at52036p1 at52036p2 at52036p3)
theorem at52037 : batch kept 52037 2 = true := by decide +kernel
theorem tested52037 : Done 52037 52039 := lane at52037
theorem at52039 : job kept 52039 = true := by decide +kernel
theorem tested52039 : Done 52039 52040 := one at52039
theorem at52040 : job kept 52040 = true := by decide +kernel
theorem tested52040 : Done 52040 52041 := one at52040
theorem at52041 : job kept 52041 = true := by decide +kernel
theorem tested52041 : Done 52041 52042 := one at52041
theorem at52042 : batch kept 52042 2 = true := by decide +kernel
theorem tested52042 : Done 52042 52044 := lane at52042
theorem at52044p0 : part 52044 0 = true := by decide +kernel
theorem at52044p1 : part 52044 1 = true := by decide +kernel
theorem at52044p2 : part 52044 2 = true := by decide +kernel
theorem at52044p3 : part 52044 3 = true := by decide +kernel
theorem tested52044 : Done 52044 52045 := one (join at52044p0 at52044p1 at52044p2 at52044p3)
theorem at52045 : job kept 52045 = true := by decide +kernel
theorem tested52045 : Done 52045 52046 := one at52045
theorem at52046 : batch kept 52046 2 = true := by decide +kernel
theorem tested52046 : Done 52046 52048 := lane at52046
theorem at52048 : job kept 52048 = true := by decide +kernel
theorem tested52048 : Done 52048 52049 := one at52048
theorem at52049 : job kept 52049 = true := by decide +kernel
theorem tested52049 : Done 52049 52050 := one at52049
theorem at52050 : job kept 52050 = true := by decide +kernel
theorem tested52050 : Done 52050 52051 := one at52050
theorem at52051 : job kept 52051 = true := by decide +kernel
theorem tested52051 : Done 52051 52052 := one at52051
theorem at52052 : batch kept 52052 2 = true := by decide +kernel
theorem tested52052 : Done 52052 52054 := lane at52052
theorem at52054p0 : part 52054 0 = true := by decide +kernel
theorem at52054p1 : part 52054 1 = true := by decide +kernel
theorem at52054p2 : part 52054 2 = true := by decide +kernel
theorem at52054p3 : part 52054 3 = true := by decide +kernel
theorem tested52054 : Done 52054 52055 := one (join at52054p0 at52054p1 at52054p2 at52054p3)
theorem at52055 : job kept 52055 = true := by decide +kernel
theorem tested52055 : Done 52055 52056 := one at52055
theorem at52056 : job kept 52056 = true := by decide +kernel
theorem tested52056 : Done 52056 52057 := one at52056
theorem at52057 : job kept 52057 = true := by decide +kernel
theorem tested52057 : Done 52057 52058 := one at52057
theorem at52058 : batch kept 52058 2 = true := by decide +kernel
theorem tested52058 : Done 52058 52060 := lane at52058
theorem at52060p0 : part 52060 0 = true := by decide +kernel
theorem at52060p1 : part 52060 1 = true := by decide +kernel
theorem at52060p2 : part 52060 2 = true := by decide +kernel
theorem at52060p3 : part 52060 3 = true := by decide +kernel
theorem tested52060 : Done 52060 52061 := one (join at52060p0 at52060p1 at52060p2 at52060p3)
theorem at52061 : batch kept 52061 2 = true := by decide +kernel
theorem tested52061 : Done 52061 52063 := lane at52061
theorem at52063 : batch kept 52063 2 = true := by decide +kernel
theorem tested52063 : Done 52063 52065 := lane at52063
theorem at52065p0 : part 52065 0 = true := by decide +kernel
theorem at52065p1 : part 52065 1 = true := by decide +kernel
theorem at52065p2 : part 52065 2 = true := by decide +kernel
theorem at52065p3 : part 52065 3 = true := by decide +kernel
theorem tested52065 : Done 52065 52066 := one (join at52065p0 at52065p1 at52065p2 at52065p3)
theorem at52066 : job kept 52066 = true := by decide +kernel
theorem tested52066 : Done 52066 52067 := one at52066
theorem at52067 : job kept 52067 = true := by decide +kernel
theorem tested52067 : Done 52067 52068 := one at52067
theorem at52068 : job kept 52068 = true := by decide +kernel
theorem tested52068 : Done 52068 52069 := one at52068
theorem at52069 : job kept 52069 = true := by decide +kernel
theorem tested52069 : Done 52069 52070 := one at52069
theorem at52070 : batch kept 52070 2 = true := by decide +kernel
theorem tested52070 : Done 52070 52072 := lane at52070
theorem at52072p0 : part 52072 0 = true := by decide +kernel
theorem at52072p1 : part 52072 1 = true := by decide +kernel
theorem at52072p2 : part 52072 2 = true := by decide +kernel
theorem at52072p3 : part 52072 3 = true := by decide +kernel
theorem tested52072 : Done 52072 52073 := one (join at52072p0 at52072p1 at52072p2 at52072p3)
theorem at52073 : job kept 52073 = true := by decide +kernel
theorem tested52073 : Done 52073 52074 := one at52073
theorem at52074 : job kept 52074 = true := by decide +kernel
theorem tested52074 : Done 52074 52075 := one at52074
theorem at52075 : job kept 52075 = true := by decide +kernel
theorem tested52075 : Done 52075 52076 := one at52075
theorem at52076 : batch kept 52076 2 = true := by decide +kernel
theorem tested52076 : Done 52076 52078 := lane at52076
theorem at52078 : job kept 52078 = true := by decide +kernel
theorem tested52078 : Done 52078 52079 := one at52078
theorem at52079 : job kept 52079 = true := by decide +kernel
theorem tested52079 : Done 52079 52080 := one at52079
theorem at52080 : job kept 52080 = true := by decide +kernel
theorem tested52080 : Done 52080 52081 := one at52080
theorem at52081p0 : part 52081 0 = true := by decide +kernel
theorem at52081p1 : part 52081 1 = true := by decide +kernel
theorem at52081p2 : part 52081 2 = true := by decide +kernel
theorem at52081p3 : part 52081 3 = true := by decide +kernel
theorem tested52081 : Done 52081 52082 := one (join at52081p0 at52081p1 at52081p2 at52081p3)
theorem at52082 : batch kept 52082 2 = true := by decide +kernel
theorem tested52082 : Done 52082 52084 := lane at52082
theorem at52084p0 : part 52084 0 = true := by decide +kernel
theorem at52084p1 : part 52084 1 = true := by decide +kernel
theorem at52084p2 : part 52084 2 = true := by decide +kernel
theorem at52084p3 : part 52084 3 = true := by decide +kernel
theorem tested52084 : Done 52084 52085 := one (join at52084p0 at52084p1 at52084p2 at52084p3)
theorem at52085 : job kept 52085 = true := by decide +kernel
theorem tested52085 : Done 52085 52086 := one at52085
theorem at52086 : job kept 52086 = true := by decide +kernel
theorem tested52086 : Done 52086 52087 := one at52086
theorem at52087 : batch kept 52087 2 = true := by decide +kernel
theorem tested52087 : Done 52087 52089 := lane at52087
theorem at52089p0 : part 52089 0 = true := by decide +kernel
theorem at52089p1 : part 52089 1 = true := by decide +kernel
theorem at52089p2 : part 52089 2 = true := by decide +kernel
theorem at52089p3 : part 52089 3 = true := by decide +kernel
theorem tested52089 : Done 52089 52090 := one (join at52089p0 at52089p1 at52089p2 at52089p3)
theorem at52090 : job kept 52090 = true := by decide +kernel
theorem tested52090 : Done 52090 52091 := one at52090
theorem at52091 : batch kept 52091 2 = true := by decide +kernel
theorem tested52091 : Done 52091 52093 := lane at52091
theorem at52093 : job kept 52093 = true := by decide +kernel
theorem tested52093 : Done 52093 52094 := one at52093
theorem at52094 : batch kept 52094 2 = true := by decide +kernel
theorem tested52094 : Done 52094 52096 := lane at52094
theorem at52096p0 : part 52096 0 = true := by decide +kernel
theorem at52096p1 : part 52096 1 = true := by decide +kernel
theorem at52096p2 : part 52096 2 = true := by decide +kernel
theorem at52096p3 : part 52096 3 = true := by decide +kernel
theorem tested52096 : Done 52096 52097 := one (join at52096p0 at52096p1 at52096p2 at52096p3)
theorem at52097 : batch kept 52097 2 = true := by decide +kernel
theorem tested52097 : Done 52097 52099 := lane at52097
theorem at52099 : job kept 52099 = true := by decide +kernel
theorem tested52099 : Done 52099 52100 := one at52099
theorem at52100 : job kept 52100 = true := by decide +kernel
theorem tested52100 : Done 52100 52101 := one at52100
theorem at52101 : job kept 52101 = true := by decide +kernel
theorem tested52101 : Done 52101 52102 := one at52101
theorem at52102 : job kept 52102 = true := by decide +kernel
theorem tested52102 : Done 52102 52103 := one at52102
theorem at52103 : job kept 52103 = true := by decide +kernel
theorem tested52103 : Done 52103 52104 := one at52103
theorem at52104 : job kept 52104 = true := by decide +kernel
theorem tested52104 : Done 52104 52105 := one at52104
theorem at52105p0 : part 52105 0 = true := by decide +kernel
theorem at52105p1 : part 52105 1 = true := by decide +kernel
theorem at52105p2 : part 52105 2 = true := by decide +kernel
theorem at52105p3 : part 52105 3 = true := by decide +kernel
theorem tested52105 : Done 52105 52106 := one (join at52105p0 at52105p1 at52105p2 at52105p3)
theorem at52106 : batch kept 52106 2 = true := by decide +kernel
theorem tested52106 : Done 52106 52108 := lane at52106
theorem at52108 : job kept 52108 = true := by decide +kernel
theorem tested52108 : Done 52108 52109 := one at52108
theorem at52109 : job kept 52109 = true := by decide +kernel
theorem tested52109 : Done 52109 52110 := one at52109
theorem at52110 : job kept 52110 = true := by decide +kernel
theorem tested52110 : Done 52110 52111 := one at52110
theorem at52111 : job kept 52111 = true := by decide +kernel
theorem tested52111 : Done 52111 52112 := one at52111
theorem at52112 : job kept 52112 = true := by decide +kernel
theorem tested52112 : Done 52112 52113 := one at52112
theorem at52113 : job kept 52113 = true := by decide +kernel
theorem tested52113 : Done 52113 52114 := one at52113
theorem at52114p0 : part 52114 0 = true := by decide +kernel
theorem at52114p1 : part 52114 1 = true := by decide +kernel
theorem at52114p2 : part 52114 2 = true := by decide +kernel
theorem at52114p3 : part 52114 3 = true := by decide +kernel
theorem tested52114 : Done 52114 52115 := one (join at52114p0 at52114p1 at52114p2 at52114p3)
theorem at52115 : job kept 52115 = true := by decide +kernel
theorem tested52115 : Done 52115 52116 := one at52115
theorem at52116p0 : part 52116 0 = true := by decide +kernel
theorem at52116p1 : part 52116 1 = true := by decide +kernel
theorem at52116p2 : part 52116 2 = true := by decide +kernel
theorem at52116p3 : part 52116 3 = true := by decide +kernel
theorem tested52116 : Done 52116 52117 := one (join at52116p0 at52116p1 at52116p2 at52116p3)
theorem at52117 : batch kept 52117 2 = true := by decide +kernel
theorem tested52117 : Done 52117 52119 := lane at52117
theorem at52119 : job kept 52119 = true := by decide +kernel
theorem tested52119 : Done 52119 52120 := one at52119
theorem at52120 : job kept 52120 = true := by decide +kernel
theorem tested52120 : Done 52120 52121 := one at52120
theorem at52121 : job kept 52121 = true := by decide +kernel
theorem tested52121 : Done 52121 52122 := one at52121
theorem at52122 : job kept 52122 = true := by decide +kernel
theorem tested52122 : Done 52122 52123 := one at52122
theorem at52123 : job kept 52123 = true := by decide +kernel
theorem tested52123 : Done 52123 52124 := one at52123
theorem at52124 : job kept 52124 = true := by decide +kernel
theorem tested52124 : Done 52124 52125 := one at52124
theorem at52125 : job kept 52125 = true := by decide +kernel
theorem tested52125 : Done 52125 52126 := one at52125
theorem at52126 : job kept 52126 = true := by decide +kernel
theorem tested52126 : Done 52126 52127 := one at52126
theorem at52127 : job kept 52127 = true := by decide +kernel
theorem tested52127 : Done 52127 52128 := one at52127
theorem at52128 : job kept 52128 = true := by decide +kernel
theorem tested52128 : Done 52128 52129 := one at52128
theorem at52129p0 : part 52129 0 = true := by decide +kernel
theorem at52129p1 : part 52129 1 = true := by decide +kernel
theorem at52129p2 : part 52129 2 = true := by decide +kernel
theorem at52129p3 : part 52129 3 = true := by decide +kernel
theorem tested52129 : Done 52129 52130 := one (join at52129p0 at52129p1 at52129p2 at52129p3)
theorem at52130 : job kept 52130 = true := by decide +kernel
theorem tested52130 : Done 52130 52131 := one at52130
theorem at52131 : job kept 52131 = true := by decide +kernel
theorem tested52131 : Done 52131 52132 := one at52131
theorem at52132 : job kept 52132 = true := by decide +kernel
theorem tested52132 : Done 52132 52133 := one at52132
theorem at52133 : job kept 52133 = true := by decide +kernel
theorem tested52133 : Done 52133 52134 := one at52133
theorem at52134 : job kept 52134 = true := by decide +kernel
theorem tested52134 : Done 52134 52135 := one at52134
theorem at52135 : job kept 52135 = true := by decide +kernel
theorem tested52135 : Done 52135 52136 := one at52135
theorem at52136 : job kept 52136 = true := by decide +kernel
theorem tested52136 : Done 52136 52137 := one at52136
theorem at52137 : job kept 52137 = true := by decide +kernel
theorem tested52137 : Done 52137 52138 := one at52137
theorem at52138 : job kept 52138 = true := by decide +kernel
theorem tested52138 : Done 52138 52139 := one at52138
theorem at52139 : job kept 52139 = true := by decide +kernel
theorem tested52139 : Done 52139 52140 := one at52139
theorem at52140 : job kept 52140 = true := by decide +kernel
theorem tested52140 : Done 52140 52141 := one at52140
theorem at52141 : job kept 52141 = true := by decide +kernel
theorem tested52141 : Done 52141 52142 := one at52141
theorem at52142 : batch kept 52142 2 = true := by decide +kernel
theorem tested52142 : Done 52142 52144 := lane at52142
theorem at52144p0 : part 52144 0 = true := by decide +kernel
theorem at52144p1 : part 52144 1 = true := by decide +kernel
theorem at52144p2 : part 52144 2 = true := by decide +kernel
theorem at52144p3 : part 52144 3 = true := by decide +kernel
theorem tested52144 : Done 52144 52145 := one (join at52144p0 at52144p1 at52144p2 at52144p3)
theorem at52145 : job kept 52145 = true := by decide +kernel
theorem tested52145 : Done 52145 52146 := one at52145
theorem at52146 : job kept 52146 = true := by decide +kernel
theorem tested52146 : Done 52146 52147 := one at52146
theorem at52147 : batch kept 52147 2 = true := by decide +kernel
theorem tested52147 : Done 52147 52149 := lane at52147
theorem at52149 : job kept 52149 = true := by decide +kernel
theorem tested52149 : Done 52149 52150 := one at52149
theorem at52150 : job kept 52150 = true := by decide +kernel
theorem tested52150 : Done 52150 52151 := one at52150
theorem at52151 : job kept 52151 = true := by decide +kernel
theorem tested52151 : Done 52151 52152 := one at52151
theorem at52152 : job kept 52152 = true := by decide +kernel
theorem tested52152 : Done 52152 52153 := one at52152
theorem at52153 : job kept 52153 = true := by decide +kernel
theorem tested52153 : Done 52153 52154 := one at52153
theorem at52154 : batch kept 52154 2 = true := by decide +kernel
theorem tested52154 : Done 52154 52156 := lane at52154
theorem at52156p0 : part 52156 0 = true := by decide +kernel
theorem at52156p1 : part 52156 1 = true := by decide +kernel
theorem at52156p2 : part 52156 2 = true := by decide +kernel
theorem at52156p3 : part 52156 3 = true := by decide +kernel
theorem tested52156 : Done 52156 52157 := one (join at52156p0 at52156p1 at52156p2 at52156p3)
theorem at52157 : batch kept 52157 2 = true := by decide +kernel
theorem tested52157 : Done 52157 52159 := lane at52157
theorem at52159 : job kept 52159 = true := by decide +kernel
theorem tested52159 : Done 52159 52160 := one at52159
theorem at52160 : job kept 52160 = true := by decide +kernel
theorem tested52160 : Done 52160 52161 := one at52160
theorem at52161p0 : part 52161 0 = true := by decide +kernel
theorem at52161p1 : part 52161 1 = true := by decide +kernel
theorem at52161p2 : part 52161 2 = true := by decide +kernel
theorem at52161p3 : part 52161 3 = true := by decide +kernel
theorem tested52161 : Done 52161 52162 := one (join at52161p0 at52161p1 at52161p2 at52161p3)
theorem at52162 : job kept 52162 = true := by decide +kernel
theorem tested52162 : Done 52162 52163 := one at52162
theorem at52163 : job kept 52163 = true := by decide +kernel
theorem tested52163 : Done 52163 52164 := one at52163
theorem at52164 : job kept 52164 = true := by decide +kernel
theorem tested52164 : Done 52164 52165 := one at52164
theorem at52165 : job kept 52165 = true := by decide +kernel
theorem tested52165 : Done 52165 52166 := one at52165
theorem at52166 : batch kept 52166 2 = true := by decide +kernel
theorem tested52166 : Done 52166 52168 := lane at52166
theorem at52168 : job kept 52168 = true := by decide +kernel
theorem tested52168 : Done 52168 52169 := one at52168
theorem at52169 : job kept 52169 = true := by decide +kernel
theorem tested52169 : Done 52169 52170 := one at52169
theorem at52170 : job kept 52170 = true := by decide +kernel
theorem tested52170 : Done 52170 52171 := one at52170
theorem at52171 : job kept 52171 = true := by decide +kernel
theorem tested52171 : Done 52171 52172 := one at52171
theorem at52172 : batch kept 52172 2 = true := by decide +kernel
theorem tested52172 : Done 52172 52174 := lane at52172
theorem at52174 : job kept 52174 = true := by decide +kernel
theorem tested52174 : Done 52174 52175 := one at52174
theorem at52175 : job kept 52175 = true := by decide +kernel
theorem tested52175 : Done 52175 52176 := one at52175
theorem at52176 : job kept 52176 = true := by decide +kernel
theorem tested52176 : Done 52176 52177 := one at52176
theorem at52177p0 : part 52177 0 = true := by decide +kernel
theorem at52177p1 : part 52177 1 = true := by decide +kernel
theorem at52177p2 : part 52177 2 = true := by decide +kernel
theorem at52177p3 : part 52177 3 = true := by decide +kernel
theorem tested52177 : Done 52177 52178 := one (join at52177p0 at52177p1 at52177p2 at52177p3)
theorem at52178 : job kept 52178 = true := by decide +kernel
theorem tested52178 : Done 52178 52179 := one at52178
theorem at52179 : job kept 52179 = true := by decide +kernel
theorem tested52179 : Done 52179 52180 := one at52179
theorem at52180p0 : part 52180 0 = true := by decide +kernel
theorem at52180p1 : part 52180 1 = true := by decide +kernel
theorem at52180p2 : part 52180 2 = true := by decide +kernel
theorem at52180p3 : part 52180 3 = true := by decide +kernel
theorem tested52180 : Done 52180 52181 := one (join at52180p0 at52180p1 at52180p2 at52180p3)
theorem at52181 : batch kept 52181 2 = true := by decide +kernel
theorem tested52181 : Done 52181 52183 := lane at52181
theorem at52183 : job kept 52183 = true := by decide +kernel
theorem tested52183 : Done 52183 52184 := one at52183
theorem at52184 : job kept 52184 = true := by decide +kernel
theorem tested52184 : Done 52184 52185 := one at52184
theorem at52185 : job kept 52185 = true := by decide +kernel
theorem tested52185 : Done 52185 52186 := one at52185
theorem at52186p0 : part 52186 0 = true := by decide +kernel
theorem at52186p1 : part 52186 1 = true := by decide +kernel
theorem at52186p2 : part 52186 2 = true := by decide +kernel
theorem at52186p3 : part 52186 3 = true := by decide +kernel
theorem tested52186 : Done 52186 52187 := one (join at52186p0 at52186p1 at52186p2 at52186p3)
theorem at52187 : job kept 52187 = true := by decide +kernel
theorem tested52187 : Done 52187 52188 := one at52187
theorem at52188 : job kept 52188 = true := by decide +kernel
theorem tested52188 : Done 52188 52189 := one at52188
theorem at52189 : job kept 52189 = true := by decide +kernel
theorem tested52189 : Done 52189 52190 := one at52189
theorem at52190 : batch kept 52190 2 = true := by decide +kernel
theorem tested52190 : Done 52190 52192 := lane at52190
theorem at52192 : job kept 52192 = true := by decide +kernel
theorem tested52192 : Done 52192 52193 := one at52192
theorem at52193 : job kept 52193 = true := by decide +kernel
theorem tested52193 : Done 52193 52194 := one at52193
theorem at52194 : job kept 52194 = true := by decide +kernel
theorem tested52194 : Done 52194 52195 := one at52194
theorem at52195 : job kept 52195 = true := by decide +kernel
theorem tested52195 : Done 52195 52196 := one at52195
theorem at52196 : batch kept 52196 2 = true := by decide +kernel
theorem tested52196 : Done 52196 52198 := lane at52196
theorem at52198 : job kept 52198 = true := by decide +kernel
theorem tested52198 : Done 52198 52199 := one at52198
theorem at52199 : job kept 52199 = true := by decide +kernel
theorem tested52199 : Done 52199 52200 := one at52199
theorem at52200 : job kept 52200 = true := by decide +kernel
theorem tested52200 : Done 52200 52201 := one at52200
theorem at52201p0 : part 52201 0 = true := by decide +kernel
theorem at52201p1 : part 52201 1 = true := by decide +kernel
theorem at52201p2 : part 52201 2 = true := by decide +kernel
theorem at52201p3 : part 52201 3 = true := by decide +kernel
theorem tested52201 : Done 52201 52202 := one (join at52201p0 at52201p1 at52201p2 at52201p3)
theorem at52202 : batch kept 52202 2 = true := by decide +kernel
theorem tested52202 : Done 52202 52204 := lane at52202
theorem at52204p0 : part 52204 0 = true := by decide +kernel
theorem at52204p1 : part 52204 1 = true := by decide +kernel
theorem at52204p2 : part 52204 2 = true := by decide +kernel
theorem at52204p3 : part 52204 3 = true := by decide +kernel
theorem tested52204 : Done 52204 52205 := one (join at52204p0 at52204p1 at52204p2 at52204p3)
theorem at52205 : job kept 52205 = true := by decide +kernel
theorem tested52205 : Done 52205 52206 := one at52205
theorem at52206 : job kept 52206 = true := by decide +kernel
theorem tested52206 : Done 52206 52207 := one at52206
theorem at52207 : job kept 52207 = true := by decide +kernel
theorem tested52207 : Done 52207 52208 := one at52207
theorem at52208 : job kept 52208 = true := by decide +kernel
theorem tested52208 : Done 52208 52209 := one at52208
theorem at52209 : job kept 52209 = true := by decide +kernel
theorem tested52209 : Done 52209 52210 := one at52209
theorem at52210 : job kept 52210 = true := by decide +kernel
theorem tested52210 : Done 52210 52211 := one at52210
theorem at52211 : job kept 52211 = true := by decide +kernel
theorem tested52211 : Done 52211 52212 := one at52211
theorem at52212 : job kept 52212 = true := by decide +kernel
theorem tested52212 : Done 52212 52213 := one at52212
theorem at52213 : batch kept 52213 2 = true := by decide +kernel
theorem tested52213 : Done 52213 52215 := lane at52213
theorem at52215 : job kept 52215 = true := by decide +kernel
theorem tested52215 : Done 52215 52216 := one at52215
theorem at52216p0 : part 52216 0 = true := by decide +kernel
theorem at52216p1 : part 52216 1 = true := by decide +kernel
theorem at52216p2 : part 52216 2 = true := by decide +kernel
theorem at52216p3 : part 52216 3 = true := by decide +kernel
theorem tested52216 : Done 52216 52217 := one (join at52216p0 at52216p1 at52216p2 at52216p3)
theorem at52217 : batch kept 52217 2 = true := by decide +kernel
theorem tested52217 : Done 52217 52219 := lane at52217
theorem at52219 : job kept 52219 = true := by decide +kernel
theorem tested52219 : Done 52219 52220 := one at52219
theorem at52220 : job kept 52220 = true := by decide +kernel
theorem tested52220 : Done 52220 52221 := one at52220
theorem at52221 : job kept 52221 = true := by decide +kernel
theorem tested52221 : Done 52221 52222 := one at52221
theorem at52222 : job kept 52222 = true := by decide +kernel
theorem tested52222 : Done 52222 52223 := one at52222
theorem at52223 : job kept 52223 = true := by decide +kernel
theorem tested52223 : Done 52223 52224 := one at52223
theorem at52224 : job kept 52224 = true := by decide +kernel
theorem tested52224 : Done 52224 52225 := one at52224
theorem at52225p0 : part 52225 0 = true := by decide +kernel
theorem at52225p1 : part 52225 1 = true := by decide +kernel
theorem at52225p2 : part 52225 2 = true := by decide +kernel
theorem at52225p3 : part 52225 3 = true := by decide +kernel
theorem tested52225 : Done 52225 52226 := one (join at52225p0 at52225p1 at52225p2 at52225p3)
theorem at52226 : batch kept 52226 2 = true := by decide +kernel
theorem tested52226 : Done 52226 52228 := lane at52226
theorem at52228p0 : part 52228 0 = true := by decide +kernel
theorem at52228p1 : part 52228 1 = true := by decide +kernel
theorem at52228p2 : part 52228 2 = true := by decide +kernel
theorem at52228p3 : part 52228 3 = true := by decide +kernel
theorem tested52228 : Done 52228 52229 := one (join at52228p0 at52228p1 at52228p2 at52228p3)
theorem at52229 : batch kept 52229 2 = true := by decide +kernel
theorem tested52229 : Done 52229 52231 := lane at52229
theorem at52231 : job kept 52231 = true := by decide +kernel
theorem tested52231 : Done 52231 52232 := one at52231
theorem at52232 : job kept 52232 = true := by decide +kernel
theorem tested52232 : Done 52232 52233 := one at52232
theorem at52233p0 : part 52233 0 = true := by decide +kernel
theorem at52233p1 : part 52233 1 = true := by decide +kernel
theorem at52233p2 : part 52233 2 = true := by decide +kernel
theorem at52233p3 : part 52233 3 = true := by decide +kernel
theorem tested52233 : Done 52233 52234 := one (join at52233p0 at52233p1 at52233p2 at52233p3)
theorem at52234 : job kept 52234 = true := by decide +kernel
theorem tested52234 : Done 52234 52235 := one at52234
theorem at52235 : job kept 52235 = true := by decide +kernel
theorem tested52235 : Done 52235 52236 := one at52235
theorem at52236p0 : part 52236 0 = true := by decide +kernel
theorem at52236p1 : part 52236 1 = true := by decide +kernel
theorem at52236p2 : part 52236 2 = true := by decide +kernel
theorem at52236p3 : part 52236 3 = true := by decide +kernel
theorem tested52236 : Done 52236 52237 := one (join at52236p0 at52236p1 at52236p2 at52236p3)
theorem at52237 : batch kept 52237 2 = true := by decide +kernel
theorem tested52237 : Done 52237 52239 := lane at52237
theorem at52239 : job kept 52239 = true := by decide +kernel
theorem tested52239 : Done 52239 52240 := one at52239
theorem at52240p0 : part 52240 0 = true := by decide +kernel
theorem at52240p1 : part 52240 1 = true := by decide +kernel
theorem at52240p2 : part 52240 2 = true := by decide +kernel
theorem at52240p3 : part 52240 3 = true := by decide +kernel
theorem tested52240 : Done 52240 52241 := one (join at52240p0 at52240p1 at52240p2 at52240p3)
theorem at52241 : job kept 52241 = true := by decide +kernel
theorem tested52241 : Done 52241 52242 := one at52241
theorem at52242 : job kept 52242 = true := by decide +kernel
theorem tested52242 : Done 52242 52243 := one at52242
theorem at52243 : job kept 52243 = true := by decide +kernel
theorem tested52243 : Done 52243 52244 := one at52243
theorem at52244 : batch kept 52244 2 = true := by decide +kernel
theorem tested52244 : Done 52244 52246 := lane at52244
theorem at52246 : job kept 52246 = true := by decide +kernel
theorem tested52246 : Done 52246 52247 := one at52246
theorem at52247 : batch kept 52247 2 = true := by decide +kernel
theorem tested52247 : Done 52247 52249 := lane at52247
theorem at52249p0 : part 52249 0 = true := by decide +kernel
theorem at52249p1 : part 52249 1 = true := by decide +kernel
theorem at52249p2 : part 52249 2 = true := by decide +kernel
theorem at52249p3 : part 52249 3 = true := by decide +kernel
theorem tested52249 : Done 52249 52250 := one (join at52249p0 at52249p1 at52249p2 at52249p3)
theorem at52250 : batch kept 52250 2 = true := by decide +kernel
theorem tested52250 : Done 52250 52252 := lane at52250
theorem at52252 : job kept 52252 = true := by decide +kernel
theorem tested52252 : Done 52252 52253 := one at52252
theorem at52253 : job kept 52253 = true := by decide +kernel
theorem tested52253 : Done 52253 52254 := one at52253
theorem at52254 : job kept 52254 = true := by decide +kernel
theorem tested52254 : Done 52254 52255 := one at52254
theorem at52255 : job kept 52255 = true := by decide +kernel
theorem tested52255 : Done 52255 52256 := one at52255
theorem at52256 : job kept 52256 = true := by decide +kernel
theorem tested52256 : Done 52256 52257 := one at52256
theorem at52257 : job kept 52257 = true := by decide +kernel
theorem tested52257 : Done 52257 52258 := one at52257

theorem page52033 : Done 52033 52258 :=
  (pair (pair (pair (pair (pair (pair (pair tested52033 tested52034) (pair tested52036 (pair tested52037 tested52039))) (pair (pair tested52040 (pair tested52041 tested52042)) (pair tested52044 (pair tested52045 tested52046)))) (pair (pair (pair tested52048 (pair tested52049 tested52050)) (pair tested52051 (pair tested52052 tested52054))) (pair (pair tested52055 (pair tested52056 tested52057)) (pair tested52058 (pair tested52060 tested52061))))) (pair (pair (pair (pair tested52063 (pair tested52065 tested52066)) (pair tested52067 (pair tested52068 tested52069))) (pair (pair tested52070 (pair tested52072 tested52073)) (pair tested52074 (pair tested52075 tested52076)))) (pair (pair (pair tested52078 (pair tested52079 tested52080)) (pair tested52081 (pair tested52082 tested52084))) (pair (pair tested52085 (pair tested52086 tested52087)) (pair tested52089 (pair tested52090 tested52091)))))) (pair (pair (pair (pair (pair tested52093 (pair tested52094 tested52096)) (pair tested52097 (pair tested52099 tested52100))) (pair (pair tested52101 (pair tested52102 tested52103)) (pair tested52104 (pair tested52105 tested52106)))) (pair (pair (pair tested52108 (pair tested52109 tested52110)) (pair tested52111 (pair tested52112 tested52113))) (pair (pair tested52114 (pair tested52115 tested52116)) (pair tested52117 (pair tested52119 tested52120))))) (pair (pair (pair (pair tested52121 (pair tested52122 tested52123)) (pair tested52124 (pair tested52125 tested52126))) (pair (pair tested52127 (pair tested52128 tested52129)) (pair tested52130 (pair tested52131 tested52132)))) (pair (pair (pair tested52133 (pair tested52134 tested52135)) (pair tested52136 (pair tested52137 tested52138))) (pair (pair tested52139 (pair tested52140 tested52141)) (pair tested52142 (pair tested52144 tested52145))))))) (pair (pair (pair (pair (pair (pair tested52146 tested52147) (pair tested52149 (pair tested52150 tested52151))) (pair (pair tested52152 (pair tested52153 tested52154)) (pair tested52156 (pair tested52157 tested52159)))) (pair (pair (pair tested52160 (pair tested52161 tested52162)) (pair tested52163 (pair tested52164 tested52165))) (pair (pair tested52166 (pair tested52168 tested52169)) (pair tested52170 (pair tested52171 tested52172))))) (pair (pair (pair (pair tested52174 (pair tested52175 tested52176)) (pair tested52177 (pair tested52178 tested52179))) (pair (pair tested52180 (pair tested52181 tested52183)) (pair tested52184 (pair tested52185 tested52186)))) (pair (pair (pair tested52187 (pair tested52188 tested52189)) (pair tested52190 (pair tested52192 tested52193))) (pair (pair tested52194 (pair tested52195 tested52196)) (pair tested52198 (pair tested52199 tested52200)))))) (pair (pair (pair (pair (pair tested52201 (pair tested52202 tested52204)) (pair tested52205 (pair tested52206 tested52207))) (pair (pair tested52208 (pair tested52209 tested52210)) (pair tested52211 (pair tested52212 tested52213)))) (pair (pair (pair tested52215 (pair tested52216 tested52217)) (pair tested52219 (pair tested52220 tested52221))) (pair (pair tested52222 (pair tested52223 tested52224)) (pair tested52225 (pair tested52226 tested52228))))) (pair (pair (pair (pair tested52229 (pair tested52231 tested52232)) (pair tested52233 (pair tested52234 tested52235))) (pair (pair tested52236 (pair tested52237 tested52239)) (pair tested52240 (pair tested52241 tested52242)))) (pair (pair (pair tested52243 (pair tested52244 tested52246)) (pair tested52247 (pair tested52249 tested52250))) (pair (pair tested52252 (pair tested52253 tested52254)) (pair tested52255 (pair tested52256 tested52257))))))))

end A366724.Junco
#print axioms A366724.Junco.page52033
