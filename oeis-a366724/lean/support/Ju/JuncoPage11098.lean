import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at11098 : job kept 11098 = true := by decide +kernel
theorem tested11098 : Done 11098 11099 := one at11098
theorem at11099 : job kept 11099 = true := by decide +kernel
theorem tested11099 : Done 11099 11100 := one at11099
theorem at11100 : job kept 11100 = true := by decide +kernel
theorem tested11100 : Done 11100 11101 := one at11100
theorem at11101 : job kept 11101 = true := by decide +kernel
theorem tested11101 : Done 11101 11102 := one at11101
theorem at11102 : batch kept 11102 2 = true := by decide +kernel
theorem tested11102 : Done 11102 11104 := lane at11102
theorem at11104p0 : part 11104 0 = true := by decide +kernel
theorem at11104p1 : part 11104 1 = true := by decide +kernel
theorem at11104p2 : part 11104 2 = true := by decide +kernel
theorem at11104p3 : part 11104 3 = true := by decide +kernel
theorem tested11104 : Done 11104 11105 := one (join at11104p0 at11104p1 at11104p2 at11104p3)
theorem at11105 : job kept 11105 = true := by decide +kernel
theorem tested11105 : Done 11105 11106 := one at11105
theorem at11106 : job kept 11106 = true := by decide +kernel
theorem tested11106 : Done 11106 11107 := one at11106
theorem at11107 : job kept 11107 = true := by decide +kernel
theorem tested11107 : Done 11107 11108 := one at11107
theorem at11108 : job kept 11108 = true := by decide +kernel
theorem tested11108 : Done 11108 11109 := one at11108
theorem at11109 : job kept 11109 = true := by decide +kernel
theorem tested11109 : Done 11109 11110 := one at11109
theorem at11110p0 : part 11110 0 = true := by decide +kernel
theorem at11110p1 : part 11110 1 = true := by decide +kernel
theorem at11110p2 : part 11110 2 = true := by decide +kernel
theorem at11110p3 : part 11110 3 = true := by decide +kernel
theorem tested11110 : Done 11110 11111 := one (join at11110p0 at11110p1 at11110p2 at11110p3)
theorem at11111 : job kept 11111 = true := by decide +kernel
theorem tested11111 : Done 11111 11112 := one at11111
theorem at11112 : job kept 11112 = true := by decide +kernel
theorem tested11112 : Done 11112 11113 := one at11112
theorem at11113p0 : part 11113 0 = true := by decide +kernel
theorem at11113p1 : part 11113 1 = true := by decide +kernel
theorem at11113p2 : part 11113 2 = true := by decide +kernel
theorem at11113p3 : part 11113 3 = true := by decide +kernel
theorem tested11113 : Done 11113 11114 := one (join at11113p0 at11113p1 at11113p2 at11113p3)
theorem at11114 : job kept 11114 = true := by decide +kernel
theorem tested11114 : Done 11114 11115 := one at11114
theorem at11115 : job kept 11115 = true := by decide +kernel
theorem tested11115 : Done 11115 11116 := one at11115
theorem at11116p0 : part 11116 0 = true := by decide +kernel
theorem at11116p1 : part 11116 1 = true := by decide +kernel
theorem at11116p2 : part 11116 2 = true := by decide +kernel
theorem at11116p3 : part 11116 3 = true := by decide +kernel
theorem tested11116 : Done 11116 11117 := one (join at11116p0 at11116p1 at11116p2 at11116p3)
theorem at11117 : job kept 11117 = true := by decide +kernel
theorem tested11117 : Done 11117 11118 := one at11117
theorem at11118 : job kept 11118 = true := by decide +kernel
theorem tested11118 : Done 11118 11119 := one at11118
theorem at11119 : job kept 11119 = true := by decide +kernel
theorem tested11119 : Done 11119 11120 := one at11119
theorem at11120 : job kept 11120 = true := by decide +kernel
theorem tested11120 : Done 11120 11121 := one at11120
theorem at11121p0 : part 11121 0 = true := by decide +kernel
theorem at11121p1 : part 11121 1 = true := by decide +kernel
theorem at11121p2 : part 11121 2 = true := by decide +kernel
theorem at11121p3 : part 11121 3 = true := by decide +kernel
theorem tested11121 : Done 11121 11122 := one (join at11121p0 at11121p1 at11121p2 at11121p3)
theorem at11122 : job kept 11122 = true := by decide +kernel
theorem tested11122 : Done 11122 11123 := one at11122
theorem at11123 : job kept 11123 = true := by decide +kernel
theorem tested11123 : Done 11123 11124 := one at11123
theorem at11124p0 : part 11124 0 = true := by decide +kernel
theorem at11124p1 : part 11124 1 = true := by decide +kernel
theorem at11124p2 : part 11124 2 = true := by decide +kernel
theorem at11124p3 : part 11124 3 = true := by decide +kernel
theorem tested11124 : Done 11124 11125 := one (join at11124p0 at11124p1 at11124p2 at11124p3)
theorem at11125 : job kept 11125 = true := by decide +kernel
theorem tested11125 : Done 11125 11126 := one at11125
theorem at11126 : batch kept 11126 2 = true := by decide +kernel
theorem tested11126 : Done 11126 11128 := lane at11126
theorem at11128 : job kept 11128 = true := by decide +kernel
theorem tested11128 : Done 11128 11129 := one at11128
theorem at11129 : job kept 11129 = true := by decide +kernel
theorem tested11129 : Done 11129 11130 := one at11129
theorem at11130 : job kept 11130 = true := by decide +kernel
theorem tested11130 : Done 11130 11131 := one at11130
theorem at11131 : job kept 11131 = true := by decide +kernel
theorem tested11131 : Done 11131 11132 := one at11131
theorem at11132 : batch kept 11132 2 = true := by decide +kernel
theorem tested11132 : Done 11132 11134 := lane at11132
theorem at11134p0 : part 11134 0 = true := by decide +kernel
theorem at11134p1 : part 11134 1 = true := by decide +kernel
theorem at11134p2 : part 11134 2 = true := by decide +kernel
theorem at11134p3 : part 11134 3 = true := by decide +kernel
theorem tested11134 : Done 11134 11135 := one (join at11134p0 at11134p1 at11134p2 at11134p3)
theorem at11135 : job kept 11135 = true := by decide +kernel
theorem tested11135 : Done 11135 11136 := one at11135
theorem at11136p0 : part 11136 0 = true := by decide +kernel
theorem at11136p1 : part 11136 1 = true := by decide +kernel
theorem at11136p2 : part 11136 2 = true := by decide +kernel
theorem at11136p3 : part 11136 3 = true := by decide +kernel
theorem tested11136 : Done 11136 11137 := one (join at11136p0 at11136p1 at11136p2 at11136p3)
theorem at11137p0 : part 11137 0 = true := by decide +kernel
theorem at11137p1 : part 11137 1 = true := by decide +kernel
theorem at11137p2 : part 11137 2 = true := by decide +kernel
theorem at11137p3 : part 11137 3 = true := by decide +kernel
theorem tested11137 : Done 11137 11138 := one (join at11137p0 at11137p1 at11137p2 at11137p3)
theorem at11138 : job kept 11138 = true := by decide +kernel
theorem tested11138 : Done 11138 11139 := one at11138
theorem at11139 : job kept 11139 = true := by decide +kernel
theorem tested11139 : Done 11139 11140 := one at11139
theorem at11140p0 : part 11140 0 = true := by decide +kernel
theorem at11140p1 : part 11140 1 = true := by decide +kernel
theorem at11140p2 : part 11140 2 = true := by decide +kernel
theorem at11140p3 : part 11140 3 = true := by decide +kernel
theorem tested11140 : Done 11140 11141 := one (join at11140p0 at11140p1 at11140p2 at11140p3)
theorem at11141 : batch kept 11141 2 = true := by decide +kernel
theorem tested11141 : Done 11141 11143 := lane at11141
theorem at11143 : job kept 11143 = true := by decide +kernel
theorem tested11143 : Done 11143 11144 := one at11143
theorem at11144 : job kept 11144 = true := by decide +kernel
theorem tested11144 : Done 11144 11145 := one at11144
theorem at11145p0 : part 11145 0 = true := by decide +kernel
theorem at11145p1 : part 11145 1 = true := by decide +kernel
theorem at11145p2 : part 11145 2 = true := by decide +kernel
theorem at11145p3 : part 11145 3 = true := by decide +kernel
theorem tested11145 : Done 11145 11146 := one (join at11145p0 at11145p1 at11145p2 at11145p3)
theorem at11146p0 : part 11146 0 = true := by decide +kernel
theorem at11146p1 : part 11146 1 = true := by decide +kernel
theorem at11146p2 : part 11146 2 = true := by decide +kernel
theorem at11146p3 : part 11146 3 = true := by decide +kernel
theorem tested11146 : Done 11146 11147 := one (join at11146p0 at11146p1 at11146p2 at11146p3)
theorem at11147 : job kept 11147 = true := by decide +kernel
theorem tested11147 : Done 11147 11148 := one at11147
theorem at11148 : job kept 11148 = true := by decide +kernel
theorem tested11148 : Done 11148 11149 := one at11148
theorem at11149 : job kept 11149 = true := by decide +kernel
theorem tested11149 : Done 11149 11150 := one at11149
theorem at11150 : job kept 11150 = true := by decide +kernel
theorem tested11150 : Done 11150 11151 := one at11150
theorem at11151 : job kept 11151 = true := by decide +kernel
theorem tested11151 : Done 11151 11152 := one at11151
theorem at11152p0 : part 11152 0 = true := by decide +kernel
theorem at11152p1 : part 11152 1 = true := by decide +kernel
theorem at11152p2 : part 11152 2 = true := by decide +kernel
theorem at11152p3 : part 11152 3 = true := by decide +kernel
theorem tested11152 : Done 11152 11153 := one (join at11152p0 at11152p1 at11152p2 at11152p3)
theorem at11153 : job kept 11153 = true := by decide +kernel
theorem tested11153 : Done 11153 11154 := one at11153
theorem at11154 : job kept 11154 = true := by decide +kernel
theorem tested11154 : Done 11154 11155 := one at11154
theorem at11155 : job kept 11155 = true := by decide +kernel
theorem tested11155 : Done 11155 11156 := one at11155
theorem at11156 : job kept 11156 = true := by decide +kernel
theorem tested11156 : Done 11156 11157 := one at11156
theorem at11157 : job kept 11157 = true := by decide +kernel
theorem tested11157 : Done 11157 11158 := one at11157
theorem at11158 : job kept 11158 = true := by decide +kernel
theorem tested11158 : Done 11158 11159 := one at11158
theorem at11159 : job kept 11159 = true := by decide +kernel
theorem tested11159 : Done 11159 11160 := one at11159
theorem at11160p0 : part 11160 0 = true := by decide +kernel
theorem at11160p1 : part 11160 1 = true := by decide +kernel
theorem at11160p2 : part 11160 2 = true := by decide +kernel
theorem at11160p3 : part 11160 3 = true := by decide +kernel
theorem tested11160 : Done 11160 11161 := one (join at11160p0 at11160p1 at11160p2 at11160p3)
theorem at11161p0 : part 11161 0 = true := by decide +kernel
theorem at11161p1 : part 11161 1 = true := by decide +kernel
theorem at11161p2 : part 11161 2 = true := by decide +kernel
theorem at11161p3 : part 11161 3 = true := by decide +kernel
theorem tested11161 : Done 11161 11162 := one (join at11161p0 at11161p1 at11161p2 at11161p3)
theorem at11162 : batch kept 11162 2 = true := by decide +kernel
theorem tested11162 : Done 11162 11164 := lane at11162
theorem at11164p0 : part 11164 0 = true := by decide +kernel
theorem at11164p1 : part 11164 1 = true := by decide +kernel
theorem at11164p2 : part 11164 2 = true := by decide +kernel
theorem at11164p3 : part 11164 3 = true := by decide +kernel
theorem tested11164 : Done 11164 11165 := one (join at11164p0 at11164p1 at11164p2 at11164p3)
theorem at11165 : job kept 11165 = true := by decide +kernel
theorem tested11165 : Done 11165 11166 := one at11165
theorem at11166p0 : part 11166 0 = true := by decide +kernel
theorem at11166p1 : part 11166 1 = true := by decide +kernel
theorem at11166p2 : part 11166 2 = true := by decide +kernel
theorem at11166p3 : part 11166 3 = true := by decide +kernel
theorem tested11166 : Done 11166 11167 := one (join at11166p0 at11166p1 at11166p2 at11166p3)
theorem at11167 : job kept 11167 = true := by decide +kernel
theorem tested11167 : Done 11167 11168 := one at11167
theorem at11168 : job kept 11168 = true := by decide +kernel
theorem tested11168 : Done 11168 11169 := one at11168
theorem at11169p0 : part 11169 0 = true := by decide +kernel
theorem at11169p1 : part 11169 1 = true := by decide +kernel
theorem at11169p2 : part 11169 2 = true := by decide +kernel
theorem at11169p3 : part 11169 3 = true := by decide +kernel
theorem tested11169 : Done 11169 11170 := one (join at11169p0 at11169p1 at11169p2 at11169p3)
theorem at11170 : job kept 11170 = true := by decide +kernel
theorem tested11170 : Done 11170 11171 := one at11170
theorem at11171 : job kept 11171 = true := by decide +kernel
theorem tested11171 : Done 11171 11172 := one at11171
theorem at11172 : job kept 11172 = true := by decide +kernel
theorem tested11172 : Done 11172 11173 := one at11172
theorem at11173 : job kept 11173 = true := by decide +kernel
theorem tested11173 : Done 11173 11174 := one at11173
theorem at11174 : job kept 11174 = true := by decide +kernel
theorem tested11174 : Done 11174 11175 := one at11174
theorem at11175 : job kept 11175 = true := by decide +kernel
theorem tested11175 : Done 11175 11176 := one at11175
theorem at11176p0 : part 11176 0 = true := by decide +kernel
theorem at11176p1 : part 11176 1 = true := by decide +kernel
theorem at11176p2 : part 11176 2 = true := by decide +kernel
theorem at11176p3 : part 11176 3 = true := by decide +kernel
theorem tested11176 : Done 11176 11177 := one (join at11176p0 at11176p1 at11176p2 at11176p3)
theorem at11177 : job kept 11177 = true := by decide +kernel
theorem tested11177 : Done 11177 11178 := one at11177
theorem at11178 : job kept 11178 = true := by decide +kernel
theorem tested11178 : Done 11178 11179 := one at11178
theorem at11179 : job kept 11179 = true := by decide +kernel
theorem tested11179 : Done 11179 11180 := one at11179
theorem at11180 : job kept 11180 = true := by decide +kernel
theorem tested11180 : Done 11180 11181 := one at11180
theorem at11181 : job kept 11181 = true := by decide +kernel
theorem tested11181 : Done 11181 11182 := one at11181
theorem at11182 : job kept 11182 = true := by decide +kernel
theorem tested11182 : Done 11182 11183 := one at11182
theorem at11183 : job kept 11183 = true := by decide +kernel
theorem tested11183 : Done 11183 11184 := one at11183
theorem at11184p0 : part 11184 0 = true := by decide +kernel
theorem at11184p1 : part 11184 1 = true := by decide +kernel
theorem at11184p2 : part 11184 2 = true := by decide +kernel
theorem at11184p3 : part 11184 3 = true := by decide +kernel
theorem tested11184 : Done 11184 11185 := one (join at11184p0 at11184p1 at11184p2 at11184p3)
theorem at11185p0 : part 11185 0 = true := by decide +kernel
theorem at11185p1 : part 11185 1 = true := by decide +kernel
theorem at11185p2 : part 11185 2 = true := by decide +kernel
theorem at11185p3 : part 11185 3 = true := by decide +kernel
theorem tested11185 : Done 11185 11186 := one (join at11185p0 at11185p1 at11185p2 at11185p3)
theorem at11186 : batch kept 11186 2 = true := by decide +kernel
theorem tested11186 : Done 11186 11188 := lane at11186
theorem at11188p0 : part 11188 0 = true := by decide +kernel
theorem at11188p1 : part 11188 1 = true := by decide +kernel
theorem at11188p2 : part 11188 2 = true := by decide +kernel
theorem at11188p3 : part 11188 3 = true := by decide +kernel
theorem tested11188 : Done 11188 11189 := one (join at11188p0 at11188p1 at11188p2 at11188p3)
theorem at11189 : job kept 11189 = true := by decide +kernel
theorem tested11189 : Done 11189 11190 := one at11189
theorem at11190 : job kept 11190 = true := by decide +kernel
theorem tested11190 : Done 11190 11191 := one at11190
theorem at11191 : job kept 11191 = true := by decide +kernel
theorem tested11191 : Done 11191 11192 := one at11191
theorem at11192 : job kept 11192 = true := by decide +kernel
theorem tested11192 : Done 11192 11193 := one at11192
theorem at11193 : job kept 11193 = true := by decide +kernel
theorem tested11193 : Done 11193 11194 := one at11193
theorem at11194p0 : part 11194 0 = true := by decide +kernel
theorem at11194p1 : part 11194 1 = true := by decide +kernel
theorem at11194p2 : part 11194 2 = true := by decide +kernel
theorem at11194p3 : part 11194 3 = true := by decide +kernel
theorem tested11194 : Done 11194 11195 := one (join at11194p0 at11194p1 at11194p2 at11194p3)
theorem at11195 : job kept 11195 = true := by decide +kernel
theorem tested11195 : Done 11195 11196 := one at11195
theorem at11196 : job kept 11196 = true := by decide +kernel
theorem tested11196 : Done 11196 11197 := one at11196
theorem at11197 : batch kept 11197 2 = true := by decide +kernel
theorem tested11197 : Done 11197 11199 := lane at11197
theorem at11199 : job kept 11199 = true := by decide +kernel
theorem tested11199 : Done 11199 11200 := one at11199
theorem at11200p0 : part 11200 0 = true := by decide +kernel
theorem at11200p1 : part 11200 1 = true := by decide +kernel
theorem at11200p2 : part 11200 2 = true := by decide +kernel
theorem at11200p3 : part 11200 3 = true := by decide +kernel
theorem tested11200 : Done 11200 11201 := one (join at11200p0 at11200p1 at11200p2 at11200p3)
theorem at11201 : job kept 11201 = true := by decide +kernel
theorem tested11201 : Done 11201 11202 := one at11201
theorem at11202 : job kept 11202 = true := by decide +kernel
theorem tested11202 : Done 11202 11203 := one at11202
theorem at11203 : job kept 11203 = true := by decide +kernel
theorem tested11203 : Done 11203 11204 := one at11203
theorem at11204 : job kept 11204 = true := by decide +kernel
theorem tested11204 : Done 11204 11205 := one at11204
theorem at11205 : job kept 11205 = true := by decide +kernel
theorem tested11205 : Done 11205 11206 := one at11205
theorem at11206p0 : part 11206 0 = true := by decide +kernel
theorem at11206p1 : part 11206 1 = true := by decide +kernel
theorem at11206p2 : part 11206 2 = true := by decide +kernel
theorem at11206p3 : part 11206 3 = true := by decide +kernel
theorem tested11206 : Done 11206 11207 := one (join at11206p0 at11206p1 at11206p2 at11206p3)
theorem at11207 : job kept 11207 = true := by decide +kernel
theorem tested11207 : Done 11207 11208 := one at11207
theorem at11208 : job kept 11208 = true := by decide +kernel
theorem tested11208 : Done 11208 11209 := one at11208
theorem at11209p0 : part 11209 0 = true := by decide +kernel
theorem at11209p1 : part 11209 1 = true := by decide +kernel
theorem at11209p2 : part 11209 2 = true := by decide +kernel
theorem at11209p3 : part 11209 3 = true := by decide +kernel
theorem tested11209 : Done 11209 11210 := one (join at11209p0 at11209p1 at11209p2 at11209p3)
theorem at11210 : job kept 11210 = true := by decide +kernel
theorem tested11210 : Done 11210 11211 := one at11210
theorem at11211 : job kept 11211 = true := by decide +kernel
theorem tested11211 : Done 11211 11212 := one at11211
theorem at11212 : job kept 11212 = true := by decide +kernel
theorem tested11212 : Done 11212 11213 := one at11212
theorem at11213 : job kept 11213 = true := by decide +kernel
theorem tested11213 : Done 11213 11214 := one at11213
theorem at11214 : job kept 11214 = true := by decide +kernel
theorem tested11214 : Done 11214 11215 := one at11214
theorem at11215 : job kept 11215 = true := by decide +kernel
theorem tested11215 : Done 11215 11216 := one at11215
theorem at11216 : job kept 11216 = true := by decide +kernel
theorem tested11216 : Done 11216 11217 := one at11216
theorem at11217 : job kept 11217 = true := by decide +kernel
theorem tested11217 : Done 11217 11218 := one at11217
theorem at11218 : job kept 11218 = true := by decide +kernel
theorem tested11218 : Done 11218 11219 := one at11218
theorem at11219 : job kept 11219 = true := by decide +kernel
theorem tested11219 : Done 11219 11220 := one at11219
theorem at11220p0 : part 11220 0 = true := by decide +kernel
theorem at11220p1 : part 11220 1 = true := by decide +kernel
theorem at11220p2 : part 11220 2 = true := by decide +kernel
theorem at11220p3 : part 11220 3 = true := by decide +kernel
theorem tested11220 : Done 11220 11221 := one (join at11220p0 at11220p1 at11220p2 at11220p3)
theorem at11221 : job kept 11221 = true := by decide +kernel
theorem tested11221 : Done 11221 11222 := one at11221
theorem at11222 : batch kept 11222 2 = true := by decide +kernel
theorem tested11222 : Done 11222 11224 := lane at11222
theorem at11224p0 : part 11224 0 = true := by decide +kernel
theorem at11224p1 : part 11224 1 = true := by decide +kernel
theorem at11224p2 : part 11224 2 = true := by decide +kernel
theorem at11224p3 : part 11224 3 = true := by decide +kernel
theorem tested11224 : Done 11224 11225 := one (join at11224p0 at11224p1 at11224p2 at11224p3)
theorem at11225 : job kept 11225 = true := by decide +kernel
theorem tested11225 : Done 11225 11226 := one at11225
theorem at11226 : job kept 11226 = true := by decide +kernel
theorem tested11226 : Done 11226 11227 := one at11226
theorem at11227 : job kept 11227 = true := by decide +kernel
theorem tested11227 : Done 11227 11228 := one at11227
theorem at11228 : job kept 11228 = true := by decide +kernel
theorem tested11228 : Done 11228 11229 := one at11228
theorem at11229 : job kept 11229 = true := by decide +kernel
theorem tested11229 : Done 11229 11230 := one at11229
theorem at11230p0 : part 11230 0 = true := by decide +kernel
theorem at11230p1 : part 11230 1 = true := by decide +kernel
theorem at11230p2 : part 11230 2 = true := by decide +kernel
theorem at11230p3 : part 11230 3 = true := by decide +kernel
theorem tested11230 : Done 11230 11231 := one (join at11230p0 at11230p1 at11230p2 at11230p3)
theorem at11231 : job kept 11231 = true := by decide +kernel
theorem tested11231 : Done 11231 11232 := one at11231
theorem at11232 : job kept 11232 = true := by decide +kernel
theorem tested11232 : Done 11232 11233 := one at11232
theorem at11233p0 : part 11233 0 = true := by decide +kernel
theorem at11233p1 : part 11233 1 = true := by decide +kernel
theorem at11233p2 : part 11233 2 = true := by decide +kernel
theorem at11233p3 : part 11233 3 = true := by decide +kernel
theorem tested11233 : Done 11233 11234 := one (join at11233p0 at11233p1 at11233p2 at11233p3)
theorem at11234 : job kept 11234 = true := by decide +kernel
theorem tested11234 : Done 11234 11235 := one at11234
theorem at11235 : job kept 11235 = true := by decide +kernel
theorem tested11235 : Done 11235 11236 := one at11235
theorem at11236p0 : part 11236 0 = true := by decide +kernel
theorem at11236p1 : part 11236 1 = true := by decide +kernel
theorem at11236p2 : part 11236 2 = true := by decide +kernel
theorem at11236p3 : part 11236 3 = true := by decide +kernel
theorem tested11236 : Done 11236 11237 := one (join at11236p0 at11236p1 at11236p2 at11236p3)
theorem at11237 : batch kept 11237 2 = true := by decide +kernel
theorem tested11237 : Done 11237 11239 := lane at11237
theorem at11239 : job kept 11239 = true := by decide +kernel
theorem tested11239 : Done 11239 11240 := one at11239
theorem at11240 : job kept 11240 = true := by decide +kernel
theorem tested11240 : Done 11240 11241 := one at11240
theorem at11241p0 : part 11241 0 = true := by decide +kernel
theorem at11241p1 : part 11241 1 = true := by decide +kernel
theorem at11241p2 : part 11241 2 = true := by decide +kernel
theorem at11241p3 : part 11241 3 = true := by decide +kernel
theorem tested11241 : Done 11241 11242 := one (join at11241p0 at11241p1 at11241p2 at11241p3)
theorem at11242 : job kept 11242 = true := by decide +kernel
theorem tested11242 : Done 11242 11243 := one at11242
theorem at11243 : job kept 11243 = true := by decide +kernel
theorem tested11243 : Done 11243 11244 := one at11243
theorem at11244p0 : part 11244 0 = true := by decide +kernel
theorem at11244p1 : part 11244 1 = true := by decide +kernel
theorem at11244p2 : part 11244 2 = true := by decide +kernel
theorem at11244p3 : part 11244 3 = true := by decide +kernel
theorem tested11244 : Done 11244 11245 := one (join at11244p0 at11244p1 at11244p2 at11244p3)
theorem at11245 : job kept 11245 = true := by decide +kernel
theorem tested11245 : Done 11245 11246 := one at11245
theorem at11246 : batch kept 11246 2 = true := by decide +kernel
theorem tested11246 : Done 11246 11248 := lane at11246
theorem at11248p0 : part 11248 0 = true := by decide +kernel
theorem at11248p1 : part 11248 1 = true := by decide +kernel
theorem at11248p2 : part 11248 2 = true := by decide +kernel
theorem at11248p3 : part 11248 3 = true := by decide +kernel
theorem tested11248 : Done 11248 11249 := one (join at11248p0 at11248p1 at11248p2 at11248p3)
theorem at11249 : job kept 11249 = true := by decide +kernel
theorem tested11249 : Done 11249 11250 := one at11249
theorem at11250 : job kept 11250 = true := by decide +kernel
theorem tested11250 : Done 11250 11251 := one at11250
theorem at11251 : job kept 11251 = true := by decide +kernel
theorem tested11251 : Done 11251 11252 := one at11251
theorem at11252 : batch kept 11252 2 = true := by decide +kernel
theorem tested11252 : Done 11252 11254 := lane at11252
theorem at11254p0 : part 11254 0 = true := by decide +kernel
theorem at11254p1 : part 11254 1 = true := by decide +kernel
theorem at11254p2 : part 11254 2 = true := by decide +kernel
theorem at11254p3 : part 11254 3 = true := by decide +kernel
theorem tested11254 : Done 11254 11255 := one (join at11254p0 at11254p1 at11254p2 at11254p3)
theorem at11255 : job kept 11255 = true := by decide +kernel
theorem tested11255 : Done 11255 11256 := one at11255
theorem at11256p0 : part 11256 0 = true := by decide +kernel
theorem at11256p1 : part 11256 1 = true := by decide +kernel
theorem at11256p2 : part 11256 2 = true := by decide +kernel
theorem at11256p3 : part 11256 3 = true := by decide +kernel
theorem tested11256 : Done 11256 11257 := one (join at11256p0 at11256p1 at11256p2 at11256p3)
theorem at11257p0 : part 11257 0 = true := by decide +kernel
theorem at11257p1 : part 11257 1 = true := by decide +kernel
theorem at11257p2 : part 11257 2 = true := by decide +kernel
theorem at11257p3 : part 11257 3 = true := by decide +kernel
theorem tested11257 : Done 11257 11258 := one (join at11257p0 at11257p1 at11257p2 at11257p3)
theorem at11258 : batch kept 11258 2 = true := by decide +kernel
theorem tested11258 : Done 11258 11260 := lane at11258
theorem at11260p0 : part 11260 0 = true := by decide +kernel
theorem at11260p1 : part 11260 1 = true := by decide +kernel
theorem at11260p2 : part 11260 2 = true := by decide +kernel
theorem at11260p3 : part 11260 3 = true := by decide +kernel
theorem tested11260 : Done 11260 11261 := one (join at11260p0 at11260p1 at11260p2 at11260p3)
theorem at11261 : job kept 11261 = true := by decide +kernel
theorem tested11261 : Done 11261 11262 := one at11261
theorem at11262 : job kept 11262 = true := by decide +kernel
theorem tested11262 : Done 11262 11263 := one at11262
theorem at11263 : job kept 11263 = true := by decide +kernel
theorem tested11263 : Done 11263 11264 := one at11263
theorem at11264 : job kept 11264 = true := by decide +kernel
theorem tested11264 : Done 11264 11265 := one at11264
theorem at11265p0 : part 11265 0 = true := by decide +kernel
theorem at11265p1 : part 11265 1 = true := by decide +kernel
theorem at11265p2 : part 11265 2 = true := by decide +kernel
theorem at11265p3 : part 11265 3 = true := by decide +kernel
theorem tested11265 : Done 11265 11266 := one (join at11265p0 at11265p1 at11265p2 at11265p3)

