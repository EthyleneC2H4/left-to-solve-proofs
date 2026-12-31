import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at40411 : job kept 40411 = true := by decide +kernel
theorem tested40411 : Done 40411 40412 := one at40411
theorem at40412 : batch kept 40412 2 = true := by decide +kernel
theorem tested40412 : Done 40412 40414 := lane at40412
theorem at40414p0 : part 40414 0 = true := by decide +kernel
theorem at40414p1 : part 40414 1 = true := by decide +kernel
theorem at40414p2 : part 40414 2 = true := by decide +kernel
theorem at40414p3 : part 40414 3 = true := by decide +kernel
theorem tested40414 : Done 40414 40415 := one (join at40414p0 at40414p1 at40414p2 at40414p3)
theorem at40415 : job kept 40415 = true := by decide +kernel
theorem tested40415 : Done 40415 40416 := one at40415
theorem at40416p0 : part 40416 0 = true := by decide +kernel
theorem at40416p1 : part 40416 1 = true := by decide +kernel
theorem at40416p2 : part 40416 2 = true := by decide +kernel
theorem at40416p3 : part 40416 3 = true := by decide +kernel
theorem tested40416 : Done 40416 40417 := one (join at40416p0 at40416p1 at40416p2 at40416p3)
theorem at40417p0 : part 40417 0 = true := by decide +kernel
theorem at40417p1 : part 40417 1 = true := by decide +kernel
theorem at40417p2 : part 40417 2 = true := by decide +kernel
theorem at40417p3 : part 40417 3 = true := by decide +kernel
theorem tested40417 : Done 40417 40418 := one (join at40417p0 at40417p1 at40417p2 at40417p3)
theorem at40418 : job kept 40418 = true := by decide +kernel
theorem tested40418 : Done 40418 40419 := one at40418
theorem at40419 : job kept 40419 = true := by decide +kernel
theorem tested40419 : Done 40419 40420 := one at40419
theorem at40420p0 : part 40420 0 = true := by decide +kernel
theorem at40420p1 : part 40420 1 = true := by decide +kernel
theorem at40420p2 : part 40420 2 = true := by decide +kernel
theorem at40420p3 : part 40420 3 = true := by decide +kernel
theorem tested40420 : Done 40420 40421 := one (join at40420p0 at40420p1 at40420p2 at40420p3)
theorem at40421 : batch kept 40421 2 = true := by decide +kernel
theorem tested40421 : Done 40421 40423 := lane at40421
theorem at40423 : job kept 40423 = true := by decide +kernel
theorem tested40423 : Done 40423 40424 := one at40423
theorem at40424 : job kept 40424 = true := by decide +kernel
theorem tested40424 : Done 40424 40425 := one at40424
theorem at40425p0 : part 40425 0 = true := by decide +kernel
theorem at40425p1 : part 40425 1 = true := by decide +kernel
theorem at40425p2 : part 40425 2 = true := by decide +kernel
theorem at40425p3 : part 40425 3 = true := by decide +kernel
theorem tested40425 : Done 40425 40426 := one (join at40425p0 at40425p1 at40425p2 at40425p3)
theorem at40426p0 : part 40426 0 = true := by decide +kernel
theorem at40426p1 : part 40426 1 = true := by decide +kernel
theorem at40426p2 : part 40426 2 = true := by decide +kernel
theorem at40426p3 : part 40426 3 = true := by decide +kernel
theorem tested40426 : Done 40426 40427 := one (join at40426p0 at40426p1 at40426p2 at40426p3)
theorem at40427 : batch kept 40427 2 = true := by decide +kernel
theorem tested40427 : Done 40427 40429 := lane at40427
theorem at40429 : job kept 40429 = true := by decide +kernel
theorem tested40429 : Done 40429 40430 := one at40429
theorem at40430 : job kept 40430 = true := by decide +kernel
theorem tested40430 : Done 40430 40431 := one at40430
theorem at40431 : job kept 40431 = true := by decide +kernel
theorem tested40431 : Done 40431 40432 := one at40431
theorem at40432 : job kept 40432 = true := by decide +kernel
theorem tested40432 : Done 40432 40433 := one at40432
theorem at40433 : job kept 40433 = true := by decide +kernel
theorem tested40433 : Done 40433 40434 := one at40433
theorem at40434p0 : part 40434 0 = true := by decide +kernel
theorem at40434p1 : part 40434 1 = true := by decide +kernel
theorem at40434p2 : part 40434 2 = true := by decide +kernel
theorem at40434p3 : part 40434 3 = true := by decide +kernel
theorem tested40434 : Done 40434 40435 := one (join at40434p0 at40434p1 at40434p2 at40434p3)
theorem at40435 : job kept 40435 = true := by decide +kernel
theorem tested40435 : Done 40435 40436 := one at40435
theorem at40436 : batch kept 40436 2 = true := by decide +kernel
theorem tested40436 : Done 40436 40438 := lane at40436
theorem at40438 : job kept 40438 = true := by decide +kernel
theorem tested40438 : Done 40438 40439 := one at40438
theorem at40439 : job kept 40439 = true := by decide +kernel
theorem tested40439 : Done 40439 40440 := one at40439
theorem at40440 : job kept 40440 = true := by decide +kernel
theorem tested40440 : Done 40440 40441 := one at40440
theorem at40441p0 : part 40441 0 = true := by decide +kernel
theorem at40441p1 : part 40441 1 = true := by decide +kernel
theorem at40441p2 : part 40441 2 = true := by decide +kernel
theorem at40441p3 : part 40441 3 = true := by decide +kernel
theorem tested40441 : Done 40441 40442 := one (join at40441p0 at40441p1 at40441p2 at40441p3)
theorem at40442 : batch kept 40442 2 = true := by decide +kernel
theorem tested40442 : Done 40442 40444 := lane at40442
theorem at40444p0 : part 40444 0 = true := by decide +kernel
theorem at40444p1 : part 40444 1 = true := by decide +kernel
theorem at40444p2 : part 40444 2 = true := by decide +kernel
theorem at40444p3 : part 40444 3 = true := by decide +kernel
theorem tested40444 : Done 40444 40445 := one (join at40444p0 at40444p1 at40444p2 at40444p3)
theorem at40445 : job kept 40445 = true := by decide +kernel
theorem tested40445 : Done 40445 40446 := one at40445
theorem at40446 : job kept 40446 = true := by decide +kernel
theorem tested40446 : Done 40446 40447 := one at40446
theorem at40447 : job kept 40447 = true := by decide +kernel
theorem tested40447 : Done 40447 40448 := one at40447
theorem at40448 : job kept 40448 = true := by decide +kernel
theorem tested40448 : Done 40448 40449 := one at40448
theorem at40449p0 : part 40449 0 = true := by decide +kernel
theorem at40449p1 : part 40449 1 = true := by decide +kernel
theorem at40449p2 : part 40449 2 = true := by decide +kernel
theorem at40449p3 : part 40449 3 = true := by decide +kernel
theorem tested40449 : Done 40449 40450 := one (join at40449p0 at40449p1 at40449p2 at40449p3)
theorem at40450 : job kept 40450 = true := by decide +kernel
theorem tested40450 : Done 40450 40451 := one at40450
theorem at40451 : job kept 40451 = true := by decide +kernel
theorem tested40451 : Done 40451 40452 := one at40451
theorem at40452 : job kept 40452 = true := by decide +kernel
theorem tested40452 : Done 40452 40453 := one at40452
theorem at40453 : job kept 40453 = true := by decide +kernel
theorem tested40453 : Done 40453 40454 := one at40453
theorem at40454 : job kept 40454 = true := by decide +kernel
theorem tested40454 : Done 40454 40455 := one at40454
theorem at40455 : job kept 40455 = true := by decide +kernel
theorem tested40455 : Done 40455 40456 := one at40455
theorem at40456p0 : part 40456 0 = true := by decide +kernel
theorem at40456p1 : part 40456 1 = true := by decide +kernel
theorem at40456p2 : part 40456 2 = true := by decide +kernel
theorem at40456p3 : part 40456 3 = true := by decide +kernel
theorem tested40456 : Done 40456 40457 := one (join at40456p0 at40456p1 at40456p2 at40456p3)
theorem at40457 : batch kept 40457 2 = true := by decide +kernel
theorem tested40457 : Done 40457 40459 := lane at40457
theorem at40459 : job kept 40459 = true := by decide +kernel
theorem tested40459 : Done 40459 40460 := one at40459
theorem at40460 : job kept 40460 = true := by decide +kernel
theorem tested40460 : Done 40460 40461 := one at40460
theorem at40461 : job kept 40461 = true := by decide +kernel
theorem tested40461 : Done 40461 40462 := one at40461
theorem at40462 : job kept 40462 = true := by decide +kernel
theorem tested40462 : Done 40462 40463 := one at40462
theorem at40463 : job kept 40463 = true := by decide +kernel
theorem tested40463 : Done 40463 40464 := one at40463
theorem at40464 : job kept 40464 = true := by decide +kernel
theorem tested40464 : Done 40464 40465 := one at40464
theorem at40465p0 : part 40465 0 = true := by decide +kernel
theorem at40465p1 : part 40465 1 = true := by decide +kernel
theorem at40465p2 : part 40465 2 = true := by decide +kernel
theorem at40465p3 : part 40465 3 = true := by decide +kernel
theorem tested40465 : Done 40465 40466 := one (join at40465p0 at40465p1 at40465p2 at40465p3)
theorem at40466 : batch kept 40466 2 = true := by decide +kernel
theorem tested40466 : Done 40466 40468 := lane at40466
theorem at40468p0 : part 40468 0 = true := by decide +kernel
theorem at40468p1 : part 40468 1 = true := by decide +kernel
theorem at40468p2 : part 40468 2 = true := by decide +kernel
theorem at40468p3 : part 40468 3 = true := by decide +kernel
theorem tested40468 : Done 40468 40469 := one (join at40468p0 at40468p1 at40468p2 at40468p3)
theorem at40469 : job kept 40469 = true := by decide +kernel
theorem tested40469 : Done 40469 40470 := one at40469
theorem at40470 : job kept 40470 = true := by decide +kernel
theorem tested40470 : Done 40470 40471 := one at40470
theorem at40471 : job kept 40471 = true := by decide +kernel
theorem tested40471 : Done 40471 40472 := one at40471
theorem at40472 : job kept 40472 = true := by decide +kernel
theorem tested40472 : Done 40472 40473 := one at40472
theorem at40473 : job kept 40473 = true := by decide +kernel
theorem tested40473 : Done 40473 40474 := one at40473
theorem at40474p0 : part 40474 0 = true := by decide +kernel
theorem at40474p1 : part 40474 1 = true := by decide +kernel
theorem at40474p2 : part 40474 2 = true := by decide +kernel
theorem at40474p3 : part 40474 3 = true := by decide +kernel
theorem tested40474 : Done 40474 40475 := one (join at40474p0 at40474p1 at40474p2 at40474p3)
theorem at40475 : job kept 40475 = true := by decide +kernel
theorem tested40475 : Done 40475 40476 := one at40475
theorem at40476p0 : part 40476 0 = true := by decide +kernel
theorem at40476p1 : part 40476 1 = true := by decide +kernel
theorem at40476p2 : part 40476 2 = true := by decide +kernel
theorem at40476p3 : part 40476 3 = true := by decide +kernel
theorem tested40476 : Done 40476 40477 := one (join at40476p0 at40476p1 at40476p2 at40476p3)
theorem at40477 : batch kept 40477 2 = true := by decide +kernel
theorem tested40477 : Done 40477 40479 := lane at40477
theorem at40479 : job kept 40479 = true := by decide +kernel
theorem tested40479 : Done 40479 40480 := one at40479
theorem at40480p0 : part 40480 0 = true := by decide +kernel
theorem at40480p1 : part 40480 1 = true := by decide +kernel
theorem at40480p2 : part 40480 2 = true := by decide +kernel
theorem at40480p3 : part 40480 3 = true := by decide +kernel
theorem tested40480 : Done 40480 40481 := one (join at40480p0 at40480p1 at40480p2 at40480p3)
theorem at40481 : job kept 40481 = true := by decide +kernel
theorem tested40481 : Done 40481 40482 := one at40481
theorem at40482 : job kept 40482 = true := by decide +kernel
theorem tested40482 : Done 40482 40483 := one at40482
theorem at40483 : job kept 40483 = true := by decide +kernel
theorem tested40483 : Done 40483 40484 := one at40483
theorem at40484 : job kept 40484 = true := by decide +kernel
theorem tested40484 : Done 40484 40485 := one at40484
theorem at40485 : job kept 40485 = true := by decide +kernel
theorem tested40485 : Done 40485 40486 := one at40485
theorem at40486p0 : part 40486 0 = true := by decide +kernel
theorem at40486p1 : part 40486 1 = true := by decide +kernel
theorem at40486p2 : part 40486 2 = true := by decide +kernel
theorem at40486p3 : part 40486 3 = true := by decide +kernel
theorem tested40486 : Done 40486 40487 := one (join at40486p0 at40486p1 at40486p2 at40486p3)
theorem at40487 : job kept 40487 = true := by decide +kernel
theorem tested40487 : Done 40487 40488 := one at40487
theorem at40488 : job kept 40488 = true := by decide +kernel
theorem tested40488 : Done 40488 40489 := one at40488
theorem at40489p0 : part 40489 0 = true := by decide +kernel
theorem at40489p1 : part 40489 1 = true := by decide +kernel
theorem at40489p2 : part 40489 2 = true := by decide +kernel
theorem at40489p3 : part 40489 3 = true := by decide +kernel
theorem tested40489 : Done 40489 40490 := one (join at40489p0 at40489p1 at40489p2 at40489p3)
theorem at40490 : batch kept 40490 2 = true := by decide +kernel
theorem tested40490 : Done 40490 40492 := lane at40490
theorem at40492 : job kept 40492 = true := by decide +kernel
theorem tested40492 : Done 40492 40493 := one at40492
theorem at40493 : job kept 40493 = true := by decide +kernel
theorem tested40493 : Done 40493 40494 := one at40493
theorem at40494 : job kept 40494 = true := by decide +kernel
theorem tested40494 : Done 40494 40495 := one at40494
theorem at40495 : job kept 40495 = true := by decide +kernel
theorem tested40495 : Done 40495 40496 := one at40495
theorem at40496 : job kept 40496 = true := by decide +kernel
theorem tested40496 : Done 40496 40497 := one at40496
theorem at40497p0 : part 40497 0 = true := by decide +kernel
theorem at40497p1 : part 40497 1 = true := by decide +kernel
theorem at40497p2 : part 40497 2 = true := by decide +kernel
theorem at40497p3 : part 40497 3 = true := by decide +kernel
theorem tested40497 : Done 40497 40498 := one (join at40497p0 at40497p1 at40497p2 at40497p3)
theorem at40498 : job kept 40498 = true := by decide +kernel
theorem tested40498 : Done 40498 40499 := one at40498
theorem at40499 : job kept 40499 = true := by decide +kernel
theorem tested40499 : Done 40499 40500 := one at40499
theorem at40500 : job kept 40500 = true := by decide +kernel
theorem tested40500 : Done 40500 40501 := one at40500
theorem at40501 : job kept 40501 = true := by decide +kernel
theorem tested40501 : Done 40501 40502 := one at40501
theorem at40502 : batch kept 40502 2 = true := by decide +kernel
theorem tested40502 : Done 40502 40504 := lane at40502
theorem at40504p0 : part 40504 0 = true := by decide +kernel
theorem at40504p1 : part 40504 1 = true := by decide +kernel
theorem at40504p2 : part 40504 2 = true := by decide +kernel
theorem at40504p3 : part 40504 3 = true := by decide +kernel
theorem tested40504 : Done 40504 40505 := one (join at40504p0 at40504p1 at40504p2 at40504p3)
theorem at40505 : job kept 40505 = true := by decide +kernel
theorem tested40505 : Done 40505 40506 := one at40505
theorem at40506 : job kept 40506 = true := by decide +kernel
theorem tested40506 : Done 40506 40507 := one at40506
theorem at40507 : batch kept 40507 2 = true := by decide +kernel
theorem tested40507 : Done 40507 40509 := lane at40507
theorem at40509 : job kept 40509 = true := by decide +kernel
theorem tested40509 : Done 40509 40510 := one at40509
theorem at40510p0 : part 40510 0 = true := by decide +kernel
theorem at40510p1 : part 40510 1 = true := by decide +kernel
theorem at40510p2 : part 40510 2 = true := by decide +kernel
theorem at40510p3 : part 40510 3 = true := by decide +kernel
theorem tested40510 : Done 40510 40511 := one (join at40510p0 at40510p1 at40510p2 at40510p3)
theorem at40511 : job kept 40511 = true := by decide +kernel
theorem tested40511 : Done 40511 40512 := one at40511
theorem at40512 : job kept 40512 = true := by decide +kernel
theorem tested40512 : Done 40512 40513 := one at40512
theorem at40513p0 : part 40513 0 = true := by decide +kernel
theorem at40513p1 : part 40513 1 = true := by decide +kernel
theorem at40513p2 : part 40513 2 = true := by decide +kernel
theorem at40513p3 : part 40513 3 = true := by decide +kernel
theorem tested40513 : Done 40513 40514 := one (join at40513p0 at40513p1 at40513p2 at40513p3)
theorem at40514 : job kept 40514 = true := by decide +kernel
theorem tested40514 : Done 40514 40515 := one at40514
theorem at40515 : job kept 40515 = true := by decide +kernel
theorem tested40515 : Done 40515 40516 := one at40515
theorem at40516p0 : part 40516 0 = true := by decide +kernel
theorem at40516p1 : part 40516 1 = true := by decide +kernel
theorem at40516p2 : part 40516 2 = true := by decide +kernel
theorem at40516p3 : part 40516 3 = true := by decide +kernel
theorem tested40516 : Done 40516 40517 := one (join at40516p0 at40516p1 at40516p2 at40516p3)
theorem at40517 : job kept 40517 = true := by decide +kernel
theorem tested40517 : Done 40517 40518 := one at40517
theorem at40518 : job kept 40518 = true := by decide +kernel
theorem tested40518 : Done 40518 40519 := one at40518
theorem at40519 : job kept 40519 = true := by decide +kernel
theorem tested40519 : Done 40519 40520 := one at40519
theorem at40520 : job kept 40520 = true := by decide +kernel
theorem tested40520 : Done 40520 40521 := one at40520
theorem at40521p0 : part 40521 0 = true := by decide +kernel
theorem at40521p1 : part 40521 1 = true := by decide +kernel
theorem at40521p2 : part 40521 2 = true := by decide +kernel
theorem at40521p3 : part 40521 3 = true := by decide +kernel
theorem tested40521 : Done 40521 40522 := one (join at40521p0 at40521p1 at40521p2 at40521p3)
theorem at40522 : job kept 40522 = true := by decide +kernel
theorem tested40522 : Done 40522 40523 := one at40522
theorem at40523 : job kept 40523 = true := by decide +kernel
theorem tested40523 : Done 40523 40524 := one at40523
theorem at40524p0 : part 40524 0 = true := by decide +kernel
theorem at40524p1 : part 40524 1 = true := by decide +kernel
theorem at40524p2 : part 40524 2 = true := by decide +kernel
theorem at40524p3 : part 40524 3 = true := by decide +kernel
theorem tested40524 : Done 40524 40525 := one (join at40524p0 at40524p1 at40524p2 at40524p3)
theorem at40525 : job kept 40525 = true := by decide +kernel
theorem tested40525 : Done 40525 40526 := one at40525
theorem at40526 : batch kept 40526 2 = true := by decide +kernel
theorem tested40526 : Done 40526 40528 := lane at40526
theorem at40528 : job kept 40528 = true := by decide +kernel
theorem tested40528 : Done 40528 40529 := one at40528
theorem at40529 : job kept 40529 = true := by decide +kernel
theorem tested40529 : Done 40529 40530 := one at40529
theorem at40530 : job kept 40530 = true := by decide +kernel
theorem tested40530 : Done 40530 40531 := one at40530
theorem at40531 : job kept 40531 = true := by decide +kernel
theorem tested40531 : Done 40531 40532 := one at40531
theorem at40532 : batch kept 40532 2 = true := by decide +kernel
theorem tested40532 : Done 40532 40534 := lane at40532
theorem at40534p0 : part 40534 0 = true := by decide +kernel
theorem at40534p1 : part 40534 1 = true := by decide +kernel
theorem at40534p2 : part 40534 2 = true := by decide +kernel
theorem at40534p3 : part 40534 3 = true := by decide +kernel
theorem tested40534 : Done 40534 40535 := one (join at40534p0 at40534p1 at40534p2 at40534p3)
theorem at40535 : job kept 40535 = true := by decide +kernel
theorem tested40535 : Done 40535 40536 := one at40535
theorem at40536p0 : part 40536 0 = true := by decide +kernel
theorem at40536p1 : part 40536 1 = true := by decide +kernel
theorem at40536p2 : part 40536 2 = true := by decide +kernel
theorem at40536p3 : part 40536 3 = true := by decide +kernel
theorem tested40536 : Done 40536 40537 := one (join at40536p0 at40536p1 at40536p2 at40536p3)
theorem at40537p0 : part 40537 0 = true := by decide +kernel
theorem at40537p1 : part 40537 1 = true := by decide +kernel
theorem at40537p2 : part 40537 2 = true := by decide +kernel
theorem at40537p3 : part 40537 3 = true := by decide +kernel
theorem tested40537 : Done 40537 40538 := one (join at40537p0 at40537p1 at40537p2 at40537p3)
theorem at40538 : job kept 40538 = true := by decide +kernel
theorem tested40538 : Done 40538 40539 := one at40538
theorem at40539 : job kept 40539 = true := by decide +kernel
theorem tested40539 : Done 40539 40540 := one at40539
theorem at40540p0 : part 40540 0 = true := by decide +kernel
theorem at40540p1 : part 40540 1 = true := by decide +kernel
theorem at40540p2 : part 40540 2 = true := by decide +kernel
theorem at40540p3 : part 40540 3 = true := by decide +kernel
theorem tested40540 : Done 40540 40541 := one (join at40540p0 at40540p1 at40540p2 at40540p3)
theorem at40541 : batch kept 40541 2 = true := by decide +kernel
theorem tested40541 : Done 40541 40543 := lane at40541
theorem at40543 : job kept 40543 = true := by decide +kernel
theorem tested40543 : Done 40543 40544 := one at40543
theorem at40544 : job kept 40544 = true := by decide +kernel
theorem tested40544 : Done 40544 40545 := one at40544
theorem at40545p0 : part 40545 0 = true := by decide +kernel
theorem at40545p1 : part 40545 1 = true := by decide +kernel
theorem at40545p2 : part 40545 2 = true := by decide +kernel
theorem at40545p3 : part 40545 3 = true := by decide +kernel
theorem tested40545 : Done 40545 40546 := one (join at40545p0 at40545p1 at40545p2 at40545p3)
theorem at40546p0 : part 40546 0 = true := by decide +kernel
theorem at40546p1 : part 40546 1 = true := by decide +kernel
theorem at40546p2 : part 40546 2 = true := by decide +kernel
theorem at40546p3 : part 40546 3 = true := by decide +kernel
theorem tested40546 : Done 40546 40547 := one (join at40546p0 at40546p1 at40546p2 at40546p3)
theorem at40547 : job kept 40547 = true := by decide +kernel
theorem tested40547 : Done 40547 40548 := one at40547
theorem at40548 : job kept 40548 = true := by decide +kernel
theorem tested40548 : Done 40548 40549 := one at40548
theorem at40549 : job kept 40549 = true := by decide +kernel
theorem tested40549 : Done 40549 40550 := one at40549
theorem at40550 : job kept 40550 = true := by decide +kernel
theorem tested40550 : Done 40550 40551 := one at40550
theorem at40551 : job kept 40551 = true := by decide +kernel
theorem tested40551 : Done 40551 40552 := one at40551
theorem at40552p0 : part 40552 0 = true := by decide +kernel
theorem at40552p1 : part 40552 1 = true := by decide +kernel
theorem at40552p2 : part 40552 2 = true := by decide +kernel
theorem at40552p3 : part 40552 3 = true := by decide +kernel
theorem tested40552 : Done 40552 40553 := one (join at40552p0 at40552p1 at40552p2 at40552p3)
theorem at40553 : job kept 40553 = true := by decide +kernel
theorem tested40553 : Done 40553 40554 := one at40553
theorem at40554 : job kept 40554 = true := by decide +kernel
theorem tested40554 : Done 40554 40555 := one at40554
theorem at40555 : job kept 40555 = true := by decide +kernel
theorem tested40555 : Done 40555 40556 := one at40555
theorem at40556 : batch kept 40556 2 = true := by decide +kernel
theorem tested40556 : Done 40556 40558 := lane at40556
theorem at40558 : job kept 40558 = true := by decide +kernel
theorem tested40558 : Done 40558 40559 := one at40558
theorem at40559 : job kept 40559 = true := by decide +kernel
theorem tested40559 : Done 40559 40560 := one at40559
theorem at40560p0 : part 40560 0 = true := by decide +kernel
theorem at40560p1 : part 40560 1 = true := by decide +kernel
theorem at40560p2 : part 40560 2 = true := by decide +kernel
theorem at40560p3 : part 40560 3 = true := by decide +kernel
theorem tested40560 : Done 40560 40561 := one (join at40560p0 at40560p1 at40560p2 at40560p3)
theorem at40561p0 : part 40561 0 = true := by decide +kernel
theorem at40561p1 : part 40561 1 = true := by decide +kernel
theorem at40561p2 : part 40561 2 = true := by decide +kernel
theorem at40561p3 : part 40561 3 = true := by decide +kernel
theorem tested40561 : Done 40561 40562 := one (join at40561p0 at40561p1 at40561p2 at40561p3)
theorem at40562 : batch kept 40562 2 = true := by decide +kernel
theorem tested40562 : Done 40562 40564 := lane at40562
theorem at40564p0 : part 40564 0 = true := by decide +kernel
theorem at40564p1 : part 40564 1 = true := by decide +kernel
theorem at40564p2 : part 40564 2 = true := by decide +kernel
theorem at40564p3 : part 40564 3 = true := by decide +kernel
theorem tested40564 : Done 40564 40565 := one (join at40564p0 at40564p1 at40564p2 at40564p3)
theorem at40565 : job kept 40565 = true := by decide +kernel
theorem tested40565 : Done 40565 40566 := one at40565
theorem at40566 : job kept 40566 = true := by decide +kernel
theorem tested40566 : Done 40566 40567 := one at40566
theorem at40567 : job kept 40567 = true := by decide +kernel
theorem tested40567 : Done 40567 40568 := one at40567
theorem at40568 : job kept 40568 = true := by decide +kernel
theorem tested40568 : Done 40568 40569 := one at40568
theorem at40569p0 : part 40569 0 = true := by decide +kernel
theorem at40569p1 : part 40569 1 = true := by decide +kernel
theorem at40569p2 : part 40569 2 = true := by decide +kernel
theorem at40569p3 : part 40569 3 = true := by decide +kernel
theorem tested40569 : Done 40569 40570 := one (join at40569p0 at40569p1 at40569p2 at40569p3)
theorem at40570 : job kept 40570 = true := by decide +kernel
theorem tested40570 : Done 40570 40571 := one at40570
theorem at40571 : job kept 40571 = true := by decide +kernel
theorem tested40571 : Done 40571 40572 := one at40571
theorem at40572 : job kept 40572 = true := by decide +kernel
theorem tested40572 : Done 40572 40573 := one at40572
theorem at40573 : job kept 40573 = true := by decide +kernel
theorem tested40573 : Done 40573 40574 := one at40573
theorem at40574 : batch kept 40574 2 = true := by decide +kernel
theorem tested40574 : Done 40574 40576 := lane at40574
theorem at40576p0 : part 40576 0 = true := by decide +kernel
theorem at40576p1 : part 40576 1 = true := by decide +kernel
theorem at40576p2 : part 40576 2 = true := by decide +kernel
theorem at40576p3 : part 40576 3 = true := by decide +kernel
theorem tested40576 : Done 40576 40577 := one (join at40576p0 at40576p1 at40576p2 at40576p3)
theorem at40577 : job kept 40577 = true := by decide +kernel
theorem tested40577 : Done 40577 40578 := one at40577
theorem at40578 : job kept 40578 = true := by decide +kernel
theorem tested40578 : Done 40578 40579 := one at40578
theorem at40579 : job kept 40579 = true := by decide +kernel
theorem tested40579 : Done 40579 40580 := one at40579
theorem at40580 : job kept 40580 = true := by decide +kernel
theorem tested40580 : Done 40580 40581 := one at40580
theorem at40581 : job kept 40581 = true := by decide +kernel
theorem tested40581 : Done 40581 40582 := one at40581
theorem at40582 : job kept 40582 = true := by decide +kernel
theorem tested40582 : Done 40582 40583 := one at40582
theorem at40583 : job kept 40583 = true := by decide +kernel
theorem tested40583 : Done 40583 40584 := one at40583
theorem at40584 : job kept 40584 = true := by decide +kernel
theorem tested40584 : Done 40584 40585 := one at40584
theorem at40585p0 : part 40585 0 = true := by decide +kernel
theorem at40585p1 : part 40585 1 = true := by decide +kernel
theorem at40585p2 : part 40585 2 = true := by decide +kernel
theorem at40585p3 : part 40585 3 = true := by decide +kernel
theorem tested40585 : Done 40585 40586 := one (join at40585p0 at40585p1 at40585p2 at40585p3)
theorem at40586 : batch kept 40586 2 = true := by decide +kernel
theorem tested40586 : Done 40586 40588 := lane at40586
theorem at40588p0 : part 40588 0 = true := by decide +kernel
theorem at40588p1 : part 40588 1 = true := by decide +kernel
theorem at40588p2 : part 40588 2 = true := by decide +kernel
theorem at40588p3 : part 40588 3 = true := by decide +kernel
theorem tested40588 : Done 40588 40589 := one (join at40588p0 at40588p1 at40588p2 at40588p3)
theorem at40589 : batch kept 40589 2 = true := by decide +kernel
theorem tested40589 : Done 40589 40591 := lane at40589
theorem at40591 : job kept 40591 = true := by decide +kernel
theorem tested40591 : Done 40591 40592 := one at40591
theorem at40592 : job kept 40592 = true := by decide +kernel
theorem tested40592 : Done 40592 40593 := one at40592
theorem at40593 : job kept 40593 = true := by decide +kernel
theorem tested40593 : Done 40593 40594 := one at40593
theorem at40594p0 : part 40594 0 = true := by decide +kernel
theorem at40594p1 : part 40594 1 = true := by decide +kernel
theorem at40594p2 : part 40594 2 = true := by decide +kernel
theorem at40594p3 : part 40594 3 = true := by decide +kernel
theorem tested40594 : Done 40594 40595 := one (join at40594p0 at40594p1 at40594p2 at40594p3)
theorem at40595 : job kept 40595 = true := by decide +kernel
theorem tested40595 : Done 40595 40596 := one at40595
theorem at40596p0 : part 40596 0 = true := by decide +kernel
theorem at40596p1 : part 40596 1 = true := by decide +kernel
theorem at40596p2 : part 40596 2 = true := by decide +kernel
theorem at40596p3 : part 40596 3 = true := by decide +kernel
theorem tested40596 : Done 40596 40597 := one (join at40596p0 at40596p1 at40596p2 at40596p3)
theorem at40597 : batch kept 40597 2 = true := by decide +kernel
theorem tested40597 : Done 40597 40599 := lane at40597
theorem at40599 : job kept 40599 = true := by decide +kernel
theorem tested40599 : Done 40599 40600 := one at40599
theorem at40600p0 : part 40600 0 = true := by decide +kernel
theorem at40600p1 : part 40600 1 = true := by decide +kernel
theorem at40600p2 : part 40600 2 = true := by decide +kernel
theorem at40600p3 : part 40600 3 = true := by decide +kernel
theorem tested40600 : Done 40600 40601 := one (join at40600p0 at40600p1 at40600p2 at40600p3)
theorem at40601 : job kept 40601 = true := by decide +kernel
theorem tested40601 : Done 40601 40602 := one at40601
theorem at40602 : job kept 40602 = true := by decide +kernel
theorem tested40602 : Done 40602 40603 := one at40602
theorem at40603 : job kept 40603 = true := by decide +kernel
theorem tested40603 : Done 40603 40604 := one at40603
theorem at40604 : job kept 40604 = true := by decide +kernel
theorem tested40604 : Done 40604 40605 := one at40604
theorem at40605 : job kept 40605 = true := by decide +kernel
theorem tested40605 : Done 40605 40606 := one at40605
theorem at40606p0 : part 40606 0 = true := by decide +kernel
theorem at40606p1 : part 40606 1 = true := by decide +kernel
theorem at40606p2 : part 40606 2 = true := by decide +kernel
theorem at40606p3 : part 40606 3 = true := by decide +kernel
theorem tested40606 : Done 40606 40607 := one (join at40606p0 at40606p1 at40606p2 at40606p3)

