import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at68132 : batch kept 68132 2 = true := by decide +kernel
theorem tested68132 : Done 68132 68134 := lane at68132
theorem at68134 : job kept 68134 = true := by decide +kernel
theorem tested68134 : Done 68134 68135 := one at68134
theorem at68135 : job kept 68135 = true := by decide +kernel
theorem tested68135 : Done 68135 68136 := one at68135
theorem at68136 : job kept 68136 = true := by decide +kernel
theorem tested68136 : Done 68136 68137 := one at68136
theorem at68137p0 : part 68137 0 = true := by decide +kernel
theorem at68137p1 : part 68137 1 = true := by decide +kernel
theorem at68137p2 : part 68137 2 = true := by decide +kernel
theorem at68137p3 : part 68137 3 = true := by decide +kernel
theorem tested68137 : Done 68137 68138 := one (join at68137p0 at68137p1 at68137p2 at68137p3)
theorem at68138 : batch kept 68138 2 = true := by decide +kernel
theorem tested68138 : Done 68138 68140 := lane at68138
theorem at68140p0 : part 68140 0 = true := by decide +kernel
theorem at68140p1 : part 68140 1 = true := by decide +kernel
theorem at68140p2 : part 68140 2 = true := by decide +kernel
theorem at68140p3 : part 68140 3 = true := by decide +kernel
theorem tested68140 : Done 68140 68141 := one (join at68140p0 at68140p1 at68140p2 at68140p3)
theorem at68141 : batch kept 68141 3 = true := by decide +kernel
theorem tested68141 : Done 68141 68144 := lane at68141
theorem at68144 : job kept 68144 = true := by decide +kernel
theorem tested68144 : Done 68144 68145 := one at68144
theorem at68145 : job kept 68145 = true := by decide +kernel
theorem tested68145 : Done 68145 68146 := one at68145
theorem at68146p0 : part 68146 0 = true := by decide +kernel
theorem at68146p1 : part 68146 1 = true := by decide +kernel
theorem at68146p2 : part 68146 2 = true := by decide +kernel
theorem at68146p3 : part 68146 3 = true := by decide +kernel
theorem tested68146 : Done 68146 68147 := one (join at68146p0 at68146p1 at68146p2 at68146p3)
theorem at68147 : batch kept 68147 2 = true := by decide +kernel
theorem tested68147 : Done 68147 68149 := lane at68147
theorem at68149 : batch kept 68149 2 = true := by decide +kernel
theorem tested68149 : Done 68149 68151 := lane at68149
theorem at68151 : job kept 68151 = true := by decide +kernel
theorem tested68151 : Done 68151 68152 := one at68151
theorem at68152 : job kept 68152 = true := by decide +kernel
theorem tested68152 : Done 68152 68153 := one at68152
theorem at68153 : job kept 68153 = true := by decide +kernel
theorem tested68153 : Done 68153 68154 := one at68153
theorem at68154 : job kept 68154 = true := by decide +kernel
theorem tested68154 : Done 68154 68155 := one at68154
theorem at68155 : batch kept 68155 2 = true := by decide +kernel
theorem tested68155 : Done 68155 68157 := lane at68155
theorem at68157 : job kept 68157 = true := by decide +kernel
theorem tested68157 : Done 68157 68158 := one at68157
theorem at68158 : job kept 68158 = true := by decide +kernel
theorem tested68158 : Done 68158 68159 := one at68158
theorem at68159 : job kept 68159 = true := by decide +kernel
theorem tested68159 : Done 68159 68160 := one at68159
theorem at68160 : job kept 68160 = true := by decide +kernel
theorem tested68160 : Done 68160 68161 := one at68160
theorem at68161p0 : part 68161 0 = true := by decide +kernel
theorem at68161p1 : part 68161 1 = true := by decide +kernel
theorem at68161p2 : part 68161 2 = true := by decide +kernel
theorem at68161p3 : part 68161 3 = true := by decide +kernel
theorem tested68161 : Done 68161 68162 := one (join at68161p0 at68161p1 at68161p2 at68161p3)
theorem at68162 : batch kept 68162 2 = true := by decide +kernel
theorem tested68162 : Done 68162 68164 := lane at68162
theorem at68164p0 : part 68164 0 = true := by decide +kernel
theorem at68164p1 : part 68164 1 = true := by decide +kernel
theorem at68164p2 : part 68164 2 = true := by decide +kernel
theorem at68164p3 : part 68164 3 = true := by decide +kernel
theorem tested68164 : Done 68164 68165 := one (join at68164p0 at68164p1 at68164p2 at68164p3)
theorem at68165 : batch kept 68165 2 = true := by decide +kernel
theorem tested68165 : Done 68165 68167 := lane at68165
theorem at68167 : batch kept 68167 2 = true := by decide +kernel
theorem tested68167 : Done 68167 68169 := lane at68167
theorem at68169 : job kept 68169 = true := by decide +kernel
theorem tested68169 : Done 68169 68170 := one at68169
theorem at68170 : job kept 68170 = true := by decide +kernel
theorem tested68170 : Done 68170 68171 := one at68170
theorem at68171 : job kept 68171 = true := by decide +kernel
theorem tested68171 : Done 68171 68172 := one at68171
theorem at68172 : job kept 68172 = true := by decide +kernel
theorem tested68172 : Done 68172 68173 := one at68172
theorem at68173 : batch kept 68173 2 = true := by decide +kernel
theorem tested68173 : Done 68173 68175 := lane at68173
theorem at68175 : job kept 68175 = true := by decide +kernel
theorem tested68175 : Done 68175 68176 := one at68175
theorem at68176 : job kept 68176 = true := by decide +kernel
theorem tested68176 : Done 68176 68177 := one at68176
theorem at68177 : batch kept 68177 2 = true := by decide +kernel
theorem tested68177 : Done 68177 68179 := lane at68177
theorem at68179 : job kept 68179 = true := by decide +kernel
theorem tested68179 : Done 68179 68180 := one at68179
theorem at68180 : job kept 68180 = true := by decide +kernel
theorem tested68180 : Done 68180 68181 := one at68180
theorem at68181 : job kept 68181 = true := by decide +kernel
theorem tested68181 : Done 68181 68182 := one at68181
theorem at68182 : job kept 68182 = true := by decide +kernel
theorem tested68182 : Done 68182 68183 := one at68182
theorem at68183 : job kept 68183 = true := by decide +kernel
theorem tested68183 : Done 68183 68184 := one at68183
theorem at68184 : job kept 68184 = true := by decide +kernel
theorem tested68184 : Done 68184 68185 := one at68184
theorem at68185p0 : part 68185 0 = true := by decide +kernel
theorem at68185p1 : part 68185 1 = true := by decide +kernel
theorem at68185p2 : part 68185 2 = true := by decide +kernel
theorem at68185p3 : part 68185 3 = true := by decide +kernel
theorem tested68185 : Done 68185 68186 := one (join at68185p0 at68185p1 at68185p2 at68185p3)
theorem at68186 : batch kept 68186 2 = true := by decide +kernel
theorem tested68186 : Done 68186 68188 := lane at68186
theorem at68188 : job kept 68188 = true := by decide +kernel
theorem tested68188 : Done 68188 68189 := one at68188
theorem at68189 : batch kept 68189 2 = true := by decide +kernel
theorem tested68189 : Done 68189 68191 := lane at68189
theorem at68191 : batch kept 68191 2 = true := by decide +kernel
theorem tested68191 : Done 68191 68193 := lane at68191
theorem at68193 : job kept 68193 = true := by decide +kernel
theorem tested68193 : Done 68193 68194 := one at68193
theorem at68194 : job kept 68194 = true := by decide +kernel
theorem tested68194 : Done 68194 68195 := one at68194
theorem at68195 : job kept 68195 = true := by decide +kernel
theorem tested68195 : Done 68195 68196 := one at68195
theorem at68196 : job kept 68196 = true := by decide +kernel
theorem tested68196 : Done 68196 68197 := one at68196
theorem at68197 : batch kept 68197 3 = true := by decide +kernel
theorem tested68197 : Done 68197 68200 := lane at68197
theorem at68200p0 : part 68200 0 = true := by decide +kernel
theorem at68200p1 : part 68200 1 = true := by decide +kernel
theorem at68200p2 : part 68200 2 = true := by decide +kernel
theorem at68200p3 : part 68200 3 = true := by decide +kernel
theorem tested68200 : Done 68200 68201 := one (join at68200p0 at68200p1 at68200p2 at68200p3)
theorem at68201 : job kept 68201 = true := by decide +kernel
theorem tested68201 : Done 68201 68202 := one at68201
theorem at68202 : job kept 68202 = true := by decide +kernel
theorem tested68202 : Done 68202 68203 := one at68202
theorem at68203 : batch kept 68203 2 = true := by decide +kernel
theorem tested68203 : Done 68203 68205 := lane at68203
theorem at68205 : job kept 68205 = true := by decide +kernel
theorem tested68205 : Done 68205 68206 := one at68205
theorem at68206 : job kept 68206 = true := by decide +kernel
theorem tested68206 : Done 68206 68207 := one at68206
theorem at68207 : batch kept 68207 2 = true := by decide +kernel
theorem tested68207 : Done 68207 68209 := lane at68207
theorem at68209p0 : part 68209 0 = true := by decide +kernel
theorem at68209p1 : part 68209 1 = true := by decide +kernel
theorem at68209p2 : part 68209 2 = true := by decide +kernel
theorem at68209p3 : part 68209 3 = true := by decide +kernel
theorem tested68209 : Done 68209 68210 := one (join at68209p0 at68209p1 at68209p2 at68209p3)
theorem at68210 : batch kept 68210 2 = true := by decide +kernel
theorem tested68210 : Done 68210 68212 := lane at68210
theorem at68212 : job kept 68212 = true := by decide +kernel
theorem tested68212 : Done 68212 68213 := one at68212
theorem at68213 : job kept 68213 = true := by decide +kernel
theorem tested68213 : Done 68213 68214 := one at68213
theorem at68214 : job kept 68214 = true := by decide +kernel
theorem tested68214 : Done 68214 68215 := one at68214
theorem at68215 : job kept 68215 = true := by decide +kernel
theorem tested68215 : Done 68215 68216 := one at68215
theorem at68216 : job kept 68216 = true := by decide +kernel
theorem tested68216 : Done 68216 68217 := one at68216
theorem at68217 : job kept 68217 = true := by decide +kernel
theorem tested68217 : Done 68217 68218 := one at68217
theorem at68218 : batch kept 68218 2 = true := by decide +kernel
theorem tested68218 : Done 68218 68220 := lane at68218
theorem at68220 : job kept 68220 = true := by decide +kernel
theorem tested68220 : Done 68220 68221 := one at68220
theorem at68221 : job kept 68221 = true := by decide +kernel
theorem tested68221 : Done 68221 68222 := one at68221
theorem at68222 : batch kept 68222 2 = true := by decide +kernel
theorem tested68222 : Done 68222 68224 := lane at68222
theorem at68224p0 : part 68224 0 = true := by decide +kernel
theorem at68224p1 : part 68224 1 = true := by decide +kernel
theorem at68224p2 : part 68224 2 = true := by decide +kernel
theorem at68224p3 : part 68224 3 = true := by decide +kernel
theorem tested68224 : Done 68224 68225 := one (join at68224p0 at68224p1 at68224p2 at68224p3)
theorem at68225 : job kept 68225 = true := by decide +kernel
theorem tested68225 : Done 68225 68226 := one at68225
theorem at68226 : job kept 68226 = true := by decide +kernel
theorem tested68226 : Done 68226 68227 := one at68226
theorem at68227 : batch kept 68227 2 = true := by decide +kernel
theorem tested68227 : Done 68227 68229 := lane at68227
theorem at68229 : job kept 68229 = true := by decide +kernel
theorem tested68229 : Done 68229 68230 := one at68229
theorem at68230 : job kept 68230 = true := by decide +kernel
theorem tested68230 : Done 68230 68231 := one at68230
theorem at68231 : batch kept 68231 2 = true := by decide +kernel
theorem tested68231 : Done 68231 68233 := lane at68231
theorem at68233 : job kept 68233 = true := by decide +kernel
theorem tested68233 : Done 68233 68234 := one at68233
theorem at68234 : batch kept 68234 2 = true := by decide +kernel
theorem tested68234 : Done 68234 68236 := lane at68234
theorem at68236 : job kept 68236 = true := by decide +kernel
theorem tested68236 : Done 68236 68237 := one at68236
theorem at68237 : batch kept 68237 2 = true := by decide +kernel
theorem tested68237 : Done 68237 68239 := lane at68237
theorem at68239 : batch kept 68239 2 = true := by decide +kernel
theorem tested68239 : Done 68239 68241 := lane at68239
theorem at68241 : job kept 68241 = true := by decide +kernel
theorem tested68241 : Done 68241 68242 := one at68241
theorem at68242 : job kept 68242 = true := by decide +kernel
theorem tested68242 : Done 68242 68243 := one at68242
theorem at68243 : job kept 68243 = true := by decide +kernel
theorem tested68243 : Done 68243 68244 := one at68243
theorem at68244p0 : part 68244 0 = true := by decide +kernel
theorem at68244p1 : part 68244 1 = true := by decide +kernel
theorem at68244p2 : part 68244 2 = true := by decide +kernel
theorem at68244p3 : part 68244 3 = true := by decide +kernel
theorem tested68244 : Done 68244 68245 := one (join at68244p0 at68244p1 at68244p2 at68244p3)
theorem at68245 : job kept 68245 = true := by decide +kernel
theorem tested68245 : Done 68245 68246 := one at68245
theorem at68246 : batch kept 68246 2 = true := by decide +kernel
theorem tested68246 : Done 68246 68248 := lane at68246
theorem at68248 : job kept 68248 = true := by decide +kernel
theorem tested68248 : Done 68248 68249 := one at68248
theorem at68249 : job kept 68249 = true := by decide +kernel
theorem tested68249 : Done 68249 68250 := one at68249
theorem at68250 : job kept 68250 = true := by decide +kernel
theorem tested68250 : Done 68250 68251 := one at68250
theorem at68251 : job kept 68251 = true := by decide +kernel
theorem tested68251 : Done 68251 68252 := one at68251
theorem at68252 : batch kept 68252 2 = true := by decide +kernel
theorem tested68252 : Done 68252 68254 := lane at68252
theorem at68254 : job kept 68254 = true := by decide +kernel
theorem tested68254 : Done 68254 68255 := one at68254
theorem at68255 : job kept 68255 = true := by decide +kernel
theorem tested68255 : Done 68255 68256 := one at68255
theorem at68256 : job kept 68256 = true := by decide +kernel
theorem tested68256 : Done 68256 68257 := one at68256
theorem at68257 : job kept 68257 = true := by decide +kernel
theorem tested68257 : Done 68257 68258 := one at68257
theorem at68258 : batch kept 68258 2 = true := by decide +kernel
theorem tested68258 : Done 68258 68260 := lane at68258
theorem at68260 : job kept 68260 = true := by decide +kernel
theorem tested68260 : Done 68260 68261 := one at68260
theorem at68261 : batch kept 68261 2 = true := by decide +kernel
theorem tested68261 : Done 68261 68263 := lane at68261
theorem at68263 : batch kept 68263 2 = true := by decide +kernel
theorem tested68263 : Done 68263 68265 := lane at68263
theorem at68265 : job kept 68265 = true := by decide +kernel
theorem tested68265 : Done 68265 68266 := one at68265
theorem at68266p0 : part 68266 0 = true := by decide +kernel
theorem at68266p1 : part 68266 1 = true := by decide +kernel
theorem at68266p2 : part 68266 2 = true := by decide +kernel
theorem at68266p3 : part 68266 3 = true := by decide +kernel
theorem tested68266 : Done 68266 68267 := one (join at68266p0 at68266p1 at68266p2 at68266p3)
theorem at68267 : batch kept 68267 2 = true := by decide +kernel
theorem tested68267 : Done 68267 68269 := lane at68267
theorem at68269 : batch kept 68269 2 = true := by decide +kernel
theorem tested68269 : Done 68269 68271 := lane at68269
theorem at68271 : job kept 68271 = true := by decide +kernel
theorem tested68271 : Done 68271 68272 := one at68271
theorem at68272 : job kept 68272 = true := by decide +kernel
theorem tested68272 : Done 68272 68273 := one at68272
theorem at68273 : job kept 68273 = true := by decide +kernel
theorem tested68273 : Done 68273 68274 := one at68273
theorem at68274 : job kept 68274 = true := by decide +kernel
theorem tested68274 : Done 68274 68275 := one at68274
theorem at68275 : batch kept 68275 2 = true := by decide +kernel
theorem tested68275 : Done 68275 68277 := lane at68275
theorem at68277 : batch kept 68277 2 = true := by decide +kernel
theorem tested68277 : Done 68277 68279 := lane at68277
theorem at68279 : job kept 68279 = true := by decide +kernel
theorem tested68279 : Done 68279 68280 := one at68279
theorem at68280 : job kept 68280 = true := by decide +kernel
theorem tested68280 : Done 68280 68281 := one at68280
theorem at68281p0 : part 68281 0 = true := by decide +kernel
theorem at68281p1 : part 68281 1 = true := by decide +kernel
theorem at68281p2 : part 68281 2 = true := by decide +kernel
theorem at68281p3 : part 68281 3 = true := by decide +kernel
theorem tested68281 : Done 68281 68282 := one (join at68281p0 at68281p1 at68281p2 at68281p3)
theorem at68282 : batch kept 68282 2 = true := by decide +kernel
theorem tested68282 : Done 68282 68284 := lane at68282
theorem at68284p0 : part 68284 0 = true := by decide +kernel
theorem at68284p1 : part 68284 1 = true := by decide +kernel
theorem at68284p2 : part 68284 2 = true := by decide +kernel
theorem at68284p3 : part 68284 3 = true := by decide +kernel
theorem tested68284 : Done 68284 68285 := one (join at68284p0 at68284p1 at68284p2 at68284p3)
theorem at68285 : job kept 68285 = true := by decide +kernel
theorem tested68285 : Done 68285 68286 := one at68285
theorem at68286 : job kept 68286 = true := by decide +kernel
theorem tested68286 : Done 68286 68287 := one at68286
theorem at68287 : batch kept 68287 2 = true := by decide +kernel
theorem tested68287 : Done 68287 68289 := lane at68287
theorem at68289 : job kept 68289 = true := by decide +kernel
theorem tested68289 : Done 68289 68290 := one at68289
theorem at68290 : job kept 68290 = true := by decide +kernel
theorem tested68290 : Done 68290 68291 := one at68290
theorem at68291 : batch kept 68291 2 = true := by decide +kernel
theorem tested68291 : Done 68291 68293 := lane at68291
theorem at68293 : batch kept 68293 2 = true := by decide +kernel
theorem tested68293 : Done 68293 68295 := lane at68293
theorem at68295 : job kept 68295 = true := by decide +kernel
theorem tested68295 : Done 68295 68296 := one at68295
theorem at68296 : job kept 68296 = true := by decide +kernel
theorem tested68296 : Done 68296 68297 := one at68296
theorem at68297 : batch kept 68297 2 = true := by decide +kernel
theorem tested68297 : Done 68297 68299 := lane at68297
theorem at68299 : job kept 68299 = true := by decide +kernel
theorem tested68299 : Done 68299 68300 := one at68299
theorem at68300 : batch kept 68300 2 = true := by decide +kernel
theorem tested68300 : Done 68300 68302 := lane at68300
theorem at68302 : batch kept 68302 2 = true := by decide +kernel
theorem tested68302 : Done 68302 68304 := lane at68302
theorem at68304 : job kept 68304 = true := by decide +kernel
theorem tested68304 : Done 68304 68305 := one at68304
theorem at68305p0 : part 68305 0 = true := by decide +kernel
theorem at68305p1 : part 68305 1 = true := by decide +kernel
theorem at68305p2 : part 68305 2 = true := by decide +kernel
theorem at68305p3 : part 68305 3 = true := by decide +kernel
theorem tested68305 : Done 68305 68306 := one (join at68305p0 at68305p1 at68305p2 at68305p3)
theorem at68306 : batch kept 68306 2 = true := by decide +kernel
theorem tested68306 : Done 68306 68308 := lane at68306
theorem at68308 : job kept 68308 = true := by decide +kernel
theorem tested68308 : Done 68308 68309 := one at68308
theorem at68309 : batch kept 68309 2 = true := by decide +kernel
theorem tested68309 : Done 68309 68311 := lane at68309
theorem at68311 : batch kept 68311 2 = true := by decide +kernel
theorem tested68311 : Done 68311 68313 := lane at68311
theorem at68313 : job kept 68313 = true := by decide +kernel
theorem tested68313 : Done 68313 68314 := one at68313
theorem at68314p0 : part 68314 0 = true := by decide +kernel
theorem at68314p1 : part 68314 1 = true := by decide +kernel
theorem at68314p2 : part 68314 2 = true := by decide +kernel
theorem at68314p3 : part 68314 3 = true := by decide +kernel
theorem tested68314 : Done 68314 68315 := one (join at68314p0 at68314p1 at68314p2 at68314p3)
theorem at68315 : job kept 68315 = true := by decide +kernel
theorem tested68315 : Done 68315 68316 := one at68315
theorem at68316 : job kept 68316 = true := by decide +kernel
theorem tested68316 : Done 68316 68317 := one at68316
theorem at68317 : batch kept 68317 2 = true := by decide +kernel
theorem tested68317 : Done 68317 68319 := lane at68317
theorem at68319 : job kept 68319 = true := by decide +kernel
theorem tested68319 : Done 68319 68320 := one at68319
theorem at68320 : job kept 68320 = true := by decide +kernel
theorem tested68320 : Done 68320 68321 := one at68320
theorem at68321 : job kept 68321 = true := by decide +kernel
theorem tested68321 : Done 68321 68322 := one at68321
theorem at68322 : batch kept 68322 2 = true := by decide +kernel
theorem tested68322 : Done 68322 68324 := lane at68322
theorem at68324 : batch kept 68324 2 = true := by decide +kernel
theorem tested68324 : Done 68324 68326 := lane at68324
theorem at68326p0 : part 68326 0 = true := by decide +kernel
theorem at68326p1 : part 68326 1 = true := by decide +kernel
theorem at68326p2 : part 68326 2 = true := by decide +kernel
theorem at68326p3 : part 68326 3 = true := by decide +kernel
theorem tested68326 : Done 68326 68327 := one (join at68326p0 at68326p1 at68326p2 at68326p3)
theorem at68327 : batch kept 68327 2 = true := by decide +kernel
theorem tested68327 : Done 68327 68329 := lane at68327
theorem at68329p0 : part 68329 0 = true := by decide +kernel
theorem at68329p1 : part 68329 1 = true := by decide +kernel
theorem at68329p2 : part 68329 2 = true := by decide +kernel
theorem at68329p3 : part 68329 3 = true := by decide +kernel
theorem tested68329 : Done 68329 68330 := one (join at68329p0 at68329p1 at68329p2 at68329p3)
theorem at68330 : batch kept 68330 2 = true := by decide +kernel
theorem tested68330 : Done 68330 68332 := lane at68330
theorem at68332 : job kept 68332 = true := by decide +kernel
theorem tested68332 : Done 68332 68333 := one at68332
theorem at68333 : job kept 68333 = true := by decide +kernel
theorem tested68333 : Done 68333 68334 := one at68333
theorem at68334 : job kept 68334 = true := by decide +kernel
theorem tested68334 : Done 68334 68335 := one at68334
theorem at68335 : job kept 68335 = true := by decide +kernel
theorem tested68335 : Done 68335 68336 := one at68335
theorem at68336 : job kept 68336 = true := by decide +kernel
theorem tested68336 : Done 68336 68337 := one at68336
theorem at68337 : job kept 68337 = true := by decide +kernel
theorem tested68337 : Done 68337 68338 := one at68337
theorem at68338 : batch kept 68338 2 = true := by decide +kernel
theorem tested68338 : Done 68338 68340 := lane at68338
theorem at68340 : job kept 68340 = true := by decide +kernel
theorem tested68340 : Done 68340 68341 := one at68340
theorem at68341 : batch kept 68341 2 = true := by decide +kernel
theorem tested68341 : Done 68341 68343 := lane at68341
theorem at68343 : job kept 68343 = true := by decide +kernel
theorem tested68343 : Done 68343 68344 := one at68343
theorem at68344 : job kept 68344 = true := by decide +kernel
theorem tested68344 : Done 68344 68345 := one at68344
theorem at68345 : job kept 68345 = true := by decide +kernel
theorem tested68345 : Done 68345 68346 := one at68345
theorem at68346 : job kept 68346 = true := by decide +kernel
theorem tested68346 : Done 68346 68347 := one at68346
theorem at68347 : batch kept 68347 2 = true := by decide +kernel
theorem tested68347 : Done 68347 68349 := lane at68347
theorem at68349 : job kept 68349 = true := by decide +kernel
theorem tested68349 : Done 68349 68350 := one at68349
theorem at68350 : job kept 68350 = true := by decide +kernel
theorem tested68350 : Done 68350 68351 := one at68350
theorem at68351 : batch kept 68351 2 = true := by decide +kernel
theorem tested68351 : Done 68351 68353 := lane at68351
theorem at68353 : job kept 68353 = true := by decide +kernel
theorem tested68353 : Done 68353 68354 := one at68353
theorem at68354 : batch kept 68354 2 = true := by decide +kernel
theorem tested68354 : Done 68354 68356 := lane at68354
theorem at68356p0 : part 68356 0 = true := by decide +kernel
theorem at68356p1 : part 68356 1 = true := by decide +kernel
theorem at68356p2 : part 68356 2 = true := by decide +kernel
theorem at68356p3 : part 68356 3 = true := by decide +kernel
theorem tested68356 : Done 68356 68357 := one (join at68356p0 at68356p1 at68356p2 at68356p3)
theorem at68357 : batch kept 68357 2 = true := by decide +kernel
theorem tested68357 : Done 68357 68359 := lane at68357
theorem at68359 : batch kept 68359 2 = true := by decide +kernel
theorem tested68359 : Done 68359 68361 := lane at68359
theorem at68361p0 : part 68361 0 = true := by decide +kernel
theorem at68361p1 : part 68361 1 = true := by decide +kernel
theorem at68361p2 : part 68361 2 = true := by decide +kernel
theorem at68361p3 : part 68361 3 = true := by decide +kernel
theorem tested68361 : Done 68361 68362 := one (join at68361p0 at68361p1 at68361p2 at68361p3)
theorem at68362 : batch kept 68362 2 = true := by decide +kernel
theorem tested68362 : Done 68362 68364 := lane at68362
theorem at68364 : job kept 68364 = true := by decide +kernel
theorem tested68364 : Done 68364 68365 := one at68364
theorem at68365 : batch kept 68365 3 = true := by decide +kernel
theorem tested68365 : Done 68365 68368 := lane at68365
theorem at68368 : job kept 68368 = true := by decide +kernel
theorem tested68368 : Done 68368 68369 := one at68368
theorem at68369 : job kept 68369 = true := by decide +kernel
theorem tested68369 : Done 68369 68370 := one at68369
theorem at68370 : job kept 68370 = true := by decide +kernel
theorem tested68370 : Done 68370 68371 := one at68370
theorem at68371 : job kept 68371 = true := by decide +kernel
theorem tested68371 : Done 68371 68372 := one at68371
theorem at68372 : batch kept 68372 2 = true := by decide +kernel
theorem tested68372 : Done 68372 68374 := lane at68372
theorem at68374 : job kept 68374 = true := by decide +kernel
theorem tested68374 : Done 68374 68375 := one at68374
theorem at68375 : job kept 68375 = true := by decide +kernel
theorem tested68375 : Done 68375 68376 := one at68375
theorem at68376 : job kept 68376 = true := by decide +kernel
theorem tested68376 : Done 68376 68377 := one at68376
theorem at68377p0 : part 68377 0 = true := by decide +kernel
theorem at68377p1 : part 68377 1 = true := by decide +kernel
theorem at68377p2 : part 68377 2 = true := by decide +kernel
theorem at68377p3 : part 68377 3 = true := by decide +kernel
theorem tested68377 : Done 68377 68378 := one (join at68377p0 at68377p1 at68377p2 at68377p3)
theorem at68378 : batch kept 68378 2 = true := by decide +kernel
theorem tested68378 : Done 68378 68380 := lane at68378
theorem at68380 : job kept 68380 = true := by decide +kernel
theorem tested68380 : Done 68380 68381 := one at68380
theorem at68381 : batch kept 68381 2 = true := by decide +kernel
theorem tested68381 : Done 68381 68383 := lane at68381
theorem at68383 : batch kept 68383 2 = true := by decide +kernel
theorem tested68383 : Done 68383 68385 := lane at68383
theorem at68385 : job kept 68385 = true := by decide +kernel
theorem tested68385 : Done 68385 68386 := one at68385
theorem at68386 : job kept 68386 = true := by decide +kernel
theorem tested68386 : Done 68386 68387 := one at68386
theorem at68387 : batch kept 68387 2 = true := by decide +kernel
theorem tested68387 : Done 68387 68389 := lane at68387
theorem at68389 : job kept 68389 = true := by decide +kernel
theorem tested68389 : Done 68389 68390 := one at68389
theorem at68390 : batch kept 68390 2 = true := by decide +kernel
theorem tested68390 : Done 68390 68392 := lane at68390
theorem at68392 : job kept 68392 = true := by decide +kernel
theorem tested68392 : Done 68392 68393 := one at68392
theorem at68393 : batch kept 68393 2 = true := by decide +kernel
theorem tested68393 : Done 68393 68395 := lane at68393
theorem at68395 : job kept 68395 = true := by decide +kernel
theorem tested68395 : Done 68395 68396 := one at68395
theorem at68396 : batch kept 68396 2 = true := by decide +kernel
theorem tested68396 : Done 68396 68398 := lane at68396
theorem at68398 : job kept 68398 = true := by decide +kernel
theorem tested68398 : Done 68398 68399 := one at68398
theorem at68399 : batch kept 68399 2 = true := by decide +kernel
theorem tested68399 : Done 68399 68401 := lane at68399
theorem at68401p0 : part 68401 0 = true := by decide +kernel
theorem at68401p1 : part 68401 1 = true := by decide +kernel
theorem at68401p2 : part 68401 2 = true := by decide +kernel
theorem at68401p3 : part 68401 3 = true := by decide +kernel
theorem tested68401 : Done 68401 68402 := one (join at68401p0 at68401p1 at68401p2 at68401p3)
theorem at68402 : batch kept 68402 2 = true := by decide +kernel
theorem tested68402 : Done 68402 68404 := lane at68402
theorem at68404p0 : part 68404 0 = true := by decide +kernel
theorem at68404p1 : part 68404 1 = true := by decide +kernel
theorem at68404p2 : part 68404 2 = true := by decide +kernel
theorem at68404p3 : part 68404 3 = true := by decide +kernel
theorem tested68404 : Done 68404 68405 := one (join at68404p0 at68404p1 at68404p2 at68404p3)
theorem at68405 : job kept 68405 = true := by decide +kernel
theorem tested68405 : Done 68405 68406 := one at68405
theorem at68406 : job kept 68406 = true := by decide +kernel
theorem tested68406 : Done 68406 68407 := one at68406
theorem at68407 : batch kept 68407 2 = true := by decide +kernel
theorem tested68407 : Done 68407 68409 := lane at68407
theorem at68409 : job kept 68409 = true := by decide +kernel
theorem tested68409 : Done 68409 68410 := one at68409
theorem at68410 : job kept 68410 = true := by decide +kernel
theorem tested68410 : Done 68410 68411 := one at68410
theorem at68411 : batch kept 68411 2 = true := by decide +kernel
theorem tested68411 : Done 68411 68413 := lane at68411
theorem at68413 : batch kept 68413 2 = true := by decide +kernel
theorem tested68413 : Done 68413 68415 := lane at68413
theorem at68415 : job kept 68415 = true := by decide +kernel
theorem tested68415 : Done 68415 68416 := one at68415
theorem at68416 : job kept 68416 = true := by decide +kernel
theorem tested68416 : Done 68416 68417 := one at68416
theorem at68417 : batch kept 68417 2 = true := by decide +kernel
theorem tested68417 : Done 68417 68419 := lane at68417
theorem at68419 : job kept 68419 = true := by decide +kernel
theorem tested68419 : Done 68419 68420 := one at68419
theorem at68420 : batch kept 68420 2 = true := by decide +kernel
theorem tested68420 : Done 68420 68422 := lane at68420
theorem at68422 : batch kept 68422 2 = true := by decide +kernel
theorem tested68422 : Done 68422 68424 := lane at68422
theorem at68424p0 : part 68424 0 = true := by decide +kernel
theorem at68424p1 : part 68424 1 = true := by decide +kernel
theorem at68424p2 : part 68424 2 = true := by decide +kernel
theorem at68424p3 : part 68424 3 = true := by decide +kernel
theorem tested68424 : Done 68424 68425 := one (join at68424p0 at68424p1 at68424p2 at68424p3)
theorem at68425p0 : part 68425 0 = true := by decide +kernel
theorem at68425p1 : part 68425 1 = true := by decide +kernel
theorem at68425p2 : part 68425 2 = true := by decide +kernel
theorem at68425p3 : part 68425 3 = true := by decide +kernel
theorem tested68425 : Done 68425 68426 := one (join at68425p0 at68425p1 at68425p2 at68425p3)
theorem at68426 : batch kept 68426 2 = true := by decide +kernel
theorem tested68426 : Done 68426 68428 := lane at68426
theorem at68428 : job kept 68428 = true := by decide +kernel
theorem tested68428 : Done 68428 68429 := one at68428
theorem at68429 : batch kept 68429 2 = true := by decide +kernel
theorem tested68429 : Done 68429 68431 := lane at68429
theorem at68431 : job kept 68431 = true := by decide +kernel
theorem tested68431 : Done 68431 68432 := one at68431
theorem at68432 : job kept 68432 = true := by decide +kernel
theorem tested68432 : Done 68432 68433 := one at68432
theorem at68433 : job kept 68433 = true := by decide +kernel
theorem tested68433 : Done 68433 68434 := one at68433
theorem at68434p0 : part 68434 0 = true := by decide +kernel
theorem at68434p1 : part 68434 1 = true := by decide +kernel
theorem at68434p2 : part 68434 2 = true := by decide +kernel
theorem at68434p3 : part 68434 3 = true := by decide +kernel
theorem tested68434 : Done 68434 68435 := one (join at68434p0 at68434p1 at68434p2 at68434p3)

