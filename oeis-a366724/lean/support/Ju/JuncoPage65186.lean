import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at65186 : batch kept 65186 2 = true := by decide +kernel
theorem tested65186 : Done 65186 65188 := lane at65186
theorem at65188 : job kept 65188 = true := by decide +kernel
theorem tested65188 : Done 65188 65189 := one at65188
theorem at65189 : job kept 65189 = true := by decide +kernel
theorem tested65189 : Done 65189 65190 := one at65189
theorem at65190 : job kept 65190 = true := by decide +kernel
theorem tested65190 : Done 65190 65191 := one at65190
theorem at65191 : job kept 65191 = true := by decide +kernel
theorem tested65191 : Done 65191 65192 := one at65191
theorem at65192 : job kept 65192 = true := by decide +kernel
theorem tested65192 : Done 65192 65193 := one at65192
theorem at65193 : job kept 65193 = true := by decide +kernel
theorem tested65193 : Done 65193 65194 := one at65193
theorem at65194 : job kept 65194 = true := by decide +kernel
theorem tested65194 : Done 65194 65195 := one at65194
theorem at65195 : job kept 65195 = true := by decide +kernel
theorem tested65195 : Done 65195 65196 := one at65195
theorem at65196 : job kept 65196 = true := by decide +kernel
theorem tested65196 : Done 65196 65197 := one at65196
theorem at65197 : batch kept 65197 2 = true := by decide +kernel
theorem tested65197 : Done 65197 65199 := lane at65197
theorem at65199 : job kept 65199 = true := by decide +kernel
theorem tested65199 : Done 65199 65200 := one at65199
theorem at65200p0 : part 65200 0 = true := by decide +kernel
theorem at65200p1 : part 65200 1 = true := by decide +kernel
theorem at65200p2 : part 65200 2 = true := by decide +kernel
theorem at65200p3 : part 65200 3 = true := by decide +kernel
theorem tested65200 : Done 65200 65201 := one (join at65200p0 at65200p1 at65200p2 at65200p3)
theorem at65201 : batch kept 65201 2 = true := by decide +kernel
theorem tested65201 : Done 65201 65203 := lane at65201
theorem at65203 : job kept 65203 = true := by decide +kernel
theorem tested65203 : Done 65203 65204 := one at65203
theorem at65204 : batch kept 65204 2 = true := by decide +kernel
theorem tested65204 : Done 65204 65206 := lane at65204
theorem at65206p0 : part 65206 0 = true := by decide +kernel
theorem at65206p1 : part 65206 1 = true := by decide +kernel
theorem at65206p2 : part 65206 2 = true := by decide +kernel
theorem at65206p3 : part 65206 3 = true := by decide +kernel
theorem tested65206 : Done 65206 65207 := one (join at65206p0 at65206p1 at65206p2 at65206p3)
theorem at65207 : batch kept 65207 2 = true := by decide +kernel
theorem tested65207 : Done 65207 65209 := lane at65207
theorem at65209p0 : part 65209 0 = true := by decide +kernel
theorem at65209p1 : part 65209 1 = true := by decide +kernel
theorem at65209p2 : part 65209 2 = true := by decide +kernel
theorem at65209p3 : part 65209 3 = true := by decide +kernel
theorem tested65209 : Done 65209 65210 := one (join at65209p0 at65209p1 at65209p2 at65209p3)
theorem at65210 : batch kept 65210 2 = true := by decide +kernel
theorem tested65210 : Done 65210 65212 := lane at65210
theorem at65212 : job kept 65212 = true := by decide +kernel
theorem tested65212 : Done 65212 65213 := one at65212
theorem at65213 : job kept 65213 = true := by decide +kernel
theorem tested65213 : Done 65213 65214 := one at65213
theorem at65214 : job kept 65214 = true := by decide +kernel
theorem tested65214 : Done 65214 65215 := one at65214
theorem at65215 : batch kept 65215 2 = true := by decide +kernel
theorem tested65215 : Done 65215 65217 := lane at65215
theorem at65217 : job kept 65217 = true := by decide +kernel
theorem tested65217 : Done 65217 65218 := one at65217
theorem at65218 : job kept 65218 = true := by decide +kernel
theorem tested65218 : Done 65218 65219 := one at65218
theorem at65219 : job kept 65219 = true := by decide +kernel
theorem tested65219 : Done 65219 65220 := one at65219
theorem at65220p0 : part 65220 0 = true := by decide +kernel
theorem at65220p1 : part 65220 1 = true := by decide +kernel
theorem at65220p2 : part 65220 2 = true := by decide +kernel
theorem at65220p3 : part 65220 3 = true := by decide +kernel
theorem tested65220 : Done 65220 65221 := one (join at65220p0 at65220p1 at65220p2 at65220p3)
theorem at65221 : job kept 65221 = true := by decide +kernel
theorem tested65221 : Done 65221 65222 := one at65221
theorem at65222 : batch kept 65222 2 = true := by decide +kernel
theorem tested65222 : Done 65222 65224 := lane at65222
theorem at65224p0 : part 65224 0 = true := by decide +kernel
theorem at65224p1 : part 65224 1 = true := by decide +kernel
theorem at65224p2 : part 65224 2 = true := by decide +kernel
theorem at65224p3 : part 65224 3 = true := by decide +kernel
theorem tested65224 : Done 65224 65225 := one (join at65224p0 at65224p1 at65224p2 at65224p3)
theorem at65225 : job kept 65225 = true := by decide +kernel
theorem tested65225 : Done 65225 65226 := one at65225
theorem at65226 : job kept 65226 = true := by decide +kernel
theorem tested65226 : Done 65226 65227 := one at65226
theorem at65227 : batch kept 65227 2 = true := by decide +kernel
theorem tested65227 : Done 65227 65229 := lane at65227
theorem at65229 : job kept 65229 = true := by decide +kernel
theorem tested65229 : Done 65229 65230 := one at65229
theorem at65230 : job kept 65230 = true := by decide +kernel
theorem tested65230 : Done 65230 65231 := one at65230
theorem at65231 : job kept 65231 = true := by decide +kernel
theorem tested65231 : Done 65231 65232 := one at65231
theorem at65232 : job kept 65232 = true := by decide +kernel
theorem tested65232 : Done 65232 65233 := one at65232
theorem at65233 : job kept 65233 = true := by decide +kernel
theorem tested65233 : Done 65233 65234 := one at65233
theorem at65234 : batch kept 65234 2 = true := by decide +kernel
theorem tested65234 : Done 65234 65236 := lane at65234
theorem at65236p0 : part 65236 0 = true := by decide +kernel
theorem at65236p1 : part 65236 1 = true := by decide +kernel
theorem at65236p2 : part 65236 2 = true := by decide +kernel
theorem at65236p3 : part 65236 3 = true := by decide +kernel
theorem tested65236 : Done 65236 65237 := one (join at65236p0 at65236p1 at65236p2 at65236p3)
theorem at65237 : batch kept 65237 2 = true := by decide +kernel
theorem tested65237 : Done 65237 65239 := lane at65237
theorem at65239 : job kept 65239 = true := by decide +kernel
theorem tested65239 : Done 65239 65240 := one at65239
theorem at65240 : job kept 65240 = true := by decide +kernel
theorem tested65240 : Done 65240 65241 := one at65240
theorem at65241p0 : part 65241 0 = true := by decide +kernel
theorem at65241p1 : part 65241 1 = true := by decide +kernel
theorem at65241p2 : part 65241 2 = true := by decide +kernel
theorem at65241p3 : part 65241 3 = true := by decide +kernel
theorem tested65241 : Done 65241 65242 := one (join at65241p0 at65241p1 at65241p2 at65241p3)
theorem at65242 : job kept 65242 = true := by decide +kernel
theorem tested65242 : Done 65242 65243 := one at65242
theorem at65243 : job kept 65243 = true := by decide +kernel
theorem tested65243 : Done 65243 65244 := one at65243
theorem at65244 : job kept 65244 = true := by decide +kernel
theorem tested65244 : Done 65244 65245 := one at65244
theorem at65245 : batch kept 65245 2 = true := by decide +kernel
theorem tested65245 : Done 65245 65247 := lane at65245
theorem at65247 : job kept 65247 = true := by decide +kernel
theorem tested65247 : Done 65247 65248 := one at65247
theorem at65248 : job kept 65248 = true := by decide +kernel
theorem tested65248 : Done 65248 65249 := one at65248
theorem at65249 : job kept 65249 = true := by decide +kernel
theorem tested65249 : Done 65249 65250 := one at65249
theorem at65250 : job kept 65250 = true := by decide +kernel
theorem tested65250 : Done 65250 65251 := one at65250
theorem at65251 : batch kept 65251 2 = true := by decide +kernel
theorem tested65251 : Done 65251 65253 := lane at65251
theorem at65253 : job kept 65253 = true := by decide +kernel
theorem tested65253 : Done 65253 65254 := one at65253
theorem at65254 : job kept 65254 = true := by decide +kernel
theorem tested65254 : Done 65254 65255 := one at65254
theorem at65255 : job kept 65255 = true := by decide +kernel
theorem tested65255 : Done 65255 65256 := one at65255
theorem at65256p0 : part 65256 0 = true := by decide +kernel
theorem at65256p1 : part 65256 1 = true := by decide +kernel
theorem at65256p2 : part 65256 2 = true := by decide +kernel
theorem at65256p3 : part 65256 3 = true := by decide +kernel
theorem tested65256 : Done 65256 65257 := one (join at65256p0 at65256p1 at65256p2 at65256p3)
theorem at65257 : job kept 65257 = true := by decide +kernel
theorem tested65257 : Done 65257 65258 := one at65257
theorem at65258 : batch kept 65258 2 = true := by decide +kernel
theorem tested65258 : Done 65258 65260 := lane at65258
theorem at65260p0 : part 65260 0 = true := by decide +kernel
theorem at65260p1 : part 65260 1 = true := by decide +kernel
theorem at65260p2 : part 65260 2 = true := by decide +kernel
theorem at65260p3 : part 65260 3 = true := by decide +kernel
theorem tested65260 : Done 65260 65261 := one (join at65260p0 at65260p1 at65260p2 at65260p3)
theorem at65261 : batch kept 65261 2 = true := by decide +kernel
theorem tested65261 : Done 65261 65263 := lane at65261
theorem at65263 : batch kept 65263 2 = true := by decide +kernel
theorem tested65263 : Done 65263 65265 := lane at65263
theorem at65265 : job kept 65265 = true := by decide +kernel
theorem tested65265 : Done 65265 65266 := one at65265
theorem at65266 : job kept 65266 = true := by decide +kernel
theorem tested65266 : Done 65266 65267 := one at65266
theorem at65267 : batch kept 65267 2 = true := by decide +kernel
theorem tested65267 : Done 65267 65269 := lane at65267
theorem at65269 : job kept 65269 = true := by decide +kernel
theorem tested65269 : Done 65269 65270 := one at65269
theorem at65270 : batch kept 65270 2 = true := by decide +kernel
theorem tested65270 : Done 65270 65272 := lane at65270
theorem at65272 : job kept 65272 = true := by decide +kernel
theorem tested65272 : Done 65272 65273 := one at65272
theorem at65273 : job kept 65273 = true := by decide +kernel
theorem tested65273 : Done 65273 65274 := one at65273
theorem at65274 : job kept 65274 = true := by decide +kernel
theorem tested65274 : Done 65274 65275 := one at65274
theorem at65275 : job kept 65275 = true := by decide +kernel
theorem tested65275 : Done 65275 65276 := one at65275
theorem at65276 : batch kept 65276 2 = true := by decide +kernel
theorem tested65276 : Done 65276 65278 := lane at65276
theorem at65278 : batch kept 65278 2 = true := by decide +kernel
theorem tested65278 : Done 65278 65280 := lane at65278
theorem at65280 : job kept 65280 = true := by decide +kernel
theorem tested65280 : Done 65280 65281 := one at65280
theorem at65281p0 : part 65281 0 = true := by decide +kernel
theorem at65281p1 : part 65281 1 = true := by decide +kernel
theorem at65281p2 : part 65281 2 = true := by decide +kernel
theorem at65281p3 : part 65281 3 = true := by decide +kernel
theorem tested65281 : Done 65281 65282 := one (join at65281p0 at65281p1 at65281p2 at65281p3)
theorem at65282 : batch kept 65282 2 = true := by decide +kernel
theorem tested65282 : Done 65282 65284 := lane at65282
theorem at65284p0 : part 65284 0 = true := by decide +kernel
theorem at65284p1 : part 65284 1 = true := by decide +kernel
theorem at65284p2 : part 65284 2 = true := by decide +kernel
theorem at65284p3 : part 65284 3 = true := by decide +kernel
theorem tested65284 : Done 65284 65285 := one (join at65284p0 at65284p1 at65284p2 at65284p3)
theorem at65285 : batch kept 65285 2 = true := by decide +kernel
theorem tested65285 : Done 65285 65287 := lane at65285
theorem at65287 : batch kept 65287 2 = true := by decide +kernel
theorem tested65287 : Done 65287 65289 := lane at65287
theorem at65289 : job kept 65289 = true := by decide +kernel
theorem tested65289 : Done 65289 65290 := one at65289
theorem at65290 : job kept 65290 = true := by decide +kernel
theorem tested65290 : Done 65290 65291 := one at65290
theorem at65291 : batch kept 65291 2 = true := by decide +kernel
theorem tested65291 : Done 65291 65293 := lane at65291
theorem at65293 : batch kept 65293 2 = true := by decide +kernel
theorem tested65293 : Done 65293 65295 := lane at65293
theorem at65295 : job kept 65295 = true := by decide +kernel
theorem tested65295 : Done 65295 65296 := one at65295
theorem at65296p0 : part 65296 0 = true := by decide +kernel
theorem at65296p1 : part 65296 1 = true := by decide +kernel
theorem at65296p2 : part 65296 2 = true := by decide +kernel
theorem at65296p3 : part 65296 3 = true := by decide +kernel
theorem tested65296 : Done 65296 65297 := one (join at65296p0 at65296p1 at65296p2 at65296p3)
theorem at65297 : job kept 65297 = true := by decide +kernel
theorem tested65297 : Done 65297 65298 := one at65297
theorem at65298 : job kept 65298 = true := by decide +kernel
theorem tested65298 : Done 65298 65299 := one at65298
theorem at65299 : job kept 65299 = true := by decide +kernel
theorem tested65299 : Done 65299 65300 := one at65299
theorem at65300 : batch kept 65300 2 = true := by decide +kernel
theorem tested65300 : Done 65300 65302 := lane at65300
theorem at65302 : job kept 65302 = true := by decide +kernel
theorem tested65302 : Done 65302 65303 := one at65302
theorem at65303 : job kept 65303 = true := by decide +kernel
theorem tested65303 : Done 65303 65304 := one at65303
theorem at65304 : job kept 65304 = true := by decide +kernel
theorem tested65304 : Done 65304 65305 := one at65304
theorem at65305p0 : part 65305 0 = true := by decide +kernel
theorem at65305p1 : part 65305 1 = true := by decide +kernel
theorem at65305p2 : part 65305 2 = true := by decide +kernel
theorem at65305p3 : part 65305 3 = true := by decide +kernel
theorem tested65305 : Done 65305 65306 := one (join at65305p0 at65305p1 at65305p2 at65305p3)
theorem at65306 : batch kept 65306 2 = true := by decide +kernel
theorem tested65306 : Done 65306 65308 := lane at65306
theorem at65308 : job kept 65308 = true := by decide +kernel
theorem tested65308 : Done 65308 65309 := one at65308
theorem at65309 : batch kept 65309 2 = true := by decide +kernel
theorem tested65309 : Done 65309 65311 := lane at65309
theorem at65311 : job kept 65311 = true := by decide +kernel
theorem tested65311 : Done 65311 65312 := one at65311
theorem at65312 : job kept 65312 = true := by decide +kernel
theorem tested65312 : Done 65312 65313 := one at65312
theorem at65313 : job kept 65313 = true := by decide +kernel
theorem tested65313 : Done 65313 65314 := one at65313
theorem at65314 : job kept 65314 = true := by decide +kernel
theorem tested65314 : Done 65314 65315 := one at65314
theorem at65315 : job kept 65315 = true := by decide +kernel
theorem tested65315 : Done 65315 65316 := one at65315
theorem at65316p0 : part 65316 0 = true := by decide +kernel
theorem at65316p1 : part 65316 1 = true := by decide +kernel
theorem at65316p2 : part 65316 2 = true := by decide +kernel
theorem at65316p3 : part 65316 3 = true := by decide +kernel
theorem tested65316 : Done 65316 65317 := one (join at65316p0 at65316p1 at65316p2 at65316p3)
theorem at65317 : batch kept 65317 2 = true := by decide +kernel
theorem tested65317 : Done 65317 65319 := lane at65317
theorem at65319 : job kept 65319 = true := by decide +kernel
theorem tested65319 : Done 65319 65320 := one at65319
theorem at65320 : job kept 65320 = true := by decide +kernel
theorem tested65320 : Done 65320 65321 := one at65320
theorem at65321 : batch kept 65321 2 = true := by decide +kernel
theorem tested65321 : Done 65321 65323 := lane at65321
theorem at65323 : batch kept 65323 2 = true := by decide +kernel
theorem tested65323 : Done 65323 65325 := lane at65323
theorem at65325 : job kept 65325 = true := by decide +kernel
theorem tested65325 : Done 65325 65326 := one at65325
theorem at65326p0 : part 65326 0 = true := by decide +kernel
theorem at65326p1 : part 65326 1 = true := by decide +kernel
theorem at65326p2 : part 65326 2 = true := by decide +kernel
theorem at65326p3 : part 65326 3 = true := by decide +kernel
theorem tested65326 : Done 65326 65327 := one (join at65326p0 at65326p1 at65326p2 at65326p3)
theorem at65327 : batch kept 65327 2 = true := by decide +kernel
theorem tested65327 : Done 65327 65329 := lane at65327
theorem at65329p0 : part 65329 0 = true := by decide +kernel
theorem at65329p1 : part 65329 1 = true := by decide +kernel
theorem at65329p2 : part 65329 2 = true := by decide +kernel
theorem at65329p3 : part 65329 3 = true := by decide +kernel
theorem tested65329 : Done 65329 65330 := one (join at65329p0 at65329p1 at65329p2 at65329p3)
theorem at65330 : batch kept 65330 2 = true := by decide +kernel
theorem tested65330 : Done 65330 65332 := lane at65330
theorem at65332p0 : part 65332 0 = true := by decide +kernel
theorem at65332p1 : part 65332 1 = true := by decide +kernel
theorem at65332p2 : part 65332 2 = true := by decide +kernel
theorem at65332p3 : part 65332 3 = true := by decide +kernel
theorem tested65332 : Done 65332 65333 := one (join at65332p0 at65332p1 at65332p2 at65332p3)
theorem at65333 : batch kept 65333 2 = true := by decide +kernel
theorem tested65333 : Done 65333 65335 := lane at65333
theorem at65335 : batch kept 65335 2 = true := by decide +kernel
theorem tested65335 : Done 65335 65337 := lane at65335
theorem at65337 : job kept 65337 = true := by decide +kernel
theorem tested65337 : Done 65337 65338 := one at65337
theorem at65338 : batch kept 65338 2 = true := by decide +kernel
theorem tested65338 : Done 65338 65340 := lane at65338
theorem at65340 : job kept 65340 = true := by decide +kernel
theorem tested65340 : Done 65340 65341 := one at65340
theorem at65341 : batch kept 65341 2 = true := by decide +kernel
theorem tested65341 : Done 65341 65343 := lane at65341
theorem at65343 : job kept 65343 = true := by decide +kernel
theorem tested65343 : Done 65343 65344 := one at65343
theorem at65344p0 : part 65344 0 = true := by decide +kernel
theorem at65344p1 : part 65344 1 = true := by decide +kernel
theorem at65344p2 : part 65344 2 = true := by decide +kernel
theorem at65344p3 : part 65344 3 = true := by decide +kernel
theorem tested65344 : Done 65344 65345 := one (join at65344p0 at65344p1 at65344p2 at65344p3)
theorem at65345 : job kept 65345 = true := by decide +kernel
theorem tested65345 : Done 65345 65346 := one at65345
theorem at65346 : job kept 65346 = true := by decide +kernel
theorem tested65346 : Done 65346 65347 := one at65346
theorem at65347 : batch kept 65347 2 = true := by decide +kernel
theorem tested65347 : Done 65347 65349 := lane at65347
theorem at65349 : job kept 65349 = true := by decide +kernel
theorem tested65349 : Done 65349 65350 := one at65349
theorem at65350 : job kept 65350 = true := by decide +kernel
theorem tested65350 : Done 65350 65351 := one at65350
theorem at65351 : batch kept 65351 2 = true := by decide +kernel
theorem tested65351 : Done 65351 65353 := lane at65351
theorem at65353p0 : part 65353 0 = true := by decide +kernel
theorem at65353p1 : part 65353 1 = true := by decide +kernel
theorem at65353p2 : part 65353 2 = true := by decide +kernel
theorem at65353p3 : part 65353 3 = true := by decide +kernel
theorem tested65353 : Done 65353 65354 := one (join at65353p0 at65353p1 at65353p2 at65353p3)
theorem at65354 : batch kept 65354 2 = true := by decide +kernel
theorem tested65354 : Done 65354 65356 := lane at65354
theorem at65356p0 : part 65356 0 = true := by decide +kernel
theorem at65356p1 : part 65356 1 = true := by decide +kernel
theorem at65356p2 : part 65356 2 = true := by decide +kernel
theorem at65356p3 : part 65356 3 = true := by decide +kernel
theorem tested65356 : Done 65356 65357 := one (join at65356p0 at65356p1 at65356p2 at65356p3)
theorem at65357 : batch kept 65357 2 = true := by decide +kernel
theorem tested65357 : Done 65357 65359 := lane at65357
theorem at65359 : job kept 65359 = true := by decide +kernel
theorem tested65359 : Done 65359 65360 := one at65359
theorem at65360 : job kept 65360 = true := by decide +kernel
theorem tested65360 : Done 65360 65361 := one at65360
theorem at65361p0 : part 65361 0 = true := by decide +kernel
theorem at65361p1 : part 65361 1 = true := by decide +kernel
theorem at65361p2 : part 65361 2 = true := by decide +kernel
theorem at65361p3 : part 65361 3 = true := by decide +kernel
theorem tested65361 : Done 65361 65362 := one (join at65361p0 at65361p1 at65361p2 at65361p3)
theorem at65362 : batch kept 65362 2 = true := by decide +kernel
theorem tested65362 : Done 65362 65364 := lane at65362
theorem at65364 : job kept 65364 = true := by decide +kernel
theorem tested65364 : Done 65364 65365 := one at65364
theorem at65365 : job kept 65365 = true := by decide +kernel
theorem tested65365 : Done 65365 65366 := one at65365
theorem at65366 : batch kept 65366 2 = true := by decide +kernel
theorem tested65366 : Done 65366 65368 := lane at65366
theorem at65368 : job kept 65368 = true := by decide +kernel
theorem tested65368 : Done 65368 65369 := one at65368
theorem at65369 : job kept 65369 = true := by decide +kernel
theorem tested65369 : Done 65369 65370 := one at65369
theorem at65370 : job kept 65370 = true := by decide +kernel
theorem tested65370 : Done 65370 65371 := one at65370
theorem at65371 : job kept 65371 = true := by decide +kernel
theorem tested65371 : Done 65371 65372 := one at65371
theorem at65372 : batch kept 65372 2 = true := by decide +kernel
theorem tested65372 : Done 65372 65374 := lane at65372
theorem at65374p0 : part 65374 0 = true := by decide +kernel
theorem at65374p1 : part 65374 1 = true := by decide +kernel
theorem at65374p2 : part 65374 2 = true := by decide +kernel
theorem at65374p3 : part 65374 3 = true := by decide +kernel
theorem tested65374 : Done 65374 65375 := one (join at65374p0 at65374p1 at65374p2 at65374p3)
theorem at65375 : job kept 65375 = true := by decide +kernel
theorem tested65375 : Done 65375 65376 := one at65375
theorem at65376 : job kept 65376 = true := by decide +kernel
theorem tested65376 : Done 65376 65377 := one at65376
theorem at65377 : job kept 65377 = true := by decide +kernel
theorem tested65377 : Done 65377 65378 := one at65377
theorem at65378 : batch kept 65378 2 = true := by decide +kernel
theorem tested65378 : Done 65378 65380 := lane at65378
theorem at65380 : job kept 65380 = true := by decide +kernel
theorem tested65380 : Done 65380 65381 := one at65380
theorem at65381 : job kept 65381 = true := by decide +kernel
theorem tested65381 : Done 65381 65382 := one at65381
theorem at65382 : job kept 65382 = true := by decide +kernel
theorem tested65382 : Done 65382 65383 := one at65382
theorem at65383 : batch kept 65383 2 = true := by decide +kernel
theorem tested65383 : Done 65383 65385 := lane at65383
theorem at65385 : job kept 65385 = true := by decide +kernel
theorem tested65385 : Done 65385 65386 := one at65385
theorem at65386p0 : part 65386 0 = true := by decide +kernel
theorem at65386p1 : part 65386 1 = true := by decide +kernel
theorem at65386p2 : part 65386 2 = true := by decide +kernel
theorem at65386p3 : part 65386 3 = true := by decide +kernel
theorem tested65386 : Done 65386 65387 := one (join at65386p0 at65386p1 at65386p2 at65386p3)
theorem at65387 : batch kept 65387 2 = true := by decide +kernel
theorem tested65387 : Done 65387 65389 := lane at65387
theorem at65389 : job kept 65389 = true := by decide +kernel
theorem tested65389 : Done 65389 65390 := one at65389
theorem at65390 : batch kept 65390 2 = true := by decide +kernel
theorem tested65390 : Done 65390 65392 := lane at65390
theorem at65392 : job kept 65392 = true := by decide +kernel
theorem tested65392 : Done 65392 65393 := one at65392
theorem at65393 : job kept 65393 = true := by decide +kernel
theorem tested65393 : Done 65393 65394 := one at65393
theorem at65394 : job kept 65394 = true := by decide +kernel
theorem tested65394 : Done 65394 65395 := one at65394
theorem at65395 : job kept 65395 = true := by decide +kernel
theorem tested65395 : Done 65395 65396 := one at65395
theorem at65396 : batch kept 65396 2 = true := by decide +kernel
theorem tested65396 : Done 65396 65398 := lane at65396
theorem at65398 : batch kept 65398 2 = true := by decide +kernel
theorem tested65398 : Done 65398 65400 := lane at65398
theorem at65400 : job kept 65400 = true := by decide +kernel
theorem tested65400 : Done 65400 65401 := one at65400
theorem at65401p0 : part 65401 0 = true := by decide +kernel
theorem at65401p1 : part 65401 1 = true := by decide +kernel
theorem at65401p2 : part 65401 2 = true := by decide +kernel
theorem at65401p3 : part 65401 3 = true := by decide +kernel
theorem tested65401 : Done 65401 65402 := one (join at65401p0 at65401p1 at65401p2 at65401p3)
theorem at65402 : batch kept 65402 2 = true := by decide +kernel
theorem tested65402 : Done 65402 65404 := lane at65402
theorem at65404p0 : part 65404 0 = true := by decide +kernel
theorem at65404p1 : part 65404 1 = true := by decide +kernel
theorem at65404p2 : part 65404 2 = true := by decide +kernel
theorem at65404p3 : part 65404 3 = true := by decide +kernel
theorem tested65404 : Done 65404 65405 := one (join at65404p0 at65404p1 at65404p2 at65404p3)
theorem at65405 : batch kept 65405 2 = true := by decide +kernel
theorem tested65405 : Done 65405 65407 := lane at65405
theorem at65407 : batch kept 65407 2 = true := by decide +kernel
theorem tested65407 : Done 65407 65409 := lane at65407
theorem at65409p0 : part 65409 0 = true := by decide +kernel
theorem at65409p1 : part 65409 1 = true := by decide +kernel
theorem at65409p2 : part 65409 2 = true := by decide +kernel
theorem at65409p3 : part 65409 3 = true := by decide +kernel
theorem tested65409 : Done 65409 65410 := one (join at65409p0 at65409p1 at65409p2 at65409p3)
theorem at65410 : job kept 65410 = true := by decide +kernel
theorem tested65410 : Done 65410 65411 := one at65410
theorem at65411 : batch kept 65411 2 = true := by decide +kernel
theorem tested65411 : Done 65411 65413 := lane at65411
theorem at65413 : batch kept 65413 2 = true := by decide +kernel
theorem tested65413 : Done 65413 65415 := lane at65413
theorem at65415 : job kept 65415 = true := by decide +kernel
theorem tested65415 : Done 65415 65416 := one at65415
theorem at65416p0 : part 65416 0 = true := by decide +kernel
theorem at65416p1 : part 65416 1 = true := by decide +kernel
theorem at65416p2 : part 65416 2 = true := by decide +kernel
theorem at65416p3 : part 65416 3 = true := by decide +kernel
theorem tested65416 : Done 65416 65417 := one (join at65416p0 at65416p1 at65416p2 at65416p3)
theorem at65417 : batch kept 65417 2 = true := by decide +kernel
theorem tested65417 : Done 65417 65419 := lane at65417
theorem at65419 : batch kept 65419 2 = true := by decide +kernel
theorem tested65419 : Done 65419 65421 := lane at65419
theorem at65421 : job kept 65421 = true := by decide +kernel
theorem tested65421 : Done 65421 65422 := one at65421
theorem at65422 : batch kept 65422 2 = true := by decide +kernel
theorem tested65422 : Done 65422 65424 := lane at65422
theorem at65424 : job kept 65424 = true := by decide +kernel
theorem tested65424 : Done 65424 65425 := one at65424
theorem at65425p0 : part 65425 0 = true := by decide +kernel
theorem at65425p1 : part 65425 1 = true := by decide +kernel
theorem at65425p2 : part 65425 2 = true := by decide +kernel
theorem at65425p3 : part 65425 3 = true := by decide +kernel
theorem tested65425 : Done 65425 65426 := one (join at65425p0 at65425p1 at65425p2 at65425p3)
theorem at65426 : batch kept 65426 2 = true := by decide +kernel
theorem tested65426 : Done 65426 65428 := lane at65426
theorem at65428p0 : part 65428 0 = true := by decide +kernel
theorem at65428p1 : part 65428 1 = true := by decide +kernel
theorem at65428p2 : part 65428 2 = true := by decide +kernel
theorem at65428p3 : part 65428 3 = true := by decide +kernel
theorem tested65428 : Done 65428 65429 := one (join at65428p0 at65428p1 at65428p2 at65428p3)
theorem at65429 : job kept 65429 = true := by decide +kernel
theorem tested65429 : Done 65429 65430 := one at65429
theorem at65430 : job kept 65430 = true := by decide +kernel
theorem tested65430 : Done 65430 65431 := one at65430
theorem at65431 : job kept 65431 = true := by decide +kernel
theorem tested65431 : Done 65431 65432 := one at65431
theorem at65432 : batch kept 65432 2 = true := by decide +kernel
theorem tested65432 : Done 65432 65434 := lane at65432
theorem at65434 : job kept 65434 = true := by decide +kernel
theorem tested65434 : Done 65434 65435 := one at65434
theorem at65435 : job kept 65435 = true := by decide +kernel
theorem tested65435 : Done 65435 65436 := one at65435
theorem at65436 : job kept 65436 = true := by decide +kernel
theorem tested65436 : Done 65436 65437 := one at65436
theorem at65437 : batch kept 65437 2 = true := by decide +kernel
theorem tested65437 : Done 65437 65439 := lane at65437
theorem at65439 : job kept 65439 = true := by decide +kernel
theorem tested65439 : Done 65439 65440 := one at65439
theorem at65440 : job kept 65440 = true := by decide +kernel
theorem tested65440 : Done 65440 65441 := one at65440
theorem at65441 : job kept 65441 = true := by decide +kernel
theorem tested65441 : Done 65441 65442 := one at65441
theorem at65442 : batch kept 65442 2 = true := by decide +kernel
theorem tested65442 : Done 65442 65444 := lane at65442
theorem at65444 : job kept 65444 = true := by decide +kernel
theorem tested65444 : Done 65444 65445 := one at65444
theorem at65445 : job kept 65445 = true := by decide +kernel
theorem tested65445 : Done 65445 65446 := one at65445
theorem at65446 : job kept 65446 = true := by decide +kernel
theorem tested65446 : Done 65446 65447 := one at65446
theorem at65447 : batch kept 65447 2 = true := by decide +kernel
theorem tested65447 : Done 65447 65449 := lane at65447
theorem at65449p0 : part 65449 0 = true := by decide +kernel
theorem at65449p1 : part 65449 1 = true := by decide +kernel
theorem at65449p2 : part 65449 2 = true := by decide +kernel
theorem at65449p3 : part 65449 3 = true := by decide +kernel
theorem tested65449 : Done 65449 65450 := one (join at65449p0 at65449p1 at65449p2 at65449p3)
theorem at65450 : batch kept 65450 2 = true := by decide +kernel
theorem tested65450 : Done 65450 65452 := lane at65450
theorem at65452 : job kept 65452 = true := by decide +kernel
theorem tested65452 : Done 65452 65453 := one at65452
theorem at65453 : job kept 65453 = true := by decide +kernel
theorem tested65453 : Done 65453 65454 := one at65453
theorem at65454 : job kept 65454 = true := by decide +kernel
theorem tested65454 : Done 65454 65455 := one at65454
theorem at65455 : job kept 65455 = true := by decide +kernel
theorem tested65455 : Done 65455 65456 := one at65455
theorem at65456 : job kept 65456 = true := by decide +kernel
theorem tested65456 : Done 65456 65457 := one at65456
theorem at65457 : job kept 65457 = true := by decide +kernel
theorem tested65457 : Done 65457 65458 := one at65457
theorem at65458 : job kept 65458 = true := by decide +kernel
theorem tested65458 : Done 65458 65459 := one at65458
theorem at65459 : job kept 65459 = true := by decide +kernel
theorem tested65459 : Done 65459 65460 := one at65459
theorem at65460 : job kept 65460 = true := by decide +kernel
theorem tested65460 : Done 65460 65461 := one at65460
theorem at65461 : batch kept 65461 2 = true := by decide +kernel
theorem tested65461 : Done 65461 65463 := lane at65461
theorem at65463 : job kept 65463 = true := by decide +kernel
theorem tested65463 : Done 65463 65464 := one at65463
theorem at65464p0 : part 65464 0 = true := by decide +kernel
theorem at65464p1 : part 65464 1 = true := by decide +kernel
theorem at65464p2 : part 65464 2 = true := by decide +kernel
theorem at65464p3 : part 65464 3 = true := by decide +kernel
theorem tested65464 : Done 65464 65465 := one (join at65464p0 at65464p1 at65464p2 at65464p3)
theorem at65465 : job kept 65465 = true := by decide +kernel
theorem tested65465 : Done 65465 65466 := one at65465
theorem at65466 : job kept 65466 = true := by decide +kernel
theorem tested65466 : Done 65466 65467 := one at65466
theorem at65467 : batch kept 65467 3 = true := by decide +kernel
theorem tested65467 : Done 65467 65470 := lane at65467
theorem at65470 : job kept 65470 = true := by decide +kernel
theorem tested65470 : Done 65470 65471 := one at65470
theorem at65471 : job kept 65471 = true := by decide +kernel
theorem tested65471 : Done 65471 65472 := one at65471
theorem at65472 : job kept 65472 = true := by decide +kernel
theorem tested65472 : Done 65472 65473 := one at65472
theorem at65473p0 : part 65473 0 = true := by decide +kernel
theorem at65473p1 : part 65473 1 = true := by decide +kernel
theorem at65473p2 : part 65473 2 = true := by decide +kernel
theorem at65473p3 : part 65473 3 = true := by decide +kernel
theorem tested65473 : Done 65473 65474 := one (join at65473p0 at65473p1 at65473p2 at65473p3)

