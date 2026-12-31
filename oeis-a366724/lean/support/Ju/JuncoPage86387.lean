import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at86387 : batch kept 86387 2 = true := by decide +kernel
theorem tested86387 : Done 86387 86389 := lane at86387
theorem at86389 : batch kept 86389 3 = true := by decide +kernel
theorem tested86389 : Done 86389 86392 := lane at86389
theorem at86392 : batch kept 86392 2 = true := by decide +kernel
theorem tested86392 : Done 86392 86394 := lane at86392
theorem at86394 : batch kept 86394 2 = true := by decide +kernel
theorem tested86394 : Done 86394 86396 := lane at86394
theorem at86396 : batch kept 86396 4 = true := by decide +kernel
theorem tested86396 : Done 86396 86400 := lane at86396
theorem at86400 : job kept 86400 = true := by decide +kernel
theorem tested86400 : Done 86400 86401 := one at86400
theorem at86401 : job kept 86401 = true := by decide +kernel
theorem tested86401 : Done 86401 86402 := one at86401
theorem at86402 : batch kept 86402 2 = true := by decide +kernel
theorem tested86402 : Done 86402 86404 := lane at86402
theorem at86404 : job kept 86404 = true := by decide +kernel
theorem tested86404 : Done 86404 86405 := one at86404
theorem at86405 : batch kept 86405 3 = true := by decide +kernel
theorem tested86405 : Done 86405 86408 := lane at86405
theorem at86408 : job kept 86408 = true := by decide +kernel
theorem tested86408 : Done 86408 86409 := one at86408
theorem at86409 : job kept 86409 = true := by decide +kernel
theorem tested86409 : Done 86409 86410 := one at86409
theorem at86410 : job kept 86410 = true := by decide +kernel
theorem tested86410 : Done 86410 86411 := one at86410
theorem at86411 : batch kept 86411 5 = true := by decide +kernel
theorem tested86411 : Done 86411 86416 := lane at86411
theorem at86416 : job kept 86416 = true := by decide +kernel
theorem tested86416 : Done 86416 86417 := one at86416
theorem at86417 : batch kept 86417 3 = true := by decide +kernel
theorem tested86417 : Done 86417 86420 := lane at86417
theorem at86420 : batch kept 86420 4 = true := by decide +kernel
theorem tested86420 : Done 86420 86424 := lane at86420
theorem at86424 : job kept 86424 = true := by decide +kernel
theorem tested86424 : Done 86424 86425 := one at86424
theorem at86425 : job kept 86425 = true := by decide +kernel
theorem tested86425 : Done 86425 86426 := one at86425
theorem at86426 : batch kept 86426 2 = true := by decide +kernel
theorem tested86426 : Done 86426 86428 := lane at86426
theorem at86428 : job kept 86428 = true := by decide +kernel
theorem tested86428 : Done 86428 86429 := one at86428
theorem at86429 : batch kept 86429 2 = true := by decide +kernel
theorem tested86429 : Done 86429 86431 := lane at86429
theorem at86431 : batch kept 86431 2 = true := by decide +kernel
theorem tested86431 : Done 86431 86433 := lane at86431
theorem at86433 : job kept 86433 = true := by decide +kernel
theorem tested86433 : Done 86433 86434 := one at86433
theorem at86434 : batch kept 86434 2 = true := by decide +kernel
theorem tested86434 : Done 86434 86436 := lane at86434
theorem at86436 : job kept 86436 = true := by decide +kernel
theorem tested86436 : Done 86436 86437 := one at86436
theorem at86437 : batch kept 86437 3 = true := by decide +kernel
theorem tested86437 : Done 86437 86440 := lane at86437
theorem at86440 : job kept 86440 = true := by decide +kernel
theorem tested86440 : Done 86440 86441 := one at86440
theorem at86441 : batch kept 86441 3 = true := by decide +kernel
theorem tested86441 : Done 86441 86444 := lane at86441
theorem at86444 : batch kept 86444 2 = true := by decide +kernel
theorem tested86444 : Done 86444 86446 := lane at86444
theorem at86446 : batch kept 86446 2 = true := by decide +kernel
theorem tested86446 : Done 86446 86448 := lane at86446
theorem at86448 : job kept 86448 = true := by decide +kernel
theorem tested86448 : Done 86448 86449 := one at86448
theorem at86449p0 : part 86449 0 = true := by decide +kernel
theorem at86449p1 : part 86449 1 = true := by decide +kernel
theorem at86449p2 : part 86449 2 = true := by decide +kernel
theorem at86449p3 : part 86449 3 = true := by decide +kernel
theorem tested86449 : Done 86449 86450 := one (join at86449p0 at86449p1 at86449p2 at86449p3)
theorem at86450 : batch kept 86450 2 = true := by decide +kernel
theorem tested86450 : Done 86450 86452 := lane at86450
theorem at86452 : job kept 86452 = true := by decide +kernel
theorem tested86452 : Done 86452 86453 := one at86452
theorem at86453 : batch kept 86453 3 = true := by decide +kernel
theorem tested86453 : Done 86453 86456 := lane at86453
theorem at86456 : batch kept 86456 2 = true := by decide +kernel
theorem tested86456 : Done 86456 86458 := lane at86456
theorem at86458 : batch kept 86458 2 = true := by decide +kernel
theorem tested86458 : Done 86458 86460 := lane at86458
theorem at86460 : batch kept 86460 2 = true := by decide +kernel
theorem tested86460 : Done 86460 86462 := lane at86460
theorem at86462 : batch kept 86462 2 = true := by decide +kernel
theorem tested86462 : Done 86462 86464 := lane at86462
theorem at86464 : job kept 86464 = true := by decide +kernel
theorem tested86464 : Done 86464 86465 := one at86464
theorem at86465 : job kept 86465 = true := by decide +kernel
theorem tested86465 : Done 86465 86466 := one at86465
theorem at86466 : batch kept 86466 3 = true := by decide +kernel
theorem tested86466 : Done 86466 86469 := lane at86466
theorem at86469 : job kept 86469 = true := by decide +kernel
theorem tested86469 : Done 86469 86470 := one at86469
theorem at86470 : job kept 86470 = true := by decide +kernel
theorem tested86470 : Done 86470 86471 := one at86470
theorem at86471 : batch kept 86471 2 = true := by decide +kernel
theorem tested86471 : Done 86471 86473 := lane at86471
theorem at86473 : job kept 86473 = true := by decide +kernel
theorem tested86473 : Done 86473 86474 := one at86473
theorem at86474 : batch kept 86474 2 = true := by decide +kernel
theorem tested86474 : Done 86474 86476 := lane at86474
theorem at86476 : job kept 86476 = true := by decide +kernel
theorem tested86476 : Done 86476 86477 := one at86476
theorem at86477 : batch kept 86477 3 = true := by decide +kernel
theorem tested86477 : Done 86477 86480 := lane at86477
theorem at86480 : job kept 86480 = true := by decide +kernel
theorem tested86480 : Done 86480 86481 := one at86480
theorem at86481 : job kept 86481 = true := by decide +kernel
theorem tested86481 : Done 86481 86482 := one at86481
theorem at86482 : batch kept 86482 2 = true := by decide +kernel
theorem tested86482 : Done 86482 86484 := lane at86482
theorem at86484 : job kept 86484 = true := by decide +kernel
theorem tested86484 : Done 86484 86485 := one at86484
theorem at86485 : batch kept 86485 3 = true := by decide +kernel
theorem tested86485 : Done 86485 86488 := lane at86485
theorem at86488 : batch kept 86488 2 = true := by decide +kernel
theorem tested86488 : Done 86488 86490 := lane at86488
theorem at86490 : batch kept 86490 2 = true := by decide +kernel
theorem tested86490 : Done 86490 86492 := lane at86490
theorem at86492 : batch kept 86492 2 = true := by decide +kernel
theorem tested86492 : Done 86492 86494 := lane at86492
theorem at86494 : job kept 86494 = true := by decide +kernel
theorem tested86494 : Done 86494 86495 := one at86494
theorem at86495 : batch kept 86495 2 = true := by decide +kernel
theorem tested86495 : Done 86495 86497 := lane at86495
theorem at86497 : batch kept 86497 2 = true := by decide +kernel
theorem tested86497 : Done 86497 86499 := lane at86497
theorem at86499 : job kept 86499 = true := by decide +kernel
theorem tested86499 : Done 86499 86500 := one at86499
theorem at86500 : job kept 86500 = true := by decide +kernel
theorem tested86500 : Done 86500 86501 := one at86500
theorem at86501 : batch kept 86501 4 = true := by decide +kernel
theorem tested86501 : Done 86501 86505 := lane at86501
theorem at86505 : job kept 86505 = true := by decide +kernel
theorem tested86505 : Done 86505 86506 := one at86505
theorem at86506 : batch kept 86506 2 = true := by decide +kernel
theorem tested86506 : Done 86506 86508 := lane at86506
theorem at86508 : batch kept 86508 3 = true := by decide +kernel
theorem tested86508 : Done 86508 86511 := lane at86508
theorem at86511 : job kept 86511 = true := by decide +kernel
theorem tested86511 : Done 86511 86512 := one at86511
theorem at86512 : job kept 86512 = true := by decide +kernel
theorem tested86512 : Done 86512 86513 := one at86512
theorem at86513 : job kept 86513 = true := by decide +kernel
theorem tested86513 : Done 86513 86514 := one at86513
theorem at86514 : job kept 86514 = true := by decide +kernel
theorem tested86514 : Done 86514 86515 := one at86514
theorem at86515 : batch kept 86515 3 = true := by decide +kernel
theorem tested86515 : Done 86515 86518 := lane at86515
theorem at86518 : batch kept 86518 3 = true := by decide +kernel
theorem tested86518 : Done 86518 86521 := lane at86518
theorem at86521p0 : part 86521 0 = true := by decide +kernel
theorem at86521p1 : part 86521 1 = true := by decide +kernel
theorem at86521p2 : part 86521 2 = true := by decide +kernel
theorem at86521p3 : part 86521 3 = true := by decide +kernel
theorem tested86521 : Done 86521 86522 := one (join at86521p0 at86521p1 at86521p2 at86521p3)
theorem at86522 : batch kept 86522 2 = true := by decide +kernel
theorem tested86522 : Done 86522 86524 := lane at86522
theorem at86524 : job kept 86524 = true := by decide +kernel
theorem tested86524 : Done 86524 86525 := one at86524
theorem at86525 : batch kept 86525 3 = true := by decide +kernel
theorem tested86525 : Done 86525 86528 := lane at86525
theorem at86528 : job kept 86528 = true := by decide +kernel
theorem tested86528 : Done 86528 86529 := one at86528
theorem at86529 : job kept 86529 = true := by decide +kernel
theorem tested86529 : Done 86529 86530 := one at86529
theorem at86530 : batch kept 86530 2 = true := by decide +kernel
theorem tested86530 : Done 86530 86532 := lane at86530
theorem at86532 : batch kept 86532 3 = true := by decide +kernel
theorem tested86532 : Done 86532 86535 := lane at86532
theorem at86535 : job kept 86535 = true := by decide +kernel
theorem tested86535 : Done 86535 86536 := one at86535
theorem at86536 : job kept 86536 = true := by decide +kernel
theorem tested86536 : Done 86536 86537 := one at86536
theorem at86537 : batch kept 86537 4 = true := by decide +kernel
theorem tested86537 : Done 86537 86541 := lane at86537
theorem at86541 : batch kept 86541 3 = true := by decide +kernel
theorem tested86541 : Done 86541 86544 := lane at86541
theorem at86544 : job kept 86544 = true := by decide +kernel
theorem tested86544 : Done 86544 86545 := one at86544
theorem at86545 : job kept 86545 = true := by decide +kernel
theorem tested86545 : Done 86545 86546 := one at86545
theorem at86546 : batch kept 86546 3 = true := by decide +kernel
theorem tested86546 : Done 86546 86549 := lane at86546
theorem at86549 : batch kept 86549 2 = true := by decide +kernel
theorem tested86549 : Done 86549 86551 := lane at86549
theorem at86551 : batch kept 86551 3 = true := by decide +kernel
theorem tested86551 : Done 86551 86554 := lane at86551
theorem at86554 : job kept 86554 = true := by decide +kernel
theorem tested86554 : Done 86554 86555 := one at86554
theorem at86555 : job kept 86555 = true := by decide +kernel
theorem tested86555 : Done 86555 86556 := one at86555
theorem at86556 : job kept 86556 = true := by decide +kernel
theorem tested86556 : Done 86556 86557 := one at86556
theorem at86557 : batch kept 86557 3 = true := by decide +kernel
theorem tested86557 : Done 86557 86560 := lane at86557
theorem at86560 : job kept 86560 = true := by decide +kernel
theorem tested86560 : Done 86560 86561 := one at86560
theorem at86561 : batch kept 86561 3 = true := by decide +kernel
theorem tested86561 : Done 86561 86564 := lane at86561
theorem at86564 : batch kept 86564 2 = true := by decide +kernel
theorem tested86564 : Done 86564 86566 := lane at86564
theorem at86566 : batch kept 86566 2 = true := by decide +kernel
theorem tested86566 : Done 86566 86568 := lane at86566
theorem at86568 : job kept 86568 = true := by decide +kernel
theorem tested86568 : Done 86568 86569 := one at86568
theorem at86569 : job kept 86569 = true := by decide +kernel
theorem tested86569 : Done 86569 86570 := one at86569
theorem at86570 : batch kept 86570 2 = true := by decide +kernel
theorem tested86570 : Done 86570 86572 := lane at86570
theorem at86572 : batch kept 86572 2 = true := by decide +kernel
theorem tested86572 : Done 86572 86574 := lane at86572
theorem at86574 : batch kept 86574 2 = true := by decide +kernel
theorem tested86574 : Done 86574 86576 := lane at86574
theorem at86576 : job kept 86576 = true := by decide +kernel
theorem tested86576 : Done 86576 86577 := one at86576
theorem at86577 : job kept 86577 = true := by decide +kernel
theorem tested86577 : Done 86577 86578 := one at86577
theorem at86578 : batch kept 86578 2 = true := by decide +kernel
theorem tested86578 : Done 86578 86580 := lane at86578
theorem at86580 : batch kept 86580 2 = true := by decide +kernel
theorem tested86580 : Done 86580 86582 := lane at86580
theorem at86582 : batch kept 86582 2 = true := by decide +kernel
theorem tested86582 : Done 86582 86584 := lane at86582
theorem at86584 : job kept 86584 = true := by decide +kernel
theorem tested86584 : Done 86584 86585 := one at86584
theorem at86585 : batch kept 86585 2 = true := by decide +kernel
theorem tested86585 : Done 86585 86587 := lane at86585
theorem at86587 : batch kept 86587 3 = true := by decide +kernel
theorem tested86587 : Done 86587 86590 := lane at86587
theorem at86590 : batch kept 86590 2 = true := by decide +kernel
theorem tested86590 : Done 86590 86592 := lane at86590
theorem at86592 : job kept 86592 = true := by decide +kernel
theorem tested86592 : Done 86592 86593 := one at86592
theorem at86593 : batch kept 86593 2 = true := by decide +kernel
theorem tested86593 : Done 86593 86595 := lane at86593
theorem at86595 : job kept 86595 = true := by decide +kernel
theorem tested86595 : Done 86595 86596 := one at86595
theorem at86596p0 : part 86596 0 = true := by decide +kernel
theorem at86596p1 : part 86596 1 = true := by decide +kernel
theorem at86596p2 : part 86596 2 = true := by decide +kernel
theorem at86596p3 : part 86596 3 = true := by decide +kernel
theorem tested86596 : Done 86596 86597 := one (join at86596p0 at86596p1 at86596p2 at86596p3)
theorem at86597 : batch kept 86597 2 = true := by decide +kernel
theorem tested86597 : Done 86597 86599 := lane at86597
theorem at86599 : batch kept 86599 2 = true := by decide +kernel
theorem tested86599 : Done 86599 86601 := lane at86599
theorem at86601 : job kept 86601 = true := by decide +kernel
theorem tested86601 : Done 86601 86602 := one at86601
theorem at86602 : batch kept 86602 2 = true := by decide +kernel
theorem tested86602 : Done 86602 86604 := lane at86602
theorem at86604 : job kept 86604 = true := by decide +kernel
theorem tested86604 : Done 86604 86605 := one at86604
theorem at86605 : batch kept 86605 3 = true := by decide +kernel
theorem tested86605 : Done 86605 86608 := lane at86605
theorem at86608 : batch kept 86608 2 = true := by decide +kernel
theorem tested86608 : Done 86608 86610 := lane at86608
theorem at86610 : batch kept 86610 2 = true := by decide +kernel
theorem tested86610 : Done 86610 86612 := lane at86610
theorem at86612 : batch kept 86612 2 = true := by decide +kernel
theorem tested86612 : Done 86612 86614 := lane at86612
theorem at86614 : batch kept 86614 2 = true := by decide +kernel
theorem tested86614 : Done 86614 86616 := lane at86614
theorem at86616 : job kept 86616 = true := by decide +kernel
theorem tested86616 : Done 86616 86617 := one at86616
theorem at86617 : job kept 86617 = true := by decide +kernel
theorem tested86617 : Done 86617 86618 := one at86617
theorem at86618 : batch kept 86618 2 = true := by decide +kernel
theorem tested86618 : Done 86618 86620 := lane at86618
theorem at86620 : job kept 86620 = true := by decide +kernel
theorem tested86620 : Done 86620 86621 := one at86620
theorem at86621 : batch kept 86621 4 = true := by decide +kernel
theorem tested86621 : Done 86621 86625 := lane at86621
theorem at86625 : job kept 86625 = true := by decide +kernel
theorem tested86625 : Done 86625 86626 := one at86625
theorem at86626 : job kept 86626 = true := by decide +kernel
theorem tested86626 : Done 86626 86627 := one at86626
theorem at86627 : batch kept 86627 4 = true := by decide +kernel
theorem tested86627 : Done 86627 86631 := lane at86627
theorem at86631 : job kept 86631 = true := by decide +kernel
theorem tested86631 : Done 86631 86632 := one at86631
theorem at86632 : batch kept 86632 2 = true := by decide +kernel
theorem tested86632 : Done 86632 86634 := lane at86632
theorem at86634 : batch kept 86634 2 = true := by decide +kernel
theorem tested86634 : Done 86634 86636 := lane at86634
theorem at86636 : batch kept 86636 3 = true := by decide +kernel
theorem tested86636 : Done 86636 86639 := lane at86636
theorem at86639 : job kept 86639 = true := by decide +kernel
theorem tested86639 : Done 86639 86640 := one at86639
theorem at86640 : job kept 86640 = true := by decide +kernel
theorem tested86640 : Done 86640 86641 := one at86640
theorem at86641p0 : part 86641 0 = true := by decide +kernel
theorem at86641p1 : part 86641 1 = true := by decide +kernel
theorem at86641p2 : part 86641 2 = true := by decide +kernel
theorem at86641p3 : part 86641 3 = true := by decide +kernel
theorem tested86641 : Done 86641 86642 := one (join at86641p0 at86641p1 at86641p2 at86641p3)
theorem at86642 : batch kept 86642 2 = true := by decide +kernel
theorem tested86642 : Done 86642 86644 := lane at86642
theorem at86644 : job kept 86644 = true := by decide +kernel
theorem tested86644 : Done 86644 86645 := one at86644
theorem at86645 : batch kept 86645 4 = true := by decide +kernel
theorem tested86645 : Done 86645 86649 := lane at86645
theorem at86649 : job kept 86649 = true := by decide +kernel
theorem tested86649 : Done 86649 86650 := one at86649
theorem at86650 : batch kept 86650 2 = true := by decide +kernel
theorem tested86650 : Done 86650 86652 := lane at86650
theorem at86652 : batch kept 86652 3 = true := by decide +kernel
theorem tested86652 : Done 86652 86655 := lane at86652
theorem at86655 : job kept 86655 = true := by decide +kernel
theorem tested86655 : Done 86655 86656 := one at86655
theorem at86656 : job kept 86656 = true := by decide +kernel
theorem tested86656 : Done 86656 86657 := one at86656
theorem at86657 : batch kept 86657 2 = true := by decide +kernel
theorem tested86657 : Done 86657 86659 := lane at86657
theorem at86659 : batch kept 86659 2 = true := by decide +kernel
theorem tested86659 : Done 86659 86661 := lane at86659
theorem at86661 : batch kept 86661 2 = true := by decide +kernel
theorem tested86661 : Done 86661 86663 := lane at86661
theorem at86663 : batch kept 86663 2 = true := by decide +kernel
theorem tested86663 : Done 86663 86665 := lane at86663
theorem at86665 : job kept 86665 = true := by decide +kernel
theorem tested86665 : Done 86665 86666 := one at86665
theorem at86666 : batch kept 86666 2 = true := by decide +kernel
theorem tested86666 : Done 86666 86668 := lane at86666
theorem at86668 : job kept 86668 = true := by decide +kernel
theorem tested86668 : Done 86668 86669 := one at86668
theorem at86669 : batch kept 86669 4 = true := by decide +kernel
theorem tested86669 : Done 86669 86673 := lane at86669
theorem at86673 : job kept 86673 = true := by decide +kernel
theorem tested86673 : Done 86673 86674 := one at86673
theorem at86674 : batch kept 86674 2 = true := by decide +kernel
theorem tested86674 : Done 86674 86676 := lane at86674
theorem at86676 : job kept 86676 = true := by decide +kernel
theorem tested86676 : Done 86676 86677 := one at86676
theorem at86677 : batch kept 86677 3 = true := by decide +kernel
theorem tested86677 : Done 86677 86680 := lane at86677
theorem at86680 : job kept 86680 = true := by decide +kernel
theorem tested86680 : Done 86680 86681 := one at86680
theorem at86681 : batch kept 86681 3 = true := by decide +kernel
theorem tested86681 : Done 86681 86684 := lane at86681
theorem at86684 : batch kept 86684 2 = true := by decide +kernel
theorem tested86684 : Done 86684 86686 := lane at86684
theorem at86686 : batch kept 86686 2 = true := by decide +kernel
theorem tested86686 : Done 86686 86688 := lane at86686
theorem at86688 : job kept 86688 = true := by decide +kernel
theorem tested86688 : Done 86688 86689 := one at86688
theorem at86689p0 : part 86689 0 = true := by decide +kernel
theorem at86689p1 : part 86689 1 = true := by decide +kernel
theorem at86689p2 : part 86689 2 = true := by decide +kernel
theorem at86689p3 : part 86689 3 = true := by decide +kernel
theorem tested86689 : Done 86689 86690 := one (join at86689p0 at86689p1 at86689p2 at86689p3)
theorem at86690 : batch kept 86690 2 = true := by decide +kernel
theorem tested86690 : Done 86690 86692 := lane at86690
theorem at86692 : batch kept 86692 2 = true := by decide +kernel
theorem tested86692 : Done 86692 86694 := lane at86692
theorem at86694 : job kept 86694 = true := by decide +kernel
theorem tested86694 : Done 86694 86695 := one at86694
theorem at86695 : batch kept 86695 2 = true := by decide +kernel
theorem tested86695 : Done 86695 86697 := lane at86695
theorem at86697 : job kept 86697 = true := by decide +kernel
theorem tested86697 : Done 86697 86698 := one at86697
theorem at86698 : batch kept 86698 3 = true := by decide +kernel
theorem tested86698 : Done 86698 86701 := lane at86698
theorem at86701 : batch kept 86701 3 = true := by decide +kernel
theorem tested86701 : Done 86701 86704 := lane at86701
theorem at86704 : job kept 86704 = true := by decide +kernel
theorem tested86704 : Done 86704 86705 := one at86704
theorem at86705 : batch kept 86705 4 = true := by decide +kernel
theorem tested86705 : Done 86705 86709 := lane at86705
theorem at86709 : job kept 86709 = true := by decide +kernel
theorem tested86709 : Done 86709 86710 := one at86709
theorem at86710 : job kept 86710 = true := by decide +kernel
theorem tested86710 : Done 86710 86711 := one at86710
theorem at86711 : batch kept 86711 2 = true := by decide +kernel
theorem tested86711 : Done 86711 86713 := lane at86711
theorem at86713 : batch kept 86713 2 = true := by decide +kernel
theorem tested86713 : Done 86713 86715 := lane at86713
theorem at86715 : job kept 86715 = true := by decide +kernel
theorem tested86715 : Done 86715 86716 := one at86715
theorem at86716 : job kept 86716 = true := by decide +kernel
theorem tested86716 : Done 86716 86717 := one at86716
theorem at86717 : batch kept 86717 4 = true := by decide +kernel
theorem tested86717 : Done 86717 86721 := lane at86717
theorem at86721 : job kept 86721 = true := by decide +kernel
theorem tested86721 : Done 86721 86722 := one at86721
theorem at86722 : batch kept 86722 2 = true := by decide +kernel
theorem tested86722 : Done 86722 86724 := lane at86722
theorem at86724 : job kept 86724 = true := by decide +kernel
theorem tested86724 : Done 86724 86725 := one at86724
theorem at86725 : batch kept 86725 3 = true := by decide +kernel
theorem tested86725 : Done 86725 86728 := lane at86725
theorem at86728 : job kept 86728 = true := by decide +kernel
theorem tested86728 : Done 86728 86729 := one at86728
theorem at86729 : batch kept 86729 2 = true := by decide +kernel
theorem tested86729 : Done 86729 86731 := lane at86729
theorem at86731 : batch kept 86731 3 = true := by decide +kernel
theorem tested86731 : Done 86731 86734 := lane at86731
theorem at86734 : batch kept 86734 2 = true := by decide +kernel
theorem tested86734 : Done 86734 86736 := lane at86734
theorem at86736 : job kept 86736 = true := by decide +kernel
theorem tested86736 : Done 86736 86737 := one at86736
theorem at86737 : batch kept 86737 2 = true := by decide +kernel
theorem tested86737 : Done 86737 86739 := lane at86737
theorem at86739 : job kept 86739 = true := by decide +kernel
theorem tested86739 : Done 86739 86740 := one at86739
theorem at86740 : job kept 86740 = true := by decide +kernel
theorem tested86740 : Done 86740 86741 := one at86740
theorem at86741 : batch kept 86741 4 = true := by decide +kernel
theorem tested86741 : Done 86741 86745 := lane at86741
theorem at86745 : job kept 86745 = true := by decide +kernel
theorem tested86745 : Done 86745 86746 := one at86745
theorem at86746 : job kept 86746 = true := by decide +kernel
theorem tested86746 : Done 86746 86747 := one at86746
theorem at86747 : batch kept 86747 4 = true := by decide +kernel
theorem tested86747 : Done 86747 86751 := lane at86747
theorem at86751 : job kept 86751 = true := by decide +kernel
theorem tested86751 : Done 86751 86752 := one at86751
theorem at86752 : job kept 86752 = true := by decide +kernel
theorem tested86752 : Done 86752 86753 := one at86752
theorem at86753 : batch kept 86753 3 = true := by decide +kernel
theorem tested86753 : Done 86753 86756 := lane at86753
theorem at86756 : batch kept 86756 4 = true := by decide +kernel
theorem tested86756 : Done 86756 86760 := lane at86756
theorem at86760 : job kept 86760 = true := by decide +kernel
theorem tested86760 : Done 86760 86761 := one at86760
theorem at86761 : job kept 86761 = true := by decide +kernel
theorem tested86761 : Done 86761 86762 := one at86761
theorem at86762 : batch kept 86762 2 = true := by decide +kernel
theorem tested86762 : Done 86762 86764 := lane at86762
theorem at86764 : job kept 86764 = true := by decide +kernel
theorem tested86764 : Done 86764 86765 := one at86764
theorem at86765 : batch kept 86765 2 = true := by decide +kernel
theorem tested86765 : Done 86765 86767 := lane at86765
theorem at86767 : batch kept 86767 2 = true := by decide +kernel
theorem tested86767 : Done 86767 86769 := lane at86767
theorem at86769 : job kept 86769 = true := by decide +kernel
theorem tested86769 : Done 86769 86770 := one at86769
theorem at86770 : batch kept 86770 2 = true := by decide +kernel
theorem tested86770 : Done 86770 86772 := lane at86770
theorem at86772 : batch kept 86772 3 = true := by decide +kernel
theorem tested86772 : Done 86772 86775 := lane at86772
theorem at86775 : job kept 86775 = true := by decide +kernel
theorem tested86775 : Done 86775 86776 := one at86775
theorem at86776 : job kept 86776 = true := by decide +kernel
theorem tested86776 : Done 86776 86777 := one at86776
theorem at86777 : batch kept 86777 3 = true := by decide +kernel
theorem tested86777 : Done 86777 86780 := lane at86777
theorem at86780 : batch kept 86780 4 = true := by decide +kernel
theorem tested86780 : Done 86780 86784 := lane at86780
theorem at86784 : job kept 86784 = true := by decide +kernel
theorem tested86784 : Done 86784 86785 := one at86784
theorem at86785 : job kept 86785 = true := by decide +kernel
theorem tested86785 : Done 86785 86786 := one at86785
theorem at86786 : batch kept 86786 2 = true := by decide +kernel
theorem tested86786 : Done 86786 86788 := lane at86786
theorem at86788 : job kept 86788 = true := by decide +kernel
theorem tested86788 : Done 86788 86789 := one at86788
theorem at86789 : batch kept 86789 4 = true := by decide +kernel
theorem tested86789 : Done 86789 86793 := lane at86789
theorem at86793 : job kept 86793 = true := by decide +kernel
theorem tested86793 : Done 86793 86794 := one at86793
theorem at86794 : job kept 86794 = true := by decide +kernel
theorem tested86794 : Done 86794 86795 := one at86794
theorem at86795 : batch kept 86795 4 = true := by decide +kernel
theorem tested86795 : Done 86795 86799 := lane at86795
theorem at86799 : job kept 86799 = true := by decide +kernel
theorem tested86799 : Done 86799 86800 := one at86799
theorem at86800 : job kept 86800 = true := by decide +kernel
theorem tested86800 : Done 86800 86801 := one at86800
theorem at86801 : batch kept 86801 2 = true := by decide +kernel
theorem tested86801 : Done 86801 86803 := lane at86801
theorem at86803 : batch kept 86803 3 = true := by decide +kernel
theorem tested86803 : Done 86803 86806 := lane at86803
theorem at86806 : job kept 86806 = true := by decide +kernel
theorem tested86806 : Done 86806 86807 := one at86806
theorem at86807 : batch kept 86807 2 = true := by decide +kernel
theorem tested86807 : Done 86807 86809 := lane at86807
theorem at86809p0 : part 86809 0 = true := by decide +kernel
theorem at86809p1 : part 86809 1 = true := by decide +kernel
theorem at86809p2 : part 86809 2 = true := by decide +kernel
theorem at86809p3 : part 86809 3 = true := by decide +kernel
theorem tested86809 : Done 86809 86810 := one (join at86809p0 at86809p1 at86809p2 at86809p3)
theorem at86810 : batch kept 86810 3 = true := by decide +kernel
theorem tested86810 : Done 86810 86813 := lane at86810
theorem at86813 : batch kept 86813 3 = true := by decide +kernel
theorem tested86813 : Done 86813 86816 := lane at86813
theorem at86816 : batch kept 86816 2 = true := by decide +kernel
theorem tested86816 : Done 86816 86818 := lane at86816
theorem at86818 : batch kept 86818 2 = true := by decide +kernel
theorem tested86818 : Done 86818 86820 := lane at86818
theorem at86820 : job kept 86820 = true := by decide +kernel
theorem tested86820 : Done 86820 86821 := one at86820
theorem at86821 : batch kept 86821 3 = true := by decide +kernel
theorem tested86821 : Done 86821 86824 := lane at86821
theorem at86824 : job kept 86824 = true := by decide +kernel
theorem tested86824 : Done 86824 86825 := one at86824
theorem at86825 : batch kept 86825 3 = true := by decide +kernel
theorem tested86825 : Done 86825 86828 := lane at86825
theorem at86828 : batch kept 86828 2 = true := by decide +kernel
theorem tested86828 : Done 86828 86830 := lane at86828
theorem at86830 : job kept 86830 = true := by decide +kernel
theorem tested86830 : Done 86830 86831 := one at86830
theorem at86831 : batch kept 86831 2 = true := by decide +kernel
theorem tested86831 : Done 86831 86833 := lane at86831
theorem at86833 : job kept 86833 = true := by decide +kernel
theorem tested86833 : Done 86833 86834 := one at86833
theorem at86834 : batch kept 86834 2 = true := by decide +kernel
theorem tested86834 : Done 86834 86836 := lane at86834
theorem at86836p0 : part 86836 0 = true := by decide +kernel
theorem at86836p1 : part 86836 1 = true := by decide +kernel
theorem at86836p2 : part 86836 2 = true := by decide +kernel
theorem at86836p3 : part 86836 3 = true := by decide +kernel
theorem tested86836 : Done 86836 86837 := one (join at86836p0 at86836p1 at86836p2 at86836p3)
theorem at86837 : batch kept 86837 4 = true := by decide +kernel
theorem tested86837 : Done 86837 86841 := lane at86837
theorem at86841 : job kept 86841 = true := by decide +kernel
theorem tested86841 : Done 86841 86842 := one at86841
theorem at86842 : batch kept 86842 2 = true := by decide +kernel
theorem tested86842 : Done 86842 86844 := lane at86842
theorem at86844 : job kept 86844 = true := by decide +kernel
theorem tested86844 : Done 86844 86845 := one at86844
theorem at86845 : batch kept 86845 3 = true := by decide +kernel
theorem tested86845 : Done 86845 86848 := lane at86845
theorem at86848 : job kept 86848 = true := by decide +kernel
theorem tested86848 : Done 86848 86849 := one at86848
theorem at86849 : batch kept 86849 2 = true := by decide +kernel
theorem tested86849 : Done 86849 86851 := lane at86849
theorem at86851 : batch kept 86851 3 = true := by decide +kernel
theorem tested86851 : Done 86851 86854 := lane at86851
theorem at86854 : batch kept 86854 2 = true := by decide +kernel
theorem tested86854 : Done 86854 86856 := lane at86854
theorem at86856 : job kept 86856 = true := by decide +kernel
theorem tested86856 : Done 86856 86857 := one at86856
theorem at86857 : job kept 86857 = true := by decide +kernel
theorem tested86857 : Done 86857 86858 := one at86857
theorem at86858 : batch kept 86858 2 = true := by decide +kernel
theorem tested86858 : Done 86858 86860 := lane at86858
theorem at86860 : batch kept 86860 2 = true := by decide +kernel
theorem tested86860 : Done 86860 86862 := lane at86860
theorem at86862 : batch kept 86862 3 = true := by decide +kernel
theorem tested86862 : Done 86862 86865 := lane at86862
theorem at86865 : job kept 86865 = true := by decide +kernel
theorem tested86865 : Done 86865 86866 := one at86865
theorem at86866 : job kept 86866 = true := by decide +kernel
theorem tested86866 : Done 86866 86867 := one at86866

