import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at77240 : job kept 77240 = true := by decide +kernel
theorem tested77240 : Done 77240 77241 := one at77240
theorem at77241 : job kept 77241 = true := by decide +kernel
theorem tested77241 : Done 77241 77242 := one at77241
theorem at77242 : batch kept 77242 2 = true := by decide +kernel
theorem tested77242 : Done 77242 77244 := lane at77242
theorem at77244 : job kept 77244 = true := by decide +kernel
theorem tested77244 : Done 77244 77245 := one at77244
theorem at77245 : batch kept 77245 3 = true := by decide +kernel
theorem tested77245 : Done 77245 77248 := lane at77245
theorem at77248 : job kept 77248 = true := by decide +kernel
theorem tested77248 : Done 77248 77249 := one at77248
theorem at77249 : batch kept 77249 2 = true := by decide +kernel
theorem tested77249 : Done 77249 77251 := lane at77249
theorem at77251 : job kept 77251 = true := by decide +kernel
theorem tested77251 : Done 77251 77252 := one at77251
theorem at77252 : batch kept 77252 2 = true := by decide +kernel
theorem tested77252 : Done 77252 77254 := lane at77252
theorem at77254 : job kept 77254 = true := by decide +kernel
theorem tested77254 : Done 77254 77255 := one at77254
theorem at77255 : batch kept 77255 2 = true := by decide +kernel
theorem tested77255 : Done 77255 77257 := lane at77255
theorem at77257 : job kept 77257 = true := by decide +kernel
theorem tested77257 : Done 77257 77258 := one at77257
theorem at77258 : batch kept 77258 2 = true := by decide +kernel
theorem tested77258 : Done 77258 77260 := lane at77258
theorem at77260 : job kept 77260 = true := by decide +kernel
theorem tested77260 : Done 77260 77261 := one at77260
theorem at77261 : batch kept 77261 3 = true := by decide +kernel
theorem tested77261 : Done 77261 77264 := lane at77261
theorem at77264 : job kept 77264 = true := by decide +kernel
theorem tested77264 : Done 77264 77265 := one at77264
theorem at77265 : job kept 77265 = true := by decide +kernel
theorem tested77265 : Done 77265 77266 := one at77265
theorem at77266 : job kept 77266 = true := by decide +kernel
theorem tested77266 : Done 77266 77267 := one at77266
theorem at77267 : batch kept 77267 2 = true := by decide +kernel
theorem tested77267 : Done 77267 77269 := lane at77267
theorem at77269 : batch kept 77269 2 = true := by decide +kernel
theorem tested77269 : Done 77269 77271 := lane at77269
theorem at77271 : job kept 77271 = true := by decide +kernel
theorem tested77271 : Done 77271 77272 := one at77271
theorem at77272 : job kept 77272 = true := by decide +kernel
theorem tested77272 : Done 77272 77273 := one at77272
theorem at77273 : job kept 77273 = true := by decide +kernel
theorem tested77273 : Done 77273 77274 := one at77273
theorem at77274 : job kept 77274 = true := by decide +kernel
theorem tested77274 : Done 77274 77275 := one at77274
theorem at77275 : batch kept 77275 2 = true := by decide +kernel
theorem tested77275 : Done 77275 77277 := lane at77275
theorem at77277 : batch kept 77277 3 = true := by decide +kernel
theorem tested77277 : Done 77277 77280 := lane at77277
theorem at77280 : job kept 77280 = true := by decide +kernel
theorem tested77280 : Done 77280 77281 := one at77280
theorem at77281p0 : part 77281 0 = true := by decide +kernel
theorem at77281p1 : part 77281 1 = true := by decide +kernel
theorem at77281p2 : part 77281 2 = true := by decide +kernel
theorem at77281p3 : part 77281 3 = true := by decide +kernel
theorem tested77281 : Done 77281 77282 := one (join at77281p0 at77281p1 at77281p2 at77281p3)
theorem at77282 : batch kept 77282 2 = true := by decide +kernel
theorem tested77282 : Done 77282 77284 := lane at77282
theorem at77284 : job kept 77284 = true := by decide +kernel
theorem tested77284 : Done 77284 77285 := one at77284
theorem at77285 : batch kept 77285 2 = true := by decide +kernel
theorem tested77285 : Done 77285 77287 := lane at77285
theorem at77287 : batch kept 77287 2 = true := by decide +kernel
theorem tested77287 : Done 77287 77289 := lane at77287
theorem at77289p0 : part 77289 0 = true := by decide +kernel
theorem at77289p1 : part 77289 1 = true := by decide +kernel
theorem at77289p2 : part 77289 2 = true := by decide +kernel
theorem at77289p3 : part 77289 3 = true := by decide +kernel
theorem tested77289 : Done 77289 77290 := one (join at77289p0 at77289p1 at77289p2 at77289p3)
theorem at77290 : batch kept 77290 2 = true := by decide +kernel
theorem tested77290 : Done 77290 77292 := lane at77290
theorem at77292 : batch kept 77292 2 = true := by decide +kernel
theorem tested77292 : Done 77292 77294 := lane at77292
theorem at77294 : batch kept 77294 2 = true := by decide +kernel
theorem tested77294 : Done 77294 77296 := lane at77294
theorem at77296p0 : part 77296 0 = true := by decide +kernel
theorem at77296p1 : part 77296 1 = true := by decide +kernel
theorem at77296p2 : part 77296 2 = true := by decide +kernel
theorem at77296p3 : part 77296 3 = true := by decide +kernel
theorem tested77296 : Done 77296 77297 := one (join at77296p0 at77296p1 at77296p2 at77296p3)
theorem at77297 : batch kept 77297 2 = true := by decide +kernel
theorem tested77297 : Done 77297 77299 := lane at77297
theorem at77299 : batch kept 77299 2 = true := by decide +kernel
theorem tested77299 : Done 77299 77301 := lane at77299
theorem at77301 : job kept 77301 = true := by decide +kernel
theorem tested77301 : Done 77301 77302 := one at77301
theorem at77302 : batch kept 77302 2 = true := by decide +kernel
theorem tested77302 : Done 77302 77304 := lane at77302
theorem at77304 : job kept 77304 = true := by decide +kernel
theorem tested77304 : Done 77304 77305 := one at77304
theorem at77305 : job kept 77305 = true := by decide +kernel
theorem tested77305 : Done 77305 77306 := one at77305
theorem at77306 : batch kept 77306 2 = true := by decide +kernel
theorem tested77306 : Done 77306 77308 := lane at77306
theorem at77308 : batch kept 77308 2 = true := by decide +kernel
theorem tested77308 : Done 77308 77310 := lane at77308
theorem at77310 : job kept 77310 = true := by decide +kernel
theorem tested77310 : Done 77310 77311 := one at77310
theorem at77311 : batch kept 77311 2 = true := by decide +kernel
theorem tested77311 : Done 77311 77313 := lane at77311
theorem at77313 : job kept 77313 = true := by decide +kernel
theorem tested77313 : Done 77313 77314 := one at77313
theorem at77314 : job kept 77314 = true := by decide +kernel
theorem tested77314 : Done 77314 77315 := one at77314
theorem at77315 : job kept 77315 = true := by decide +kernel
theorem tested77315 : Done 77315 77316 := one at77315
theorem at77316p0 : part 77316 0 = true := by decide +kernel
theorem at77316p1 : part 77316 1 = true := by decide +kernel
theorem at77316p2 : part 77316 2 = true := by decide +kernel
theorem at77316p3 : part 77316 3 = true := by decide +kernel
theorem tested77316 : Done 77316 77317 := one (join at77316p0 at77316p1 at77316p2 at77316p3)
theorem at77317 : batch kept 77317 3 = true := by decide +kernel
theorem tested77317 : Done 77317 77320 := lane at77317
theorem at77320 : job kept 77320 = true := by decide +kernel
theorem tested77320 : Done 77320 77321 := one at77320
theorem at77321 : batch kept 77321 2 = true := by decide +kernel
theorem tested77321 : Done 77321 77323 := lane at77321
theorem at77323 : batch kept 77323 2 = true := by decide +kernel
theorem tested77323 : Done 77323 77325 := lane at77323
theorem at77325 : job kept 77325 = true := by decide +kernel
theorem tested77325 : Done 77325 77326 := one at77325
theorem at77326 : job kept 77326 = true := by decide +kernel
theorem tested77326 : Done 77326 77327 := one at77326
theorem at77327 : batch kept 77327 2 = true := by decide +kernel
theorem tested77327 : Done 77327 77329 := lane at77327
theorem at77329p0 : part 77329 0 = true := by decide +kernel
theorem at77329p1 : part 77329 1 = true := by decide +kernel
theorem at77329p2 : part 77329 2 = true := by decide +kernel
theorem at77329p3 : part 77329 3 = true := by decide +kernel
theorem tested77329 : Done 77329 77330 := one (join at77329p0 at77329p1 at77329p2 at77329p3)
theorem at77330 : batch kept 77330 2 = true := by decide +kernel
theorem tested77330 : Done 77330 77332 := lane at77330
theorem at77332 : batch kept 77332 2 = true := by decide +kernel
theorem tested77332 : Done 77332 77334 := lane at77332
theorem at77334 : job kept 77334 = true := by decide +kernel
theorem tested77334 : Done 77334 77335 := one at77334
theorem at77335 : batch kept 77335 2 = true := by decide +kernel
theorem tested77335 : Done 77335 77337 := lane at77335
theorem at77337 : job kept 77337 = true := by decide +kernel
theorem tested77337 : Done 77337 77338 := one at77337
theorem at77338 : batch kept 77338 2 = true := by decide +kernel
theorem tested77338 : Done 77338 77340 := lane at77338
theorem at77340 : job kept 77340 = true := by decide +kernel
theorem tested77340 : Done 77340 77341 := one at77340
theorem at77341 : batch kept 77341 3 = true := by decide +kernel
theorem tested77341 : Done 77341 77344 := lane at77341
theorem at77344p0 : part 77344 0 = true := by decide +kernel
theorem at77344p1 : part 77344 1 = true := by decide +kernel
theorem at77344p2 : part 77344 2 = true := by decide +kernel
theorem at77344p3 : part 77344 3 = true := by decide +kernel
theorem tested77344 : Done 77344 77345 := one (join at77344p0 at77344p1 at77344p2 at77344p3)
theorem at77345 : job kept 77345 = true := by decide +kernel
theorem tested77345 : Done 77345 77346 := one at77345
theorem at77346 : batch kept 77346 3 = true := by decide +kernel
theorem tested77346 : Done 77346 77349 := lane at77346
theorem at77349 : job kept 77349 = true := by decide +kernel
theorem tested77349 : Done 77349 77350 := one at77349
theorem at77350 : batch kept 77350 2 = true := by decide +kernel
theorem tested77350 : Done 77350 77352 := lane at77350
theorem at77352 : job kept 77352 = true := by decide +kernel
theorem tested77352 : Done 77352 77353 := one at77352
theorem at77353 : job kept 77353 = true := by decide +kernel
theorem tested77353 : Done 77353 77354 := one at77353
theorem at77354 : batch kept 77354 2 = true := by decide +kernel
theorem tested77354 : Done 77354 77356 := lane at77354
theorem at77356p0 : part 77356 0 = true := by decide +kernel
theorem at77356p1 : part 77356 1 = true := by decide +kernel
theorem at77356p2 : part 77356 2 = true := by decide +kernel
theorem at77356p3 : part 77356 3 = true := by decide +kernel
theorem tested77356 : Done 77356 77357 := one (join at77356p0 at77356p1 at77356p2 at77356p3)
theorem at77357 : batch kept 77357 2 = true := by decide +kernel
theorem tested77357 : Done 77357 77359 := lane at77357
theorem at77359 : job kept 77359 = true := by decide +kernel
theorem tested77359 : Done 77359 77360 := one at77359
theorem at77360 : job kept 77360 = true := by decide +kernel
theorem tested77360 : Done 77360 77361 := one at77360
theorem at77361 : job kept 77361 = true := by decide +kernel
theorem tested77361 : Done 77361 77362 := one at77361
theorem at77362 : batch kept 77362 2 = true := by decide +kernel
theorem tested77362 : Done 77362 77364 := lane at77362
theorem at77364 : job kept 77364 = true := by decide +kernel
theorem tested77364 : Done 77364 77365 := one at77364
theorem at77365 : batch kept 77365 2 = true := by decide +kernel
theorem tested77365 : Done 77365 77367 := lane at77365
theorem at77367 : batch kept 77367 2 = true := by decide +kernel
theorem tested77367 : Done 77367 77369 := lane at77367
theorem at77369 : job kept 77369 = true := by decide +kernel
theorem tested77369 : Done 77369 77370 := one at77369
theorem at77370 : job kept 77370 = true := by decide +kernel
theorem tested77370 : Done 77370 77371 := one at77370
theorem at77371 : batch kept 77371 3 = true := by decide +kernel
theorem tested77371 : Done 77371 77374 := lane at77371
theorem at77374 : job kept 77374 = true := by decide +kernel
theorem tested77374 : Done 77374 77375 := one at77374
theorem at77375 : batch kept 77375 2 = true := by decide +kernel
theorem tested77375 : Done 77375 77377 := lane at77375
theorem at77377 : job kept 77377 = true := by decide +kernel
theorem tested77377 : Done 77377 77378 := one at77377
theorem at77378 : batch kept 77378 2 = true := by decide +kernel
theorem tested77378 : Done 77378 77380 := lane at77378
theorem at77380p0 : part 77380 0 = true := by decide +kernel
theorem at77380p1 : part 77380 1 = true := by decide +kernel
theorem at77380p2 : part 77380 2 = true := by decide +kernel
theorem at77380p3 : part 77380 3 = true := by decide +kernel
theorem tested77380 : Done 77380 77381 := one (join at77380p0 at77380p1 at77380p2 at77380p3)
theorem at77381 : batch kept 77381 3 = true := by decide +kernel
theorem tested77381 : Done 77381 77384 := lane at77381
theorem at77384 : job kept 77384 = true := by decide +kernel
theorem tested77384 : Done 77384 77385 := one at77384
theorem at77385 : job kept 77385 = true := by decide +kernel
theorem tested77385 : Done 77385 77386 := one at77385
theorem at77386 : job kept 77386 = true := by decide +kernel
theorem tested77386 : Done 77386 77387 := one at77386
theorem at77387 : batch kept 77387 2 = true := by decide +kernel
theorem tested77387 : Done 77387 77389 := lane at77387
theorem at77389 : batch kept 77389 2 = true := by decide +kernel
theorem tested77389 : Done 77389 77391 := lane at77389
theorem at77391 : job kept 77391 = true := by decide +kernel
theorem tested77391 : Done 77391 77392 := one at77391
theorem at77392 : job kept 77392 = true := by decide +kernel
theorem tested77392 : Done 77392 77393 := one at77392
theorem at77393 : job kept 77393 = true := by decide +kernel
theorem tested77393 : Done 77393 77394 := one at77393
theorem at77394 : job kept 77394 = true := by decide +kernel
theorem tested77394 : Done 77394 77395 := one at77394
theorem at77395 : batch kept 77395 3 = true := by decide +kernel
theorem tested77395 : Done 77395 77398 := lane at77395
theorem at77398 : batch kept 77398 2 = true := by decide +kernel
theorem tested77398 : Done 77398 77400 := lane at77398
theorem at77400 : job kept 77400 = true := by decide +kernel
theorem tested77400 : Done 77400 77401 := one at77400
theorem at77401p0 : part 77401 0 = true := by decide +kernel
theorem at77401p1 : part 77401 1 = true := by decide +kernel
theorem at77401p2 : part 77401 2 = true := by decide +kernel
theorem at77401p3 : part 77401 3 = true := by decide +kernel
theorem tested77401 : Done 77401 77402 := one (join at77401p0 at77401p1 at77401p2 at77401p3)
theorem at77402 : batch kept 77402 2 = true := by decide +kernel
theorem tested77402 : Done 77402 77404 := lane at77402
theorem at77404 : job kept 77404 = true := by decide +kernel
theorem tested77404 : Done 77404 77405 := one at77404
theorem at77405 : batch kept 77405 2 = true := by decide +kernel
theorem tested77405 : Done 77405 77407 := lane at77405
theorem at77407 : batch kept 77407 2 = true := by decide +kernel
theorem tested77407 : Done 77407 77409 := lane at77407
theorem at77409 : job kept 77409 = true := by decide +kernel
theorem tested77409 : Done 77409 77410 := one at77409
theorem at77410 : batch kept 77410 2 = true := by decide +kernel
theorem tested77410 : Done 77410 77412 := lane at77410
theorem at77412 : job kept 77412 = true := by decide +kernel
theorem tested77412 : Done 77412 77413 := one at77412
theorem at77413 : batch kept 77413 2 = true := by decide +kernel
theorem tested77413 : Done 77413 77415 := lane at77413
theorem at77415 : job kept 77415 = true := by decide +kernel
theorem tested77415 : Done 77415 77416 := one at77415
theorem at77416 : job kept 77416 = true := by decide +kernel
theorem tested77416 : Done 77416 77417 := one at77416
theorem at77417 : batch kept 77417 2 = true := by decide +kernel
theorem tested77417 : Done 77417 77419 := lane at77417
theorem at77419 : job kept 77419 = true := by decide +kernel
theorem tested77419 : Done 77419 77420 := one at77419
theorem at77420 : batch kept 77420 2 = true := by decide +kernel
theorem tested77420 : Done 77420 77422 := lane at77420
theorem at77422 : batch kept 77422 2 = true := by decide +kernel
theorem tested77422 : Done 77422 77424 := lane at77422
theorem at77424 : job kept 77424 = true := by decide +kernel
theorem tested77424 : Done 77424 77425 := one at77424
theorem at77425 : job kept 77425 = true := by decide +kernel
theorem tested77425 : Done 77425 77426 := one at77425
theorem at77426 : batch kept 77426 2 = true := by decide +kernel
theorem tested77426 : Done 77426 77428 := lane at77426
theorem at77428 : job kept 77428 = true := by decide +kernel
theorem tested77428 : Done 77428 77429 := one at77428
theorem at77429 : batch kept 77429 2 = true := by decide +kernel
theorem tested77429 : Done 77429 77431 := lane at77429
theorem at77431 : batch kept 77431 2 = true := by decide +kernel
theorem tested77431 : Done 77431 77433 := lane at77431
theorem at77433 : job kept 77433 = true := by decide +kernel
theorem tested77433 : Done 77433 77434 := one at77433
theorem at77434 : job kept 77434 = true := by decide +kernel
theorem tested77434 : Done 77434 77435 := one at77434
theorem at77435 : job kept 77435 = true := by decide +kernel
theorem tested77435 : Done 77435 77436 := one at77435
theorem at77436 : job kept 77436 = true := by decide +kernel
theorem tested77436 : Done 77436 77437 := one at77436
theorem at77437 : batch kept 77437 3 = true := by decide +kernel
theorem tested77437 : Done 77437 77440 := lane at77437
theorem at77440 : job kept 77440 = true := by decide +kernel
theorem tested77440 : Done 77440 77441 := one at77440
theorem at77441 : batch kept 77441 2 = true := by decide +kernel
theorem tested77441 : Done 77441 77443 := lane at77441
theorem at77443 : batch kept 77443 3 = true := by decide +kernel
theorem tested77443 : Done 77443 77446 := lane at77443
theorem at77446 : job kept 77446 = true := by decide +kernel
theorem tested77446 : Done 77446 77447 := one at77446
theorem at77447 : batch kept 77447 2 = true := by decide +kernel
theorem tested77447 : Done 77447 77449 := lane at77447
theorem at77449p0 : part 77449 0 = true := by decide +kernel
theorem at77449p1 : part 77449 1 = true := by decide +kernel
theorem at77449p2 : part 77449 2 = true := by decide +kernel
theorem at77449p3 : part 77449 3 = true := by decide +kernel
theorem tested77449 : Done 77449 77450 := one (join at77449p0 at77449p1 at77449p2 at77449p3)
theorem at77450 : batch kept 77450 2 = true := by decide +kernel
theorem tested77450 : Done 77450 77452 := lane at77450
theorem at77452 : batch kept 77452 2 = true := by decide +kernel
theorem tested77452 : Done 77452 77454 := lane at77452
theorem at77454 : job kept 77454 = true := by decide +kernel
theorem tested77454 : Done 77454 77455 := one at77454
theorem at77455 : batch kept 77455 2 = true := by decide +kernel
theorem tested77455 : Done 77455 77457 := lane at77455
theorem at77457 : job kept 77457 = true := by decide +kernel
theorem tested77457 : Done 77457 77458 := one at77457
theorem at77458 : batch kept 77458 2 = true := by decide +kernel
theorem tested77458 : Done 77458 77460 := lane at77458
theorem at77460 : job kept 77460 = true := by decide +kernel
theorem tested77460 : Done 77460 77461 := one at77460
theorem at77461 : batch kept 77461 2 = true := by decide +kernel
theorem tested77461 : Done 77461 77463 := lane at77461
theorem at77463 : job kept 77463 = true := by decide +kernel
theorem tested77463 : Done 77463 77464 := one at77463
theorem at77464p0 : part 77464 0 = true := by decide +kernel
theorem at77464p1 : part 77464 1 = true := by decide +kernel
theorem at77464p2 : part 77464 2 = true := by decide +kernel
theorem at77464p3 : part 77464 3 = true := by decide +kernel
theorem tested77464 : Done 77464 77465 := one (join at77464p0 at77464p1 at77464p2 at77464p3)
theorem at77465 : batch kept 77465 2 = true := by decide +kernel
theorem tested77465 : Done 77465 77467 := lane at77465
theorem at77467 : batch kept 77467 3 = true := by decide +kernel
theorem tested77467 : Done 77467 77470 := lane at77467
theorem at77470 : job kept 77470 = true := by decide +kernel
theorem tested77470 : Done 77470 77471 := one at77470
theorem at77471 : batch kept 77471 2 = true := by decide +kernel
theorem tested77471 : Done 77471 77473 := lane at77471
theorem at77473 : job kept 77473 = true := by decide +kernel
theorem tested77473 : Done 77473 77474 := one at77473
theorem at77474 : batch kept 77474 2 = true := by decide +kernel
theorem tested77474 : Done 77474 77476 := lane at77474
theorem at77476 : job kept 77476 = true := by decide +kernel
theorem tested77476 : Done 77476 77477 := one at77476
theorem at77477 : batch kept 77477 2 = true := by decide +kernel
theorem tested77477 : Done 77477 77479 := lane at77477
theorem at77479 : batch kept 77479 2 = true := by decide +kernel
theorem tested77479 : Done 77479 77481 := lane at77479
theorem at77481 : job kept 77481 = true := by decide +kernel
theorem tested77481 : Done 77481 77482 := one at77481
theorem at77482 : batch kept 77482 2 = true := by decide +kernel
theorem tested77482 : Done 77482 77484 := lane at77482
theorem at77484 : job kept 77484 = true := by decide +kernel
theorem tested77484 : Done 77484 77485 := one at77484
theorem at77485 : batch kept 77485 2 = true := by decide +kernel
theorem tested77485 : Done 77485 77487 := lane at77485
theorem at77487 : batch kept 77487 2 = true := by decide +kernel
theorem tested77487 : Done 77487 77489 := lane at77487
theorem at77489 : job kept 77489 = true := by decide +kernel
theorem tested77489 : Done 77489 77490 := one at77489
theorem at77490 : job kept 77490 = true := by decide +kernel
theorem tested77490 : Done 77490 77491 := one at77490
theorem at77491 : job kept 77491 = true := by decide +kernel
theorem tested77491 : Done 77491 77492 := one at77491
theorem at77492 : batch kept 77492 2 = true := by decide +kernel
theorem tested77492 : Done 77492 77494 := lane at77492
theorem at77494 : job kept 77494 = true := by decide +kernel
theorem tested77494 : Done 77494 77495 := one at77494
theorem at77495 : job kept 77495 = true := by decide +kernel
theorem tested77495 : Done 77495 77496 := one at77495
theorem at77496 : job kept 77496 = true := by decide +kernel
theorem tested77496 : Done 77496 77497 := one at77496
theorem at77497 : job kept 77497 = true := by decide +kernel
theorem tested77497 : Done 77497 77498 := one at77497
theorem at77498 : batch kept 77498 2 = true := by decide +kernel
theorem tested77498 : Done 77498 77500 := lane at77498
theorem at77500 : job kept 77500 = true := by decide +kernel
theorem tested77500 : Done 77500 77501 := one at77500
theorem at77501 : batch kept 77501 3 = true := by decide +kernel
theorem tested77501 : Done 77501 77504 := lane at77501
theorem at77504 : job kept 77504 = true := by decide +kernel
theorem tested77504 : Done 77504 77505 := one at77504
theorem at77505 : job kept 77505 = true := by decide +kernel
theorem tested77505 : Done 77505 77506 := one at77505
theorem at77506 : job kept 77506 = true := by decide +kernel
theorem tested77506 : Done 77506 77507 := one at77506
theorem at77507 : batch kept 77507 2 = true := by decide +kernel
theorem tested77507 : Done 77507 77509 := lane at77507
theorem at77509 : batch kept 77509 2 = true := by decide +kernel
theorem tested77509 : Done 77509 77511 := lane at77509
theorem at77511 : job kept 77511 = true := by decide +kernel
theorem tested77511 : Done 77511 77512 := one at77511
theorem at77512 : job kept 77512 = true := by decide +kernel
theorem tested77512 : Done 77512 77513 := one at77512
theorem at77513 : job kept 77513 = true := by decide +kernel
theorem tested77513 : Done 77513 77514 := one at77513
theorem at77514 : job kept 77514 = true := by decide +kernel
theorem tested77514 : Done 77514 77515 := one at77514
theorem at77515 : batch kept 77515 3 = true := by decide +kernel
theorem tested77515 : Done 77515 77518 := lane at77515
theorem at77518 : batch kept 77518 2 = true := by decide +kernel
theorem tested77518 : Done 77518 77520 := lane at77518
theorem at77520 : job kept 77520 = true := by decide +kernel
theorem tested77520 : Done 77520 77521 := one at77520
theorem at77521p0 : part 77521 0 = true := by decide +kernel
theorem at77521p1 : part 77521 1 = true := by decide +kernel
theorem at77521p2 : part 77521 2 = true := by decide +kernel
theorem at77521p3 : part 77521 3 = true := by decide +kernel
theorem tested77521 : Done 77521 77522 := one (join at77521p0 at77521p1 at77521p2 at77521p3)
theorem at77522 : batch kept 77522 2 = true := by decide +kernel
theorem tested77522 : Done 77522 77524 := lane at77522
theorem at77524p0 : part 77524 0 = true := by decide +kernel
theorem at77524p1 : part 77524 1 = true := by decide +kernel
theorem at77524p2 : part 77524 2 = true := by decide +kernel
theorem at77524p3 : part 77524 3 = true := by decide +kernel
theorem tested77524 : Done 77524 77525 := one (join at77524p0 at77524p1 at77524p2 at77524p3)
theorem at77525 : batch kept 77525 2 = true := by decide +kernel
theorem tested77525 : Done 77525 77527 := lane at77525
theorem at77527 : batch kept 77527 2 = true := by decide +kernel
theorem tested77527 : Done 77527 77529 := lane at77527
theorem at77529 : job kept 77529 = true := by decide +kernel
theorem tested77529 : Done 77529 77530 := one at77529
theorem at77530 : batch kept 77530 2 = true := by decide +kernel
theorem tested77530 : Done 77530 77532 := lane at77530
theorem at77532 : batch kept 77532 2 = true := by decide +kernel
theorem tested77532 : Done 77532 77534 := lane at77532
theorem at77534 : batch kept 77534 2 = true := by decide +kernel
theorem tested77534 : Done 77534 77536 := lane at77534
theorem at77536 : job kept 77536 = true := by decide +kernel
theorem tested77536 : Done 77536 77537 := one at77536
theorem at77537 : batch kept 77537 2 = true := by decide +kernel
theorem tested77537 : Done 77537 77539 := lane at77537
theorem at77539 : batch kept 77539 2 = true := by decide +kernel
theorem tested77539 : Done 77539 77541 := lane at77539
theorem at77541 : job kept 77541 = true := by decide +kernel
theorem tested77541 : Done 77541 77542 := one at77541
theorem at77542 : batch kept 77542 2 = true := by decide +kernel
theorem tested77542 : Done 77542 77544 := lane at77542
theorem at77544 : job kept 77544 = true := by decide +kernel
theorem tested77544 : Done 77544 77545 := one at77544
theorem at77545p0 : part 77545 0 = true := by decide +kernel
theorem at77545p1 : part 77545 1 = true := by decide +kernel
theorem at77545p2 : part 77545 2 = true := by decide +kernel
theorem at77545p3 : part 77545 3 = true := by decide +kernel
theorem tested77545 : Done 77545 77546 := one (join at77545p0 at77545p1 at77545p2 at77545p3)
theorem at77546 : batch kept 77546 2 = true := by decide +kernel
theorem tested77546 : Done 77546 77548 := lane at77546
theorem at77548 : job kept 77548 = true := by decide +kernel
theorem tested77548 : Done 77548 77549 := one at77548
theorem at77549 : batch kept 77549 2 = true := by decide +kernel
theorem tested77549 : Done 77549 77551 := lane at77549
theorem at77551 : batch kept 77551 2 = true := by decide +kernel
theorem tested77551 : Done 77551 77553 := lane at77551
theorem at77553 : job kept 77553 = true := by decide +kernel
theorem tested77553 : Done 77553 77554 := one at77553
theorem at77554 : job kept 77554 = true := by decide +kernel
theorem tested77554 : Done 77554 77555 := one at77554
theorem at77555 : job kept 77555 = true := by decide +kernel
theorem tested77555 : Done 77555 77556 := one at77555
theorem at77556 : job kept 77556 = true := by decide +kernel
theorem tested77556 : Done 77556 77557 := one at77556
theorem at77557 : batch kept 77557 3 = true := by decide +kernel
theorem tested77557 : Done 77557 77560 := lane at77557
theorem at77560 : job kept 77560 = true := by decide +kernel
theorem tested77560 : Done 77560 77561 := one at77560
theorem at77561 : job kept 77561 = true := by decide +kernel
theorem tested77561 : Done 77561 77562 := one at77561
theorem at77562 : batch kept 77562 3 = true := by decide +kernel
theorem tested77562 : Done 77562 77565 := lane at77562
theorem at77565 : job kept 77565 = true := by decide +kernel
theorem tested77565 : Done 77565 77566 := one at77565
theorem at77566 : job kept 77566 = true := by decide +kernel
theorem tested77566 : Done 77566 77567 := one at77566
theorem at77567 : batch kept 77567 2 = true := by decide +kernel
theorem tested77567 : Done 77567 77569 := lane at77567
theorem at77569p0 : part 77569 0 = true := by decide +kernel
theorem at77569p1 : part 77569 1 = true := by decide +kernel
theorem at77569p2 : part 77569 2 = true := by decide +kernel
theorem at77569p3 : part 77569 3 = true := by decide +kernel
theorem tested77569 : Done 77569 77570 := one (join at77569p0 at77569p1 at77569p2 at77569p3)
theorem at77570 : batch kept 77570 2 = true := by decide +kernel
theorem tested77570 : Done 77570 77572 := lane at77570
theorem at77572 : job kept 77572 = true := by decide +kernel
theorem tested77572 : Done 77572 77573 := one at77572
theorem at77573 : batch kept 77573 2 = true := by decide +kernel
theorem tested77573 : Done 77573 77575 := lane at77573
theorem at77575 : job kept 77575 = true := by decide +kernel
theorem tested77575 : Done 77575 77576 := one at77575
theorem at77576 : job kept 77576 = true := by decide +kernel
theorem tested77576 : Done 77576 77577 := one at77576
theorem at77577 : job kept 77577 = true := by decide +kernel
theorem tested77577 : Done 77577 77578 := one at77577
theorem at77578 : batch kept 77578 2 = true := by decide +kernel
theorem tested77578 : Done 77578 77580 := lane at77578
theorem at77580 : job kept 77580 = true := by decide +kernel
theorem tested77580 : Done 77580 77581 := one at77580
theorem at77581 : batch kept 77581 3 = true := by decide +kernel
theorem tested77581 : Done 77581 77584 := lane at77581
theorem at77584 : job kept 77584 = true := by decide +kernel
theorem tested77584 : Done 77584 77585 := one at77584
theorem at77585 : job kept 77585 = true := by decide +kernel
theorem tested77585 : Done 77585 77586 := one at77585
theorem at77586 : job kept 77586 = true := by decide +kernel
theorem tested77586 : Done 77586 77587 := one at77586
theorem at77587 : batch kept 77587 2 = true := by decide +kernel
theorem tested77587 : Done 77587 77589 := lane at77587
theorem at77589 : job kept 77589 = true := by decide +kernel
theorem tested77589 : Done 77589 77590 := one at77589
theorem at77590 : job kept 77590 = true := by decide +kernel
theorem tested77590 : Done 77590 77591 := one at77590
theorem at77591 : batch kept 77591 2 = true := by decide +kernel
theorem tested77591 : Done 77591 77593 := lane at77591
theorem at77593 : job kept 77593 = true := by decide +kernel
theorem tested77593 : Done 77593 77594 := one at77593
theorem at77594 : batch kept 77594 2 = true := by decide +kernel
theorem tested77594 : Done 77594 77596 := lane at77594
theorem at77596p0 : part 77596 0 = true := by decide +kernel
theorem at77596p1 : part 77596 1 = true := by decide +kernel
theorem at77596p2 : part 77596 2 = true := by decide +kernel
theorem at77596p3 : part 77596 3 = true := by decide +kernel
theorem tested77596 : Done 77596 77597 := one (join at77596p0 at77596p1 at77596p2 at77596p3)
theorem at77597 : batch kept 77597 3 = true := by decide +kernel
theorem tested77597 : Done 77597 77600 := lane at77597
theorem at77600 : job kept 77600 = true := by decide +kernel
theorem tested77600 : Done 77600 77601 := one at77600
theorem at77601 : job kept 77601 = true := by decide +kernel
theorem tested77601 : Done 77601 77602 := one at77601
theorem at77602 : batch kept 77602 2 = true := by decide +kernel
theorem tested77602 : Done 77602 77604 := lane at77602
theorem at77604p0 : part 77604 0 = true := by decide +kernel
theorem at77604p1 : part 77604 1 = true := by decide +kernel
theorem at77604p2 : part 77604 2 = true := by decide +kernel
theorem at77604p3 : part 77604 3 = true := by decide +kernel
theorem tested77604 : Done 77604 77605 := one (join at77604p0 at77604p1 at77604p2 at77604p3)
theorem at77605 : batch kept 77605 3 = true := by decide +kernel
theorem tested77605 : Done 77605 77608 := lane at77605
theorem at77608 : job kept 77608 = true := by decide +kernel
theorem tested77608 : Done 77608 77609 := one at77608
theorem at77609 : job kept 77609 = true := by decide +kernel
theorem tested77609 : Done 77609 77610 := one at77609
theorem at77610 : job kept 77610 = true := by decide +kernel
theorem tested77610 : Done 77610 77611 := one at77610
theorem at77611 : job kept 77611 = true := by decide +kernel
theorem tested77611 : Done 77611 77612 := one at77611
theorem at77612 : batch kept 77612 2 = true := by decide +kernel
theorem tested77612 : Done 77612 77614 := lane at77612
theorem at77614 : job kept 77614 = true := by decide +kernel
theorem tested77614 : Done 77614 77615 := one at77614
theorem at77615 : batch kept 77615 2 = true := by decide +kernel
theorem tested77615 : Done 77615 77617 := lane at77615
theorem at77617 : job kept 77617 = true := by decide +kernel
theorem tested77617 : Done 77617 77618 := one at77617
theorem at77618 : batch kept 77618 2 = true := by decide +kernel
theorem tested77618 : Done 77618 77620 := lane at77618
theorem at77620 : job kept 77620 = true := by decide +kernel
theorem tested77620 : Done 77620 77621 := one at77620