theorem page65186 : Done 65186 65474 :=
  (pair (pair (pair (pair (pair (pair (pair tested65186 (pair tested65188 tested65189)) (pair tested65190 (pair tested65191 tested65192))) (pair (pair tested65193 (pair tested65194 tested65195)) (pair (pair tested65196 tested65197) (pair tested65199 tested65200)))) (pair (pair (pair tested65201 (pair tested65203 tested65204)) (pair (pair tested65206 tested65207) (pair tested65209 tested65210))) (pair (pair tested65212 (pair tested65213 tested65214)) (pair (pair tested65215 tested65217) (pair tested65218 tested65219))))) (pair (pair (pair (pair tested65220 (pair tested65221 tested65222)) (pair (pair tested65224 tested65225) (pair tested65226 tested65227))) (pair (pair tested65229 (pair tested65230 tested65231)) (pair (pair tested65232 tested65233) (pair tested65234 tested65236)))) (pair (pair (pair tested65237 (pair tested65239 tested65240)) (pair (pair tested65241 tested65242) (pair tested65243 tested65244))) (pair (pair tested65245 (pair tested65247 tested65248)) (pair (pair tested65249 tested65250) (pair tested65251 tested65253)))))) (pair (pair (pair (pair (pair tested65254 (pair tested65255 tested65256)) (pair tested65257 (pair tested65258 tested65260))) (pair (pair tested65261 (pair tested65263 tested65265)) (pair (pair tested65266 tested65267) (pair tested65269 tested65270)))) (pair (pair (pair tested65272 (pair tested65273 tested65274)) (pair (pair tested65275 tested65276) (pair tested65278 tested65280))) (pair (pair tested65281 (pair tested65282 tested65284)) (pair (pair tested65285 tested65287) (pair tested65289 tested65290))))) (pair (pair (pair (pair tested65291 (pair tested65293 tested65295)) (pair (pair tested65296 tested65297) (pair tested65298 tested65299))) (pair (pair tested65300 (pair tested65302 tested65303)) (pair (pair tested65304 tested65305) (pair tested65306 tested65308)))) (pair (pair (pair tested65309 (pair tested65311 tested65312)) (pair (pair tested65313 tested65314) (pair tested65315 tested65316))) (pair (pair tested65317 (pair tested65319 tested65320)) (pair (pair tested65321 tested65323) (pair tested65325 tested65326))))))) (pair (pair (pair (pair (pair (pair tested65327 (pair tested65329 tested65330)) (pair tested65332 (pair tested65333 tested65335))) (pair (pair tested65337 (pair tested65338 tested65340)) (pair (pair tested65341 tested65343) (pair tested65344 tested65345)))) (pair (pair (pair tested65346 (pair tested65347 tested65349)) (pair (pair tested65350 tested65351) (pair tested65353 tested65354))) (pair (pair tested65356 (pair tested65357 tested65359)) (pair (pair tested65360 tested65361) (pair tested65362 tested65364))))) (pair (pair (pair (pair tested65365 (pair tested65366 tested65368)) (pair (pair tested65369 tested65370) (pair tested65371 tested65372))) (pair (pair tested65374 (pair tested65375 tested65376)) (pair (pair tested65377 tested65378) (pair tested65380 tested65381)))) (pair (pair (pair tested65382 (pair tested65383 tested65385)) (pair (pair tested65386 tested65387) (pair tested65389 tested65390))) (pair (pair tested65392 (pair tested65393 tested65394)) (pair (pair tested65395 tested65396) (pair tested65398 tested65400)))))) (pair (pair (pair (pair (pair tested65401 (pair tested65402 tested65404)) (pair (pair tested65405 tested65407) (pair tested65409 tested65410))) (pair (pair tested65411 (pair tested65413 tested65415)) (pair (pair tested65416 tested65417) (pair tested65419 tested65421)))) (pair (pair (pair tested65422 (pair tested65424 tested65425)) (pair (pair tested65426 tested65428) (pair tested65429 tested65430))) (pair (pair tested65431 (pair tested65432 tested65434)) (pair (pair tested65435 tested65436) (pair tested65437 tested65439))))) (pair (pair (pair (pair tested65440 (pair tested65441 tested65442)) (pair (pair tested65444 tested65445) (pair tested65446 tested65447))) (pair (pair tested65449 (pair tested65450 tested65452)) (pair (pair tested65453 tested65454) (pair tested65455 tested65456)))) (pair (pair (pair tested65457 (pair tested65458 tested65459)) (pair (pair tested65460 tested65461) (pair tested65463 tested65464))) (pair (pair tested65465 (pair tested65466 tested65467)) (pair (pair tested65470 tested65471) (pair tested65472 tested65473))))))))

end A366724.Junco
#print axioms A366724.Junco.page65186
