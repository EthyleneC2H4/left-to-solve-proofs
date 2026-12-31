import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at42406 : job kept 42406 = true := by decide +kernel
theorem tested42406 : Done 42406 42407 := one at42406
theorem at42407 : job kept 42407 = true := by decide +kernel
theorem tested42407 : Done 42407 42408 := one at42407
theorem at42408 : job kept 42408 = true := by decide +kernel
theorem tested42408 : Done 42408 42409 := one at42408
theorem at42409p0 : part 42409 0 = true := by decide +kernel
theorem at42409p1 : part 42409 1 = true := by decide +kernel
theorem at42409p2 : part 42409 2 = true := by decide +kernel
theorem at42409p3 : part 42409 3 = true := by decide +kernel
theorem tested42409 : Done 42409 42410 := one (join at42409p0 at42409p1 at42409p2 at42409p3)
theorem at42410 : batch kept 42410 2 = true := by decide +kernel
theorem tested42410 : Done 42410 42412 := lane at42410
theorem at42412p0 : part 42412 0 = true := by decide +kernel
theorem at42412p1 : part 42412 1 = true := by decide +kernel
theorem at42412p2 : part 42412 2 = true := by decide +kernel
theorem at42412p3 : part 42412 3 = true := by decide +kernel
theorem tested42412 : Done 42412 42413 := one (join at42412p0 at42412p1 at42412p2 at42412p3)
theorem at42413 : job kept 42413 = true := by decide +kernel
theorem tested42413 : Done 42413 42414 := one at42413
theorem at42414p0 : part 42414 0 = true := by decide +kernel
theorem at42414p1 : part 42414 1 = true := by decide +kernel
theorem at42414p2 : part 42414 2 = true := by decide +kernel
theorem at42414p3 : part 42414 3 = true := by decide +kernel
theorem tested42414 : Done 42414 42415 := one (join at42414p0 at42414p1 at42414p2 at42414p3)
theorem at42415 : job kept 42415 = true := by decide +kernel
theorem tested42415 : Done 42415 42416 := one at42415
theorem at42416 : job kept 42416 = true := by decide +kernel
theorem tested42416 : Done 42416 42417 := one at42416
theorem at42417 : job kept 42417 = true := by decide +kernel
theorem tested42417 : Done 42417 42418 := one at42417
theorem at42418 : job kept 42418 = true := by decide +kernel
theorem tested42418 : Done 42418 42419 := one at42418
theorem at42419 : job kept 42419 = true := by decide +kernel
theorem tested42419 : Done 42419 42420 := one at42419
theorem at42420 : job kept 42420 = true := by decide +kernel
theorem tested42420 : Done 42420 42421 := one at42420
theorem at42421 : job kept 42421 = true := by decide +kernel
theorem tested42421 : Done 42421 42422 := one at42421
theorem at42422 : batch kept 42422 2 = true := by decide +kernel
theorem tested42422 : Done 42422 42424 := lane at42422
theorem at42424p0 : part 42424 0 = true := by decide +kernel
theorem at42424p1 : part 42424 1 = true := by decide +kernel
theorem at42424p2 : part 42424 2 = true := by decide +kernel
theorem at42424p3 : part 42424 3 = true := by decide +kernel
theorem tested42424 : Done 42424 42425 := one (join at42424p0 at42424p1 at42424p2 at42424p3)
theorem at42425 : job kept 42425 = true := by decide +kernel
theorem tested42425 : Done 42425 42426 := one at42425
theorem at42426 : job kept 42426 = true := by decide +kernel
theorem tested42426 : Done 42426 42427 := one at42426
theorem at42427 : batch kept 42427 2 = true := by decide +kernel
theorem tested42427 : Done 42427 42429 := lane at42427
theorem at42429 : job kept 42429 = true := by decide +kernel
theorem tested42429 : Done 42429 42430 := one at42429
theorem at42430 : job kept 42430 = true := by decide +kernel
theorem tested42430 : Done 42430 42431 := one at42430
theorem at42431 : job kept 42431 = true := by decide +kernel
theorem tested42431 : Done 42431 42432 := one at42431
theorem at42432 : job kept 42432 = true := by decide +kernel
theorem tested42432 : Done 42432 42433 := one at42432
theorem at42433p0 : part 42433 0 = true := by decide +kernel
theorem at42433p1 : part 42433 1 = true := by decide +kernel
theorem at42433p2 : part 42433 2 = true := by decide +kernel
theorem at42433p3 : part 42433 3 = true := by decide +kernel
theorem tested42433 : Done 42433 42434 := one (join at42433p0 at42433p1 at42433p2 at42433p3)
theorem at42434 : batch kept 42434 2 = true := by decide +kernel
theorem tested42434 : Done 42434 42436 := lane at42434
theorem at42436p0 : part 42436 0 = true := by decide +kernel
theorem at42436p1 : part 42436 1 = true := by decide +kernel
theorem at42436p2 : part 42436 2 = true := by decide +kernel
theorem at42436p3 : part 42436 3 = true := by decide +kernel
theorem tested42436 : Done 42436 42437 := one (join at42436p0 at42436p1 at42436p2 at42436p3)
theorem at42437 : batch kept 42437 2 = true := by decide +kernel
theorem tested42437 : Done 42437 42439 := lane at42437
theorem at42439 : job kept 42439 = true := by decide +kernel
theorem tested42439 : Done 42439 42440 := one at42439
theorem at42440 : job kept 42440 = true := by decide +kernel
theorem tested42440 : Done 42440 42441 := one at42440
theorem at42441p0 : part 42441 0 = true := by decide +kernel
theorem at42441p1 : part 42441 1 = true := by decide +kernel
theorem at42441p2 : part 42441 2 = true := by decide +kernel
theorem at42441p3 : part 42441 3 = true := by decide +kernel
theorem tested42441 : Done 42441 42442 := one (join at42441p0 at42441p1 at42441p2 at42441p3)
theorem at42442 : job kept 42442 = true := by decide +kernel
theorem tested42442 : Done 42442 42443 := one at42442
theorem at42443 : job kept 42443 = true := by decide +kernel
theorem tested42443 : Done 42443 42444 := one at42443
theorem at42444 : job kept 42444 = true := by decide +kernel
theorem tested42444 : Done 42444 42445 := one at42444
theorem at42445 : job kept 42445 = true := by decide +kernel
theorem tested42445 : Done 42445 42446 := one at42445
theorem at42446 : batch kept 42446 2 = true := by decide +kernel
theorem tested42446 : Done 42446 42448 := lane at42446
theorem at42448 : job kept 42448 = true := by decide +kernel
theorem tested42448 : Done 42448 42449 := one at42448
theorem at42449 : job kept 42449 = true := by decide +kernel
theorem tested42449 : Done 42449 42450 := one at42449
theorem at42450 : job kept 42450 = true := by decide +kernel
theorem tested42450 : Done 42450 42451 := one at42450
theorem at42451 : job kept 42451 = true := by decide +kernel
theorem tested42451 : Done 42451 42452 := one at42451
theorem at42452 : batch kept 42452 2 = true := by decide +kernel
theorem tested42452 : Done 42452 42454 := lane at42452
theorem at42454p0 : part 42454 0 = true := by decide +kernel
theorem at42454p1 : part 42454 1 = true := by decide +kernel
theorem at42454p2 : part 42454 2 = true := by decide +kernel
theorem at42454p3 : part 42454 3 = true := by decide +kernel
theorem tested42454 : Done 42454 42455 := one (join at42454p0 at42454p1 at42454p2 at42454p3)
theorem at42455 : job kept 42455 = true := by decide +kernel
theorem tested42455 : Done 42455 42456 := one at42455
theorem at42456p0 : part 42456 0 = true := by decide +kernel
theorem at42456p1 : part 42456 1 = true := by decide +kernel
theorem at42456p2 : part 42456 2 = true := by decide +kernel
theorem at42456p3 : part 42456 3 = true := by decide +kernel
theorem tested42456 : Done 42456 42457 := one (join at42456p0 at42456p1 at42456p2 at42456p3)
theorem at42457p0 : part 42457 0 = true := by decide +kernel
theorem at42457p1 : part 42457 1 = true := by decide +kernel
theorem at42457p2 : part 42457 2 = true := by decide +kernel
theorem at42457p3 : part 42457 3 = true := by decide +kernel
theorem tested42457 : Done 42457 42458 := one (join at42457p0 at42457p1 at42457p2 at42457p3)
theorem at42458 : batch kept 42458 2 = true := by decide +kernel
theorem tested42458 : Done 42458 42460 := lane at42458
theorem at42460p0 : part 42460 0 = true := by decide +kernel
theorem at42460p1 : part 42460 1 = true := by decide +kernel
theorem at42460p2 : part 42460 2 = true := by decide +kernel
theorem at42460p3 : part 42460 3 = true := by decide +kernel
theorem tested42460 : Done 42460 42461 := one (join at42460p0 at42460p1 at42460p2 at42460p3)
theorem at42461 : batch kept 42461 2 = true := by decide +kernel
theorem tested42461 : Done 42461 42463 := lane at42461
theorem at42463 : job kept 42463 = true := by decide +kernel
theorem tested42463 : Done 42463 42464 := one at42463
theorem at42464 : job kept 42464 = true := by decide +kernel
theorem tested42464 : Done 42464 42465 := one at42464
theorem at42465 : job kept 42465 = true := by decide +kernel
theorem tested42465 : Done 42465 42466 := one at42465
theorem at42466 : job kept 42466 = true := by decide +kernel
theorem tested42466 : Done 42466 42467 := one at42466
theorem at42467 : job kept 42467 = true := by decide +kernel
theorem tested42467 : Done 42467 42468 := one at42467
theorem at42468 : job kept 42468 = true := by decide +kernel
theorem tested42468 : Done 42468 42469 := one at42468
theorem at42469 : job kept 42469 = true := by decide +kernel
theorem tested42469 : Done 42469 42470 := one at42469
theorem at42470 : job kept 42470 = true := by decide +kernel
theorem tested42470 : Done 42470 42471 := one at42470
theorem at42471 : job kept 42471 = true := by decide +kernel
theorem tested42471 : Done 42471 42472 := one at42471
theorem at42472 : job kept 42472 = true := by decide +kernel
theorem tested42472 : Done 42472 42473 := one at42472
theorem at42473 : job kept 42473 = true := by decide +kernel
theorem tested42473 : Done 42473 42474 := one at42473
theorem at42474 : job kept 42474 = true := by decide +kernel
theorem tested42474 : Done 42474 42475 := one at42474
theorem at42475 : job kept 42475 = true := by decide +kernel
theorem tested42475 : Done 42475 42476 := one at42475
theorem at42476 : job kept 42476 = true := by decide +kernel
theorem tested42476 : Done 42476 42477 := one at42476
theorem at42477 : job kept 42477 = true := by decide +kernel
theorem tested42477 : Done 42477 42478 := one at42477
theorem at42478 : job kept 42478 = true := by decide +kernel
theorem tested42478 : Done 42478 42479 := one at42478
theorem at42479 : job kept 42479 = true := by decide +kernel
theorem tested42479 : Done 42479 42480 := one at42479
theorem at42480 : job kept 42480 = true := by decide +kernel
theorem tested42480 : Done 42480 42481 := one at42480
theorem at42481p0 : part 42481 0 = true := by decide +kernel
theorem at42481p1 : part 42481 1 = true := by decide +kernel
theorem at42481p2 : part 42481 2 = true := by decide +kernel
theorem at42481p3 : part 42481 3 = true := by decide +kernel
theorem tested42481 : Done 42481 42482 := one (join at42481p0 at42481p1 at42481p2 at42481p3)
theorem at42482 : batch kept 42482 2 = true := by decide +kernel
theorem tested42482 : Done 42482 42484 := lane at42482
theorem at42484p0 : part 42484 0 = true := by decide +kernel
theorem at42484p1 : part 42484 1 = true := by decide +kernel
theorem at42484p2 : part 42484 2 = true := by decide +kernel
theorem at42484p3 : part 42484 3 = true := by decide +kernel
theorem tested42484 : Done 42484 42485 := one (join at42484p0 at42484p1 at42484p2 at42484p3)
theorem at42485 : job kept 42485 = true := by decide +kernel
theorem tested42485 : Done 42485 42486 := one at42485
theorem at42486 : job kept 42486 = true := by decide +kernel
theorem tested42486 : Done 42486 42487 := one at42486
theorem at42487 : batch kept 42487 2 = true := by decide +kernel
theorem tested42487 : Done 42487 42489 := lane at42487
theorem at42489p0 : part 42489 0 = true := by decide +kernel
theorem at42489p1 : part 42489 1 = true := by decide +kernel
theorem at42489p2 : part 42489 2 = true := by decide +kernel
theorem at42489p3 : part 42489 3 = true := by decide +kernel
theorem tested42489 : Done 42489 42490 := one (join at42489p0 at42489p1 at42489p2 at42489p3)
theorem at42490 : job kept 42490 = true := by decide +kernel
theorem tested42490 : Done 42490 42491 := one at42490
theorem at42491 : job kept 42491 = true := by decide +kernel
theorem tested42491 : Done 42491 42492 := one at42491
theorem at42492 : job kept 42492 = true := by decide +kernel
theorem tested42492 : Done 42492 42493 := one at42492
theorem at42493 : batch kept 42493 2 = true := by decide +kernel
theorem tested42493 : Done 42493 42495 := lane at42493
theorem at42495 : job kept 42495 = true := by decide +kernel
theorem tested42495 : Done 42495 42496 := one at42495
theorem at42496p0 : part 42496 0 = true := by decide +kernel
theorem at42496p1 : part 42496 1 = true := by decide +kernel
theorem at42496p2 : part 42496 2 = true := by decide +kernel
theorem at42496p3 : part 42496 3 = true := by decide +kernel
theorem tested42496 : Done 42496 42497 := one (join at42496p0 at42496p1 at42496p2 at42496p3)
theorem at42497 : job kept 42497 = true := by decide +kernel
theorem tested42497 : Done 42497 42498 := one at42497
theorem at42498 : job kept 42498 = true := by decide +kernel
theorem tested42498 : Done 42498 42499 := one at42498
theorem at42499 : job kept 42499 = true := by decide +kernel
theorem tested42499 : Done 42499 42500 := one at42499
theorem at42500 : batch kept 42500 2 = true := by decide +kernel
theorem tested42500 : Done 42500 42502 := lane at42500
theorem at42502 : job kept 42502 = true := by decide +kernel
theorem tested42502 : Done 42502 42503 := one at42502
theorem at42503 : job kept 42503 = true := by decide +kernel
theorem tested42503 : Done 42503 42504 := one at42503
theorem at42504 : job kept 42504 = true := by decide +kernel
theorem tested42504 : Done 42504 42505 := one at42504
theorem at42505p0 : part 42505 0 = true := by decide +kernel
theorem at42505p1 : part 42505 1 = true := by decide +kernel
theorem at42505p2 : part 42505 2 = true := by decide +kernel
theorem at42505p3 : part 42505 3 = true := by decide +kernel
theorem tested42505 : Done 42505 42506 := one (join at42505p0 at42505p1 at42505p2 at42505p3)
theorem at42506 : batch kept 42506 2 = true := by decide +kernel
theorem tested42506 : Done 42506 42508 := lane at42506
theorem at42508 : job kept 42508 = true := by decide +kernel
theorem tested42508 : Done 42508 42509 := one at42508
theorem at42509 : job kept 42509 = true := by decide +kernel
theorem tested42509 : Done 42509 42510 := one at42509
theorem at42510 : job kept 42510 = true := by decide +kernel
theorem tested42510 : Done 42510 42511 := one at42510
theorem at42511 : job kept 42511 = true := by decide +kernel
theorem tested42511 : Done 42511 42512 := one at42511
theorem at42512 : job kept 42512 = true := by decide +kernel
theorem tested42512 : Done 42512 42513 := one at42512
theorem at42513p0 : part 42513 0 = true := by decide +kernel
theorem at42513p1 : part 42513 1 = true := by decide +kernel
theorem at42513p2 : part 42513 2 = true := by decide +kernel
theorem at42513p3 : part 42513 3 = true := by decide +kernel
theorem tested42513 : Done 42513 42514 := one (join at42513p0 at42513p1 at42513p2 at42513p3)
theorem at42514 : job kept 42514 = true := by decide +kernel
theorem tested42514 : Done 42514 42515 := one at42514
theorem at42515 : job kept 42515 = true := by decide +kernel
theorem tested42515 : Done 42515 42516 := one at42515
theorem at42516 : job kept 42516 = true := by decide +kernel
theorem tested42516 : Done 42516 42517 := one at42516
theorem at42517 : job kept 42517 = true := by decide +kernel
theorem tested42517 : Done 42517 42518 := one at42517
theorem at42518 : job kept 42518 = true := by decide +kernel
theorem tested42518 : Done 42518 42519 := one at42518
theorem at42519 : job kept 42519 = true := by decide +kernel
theorem tested42519 : Done 42519 42520 := one at42519
theorem at42520p0 : part 42520 0 = true := by decide +kernel
theorem at42520p1 : part 42520 1 = true := by decide +kernel
theorem at42520p2 : part 42520 2 = true := by decide +kernel
theorem at42520p3 : part 42520 3 = true := by decide +kernel
theorem tested42520 : Done 42520 42521 := one (join at42520p0 at42520p1 at42520p2 at42520p3)
theorem at42521 : job kept 42521 = true := by decide +kernel
theorem tested42521 : Done 42521 42522 := one at42521
theorem at42522 : job kept 42522 = true := by decide +kernel
theorem tested42522 : Done 42522 42523 := one at42522
theorem at42523 : job kept 42523 = true := by decide +kernel
theorem tested42523 : Done 42523 42524 := one at42523
theorem at42524 : job kept 42524 = true := by decide +kernel
theorem tested42524 : Done 42524 42525 := one at42524
theorem at42525 : job kept 42525 = true := by decide +kernel
theorem tested42525 : Done 42525 42526 := one at42525
theorem at42526p0 : part 42526 0 = true := by decide +kernel
theorem at42526p1 : part 42526 1 = true := by decide +kernel
theorem at42526p2 : part 42526 2 = true := by decide +kernel
theorem at42526p3 : part 42526 3 = true := by decide +kernel
theorem tested42526 : Done 42526 42527 := one (join at42526p0 at42526p1 at42526p2 at42526p3)
theorem at42527 : batch kept 42527 2 = true := by decide +kernel
theorem tested42527 : Done 42527 42529 := lane at42527
theorem at42529p0 : part 42529 0 = true := by decide +kernel
theorem at42529p1 : part 42529 1 = true := by decide +kernel
theorem at42529p2 : part 42529 2 = true := by decide +kernel
theorem at42529p3 : part 42529 3 = true := by decide +kernel
theorem tested42529 : Done 42529 42530 := one (join at42529p0 at42529p1 at42529p2 at42529p3)
theorem at42530 : job kept 42530 = true := by decide +kernel
theorem tested42530 : Done 42530 42531 := one at42530
theorem at42531 : job kept 42531 = true := by decide +kernel
theorem tested42531 : Done 42531 42532 := one at42531
theorem at42532 : job kept 42532 = true := by decide +kernel
theorem tested42532 : Done 42532 42533 := one at42532
theorem at42533 : job kept 42533 = true := by decide +kernel
theorem tested42533 : Done 42533 42534 := one at42533
theorem at42534 : job kept 42534 = true := by decide +kernel
theorem tested42534 : Done 42534 42535 := one at42534
theorem at42535 : job kept 42535 = true := by decide +kernel
theorem tested42535 : Done 42535 42536 := one at42535
theorem at42536 : job kept 42536 = true := by decide +kernel
theorem tested42536 : Done 42536 42537 := one at42536
theorem at42537 : job kept 42537 = true := by decide +kernel
theorem tested42537 : Done 42537 42538 := one at42537
theorem at42538 : job kept 42538 = true := by decide +kernel
theorem tested42538 : Done 42538 42539 := one at42538
theorem at42539 : job kept 42539 = true := by decide +kernel
theorem tested42539 : Done 42539 42540 := one at42539
theorem at42540p0 : part 42540 0 = true := by decide +kernel
theorem at42540p1 : part 42540 1 = true := by decide +kernel
theorem at42540p2 : part 42540 2 = true := by decide +kernel
theorem at42540p3 : part 42540 3 = true := by decide +kernel
theorem tested42540 : Done 42540 42541 := one (join at42540p0 at42540p1 at42540p2 at42540p3)
theorem at42541 : job kept 42541 = true := by decide +kernel
theorem tested42541 : Done 42541 42542 := one at42541
theorem at42542 : batch kept 42542 2 = true := by decide +kernel
theorem tested42542 : Done 42542 42544 := lane at42542
theorem at42544p0 : part 42544 0 = true := by decide +kernel
theorem at42544p1 : part 42544 1 = true := by decide +kernel
theorem at42544p2 : part 42544 2 = true := by decide +kernel
theorem at42544p3 : part 42544 3 = true := by decide +kernel
theorem tested42544 : Done 42544 42545 := one (join at42544p0 at42544p1 at42544p2 at42544p3)
theorem at42545 : job kept 42545 = true := by decide +kernel
theorem tested42545 : Done 42545 42546 := one at42545
theorem at42546 : job kept 42546 = true := by decide +kernel
theorem tested42546 : Done 42546 42547 := one at42546
theorem at42547 : job kept 42547 = true := by decide +kernel
theorem tested42547 : Done 42547 42548 := one at42547
theorem at42548 : job kept 42548 = true := by decide +kernel
theorem tested42548 : Done 42548 42549 := one at42548
theorem at42549 : job kept 42549 = true := by decide +kernel
theorem tested42549 : Done 42549 42550 := one at42549
theorem at42550 : job kept 42550 = true := by decide +kernel
theorem tested42550 : Done 42550 42551 := one at42550
theorem at42551 : job kept 42551 = true := by decide +kernel
theorem tested42551 : Done 42551 42552 := one at42551
theorem at42552 : job kept 42552 = true := by decide +kernel
theorem tested42552 : Done 42552 42553 := one at42552
theorem at42553p0 : part 42553 0 = true := by decide +kernel
theorem at42553p1 : part 42553 1 = true := by decide +kernel
theorem at42553p2 : part 42553 2 = true := by decide +kernel
theorem at42553p3 : part 42553 3 = true := by decide +kernel
theorem tested42553 : Done 42553 42554 := one (join at42553p0 at42553p1 at42553p2 at42553p3)
theorem at42554 : job kept 42554 = true := by decide +kernel
theorem tested42554 : Done 42554 42555 := one at42554
theorem at42555 : job kept 42555 = true := by decide +kernel
theorem tested42555 : Done 42555 42556 := one at42555
theorem at42556p0 : part 42556 0 = true := by decide +kernel
theorem at42556p1 : part 42556 1 = true := by decide +kernel
theorem at42556p2 : part 42556 2 = true := by decide +kernel
theorem at42556p3 : part 42556 3 = true := by decide +kernel
theorem tested42556 : Done 42556 42557 := one (join at42556p0 at42556p1 at42556p2 at42556p3)
theorem at42557 : batch kept 42557 2 = true := by decide +kernel
theorem tested42557 : Done 42557 42559 := lane at42557
theorem at42559 : job kept 42559 = true := by decide +kernel
theorem tested42559 : Done 42559 42560 := one at42559
theorem at42560 : job kept 42560 = true := by decide +kernel
theorem tested42560 : Done 42560 42561 := one at42560
theorem at42561p0 : part 42561 0 = true := by decide +kernel
theorem at42561p1 : part 42561 1 = true := by decide +kernel
theorem at42561p2 : part 42561 2 = true := by decide +kernel
theorem at42561p3 : part 42561 3 = true := by decide +kernel
theorem tested42561 : Done 42561 42562 := one (join at42561p0 at42561p1 at42561p2 at42561p3)
theorem at42562 : job kept 42562 = true := by decide +kernel
theorem tested42562 : Done 42562 42563 := one at42562
theorem at42563 : job kept 42563 = true := by decide +kernel
theorem tested42563 : Done 42563 42564 := one at42563
theorem at42564 : job kept 42564 = true := by decide +kernel
theorem tested42564 : Done 42564 42565 := one at42564
theorem at42565 : job kept 42565 = true := by decide +kernel
theorem tested42565 : Done 42565 42566 := one at42565
theorem at42566 : batch kept 42566 2 = true := by decide +kernel
theorem tested42566 : Done 42566 42568 := lane at42566
theorem at42568p0 : part 42568 0 = true := by decide +kernel
theorem at42568p1 : part 42568 1 = true := by decide +kernel
theorem at42568p2 : part 42568 2 = true := by decide +kernel
theorem at42568p3 : part 42568 3 = true := by decide +kernel
theorem tested42568 : Done 42568 42569 := one (join at42568p0 at42568p1 at42568p2 at42568p3)
theorem at42569 : job kept 42569 = true := by decide +kernel
theorem tested42569 : Done 42569 42570 := one at42569
theorem at42570 : job kept 42570 = true := by decide +kernel
theorem tested42570 : Done 42570 42571 := one at42570
theorem at42571 : job kept 42571 = true := by decide +kernel
theorem tested42571 : Done 42571 42572 := one at42571
theorem at42572 : batch kept 42572 2 = true := by decide +kernel
theorem tested42572 : Done 42572 42574 := lane at42572
theorem at42574 : job kept 42574 = true := by decide +kernel
theorem tested42574 : Done 42574 42575 := one at42574
theorem at42575 : job kept 42575 = true := by decide +kernel
theorem tested42575 : Done 42575 42576 := one at42575
theorem at42576p0 : part 42576 0 = true := by decide +kernel
theorem at42576p1 : part 42576 1 = true := by decide +kernel
theorem at42576p2 : part 42576 2 = true := by decide +kernel
theorem at42576p3 : part 42576 3 = true := by decide +kernel
theorem tested42576 : Done 42576 42577 := one (join at42576p0 at42576p1 at42576p2 at42576p3)
theorem at42577p0 : part 42577 0 = true := by decide +kernel
theorem at42577p1 : part 42577 1 = true := by decide +kernel
theorem at42577p2 : part 42577 2 = true := by decide +kernel
theorem at42577p3 : part 42577 3 = true := by decide +kernel
theorem tested42577 : Done 42577 42578 := one (join at42577p0 at42577p1 at42577p2 at42577p3)
theorem at42578 : batch kept 42578 2 = true := by decide +kernel
theorem tested42578 : Done 42578 42580 := lane at42578
theorem at42580p0 : part 42580 0 = true := by decide +kernel
theorem at42580p1 : part 42580 1 = true := by decide +kernel
theorem at42580p2 : part 42580 2 = true := by decide +kernel
theorem at42580p3 : part 42580 3 = true := by decide +kernel
theorem tested42580 : Done 42580 42581 := one (join at42580p0 at42580p1 at42580p2 at42580p3)
theorem at42581 : job kept 42581 = true := by decide +kernel
theorem tested42581 : Done 42581 42582 := one at42581
theorem at42582 : job kept 42582 = true := by decide +kernel
theorem tested42582 : Done 42582 42583 := one at42582
theorem at42583 : job kept 42583 = true := by decide +kernel
theorem tested42583 : Done 42583 42584 := one at42583
theorem at42584 : job kept 42584 = true := by decide +kernel
theorem tested42584 : Done 42584 42585 := one at42584
theorem at42585p0 : part 42585 0 = true := by decide +kernel
theorem at42585p1 : part 42585 1 = true := by decide +kernel
theorem at42585p2 : part 42585 2 = true := by decide +kernel
theorem at42585p3 : part 42585 3 = true := by decide +kernel
theorem tested42585 : Done 42585 42586 := one (join at42585p0 at42585p1 at42585p2 at42585p3)
theorem at42586 : job kept 42586 = true := by decide +kernel
theorem tested42586 : Done 42586 42587 := one at42586
theorem at42587 : batch kept 42587 2 = true := by decide +kernel
theorem tested42587 : Done 42587 42589 := lane at42587
theorem at42589 : job kept 42589 = true := by decide +kernel
theorem tested42589 : Done 42589 42590 := one at42589
theorem at42590 : batch kept 42590 2 = true := by decide +kernel
theorem tested42590 : Done 42590 42592 := lane at42590
theorem at42592 : job kept 42592 = true := by decide +kernel
theorem tested42592 : Done 42592 42593 := one at42592
theorem at42593 : job kept 42593 = true := by decide +kernel
theorem tested42593 : Done 42593 42594 := one at42593
theorem at42594p0 : part 42594 0 = true := by decide +kernel
theorem at42594p1 : part 42594 1 = true := by decide +kernel
theorem at42594p2 : part 42594 2 = true := by decide +kernel
theorem at42594p3 : part 42594 3 = true := by decide +kernel
theorem tested42594 : Done 42594 42595 := one (join at42594p0 at42594p1 at42594p2 at42594p3)
theorem at42595 : job kept 42595 = true := by decide +kernel
theorem tested42595 : Done 42595 42596 := one at42595
theorem at42596 : job kept 42596 = true := by decide +kernel
theorem tested42596 : Done 42596 42597 := one at42596
theorem at42597 : job kept 42597 = true := by decide +kernel
theorem tested42597 : Done 42597 42598 := one at42597
theorem at42598 : job kept 42598 = true := by decide +kernel
theorem tested42598 : Done 42598 42599 := one at42598
theorem at42599 : job kept 42599 = true := by decide +kernel
theorem tested42599 : Done 42599 42600 := one at42599
theorem at42600 : job kept 42600 = true := by decide +kernel
theorem tested42600 : Done 42600 42601 := one at42600
theorem at42601p0 : part 42601 0 = true := by decide +kernel
theorem at42601p1 : part 42601 1 = true := by decide +kernel
theorem at42601p2 : part 42601 2 = true := by decide +kernel
theorem at42601p3 : part 42601 3 = true := by decide +kernel
theorem tested42601 : Done 42601 42602 := one (join at42601p0 at42601p1 at42601p2 at42601p3)
theorem at42602 : batch kept 42602 2 = true := by decide +kernel
theorem tested42602 : Done 42602 42604 := lane at42602
theorem at42604p0 : part 42604 0 = true := by decide +kernel
theorem at42604p1 : part 42604 1 = true := by decide +kernel
theorem at42604p2 : part 42604 2 = true := by decide +kernel
theorem at42604p3 : part 42604 3 = true := by decide +kernel
theorem tested42604 : Done 42604 42605 := one (join at42604p0 at42604p1 at42604p2 at42604p3)

