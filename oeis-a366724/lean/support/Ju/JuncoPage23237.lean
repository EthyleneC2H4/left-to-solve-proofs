import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at23237 : batch kept 23237 2 = true := by decide +kernel
theorem tested23237 : Done 23237 23239 := lane at23237
theorem at23239 : job kept 23239 = true := by decide +kernel
theorem tested23239 : Done 23239 23240 := one at23239
theorem at23240 : job kept 23240 = true := by decide +kernel
theorem tested23240 : Done 23240 23241 := one at23240
theorem at23241p0 : part 23241 0 = true := by decide +kernel
theorem at23241p1 : part 23241 1 = true := by decide +kernel
theorem at23241p2 : part 23241 2 = true := by decide +kernel
theorem at23241p3 : part 23241 3 = true := by decide +kernel
theorem tested23241 : Done 23241 23242 := one (join at23241p0 at23241p1 at23241p2 at23241p3)
theorem at23242 : job kept 23242 = true := by decide +kernel
theorem tested23242 : Done 23242 23243 := one at23242
theorem at23243 : job kept 23243 = true := by decide +kernel
theorem tested23243 : Done 23243 23244 := one at23243
theorem at23244p0 : part 23244 0 = true := by decide +kernel
theorem at23244p1 : part 23244 1 = true := by decide +kernel
theorem at23244p2 : part 23244 2 = true := by decide +kernel
theorem at23244p3 : part 23244 3 = true := by decide +kernel
theorem tested23244 : Done 23244 23245 := one (join at23244p0 at23244p1 at23244p2 at23244p3)
theorem at23245 : job kept 23245 = true := by decide +kernel
theorem tested23245 : Done 23245 23246 := one at23245
theorem at23246 : batch kept 23246 2 = true := by decide +kernel
theorem tested23246 : Done 23246 23248 := lane at23246
theorem at23248p0 : part 23248 0 = true := by decide +kernel
theorem at23248p1 : part 23248 1 = true := by decide +kernel
theorem at23248p2 : part 23248 2 = true := by decide +kernel
theorem at23248p3 : part 23248 3 = true := by decide +kernel
theorem tested23248 : Done 23248 23249 := one (join at23248p0 at23248p1 at23248p2 at23248p3)
theorem at23249 : job kept 23249 = true := by decide +kernel
theorem tested23249 : Done 23249 23250 := one at23249
theorem at23250 : job kept 23250 = true := by decide +kernel
theorem tested23250 : Done 23250 23251 := one at23250
theorem at23251 : job kept 23251 = true := by decide +kernel
theorem tested23251 : Done 23251 23252 := one at23251
theorem at23252 : job kept 23252 = true := by decide +kernel
theorem tested23252 : Done 23252 23253 := one at23252
theorem at23253 : job kept 23253 = true := by decide +kernel
theorem tested23253 : Done 23253 23254 := one at23253
theorem at23254p0 : part 23254 0 = true := by decide +kernel
theorem at23254p1 : part 23254 1 = true := by decide +kernel
theorem at23254p2 : part 23254 2 = true := by decide +kernel
theorem at23254p3 : part 23254 3 = true := by decide +kernel
theorem tested23254 : Done 23254 23255 := one (join at23254p0 at23254p1 at23254p2 at23254p3)
theorem at23255 : job kept 23255 = true := by decide +kernel
theorem tested23255 : Done 23255 23256 := one at23255
theorem at23256p0 : part 23256 0 = true := by decide +kernel
theorem at23256p1 : part 23256 1 = true := by decide +kernel
theorem at23256p2 : part 23256 2 = true := by decide +kernel
theorem at23256p3 : part 23256 3 = true := by decide +kernel
theorem tested23256 : Done 23256 23257 := one (join at23256p0 at23256p1 at23256p2 at23256p3)
theorem at23257p0 : part 23257 0 = true := by decide +kernel
theorem at23257p1 : part 23257 1 = true := by decide +kernel
theorem at23257p2 : part 23257 2 = true := by decide +kernel
theorem at23257p3 : part 23257 3 = true := by decide +kernel
theorem tested23257 : Done 23257 23258 := one (join at23257p0 at23257p1 at23257p2 at23257p3)
theorem at23258 : batch kept 23258 2 = true := by decide +kernel
theorem tested23258 : Done 23258 23260 := lane at23258
theorem at23260p0 : part 23260 0 = true := by decide +kernel
theorem at23260p1 : part 23260 1 = true := by decide +kernel
theorem at23260p2 : part 23260 2 = true := by decide +kernel
theorem at23260p3 : part 23260 3 = true := by decide +kernel
theorem tested23260 : Done 23260 23261 := one (join at23260p0 at23260p1 at23260p2 at23260p3)
theorem at23261 : job kept 23261 = true := by decide +kernel
theorem tested23261 : Done 23261 23262 := one at23261
theorem at23262 : job kept 23262 = true := by decide +kernel
theorem tested23262 : Done 23262 23263 := one at23262
theorem at23263 : job kept 23263 = true := by decide +kernel
theorem tested23263 : Done 23263 23264 := one at23263
theorem at23264 : job kept 23264 = true := by decide +kernel
theorem tested23264 : Done 23264 23265 := one at23264
theorem at23265 : job kept 23265 = true := by decide +kernel
theorem tested23265 : Done 23265 23266 := one at23265
theorem at23266p0 : part 23266 0 = true := by decide +kernel
theorem at23266p1 : part 23266 1 = true := by decide +kernel
theorem at23266p2 : part 23266 2 = true := by decide +kernel
theorem at23266p3 : part 23266 3 = true := by decide +kernel
theorem tested23266 : Done 23266 23267 := one (join at23266p0 at23266p1 at23266p2 at23266p3)
theorem at23267 : job kept 23267 = true := by decide +kernel
theorem tested23267 : Done 23267 23268 := one at23267
theorem at23268 : job kept 23268 = true := by decide +kernel
theorem tested23268 : Done 23268 23269 := one at23268
theorem at23269 : job kept 23269 = true := by decide +kernel
theorem tested23269 : Done 23269 23270 := one at23269
theorem at23270 : job kept 23270 = true := by decide +kernel
theorem tested23270 : Done 23270 23271 := one at23270
theorem at23271 : job kept 23271 = true := by decide +kernel
theorem tested23271 : Done 23271 23272 := one at23271
theorem at23272 : job kept 23272 = true := by decide +kernel
theorem tested23272 : Done 23272 23273 := one at23272
theorem at23273 : job kept 23273 = true := by decide +kernel
theorem tested23273 : Done 23273 23274 := one at23273
theorem at23274 : job kept 23274 = true := by decide +kernel
theorem tested23274 : Done 23274 23275 := one at23274
theorem at23275 : job kept 23275 = true := by decide +kernel
theorem tested23275 : Done 23275 23276 := one at23275
theorem at23276 : job kept 23276 = true := by decide +kernel
theorem tested23276 : Done 23276 23277 := one at23276
theorem at23277 : job kept 23277 = true := by decide +kernel
theorem tested23277 : Done 23277 23278 := one at23277
theorem at23278 : job kept 23278 = true := by decide +kernel
theorem tested23278 : Done 23278 23279 := one at23278
theorem at23279 : job kept 23279 = true := by decide +kernel
theorem tested23279 : Done 23279 23280 := one at23279
theorem at23280 : job kept 23280 = true := by decide +kernel
theorem tested23280 : Done 23280 23281 := one at23280
theorem at23281p0 : part 23281 0 = true := by decide +kernel
theorem at23281p1 : part 23281 1 = true := by decide +kernel
theorem at23281p2 : part 23281 2 = true := by decide +kernel
theorem at23281p3 : part 23281 3 = true := by decide +kernel
theorem tested23281 : Done 23281 23282 := one (join at23281p0 at23281p1 at23281p2 at23281p3)
theorem at23282 : batch kept 23282 2 = true := by decide +kernel
theorem tested23282 : Done 23282 23284 := lane at23282
theorem at23284p0 : part 23284 0 = true := by decide +kernel
theorem at23284p1 : part 23284 1 = true := by decide +kernel
theorem at23284p2 : part 23284 2 = true := by decide +kernel
theorem at23284p3 : part 23284 3 = true := by decide +kernel
theorem tested23284 : Done 23284 23285 := one (join at23284p0 at23284p1 at23284p2 at23284p3)
theorem at23285 : job kept 23285 = true := by decide +kernel
theorem tested23285 : Done 23285 23286 := one at23285
theorem at23286 : job kept 23286 = true := by decide +kernel
theorem tested23286 : Done 23286 23287 := one at23286
theorem at23287 : job kept 23287 = true := by decide +kernel
theorem tested23287 : Done 23287 23288 := one at23287
theorem at23288 : job kept 23288 = true := by decide +kernel
theorem tested23288 : Done 23288 23289 := one at23288
theorem at23289p0 : part 23289 0 = true := by decide +kernel
theorem at23289p1 : part 23289 1 = true := by decide +kernel
theorem at23289p2 : part 23289 2 = true := by decide +kernel
theorem at23289p3 : part 23289 3 = true := by decide +kernel
theorem tested23289 : Done 23289 23290 := one (join at23289p0 at23289p1 at23289p2 at23289p3)
theorem at23290p0 : part 23290 0 = true := by decide +kernel
theorem at23290p1 : part 23290 1 = true := by decide +kernel
theorem at23290p2 : part 23290 2 = true := by decide +kernel
theorem at23290p3 : part 23290 3 = true := by decide +kernel
theorem tested23290 : Done 23290 23291 := one (join at23290p0 at23290p1 at23290p2 at23290p3)
theorem at23291 : job kept 23291 = true := by decide +kernel
theorem tested23291 : Done 23291 23292 := one at23291
theorem at23292 : job kept 23292 = true := by decide +kernel
theorem tested23292 : Done 23292 23293 := one at23292
theorem at23293 : job kept 23293 = true := by decide +kernel
theorem tested23293 : Done 23293 23294 := one at23293
theorem at23294 : job kept 23294 = true := by decide +kernel
theorem tested23294 : Done 23294 23295 := one at23294
theorem at23295 : job kept 23295 = true := by decide +kernel
theorem tested23295 : Done 23295 23296 := one at23295
theorem at23296p0 : part 23296 0 = true := by decide +kernel
theorem at23296p1 : part 23296 1 = true := by decide +kernel
theorem at23296p2 : part 23296 2 = true := by decide +kernel
theorem at23296p3 : part 23296 3 = true := by decide +kernel
theorem tested23296 : Done 23296 23297 := one (join at23296p0 at23296p1 at23296p2 at23296p3)
theorem at23297 : job kept 23297 = true := by decide +kernel
theorem tested23297 : Done 23297 23298 := one at23297
theorem at23298 : job kept 23298 = true := by decide +kernel
theorem tested23298 : Done 23298 23299 := one at23298
theorem at23299 : job kept 23299 = true := by decide +kernel
theorem tested23299 : Done 23299 23300 := one at23299
theorem at23300 : job kept 23300 = true := by decide +kernel
theorem tested23300 : Done 23300 23301 := one at23300
theorem at23301 : job kept 23301 = true := by decide +kernel
theorem tested23301 : Done 23301 23302 := one at23301
theorem at23302 : job kept 23302 = true := by decide +kernel
theorem tested23302 : Done 23302 23303 := one at23302
theorem at23303 : job kept 23303 = true := by decide +kernel
theorem tested23303 : Done 23303 23304 := one at23303
theorem at23304p0 : part 23304 0 = true := by decide +kernel
theorem at23304p1 : part 23304 1 = true := by decide +kernel
theorem at23304p2 : part 23304 2 = true := by decide +kernel
theorem at23304p3 : part 23304 3 = true := by decide +kernel
theorem tested23304 : Done 23304 23305 := one (join at23304p0 at23304p1 at23304p2 at23304p3)
theorem at23305p0 : part 23305 0 = true := by decide +kernel
theorem at23305p1 : part 23305 1 = true := by decide +kernel
theorem at23305p2 : part 23305 2 = true := by decide +kernel
theorem at23305p3 : part 23305 3 = true := by decide +kernel
theorem tested23305 : Done 23305 23306 := one (join at23305p0 at23305p1 at23305p2 at23305p3)
theorem at23306 : batch kept 23306 2 = true := by decide +kernel
theorem tested23306 : Done 23306 23308 := lane at23306
theorem at23308 : job kept 23308 = true := by decide +kernel
theorem tested23308 : Done 23308 23309 := one at23308
theorem at23309 : job kept 23309 = true := by decide +kernel
theorem tested23309 : Done 23309 23310 := one at23309
theorem at23310 : job kept 23310 = true := by decide +kernel
theorem tested23310 : Done 23310 23311 := one at23310
theorem at23311 : job kept 23311 = true := by decide +kernel
theorem tested23311 : Done 23311 23312 := one at23311
theorem at23312 : job kept 23312 = true := by decide +kernel
theorem tested23312 : Done 23312 23313 := one at23312
theorem at23313 : job kept 23313 = true := by decide +kernel
theorem tested23313 : Done 23313 23314 := one at23313
theorem at23314p0 : part 23314 0 = true := by decide +kernel
theorem at23314p1 : part 23314 1 = true := by decide +kernel
theorem at23314p2 : part 23314 2 = true := by decide +kernel
theorem at23314p3 : part 23314 3 = true := by decide +kernel
theorem tested23314 : Done 23314 23315 := one (join at23314p0 at23314p1 at23314p2 at23314p3)
theorem at23315 : job kept 23315 = true := by decide +kernel
theorem tested23315 : Done 23315 23316 := one at23315
theorem at23316p0 : part 23316 0 = true := by decide +kernel
theorem at23316p1 : part 23316 1 = true := by decide +kernel
theorem at23316p2 : part 23316 2 = true := by decide +kernel
theorem at23316p3 : part 23316 3 = true := by decide +kernel
theorem tested23316 : Done 23316 23317 := one (join at23316p0 at23316p1 at23316p2 at23316p3)
theorem at23317 : batch kept 23317 2 = true := by decide +kernel
theorem tested23317 : Done 23317 23319 := lane at23317
theorem at23319 : job kept 23319 = true := by decide +kernel
theorem tested23319 : Done 23319 23320 := one at23319
theorem at23320p0 : part 23320 0 = true := by decide +kernel
theorem at23320p1 : part 23320 1 = true := by decide +kernel
theorem at23320p2 : part 23320 2 = true := by decide +kernel
theorem at23320p3 : part 23320 3 = true := by decide +kernel
theorem tested23320 : Done 23320 23321 := one (join at23320p0 at23320p1 at23320p2 at23320p3)
theorem at23321 : job kept 23321 = true := by decide +kernel
theorem tested23321 : Done 23321 23322 := one at23321
theorem at23322 : job kept 23322 = true := by decide +kernel
theorem tested23322 : Done 23322 23323 := one at23322
theorem at23323 : job kept 23323 = true := by decide +kernel
theorem tested23323 : Done 23323 23324 := one at23323
theorem at23324 : job kept 23324 = true := by decide +kernel
theorem tested23324 : Done 23324 23325 := one at23324
theorem at23325 : job kept 23325 = true := by decide +kernel
theorem tested23325 : Done 23325 23326 := one at23325
theorem at23326p0 : part 23326 0 = true := by decide +kernel
theorem at23326p1 : part 23326 1 = true := by decide +kernel
theorem at23326p2 : part 23326 2 = true := by decide +kernel
theorem at23326p3 : part 23326 3 = true := by decide +kernel
theorem tested23326 : Done 23326 23327 := one (join at23326p0 at23326p1 at23326p2 at23326p3)
theorem at23327 : job kept 23327 = true := by decide +kernel
theorem tested23327 : Done 23327 23328 := one at23327
theorem at23328 : job kept 23328 = true := by decide +kernel
theorem tested23328 : Done 23328 23329 := one at23328
theorem at23329p0 : part 23329 0 = true := by decide +kernel
theorem at23329p1 : part 23329 1 = true := by decide +kernel
theorem at23329p2 : part 23329 2 = true := by decide +kernel
theorem at23329p3 : part 23329 3 = true := by decide +kernel
theorem tested23329 : Done 23329 23330 := one (join at23329p0 at23329p1 at23329p2 at23329p3)
theorem at23330 : job kept 23330 = true := by decide +kernel
theorem tested23330 : Done 23330 23331 := one at23330
theorem at23331 : job kept 23331 = true := by decide +kernel
theorem tested23331 : Done 23331 23332 := one at23331
theorem at23332p0 : part 23332 0 = true := by decide +kernel
theorem at23332p1 : part 23332 1 = true := by decide +kernel
theorem at23332p2 : part 23332 2 = true := by decide +kernel
theorem at23332p3 : part 23332 3 = true := by decide +kernel
theorem tested23332 : Done 23332 23333 := one (join at23332p0 at23332p1 at23332p2 at23332p3)
theorem at23333 : job kept 23333 = true := by decide +kernel
theorem tested23333 : Done 23333 23334 := one at23333
theorem at23334 : job kept 23334 = true := by decide +kernel
theorem tested23334 : Done 23334 23335 := one at23334
theorem at23335 : job kept 23335 = true := by decide +kernel
theorem tested23335 : Done 23335 23336 := one at23335
theorem at23336 : job kept 23336 = true := by decide +kernel
theorem tested23336 : Done 23336 23337 := one at23336
theorem at23337p0 : part 23337 0 = true := by decide +kernel
theorem at23337p1 : part 23337 1 = true := by decide +kernel
theorem at23337p2 : part 23337 2 = true := by decide +kernel
theorem at23337p3 : part 23337 3 = true := by decide +kernel
theorem tested23337 : Done 23337 23338 := one (join at23337p0 at23337p1 at23337p2 at23337p3)
theorem at23338 : job kept 23338 = true := by decide +kernel
theorem tested23338 : Done 23338 23339 := one at23338
theorem at23339 : job kept 23339 = true := by decide +kernel
theorem tested23339 : Done 23339 23340 := one at23339
theorem at23340p0 : part 23340 0 = true := by decide +kernel
theorem at23340p1 : part 23340 1 = true := by decide +kernel
theorem at23340p2 : part 23340 2 = true := by decide +kernel
theorem at23340p3 : part 23340 3 = true := by decide +kernel
theorem tested23340 : Done 23340 23341 := one (join at23340p0 at23340p1 at23340p2 at23340p3)
theorem at23341 : job kept 23341 = true := by decide +kernel
theorem tested23341 : Done 23341 23342 := one at23341
theorem at23342 : batch kept 23342 2 = true := by decide +kernel
theorem tested23342 : Done 23342 23344 := lane at23342
theorem at23344p0 : part 23344 0 = true := by decide +kernel
theorem at23344p1 : part 23344 1 = true := by decide +kernel
theorem at23344p2 : part 23344 2 = true := by decide +kernel
theorem at23344p3 : part 23344 3 = true := by decide +kernel
theorem tested23344 : Done 23344 23345 := one (join at23344p0 at23344p1 at23344p2 at23344p3)
theorem at23345 : job kept 23345 = true := by decide +kernel
theorem tested23345 : Done 23345 23346 := one at23345
theorem at23346 : job kept 23346 = true := by decide +kernel
theorem tested23346 : Done 23346 23347 := one at23346
theorem at23347 : job kept 23347 = true := by decide +kernel
theorem tested23347 : Done 23347 23348 := one at23347
theorem at23348 : batch kept 23348 2 = true := by decide +kernel
theorem tested23348 : Done 23348 23350 := lane at23348
theorem at23350 : job kept 23350 = true := by decide +kernel
theorem tested23350 : Done 23350 23351 := one at23350
theorem at23351 : job kept 23351 = true := by decide +kernel
theorem tested23351 : Done 23351 23352 := one at23351
theorem at23352 : job kept 23352 = true := by decide +kernel
theorem tested23352 : Done 23352 23353 := one at23352
theorem at23353p0 : part 23353 0 = true := by decide +kernel
theorem at23353p1 : part 23353 1 = true := by decide +kernel
theorem at23353p2 : part 23353 2 = true := by decide +kernel
theorem at23353p3 : part 23353 3 = true := by decide +kernel
theorem tested23353 : Done 23353 23354 := one (join at23353p0 at23353p1 at23353p2 at23353p3)
theorem at23354 : job kept 23354 = true := by decide +kernel
theorem tested23354 : Done 23354 23355 := one at23354
theorem at23355 : job kept 23355 = true := by decide +kernel
theorem tested23355 : Done 23355 23356 := one at23355
theorem at23356p0 : part 23356 0 = true := by decide +kernel
theorem at23356p1 : part 23356 1 = true := by decide +kernel
theorem at23356p2 : part 23356 2 = true := by decide +kernel
theorem at23356p3 : part 23356 3 = true := by decide +kernel
theorem tested23356 : Done 23356 23357 := one (join at23356p0 at23356p1 at23356p2 at23356p3)
theorem at23357 : job kept 23357 = true := by decide +kernel
theorem tested23357 : Done 23357 23358 := one at23357
theorem at23358 : job kept 23358 = true := by decide +kernel
theorem tested23358 : Done 23358 23359 := one at23358
theorem at23359 : job kept 23359 = true := by decide +kernel
theorem tested23359 : Done 23359 23360 := one at23359
theorem at23360 : job kept 23360 = true := by decide +kernel
theorem tested23360 : Done 23360 23361 := one at23360
theorem at23361p0 : part 23361 0 = true := by decide +kernel
theorem at23361p1 : part 23361 1 = true := by decide +kernel
theorem at23361p2 : part 23361 2 = true := by decide +kernel
theorem at23361p3 : part 23361 3 = true := by decide +kernel
theorem tested23361 : Done 23361 23362 := one (join at23361p0 at23361p1 at23361p2 at23361p3)
theorem at23362 : job kept 23362 = true := by decide +kernel
theorem tested23362 : Done 23362 23363 := one at23362
theorem at23363 : job kept 23363 = true := by decide +kernel
theorem tested23363 : Done 23363 23364 := one at23363
theorem at23364p0 : part 23364 0 = true := by decide +kernel
theorem at23364p1 : part 23364 1 = true := by decide +kernel
theorem at23364p2 : part 23364 2 = true := by decide +kernel
theorem at23364p3 : part 23364 3 = true := by decide +kernel
theorem tested23364 : Done 23364 23365 := one (join at23364p0 at23364p1 at23364p2 at23364p3)
theorem at23365 : job kept 23365 = true := by decide +kernel
theorem tested23365 : Done 23365 23366 := one at23365
theorem at23366 : batch kept 23366 2 = true := by decide +kernel
theorem tested23366 : Done 23366 23368 := lane at23366
theorem at23368p0 : part 23368 0 = true := by decide +kernel
theorem at23368p1 : part 23368 1 = true := by decide +kernel
theorem at23368p2 : part 23368 2 = true := by decide +kernel
theorem at23368p3 : part 23368 3 = true := by decide +kernel
theorem tested23368 : Done 23368 23369 := one (join at23368p0 at23368p1 at23368p2 at23368p3)
theorem at23369 : job kept 23369 = true := by decide +kernel
theorem tested23369 : Done 23369 23370 := one at23369
theorem at23370 : job kept 23370 = true := by decide +kernel
theorem tested23370 : Done 23370 23371 := one at23370
theorem at23371 : job kept 23371 = true := by decide +kernel
theorem tested23371 : Done 23371 23372 := one at23371
theorem at23372 : batch kept 23372 2 = true := by decide +kernel
theorem tested23372 : Done 23372 23374 := lane at23372
theorem at23374p0 : part 23374 0 = true := by decide +kernel
theorem at23374p1 : part 23374 1 = true := by decide +kernel
theorem at23374p2 : part 23374 2 = true := by decide +kernel
theorem at23374p3 : part 23374 3 = true := by decide +kernel
theorem tested23374 : Done 23374 23375 := one (join at23374p0 at23374p1 at23374p2 at23374p3)
theorem at23375 : job kept 23375 = true := by decide +kernel
theorem tested23375 : Done 23375 23376 := one at23375
theorem at23376 : job kept 23376 = true := by decide +kernel
theorem tested23376 : Done 23376 23377 := one at23376
theorem at23377p0 : part 23377 0 = true := by decide +kernel
theorem at23377p1 : part 23377 1 = true := by decide +kernel
theorem at23377p2 : part 23377 2 = true := by decide +kernel
theorem at23377p3 : part 23377 3 = true := by decide +kernel
theorem tested23377 : Done 23377 23378 := one (join at23377p0 at23377p1 at23377p2 at23377p3)
theorem at23378 : job kept 23378 = true := by decide +kernel
theorem tested23378 : Done 23378 23379 := one at23378
theorem at23379 : job kept 23379 = true := by decide +kernel
theorem tested23379 : Done 23379 23380 := one at23379
theorem at23380p0 : part 23380 0 = true := by decide +kernel
theorem at23380p1 : part 23380 1 = true := by decide +kernel
theorem at23380p2 : part 23380 2 = true := by decide +kernel
theorem at23380p3 : part 23380 3 = true := by decide +kernel
theorem tested23380 : Done 23380 23381 := one (join at23380p0 at23380p1 at23380p2 at23380p3)
theorem at23381 : job kept 23381 = true := by decide +kernel
theorem tested23381 : Done 23381 23382 := one at23381
theorem at23382 : job kept 23382 = true := by decide +kernel
theorem tested23382 : Done 23382 23383 := one at23382
theorem at23383 : job kept 23383 = true := by decide +kernel
theorem tested23383 : Done 23383 23384 := one at23383
theorem at23384 : job kept 23384 = true := by decide +kernel
theorem tested23384 : Done 23384 23385 := one at23384
theorem at23385 : job kept 23385 = true := by decide +kernel
theorem tested23385 : Done 23385 23386 := one at23385
theorem at23386p0 : part 23386 0 = true := by decide +kernel
theorem at23386p1 : part 23386 1 = true := by decide +kernel
theorem at23386p2 : part 23386 2 = true := by decide +kernel
theorem at23386p3 : part 23386 3 = true := by decide +kernel
theorem tested23386 : Done 23386 23387 := one (join at23386p0 at23386p1 at23386p2 at23386p3)
theorem at23387 : job kept 23387 = true := by decide +kernel
theorem tested23387 : Done 23387 23388 := one at23387
theorem at23388 : job kept 23388 = true := by decide +kernel
theorem tested23388 : Done 23388 23389 := one at23388
theorem at23389 : job kept 23389 = true := by decide +kernel
theorem tested23389 : Done 23389 23390 := one at23389
theorem at23390 : batch kept 23390 2 = true := by decide +kernel
theorem tested23390 : Done 23390 23392 := lane at23390
theorem at23392 : job kept 23392 = true := by decide +kernel
theorem tested23392 : Done 23392 23393 := one at23392
theorem at23393 : job kept 23393 = true := by decide +kernel
theorem tested23393 : Done 23393 23394 := one at23393
theorem at23394 : job kept 23394 = true := by decide +kernel
theorem tested23394 : Done 23394 23395 := one at23394
theorem at23395 : job kept 23395 = true := by decide +kernel
theorem tested23395 : Done 23395 23396 := one at23395
theorem at23396 : job kept 23396 = true := by decide +kernel
theorem tested23396 : Done 23396 23397 := one at23396
theorem at23397 : job kept 23397 = true := by decide +kernel
theorem tested23397 : Done 23397 23398 := one at23397
theorem at23398 : job kept 23398 = true := by decide +kernel
theorem tested23398 : Done 23398 23399 := one at23398
theorem at23399 : job kept 23399 = true := by decide +kernel
theorem tested23399 : Done 23399 23400 := one at23399
theorem at23400p0 : part 23400 0 = true := by decide +kernel
theorem at23400p1 : part 23400 1 = true := by decide +kernel
theorem at23400p2 : part 23400 2 = true := by decide +kernel
theorem at23400p3 : part 23400 3 = true := by decide +kernel
theorem tested23400 : Done 23400 23401 := one (join at23400p0 at23400p1 at23400p2 at23400p3)
theorem at23401p0 : part 23401 0 = true := by decide +kernel
theorem at23401p1 : part 23401 1 = true := by decide +kernel
theorem at23401p2 : part 23401 2 = true := by decide +kernel
theorem at23401p3 : part 23401 3 = true := by decide +kernel
theorem tested23401 : Done 23401 23402 := one (join at23401p0 at23401p1 at23401p2 at23401p3)
theorem at23402 : batch kept 23402 2 = true := by decide +kernel
theorem tested23402 : Done 23402 23404 := lane at23402
theorem at23404p0 : part 23404 0 = true := by decide +kernel
theorem at23404p1 : part 23404 1 = true := by decide +kernel
theorem at23404p2 : part 23404 2 = true := by decide +kernel
theorem at23404p3 : part 23404 3 = true := by decide +kernel
theorem tested23404 : Done 23404 23405 := one (join at23404p0 at23404p1 at23404p2 at23404p3)
theorem at23405 : job kept 23405 = true := by decide +kernel
theorem tested23405 : Done 23405 23406 := one at23405
theorem at23406 : job kept 23406 = true := by decide +kernel
theorem tested23406 : Done 23406 23407 := one at23406
theorem at23407 : job kept 23407 = true := by decide +kernel
theorem tested23407 : Done 23407 23408 := one at23407
theorem at23408 : job kept 23408 = true := by decide +kernel
theorem tested23408 : Done 23408 23409 := one at23408
theorem at23409p0 : part 23409 0 = true := by decide +kernel
theorem at23409p1 : part 23409 1 = true := by decide +kernel
theorem at23409p2 : part 23409 2 = true := by decide +kernel
theorem at23409p3 : part 23409 3 = true := by decide +kernel
theorem tested23409 : Done 23409 23410 := one (join at23409p0 at23409p1 at23409p2 at23409p3)

