import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at79201p0 : part 79201 0 = true := by decide +kernel
theorem at79201p1 : part 79201 1 = true := by decide +kernel
theorem at79201p2 : part 79201 2 = true := by decide +kernel
theorem at79201p3 : part 79201 3 = true := by decide +kernel
theorem tested79201 : Done 79201 79202 := one (join at79201p0 at79201p1 at79201p2 at79201p3)
theorem at79202 : batch kept 79202 2 = true := by decide +kernel
theorem tested79202 : Done 79202 79204 := lane at79202
theorem at79204p0 : part 79204 0 = true := by decide +kernel
theorem at79204p1 : part 79204 1 = true := by decide +kernel
theorem at79204p2 : part 79204 2 = true := by decide +kernel
theorem at79204p3 : part 79204 3 = true := by decide +kernel
theorem tested79204 : Done 79204 79205 := one (join at79204p0 at79204p1 at79204p2 at79204p3)
theorem at79205 : job kept 79205 = true := by decide +kernel
theorem tested79205 : Done 79205 79206 := one at79205
theorem at79206 : job kept 79206 = true := by decide +kernel
theorem tested79206 : Done 79206 79207 := one at79206
theorem at79207 : batch kept 79207 2 = true := by decide +kernel
theorem tested79207 : Done 79207 79209 := lane at79207
theorem at79209 : job kept 79209 = true := by decide +kernel
theorem tested79209 : Done 79209 79210 := one at79209
theorem at79210 : batch kept 79210 2 = true := by decide +kernel
theorem tested79210 : Done 79210 79212 := lane at79210
theorem at79212 : batch kept 79212 2 = true := by decide +kernel
theorem tested79212 : Done 79212 79214 := lane at79212
theorem at79214 : batch kept 79214 2 = true := by decide +kernel
theorem tested79214 : Done 79214 79216 := lane at79214
theorem at79216 : job kept 79216 = true := by decide +kernel
theorem tested79216 : Done 79216 79217 := one at79216
theorem at79217 : batch kept 79217 2 = true := by decide +kernel
theorem tested79217 : Done 79217 79219 := lane at79217
theorem at79219 : batch kept 79219 2 = true := by decide +kernel
theorem tested79219 : Done 79219 79221 := lane at79219
theorem at79221 : batch kept 79221 3 = true := by decide +kernel
theorem tested79221 : Done 79221 79224 := lane at79221
theorem at79224 : job kept 79224 = true := by decide +kernel
theorem tested79224 : Done 79224 79225 := one at79224
theorem at79225p0 : part 79225 0 = true := by decide +kernel
theorem at79225p1 : part 79225 1 = true := by decide +kernel
theorem at79225p2 : part 79225 2 = true := by decide +kernel
theorem at79225p3 : part 79225 3 = true := by decide +kernel
theorem tested79225 : Done 79225 79226 := one (join at79225p0 at79225p1 at79225p2 at79225p3)
theorem at79226 : batch kept 79226 2 = true := by decide +kernel
theorem tested79226 : Done 79226 79228 := lane at79226
theorem at79228 : job kept 79228 = true := by decide +kernel
theorem tested79228 : Done 79228 79229 := one at79228
theorem at79229 : batch kept 79229 3 = true := by decide +kernel
theorem tested79229 : Done 79229 79232 := lane at79229
theorem at79232 : batch kept 79232 2 = true := by decide +kernel
theorem tested79232 : Done 79232 79234 := lane at79232
theorem at79234 : job kept 79234 = true := by decide +kernel
theorem tested79234 : Done 79234 79235 := one at79234
theorem at79235 : job kept 79235 = true := by decide +kernel
theorem tested79235 : Done 79235 79236 := one at79235
theorem at79236 : job kept 79236 = true := by decide +kernel
theorem tested79236 : Done 79236 79237 := one at79236
theorem at79237 : batch kept 79237 3 = true := by decide +kernel
theorem tested79237 : Done 79237 79240 := lane at79237
theorem at79240 : job kept 79240 = true := by decide +kernel
theorem tested79240 : Done 79240 79241 := one at79240
theorem at79241 : job kept 79241 = true := by decide +kernel
theorem tested79241 : Done 79241 79242 := one at79241
theorem at79242 : batch kept 79242 2 = true := by decide +kernel
theorem tested79242 : Done 79242 79244 := lane at79242
theorem at79244 : batch kept 79244 2 = true := by decide +kernel
theorem tested79244 : Done 79244 79246 := lane at79244
theorem at79246 : job kept 79246 = true := by decide +kernel
theorem tested79246 : Done 79246 79247 := one at79246
theorem at79247 : batch kept 79247 2 = true := by decide +kernel
theorem tested79247 : Done 79247 79249 := lane at79247
theorem at79249p0 : part 79249 0 = true := by decide +kernel
theorem at79249p1 : part 79249 1 = true := by decide +kernel
theorem at79249p2 : part 79249 2 = true := by decide +kernel
theorem at79249p3 : part 79249 3 = true := by decide +kernel
theorem tested79249 : Done 79249 79250 := one (join at79249p0 at79249p1 at79249p2 at79249p3)
theorem at79250 : batch kept 79250 2 = true := by decide +kernel
theorem tested79250 : Done 79250 79252 := lane at79250
theorem at79252 : batch kept 79252 2 = true := by decide +kernel
theorem tested79252 : Done 79252 79254 := lane at79252
theorem at79254 : job kept 79254 = true := by decide +kernel
theorem tested79254 : Done 79254 79255 := one at79254
theorem at79255 : job kept 79255 = true := by decide +kernel
theorem tested79255 : Done 79255 79256 := one at79255
theorem at79256 : batch kept 79256 2 = true := by decide +kernel
theorem tested79256 : Done 79256 79258 := lane at79256
theorem at79258 : batch kept 79258 2 = true := by decide +kernel
theorem tested79258 : Done 79258 79260 := lane at79258
theorem at79260 : job kept 79260 = true := by decide +kernel
theorem tested79260 : Done 79260 79261 := one at79260
theorem at79261 : batch kept 79261 3 = true := by decide +kernel
theorem tested79261 : Done 79261 79264 := lane at79261
theorem at79264 : job kept 79264 = true := by decide +kernel
theorem tested79264 : Done 79264 79265 := one at79264
theorem at79265 : batch kept 79265 2 = true := by decide +kernel
theorem tested79265 : Done 79265 79267 := lane at79265
theorem at79267 : batch kept 79267 2 = true := by decide +kernel
theorem tested79267 : Done 79267 79269 := lane at79267
theorem at79269 : job kept 79269 = true := by decide +kernel
theorem tested79269 : Done 79269 79270 := one at79269
theorem at79270 : job kept 79270 = true := by decide +kernel
theorem tested79270 : Done 79270 79271 := one at79270
theorem at79271 : batch kept 79271 2 = true := by decide +kernel
theorem tested79271 : Done 79271 79273 := lane at79271
theorem at79273 : job kept 79273 = true := by decide +kernel
theorem tested79273 : Done 79273 79274 := one at79273
theorem at79274 : batch kept 79274 2 = true := by decide +kernel
theorem tested79274 : Done 79274 79276 := lane at79274
theorem at79276p0 : part 79276 0 = true := by decide +kernel
theorem at79276p1 : part 79276 1 = true := by decide +kernel
theorem at79276p2 : part 79276 2 = true := by decide +kernel
theorem at79276p3 : part 79276 3 = true := by decide +kernel
theorem tested79276 : Done 79276 79277 := one (join at79276p0 at79276p1 at79276p2 at79276p3)
theorem at79277 : batch kept 79277 3 = true := by decide +kernel
theorem tested79277 : Done 79277 79280 := lane at79277
theorem at79280 : job kept 79280 = true := by decide +kernel
theorem tested79280 : Done 79280 79281 := one at79280
theorem at79281 : job kept 79281 = true := by decide +kernel
theorem tested79281 : Done 79281 79282 := one at79281
theorem at79282 : batch kept 79282 2 = true := by decide +kernel
theorem tested79282 : Done 79282 79284 := lane at79282
theorem at79284 : job kept 79284 = true := by decide +kernel
theorem tested79284 : Done 79284 79285 := one at79284
theorem at79285 : batch kept 79285 3 = true := by decide +kernel
theorem tested79285 : Done 79285 79288 := lane at79285
theorem at79288 : job kept 79288 = true := by decide +kernel
theorem tested79288 : Done 79288 79289 := one at79288
theorem at79289 : job kept 79289 = true := by decide +kernel
theorem tested79289 : Done 79289 79290 := one at79289
theorem at79290 : job kept 79290 = true := by decide +kernel
theorem tested79290 : Done 79290 79291 := one at79290
theorem at79291 : batch kept 79291 2 = true := by decide +kernel
theorem tested79291 : Done 79291 79293 := lane at79291
theorem at79293 : job kept 79293 = true := by decide +kernel
theorem tested79293 : Done 79293 79294 := one at79293
theorem at79294 : job kept 79294 = true := by decide +kernel
theorem tested79294 : Done 79294 79295 := one at79294
theorem at79295 : job kept 79295 = true := by decide +kernel
theorem tested79295 : Done 79295 79296 := one at79295
theorem at79296 : job kept 79296 = true := by decide +kernel
theorem tested79296 : Done 79296 79297 := one at79296
theorem at79297 : job kept 79297 = true := by decide +kernel
theorem tested79297 : Done 79297 79298 := one at79297
theorem at79298 : batch kept 79298 2 = true := by decide +kernel
theorem tested79298 : Done 79298 79300 := lane at79298
theorem at79300 : job kept 79300 = true := by decide +kernel
theorem tested79300 : Done 79300 79301 := one at79300
theorem at79301 : batch kept 79301 3 = true := by decide +kernel
theorem tested79301 : Done 79301 79304 := lane at79301
theorem at79304 : job kept 79304 = true := by decide +kernel
theorem tested79304 : Done 79304 79305 := one at79304
theorem at79305 : job kept 79305 = true := by decide +kernel
theorem tested79305 : Done 79305 79306 := one at79305
theorem at79306 : job kept 79306 = true := by decide +kernel
theorem tested79306 : Done 79306 79307 := one at79306
theorem at79307 : batch kept 79307 2 = true := by decide +kernel
theorem tested79307 : Done 79307 79309 := lane at79307
theorem at79309 : batch kept 79309 2 = true := by decide +kernel
theorem tested79309 : Done 79309 79311 := lane at79309
theorem at79311 : job kept 79311 = true := by decide +kernel
theorem tested79311 : Done 79311 79312 := one at79311
theorem at79312 : job kept 79312 = true := by decide +kernel
theorem tested79312 : Done 79312 79313 := one at79312
theorem at79313 : batch kept 79313 2 = true := by decide +kernel
theorem tested79313 : Done 79313 79315 := lane at79313
theorem at79315 : batch kept 79315 2 = true := by decide +kernel
theorem tested79315 : Done 79315 79317 := lane at79315
theorem at79317 : batch kept 79317 2 = true := by decide +kernel
theorem tested79317 : Done 79317 79319 := lane at79317
theorem at79319 : batch kept 79319 2 = true := by decide +kernel
theorem tested79319 : Done 79319 79321 := lane at79319
theorem at79321p0 : part 79321 0 = true := by decide +kernel
theorem at79321p1 : part 79321 1 = true := by decide +kernel
theorem at79321p2 : part 79321 2 = true := by decide +kernel
theorem at79321p3 : part 79321 3 = true := by decide +kernel
theorem tested79321 : Done 79321 79322 := one (join at79321p0 at79321p1 at79321p2 at79321p3)
theorem at79322 : batch kept 79322 2 = true := by decide +kernel
theorem tested79322 : Done 79322 79324 := lane at79322
theorem at79324 : job kept 79324 = true := by decide +kernel
theorem tested79324 : Done 79324 79325 := one at79324
theorem at79325 : batch kept 79325 2 = true := by decide +kernel
theorem tested79325 : Done 79325 79327 := lane at79325
theorem at79327 : batch kept 79327 2 = true := by decide +kernel
theorem tested79327 : Done 79327 79329 := lane at79327
theorem at79329 : job kept 79329 = true := by decide +kernel
theorem tested79329 : Done 79329 79330 := one at79329
theorem at79330 : job kept 79330 = true := by decide +kernel
theorem tested79330 : Done 79330 79331 := one at79330
theorem at79331 : job kept 79331 = true := by decide +kernel
theorem tested79331 : Done 79331 79332 := one at79331
theorem at79332 : job kept 79332 = true := by decide +kernel
theorem tested79332 : Done 79332 79333 := one at79332
theorem at79333 : batch kept 79333 3 = true := by decide +kernel
theorem tested79333 : Done 79333 79336 := lane at79333
theorem at79336 : job kept 79336 = true := by decide +kernel
theorem tested79336 : Done 79336 79337 := one at79336
theorem at79337 : batch kept 79337 2 = true := by decide +kernel
theorem tested79337 : Done 79337 79339 := lane at79337
theorem at79339 : job kept 79339 = true := by decide +kernel
theorem tested79339 : Done 79339 79340 := one at79339
theorem at79340 : batch kept 79340 2 = true := by decide +kernel
theorem tested79340 : Done 79340 79342 := lane at79340
theorem at79342 : batch kept 79342 2 = true := by decide +kernel
theorem tested79342 : Done 79342 79344 := lane at79342
theorem at79344 : job kept 79344 = true := by decide +kernel
theorem tested79344 : Done 79344 79345 := one at79344
theorem at79345 : job kept 79345 = true := by decide +kernel
theorem tested79345 : Done 79345 79346 := one at79345
theorem at79346 : batch kept 79346 2 = true := by decide +kernel
theorem tested79346 : Done 79346 79348 := lane at79346
theorem at79348 : batch kept 79348 2 = true := by decide +kernel
theorem tested79348 : Done 79348 79350 := lane at79348
theorem at79350 : job kept 79350 = true := by decide +kernel
theorem tested79350 : Done 79350 79351 := one at79350
theorem at79351 : batch kept 79351 2 = true := by decide +kernel
theorem tested79351 : Done 79351 79353 := lane at79351
theorem at79353 : job kept 79353 = true := by decide +kernel
theorem tested79353 : Done 79353 79354 := one at79353
theorem at79354 : job kept 79354 = true := by decide +kernel
theorem tested79354 : Done 79354 79355 := one at79354
theorem at79355 : batch kept 79355 2 = true := by decide +kernel
theorem tested79355 : Done 79355 79357 := lane at79355
theorem at79357 : batch kept 79357 3 = true := by decide +kernel
theorem tested79357 : Done 79357 79360 := lane at79357
theorem at79360 : job kept 79360 = true := by decide +kernel
theorem tested79360 : Done 79360 79361 := one at79360
theorem at79361 : batch kept 79361 2 = true := by decide +kernel
theorem tested79361 : Done 79361 79363 := lane at79361
theorem at79363 : batch kept 79363 3 = true := by decide +kernel
theorem tested79363 : Done 79363 79366 := lane at79363
theorem at79366 : job kept 79366 = true := by decide +kernel
theorem tested79366 : Done 79366 79367 := one at79366
theorem at79367 : batch kept 79367 2 = true := by decide +kernel
theorem tested79367 : Done 79367 79369 := lane at79367
theorem at79369p0 : part 79369 0 = true := by decide +kernel
theorem at79369p1 : part 79369 1 = true := by decide +kernel
theorem at79369p2 : part 79369 2 = true := by decide +kernel
theorem at79369p3 : part 79369 3 = true := by decide +kernel
theorem tested79369 : Done 79369 79370 := one (join at79369p0 at79369p1 at79369p2 at79369p3)
theorem at79370 : batch kept 79370 2 = true := by decide +kernel
theorem tested79370 : Done 79370 79372 := lane at79370
theorem at79372 : job kept 79372 = true := by decide +kernel
theorem tested79372 : Done 79372 79373 := one at79372
theorem at79373 : batch kept 79373 2 = true := by decide +kernel
theorem tested79373 : Done 79373 79375 := lane at79373
theorem at79375 : batch kept 79375 2 = true := by decide +kernel
theorem tested79375 : Done 79375 79377 := lane at79375
theorem at79377 : job kept 79377 = true := by decide +kernel
theorem tested79377 : Done 79377 79378 := one at79377
theorem at79378 : batch kept 79378 2 = true := by decide +kernel
theorem tested79378 : Done 79378 79380 := lane at79378
theorem at79380 : job kept 79380 = true := by decide +kernel
theorem tested79380 : Done 79380 79381 := one at79380
theorem at79381 : batch kept 79381 2 = true := by decide +kernel
theorem tested79381 : Done 79381 79383 := lane at79381
theorem at79383 : job kept 79383 = true := by decide +kernel
theorem tested79383 : Done 79383 79384 := one at79383
theorem at79384 : job kept 79384 = true := by decide +kernel
theorem tested79384 : Done 79384 79385 := one at79384
theorem at79385 : job kept 79385 = true := by decide +kernel
theorem tested79385 : Done 79385 79386 := one at79385
theorem at79386 : job kept 79386 = true := by decide +kernel
theorem tested79386 : Done 79386 79387 := one at79386
theorem at79387 : batch kept 79387 3 = true := by decide +kernel
theorem tested79387 : Done 79387 79390 := lane at79387
theorem at79390 : batch kept 79390 2 = true := by decide +kernel
theorem tested79390 : Done 79390 79392 := lane at79390
theorem at79392 : job kept 79392 = true := by decide +kernel
theorem tested79392 : Done 79392 79393 := one at79392
theorem at79393 : job kept 79393 = true := by decide +kernel
theorem tested79393 : Done 79393 79394 := one at79393
theorem at79394 : batch kept 79394 2 = true := by decide +kernel
theorem tested79394 : Done 79394 79396 := lane at79394
theorem at79396p0 : part 79396 0 = true := by decide +kernel
theorem at79396p1 : part 79396 1 = true := by decide +kernel
theorem at79396p2 : part 79396 2 = true := by decide +kernel
theorem at79396p3 : part 79396 3 = true := by decide +kernel
theorem tested79396 : Done 79396 79397 := one (join at79396p0 at79396p1 at79396p2 at79396p3)
theorem at79397 : batch kept 79397 3 = true := by decide +kernel
theorem tested79397 : Done 79397 79400 := lane at79397
theorem at79400 : job kept 79400 = true := by decide +kernel
theorem tested79400 : Done 79400 79401 := one at79400
theorem at79401 : job kept 79401 = true := by decide +kernel
theorem tested79401 : Done 79401 79402 := one at79401
theorem at79402 : batch kept 79402 2 = true := by decide +kernel
theorem tested79402 : Done 79402 79404 := lane at79402
theorem at79404 : job kept 79404 = true := by decide +kernel
theorem tested79404 : Done 79404 79405 := one at79404
theorem at79405 : batch kept 79405 3 = true := by decide +kernel
theorem tested79405 : Done 79405 79408 := lane at79405
theorem at79408 : job kept 79408 = true := by decide +kernel
theorem tested79408 : Done 79408 79409 := one at79408
theorem at79409 : job kept 79409 = true := by decide +kernel
theorem tested79409 : Done 79409 79410 := one at79409
theorem at79410 : job kept 79410 = true := by decide +kernel
theorem tested79410 : Done 79410 79411 := one at79410
theorem at79411 : batch kept 79411 3 = true := by decide +kernel
theorem tested79411 : Done 79411 79414 := lane at79411
theorem at79414 : job kept 79414 = true := by decide +kernel
theorem tested79414 : Done 79414 79415 := one at79414
theorem at79415 : job kept 79415 = true := by decide +kernel
theorem tested79415 : Done 79415 79416 := one at79415
theorem at79416 : job kept 79416 = true := by decide +kernel
theorem tested79416 : Done 79416 79417 := one at79416
theorem at79417 : job kept 79417 = true := by decide +kernel
theorem tested79417 : Done 79417 79418 := one at79417
theorem at79418 : batch kept 79418 2 = true := by decide +kernel
theorem tested79418 : Done 79418 79420 := lane at79418
theorem at79420 : job kept 79420 = true := by decide +kernel
theorem tested79420 : Done 79420 79421 := one at79420
theorem at79421 : batch kept 79421 3 = true := by decide +kernel
theorem tested79421 : Done 79421 79424 := lane at79421
theorem at79424 : job kept 79424 = true := by decide +kernel
theorem tested79424 : Done 79424 79425 := one at79424
theorem at79425 : job kept 79425 = true := by decide +kernel
theorem tested79425 : Done 79425 79426 := one at79425
theorem at79426 : job kept 79426 = true := by decide +kernel
theorem tested79426 : Done 79426 79427 := one at79426
theorem at79427 : batch kept 79427 2 = true := by decide +kernel
theorem tested79427 : Done 79427 79429 := lane at79427
theorem at79429 : batch kept 79429 2 = true := by decide +kernel
theorem tested79429 : Done 79429 79431 := lane at79429
theorem at79431 : job kept 79431 = true := by decide +kernel
theorem tested79431 : Done 79431 79432 := one at79431
theorem at79432 : batch kept 79432 2 = true := by decide +kernel
theorem tested79432 : Done 79432 79434 := lane at79432
theorem at79434 : job kept 79434 = true := by decide +kernel
theorem tested79434 : Done 79434 79435 := one at79434
theorem at79435 : batch kept 79435 2 = true := by decide +kernel
theorem tested79435 : Done 79435 79437 := lane at79435
theorem at79437 : job kept 79437 = true := by decide +kernel
theorem tested79437 : Done 79437 79438 := one at79437
theorem at79438 : batch kept 79438 2 = true := by decide +kernel
theorem tested79438 : Done 79438 79440 := lane at79438
theorem at79440 : job kept 79440 = true := by decide +kernel
theorem tested79440 : Done 79440 79441 := one at79440
theorem at79441p0 : part 79441 0 = true := by decide +kernel
theorem at79441p1 : part 79441 1 = true := by decide +kernel
theorem at79441p2 : part 79441 2 = true := by decide +kernel
theorem at79441p3 : part 79441 3 = true := by decide +kernel
theorem tested79441 : Done 79441 79442 := one (join at79441p0 at79441p1 at79441p2 at79441p3)
theorem at79442 : batch kept 79442 2 = true := by decide +kernel
theorem tested79442 : Done 79442 79444 := lane at79442
theorem at79444p0 : part 79444 0 = true := by decide +kernel
theorem at79444p1 : part 79444 1 = true := by decide +kernel
theorem at79444p2 : part 79444 2 = true := by decide +kernel
theorem at79444p3 : part 79444 3 = true := by decide +kernel
theorem tested79444 : Done 79444 79445 := one (join at79444p0 at79444p1 at79444p2 at79444p3)
theorem at79445 : batch kept 79445 4 = true := by decide +kernel
theorem tested79445 : Done 79445 79449 := lane at79445
theorem at79449p0 : part 79449 0 = true := by decide +kernel
theorem at79449p1 : part 79449 1 = true := by decide +kernel
theorem at79449p2 : part 79449 2 = true := by decide +kernel
theorem at79449p3 : part 79449 3 = true := by decide +kernel
theorem tested79449 : Done 79449 79450 := one (join at79449p0 at79449p1 at79449p2 at79449p3)
theorem at79450 : batch kept 79450 2 = true := by decide +kernel
theorem tested79450 : Done 79450 79452 := lane at79450
theorem at79452 : batch kept 79452 2 = true := by decide +kernel
theorem tested79452 : Done 79452 79454 := lane at79452
theorem at79454 : batch kept 79454 2 = true := by decide +kernel
theorem tested79454 : Done 79454 79456 := lane at79454
theorem at79456p0 : part 79456 0 = true := by decide +kernel
theorem at79456p1 : part 79456 1 = true := by decide +kernel
theorem at79456p2 : part 79456 2 = true := by decide +kernel
theorem at79456p3 : part 79456 3 = true := by decide +kernel
theorem tested79456 : Done 79456 79457 := one (join at79456p0 at79456p1 at79456p2 at79456p3)
theorem at79457 : batch kept 79457 2 = true := by decide +kernel
theorem tested79457 : Done 79457 79459 := lane at79457
theorem at79459 : job kept 79459 = true := by decide +kernel
theorem tested79459 : Done 79459 79460 := one at79459
theorem at79460 : batch kept 79460 3 = true := by decide +kernel
theorem tested79460 : Done 79460 79463 := lane at79460
theorem at79463 : batch kept 79463 2 = true := by decide +kernel
theorem tested79463 : Done 79463 79465 := lane at79463
theorem at79465p0 : part 79465 0 = true := by decide +kernel
theorem at79465p1 : part 79465 1 = true := by decide +kernel
theorem at79465p2 : part 79465 2 = true := by decide +kernel
theorem at79465p3 : part 79465 3 = true := by decide +kernel
theorem tested79465 : Done 79465 79466 := one (join at79465p0 at79465p1 at79465p2 at79465p3)
theorem at79466 : batch kept 79466 2 = true := by decide +kernel
theorem tested79466 : Done 79466 79468 := lane at79466
theorem at79468 : batch kept 79468 2 = true := by decide +kernel
theorem tested79468 : Done 79468 79470 := lane at79468
theorem at79470 : job kept 79470 = true := by decide +kernel
theorem tested79470 : Done 79470 79471 := one at79470
theorem at79471 : batch kept 79471 2 = true := by decide +kernel
theorem tested79471 : Done 79471 79473 := lane at79471
theorem at79473 : job kept 79473 = true := by decide +kernel
theorem tested79473 : Done 79473 79474 := one at79473
theorem at79474 : job kept 79474 = true := by decide +kernel
theorem tested79474 : Done 79474 79475 := one at79474
theorem at79475 : job kept 79475 = true := by decide +kernel
theorem tested79475 : Done 79475 79476 := one at79475
theorem at79476 : job kept 79476 = true := by decide +kernel
theorem tested79476 : Done 79476 79477 := one at79476
theorem at79477 : batch kept 79477 3 = true := by decide +kernel
theorem tested79477 : Done 79477 79480 := lane at79477
theorem at79480 : job kept 79480 = true := by decide +kernel
theorem tested79480 : Done 79480 79481 := one at79480
theorem at79481 : batch kept 79481 3 = true := by decide +kernel
theorem tested79481 : Done 79481 79484 := lane at79481
theorem at79484 : batch kept 79484 2 = true := by decide +kernel
theorem tested79484 : Done 79484 79486 := lane at79484
theorem at79486 : job kept 79486 = true := by decide +kernel
theorem tested79486 : Done 79486 79487 := one at79486
theorem at79487 : batch kept 79487 2 = true := by decide +kernel
theorem tested79487 : Done 79487 79489 := lane at79487
theorem at79489p0 : part 79489 0 = true := by decide +kernel
theorem at79489p1 : part 79489 1 = true := by decide +kernel
theorem at79489p2 : part 79489 2 = true := by decide +kernel
theorem at79489p3 : part 79489 3 = true := by decide +kernel
theorem tested79489 : Done 79489 79490 := one (join at79489p0 at79489p1 at79489p2 at79489p3)
theorem at79490 : batch kept 79490 2 = true := by decide +kernel
theorem tested79490 : Done 79490 79492 := lane at79490
theorem at79492 : batch kept 79492 2 = true := by decide +kernel
theorem tested79492 : Done 79492 79494 := lane at79492
theorem at79494 : job kept 79494 = true := by decide +kernel
theorem tested79494 : Done 79494 79495 := one at79494
theorem at79495 : batch kept 79495 2 = true := by decide +kernel
theorem tested79495 : Done 79495 79497 := lane at79495
theorem at79497 : job kept 79497 = true := by decide +kernel
theorem tested79497 : Done 79497 79498 := one at79497
theorem at79498 : batch kept 79498 2 = true := by decide +kernel
theorem tested79498 : Done 79498 79500 := lane at79498
theorem at79500 : job kept 79500 = true := by decide +kernel
theorem tested79500 : Done 79500 79501 := one at79500
theorem at79501 : batch kept 79501 2 = true := by decide +kernel
theorem tested79501 : Done 79501 79503 := lane at79501
theorem at79503 : job kept 79503 = true := by decide +kernel
theorem tested79503 : Done 79503 79504 := one at79503
theorem at79504 : job kept 79504 = true := by decide +kernel
theorem tested79504 : Done 79504 79505 := one at79504
theorem at79505 : batch kept 79505 2 = true := by decide +kernel
theorem tested79505 : Done 79505 79507 := lane at79505
theorem at79507 : batch kept 79507 3 = true := by decide +kernel
theorem tested79507 : Done 79507 79510 := lane at79507
theorem at79510 : batch kept 79510 2 = true := by decide +kernel
theorem tested79510 : Done 79510 79512 := lane at79510
theorem at79512 : job kept 79512 = true := by decide +kernel
theorem tested79512 : Done 79512 79513 := one at79512
theorem at79513 : job kept 79513 = true := by decide +kernel
theorem tested79513 : Done 79513 79514 := one at79513
theorem at79514 : batch kept 79514 2 = true := by decide +kernel
theorem tested79514 : Done 79514 79516 := lane at79514
theorem at79516 : job kept 79516 = true := by decide +kernel
theorem tested79516 : Done 79516 79517 := one at79516
theorem at79517 : batch kept 79517 2 = true := by decide +kernel
theorem tested79517 : Done 79517 79519 := lane at79517
theorem at79519 : job kept 79519 = true := by decide +kernel
theorem tested79519 : Done 79519 79520 := one at79519
theorem at79520 : job kept 79520 = true := by decide +kernel
theorem tested79520 : Done 79520 79521 := one at79520
theorem at79521p0 : part 79521 0 = true := by decide +kernel
theorem at79521p1 : part 79521 1 = true := by decide +kernel
theorem at79521p2 : part 79521 2 = true := by decide +kernel
theorem at79521p3 : part 79521 3 = true := by decide +kernel
theorem tested79521 : Done 79521 79522 := one (join at79521p0 at79521p1 at79521p2 at79521p3)
theorem at79522 : batch kept 79522 2 = true := by decide +kernel
theorem tested79522 : Done 79522 79524 := lane at79522
theorem at79524 : job kept 79524 = true := by decide +kernel
theorem tested79524 : Done 79524 79525 := one at79524
theorem at79525 : batch kept 79525 3 = true := by decide +kernel
theorem tested79525 : Done 79525 79528 := lane at79525
theorem at79528 : job kept 79528 = true := by decide +kernel
theorem tested79528 : Done 79528 79529 := one at79528
theorem at79529 : job kept 79529 = true := by decide +kernel
theorem tested79529 : Done 79529 79530 := one at79529
theorem at79530 : job kept 79530 = true := by decide +kernel
theorem tested79530 : Done 79530 79531 := one at79530
theorem at79531 : batch kept 79531 3 = true := by decide +kernel
theorem tested79531 : Done 79531 79534 := lane at79531
theorem at79534 : job kept 79534 = true := by decide +kernel
theorem tested79534 : Done 79534 79535 := one at79534
theorem at79535 : job kept 79535 = true := by decide +kernel
theorem tested79535 : Done 79535 79536 := one at79535
theorem at79536 : job kept 79536 = true := by decide +kernel
theorem tested79536 : Done 79536 79537 := one at79536
theorem at79537 : job kept 79537 = true := by decide +kernel
theorem tested79537 : Done 79537 79538 := one at79537
theorem at79538 : batch kept 79538 2 = true := by decide +kernel
theorem tested79538 : Done 79538 79540 := lane at79538
theorem at79540p0 : part 79540 0 = true := by decide +kernel
theorem at79540p1 : part 79540 1 = true := by decide +kernel
theorem at79540p2 : part 79540 2 = true := by decide +kernel
theorem at79540p3 : part 79540 3 = true := by decide +kernel
theorem tested79540 : Done 79540 79541 := one (join at79540p0 at79540p1 at79540p2 at79540p3)
theorem at79541 : batch kept 79541 3 = true := by decide +kernel
theorem tested79541 : Done 79541 79544 := lane at79541
theorem at79544 : job kept 79544 = true := by decide +kernel
theorem tested79544 : Done 79544 79545 := one at79544
theorem at79545 : job kept 79545 = true := by decide +kernel
theorem tested79545 : Done 79545 79546 := one at79545
theorem at79546 : job kept 79546 = true := by decide +kernel
theorem tested79546 : Done 79546 79547 := one at79546
theorem at79547 : batch kept 79547 2 = true := by decide +kernel
theorem tested79547 : Done 79547 79549 := lane at79547
theorem at79549 : job kept 79549 = true := by decide +kernel
theorem tested79549 : Done 79549 79550 := one at79549
theorem at79550 : batch kept 79550 2 = true := by decide +kernel
theorem tested79550 : Done 79550 79552 := lane at79550
theorem at79552 : batch kept 79552 2 = true := by decide +kernel
theorem tested79552 : Done 79552 79554 := lane at79552
theorem at79554 : job kept 79554 = true := by decide +kernel
theorem tested79554 : Done 79554 79555 := one at79554
theorem at79555 : batch kept 79555 2 = true := by decide +kernel
theorem tested79555 : Done 79555 79557 := lane at79555
theorem at79557 : batch kept 79557 3 = true := by decide +kernel
theorem tested79557 : Done 79557 79560 := lane at79557
theorem at79560 : job kept 79560 = true := by decide +kernel
theorem tested79560 : Done 79560 79561 := one at79560
theorem at79561p0 : part 79561 0 = true := by decide +kernel
theorem at79561p1 : part 79561 1 = true := by decide +kernel
theorem at79561p2 : part 79561 2 = true := by decide +kernel
theorem at79561p3 : part 79561 3 = true := by decide +kernel
theorem tested79561 : Done 79561 79562 := one (join at79561p0 at79561p1 at79561p2 at79561p3)
theorem at79562 : batch kept 79562 2 = true := by decide +kernel
theorem tested79562 : Done 79562 79564 := lane at79562
theorem at79564p0 : part 79564 0 = true := by decide +kernel
theorem at79564p1 : part 79564 1 = true := by decide +kernel
theorem at79564p2 : part 79564 2 = true := by decide +kernel
theorem at79564p3 : part 79564 3 = true := by decide +kernel
theorem tested79564 : Done 79564 79565 := one (join at79564p0 at79564p1 at79564p2 at79564p3)
theorem at79565 : batch kept 79565 3 = true := by decide +kernel
theorem tested79565 : Done 79565 79568 := lane at79565
theorem at79568 : job kept 79568 = true := by decide +kernel
theorem tested79568 : Done 79568 79569 := one at79568
theorem at79569 : job kept 79569 = true := by decide +kernel
theorem tested79569 : Done 79569 79570 := one at79569
theorem at79570 : job kept 79570 = true := by decide +kernel
theorem tested79570 : Done 79570 79571 := one at79570
theorem at79571 : batch kept 79571 3 = true := by decide +kernel
theorem tested79571 : Done 79571 79574 := lane at79571
theorem at79574 : batch kept 79574 2 = true := by decide +kernel
theorem tested79574 : Done 79574 79576 := lane at79574
theorem at79576 : job kept 79576 = true := by decide +kernel
theorem tested79576 : Done 79576 79577 := one at79576
theorem at79577 : batch kept 79577 2 = true := by decide +kernel
theorem tested79577 : Done 79577 79579 := lane at79577
theorem at79579 : batch kept 79579 3 = true := by decide +kernel
theorem tested79579 : Done 79579 79582 := lane at79579
theorem at79582 : batch kept 79582 2 = true := by decide +kernel
theorem tested79582 : Done 79582 79584 := lane at79582
theorem at79584 : job kept 79584 = true := by decide +kernel
theorem tested79584 : Done 79584 79585 := one at79584
theorem at79585p0 : part 79585 0 = true := by decide +kernel
theorem at79585p1 : part 79585 1 = true := by decide +kernel
theorem at79585p2 : part 79585 2 = true := by decide +kernel
theorem at79585p3 : part 79585 3 = true := by decide +kernel
theorem tested79585 : Done 79585 79586 := one (join at79585p0 at79585p1 at79585p2 at79585p3)
theorem at79586 : batch kept 79586 2 = true := by decide +kernel
theorem tested79586 : Done 79586 79588 := lane at79586
theorem at79588 : job kept 79588 = true := by decide +kernel
theorem tested79588 : Done 79588 79589 := one at79588
theorem at79589 : batch kept 79589 2 = true := by decide +kernel
theorem tested79589 : Done 79589 79591 := lane at79589
theorem at79591 : job kept 79591 = true := by decide +kernel
theorem tested79591 : Done 79591 79592 := one at79591
theorem at79592 : batch kept 79592 2 = true := by decide +kernel
theorem tested79592 : Done 79592 79594 := lane at79592
theorem at79594 : job kept 79594 = true := by decide +kernel
theorem tested79594 : Done 79594 79595 := one at79594
theorem at79595 : job kept 79595 = true := by decide +kernel
theorem tested79595 : Done 79595 79596 := one at79595
theorem at79596 : job kept 79596 = true := by decide +kernel
theorem tested79596 : Done 79596 79597 := one at79596
theorem at79597 : batch kept 79597 3 = true := by decide +kernel
theorem tested79597 : Done 79597 79600 := lane at79597
theorem at79600 : job kept 79600 = true := by decide +kernel
theorem tested79600 : Done 79600 79601 := one at79600
theorem at79601 : batch kept 79601 2 = true := by decide +kernel
theorem tested79601 : Done 79601 79603 := lane at79601
theorem at79603 : job kept 79603 = true := by decide +kernel
theorem tested79603 : Done 79603 79604 := one at79603

