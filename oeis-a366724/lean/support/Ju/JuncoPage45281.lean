import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at45281 : job kept 45281 = true := by decide +kernel
theorem tested45281 : Done 45281 45282 := one at45281
theorem at45282 : job kept 45282 = true := by decide +kernel
theorem tested45282 : Done 45282 45283 := one at45282
theorem at45283 : job kept 45283 = true := by decide +kernel
theorem tested45283 : Done 45283 45284 := one at45283
theorem at45284 : job kept 45284 = true := by decide +kernel
theorem tested45284 : Done 45284 45285 := one at45284
theorem at45285 : job kept 45285 = true := by decide +kernel
theorem tested45285 : Done 45285 45286 := one at45285
theorem at45286 : job kept 45286 = true := by decide +kernel
theorem tested45286 : Done 45286 45287 := one at45286
theorem at45287 : batch kept 45287 2 = true := by decide +kernel
theorem tested45287 : Done 45287 45289 := lane at45287
theorem at45289p0 : part 45289 0 = true := by decide +kernel
theorem at45289p1 : part 45289 1 = true := by decide +kernel
theorem at45289p2 : part 45289 2 = true := by decide +kernel
theorem at45289p3 : part 45289 3 = true := by decide +kernel
theorem tested45289 : Done 45289 45290 := one (join at45289p0 at45289p1 at45289p2 at45289p3)
theorem at45290 : job kept 45290 = true := by decide +kernel
theorem tested45290 : Done 45290 45291 := one at45290
theorem at45291 : job kept 45291 = true := by decide +kernel
theorem tested45291 : Done 45291 45292 := one at45291
theorem at45292p0 : part 45292 0 = true := by decide +kernel
theorem at45292p1 : part 45292 1 = true := by decide +kernel
theorem at45292p2 : part 45292 2 = true := by decide +kernel
theorem at45292p3 : part 45292 3 = true := by decide +kernel
theorem tested45292 : Done 45292 45293 := one (join at45292p0 at45292p1 at45292p2 at45292p3)
theorem at45293 : job kept 45293 = true := by decide +kernel
theorem tested45293 : Done 45293 45294 := one at45293
theorem at45294 : job kept 45294 = true := by decide +kernel
theorem tested45294 : Done 45294 45295 := one at45294
theorem at45295 : job kept 45295 = true := by decide +kernel
theorem tested45295 : Done 45295 45296 := one at45295
theorem at45296 : job kept 45296 = true := by decide +kernel
theorem tested45296 : Done 45296 45297 := one at45296
theorem at45297 : job kept 45297 = true := by decide +kernel
theorem tested45297 : Done 45297 45298 := one at45297
theorem at45298 : job kept 45298 = true := by decide +kernel
theorem tested45298 : Done 45298 45299 := one at45298
theorem at45299 : job kept 45299 = true := by decide +kernel
theorem tested45299 : Done 45299 45300 := one at45299
theorem at45300 : job kept 45300 = true := by decide +kernel
theorem tested45300 : Done 45300 45301 := one at45300
theorem at45301 : job kept 45301 = true := by decide +kernel
theorem tested45301 : Done 45301 45302 := one at45301
theorem at45302 : batch kept 45302 2 = true := by decide +kernel
theorem tested45302 : Done 45302 45304 := lane at45302
theorem at45304p0 : part 45304 0 = true := by decide +kernel
theorem at45304p1 : part 45304 1 = true := by decide +kernel
theorem at45304p2 : part 45304 2 = true := by decide +kernel
theorem at45304p3 : part 45304 3 = true := by decide +kernel
theorem tested45304 : Done 45304 45305 := one (join at45304p0 at45304p1 at45304p2 at45304p3)
theorem at45305 : job kept 45305 = true := by decide +kernel
theorem tested45305 : Done 45305 45306 := one at45305
theorem at45306 : job kept 45306 = true := by decide +kernel
theorem tested45306 : Done 45306 45307 := one at45306
theorem at45307 : batch kept 45307 2 = true := by decide +kernel
theorem tested45307 : Done 45307 45309 := lane at45307
theorem at45309 : job kept 45309 = true := by decide +kernel
theorem tested45309 : Done 45309 45310 := one at45309
theorem at45310p0 : part 45310 0 = true := by decide +kernel
theorem at45310p1 : part 45310 1 = true := by decide +kernel
theorem at45310p2 : part 45310 2 = true := by decide +kernel
theorem at45310p3 : part 45310 3 = true := by decide +kernel
theorem tested45310 : Done 45310 45311 := one (join at45310p0 at45310p1 at45310p2 at45310p3)
theorem at45311 : job kept 45311 = true := by decide +kernel
theorem tested45311 : Done 45311 45312 := one at45311
theorem at45312 : job kept 45312 = true := by decide +kernel
theorem tested45312 : Done 45312 45313 := one at45312
theorem at45313p0 : part 45313 0 = true := by decide +kernel
theorem at45313p1 : part 45313 1 = true := by decide +kernel
theorem at45313p2 : part 45313 2 = true := by decide +kernel
theorem at45313p3 : part 45313 3 = true := by decide +kernel
theorem tested45313 : Done 45313 45314 := one (join at45313p0 at45313p1 at45313p2 at45313p3)
theorem at45314 : batch kept 45314 2 = true := by decide +kernel
theorem tested45314 : Done 45314 45316 := lane at45314
theorem at45316p0 : part 45316 0 = true := by decide +kernel
theorem at45316p1 : part 45316 1 = true := by decide +kernel
theorem at45316p2 : part 45316 2 = true := by decide +kernel
theorem at45316p3 : part 45316 3 = true := by decide +kernel
theorem tested45316 : Done 45316 45317 := one (join at45316p0 at45316p1 at45316p2 at45316p3)
theorem at45317 : batch kept 45317 2 = true := by decide +kernel
theorem tested45317 : Done 45317 45319 := lane at45317
theorem at45319 : job kept 45319 = true := by decide +kernel
theorem tested45319 : Done 45319 45320 := one at45319
theorem at45320 : job kept 45320 = true := by decide +kernel
theorem tested45320 : Done 45320 45321 := one at45320
theorem at45321p0 : part 45321 0 = true := by decide +kernel
theorem at45321p1 : part 45321 1 = true := by decide +kernel
theorem at45321p2 : part 45321 2 = true := by decide +kernel
theorem at45321p3 : part 45321 3 = true := by decide +kernel
theorem tested45321 : Done 45321 45322 := one (join at45321p0 at45321p1 at45321p2 at45321p3)
theorem at45322 : job kept 45322 = true := by decide +kernel
theorem tested45322 : Done 45322 45323 := one at45322
theorem at45323 : job kept 45323 = true := by decide +kernel
theorem tested45323 : Done 45323 45324 := one at45323
theorem at45324p0 : part 45324 0 = true := by decide +kernel
theorem at45324p1 : part 45324 1 = true := by decide +kernel
theorem at45324p2 : part 45324 2 = true := by decide +kernel
theorem at45324p3 : part 45324 3 = true := by decide +kernel
theorem tested45324 : Done 45324 45325 := one (join at45324p0 at45324p1 at45324p2 at45324p3)
theorem at45325 : job kept 45325 = true := by decide +kernel
theorem tested45325 : Done 45325 45326 := one at45325
theorem at45326 : batch kept 45326 2 = true := by decide +kernel
theorem tested45326 : Done 45326 45328 := lane at45326
theorem at45328 : job kept 45328 = true := by decide +kernel
theorem tested45328 : Done 45328 45329 := one at45328
theorem at45329 : job kept 45329 = true := by decide +kernel
theorem tested45329 : Done 45329 45330 := one at45329
theorem at45330 : job kept 45330 = true := by decide +kernel
theorem tested45330 : Done 45330 45331 := one at45330
theorem at45331 : job kept 45331 = true := by decide +kernel
theorem tested45331 : Done 45331 45332 := one at45331
theorem at45332 : batch kept 45332 2 = true := by decide +kernel
theorem tested45332 : Done 45332 45334 := lane at45332
theorem at45334p0 : part 45334 0 = true := by decide +kernel
theorem at45334p1 : part 45334 1 = true := by decide +kernel
theorem at45334p2 : part 45334 2 = true := by decide +kernel
theorem at45334p3 : part 45334 3 = true := by decide +kernel
theorem tested45334 : Done 45334 45335 := one (join at45334p0 at45334p1 at45334p2 at45334p3)
theorem at45335 : job kept 45335 = true := by decide +kernel
theorem tested45335 : Done 45335 45336 := one at45335
theorem at45336 : job kept 45336 = true := by decide +kernel
theorem tested45336 : Done 45336 45337 := one at45336
theorem at45337p0 : part 45337 0 = true := by decide +kernel
theorem at45337p1 : part 45337 1 = true := by decide +kernel
theorem at45337p2 : part 45337 2 = true := by decide +kernel
theorem at45337p3 : part 45337 3 = true := by decide +kernel
theorem tested45337 : Done 45337 45338 := one (join at45337p0 at45337p1 at45337p2 at45337p3)
theorem at45338 : batch kept 45338 2 = true := by decide +kernel
theorem tested45338 : Done 45338 45340 := lane at45338
theorem at45340p0 : part 45340 0 = true := by decide +kernel
theorem at45340p1 : part 45340 1 = true := by decide +kernel
theorem at45340p2 : part 45340 2 = true := by decide +kernel
theorem at45340p3 : part 45340 3 = true := by decide +kernel
theorem tested45340 : Done 45340 45341 := one (join at45340p0 at45340p1 at45340p2 at45340p3)
theorem at45341 : batch kept 45341 2 = true := by decide +kernel
theorem tested45341 : Done 45341 45343 := lane at45341
theorem at45343 : batch kept 45343 2 = true := by decide +kernel
theorem tested45343 : Done 45343 45345 := lane at45343
theorem at45345p0 : part 45345 0 = true := by decide +kernel
theorem at45345p1 : part 45345 1 = true := by decide +kernel
theorem at45345p2 : part 45345 2 = true := by decide +kernel
theorem at45345p3 : part 45345 3 = true := by decide +kernel
theorem tested45345 : Done 45345 45346 := one (join at45345p0 at45345p1 at45345p2 at45345p3)
theorem at45346 : job kept 45346 = true := by decide +kernel
theorem tested45346 : Done 45346 45347 := one at45346
theorem at45347 : job kept 45347 = true := by decide +kernel
theorem tested45347 : Done 45347 45348 := one at45347
theorem at45348 : job kept 45348 = true := by decide +kernel
theorem tested45348 : Done 45348 45349 := one at45348
theorem at45349 : job kept 45349 = true := by decide +kernel
theorem tested45349 : Done 45349 45350 := one at45349
theorem at45350 : batch kept 45350 2 = true := by decide +kernel
theorem tested45350 : Done 45350 45352 := lane at45350
theorem at45352p0 : part 45352 0 = true := by decide +kernel
theorem at45352p1 : part 45352 1 = true := by decide +kernel
theorem at45352p2 : part 45352 2 = true := by decide +kernel
theorem at45352p3 : part 45352 3 = true := by decide +kernel
theorem tested45352 : Done 45352 45353 := one (join at45352p0 at45352p1 at45352p2 at45352p3)
theorem at45353 : job kept 45353 = true := by decide +kernel
theorem tested45353 : Done 45353 45354 := one at45353
theorem at45354 : job kept 45354 = true := by decide +kernel
theorem tested45354 : Done 45354 45355 := one at45354
theorem at45355 : job kept 45355 = true := by decide +kernel
theorem tested45355 : Done 45355 45356 := one at45355
theorem at45356 : batch kept 45356 2 = true := by decide +kernel
theorem tested45356 : Done 45356 45358 := lane at45356
theorem at45358 : job kept 45358 = true := by decide +kernel
theorem tested45358 : Done 45358 45359 := one at45358
theorem at45359 : job kept 45359 = true := by decide +kernel
theorem tested45359 : Done 45359 45360 := one at45359
theorem at45360 : job kept 45360 = true := by decide +kernel
theorem tested45360 : Done 45360 45361 := one at45360
theorem at45361p0 : part 45361 0 = true := by decide +kernel
theorem at45361p1 : part 45361 1 = true := by decide +kernel
theorem at45361p2 : part 45361 2 = true := by decide +kernel
theorem at45361p3 : part 45361 3 = true := by decide +kernel
theorem tested45361 : Done 45361 45362 := one (join at45361p0 at45361p1 at45361p2 at45361p3)
theorem at45362 : batch kept 45362 2 = true := by decide +kernel
theorem tested45362 : Done 45362 45364 := lane at45362
theorem at45364p0 : part 45364 0 = true := by decide +kernel
theorem at45364p1 : part 45364 1 = true := by decide +kernel
theorem at45364p2 : part 45364 2 = true := by decide +kernel
theorem at45364p3 : part 45364 3 = true := by decide +kernel
theorem tested45364 : Done 45364 45365 := one (join at45364p0 at45364p1 at45364p2 at45364p3)
theorem at45365 : job kept 45365 = true := by decide +kernel
theorem tested45365 : Done 45365 45366 := one at45365
theorem at45366p0 : part 45366 0 = true := by decide +kernel
theorem at45366p1 : part 45366 1 = true := by decide +kernel
theorem at45366p2 : part 45366 2 = true := by decide +kernel
theorem at45366p3 : part 45366 3 = true := by decide +kernel
theorem tested45366 : Done 45366 45367 := one (join at45366p0 at45366p1 at45366p2 at45366p3)
theorem at45367 : batch kept 45367 2 = true := by decide +kernel
theorem tested45367 : Done 45367 45369 := lane at45367
theorem at45369p0 : part 45369 0 = true := by decide +kernel
theorem at45369p1 : part 45369 1 = true := by decide +kernel
theorem at45369p2 : part 45369 2 = true := by decide +kernel
theorem at45369p3 : part 45369 3 = true := by decide +kernel
theorem tested45369 : Done 45369 45370 := one (join at45369p0 at45369p1 at45369p2 at45369p3)
theorem at45370 : job kept 45370 = true := by decide +kernel
theorem tested45370 : Done 45370 45371 := one at45370
theorem at45371 : batch kept 45371 2 = true := by decide +kernel
theorem tested45371 : Done 45371 45373 := lane at45371
theorem at45373 : job kept 45373 = true := by decide +kernel
theorem tested45373 : Done 45373 45374 := one at45373
theorem at45374 : job kept 45374 = true := by decide +kernel
theorem tested45374 : Done 45374 45375 := one at45374
theorem at45375 : job kept 45375 = true := by decide +kernel
theorem tested45375 : Done 45375 45376 := one at45375
theorem at45376p0 : part 45376 0 = true := by decide +kernel
theorem at45376p1 : part 45376 1 = true := by decide +kernel
theorem at45376p2 : part 45376 2 = true := by decide +kernel
theorem at45376p3 : part 45376 3 = true := by decide +kernel
theorem tested45376 : Done 45376 45377 := one (join at45376p0 at45376p1 at45376p2 at45376p3)
theorem at45377 : batch kept 45377 2 = true := by decide +kernel
theorem tested45377 : Done 45377 45379 := lane at45377
theorem at45379 : job kept 45379 = true := by decide +kernel
theorem tested45379 : Done 45379 45380 := one at45379
theorem at45380 : job kept 45380 = true := by decide +kernel
theorem tested45380 : Done 45380 45381 := one at45380
theorem at45381 : job kept 45381 = true := by decide +kernel
theorem tested45381 : Done 45381 45382 := one at45381
theorem at45382 : job kept 45382 = true := by decide +kernel
theorem tested45382 : Done 45382 45383 := one at45382
theorem at45383 : job kept 45383 = true := by decide +kernel
theorem tested45383 : Done 45383 45384 := one at45383
theorem at45384 : job kept 45384 = true := by decide +kernel
theorem tested45384 : Done 45384 45385 := one at45384
theorem at45385p0 : part 45385 0 = true := by decide +kernel
theorem at45385p1 : part 45385 1 = true := by decide +kernel
theorem at45385p2 : part 45385 2 = true := by decide +kernel
theorem at45385p3 : part 45385 3 = true := by decide +kernel
theorem tested45385 : Done 45385 45386 := one (join at45385p0 at45385p1 at45385p2 at45385p3)
theorem at45386 : batch kept 45386 2 = true := by decide +kernel
theorem tested45386 : Done 45386 45388 := lane at45386
theorem at45388 : job kept 45388 = true := by decide +kernel
theorem tested45388 : Done 45388 45389 := one at45388
theorem at45389 : job kept 45389 = true := by decide +kernel
theorem tested45389 : Done 45389 45390 := one at45389
theorem at45390 : job kept 45390 = true := by decide +kernel
theorem tested45390 : Done 45390 45391 := one at45390
theorem at45391 : job kept 45391 = true := by decide +kernel
theorem tested45391 : Done 45391 45392 := one at45391
theorem at45392 : job kept 45392 = true := by decide +kernel
theorem tested45392 : Done 45392 45393 := one at45392
theorem at45393 : job kept 45393 = true := by decide +kernel
theorem tested45393 : Done 45393 45394 := one at45393
theorem at45394p0 : part 45394 0 = true := by decide +kernel
theorem at45394p1 : part 45394 1 = true := by decide +kernel
theorem at45394p2 : part 45394 2 = true := by decide +kernel
theorem at45394p3 : part 45394 3 = true := by decide +kernel
theorem tested45394 : Done 45394 45395 := one (join at45394p0 at45394p1 at45394p2 at45394p3)
theorem at45395 : job kept 45395 = true := by decide +kernel
theorem tested45395 : Done 45395 45396 := one at45395
theorem at45396p0 : part 45396 0 = true := by decide +kernel
theorem at45396p1 : part 45396 1 = true := by decide +kernel
theorem at45396p2 : part 45396 2 = true := by decide +kernel
theorem at45396p3 : part 45396 3 = true := by decide +kernel
theorem tested45396 : Done 45396 45397 := one (join at45396p0 at45396p1 at45396p2 at45396p3)
theorem at45397 : batch kept 45397 2 = true := by decide +kernel
theorem tested45397 : Done 45397 45399 := lane at45397
theorem at45399 : job kept 45399 = true := by decide +kernel
theorem tested45399 : Done 45399 45400 := one at45399
theorem at45400p0 : part 45400 0 = true := by decide +kernel
theorem at45400p1 : part 45400 1 = true := by decide +kernel
theorem at45400p2 : part 45400 2 = true := by decide +kernel
theorem at45400p3 : part 45400 3 = true := by decide +kernel
theorem tested45400 : Done 45400 45401 := one (join at45400p0 at45400p1 at45400p2 at45400p3)
theorem at45401 : job kept 45401 = true := by decide +kernel
theorem tested45401 : Done 45401 45402 := one at45401
theorem at45402 : job kept 45402 = true := by decide +kernel
theorem tested45402 : Done 45402 45403 := one at45402
theorem at45403 : job kept 45403 = true := by decide +kernel
theorem tested45403 : Done 45403 45404 := one at45403
theorem at45404 : job kept 45404 = true := by decide +kernel
theorem tested45404 : Done 45404 45405 := one at45404
theorem at45405 : job kept 45405 = true := by decide +kernel
theorem tested45405 : Done 45405 45406 := one at45405
theorem at45406 : job kept 45406 = true := by decide +kernel
theorem tested45406 : Done 45406 45407 := one at45406
theorem at45407 : job kept 45407 = true := by decide +kernel
theorem tested45407 : Done 45407 45408 := one at45407
theorem at45408 : job kept 45408 = true := by decide +kernel
theorem tested45408 : Done 45408 45409 := one at45408
theorem at45409p0 : part 45409 0 = true := by decide +kernel
theorem at45409p1 : part 45409 1 = true := by decide +kernel
theorem at45409p2 : part 45409 2 = true := by decide +kernel
theorem at45409p3 : part 45409 3 = true := by decide +kernel
theorem tested45409 : Done 45409 45410 := one (join at45409p0 at45409p1 at45409p2 at45409p3)
theorem at45410 : job kept 45410 = true := by decide +kernel
theorem tested45410 : Done 45410 45411 := one at45410
theorem at45411 : job kept 45411 = true := by decide +kernel
theorem tested45411 : Done 45411 45412 := one at45411
theorem at45412 : job kept 45412 = true := by decide +kernel
theorem tested45412 : Done 45412 45413 := one at45412
theorem at45413 : job kept 45413 = true := by decide +kernel
theorem tested45413 : Done 45413 45414 := one at45413
theorem at45414 : job kept 45414 = true := by decide +kernel
theorem tested45414 : Done 45414 45415 := one at45414
theorem at45415 : job kept 45415 = true := by decide +kernel
theorem tested45415 : Done 45415 45416 := one at45415
theorem at45416 : job kept 45416 = true := by decide +kernel
theorem tested45416 : Done 45416 45417 := one at45416
theorem at45417 : job kept 45417 = true := by decide +kernel
theorem tested45417 : Done 45417 45418 := one at45417
theorem at45418 : job kept 45418 = true := by decide +kernel
theorem tested45418 : Done 45418 45419 := one at45418
theorem at45419 : job kept 45419 = true := by decide +kernel
theorem tested45419 : Done 45419 45420 := one at45419
theorem at45420 : job kept 45420 = true := by decide +kernel
theorem tested45420 : Done 45420 45421 := one at45420
theorem at45421 : job kept 45421 = true := by decide +kernel
theorem tested45421 : Done 45421 45422 := one at45421
theorem at45422 : batch kept 45422 2 = true := by decide +kernel
theorem tested45422 : Done 45422 45424 := lane at45422
theorem at45424p0 : part 45424 0 = true := by decide +kernel
theorem at45424p1 : part 45424 1 = true := by decide +kernel
theorem at45424p2 : part 45424 2 = true := by decide +kernel
theorem at45424p3 : part 45424 3 = true := by decide +kernel
theorem tested45424 : Done 45424 45425 := one (join at45424p0 at45424p1 at45424p2 at45424p3)
theorem at45425 : job kept 45425 = true := by decide +kernel
theorem tested45425 : Done 45425 45426 := one at45425
theorem at45426 : job kept 45426 = true := by decide +kernel
theorem tested45426 : Done 45426 45427 := one at45426
theorem at45427 : batch kept 45427 2 = true := by decide +kernel
theorem tested45427 : Done 45427 45429 := lane at45427
theorem at45429 : job kept 45429 = true := by decide +kernel
theorem tested45429 : Done 45429 45430 := one at45429
theorem at45430 : job kept 45430 = true := by decide +kernel
theorem tested45430 : Done 45430 45431 := one at45430
theorem at45431 : job kept 45431 = true := by decide +kernel
theorem tested45431 : Done 45431 45432 := one at45431
theorem at45432 : job kept 45432 = true := by decide +kernel
theorem tested45432 : Done 45432 45433 := one at45432
theorem at45433p0 : part 45433 0 = true := by decide +kernel
theorem at45433p1 : part 45433 1 = true := by decide +kernel
theorem at45433p2 : part 45433 2 = true := by decide +kernel
theorem at45433p3 : part 45433 3 = true := by decide +kernel
theorem tested45433 : Done 45433 45434 := one (join at45433p0 at45433p1 at45433p2 at45433p3)
theorem at45434 : batch kept 45434 2 = true := by decide +kernel
theorem tested45434 : Done 45434 45436 := lane at45434
theorem at45436p0 : part 45436 0 = true := by decide +kernel
theorem at45436p1 : part 45436 1 = true := by decide +kernel
theorem at45436p2 : part 45436 2 = true := by decide +kernel
theorem at45436p3 : part 45436 3 = true := by decide +kernel
theorem tested45436 : Done 45436 45437 := one (join at45436p0 at45436p1 at45436p2 at45436p3)
theorem at45437 : job kept 45437 = true := by decide +kernel
theorem tested45437 : Done 45437 45438 := one at45437
theorem at45438 : job kept 45438 = true := by decide +kernel
theorem tested45438 : Done 45438 45439 := one at45438
theorem at45439 : job kept 45439 = true := by decide +kernel
theorem tested45439 : Done 45439 45440 := one at45439
theorem at45440 : job kept 45440 = true := by decide +kernel
theorem tested45440 : Done 45440 45441 := one at45440
theorem at45441p0 : part 45441 0 = true := by decide +kernel
theorem at45441p1 : part 45441 1 = true := by decide +kernel
theorem at45441p2 : part 45441 2 = true := by decide +kernel
theorem at45441p3 : part 45441 3 = true := by decide +kernel
theorem tested45441 : Done 45441 45442 := one (join at45441p0 at45441p1 at45441p2 at45441p3)
theorem at45442 : job kept 45442 = true := by decide +kernel
theorem tested45442 : Done 45442 45443 := one at45442
theorem at45443 : job kept 45443 = true := by decide +kernel
theorem tested45443 : Done 45443 45444 := one at45443
theorem at45444 : job kept 45444 = true := by decide +kernel
theorem tested45444 : Done 45444 45445 := one at45444
theorem at45445 : job kept 45445 = true := by decide +kernel
theorem tested45445 : Done 45445 45446 := one at45445
theorem at45446 : batch kept 45446 2 = true := by decide +kernel
theorem tested45446 : Done 45446 45448 := lane at45446
theorem at45448 : job kept 45448 = true := by decide +kernel
theorem tested45448 : Done 45448 45449 := one at45448
theorem at45449 : job kept 45449 = true := by decide +kernel
theorem tested45449 : Done 45449 45450 := one at45449
theorem at45450 : job kept 45450 = true := by decide +kernel
theorem tested45450 : Done 45450 45451 := one at45450
theorem at45451 : job kept 45451 = true := by decide +kernel
theorem tested45451 : Done 45451 45452 := one at45451
theorem at45452 : batch kept 45452 2 = true := by decide +kernel
theorem tested45452 : Done 45452 45454 := lane at45452
theorem at45454 : job kept 45454 = true := by decide +kernel
theorem tested45454 : Done 45454 45455 := one at45454
theorem at45455 : job kept 45455 = true := by decide +kernel
theorem tested45455 : Done 45455 45456 := one at45455
theorem at45456 : job kept 45456 = true := by decide +kernel
theorem tested45456 : Done 45456 45457 := one at45456
theorem at45457p0 : part 45457 0 = true := by decide +kernel
theorem at45457p1 : part 45457 1 = true := by decide +kernel
theorem at45457p2 : part 45457 2 = true := by decide +kernel
theorem at45457p3 : part 45457 3 = true := by decide +kernel
theorem tested45457 : Done 45457 45458 := one (join at45457p0 at45457p1 at45457p2 at45457p3)
theorem at45458 : batch kept 45458 2 = true := by decide +kernel
theorem tested45458 : Done 45458 45460 := lane at45458
theorem at45460p0 : part 45460 0 = true := by decide +kernel
theorem at45460p1 : part 45460 1 = true := by decide +kernel
theorem at45460p2 : part 45460 2 = true := by decide +kernel
theorem at45460p3 : part 45460 3 = true := by decide +kernel
theorem tested45460 : Done 45460 45461 := one (join at45460p0 at45460p1 at45460p2 at45460p3)
theorem at45461 : batch kept 45461 2 = true := by decide +kernel
theorem tested45461 : Done 45461 45463 := lane at45461
theorem at45463 : job kept 45463 = true := by decide +kernel
theorem tested45463 : Done 45463 45464 := one at45463
theorem at45464 : job kept 45464 = true := by decide +kernel
theorem tested45464 : Done 45464 45465 := one at45464
theorem at45465p0 : part 45465 0 = true := by decide +kernel
theorem at45465p1 : part 45465 1 = true := by decide +kernel
theorem at45465p2 : part 45465 2 = true := by decide +kernel
theorem at45465p3 : part 45465 3 = true := by decide +kernel
theorem tested45465 : Done 45465 45466 := one (join at45465p0 at45465p1 at45465p2 at45465p3)
theorem at45466p0 : part 45466 0 = true := by decide +kernel
theorem at45466p1 : part 45466 1 = true := by decide +kernel
theorem at45466p2 : part 45466 2 = true := by decide +kernel
theorem at45466p3 : part 45466 3 = true := by decide +kernel
theorem tested45466 : Done 45466 45467 := one (join at45466p0 at45466p1 at45466p2 at45466p3)
theorem at45467 : batch kept 45467 2 = true := by decide +kernel
theorem tested45467 : Done 45467 45469 := lane at45467
theorem at45469 : job kept 45469 = true := by decide +kernel
theorem tested45469 : Done 45469 45470 := one at45469
theorem at45470 : job kept 45470 = true := by decide +kernel
theorem tested45470 : Done 45470 45471 := one at45470
theorem at45471 : job kept 45471 = true := by decide +kernel
theorem tested45471 : Done 45471 45472 := one at45471
theorem at45472 : job kept 45472 = true := by decide +kernel
theorem tested45472 : Done 45472 45473 := one at45472
theorem at45473 : job kept 45473 = true := by decide +kernel
theorem tested45473 : Done 45473 45474 := one at45473
theorem at45474p0 : part 45474 0 = true := by decide +kernel
theorem at45474p1 : part 45474 1 = true := by decide +kernel
theorem at45474p2 : part 45474 2 = true := by decide +kernel
theorem at45474p3 : part 45474 3 = true := by decide +kernel
theorem tested45474 : Done 45474 45475 := one (join at45474p0 at45474p1 at45474p2 at45474p3)
theorem at45475 : job kept 45475 = true := by decide +kernel
theorem tested45475 : Done 45475 45476 := one at45475
theorem at45476 : batch kept 45476 2 = true := by decide +kernel
theorem tested45476 : Done 45476 45478 := lane at45476
theorem at45478 : job kept 45478 = true := by decide +kernel
theorem tested45478 : Done 45478 45479 := one at45478
theorem at45479 : job kept 45479 = true := by decide +kernel
theorem tested45479 : Done 45479 45480 := one at45479
theorem at45480 : job kept 45480 = true := by decide +kernel
theorem tested45480 : Done 45480 45481 := one at45480
theorem at45481p0 : part 45481 0 = true := by decide +kernel
theorem at45481p1 : part 45481 1 = true := by decide +kernel
theorem at45481p2 : part 45481 2 = true := by decide +kernel
theorem at45481p3 : part 45481 3 = true := by decide +kernel
theorem tested45481 : Done 45481 45482 := one (join at45481p0 at45481p1 at45481p2 at45481p3)
theorem at45482 : batch kept 45482 2 = true := by decide +kernel
theorem tested45482 : Done 45482 45484 := lane at45482
theorem at45484p0 : part 45484 0 = true := by decide +kernel
theorem at45484p1 : part 45484 1 = true := by decide +kernel
theorem at45484p2 : part 45484 2 = true := by decide +kernel
theorem at45484p3 : part 45484 3 = true := by decide +kernel
theorem tested45484 : Done 45484 45485 := one (join at45484p0 at45484p1 at45484p2 at45484p3)
theorem at45485 : job kept 45485 = true := by decide +kernel
theorem tested45485 : Done 45485 45486 := one at45485
theorem at45486 : job kept 45486 = true := by decide +kernel
theorem tested45486 : Done 45486 45487 := one at45486
theorem at45487 : job kept 45487 = true := by decide +kernel
theorem tested45487 : Done 45487 45488 := one at45487