theorem page23237 : Done 23237 23410 :=
  (pair (pair (pair (pair (pair (pair (pair tested23237 tested23239) (pair tested23240 (pair tested23241 tested23242))) (pair (pair tested23243 tested23244) (pair tested23245 (pair tested23246 tested23248)))) (pair (pair (pair tested23249 tested23250) (pair tested23251 (pair tested23252 tested23253))) (pair (pair tested23254 tested23255) (pair tested23256 (pair tested23257 tested23258))))) (pair (pair (pair (pair tested23260 tested23261) (pair tested23262 (pair tested23263 tested23264))) (pair (pair tested23265 tested23266) (pair tested23267 (pair tested23268 tested23269)))) (pair (pair (pair tested23270 tested23271) (pair tested23272 (pair tested23273 tested23274))) (pair (pair tested23275 tested23276) (pair tested23277 (pair tested23278 tested23279)))))) (pair (pair (pair (pair (pair tested23280 tested23281) (pair tested23282 (pair tested23284 tested23285))) (pair (pair tested23286 tested23287) (pair tested23288 (pair tested23289 tested23290)))) (pair (pair (pair tested23291 tested23292) (pair tested23293 (pair tested23294 tested23295))) (pair (pair tested23296 tested23297) (pair tested23298 (pair tested23299 tested23300))))) (pair (pair (pair (pair tested23301 tested23302) (pair tested23303 (pair tested23304 tested23305))) (pair (pair tested23306 tested23308) (pair tested23309 (pair tested23310 tested23311)))) (pair (pair (pair tested23312 tested23313) (pair tested23314 (pair tested23315 tested23316))) (pair (pair tested23317 tested23319) (pair tested23320 (pair tested23321 tested23322))))))) (pair (pair (pair (pair (pair (pair tested23323 tested23324) (pair tested23325 (pair tested23326 tested23327))) (pair (pair tested23328 tested23329) (pair tested23330 (pair tested23331 tested23332)))) (pair (pair (pair tested23333 tested23334) (pair tested23335 (pair tested23336 tested23337))) (pair (pair tested23338 tested23339) (pair tested23340 (pair tested23341 tested23342))))) (pair (pair (pair (pair tested23344 tested23345) (pair tested23346 (pair tested23347 tested23348))) (pair (pair tested23350 tested23351) (pair tested23352 (pair tested23353 tested23354)))) (pair (pair (pair tested23355 tested23356) (pair tested23357 (pair tested23358 tested23359))) (pair (pair tested23360 tested23361) (pair tested23362 (pair tested23363 tested23364)))))) (pair (pair (pair (pair (pair tested23365 tested23366) (pair tested23368 (pair tested23369 tested23370))) (pair (pair tested23371 tested23372) (pair tested23374 (pair tested23375 tested23376)))) (pair (pair (pair tested23377 tested23378) (pair tested23379 (pair tested23380 tested23381))) (pair (pair tested23382 tested23383) (pair tested23384 (pair tested23385 tested23386))))) (pair (pair (pair (pair tested23387 tested23388) (pair tested23389 (pair tested23390 tested23392))) (pair (pair tested23393 tested23394) (pair tested23395 (pair tested23396 tested23397)))) (pair (pair (pair tested23398 tested23399) (pair tested23400 (pair tested23401 tested23402))) (pair (pair tested23404 (pair tested23405 tested23406)) (pair tested23407 (pair tested23408 tested23409))))))))

end A366724.Junco
#print axioms A366724.Junco.page23237
