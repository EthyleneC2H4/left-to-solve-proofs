import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at44450 : job kept 44450 = true := by decide +kernel
theorem tested44450 : Done 44450 44451 := one at44450
theorem at44451 : job kept 44451 = true := by decide +kernel
theorem tested44451 : Done 44451 44452 := one at44451
theorem at44452p0 : part 44452 0 = true := by decide +kernel
theorem at44452p1 : part 44452 1 = true := by decide +kernel
theorem at44452p2 : part 44452 2 = true := by decide +kernel
theorem at44452p3 : part 44452 3 = true := by decide +kernel
theorem tested44452 : Done 44452 44453 := one (join at44452p0 at44452p1 at44452p2 at44452p3)
theorem at44453 : job kept 44453 = true := by decide +kernel
theorem tested44453 : Done 44453 44454 := one at44453
theorem at44454 : job kept 44454 = true := by decide +kernel
theorem tested44454 : Done 44454 44455 := one at44454
theorem at44455 : job kept 44455 = true := by decide +kernel
theorem tested44455 : Done 44455 44456 := one at44455
theorem at44456 : job kept 44456 = true := by decide +kernel
theorem tested44456 : Done 44456 44457 := one at44456
theorem at44457 : job kept 44457 = true := by decide +kernel
theorem tested44457 : Done 44457 44458 := one at44457
theorem at44458 : job kept 44458 = true := by decide +kernel
theorem tested44458 : Done 44458 44459 := one at44458
theorem at44459 : job kept 44459 = true := by decide +kernel
theorem tested44459 : Done 44459 44460 := one at44459
theorem at44460 : job kept 44460 = true := by decide +kernel
theorem tested44460 : Done 44460 44461 := one at44460
theorem at44461 : job kept 44461 = true := by decide +kernel
theorem tested44461 : Done 44461 44462 := one at44461
theorem at44462 : batch kept 44462 2 = true := by decide +kernel
theorem tested44462 : Done 44462 44464 := lane at44462
theorem at44464p0 : part 44464 0 = true := by decide +kernel
theorem at44464p1 : part 44464 1 = true := by decide +kernel
theorem at44464p2 : part 44464 2 = true := by decide +kernel
theorem at44464p3 : part 44464 3 = true := by decide +kernel
theorem tested44464 : Done 44464 44465 := one (join at44464p0 at44464p1 at44464p2 at44464p3)
theorem at44465 : job kept 44465 = true := by decide +kernel
theorem tested44465 : Done 44465 44466 := one at44465
theorem at44466p0 : part 44466 0 = true := by decide +kernel
theorem at44466p1 : part 44466 1 = true := by decide +kernel
theorem at44466p2 : part 44466 2 = true := by decide +kernel
theorem at44466p3 : part 44466 3 = true := by decide +kernel
theorem tested44466 : Done 44466 44467 := one (join at44466p0 at44466p1 at44466p2 at44466p3)
theorem at44467 : batch kept 44467 2 = true := by decide +kernel
theorem tested44467 : Done 44467 44469 := lane at44467
theorem at44469 : job kept 44469 = true := by decide +kernel
theorem tested44469 : Done 44469 44470 := one at44469
theorem at44470p0 : part 44470 0 = true := by decide +kernel
theorem at44470p1 : part 44470 1 = true := by decide +kernel
theorem at44470p2 : part 44470 2 = true := by decide +kernel
theorem at44470p3 : part 44470 3 = true := by decide +kernel
theorem tested44470 : Done 44470 44471 := one (join at44470p0 at44470p1 at44470p2 at44470p3)
theorem at44471 : job kept 44471 = true := by decide +kernel
theorem tested44471 : Done 44471 44472 := one at44471
theorem at44472 : job kept 44472 = true := by decide +kernel
theorem tested44472 : Done 44472 44473 := one at44472
theorem at44473p0 : part 44473 0 = true := by decide +kernel
theorem at44473p1 : part 44473 1 = true := by decide +kernel
theorem at44473p2 : part 44473 2 = true := by decide +kernel
theorem at44473p3 : part 44473 3 = true := by decide +kernel
theorem tested44473 : Done 44473 44474 := one (join at44473p0 at44473p1 at44473p2 at44473p3)
theorem at44474 : batch kept 44474 2 = true := by decide +kernel
theorem tested44474 : Done 44474 44476 := lane at44474
theorem at44476p0 : part 44476 0 = true := by decide +kernel
theorem at44476p1 : part 44476 1 = true := by decide +kernel
theorem at44476p2 : part 44476 2 = true := by decide +kernel
theorem at44476p3 : part 44476 3 = true := by decide +kernel
theorem tested44476 : Done 44476 44477 := one (join at44476p0 at44476p1 at44476p2 at44476p3)
theorem at44477 : batch kept 44477 2 = true := by decide +kernel
theorem tested44477 : Done 44477 44479 := lane at44477
theorem at44479 : job kept 44479 = true := by decide +kernel
theorem tested44479 : Done 44479 44480 := one at44479
theorem at44480 : job kept 44480 = true := by decide +kernel
theorem tested44480 : Done 44480 44481 := one at44480
theorem at44481p0 : part 44481 0 = true := by decide +kernel
theorem at44481p1 : part 44481 1 = true := by decide +kernel
theorem at44481p2 : part 44481 2 = true := by decide +kernel
theorem at44481p3 : part 44481 3 = true := by decide +kernel
theorem tested44481 : Done 44481 44482 := one (join at44481p0 at44481p1 at44481p2 at44481p3)
theorem at44482 : job kept 44482 = true := by decide +kernel
theorem tested44482 : Done 44482 44483 := one at44482
theorem at44483 : job kept 44483 = true := by decide +kernel
theorem tested44483 : Done 44483 44484 := one at44483
theorem at44484p0 : part 44484 0 = true := by decide +kernel
theorem at44484p1 : part 44484 1 = true := by decide +kernel
theorem at44484p2 : part 44484 2 = true := by decide +kernel
theorem at44484p3 : part 44484 3 = true := by decide +kernel
theorem tested44484 : Done 44484 44485 := one (join at44484p0 at44484p1 at44484p2 at44484p3)
theorem at44485 : job kept 44485 = true := by decide +kernel
theorem tested44485 : Done 44485 44486 := one at44485
theorem at44486 : batch kept 44486 2 = true := by decide +kernel
theorem tested44486 : Done 44486 44488 := lane at44486
theorem at44488 : job kept 44488 = true := by decide +kernel
theorem tested44488 : Done 44488 44489 := one at44488
theorem at44489 : job kept 44489 = true := by decide +kernel
theorem tested44489 : Done 44489 44490 := one at44489
theorem at44490 : job kept 44490 = true := by decide +kernel
theorem tested44490 : Done 44490 44491 := one at44490
theorem at44491 : job kept 44491 = true := by decide +kernel
theorem tested44491 : Done 44491 44492 := one at44491
theorem at44492 : batch kept 44492 2 = true := by decide +kernel
theorem tested44492 : Done 44492 44494 := lane at44492
theorem at44494p0 : part 44494 0 = true := by decide +kernel
theorem at44494p1 : part 44494 1 = true := by decide +kernel
theorem at44494p2 : part 44494 2 = true := by decide +kernel
theorem at44494p3 : part 44494 3 = true := by decide +kernel
theorem tested44494 : Done 44494 44495 := one (join at44494p0 at44494p1 at44494p2 at44494p3)
theorem at44495 : job kept 44495 = true := by decide +kernel
theorem tested44495 : Done 44495 44496 := one at44495
theorem at44496 : job kept 44496 = true := by decide +kernel
theorem tested44496 : Done 44496 44497 := one at44496
theorem at44497p0 : part 44497 0 = true := by decide +kernel
theorem at44497p1 : part 44497 1 = true := by decide +kernel
theorem at44497p2 : part 44497 2 = true := by decide +kernel
theorem at44497p3 : part 44497 3 = true := by decide +kernel
theorem tested44497 : Done 44497 44498 := one (join at44497p0 at44497p1 at44497p2 at44497p3)
theorem at44498 : batch kept 44498 2 = true := by decide +kernel
theorem tested44498 : Done 44498 44500 := lane at44498
theorem at44500p0 : part 44500 0 = true := by decide +kernel
theorem at44500p1 : part 44500 1 = true := by decide +kernel
theorem at44500p2 : part 44500 2 = true := by decide +kernel
theorem at44500p3 : part 44500 3 = true := by decide +kernel
theorem tested44500 : Done 44500 44501 := one (join at44500p0 at44500p1 at44500p2 at44500p3)
theorem at44501 : batch kept 44501 2 = true := by decide +kernel
theorem tested44501 : Done 44501 44503 := lane at44501
theorem at44503 : job kept 44503 = true := by decide +kernel
theorem tested44503 : Done 44503 44504 := one at44503
theorem at44504 : job kept 44504 = true := by decide +kernel
theorem tested44504 : Done 44504 44505 := one at44504
theorem at44505p0 : part 44505 0 = true := by decide +kernel
theorem at44505p1 : part 44505 1 = true := by decide +kernel
theorem at44505p2 : part 44505 2 = true := by decide +kernel
theorem at44505p3 : part 44505 3 = true := by decide +kernel
theorem tested44505 : Done 44505 44506 := one (join at44505p0 at44505p1 at44505p2 at44505p3)
theorem at44506 : job kept 44506 = true := by decide +kernel
theorem tested44506 : Done 44506 44507 := one at44506
theorem at44507 : job kept 44507 = true := by decide +kernel
theorem tested44507 : Done 44507 44508 := one at44507
theorem at44508 : job kept 44508 = true := by decide +kernel
theorem tested44508 : Done 44508 44509 := one at44508
theorem at44509 : job kept 44509 = true := by decide +kernel
theorem tested44509 : Done 44509 44510 := one at44509
theorem at44510 : batch kept 44510 2 = true := by decide +kernel
theorem tested44510 : Done 44510 44512 := lane at44510
theorem at44512p0 : part 44512 0 = true := by decide +kernel
theorem at44512p1 : part 44512 1 = true := by decide +kernel
theorem at44512p2 : part 44512 2 = true := by decide +kernel
theorem at44512p3 : part 44512 3 = true := by decide +kernel
theorem tested44512 : Done 44512 44513 := one (join at44512p0 at44512p1 at44512p2 at44512p3)
theorem at44513 : job kept 44513 = true := by decide +kernel
theorem tested44513 : Done 44513 44514 := one at44513
theorem at44514 : job kept 44514 = true := by decide +kernel
theorem tested44514 : Done 44514 44515 := one at44514
theorem at44515 : job kept 44515 = true := by decide +kernel
theorem tested44515 : Done 44515 44516 := one at44515
theorem at44516 : batch kept 44516 2 = true := by decide +kernel
theorem tested44516 : Done 44516 44518 := lane at44516
theorem at44518 : job kept 44518 = true := by decide +kernel
theorem tested44518 : Done 44518 44519 := one at44518
theorem at44519 : job kept 44519 = true := by decide +kernel
theorem tested44519 : Done 44519 44520 := one at44519
theorem at44520 : job kept 44520 = true := by decide +kernel
theorem tested44520 : Done 44520 44521 := one at44520
theorem at44521p0 : part 44521 0 = true := by decide +kernel
theorem at44521p1 : part 44521 1 = true := by decide +kernel
theorem at44521p2 : part 44521 2 = true := by decide +kernel
theorem at44521p3 : part 44521 3 = true := by decide +kernel
theorem tested44521 : Done 44521 44522 := one (join at44521p0 at44521p1 at44521p2 at44521p3)
theorem at44522 : batch kept 44522 2 = true := by decide +kernel
theorem tested44522 : Done 44522 44524 := lane at44522
theorem at44524p0 : part 44524 0 = true := by decide +kernel
theorem at44524p1 : part 44524 1 = true := by decide +kernel
theorem at44524p2 : part 44524 2 = true := by decide +kernel
theorem at44524p3 : part 44524 3 = true := by decide +kernel
theorem tested44524 : Done 44524 44525 := one (join at44524p0 at44524p1 at44524p2 at44524p3)
theorem at44525 : job kept 44525 = true := by decide +kernel
theorem tested44525 : Done 44525 44526 := one at44525
theorem at44526 : job kept 44526 = true := by decide +kernel
theorem tested44526 : Done 44526 44527 := one at44526
theorem at44527 : batch kept 44527 2 = true := by decide +kernel
theorem tested44527 : Done 44527 44529 := lane at44527
theorem at44529p0 : part 44529 0 = true := by decide +kernel
theorem at44529p1 : part 44529 1 = true := by decide +kernel
theorem at44529p2 : part 44529 2 = true := by decide +kernel
theorem at44529p3 : part 44529 3 = true := by decide +kernel
theorem tested44529 : Done 44529 44530 := one (join at44529p0 at44529p1 at44529p2 at44529p3)
theorem at44530 : job kept 44530 = true := by decide +kernel
theorem tested44530 : Done 44530 44531 := one at44530
theorem at44531 : job kept 44531 = true := by decide +kernel
theorem tested44531 : Done 44531 44532 := one at44531
theorem at44532 : job kept 44532 = true := by decide +kernel
theorem tested44532 : Done 44532 44533 := one at44532
theorem at44533 : job kept 44533 = true := by decide +kernel
theorem tested44533 : Done 44533 44534 := one at44533
theorem at44534 : batch kept 44534 2 = true := by decide +kernel
theorem tested44534 : Done 44534 44536 := lane at44534
theorem at44536p0 : part 44536 0 = true := by decide +kernel
theorem at44536p1 : part 44536 1 = true := by decide +kernel
theorem at44536p2 : part 44536 2 = true := by decide +kernel
theorem at44536p3 : part 44536 3 = true := by decide +kernel
theorem tested44536 : Done 44536 44537 := one (join at44536p0 at44536p1 at44536p2 at44536p3)
theorem at44537 : job kept 44537 = true := by decide +kernel
theorem tested44537 : Done 44537 44538 := one at44537
theorem at44538 : job kept 44538 = true := by decide +kernel
theorem tested44538 : Done 44538 44539 := one at44538
theorem at44539 : job kept 44539 = true := by decide +kernel
theorem tested44539 : Done 44539 44540 := one at44539
theorem at44540 : job kept 44540 = true := by decide +kernel
theorem tested44540 : Done 44540 44541 := one at44540
theorem at44541 : job kept 44541 = true := by decide +kernel
theorem tested44541 : Done 44541 44542 := one at44541
theorem at44542 : job kept 44542 = true := by decide +kernel
theorem tested44542 : Done 44542 44543 := one at44542
theorem at44543 : job kept 44543 = true := by decide +kernel
theorem tested44543 : Done 44543 44544 := one at44543
theorem at44544 : job kept 44544 = true := by decide +kernel
theorem tested44544 : Done 44544 44545 := one at44544
theorem at44545p0 : part 44545 0 = true := by decide +kernel
theorem at44545p1 : part 44545 1 = true := by decide +kernel
theorem at44545p2 : part 44545 2 = true := by decide +kernel
theorem at44545p3 : part 44545 3 = true := by decide +kernel
theorem tested44545 : Done 44545 44546 := one (join at44545p0 at44545p1 at44545p2 at44545p3)
theorem at44546 : batch kept 44546 2 = true := by decide +kernel
theorem tested44546 : Done 44546 44548 := lane at44546
theorem at44548 : job kept 44548 = true := by decide +kernel
theorem tested44548 : Done 44548 44549 := one at44548
theorem at44549 : job kept 44549 = true := by decide +kernel
theorem tested44549 : Done 44549 44550 := one at44549
theorem at44550 : job kept 44550 = true := by decide +kernel
theorem tested44550 : Done 44550 44551 := one at44550
theorem at44551 : job kept 44551 = true := by decide +kernel
theorem tested44551 : Done 44551 44552 := one at44551
theorem at44552 : job kept 44552 = true := by decide +kernel
theorem tested44552 : Done 44552 44553 := one at44552
theorem at44553 : job kept 44553 = true := by decide +kernel
theorem tested44553 : Done 44553 44554 := one at44553
theorem at44554p0 : part 44554 0 = true := by decide +kernel
theorem at44554p1 : part 44554 1 = true := by decide +kernel
theorem at44554p2 : part 44554 2 = true := by decide +kernel
theorem at44554p3 : part 44554 3 = true := by decide +kernel
theorem tested44554 : Done 44554 44555 := one (join at44554p0 at44554p1 at44554p2 at44554p3)
theorem at44555 : job kept 44555 = true := by decide +kernel
theorem tested44555 : Done 44555 44556 := one at44555
theorem at44556p0 : part 44556 0 = true := by decide +kernel
theorem at44556p1 : part 44556 1 = true := by decide +kernel
theorem at44556p2 : part 44556 2 = true := by decide +kernel
theorem at44556p3 : part 44556 3 = true := by decide +kernel
theorem tested44556 : Done 44556 44557 := one (join at44556p0 at44556p1 at44556p2 at44556p3)
theorem at44557 : job kept 44557 = true := by decide +kernel
theorem tested44557 : Done 44557 44558 := one at44557
theorem at44558 : batch kept 44558 2 = true := by decide +kernel
theorem tested44558 : Done 44558 44560 := lane at44558
theorem at44560p0 : part 44560 0 = true := by decide +kernel
theorem at44560p1 : part 44560 1 = true := by decide +kernel
theorem at44560p2 : part 44560 2 = true := by decide +kernel
theorem at44560p3 : part 44560 3 = true := by decide +kernel
theorem tested44560 : Done 44560 44561 := one (join at44560p0 at44560p1 at44560p2 at44560p3)
theorem at44561 : job kept 44561 = true := by decide +kernel
theorem tested44561 : Done 44561 44562 := one at44561
theorem at44562 : job kept 44562 = true := by decide +kernel
theorem tested44562 : Done 44562 44563 := one at44562
theorem at44563 : job kept 44563 = true := by decide +kernel
theorem tested44563 : Done 44563 44564 := one at44563
theorem at44564 : job kept 44564 = true := by decide +kernel
theorem tested44564 : Done 44564 44565 := one at44564
theorem at44565 : job kept 44565 = true := by decide +kernel
theorem tested44565 : Done 44565 44566 := one at44565
theorem at44566 : job kept 44566 = true := by decide +kernel
theorem tested44566 : Done 44566 44567 := one at44566
theorem at44567 : job kept 44567 = true := by decide +kernel
theorem tested44567 : Done 44567 44568 := one at44567
theorem at44568 : job kept 44568 = true := by decide +kernel
theorem tested44568 : Done 44568 44569 := one at44568
theorem at44569p0 : part 44569 0 = true := by decide +kernel
theorem at44569p1 : part 44569 1 = true := by decide +kernel
theorem at44569p2 : part 44569 2 = true := by decide +kernel
theorem at44569p3 : part 44569 3 = true := by decide +kernel
theorem tested44569 : Done 44569 44570 := one (join at44569p0 at44569p1 at44569p2 at44569p3)
theorem at44570 : job kept 44570 = true := by decide +kernel
theorem tested44570 : Done 44570 44571 := one at44570
theorem at44571 : job kept 44571 = true := by decide +kernel
theorem tested44571 : Done 44571 44572 := one at44571
theorem at44572 : job kept 44572 = true := by decide +kernel
theorem tested44572 : Done 44572 44573 := one at44572
theorem at44573 : job kept 44573 = true := by decide +kernel
theorem tested44573 : Done 44573 44574 := one at44573
theorem at44574 : job kept 44574 = true := by decide +kernel
theorem tested44574 : Done 44574 44575 := one at44574
theorem at44575 : job kept 44575 = true := by decide +kernel
theorem tested44575 : Done 44575 44576 := one at44575
theorem at44576 : job kept 44576 = true := by decide +kernel
theorem tested44576 : Done 44576 44577 := one at44576
theorem at44577 : job kept 44577 = true := by decide +kernel
theorem tested44577 : Done 44577 44578 := one at44577
theorem at44578 : job kept 44578 = true := by decide +kernel
theorem tested44578 : Done 44578 44579 := one at44578
theorem at44579 : job kept 44579 = true := by decide +kernel
theorem tested44579 : Done 44579 44580 := one at44579
theorem at44580 : job kept 44580 = true := by decide +kernel
theorem tested44580 : Done 44580 44581 := one at44580
theorem at44581 : job kept 44581 = true := by decide +kernel
theorem tested44581 : Done 44581 44582 := one at44581
theorem at44582 : batch kept 44582 2 = true := by decide +kernel
theorem tested44582 : Done 44582 44584 := lane at44582
theorem at44584p0 : part 44584 0 = true := by decide +kernel
theorem at44584p1 : part 44584 1 = true := by decide +kernel
theorem at44584p2 : part 44584 2 = true := by decide +kernel
theorem at44584p3 : part 44584 3 = true := by decide +kernel
theorem tested44584 : Done 44584 44585 := one (join at44584p0 at44584p1 at44584p2 at44584p3)
theorem at44585 : job kept 44585 = true := by decide +kernel
theorem tested44585 : Done 44585 44586 := one at44585
theorem at44586 : job kept 44586 = true := by decide +kernel
theorem tested44586 : Done 44586 44587 := one at44586
theorem at44587 : batch kept 44587 2 = true := by decide +kernel
theorem tested44587 : Done 44587 44589 := lane at44587
theorem at44589 : job kept 44589 = true := by decide +kernel
theorem tested44589 : Done 44589 44590 := one at44589
theorem at44590 : job kept 44590 = true := by decide +kernel
theorem tested44590 : Done 44590 44591 := one at44590
theorem at44591 : job kept 44591 = true := by decide +kernel
theorem tested44591 : Done 44591 44592 := one at44591
theorem at44592 : job kept 44592 = true := by decide +kernel
theorem tested44592 : Done 44592 44593 := one at44592
theorem at44593p0 : part 44593 0 = true := by decide +kernel
theorem at44593p1 : part 44593 1 = true := by decide +kernel
theorem at44593p2 : part 44593 2 = true := by decide +kernel
theorem at44593p3 : part 44593 3 = true := by decide +kernel
theorem tested44593 : Done 44593 44594 := one (join at44593p0 at44593p1 at44593p2 at44593p3)
theorem at44594 : batch kept 44594 2 = true := by decide +kernel
theorem tested44594 : Done 44594 44596 := lane at44594
theorem at44596p0 : part 44596 0 = true := by decide +kernel
theorem at44596p1 : part 44596 1 = true := by decide +kernel
theorem at44596p2 : part 44596 2 = true := by decide +kernel
theorem at44596p3 : part 44596 3 = true := by decide +kernel
theorem tested44596 : Done 44596 44597 := one (join at44596p0 at44596p1 at44596p2 at44596p3)
theorem at44597 : batch kept 44597 2 = true := by decide +kernel
theorem tested44597 : Done 44597 44599 := lane at44597
theorem at44599 : job kept 44599 = true := by decide +kernel
theorem tested44599 : Done 44599 44600 := one at44599
theorem at44600 : job kept 44600 = true := by decide +kernel
theorem tested44600 : Done 44600 44601 := one at44600
theorem at44601p0 : part 44601 0 = true := by decide +kernel
theorem at44601p1 : part 44601 1 = true := by decide +kernel
theorem at44601p2 : part 44601 2 = true := by decide +kernel
theorem at44601p3 : part 44601 3 = true := by decide +kernel
theorem tested44601 : Done 44601 44602 := one (join at44601p0 at44601p1 at44601p2 at44601p3)
theorem at44602 : job kept 44602 = true := by decide +kernel
theorem tested44602 : Done 44602 44603 := one at44602
theorem at44603 : job kept 44603 = true := by decide +kernel
theorem tested44603 : Done 44603 44604 := one at44603
theorem at44604 : job kept 44604 = true := by decide +kernel
theorem tested44604 : Done 44604 44605 := one at44604
theorem at44605 : job kept 44605 = true := by decide +kernel
theorem tested44605 : Done 44605 44606 := one at44605
theorem at44606 : batch kept 44606 2 = true := by decide +kernel
theorem tested44606 : Done 44606 44608 := lane at44606
theorem at44608 : job kept 44608 = true := by decide +kernel
theorem tested44608 : Done 44608 44609 := one at44608
theorem at44609 : job kept 44609 = true := by decide +kernel
theorem tested44609 : Done 44609 44610 := one at44609
theorem at44610 : job kept 44610 = true := by decide +kernel
theorem tested44610 : Done 44610 44611 := one at44610
theorem at44611 : job kept 44611 = true := by decide +kernel
theorem tested44611 : Done 44611 44612 := one at44611
theorem at44612 : batch kept 44612 2 = true := by decide +kernel
theorem tested44612 : Done 44612 44614 := lane at44612
theorem at44614 : job kept 44614 = true := by decide +kernel
theorem tested44614 : Done 44614 44615 := one at44614
theorem at44615 : job kept 44615 = true := by decide +kernel
theorem tested44615 : Done 44615 44616 := one at44615
theorem at44616 : job kept 44616 = true := by decide +kernel
theorem tested44616 : Done 44616 44617 := one at44616
theorem at44617p0 : part 44617 0 = true := by decide +kernel
theorem at44617p1 : part 44617 1 = true := by decide +kernel
theorem at44617p2 : part 44617 2 = true := by decide +kernel
theorem at44617p3 : part 44617 3 = true := by decide +kernel
theorem tested44617 : Done 44617 44618 := one (join at44617p0 at44617p1 at44617p2 at44617p3)
theorem at44618 : job kept 44618 = true := by decide +kernel
theorem tested44618 : Done 44618 44619 := one at44618
theorem at44619 : job kept 44619 = true := by decide +kernel
theorem tested44619 : Done 44619 44620 := one at44619
theorem at44620p0 : part 44620 0 = true := by decide +kernel
theorem at44620p1 : part 44620 1 = true := by decide +kernel
theorem at44620p2 : part 44620 2 = true := by decide +kernel
theorem at44620p3 : part 44620 3 = true := by decide +kernel
theorem tested44620 : Done 44620 44621 := one (join at44620p0 at44620p1 at44620p2 at44620p3)
theorem at44621 : batch kept 44621 2 = true := by decide +kernel
theorem tested44621 : Done 44621 44623 := lane at44621
theorem at44623 : job kept 44623 = true := by decide +kernel
theorem tested44623 : Done 44623 44624 := one at44623
theorem at44624 : job kept 44624 = true := by decide +kernel
theorem tested44624 : Done 44624 44625 := one at44624
theorem at44625 : job kept 44625 = true := by decide +kernel
theorem tested44625 : Done 44625 44626 := one at44625
theorem at44626p0 : part 44626 0 = true := by decide +kernel
theorem at44626p1 : part 44626 1 = true := by decide +kernel
theorem at44626p2 : part 44626 2 = true := by decide +kernel
theorem at44626p3 : part 44626 3 = true := by decide +kernel
theorem tested44626 : Done 44626 44627 := one (join at44626p0 at44626p1 at44626p2 at44626p3)
theorem at44627 : job kept 44627 = true := by decide +kernel
theorem tested44627 : Done 44627 44628 := one at44627
theorem at44628 : job kept 44628 = true := by decide +kernel
theorem tested44628 : Done 44628 44629 := one at44628
theorem at44629 : job kept 44629 = true := by decide +kernel
theorem tested44629 : Done 44629 44630 := one at44629
theorem at44630 : job kept 44630 = true := by decide +kernel
theorem tested44630 : Done 44630 44631 := one at44630
theorem at44631 : job kept 44631 = true := by decide +kernel
theorem tested44631 : Done 44631 44632 := one at44631
theorem at44632 : job kept 44632 = true := by decide +kernel
theorem tested44632 : Done 44632 44633 := one at44632
theorem at44633 : job kept 44633 = true := by decide +kernel
theorem tested44633 : Done 44633 44634 := one at44633
theorem at44634 : job kept 44634 = true := by decide +kernel
theorem tested44634 : Done 44634 44635 := one at44634
theorem at44635 : job kept 44635 = true := by decide +kernel
theorem tested44635 : Done 44635 44636 := one at44635
theorem at44636 : batch kept 44636 2 = true := by decide +kernel
theorem tested44636 : Done 44636 44638 := lane at44636
theorem at44638 : job kept 44638 = true := by decide +kernel
theorem tested44638 : Done 44638 44639 := one at44638
theorem at44639 : job kept 44639 = true := by decide +kernel
theorem tested44639 : Done 44639 44640 := one at44639
theorem at44640 : job kept 44640 = true := by decide +kernel
theorem tested44640 : Done 44640 44641 := one at44640
theorem at44641p0 : part 44641 0 = true := by decide +kernel
theorem at44641p1 : part 44641 1 = true := by decide +kernel
theorem at44641p2 : part 44641 2 = true := by decide +kernel
theorem at44641p3 : part 44641 3 = true := by decide +kernel
theorem tested44641 : Done 44641 44642 := one (join at44641p0 at44641p1 at44641p2 at44641p3)
theorem at44642 : batch kept 44642 2 = true := by decide +kernel
theorem tested44642 : Done 44642 44644 := lane at44642
theorem at44644p0 : part 44644 0 = true := by decide +kernel
theorem at44644p1 : part 44644 1 = true := by decide +kernel
theorem at44644p2 : part 44644 2 = true := by decide +kernel
theorem at44644p3 : part 44644 3 = true := by decide +kernel
theorem tested44644 : Done 44644 44645 := one (join at44644p0 at44644p1 at44644p2 at44644p3)
theorem at44645 : job kept 44645 = true := by decide +kernel
theorem tested44645 : Done 44645 44646 := one at44645
theorem at44646 : job kept 44646 = true := by decide +kernel
theorem tested44646 : Done 44646 44647 := one at44646
theorem at44647 : job kept 44647 = true := by decide +kernel
theorem tested44647 : Done 44647 44648 := one at44647
theorem at44648 : job kept 44648 = true := by decide +kernel
theorem tested44648 : Done 44648 44649 := one at44648
theorem at44649p0 : part 44649 0 = true := by decide +kernel
theorem at44649p1 : part 44649 1 = true := by decide +kernel
theorem at44649p2 : part 44649 2 = true := by decide +kernel
theorem at44649p3 : part 44649 3 = true := by decide +kernel
theorem tested44649 : Done 44649 44650 := one (join at44649p0 at44649p1 at44649p2 at44649p3)
theorem at44650 : job kept 44650 = true := by decide +kernel
theorem tested44650 : Done 44650 44651 := one at44650
theorem at44651 : job kept 44651 = true := by decide +kernel
theorem tested44651 : Done 44651 44652 := one at44651
theorem at44652 : job kept 44652 = true := by decide +kernel
theorem tested44652 : Done 44652 44653 := one at44652
theorem at44653 : job kept 44653 = true := by decide +kernel
theorem tested44653 : Done 44653 44654 := one at44653
theorem at44654 : job kept 44654 = true := by decide +kernel
theorem tested44654 : Done 44654 44655 := one at44654
theorem at44655 : job kept 44655 = true := by decide +kernel
theorem tested44655 : Done 44655 44656 := one at44655
theorem at44656p0 : part 44656 0 = true := by decide +kernel
theorem at44656p1 : part 44656 1 = true := by decide +kernel
theorem at44656p2 : part 44656 2 = true := by decide +kernel
theorem at44656p3 : part 44656 3 = true := by decide +kernel
theorem tested44656 : Done 44656 44657 := one (join at44656p0 at44656p1 at44656p2 at44656p3)

