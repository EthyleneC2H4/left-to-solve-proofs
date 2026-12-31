import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at34278 : job kept 34278 = true := by decide +kernel
theorem tested34278 : Done 34278 34279 := one at34278
theorem at34279 : job kept 34279 = true := by decide +kernel
theorem tested34279 : Done 34279 34280 := one at34279
theorem at34280 : job kept 34280 = true := by decide +kernel
theorem tested34280 : Done 34280 34281 := one at34280
theorem at34281p0 : part 34281 0 = true := by decide +kernel
theorem at34281p1 : part 34281 1 = true := by decide +kernel
theorem at34281p2 : part 34281 2 = true := by decide +kernel
theorem at34281p3 : part 34281 3 = true := by decide +kernel
theorem tested34281 : Done 34281 34282 := one (join at34281p0 at34281p1 at34281p2 at34281p3)
theorem at34282 : job kept 34282 = true := by decide +kernel
theorem tested34282 : Done 34282 34283 := one at34282
theorem at34283 : job kept 34283 = true := by decide +kernel
theorem tested34283 : Done 34283 34284 := one at34283
theorem at34284 : job kept 34284 = true := by decide +kernel
theorem tested34284 : Done 34284 34285 := one at34284
theorem at34285 : job kept 34285 = true := by decide +kernel
theorem tested34285 : Done 34285 34286 := one at34285
theorem at34286 : batch kept 34286 2 = true := by decide +kernel
theorem tested34286 : Done 34286 34288 := lane at34286
theorem at34288p0 : part 34288 0 = true := by decide +kernel
theorem at34288p1 : part 34288 1 = true := by decide +kernel
theorem at34288p2 : part 34288 2 = true := by decide +kernel
theorem at34288p3 : part 34288 3 = true := by decide +kernel
theorem tested34288 : Done 34288 34289 := one (join at34288p0 at34288p1 at34288p2 at34288p3)
theorem at34289 : job kept 34289 = true := by decide +kernel
theorem tested34289 : Done 34289 34290 := one at34289
theorem at34290 : job kept 34290 = true := by decide +kernel
theorem tested34290 : Done 34290 34291 := one at34290
theorem at34291 : job kept 34291 = true := by decide +kernel
theorem tested34291 : Done 34291 34292 := one at34291
theorem at34292 : batch kept 34292 2 = true := by decide +kernel
theorem tested34292 : Done 34292 34294 := lane at34292
theorem at34294p0 : part 34294 0 = true := by decide +kernel
theorem at34294p1 : part 34294 1 = true := by decide +kernel
theorem at34294p2 : part 34294 2 = true := by decide +kernel
theorem at34294p3 : part 34294 3 = true := by decide +kernel
theorem tested34294 : Done 34294 34295 := one (join at34294p0 at34294p1 at34294p2 at34294p3)
theorem at34295 : job kept 34295 = true := by decide +kernel
theorem tested34295 : Done 34295 34296 := one at34295
theorem at34296p0 : part 34296 0 = true := by decide +kernel
theorem at34296p1 : part 34296 1 = true := by decide +kernel
theorem at34296p2 : part 34296 2 = true := by decide +kernel
theorem at34296p3 : part 34296 3 = true := by decide +kernel
theorem tested34296 : Done 34296 34297 := one (join at34296p0 at34296p1 at34296p2 at34296p3)
theorem at34297p0 : part 34297 0 = true := by decide +kernel
theorem at34297p1 : part 34297 1 = true := by decide +kernel
theorem at34297p2 : part 34297 2 = true := by decide +kernel
theorem at34297p3 : part 34297 3 = true := by decide +kernel
theorem tested34297 : Done 34297 34298 := one (join at34297p0 at34297p1 at34297p2 at34297p3)
theorem at34298 : job kept 34298 = true := by decide +kernel
theorem tested34298 : Done 34298 34299 := one at34298
theorem at34299 : job kept 34299 = true := by decide +kernel
theorem tested34299 : Done 34299 34300 := one at34299
theorem at34300p0 : part 34300 0 = true := by decide +kernel
theorem at34300p1 : part 34300 1 = true := by decide +kernel
theorem at34300p2 : part 34300 2 = true := by decide +kernel
theorem at34300p3 : part 34300 3 = true := by decide +kernel
theorem tested34300 : Done 34300 34301 := one (join at34300p0 at34300p1 at34300p2 at34300p3)
theorem at34301 : job kept 34301 = true := by decide +kernel
theorem tested34301 : Done 34301 34302 := one at34301
theorem at34302 : job kept 34302 = true := by decide +kernel
theorem tested34302 : Done 34302 34303 := one at34302
theorem at34303 : job kept 34303 = true := by decide +kernel
theorem tested34303 : Done 34303 34304 := one at34303
theorem at34304 : job kept 34304 = true := by decide +kernel
theorem tested34304 : Done 34304 34305 := one at34304
theorem at34305p0 : part 34305 0 = true := by decide +kernel
theorem at34305p1 : part 34305 1 = true := by decide +kernel
theorem at34305p2 : part 34305 2 = true := by decide +kernel
theorem at34305p3 : part 34305 3 = true := by decide +kernel
theorem tested34305 : Done 34305 34306 := one (join at34305p0 at34305p1 at34305p2 at34305p3)
theorem at34306p0 : part 34306 0 = true := by decide +kernel
theorem at34306p1 : part 34306 1 = true := by decide +kernel
theorem at34306p2 : part 34306 2 = true := by decide +kernel
theorem at34306p3 : part 34306 3 = true := by decide +kernel
theorem tested34306 : Done 34306 34307 := one (join at34306p0 at34306p1 at34306p2 at34306p3)
theorem at34307 : job kept 34307 = true := by decide +kernel
theorem tested34307 : Done 34307 34308 := one at34307
theorem at34308 : job kept 34308 = true := by decide +kernel
theorem tested34308 : Done 34308 34309 := one at34308
theorem at34309 : job kept 34309 = true := by decide +kernel
theorem tested34309 : Done 34309 34310 := one at34309
theorem at34310 : batch kept 34310 2 = true := by decide +kernel
theorem tested34310 : Done 34310 34312 := lane at34310
theorem at34312 : job kept 34312 = true := by decide +kernel
theorem tested34312 : Done 34312 34313 := one at34312
theorem at34313 : job kept 34313 = true := by decide +kernel
theorem tested34313 : Done 34313 34314 := one at34313
theorem at34314 : job kept 34314 = true := by decide +kernel
theorem tested34314 : Done 34314 34315 := one at34314
theorem at34315 : job kept 34315 = true := by decide +kernel
theorem tested34315 : Done 34315 34316 := one at34315
theorem at34316 : job kept 34316 = true := by decide +kernel
theorem tested34316 : Done 34316 34317 := one at34316
theorem at34317 : job kept 34317 = true := by decide +kernel
theorem tested34317 : Done 34317 34318 := one at34317
theorem at34318 : job kept 34318 = true := by decide +kernel
theorem tested34318 : Done 34318 34319 := one at34318
theorem at34319 : job kept 34319 = true := by decide +kernel
theorem tested34319 : Done 34319 34320 := one at34319
theorem at34320p0 : part 34320 0 = true := by decide +kernel
theorem at34320p1 : part 34320 1 = true := by decide +kernel
theorem at34320p2 : part 34320 2 = true := by decide +kernel
theorem at34320p3 : part 34320 3 = true := by decide +kernel
theorem tested34320 : Done 34320 34321 := one (join at34320p0 at34320p1 at34320p2 at34320p3)
theorem at34321p0 : part 34321 0 = true := by decide +kernel
theorem at34321p1 : part 34321 1 = true := by decide +kernel
theorem at34321p2 : part 34321 2 = true := by decide +kernel
theorem at34321p3 : part 34321 3 = true := by decide +kernel
theorem tested34321 : Done 34321 34322 := one (join at34321p0 at34321p1 at34321p2 at34321p3)
theorem at34322 : batch kept 34322 2 = true := by decide +kernel
theorem tested34322 : Done 34322 34324 := lane at34322
theorem at34324p0 : part 34324 0 = true := by decide +kernel
theorem at34324p1 : part 34324 1 = true := by decide +kernel
theorem at34324p2 : part 34324 2 = true := by decide +kernel
theorem at34324p3 : part 34324 3 = true := by decide +kernel
theorem tested34324 : Done 34324 34325 := one (join at34324p0 at34324p1 at34324p2 at34324p3)
theorem at34325 : job kept 34325 = true := by decide +kernel
theorem tested34325 : Done 34325 34326 := one at34325
theorem at34326 : job kept 34326 = true := by decide +kernel
theorem tested34326 : Done 34326 34327 := one at34326
theorem at34327 : job kept 34327 = true := by decide +kernel
theorem tested34327 : Done 34327 34328 := one at34327
theorem at34328 : job kept 34328 = true := by decide +kernel
theorem tested34328 : Done 34328 34329 := one at34328
theorem at34329p0 : part 34329 0 = true := by decide +kernel
theorem at34329p1 : part 34329 1 = true := by decide +kernel
theorem at34329p2 : part 34329 2 = true := by decide +kernel
theorem at34329p3 : part 34329 3 = true := by decide +kernel
theorem tested34329 : Done 34329 34330 := one (join at34329p0 at34329p1 at34329p2 at34329p3)
theorem at34330p0 : part 34330 0 = true := by decide +kernel
theorem at34330p1 : part 34330 1 = true := by decide +kernel
theorem at34330p2 : part 34330 2 = true := by decide +kernel
theorem at34330p3 : part 34330 3 = true := by decide +kernel
theorem tested34330 : Done 34330 34331 := one (join at34330p0 at34330p1 at34330p2 at34330p3)
theorem at34331 : job kept 34331 = true := by decide +kernel
theorem tested34331 : Done 34331 34332 := one at34331
theorem at34332 : job kept 34332 = true := by decide +kernel
theorem tested34332 : Done 34332 34333 := one at34332
theorem at34333 : job kept 34333 = true := by decide +kernel
theorem tested34333 : Done 34333 34334 := one at34333
theorem at34334 : job kept 34334 = true := by decide +kernel
theorem tested34334 : Done 34334 34335 := one at34334
theorem at34335 : job kept 34335 = true := by decide +kernel
theorem tested34335 : Done 34335 34336 := one at34335
theorem at34336p0 : part 34336 0 = true := by decide +kernel
theorem at34336p1 : part 34336 1 = true := by decide +kernel
theorem at34336p2 : part 34336 2 = true := by decide +kernel
theorem at34336p3 : part 34336 3 = true := by decide +kernel
theorem tested34336 : Done 34336 34337 := one (join at34336p0 at34336p1 at34336p2 at34336p3)
theorem at34337 : job kept 34337 = true := by decide +kernel
theorem tested34337 : Done 34337 34338 := one at34337
theorem at34338 : job kept 34338 = true := by decide +kernel
theorem tested34338 : Done 34338 34339 := one at34338
theorem at34339 : job kept 34339 = true := by decide +kernel
theorem tested34339 : Done 34339 34340 := one at34339
theorem at34340 : job kept 34340 = true := by decide +kernel
theorem tested34340 : Done 34340 34341 := one at34340
theorem at34341 : job kept 34341 = true := by decide +kernel
theorem tested34341 : Done 34341 34342 := one at34341
theorem at34342 : job kept 34342 = true := by decide +kernel
theorem tested34342 : Done 34342 34343 := one at34342
theorem at34343 : job kept 34343 = true := by decide +kernel
theorem tested34343 : Done 34343 34344 := one at34343
theorem at34344p0 : part 34344 0 = true := by decide +kernel
theorem at34344p1 : part 34344 1 = true := by decide +kernel
theorem at34344p2 : part 34344 2 = true := by decide +kernel
theorem at34344p3 : part 34344 3 = true := by decide +kernel
theorem tested34344 : Done 34344 34345 := one (join at34344p0 at34344p1 at34344p2 at34344p3)
theorem at34345p0 : part 34345 0 = true := by decide +kernel
theorem at34345p1 : part 34345 1 = true := by decide +kernel
theorem at34345p2 : part 34345 2 = true := by decide +kernel
theorem at34345p3 : part 34345 3 = true := by decide +kernel
theorem tested34345 : Done 34345 34346 := one (join at34345p0 at34345p1 at34345p2 at34345p3)
theorem at34346 : batch kept 34346 2 = true := by decide +kernel
theorem tested34346 : Done 34346 34348 := lane at34346
theorem at34348p0 : part 34348 0 = true := by decide +kernel
theorem at34348p1 : part 34348 1 = true := by decide +kernel
theorem at34348p2 : part 34348 2 = true := by decide +kernel
theorem at34348p3 : part 34348 3 = true := by decide +kernel
theorem tested34348 : Done 34348 34349 := one (join at34348p0 at34348p1 at34348p2 at34348p3)
theorem at34349 : job kept 34349 = true := by decide +kernel
theorem tested34349 : Done 34349 34350 := one at34349
theorem at34350 : job kept 34350 = true := by decide +kernel
theorem tested34350 : Done 34350 34351 := one at34350
theorem at34351 : job kept 34351 = true := by decide +kernel
theorem tested34351 : Done 34351 34352 := one at34351
theorem at34352 : job kept 34352 = true := by decide +kernel
theorem tested34352 : Done 34352 34353 := one at34352
theorem at34353 : job kept 34353 = true := by decide +kernel
theorem tested34353 : Done 34353 34354 := one at34353
theorem at34354p0 : part 34354 0 = true := by decide +kernel
theorem at34354p1 : part 34354 1 = true := by decide +kernel
theorem at34354p2 : part 34354 2 = true := by decide +kernel
theorem at34354p3 : part 34354 3 = true := by decide +kernel
theorem tested34354 : Done 34354 34355 := one (join at34354p0 at34354p1 at34354p2 at34354p3)
theorem at34355 : job kept 34355 = true := by decide +kernel
theorem tested34355 : Done 34355 34356 := one at34355
theorem at34356 : job kept 34356 = true := by decide +kernel
theorem tested34356 : Done 34356 34357 := one at34356
theorem at34357 : job kept 34357 = true := by decide +kernel
theorem tested34357 : Done 34357 34358 := one at34357
theorem at34358 : job kept 34358 = true := by decide +kernel
theorem tested34358 : Done 34358 34359 := one at34358
theorem at34359 : job kept 34359 = true := by decide +kernel
theorem tested34359 : Done 34359 34360 := one at34359
theorem at34360p0 : part 34360 0 = true := by decide +kernel
theorem at34360p1 : part 34360 1 = true := by decide +kernel
theorem at34360p2 : part 34360 2 = true := by decide +kernel
theorem at34360p3 : part 34360 3 = true := by decide +kernel
theorem tested34360 : Done 34360 34361 := one (join at34360p0 at34360p1 at34360p2 at34360p3)
theorem at34361 : job kept 34361 = true := by decide +kernel
theorem tested34361 : Done 34361 34362 := one at34361
theorem at34362 : job kept 34362 = true := by decide +kernel
theorem tested34362 : Done 34362 34363 := one at34362
theorem at34363 : job kept 34363 = true := by decide +kernel
theorem tested34363 : Done 34363 34364 := one at34363
theorem at34364 : job kept 34364 = true := by decide +kernel
theorem tested34364 : Done 34364 34365 := one at34364
theorem at34365 : job kept 34365 = true := by decide +kernel
theorem tested34365 : Done 34365 34366 := one at34365
theorem at34366p0 : part 34366 0 = true := by decide +kernel
theorem at34366p1 : part 34366 1 = true := by decide +kernel
theorem at34366p2 : part 34366 2 = true := by decide +kernel
theorem at34366p3 : part 34366 3 = true := by decide +kernel
theorem tested34366 : Done 34366 34367 := one (join at34366p0 at34366p1 at34366p2 at34366p3)
theorem at34367 : job kept 34367 = true := by decide +kernel
theorem tested34367 : Done 34367 34368 := one at34367
theorem at34368 : job kept 34368 = true := by decide +kernel
theorem tested34368 : Done 34368 34369 := one at34368
theorem at34369p0 : part 34369 0 = true := by decide +kernel
theorem at34369p1 : part 34369 1 = true := by decide +kernel
theorem at34369p2 : part 34369 2 = true := by decide +kernel
theorem at34369p3 : part 34369 3 = true := by decide +kernel
theorem tested34369 : Done 34369 34370 := one (join at34369p0 at34369p1 at34369p2 at34369p3)
theorem at34370 : job kept 34370 = true := by decide +kernel
theorem tested34370 : Done 34370 34371 := one at34370
theorem at34371 : job kept 34371 = true := by decide +kernel
theorem tested34371 : Done 34371 34372 := one at34371
theorem at34372p0 : part 34372 0 = true := by decide +kernel
theorem at34372p1 : part 34372 1 = true := by decide +kernel
theorem at34372p2 : part 34372 2 = true := by decide +kernel
theorem at34372p3 : part 34372 3 = true := by decide +kernel
theorem tested34372 : Done 34372 34373 := one (join at34372p0 at34372p1 at34372p2 at34372p3)
theorem at34373 : job kept 34373 = true := by decide +kernel
theorem tested34373 : Done 34373 34374 := one at34373
theorem at34374 : job kept 34374 = true := by decide +kernel
theorem tested34374 : Done 34374 34375 := one at34374
theorem at34375 : job kept 34375 = true := by decide +kernel
theorem tested34375 : Done 34375 34376 := one at34375
theorem at34376 : job kept 34376 = true := by decide +kernel
theorem tested34376 : Done 34376 34377 := one at34376
theorem at34377 : job kept 34377 = true := by decide +kernel
theorem tested34377 : Done 34377 34378 := one at34377
theorem at34378 : job kept 34378 = true := by decide +kernel
theorem tested34378 : Done 34378 34379 := one at34378
theorem at34379 : job kept 34379 = true := by decide +kernel
theorem tested34379 : Done 34379 34380 := one at34379
theorem at34380 : job kept 34380 = true := by decide +kernel
theorem tested34380 : Done 34380 34381 := one at34380
theorem at34381 : job kept 34381 = true := by decide +kernel
theorem tested34381 : Done 34381 34382 := one at34381
theorem at34382 : batch kept 34382 2 = true := by decide +kernel
theorem tested34382 : Done 34382 34384 := lane at34382
theorem at34384p0 : part 34384 0 = true := by decide +kernel
theorem at34384p1 : part 34384 1 = true := by decide +kernel
theorem at34384p2 : part 34384 2 = true := by decide +kernel
theorem at34384p3 : part 34384 3 = true := by decide +kernel
theorem tested34384 : Done 34384 34385 := one (join at34384p0 at34384p1 at34384p2 at34384p3)
theorem at34385 : job kept 34385 = true := by decide +kernel
theorem tested34385 : Done 34385 34386 := one at34385
theorem at34386p0 : part 34386 0 = true := by decide +kernel
theorem at34386p1 : part 34386 1 = true := by decide +kernel
theorem at34386p2 : part 34386 2 = true := by decide +kernel
theorem at34386p3 : part 34386 3 = true := by decide +kernel
theorem tested34386 : Done 34386 34387 := one (join at34386p0 at34386p1 at34386p2 at34386p3)
theorem at34387 : batch kept 34387 2 = true := by decide +kernel
theorem tested34387 : Done 34387 34389 := lane at34387
theorem at34389 : job kept 34389 = true := by decide +kernel
theorem tested34389 : Done 34389 34390 := one at34389
theorem at34390p0 : part 34390 0 = true := by decide +kernel
theorem at34390p1 : part 34390 1 = true := by decide +kernel
theorem at34390p2 : part 34390 2 = true := by decide +kernel
theorem at34390p3 : part 34390 3 = true := by decide +kernel
theorem tested34390 : Done 34390 34391 := one (join at34390p0 at34390p1 at34390p2 at34390p3)
theorem at34391 : job kept 34391 = true := by decide +kernel
theorem tested34391 : Done 34391 34392 := one at34391
theorem at34392 : job kept 34392 = true := by decide +kernel
theorem tested34392 : Done 34392 34393 := one at34392
theorem at34393p0 : part 34393 0 = true := by decide +kernel
theorem at34393p1 : part 34393 1 = true := by decide +kernel
theorem at34393p2 : part 34393 2 = true := by decide +kernel
theorem at34393p3 : part 34393 3 = true := by decide +kernel
theorem tested34393 : Done 34393 34394 := one (join at34393p0 at34393p1 at34393p2 at34393p3)
theorem at34394 : batch kept 34394 2 = true := by decide +kernel
theorem tested34394 : Done 34394 34396 := lane at34394
theorem at34396p0 : part 34396 0 = true := by decide +kernel
theorem at34396p1 : part 34396 1 = true := by decide +kernel
theorem at34396p2 : part 34396 2 = true := by decide +kernel
theorem at34396p3 : part 34396 3 = true := by decide +kernel
theorem tested34396 : Done 34396 34397 := one (join at34396p0 at34396p1 at34396p2 at34396p3)
theorem at34397 : batch kept 34397 2 = true := by decide +kernel
theorem tested34397 : Done 34397 34399 := lane at34397
theorem at34399 : job kept 34399 = true := by decide +kernel
theorem tested34399 : Done 34399 34400 := one at34399
theorem at34400 : job kept 34400 = true := by decide +kernel
theorem tested34400 : Done 34400 34401 := one at34400
theorem at34401p0 : part 34401 0 = true := by decide +kernel
theorem at34401p1 : part 34401 1 = true := by decide +kernel
theorem at34401p2 : part 34401 2 = true := by decide +kernel
theorem at34401p3 : part 34401 3 = true := by decide +kernel
theorem tested34401 : Done 34401 34402 := one (join at34401p0 at34401p1 at34401p2 at34401p3)
theorem at34402 : job kept 34402 = true := by decide +kernel
theorem tested34402 : Done 34402 34403 := one at34402
theorem at34403 : job kept 34403 = true := by decide +kernel
theorem tested34403 : Done 34403 34404 := one at34403
theorem at34404p0 : part 34404 0 = true := by decide +kernel
theorem at34404p1 : part 34404 1 = true := by decide +kernel
theorem at34404p2 : part 34404 2 = true := by decide +kernel
theorem at34404p3 : part 34404 3 = true := by decide +kernel
theorem tested34404 : Done 34404 34405 := one (join at34404p0 at34404p1 at34404p2 at34404p3)
theorem at34405 : job kept 34405 = true := by decide +kernel
theorem tested34405 : Done 34405 34406 := one at34405
theorem at34406 : job kept 34406 = true := by decide +kernel
theorem tested34406 : Done 34406 34407 := one at34406
theorem at34407 : job kept 34407 = true := by decide +kernel
theorem tested34407 : Done 34407 34408 := one at34407
theorem at34408 : job kept 34408 = true := by decide +kernel
theorem tested34408 : Done 34408 34409 := one at34408
theorem at34409 : job kept 34409 = true := by decide +kernel
theorem tested34409 : Done 34409 34410 := one at34409
theorem at34410 : job kept 34410 = true := by decide +kernel
theorem tested34410 : Done 34410 34411 := one at34410
theorem at34411 : job kept 34411 = true := by decide +kernel
theorem tested34411 : Done 34411 34412 := one at34411
theorem at34412 : batch kept 34412 2 = true := by decide +kernel
theorem tested34412 : Done 34412 34414 := lane at34412
theorem at34414p0 : part 34414 0 = true := by decide +kernel
theorem at34414p1 : part 34414 1 = true := by decide +kernel
theorem at34414p2 : part 34414 2 = true := by decide +kernel
theorem at34414p3 : part 34414 3 = true := by decide +kernel
theorem tested34414 : Done 34414 34415 := one (join at34414p0 at34414p1 at34414p2 at34414p3)
theorem at34415 : job kept 34415 = true := by decide +kernel
theorem tested34415 : Done 34415 34416 := one at34415
theorem at34416 : job kept 34416 = true := by decide +kernel
theorem tested34416 : Done 34416 34417 := one at34416
theorem at34417p0 : part 34417 0 = true := by decide +kernel
theorem at34417p1 : part 34417 1 = true := by decide +kernel
theorem at34417p2 : part 34417 2 = true := by decide +kernel
theorem at34417p3 : part 34417 3 = true := by decide +kernel
theorem tested34417 : Done 34417 34418 := one (join at34417p0 at34417p1 at34417p2 at34417p3)
theorem at34418 : batch kept 34418 2 = true := by decide +kernel
theorem tested34418 : Done 34418 34420 := lane at34418
theorem at34420p0 : part 34420 0 = true := by decide +kernel
theorem at34420p1 : part 34420 1 = true := by decide +kernel
theorem at34420p2 : part 34420 2 = true := by decide +kernel
theorem at34420p3 : part 34420 3 = true := by decide +kernel
theorem tested34420 : Done 34420 34421 := one (join at34420p0 at34420p1 at34420p2 at34420p3)
theorem at34421 : job kept 34421 = true := by decide +kernel
theorem tested34421 : Done 34421 34422 := one at34421
theorem at34422 : job kept 34422 = true := by decide +kernel
theorem tested34422 : Done 34422 34423 := one at34422
theorem at34423 : job kept 34423 = true := by decide +kernel
theorem tested34423 : Done 34423 34424 := one at34423
theorem at34424 : job kept 34424 = true := by decide +kernel
theorem tested34424 : Done 34424 34425 := one at34424
theorem at34425p0 : part 34425 0 = true := by decide +kernel
theorem at34425p1 : part 34425 1 = true := by decide +kernel
theorem at34425p2 : part 34425 2 = true := by decide +kernel
theorem at34425p3 : part 34425 3 = true := by decide +kernel
theorem tested34425 : Done 34425 34426 := one (join at34425p0 at34425p1 at34425p2 at34425p3)
theorem at34426p0 : part 34426 0 = true := by decide +kernel
theorem at34426p1 : part 34426 1 = true := by decide +kernel
theorem at34426p2 : part 34426 2 = true := by decide +kernel
theorem at34426p3 : part 34426 3 = true := by decide +kernel
theorem tested34426 : Done 34426 34427 := one (join at34426p0 at34426p1 at34426p2 at34426p3)
theorem at34427 : job kept 34427 = true := by decide +kernel
theorem tested34427 : Done 34427 34428 := one at34427
theorem at34428 : job kept 34428 = true := by decide +kernel
theorem tested34428 : Done 34428 34429 := one at34428
theorem at34429 : job kept 34429 = true := by decide +kernel
theorem tested34429 : Done 34429 34430 := one at34429
theorem at34430 : job kept 34430 = true := by decide +kernel
theorem tested34430 : Done 34430 34431 := one at34430
theorem at34431 : job kept 34431 = true := by decide +kernel
theorem tested34431 : Done 34431 34432 := one at34431
theorem at34432p0 : part 34432 0 = true := by decide +kernel
theorem at34432p1 : part 34432 1 = true := by decide +kernel
theorem at34432p2 : part 34432 2 = true := by decide +kernel
theorem at34432p3 : part 34432 3 = true := by decide +kernel
theorem tested34432 : Done 34432 34433 := one (join at34432p0 at34432p1 at34432p2 at34432p3)
theorem at34433 : job kept 34433 = true := by decide +kernel
theorem tested34433 : Done 34433 34434 := one at34433
theorem at34434 : job kept 34434 = true := by decide +kernel
theorem tested34434 : Done 34434 34435 := one at34434
theorem at34435 : job kept 34435 = true := by decide +kernel
theorem tested34435 : Done 34435 34436 := one at34435
theorem at34436 : batch kept 34436 2 = true := by decide +kernel
theorem tested34436 : Done 34436 34438 := lane at34436
theorem at34438 : job kept 34438 = true := by decide +kernel
theorem tested34438 : Done 34438 34439 := one at34438
theorem at34439 : job kept 34439 = true := by decide +kernel
theorem tested34439 : Done 34439 34440 := one at34439
theorem at34440 : job kept 34440 = true := by decide +kernel
theorem tested34440 : Done 34440 34441 := one at34440
theorem at34441p0 : part 34441 0 = true := by decide +kernel
theorem at34441p1 : part 34441 1 = true := by decide +kernel
theorem at34441p2 : part 34441 2 = true := by decide +kernel
theorem at34441p3 : part 34441 3 = true := by decide +kernel
theorem tested34441 : Done 34441 34442 := one (join at34441p0 at34441p1 at34441p2 at34441p3)
theorem at34442 : batch kept 34442 2 = true := by decide +kernel
theorem tested34442 : Done 34442 34444 := lane at34442
theorem at34444p0 : part 34444 0 = true := by decide +kernel
theorem at34444p1 : part 34444 1 = true := by decide +kernel
theorem at34444p2 : part 34444 2 = true := by decide +kernel
theorem at34444p3 : part 34444 3 = true := by decide +kernel
theorem tested34444 : Done 34444 34445 := one (join at34444p0 at34444p1 at34444p2 at34444p3)
theorem at34445 : job kept 34445 = true := by decide +kernel
theorem tested34445 : Done 34445 34446 := one at34445
theorem at34446 : job kept 34446 = true := by decide +kernel
theorem tested34446 : Done 34446 34447 := one at34446
theorem at34447 : job kept 34447 = true := by decide +kernel
theorem tested34447 : Done 34447 34448 := one at34447
theorem at34448 : job kept 34448 = true := by decide +kernel
theorem tested34448 : Done 34448 34449 := one at34448
theorem at34449p0 : part 34449 0 = true := by decide +kernel
theorem at34449p1 : part 34449 1 = true := by decide +kernel
theorem at34449p2 : part 34449 2 = true := by decide +kernel
theorem at34449p3 : part 34449 3 = true := by decide +kernel
theorem tested34449 : Done 34449 34450 := one (join at34449p0 at34449p1 at34449p2 at34449p3)
theorem at34450 : job kept 34450 = true := by decide +kernel
theorem tested34450 : Done 34450 34451 := one at34450
theorem at34451 : job kept 34451 = true := by decide +kernel
theorem tested34451 : Done 34451 34452 := one at34451
theorem at34452 : job kept 34452 = true := by decide +kernel
theorem tested34452 : Done 34452 34453 := one at34452
theorem at34453 : job kept 34453 = true := by decide +kernel
theorem tested34453 : Done 34453 34454 := one at34453
theorem at34454 : job kept 34454 = true := by decide +kernel
theorem tested34454 : Done 34454 34455 := one at34454
theorem at34455 : job kept 34455 = true := by decide +kernel
theorem tested34455 : Done 34455 34456 := one at34455
theorem at34456p0 : part 34456 0 = true := by decide +kernel
theorem at34456p1 : part 34456 1 = true := by decide +kernel
theorem at34456p2 : part 34456 2 = true := by decide +kernel
theorem at34456p3 : part 34456 3 = true := by decide +kernel
theorem tested34456 : Done 34456 34457 := one (join at34456p0 at34456p1 at34456p2 at34456p3)
theorem at34457 : job kept 34457 = true := by decide +kernel
theorem tested34457 : Done 34457 34458 := one at34457
theorem at34458 : job kept 34458 = true := by decide +kernel
theorem tested34458 : Done 34458 34459 := one at34458
theorem at34459 : job kept 34459 = true := by decide +kernel
theorem tested34459 : Done 34459 34460 := one at34459
theorem at34460 : job kept 34460 = true := by decide +kernel
theorem tested34460 : Done 34460 34461 := one at34460
theorem at34461 : job kept 34461 = true := by decide +kernel
theorem tested34461 : Done 34461 34462 := one at34461
theorem at34462 : job kept 34462 = true := by decide +kernel
theorem tested34462 : Done 34462 34463 := one at34462