theorem page42406 : Done 42406 42605 :=
  (pair (pair (pair (pair (pair (pair (pair tested42406 tested42407) (pair tested42408 (pair tested42409 tested42410))) (pair (pair tested42412 (pair tested42413 tested42414)) (pair tested42415 (pair tested42416 tested42417)))) (pair (pair (pair tested42418 tested42419) (pair tested42420 (pair tested42421 tested42422))) (pair (pair tested42424 (pair tested42425 tested42426)) (pair tested42427 (pair tested42429 tested42430))))) (pair (pair (pair (pair tested42431 tested42432) (pair tested42433 (pair tested42434 tested42436))) (pair (pair tested42437 (pair tested42439 tested42440)) (pair tested42441 (pair tested42442 tested42443)))) (pair (pair (pair tested42444 tested42445) (pair tested42446 (pair tested42448 tested42449))) (pair (pair tested42450 (pair tested42451 tested42452)) (pair tested42454 (pair tested42455 tested42456)))))) (pair (pair (pair (pair (pair tested42457 tested42458) (pair tested42460 (pair tested42461 tested42463))) (pair (pair tested42464 (pair tested42465 tested42466)) (pair tested42467 (pair tested42468 tested42469)))) (pair (pair (pair tested42470 tested42471) (pair tested42472 (pair tested42473 tested42474))) (pair (pair tested42475 (pair tested42476 tested42477)) (pair tested42478 (pair tested42479 tested42480))))) (pair (pair (pair (pair tested42481 tested42482) (pair tested42484 (pair tested42485 tested42486))) (pair (pair tested42487 (pair tested42489 tested42490)) (pair tested42491 (pair tested42492 tested42493)))) (pair (pair (pair tested42495 tested42496) (pair tested42497 (pair tested42498 tested42499))) (pair (pair tested42500 (pair tested42502 tested42503)) (pair tested42504 (pair tested42505 tested42506))))))) (pair (pair (pair (pair (pair (pair tested42508 tested42509) (pair tested42510 (pair tested42511 tested42512))) (pair (pair tested42513 (pair tested42514 tested42515)) (pair tested42516 (pair tested42517 tested42518)))) (pair (pair (pair tested42519 tested42520) (pair tested42521 (pair tested42522 tested42523))) (pair (pair tested42524 (pair tested42525 tested42526)) (pair tested42527 (pair tested42529 tested42530))))) (pair (pair (pair (pair tested42531 tested42532) (pair tested42533 (pair tested42534 tested42535))) (pair (pair tested42536 (pair tested42537 tested42538)) (pair tested42539 (pair tested42540 tested42541)))) (pair (pair (pair tested42542 tested42544) (pair tested42545 (pair tested42546 tested42547))) (pair (pair tested42548 (pair tested42549 tested42550)) (pair tested42551 (pair tested42552 tested42553)))))) (pair (pair (pair (pair (pair tested42554 tested42555) (pair tested42556 (pair tested42557 tested42559))) (pair (pair tested42560 (pair tested42561 tested42562)) (pair tested42563 (pair tested42564 tested42565)))) (pair (pair (pair tested42566 tested42568) (pair tested42569 (pair tested42570 tested42571))) (pair (pair tested42572 (pair tested42574 tested42575)) (pair tested42576 (pair tested42577 tested42578))))) (pair (pair (pair (pair tested42580 tested42581) (pair tested42582 (pair tested42583 tested42584))) (pair (pair tested42585 (pair tested42586 tested42587)) (pair tested42589 (pair tested42590 tested42592)))) (pair (pair (pair tested42593 tested42594) (pair tested42595 (pair tested42596 tested42597))) (pair (pair tested42598 (pair tested42599 tested42600)) (pair tested42601 (pair tested42602 tested42604))))))))

end A366724.Junco
#print axioms A366724.Junco.page42406
