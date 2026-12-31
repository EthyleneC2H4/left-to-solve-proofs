import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at47399 : job kept 47399 = true := by decide +kernel
theorem tested47399 : Done 47399 47400 := one at47399
theorem at47400 : job kept 47400 = true := by decide +kernel
theorem tested47400 : Done 47400 47401 := one at47400
theorem at47401p0 : part 47401 0 = true := by decide +kernel
theorem at47401p1 : part 47401 1 = true := by decide +kernel
theorem at47401p2 : part 47401 2 = true := by decide +kernel
theorem at47401p3 : part 47401 3 = true := by decide +kernel
theorem tested47401 : Done 47401 47402 := one (join at47401p0 at47401p1 at47401p2 at47401p3)
theorem at47402 : batch kept 47402 2 = true := by decide +kernel
theorem tested47402 : Done 47402 47404 := lane at47402
theorem at47404p0 : part 47404 0 = true := by decide +kernel
theorem at47404p1 : part 47404 1 = true := by decide +kernel
theorem at47404p2 : part 47404 2 = true := by decide +kernel
theorem at47404p3 : part 47404 3 = true := by decide +kernel
theorem tested47404 : Done 47404 47405 := one (join at47404p0 at47404p1 at47404p2 at47404p3)
theorem at47405 : job kept 47405 = true := by decide +kernel
theorem tested47405 : Done 47405 47406 := one at47405
theorem at47406 : job kept 47406 = true := by decide +kernel
theorem tested47406 : Done 47406 47407 := one at47406
theorem at47407 : batch kept 47407 2 = true := by decide +kernel
theorem tested47407 : Done 47407 47409 := lane at47407
theorem at47409p0 : part 47409 0 = true := by decide +kernel
theorem at47409p1 : part 47409 1 = true := by decide +kernel
theorem at47409p2 : part 47409 2 = true := by decide +kernel
theorem at47409p3 : part 47409 3 = true := by decide +kernel
theorem tested47409 : Done 47409 47410 := one (join at47409p0 at47409p1 at47409p2 at47409p3)
theorem at47410p0 : part 47410 0 = true := by decide +kernel
theorem at47410p1 : part 47410 1 = true := by decide +kernel
theorem at47410p2 : part 47410 2 = true := by decide +kernel
theorem at47410p3 : part 47410 3 = true := by decide +kernel
theorem tested47410 : Done 47410 47411 := one (join at47410p0 at47410p1 at47410p2 at47410p3)
theorem at47411 : job kept 47411 = true := by decide +kernel
theorem tested47411 : Done 47411 47412 := one at47411
theorem at47412 : job kept 47412 = true := by decide +kernel
theorem tested47412 : Done 47412 47413 := one at47412
theorem at47413 : job kept 47413 = true := by decide +kernel
theorem tested47413 : Done 47413 47414 := one at47413
theorem at47414 : batch kept 47414 2 = true := by decide +kernel
theorem tested47414 : Done 47414 47416 := lane at47414
theorem at47416p0 : part 47416 0 = true := by decide +kernel
theorem at47416p1 : part 47416 1 = true := by decide +kernel
theorem at47416p2 : part 47416 2 = true := by decide +kernel
theorem at47416p3 : part 47416 3 = true := by decide +kernel
theorem tested47416 : Done 47416 47417 := one (join at47416p0 at47416p1 at47416p2 at47416p3)
theorem at47417 : job kept 47417 = true := by decide +kernel
theorem tested47417 : Done 47417 47418 := one at47417
theorem at47418 : job kept 47418 = true := by decide +kernel
theorem tested47418 : Done 47418 47419 := one at47418
theorem at47419 : job kept 47419 = true := by decide +kernel
theorem tested47419 : Done 47419 47420 := one at47419
theorem at47420 : job kept 47420 = true := by decide +kernel
theorem tested47420 : Done 47420 47421 := one at47420
theorem at47421 : job kept 47421 = true := by decide +kernel
theorem tested47421 : Done 47421 47422 := one at47421
theorem at47422 : job kept 47422 = true := by decide +kernel
theorem tested47422 : Done 47422 47423 := one at47422
theorem at47423 : job kept 47423 = true := by decide +kernel
theorem tested47423 : Done 47423 47424 := one at47423
theorem at47424p0 : part 47424 0 = true := by decide +kernel
theorem at47424p1 : part 47424 1 = true := by decide +kernel
theorem at47424p2 : part 47424 2 = true := by decide +kernel
theorem at47424p3 : part 47424 3 = true := by decide +kernel
theorem tested47424 : Done 47424 47425 := one (join at47424p0 at47424p1 at47424p2 at47424p3)
theorem at47425p0 : part 47425 0 = true := by decide +kernel
theorem at47425p1 : part 47425 1 = true := by decide +kernel
theorem at47425p2 : part 47425 2 = true := by decide +kernel
theorem at47425p3 : part 47425 3 = true := by decide +kernel
theorem tested47425 : Done 47425 47426 := one (join at47425p0 at47425p1 at47425p2 at47425p3)
theorem at47426 : job kept 47426 = true := by decide +kernel
theorem tested47426 : Done 47426 47427 := one at47426
theorem at47427 : job kept 47427 = true := by decide +kernel
theorem tested47427 : Done 47427 47428 := one at47427
theorem at47428 : job kept 47428 = true := by decide +kernel
theorem tested47428 : Done 47428 47429 := one at47428
theorem at47429 : batch kept 47429 2 = true := by decide +kernel
theorem tested47429 : Done 47429 47431 := lane at47429
theorem at47431 : job kept 47431 = true := by decide +kernel
theorem tested47431 : Done 47431 47432 := one at47431
theorem at47432 : job kept 47432 = true := by decide +kernel
theorem tested47432 : Done 47432 47433 := one at47432
theorem at47433 : job kept 47433 = true := by decide +kernel
theorem tested47433 : Done 47433 47434 := one at47433
theorem at47434p0 : part 47434 0 = true := by decide +kernel
theorem at47434p1 : part 47434 1 = true := by decide +kernel
theorem at47434p2 : part 47434 2 = true := by decide +kernel
theorem at47434p3 : part 47434 3 = true := by decide +kernel
theorem tested47434 : Done 47434 47435 := one (join at47434p0 at47434p1 at47434p2 at47434p3)
theorem at47435 : job kept 47435 = true := by decide +kernel
theorem tested47435 : Done 47435 47436 := one at47435
theorem at47436 : job kept 47436 = true := by decide +kernel
theorem tested47436 : Done 47436 47437 := one at47436
theorem at47437 : batch kept 47437 2 = true := by decide +kernel
theorem tested47437 : Done 47437 47439 := lane at47437
theorem at47439 : job kept 47439 = true := by decide +kernel
theorem tested47439 : Done 47439 47440 := one at47439
theorem at47440p0 : part 47440 0 = true := by decide +kernel
theorem at47440p1 : part 47440 1 = true := by decide +kernel
theorem at47440p2 : part 47440 2 = true := by decide +kernel
theorem at47440p3 : part 47440 3 = true := by decide +kernel
theorem tested47440 : Done 47440 47441 := one (join at47440p0 at47440p1 at47440p2 at47440p3)
theorem at47441 : job kept 47441 = true := by decide +kernel
theorem tested47441 : Done 47441 47442 := one at47441
theorem at47442 : batch kept 47442 2 = true := by decide +kernel
theorem tested47442 : Done 47442 47444 := lane at47442
theorem at47444 : job kept 47444 = true := by decide +kernel
theorem tested47444 : Done 47444 47445 := one at47444
theorem at47445 : job kept 47445 = true := by decide +kernel
theorem tested47445 : Done 47445 47446 := one at47445
theorem at47446 : job kept 47446 = true := by decide +kernel
theorem tested47446 : Done 47446 47447 := one at47446
theorem at47447 : job kept 47447 = true := by decide +kernel
theorem tested47447 : Done 47447 47448 := one at47447
theorem at47448 : job kept 47448 = true := by decide +kernel
theorem tested47448 : Done 47448 47449 := one at47448
theorem at47449p0 : part 47449 0 = true := by decide +kernel
theorem at47449p1 : part 47449 1 = true := by decide +kernel
theorem at47449p2 : part 47449 2 = true := by decide +kernel
theorem at47449p3 : part 47449 3 = true := by decide +kernel
theorem tested47449 : Done 47449 47450 := one (join at47449p0 at47449p1 at47449p2 at47449p3)
theorem at47450 : batch kept 47450 2 = true := by decide +kernel
theorem tested47450 : Done 47450 47452 := lane at47450
theorem at47452p0 : part 47452 0 = true := by decide +kernel
theorem at47452p1 : part 47452 1 = true := by decide +kernel
theorem at47452p2 : part 47452 2 = true := by decide +kernel
theorem at47452p3 : part 47452 3 = true := by decide +kernel
theorem tested47452 : Done 47452 47453 := one (join at47452p0 at47452p1 at47452p2 at47452p3)
theorem at47453 : job kept 47453 = true := by decide +kernel
theorem tested47453 : Done 47453 47454 := one at47453
theorem at47454p0 : part 47454 0 = true := by decide +kernel
theorem at47454p1 : part 47454 1 = true := by decide +kernel
theorem at47454p2 : part 47454 2 = true := by decide +kernel
theorem at47454p3 : part 47454 3 = true := by decide +kernel
theorem tested47454 : Done 47454 47455 := one (join at47454p0 at47454p1 at47454p2 at47454p3)
theorem at47455 : job kept 47455 = true := by decide +kernel
theorem tested47455 : Done 47455 47456 := one at47455
theorem at47456 : job kept 47456 = true := by decide +kernel
theorem tested47456 : Done 47456 47457 := one at47456
theorem at47457 : job kept 47457 = true := by decide +kernel
theorem tested47457 : Done 47457 47458 := one at47457
theorem at47458 : job kept 47458 = true := by decide +kernel
theorem tested47458 : Done 47458 47459 := one at47458
theorem at47459 : job kept 47459 = true := by decide +kernel
theorem tested47459 : Done 47459 47460 := one at47459
theorem at47460 : job kept 47460 = true := by decide +kernel
theorem tested47460 : Done 47460 47461 := one at47460
theorem at47461 : job kept 47461 = true := by decide +kernel
theorem tested47461 : Done 47461 47462 := one at47461
theorem at47462 : batch kept 47462 2 = true := by decide +kernel
theorem tested47462 : Done 47462 47464 := lane at47462
theorem at47464p0 : part 47464 0 = true := by decide +kernel
theorem at47464p1 : part 47464 1 = true := by decide +kernel
theorem at47464p2 : part 47464 2 = true := by decide +kernel
theorem at47464p3 : part 47464 3 = true := by decide +kernel
theorem tested47464 : Done 47464 47465 := one (join at47464p0 at47464p1 at47464p2 at47464p3)
theorem at47465 : job kept 47465 = true := by decide +kernel
theorem tested47465 : Done 47465 47466 := one at47465
theorem at47466 : job kept 47466 = true := by decide +kernel
theorem tested47466 : Done 47466 47467 := one at47466
theorem at47467 : batch kept 47467 2 = true := by decide +kernel
theorem tested47467 : Done 47467 47469 := lane at47467
theorem at47469 : job kept 47469 = true := by decide +kernel
theorem tested47469 : Done 47469 47470 := one at47469
theorem at47470 : job kept 47470 = true := by decide +kernel
theorem tested47470 : Done 47470 47471 := one at47470
theorem at47471 : job kept 47471 = true := by decide +kernel
theorem tested47471 : Done 47471 47472 := one at47471
theorem at47472 : job kept 47472 = true := by decide +kernel
theorem tested47472 : Done 47472 47473 := one at47472
theorem at47473p0 : part 47473 0 = true := by decide +kernel
theorem at47473p1 : part 47473 1 = true := by decide +kernel
theorem at47473p2 : part 47473 2 = true := by decide +kernel
theorem at47473p3 : part 47473 3 = true := by decide +kernel
theorem tested47473 : Done 47473 47474 := one (join at47473p0 at47473p1 at47473p2 at47473p3)
theorem at47474 : batch kept 47474 2 = true := by decide +kernel
theorem tested47474 : Done 47474 47476 := lane at47474
theorem at47476p0 : part 47476 0 = true := by decide +kernel
theorem at47476p1 : part 47476 1 = true := by decide +kernel
theorem at47476p2 : part 47476 2 = true := by decide +kernel
theorem at47476p3 : part 47476 3 = true := by decide +kernel
theorem tested47476 : Done 47476 47477 := one (join at47476p0 at47476p1 at47476p2 at47476p3)
theorem at47477 : batch kept 47477 2 = true := by decide +kernel
theorem tested47477 : Done 47477 47479 := lane at47477
theorem at47479 : job kept 47479 = true := by decide +kernel
theorem tested47479 : Done 47479 47480 := one at47479
theorem at47480 : job kept 47480 = true := by decide +kernel
theorem tested47480 : Done 47480 47481 := one at47480
theorem at47481p0 : part 47481 0 = true := by decide +kernel
theorem at47481p1 : part 47481 1 = true := by decide +kernel
theorem at47481p2 : part 47481 2 = true := by decide +kernel
theorem at47481p3 : part 47481 3 = true := by decide +kernel
theorem tested47481 : Done 47481 47482 := one (join at47481p0 at47481p1 at47481p2 at47481p3)
theorem at47482 : job kept 47482 = true := by decide +kernel
theorem tested47482 : Done 47482 47483 := one at47482
theorem at47483 : job kept 47483 = true := by decide +kernel
theorem tested47483 : Done 47483 47484 := one at47483
theorem at47484 : job kept 47484 = true := by decide +kernel
theorem tested47484 : Done 47484 47485 := one at47484
theorem at47485 : job kept 47485 = true := by decide +kernel
theorem tested47485 : Done 47485 47486 := one at47485
theorem at47486 : batch kept 47486 2 = true := by decide +kernel
theorem tested47486 : Done 47486 47488 := lane at47486
theorem at47488 : job kept 47488 = true := by decide +kernel
theorem tested47488 : Done 47488 47489 := one at47488
theorem at47489 : job kept 47489 = true := by decide +kernel
theorem tested47489 : Done 47489 47490 := one at47489
theorem at47490 : job kept 47490 = true := by decide +kernel
theorem tested47490 : Done 47490 47491 := one at47490
theorem at47491 : job kept 47491 = true := by decide +kernel
theorem tested47491 : Done 47491 47492 := one at47491
theorem at47492 : batch kept 47492 2 = true := by decide +kernel
theorem tested47492 : Done 47492 47494 := lane at47492
theorem at47494p0 : part 47494 0 = true := by decide +kernel
theorem at47494p1 : part 47494 1 = true := by decide +kernel
theorem at47494p2 : part 47494 2 = true := by decide +kernel
theorem at47494p3 : part 47494 3 = true := by decide +kernel
theorem tested47494 : Done 47494 47495 := one (join at47494p0 at47494p1 at47494p2 at47494p3)
theorem at47495 : job kept 47495 = true := by decide +kernel
theorem tested47495 : Done 47495 47496 := one at47495
theorem at47496p0 : part 47496 0 = true := by decide +kernel
theorem at47496p1 : part 47496 1 = true := by decide +kernel
theorem at47496p2 : part 47496 2 = true := by decide +kernel
theorem at47496p3 : part 47496 3 = true := by decide +kernel
theorem tested47496 : Done 47496 47497 := one (join at47496p0 at47496p1 at47496p2 at47496p3)
theorem at47497p0 : part 47497 0 = true := by decide +kernel
theorem at47497p1 : part 47497 1 = true := by decide +kernel
theorem at47497p2 : part 47497 2 = true := by decide +kernel
theorem at47497p3 : part 47497 3 = true := by decide +kernel
theorem tested47497 : Done 47497 47498 := one (join at47497p0 at47497p1 at47497p2 at47497p3)
theorem at47498 : batch kept 47498 2 = true := by decide +kernel
theorem tested47498 : Done 47498 47500 := lane at47498
theorem at47500p0 : part 47500 0 = true := by decide +kernel
theorem at47500p1 : part 47500 1 = true := by decide +kernel
theorem at47500p2 : part 47500 2 = true := by decide +kernel
theorem at47500p3 : part 47500 3 = true := by decide +kernel
theorem tested47500 : Done 47500 47501 := one (join at47500p0 at47500p1 at47500p2 at47500p3)
theorem at47501 : batch kept 47501 2 = true := by decide +kernel
theorem tested47501 : Done 47501 47503 := lane at47501
theorem at47503 : job kept 47503 = true := by decide +kernel
theorem tested47503 : Done 47503 47504 := one at47503
theorem at47504 : job kept 47504 = true := by decide +kernel
theorem tested47504 : Done 47504 47505 := one at47504
theorem at47505 : job kept 47505 = true := by decide +kernel
theorem tested47505 : Done 47505 47506 := one at47505
theorem at47506 : job kept 47506 = true := by decide +kernel
theorem tested47506 : Done 47506 47507 := one at47506
theorem at47507 : job kept 47507 = true := by decide +kernel
theorem tested47507 : Done 47507 47508 := one at47507
theorem at47508 : job kept 47508 = true := by decide +kernel
theorem tested47508 : Done 47508 47509 := one at47508
theorem at47509 : job kept 47509 = true := by decide +kernel
theorem tested47509 : Done 47509 47510 := one at47509
theorem at47510 : job kept 47510 = true := by decide +kernel
theorem tested47510 : Done 47510 47511 := one at47510
theorem at47511 : job kept 47511 = true := by decide +kernel
theorem tested47511 : Done 47511 47512 := one at47511
theorem at47512 : job kept 47512 = true := by decide +kernel
theorem tested47512 : Done 47512 47513 := one at47512
theorem at47513 : job kept 47513 = true := by decide +kernel
theorem tested47513 : Done 47513 47514 := one at47513
theorem at47514 : job kept 47514 = true := by decide +kernel
theorem tested47514 : Done 47514 47515 := one at47514
theorem at47515 : job kept 47515 = true := by decide +kernel
theorem tested47515 : Done 47515 47516 := one at47515
theorem at47516 : job kept 47516 = true := by decide +kernel
theorem tested47516 : Done 47516 47517 := one at47516
theorem at47517 : job kept 47517 = true := by decide +kernel
theorem tested47517 : Done 47517 47518 := one at47517
theorem at47518 : job kept 47518 = true := by decide +kernel
theorem tested47518 : Done 47518 47519 := one at47518
theorem at47519 : job kept 47519 = true := by decide +kernel
theorem tested47519 : Done 47519 47520 := one at47519
theorem at47520 : job kept 47520 = true := by decide +kernel
theorem tested47520 : Done 47520 47521 := one at47520
theorem at47521p0 : part 47521 0 = true := by decide +kernel
theorem at47521p1 : part 47521 1 = true := by decide +kernel
theorem at47521p2 : part 47521 2 = true := by decide +kernel
theorem at47521p3 : part 47521 3 = true := by decide +kernel
theorem tested47521 : Done 47521 47522 := one (join at47521p0 at47521p1 at47521p2 at47521p3)
theorem at47522 : batch kept 47522 2 = true := by decide +kernel
theorem tested47522 : Done 47522 47524 := lane at47522
theorem at47524p0 : part 47524 0 = true := by decide +kernel
theorem at47524p1 : part 47524 1 = true := by decide +kernel
theorem at47524p2 : part 47524 2 = true := by decide +kernel
theorem at47524p3 : part 47524 3 = true := by decide +kernel
theorem tested47524 : Done 47524 47525 := one (join at47524p0 at47524p1 at47524p2 at47524p3)
theorem at47525 : job kept 47525 = true := by decide +kernel
theorem tested47525 : Done 47525 47526 := one at47525
theorem at47526 : job kept 47526 = true := by decide +kernel
theorem tested47526 : Done 47526 47527 := one at47526
theorem at47527 : batch kept 47527 2 = true := by decide +kernel
theorem tested47527 : Done 47527 47529 := lane at47527
theorem at47529p0 : part 47529 0 = true := by decide +kernel
theorem at47529p1 : part 47529 1 = true := by decide +kernel
theorem at47529p2 : part 47529 2 = true := by decide +kernel
theorem at47529p3 : part 47529 3 = true := by decide +kernel
theorem tested47529 : Done 47529 47530 := one (join at47529p0 at47529p1 at47529p2 at47529p3)
theorem at47530 : job kept 47530 = true := by decide +kernel
theorem tested47530 : Done 47530 47531 := one at47530
theorem at47531 : job kept 47531 = true := by decide +kernel
theorem tested47531 : Done 47531 47532 := one at47531
theorem at47532 : job kept 47532 = true := by decide +kernel
theorem tested47532 : Done 47532 47533 := one at47532
theorem at47533 : batch kept 47533 2 = true := by decide +kernel
theorem tested47533 : Done 47533 47535 := lane at47533
theorem at47535 : job kept 47535 = true := by decide +kernel
theorem tested47535 : Done 47535 47536 := one at47535
theorem at47536p0 : part 47536 0 = true := by decide +kernel
theorem at47536p1 : part 47536 1 = true := by decide +kernel
theorem at47536p2 : part 47536 2 = true := by decide +kernel
theorem at47536p3 : part 47536 3 = true := by decide +kernel
theorem tested47536 : Done 47536 47537 := one (join at47536p0 at47536p1 at47536p2 at47536p3)
theorem at47537 : job kept 47537 = true := by decide +kernel
theorem tested47537 : Done 47537 47538 := one at47537
theorem at47538 : job kept 47538 = true := by decide +kernel
theorem tested47538 : Done 47538 47539 := one at47538
theorem at47539 : job kept 47539 = true := by decide +kernel
theorem tested47539 : Done 47539 47540 := one at47539
theorem at47540 : batch kept 47540 2 = true := by decide +kernel
theorem tested47540 : Done 47540 47542 := lane at47540
theorem at47542 : job kept 47542 = true := by decide +kernel
theorem tested47542 : Done 47542 47543 := one at47542
theorem at47543 : job kept 47543 = true := by decide +kernel
theorem tested47543 : Done 47543 47544 := one at47543
theorem at47544 : job kept 47544 = true := by decide +kernel
theorem tested47544 : Done 47544 47545 := one at47544
theorem at47545p0 : part 47545 0 = true := by decide +kernel
theorem at47545p1 : part 47545 1 = true := by decide +kernel
theorem at47545p2 : part 47545 2 = true := by decide +kernel
theorem at47545p3 : part 47545 3 = true := by decide +kernel
theorem tested47545 : Done 47545 47546 := one (join at47545p0 at47545p1 at47545p2 at47545p3)
theorem at47546 : batch kept 47546 2 = true := by decide +kernel
theorem tested47546 : Done 47546 47548 := lane at47546
theorem at47548 : job kept 47548 = true := by decide +kernel
theorem tested47548 : Done 47548 47549 := one at47548
theorem at47549 : job kept 47549 = true := by decide +kernel
theorem tested47549 : Done 47549 47550 := one at47549
theorem at47550 : job kept 47550 = true := by decide +kernel
theorem tested47550 : Done 47550 47551 := one at47550
theorem at47551 : job kept 47551 = true := by decide +kernel
theorem tested47551 : Done 47551 47552 := one at47551
theorem at47552 : job kept 47552 = true := by decide +kernel
theorem tested47552 : Done 47552 47553 := one at47552
theorem at47553p0 : part 47553 0 = true := by decide +kernel
theorem at47553p1 : part 47553 1 = true := by decide +kernel
theorem at47553p2 : part 47553 2 = true := by decide +kernel
theorem at47553p3 : part 47553 3 = true := by decide +kernel
theorem tested47553 : Done 47553 47554 := one (join at47553p0 at47553p1 at47553p2 at47553p3)
theorem at47554 : job kept 47554 = true := by decide +kernel
theorem tested47554 : Done 47554 47555 := one at47554
theorem at47555 : job kept 47555 = true := by decide +kernel
theorem tested47555 : Done 47555 47556 := one at47555
theorem at47556 : job kept 47556 = true := by decide +kernel
theorem tested47556 : Done 47556 47557 := one at47556
theorem at47557 : batch kept 47557 2 = true := by decide +kernel
theorem tested47557 : Done 47557 47559 := lane at47557
theorem at47559 : job kept 47559 = true := by decide +kernel
theorem tested47559 : Done 47559 47560 := one at47559
theorem at47560p0 : part 47560 0 = true := by decide +kernel
theorem at47560p1 : part 47560 1 = true := by decide +kernel
theorem at47560p2 : part 47560 2 = true := by decide +kernel
theorem at47560p3 : part 47560 3 = true := by decide +kernel
theorem tested47560 : Done 47560 47561 := one (join at47560p0 at47560p1 at47560p2 at47560p3)
theorem at47561 : job kept 47561 = true := by decide +kernel
theorem tested47561 : Done 47561 47562 := one at47561
theorem at47562 : job kept 47562 = true := by decide +kernel
theorem tested47562 : Done 47562 47563 := one at47562
theorem at47563 : job kept 47563 = true := by decide +kernel
theorem tested47563 : Done 47563 47564 := one at47563
theorem at47564 : job kept 47564 = true := by decide +kernel
theorem tested47564 : Done 47564 47565 := one at47564
theorem at47565 : job kept 47565 = true := by decide +kernel
theorem tested47565 : Done 47565 47566 := one at47565
theorem at47566p0 : part 47566 0 = true := by decide +kernel
theorem at47566p1 : part 47566 1 = true := by decide +kernel
theorem at47566p2 : part 47566 2 = true := by decide +kernel
theorem at47566p3 : part 47566 3 = true := by decide +kernel
theorem tested47566 : Done 47566 47567 := one (join at47566p0 at47566p1 at47566p2 at47566p3)
theorem at47567 : batch kept 47567 2 = true := by decide +kernel
theorem tested47567 : Done 47567 47569 := lane at47567
theorem at47569p0 : part 47569 0 = true := by decide +kernel
theorem at47569p1 : part 47569 1 = true := by decide +kernel
theorem at47569p2 : part 47569 2 = true := by decide +kernel
theorem at47569p3 : part 47569 3 = true := by decide +kernel
theorem tested47569 : Done 47569 47570 := one (join at47569p0 at47569p1 at47569p2 at47569p3)
theorem at47570 : job kept 47570 = true := by decide +kernel
theorem tested47570 : Done 47570 47571 := one at47570
theorem at47571 : job kept 47571 = true := by decide +kernel
theorem tested47571 : Done 47571 47572 := one at47571
theorem at47572 : job kept 47572 = true := by decide +kernel
theorem tested47572 : Done 47572 47573 := one at47572
theorem at47573 : job kept 47573 = true := by decide +kernel
theorem tested47573 : Done 47573 47574 := one at47573
theorem at47574 : job kept 47574 = true := by decide +kernel
theorem tested47574 : Done 47574 47575 := one at47574
theorem at47575 : job kept 47575 = true := by decide +kernel
theorem tested47575 : Done 47575 47576 := one at47575
theorem at47576 : job kept 47576 = true := by decide +kernel
theorem tested47576 : Done 47576 47577 := one at47576
theorem at47577 : job kept 47577 = true := by decide +kernel
theorem tested47577 : Done 47577 47578 := one at47577
theorem at47578 : job kept 47578 = true := by decide +kernel
theorem tested47578 : Done 47578 47579 := one at47578
theorem at47579 : job kept 47579 = true := by decide +kernel
theorem tested47579 : Done 47579 47580 := one at47579
theorem at47580p0 : part 47580 0 = true := by decide +kernel
theorem at47580p1 : part 47580 1 = true := by decide +kernel
theorem at47580p2 : part 47580 2 = true := by decide +kernel
theorem at47580p3 : part 47580 3 = true := by decide +kernel
theorem tested47580 : Done 47580 47581 := one (join at47580p0 at47580p1 at47580p2 at47580p3)
theorem at47581 : job kept 47581 = true := by decide +kernel
theorem tested47581 : Done 47581 47582 := one at47581
theorem at47582 : batch kept 47582 2 = true := by decide +kernel
theorem tested47582 : Done 47582 47584 := lane at47582
theorem at47584p0 : part 47584 0 = true := by decide +kernel
theorem at47584p1 : part 47584 1 = true := by decide +kernel
theorem at47584p2 : part 47584 2 = true := by decide +kernel
theorem at47584p3 : part 47584 3 = true := by decide +kernel
theorem tested47584 : Done 47584 47585 := one (join at47584p0 at47584p1 at47584p2 at47584p3)
theorem at47585 : job kept 47585 = true := by decide +kernel
theorem tested47585 : Done 47585 47586 := one at47585
theorem at47586 : job kept 47586 = true := by decide +kernel
theorem tested47586 : Done 47586 47587 := one at47586
theorem at47587 : job kept 47587 = true := by decide +kernel
theorem tested47587 : Done 47587 47588 := one at47587
theorem at47588 : job kept 47588 = true := by decide +kernel
theorem tested47588 : Done 47588 47589 := one at47588
theorem at47589 : job kept 47589 = true := by decide +kernel
theorem tested47589 : Done 47589 47590 := one at47589
theorem at47590 : job kept 47590 = true := by decide +kernel
theorem tested47590 : Done 47590 47591 := one at47590
theorem at47591 : job kept 47591 = true := by decide +kernel
theorem tested47591 : Done 47591 47592 := one at47591
theorem at47592 : job kept 47592 = true := by decide +kernel
theorem tested47592 : Done 47592 47593 := one at47592
theorem at47593 : job kept 47593 = true := by decide +kernel
theorem tested47593 : Done 47593 47594 := one at47593
theorem at47594 : job kept 47594 = true := by decide +kernel
theorem tested47594 : Done 47594 47595 := one at47594
theorem at47595 : job kept 47595 = true := by decide +kernel
theorem tested47595 : Done 47595 47596 := one at47595
theorem at47596p0 : part 47596 0 = true := by decide +kernel
theorem at47596p1 : part 47596 1 = true := by decide +kernel
theorem at47596p2 : part 47596 2 = true := by decide +kernel
theorem at47596p3 : part 47596 3 = true := by decide +kernel
theorem tested47596 : Done 47596 47597 := one (join at47596p0 at47596p1 at47596p2 at47596p3)
theorem at47597 : batch kept 47597 2 = true := by decide +kernel
theorem tested47597 : Done 47597 47599 := lane at47597
theorem at47599 : job kept 47599 = true := by decide +kernel
theorem tested47599 : Done 47599 47600 := one at47599
theorem at47600 : job kept 47600 = true := by decide +kernel
theorem tested47600 : Done 47600 47601 := one at47600
theorem at47601p0 : part 47601 0 = true := by decide +kernel
theorem at47601p1 : part 47601 1 = true := by decide +kernel
theorem at47601p2 : part 47601 2 = true := by decide +kernel
theorem at47601p3 : part 47601 3 = true := by decide +kernel
theorem tested47601 : Done 47601 47602 := one (join at47601p0 at47601p1 at47601p2 at47601p3)
theorem at47602 : job kept 47602 = true := by decide +kernel
theorem tested47602 : Done 47602 47603 := one at47602
theorem at47603 : job kept 47603 = true := by decide +kernel
theorem tested47603 : Done 47603 47604 := one at47603
theorem at47604 : job kept 47604 = true := by decide +kernel
theorem tested47604 : Done 47604 47605 := one at47604
theorem at47605 : job kept 47605 = true := by decide +kernel
theorem tested47605 : Done 47605 47606 := one at47605
theorem at47606 : batch kept 47606 2 = true := by decide +kernel
theorem tested47606 : Done 47606 47608 := lane at47606
theorem at47608p0 : part 47608 0 = true := by decide +kernel
theorem at47608p1 : part 47608 1 = true := by decide +kernel
theorem at47608p2 : part 47608 2 = true := by decide +kernel
theorem at47608p3 : part 47608 3 = true := by decide +kernel
theorem tested47608 : Done 47608 47609 := one (join at47608p0 at47608p1 at47608p2 at47608p3)
theorem at47609 : job kept 47609 = true := by decide +kernel
theorem tested47609 : Done 47609 47610 := one at47609
theorem at47610 : job kept 47610 = true := by decide +kernel
theorem tested47610 : Done 47610 47611 := one at47610
theorem at47611 : job kept 47611 = true := by decide +kernel
theorem tested47611 : Done 47611 47612 := one at47611
theorem at47612 : batch kept 47612 2 = true := by decide +kernel
theorem tested47612 : Done 47612 47614 := lane at47612
theorem at47614 : job kept 47614 = true := by decide +kernel
theorem tested47614 : Done 47614 47615 := one at47614

