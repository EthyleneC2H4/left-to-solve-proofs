import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at69365 : batch kept 69365 2 = true := by decide +kernel
theorem tested69365 : Done 69365 69367 := lane at69365
theorem at69367 : batch kept 69367 2 = true := by decide +kernel
theorem tested69367 : Done 69367 69369 := lane at69367
theorem at69369p0 : part 69369 0 = true := by decide +kernel
theorem at69369p1 : part 69369 1 = true := by decide +kernel
theorem at69369p2 : part 69369 2 = true := by decide +kernel
theorem at69369p3 : part 69369 3 = true := by decide +kernel
theorem tested69369 : Done 69369 69370 := one (join at69369p0 at69369p1 at69369p2 at69369p3)
theorem at69370 : job kept 69370 = true := by decide +kernel
theorem tested69370 : Done 69370 69371 := one at69370
theorem at69371 : job kept 69371 = true := by decide +kernel
theorem tested69371 : Done 69371 69372 := one at69371
theorem at69372 : job kept 69372 = true := by decide +kernel
theorem tested69372 : Done 69372 69373 := one at69372
theorem at69373 : batch kept 69373 3 = true := by decide +kernel
theorem tested69373 : Done 69373 69376 := lane at69373
theorem at69376p0 : part 69376 0 = true := by decide +kernel
theorem at69376p1 : part 69376 1 = true := by decide +kernel
theorem at69376p2 : part 69376 2 = true := by decide +kernel
theorem at69376p3 : part 69376 3 = true := by decide +kernel
theorem tested69376 : Done 69376 69377 := one (join at69376p0 at69376p1 at69376p2 at69376p3)
theorem at69377 : batch kept 69377 2 = true := by decide +kernel
theorem tested69377 : Done 69377 69379 := lane at69377
theorem at69379 : job kept 69379 = true := by decide +kernel
theorem tested69379 : Done 69379 69380 := one at69379
theorem at69380 : batch kept 69380 2 = true := by decide +kernel
theorem tested69380 : Done 69380 69382 := lane at69380
theorem at69382 : batch kept 69382 2 = true := by decide +kernel
theorem tested69382 : Done 69382 69384 := lane at69382
theorem at69384 : job kept 69384 = true := by decide +kernel
theorem tested69384 : Done 69384 69385 := one at69384
theorem at69385p0 : part 69385 0 = true := by decide +kernel
theorem at69385p1 : part 69385 1 = true := by decide +kernel
theorem at69385p2 : part 69385 2 = true := by decide +kernel
theorem at69385p3 : part 69385 3 = true := by decide +kernel
theorem tested69385 : Done 69385 69386 := one (join at69385p0 at69385p1 at69385p2 at69385p3)
theorem at69386 : batch kept 69386 2 = true := by decide +kernel
theorem tested69386 : Done 69386 69388 := lane at69386
theorem at69388 : job kept 69388 = true := by decide +kernel
theorem tested69388 : Done 69388 69389 := one at69388
theorem at69389 : batch kept 69389 2 = true := by decide +kernel
theorem tested69389 : Done 69389 69391 := lane at69389
theorem at69391 : batch kept 69391 2 = true := by decide +kernel
theorem tested69391 : Done 69391 69393 := lane at69391
theorem at69393 : job kept 69393 = true := by decide +kernel
theorem tested69393 : Done 69393 69394 := one at69393
theorem at69394 : job kept 69394 = true := by decide +kernel
theorem tested69394 : Done 69394 69395 := one at69394
theorem at69395 : job kept 69395 = true := by decide +kernel
theorem tested69395 : Done 69395 69396 := one at69395
theorem at69396 : job kept 69396 = true := by decide +kernel
theorem tested69396 : Done 69396 69397 := one at69396
theorem at69397 : batch kept 69397 2 = true := by decide +kernel
theorem tested69397 : Done 69397 69399 := lane at69397
theorem at69399 : job kept 69399 = true := by decide +kernel
theorem tested69399 : Done 69399 69400 := one at69399
theorem at69400p0 : part 69400 0 = true := by decide +kernel
theorem at69400p1 : part 69400 1 = true := by decide +kernel
theorem at69400p2 : part 69400 2 = true := by decide +kernel
theorem at69400p3 : part 69400 3 = true := by decide +kernel
theorem tested69400 : Done 69400 69401 := one (join at69400p0 at69400p1 at69400p2 at69400p3)
theorem at69401 : batch kept 69401 2 = true := by decide +kernel
theorem tested69401 : Done 69401 69403 := lane at69401
theorem at69403 : batch kept 69403 2 = true := by decide +kernel
theorem tested69403 : Done 69403 69405 := lane at69403
theorem at69405 : job kept 69405 = true := by decide +kernel
theorem tested69405 : Done 69405 69406 := one at69405
theorem at69406p0 : part 69406 0 = true := by decide +kernel
theorem at69406p1 : part 69406 1 = true := by decide +kernel
theorem at69406p2 : part 69406 2 = true := by decide +kernel
theorem at69406p3 : part 69406 3 = true := by decide +kernel
theorem tested69406 : Done 69406 69407 := one (join at69406p0 at69406p1 at69406p2 at69406p3)
theorem at69407 : batch kept 69407 2 = true := by decide +kernel
theorem tested69407 : Done 69407 69409 := lane at69407
theorem at69409p0 : part 69409 0 = true := by decide +kernel
theorem at69409p1 : part 69409 1 = true := by decide +kernel
theorem at69409p2 : part 69409 2 = true := by decide +kernel
theorem at69409p3 : part 69409 3 = true := by decide +kernel
theorem tested69409 : Done 69409 69410 := one (join at69409p0 at69409p1 at69409p2 at69409p3)
theorem at69410 : batch kept 69410 2 = true := by decide +kernel
theorem tested69410 : Done 69410 69412 := lane at69410
theorem at69412 : job kept 69412 = true := by decide +kernel
theorem tested69412 : Done 69412 69413 := one at69412
theorem at69413 : job kept 69413 = true := by decide +kernel
theorem tested69413 : Done 69413 69414 := one at69413
theorem at69414 : job kept 69414 = true := by decide +kernel
theorem tested69414 : Done 69414 69415 := one at69414
theorem at69415 : batch kept 69415 2 = true := by decide +kernel
theorem tested69415 : Done 69415 69417 := lane at69415
theorem at69417 : job kept 69417 = true := by decide +kernel
theorem tested69417 : Done 69417 69418 := one at69417
theorem at69418 : job kept 69418 = true := by decide +kernel
theorem tested69418 : Done 69418 69419 := one at69418
theorem at69419 : job kept 69419 = true := by decide +kernel
theorem tested69419 : Done 69419 69420 := one at69419
theorem at69420 : job kept 69420 = true := by decide +kernel
theorem tested69420 : Done 69420 69421 := one at69420
theorem at69421 : job kept 69421 = true := by decide +kernel
theorem tested69421 : Done 69421 69422 := one at69421
theorem at69422 : batch kept 69422 2 = true := by decide +kernel
theorem tested69422 : Done 69422 69424 := lane at69422
theorem at69424 : job kept 69424 = true := by decide +kernel
theorem tested69424 : Done 69424 69425 := one at69424
theorem at69425 : job kept 69425 = true := by decide +kernel
theorem tested69425 : Done 69425 69426 := one at69425
theorem at69426 : job kept 69426 = true := by decide +kernel
theorem tested69426 : Done 69426 69427 := one at69426
theorem at69427 : batch kept 69427 2 = true := by decide +kernel
theorem tested69427 : Done 69427 69429 := lane at69427
theorem at69429 : job kept 69429 = true := by decide +kernel
theorem tested69429 : Done 69429 69430 := one at69429
theorem at69430 : job kept 69430 = true := by decide +kernel
theorem tested69430 : Done 69430 69431 := one at69430
theorem at69431 : job kept 69431 = true := by decide +kernel
theorem tested69431 : Done 69431 69432 := one at69431
theorem at69432 : job kept 69432 = true := by decide +kernel
theorem tested69432 : Done 69432 69433 := one at69432
theorem at69433 : job kept 69433 = true := by decide +kernel
theorem tested69433 : Done 69433 69434 := one at69433
theorem at69434 : batch kept 69434 2 = true := by decide +kernel
theorem tested69434 : Done 69434 69436 := lane at69434
theorem at69436 : job kept 69436 = true := by decide +kernel
theorem tested69436 : Done 69436 69437 := one at69436
theorem at69437 : batch kept 69437 2 = true := by decide +kernel
theorem tested69437 : Done 69437 69439 := lane at69437
theorem at69439 : job kept 69439 = true := by decide +kernel
theorem tested69439 : Done 69439 69440 := one at69439
theorem at69440 : job kept 69440 = true := by decide +kernel
theorem tested69440 : Done 69440 69441 := one at69440
theorem at69441p0 : part 69441 0 = true := by decide +kernel
theorem at69441p1 : part 69441 1 = true := by decide +kernel
theorem at69441p2 : part 69441 2 = true := by decide +kernel
theorem at69441p3 : part 69441 3 = true := by decide +kernel
theorem tested69441 : Done 69441 69442 := one (join at69441p0 at69441p1 at69441p2 at69441p3)
theorem at69442 : job kept 69442 = true := by decide +kernel
theorem tested69442 : Done 69442 69443 := one at69442
theorem at69443 : job kept 69443 = true := by decide +kernel
theorem tested69443 : Done 69443 69444 := one at69443
theorem at69444 : job kept 69444 = true := by decide +kernel
theorem tested69444 : Done 69444 69445 := one at69444
theorem at69445 : batch kept 69445 2 = true := by decide +kernel
theorem tested69445 : Done 69445 69447 := lane at69445
theorem at69447 : job kept 69447 = true := by decide +kernel
theorem tested69447 : Done 69447 69448 := one at69447
theorem at69448 : job kept 69448 = true := by decide +kernel
theorem tested69448 : Done 69448 69449 := one at69448
theorem at69449 : job kept 69449 = true := by decide +kernel
theorem tested69449 : Done 69449 69450 := one at69449
theorem at69450 : job kept 69450 = true := by decide +kernel
theorem tested69450 : Done 69450 69451 := one at69450
theorem at69451 : batch kept 69451 2 = true := by decide +kernel
theorem tested69451 : Done 69451 69453 := lane at69451
theorem at69453 : job kept 69453 = true := by decide +kernel
theorem tested69453 : Done 69453 69454 := one at69453
theorem at69454 : job kept 69454 = true := by decide +kernel
theorem tested69454 : Done 69454 69455 := one at69454
theorem at69455 : job kept 69455 = true := by decide +kernel
theorem tested69455 : Done 69455 69456 := one at69455
theorem at69456 : job kept 69456 = true := by decide +kernel
theorem tested69456 : Done 69456 69457 := one at69456
theorem at69457 : job kept 69457 = true := by decide +kernel
theorem tested69457 : Done 69457 69458 := one at69457
theorem at69458 : batch kept 69458 2 = true := by decide +kernel
theorem tested69458 : Done 69458 69460 := lane at69458
theorem at69460p0 : part 69460 0 = true := by decide +kernel
theorem at69460p1 : part 69460 1 = true := by decide +kernel
theorem at69460p2 : part 69460 2 = true := by decide +kernel
theorem at69460p3 : part 69460 3 = true := by decide +kernel
theorem tested69460 : Done 69460 69461 := one (join at69460p0 at69460p1 at69460p2 at69460p3)
theorem at69461 : batch kept 69461 2 = true := by decide +kernel
theorem tested69461 : Done 69461 69463 := lane at69461
theorem at69463 : batch kept 69463 2 = true := by decide +kernel
theorem tested69463 : Done 69463 69465 := lane at69463
theorem at69465 : job kept 69465 = true := by decide +kernel
theorem tested69465 : Done 69465 69466 := one at69465
theorem at69466 : job kept 69466 = true := by decide +kernel
theorem tested69466 : Done 69466 69467 := one at69466
theorem at69467 : batch kept 69467 2 = true := by decide +kernel
theorem tested69467 : Done 69467 69469 := lane at69467
theorem at69469 : job kept 69469 = true := by decide +kernel
theorem tested69469 : Done 69469 69470 := one at69469
theorem at69470 : batch kept 69470 2 = true := by decide +kernel
theorem tested69470 : Done 69470 69472 := lane at69470
theorem at69472 : job kept 69472 = true := by decide +kernel
theorem tested69472 : Done 69472 69473 := one at69472
theorem at69473 : job kept 69473 = true := by decide +kernel
theorem tested69473 : Done 69473 69474 := one at69473
theorem at69474 : job kept 69474 = true := by decide +kernel
theorem tested69474 : Done 69474 69475 := one at69474
theorem at69475 : job kept 69475 = true := by decide +kernel
theorem tested69475 : Done 69475 69476 := one at69475
theorem at69476 : job kept 69476 = true := by decide +kernel
theorem tested69476 : Done 69476 69477 := one at69476
theorem at69477 : job kept 69477 = true := by decide +kernel
theorem tested69477 : Done 69477 69478 := one at69477
theorem at69478 : batch kept 69478 2 = true := by decide +kernel
theorem tested69478 : Done 69478 69480 := lane at69478
theorem at69480 : job kept 69480 = true := by decide +kernel
theorem tested69480 : Done 69480 69481 := one at69480
theorem at69481p0 : part 69481 0 = true := by decide +kernel
theorem at69481p1 : part 69481 1 = true := by decide +kernel
theorem at69481p2 : part 69481 2 = true := by decide +kernel
theorem at69481p3 : part 69481 3 = true := by decide +kernel
theorem tested69481 : Done 69481 69482 := one (join at69481p0 at69481p1 at69481p2 at69481p3)
theorem at69482 : batch kept 69482 2 = true := by decide +kernel
theorem tested69482 : Done 69482 69484 := lane at69482
theorem at69484p0 : part 69484 0 = true := by decide +kernel
theorem at69484p1 : part 69484 1 = true := by decide +kernel
theorem at69484p2 : part 69484 2 = true := by decide +kernel
theorem at69484p3 : part 69484 3 = true := by decide +kernel
theorem tested69484 : Done 69484 69485 := one (join at69484p0 at69484p1 at69484p2 at69484p3)
theorem at69485 : batch kept 69485 2 = true := by decide +kernel
theorem tested69485 : Done 69485 69487 := lane at69485
theorem at69487 : batch kept 69487 2 = true := by decide +kernel
theorem tested69487 : Done 69487 69489 := lane at69487
theorem at69489 : job kept 69489 = true := by decide +kernel
theorem tested69489 : Done 69489 69490 := one at69489
theorem at69490 : job kept 69490 = true := by decide +kernel
theorem tested69490 : Done 69490 69491 := one at69490
theorem at69491 : batch kept 69491 2 = true := by decide +kernel
theorem tested69491 : Done 69491 69493 := lane at69491
theorem at69493 : batch kept 69493 2 = true := by decide +kernel
theorem tested69493 : Done 69493 69495 := lane at69493
theorem at69495 : job kept 69495 = true := by decide +kernel
theorem tested69495 : Done 69495 69496 := one at69495
theorem at69496 : job kept 69496 = true := by decide +kernel
theorem tested69496 : Done 69496 69497 := one at69496
theorem at69497 : batch kept 69497 2 = true := by decide +kernel
theorem tested69497 : Done 69497 69499 := lane at69497
theorem at69499 : batch kept 69499 2 = true := by decide +kernel
theorem tested69499 : Done 69499 69501 := lane at69499
theorem at69501 : job kept 69501 = true := by decide +kernel
theorem tested69501 : Done 69501 69502 := one at69501
theorem at69502 : job kept 69502 = true := by decide +kernel
theorem tested69502 : Done 69502 69503 := one at69502
theorem at69503 : job kept 69503 = true := by decide +kernel
theorem tested69503 : Done 69503 69504 := one at69503
theorem at69504p0 : part 69504 0 = true := by decide +kernel
theorem at69504p1 : part 69504 1 = true := by decide +kernel
theorem at69504p2 : part 69504 2 = true := by decide +kernel
theorem at69504p3 : part 69504 3 = true := by decide +kernel
theorem tested69504 : Done 69504 69505 := one (join at69504p0 at69504p1 at69504p2 at69504p3)
theorem at69505p0 : part 69505 0 = true := by decide +kernel
theorem at69505p1 : part 69505 1 = true := by decide +kernel
theorem at69505p2 : part 69505 2 = true := by decide +kernel
theorem at69505p3 : part 69505 3 = true := by decide +kernel
theorem tested69505 : Done 69505 69506 := one (join at69505p0 at69505p1 at69505p2 at69505p3)
theorem at69506 : batch kept 69506 2 = true := by decide +kernel
theorem tested69506 : Done 69506 69508 := lane at69506
theorem at69508 : job kept 69508 = true := by decide +kernel
theorem tested69508 : Done 69508 69509 := one at69508
theorem at69509 : batch kept 69509 2 = true := by decide +kernel
theorem tested69509 : Done 69509 69511 := lane at69509
theorem at69511 : job kept 69511 = true := by decide +kernel
theorem tested69511 : Done 69511 69512 := one at69511
theorem at69512 : job kept 69512 = true := by decide +kernel
theorem tested69512 : Done 69512 69513 := one at69512
theorem at69513 : job kept 69513 = true := by decide +kernel
theorem tested69513 : Done 69513 69514 := one at69513
theorem at69514 : job kept 69514 = true := by decide +kernel
theorem tested69514 : Done 69514 69515 := one at69514
theorem at69515 : job kept 69515 = true := by decide +kernel
theorem tested69515 : Done 69515 69516 := one at69515
theorem at69516 : job kept 69516 = true := by decide +kernel
theorem tested69516 : Done 69516 69517 := one at69516
theorem at69517 : batch kept 69517 2 = true := by decide +kernel
theorem tested69517 : Done 69517 69519 := lane at69517
theorem at69519 : job kept 69519 = true := by decide +kernel
theorem tested69519 : Done 69519 69520 := one at69519
theorem at69520 : job kept 69520 = true := by decide +kernel
theorem tested69520 : Done 69520 69521 := one at69520
theorem at69521 : batch kept 69521 2 = true := by decide +kernel
theorem tested69521 : Done 69521 69523 := lane at69521
theorem at69523 : batch kept 69523 2 = true := by decide +kernel
theorem tested69523 : Done 69523 69525 := lane at69523
theorem at69525 : job kept 69525 = true := by decide +kernel
theorem tested69525 : Done 69525 69526 := one at69525
theorem at69526p0 : part 69526 0 = true := by decide +kernel
theorem at69526p1 : part 69526 1 = true := by decide +kernel
theorem at69526p2 : part 69526 2 = true := by decide +kernel
theorem at69526p3 : part 69526 3 = true := by decide +kernel
theorem tested69526 : Done 69526 69527 := one (join at69526p0 at69526p1 at69526p2 at69526p3)
theorem at69527 : batch kept 69527 2 = true := by decide +kernel
theorem tested69527 : Done 69527 69529 := lane at69527
theorem at69529p0 : part 69529 0 = true := by decide +kernel
theorem at69529p1 : part 69529 1 = true := by decide +kernel
theorem at69529p2 : part 69529 2 = true := by decide +kernel
theorem at69529p3 : part 69529 3 = true := by decide +kernel
theorem tested69529 : Done 69529 69530 := one (join at69529p0 at69529p1 at69529p2 at69529p3)
theorem at69530 : batch kept 69530 2 = true := by decide +kernel
theorem tested69530 : Done 69530 69532 := lane at69530
theorem at69532 : job kept 69532 = true := by decide +kernel
theorem tested69532 : Done 69532 69533 := one at69532
theorem at69533 : batch kept 69533 2 = true := by decide +kernel
theorem tested69533 : Done 69533 69535 := lane at69533
theorem at69535 : batch kept 69535 2 = true := by decide +kernel
theorem tested69535 : Done 69535 69537 := lane at69535
theorem at69537 : job kept 69537 = true := by decide +kernel
theorem tested69537 : Done 69537 69538 := one at69537
theorem at69538 : batch kept 69538 2 = true := by decide +kernel
theorem tested69538 : Done 69538 69540 := lane at69538
theorem at69540 : job kept 69540 = true := by decide +kernel
theorem tested69540 : Done 69540 69541 := one at69540
theorem at69541 : batch kept 69541 3 = true := by decide +kernel
theorem tested69541 : Done 69541 69544 := lane at69541
theorem at69544p0 : part 69544 0 = true := by decide +kernel
theorem at69544p1 : part 69544 1 = true := by decide +kernel
theorem at69544p2 : part 69544 2 = true := by decide +kernel
theorem at69544p3 : part 69544 3 = true := by decide +kernel
theorem tested69544 : Done 69544 69545 := one (join at69544p0 at69544p1 at69544p2 at69544p3)
theorem at69545 : job kept 69545 = true := by decide +kernel
theorem tested69545 : Done 69545 69546 := one at69545
theorem at69546 : job kept 69546 = true := by decide +kernel
theorem tested69546 : Done 69546 69547 := one at69546
theorem at69547 : batch kept 69547 2 = true := by decide +kernel
theorem tested69547 : Done 69547 69549 := lane at69547
theorem at69549 : job kept 69549 = true := by decide +kernel
theorem tested69549 : Done 69549 69550 := one at69549
theorem at69550 : job kept 69550 = true := by decide +kernel
theorem tested69550 : Done 69550 69551 := one at69550
theorem at69551 : batch kept 69551 2 = true := by decide +kernel
theorem tested69551 : Done 69551 69553 := lane at69551
theorem at69553p0 : part 69553 0 = true := by decide +kernel
theorem at69553p1 : part 69553 1 = true := by decide +kernel
theorem at69553p2 : part 69553 2 = true := by decide +kernel
theorem at69553p3 : part 69553 3 = true := by decide +kernel
theorem tested69553 : Done 69553 69554 := one (join at69553p0 at69553p1 at69553p2 at69553p3)
theorem at69554 : batch kept 69554 2 = true := by decide +kernel
theorem tested69554 : Done 69554 69556 := lane at69554
theorem at69556p0 : part 69556 0 = true := by decide +kernel
theorem at69556p1 : part 69556 1 = true := by decide +kernel
theorem at69556p2 : part 69556 2 = true := by decide +kernel
theorem at69556p3 : part 69556 3 = true := by decide +kernel
theorem tested69556 : Done 69556 69557 := one (join at69556p0 at69556p1 at69556p2 at69556p3)
theorem at69557 : batch kept 69557 2 = true := by decide +kernel
theorem tested69557 : Done 69557 69559 := lane at69557
theorem at69559 : job kept 69559 = true := by decide +kernel
theorem tested69559 : Done 69559 69560 := one at69559
theorem at69560 : job kept 69560 = true := by decide +kernel
theorem tested69560 : Done 69560 69561 := one at69560
theorem at69561p0 : part 69561 0 = true := by decide +kernel
theorem at69561p1 : part 69561 1 = true := by decide +kernel
theorem at69561p2 : part 69561 2 = true := by decide +kernel
theorem at69561p3 : part 69561 3 = true := by decide +kernel
theorem tested69561 : Done 69561 69562 := one (join at69561p0 at69561p1 at69561p2 at69561p3)
theorem at69562 : batch kept 69562 2 = true := by decide +kernel
theorem tested69562 : Done 69562 69564 := lane at69562
theorem at69564 : job kept 69564 = true := by decide +kernel
theorem tested69564 : Done 69564 69565 := one at69564
theorem at69565 : job kept 69565 = true := by decide +kernel
theorem tested69565 : Done 69565 69566 := one at69565
theorem at69566 : batch kept 69566 2 = true := by decide +kernel
theorem tested69566 : Done 69566 69568 := lane at69566
theorem at69568 : job kept 69568 = true := by decide +kernel
theorem tested69568 : Done 69568 69569 := one at69568
theorem at69569 : batch kept 69569 2 = true := by decide +kernel
theorem tested69569 : Done 69569 69571 := lane at69569
theorem at69571 : batch kept 69571 2 = true := by decide +kernel
theorem tested69571 : Done 69571 69573 := lane at69571
theorem at69573 : job kept 69573 = true := by decide +kernel
theorem tested69573 : Done 69573 69574 := one at69573
theorem at69574p0 : part 69574 0 = true := by decide +kernel
theorem at69574p1 : part 69574 1 = true := by decide +kernel
theorem at69574p2 : part 69574 2 = true := by decide +kernel
theorem at69574p3 : part 69574 3 = true := by decide +kernel
theorem tested69574 : Done 69574 69575 := one (join at69574p0 at69574p1 at69574p2 at69574p3)
theorem at69575 : job kept 69575 = true := by decide +kernel
theorem tested69575 : Done 69575 69576 := one at69575
theorem at69576 : job kept 69576 = true := by decide +kernel
theorem tested69576 : Done 69576 69577 := one at69576
theorem at69577 : job kept 69577 = true := by decide +kernel
theorem tested69577 : Done 69577 69578 := one at69577
theorem at69578 : batch kept 69578 2 = true := by decide +kernel
theorem tested69578 : Done 69578 69580 := lane at69578
theorem at69580 : job kept 69580 = true := by decide +kernel
theorem tested69580 : Done 69580 69581 := one at69580
theorem at69581 : batch kept 69581 2 = true := by decide +kernel
theorem tested69581 : Done 69581 69583 := lane at69581
theorem at69583 : batch kept 69583 2 = true := by decide +kernel
theorem tested69583 : Done 69583 69585 := lane at69583
theorem at69585 : job kept 69585 = true := by decide +kernel
theorem tested69585 : Done 69585 69586 := one at69585
theorem at69586p0 : part 69586 0 = true := by decide +kernel
theorem at69586p1 : part 69586 1 = true := by decide +kernel
theorem at69586p2 : part 69586 2 = true := by decide +kernel
theorem at69586p3 : part 69586 3 = true := by decide +kernel
theorem tested69586 : Done 69586 69587 := one (join at69586p0 at69586p1 at69586p2 at69586p3)
theorem at69587 : job kept 69587 = true := by decide +kernel
theorem tested69587 : Done 69587 69588 := one at69587
theorem at69588 : job kept 69588 = true := by decide +kernel
theorem tested69588 : Done 69588 69589 := one at69588
theorem at69589 : job kept 69589 = true := by decide +kernel
theorem tested69589 : Done 69589 69590 := one at69589
theorem at69590 : batch kept 69590 2 = true := by decide +kernel
theorem tested69590 : Done 69590 69592 := lane at69590
theorem at69592 : job kept 69592 = true := by decide +kernel
theorem tested69592 : Done 69592 69593 := one at69592
theorem at69593 : job kept 69593 = true := by decide +kernel
theorem tested69593 : Done 69593 69594 := one at69593
theorem at69594 : job kept 69594 = true := by decide +kernel
theorem tested69594 : Done 69594 69595 := one at69594
theorem at69595 : job kept 69595 = true := by decide +kernel
theorem tested69595 : Done 69595 69596 := one at69595
theorem at69596 : batch kept 69596 2 = true := by decide +kernel
theorem tested69596 : Done 69596 69598 := lane at69596
theorem at69598 : batch kept 69598 2 = true := by decide +kernel
theorem tested69598 : Done 69598 69600 := lane at69598
theorem at69600 : job kept 69600 = true := by decide +kernel
theorem tested69600 : Done 69600 69601 := one at69600
theorem at69601p0 : part 69601 0 = true := by decide +kernel
theorem at69601p1 : part 69601 1 = true := by decide +kernel
theorem at69601p2 : part 69601 2 = true := by decide +kernel
theorem at69601p3 : part 69601 3 = true := by decide +kernel
theorem tested69601 : Done 69601 69602 := one (join at69601p0 at69601p1 at69601p2 at69601p3)
theorem at69602 : batch kept 69602 2 = true := by decide +kernel
theorem tested69602 : Done 69602 69604 := lane at69602
theorem at69604p0 : part 69604 0 = true := by decide +kernel
theorem at69604p1 : part 69604 1 = true := by decide +kernel
theorem at69604p2 : part 69604 2 = true := by decide +kernel
theorem at69604p3 : part 69604 3 = true := by decide +kernel
theorem tested69604 : Done 69604 69605 := one (join at69604p0 at69604p1 at69604p2 at69604p3)
theorem at69605 : batch kept 69605 2 = true := by decide +kernel
theorem tested69605 : Done 69605 69607 := lane at69605
theorem at69607 : batch kept 69607 2 = true := by decide +kernel
theorem tested69607 : Done 69607 69609 := lane at69607
theorem at69609p0 : part 69609 0 = true := by decide +kernel
theorem at69609p1 : part 69609 1 = true := by decide +kernel
theorem at69609p2 : part 69609 2 = true := by decide +kernel
theorem at69609p3 : part 69609 3 = true := by decide +kernel
theorem tested69609 : Done 69609 69610 := one (join at69609p0 at69609p1 at69609p2 at69609p3)
theorem at69610 : job kept 69610 = true := by decide +kernel
theorem tested69610 : Done 69610 69611 := one at69610
theorem at69611 : batch kept 69611 2 = true := by decide +kernel
theorem tested69611 : Done 69611 69613 := lane at69611
theorem at69613 : batch kept 69613 3 = true := by decide +kernel
theorem tested69613 : Done 69613 69616 := lane at69613
theorem at69616p0 : part 69616 0 = true := by decide +kernel
theorem at69616p1 : part 69616 1 = true := by decide +kernel
theorem at69616p2 : part 69616 2 = true := by decide +kernel
theorem at69616p3 : part 69616 3 = true := by decide +kernel
theorem tested69616 : Done 69616 69617 := one (join at69616p0 at69616p1 at69616p2 at69616p3)
theorem at69617 : batch kept 69617 2 = true := by decide +kernel
theorem tested69617 : Done 69617 69619 := lane at69617
theorem at69619 : batch kept 69619 2 = true := by decide +kernel
theorem tested69619 : Done 69619 69621 := lane at69619
theorem at69621 : job kept 69621 = true := by decide +kernel
theorem tested69621 : Done 69621 69622 := one at69621
theorem at69622 : batch kept 69622 2 = true := by decide +kernel
theorem tested69622 : Done 69622 69624 := lane at69622
theorem at69624 : job kept 69624 = true := by decide +kernel
theorem tested69624 : Done 69624 69625 := one at69624
theorem at69625p0 : part 69625 0 = true := by decide +kernel
theorem at69625p1 : part 69625 1 = true := by decide +kernel
theorem at69625p2 : part 69625 2 = true := by decide +kernel
theorem at69625p3 : part 69625 3 = true := by decide +kernel
theorem tested69625 : Done 69625 69626 := one (join at69625p0 at69625p1 at69625p2 at69625p3)
theorem at69626 : batch kept 69626 2 = true := by decide +kernel
theorem tested69626 : Done 69626 69628 := lane at69626
theorem at69628 : job kept 69628 = true := by decide +kernel
theorem tested69628 : Done 69628 69629 := one at69628
theorem at69629 : job kept 69629 = true := by decide +kernel
theorem tested69629 : Done 69629 69630 := one at69629
theorem at69630 : job kept 69630 = true := by decide +kernel
theorem tested69630 : Done 69630 69631 := one at69630
theorem at69631 : job kept 69631 = true := by decide +kernel
theorem tested69631 : Done 69631 69632 := one at69631
theorem at69632 : batch kept 69632 2 = true := by decide +kernel
theorem tested69632 : Done 69632 69634 := lane at69632
theorem at69634 : job kept 69634 = true := by decide +kernel
theorem tested69634 : Done 69634 69635 := one at69634
theorem at69635 : job kept 69635 = true := by decide +kernel
theorem tested69635 : Done 69635 69636 := one at69635
theorem at69636 : job kept 69636 = true := by decide +kernel
theorem tested69636 : Done 69636 69637 := one at69636
theorem at69637 : batch kept 69637 2 = true := by decide +kernel
theorem tested69637 : Done 69637 69639 := lane at69637
theorem at69639 : job kept 69639 = true := by decide +kernel
theorem tested69639 : Done 69639 69640 := one at69639
theorem at69640 : job kept 69640 = true := by decide +kernel
theorem tested69640 : Done 69640 69641 := one at69640
theorem at69641 : job kept 69641 = true := by decide +kernel
theorem tested69641 : Done 69641 69642 := one at69641
theorem at69642 : batch kept 69642 2 = true := by decide +kernel
theorem tested69642 : Done 69642 69644 := lane at69642
theorem at69644 : batch kept 69644 2 = true := by decide +kernel
theorem tested69644 : Done 69644 69646 := lane at69644
theorem at69646 : job kept 69646 = true := by decide +kernel
theorem tested69646 : Done 69646 69647 := one at69646
theorem at69647 : batch kept 69647 2 = true := by decide +kernel
theorem tested69647 : Done 69647 69649 := lane at69647
theorem at69649p0 : part 69649 0 = true := by decide +kernel
theorem at69649p1 : part 69649 1 = true := by decide +kernel
theorem at69649p2 : part 69649 2 = true := by decide +kernel
theorem at69649p3 : part 69649 3 = true := by decide +kernel
theorem tested69649 : Done 69649 69650 := one (join at69649p0 at69649p1 at69649p2 at69649p3)
theorem at69650 : batch kept 69650 2 = true := by decide +kernel
theorem tested69650 : Done 69650 69652 := lane at69650
theorem at69652 : job kept 69652 = true := by decide +kernel
theorem tested69652 : Done 69652 69653 := one at69652
theorem at69653 : batch kept 69653 2 = true := by decide +kernel
theorem tested69653 : Done 69653 69655 := lane at69653
theorem at69655 : job kept 69655 = true := by decide +kernel
theorem tested69655 : Done 69655 69656 := one at69655
theorem at69656 : job kept 69656 = true := by decide +kernel
theorem tested69656 : Done 69656 69657 := one at69656
theorem at69657 : job kept 69657 = true := by decide +kernel
theorem tested69657 : Done 69657 69658 := one at69657
theorem at69658 : job kept 69658 = true := by decide +kernel
theorem tested69658 : Done 69658 69659 := one at69658
theorem at69659 : batch kept 69659 2 = true := by decide +kernel
theorem tested69659 : Done 69659 69661 := lane at69659
theorem at69661 : batch kept 69661 2 = true := by decide +kernel
theorem tested69661 : Done 69661 69663 := lane at69661
theorem at69663 : job kept 69663 = true := by decide +kernel
theorem tested69663 : Done 69663 69664 := one at69663
theorem at69664 : job kept 69664 = true := by decide +kernel
theorem tested69664 : Done 69664 69665 := one at69664
theorem at69665 : job kept 69665 = true := by decide +kernel
theorem tested69665 : Done 69665 69666 := one at69665
theorem at69666 : job kept 69666 = true := by decide +kernel
theorem tested69666 : Done 69666 69667 := one at69666
theorem at69667 : batch kept 69667 3 = true := by decide +kernel
theorem tested69667 : Done 69667 69670 := lane at69667
theorem at69670 : job kept 69670 = true := by decide +kernel
theorem tested69670 : Done 69670 69671 := one at69670
theorem at69671 : batch kept 69671 2 = true := by decide +kernel
theorem tested69671 : Done 69671 69673 := lane at69671
theorem at69673p0 : part 69673 0 = true := by decide +kernel
theorem at69673p1 : part 69673 1 = true := by decide +kernel
theorem at69673p2 : part 69673 2 = true := by decide +kernel
theorem at69673p3 : part 69673 3 = true := by decide +kernel
theorem tested69673 : Done 69673 69674 := one (join at69673p0 at69673p1 at69673p2 at69673p3)
theorem at69674 : batch kept 69674 2 = true := by decide +kernel
theorem tested69674 : Done 69674 69676 := lane at69674
theorem at69676 : job kept 69676 = true := by decide +kernel
theorem tested69676 : Done 69676 69677 := one at69676
theorem at69677 : job kept 69677 = true := by decide +kernel
theorem tested69677 : Done 69677 69678 := one at69677

