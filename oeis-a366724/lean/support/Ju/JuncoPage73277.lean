import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at73277 : batch kept 73277 2 = true := by decide +kernel
theorem tested73277 : Done 73277 73279 := lane at73277
theorem at73279 : batch kept 73279 2 = true := by decide +kernel
theorem tested73279 : Done 73279 73281 := lane at73279
theorem at73281 : job kept 73281 = true := by decide +kernel
theorem tested73281 : Done 73281 73282 := one at73281
theorem at73282 : job kept 73282 = true := by decide +kernel
theorem tested73282 : Done 73282 73283 := one at73282
theorem at73283 : job kept 73283 = true := by decide +kernel
theorem tested73283 : Done 73283 73284 := one at73283
theorem at73284p0 : part 73284 0 = true := by decide +kernel
theorem at73284p1 : part 73284 1 = true := by decide +kernel
theorem at73284p2 : part 73284 2 = true := by decide +kernel
theorem at73284p3 : part 73284 3 = true := by decide +kernel
theorem tested73284 : Done 73284 73285 := one (join at73284p0 at73284p1 at73284p2 at73284p3)
theorem at73285 : batch kept 73285 2 = true := by decide +kernel
theorem tested73285 : Done 73285 73287 := lane at73285
theorem at73287 : job kept 73287 = true := by decide +kernel
theorem tested73287 : Done 73287 73288 := one at73287
theorem at73288 : job kept 73288 = true := by decide +kernel
theorem tested73288 : Done 73288 73289 := one at73288
theorem at73289 : job kept 73289 = true := by decide +kernel
theorem tested73289 : Done 73289 73290 := one at73289
theorem at73290 : job kept 73290 = true := by decide +kernel
theorem tested73290 : Done 73290 73291 := one at73290
theorem at73291 : job kept 73291 = true := by decide +kernel
theorem tested73291 : Done 73291 73292 := one at73291
theorem at73292 : batch kept 73292 2 = true := by decide +kernel
theorem tested73292 : Done 73292 73294 := lane at73292
theorem at73294 : job kept 73294 = true := by decide +kernel
theorem tested73294 : Done 73294 73295 := one at73294
theorem at73295 : job kept 73295 = true := by decide +kernel
theorem tested73295 : Done 73295 73296 := one at73295
theorem at73296 : job kept 73296 = true := by decide +kernel
theorem tested73296 : Done 73296 73297 := one at73296
theorem at73297 : job kept 73297 = true := by decide +kernel
theorem tested73297 : Done 73297 73298 := one at73297
theorem at73298 : batch kept 73298 2 = true := by decide +kernel
theorem tested73298 : Done 73298 73300 := lane at73298
theorem at73300 : job kept 73300 = true := by decide +kernel
theorem tested73300 : Done 73300 73301 := one at73300
theorem at73301 : batch kept 73301 2 = true := by decide +kernel
theorem tested73301 : Done 73301 73303 := lane at73301
theorem at73303 : batch kept 73303 2 = true := by decide +kernel
theorem tested73303 : Done 73303 73305 := lane at73303
theorem at73305 : job kept 73305 = true := by decide +kernel
theorem tested73305 : Done 73305 73306 := one at73305
theorem at73306 : job kept 73306 = true := by decide +kernel
theorem tested73306 : Done 73306 73307 := one at73306
theorem at73307 : batch kept 73307 2 = true := by decide +kernel
theorem tested73307 : Done 73307 73309 := lane at73307
theorem at73309 : batch kept 73309 2 = true := by decide +kernel
theorem tested73309 : Done 73309 73311 := lane at73309
theorem at73311 : job kept 73311 = true := by decide +kernel
theorem tested73311 : Done 73311 73312 := one at73311
theorem at73312 : job kept 73312 = true := by decide +kernel
theorem tested73312 : Done 73312 73313 := one at73312
theorem at73313 : batch kept 73313 2 = true := by decide +kernel
theorem tested73313 : Done 73313 73315 := lane at73313
theorem at73315 : batch kept 73315 2 = true := by decide +kernel
theorem tested73315 : Done 73315 73317 := lane at73315
theorem at73317 : batch kept 73317 2 = true := by decide +kernel
theorem tested73317 : Done 73317 73319 := lane at73317
theorem at73319 : job kept 73319 = true := by decide +kernel
theorem tested73319 : Done 73319 73320 := one at73319
theorem at73320 : job kept 73320 = true := by decide +kernel
theorem tested73320 : Done 73320 73321 := one at73320
theorem at73321p0 : part 73321 0 = true := by decide +kernel
theorem at73321p1 : part 73321 1 = true := by decide +kernel
theorem at73321p2 : part 73321 2 = true := by decide +kernel
theorem at73321p3 : part 73321 3 = true := by decide +kernel
theorem tested73321 : Done 73321 73322 := one (join at73321p0 at73321p1 at73321p2 at73321p3)
theorem at73322 : batch kept 73322 2 = true := by decide +kernel
theorem tested73322 : Done 73322 73324 := lane at73322
theorem at73324p0 : part 73324 0 = true := by decide +kernel
theorem at73324p1 : part 73324 1 = true := by decide +kernel
theorem at73324p2 : part 73324 2 = true := by decide +kernel
theorem at73324p3 : part 73324 3 = true := by decide +kernel
theorem tested73324 : Done 73324 73325 := one (join at73324p0 at73324p1 at73324p2 at73324p3)
theorem at73325 : job kept 73325 = true := by decide +kernel
theorem tested73325 : Done 73325 73326 := one at73325
theorem at73326 : job kept 73326 = true := by decide +kernel
theorem tested73326 : Done 73326 73327 := one at73326
theorem at73327 : batch kept 73327 2 = true := by decide +kernel
theorem tested73327 : Done 73327 73329 := lane at73327
theorem at73329 : job kept 73329 = true := by decide +kernel
theorem tested73329 : Done 73329 73330 := one at73329
theorem at73330 : job kept 73330 = true := by decide +kernel
theorem tested73330 : Done 73330 73331 := one at73330
theorem at73331 : batch kept 73331 2 = true := by decide +kernel
theorem tested73331 : Done 73331 73333 := lane at73331
theorem at73333 : batch kept 73333 2 = true := by decide +kernel
theorem tested73333 : Done 73333 73335 := lane at73333
theorem at73335 : job kept 73335 = true := by decide +kernel
theorem tested73335 : Done 73335 73336 := one at73335
theorem at73336 : job kept 73336 = true := by decide +kernel
theorem tested73336 : Done 73336 73337 := one at73336
theorem at73337 : batch kept 73337 2 = true := by decide +kernel
theorem tested73337 : Done 73337 73339 := lane at73337
theorem at73339 : batch kept 73339 2 = true := by decide +kernel
theorem tested73339 : Done 73339 73341 := lane at73339
theorem at73341 : job kept 73341 = true := by decide +kernel
theorem tested73341 : Done 73341 73342 := one at73341
theorem at73342 : batch kept 73342 2 = true := by decide +kernel
theorem tested73342 : Done 73342 73344 := lane at73342
theorem at73344 : job kept 73344 = true := by decide +kernel
theorem tested73344 : Done 73344 73345 := one at73344
theorem at73345p0 : part 73345 0 = true := by decide +kernel
theorem at73345p1 : part 73345 1 = true := by decide +kernel
theorem at73345p2 : part 73345 2 = true := by decide +kernel
theorem at73345p3 : part 73345 3 = true := by decide +kernel
theorem tested73345 : Done 73345 73346 := one (join at73345p0 at73345p1 at73345p2 at73345p3)
theorem at73346 : batch kept 73346 2 = true := by decide +kernel
theorem tested73346 : Done 73346 73348 := lane at73346
theorem at73348 : job kept 73348 = true := by decide +kernel
theorem tested73348 : Done 73348 73349 := one at73348
theorem at73349 : batch kept 73349 2 = true := by decide +kernel
theorem tested73349 : Done 73349 73351 := lane at73349
theorem at73351 : batch kept 73351 2 = true := by decide +kernel
theorem tested73351 : Done 73351 73353 := lane at73351
theorem at73353 : job kept 73353 = true := by decide +kernel
theorem tested73353 : Done 73353 73354 := one at73353
theorem at73354 : job kept 73354 = true := by decide +kernel
theorem tested73354 : Done 73354 73355 := one at73354
theorem at73355 : job kept 73355 = true := by decide +kernel
theorem tested73355 : Done 73355 73356 := one at73355
theorem at73356 : job kept 73356 = true := by decide +kernel
theorem tested73356 : Done 73356 73357 := one at73356
theorem at73357 : batch kept 73357 3 = true := by decide +kernel
theorem tested73357 : Done 73357 73360 := lane at73357
theorem at73360 : job kept 73360 = true := by decide +kernel
theorem tested73360 : Done 73360 73361 := one at73360
theorem at73361 : job kept 73361 = true := by decide +kernel
theorem tested73361 : Done 73361 73362 := one at73361
theorem at73362 : batch kept 73362 2 = true := by decide +kernel
theorem tested73362 : Done 73362 73364 := lane at73362
theorem at73364 : batch kept 73364 2 = true := by decide +kernel
theorem tested73364 : Done 73364 73366 := lane at73364
theorem at73366 : job kept 73366 = true := by decide +kernel
theorem tested73366 : Done 73366 73367 := one at73366
theorem at73367 : batch kept 73367 2 = true := by decide +kernel
theorem tested73367 : Done 73367 73369 := lane at73367
theorem at73369p0 : part 73369 0 = true := by decide +kernel
theorem at73369p1 : part 73369 1 = true := by decide +kernel
theorem at73369p2 : part 73369 2 = true := by decide +kernel
theorem at73369p3 : part 73369 3 = true := by decide +kernel
theorem tested73369 : Done 73369 73370 := one (join at73369p0 at73369p1 at73369p2 at73369p3)
theorem at73370 : batch kept 73370 2 = true := by decide +kernel
theorem tested73370 : Done 73370 73372 := lane at73370
theorem at73372 : batch kept 73372 2 = true := by decide +kernel
theorem tested73372 : Done 73372 73374 := lane at73372
theorem at73374 : job kept 73374 = true := by decide +kernel
theorem tested73374 : Done 73374 73375 := one at73374
theorem at73375 : job kept 73375 = true := by decide +kernel
theorem tested73375 : Done 73375 73376 := one at73375
theorem at73376 : job kept 73376 = true := by decide +kernel
theorem tested73376 : Done 73376 73377 := one at73376
theorem at73377 : job kept 73377 = true := by decide +kernel
theorem tested73377 : Done 73377 73378 := one at73377
theorem at73378 : batch kept 73378 2 = true := by decide +kernel
theorem tested73378 : Done 73378 73380 := lane at73378
theorem at73380 : job kept 73380 = true := by decide +kernel
theorem tested73380 : Done 73380 73381 := one at73380
theorem at73381 : batch kept 73381 2 = true := by decide +kernel
theorem tested73381 : Done 73381 73383 := lane at73381
theorem at73383 : job kept 73383 = true := by decide +kernel
theorem tested73383 : Done 73383 73384 := one at73383
theorem at73384 : job kept 73384 = true := by decide +kernel
theorem tested73384 : Done 73384 73385 := one at73384
theorem at73385 : batch kept 73385 2 = true := by decide +kernel
theorem tested73385 : Done 73385 73387 := lane at73385
theorem at73387 : batch kept 73387 2 = true := by decide +kernel
theorem tested73387 : Done 73387 73389 := lane at73387
theorem at73389 : job kept 73389 = true := by decide +kernel
theorem tested73389 : Done 73389 73390 := one at73389
theorem at73390 : job kept 73390 = true := by decide +kernel
theorem tested73390 : Done 73390 73391 := one at73390
theorem at73391 : batch kept 73391 2 = true := by decide +kernel
theorem tested73391 : Done 73391 73393 := lane at73391
theorem at73393 : job kept 73393 = true := by decide +kernel
theorem tested73393 : Done 73393 73394 := one at73393
theorem at73394 : batch kept 73394 2 = true := by decide +kernel
theorem tested73394 : Done 73394 73396 := lane at73394
theorem at73396p0 : part 73396 0 = true := by decide +kernel
theorem at73396p1 : part 73396 1 = true := by decide +kernel
theorem at73396p2 : part 73396 2 = true := by decide +kernel
theorem at73396p3 : part 73396 3 = true := by decide +kernel
theorem tested73396 : Done 73396 73397 := one (join at73396p0 at73396p1 at73396p2 at73396p3)
theorem at73397 : batch kept 73397 3 = true := by decide +kernel
theorem tested73397 : Done 73397 73400 := lane at73397
theorem at73400 : job kept 73400 = true := by decide +kernel
theorem tested73400 : Done 73400 73401 := one at73400
theorem at73401p0 : part 73401 0 = true := by decide +kernel
theorem at73401p1 : part 73401 1 = true := by decide +kernel
theorem at73401p2 : part 73401 2 = true := by decide +kernel
theorem at73401p3 : part 73401 3 = true := by decide +kernel
theorem tested73401 : Done 73401 73402 := one (join at73401p0 at73401p1 at73401p2 at73401p3)
theorem at73402 : batch kept 73402 2 = true := by decide +kernel
theorem tested73402 : Done 73402 73404 := lane at73402
theorem at73404 : job kept 73404 = true := by decide +kernel
theorem tested73404 : Done 73404 73405 := one at73404
theorem at73405 : batch kept 73405 3 = true := by decide +kernel
theorem tested73405 : Done 73405 73408 := lane at73405
theorem at73408 : job kept 73408 = true := by decide +kernel
theorem tested73408 : Done 73408 73409 := one at73408
theorem at73409 : job kept 73409 = true := by decide +kernel
theorem tested73409 : Done 73409 73410 := one at73409
theorem at73410 : job kept 73410 = true := by decide +kernel
theorem tested73410 : Done 73410 73411 := one at73410
theorem at73411 : job kept 73411 = true := by decide +kernel
theorem tested73411 : Done 73411 73412 := one at73411
theorem at73412 : batch kept 73412 2 = true := by decide +kernel
theorem tested73412 : Done 73412 73414 := lane at73412
theorem at73414 : job kept 73414 = true := by decide +kernel
theorem tested73414 : Done 73414 73415 := one at73414
theorem at73415 : job kept 73415 = true := by decide +kernel
theorem tested73415 : Done 73415 73416 := one at73415
theorem at73416 : job kept 73416 = true := by decide +kernel
theorem tested73416 : Done 73416 73417 := one at73416
theorem at73417p0 : part 73417 0 = true := by decide +kernel
theorem at73417p1 : part 73417 1 = true := by decide +kernel
theorem at73417p2 : part 73417 2 = true := by decide +kernel
theorem at73417p3 : part 73417 3 = true := by decide +kernel
theorem tested73417 : Done 73417 73418 := one (join at73417p0 at73417p1 at73417p2 at73417p3)
theorem at73418 : batch kept 73418 2 = true := by decide +kernel
theorem tested73418 : Done 73418 73420 := lane at73418
theorem at73420 : job kept 73420 = true := by decide +kernel
theorem tested73420 : Done 73420 73421 := one at73420
theorem at73421 : batch kept 73421 3 = true := by decide +kernel
theorem tested73421 : Done 73421 73424 := lane at73421
theorem at73424 : job kept 73424 = true := by decide +kernel
theorem tested73424 : Done 73424 73425 := one at73424
theorem at73425 : job kept 73425 = true := by decide +kernel
theorem tested73425 : Done 73425 73426 := one at73425
theorem at73426 : job kept 73426 = true := by decide +kernel
theorem tested73426 : Done 73426 73427 := one at73426
theorem at73427 : batch kept 73427 2 = true := by decide +kernel
theorem tested73427 : Done 73427 73429 := lane at73427
theorem at73429 : job kept 73429 = true := by decide +kernel
theorem tested73429 : Done 73429 73430 := one at73429
theorem at73430 : batch kept 73430 2 = true := by decide +kernel
theorem tested73430 : Done 73430 73432 := lane at73430
theorem at73432 : job kept 73432 = true := by decide +kernel
theorem tested73432 : Done 73432 73433 := one at73432
theorem at73433 : batch kept 73433 2 = true := by decide +kernel
theorem tested73433 : Done 73433 73435 := lane at73433
theorem at73435 : batch kept 73435 2 = true := by decide +kernel
theorem tested73435 : Done 73435 73437 := lane at73435
theorem at73437 : job kept 73437 = true := by decide +kernel
theorem tested73437 : Done 73437 73438 := one at73437
theorem at73438 : job kept 73438 = true := by decide +kernel
theorem tested73438 : Done 73438 73439 := one at73438
theorem at73439 : batch kept 73439 2 = true := by decide +kernel
theorem tested73439 : Done 73439 73441 := lane at73439
theorem at73441p0 : part 73441 0 = true := by decide +kernel
theorem at73441p1 : part 73441 1 = true := by decide +kernel
theorem at73441p2 : part 73441 2 = true := by decide +kernel
theorem at73441p3 : part 73441 3 = true := by decide +kernel
theorem tested73441 : Done 73441 73442 := one (join at73441p0 at73441p1 at73441p2 at73441p3)
theorem at73442 : batch kept 73442 2 = true := by decide +kernel
theorem tested73442 : Done 73442 73444 := lane at73442
theorem at73444p0 : part 73444 0 = true := by decide +kernel
theorem at73444p1 : part 73444 1 = true := by decide +kernel
theorem at73444p2 : part 73444 2 = true := by decide +kernel
theorem at73444p3 : part 73444 3 = true := by decide +kernel
theorem tested73444 : Done 73444 73445 := one (join at73444p0 at73444p1 at73444p2 at73444p3)
theorem at73445 : job kept 73445 = true := by decide +kernel
theorem tested73445 : Done 73445 73446 := one at73445
theorem at73446 : job kept 73446 = true := by decide +kernel
theorem tested73446 : Done 73446 73447 := one at73446
theorem at73447 : batch kept 73447 2 = true := by decide +kernel
theorem tested73447 : Done 73447 73449 := lane at73447
theorem at73449 : job kept 73449 = true := by decide +kernel
theorem tested73449 : Done 73449 73450 := one at73449
theorem at73450 : job kept 73450 = true := by decide +kernel
theorem tested73450 : Done 73450 73451 := one at73450
theorem at73451 : batch kept 73451 2 = true := by decide +kernel
theorem tested73451 : Done 73451 73453 := lane at73451
theorem at73453 : batch kept 73453 2 = true := by decide +kernel
theorem tested73453 : Done 73453 73455 := lane at73453
theorem at73455 : job kept 73455 = true := by decide +kernel
theorem tested73455 : Done 73455 73456 := one at73455
theorem at73456 : job kept 73456 = true := by decide +kernel
theorem tested73456 : Done 73456 73457 := one at73456
theorem at73457 : batch kept 73457 2 = true := by decide +kernel
theorem tested73457 : Done 73457 73459 := lane at73457
theorem at73459 : job kept 73459 = true := by decide +kernel
theorem tested73459 : Done 73459 73460 := one at73459
theorem at73460 : batch kept 73460 2 = true := by decide +kernel
theorem tested73460 : Done 73460 73462 := lane at73460
theorem at73462 : batch kept 73462 2 = true := by decide +kernel
theorem tested73462 : Done 73462 73464 := lane at73462
theorem at73464 : job kept 73464 = true := by decide +kernel
theorem tested73464 : Done 73464 73465 := one at73464
theorem at73465 : job kept 73465 = true := by decide +kernel
theorem tested73465 : Done 73465 73466 := one at73465
theorem at73466 : batch kept 73466 2 = true := by decide +kernel
theorem tested73466 : Done 73466 73468 := lane at73466
theorem at73468 : job kept 73468 = true := by decide +kernel
theorem tested73468 : Done 73468 73469 := one at73468
theorem at73469 : batch kept 73469 2 = true := by decide +kernel
theorem tested73469 : Done 73469 73471 := lane at73469
theorem at73471 : job kept 73471 = true := by decide +kernel
theorem tested73471 : Done 73471 73472 := one at73471
theorem at73472 : job kept 73472 = true := by decide +kernel
theorem tested73472 : Done 73472 73473 := one at73472
theorem at73473 : job kept 73473 = true := by decide +kernel
theorem tested73473 : Done 73473 73474 := one at73473
theorem at73474 : job kept 73474 = true := by decide +kernel
theorem tested73474 : Done 73474 73475 := one at73474
theorem at73475 : job kept 73475 = true := by decide +kernel
theorem tested73475 : Done 73475 73476 := one at73475
theorem at73476 : job kept 73476 = true := by decide +kernel
theorem tested73476 : Done 73476 73477 := one at73476
theorem at73477 : batch kept 73477 3 = true := by decide +kernel
theorem tested73477 : Done 73477 73480 := lane at73477
theorem at73480p0 : part 73480 0 = true := by decide +kernel
theorem at73480p1 : part 73480 1 = true := by decide +kernel
theorem at73480p2 : part 73480 2 = true := by decide +kernel
theorem at73480p3 : part 73480 3 = true := by decide +kernel
theorem tested73480 : Done 73480 73481 := one (join at73480p0 at73480p1 at73480p2 at73480p3)
theorem at73481 : job kept 73481 = true := by decide +kernel
theorem tested73481 : Done 73481 73482 := one at73481
theorem at73482 : batch kept 73482 2 = true := by decide +kernel
theorem tested73482 : Done 73482 73484 := lane at73482
theorem at73484 : batch kept 73484 2 = true := by decide +kernel
theorem tested73484 : Done 73484 73486 := lane at73484
theorem at73486 : job kept 73486 = true := by decide +kernel
theorem tested73486 : Done 73486 73487 := one at73486
theorem at73487 : batch kept 73487 2 = true := by decide +kernel
theorem tested73487 : Done 73487 73489 := lane at73487
theorem at73489p0 : part 73489 0 = true := by decide +kernel
theorem at73489p1 : part 73489 1 = true := by decide +kernel
theorem at73489p2 : part 73489 2 = true := by decide +kernel
theorem at73489p3 : part 73489 3 = true := by decide +kernel
theorem tested73489 : Done 73489 73490 := one (join at73489p0 at73489p1 at73489p2 at73489p3)
theorem at73490 : batch kept 73490 2 = true := by decide +kernel
theorem tested73490 : Done 73490 73492 := lane at73490
theorem at73492 : job kept 73492 = true := by decide +kernel
theorem tested73492 : Done 73492 73493 := one at73492
theorem at73493 : job kept 73493 = true := by decide +kernel
theorem tested73493 : Done 73493 73494 := one at73493
theorem at73494 : job kept 73494 = true := by decide +kernel
theorem tested73494 : Done 73494 73495 := one at73494
theorem at73495 : job kept 73495 = true := by decide +kernel
theorem tested73495 : Done 73495 73496 := one at73495
theorem at73496 : batch kept 73496 2 = true := by decide +kernel
theorem tested73496 : Done 73496 73498 := lane at73496
theorem at73498 : batch kept 73498 2 = true := by decide +kernel
theorem tested73498 : Done 73498 73500 := lane at73498
theorem at73500 : job kept 73500 = true := by decide +kernel
theorem tested73500 : Done 73500 73501 := one at73500
theorem at73501 : job kept 73501 = true := by decide +kernel
theorem tested73501 : Done 73501 73502 := one at73501
theorem at73502 : batch kept 73502 2 = true := by decide +kernel
theorem tested73502 : Done 73502 73504 := lane at73502
theorem at73504 : job kept 73504 = true := by decide +kernel
theorem tested73504 : Done 73504 73505 := one at73504
theorem at73505 : job kept 73505 = true := by decide +kernel
theorem tested73505 : Done 73505 73506 := one at73505
theorem at73506 : job kept 73506 = true := by decide +kernel
theorem tested73506 : Done 73506 73507 := one at73506
theorem at73507 : batch kept 73507 2 = true := by decide +kernel
theorem tested73507 : Done 73507 73509 := lane at73507
theorem at73509 : job kept 73509 = true := by decide +kernel
theorem tested73509 : Done 73509 73510 := one at73509
theorem at73510 : job kept 73510 = true := by decide +kernel
theorem tested73510 : Done 73510 73511 := one at73510
theorem at73511 : batch kept 73511 2 = true := by decide +kernel
theorem tested73511 : Done 73511 73513 := lane at73511
theorem at73513p0 : part 73513 0 = true := by decide +kernel
theorem at73513p1 : part 73513 1 = true := by decide +kernel
theorem at73513p2 : part 73513 2 = true := by decide +kernel
theorem at73513p3 : part 73513 3 = true := by decide +kernel
theorem tested73513 : Done 73513 73514 := one (join at73513p0 at73513p1 at73513p2 at73513p3)
theorem at73514 : batch kept 73514 2 = true := by decide +kernel
theorem tested73514 : Done 73514 73516 := lane at73514
theorem at73516p0 : part 73516 0 = true := by decide +kernel
theorem at73516p1 : part 73516 1 = true := by decide +kernel
theorem at73516p2 : part 73516 2 = true := by decide +kernel
theorem at73516p3 : part 73516 3 = true := by decide +kernel
theorem tested73516 : Done 73516 73517 := one (join at73516p0 at73516p1 at73516p2 at73516p3)
theorem at73517 : batch kept 73517 2 = true := by decide +kernel
theorem tested73517 : Done 73517 73519 := lane at73517
theorem at73519 : batch kept 73519 2 = true := by decide +kernel
theorem tested73519 : Done 73519 73521 := lane at73519
theorem at73521 : job kept 73521 = true := by decide +kernel
theorem tested73521 : Done 73521 73522 := one at73521
theorem at73522 : job kept 73522 = true := by decide +kernel
theorem tested73522 : Done 73522 73523 := one at73522
theorem at73523 : job kept 73523 = true := by decide +kernel
theorem tested73523 : Done 73523 73524 := one at73523
theorem at73524 : job kept 73524 = true := by decide +kernel
theorem tested73524 : Done 73524 73525 := one at73524
theorem at73525 : batch kept 73525 3 = true := by decide +kernel
theorem tested73525 : Done 73525 73528 := lane at73525
theorem at73528 : job kept 73528 = true := by decide +kernel
theorem tested73528 : Done 73528 73529 := one at73528
theorem at73529 : job kept 73529 = true := by decide +kernel
theorem tested73529 : Done 73529 73530 := one at73529
theorem at73530 : job kept 73530 = true := by decide +kernel
theorem tested73530 : Done 73530 73531 := one at73530
theorem at73531 : batch kept 73531 3 = true := by decide +kernel
theorem tested73531 : Done 73531 73534 := lane at73531
theorem at73534 : job kept 73534 = true := by decide +kernel
theorem tested73534 : Done 73534 73535 := one at73534
theorem at73535 : job kept 73535 = true := by decide +kernel
theorem tested73535 : Done 73535 73536 := one at73535
theorem at73536 : job kept 73536 = true := by decide +kernel
theorem tested73536 : Done 73536 73537 := one at73536
theorem at73537p0 : part 73537 0 = true := by decide +kernel
theorem at73537p1 : part 73537 1 = true := by decide +kernel
theorem at73537p2 : part 73537 2 = true := by decide +kernel
theorem at73537p3 : part 73537 3 = true := by decide +kernel
theorem tested73537 : Done 73537 73538 := one (join at73537p0 at73537p1 at73537p2 at73537p3)
theorem at73538 : batch kept 73538 2 = true := by decide +kernel
theorem tested73538 : Done 73538 73540 := lane at73538
theorem at73540 : job kept 73540 = true := by decide +kernel
theorem tested73540 : Done 73540 73541 := one at73540
theorem at73541 : batch kept 73541 3 = true := by decide +kernel
theorem tested73541 : Done 73541 73544 := lane at73541
theorem at73544 : job kept 73544 = true := by decide +kernel
theorem tested73544 : Done 73544 73545 := one at73544
theorem at73545 : job kept 73545 = true := by decide +kernel
theorem tested73545 : Done 73545 73546 := one at73545
theorem at73546 : job kept 73546 = true := by decide +kernel
theorem tested73546 : Done 73546 73547 := one at73546
theorem at73547 : batch kept 73547 2 = true := by decide +kernel
theorem tested73547 : Done 73547 73549 := lane at73547
theorem at73549 : batch kept 73549 2 = true := by decide +kernel
theorem tested73549 : Done 73549 73551 := lane at73549
theorem at73551 : job kept 73551 = true := by decide +kernel
theorem tested73551 : Done 73551 73552 := one at73551
theorem at73552 : job kept 73552 = true := by decide +kernel
theorem tested73552 : Done 73552 73553 := one at73552
theorem at73553 : job kept 73553 = true := by decide +kernel
theorem tested73553 : Done 73553 73554 := one at73553
theorem at73554 : job kept 73554 = true := by decide +kernel
theorem tested73554 : Done 73554 73555 := one at73554
theorem at73555 : job kept 73555 = true := by decide +kernel
theorem tested73555 : Done 73555 73556 := one at73555
theorem at73556 : batch kept 73556 2 = true := by decide +kernel
theorem tested73556 : Done 73556 73558 := lane at73556
theorem at73558 : job kept 73558 = true := by decide +kernel
theorem tested73558 : Done 73558 73559 := one at73558
theorem at73559 : batch kept 73559 2 = true := by decide +kernel
theorem tested73559 : Done 73559 73561 := lane at73559
theorem at73561p0 : part 73561 0 = true := by decide +kernel
theorem at73561p1 : part 73561 1 = true := by decide +kernel
theorem at73561p2 : part 73561 2 = true := by decide +kernel
theorem at73561p3 : part 73561 3 = true := by decide +kernel
theorem tested73561 : Done 73561 73562 := one (join at73561p0 at73561p1 at73561p2 at73561p3)
theorem at73562 : batch kept 73562 2 = true := by decide +kernel
theorem tested73562 : Done 73562 73564 := lane at73562
theorem at73564p0 : part 73564 0 = true := by decide +kernel
theorem at73564p1 : part 73564 1 = true := by decide +kernel
theorem at73564p2 : part 73564 2 = true := by decide +kernel
theorem at73564p3 : part 73564 3 = true := by decide +kernel
theorem tested73564 : Done 73564 73565 := one (join at73564p0 at73564p1 at73564p2 at73564p3)
theorem at73565 : batch kept 73565 2 = true := by decide +kernel
theorem tested73565 : Done 73565 73567 := lane at73565
theorem at73567 : batch kept 73567 2 = true := by decide +kernel
theorem tested73567 : Done 73567 73569 := lane at73567
theorem at73569p0 : part 73569 0 = true := by decide +kernel
theorem at73569p1 : part 73569 1 = true := by decide +kernel
theorem at73569p2 : part 73569 2 = true := by decide +kernel
theorem at73569p3 : part 73569 3 = true := by decide +kernel
theorem tested73569 : Done 73569 73570 := one (join at73569p0 at73569p1 at73569p2 at73569p3)
theorem at73570 : job kept 73570 = true := by decide +kernel
theorem tested73570 : Done 73570 73571 := one at73570
theorem at73571 : job kept 73571 = true := by decide +kernel
theorem tested73571 : Done 73571 73572 := one at73571
theorem at73572 : job kept 73572 = true := by decide +kernel
theorem tested73572 : Done 73572 73573 := one at73572
theorem at73573 : batch kept 73573 3 = true := by decide +kernel
theorem tested73573 : Done 73573 73576 := lane at73573
theorem at73576p0 : part 73576 0 = true := by decide +kernel
theorem at73576p1 : part 73576 1 = true := by decide +kernel
theorem at73576p2 : part 73576 2 = true := by decide +kernel
theorem at73576p3 : part 73576 3 = true := by decide +kernel
theorem tested73576 : Done 73576 73577 := one (join at73576p0 at73576p1 at73576p2 at73576p3)
theorem at73577 : batch kept 73577 2 = true := by decide +kernel
theorem tested73577 : Done 73577 73579 := lane at73577
theorem at73579 : job kept 73579 = true := by decide +kernel
theorem tested73579 : Done 73579 73580 := one at73579
theorem at73580 : batch kept 73580 2 = true := by decide +kernel
theorem tested73580 : Done 73580 73582 := lane at73580
theorem at73582 : batch kept 73582 2 = true := by decide +kernel
theorem tested73582 : Done 73582 73584 := lane at73582
theorem at73584 : job kept 73584 = true := by decide +kernel
theorem tested73584 : Done 73584 73585 := one at73584
theorem at73585p0 : part 73585 0 = true := by decide +kernel
theorem at73585p1 : part 73585 1 = true := by decide +kernel
theorem at73585p2 : part 73585 2 = true := by decide +kernel
theorem at73585p3 : part 73585 3 = true := by decide +kernel
theorem tested73585 : Done 73585 73586 := one (join at73585p0 at73585p1 at73585p2 at73585p3)
theorem at73586 : batch kept 73586 2 = true := by decide +kernel
theorem tested73586 : Done 73586 73588 := lane at73586
theorem at73588 : job kept 73588 = true := by decide +kernel
theorem tested73588 : Done 73588 73589 := one at73588
theorem at73589 : job kept 73589 = true := by decide +kernel
theorem tested73589 : Done 73589 73590 := one at73589
theorem at73590 : job kept 73590 = true := by decide +kernel
theorem tested73590 : Done 73590 73591 := one at73590
theorem at73591 : batch kept 73591 2 = true := by decide +kernel
theorem tested73591 : Done 73591 73593 := lane at73591
theorem at73593 : job kept 73593 = true := by decide +kernel
theorem tested73593 : Done 73593 73594 := one at73593
theorem at73594 : job kept 73594 = true := by decide +kernel
theorem tested73594 : Done 73594 73595 := one at73594
theorem at73595 : batch kept 73595 2 = true := by decide +kernel
theorem tested73595 : Done 73595 73597 := lane at73595
theorem at73597 : batch kept 73597 2 = true := by decide +kernel
theorem tested73597 : Done 73597 73599 := lane at73597
theorem at73599 : job kept 73599 = true := by decide +kernel
theorem tested73599 : Done 73599 73600 := one at73599
theorem at73600p0 : part 73600 0 = true := by decide +kernel
theorem at73600p1 : part 73600 1 = true := by decide +kernel
theorem at73600p2 : part 73600 2 = true := by decide +kernel
theorem at73600p3 : part 73600 3 = true := by decide +kernel
theorem tested73600 : Done 73600 73601 := one (join at73600p0 at73600p1 at73600p2 at73600p3)
theorem at73601 : batch kept 73601 2 = true := by decide +kernel
theorem tested73601 : Done 73601 73603 := lane at73601
theorem at73603 : batch kept 73603 2 = true := by decide +kernel
theorem tested73603 : Done 73603 73605 := lane at73603
theorem at73605 : job kept 73605 = true := by decide +kernel
theorem tested73605 : Done 73605 73606 := one at73605
theorem at73606 : job kept 73606 = true := by decide +kernel
theorem tested73606 : Done 73606 73607 := one at73606
theorem at73607 : batch kept 73607 2 = true := by decide +kernel
theorem tested73607 : Done 73607 73609 := lane at73607
theorem at73609p0 : part 73609 0 = true := by decide +kernel
theorem at73609p1 : part 73609 1 = true := by decide +kernel
theorem at73609p2 : part 73609 2 = true := by decide +kernel
theorem at73609p3 : part 73609 3 = true := by decide +kernel
theorem tested73609 : Done 73609 73610 := one (join at73609p0 at73609p1 at73609p2 at73609p3)
theorem at73610 : batch kept 73610 2 = true := by decide +kernel
theorem tested73610 : Done 73610 73612 := lane at73610
theorem at73612 : batch kept 73612 2 = true := by decide +kernel
theorem tested73612 : Done 73612 73614 := lane at73612
theorem at73614 : job kept 73614 = true := by decide +kernel
theorem tested73614 : Done 73614 73615 := one at73614
theorem at73615 : batch kept 73615 2 = true := by decide +kernel
theorem tested73615 : Done 73615 73617 := lane at73615
theorem at73617 : job kept 73617 = true := by decide +kernel
theorem tested73617 : Done 73617 73618 := one at73617
theorem at73618 : job kept 73618 = true := by decide +kernel
theorem tested73618 : Done 73618 73619 := one at73618
theorem at73619 : job kept 73619 = true := by decide +kernel
theorem tested73619 : Done 73619 73620 := one at73619
theorem at73620 : job kept 73620 = true := by decide +kernel
theorem tested73620 : Done 73620 73621 := one at73620