theorem page47399 : Done 47399 47615 :=
  (pair (pair (pair (pair (pair (pair (pair tested47399 tested47400) (pair tested47401 (pair tested47402 tested47404))) (pair (pair tested47405 (pair tested47406 tested47407)) (pair tested47409 (pair tested47410 tested47411)))) (pair (pair (pair tested47412 (pair tested47413 tested47414)) (pair tested47416 (pair tested47417 tested47418))) (pair (pair tested47419 (pair tested47420 tested47421)) (pair tested47422 (pair tested47423 tested47424))))) (pair (pair (pair (pair tested47425 (pair tested47426 tested47427)) (pair tested47428 (pair tested47429 tested47431))) (pair (pair tested47432 (pair tested47433 tested47434)) (pair tested47435 (pair tested47436 tested47437)))) (pair (pair (pair tested47439 (pair tested47440 tested47441)) (pair tested47442 (pair tested47444 tested47445))) (pair (pair tested47446 (pair tested47447 tested47448)) (pair tested47449 (pair tested47450 tested47452)))))) (pair (pair (pair (pair (pair tested47453 (pair tested47454 tested47455)) (pair tested47456 (pair tested47457 tested47458))) (pair (pair tested47459 (pair tested47460 tested47461)) (pair tested47462 (pair tested47464 tested47465)))) (pair (pair (pair tested47466 (pair tested47467 tested47469)) (pair tested47470 (pair tested47471 tested47472))) (pair (pair tested47473 (pair tested47474 tested47476)) (pair tested47477 (pair tested47479 tested47480))))) (pair (pair (pair (pair tested47481 (pair tested47482 tested47483)) (pair tested47484 (pair tested47485 tested47486))) (pair (pair tested47488 (pair tested47489 tested47490)) (pair tested47491 (pair tested47492 tested47494)))) (pair (pair (pair tested47495 (pair tested47496 tested47497)) (pair tested47498 (pair tested47500 tested47501))) (pair (pair tested47503 (pair tested47504 tested47505)) (pair tested47506 (pair tested47507 tested47508))))))) (pair (pair (pair (pair (pair (pair tested47509 tested47510) (pair tested47511 (pair tested47512 tested47513))) (pair (pair tested47514 (pair tested47515 tested47516)) (pair tested47517 (pair tested47518 tested47519)))) (pair (pair (pair tested47520 (pair tested47521 tested47522)) (pair tested47524 (pair tested47525 tested47526))) (pair (pair tested47527 (pair tested47529 tested47530)) (pair tested47531 (pair tested47532 tested47533))))) (pair (pair (pair (pair tested47535 (pair tested47536 tested47537)) (pair tested47538 (pair tested47539 tested47540))) (pair (pair tested47542 (pair tested47543 tested47544)) (pair tested47545 (pair tested47546 tested47548)))) (pair (pair (pair tested47549 (pair tested47550 tested47551)) (pair tested47552 (pair tested47553 tested47554))) (pair (pair tested47555 (pair tested47556 tested47557)) (pair tested47559 (pair tested47560 tested47561)))))) (pair (pair (pair (pair (pair tested47562 (pair tested47563 tested47564)) (pair tested47565 (pair tested47566 tested47567))) (pair (pair tested47569 (pair tested47570 tested47571)) (pair tested47572 (pair tested47573 tested47574)))) (pair (pair (pair tested47575 (pair tested47576 tested47577)) (pair tested47578 (pair tested47579 tested47580))) (pair (pair tested47581 (pair tested47582 tested47584)) (pair tested47585 (pair tested47586 tested47587))))) (pair (pair (pair (pair tested47588 (pair tested47589 tested47590)) (pair tested47591 (pair tested47592 tested47593))) (pair (pair tested47594 (pair tested47595 tested47596)) (pair tested47597 (pair tested47599 tested47600)))) (pair (pair (pair tested47601 (pair tested47602 tested47603)) (pair tested47604 (pair tested47605 tested47606))) (pair (pair tested47608 (pair tested47609 tested47610)) (pair tested47611 (pair tested47612 tested47614))))))))

end A366724.Junco
#print axioms A366724.Junco.page47399