theorem page68132 : Done 68132 68435 :=
  (pair (pair (pair (pair (pair (pair (pair tested68132 (pair tested68134 tested68135)) (pair (pair tested68136 tested68137) (pair tested68138 tested68140))) (pair (pair tested68141 (pair tested68144 tested68145)) (pair (pair tested68146 tested68147) (pair tested68149 tested68151)))) (pair (pair (pair tested68152 (pair tested68153 tested68154)) (pair (pair tested68155 tested68157) (pair tested68158 tested68159))) (pair (pair tested68160 (pair tested68161 tested68162)) (pair (pair tested68164 tested68165) (pair tested68167 tested68169))))) (pair (pair (pair (pair tested68170 (pair tested68171 tested68172)) (pair (pair tested68173 tested68175) (pair tested68176 tested68177))) (pair (pair tested68179 (pair tested68180 tested68181)) (pair (pair tested68182 tested68183) (pair tested68184 tested68185)))) (pair (pair (pair tested68186 (pair tested68188 tested68189)) (pair (pair tested68191 tested68193) (pair tested68194 tested68195))) (pair (pair tested68196 (pair tested68197 tested68200)) (pair (pair tested68201 tested68202) (pair tested68203 tested68205)))))) (pair (pair (pair (pair (pair tested68206 (pair tested68207 tested68209)) (pair (pair tested68210 tested68212) (pair tested68213 tested68214))) (pair (pair tested68215 (pair tested68216 tested68217)) (pair (pair tested68218 tested68220) (pair tested68221 tested68222)))) (pair (pair (pair tested68224 (pair tested68225 tested68226)) (pair (pair tested68227 tested68229) (pair tested68230 tested68231))) (pair (pair tested68233 (pair tested68234 tested68236)) (pair (pair tested68237 tested68239) (pair tested68241 tested68242))))) (pair (pair (pair (pair tested68243 (pair tested68244 tested68245)) (pair (pair tested68246 tested68248) (pair tested68249 tested68250))) (pair (pair tested68251 (pair tested68252 tested68254)) (pair (pair tested68255 tested68256) (pair tested68257 tested68258)))) (pair (pair (pair tested68260 (pair tested68261 tested68263)) (pair (pair tested68265 tested68266) (pair tested68267 tested68269))) (pair (pair tested68271 (pair tested68272 tested68273)) (pair (pair tested68274 tested68275) (pair tested68277 tested68279))))))) (pair (pair (pair (pair (pair (pair tested68280 (pair tested68281 tested68282)) (pair (pair tested68284 tested68285) (pair tested68286 tested68287))) (pair (pair tested68289 (pair tested68290 tested68291)) (pair (pair tested68293 tested68295) (pair tested68296 tested68297)))) (pair (pair (pair tested68299 (pair tested68300 tested68302)) (pair (pair tested68304 tested68305) (pair tested68306 tested68308))) (pair (pair tested68309 (pair tested68311 tested68313)) (pair (pair tested68314 tested68315) (pair tested68316 tested68317))))) (pair (pair (pair (pair tested68319 (pair tested68320 tested68321)) (pair (pair tested68322 tested68324) (pair tested68326 tested68327))) (pair (pair tested68329 (pair tested68330 tested68332)) (pair (pair tested68333 tested68334) (pair tested68335 tested68336)))) (pair (pair (pair tested68337 (pair tested68338 tested68340)) (pair (pair tested68341 tested68343) (pair tested68344 tested68345))) (pair (pair tested68346 (pair tested68347 tested68349)) (pair (pair tested68350 tested68351) (pair tested68353 tested68354)))))) (pair (pair (pair (pair (pair tested68356 (pair tested68357 tested68359)) (pair (pair tested68361 tested68362) (pair tested68364 tested68365))) (pair (pair tested68368 (pair tested68369 tested68370)) (pair (pair tested68371 tested68372) (pair tested68374 tested68375)))) (pair (pair (pair tested68376 (pair tested68377 tested68378)) (pair (pair tested68380 tested68381) (pair tested68383 tested68385))) (pair (pair tested68386 (pair tested68387 tested68389)) (pair (pair tested68390 tested68392) (pair tested68393 tested68395))))) (pair (pair (pair (pair tested68396 (pair tested68398 tested68399)) (pair (pair tested68401 tested68402) (pair tested68404 tested68405))) (pair (pair tested68406 (pair tested68407 tested68409)) (pair (pair tested68410 tested68411) (pair tested68413 tested68415)))) (pair (pair (pair tested68416 (pair tested68417 tested68419)) (pair (pair tested68420 tested68422) (pair tested68424 tested68425))) (pair (pair tested68426 (pair tested68428 tested68429)) (pair (pair tested68431 tested68432) (pair tested68433 tested68434))))))))

end A366724.Junco
#print axioms A366724.Junco.page68132
