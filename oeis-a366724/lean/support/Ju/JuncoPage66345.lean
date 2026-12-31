import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at66345p0 : part 66345 0 = true := by decide +kernel
theorem at66345p1 : part 66345 1 = true := by decide +kernel
theorem at66345p2 : part 66345 2 = true := by decide +kernel
theorem at66345p3 : part 66345 3 = true := by decide +kernel
theorem tested66345 : Done 66345 66346 := one (join at66345p0 at66345p1 at66345p2 at66345p3)
theorem at66346 : job kept 66346 = true := by decide +kernel
theorem tested66346 : Done 66346 66347 := one at66346
theorem at66347 : batch kept 66347 2 = true := by decide +kernel
theorem tested66347 : Done 66347 66349 := lane at66347
theorem at66349 : batch kept 66349 2 = true := by decide +kernel
theorem tested66349 : Done 66349 66351 := lane at66349
theorem at66351 : job kept 66351 = true := by decide +kernel
theorem tested66351 : Done 66351 66352 := one at66351
theorem at66352 : job kept 66352 = true := by decide +kernel
theorem tested66352 : Done 66352 66353 := one at66352
theorem at66353 : job kept 66353 = true := by decide +kernel
theorem tested66353 : Done 66353 66354 := one at66353
theorem at66354 : job kept 66354 = true := by decide +kernel
theorem tested66354 : Done 66354 66355 := one at66354
theorem at66355 : job kept 66355 = true := by decide +kernel
theorem tested66355 : Done 66355 66356 := one at66355
theorem at66356 : batch kept 66356 2 = true := by decide +kernel
theorem tested66356 : Done 66356 66358 := lane at66356
theorem at66358 : batch kept 66358 2 = true := by decide +kernel
theorem tested66358 : Done 66358 66360 := lane at66358
theorem at66360 : job kept 66360 = true := by decide +kernel
theorem tested66360 : Done 66360 66361 := one at66360
theorem at66361p0 : part 66361 0 = true := by decide +kernel
theorem at66361p1 : part 66361 1 = true := by decide +kernel
theorem at66361p2 : part 66361 2 = true := by decide +kernel
theorem at66361p3 : part 66361 3 = true := by decide +kernel
theorem tested66361 : Done 66361 66362 := one (join at66361p0 at66361p1 at66361p2 at66361p3)
theorem at66362 : batch kept 66362 2 = true := by decide +kernel
theorem tested66362 : Done 66362 66364 := lane at66362
theorem at66364p0 : part 66364 0 = true := by decide +kernel
theorem at66364p1 : part 66364 1 = true := by decide +kernel
theorem at66364p2 : part 66364 2 = true := by decide +kernel
theorem at66364p3 : part 66364 3 = true := by decide +kernel
theorem tested66364 : Done 66364 66365 := one (join at66364p0 at66364p1 at66364p2 at66364p3)
theorem at66365 : job kept 66365 = true := by decide +kernel
theorem tested66365 : Done 66365 66366 := one at66365
theorem at66366 : job kept 66366 = true := by decide +kernel
theorem tested66366 : Done 66366 66367 := one at66366
theorem at66367 : batch kept 66367 2 = true := by decide +kernel
theorem tested66367 : Done 66367 66369 := lane at66367
theorem at66369p0 : part 66369 0 = true := by decide +kernel
theorem at66369p1 : part 66369 1 = true := by decide +kernel
theorem at66369p2 : part 66369 2 = true := by decide +kernel
theorem at66369p3 : part 66369 3 = true := by decide +kernel
theorem tested66369 : Done 66369 66370 := one (join at66369p0 at66369p1 at66369p2 at66369p3)
theorem at66370 : job kept 66370 = true := by decide +kernel
theorem tested66370 : Done 66370 66371 := one at66370
theorem at66371 : batch kept 66371 2 = true := by decide +kernel
theorem tested66371 : Done 66371 66373 := lane at66371
theorem at66373 : batch kept 66373 2 = true := by decide +kernel
theorem tested66373 : Done 66373 66375 := lane at66373
theorem at66375 : job kept 66375 = true := by decide +kernel
theorem tested66375 : Done 66375 66376 := one at66375
theorem at66376p0 : part 66376 0 = true := by decide +kernel
theorem at66376p1 : part 66376 1 = true := by decide +kernel
theorem at66376p2 : part 66376 2 = true := by decide +kernel
theorem at66376p3 : part 66376 3 = true := by decide +kernel
theorem tested66376 : Done 66376 66377 := one (join at66376p0 at66376p1 at66376p2 at66376p3)
theorem at66377 : batch kept 66377 2 = true := by decide +kernel
theorem tested66377 : Done 66377 66379 := lane at66377
theorem at66379 : job kept 66379 = true := by decide +kernel
theorem tested66379 : Done 66379 66380 := one at66379
theorem at66380 : batch kept 66380 2 = true := by decide +kernel
theorem tested66380 : Done 66380 66382 := lane at66380
theorem at66382 : job kept 66382 = true := by decide +kernel
theorem tested66382 : Done 66382 66383 := one at66382
theorem at66383 : job kept 66383 = true := by decide +kernel
theorem tested66383 : Done 66383 66384 := one at66383
theorem at66384 : job kept 66384 = true := by decide +kernel
theorem tested66384 : Done 66384 66385 := one at66384
theorem at66385p0 : part 66385 0 = true := by decide +kernel
theorem at66385p1 : part 66385 1 = true := by decide +kernel
theorem at66385p2 : part 66385 2 = true := by decide +kernel
theorem at66385p3 : part 66385 3 = true := by decide +kernel
theorem tested66385 : Done 66385 66386 := one (join at66385p0 at66385p1 at66385p2 at66385p3)
theorem at66386 : batch kept 66386 2 = true := by decide +kernel
theorem tested66386 : Done 66386 66388 := lane at66386
theorem at66388 : job kept 66388 = true := by decide +kernel
theorem tested66388 : Done 66388 66389 := one at66388
theorem at66389 : job kept 66389 = true := by decide +kernel
theorem tested66389 : Done 66389 66390 := one at66389
theorem at66390 : job kept 66390 = true := by decide +kernel
theorem tested66390 : Done 66390 66391 := one at66390
theorem at66391 : batch kept 66391 2 = true := by decide +kernel
theorem tested66391 : Done 66391 66393 := lane at66391
theorem at66393 : job kept 66393 = true := by decide +kernel
theorem tested66393 : Done 66393 66394 := one at66393
theorem at66394p0 : part 66394 0 = true := by decide +kernel
theorem at66394p1 : part 66394 1 = true := by decide +kernel
theorem at66394p2 : part 66394 2 = true := by decide +kernel
theorem at66394p3 : part 66394 3 = true := by decide +kernel
theorem tested66394 : Done 66394 66395 := one (join at66394p0 at66394p1 at66394p2 at66394p3)
theorem at66395 : job kept 66395 = true := by decide +kernel
theorem tested66395 : Done 66395 66396 := one at66395
theorem at66396 : job kept 66396 = true := by decide +kernel
theorem tested66396 : Done 66396 66397 := one at66396
theorem at66397 : batch kept 66397 2 = true := by decide +kernel
theorem tested66397 : Done 66397 66399 := lane at66397
theorem at66399 : job kept 66399 = true := by decide +kernel
theorem tested66399 : Done 66399 66400 := one at66399
theorem at66400 : job kept 66400 = true := by decide +kernel
theorem tested66400 : Done 66400 66401 := one at66400
theorem at66401 : job kept 66401 = true := by decide +kernel
theorem tested66401 : Done 66401 66402 := one at66401
theorem at66402 : batch kept 66402 2 = true := by decide +kernel
theorem tested66402 : Done 66402 66404 := lane at66402
theorem at66404 : batch kept 66404 2 = true := by decide +kernel
theorem tested66404 : Done 66404 66406 := lane at66404
theorem at66406 : job kept 66406 = true := by decide +kernel
theorem tested66406 : Done 66406 66407 := one at66406
theorem at66407 : job kept 66407 = true := by decide +kernel
theorem tested66407 : Done 66407 66408 := one at66407
theorem at66408 : job kept 66408 = true := by decide +kernel
theorem tested66408 : Done 66408 66409 := one at66408
theorem at66409p0 : part 66409 0 = true := by decide +kernel
theorem at66409p1 : part 66409 1 = true := by decide +kernel
theorem at66409p2 : part 66409 2 = true := by decide +kernel
theorem at66409p3 : part 66409 3 = true := by decide +kernel
theorem tested66409 : Done 66409 66410 := one (join at66409p0 at66409p1 at66409p2 at66409p3)
theorem at66410 : batch kept 66410 2 = true := by decide +kernel
theorem tested66410 : Done 66410 66412 := lane at66410
theorem at66412 : job kept 66412 = true := by decide +kernel
theorem tested66412 : Done 66412 66413 := one at66412
theorem at66413 : batch kept 66413 2 = true := by decide +kernel
theorem tested66413 : Done 66413 66415 := lane at66413
theorem at66415 : job kept 66415 = true := by decide +kernel
theorem tested66415 : Done 66415 66416 := one at66415
theorem at66416 : job kept 66416 = true := by decide +kernel
theorem tested66416 : Done 66416 66417 := one at66416
theorem at66417 : job kept 66417 = true := by decide +kernel
theorem tested66417 : Done 66417 66418 := one at66417
theorem at66418 : job kept 66418 = true := by decide +kernel
theorem tested66418 : Done 66418 66419 := one at66418
theorem at66419 : job kept 66419 = true := by decide +kernel
theorem tested66419 : Done 66419 66420 := one at66419
theorem at66420 : job kept 66420 = true := by decide +kernel
theorem tested66420 : Done 66420 66421 := one at66420
theorem at66421 : batch kept 66421 2 = true := by decide +kernel
theorem tested66421 : Done 66421 66423 := lane at66421
theorem at66423 : job kept 66423 = true := by decide +kernel
theorem tested66423 : Done 66423 66424 := one at66423
theorem at66424p0 : part 66424 0 = true := by decide +kernel
theorem at66424p1 : part 66424 1 = true := by decide +kernel
theorem at66424p2 : part 66424 2 = true := by decide +kernel
theorem at66424p3 : part 66424 3 = true := by decide +kernel
theorem tested66424 : Done 66424 66425 := one (join at66424p0 at66424p1 at66424p2 at66424p3)
theorem at66425 : job kept 66425 = true := by decide +kernel
theorem tested66425 : Done 66425 66426 := one at66425
theorem at66426 : job kept 66426 = true := by decide +kernel
theorem tested66426 : Done 66426 66427 := one at66426
theorem at66427 : batch kept 66427 2 = true := by decide +kernel
theorem tested66427 : Done 66427 66429 := lane at66427
theorem at66429 : job kept 66429 = true := by decide +kernel
theorem tested66429 : Done 66429 66430 := one at66429
theorem at66430 : job kept 66430 = true := by decide +kernel
theorem tested66430 : Done 66430 66431 := one at66430
theorem at66431 : job kept 66431 = true := by decide +kernel
theorem tested66431 : Done 66431 66432 := one at66431
theorem at66432 : job kept 66432 = true := by decide +kernel
theorem tested66432 : Done 66432 66433 := one at66432
theorem at66433 : job kept 66433 = true := by decide +kernel
theorem tested66433 : Done 66433 66434 := one at66433
theorem at66434 : batch kept 66434 2 = true := by decide +kernel
theorem tested66434 : Done 66434 66436 := lane at66434
theorem at66436p0 : part 66436 0 = true := by decide +kernel
theorem at66436p1 : part 66436 1 = true := by decide +kernel
theorem at66436p2 : part 66436 2 = true := by decide +kernel
theorem at66436p3 : part 66436 3 = true := by decide +kernel
theorem tested66436 : Done 66436 66437 := one (join at66436p0 at66436p1 at66436p2 at66436p3)
theorem at66437 : batch kept 66437 2 = true := by decide +kernel
theorem tested66437 : Done 66437 66439 := lane at66437
theorem at66439 : job kept 66439 = true := by decide +kernel
theorem tested66439 : Done 66439 66440 := one at66439
theorem at66440 : job kept 66440 = true := by decide +kernel
theorem tested66440 : Done 66440 66441 := one at66440
theorem at66441 : job kept 66441 = true := by decide +kernel
theorem tested66441 : Done 66441 66442 := one at66441
theorem at66442 : batch kept 66442 2 = true := by decide +kernel
theorem tested66442 : Done 66442 66444 := lane at66442
theorem at66444 : job kept 66444 = true := by decide +kernel
theorem tested66444 : Done 66444 66445 := one at66444
theorem at66445 : job kept 66445 = true := by decide +kernel
theorem tested66445 : Done 66445 66446 := one at66445
theorem at66446 : batch kept 66446 2 = true := by decide +kernel
theorem tested66446 : Done 66446 66448 := lane at66446
theorem at66448 : job kept 66448 = true := by decide +kernel
theorem tested66448 : Done 66448 66449 := one at66448
theorem at66449 : job kept 66449 = true := by decide +kernel
theorem tested66449 : Done 66449 66450 := one at66449
theorem at66450 : job kept 66450 = true := by decide +kernel
theorem tested66450 : Done 66450 66451 := one at66450
theorem at66451 : job kept 66451 = true := by decide +kernel
theorem tested66451 : Done 66451 66452 := one at66451
theorem at66452 : batch kept 66452 2 = true := by decide +kernel
theorem tested66452 : Done 66452 66454 := lane at66452
theorem at66454 : job kept 66454 = true := by decide +kernel
theorem tested66454 : Done 66454 66455 := one at66454
theorem at66455 : job kept 66455 = true := by decide +kernel
theorem tested66455 : Done 66455 66456 := one at66455
theorem at66456 : job kept 66456 = true := by decide +kernel
theorem tested66456 : Done 66456 66457 := one at66456
theorem at66457p0 : part 66457 0 = true := by decide +kernel
theorem at66457p1 : part 66457 1 = true := by decide +kernel
theorem at66457p2 : part 66457 2 = true := by decide +kernel
theorem at66457p3 : part 66457 3 = true := by decide +kernel
theorem tested66457 : Done 66457 66458 := one (join at66457p0 at66457p1 at66457p2 at66457p3)
theorem at66458 : batch kept 66458 2 = true := by decide +kernel
theorem tested66458 : Done 66458 66460 := lane at66458
theorem at66460p0 : part 66460 0 = true := by decide +kernel
theorem at66460p1 : part 66460 1 = true := by decide +kernel
theorem at66460p2 : part 66460 2 = true := by decide +kernel
theorem at66460p3 : part 66460 3 = true := by decide +kernel
theorem tested66460 : Done 66460 66461 := one (join at66460p0 at66460p1 at66460p2 at66460p3)
theorem at66461 : batch kept 66461 3 = true := by decide +kernel
theorem tested66461 : Done 66461 66464 := lane at66461
theorem at66464 : job kept 66464 = true := by decide +kernel
theorem tested66464 : Done 66464 66465 := one at66464
theorem at66465 : job kept 66465 = true := by decide +kernel
theorem tested66465 : Done 66465 66466 := one at66465
theorem at66466p0 : part 66466 0 = true := by decide +kernel
theorem at66466p1 : part 66466 1 = true := by decide +kernel
theorem at66466p2 : part 66466 2 = true := by decide +kernel
theorem at66466p3 : part 66466 3 = true := by decide +kernel
theorem tested66466 : Done 66466 66467 := one (join at66466p0 at66466p1 at66466p2 at66466p3)
theorem at66467 : batch kept 66467 2 = true := by decide +kernel
theorem tested66467 : Done 66467 66469 := lane at66467
theorem at66469 : batch kept 66469 2 = true := by decide +kernel
theorem tested66469 : Done 66469 66471 := lane at66469
theorem at66471 : job kept 66471 = true := by decide +kernel
theorem tested66471 : Done 66471 66472 := one at66471
theorem at66472 : job kept 66472 = true := by decide +kernel
theorem tested66472 : Done 66472 66473 := one at66472
theorem at66473 : job kept 66473 = true := by decide +kernel
theorem tested66473 : Done 66473 66474 := one at66473
theorem at66474 : job kept 66474 = true := by decide +kernel
theorem tested66474 : Done 66474 66475 := one at66474
theorem at66475 : batch kept 66475 2 = true := by decide +kernel
theorem tested66475 : Done 66475 66477 := lane at66475
theorem at66477 : job kept 66477 = true := by decide +kernel
theorem tested66477 : Done 66477 66478 := one at66477
theorem at66478 : job kept 66478 = true := by decide +kernel
theorem tested66478 : Done 66478 66479 := one at66478
theorem at66479 : job kept 66479 = true := by decide +kernel
theorem tested66479 : Done 66479 66480 := one at66479
theorem at66480 : job kept 66480 = true := by decide +kernel
theorem tested66480 : Done 66480 66481 := one at66480
theorem at66481p0 : part 66481 0 = true := by decide +kernel
theorem at66481p1 : part 66481 1 = true := by decide +kernel
theorem at66481p2 : part 66481 2 = true := by decide +kernel
theorem at66481p3 : part 66481 3 = true := by decide +kernel
theorem tested66481 : Done 66481 66482 := one (join at66481p0 at66481p1 at66481p2 at66481p3)
theorem at66482 : batch kept 66482 2 = true := by decide +kernel
theorem tested66482 : Done 66482 66484 := lane at66482
theorem at66484p0 : part 66484 0 = true := by decide +kernel
theorem at66484p1 : part 66484 1 = true := by decide +kernel
theorem at66484p2 : part 66484 2 = true := by decide +kernel
theorem at66484p3 : part 66484 3 = true := by decide +kernel
theorem tested66484 : Done 66484 66485 := one (join at66484p0 at66484p1 at66484p2 at66484p3)
theorem at66485 : batch kept 66485 2 = true := by decide +kernel
theorem tested66485 : Done 66485 66487 := lane at66485
theorem at66487 : batch kept 66487 2 = true := by decide +kernel
theorem tested66487 : Done 66487 66489 := lane at66487
theorem at66489 : job kept 66489 = true := by decide +kernel
theorem tested66489 : Done 66489 66490 := one at66489
theorem at66490 : job kept 66490 = true := by decide +kernel
theorem tested66490 : Done 66490 66491 := one at66490
theorem at66491 : job kept 66491 = true := by decide +kernel
theorem tested66491 : Done 66491 66492 := one at66491
theorem at66492 : job kept 66492 = true := by decide +kernel
theorem tested66492 : Done 66492 66493 := one at66492
theorem at66493 : batch kept 66493 2 = true := by decide +kernel
theorem tested66493 : Done 66493 66495 := lane at66493
theorem at66495 : job kept 66495 = true := by decide +kernel
theorem tested66495 : Done 66495 66496 := one at66495
theorem at66496p0 : part 66496 0 = true := by decide +kernel
theorem at66496p1 : part 66496 1 = true := by decide +kernel
theorem at66496p2 : part 66496 2 = true := by decide +kernel
theorem at66496p3 : part 66496 3 = true := by decide +kernel
theorem tested66496 : Done 66496 66497 := one (join at66496p0 at66496p1 at66496p2 at66496p3)
theorem at66497 : batch kept 66497 2 = true := by decide +kernel
theorem tested66497 : Done 66497 66499 := lane at66497
theorem at66499 : job kept 66499 = true := by decide +kernel
theorem tested66499 : Done 66499 66500 := one at66499
theorem at66500 : batch kept 66500 2 = true := by decide +kernel
theorem tested66500 : Done 66500 66502 := lane at66500
theorem at66502 : job kept 66502 = true := by decide +kernel
theorem tested66502 : Done 66502 66503 := one at66502
theorem at66503 : job kept 66503 = true := by decide +kernel
theorem tested66503 : Done 66503 66504 := one at66503
theorem at66504 : job kept 66504 = true := by decide +kernel
theorem tested66504 : Done 66504 66505 := one at66504
theorem at66505p0 : part 66505 0 = true := by decide +kernel
theorem at66505p1 : part 66505 1 = true := by decide +kernel
theorem at66505p2 : part 66505 2 = true := by decide +kernel
theorem at66505p3 : part 66505 3 = true := by decide +kernel
theorem tested66505 : Done 66505 66506 := one (join at66505p0 at66505p1 at66505p2 at66505p3)
theorem at66506 : batch kept 66506 2 = true := by decide +kernel
theorem tested66506 : Done 66506 66508 := lane at66506
theorem at66508 : job kept 66508 = true := by decide +kernel
theorem tested66508 : Done 66508 66509 := one at66508
theorem at66509 : batch kept 66509 2 = true := by decide +kernel
theorem tested66509 : Done 66509 66511 := lane at66509
theorem at66511 : batch kept 66511 2 = true := by decide +kernel
theorem tested66511 : Done 66511 66513 := lane at66511
theorem at66513 : job kept 66513 = true := by decide +kernel
theorem tested66513 : Done 66513 66514 := one at66513
theorem at66514 : job kept 66514 = true := by decide +kernel
theorem tested66514 : Done 66514 66515 := one at66514
theorem at66515 : job kept 66515 = true := by decide +kernel
theorem tested66515 : Done 66515 66516 := one at66515
theorem at66516p0 : part 66516 0 = true := by decide +kernel
theorem at66516p1 : part 66516 1 = true := by decide +kernel
theorem at66516p2 : part 66516 2 = true := by decide +kernel
theorem at66516p3 : part 66516 3 = true := by decide +kernel
theorem tested66516 : Done 66516 66517 := one (join at66516p0 at66516p1 at66516p2 at66516p3)
theorem at66517 : batch kept 66517 3 = true := by decide +kernel
theorem tested66517 : Done 66517 66520 := lane at66517
theorem at66520p0 : part 66520 0 = true := by decide +kernel
theorem at66520p1 : part 66520 1 = true := by decide +kernel
theorem at66520p2 : part 66520 2 = true := by decide +kernel
theorem at66520p3 : part 66520 3 = true := by decide +kernel
theorem tested66520 : Done 66520 66521 := one (join at66520p0 at66520p1 at66520p2 at66520p3)
theorem at66521 : job kept 66521 = true := by decide +kernel
theorem tested66521 : Done 66521 66522 := one at66521
theorem at66522 : job kept 66522 = true := by decide +kernel
theorem tested66522 : Done 66522 66523 := one at66522
theorem at66523 : batch kept 66523 2 = true := by decide +kernel
theorem tested66523 : Done 66523 66525 := lane at66523
theorem at66525 : job kept 66525 = true := by decide +kernel
theorem tested66525 : Done 66525 66526 := one at66525
theorem at66526 : job kept 66526 = true := by decide +kernel
theorem tested66526 : Done 66526 66527 := one at66526
theorem at66527 : batch kept 66527 2 = true := by decide +kernel
theorem tested66527 : Done 66527 66529 := lane at66527
theorem at66529p0 : part 66529 0 = true := by decide +kernel
theorem at66529p1 : part 66529 1 = true := by decide +kernel
theorem at66529p2 : part 66529 2 = true := by decide +kernel
theorem at66529p3 : part 66529 3 = true := by decide +kernel
theorem tested66529 : Done 66529 66530 := one (join at66529p0 at66529p1 at66529p2 at66529p3)
theorem at66530 : batch kept 66530 2 = true := by decide +kernel
theorem tested66530 : Done 66530 66532 := lane at66530
theorem at66532 : job kept 66532 = true := by decide +kernel
theorem tested66532 : Done 66532 66533 := one at66532
theorem at66533 : job kept 66533 = true := by decide +kernel
theorem tested66533 : Done 66533 66534 := one at66533
theorem at66534 : job kept 66534 = true := by decide +kernel
theorem tested66534 : Done 66534 66535 := one at66534
theorem at66535 : job kept 66535 = true := by decide +kernel
theorem tested66535 : Done 66535 66536 := one at66535
theorem at66536 : job kept 66536 = true := by decide +kernel
theorem tested66536 : Done 66536 66537 := one at66536
theorem at66537 : job kept 66537 = true := by decide +kernel
theorem tested66537 : Done 66537 66538 := one at66537
theorem at66538 : batch kept 66538 2 = true := by decide +kernel
theorem tested66538 : Done 66538 66540 := lane at66538
theorem at66540 : job kept 66540 = true := by decide +kernel
theorem tested66540 : Done 66540 66541 := one at66540
theorem at66541 : job kept 66541 = true := by decide +kernel
theorem tested66541 : Done 66541 66542 := one at66541
theorem at66542 : batch kept 66542 2 = true := by decide +kernel
theorem tested66542 : Done 66542 66544 := lane at66542
theorem at66544p0 : part 66544 0 = true := by decide +kernel
theorem at66544p1 : part 66544 1 = true := by decide +kernel
theorem at66544p2 : part 66544 2 = true := by decide +kernel
theorem at66544p3 : part 66544 3 = true := by decide +kernel
theorem tested66544 : Done 66544 66545 := one (join at66544p0 at66544p1 at66544p2 at66544p3)
theorem at66545 : job kept 66545 = true := by decide +kernel
theorem tested66545 : Done 66545 66546 := one at66545
theorem at66546 : job kept 66546 = true := by decide +kernel
theorem tested66546 : Done 66546 66547 := one at66546
theorem at66547 : batch kept 66547 2 = true := by decide +kernel
theorem tested66547 : Done 66547 66549 := lane at66547
theorem at66549 : job kept 66549 = true := by decide +kernel
theorem tested66549 : Done 66549 66550 := one at66549
theorem at66550 : job kept 66550 = true := by decide +kernel
theorem tested66550 : Done 66550 66551 := one at66550
theorem at66551 : batch kept 66551 2 = true := by decide +kernel
theorem tested66551 : Done 66551 66553 := lane at66551
theorem at66553 : job kept 66553 = true := by decide +kernel
theorem tested66553 : Done 66553 66554 := one at66553
theorem at66554 : batch kept 66554 2 = true := by decide +kernel
theorem tested66554 : Done 66554 66556 := lane at66554
theorem at66556p0 : part 66556 0 = true := by decide +kernel
theorem at66556p1 : part 66556 1 = true := by decide +kernel
theorem at66556p2 : part 66556 2 = true := by decide +kernel
theorem at66556p3 : part 66556 3 = true := by decide +kernel
theorem tested66556 : Done 66556 66557 := one (join at66556p0 at66556p1 at66556p2 at66556p3)
theorem at66557 : batch kept 66557 2 = true := by decide +kernel
theorem tested66557 : Done 66557 66559 := lane at66557
theorem at66559 : batch kept 66559 2 = true := by decide +kernel
theorem tested66559 : Done 66559 66561 := lane at66559
theorem at66561 : job kept 66561 = true := by decide +kernel
theorem tested66561 : Done 66561 66562 := one at66561
theorem at66562 : job kept 66562 = true := by decide +kernel
theorem tested66562 : Done 66562 66563 := one at66562
theorem at66563 : job kept 66563 = true := by decide +kernel
theorem tested66563 : Done 66563 66564 := one at66563
theorem at66564 : job kept 66564 = true := by decide +kernel
theorem tested66564 : Done 66564 66565 := one at66564
theorem at66565 : job kept 66565 = true := by decide +kernel
theorem tested66565 : Done 66565 66566 := one at66565
theorem at66566 : batch kept 66566 2 = true := by decide +kernel
theorem tested66566 : Done 66566 66568 := lane at66566
theorem at66568 : job kept 66568 = true := by decide +kernel
theorem tested66568 : Done 66568 66569 := one at66568
theorem at66569 : job kept 66569 = true := by decide +kernel
theorem tested66569 : Done 66569 66570 := one at66569
theorem at66570 : job kept 66570 = true := by decide +kernel
theorem tested66570 : Done 66570 66571 := one at66570
theorem at66571 : job kept 66571 = true := by decide +kernel
theorem tested66571 : Done 66571 66572 := one at66571
theorem at66572 : batch kept 66572 2 = true := by decide +kernel
theorem tested66572 : Done 66572 66574 := lane at66572
theorem at66574 : job kept 66574 = true := by decide +kernel
theorem tested66574 : Done 66574 66575 := one at66574
theorem at66575 : job kept 66575 = true := by decide +kernel
theorem tested66575 : Done 66575 66576 := one at66575
theorem at66576 : job kept 66576 = true := by decide +kernel
theorem tested66576 : Done 66576 66577 := one at66576
theorem at66577 : job kept 66577 = true := by decide +kernel
theorem tested66577 : Done 66577 66578 := one at66577
theorem at66578 : batch kept 66578 2 = true := by decide +kernel
theorem tested66578 : Done 66578 66580 := lane at66578
theorem at66580 : job kept 66580 = true := by decide +kernel
theorem tested66580 : Done 66580 66581 := one at66580
theorem at66581 : batch kept 66581 2 = true := by decide +kernel
theorem tested66581 : Done 66581 66583 := lane at66581
theorem at66583 : batch kept 66583 2 = true := by decide +kernel
theorem tested66583 : Done 66583 66585 := lane at66583
theorem at66585 : job kept 66585 = true := by decide +kernel
theorem tested66585 : Done 66585 66586 := one at66585
theorem at66586p0 : part 66586 0 = true := by decide +kernel
theorem at66586p1 : part 66586 1 = true := by decide +kernel
theorem at66586p2 : part 66586 2 = true := by decide +kernel
theorem at66586p3 : part 66586 3 = true := by decide +kernel
theorem tested66586 : Done 66586 66587 := one (join at66586p0 at66586p1 at66586p2 at66586p3)
theorem at66587 : batch kept 66587 2 = true := by decide +kernel
theorem tested66587 : Done 66587 66589 := lane at66587
theorem at66589 : batch kept 66589 2 = true := by decide +kernel
theorem tested66589 : Done 66589 66591 := lane at66589
theorem at66591 : job kept 66591 = true := by decide +kernel
theorem tested66591 : Done 66591 66592 := one at66591
theorem at66592 : job kept 66592 = true := by decide +kernel
theorem tested66592 : Done 66592 66593 := one at66592
theorem at66593 : job kept 66593 = true := by decide +kernel
theorem tested66593 : Done 66593 66594 := one at66593
theorem at66594 : job kept 66594 = true := by decide +kernel
theorem tested66594 : Done 66594 66595 := one at66594
theorem at66595 : batch kept 66595 2 = true := by decide +kernel
theorem tested66595 : Done 66595 66597 := lane at66595
theorem at66597 : job kept 66597 = true := by decide +kernel
theorem tested66597 : Done 66597 66598 := one at66597
theorem at66598 : batch kept 66598 2 = true := by decide +kernel
theorem tested66598 : Done 66598 66600 := lane at66598
theorem at66600 : job kept 66600 = true := by decide +kernel
theorem tested66600 : Done 66600 66601 := one at66600
theorem at66601p0 : part 66601 0 = true := by decide +kernel
theorem at66601p1 : part 66601 1 = true := by decide +kernel
theorem at66601p2 : part 66601 2 = true := by decide +kernel
theorem at66601p3 : part 66601 3 = true := by decide +kernel
theorem tested66601 : Done 66601 66602 := one (join at66601p0 at66601p1 at66601p2 at66601p3)
theorem at66602 : batch kept 66602 2 = true := by decide +kernel
theorem tested66602 : Done 66602 66604 := lane at66602
theorem at66604p0 : part 66604 0 = true := by decide +kernel
theorem at66604p1 : part 66604 1 = true := by decide +kernel
theorem at66604p2 : part 66604 2 = true := by decide +kernel
theorem at66604p3 : part 66604 3 = true := by decide +kernel
theorem tested66604 : Done 66604 66605 := one (join at66604p0 at66604p1 at66604p2 at66604p3)
theorem at66605 : job kept 66605 = true := by decide +kernel
theorem tested66605 : Done 66605 66606 := one at66605
theorem at66606 : job kept 66606 = true := by decide +kernel
theorem tested66606 : Done 66606 66607 := one at66606
theorem at66607 : batch kept 66607 2 = true := by decide +kernel
theorem tested66607 : Done 66607 66609 := lane at66607
theorem at66609 : job kept 66609 = true := by decide +kernel
theorem tested66609 : Done 66609 66610 := one at66609
theorem at66610 : job kept 66610 = true := by decide +kernel
theorem tested66610 : Done 66610 66611 := one at66610
theorem at66611 : batch kept 66611 2 = true := by decide +kernel
theorem tested66611 : Done 66611 66613 := lane at66611
theorem at66613 : batch kept 66613 2 = true := by decide +kernel
theorem tested66613 : Done 66613 66615 := lane at66613
theorem at66615 : job kept 66615 = true := by decide +kernel
theorem tested66615 : Done 66615 66616 := one at66615
theorem at66616p0 : part 66616 0 = true := by decide +kernel
theorem at66616p1 : part 66616 1 = true := by decide +kernel
theorem at66616p2 : part 66616 2 = true := by decide +kernel
theorem at66616p3 : part 66616 3 = true := by decide +kernel
theorem tested66616 : Done 66616 66617 := one (join at66616p0 at66616p1 at66616p2 at66616p3)
theorem at66617 : batch kept 66617 2 = true := by decide +kernel
theorem tested66617 : Done 66617 66619 := lane at66617
theorem at66619 : job kept 66619 = true := by decide +kernel
theorem tested66619 : Done 66619 66620 := one at66619
theorem at66620 : job kept 66620 = true := by decide +kernel
theorem tested66620 : Done 66620 66621 := one at66620
theorem at66621 : job kept 66621 = true := by decide +kernel
theorem tested66621 : Done 66621 66622 := one at66621
theorem at66622 : batch kept 66622 2 = true := by decide +kernel
theorem tested66622 : Done 66622 66624 := lane at66622
theorem at66624 : job kept 66624 = true := by decide +kernel
theorem tested66624 : Done 66624 66625 := one at66624
theorem at66625p0 : part 66625 0 = true := by decide +kernel
theorem at66625p1 : part 66625 1 = true := by decide +kernel
theorem at66625p2 : part 66625 2 = true := by decide +kernel
theorem at66625p3 : part 66625 3 = true := by decide +kernel
theorem tested66625 : Done 66625 66626 := one (join at66625p0 at66625p1 at66625p2 at66625p3)
theorem at66626 : batch kept 66626 2 = true := by decide +kernel
theorem tested66626 : Done 66626 66628 := lane at66626
theorem at66628 : job kept 66628 = true := by decide +kernel
theorem tested66628 : Done 66628 66629 := one at66628
theorem at66629 : batch kept 66629 2 = true := by decide +kernel
theorem tested66629 : Done 66629 66631 := lane at66629
theorem at66631 : batch kept 66631 2 = true := by decide +kernel
theorem tested66631 : Done 66631 66633 := lane at66631
theorem at66633 : job kept 66633 = true := by decide +kernel
theorem tested66633 : Done 66633 66634 := one at66633
theorem at66634p0 : part 66634 0 = true := by decide +kernel
theorem at66634p1 : part 66634 1 = true := by decide +kernel
theorem at66634p2 : part 66634 2 = true := by decide +kernel
theorem at66634p3 : part 66634 3 = true := by decide +kernel
theorem tested66634 : Done 66634 66635 := one (join at66634p0 at66634p1 at66634p2 at66634p3)

