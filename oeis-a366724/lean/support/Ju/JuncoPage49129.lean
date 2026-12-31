import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at49129p0 : part 49129 0 = true := by decide +kernel
theorem at49129p1 : part 49129 1 = true := by decide +kernel
theorem at49129p2 : part 49129 2 = true := by decide +kernel
theorem at49129p3 : part 49129 3 = true := by decide +kernel
theorem tested49129 : Done 49129 49130 := one (join at49129p0 at49129p1 at49129p2 at49129p3)
theorem at49130 : batch kept 49130 2 = true := by decide +kernel
theorem tested49130 : Done 49130 49132 := lane at49130
theorem at49132p0 : part 49132 0 = true := by decide +kernel
theorem at49132p1 : part 49132 1 = true := by decide +kernel
theorem at49132p2 : part 49132 2 = true := by decide +kernel
theorem at49132p3 : part 49132 3 = true := by decide +kernel
theorem tested49132 : Done 49132 49133 := one (join at49132p0 at49132p1 at49132p2 at49132p3)
theorem at49133 : job kept 49133 = true := by decide +kernel
theorem tested49133 : Done 49133 49134 := one at49133
theorem at49134 : job kept 49134 = true := by decide +kernel
theorem tested49134 : Done 49134 49135 := one at49134
theorem at49135 : job kept 49135 = true := by decide +kernel
theorem tested49135 : Done 49135 49136 := one at49135
theorem at49136 : job kept 49136 = true := by decide +kernel
theorem tested49136 : Done 49136 49137 := one at49136
theorem at49137 : job kept 49137 = true := by decide +kernel
theorem tested49137 : Done 49137 49138 := one at49137
theorem at49138 : job kept 49138 = true := by decide +kernel
theorem tested49138 : Done 49138 49139 := one at49138
theorem at49139 : job kept 49139 = true := by decide +kernel
theorem tested49139 : Done 49139 49140 := one at49139
theorem at49140 : job kept 49140 = true := by decide +kernel
theorem tested49140 : Done 49140 49141 := one at49140
theorem at49141 : job kept 49141 = true := by decide +kernel
theorem tested49141 : Done 49141 49142 := one at49141
theorem at49142 : batch kept 49142 2 = true := by decide +kernel
theorem tested49142 : Done 49142 49144 := lane at49142
theorem at49144p0 : part 49144 0 = true := by decide +kernel
theorem at49144p1 : part 49144 1 = true := by decide +kernel
theorem at49144p2 : part 49144 2 = true := by decide +kernel
theorem at49144p3 : part 49144 3 = true := by decide +kernel
theorem tested49144 : Done 49144 49145 := one (join at49144p0 at49144p1 at49144p2 at49144p3)
theorem at49145 : job kept 49145 = true := by decide +kernel
theorem tested49145 : Done 49145 49146 := one at49145
theorem at49146p0 : part 49146 0 = true := by decide +kernel
theorem at49146p1 : part 49146 1 = true := by decide +kernel
theorem at49146p2 : part 49146 2 = true := by decide +kernel
theorem at49146p3 : part 49146 3 = true := by decide +kernel
theorem tested49146 : Done 49146 49147 := one (join at49146p0 at49146p1 at49146p2 at49146p3)
theorem at49147 : batch kept 49147 2 = true := by decide +kernel
theorem tested49147 : Done 49147 49149 := lane at49147
theorem at49149 : job kept 49149 = true := by decide +kernel
theorem tested49149 : Done 49149 49150 := one at49149
theorem at49150 : job kept 49150 = true := by decide +kernel
theorem tested49150 : Done 49150 49151 := one at49150
theorem at49151 : batch kept 49151 2 = true := by decide +kernel
theorem tested49151 : Done 49151 49153 := lane at49151
theorem at49153p0 : part 49153 0 = true := by decide +kernel
theorem at49153p1 : part 49153 1 = true := by decide +kernel
theorem at49153p2 : part 49153 2 = true := by decide +kernel
theorem at49153p3 : part 49153 3 = true := by decide +kernel
theorem tested49153 : Done 49153 49154 := one (join at49153p0 at49153p1 at49153p2 at49153p3)
theorem at49154 : job kept 49154 = true := by decide +kernel
theorem tested49154 : Done 49154 49155 := one at49154
theorem at49155 : job kept 49155 = true := by decide +kernel
theorem tested49155 : Done 49155 49156 := one at49155
theorem at49156p0 : part 49156 0 = true := by decide +kernel
theorem at49156p1 : part 49156 1 = true := by decide +kernel
theorem at49156p2 : part 49156 2 = true := by decide +kernel
theorem at49156p3 : part 49156 3 = true := by decide +kernel
theorem tested49156 : Done 49156 49157 := one (join at49156p0 at49156p1 at49156p2 at49156p3)
theorem at49157 : batch kept 49157 2 = true := by decide +kernel
theorem tested49157 : Done 49157 49159 := lane at49157
theorem at49159 : job kept 49159 = true := by decide +kernel
theorem tested49159 : Done 49159 49160 := one at49159
theorem at49160 : job kept 49160 = true := by decide +kernel
theorem tested49160 : Done 49160 49161 := one at49160
theorem at49161 : job kept 49161 = true := by decide +kernel
theorem tested49161 : Done 49161 49162 := one at49161
theorem at49162 : job kept 49162 = true := by decide +kernel
theorem tested49162 : Done 49162 49163 := one at49162
theorem at49163 : job kept 49163 = true := by decide +kernel
theorem tested49163 : Done 49163 49164 := one at49163
theorem at49164 : job kept 49164 = true := by decide +kernel
theorem tested49164 : Done 49164 49165 := one at49164
theorem at49165 : job kept 49165 = true := by decide +kernel
theorem tested49165 : Done 49165 49166 := one at49165
theorem at49166 : batch kept 49166 2 = true := by decide +kernel
theorem tested49166 : Done 49166 49168 := lane at49166
theorem at49168 : job kept 49168 = true := by decide +kernel
theorem tested49168 : Done 49168 49169 := one at49168
theorem at49169 : job kept 49169 = true := by decide +kernel
theorem tested49169 : Done 49169 49170 := one at49169
theorem at49170 : job kept 49170 = true := by decide +kernel
theorem tested49170 : Done 49170 49171 := one at49170
theorem at49171 : job kept 49171 = true := by decide +kernel
theorem tested49171 : Done 49171 49172 := one at49171
theorem at49172 : batch kept 49172 2 = true := by decide +kernel
theorem tested49172 : Done 49172 49174 := lane at49172
theorem at49174p0 : part 49174 0 = true := by decide +kernel
theorem at49174p1 : part 49174 1 = true := by decide +kernel
theorem at49174p2 : part 49174 2 = true := by decide +kernel
theorem at49174p3 : part 49174 3 = true := by decide +kernel
theorem tested49174 : Done 49174 49175 := one (join at49174p0 at49174p1 at49174p2 at49174p3)
theorem at49175 : job kept 49175 = true := by decide +kernel
theorem tested49175 : Done 49175 49176 := one at49175
theorem at49176p0 : part 49176 0 = true := by decide +kernel
theorem at49176p1 : part 49176 1 = true := by decide +kernel
theorem at49176p2 : part 49176 2 = true := by decide +kernel
theorem at49176p3 : part 49176 3 = true := by decide +kernel
theorem tested49176 : Done 49176 49177 := one (join at49176p0 at49176p1 at49176p2 at49176p3)
theorem at49177p0 : part 49177 0 = true := by decide +kernel
theorem at49177p1 : part 49177 1 = true := by decide +kernel
theorem at49177p2 : part 49177 2 = true := by decide +kernel
theorem at49177p3 : part 49177 3 = true := by decide +kernel
theorem tested49177 : Done 49177 49178 := one (join at49177p0 at49177p1 at49177p2 at49177p3)
theorem at49178 : batch kept 49178 2 = true := by decide +kernel
theorem tested49178 : Done 49178 49180 := lane at49178
theorem at49180p0 : part 49180 0 = true := by decide +kernel
theorem at49180p1 : part 49180 1 = true := by decide +kernel
theorem at49180p2 : part 49180 2 = true := by decide +kernel
theorem at49180p3 : part 49180 3 = true := by decide +kernel
theorem tested49180 : Done 49180 49181 := one (join at49180p0 at49180p1 at49180p2 at49180p3)
theorem at49181 : batch kept 49181 2 = true := by decide +kernel
theorem tested49181 : Done 49181 49183 := lane at49181
theorem at49183 : job kept 49183 = true := by decide +kernel
theorem tested49183 : Done 49183 49184 := one at49183
theorem at49184 : job kept 49184 = true := by decide +kernel
theorem tested49184 : Done 49184 49185 := one at49184
theorem at49185 : job kept 49185 = true := by decide +kernel
theorem tested49185 : Done 49185 49186 := one at49185
theorem at49186 : job kept 49186 = true := by decide +kernel
theorem tested49186 : Done 49186 49187 := one at49186
theorem at49187 : job kept 49187 = true := by decide +kernel
theorem tested49187 : Done 49187 49188 := one at49187
theorem at49188 : job kept 49188 = true := by decide +kernel
theorem tested49188 : Done 49188 49189 := one at49188
theorem at49189 : job kept 49189 = true := by decide +kernel
theorem tested49189 : Done 49189 49190 := one at49189
theorem at49190 : job kept 49190 = true := by decide +kernel
theorem tested49190 : Done 49190 49191 := one at49190
theorem at49191 : job kept 49191 = true := by decide +kernel
theorem tested49191 : Done 49191 49192 := one at49191
theorem at49192 : job kept 49192 = true := by decide +kernel
theorem tested49192 : Done 49192 49193 := one at49192
theorem at49193 : job kept 49193 = true := by decide +kernel
theorem tested49193 : Done 49193 49194 := one at49193
theorem at49194 : job kept 49194 = true := by decide +kernel
theorem tested49194 : Done 49194 49195 := one at49194
theorem at49195 : job kept 49195 = true := by decide +kernel
theorem tested49195 : Done 49195 49196 := one at49195
theorem at49196 : batch kept 49196 2 = true := by decide +kernel
theorem tested49196 : Done 49196 49198 := lane at49196
theorem at49198 : job kept 49198 = true := by decide +kernel
theorem tested49198 : Done 49198 49199 := one at49198
theorem at49199 : job kept 49199 = true := by decide +kernel
theorem tested49199 : Done 49199 49200 := one at49199
theorem at49200 : job kept 49200 = true := by decide +kernel
theorem tested49200 : Done 49200 49201 := one at49200
theorem at49201p0 : part 49201 0 = true := by decide +kernel
theorem at49201p1 : part 49201 1 = true := by decide +kernel
theorem at49201p2 : part 49201 2 = true := by decide +kernel
theorem at49201p3 : part 49201 3 = true := by decide +kernel
theorem tested49201 : Done 49201 49202 := one (join at49201p0 at49201p1 at49201p2 at49201p3)
theorem at49202 : batch kept 49202 2 = true := by decide +kernel
theorem tested49202 : Done 49202 49204 := lane at49202
theorem at49204p0 : part 49204 0 = true := by decide +kernel
theorem at49204p1 : part 49204 1 = true := by decide +kernel
theorem at49204p2 : part 49204 2 = true := by decide +kernel
theorem at49204p3 : part 49204 3 = true := by decide +kernel
theorem tested49204 : Done 49204 49205 := one (join at49204p0 at49204p1 at49204p2 at49204p3)
theorem at49205 : job kept 49205 = true := by decide +kernel
theorem tested49205 : Done 49205 49206 := one at49205
theorem at49206 : job kept 49206 = true := by decide +kernel
theorem tested49206 : Done 49206 49207 := one at49206
theorem at49207 : batch kept 49207 2 = true := by decide +kernel
theorem tested49207 : Done 49207 49209 := lane at49207
theorem at49209p0 : part 49209 0 = true := by decide +kernel
theorem at49209p1 : part 49209 1 = true := by decide +kernel
theorem at49209p2 : part 49209 2 = true := by decide +kernel
theorem at49209p3 : part 49209 3 = true := by decide +kernel
theorem tested49209 : Done 49209 49210 := one (join at49209p0 at49209p1 at49209p2 at49209p3)
theorem at49210 : job kept 49210 = true := by decide +kernel
theorem tested49210 : Done 49210 49211 := one at49210
theorem at49211 : job kept 49211 = true := by decide +kernel
theorem tested49211 : Done 49211 49212 := one at49211
theorem at49212 : job kept 49212 = true := by decide +kernel
theorem tested49212 : Done 49212 49213 := one at49212
theorem at49213 : batch kept 49213 2 = true := by decide +kernel
theorem tested49213 : Done 49213 49215 := lane at49213
theorem at49215 : job kept 49215 = true := by decide +kernel
theorem tested49215 : Done 49215 49216 := one at49215
theorem at49216p0 : part 49216 0 = true := by decide +kernel
theorem at49216p1 : part 49216 1 = true := by decide +kernel
theorem at49216p2 : part 49216 2 = true := by decide +kernel
theorem at49216p3 : part 49216 3 = true := by decide +kernel
theorem tested49216 : Done 49216 49217 := one (join at49216p0 at49216p1 at49216p2 at49216p3)
theorem at49217 : job kept 49217 = true := by decide +kernel
theorem tested49217 : Done 49217 49218 := one at49217
theorem at49218 : job kept 49218 = true := by decide +kernel
theorem tested49218 : Done 49218 49219 := one at49218
theorem at49219 : job kept 49219 = true := by decide +kernel
theorem tested49219 : Done 49219 49220 := one at49219
theorem at49220 : batch kept 49220 2 = true := by decide +kernel
theorem tested49220 : Done 49220 49222 := lane at49220
theorem at49222 : job kept 49222 = true := by decide +kernel
theorem tested49222 : Done 49222 49223 := one at49222
theorem at49223 : job kept 49223 = true := by decide +kernel
theorem tested49223 : Done 49223 49224 := one at49223
theorem at49224 : job kept 49224 = true := by decide +kernel
theorem tested49224 : Done 49224 49225 := one at49224
theorem at49225p0 : part 49225 0 = true := by decide +kernel
theorem at49225p1 : part 49225 1 = true := by decide +kernel
theorem at49225p2 : part 49225 2 = true := by decide +kernel
theorem at49225p3 : part 49225 3 = true := by decide +kernel
theorem tested49225 : Done 49225 49226 := one (join at49225p0 at49225p1 at49225p2 at49225p3)
theorem at49226 : batch kept 49226 2 = true := by decide +kernel
theorem tested49226 : Done 49226 49228 := lane at49226
theorem at49228 : job kept 49228 = true := by decide +kernel
theorem tested49228 : Done 49228 49229 := one at49228
theorem at49229 : job kept 49229 = true := by decide +kernel
theorem tested49229 : Done 49229 49230 := one at49229
theorem at49230 : job kept 49230 = true := by decide +kernel
theorem tested49230 : Done 49230 49231 := one at49230
theorem at49231 : job kept 49231 = true := by decide +kernel
theorem tested49231 : Done 49231 49232 := one at49231
theorem at49232 : job kept 49232 = true := by decide +kernel
theorem tested49232 : Done 49232 49233 := one at49232
theorem at49233 : job kept 49233 = true := by decide +kernel
theorem tested49233 : Done 49233 49234 := one at49233
theorem at49234 : job kept 49234 = true := by decide +kernel
theorem tested49234 : Done 49234 49235 := one at49234
theorem at49235 : job kept 49235 = true := by decide +kernel
theorem tested49235 : Done 49235 49236 := one at49235
theorem at49236p0 : part 49236 0 = true := by decide +kernel
theorem at49236p1 : part 49236 1 = true := by decide +kernel
theorem at49236p2 : part 49236 2 = true := by decide +kernel
theorem at49236p3 : part 49236 3 = true := by decide +kernel
theorem tested49236 : Done 49236 49237 := one (join at49236p0 at49236p1 at49236p2 at49236p3)
theorem at49237 : batch kept 49237 2 = true := by decide +kernel
theorem tested49237 : Done 49237 49239 := lane at49237
theorem at49239 : job kept 49239 = true := by decide +kernel
theorem tested49239 : Done 49239 49240 := one at49239
theorem at49240p0 : part 49240 0 = true := by decide +kernel
theorem at49240p1 : part 49240 1 = true := by decide +kernel
theorem at49240p2 : part 49240 2 = true := by decide +kernel
theorem at49240p3 : part 49240 3 = true := by decide +kernel
theorem tested49240 : Done 49240 49241 := one (join at49240p0 at49240p1 at49240p2 at49240p3)
theorem at49241 : job kept 49241 = true := by decide +kernel
theorem tested49241 : Done 49241 49242 := one at49241
theorem at49242 : batch kept 49242 2 = true := by decide +kernel
theorem tested49242 : Done 49242 49244 := lane at49242
theorem at49244 : job kept 49244 = true := by decide +kernel
theorem tested49244 : Done 49244 49245 := one at49244
theorem at49245 : job kept 49245 = true := by decide +kernel
theorem tested49245 : Done 49245 49246 := one at49245
theorem at49246p0 : part 49246 0 = true := by decide +kernel
theorem at49246p1 : part 49246 1 = true := by decide +kernel
theorem at49246p2 : part 49246 2 = true := by decide +kernel
theorem at49246p3 : part 49246 3 = true := by decide +kernel
theorem tested49246 : Done 49246 49247 := one (join at49246p0 at49246p1 at49246p2 at49246p3)
theorem at49247 : batch kept 49247 2 = true := by decide +kernel
theorem tested49247 : Done 49247 49249 := lane at49247
theorem at49249p0 : part 49249 0 = true := by decide +kernel
theorem at49249p1 : part 49249 1 = true := by decide +kernel
theorem at49249p2 : part 49249 2 = true := by decide +kernel
theorem at49249p3 : part 49249 3 = true := by decide +kernel
theorem tested49249 : Done 49249 49250 := one (join at49249p0 at49249p1 at49249p2 at49249p3)
theorem at49250 : job kept 49250 = true := by decide +kernel
theorem tested49250 : Done 49250 49251 := one at49250
theorem at49251 : job kept 49251 = true := by decide +kernel
theorem tested49251 : Done 49251 49252 := one at49251
theorem at49252 : job kept 49252 = true := by decide +kernel
theorem tested49252 : Done 49252 49253 := one at49252
theorem at49253 : job kept 49253 = true := by decide +kernel
theorem tested49253 : Done 49253 49254 := one at49253
theorem at49254p0 : part 49254 0 = true := by decide +kernel
theorem at49254p1 : part 49254 1 = true := by decide +kernel
theorem at49254p2 : part 49254 2 = true := by decide +kernel
theorem at49254p3 : part 49254 3 = true := by decide +kernel
theorem tested49254 : Done 49254 49255 := one (join at49254p0 at49254p1 at49254p2 at49254p3)
theorem at49255 : job kept 49255 = true := by decide +kernel
theorem tested49255 : Done 49255 49256 := one at49255
theorem at49256 : job kept 49256 = true := by decide +kernel
theorem tested49256 : Done 49256 49257 := one at49256
theorem at49257 : job kept 49257 = true := by decide +kernel
theorem tested49257 : Done 49257 49258 := one at49257
theorem at49258 : job kept 49258 = true := by decide +kernel
theorem tested49258 : Done 49258 49259 := one at49258
theorem at49259 : job kept 49259 = true := by decide +kernel
theorem tested49259 : Done 49259 49260 := one at49259
theorem at49260 : job kept 49260 = true := by decide +kernel
theorem tested49260 : Done 49260 49261 := one at49260
theorem at49261 : job kept 49261 = true := by decide +kernel
theorem tested49261 : Done 49261 49262 := one at49261
theorem at49262 : batch kept 49262 2 = true := by decide +kernel
theorem tested49262 : Done 49262 49264 := lane at49262
theorem at49264p0 : part 49264 0 = true := by decide +kernel
theorem at49264p1 : part 49264 1 = true := by decide +kernel
theorem at49264p2 : part 49264 2 = true := by decide +kernel
theorem at49264p3 : part 49264 3 = true := by decide +kernel
theorem tested49264 : Done 49264 49265 := one (join at49264p0 at49264p1 at49264p2 at49264p3)
theorem at49265 : job kept 49265 = true := by decide +kernel
theorem tested49265 : Done 49265 49266 := one at49265
theorem at49266 : job kept 49266 = true := by decide +kernel
theorem tested49266 : Done 49266 49267 := one at49266
theorem at49267 : job kept 49267 = true := by decide +kernel
theorem tested49267 : Done 49267 49268 := one at49267
theorem at49268 : batch kept 49268 2 = true := by decide +kernel
theorem tested49268 : Done 49268 49270 := lane at49268
theorem at49270 : job kept 49270 = true := by decide +kernel
theorem tested49270 : Done 49270 49271 := one at49270
theorem at49271 : job kept 49271 = true := by decide +kernel
theorem tested49271 : Done 49271 49272 := one at49271
theorem at49272 : job kept 49272 = true := by decide +kernel
theorem tested49272 : Done 49272 49273 := one at49272
theorem at49273 : job kept 49273 = true := by decide +kernel
theorem tested49273 : Done 49273 49274 := one at49273
theorem at49274 : job kept 49274 = true := by decide +kernel
theorem tested49274 : Done 49274 49275 := one at49274
theorem at49275 : job kept 49275 = true := by decide +kernel
theorem tested49275 : Done 49275 49276 := one at49275
theorem at49276p0 : part 49276 0 = true := by decide +kernel
theorem at49276p1 : part 49276 1 = true := by decide +kernel
theorem at49276p2 : part 49276 2 = true := by decide +kernel
theorem at49276p3 : part 49276 3 = true := by decide +kernel
theorem tested49276 : Done 49276 49277 := one (join at49276p0 at49276p1 at49276p2 at49276p3)
theorem at49277 : batch kept 49277 2 = true := by decide +kernel
theorem tested49277 : Done 49277 49279 := lane at49277
theorem at49279 : job kept 49279 = true := by decide +kernel
theorem tested49279 : Done 49279 49280 := one at49279
theorem at49280 : job kept 49280 = true := by decide +kernel
theorem tested49280 : Done 49280 49281 := one at49280
theorem at49281p0 : part 49281 0 = true := by decide +kernel
theorem at49281p1 : part 49281 1 = true := by decide +kernel
theorem at49281p2 : part 49281 2 = true := by decide +kernel
theorem at49281p3 : part 49281 3 = true := by decide +kernel
theorem tested49281 : Done 49281 49282 := one (join at49281p0 at49281p1 at49281p2 at49281p3)
theorem at49282 : job kept 49282 = true := by decide +kernel
theorem tested49282 : Done 49282 49283 := one at49282
theorem at49283 : job kept 49283 = true := by decide +kernel
theorem tested49283 : Done 49283 49284 := one at49283
theorem at49284 : job kept 49284 = true := by decide +kernel
theorem tested49284 : Done 49284 49285 := one at49284
theorem at49285 : job kept 49285 = true := by decide +kernel
theorem tested49285 : Done 49285 49286 := one at49285
theorem at49286 : batch kept 49286 2 = true := by decide +kernel
theorem tested49286 : Done 49286 49288 := lane at49286
theorem at49288p0 : part 49288 0 = true := by decide +kernel
theorem at49288p1 : part 49288 1 = true := by decide +kernel
theorem at49288p2 : part 49288 2 = true := by decide +kernel
theorem at49288p3 : part 49288 3 = true := by decide +kernel
theorem tested49288 : Done 49288 49289 := one (join at49288p0 at49288p1 at49288p2 at49288p3)
theorem at49289 : job kept 49289 = true := by decide +kernel
theorem tested49289 : Done 49289 49290 := one at49289
theorem at49290 : job kept 49290 = true := by decide +kernel
theorem tested49290 : Done 49290 49291 := one at49290
theorem at49291 : job kept 49291 = true := by decide +kernel
theorem tested49291 : Done 49291 49292 := one at49291
theorem at49292 : batch kept 49292 2 = true := by decide +kernel
theorem tested49292 : Done 49292 49294 := lane at49292
theorem at49294 : job kept 49294 = true := by decide +kernel
theorem tested49294 : Done 49294 49295 := one at49294
theorem at49295 : job kept 49295 = true := by decide +kernel
theorem tested49295 : Done 49295 49296 := one at49295
theorem at49296p0 : part 49296 0 = true := by decide +kernel
theorem at49296p1 : part 49296 1 = true := by decide +kernel
theorem at49296p2 : part 49296 2 = true := by decide +kernel
theorem at49296p3 : part 49296 3 = true := by decide +kernel
theorem tested49296 : Done 49296 49297 := one (join at49296p0 at49296p1 at49296p2 at49296p3)
theorem at49297 : job kept 49297 = true := by decide +kernel
theorem tested49297 : Done 49297 49298 := one at49297
theorem at49298 : batch kept 49298 2 = true := by decide +kernel
theorem tested49298 : Done 49298 49300 := lane at49298
theorem at49300p0 : part 49300 0 = true := by decide +kernel
theorem at49300p1 : part 49300 1 = true := by decide +kernel
theorem at49300p2 : part 49300 2 = true := by decide +kernel
theorem at49300p3 : part 49300 3 = true := by decide +kernel
theorem tested49300 : Done 49300 49301 := one (join at49300p0 at49300p1 at49300p2 at49300p3)
theorem at49301 : batch kept 49301 2 = true := by decide +kernel
theorem tested49301 : Done 49301 49303 := lane at49301
theorem at49303 : job kept 49303 = true := by decide +kernel
theorem tested49303 : Done 49303 49304 := one at49303
theorem at49304 : job kept 49304 = true := by decide +kernel
theorem tested49304 : Done 49304 49305 := one at49304
theorem at49305 : job kept 49305 = true := by decide +kernel
theorem tested49305 : Done 49305 49306 := one at49305
theorem at49306 : job kept 49306 = true := by decide +kernel
theorem tested49306 : Done 49306 49307 := one at49306
theorem at49307 : job kept 49307 = true := by decide +kernel
theorem tested49307 : Done 49307 49308 := one at49307
theorem at49308 : job kept 49308 = true := by decide +kernel
theorem tested49308 : Done 49308 49309 := one at49308
theorem at49309 : job kept 49309 = true := by decide +kernel
theorem tested49309 : Done 49309 49310 := one at49309
theorem at49310 : batch kept 49310 2 = true := by decide +kernel
theorem tested49310 : Done 49310 49312 := lane at49310
theorem at49312 : job kept 49312 = true := by decide +kernel
theorem tested49312 : Done 49312 49313 := one at49312
theorem at49313 : job kept 49313 = true := by decide +kernel
theorem tested49313 : Done 49313 49314 := one at49313
theorem at49314 : job kept 49314 = true := by decide +kernel
theorem tested49314 : Done 49314 49315 := one at49314
theorem at49315 : job kept 49315 = true := by decide +kernel
theorem tested49315 : Done 49315 49316 := one at49315
theorem at49316 : job kept 49316 = true := by decide +kernel
theorem tested49316 : Done 49316 49317 := one at49316
theorem at49317 : job kept 49317 = true := by decide +kernel
theorem tested49317 : Done 49317 49318 := one at49317
theorem at49318 : job kept 49318 = true := by decide +kernel
theorem tested49318 : Done 49318 49319 := one at49318
theorem at49319 : job kept 49319 = true := by decide +kernel
theorem tested49319 : Done 49319 49320 := one at49319
theorem at49320 : job kept 49320 = true := by decide +kernel
theorem tested49320 : Done 49320 49321 := one at49320
theorem at49321p0 : part 49321 0 = true := by decide +kernel
theorem at49321p1 : part 49321 1 = true := by decide +kernel
theorem at49321p2 : part 49321 2 = true := by decide +kernel
theorem at49321p3 : part 49321 3 = true := by decide +kernel
theorem tested49321 : Done 49321 49322 := one (join at49321p0 at49321p1 at49321p2 at49321p3)
theorem at49322 : batch kept 49322 2 = true := by decide +kernel
theorem tested49322 : Done 49322 49324 := lane at49322
theorem at49324p0 : part 49324 0 = true := by decide +kernel
theorem at49324p1 : part 49324 1 = true := by decide +kernel
theorem at49324p2 : part 49324 2 = true := by decide +kernel
theorem at49324p3 : part 49324 3 = true := by decide +kernel
theorem tested49324 : Done 49324 49325 := one (join at49324p0 at49324p1 at49324p2 at49324p3)
theorem at49325 : job kept 49325 = true := by decide +kernel
theorem tested49325 : Done 49325 49326 := one at49325
theorem at49326 : job kept 49326 = true := by decide +kernel
theorem tested49326 : Done 49326 49327 := one at49326
theorem at49327 : batch kept 49327 2 = true := by decide +kernel
theorem tested49327 : Done 49327 49329 := lane at49327
theorem at49329 : job kept 49329 = true := by decide +kernel
theorem tested49329 : Done 49329 49330 := one at49329
theorem at49330p0 : part 49330 0 = true := by decide +kernel
theorem at49330p1 : part 49330 1 = true := by decide +kernel
theorem at49330p2 : part 49330 2 = true := by decide +kernel
theorem at49330p3 : part 49330 3 = true := by decide +kernel
theorem tested49330 : Done 49330 49331 := one (join at49330p0 at49330p1 at49330p2 at49330p3)
theorem at49331 : job kept 49331 = true := by decide +kernel
theorem tested49331 : Done 49331 49332 := one at49331
theorem at49332 : job kept 49332 = true := by decide +kernel
theorem tested49332 : Done 49332 49333 := one at49332
theorem at49333 : batch kept 49333 2 = true := by decide +kernel
theorem tested49333 : Done 49333 49335 := lane at49333
theorem at49335 : job kept 49335 = true := by decide +kernel
theorem tested49335 : Done 49335 49336 := one at49335
theorem at49336p0 : part 49336 0 = true := by decide +kernel
theorem at49336p1 : part 49336 1 = true := by decide +kernel
theorem at49336p2 : part 49336 2 = true := by decide +kernel
theorem at49336p3 : part 49336 3 = true := by decide +kernel
theorem tested49336 : Done 49336 49337 := one (join at49336p0 at49336p1 at49336p2 at49336p3)
theorem at49337 : job kept 49337 = true := by decide +kernel
theorem tested49337 : Done 49337 49338 := one at49337
theorem at49338 : job kept 49338 = true := by decide +kernel
theorem tested49338 : Done 49338 49339 := one at49338
theorem at49339 : job kept 49339 = true := by decide +kernel
theorem tested49339 : Done 49339 49340 := one at49339
theorem at49340 : batch kept 49340 2 = true := by decide +kernel
theorem tested49340 : Done 49340 49342 := lane at49340
theorem at49342 : job kept 49342 = true := by decide +kernel
theorem tested49342 : Done 49342 49343 := one at49342
theorem at49343 : job kept 49343 = true := by decide +kernel
theorem tested49343 : Done 49343 49344 := one at49343
theorem at49344p0 : part 49344 0 = true := by decide +kernel
theorem at49344p1 : part 49344 1 = true := by decide +kernel
theorem at49344p2 : part 49344 2 = true := by decide +kernel
theorem at49344p3 : part 49344 3 = true := by decide +kernel
theorem tested49344 : Done 49344 49345 := one (join at49344p0 at49344p1 at49344p2 at49344p3)
theorem at49345p0 : part 49345 0 = true := by decide +kernel
theorem at49345p1 : part 49345 1 = true := by decide +kernel
theorem at49345p2 : part 49345 2 = true := by decide +kernel
theorem at49345p3 : part 49345 3 = true := by decide +kernel
theorem tested49345 : Done 49345 49346 := one (join at49345p0 at49345p1 at49345p2 at49345p3)

