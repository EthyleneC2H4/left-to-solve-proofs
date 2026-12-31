import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at55298 : batch kept 55298 2 = true := by decide +kernel
theorem tested55298 : Done 55298 55300 := lane at55298
theorem at55300p0 : part 55300 0 = true := by decide +kernel
theorem at55300p1 : part 55300 1 = true := by decide +kernel
theorem at55300p2 : part 55300 2 = true := by decide +kernel
theorem at55300p3 : part 55300 3 = true := by decide +kernel
theorem tested55300 : Done 55300 55301 := one (join at55300p0 at55300p1 at55300p2 at55300p3)
theorem at55301 : job kept 55301 = true := by decide +kernel
theorem tested55301 : Done 55301 55302 := one at55301
theorem at55302 : job kept 55302 = true := by decide +kernel
theorem tested55302 : Done 55302 55303 := one at55302
theorem at55303 : batch kept 55303 2 = true := by decide +kernel
theorem tested55303 : Done 55303 55305 := lane at55303
theorem at55305 : job kept 55305 = true := by decide +kernel
theorem tested55305 : Done 55305 55306 := one at55305
theorem at55306p0 : part 55306 0 = true := by decide +kernel
theorem at55306p1 : part 55306 1 = true := by decide +kernel
theorem at55306p2 : part 55306 2 = true := by decide +kernel
theorem at55306p3 : part 55306 3 = true := by decide +kernel
theorem tested55306 : Done 55306 55307 := one (join at55306p0 at55306p1 at55306p2 at55306p3)
theorem at55307 : job kept 55307 = true := by decide +kernel
theorem tested55307 : Done 55307 55308 := one at55307
theorem at55308 : job kept 55308 = true := by decide +kernel
theorem tested55308 : Done 55308 55309 := one at55308
theorem at55309 : job kept 55309 = true := by decide +kernel
theorem tested55309 : Done 55309 55310 := one at55309
theorem at55310 : batch kept 55310 2 = true := by decide +kernel
theorem tested55310 : Done 55310 55312 := lane at55310
theorem at55312 : job kept 55312 = true := by decide +kernel
theorem tested55312 : Done 55312 55313 := one at55312
theorem at55313 : job kept 55313 = true := by decide +kernel
theorem tested55313 : Done 55313 55314 := one at55313
theorem at55314 : job kept 55314 = true := by decide +kernel
theorem tested55314 : Done 55314 55315 := one at55314
theorem at55315 : job kept 55315 = true := by decide +kernel
theorem tested55315 : Done 55315 55316 := one at55315
theorem at55316 : job kept 55316 = true := by decide +kernel
theorem tested55316 : Done 55316 55317 := one at55316
theorem at55317 : job kept 55317 = true := by decide +kernel
theorem tested55317 : Done 55317 55318 := one at55317
theorem at55318 : job kept 55318 = true := by decide +kernel
theorem tested55318 : Done 55318 55319 := one at55318
theorem at55319 : job kept 55319 = true := by decide +kernel
theorem tested55319 : Done 55319 55320 := one at55319
theorem at55320p0 : part 55320 0 = true := by decide +kernel
theorem at55320p1 : part 55320 1 = true := by decide +kernel
theorem at55320p2 : part 55320 2 = true := by decide +kernel
theorem at55320p3 : part 55320 3 = true := by decide +kernel
theorem tested55320 : Done 55320 55321 := one (join at55320p0 at55320p1 at55320p2 at55320p3)
theorem at55321p0 : part 55321 0 = true := by decide +kernel
theorem at55321p1 : part 55321 1 = true := by decide +kernel
theorem at55321p2 : part 55321 2 = true := by decide +kernel
theorem at55321p3 : part 55321 3 = true := by decide +kernel
theorem tested55321 : Done 55321 55322 := one (join at55321p0 at55321p1 at55321p2 at55321p3)
theorem at55322 : batch kept 55322 2 = true := by decide +kernel
theorem tested55322 : Done 55322 55324 := lane at55322
theorem at55324p0 : part 55324 0 = true := by decide +kernel
theorem at55324p1 : part 55324 1 = true := by decide +kernel
theorem at55324p2 : part 55324 2 = true := by decide +kernel
theorem at55324p3 : part 55324 3 = true := by decide +kernel
theorem tested55324 : Done 55324 55325 := one (join at55324p0 at55324p1 at55324p2 at55324p3)
theorem at55325 : batch kept 55325 2 = true := by decide +kernel
theorem tested55325 : Done 55325 55327 := lane at55325
theorem at55327 : batch kept 55327 2 = true := by decide +kernel
theorem tested55327 : Done 55327 55329 := lane at55327
theorem at55329p0 : part 55329 0 = true := by decide +kernel
theorem at55329p1 : part 55329 1 = true := by decide +kernel
theorem at55329p2 : part 55329 2 = true := by decide +kernel
theorem at55329p3 : part 55329 3 = true := by decide +kernel
theorem tested55329 : Done 55329 55330 := one (join at55329p0 at55329p1 at55329p2 at55329p3)
theorem at55330p0 : part 55330 0 = true := by decide +kernel
theorem at55330p1 : part 55330 1 = true := by decide +kernel
theorem at55330p2 : part 55330 2 = true := by decide +kernel
theorem at55330p3 : part 55330 3 = true := by decide +kernel
theorem tested55330 : Done 55330 55331 := one (join at55330p0 at55330p1 at55330p2 at55330p3)
theorem at55331 : batch kept 55331 2 = true := by decide +kernel
theorem tested55331 : Done 55331 55333 := lane at55331
theorem at55333 : batch kept 55333 2 = true := by decide +kernel
theorem tested55333 : Done 55333 55335 := lane at55333
theorem at55335 : job kept 55335 = true := by decide +kernel
theorem tested55335 : Done 55335 55336 := one at55335
theorem at55336p0 : part 55336 0 = true := by decide +kernel
theorem at55336p1 : part 55336 1 = true := by decide +kernel
theorem at55336p2 : part 55336 2 = true := by decide +kernel
theorem at55336p3 : part 55336 3 = true := by decide +kernel
theorem tested55336 : Done 55336 55337 := one (join at55336p0 at55336p1 at55336p2 at55336p3)
theorem at55337 : job kept 55337 = true := by decide +kernel
theorem tested55337 : Done 55337 55338 := one at55337
theorem at55338 : job kept 55338 = true := by decide +kernel
theorem tested55338 : Done 55338 55339 := one at55338
theorem at55339 : job kept 55339 = true := by decide +kernel
theorem tested55339 : Done 55339 55340 := one at55339
theorem at55340 : job kept 55340 = true := by decide +kernel
theorem tested55340 : Done 55340 55341 := one at55340
theorem at55341 : job kept 55341 = true := by decide +kernel
theorem tested55341 : Done 55341 55342 := one at55341
theorem at55342 : batch kept 55342 2 = true := by decide +kernel
theorem tested55342 : Done 55342 55344 := lane at55342
theorem at55344p0 : part 55344 0 = true := by decide +kernel
theorem at55344p1 : part 55344 1 = true := by decide +kernel
theorem at55344p2 : part 55344 2 = true := by decide +kernel
theorem at55344p3 : part 55344 3 = true := by decide +kernel
theorem tested55344 : Done 55344 55345 := one (join at55344p0 at55344p1 at55344p2 at55344p3)
theorem at55345p0 : part 55345 0 = true := by decide +kernel
theorem at55345p1 : part 55345 1 = true := by decide +kernel
theorem at55345p2 : part 55345 2 = true := by decide +kernel
theorem at55345p3 : part 55345 3 = true := by decide +kernel
theorem tested55345 : Done 55345 55346 := one (join at55345p0 at55345p1 at55345p2 at55345p3)
theorem at55346 : batch kept 55346 2 = true := by decide +kernel
theorem tested55346 : Done 55346 55348 := lane at55346
theorem at55348p0 : part 55348 0 = true := by decide +kernel
theorem at55348p1 : part 55348 1 = true := by decide +kernel
theorem at55348p2 : part 55348 2 = true := by decide +kernel
theorem at55348p3 : part 55348 3 = true := by decide +kernel
theorem tested55348 : Done 55348 55349 := one (join at55348p0 at55348p1 at55348p2 at55348p3)
theorem at55349 : job kept 55349 = true := by decide +kernel
theorem tested55349 : Done 55349 55350 := one at55349
theorem at55350 : job kept 55350 = true := by decide +kernel
theorem tested55350 : Done 55350 55351 := one at55350
theorem at55351 : job kept 55351 = true := by decide +kernel
theorem tested55351 : Done 55351 55352 := one at55351
theorem at55352 : job kept 55352 = true := by decide +kernel
theorem tested55352 : Done 55352 55353 := one at55352
theorem at55353 : job kept 55353 = true := by decide +kernel
theorem tested55353 : Done 55353 55354 := one at55353
theorem at55354 : job kept 55354 = true := by decide +kernel
theorem tested55354 : Done 55354 55355 := one at55354
theorem at55355 : job kept 55355 = true := by decide +kernel
theorem tested55355 : Done 55355 55356 := one at55355
theorem at55356 : job kept 55356 = true := by decide +kernel
theorem tested55356 : Done 55356 55357 := one at55356
theorem at55357 : batch kept 55357 2 = true := by decide +kernel
theorem tested55357 : Done 55357 55359 := lane at55357
theorem at55359 : job kept 55359 = true := by decide +kernel
theorem tested55359 : Done 55359 55360 := one at55359
theorem at55360 : job kept 55360 = true := by decide +kernel
theorem tested55360 : Done 55360 55361 := one at55360
theorem at55361 : job kept 55361 = true := by decide +kernel
theorem tested55361 : Done 55361 55362 := one at55361
theorem at55362 : job kept 55362 = true := by decide +kernel
theorem tested55362 : Done 55362 55363 := one at55362
theorem at55363 : job kept 55363 = true := by decide +kernel
theorem tested55363 : Done 55363 55364 := one at55363
theorem at55364 : job kept 55364 = true := by decide +kernel
theorem tested55364 : Done 55364 55365 := one at55364
theorem at55365 : job kept 55365 = true := by decide +kernel
theorem tested55365 : Done 55365 55366 := one at55365
theorem at55366 : job kept 55366 = true := by decide +kernel
theorem tested55366 : Done 55366 55367 := one at55366
theorem at55367 : batch kept 55367 2 = true := by decide +kernel
theorem tested55367 : Done 55367 55369 := lane at55367
theorem at55369p0 : part 55369 0 = true := by decide +kernel
theorem at55369p1 : part 55369 1 = true := by decide +kernel
theorem at55369p2 : part 55369 2 = true := by decide +kernel
theorem at55369p3 : part 55369 3 = true := by decide +kernel
theorem tested55369 : Done 55369 55370 := one (join at55369p0 at55369p1 at55369p2 at55369p3)
theorem at55370 : batch kept 55370 2 = true := by decide +kernel
theorem tested55370 : Done 55370 55372 := lane at55370
theorem at55372p0 : part 55372 0 = true := by decide +kernel
theorem at55372p1 : part 55372 1 = true := by decide +kernel
theorem at55372p2 : part 55372 2 = true := by decide +kernel
theorem at55372p3 : part 55372 3 = true := by decide +kernel
theorem tested55372 : Done 55372 55373 := one (join at55372p0 at55372p1 at55372p2 at55372p3)
theorem at55373 : job kept 55373 = true := by decide +kernel
theorem tested55373 : Done 55373 55374 := one at55373
theorem at55374 : job kept 55374 = true := by decide +kernel
theorem tested55374 : Done 55374 55375 := one at55374
theorem at55375 : job kept 55375 = true := by decide +kernel
theorem tested55375 : Done 55375 55376 := one at55375
theorem at55376 : job kept 55376 = true := by decide +kernel
theorem tested55376 : Done 55376 55377 := one at55376
theorem at55377 : job kept 55377 = true := by decide +kernel
theorem tested55377 : Done 55377 55378 := one at55377
theorem at55378 : job kept 55378 = true := by decide +kernel
theorem tested55378 : Done 55378 55379 := one at55378
theorem at55379 : job kept 55379 = true := by decide +kernel
theorem tested55379 : Done 55379 55380 := one at55379
theorem at55380 : job kept 55380 = true := by decide +kernel
theorem tested55380 : Done 55380 55381 := one at55380
theorem at55381 : job kept 55381 = true := by decide +kernel
theorem tested55381 : Done 55381 55382 := one at55381
theorem at55382 : batch kept 55382 2 = true := by decide +kernel
theorem tested55382 : Done 55382 55384 := lane at55382
theorem at55384p0 : part 55384 0 = true := by decide +kernel
theorem at55384p1 : part 55384 1 = true := by decide +kernel
theorem at55384p2 : part 55384 2 = true := by decide +kernel
theorem at55384p3 : part 55384 3 = true := by decide +kernel
theorem tested55384 : Done 55384 55385 := one (join at55384p0 at55384p1 at55384p2 at55384p3)
theorem at55385 : job kept 55385 = true := by decide +kernel
theorem tested55385 : Done 55385 55386 := one at55385
theorem at55386 : job kept 55386 = true := by decide +kernel
theorem tested55386 : Done 55386 55387 := one at55386
theorem at55387 : batch kept 55387 2 = true := by decide +kernel
theorem tested55387 : Done 55387 55389 := lane at55387
theorem at55389 : job kept 55389 = true := by decide +kernel
theorem tested55389 : Done 55389 55390 := one at55389
theorem at55390p0 : part 55390 0 = true := by decide +kernel
theorem at55390p1 : part 55390 1 = true := by decide +kernel
theorem at55390p2 : part 55390 2 = true := by decide +kernel
theorem at55390p3 : part 55390 3 = true := by decide +kernel
theorem tested55390 : Done 55390 55391 := one (join at55390p0 at55390p1 at55390p2 at55390p3)
theorem at55391 : job kept 55391 = true := by decide +kernel
theorem tested55391 : Done 55391 55392 := one at55391
theorem at55392 : job kept 55392 = true := by decide +kernel
theorem tested55392 : Done 55392 55393 := one at55392
theorem at55393p0 : part 55393 0 = true := by decide +kernel
theorem at55393p1 : part 55393 1 = true := by decide +kernel
theorem at55393p2 : part 55393 2 = true := by decide +kernel
theorem at55393p3 : part 55393 3 = true := by decide +kernel
theorem tested55393 : Done 55393 55394 := one (join at55393p0 at55393p1 at55393p2 at55393p3)
theorem at55394 : batch kept 55394 2 = true := by decide +kernel
theorem tested55394 : Done 55394 55396 := lane at55394
theorem at55396p0 : part 55396 0 = true := by decide +kernel
theorem at55396p1 : part 55396 1 = true := by decide +kernel
theorem at55396p2 : part 55396 2 = true := by decide +kernel
theorem at55396p3 : part 55396 3 = true := by decide +kernel
theorem tested55396 : Done 55396 55397 := one (join at55396p0 at55396p1 at55396p2 at55396p3)
theorem at55397 : batch kept 55397 2 = true := by decide +kernel
theorem tested55397 : Done 55397 55399 := lane at55397
theorem at55399 : job kept 55399 = true := by decide +kernel
theorem tested55399 : Done 55399 55400 := one at55399
theorem at55400 : job kept 55400 = true := by decide +kernel
theorem tested55400 : Done 55400 55401 := one at55400
theorem at55401p0 : part 55401 0 = true := by decide +kernel
theorem at55401p1 : part 55401 1 = true := by decide +kernel
theorem at55401p2 : part 55401 2 = true := by decide +kernel
theorem at55401p3 : part 55401 3 = true := by decide +kernel
theorem tested55401 : Done 55401 55402 := one (join at55401p0 at55401p1 at55401p2 at55401p3)
theorem at55402 : batch kept 55402 2 = true := by decide +kernel
theorem tested55402 : Done 55402 55404 := lane at55402
theorem at55404p0 : part 55404 0 = true := by decide +kernel
theorem at55404p1 : part 55404 1 = true := by decide +kernel
theorem at55404p2 : part 55404 2 = true := by decide +kernel
theorem at55404p3 : part 55404 3 = true := by decide +kernel
theorem tested55404 : Done 55404 55405 := one (join at55404p0 at55404p1 at55404p2 at55404p3)
theorem at55405 : job kept 55405 = true := by decide +kernel
theorem tested55405 : Done 55405 55406 := one at55405
theorem at55406 : batch kept 55406 2 = true := by decide +kernel
theorem tested55406 : Done 55406 55408 := lane at55406
theorem at55408 : job kept 55408 = true := by decide +kernel
theorem tested55408 : Done 55408 55409 := one at55408
theorem at55409 : job kept 55409 = true := by decide +kernel
theorem tested55409 : Done 55409 55410 := one at55409
theorem at55410 : job kept 55410 = true := by decide +kernel
theorem tested55410 : Done 55410 55411 := one at55410
theorem at55411 : job kept 55411 = true := by decide +kernel
theorem tested55411 : Done 55411 55412 := one at55411
theorem at55412 : batch kept 55412 2 = true := by decide +kernel
theorem tested55412 : Done 55412 55414 := lane at55412
theorem at55414p0 : part 55414 0 = true := by decide +kernel
theorem at55414p1 : part 55414 1 = true := by decide +kernel
theorem at55414p2 : part 55414 2 = true := by decide +kernel
theorem at55414p3 : part 55414 3 = true := by decide +kernel
theorem tested55414 : Done 55414 55415 := one (join at55414p0 at55414p1 at55414p2 at55414p3)
theorem at55415 : job kept 55415 = true := by decide +kernel
theorem tested55415 : Done 55415 55416 := one at55415
theorem at55416 : job kept 55416 = true := by decide +kernel
theorem tested55416 : Done 55416 55417 := one at55416
theorem at55417 : job kept 55417 = true := by decide +kernel
theorem tested55417 : Done 55417 55418 := one at55417
theorem at55418 : batch kept 55418 2 = true := by decide +kernel
theorem tested55418 : Done 55418 55420 := lane at55418
theorem at55420p0 : part 55420 0 = true := by decide +kernel
theorem at55420p1 : part 55420 1 = true := by decide +kernel
theorem at55420p2 : part 55420 2 = true := by decide +kernel
theorem at55420p3 : part 55420 3 = true := by decide +kernel
theorem tested55420 : Done 55420 55421 := one (join at55420p0 at55420p1 at55420p2 at55420p3)
theorem at55421 : batch kept 55421 2 = true := by decide +kernel
theorem tested55421 : Done 55421 55423 := lane at55421
theorem at55423 : batch kept 55423 2 = true := by decide +kernel
theorem tested55423 : Done 55423 55425 := lane at55423
theorem at55425p0 : part 55425 0 = true := by decide +kernel
theorem at55425p1 : part 55425 1 = true := by decide +kernel
theorem at55425p2 : part 55425 2 = true := by decide +kernel
theorem at55425p3 : part 55425 3 = true := by decide +kernel
theorem tested55425 : Done 55425 55426 := one (join at55425p0 at55425p1 at55425p2 at55425p3)
theorem at55426 : job kept 55426 = true := by decide +kernel
theorem tested55426 : Done 55426 55427 := one at55426
theorem at55427 : job kept 55427 = true := by decide +kernel
theorem tested55427 : Done 55427 55428 := one at55427
theorem at55428 : job kept 55428 = true := by decide +kernel
theorem tested55428 : Done 55428 55429 := one at55428
theorem at55429 : job kept 55429 = true := by decide +kernel
theorem tested55429 : Done 55429 55430 := one at55429
theorem at55430 : batch kept 55430 2 = true := by decide +kernel
theorem tested55430 : Done 55430 55432 := lane at55430
theorem at55432p0 : part 55432 0 = true := by decide +kernel
theorem at55432p1 : part 55432 1 = true := by decide +kernel
theorem at55432p2 : part 55432 2 = true := by decide +kernel
theorem at55432p3 : part 55432 3 = true := by decide +kernel
theorem tested55432 : Done 55432 55433 := one (join at55432p0 at55432p1 at55432p2 at55432p3)
theorem at55433 : job kept 55433 = true := by decide +kernel
theorem tested55433 : Done 55433 55434 := one at55433
theorem at55434 : job kept 55434 = true := by decide +kernel
theorem tested55434 : Done 55434 55435 := one at55434
theorem at55435 : job kept 55435 = true := by decide +kernel
theorem tested55435 : Done 55435 55436 := one at55435
theorem at55436 : batch kept 55436 2 = true := by decide +kernel
theorem tested55436 : Done 55436 55438 := lane at55436
theorem at55438 : job kept 55438 = true := by decide +kernel
theorem tested55438 : Done 55438 55439 := one at55438
theorem at55439 : job kept 55439 = true := by decide +kernel
theorem tested55439 : Done 55439 55440 := one at55439
theorem at55440 : job kept 55440 = true := by decide +kernel
theorem tested55440 : Done 55440 55441 := one at55440
theorem at55441p0 : part 55441 0 = true := by decide +kernel
theorem at55441p1 : part 55441 1 = true := by decide +kernel
theorem at55441p2 : part 55441 2 = true := by decide +kernel
theorem at55441p3 : part 55441 3 = true := by decide +kernel
theorem tested55441 : Done 55441 55442 := one (join at55441p0 at55441p1 at55441p2 at55441p3)
theorem at55442 : batch kept 55442 2 = true := by decide +kernel
theorem tested55442 : Done 55442 55444 := lane at55442
theorem at55444p0 : part 55444 0 = true := by decide +kernel
theorem at55444p1 : part 55444 1 = true := by decide +kernel
theorem at55444p2 : part 55444 2 = true := by decide +kernel
theorem at55444p3 : part 55444 3 = true := by decide +kernel
theorem tested55444 : Done 55444 55445 := one (join at55444p0 at55444p1 at55444p2 at55444p3)
theorem at55445 : job kept 55445 = true := by decide +kernel
theorem tested55445 : Done 55445 55446 := one at55445
theorem at55446 : job kept 55446 = true := by decide +kernel
theorem tested55446 : Done 55446 55447 := one at55446
theorem at55447 : batch kept 55447 2 = true := by decide +kernel
theorem tested55447 : Done 55447 55449 := lane at55447
theorem at55449p0 : part 55449 0 = true := by decide +kernel
theorem at55449p1 : part 55449 1 = true := by decide +kernel
theorem at55449p2 : part 55449 2 = true := by decide +kernel
theorem at55449p3 : part 55449 3 = true := by decide +kernel
theorem tested55449 : Done 55449 55450 := one (join at55449p0 at55449p1 at55449p2 at55449p3)
theorem at55450 : job kept 55450 = true := by decide +kernel
theorem tested55450 : Done 55450 55451 := one at55450
theorem at55451 : batch kept 55451 2 = true := by decide +kernel
theorem tested55451 : Done 55451 55453 := lane at55451
theorem at55453 : job kept 55453 = true := by decide +kernel
theorem tested55453 : Done 55453 55454 := one at55453
theorem at55454 : job kept 55454 = true := by decide +kernel
theorem tested55454 : Done 55454 55455 := one at55454
theorem at55455 : job kept 55455 = true := by decide +kernel
theorem tested55455 : Done 55455 55456 := one at55455
theorem at55456p0 : part 55456 0 = true := by decide +kernel
theorem at55456p1 : part 55456 1 = true := by decide +kernel
theorem at55456p2 : part 55456 2 = true := by decide +kernel
theorem at55456p3 : part 55456 3 = true := by decide +kernel
theorem tested55456 : Done 55456 55457 := one (join at55456p0 at55456p1 at55456p2 at55456p3)
theorem at55457 : batch kept 55457 2 = true := by decide +kernel
theorem tested55457 : Done 55457 55459 := lane at55457
theorem at55459 : job kept 55459 = true := by decide +kernel
theorem tested55459 : Done 55459 55460 := one at55459
theorem at55460 : job kept 55460 = true := by decide +kernel
theorem tested55460 : Done 55460 55461 := one at55460
theorem at55461 : job kept 55461 = true := by decide +kernel
theorem tested55461 : Done 55461 55462 := one at55461
theorem at55462 : job kept 55462 = true := by decide +kernel
theorem tested55462 : Done 55462 55463 := one at55462
theorem at55463 : job kept 55463 = true := by decide +kernel
theorem tested55463 : Done 55463 55464 := one at55463
theorem at55464 : job kept 55464 = true := by decide +kernel
theorem tested55464 : Done 55464 55465 := one at55464
theorem at55465p0 : part 55465 0 = true := by decide +kernel
theorem at55465p1 : part 55465 1 = true := by decide +kernel
theorem at55465p2 : part 55465 2 = true := by decide +kernel
theorem at55465p3 : part 55465 3 = true := by decide +kernel
theorem tested55465 : Done 55465 55466 := one (join at55465p0 at55465p1 at55465p2 at55465p3)
theorem at55466 : batch kept 55466 2 = true := by decide +kernel
theorem tested55466 : Done 55466 55468 := lane at55466
theorem at55468 : job kept 55468 = true := by decide +kernel
theorem tested55468 : Done 55468 55469 := one at55468
theorem at55469 : job kept 55469 = true := by decide +kernel
theorem tested55469 : Done 55469 55470 := one at55469
theorem at55470 : job kept 55470 = true := by decide +kernel
theorem tested55470 : Done 55470 55471 := one at55470
theorem at55471 : job kept 55471 = true := by decide +kernel
theorem tested55471 : Done 55471 55472 := one at55471
theorem at55472 : job kept 55472 = true := by decide +kernel
theorem tested55472 : Done 55472 55473 := one at55472
theorem at55473 : job kept 55473 = true := by decide +kernel
theorem tested55473 : Done 55473 55474 := one at55473
theorem at55474p0 : part 55474 0 = true := by decide +kernel
theorem at55474p1 : part 55474 1 = true := by decide +kernel
theorem at55474p2 : part 55474 2 = true := by decide +kernel
theorem at55474p3 : part 55474 3 = true := by decide +kernel
theorem tested55474 : Done 55474 55475 := one (join at55474p0 at55474p1 at55474p2 at55474p3)
theorem at55475 : job kept 55475 = true := by decide +kernel
theorem tested55475 : Done 55475 55476 := one at55475
theorem at55476p0 : part 55476 0 = true := by decide +kernel
theorem at55476p1 : part 55476 1 = true := by decide +kernel
theorem at55476p2 : part 55476 2 = true := by decide +kernel
theorem at55476p3 : part 55476 3 = true := by decide +kernel
theorem tested55476 : Done 55476 55477 := one (join at55476p0 at55476p1 at55476p2 at55476p3)
theorem at55477 : batch kept 55477 2 = true := by decide +kernel
theorem tested55477 : Done 55477 55479 := lane at55477
theorem at55479 : job kept 55479 = true := by decide +kernel
theorem tested55479 : Done 55479 55480 := one at55479
theorem at55480 : job kept 55480 = true := by decide +kernel
theorem tested55480 : Done 55480 55481 := one at55480
theorem at55481 : job kept 55481 = true := by decide +kernel
theorem tested55481 : Done 55481 55482 := one at55481
theorem at55482 : job kept 55482 = true := by decide +kernel
theorem tested55482 : Done 55482 55483 := one at55482
theorem at55483 : job kept 55483 = true := by decide +kernel
theorem tested55483 : Done 55483 55484 := one at55483
theorem at55484 : job kept 55484 = true := by decide +kernel
theorem tested55484 : Done 55484 55485 := one at55484
theorem at55485 : job kept 55485 = true := by decide +kernel
theorem tested55485 : Done 55485 55486 := one at55485
theorem at55486 : job kept 55486 = true := by decide +kernel
theorem tested55486 : Done 55486 55487 := one at55486
theorem at55487 : job kept 55487 = true := by decide +kernel
theorem tested55487 : Done 55487 55488 := one at55487
theorem at55488 : job kept 55488 = true := by decide +kernel
theorem tested55488 : Done 55488 55489 := one at55488
theorem at55489p0 : part 55489 0 = true := by decide +kernel
theorem at55489p1 : part 55489 1 = true := by decide +kernel
theorem at55489p2 : part 55489 2 = true := by decide +kernel
theorem at55489p3 : part 55489 3 = true := by decide +kernel
theorem tested55489 : Done 55489 55490 := one (join at55489p0 at55489p1 at55489p2 at55489p3)
theorem at55490 : job kept 55490 = true := by decide +kernel
theorem tested55490 : Done 55490 55491 := one at55490
theorem at55491 : job kept 55491 = true := by decide +kernel
theorem tested55491 : Done 55491 55492 := one at55491
theorem at55492 : job kept 55492 = true := by decide +kernel
theorem tested55492 : Done 55492 55493 := one at55492
theorem at55493 : batch kept 55493 2 = true := by decide +kernel
theorem tested55493 : Done 55493 55495 := lane at55493
theorem at55495 : job kept 55495 = true := by decide +kernel
theorem tested55495 : Done 55495 55496 := one at55495
theorem at55496 : job kept 55496 = true := by decide +kernel
theorem tested55496 : Done 55496 55497 := one at55496
theorem at55497 : job kept 55497 = true := by decide +kernel
theorem tested55497 : Done 55497 55498 := one at55497
theorem at55498 : job kept 55498 = true := by decide +kernel
theorem tested55498 : Done 55498 55499 := one at55498
theorem at55499 : job kept 55499 = true := by decide +kernel
theorem tested55499 : Done 55499 55500 := one at55499
theorem at55500 : job kept 55500 = true := by decide +kernel
theorem tested55500 : Done 55500 55501 := one at55500
theorem at55501 : job kept 55501 = true := by decide +kernel
theorem tested55501 : Done 55501 55502 := one at55501
theorem at55502 : batch kept 55502 2 = true := by decide +kernel
theorem tested55502 : Done 55502 55504 := lane at55502
theorem at55504p0 : part 55504 0 = true := by decide +kernel
theorem at55504p1 : part 55504 1 = true := by decide +kernel
theorem at55504p2 : part 55504 2 = true := by decide +kernel
theorem at55504p3 : part 55504 3 = true := by decide +kernel
theorem tested55504 : Done 55504 55505 := one (join at55504p0 at55504p1 at55504p2 at55504p3)
theorem at55505 : job kept 55505 = true := by decide +kernel
theorem tested55505 : Done 55505 55506 := one at55505
theorem at55506 : job kept 55506 = true := by decide +kernel
theorem tested55506 : Done 55506 55507 := one at55506
theorem at55507 : batch kept 55507 2 = true := by decide +kernel
theorem tested55507 : Done 55507 55509 := lane at55507
theorem at55509 : job kept 55509 = true := by decide +kernel
theorem tested55509 : Done 55509 55510 := one at55509
theorem at55510 : job kept 55510 = true := by decide +kernel
theorem tested55510 : Done 55510 55511 := one at55510
theorem at55511 : job kept 55511 = true := by decide +kernel
theorem tested55511 : Done 55511 55512 := one at55511
theorem at55512 : job kept 55512 = true := by decide +kernel
theorem tested55512 : Done 55512 55513 := one at55512
theorem at55513 : job kept 55513 = true := by decide +kernel
theorem tested55513 : Done 55513 55514 := one at55513
theorem at55514 : batch kept 55514 2 = true := by decide +kernel
theorem tested55514 : Done 55514 55516 := lane at55514
theorem at55516p0 : part 55516 0 = true := by decide +kernel
theorem at55516p1 : part 55516 1 = true := by decide +kernel
theorem at55516p2 : part 55516 2 = true := by decide +kernel
theorem at55516p3 : part 55516 3 = true := by decide +kernel
theorem tested55516 : Done 55516 55517 := one (join at55516p0 at55516p1 at55516p2 at55516p3)
theorem at55517 : job kept 55517 = true := by decide +kernel
theorem tested55517 : Done 55517 55518 := one at55517
theorem at55518 : job kept 55518 = true := by decide +kernel
theorem tested55518 : Done 55518 55519 := one at55518
theorem at55519 : job kept 55519 = true := by decide +kernel
theorem tested55519 : Done 55519 55520 := one at55519
theorem at55520 : job kept 55520 = true := by decide +kernel
theorem tested55520 : Done 55520 55521 := one at55520
theorem at55521 : job kept 55521 = true := by decide +kernel
theorem tested55521 : Done 55521 55522 := one at55521
theorem at55522 : batch kept 55522 2 = true := by decide +kernel
theorem tested55522 : Done 55522 55524 := lane at55522
theorem at55524 : job kept 55524 = true := by decide +kernel
theorem tested55524 : Done 55524 55525 := one at55524
theorem at55525 : job kept 55525 = true := by decide +kernel
theorem tested55525 : Done 55525 55526 := one at55525
theorem at55526 : batch kept 55526 2 = true := by decide +kernel
theorem tested55526 : Done 55526 55528 := lane at55526
theorem at55528 : job kept 55528 = true := by decide +kernel
theorem tested55528 : Done 55528 55529 := one at55528
theorem at55529 : job kept 55529 = true := by decide +kernel
theorem tested55529 : Done 55529 55530 := one at55529
theorem at55530 : job kept 55530 = true := by decide +kernel
theorem tested55530 : Done 55530 55531 := one at55530
theorem at55531 : job kept 55531 = true := by decide +kernel
theorem tested55531 : Done 55531 55532 := one at55531
theorem at55532 : batch kept 55532 2 = true := by decide +kernel
theorem tested55532 : Done 55532 55534 := lane at55532
theorem at55534 : job kept 55534 = true := by decide +kernel
theorem tested55534 : Done 55534 55535 := one at55534
theorem at55535 : job kept 55535 = true := by decide +kernel
theorem tested55535 : Done 55535 55536 := one at55535
theorem at55536 : job kept 55536 = true := by decide +kernel
theorem tested55536 : Done 55536 55537 := one at55536
theorem at55537p0 : part 55537 0 = true := by decide +kernel
theorem at55537p1 : part 55537 1 = true := by decide +kernel
theorem at55537p2 : part 55537 2 = true := by decide +kernel
theorem at55537p3 : part 55537 3 = true := by decide +kernel
theorem tested55537 : Done 55537 55538 := one (join at55537p0 at55537p1 at55537p2 at55537p3)
theorem at55538 : job kept 55538 = true := by decide +kernel
theorem tested55538 : Done 55538 55539 := one at55538

