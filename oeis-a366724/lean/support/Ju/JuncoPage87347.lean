import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at87347 : batch kept 87347 3 = true := by decide +kernel
theorem tested87347 : Done 87347 87350 := lane at87347
theorem at87350 : batch kept 87350 2 = true := by decide +kernel
theorem tested87350 : Done 87350 87352 := lane at87350
theorem at87352 : job kept 87352 = true := by decide +kernel
theorem tested87352 : Done 87352 87353 := one at87352
theorem at87353 : batch kept 87353 2 = true := by decide +kernel
theorem tested87353 : Done 87353 87355 := lane at87353
theorem at87355 : batch kept 87355 3 = true := by decide +kernel
theorem tested87355 : Done 87355 87358 := lane at87355
theorem at87358 : batch kept 87358 2 = true := by decide +kernel
theorem tested87358 : Done 87358 87360 := lane at87358
theorem at87360 : job kept 87360 = true := by decide +kernel
theorem tested87360 : Done 87360 87361 := one at87360
theorem at87361p0 : part 87361 0 = true := by decide +kernel
theorem at87361p1 : part 87361 1 = true := by decide +kernel
theorem at87361p2 : part 87361 2 = true := by decide +kernel
theorem at87361p3 : part 87361 3 = true := by decide +kernel
theorem tested87361 : Done 87361 87362 := one (join at87361p0 at87361p1 at87361p2 at87361p3)
theorem at87362 : batch kept 87362 2 = true := by decide +kernel
theorem tested87362 : Done 87362 87364 := lane at87362
theorem at87364 : job kept 87364 = true := by decide +kernel
theorem tested87364 : Done 87364 87365 := one at87364
theorem at87365 : batch kept 87365 3 = true := by decide +kernel
theorem tested87365 : Done 87365 87368 := lane at87365
theorem at87368 : job kept 87368 = true := by decide +kernel
theorem tested87368 : Done 87368 87369 := one at87368
theorem at87369 : job kept 87369 = true := by decide +kernel
theorem tested87369 : Done 87369 87370 := one at87369
theorem at87370 : batch kept 87370 3 = true := by decide +kernel
theorem tested87370 : Done 87370 87373 := lane at87370
theorem at87373 : batch kept 87373 3 = true := by decide +kernel
theorem tested87373 : Done 87373 87376 := lane at87373
theorem at87376 : job kept 87376 = true := by decide +kernel
theorem tested87376 : Done 87376 87377 := one at87376
theorem at87377 : batch kept 87377 3 = true := by decide +kernel
theorem tested87377 : Done 87377 87380 := lane at87377
theorem at87380 : batch kept 87380 2 = true := by decide +kernel
theorem tested87380 : Done 87380 87382 := lane at87380
theorem at87382 : batch kept 87382 2 = true := by decide +kernel
theorem tested87382 : Done 87382 87384 := lane at87382
theorem at87384 : job kept 87384 = true := by decide +kernel
theorem tested87384 : Done 87384 87385 := one at87384
theorem at87385 : job kept 87385 = true := by decide +kernel
theorem tested87385 : Done 87385 87386 := one at87385
theorem at87386 : batch kept 87386 3 = true := by decide +kernel
theorem tested87386 : Done 87386 87389 := lane at87386
theorem at87389 : batch kept 87389 3 = true := by decide +kernel
theorem tested87389 : Done 87389 87392 := lane at87389
theorem at87392 : batch kept 87392 2 = true := by decide +kernel
theorem tested87392 : Done 87392 87394 := lane at87392
theorem at87394 : job kept 87394 = true := by decide +kernel
theorem tested87394 : Done 87394 87395 := one at87394
theorem at87395 : job kept 87395 = true := by decide +kernel
theorem tested87395 : Done 87395 87396 := one at87395
theorem at87396 : job kept 87396 = true := by decide +kernel
theorem tested87396 : Done 87396 87397 := one at87396
theorem at87397 : batch kept 87397 3 = true := by decide +kernel
theorem tested87397 : Done 87397 87400 := lane at87397
theorem at87400 : job kept 87400 = true := by decide +kernel
theorem tested87400 : Done 87400 87401 := one at87400
theorem at87401 : batch kept 87401 3 = true := by decide +kernel
theorem tested87401 : Done 87401 87404 := lane at87401
theorem at87404 : batch kept 87404 2 = true := by decide +kernel
theorem tested87404 : Done 87404 87406 := lane at87404
theorem at87406 : batch kept 87406 2 = true := by decide +kernel
theorem tested87406 : Done 87406 87408 := lane at87406
theorem at87408 : job kept 87408 = true := by decide +kernel
theorem tested87408 : Done 87408 87409 := one at87408
theorem at87409 : job kept 87409 = true := by decide +kernel
theorem tested87409 : Done 87409 87410 := one at87409
theorem at87410 : batch kept 87410 2 = true := by decide +kernel
theorem tested87410 : Done 87410 87412 := lane at87410
theorem at87412 : batch kept 87412 2 = true := by decide +kernel
theorem tested87412 : Done 87412 87414 := lane at87412
theorem at87414 : batch kept 87414 2 = true := by decide +kernel
theorem tested87414 : Done 87414 87416 := lane at87414
theorem at87416 : batch kept 87416 2 = true := by decide +kernel
theorem tested87416 : Done 87416 87418 := lane at87416
theorem at87418 : batch kept 87418 2 = true := by decide +kernel
theorem tested87418 : Done 87418 87420 := lane at87418
theorem at87420 : batch kept 87420 3 = true := by decide +kernel
theorem tested87420 : Done 87420 87423 := lane at87420
theorem at87423 : job kept 87423 = true := by decide +kernel
theorem tested87423 : Done 87423 87424 := one at87423
theorem at87424 : job kept 87424 = true := by decide +kernel
theorem tested87424 : Done 87424 87425 := one at87424
theorem at87425 : batch kept 87425 3 = true := by decide +kernel
theorem tested87425 : Done 87425 87428 := lane at87425
theorem at87428 : batch kept 87428 2 = true := by decide +kernel
theorem tested87428 : Done 87428 87430 := lane at87428
theorem at87430 : batch kept 87430 2 = true := by decide +kernel
theorem tested87430 : Done 87430 87432 := lane at87430
theorem at87432 : job kept 87432 = true := by decide +kernel
theorem tested87432 : Done 87432 87433 := one at87432
theorem at87433 : batch kept 87433 2 = true := by decide +kernel
theorem tested87433 : Done 87433 87435 := lane at87433
theorem at87435 : job kept 87435 = true := by decide +kernel
theorem tested87435 : Done 87435 87436 := one at87435
theorem at87436 : job kept 87436 = true := by decide +kernel
theorem tested87436 : Done 87436 87437 := one at87436
theorem at87437 : batch kept 87437 3 = true := by decide +kernel
theorem tested87437 : Done 87437 87440 := lane at87437
theorem at87440 : job kept 87440 = true := by decide +kernel
theorem tested87440 : Done 87440 87441 := one at87440
theorem at87441 : job kept 87441 = true := by decide +kernel
theorem tested87441 : Done 87441 87442 := one at87441
theorem at87442 : batch kept 87442 2 = true := by decide +kernel
theorem tested87442 : Done 87442 87444 := lane at87442
theorem at87444 : job kept 87444 = true := by decide +kernel
theorem tested87444 : Done 87444 87445 := one at87444
theorem at87445 : batch kept 87445 3 = true := by decide +kernel
theorem tested87445 : Done 87445 87448 := lane at87445
theorem at87448 : batch kept 87448 2 = true := by decide +kernel
theorem tested87448 : Done 87448 87450 := lane at87448
theorem at87450 : job kept 87450 = true := by decide +kernel
theorem tested87450 : Done 87450 87451 := one at87450
theorem at87451 : batch kept 87451 3 = true := by decide +kernel
theorem tested87451 : Done 87451 87454 := lane at87451
theorem at87454 : batch kept 87454 2 = true := by decide +kernel
theorem tested87454 : Done 87454 87456 := lane at87454
theorem at87456 : job kept 87456 = true := by decide +kernel
theorem tested87456 : Done 87456 87457 := one at87456
theorem at87457 : job kept 87457 = true := by decide +kernel
theorem tested87457 : Done 87457 87458 := one at87457
theorem at87458 : batch kept 87458 2 = true := by decide +kernel
theorem tested87458 : Done 87458 87460 := lane at87458
theorem at87460 : job kept 87460 = true := by decide +kernel
theorem tested87460 : Done 87460 87461 := one at87460
theorem at87461 : batch kept 87461 4 = true := by decide +kernel
theorem tested87461 : Done 87461 87465 := lane at87461
theorem at87465 : job kept 87465 = true := by decide +kernel
theorem tested87465 : Done 87465 87466 := one at87465
theorem at87466 : job kept 87466 = true := by decide +kernel
theorem tested87466 : Done 87466 87467 := one at87466
theorem at87467 : batch kept 87467 4 = true := by decide +kernel
theorem tested87467 : Done 87467 87471 := lane at87467
theorem at87471 : batch kept 87471 2 = true := by decide +kernel
theorem tested87471 : Done 87471 87473 := lane at87471
theorem at87473 : batch kept 87473 2 = true := by decide +kernel
theorem tested87473 : Done 87473 87475 := lane at87473
theorem at87475 : batch kept 87475 3 = true := by decide +kernel
theorem tested87475 : Done 87475 87478 := lane at87475
theorem at87478 : batch kept 87478 2 = true := by decide +kernel
theorem tested87478 : Done 87478 87480 := lane at87478
theorem at87480 : job kept 87480 = true := by decide +kernel
theorem tested87480 : Done 87480 87481 := one at87480
theorem at87481p0 : part 87481 0 = true := by decide +kernel
theorem at87481p1 : part 87481 1 = true := by decide +kernel
theorem at87481p2 : part 87481 2 = true := by decide +kernel
theorem at87481p3 : part 87481 3 = true := by decide +kernel
theorem tested87481 : Done 87481 87482 := one (join at87481p0 at87481p1 at87481p2 at87481p3)
theorem at87482 : batch kept 87482 2 = true := by decide +kernel
theorem tested87482 : Done 87482 87484 := lane at87482
theorem at87484 : job kept 87484 = true := by decide +kernel
theorem tested87484 : Done 87484 87485 := one at87484
theorem at87485 : batch kept 87485 3 = true := by decide +kernel
theorem tested87485 : Done 87485 87488 := lane at87485
theorem at87488 : batch kept 87488 2 = true := by decide +kernel
theorem tested87488 : Done 87488 87490 := lane at87488
theorem at87490 : batch kept 87490 2 = true := by decide +kernel
theorem tested87490 : Done 87490 87492 := lane at87490
theorem at87492 : batch kept 87492 3 = true := by decide +kernel
theorem tested87492 : Done 87492 87495 := lane at87492
theorem at87495 : job kept 87495 = true := by decide +kernel
theorem tested87495 : Done 87495 87496 := one at87495
theorem at87496 : job kept 87496 = true := by decide +kernel
theorem tested87496 : Done 87496 87497 := one at87496
theorem at87497 : batch kept 87497 3 = true := by decide +kernel
theorem tested87497 : Done 87497 87500 := lane at87497
theorem at87500 : batch kept 87500 2 = true := by decide +kernel
theorem tested87500 : Done 87500 87502 := lane at87500
theorem at87502 : batch kept 87502 2 = true := by decide +kernel
theorem tested87502 : Done 87502 87504 := lane at87502
theorem at87504 : job kept 87504 = true := by decide +kernel
theorem tested87504 : Done 87504 87505 := one at87504
theorem at87505 : job kept 87505 = true := by decide +kernel
theorem tested87505 : Done 87505 87506 := one at87505
theorem at87506 : batch kept 87506 2 = true := by decide +kernel
theorem tested87506 : Done 87506 87508 := lane at87506
theorem at87508 : job kept 87508 = true := by decide +kernel
theorem tested87508 : Done 87508 87509 := one at87508
theorem at87509 : batch kept 87509 4 = true := by decide +kernel
theorem tested87509 : Done 87509 87513 := lane at87509
theorem at87513 : job kept 87513 = true := by decide +kernel
theorem tested87513 : Done 87513 87514 := one at87513
theorem at87514 : batch kept 87514 2 = true := by decide +kernel
theorem tested87514 : Done 87514 87516 := lane at87514
theorem at87516 : job kept 87516 = true := by decide +kernel
theorem tested87516 : Done 87516 87517 := one at87516
theorem at87517 : batch kept 87517 3 = true := by decide +kernel
theorem tested87517 : Done 87517 87520 := lane at87517
theorem at87520 : job kept 87520 = true := by decide +kernel
theorem tested87520 : Done 87520 87521 := one at87520
theorem at87521 : batch kept 87521 2 = true := by decide +kernel
theorem tested87521 : Done 87521 87523 := lane at87521
theorem at87523 : batch kept 87523 3 = true := by decide +kernel
theorem tested87523 : Done 87523 87526 := lane at87523
theorem at87526 : batch kept 87526 2 = true := by decide +kernel
theorem tested87526 : Done 87526 87528 := lane at87526
theorem at87528 : job kept 87528 = true := by decide +kernel
theorem tested87528 : Done 87528 87529 := one at87528
theorem at87529p0 : part 87529 0 = true := by decide +kernel
theorem at87529p1 : part 87529 1 = true := by decide +kernel
theorem at87529p2 : part 87529 2 = true := by decide +kernel
theorem at87529p3 : part 87529 3 = true := by decide +kernel
theorem tested87529 : Done 87529 87530 := one (join at87529p0 at87529p1 at87529p2 at87529p3)
theorem at87530 : batch kept 87530 3 = true := by decide +kernel
theorem tested87530 : Done 87530 87533 := lane at87530
theorem at87533 : batch kept 87533 3 = true := by decide +kernel
theorem tested87533 : Done 87533 87536 := lane at87533
theorem at87536 : batch kept 87536 2 = true := by decide +kernel
theorem tested87536 : Done 87536 87538 := lane at87536
theorem at87538 : batch kept 87538 2 = true := by decide +kernel
theorem tested87538 : Done 87538 87540 := lane at87538
theorem at87540 : job kept 87540 = true := by decide +kernel
theorem tested87540 : Done 87540 87541 := one at87540
theorem at87541 : batch kept 87541 3 = true := by decide +kernel
theorem tested87541 : Done 87541 87544 := lane at87541
theorem at87544 : job kept 87544 = true := by decide +kernel
theorem tested87544 : Done 87544 87545 := one at87544
theorem at87545 : batch kept 87545 4 = true := by decide +kernel
theorem tested87545 : Done 87545 87549 := lane at87545
theorem at87549 : job kept 87549 = true := by decide +kernel
theorem tested87549 : Done 87549 87550 := one at87549
theorem at87550 : job kept 87550 = true := by decide +kernel
theorem tested87550 : Done 87550 87551 := one at87550
theorem at87551 : batch kept 87551 2 = true := by decide +kernel
theorem tested87551 : Done 87551 87553 := lane at87551
theorem at87553 : batch kept 87553 2 = true := by decide +kernel
theorem tested87553 : Done 87553 87555 := lane at87553
theorem at87555 : job kept 87555 = true := by decide +kernel
theorem tested87555 : Done 87555 87556 := one at87555
theorem at87556 : job kept 87556 = true := by decide +kernel
theorem tested87556 : Done 87556 87557 := one at87556
theorem at87557 : batch kept 87557 4 = true := by decide +kernel
theorem tested87557 : Done 87557 87561 := lane at87557
theorem at87561 : job kept 87561 = true := by decide +kernel
theorem tested87561 : Done 87561 87562 := one at87561
theorem at87562 : batch kept 87562 2 = true := by decide +kernel
theorem tested87562 : Done 87562 87564 := lane at87562
theorem at87564 : job kept 87564 = true := by decide +kernel
theorem tested87564 : Done 87564 87565 := one at87564
theorem at87565 : batch kept 87565 3 = true := by decide +kernel
theorem tested87565 : Done 87565 87568 := lane at87565
theorem at87568 : job kept 87568 = true := by decide +kernel
theorem tested87568 : Done 87568 87569 := one at87568
theorem at87569 : batch kept 87569 2 = true := by decide +kernel
theorem tested87569 : Done 87569 87571 := lane at87569
theorem at87571 : batch kept 87571 3 = true := by decide +kernel
theorem tested87571 : Done 87571 87574 := lane at87571
theorem at87574 : batch kept 87574 2 = true := by decide +kernel
theorem tested87574 : Done 87574 87576 := lane at87574
theorem at87576 : job kept 87576 = true := by decide +kernel
theorem tested87576 : Done 87576 87577 := one at87576
theorem at87577 : batch kept 87577 2 = true := by decide +kernel
theorem tested87577 : Done 87577 87579 := lane at87577
theorem at87579 : job kept 87579 = true := by decide +kernel
theorem tested87579 : Done 87579 87580 := one at87579
theorem at87580 : batch kept 87580 2 = true := by decide +kernel
theorem tested87580 : Done 87580 87582 := lane at87580
theorem at87582 : batch kept 87582 3 = true := by decide +kernel
theorem tested87582 : Done 87582 87585 := lane at87582
theorem at87585 : job kept 87585 = true := by decide +kernel
theorem tested87585 : Done 87585 87586 := one at87585
theorem at87586 : job kept 87586 = true := by decide +kernel
theorem tested87586 : Done 87586 87587 := one at87586
theorem at87587 : batch kept 87587 4 = true := by decide +kernel
theorem tested87587 : Done 87587 87591 := lane at87587
theorem at87591 : job kept 87591 = true := by decide +kernel
theorem tested87591 : Done 87591 87592 := one at87591
theorem at87592 : job kept 87592 = true := by decide +kernel
theorem tested87592 : Done 87592 87593 := one at87592
theorem at87593 : batch kept 87593 2 = true := by decide +kernel
theorem tested87593 : Done 87593 87595 := lane at87593
theorem at87595 : batch kept 87595 3 = true := by decide +kernel
theorem tested87595 : Done 87595 87598 := lane at87595
theorem at87598 : batch kept 87598 2 = true := by decide +kernel
theorem tested87598 : Done 87598 87600 := lane at87598
theorem at87600 : job kept 87600 = true := by decide +kernel
theorem tested87600 : Done 87600 87601 := one at87600
theorem at87601 : job kept 87601 = true := by decide +kernel
theorem tested87601 : Done 87601 87602 := one at87601
theorem at87602 : batch kept 87602 2 = true := by decide +kernel
theorem tested87602 : Done 87602 87604 := lane at87602
theorem at87604p0 : part 87604 0 = true := by decide +kernel
theorem at87604p1 : part 87604 1 = true := by decide +kernel
theorem at87604p2 : part 87604 2 = true := by decide +kernel
theorem at87604p3 : part 87604 3 = true := by decide +kernel
theorem tested87604 : Done 87604 87605 := one (join at87604p0 at87604p1 at87604p2 at87604p3)
theorem at87605 : batch kept 87605 3 = true := by decide +kernel
theorem tested87605 : Done 87605 87608 := lane at87605
theorem at87608 : batch kept 87608 2 = true := by decide +kernel
theorem tested87608 : Done 87608 87610 := lane at87608
theorem at87610 : batch kept 87610 2 = true := by decide +kernel
theorem tested87610 : Done 87610 87612 := lane at87610
theorem at87612 : batch kept 87612 3 = true := by decide +kernel
theorem tested87612 : Done 87612 87615 := lane at87612
theorem at87615 : job kept 87615 = true := by decide +kernel
theorem tested87615 : Done 87615 87616 := one at87615
theorem at87616 : job kept 87616 = true := by decide +kernel
theorem tested87616 : Done 87616 87617 := one at87616
theorem at87617 : batch kept 87617 3 = true := by decide +kernel
theorem tested87617 : Done 87617 87620 := lane at87617
theorem at87620 : batch kept 87620 2 = true := by decide +kernel
theorem tested87620 : Done 87620 87622 := lane at87620
theorem at87622 : batch kept 87622 3 = true := by decide +kernel
theorem tested87622 : Done 87622 87625 := lane at87622
theorem at87625 : job kept 87625 = true := by decide +kernel
theorem tested87625 : Done 87625 87626 := one at87625
theorem at87626 : batch kept 87626 2 = true := by decide +kernel
theorem tested87626 : Done 87626 87628 := lane at87626
theorem at87628 : job kept 87628 = true := by decide +kernel
theorem tested87628 : Done 87628 87629 := one at87628
theorem at87629 : batch kept 87629 4 = true := by decide +kernel
theorem tested87629 : Done 87629 87633 := lane at87629
theorem at87633 : job kept 87633 = true := by decide +kernel
theorem tested87633 : Done 87633 87634 := one at87633
theorem at87634 : job kept 87634 = true := by decide +kernel
theorem tested87634 : Done 87634 87635 := one at87634
theorem at87635 : batch kept 87635 4 = true := by decide +kernel
theorem tested87635 : Done 87635 87639 := lane at87635
theorem at87639 : job kept 87639 = true := by decide +kernel
theorem tested87639 : Done 87639 87640 := one at87639
theorem at87640 : job kept 87640 = true := by decide +kernel
theorem tested87640 : Done 87640 87641 := one at87640
theorem at87641 : batch kept 87641 3 = true := by decide +kernel
theorem tested87641 : Done 87641 87644 := lane at87641
theorem at87644 : batch kept 87644 2 = true := by decide +kernel
theorem tested87644 : Done 87644 87646 := lane at87644
theorem at87646 : job kept 87646 = true := by decide +kernel
theorem tested87646 : Done 87646 87647 := one at87646
theorem at87647 : batch kept 87647 2 = true := by decide +kernel
theorem tested87647 : Done 87647 87649 := lane at87647
theorem at87649p0 : part 87649 0 = true := by decide +kernel
theorem at87649p1 : part 87649 1 = true := by decide +kernel
theorem at87649p2 : part 87649 2 = true := by decide +kernel
theorem at87649p3 : part 87649 3 = true := by decide +kernel
theorem tested87649 : Done 87649 87650 := one (join at87649p0 at87649p1 at87649p2 at87649p3)
theorem at87650 : batch kept 87650 4 = true := by decide +kernel
theorem tested87650 : Done 87650 87654 := lane at87650
theorem at87654 : batch kept 87654 2 = true := by decide +kernel
theorem tested87654 : Done 87654 87656 := lane at87654
theorem at87656 : batch kept 87656 2 = true := by decide +kernel
theorem tested87656 : Done 87656 87658 := lane at87656
theorem at87658 : batch kept 87658 2 = true := by decide +kernel
theorem tested87658 : Done 87658 87660 := lane at87658
theorem at87660 : job kept 87660 = true := by decide +kernel
theorem tested87660 : Done 87660 87661 := one at87660
theorem at87661 : batch kept 87661 3 = true := by decide +kernel
theorem tested87661 : Done 87661 87664 := lane at87661
theorem at87664 : job kept 87664 = true := by decide +kernel
theorem tested87664 : Done 87664 87665 := one at87664
theorem at87665 : batch kept 87665 2 = true := by decide +kernel
theorem tested87665 : Done 87665 87667 := lane at87665
theorem at87667 : batch kept 87667 3 = true := by decide +kernel
theorem tested87667 : Done 87667 87670 := lane at87667
theorem at87670 : job kept 87670 = true := by decide +kernel
theorem tested87670 : Done 87670 87671 := one at87670
theorem at87671 : batch kept 87671 2 = true := by decide +kernel
theorem tested87671 : Done 87671 87673 := lane at87671
theorem at87673 : job kept 87673 = true := by decide +kernel
theorem tested87673 : Done 87673 87674 := one at87673
theorem at87674 : batch kept 87674 2 = true := by decide +kernel
theorem tested87674 : Done 87674 87676 := lane at87674
theorem at87676 : job kept 87676 = true := by decide +kernel
theorem tested87676 : Done 87676 87677 := one at87676
theorem at87677 : batch kept 87677 4 = true := by decide +kernel
theorem tested87677 : Done 87677 87681 := lane at87677
theorem at87681 : job kept 87681 = true := by decide +kernel
theorem tested87681 : Done 87681 87682 := one at87681
theorem at87682 : batch kept 87682 2 = true := by decide +kernel
theorem tested87682 : Done 87682 87684 := lane at87682
theorem at87684 : job kept 87684 = true := by decide +kernel
theorem tested87684 : Done 87684 87685 := one at87684
theorem at87685 : batch kept 87685 3 = true := by decide +kernel
theorem tested87685 : Done 87685 87688 := lane at87685
theorem at87688 : job kept 87688 = true := by decide +kernel
theorem tested87688 : Done 87688 87689 := one at87688
theorem at87689 : batch kept 87689 2 = true := by decide +kernel
theorem tested87689 : Done 87689 87691 := lane at87689
theorem at87691 : batch kept 87691 3 = true := by decide +kernel
theorem tested87691 : Done 87691 87694 := lane at87691
theorem at87694 : batch kept 87694 2 = true := by decide +kernel
theorem tested87694 : Done 87694 87696 := lane at87694
theorem at87696 : job kept 87696 = true := by decide +kernel
theorem tested87696 : Done 87696 87697 := one at87696
theorem at87697 : job kept 87697 = true := by decide +kernel
theorem tested87697 : Done 87697 87698 := one at87697
theorem at87698 : batch kept 87698 2 = true := by decide +kernel
theorem tested87698 : Done 87698 87700 := lane at87698
theorem at87700 : job kept 87700 = true := by decide +kernel
theorem tested87700 : Done 87700 87701 := one at87700
theorem at87701 : batch kept 87701 4 = true := by decide +kernel
theorem tested87701 : Done 87701 87705 := lane at87701
theorem at87705 : job kept 87705 = true := by decide +kernel
theorem tested87705 : Done 87705 87706 := one at87705
theorem at87706 : batch kept 87706 2 = true := by decide +kernel
theorem tested87706 : Done 87706 87708 := lane at87706
theorem at87708 : batch kept 87708 2 = true := by decide +kernel
theorem tested87708 : Done 87708 87710 := lane at87708
theorem at87710 : batch kept 87710 2 = true := by decide +kernel
theorem tested87710 : Done 87710 87712 := lane at87710
theorem at87712 : job kept 87712 = true := by decide +kernel
theorem tested87712 : Done 87712 87713 := one at87712
theorem at87713 : batch kept 87713 3 = true := by decide +kernel
theorem tested87713 : Done 87713 87716 := lane at87713
theorem at87716 : batch kept 87716 2 = true := by decide +kernel
theorem tested87716 : Done 87716 87718 := lane at87716
theorem at87718 : batch kept 87718 2 = true := by decide +kernel
theorem tested87718 : Done 87718 87720 := lane at87718
theorem at87720 : job kept 87720 = true := by decide +kernel
theorem tested87720 : Done 87720 87721 := one at87720
theorem at87721 : job kept 87721 = true := by decide +kernel
theorem tested87721 : Done 87721 87722 := one at87721
theorem at87722 : batch kept 87722 2 = true := by decide +kernel
theorem tested87722 : Done 87722 87724 := lane at87722
theorem at87724 : job kept 87724 = true := by decide +kernel
theorem tested87724 : Done 87724 87725 := one at87724
theorem at87725 : batch kept 87725 4 = true := by decide +kernel
theorem tested87725 : Done 87725 87729 := lane at87725
theorem at87729 : job kept 87729 = true := by decide +kernel
theorem tested87729 : Done 87729 87730 := one at87729
theorem at87730 : job kept 87730 = true := by decide +kernel
theorem tested87730 : Done 87730 87731 := one at87730
theorem at87731 : batch kept 87731 3 = true := by decide +kernel
theorem tested87731 : Done 87731 87734 := lane at87731
theorem at87734 : batch kept 87734 2 = true := by decide +kernel
theorem tested87734 : Done 87734 87736 := lane at87734
theorem at87736 : job kept 87736 = true := by decide +kernel
theorem tested87736 : Done 87736 87737 := one at87736
theorem at87737 : batch kept 87737 2 = true := by decide +kernel
theorem tested87737 : Done 87737 87739 := lane at87737
theorem at87739 : batch kept 87739 2 = true := by decide +kernel
theorem tested87739 : Done 87739 87741 := lane at87739
theorem at87741 : batch kept 87741 3 = true := by decide +kernel
theorem tested87741 : Done 87741 87744 := lane at87741
theorem at87744 : job kept 87744 = true := by decide +kernel
theorem tested87744 : Done 87744 87745 := one at87744
theorem at87745 : job kept 87745 = true := by decide +kernel
theorem tested87745 : Done 87745 87746 := one at87745
theorem at87746 : batch kept 87746 2 = true := by decide +kernel
theorem tested87746 : Done 87746 87748 := lane at87746
theorem at87748 : batch kept 87748 2 = true := by decide +kernel
theorem tested87748 : Done 87748 87750 := lane at87748
theorem at87750 : batch kept 87750 2 = true := by decide +kernel
theorem tested87750 : Done 87750 87752 := lane at87750
theorem at87752 : batch kept 87752 2 = true := by decide +kernel
theorem tested87752 : Done 87752 87754 := lane at87752
theorem at87754 : job kept 87754 = true := by decide +kernel
theorem tested87754 : Done 87754 87755 := one at87754
theorem at87755 : batch kept 87755 3 = true := by decide +kernel
theorem tested87755 : Done 87755 87758 := lane at87755
theorem at87758 : batch kept 87758 2 = true := by decide +kernel
theorem tested87758 : Done 87758 87760 := lane at87758
theorem at87760 : job kept 87760 = true := by decide +kernel
theorem tested87760 : Done 87760 87761 := one at87760
theorem at87761 : batch kept 87761 3 = true := by decide +kernel
theorem tested87761 : Done 87761 87764 := lane at87761
theorem at87764 : batch kept 87764 2 = true := by decide +kernel
theorem tested87764 : Done 87764 87766 := lane at87764
theorem at87766 : batch kept 87766 2 = true := by decide +kernel
theorem tested87766 : Done 87766 87768 := lane at87766
theorem at87768 : job kept 87768 = true := by decide +kernel
theorem tested87768 : Done 87768 87769 := one at87768
theorem at87769 : job kept 87769 = true := by decide +kernel
theorem tested87769 : Done 87769 87770 := one at87769
theorem at87770 : batch kept 87770 2 = true := by decide +kernel
theorem tested87770 : Done 87770 87772 := lane at87770
theorem at87772 : batch kept 87772 2 = true := by decide +kernel
theorem tested87772 : Done 87772 87774 := lane at87772
theorem at87774 : job kept 87774 = true := by decide +kernel
theorem tested87774 : Done 87774 87775 := one at87774
theorem at87775 : batch kept 87775 2 = true := by decide +kernel
theorem tested87775 : Done 87775 87777 := lane at87775
theorem at87777 : batch kept 87777 3 = true := by decide +kernel
theorem tested87777 : Done 87777 87780 := lane at87777
theorem at87780 : job kept 87780 = true := by decide +kernel
theorem tested87780 : Done 87780 87781 := one at87780
theorem at87781 : batch kept 87781 3 = true := by decide +kernel
theorem tested87781 : Done 87781 87784 := lane at87781
theorem at87784 : job kept 87784 = true := by decide +kernel
theorem tested87784 : Done 87784 87785 := one at87784
theorem at87785 : batch kept 87785 2 = true := by decide +kernel
theorem tested87785 : Done 87785 87787 := lane at87785
theorem at87787 : batch kept 87787 3 = true := by decide +kernel
theorem tested87787 : Done 87787 87790 := lane at87787
theorem at87790 : batch kept 87790 2 = true := by decide +kernel
theorem tested87790 : Done 87790 87792 := lane at87790
theorem at87792 : job kept 87792 = true := by decide +kernel
theorem tested87792 : Done 87792 87793 := one at87792
theorem at87793 : job kept 87793 = true := by decide +kernel
theorem tested87793 : Done 87793 87794 := one at87793
theorem at87794 : batch kept 87794 2 = true := by decide +kernel
theorem tested87794 : Done 87794 87796 := lane at87794
theorem at87796p0 : part 87796 0 = true := by decide +kernel
theorem at87796p1 : part 87796 1 = true := by decide +kernel
theorem at87796p2 : part 87796 2 = true := by decide +kernel
theorem at87796p3 : part 87796 3 = true := by decide +kernel
theorem tested87796 : Done 87796 87797 := one (join at87796p0 at87796p1 at87796p2 at87796p3)
theorem at87797 : batch kept 87797 4 = true := by decide +kernel
theorem tested87797 : Done 87797 87801 := lane at87797
theorem at87801 : job kept 87801 = true := by decide +kernel
theorem tested87801 : Done 87801 87802 := one at87801
theorem at87802 : batch kept 87802 2 = true := by decide +kernel
theorem tested87802 : Done 87802 87804 := lane at87802
theorem at87804 : batch kept 87804 3 = true := by decide +kernel
theorem tested87804 : Done 87804 87807 := lane at87804
theorem at87807 : batch kept 87807 2 = true := by decide +kernel
theorem tested87807 : Done 87807 87809 := lane at87807
theorem at87809 : job kept 87809 = true := by decide +kernel
theorem tested87809 : Done 87809 87810 := one at87809
theorem at87810 : job kept 87810 = true := by decide +kernel
theorem tested87810 : Done 87810 87811 := one at87810
theorem at87811 : batch kept 87811 3 = true := by decide +kernel
theorem tested87811 : Done 87811 87814 := lane at87811
theorem at87814 : job kept 87814 = true := by decide +kernel
theorem tested87814 : Done 87814 87815 := one at87814
theorem at87815 : batch kept 87815 2 = true := by decide +kernel
theorem tested87815 : Done 87815 87817 := lane at87815
theorem at87817 : job kept 87817 = true := by decide +kernel
theorem tested87817 : Done 87817 87818 := one at87817
theorem at87818 : batch kept 87818 2 = true := by decide +kernel
theorem tested87818 : Done 87818 87820 := lane at87818
theorem at87820 : batch kept 87820 2 = true := by decide +kernel
theorem tested87820 : Done 87820 87822 := lane at87820
theorem at87822 : batch kept 87822 3 = true := by decide +kernel
theorem tested87822 : Done 87822 87825 := lane at87822
theorem at87825 : job kept 87825 = true := by decide +kernel
theorem tested87825 : Done 87825 87826 := one at87825
theorem at87826 : job kept 87826 = true := by decide +kernel
theorem tested87826 : Done 87826 87827 := one at87826

