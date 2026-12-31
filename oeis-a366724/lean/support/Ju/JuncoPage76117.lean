import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at76117 : batch kept 76117 2 = true := by decide +kernel
theorem tested76117 : Done 76117 76119 := lane at76117
theorem at76119 : job kept 76119 = true := by decide +kernel
theorem tested76119 : Done 76119 76120 := one at76119
theorem at76120p0 : part 76120 0 = true := by decide +kernel
theorem at76120p1 : part 76120 1 = true := by decide +kernel
theorem at76120p2 : part 76120 2 = true := by decide +kernel
theorem at76120p3 : part 76120 3 = true := by decide +kernel
theorem tested76120 : Done 76120 76121 := one (join at76120p0 at76120p1 at76120p2 at76120p3)
theorem at76121 : batch kept 76121 3 = true := by decide +kernel
theorem tested76121 : Done 76121 76124 := lane at76121
theorem at76124 : batch kept 76124 2 = true := by decide +kernel
theorem tested76124 : Done 76124 76126 := lane at76124
theorem at76126 : job kept 76126 = true := by decide +kernel
theorem tested76126 : Done 76126 76127 := one at76126
theorem at76127 : batch kept 76127 2 = true := by decide +kernel
theorem tested76127 : Done 76127 76129 := lane at76127
theorem at76129p0 : part 76129 0 = true := by decide +kernel
theorem at76129p1 : part 76129 1 = true := by decide +kernel
theorem at76129p2 : part 76129 2 = true := by decide +kernel
theorem at76129p3 : part 76129 3 = true := by decide +kernel
theorem tested76129 : Done 76129 76130 := one (join at76129p0 at76129p1 at76129p2 at76129p3)
theorem at76130 : batch kept 76130 2 = true := by decide +kernel
theorem tested76130 : Done 76130 76132 := lane at76130
theorem at76132 : job kept 76132 = true := by decide +kernel
theorem tested76132 : Done 76132 76133 := one at76132
theorem at76133 : job kept 76133 = true := by decide +kernel
theorem tested76133 : Done 76133 76134 := one at76133
theorem at76134 : job kept 76134 = true := by decide +kernel
theorem tested76134 : Done 76134 76135 := one at76134
theorem at76135 : batch kept 76135 2 = true := by decide +kernel
theorem tested76135 : Done 76135 76137 := lane at76135
theorem at76137 : job kept 76137 = true := by decide +kernel
theorem tested76137 : Done 76137 76138 := one at76137
theorem at76138 : job kept 76138 = true := by decide +kernel
theorem tested76138 : Done 76138 76139 := one at76138
theorem at76139 : job kept 76139 = true := by decide +kernel
theorem tested76139 : Done 76139 76140 := one at76139
theorem at76140 : job kept 76140 = true := by decide +kernel
theorem tested76140 : Done 76140 76141 := one at76140
theorem at76141 : job kept 76141 = true := by decide +kernel
theorem tested76141 : Done 76141 76142 := one at76141
theorem at76142 : batch kept 76142 2 = true := by decide +kernel
theorem tested76142 : Done 76142 76144 := lane at76142
theorem at76144 : job kept 76144 = true := by decide +kernel
theorem tested76144 : Done 76144 76145 := one at76144
theorem at76145 : job kept 76145 = true := by decide +kernel
theorem tested76145 : Done 76145 76146 := one at76145
theorem at76146 : job kept 76146 = true := by decide +kernel
theorem tested76146 : Done 76146 76147 := one at76146
theorem at76147 : batch kept 76147 2 = true := by decide +kernel
theorem tested76147 : Done 76147 76149 := lane at76147
theorem at76149 : job kept 76149 = true := by decide +kernel
theorem tested76149 : Done 76149 76150 := one at76149
theorem at76150 : batch kept 76150 2 = true := by decide +kernel
theorem tested76150 : Done 76150 76152 := lane at76150
theorem at76152 : job kept 76152 = true := by decide +kernel
theorem tested76152 : Done 76152 76153 := one at76152
theorem at76153 : job kept 76153 = true := by decide +kernel
theorem tested76153 : Done 76153 76154 := one at76153
theorem at76154 : batch kept 76154 2 = true := by decide +kernel
theorem tested76154 : Done 76154 76156 := lane at76154
theorem at76156 : job kept 76156 = true := by decide +kernel
theorem tested76156 : Done 76156 76157 := one at76156
theorem at76157 : batch kept 76157 2 = true := by decide +kernel
theorem tested76157 : Done 76157 76159 := lane at76157
theorem at76159 : job kept 76159 = true := by decide +kernel
theorem tested76159 : Done 76159 76160 := one at76159
theorem at76160 : job kept 76160 = true := by decide +kernel
theorem tested76160 : Done 76160 76161 := one at76160
theorem at76161 : job kept 76161 = true := by decide +kernel
theorem tested76161 : Done 76161 76162 := one at76161
theorem at76162 : batch kept 76162 2 = true := by decide +kernel
theorem tested76162 : Done 76162 76164 := lane at76162
theorem at76164 : job kept 76164 = true := by decide +kernel
theorem tested76164 : Done 76164 76165 := one at76164
theorem at76165 : batch kept 76165 3 = true := by decide +kernel
theorem tested76165 : Done 76165 76168 := lane at76165
theorem at76168 : job kept 76168 = true := by decide +kernel
theorem tested76168 : Done 76168 76169 := one at76168
theorem at76169 : job kept 76169 = true := by decide +kernel
theorem tested76169 : Done 76169 76170 := one at76169
theorem at76170 : batch kept 76170 2 = true := by decide +kernel
theorem tested76170 : Done 76170 76172 := lane at76170
theorem at76172 : batch kept 76172 2 = true := by decide +kernel
theorem tested76172 : Done 76172 76174 := lane at76172
theorem at76174 : job kept 76174 = true := by decide +kernel
theorem tested76174 : Done 76174 76175 := one at76174
theorem at76175 : job kept 76175 = true := by decide +kernel
theorem tested76175 : Done 76175 76176 := one at76175
theorem at76176 : job kept 76176 = true := by decide +kernel
theorem tested76176 : Done 76176 76177 := one at76176
theorem at76177 : job kept 76177 = true := by decide +kernel
theorem tested76177 : Done 76177 76178 := one at76177
theorem at76178 : batch kept 76178 2 = true := by decide +kernel
theorem tested76178 : Done 76178 76180 := lane at76178
theorem at76180p0 : part 76180 0 = true := by decide +kernel
theorem at76180p1 : part 76180 1 = true := by decide +kernel
theorem at76180p2 : part 76180 2 = true := by decide +kernel
theorem at76180p3 : part 76180 3 = true := by decide +kernel
theorem tested76180 : Done 76180 76181 := one (join at76180p0 at76180p1 at76180p2 at76180p3)
theorem at76181 : batch kept 76181 2 = true := by decide +kernel
theorem tested76181 : Done 76181 76183 := lane at76181
theorem at76183 : batch kept 76183 2 = true := by decide +kernel
theorem tested76183 : Done 76183 76185 := lane at76183
theorem at76185 : job kept 76185 = true := by decide +kernel
theorem tested76185 : Done 76185 76186 := one at76185
theorem at76186 : job kept 76186 = true := by decide +kernel
theorem tested76186 : Done 76186 76187 := one at76186
theorem at76187 : batch kept 76187 2 = true := by decide +kernel
theorem tested76187 : Done 76187 76189 := lane at76187
theorem at76189 : job kept 76189 = true := by decide +kernel
theorem tested76189 : Done 76189 76190 := one at76189
theorem at76190 : batch kept 76190 2 = true := by decide +kernel
theorem tested76190 : Done 76190 76192 := lane at76190
theorem at76192 : job kept 76192 = true := by decide +kernel
theorem tested76192 : Done 76192 76193 := one at76192
theorem at76193 : job kept 76193 = true := by decide +kernel
theorem tested76193 : Done 76193 76194 := one at76193
theorem at76194 : job kept 76194 = true := by decide +kernel
theorem tested76194 : Done 76194 76195 := one at76194
theorem at76195 : batch kept 76195 2 = true := by decide +kernel
theorem tested76195 : Done 76195 76197 := lane at76195
theorem at76197 : batch kept 76197 3 = true := by decide +kernel
theorem tested76197 : Done 76197 76200 := lane at76197
theorem at76200 : job kept 76200 = true := by decide +kernel
theorem tested76200 : Done 76200 76201 := one at76200
theorem at76201p0 : part 76201 0 = true := by decide +kernel
theorem at76201p1 : part 76201 1 = true := by decide +kernel
theorem at76201p2 : part 76201 2 = true := by decide +kernel
theorem at76201p3 : part 76201 3 = true := by decide +kernel
theorem tested76201 : Done 76201 76202 := one (join at76201p0 at76201p1 at76201p2 at76201p3)
theorem at76202 : batch kept 76202 2 = true := by decide +kernel
theorem tested76202 : Done 76202 76204 := lane at76202
theorem at76204p0 : part 76204 0 = true := by decide +kernel
theorem at76204p1 : part 76204 1 = true := by decide +kernel
theorem at76204p2 : part 76204 2 = true := by decide +kernel
theorem at76204p3 : part 76204 3 = true := by decide +kernel
theorem tested76204 : Done 76204 76205 := one (join at76204p0 at76204p1 at76204p2 at76204p3)
theorem at76205 : batch kept 76205 3 = true := by decide +kernel
theorem tested76205 : Done 76205 76208 := lane at76205
theorem at76208 : job kept 76208 = true := by decide +kernel
theorem tested76208 : Done 76208 76209 := one at76208
theorem at76209 : job kept 76209 = true := by decide +kernel
theorem tested76209 : Done 76209 76210 := one at76209
theorem at76210 : job kept 76210 = true := by decide +kernel
theorem tested76210 : Done 76210 76211 := one at76210
theorem at76211 : batch kept 76211 3 = true := by decide +kernel
theorem tested76211 : Done 76211 76214 := lane at76211
theorem at76214 : batch kept 76214 2 = true := by decide +kernel
theorem tested76214 : Done 76214 76216 := lane at76214
theorem at76216 : job kept 76216 = true := by decide +kernel
theorem tested76216 : Done 76216 76217 := one at76216
theorem at76217 : batch kept 76217 2 = true := by decide +kernel
theorem tested76217 : Done 76217 76219 := lane at76217
theorem at76219 : batch kept 76219 2 = true := by decide +kernel
theorem tested76219 : Done 76219 76221 := lane at76219
theorem at76221 : job kept 76221 = true := by decide +kernel
theorem tested76221 : Done 76221 76222 := one at76221
theorem at76222 : batch kept 76222 2 = true := by decide +kernel
theorem tested76222 : Done 76222 76224 := lane at76222
theorem at76224 : job kept 76224 = true := by decide +kernel
theorem tested76224 : Done 76224 76225 := one at76224
theorem at76225p0 : part 76225 0 = true := by decide +kernel
theorem at76225p1 : part 76225 1 = true := by decide +kernel
theorem at76225p2 : part 76225 2 = true := by decide +kernel
theorem at76225p3 : part 76225 3 = true := by decide +kernel
theorem tested76225 : Done 76225 76226 := one (join at76225p0 at76225p1 at76225p2 at76225p3)
theorem at76226 : batch kept 76226 2 = true := by decide +kernel
theorem tested76226 : Done 76226 76228 := lane at76226
theorem at76228 : job kept 76228 = true := by decide +kernel
theorem tested76228 : Done 76228 76229 := one at76228
theorem at76229 : batch kept 76229 2 = true := by decide +kernel
theorem tested76229 : Done 76229 76231 := lane at76229
theorem at76231 : job kept 76231 = true := by decide +kernel
theorem tested76231 : Done 76231 76232 := one at76231
theorem at76232 : batch kept 76232 2 = true := by decide +kernel
theorem tested76232 : Done 76232 76234 := lane at76232
theorem at76234 : job kept 76234 = true := by decide +kernel
theorem tested76234 : Done 76234 76235 := one at76234
theorem at76235 : job kept 76235 = true := by decide +kernel
theorem tested76235 : Done 76235 76236 := one at76235
theorem at76236 : job kept 76236 = true := by decide +kernel
theorem tested76236 : Done 76236 76237 := one at76236
theorem at76237 : batch kept 76237 3 = true := by decide +kernel
theorem tested76237 : Done 76237 76240 := lane at76237
theorem at76240 : job kept 76240 = true := by decide +kernel
theorem tested76240 : Done 76240 76241 := one at76240
theorem at76241 : batch kept 76241 2 = true := by decide +kernel
theorem tested76241 : Done 76241 76243 := lane at76241
theorem at76243 : batch kept 76243 2 = true := by decide +kernel
theorem tested76243 : Done 76243 76245 := lane at76243
theorem at76245 : job kept 76245 = true := by decide +kernel
theorem tested76245 : Done 76245 76246 := one at76245
theorem at76246 : job kept 76246 = true := by decide +kernel
theorem tested76246 : Done 76246 76247 := one at76246
theorem at76247 : batch kept 76247 2 = true := by decide +kernel
theorem tested76247 : Done 76247 76249 := lane at76247
theorem at76249p0 : part 76249 0 = true := by decide +kernel
theorem at76249p1 : part 76249 1 = true := by decide +kernel
theorem at76249p2 : part 76249 2 = true := by decide +kernel
theorem at76249p3 : part 76249 3 = true := by decide +kernel
theorem tested76249 : Done 76249 76250 := one (join at76249p0 at76249p1 at76249p2 at76249p3)
theorem at76250 : batch kept 76250 2 = true := by decide +kernel
theorem tested76250 : Done 76250 76252 := lane at76250
theorem at76252 : job kept 76252 = true := by decide +kernel
theorem tested76252 : Done 76252 76253 := one at76252
theorem at76253 : batch kept 76253 2 = true := by decide +kernel
theorem tested76253 : Done 76253 76255 := lane at76253
theorem at76255 : batch kept 76255 2 = true := by decide +kernel
theorem tested76255 : Done 76255 76257 := lane at76255
theorem at76257 : job kept 76257 = true := by decide +kernel
theorem tested76257 : Done 76257 76258 := one at76257
theorem at76258 : batch kept 76258 2 = true := by decide +kernel
theorem tested76258 : Done 76258 76260 := lane at76258
theorem at76260 : job kept 76260 = true := by decide +kernel
theorem tested76260 : Done 76260 76261 := one at76260
theorem at76261 : batch kept 76261 3 = true := by decide +kernel
theorem tested76261 : Done 76261 76264 := lane at76261
theorem at76264p0 : part 76264 0 = true := by decide +kernel
theorem at76264p1 : part 76264 1 = true := by decide +kernel
theorem at76264p2 : part 76264 2 = true := by decide +kernel
theorem at76264p3 : part 76264 3 = true := by decide +kernel
theorem tested76264 : Done 76264 76265 := one (join at76264p0 at76264p1 at76264p2 at76264p3)
theorem at76265 : job kept 76265 = true := by decide +kernel
theorem tested76265 : Done 76265 76266 := one at76265
theorem at76266 : job kept 76266 = true := by decide +kernel
theorem tested76266 : Done 76266 76267 := one at76266
theorem at76267 : batch kept 76267 3 = true := by decide +kernel
theorem tested76267 : Done 76267 76270 := lane at76267
theorem at76270 : batch kept 76270 2 = true := by decide +kernel
theorem tested76270 : Done 76270 76272 := lane at76270
theorem at76272 : job kept 76272 = true := by decide +kernel
theorem tested76272 : Done 76272 76273 := one at76272
theorem at76273 : job kept 76273 = true := by decide +kernel
theorem tested76273 : Done 76273 76274 := one at76273
theorem at76274 : batch kept 76274 2 = true := by decide +kernel
theorem tested76274 : Done 76274 76276 := lane at76274
theorem at76276 : job kept 76276 = true := by decide +kernel
theorem tested76276 : Done 76276 76277 := one at76276
theorem at76277 : batch kept 76277 2 = true := by decide +kernel
theorem tested76277 : Done 76277 76279 := lane at76277
theorem at76279 : batch kept 76279 2 = true := by decide +kernel
theorem tested76279 : Done 76279 76281 := lane at76279
theorem at76281p0 : part 76281 0 = true := by decide +kernel
theorem at76281p1 : part 76281 1 = true := by decide +kernel
theorem at76281p2 : part 76281 2 = true := by decide +kernel
theorem at76281p3 : part 76281 3 = true := by decide +kernel
theorem tested76281 : Done 76281 76282 := one (join at76281p0 at76281p1 at76281p2 at76281p3)
theorem at76282 : batch kept 76282 2 = true := by decide +kernel
theorem tested76282 : Done 76282 76284 := lane at76282
theorem at76284 : job kept 76284 = true := by decide +kernel
theorem tested76284 : Done 76284 76285 := one at76284
theorem at76285 : batch kept 76285 2 = true := by decide +kernel
theorem tested76285 : Done 76285 76287 := lane at76285
theorem at76287 : job kept 76287 = true := by decide +kernel
theorem tested76287 : Done 76287 76288 := one at76287
theorem at76288 : job kept 76288 = true := by decide +kernel
theorem tested76288 : Done 76288 76289 := one at76288
theorem at76289 : batch kept 76289 2 = true := by decide +kernel
theorem tested76289 : Done 76289 76291 := lane at76289
theorem at76291 : batch kept 76291 3 = true := by decide +kernel
theorem tested76291 : Done 76291 76294 := lane at76291
theorem at76294 : job kept 76294 = true := by decide +kernel
theorem tested76294 : Done 76294 76295 := one at76294
theorem at76295 : batch kept 76295 2 = true := by decide +kernel
theorem tested76295 : Done 76295 76297 := lane at76295
theorem at76297 : job kept 76297 = true := by decide +kernel
theorem tested76297 : Done 76297 76298 := one at76297
theorem at76298 : batch kept 76298 2 = true := by decide +kernel
theorem tested76298 : Done 76298 76300 := lane at76298
theorem at76300 : job kept 76300 = true := by decide +kernel
theorem tested76300 : Done 76300 76301 := one at76300
theorem at76301 : batch kept 76301 3 = true := by decide +kernel
theorem tested76301 : Done 76301 76304 := lane at76301
theorem at76304 : job kept 76304 = true := by decide +kernel
theorem tested76304 : Done 76304 76305 := one at76304
theorem at76305 : job kept 76305 = true := by decide +kernel
theorem tested76305 : Done 76305 76306 := one at76305
theorem at76306 : job kept 76306 = true := by decide +kernel
theorem tested76306 : Done 76306 76307 := one at76306
theorem at76307 : job kept 76307 = true := by decide +kernel
theorem tested76307 : Done 76307 76308 := one at76307
theorem at76308 : job kept 76308 = true := by decide +kernel
theorem tested76308 : Done 76308 76309 := one at76308
theorem at76309 : job kept 76309 = true := by decide +kernel
theorem tested76309 : Done 76309 76310 := one at76309
theorem at76310 : batch kept 76310 2 = true := by decide +kernel
theorem tested76310 : Done 76310 76312 := lane at76310
theorem at76312 : job kept 76312 = true := by decide +kernel
theorem tested76312 : Done 76312 76313 := one at76312
theorem at76313 : batch kept 76313 2 = true := by decide +kernel
theorem tested76313 : Done 76313 76315 := lane at76313
theorem at76315 : job kept 76315 = true := by decide +kernel
theorem tested76315 : Done 76315 76316 := one at76315
theorem at76316 : batch kept 76316 2 = true := by decide +kernel
theorem tested76316 : Done 76316 76318 := lane at76316
theorem at76318 : batch kept 76318 2 = true := by decide +kernel
theorem tested76318 : Done 76318 76320 := lane at76318
theorem at76320 : job kept 76320 = true := by decide +kernel
theorem tested76320 : Done 76320 76321 := one at76320
theorem at76321p0 : part 76321 0 = true := by decide +kernel
theorem at76321p1 : part 76321 1 = true := by decide +kernel
theorem at76321p2 : part 76321 2 = true := by decide +kernel
theorem at76321p3 : part 76321 3 = true := by decide +kernel
theorem tested76321 : Done 76321 76322 := one (join at76321p0 at76321p1 at76321p2 at76321p3)
theorem at76322 : batch kept 76322 2 = true := by decide +kernel
theorem tested76322 : Done 76322 76324 := lane at76322
theorem at76324 : job kept 76324 = true := by decide +kernel
theorem tested76324 : Done 76324 76325 := one at76324
theorem at76325 : batch kept 76325 2 = true := by decide +kernel
theorem tested76325 : Done 76325 76327 := lane at76325
theorem at76327 : batch kept 76327 2 = true := by decide +kernel
theorem tested76327 : Done 76327 76329 := lane at76327
theorem at76329 : job kept 76329 = true := by decide +kernel
theorem tested76329 : Done 76329 76330 := one at76329
theorem at76330 : job kept 76330 = true := by decide +kernel
theorem tested76330 : Done 76330 76331 := one at76330
theorem at76331 : batch kept 76331 3 = true := by decide +kernel
theorem tested76331 : Done 76331 76334 := lane at76331
theorem at76334 : batch kept 76334 2 = true := by decide +kernel
theorem tested76334 : Done 76334 76336 := lane at76334
theorem at76336p0 : part 76336 0 = true := by decide +kernel
theorem at76336p1 : part 76336 1 = true := by decide +kernel
theorem at76336p2 : part 76336 2 = true := by decide +kernel
theorem at76336p3 : part 76336 3 = true := by decide +kernel
theorem tested76336 : Done 76336 76337 := one (join at76336p0 at76336p1 at76336p2 at76336p3)
theorem at76337 : batch kept 76337 2 = true := by decide +kernel
theorem tested76337 : Done 76337 76339 := lane at76337
theorem at76339 : batch kept 76339 2 = true := by decide +kernel
theorem tested76339 : Done 76339 76341 := lane at76339
theorem at76341 : job kept 76341 = true := by decide +kernel
theorem tested76341 : Done 76341 76342 := one at76341
theorem at76342 : batch kept 76342 2 = true := by decide +kernel
theorem tested76342 : Done 76342 76344 := lane at76342
theorem at76344 : job kept 76344 = true := by decide +kernel
theorem tested76344 : Done 76344 76345 := one at76344
theorem at76345 : job kept 76345 = true := by decide +kernel
theorem tested76345 : Done 76345 76346 := one at76345
theorem at76346 : batch kept 76346 2 = true := by decide +kernel
theorem tested76346 : Done 76346 76348 := lane at76346
theorem at76348 : job kept 76348 = true := by decide +kernel
theorem tested76348 : Done 76348 76349 := one at76348
theorem at76349 : batch kept 76349 2 = true := by decide +kernel
theorem tested76349 : Done 76349 76351 := lane at76349
theorem at76351 : job kept 76351 = true := by decide +kernel
theorem tested76351 : Done 76351 76352 := one at76351
theorem at76352 : batch kept 76352 2 = true := by decide +kernel
theorem tested76352 : Done 76352 76354 := lane at76352
theorem at76354 : job kept 76354 = true := by decide +kernel
theorem tested76354 : Done 76354 76355 := one at76354
theorem at76355 : job kept 76355 = true := by decide +kernel
theorem tested76355 : Done 76355 76356 := one at76355
theorem at76356 : job kept 76356 = true := by decide +kernel
theorem tested76356 : Done 76356 76357 := one at76356
theorem at76357 : batch kept 76357 3 = true := by decide +kernel
theorem tested76357 : Done 76357 76360 := lane at76357
theorem at76360 : job kept 76360 = true := by decide +kernel
theorem tested76360 : Done 76360 76361 := one at76360
theorem at76361 : job kept 76361 = true := by decide +kernel
theorem tested76361 : Done 76361 76362 := one at76361
theorem at76362 : batch kept 76362 2 = true := by decide +kernel
theorem tested76362 : Done 76362 76364 := lane at76362
theorem at76364 : batch kept 76364 2 = true := by decide +kernel
theorem tested76364 : Done 76364 76366 := lane at76364
theorem at76366 : job kept 76366 = true := by decide +kernel
theorem tested76366 : Done 76366 76367 := one at76366
theorem at76367 : batch kept 76367 2 = true := by decide +kernel
theorem tested76367 : Done 76367 76369 := lane at76367
theorem at76369p0 : part 76369 0 = true := by decide +kernel
theorem at76369p1 : part 76369 1 = true := by decide +kernel
theorem at76369p2 : part 76369 2 = true := by decide +kernel
theorem at76369p3 : part 76369 3 = true := by decide +kernel
theorem tested76369 : Done 76369 76370 := one (join at76369p0 at76369p1 at76369p2 at76369p3)
theorem at76370 : batch kept 76370 2 = true := by decide +kernel
theorem tested76370 : Done 76370 76372 := lane at76370
theorem at76372 : job kept 76372 = true := by decide +kernel
theorem tested76372 : Done 76372 76373 := one at76372
theorem at76373 : batch kept 76373 2 = true := by decide +kernel
theorem tested76373 : Done 76373 76375 := lane at76373
theorem at76375 : batch kept 76375 2 = true := by decide +kernel
theorem tested76375 : Done 76375 76377 := lane at76375
theorem at76377 : job kept 76377 = true := by decide +kernel
theorem tested76377 : Done 76377 76378 := one at76377
theorem at76378 : job kept 76378 = true := by decide +kernel
theorem tested76378 : Done 76378 76379 := one at76378
theorem at76379 : batch kept 76379 2 = true := by decide +kernel
theorem tested76379 : Done 76379 76381 := lane at76379
theorem at76381 : batch kept 76381 3 = true := by decide +kernel
theorem tested76381 : Done 76381 76384 := lane at76381
theorem at76384 : job kept 76384 = true := by decide +kernel
theorem tested76384 : Done 76384 76385 := one at76384
theorem at76385 : job kept 76385 = true := by decide +kernel
theorem tested76385 : Done 76385 76386 := one at76385
theorem at76386 : job kept 76386 = true := by decide +kernel
theorem tested76386 : Done 76386 76387 := one at76386
theorem at76387 : batch kept 76387 3 = true := by decide +kernel
theorem tested76387 : Done 76387 76390 := lane at76387
theorem at76390 : job kept 76390 = true := by decide +kernel
theorem tested76390 : Done 76390 76391 := one at76390
theorem at76391 : batch kept 76391 2 = true := by decide +kernel
theorem tested76391 : Done 76391 76393 := lane at76391
theorem at76393 : job kept 76393 = true := by decide +kernel
theorem tested76393 : Done 76393 76394 := one at76393
theorem at76394 : batch kept 76394 2 = true := by decide +kernel
theorem tested76394 : Done 76394 76396 := lane at76394
theorem at76396 : job kept 76396 = true := by decide +kernel
theorem tested76396 : Done 76396 76397 := one at76396
theorem at76397 : batch kept 76397 2 = true := by decide +kernel
theorem tested76397 : Done 76397 76399 := lane at76397
theorem at76399 : job kept 76399 = true := by decide +kernel
theorem tested76399 : Done 76399 76400 := one at76399
theorem at76400 : job kept 76400 = true := by decide +kernel
theorem tested76400 : Done 76400 76401 := one at76400
theorem at76401 : job kept 76401 = true := by decide +kernel
theorem tested76401 : Done 76401 76402 := one at76401
theorem at76402 : batch kept 76402 2 = true := by decide +kernel
theorem tested76402 : Done 76402 76404 := lane at76402
theorem at76404 : job kept 76404 = true := by decide +kernel
theorem tested76404 : Done 76404 76405 := one at76404
theorem at76405 : batch kept 76405 2 = true := by decide +kernel
theorem tested76405 : Done 76405 76407 := lane at76405
theorem at76407 : job kept 76407 = true := by decide +kernel
theorem tested76407 : Done 76407 76408 := one at76407
theorem at76408 : job kept 76408 = true := by decide +kernel
theorem tested76408 : Done 76408 76409 := one at76408
theorem at76409 : batch kept 76409 2 = true := by decide +kernel
theorem tested76409 : Done 76409 76411 := lane at76409
theorem at76411 : job kept 76411 = true := by decide +kernel
theorem tested76411 : Done 76411 76412 := one at76411
theorem at76412 : batch kept 76412 2 = true := by decide +kernel
theorem tested76412 : Done 76412 76414 := lane at76412
theorem at76414 : job kept 76414 = true := by decide +kernel
theorem tested76414 : Done 76414 76415 := one at76414
theorem at76415 : job kept 76415 = true := by decide +kernel
theorem tested76415 : Done 76415 76416 := one at76415
theorem at76416 : job kept 76416 = true := by decide +kernel
theorem tested76416 : Done 76416 76417 := one at76416
theorem at76417 : job kept 76417 = true := by decide +kernel
theorem tested76417 : Done 76417 76418 := one at76417
theorem at76418 : batch kept 76418 2 = true := by decide +kernel
theorem tested76418 : Done 76418 76420 := lane at76418
theorem at76420p0 : part 76420 0 = true := by decide +kernel
theorem at76420p1 : part 76420 1 = true := by decide +kernel
theorem at76420p2 : part 76420 2 = true := by decide +kernel
theorem at76420p3 : part 76420 3 = true := by decide +kernel
theorem tested76420 : Done 76420 76421 := one (join at76420p0 at76420p1 at76420p2 at76420p3)
theorem at76421 : batch kept 76421 4 = true := by decide +kernel
theorem tested76421 : Done 76421 76425 := lane at76421
theorem at76425 : job kept 76425 = true := by decide +kernel
theorem tested76425 : Done 76425 76426 := one at76425
theorem at76426 : job kept 76426 = true := by decide +kernel
theorem tested76426 : Done 76426 76427 := one at76426
theorem at76427 : batch kept 76427 2 = true := by decide +kernel
theorem tested76427 : Done 76427 76429 := lane at76427
theorem at76429 : batch kept 76429 3 = true := by decide +kernel
theorem tested76429 : Done 76429 76432 := lane at76429
theorem at76432 : job kept 76432 = true := by decide +kernel
theorem tested76432 : Done 76432 76433 := one at76432
theorem at76433 : job kept 76433 = true := by decide +kernel
theorem tested76433 : Done 76433 76434 := one at76433
theorem at76434 : job kept 76434 = true := by decide +kernel
theorem tested76434 : Done 76434 76435 := one at76434
theorem at76435 : job kept 76435 = true := by decide +kernel
theorem tested76435 : Done 76435 76436 := one at76435
theorem at76436 : batch kept 76436 2 = true := by decide +kernel
theorem tested76436 : Done 76436 76438 := lane at76436
theorem at76438 : batch kept 76438 2 = true := by decide +kernel
theorem tested76438 : Done 76438 76440 := lane at76438
theorem at76440 : job kept 76440 = true := by decide +kernel
theorem tested76440 : Done 76440 76441 := one at76440
theorem at76441p0 : part 76441 0 = true := by decide +kernel
theorem at76441p1 : part 76441 1 = true := by decide +kernel
theorem at76441p2 : part 76441 2 = true := by decide +kernel
theorem at76441p3 : part 76441 3 = true := by decide +kernel
theorem tested76441 : Done 76441 76442 := one (join at76441p0 at76441p1 at76441p2 at76441p3)
theorem at76442 : batch kept 76442 2 = true := by decide +kernel
theorem tested76442 : Done 76442 76444 := lane at76442
theorem at76444 : job kept 76444 = true := by decide +kernel
theorem tested76444 : Done 76444 76445 := one at76444
theorem at76445 : batch kept 76445 2 = true := by decide +kernel
theorem tested76445 : Done 76445 76447 := lane at76445
theorem at76447 : batch kept 76447 2 = true := by decide +kernel
theorem tested76447 : Done 76447 76449 := lane at76447
theorem at76449 : job kept 76449 = true := by decide +kernel
theorem tested76449 : Done 76449 76450 := one at76449
theorem at76450 : batch kept 76450 2 = true := by decide +kernel
theorem tested76450 : Done 76450 76452 := lane at76450
theorem at76452 : job kept 76452 = true := by decide +kernel
theorem tested76452 : Done 76452 76453 := one at76452
theorem at76453 : batch kept 76453 3 = true := by decide +kernel
theorem tested76453 : Done 76453 76456 := lane at76453
theorem at76456p0 : part 76456 0 = true := by decide +kernel
theorem at76456p1 : part 76456 1 = true := by decide +kernel
theorem at76456p2 : part 76456 2 = true := by decide +kernel
theorem at76456p3 : part 76456 3 = true := by decide +kernel
theorem tested76456 : Done 76456 76457 := one (join at76456p0 at76456p1 at76456p2 at76456p3)
theorem at76457 : batch kept 76457 2 = true := by decide +kernel
theorem tested76457 : Done 76457 76459 := lane at76457
theorem at76459 : batch kept 76459 2 = true := by decide +kernel
theorem tested76459 : Done 76459 76461 := lane at76459
theorem at76461 : job kept 76461 = true := by decide +kernel
theorem tested76461 : Done 76461 76462 := one at76461
theorem at76462 : job kept 76462 = true := by decide +kernel
theorem tested76462 : Done 76462 76463 := one at76462
theorem at76463 : batch kept 76463 2 = true := by decide +kernel
theorem tested76463 : Done 76463 76465 := lane at76463
theorem at76465 : job kept 76465 = true := by decide +kernel
theorem tested76465 : Done 76465 76466 := one at76465
theorem at76466 : batch kept 76466 2 = true := by decide +kernel
theorem tested76466 : Done 76466 76468 := lane at76466
theorem at76468 : job kept 76468 = true := by decide +kernel
theorem tested76468 : Done 76468 76469 := one at76468
theorem at76469 : job kept 76469 = true := by decide +kernel
theorem tested76469 : Done 76469 76470 := one at76469
theorem at76470 : job kept 76470 = true := by decide +kernel
theorem tested76470 : Done 76470 76471 := one at76470
theorem at76471 : batch kept 76471 2 = true := by decide +kernel
theorem tested76471 : Done 76471 76473 := lane at76471
theorem at76473 : job kept 76473 = true := by decide +kernel
theorem tested76473 : Done 76473 76474 := one at76473
theorem at76474 : job kept 76474 = true := by decide +kernel
theorem tested76474 : Done 76474 76475 := one at76474
theorem at76475 : job kept 76475 = true := by decide +kernel
theorem tested76475 : Done 76475 76476 := one at76475
theorem at76476 : job kept 76476 = true := by decide +kernel
theorem tested76476 : Done 76476 76477 := one at76476
theorem at76477 : batch kept 76477 3 = true := by decide +kernel
theorem tested76477 : Done 76477 76480 := lane at76477
theorem at76480 : job kept 76480 = true := by decide +kernel
theorem tested76480 : Done 76480 76481 := one at76480
theorem at76481 : batch kept 76481 2 = true := by decide +kernel
theorem tested76481 : Done 76481 76483 := lane at76481
theorem at76483 : job kept 76483 = true := by decide +kernel
theorem tested76483 : Done 76483 76484 := one at76483
theorem at76484 : batch kept 76484 2 = true := by decide +kernel
theorem tested76484 : Done 76484 76486 := lane at76484
theorem at76486 : job kept 76486 = true := by decide +kernel
theorem tested76486 : Done 76486 76487 := one at76486
theorem at76487 : batch kept 76487 2 = true := by decide +kernel
theorem tested76487 : Done 76487 76489 := lane at76487