theorem page34278 : Done 34278 34463 :=
  (pair (pair (pair (pair (pair (pair (pair tested34278 tested34279) (pair tested34280 (pair tested34281 tested34282))) (pair (pair tested34283 tested34284) (pair tested34285 (pair tested34286 tested34288)))) (pair (pair (pair tested34289 tested34290) (pair tested34291 (pair tested34292 tested34294))) (pair (pair tested34295 (pair tested34296 tested34297)) (pair tested34298 (pair tested34299 tested34300))))) (pair (pair (pair (pair tested34301 tested34302) (pair tested34303 (pair tested34304 tested34305))) (pair (pair tested34306 (pair tested34307 tested34308)) (pair tested34309 (pair tested34310 tested34312)))) (pair (pair (pair tested34313 tested34314) (pair tested34315 (pair tested34316 tested34317))) (pair (pair tested34318 (pair tested34319 tested34320)) (pair tested34321 (pair tested34322 tested34324)))))) (pair (pair (pair (pair (pair tested34325 tested34326) (pair tested34327 (pair tested34328 tested34329))) (pair (pair tested34330 tested34331) (pair tested34332 (pair tested34333 tested34334)))) (pair (pair (pair tested34335 tested34336) (pair tested34337 (pair tested34338 tested34339))) (pair (pair tested34340 (pair tested34341 tested34342)) (pair tested34343 (pair tested34344 tested34345))))) (pair (pair (pair (pair tested34346 tested34348) (pair tested34349 (pair tested34350 tested34351))) (pair (pair tested34352 (pair tested34353 tested34354)) (pair tested34355 (pair tested34356 tested34357)))) (pair (pair (pair tested34358 tested34359) (pair tested34360 (pair tested34361 tested34362))) (pair (pair tested34363 (pair tested34364 tested34365)) (pair tested34366 (pair tested34367 tested34368))))))) (pair (pair (pair (pair (pair (pair tested34369 tested34370) (pair tested34371 (pair tested34372 tested34373))) (pair (pair tested34374 tested34375) (pair tested34376 (pair tested34377 tested34378)))) (pair (pair (pair tested34379 tested34380) (pair tested34381 (pair tested34382 tested34384))) (pair (pair tested34385 (pair tested34386 tested34387)) (pair tested34389 (pair tested34390 tested34391))))) (pair (pair (pair (pair tested34392 tested34393) (pair tested34394 (pair tested34396 tested34397))) (pair (pair tested34399 (pair tested34400 tested34401)) (pair tested34402 (pair tested34403 tested34404)))) (pair (pair (pair tested34405 tested34406) (pair tested34407 (pair tested34408 tested34409))) (pair (pair tested34410 (pair tested34411 tested34412)) (pair tested34414 (pair tested34415 tested34416)))))) (pair (pair (pair (pair (pair tested34417 tested34418) (pair tested34420 (pair tested34421 tested34422))) (pair (pair tested34423 tested34424) (pair tested34425 (pair tested34426 tested34427)))) (pair (pair (pair tested34428 tested34429) (pair tested34430 (pair tested34431 tested34432))) (pair (pair tested34433 (pair tested34434 tested34435)) (pair tested34436 (pair tested34438 tested34439))))) (pair (pair (pair (pair tested34440 tested34441) (pair tested34442 (pair tested34444 tested34445))) (pair (pair tested34446 (pair tested34447 tested34448)) (pair tested34449 (pair tested34450 tested34451)))) (pair (pair (pair tested34452 tested34453) (pair tested34454 (pair tested34455 tested34456))) (pair (pair tested34457 (pair tested34458 tested34459)) (pair tested34460 (pair tested34461 tested34462))))))))

end A366724.Junco
#print axioms A366724.Junco.page34278