theorem page86387 : Done 86387 86867 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested86387 tested86389) (pair tested86392 tested86394)) (pair (pair tested86396 tested86400) (pair tested86401 tested86402))) (pair (pair (pair tested86404 tested86405) (pair tested86408 tested86409)) (pair (pair tested86410 tested86411) (pair tested86416 tested86417)))) (pair (pair (pair (pair tested86420 tested86424) (pair tested86425 tested86426)) (pair (pair tested86428 tested86429) (pair tested86431 tested86433))) (pair (pair (pair tested86434 tested86436) (pair tested86437 tested86440)) (pair (pair tested86441 tested86444) (pair tested86446 tested86448))))) (pair (pair (pair (pair (pair tested86449 tested86450) (pair tested86452 tested86453)) (pair (pair tested86456 tested86458) (pair tested86460 tested86462))) (pair (pair (pair tested86464 tested86465) (pair tested86466 tested86469)) (pair (pair tested86470 tested86471) (pair tested86473 tested86474)))) (pair (pair (pair (pair tested86476 tested86477) (pair tested86480 tested86481)) (pair (pair tested86482 tested86484) (pair tested86485 tested86488))) (pair (pair (pair tested86490 tested86492) (pair tested86494 tested86495)) (pair (pair tested86497 tested86499) (pair tested86500 (pair tested86501 tested86505))))))) (pair (pair (pair (pair (pair (pair tested86506 tested86508) (pair tested86511 tested86512)) (pair (pair tested86513 tested86514) (pair tested86515 tested86518))) (pair (pair (pair tested86521 tested86522) (pair tested86524 tested86525)) (pair (pair tested86528 tested86529) (pair tested86530 tested86532)))) (pair (pair (pair (pair tested86535 tested86536) (pair tested86537 tested86541)) (pair (pair tested86544 tested86545) (pair tested86546 tested86549))) (pair (pair (pair tested86551 tested86554) (pair tested86555 tested86556)) (pair (pair tested86557 tested86560) (pair tested86561 tested86564))))) (pair (pair (pair (pair (pair tested86566 tested86568) (pair tested86569 tested86570)) (pair (pair tested86572 tested86574) (pair tested86576 tested86577))) (pair (pair (pair tested86578 tested86580) (pair tested86582 tested86584)) (pair (pair tested86585 tested86587) (pair tested86590 tested86592)))) (pair (pair (pair (pair tested86593 tested86595) (pair tested86596 tested86597)) (pair (pair tested86599 tested86601) (pair tested86602 tested86604))) (pair (pair (pair tested86605 tested86608) (pair tested86610 tested86612)) (pair (pair tested86614 tested86616) (pair tested86617 (pair tested86618 tested86620)))))))) (pair (pair (pair (pair (pair (pair (pair tested86621 tested86625) (pair tested86626 tested86627)) (pair (pair tested86631 tested86632) (pair tested86634 tested86636))) (pair (pair (pair tested86639 tested86640) (pair tested86641 tested86642)) (pair (pair tested86644 tested86645) (pair tested86649 tested86650)))) (pair (pair (pair (pair tested86652 tested86655) (pair tested86656 tested86657)) (pair (pair tested86659 tested86661) (pair tested86663 tested86665))) (pair (pair (pair tested86666 tested86668) (pair tested86669 tested86673)) (pair (pair tested86674 tested86676) (pair tested86677 tested86680))))) (pair (pair (pair (pair (pair tested86681 tested86684) (pair tested86686 tested86688)) (pair (pair tested86689 tested86690) (pair tested86692 tested86694))) (pair (pair (pair tested86695 tested86697) (pair tested86698 tested86701)) (pair (pair tested86704 tested86705) (pair tested86709 tested86710)))) (pair (pair (pair (pair tested86711 tested86713) (pair tested86715 tested86716)) (pair (pair tested86717 tested86721) (pair tested86722 tested86724))) (pair (pair (pair tested86725 tested86728) (pair tested86729 tested86731)) (pair (pair tested86734 tested86736) (pair tested86737 (pair tested86739 tested86740))))))) (pair (pair (pair (pair (pair (pair tested86741 tested86745) (pair tested86746 tested86747)) (pair (pair tested86751 tested86752) (pair tested86753 tested86756))) (pair (pair (pair tested86760 tested86761) (pair tested86762 tested86764)) (pair (pair tested86765 tested86767) (pair tested86769 tested86770)))) (pair (pair (pair (pair tested86772 tested86775) (pair tested86776 tested86777)) (pair (pair tested86780 tested86784) (pair tested86785 tested86786))) (pair (pair (pair tested86788 tested86789) (pair tested86793 tested86794)) (pair (pair tested86795 tested86799) (pair tested86800 (pair tested86801 tested86803)))))) (pair (pair (pair (pair (pair tested86806 tested86807) (pair tested86809 tested86810)) (pair (pair tested86813 tested86816) (pair tested86818 tested86820))) (pair (pair (pair tested86821 tested86824) (pair tested86825 tested86828)) (pair (pair tested86830 tested86831) (pair tested86833 tested86834)))) (pair (pair (pair (pair tested86836 tested86837) (pair tested86841 tested86842)) (pair (pair tested86844 tested86845) (pair tested86848 tested86849))) (pair (pair (pair tested86851 tested86854) (pair tested86856 tested86857)) (pair (pair tested86858 tested86860) (pair tested86862 (pair tested86865 tested86866)))))))))

end A366724.Junco
#print axioms A366724.Junco.page86387