theorem page40411 : Done 40411 40607 :=
  (pair (pair (pair (pair (pair (pair (pair tested40411 tested40412) (pair tested40414 (pair tested40415 tested40416))) (pair (pair tested40417 (pair tested40418 tested40419)) (pair tested40420 (pair tested40421 tested40423)))) (pair (pair (pair tested40424 tested40425) (pair tested40426 (pair tested40427 tested40429))) (pair (pair tested40430 (pair tested40431 tested40432)) (pair tested40433 (pair tested40434 tested40435))))) (pair (pair (pair (pair tested40436 tested40438) (pair tested40439 (pair tested40440 tested40441))) (pair (pair tested40442 (pair tested40444 tested40445)) (pair tested40446 (pair tested40447 tested40448)))) (pair (pair (pair tested40449 tested40450) (pair tested40451 (pair tested40452 tested40453))) (pair (pair tested40454 (pair tested40455 tested40456)) (pair tested40457 (pair tested40459 tested40460)))))) (pair (pair (pair (pair (pair tested40461 tested40462) (pair tested40463 (pair tested40464 tested40465))) (pair (pair tested40466 (pair tested40468 tested40469)) (pair tested40470 (pair tested40471 tested40472)))) (pair (pair (pair tested40473 tested40474) (pair tested40475 (pair tested40476 tested40477))) (pair (pair tested40479 (pair tested40480 tested40481)) (pair tested40482 (pair tested40483 tested40484))))) (pair (pair (pair (pair tested40485 tested40486) (pair tested40487 (pair tested40488 tested40489))) (pair (pair tested40490 (pair tested40492 tested40493)) (pair tested40494 (pair tested40495 tested40496)))) (pair (pair (pair tested40497 tested40498) (pair tested40499 (pair tested40500 tested40501))) (pair (pair tested40502 (pair tested40504 tested40505)) (pair tested40506 (pair tested40507 tested40509))))))) (pair (pair (pair (pair (pair (pair tested40510 tested40511) (pair tested40512 (pair tested40513 tested40514))) (pair (pair tested40515 (pair tested40516 tested40517)) (pair tested40518 (pair tested40519 tested40520)))) (pair (pair (pair tested40521 tested40522) (pair tested40523 (pair tested40524 tested40525))) (pair (pair tested40526 (pair tested40528 tested40529)) (pair tested40530 (pair tested40531 tested40532))))) (pair (pair (pair (pair tested40534 tested40535) (pair tested40536 (pair tested40537 tested40538))) (pair (pair tested40539 (pair tested40540 tested40541)) (pair tested40543 (pair tested40544 tested40545)))) (pair (pair (pair tested40546 tested40547) (pair tested40548 (pair tested40549 tested40550))) (pair (pair tested40551 (pair tested40552 tested40553)) (pair tested40554 (pair tested40555 tested40556)))))) (pair (pair (pair (pair (pair tested40558 tested40559) (pair tested40560 (pair tested40561 tested40562))) (pair (pair tested40564 (pair tested40565 tested40566)) (pair tested40567 (pair tested40568 tested40569)))) (pair (pair (pair tested40570 tested40571) (pair tested40572 (pair tested40573 tested40574))) (pair (pair tested40576 (pair tested40577 tested40578)) (pair tested40579 (pair tested40580 tested40581))))) (pair (pair (pair (pair tested40582 tested40583) (pair tested40584 (pair tested40585 tested40586))) (pair (pair tested40588 (pair tested40589 tested40591)) (pair tested40592 (pair tested40593 tested40594)))) (pair (pair (pair tested40595 tested40596) (pair tested40597 (pair tested40599 tested40600))) (pair (pair tested40601 (pair tested40602 tested40603)) (pair tested40604 (pair tested40605 tested40606))))))))

end A366724.Junco
#print axioms A366724.Junco.page40411