theorem page45281 : Done 45281 45488 :=
  (pair (pair (pair (pair (pair (pair (pair tested45281 tested45282) (pair tested45283 (pair tested45284 tested45285))) (pair (pair tested45286 (pair tested45287 tested45289)) (pair tested45290 (pair tested45291 tested45292)))) (pair (pair (pair tested45293 tested45294) (pair tested45295 (pair tested45296 tested45297))) (pair (pair tested45298 (pair tested45299 tested45300)) (pair tested45301 (pair tested45302 tested45304))))) (pair (pair (pair (pair tested45305 tested45306) (pair tested45307 (pair tested45309 tested45310))) (pair (pair tested45311 (pair tested45312 tested45313)) (pair tested45314 (pair tested45316 tested45317)))) (pair (pair (pair tested45319 tested45320) (pair tested45321 (pair tested45322 tested45323))) (pair (pair tested45324 (pair tested45325 tested45326)) (pair tested45328 (pair tested45329 tested45330)))))) (pair (pair (pair (pair (pair tested45331 tested45332) (pair tested45334 (pair tested45335 tested45336))) (pair (pair tested45337 (pair tested45338 tested45340)) (pair tested45341 (pair tested45343 tested45345)))) (pair (pair (pair tested45346 tested45347) (pair tested45348 (pair tested45349 tested45350))) (pair (pair tested45352 (pair tested45353 tested45354)) (pair tested45355 (pair tested45356 tested45358))))) (pair (pair (pair (pair tested45359 tested45360) (pair tested45361 (pair tested45362 tested45364))) (pair (pair tested45365 (pair tested45366 tested45367)) (pair tested45369 (pair tested45370 tested45371)))) (pair (pair (pair tested45373 (pair tested45374 tested45375)) (pair tested45376 (pair tested45377 tested45379))) (pair (pair tested45380 (pair tested45381 tested45382)) (pair tested45383 (pair tested45384 tested45385))))))) (pair (pair (pair (pair (pair (pair tested45386 tested45388) (pair tested45389 (pair tested45390 tested45391))) (pair (pair tested45392 (pair tested45393 tested45394)) (pair tested45395 (pair tested45396 tested45397)))) (pair (pair (pair tested45399 tested45400) (pair tested45401 (pair tested45402 tested45403))) (pair (pair tested45404 (pair tested45405 tested45406)) (pair tested45407 (pair tested45408 tested45409))))) (pair (pair (pair (pair tested45410 tested45411) (pair tested45412 (pair tested45413 tested45414))) (pair (pair tested45415 (pair tested45416 tested45417)) (pair tested45418 (pair tested45419 tested45420)))) (pair (pair (pair tested45421 (pair tested45422 tested45424)) (pair tested45425 (pair tested45426 tested45427))) (pair (pair tested45429 (pair tested45430 tested45431)) (pair tested45432 (pair tested45433 tested45434)))))) (pair (pair (pair (pair (pair tested45436 tested45437) (pair tested45438 (pair tested45439 tested45440))) (pair (pair tested45441 (pair tested45442 tested45443)) (pair tested45444 (pair tested45445 tested45446)))) (pair (pair (pair tested45448 tested45449) (pair tested45450 (pair tested45451 tested45452))) (pair (pair tested45454 (pair tested45455 tested45456)) (pair tested45457 (pair tested45458 tested45460))))) (pair (pair (pair (pair tested45461 tested45463) (pair tested45464 (pair tested45465 tested45466))) (pair (pair tested45467 (pair tested45469 tested45470)) (pair tested45471 (pair tested45472 tested45473)))) (pair (pair (pair tested45474 (pair tested45475 tested45476)) (pair tested45478 (pair tested45479 tested45480))) (pair (pair tested45481 (pair tested45482 tested45484)) (pair tested45485 (pair tested45486 tested45487))))))))

end A366724.Junco
#print axioms A366724.Junco.page45281