theorem page73277 : Done 73277 73621 :=
  (pair (pair (pair (pair (pair (pair (pair tested73277 (pair tested73279 tested73281)) (pair (pair tested73282 tested73283) (pair tested73284 tested73285))) (pair (pair (pair tested73287 tested73288) (pair tested73289 tested73290)) (pair (pair tested73291 tested73292) (pair tested73294 tested73295)))) (pair (pair (pair tested73296 (pair tested73297 tested73298)) (pair (pair tested73300 tested73301) (pair tested73303 tested73305))) (pair (pair (pair tested73306 tested73307) (pair tested73309 tested73311)) (pair (pair tested73312 tested73313) (pair tested73315 tested73317))))) (pair (pair (pair (pair tested73319 (pair tested73320 tested73321)) (pair (pair tested73322 tested73324) (pair tested73325 tested73326))) (pair (pair (pair tested73327 tested73329) (pair tested73330 tested73331)) (pair (pair tested73333 tested73335) (pair tested73336 tested73337)))) (pair (pair (pair tested73339 (pair tested73341 tested73342)) (pair (pair tested73344 tested73345) (pair tested73346 tested73348))) (pair (pair (pair tested73349 tested73351) (pair tested73353 tested73354)) (pair (pair tested73355 tested73356) (pair tested73357 tested73360)))))) (pair (pair (pair (pair (pair tested73361 (pair tested73362 tested73364)) (pair (pair tested73366 tested73367) (pair tested73369 tested73370))) (pair (pair (pair tested73372 tested73374) (pair tested73375 tested73376)) (pair (pair tested73377 tested73378) (pair tested73380 tested73381)))) (pair (pair (pair tested73383 (pair tested73384 tested73385)) (pair (pair tested73387 tested73389) (pair tested73390 tested73391))) (pair (pair (pair tested73393 tested73394) (pair tested73396 tested73397)) (pair (pair tested73400 tested73401) (pair tested73402 tested73404))))) (pair (pair (pair (pair tested73405 (pair tested73408 tested73409)) (pair (pair tested73410 tested73411) (pair tested73412 tested73414))) (pair (pair (pair tested73415 tested73416) (pair tested73417 tested73418)) (pair (pair tested73420 tested73421) (pair tested73424 tested73425)))) (pair (pair (pair (pair tested73426 tested73427) (pair tested73429 tested73430)) (pair (pair tested73432 tested73433) (pair tested73435 tested73437))) (pair (pair (pair tested73438 tested73439) (pair tested73441 tested73442)) (pair (pair tested73444 tested73445) (pair tested73446 tested73447))))))) (pair (pair (pair (pair (pair (pair tested73449 (pair tested73450 tested73451)) (pair (pair tested73453 tested73455) (pair tested73456 tested73457))) (pair (pair (pair tested73459 tested73460) (pair tested73462 tested73464)) (pair (pair tested73465 tested73466) (pair tested73468 tested73469)))) (pair (pair (pair tested73471 (pair tested73472 tested73473)) (pair (pair tested73474 tested73475) (pair tested73476 tested73477))) (pair (pair (pair tested73480 tested73481) (pair tested73482 tested73484)) (pair (pair tested73486 tested73487) (pair tested73489 tested73490))))) (pair (pair (pair (pair tested73492 (pair tested73493 tested73494)) (pair (pair tested73495 tested73496) (pair tested73498 tested73500))) (pair (pair (pair tested73501 tested73502) (pair tested73504 tested73505)) (pair (pair tested73506 tested73507) (pair tested73509 tested73510)))) (pair (pair (pair (pair tested73511 tested73513) (pair tested73514 tested73516)) (pair (pair tested73517 tested73519) (pair tested73521 tested73522))) (pair (pair (pair tested73523 tested73524) (pair tested73525 tested73528)) (pair (pair tested73529 tested73530) (pair tested73531 tested73534)))))) (pair (pair (pair (pair (pair tested73535 (pair tested73536 tested73537)) (pair (pair tested73538 tested73540) (pair tested73541 tested73544))) (pair (pair (pair tested73545 tested73546) (pair tested73547 tested73549)) (pair (pair tested73551 tested73552) (pair tested73553 tested73554)))) (pair (pair (pair tested73555 (pair tested73556 tested73558)) (pair (pair tested73559 tested73561) (pair tested73562 tested73564))) (pair (pair (pair tested73565 tested73567) (pair tested73569 tested73570)) (pair (pair tested73571 tested73572) (pair tested73573 tested73576))))) (pair (pair (pair (pair tested73577 (pair tested73579 tested73580)) (pair (pair tested73582 tested73584) (pair tested73585 tested73586))) (pair (pair (pair tested73588 tested73589) (pair tested73590 tested73591)) (pair (pair tested73593 tested73594) (pair tested73595 tested73597)))) (pair (pair (pair (pair tested73599 tested73600) (pair tested73601 tested73603)) (pair (pair tested73605 tested73606) (pair tested73607 tested73609))) (pair (pair (pair tested73610 tested73612) (pair tested73614 tested73615)) (pair (pair tested73617 tested73618) (pair tested73619 tested73620))))))))

end A366724.Junco
#print axioms A366724.Junco.page73277