theorem page76117 : Done 76117 76489 :=
  (pair (pair (pair (pair (pair (pair (pair tested76117 (pair tested76119 tested76120)) (pair (pair tested76121 tested76124) (pair tested76126 tested76127))) (pair (pair (pair tested76129 tested76130) (pair tested76132 tested76133)) (pair (pair tested76134 tested76135) (pair tested76137 tested76138)))) (pair (pair (pair (pair tested76139 tested76140) (pair tested76141 tested76142)) (pair (pair tested76144 tested76145) (pair tested76146 tested76147))) (pair (pair (pair tested76149 tested76150) (pair tested76152 tested76153)) (pair (pair tested76154 tested76156) (pair tested76157 tested76159))))) (pair (pair (pair (pair tested76160 (pair tested76161 tested76162)) (pair (pair tested76164 tested76165) (pair tested76168 tested76169))) (pair (pair (pair tested76170 tested76172) (pair tested76174 tested76175)) (pair (pair tested76176 tested76177) (pair tested76178 tested76180)))) (pair (pair (pair (pair tested76181 tested76183) (pair tested76185 tested76186)) (pair (pair tested76187 tested76189) (pair tested76190 tested76192))) (pair (pair (pair tested76193 tested76194) (pair tested76195 tested76197)) (pair (pair tested76200 tested76201) (pair tested76202 tested76204)))))) (pair (pair (pair (pair (pair tested76205 (pair tested76208 tested76209)) (pair (pair tested76210 tested76211) (pair tested76214 tested76216))) (pair (pair (pair tested76217 tested76219) (pair tested76221 tested76222)) (pair (pair tested76224 tested76225) (pair tested76226 tested76228)))) (pair (pair (pair (pair tested76229 tested76231) (pair tested76232 tested76234)) (pair (pair tested76235 tested76236) (pair tested76237 tested76240))) (pair (pair (pair tested76241 tested76243) (pair tested76245 tested76246)) (pair (pair tested76247 tested76249) (pair tested76250 tested76252))))) (pair (pair (pair (pair tested76253 (pair tested76255 tested76257)) (pair (pair tested76258 tested76260) (pair tested76261 tested76264))) (pair (pair (pair tested76265 tested76266) (pair tested76267 tested76270)) (pair (pair tested76272 tested76273) (pair tested76274 tested76276)))) (pair (pair (pair (pair tested76277 tested76279) (pair tested76281 tested76282)) (pair (pair tested76284 tested76285) (pair tested76287 tested76288))) (pair (pair (pair tested76289 tested76291) (pair tested76294 tested76295)) (pair (pair tested76297 tested76298) (pair tested76300 tested76301))))))) (pair (pair (pair (pair (pair (pair tested76304 (pair tested76305 tested76306)) (pair (pair tested76307 tested76308) (pair tested76309 tested76310))) (pair (pair (pair tested76312 tested76313) (pair tested76315 tested76316)) (pair (pair tested76318 tested76320) (pair tested76321 tested76322)))) (pair (pair (pair (pair tested76324 tested76325) (pair tested76327 tested76329)) (pair (pair tested76330 tested76331) (pair tested76334 tested76336))) (pair (pair (pair tested76337 tested76339) (pair tested76341 tested76342)) (pair (pair tested76344 tested76345) (pair tested76346 tested76348))))) (pair (pair (pair (pair tested76349 (pair tested76351 tested76352)) (pair (pair tested76354 tested76355) (pair tested76356 tested76357))) (pair (pair (pair tested76360 tested76361) (pair tested76362 tested76364)) (pair (pair tested76366 tested76367) (pair tested76369 tested76370)))) (pair (pair (pair (pair tested76372 tested76373) (pair tested76375 tested76377)) (pair (pair tested76378 tested76379) (pair tested76381 tested76384))) (pair (pair (pair tested76385 tested76386) (pair tested76387 tested76390)) (pair (pair tested76391 tested76393) (pair tested76394 tested76396)))))) (pair (pair (pair (pair (pair tested76397 (pair tested76399 tested76400)) (pair (pair tested76401 tested76402) (pair tested76404 tested76405))) (pair (pair (pair tested76407 tested76408) (pair tested76409 tested76411)) (pair (pair tested76412 tested76414) (pair tested76415 tested76416)))) (pair (pair (pair (pair tested76417 tested76418) (pair tested76420 tested76421)) (pair (pair tested76425 tested76426) (pair tested76427 tested76429))) (pair (pair (pair tested76432 tested76433) (pair tested76434 tested76435)) (pair (pair tested76436 tested76438) (pair tested76440 tested76441))))) (pair (pair (pair (pair tested76442 (pair tested76444 tested76445)) (pair (pair tested76447 tested76449) (pair tested76450 tested76452))) (pair (pair (pair tested76453 tested76456) (pair tested76457 tested76459)) (pair (pair tested76461 tested76462) (pair tested76463 tested76465)))) (pair (pair (pair (pair tested76466 tested76468) (pair tested76469 tested76470)) (pair (pair tested76471 tested76473) (pair tested76474 tested76475))) (pair (pair (pair tested76476 tested76477) (pair tested76480 tested76481)) (pair (pair tested76483 tested76484) (pair tested76486 tested76487))))))))

end A366724.Junco
#print axioms A366724.Junco.page76117