theorem page87347 : Done 87347 87827 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested87347 tested87350) (pair tested87352 tested87353)) (pair (pair tested87355 tested87358) (pair tested87360 tested87361))) (pair (pair (pair tested87362 tested87364) (pair tested87365 tested87368)) (pair (pair tested87369 tested87370) (pair tested87373 tested87376)))) (pair (pair (pair (pair tested87377 tested87380) (pair tested87382 tested87384)) (pair (pair tested87385 tested87386) (pair tested87389 tested87392))) (pair (pair (pair tested87394 tested87395) (pair tested87396 tested87397)) (pair (pair tested87400 tested87401) (pair tested87404 tested87406))))) (pair (pair (pair (pair (pair tested87408 tested87409) (pair tested87410 tested87412)) (pair (pair tested87414 tested87416) (pair tested87418 tested87420))) (pair (pair (pair tested87423 tested87424) (pair tested87425 tested87428)) (pair (pair tested87430 tested87432) (pair tested87433 tested87435)))) (pair (pair (pair (pair tested87436 tested87437) (pair tested87440 tested87441)) (pair (pair tested87442 tested87444) (pair tested87445 tested87448))) (pair (pair (pair tested87450 tested87451) (pair tested87454 tested87456)) (pair (pair tested87457 tested87458) (pair tested87460 tested87461)))))) (pair (pair (pair (pair (pair (pair tested87465 tested87466) (pair tested87467 tested87471)) (pair (pair tested87473 tested87475) (pair tested87478 tested87480))) (pair (pair (pair tested87481 tested87482) (pair tested87484 tested87485)) (pair (pair tested87488 tested87490) (pair tested87492 tested87495)))) (pair (pair (pair (pair tested87496 tested87497) (pair tested87500 tested87502)) (pair (pair tested87504 tested87505) (pair tested87506 tested87508))) (pair (pair (pair tested87509 tested87513) (pair tested87514 tested87516)) (pair (pair tested87517 tested87520) (pair tested87521 tested87523))))) (pair (pair (pair (pair (pair tested87526 tested87528) (pair tested87529 tested87530)) (pair (pair tested87533 tested87536) (pair tested87538 tested87540))) (pair (pair (pair tested87541 tested87544) (pair tested87545 tested87549)) (pair (pair tested87550 tested87551) (pair tested87553 tested87555)))) (pair (pair (pair (pair tested87556 tested87557) (pair tested87561 tested87562)) (pair (pair tested87564 tested87565) (pair tested87568 tested87569))) (pair (pair (pair tested87571 tested87574) (pair tested87576 tested87577)) (pair (pair tested87579 tested87580) (pair tested87582 tested87585))))))) (pair (pair (pair (pair (pair (pair (pair tested87586 tested87587) (pair tested87591 tested87592)) (pair (pair tested87593 tested87595) (pair tested87598 tested87600))) (pair (pair (pair tested87601 tested87602) (pair tested87604 tested87605)) (pair (pair tested87608 tested87610) (pair tested87612 tested87615)))) (pair (pair (pair (pair tested87616 tested87617) (pair tested87620 tested87622)) (pair (pair tested87625 tested87626) (pair tested87628 tested87629))) (pair (pair (pair tested87633 tested87634) (pair tested87635 tested87639)) (pair (pair tested87640 tested87641) (pair tested87644 tested87646))))) (pair (pair (pair (pair (pair tested87647 tested87649) (pair tested87650 tested87654)) (pair (pair tested87656 tested87658) (pair tested87660 tested87661))) (pair (pair (pair tested87664 tested87665) (pair tested87667 tested87670)) (pair (pair tested87671 tested87673) (pair tested87674 tested87676)))) (pair (pair (pair (pair tested87677 tested87681) (pair tested87682 tested87684)) (pair (pair tested87685 tested87688) (pair tested87689 tested87691))) (pair (pair (pair tested87694 tested87696) (pair tested87697 tested87698)) (pair (pair tested87700 tested87701) (pair tested87705 tested87706)))))) (pair (pair (pair (pair (pair (pair tested87708 tested87710) (pair tested87712 tested87713)) (pair (pair tested87716 tested87718) (pair tested87720 tested87721))) (pair (pair (pair tested87722 tested87724) (pair tested87725 tested87729)) (pair (pair tested87730 tested87731) (pair tested87734 tested87736)))) (pair (pair (pair (pair tested87737 tested87739) (pair tested87741 tested87744)) (pair (pair tested87745 tested87746) (pair tested87748 tested87750))) (pair (pair (pair tested87752 tested87754) (pair tested87755 tested87758)) (pair (pair tested87760 tested87761) (pair tested87764 tested87766))))) (pair (pair (pair (pair (pair tested87768 tested87769) (pair tested87770 tested87772)) (pair (pair tested87774 tested87775) (pair tested87777 tested87780))) (pair (pair (pair tested87781 tested87784) (pair tested87785 tested87787)) (pair (pair tested87790 tested87792) (pair tested87793 tested87794)))) (pair (pair (pair (pair tested87796 tested87797) (pair tested87801 tested87802)) (pair (pair tested87804 tested87807) (pair tested87809 tested87810))) (pair (pair (pair tested87811 tested87814) (pair tested87815 tested87817)) (pair (pair tested87818 tested87820) (pair tested87822 (pair tested87825 tested87826)))))))))

end A366724.Junco
#print axioms A366724.Junco.page87347