theorem page49129 : Done 49129 49346 :=
  (pair (pair (pair (pair (pair (pair (pair tested49129 tested49130) (pair tested49132 (pair tested49133 tested49134))) (pair (pair tested49135 (pair tested49136 tested49137)) (pair tested49138 (pair tested49139 tested49140)))) (pair (pair (pair tested49141 (pair tested49142 tested49144)) (pair tested49145 (pair tested49146 tested49147))) (pair (pair tested49149 (pair tested49150 tested49151)) (pair tested49153 (pair tested49154 tested49155))))) (pair (pair (pair (pair tested49156 tested49157) (pair tested49159 (pair tested49160 tested49161))) (pair (pair tested49162 (pair tested49163 tested49164)) (pair tested49165 (pair tested49166 tested49168)))) (pair (pair (pair tested49169 (pair tested49170 tested49171)) (pair tested49172 (pair tested49174 tested49175))) (pair (pair tested49176 (pair tested49177 tested49178)) (pair tested49180 (pair tested49181 tested49183)))))) (pair (pair (pair (pair (pair tested49184 tested49185) (pair tested49186 (pair tested49187 tested49188))) (pair (pair tested49189 (pair tested49190 tested49191)) (pair tested49192 (pair tested49193 tested49194)))) (pair (pair (pair tested49195 (pair tested49196 tested49198)) (pair tested49199 (pair tested49200 tested49201))) (pair (pair tested49202 (pair tested49204 tested49205)) (pair tested49206 (pair tested49207 tested49209))))) (pair (pair (pair (pair tested49210 (pair tested49211 tested49212)) (pair tested49213 (pair tested49215 tested49216))) (pair (pair tested49217 (pair tested49218 tested49219)) (pair tested49220 (pair tested49222 tested49223)))) (pair (pair (pair tested49224 (pair tested49225 tested49226)) (pair tested49228 (pair tested49229 tested49230))) (pair (pair tested49231 (pair tested49232 tested49233)) (pair tested49234 (pair tested49235 tested49236))))))) (pair (pair (pair (pair (pair (pair tested49237 tested49239) (pair tested49240 (pair tested49241 tested49242))) (pair (pair tested49244 (pair tested49245 tested49246)) (pair tested49247 (pair tested49249 tested49250)))) (pair (pair (pair tested49251 (pair tested49252 tested49253)) (pair tested49254 (pair tested49255 tested49256))) (pair (pair tested49257 (pair tested49258 tested49259)) (pair tested49260 (pair tested49261 tested49262))))) (pair (pair (pair (pair tested49264 (pair tested49265 tested49266)) (pair tested49267 (pair tested49268 tested49270))) (pair (pair tested49271 (pair tested49272 tested49273)) (pair tested49274 (pair tested49275 tested49276)))) (pair (pair (pair tested49277 (pair tested49279 tested49280)) (pair tested49281 (pair tested49282 tested49283))) (pair (pair tested49284 (pair tested49285 tested49286)) (pair tested49288 (pair tested49289 tested49290)))))) (pair (pair (pair (pair (pair tested49291 tested49292) (pair tested49294 (pair tested49295 tested49296))) (pair (pair tested49297 (pair tested49298 tested49300)) (pair tested49301 (pair tested49303 tested49304)))) (pair (pair (pair tested49305 (pair tested49306 tested49307)) (pair tested49308 (pair tested49309 tested49310))) (pair (pair tested49312 (pair tested49313 tested49314)) (pair tested49315 (pair tested49316 tested49317))))) (pair (pair (pair (pair tested49318 (pair tested49319 tested49320)) (pair tested49321 (pair tested49322 tested49324))) (pair (pair tested49325 (pair tested49326 tested49327)) (pair tested49329 (pair tested49330 tested49331)))) (pair (pair (pair tested49332 (pair tested49333 tested49335)) (pair tested49336 (pair tested49337 tested49338))) (pair (pair tested49339 (pair tested49340 tested49342)) (pair tested49343 (pair tested49344 tested49345))))))))

end A366724.Junco
#print axioms A366724.Junco.page49129