theorem page77240 : Done 77240 77621 :=
  (pair (pair (pair (pair (pair (pair (pair tested77240 (pair tested77241 tested77242)) (pair (pair tested77244 tested77245) (pair tested77248 tested77249))) (pair (pair (pair tested77251 tested77252) (pair tested77254 tested77255)) (pair (pair tested77257 tested77258) (pair tested77260 tested77261)))) (pair (pair (pair (pair tested77264 tested77265) (pair tested77266 tested77267)) (pair (pair tested77269 tested77271) (pair tested77272 tested77273))) (pair (pair (pair tested77274 tested77275) (pair tested77277 tested77280)) (pair (pair tested77281 tested77282) (pair tested77284 tested77285))))) (pair (pair (pair (pair tested77287 (pair tested77289 tested77290)) (pair (pair tested77292 tested77294) (pair tested77296 tested77297))) (pair (pair (pair tested77299 tested77301) (pair tested77302 tested77304)) (pair (pair tested77305 tested77306) (pair tested77308 tested77310)))) (pair (pair (pair (pair tested77311 tested77313) (pair tested77314 tested77315)) (pair (pair tested77316 tested77317) (pair tested77320 tested77321))) (pair (pair (pair tested77323 tested77325) (pair tested77326 tested77327)) (pair (pair tested77329 tested77330) (pair tested77332 tested77334)))))) (pair (pair (pair (pair (pair tested77335 (pair tested77337 tested77338)) (pair (pair tested77340 tested77341) (pair tested77344 tested77345))) (pair (pair (pair tested77346 tested77349) (pair tested77350 tested77352)) (pair (pair tested77353 tested77354) (pair tested77356 tested77357)))) (pair (pair (pair (pair tested77359 tested77360) (pair tested77361 tested77362)) (pair (pair tested77364 tested77365) (pair tested77367 tested77369))) (pair (pair (pair tested77370 tested77371) (pair tested77374 tested77375)) (pair (pair tested77377 tested77378) (pair tested77380 tested77381))))) (pair (pair (pair (pair (pair tested77384 tested77385) (pair tested77386 tested77387)) (pair (pair tested77389 tested77391) (pair tested77392 tested77393))) (pair (pair (pair tested77394 tested77395) (pair tested77398 tested77400)) (pair (pair tested77401 tested77402) (pair tested77404 tested77405)))) (pair (pair (pair (pair tested77407 tested77409) (pair tested77410 tested77412)) (pair (pair tested77413 tested77415) (pair tested77416 tested77417))) (pair (pair (pair tested77419 tested77420) (pair tested77422 tested77424)) (pair (pair tested77425 tested77426) (pair tested77428 tested77429))))))) (pair (pair (pair (pair (pair (pair tested77431 (pair tested77433 tested77434)) (pair (pair tested77435 tested77436) (pair tested77437 tested77440))) (pair (pair (pair tested77441 tested77443) (pair tested77446 tested77447)) (pair (pair tested77449 tested77450) (pair tested77452 tested77454)))) (pair (pair (pair (pair tested77455 tested77457) (pair tested77458 tested77460)) (pair (pair tested77461 tested77463) (pair tested77464 tested77465))) (pair (pair (pair tested77467 tested77470) (pair tested77471 tested77473)) (pair (pair tested77474 tested77476) (pair tested77477 tested77479))))) (pair (pair (pair (pair (pair tested77481 tested77482) (pair tested77484 tested77485)) (pair (pair tested77487 tested77489) (pair tested77490 tested77491))) (pair (pair (pair tested77492 tested77494) (pair tested77495 tested77496)) (pair (pair tested77497 tested77498) (pair tested77500 tested77501)))) (pair (pair (pair (pair tested77504 tested77505) (pair tested77506 tested77507)) (pair (pair tested77509 tested77511) (pair tested77512 tested77513))) (pair (pair (pair tested77514 tested77515) (pair tested77518 tested77520)) (pair (pair tested77521 tested77522) (pair tested77524 tested77525)))))) (pair (pair (pair (pair (pair tested77527 (pair tested77529 tested77530)) (pair (pair tested77532 tested77534) (pair tested77536 tested77537))) (pair (pair (pair tested77539 tested77541) (pair tested77542 tested77544)) (pair (pair tested77545 tested77546) (pair tested77548 tested77549)))) (pair (pair (pair (pair tested77551 tested77553) (pair tested77554 tested77555)) (pair (pair tested77556 tested77557) (pair tested77560 tested77561))) (pair (pair (pair tested77562 tested77565) (pair tested77566 tested77567)) (pair (pair tested77569 tested77570) (pair tested77572 tested77573))))) (pair (pair (pair (pair (pair tested77575 tested77576) (pair tested77577 tested77578)) (pair (pair tested77580 tested77581) (pair tested77584 tested77585))) (pair (pair (pair tested77586 tested77587) (pair tested77589 tested77590)) (pair (pair tested77591 tested77593) (pair tested77594 tested77596)))) (pair (pair (pair (pair tested77597 tested77600) (pair tested77601 tested77602)) (pair (pair tested77604 tested77605) (pair tested77608 tested77609))) (pair (pair (pair tested77610 tested77611) (pair tested77612 tested77614)) (pair (pair tested77615 tested77617) (pair tested77618 tested77620))))))))

end A366724.Junco
#print axioms A366724.Junco.page77240