theorem page69365 : Done 69365 69678 :=
  (pair (pair (pair (pair (pair (pair (pair tested69365 (pair tested69367 tested69369)) (pair (pair tested69370 tested69371) (pair tested69372 tested69373))) (pair (pair tested69376 (pair tested69377 tested69379)) (pair (pair tested69380 tested69382) (pair tested69384 tested69385)))) (pair (pair (pair tested69386 (pair tested69388 tested69389)) (pair (pair tested69391 tested69393) (pair tested69394 tested69395))) (pair (pair tested69396 (pair tested69397 tested69399)) (pair (pair tested69400 tested69401) (pair tested69403 tested69405))))) (pair (pair (pair (pair tested69406 (pair tested69407 tested69409)) (pair (pair tested69410 tested69412) (pair tested69413 tested69414))) (pair (pair tested69415 (pair tested69417 tested69418)) (pair (pair tested69419 tested69420) (pair tested69421 tested69422)))) (pair (pair (pair tested69424 (pair tested69425 tested69426)) (pair (pair tested69427 tested69429) (pair tested69430 tested69431))) (pair (pair (pair tested69432 tested69433) (pair tested69434 tested69436)) (pair (pair tested69437 tested69439) (pair tested69440 tested69441)))))) (pair (pair (pair (pair (pair tested69442 (pair tested69443 tested69444)) (pair (pair tested69445 tested69447) (pair tested69448 tested69449))) (pair (pair tested69450 (pair tested69451 tested69453)) (pair (pair tested69454 tested69455) (pair tested69456 tested69457)))) (pair (pair (pair tested69458 (pair tested69460 tested69461)) (pair (pair tested69463 tested69465) (pair tested69466 tested69467))) (pair (pair tested69469 (pair tested69470 tested69472)) (pair (pair tested69473 tested69474) (pair tested69475 tested69476))))) (pair (pair (pair (pair tested69477 (pair tested69478 tested69480)) (pair (pair tested69481 tested69482) (pair tested69484 tested69485))) (pair (pair tested69487 (pair tested69489 tested69490)) (pair (pair tested69491 tested69493) (pair tested69495 tested69496)))) (pair (pair (pair tested69497 (pair tested69499 tested69501)) (pair (pair tested69502 tested69503) (pair tested69504 tested69505))) (pair (pair (pair tested69506 tested69508) (pair tested69509 tested69511)) (pair (pair tested69512 tested69513) (pair tested69514 tested69515))))))) (pair (pair (pair (pair (pair (pair tested69516 (pair tested69517 tested69519)) (pair (pair tested69520 tested69521) (pair tested69523 tested69525))) (pair (pair tested69526 (pair tested69527 tested69529)) (pair (pair tested69530 tested69532) (pair tested69533 tested69535)))) (pair (pair (pair tested69537 (pair tested69538 tested69540)) (pair (pair tested69541 tested69544) (pair tested69545 tested69546))) (pair (pair tested69547 (pair tested69549 tested69550)) (pair (pair tested69551 tested69553) (pair tested69554 tested69556))))) (pair (pair (pair (pair tested69557 (pair tested69559 tested69560)) (pair (pair tested69561 tested69562) (pair tested69564 tested69565))) (pair (pair tested69566 (pair tested69568 tested69569)) (pair (pair tested69571 tested69573) (pair tested69574 tested69575)))) (pair (pair (pair tested69576 (pair tested69577 tested69578)) (pair (pair tested69580 tested69581) (pair tested69583 tested69585))) (pair (pair (pair tested69586 tested69587) (pair tested69588 tested69589)) (pair (pair tested69590 tested69592) (pair tested69593 tested69594)))))) (pair (pair (pair (pair (pair tested69595 (pair tested69596 tested69598)) (pair (pair tested69600 tested69601) (pair tested69602 tested69604))) (pair (pair tested69605 (pair tested69607 tested69609)) (pair (pair tested69610 tested69611) (pair tested69613 tested69616)))) (pair (pair (pair tested69617 (pair tested69619 tested69621)) (pair (pair tested69622 tested69624) (pair tested69625 tested69626))) (pair (pair (pair tested69628 tested69629) (pair tested69630 tested69631)) (pair (pair tested69632 tested69634) (pair tested69635 tested69636))))) (pair (pair (pair (pair tested69637 (pair tested69639 tested69640)) (pair (pair tested69641 tested69642) (pair tested69644 tested69646))) (pair (pair tested69647 (pair tested69649 tested69650)) (pair (pair tested69652 tested69653) (pair tested69655 tested69656)))) (pair (pair (pair tested69657 (pair tested69658 tested69659)) (pair (pair tested69661 tested69663) (pair tested69664 tested69665))) (pair (pair (pair tested69666 tested69667) (pair tested69670 tested69671)) (pair (pair tested69673 tested69674) (pair tested69676 tested69677))))))))

end A366724.Junco
#print axioms A366724.Junco.page69365