theorem page44450 : Done 44450 44657 :=
  (pair (pair (pair (pair (pair (pair (pair tested44450 tested44451) (pair tested44452 (pair tested44453 tested44454))) (pair (pair tested44455 (pair tested44456 tested44457)) (pair tested44458 (pair tested44459 tested44460)))) (pair (pair (pair tested44461 tested44462) (pair tested44464 (pair tested44465 tested44466))) (pair (pair tested44467 (pair tested44469 tested44470)) (pair tested44471 (pair tested44472 tested44473))))) (pair (pair (pair (pair tested44474 tested44476) (pair tested44477 (pair tested44479 tested44480))) (pair (pair tested44481 (pair tested44482 tested44483)) (pair tested44484 (pair tested44485 tested44486)))) (pair (pair (pair tested44488 (pair tested44489 tested44490)) (pair tested44491 (pair tested44492 tested44494))) (pair (pair tested44495 (pair tested44496 tested44497)) (pair tested44498 (pair tested44500 tested44501)))))) (pair (pair (pair (pair (pair tested44503 tested44504) (pair tested44505 (pair tested44506 tested44507))) (pair (pair tested44508 (pair tested44509 tested44510)) (pair tested44512 (pair tested44513 tested44514)))) (pair (pair (pair tested44515 (pair tested44516 tested44518)) (pair tested44519 (pair tested44520 tested44521))) (pair (pair tested44522 (pair tested44524 tested44525)) (pair tested44526 (pair tested44527 tested44529))))) (pair (pair (pair (pair tested44530 tested44531) (pair tested44532 (pair tested44533 tested44534))) (pair (pair tested44536 (pair tested44537 tested44538)) (pair tested44539 (pair tested44540 tested44541)))) (pair (pair (pair tested44542 (pair tested44543 tested44544)) (pair tested44545 (pair tested44546 tested44548))) (pair (pair tested44549 (pair tested44550 tested44551)) (pair tested44552 (pair tested44553 tested44554))))))) (pair (pair (pair (pair (pair (pair tested44555 tested44556) (pair tested44557 (pair tested44558 tested44560))) (pair (pair tested44561 (pair tested44562 tested44563)) (pair tested44564 (pair tested44565 tested44566)))) (pair (pair (pair tested44567 (pair tested44568 tested44569)) (pair tested44570 (pair tested44571 tested44572))) (pair (pair tested44573 (pair tested44574 tested44575)) (pair tested44576 (pair tested44577 tested44578))))) (pair (pair (pair (pair tested44579 tested44580) (pair tested44581 (pair tested44582 tested44584))) (pair (pair tested44585 (pair tested44586 tested44587)) (pair tested44589 (pair tested44590 tested44591)))) (pair (pair (pair tested44592 (pair tested44593 tested44594)) (pair tested44596 (pair tested44597 tested44599))) (pair (pair tested44600 (pair tested44601 tested44602)) (pair tested44603 (pair tested44604 tested44605)))))) (pair (pair (pair (pair (pair tested44606 tested44608) (pair tested44609 (pair tested44610 tested44611))) (pair (pair tested44612 (pair tested44614 tested44615)) (pair tested44616 (pair tested44617 tested44618)))) (pair (pair (pair tested44619 (pair tested44620 tested44621)) (pair tested44623 (pair tested44624 tested44625))) (pair (pair tested44626 (pair tested44627 tested44628)) (pair tested44629 (pair tested44630 tested44631))))) (pair (pair (pair (pair tested44632 tested44633) (pair tested44634 (pair tested44635 tested44636))) (pair (pair tested44638 (pair tested44639 tested44640)) (pair tested44641 (pair tested44642 tested44644)))) (pair (pair (pair tested44645 (pair tested44646 tested44647)) (pair tested44648 (pair tested44649 tested44650))) (pair (pair tested44651 (pair tested44652 tested44653)) (pair tested44654 (pair tested44655 tested44656))))))))

end A366724.Junco
#print axioms A366724.Junco.page44450