theorem page55298 : Done 55298 55539 :=
  (pair (pair (pair (pair (pair (pair (pair tested55298 (pair tested55300 tested55301)) (pair tested55302 (pair tested55303 tested55305))) (pair (pair tested55306 (pair tested55307 tested55308)) (pair tested55309 (pair tested55310 tested55312)))) (pair (pair (pair tested55313 (pair tested55314 tested55315)) (pair tested55316 (pair tested55317 tested55318))) (pair (pair tested55319 (pair tested55320 tested55321)) (pair (pair tested55322 tested55324) (pair tested55325 tested55327))))) (pair (pair (pair (pair tested55329 (pair tested55330 tested55331)) (pair tested55333 (pair tested55335 tested55336))) (pair (pair tested55337 (pair tested55338 tested55339)) (pair tested55340 (pair tested55341 tested55342)))) (pair (pair (pair tested55344 (pair tested55345 tested55346)) (pair tested55348 (pair tested55349 tested55350))) (pair (pair tested55351 (pair tested55352 tested55353)) (pair (pair tested55354 tested55355) (pair tested55356 tested55357)))))) (pair (pair (pair (pair (pair tested55359 (pair tested55360 tested55361)) (pair tested55362 (pair tested55363 tested55364))) (pair (pair tested55365 (pair tested55366 tested55367)) (pair tested55369 (pair tested55370 tested55372)))) (pair (pair (pair tested55373 (pair tested55374 tested55375)) (pair tested55376 (pair tested55377 tested55378))) (pair (pair tested55379 (pair tested55380 tested55381)) (pair (pair tested55382 tested55384) (pair tested55385 tested55386))))) (pair (pair (pair (pair tested55387 (pair tested55389 tested55390)) (pair tested55391 (pair tested55392 tested55393))) (pair (pair tested55394 (pair tested55396 tested55397)) (pair (pair tested55399 tested55400) (pair tested55401 tested55402)))) (pair (pair (pair tested55404 (pair tested55405 tested55406)) (pair tested55408 (pair tested55409 tested55410))) (pair (pair tested55411 (pair tested55412 tested55414)) (pair (pair tested55415 tested55416) (pair tested55417 tested55418))))))) (pair (pair (pair (pair (pair (pair tested55420 (pair tested55421 tested55423)) (pair tested55425 (pair tested55426 tested55427))) (pair (pair tested55428 (pair tested55429 tested55430)) (pair tested55432 (pair tested55433 tested55434)))) (pair (pair (pair tested55435 (pair tested55436 tested55438)) (pair tested55439 (pair tested55440 tested55441))) (pair (pair tested55442 (pair tested55444 tested55445)) (pair (pair tested55446 tested55447) (pair tested55449 tested55450))))) (pair (pair (pair (pair tested55451 (pair tested55453 tested55454)) (pair tested55455 (pair tested55456 tested55457))) (pair (pair tested55459 (pair tested55460 tested55461)) (pair (pair tested55462 tested55463) (pair tested55464 tested55465)))) (pair (pair (pair tested55466 (pair tested55468 tested55469)) (pair tested55470 (pair tested55471 tested55472))) (pair (pair tested55473 (pair tested55474 tested55475)) (pair (pair tested55476 tested55477) (pair tested55479 tested55480)))))) (pair (pair (pair (pair (pair tested55481 (pair tested55482 tested55483)) (pair tested55484 (pair tested55485 tested55486))) (pair (pair tested55487 (pair tested55488 tested55489)) (pair tested55490 (pair tested55491 tested55492)))) (pair (pair (pair tested55493 (pair tested55495 tested55496)) (pair tested55497 (pair tested55498 tested55499))) (pair (pair tested55500 (pair tested55501 tested55502)) (pair (pair tested55504 tested55505) (pair tested55506 tested55507))))) (pair (pair (pair (pair tested55509 (pair tested55510 tested55511)) (pair tested55512 (pair tested55513 tested55514))) (pair (pair tested55516 (pair tested55517 tested55518)) (pair (pair tested55519 tested55520) (pair tested55521 tested55522)))) (pair (pair (pair tested55524 (pair tested55525 tested55526)) (pair tested55528 (pair tested55529 tested55530))) (pair (pair tested55531 (pair tested55532 tested55534)) (pair (pair tested55535 tested55536) (pair tested55537 tested55538))))))))

end A366724.Junco
#print axioms A366724.Junco.page55298