theorem page79201 : Done 79201 79604 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested79201 tested79202) (pair tested79204 tested79205)) (pair (pair tested79206 tested79207) (pair tested79209 tested79210))) (pair (pair (pair tested79212 tested79214) (pair tested79216 tested79217)) (pair (pair tested79219 tested79221) (pair tested79224 tested79225)))) (pair (pair (pair (pair tested79226 tested79228) (pair tested79229 tested79232)) (pair (pair tested79234 tested79235) (pair tested79236 tested79237))) (pair (pair (pair tested79240 tested79241) (pair tested79242 tested79244)) (pair (pair tested79246 tested79247) (pair tested79249 tested79250))))) (pair (pair (pair (pair (pair tested79252 tested79254) (pair tested79255 tested79256)) (pair (pair tested79258 tested79260) (pair tested79261 tested79264))) (pair (pair (pair tested79265 tested79267) (pair tested79269 tested79270)) (pair (pair tested79271 tested79273) (pair tested79274 tested79276)))) (pair (pair (pair (pair tested79277 tested79280) (pair tested79281 tested79282)) (pair (pair tested79284 tested79285) (pair tested79288 tested79289))) (pair (pair (pair tested79290 tested79291) (pair tested79293 tested79294)) (pair (pair tested79295 tested79296) (pair tested79297 tested79298)))))) (pair (pair (pair (pair (pair (pair tested79300 tested79301) (pair tested79304 tested79305)) (pair (pair tested79306 tested79307) (pair tested79309 tested79311))) (pair (pair (pair tested79312 tested79313) (pair tested79315 tested79317)) (pair (pair tested79319 tested79321) (pair tested79322 tested79324)))) (pair (pair (pair (pair tested79325 tested79327) (pair tested79329 tested79330)) (pair (pair tested79331 tested79332) (pair tested79333 tested79336))) (pair (pair (pair tested79337 tested79339) (pair tested79340 tested79342)) (pair (pair tested79344 tested79345) (pair tested79346 tested79348))))) (pair (pair (pair (pair (pair tested79350 tested79351) (pair tested79353 tested79354)) (pair (pair tested79355 tested79357) (pair tested79360 tested79361))) (pair (pair (pair tested79363 tested79366) (pair tested79367 tested79369)) (pair (pair tested79370 tested79372) (pair tested79373 tested79375)))) (pair (pair (pair (pair tested79377 tested79378) (pair tested79380 tested79381)) (pair (pair tested79383 tested79384) (pair tested79385 tested79386))) (pair (pair (pair tested79387 tested79390) (pair tested79392 tested79393)) (pair (pair tested79394 tested79396) (pair tested79397 tested79400))))))) (pair (pair (pair (pair (pair (pair (pair tested79401 tested79402) (pair tested79404 tested79405)) (pair (pair tested79408 tested79409) (pair tested79410 tested79411))) (pair (pair (pair tested79414 tested79415) (pair tested79416 tested79417)) (pair (pair tested79418 tested79420) (pair tested79421 tested79424)))) (pair (pair (pair (pair tested79425 tested79426) (pair tested79427 tested79429)) (pair (pair tested79431 tested79432) (pair tested79434 tested79435))) (pair (pair (pair tested79437 tested79438) (pair tested79440 tested79441)) (pair (pair tested79442 tested79444) (pair tested79445 tested79449))))) (pair (pair (pair (pair (pair tested79450 tested79452) (pair tested79454 tested79456)) (pair (pair tested79457 tested79459) (pair tested79460 tested79463))) (pair (pair (pair tested79465 tested79466) (pair tested79468 tested79470)) (pair (pair tested79471 tested79473) (pair tested79474 tested79475)))) (pair (pair (pair (pair tested79476 tested79477) (pair tested79480 tested79481)) (pair (pair tested79484 tested79486) (pair tested79487 tested79489))) (pair (pair (pair tested79490 tested79492) (pair tested79494 tested79495)) (pair (pair tested79497 tested79498) (pair tested79500 tested79501)))))) (pair (pair (pair (pair (pair (pair tested79503 tested79504) (pair tested79505 tested79507)) (pair (pair tested79510 tested79512) (pair tested79513 tested79514))) (pair (pair (pair tested79516 tested79517) (pair tested79519 tested79520)) (pair (pair tested79521 tested79522) (pair tested79524 tested79525)))) (pair (pair (pair (pair tested79528 tested79529) (pair tested79530 tested79531)) (pair (pair tested79534 tested79535) (pair tested79536 tested79537))) (pair (pair (pair tested79538 tested79540) (pair tested79541 tested79544)) (pair (pair tested79545 tested79546) (pair tested79547 tested79549))))) (pair (pair (pair (pair (pair tested79550 tested79552) (pair tested79554 tested79555)) (pair (pair tested79557 tested79560) (pair tested79561 tested79562))) (pair (pair (pair tested79564 tested79565) (pair tested79568 tested79569)) (pair (pair tested79570 tested79571) (pair tested79574 tested79576)))) (pair (pair (pair (pair tested79577 tested79579) (pair tested79582 tested79584)) (pair (pair tested79585 tested79586) (pair tested79588 tested79589))) (pair (pair (pair tested79591 tested79592) (pair tested79594 tested79595)) (pair (pair tested79596 tested79597) (pair tested79600 (pair tested79601 tested79603)))))))))

end A366724.Junco
#print axioms A366724.Junco.page79201