theorem page11098 : Done 11098 11266 :=
  (pair (pair (pair (pair (pair (pair (pair tested11098 tested11099) (pair tested11100 tested11101)) (pair (pair tested11102 tested11104) (pair tested11105 (pair tested11106 tested11107)))) (pair (pair (pair tested11108 tested11109) (pair tested11110 (pair tested11111 tested11112))) (pair (pair tested11113 tested11114) (pair tested11115 (pair tested11116 tested11117))))) (pair (pair (pair (pair tested11118 tested11119) (pair tested11120 (pair tested11121 tested11122))) (pair (pair tested11123 tested11124) (pair tested11125 (pair tested11126 tested11128)))) (pair (pair (pair tested11129 tested11130) (pair tested11131 (pair tested11132 tested11134))) (pair (pair tested11135 tested11136) (pair tested11137 (pair tested11138 tested11139)))))) (pair (pair (pair (pair (pair tested11140 tested11141) (pair tested11143 tested11144)) (pair (pair tested11145 tested11146) (pair tested11147 (pair tested11148 tested11149)))) (pair (pair (pair tested11150 tested11151) (pair tested11152 (pair tested11153 tested11154))) (pair (pair tested11155 tested11156) (pair tested11157 (pair tested11158 tested11159))))) (pair (pair (pair (pair tested11160 tested11161) (pair tested11162 (pair tested11164 tested11165))) (pair (pair tested11166 tested11167) (pair tested11168 (pair tested11169 tested11170)))) (pair (pair (pair tested11171 tested11172) (pair tested11173 (pair tested11174 tested11175))) (pair (pair tested11176 tested11177) (pair tested11178 (pair tested11179 tested11180))))))) (pair (pair (pair (pair (pair (pair tested11181 tested11182) (pair tested11183 tested11184)) (pair (pair tested11185 tested11186) (pair tested11188 (pair tested11189 tested11190)))) (pair (pair (pair tested11191 tested11192) (pair tested11193 (pair tested11194 tested11195))) (pair (pair tested11196 tested11197) (pair tested11199 (pair tested11200 tested11201))))) (pair (pair (pair (pair tested11202 tested11203) (pair tested11204 (pair tested11205 tested11206))) (pair (pair tested11207 tested11208) (pair tested11209 (pair tested11210 tested11211)))) (pair (pair (pair tested11212 tested11213) (pair tested11214 (pair tested11215 tested11216))) (pair (pair tested11217 tested11218) (pair tested11219 (pair tested11220 tested11221)))))) (pair (pair (pair (pair (pair tested11222 tested11224) (pair tested11225 tested11226)) (pair (pair tested11227 tested11228) (pair tested11229 (pair tested11230 tested11231)))) (pair (pair (pair tested11232 tested11233) (pair tested11234 (pair tested11235 tested11236))) (pair (pair tested11237 tested11239) (pair tested11240 (pair tested11241 tested11242))))) (pair (pair (pair (pair tested11243 tested11244) (pair tested11245 (pair tested11246 tested11248))) (pair (pair tested11249 tested11250) (pair tested11251 (pair tested11252 tested11254)))) (pair (pair (pair tested11255 tested11256) (pair tested11257 (pair tested11258 tested11260))) (pair (pair tested11261 tested11262) (pair tested11263 (pair tested11264 tested11265))))))))

end A366724.Junco
#print axioms A366724.Junco.page11098