theorem page66345 : Done 66345 66635 :=
  (pair (pair (pair (pair (pair (pair (pair tested66345 (pair tested66346 tested66347)) (pair tested66349 (pair tested66351 tested66352))) (pair (pair tested66353 (pair tested66354 tested66355)) (pair (pair tested66356 tested66358) (pair tested66360 tested66361)))) (pair (pair (pair tested66362 (pair tested66364 tested66365)) (pair (pair tested66366 tested66367) (pair tested66369 tested66370))) (pair (pair tested66371 (pair tested66373 tested66375)) (pair (pair tested66376 tested66377) (pair tested66379 tested66380))))) (pair (pair (pair (pair tested66382 (pair tested66383 tested66384)) (pair (pair tested66385 tested66386) (pair tested66388 tested66389))) (pair (pair tested66390 (pair tested66391 tested66393)) (pair (pair tested66394 tested66395) (pair tested66396 tested66397)))) (pair (pair (pair tested66399 (pair tested66400 tested66401)) (pair (pair tested66402 tested66404) (pair tested66406 tested66407))) (pair (pair tested66408 (pair tested66409 tested66410)) (pair (pair tested66412 tested66413) (pair tested66415 tested66416)))))) (pair (pair (pair (pair (pair tested66417 (pair tested66418 tested66419)) (pair tested66420 (pair tested66421 tested66423))) (pair (pair tested66424 (pair tested66425 tested66426)) (pair (pair tested66427 tested66429) (pair tested66430 tested66431)))) (pair (pair (pair tested66432 (pair tested66433 tested66434)) (pair (pair tested66436 tested66437) (pair tested66439 tested66440))) (pair (pair tested66441 (pair tested66442 tested66444)) (pair (pair tested66445 tested66446) (pair tested66448 tested66449))))) (pair (pair (pair (pair tested66450 (pair tested66451 tested66452)) (pair (pair tested66454 tested66455) (pair tested66456 tested66457))) (pair (pair tested66458 (pair tested66460 tested66461)) (pair (pair tested66464 tested66465) (pair tested66466 tested66467)))) (pair (pair (pair tested66469 (pair tested66471 tested66472)) (pair (pair tested66473 tested66474) (pair tested66475 tested66477))) (pair (pair tested66478 (pair tested66479 tested66480)) (pair (pair tested66481 tested66482) (pair tested66484 tested66485))))))) (pair (pair (pair (pair (pair (pair tested66487 (pair tested66489 tested66490)) (pair tested66491 (pair tested66492 tested66493))) (pair (pair tested66495 (pair tested66496 tested66497)) (pair (pair tested66499 tested66500) (pair tested66502 tested66503)))) (pair (pair (pair tested66504 (pair tested66505 tested66506)) (pair (pair tested66508 tested66509) (pair tested66511 tested66513))) (pair (pair tested66514 (pair tested66515 tested66516)) (pair (pair tested66517 tested66520) (pair tested66521 tested66522))))) (pair (pair (pair (pair tested66523 (pair tested66525 tested66526)) (pair (pair tested66527 tested66529) (pair tested66530 tested66532))) (pair (pair tested66533 (pair tested66534 tested66535)) (pair (pair tested66536 tested66537) (pair tested66538 tested66540)))) (pair (pair (pair tested66541 (pair tested66542 tested66544)) (pair (pair tested66545 tested66546) (pair tested66547 tested66549))) (pair (pair tested66550 (pair tested66551 tested66553)) (pair (pair tested66554 tested66556) (pair tested66557 tested66559)))))) (pair (pair (pair (pair (pair tested66561 (pair tested66562 tested66563)) (pair (pair tested66564 tested66565) (pair tested66566 tested66568))) (pair (pair tested66569 (pair tested66570 tested66571)) (pair (pair tested66572 tested66574) (pair tested66575 tested66576)))) (pair (pair (pair tested66577 (pair tested66578 tested66580)) (pair (pair tested66581 tested66583) (pair tested66585 tested66586))) (pair (pair tested66587 (pair tested66589 tested66591)) (pair (pair tested66592 tested66593) (pair tested66594 tested66595))))) (pair (pair (pair (pair tested66597 (pair tested66598 tested66600)) (pair (pair tested66601 tested66602) (pair tested66604 tested66605))) (pair (pair tested66606 (pair tested66607 tested66609)) (pair (pair tested66610 tested66611) (pair tested66613 tested66615)))) (pair (pair (pair tested66616 (pair tested66617 tested66619)) (pair (pair tested66620 tested66621) (pair tested66622 tested66624))) (pair (pair tested66625 (pair tested66626 tested66628)) (pair (pair tested66629 tested66631) (pair tested66633 tested66634))))))))

end A366724.Junco
#print axioms A366724.Junco.page66345
