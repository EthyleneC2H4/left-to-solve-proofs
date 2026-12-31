import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at80429 : batch kept 80429 2 = true := by decide +kernel
theorem tested80429 : Done 80429 80431 := lane at80429
theorem at80431 : job kept 80431 = true := by decide +kernel
theorem tested80431 : Done 80431 80432 := one at80431
theorem at80432 : batch kept 80432 2 = true := by decide +kernel
theorem tested80432 : Done 80432 80434 := lane at80432
theorem at80434 : job kept 80434 = true := by decide +kernel
theorem tested80434 : Done 80434 80435 := one at80434
theorem at80435 : job kept 80435 = true := by decide +kernel
theorem tested80435 : Done 80435 80436 := one at80435
theorem at80436 : job kept 80436 = true := by decide +kernel
theorem tested80436 : Done 80436 80437 := one at80436
theorem at80437 : batch kept 80437 3 = true := by decide +kernel
theorem tested80437 : Done 80437 80440 := lane at80437
theorem at80440 : job kept 80440 = true := by decide +kernel
theorem tested80440 : Done 80440 80441 := one at80440
theorem at80441 : batch kept 80441 2 = true := by decide +kernel
theorem tested80441 : Done 80441 80443 := lane at80441
theorem at80443 : batch kept 80443 3 = true := by decide +kernel
theorem tested80443 : Done 80443 80446 := lane at80443
theorem at80446 : job kept 80446 = true := by decide +kernel
theorem tested80446 : Done 80446 80447 := one at80446
theorem at80447 : batch kept 80447 2 = true := by decide +kernel
theorem tested80447 : Done 80447 80449 := lane at80447
theorem at80449p0 : part 80449 0 = true := by decide +kernel
theorem at80449p1 : part 80449 1 = true := by decide +kernel
theorem at80449p2 : part 80449 2 = true := by decide +kernel
theorem at80449p3 : part 80449 3 = true := by decide +kernel
theorem tested80449 : Done 80449 80450 := one (join at80449p0 at80449p1 at80449p2 at80449p3)
theorem at80450 : batch kept 80450 2 = true := by decide +kernel
theorem tested80450 : Done 80450 80452 := lane at80450
theorem at80452 : job kept 80452 = true := by decide +kernel
theorem tested80452 : Done 80452 80453 := one at80452
theorem at80453 : batch kept 80453 3 = true := by decide +kernel
theorem tested80453 : Done 80453 80456 := lane at80453
theorem at80456 : job kept 80456 = true := by decide +kernel
theorem tested80456 : Done 80456 80457 := one at80456
theorem at80457 : job kept 80457 = true := by decide +kernel
theorem tested80457 : Done 80457 80458 := one at80457
theorem at80458 : batch kept 80458 2 = true := by decide +kernel
theorem tested80458 : Done 80458 80460 := lane at80458
theorem at80460 : job kept 80460 = true := by decide +kernel
theorem tested80460 : Done 80460 80461 := one at80460
theorem at80461 : batch kept 80461 3 = true := by decide +kernel
theorem tested80461 : Done 80461 80464 := lane at80461
theorem at80464p0 : part 80464 0 = true := by decide +kernel
theorem at80464p1 : part 80464 1 = true := by decide +kernel
theorem at80464p2 : part 80464 2 = true := by decide +kernel
theorem at80464p3 : part 80464 3 = true := by decide +kernel
theorem tested80464 : Done 80464 80465 := one (join at80464p0 at80464p1 at80464p2 at80464p3)
theorem at80465 : job kept 80465 = true := by decide +kernel
theorem tested80465 : Done 80465 80466 := one at80465
theorem at80466 : job kept 80466 = true := by decide +kernel
theorem tested80466 : Done 80466 80467 := one at80466
theorem at80467 : batch kept 80467 3 = true := by decide +kernel
theorem tested80467 : Done 80467 80470 := lane at80467
theorem at80470 : batch kept 80470 2 = true := by decide +kernel
theorem tested80470 : Done 80470 80472 := lane at80470
theorem at80472 : job kept 80472 = true := by decide +kernel
theorem tested80472 : Done 80472 80473 := one at80472
theorem at80473 : job kept 80473 = true := by decide +kernel
theorem tested80473 : Done 80473 80474 := one at80473
theorem at80474 : batch kept 80474 2 = true := by decide +kernel
theorem tested80474 : Done 80474 80476 := lane at80474
theorem at80476 : job kept 80476 = true := by decide +kernel
theorem tested80476 : Done 80476 80477 := one at80476
theorem at80477 : batch kept 80477 3 = true := by decide +kernel
theorem tested80477 : Done 80477 80480 := lane at80477
theorem at80480 : job kept 80480 = true := by decide +kernel
theorem tested80480 : Done 80480 80481 := one at80480
theorem at80481 : job kept 80481 = true := by decide +kernel
theorem tested80481 : Done 80481 80482 := one at80481
theorem at80482 : batch kept 80482 2 = true := by decide +kernel
theorem tested80482 : Done 80482 80484 := lane at80482
theorem at80484 : job kept 80484 = true := by decide +kernel
theorem tested80484 : Done 80484 80485 := one at80484
theorem at80485 : batch kept 80485 3 = true := by decide +kernel
theorem tested80485 : Done 80485 80488 := lane at80485
theorem at80488 : job kept 80488 = true := by decide +kernel
theorem tested80488 : Done 80488 80489 := one at80488
theorem at80489 : batch kept 80489 2 = true := by decide +kernel
theorem tested80489 : Done 80489 80491 := lane at80489
theorem at80491 : batch kept 80491 3 = true := by decide +kernel
theorem tested80491 : Done 80491 80494 := lane at80491
theorem at80494 : job kept 80494 = true := by decide +kernel
theorem tested80494 : Done 80494 80495 := one at80494
theorem at80495 : batch kept 80495 2 = true := by decide +kernel
theorem tested80495 : Done 80495 80497 := lane at80495
theorem at80497 : job kept 80497 = true := by decide +kernel
theorem tested80497 : Done 80497 80498 := one at80497
theorem at80498 : batch kept 80498 2 = true := by decide +kernel
theorem tested80498 : Done 80498 80500 := lane at80498
theorem at80500 : job kept 80500 = true := by decide +kernel
theorem tested80500 : Done 80500 80501 := one at80500
theorem at80501 : batch kept 80501 3 = true := by decide +kernel
theorem tested80501 : Done 80501 80504 := lane at80501
theorem at80504 : job kept 80504 = true := by decide +kernel
theorem tested80504 : Done 80504 80505 := one at80504
theorem at80505 : job kept 80505 = true := by decide +kernel
theorem tested80505 : Done 80505 80506 := one at80505
theorem at80506 : job kept 80506 = true := by decide +kernel
theorem tested80506 : Done 80506 80507 := one at80506
theorem at80507 : batch kept 80507 2 = true := by decide +kernel
theorem tested80507 : Done 80507 80509 := lane at80507
theorem at80509 : batch kept 80509 2 = true := by decide +kernel
theorem tested80509 : Done 80509 80511 := lane at80509
theorem at80511 : job kept 80511 = true := by decide +kernel
theorem tested80511 : Done 80511 80512 := one at80511
theorem at80512 : job kept 80512 = true := by decide +kernel
theorem tested80512 : Done 80512 80513 := one at80512
theorem at80513 : batch kept 80513 2 = true := by decide +kernel
theorem tested80513 : Done 80513 80515 := lane at80513
theorem at80515 : job kept 80515 = true := by decide +kernel
theorem tested80515 : Done 80515 80516 := one at80515
theorem at80516 : batch kept 80516 2 = true := by decide +kernel
theorem tested80516 : Done 80516 80518 := lane at80516
theorem at80518 : batch kept 80518 2 = true := by decide +kernel
theorem tested80518 : Done 80518 80520 := lane at80518
theorem at80520 : job kept 80520 = true := by decide +kernel
theorem tested80520 : Done 80520 80521 := one at80520
theorem at80521p0 : part 80521 0 = true := by decide +kernel
theorem at80521p1 : part 80521 1 = true := by decide +kernel
theorem at80521p2 : part 80521 2 = true := by decide +kernel
theorem at80521p3 : part 80521 3 = true := by decide +kernel
theorem tested80521 : Done 80521 80522 := one (join at80521p0 at80521p1 at80521p2 at80521p3)
theorem at80522 : batch kept 80522 2 = true := by decide +kernel
theorem tested80522 : Done 80522 80524 := lane at80522
theorem at80524 : job kept 80524 = true := by decide +kernel
theorem tested80524 : Done 80524 80525 := one at80524
theorem at80525 : batch kept 80525 3 = true := by decide +kernel
theorem tested80525 : Done 80525 80528 := lane at80525
theorem at80528 : job kept 80528 = true := by decide +kernel
theorem tested80528 : Done 80528 80529 := one at80528
theorem at80529p0 : part 80529 0 = true := by decide +kernel
theorem at80529p1 : part 80529 1 = true := by decide +kernel
theorem at80529p2 : part 80529 2 = true := by decide +kernel
theorem at80529p3 : part 80529 3 = true := by decide +kernel
theorem tested80529 : Done 80529 80530 := one (join at80529p0 at80529p1 at80529p2 at80529p3)
theorem at80530 : job kept 80530 = true := by decide +kernel
theorem tested80530 : Done 80530 80531 := one at80530
theorem at80531 : batch kept 80531 3 = true := by decide +kernel
theorem tested80531 : Done 80531 80534 := lane at80531
theorem at80534 : batch kept 80534 2 = true := by decide +kernel
theorem tested80534 : Done 80534 80536 := lane at80534
theorem at80536p0 : part 80536 0 = true := by decide +kernel
theorem at80536p1 : part 80536 1 = true := by decide +kernel
theorem at80536p2 : part 80536 2 = true := by decide +kernel
theorem at80536p3 : part 80536 3 = true := by decide +kernel
theorem tested80536 : Done 80536 80537 := one (join at80536p0 at80536p1 at80536p2 at80536p3)
theorem at80537 : batch kept 80537 2 = true := by decide +kernel
theorem tested80537 : Done 80537 80539 := lane at80537
theorem at80539 : batch kept 80539 2 = true := by decide +kernel
theorem tested80539 : Done 80539 80541 := lane at80539
theorem at80541 : batch kept 80541 3 = true := by decide +kernel
theorem tested80541 : Done 80541 80544 := lane at80541
theorem at80544 : job kept 80544 = true := by decide +kernel
theorem tested80544 : Done 80544 80545 := one at80544
theorem at80545 : job kept 80545 = true := by decide +kernel
theorem tested80545 : Done 80545 80546 := one at80545
theorem at80546 : batch kept 80546 2 = true := by decide +kernel
theorem tested80546 : Done 80546 80548 := lane at80546
theorem at80548 : job kept 80548 = true := by decide +kernel
theorem tested80548 : Done 80548 80549 := one at80548
theorem at80549 : batch kept 80549 2 = true := by decide +kernel
theorem tested80549 : Done 80549 80551 := lane at80549
theorem at80551 : batch kept 80551 2 = true := by decide +kernel
theorem tested80551 : Done 80551 80553 := lane at80551
theorem at80553 : job kept 80553 = true := by decide +kernel
theorem tested80553 : Done 80553 80554 := one at80553
theorem at80554 : job kept 80554 = true := by decide +kernel
theorem tested80554 : Done 80554 80555 := one at80554
theorem at80555 : job kept 80555 = true := by decide +kernel
theorem tested80555 : Done 80555 80556 := one at80555
theorem at80556 : job kept 80556 = true := by decide +kernel
theorem tested80556 : Done 80556 80557 := one at80556
theorem at80557 : batch kept 80557 3 = true := by decide +kernel
theorem tested80557 : Done 80557 80560 := lane at80557
theorem at80560 : job kept 80560 = true := by decide +kernel
theorem tested80560 : Done 80560 80561 := one at80560
theorem at80561 : batch kept 80561 2 = true := by decide +kernel
theorem tested80561 : Done 80561 80563 := lane at80561
theorem at80563 : batch kept 80563 2 = true := by decide +kernel
theorem tested80563 : Done 80563 80565 := lane at80563
theorem at80565 : job kept 80565 = true := by decide +kernel
theorem tested80565 : Done 80565 80566 := one at80565
theorem at80566 : job kept 80566 = true := by decide +kernel
theorem tested80566 : Done 80566 80567 := one at80566
theorem at80567 : batch kept 80567 2 = true := by decide +kernel
theorem tested80567 : Done 80567 80569 := lane at80567
theorem at80569p0 : part 80569 0 = true := by decide +kernel
theorem at80569p1 : part 80569 1 = true := by decide +kernel
theorem at80569p2 : part 80569 2 = true := by decide +kernel
theorem at80569p3 : part 80569 3 = true := by decide +kernel
theorem tested80569 : Done 80569 80570 := one (join at80569p0 at80569p1 at80569p2 at80569p3)
theorem at80570 : batch kept 80570 2 = true := by decide +kernel
theorem tested80570 : Done 80570 80572 := lane at80570
theorem at80572 : job kept 80572 = true := by decide +kernel
theorem tested80572 : Done 80572 80573 := one at80572
theorem at80573 : batch kept 80573 2 = true := by decide +kernel
theorem tested80573 : Done 80573 80575 := lane at80573
theorem at80575 : batch kept 80575 2 = true := by decide +kernel
theorem tested80575 : Done 80575 80577 := lane at80575
theorem at80577 : job kept 80577 = true := by decide +kernel
theorem tested80577 : Done 80577 80578 := one at80577
theorem at80578 : batch kept 80578 2 = true := by decide +kernel
theorem tested80578 : Done 80578 80580 := lane at80578
theorem at80580 : job kept 80580 = true := by decide +kernel
theorem tested80580 : Done 80580 80581 := one at80580
theorem at80581 : batch kept 80581 3 = true := by decide +kernel
theorem tested80581 : Done 80581 80584 := lane at80581
theorem at80584 : job kept 80584 = true := by decide +kernel
theorem tested80584 : Done 80584 80585 := one at80584
theorem at80585 : job kept 80585 = true := by decide +kernel
theorem tested80585 : Done 80585 80586 := one at80585
theorem at80586 : job kept 80586 = true := by decide +kernel
theorem tested80586 : Done 80586 80587 := one at80586
theorem at80587 : batch kept 80587 3 = true := by decide +kernel
theorem tested80587 : Done 80587 80590 := lane at80587
theorem at80590 : job kept 80590 = true := by decide +kernel
theorem tested80590 : Done 80590 80591 := one at80590
theorem at80591 : batch kept 80591 2 = true := by decide +kernel
theorem tested80591 : Done 80591 80593 := lane at80591
theorem at80593 : job kept 80593 = true := by decide +kernel
theorem tested80593 : Done 80593 80594 := one at80593
theorem at80594 : batch kept 80594 2 = true := by decide +kernel
theorem tested80594 : Done 80594 80596 := lane at80594
theorem at80596 : job kept 80596 = true := by decide +kernel
theorem tested80596 : Done 80596 80597 := one at80596
theorem at80597 : batch kept 80597 2 = true := by decide +kernel
theorem tested80597 : Done 80597 80599 := lane at80597
theorem at80599 : job kept 80599 = true := by decide +kernel
theorem tested80599 : Done 80599 80600 := one at80599
theorem at80600 : job kept 80600 = true := by decide +kernel
theorem tested80600 : Done 80600 80601 := one at80600
theorem at80601 : job kept 80601 = true := by decide +kernel
theorem tested80601 : Done 80601 80602 := one at80601
theorem at80602 : batch kept 80602 2 = true := by decide +kernel
theorem tested80602 : Done 80602 80604 := lane at80602
theorem at80604 : job kept 80604 = true := by decide +kernel
theorem tested80604 : Done 80604 80605 := one at80604
theorem at80605 : batch kept 80605 3 = true := by decide +kernel
theorem tested80605 : Done 80605 80608 := lane at80605
theorem at80608 : job kept 80608 = true := by decide +kernel
theorem tested80608 : Done 80608 80609 := one at80608
theorem at80609 : batch kept 80609 2 = true := by decide +kernel
theorem tested80609 : Done 80609 80611 := lane at80609
theorem at80611 : batch kept 80611 2 = true := by decide +kernel
theorem tested80611 : Done 80611 80613 := lane at80611
theorem at80613 : job kept 80613 = true := by decide +kernel
theorem tested80613 : Done 80613 80614 := one at80613
theorem at80614 : job kept 80614 = true := by decide +kernel
theorem tested80614 : Done 80614 80615 := one at80614
theorem at80615 : batch kept 80615 2 = true := by decide +kernel
theorem tested80615 : Done 80615 80617 := lane at80615
theorem at80617 : job kept 80617 = true := by decide +kernel
theorem tested80617 : Done 80617 80618 := one at80617
theorem at80618 : batch kept 80618 2 = true := by decide +kernel
theorem tested80618 : Done 80618 80620 := lane at80618
theorem at80620 : job kept 80620 = true := by decide +kernel
theorem tested80620 : Done 80620 80621 := one at80620
theorem at80621 : batch kept 80621 4 = true := by decide +kernel
theorem tested80621 : Done 80621 80625 := lane at80621
theorem at80625 : job kept 80625 = true := by decide +kernel
theorem tested80625 : Done 80625 80626 := one at80625
theorem at80626 : job kept 80626 = true := by decide +kernel
theorem tested80626 : Done 80626 80627 := one at80626
theorem at80627 : job kept 80627 = true := by decide +kernel
theorem tested80627 : Done 80627 80628 := one at80627
theorem at80628 : job kept 80628 = true := by decide +kernel
theorem tested80628 : Done 80628 80629 := one at80628
theorem at80629 : batch kept 80629 3 = true := by decide +kernel
theorem tested80629 : Done 80629 80632 := lane at80629
theorem at80632 : job kept 80632 = true := by decide +kernel
theorem tested80632 : Done 80632 80633 := one at80632
theorem at80633 : batch kept 80633 2 = true := by decide +kernel
theorem tested80633 : Done 80633 80635 := lane at80633
theorem at80635 : batch kept 80635 2 = true := by decide +kernel
theorem tested80635 : Done 80635 80637 := lane at80635
theorem at80637 : batch kept 80637 3 = true := by decide +kernel
theorem tested80637 : Done 80637 80640 := lane at80637
theorem at80640 : job kept 80640 = true := by decide +kernel
theorem tested80640 : Done 80640 80641 := one at80640
theorem at80641p0 : part 80641 0 = true := by decide +kernel
theorem at80641p1 : part 80641 1 = true := by decide +kernel
theorem at80641p2 : part 80641 2 = true := by decide +kernel
theorem at80641p3 : part 80641 3 = true := by decide +kernel
theorem tested80641 : Done 80641 80642 := one (join at80641p0 at80641p1 at80641p2 at80641p3)
theorem at80642 : batch kept 80642 2 = true := by decide +kernel
theorem tested80642 : Done 80642 80644 := lane at80642
theorem at80644 : job kept 80644 = true := by decide +kernel
theorem tested80644 : Done 80644 80645 := one at80644
theorem at80645 : job kept 80645 = true := by decide +kernel
theorem tested80645 : Done 80645 80646 := one at80645
theorem at80646 : job kept 80646 = true := by decide +kernel
theorem tested80646 : Done 80646 80647 := one at80646
theorem at80647 : batch kept 80647 2 = true := by decide +kernel
theorem tested80647 : Done 80647 80649 := lane at80647
theorem at80649 : job kept 80649 = true := by decide +kernel
theorem tested80649 : Done 80649 80650 := one at80649
theorem at80650 : batch kept 80650 2 = true := by decide +kernel
theorem tested80650 : Done 80650 80652 := lane at80650
theorem at80652 : batch kept 80652 3 = true := by decide +kernel
theorem tested80652 : Done 80652 80655 := lane at80652
theorem at80655 : job kept 80655 = true := by decide +kernel
theorem tested80655 : Done 80655 80656 := one at80655
theorem at80656p0 : part 80656 0 = true := by decide +kernel
theorem at80656p1 : part 80656 1 = true := by decide +kernel
theorem at80656p2 : part 80656 2 = true := by decide +kernel
theorem at80656p3 : part 80656 3 = true := by decide +kernel
theorem tested80656 : Done 80656 80657 := one (join at80656p0 at80656p1 at80656p2 at80656p3)
theorem at80657 : batch kept 80657 3 = true := by decide +kernel
theorem tested80657 : Done 80657 80660 := lane at80657
theorem at80660 : batch kept 80660 2 = true := by decide +kernel
theorem tested80660 : Done 80660 80662 := lane at80660
theorem at80662 : batch kept 80662 2 = true := by decide +kernel
theorem tested80662 : Done 80662 80664 := lane at80662
theorem at80664 : job kept 80664 = true := by decide +kernel
theorem tested80664 : Done 80664 80665 := one at80664
theorem at80665 : job kept 80665 = true := by decide +kernel
theorem tested80665 : Done 80665 80666 := one at80665
theorem at80666 : batch kept 80666 2 = true := by decide +kernel
theorem tested80666 : Done 80666 80668 := lane at80666
theorem at80668 : batch kept 80668 2 = true := by decide +kernel
theorem tested80668 : Done 80668 80670 := lane at80668
theorem at80670 : job kept 80670 = true := by decide +kernel
theorem tested80670 : Done 80670 80671 := one at80670
theorem at80671 : batch kept 80671 2 = true := by decide +kernel
theorem tested80671 : Done 80671 80673 := lane at80671
theorem at80673 : job kept 80673 = true := by decide +kernel
theorem tested80673 : Done 80673 80674 := one at80673
theorem at80674 : job kept 80674 = true := by decide +kernel
theorem tested80674 : Done 80674 80675 := one at80674
theorem at80675 : job kept 80675 = true := by decide +kernel
theorem tested80675 : Done 80675 80676 := one at80675
theorem at80676 : job kept 80676 = true := by decide +kernel
theorem tested80676 : Done 80676 80677 := one at80676
theorem at80677 : batch kept 80677 3 = true := by decide +kernel
theorem tested80677 : Done 80677 80680 := lane at80677
theorem at80680 : job kept 80680 = true := by decide +kernel
theorem tested80680 : Done 80680 80681 := one at80680
theorem at80681 : batch kept 80681 2 = true := by decide +kernel
theorem tested80681 : Done 80681 80683 := lane at80681
theorem at80683 : batch kept 80683 3 = true := by decide +kernel
theorem tested80683 : Done 80683 80686 := lane at80683
theorem at80686 : job kept 80686 = true := by decide +kernel
theorem tested80686 : Done 80686 80687 := one at80686
theorem at80687 : batch kept 80687 2 = true := by decide +kernel
theorem tested80687 : Done 80687 80689 := lane at80687
theorem at80689 : job kept 80689 = true := by decide +kernel
theorem tested80689 : Done 80689 80690 := one at80689
theorem at80690 : batch kept 80690 2 = true := by decide +kernel
theorem tested80690 : Done 80690 80692 := lane at80690
theorem at80692 : batch kept 80692 2 = true := by decide +kernel
theorem tested80692 : Done 80692 80694 := lane at80692
theorem at80694 : job kept 80694 = true := by decide +kernel
theorem tested80694 : Done 80694 80695 := one at80694
theorem at80695 : batch kept 80695 2 = true := by decide +kernel
theorem tested80695 : Done 80695 80697 := lane at80695
theorem at80697 : job kept 80697 = true := by decide +kernel
theorem tested80697 : Done 80697 80698 := one at80697
theorem at80698 : batch kept 80698 2 = true := by decide +kernel
theorem tested80698 : Done 80698 80700 := lane at80698
theorem at80700 : job kept 80700 = true := by decide +kernel
theorem tested80700 : Done 80700 80701 := one at80700
theorem at80701 : batch kept 80701 3 = true := by decide +kernel
theorem tested80701 : Done 80701 80704 := lane at80701
theorem at80704p0 : part 80704 0 = true := by decide +kernel
theorem at80704p1 : part 80704 1 = true := by decide +kernel
theorem at80704p2 : part 80704 2 = true := by decide +kernel
theorem at80704p3 : part 80704 3 = true := by decide +kernel
theorem tested80704 : Done 80704 80705 := one (join at80704p0 at80704p1 at80704p2 at80704p3)
theorem at80705 : batch kept 80705 2 = true := by decide +kernel
theorem tested80705 : Done 80705 80707 := lane at80705
theorem at80707 : batch kept 80707 3 = true := by decide +kernel
theorem tested80707 : Done 80707 80710 := lane at80707
theorem at80710 : batch kept 80710 2 = true := by decide +kernel
theorem tested80710 : Done 80710 80712 := lane at80710
theorem at80712 : job kept 80712 = true := by decide +kernel
theorem tested80712 : Done 80712 80713 := one at80712
theorem at80713 : job kept 80713 = true := by decide +kernel
theorem tested80713 : Done 80713 80714 := one at80713
theorem at80714 : batch kept 80714 2 = true := by decide +kernel
theorem tested80714 : Done 80714 80716 := lane at80714
theorem at80716p0 : part 80716 0 = true := by decide +kernel
theorem at80716p1 : part 80716 1 = true := by decide +kernel
theorem at80716p2 : part 80716 2 = true := by decide +kernel
theorem at80716p3 : part 80716 3 = true := by decide +kernel
theorem tested80716 : Done 80716 80717 := one (join at80716p0 at80716p1 at80716p2 at80716p3)
theorem at80717 : batch kept 80717 2 = true := by decide +kernel
theorem tested80717 : Done 80717 80719 := lane at80717
theorem at80719 : batch kept 80719 2 = true := by decide +kernel
theorem tested80719 : Done 80719 80721 := lane at80719
theorem at80721 : job kept 80721 = true := by decide +kernel
theorem tested80721 : Done 80721 80722 := one at80721
theorem at80722 : batch kept 80722 2 = true := by decide +kernel
theorem tested80722 : Done 80722 80724 := lane at80722
theorem at80724 : job kept 80724 = true := by decide +kernel
theorem tested80724 : Done 80724 80725 := one at80724
theorem at80725 : batch kept 80725 2 = true := by decide +kernel
theorem tested80725 : Done 80725 80727 := lane at80725
theorem at80727 : batch kept 80727 2 = true := by decide +kernel
theorem tested80727 : Done 80727 80729 := lane at80727
theorem at80729 : batch kept 80729 2 = true := by decide +kernel
theorem tested80729 : Done 80729 80731 := lane at80729
theorem at80731 : batch kept 80731 3 = true := by decide +kernel
theorem tested80731 : Done 80731 80734 := lane at80731
theorem at80734 : job kept 80734 = true := by decide +kernel
theorem tested80734 : Done 80734 80735 := one at80734
theorem at80735 : job kept 80735 = true := by decide +kernel
theorem tested80735 : Done 80735 80736 := one at80735
theorem at80736 : job kept 80736 = true := by decide +kernel
theorem tested80736 : Done 80736 80737 := one at80736
theorem at80737 : job kept 80737 = true := by decide +kernel
theorem tested80737 : Done 80737 80738 := one at80737
theorem at80738 : batch kept 80738 2 = true := by decide +kernel
theorem tested80738 : Done 80738 80740 := lane at80738
theorem at80740p0 : part 80740 0 = true := by decide +kernel
theorem at80740p1 : part 80740 1 = true := by decide +kernel
theorem at80740p2 : part 80740 2 = true := by decide +kernel
theorem at80740p3 : part 80740 3 = true := by decide +kernel
theorem tested80740 : Done 80740 80741 := one (join at80740p0 at80740p1 at80740p2 at80740p3)
theorem at80741 : batch kept 80741 4 = true := by decide +kernel
theorem tested80741 : Done 80741 80745 := lane at80741
theorem at80745 : job kept 80745 = true := by decide +kernel
theorem tested80745 : Done 80745 80746 := one at80745
theorem at80746 : job kept 80746 = true := by decide +kernel
theorem tested80746 : Done 80746 80747 := one at80746
theorem at80747 : batch kept 80747 3 = true := by decide +kernel
theorem tested80747 : Done 80747 80750 := lane at80747
theorem at80750 : batch kept 80750 2 = true := by decide +kernel
theorem tested80750 : Done 80750 80752 := lane at80750
theorem at80752 : job kept 80752 = true := by decide +kernel
theorem tested80752 : Done 80752 80753 := one at80752
theorem at80753 : job kept 80753 = true := by decide +kernel
theorem tested80753 : Done 80753 80754 := one at80753
theorem at80754 : job kept 80754 = true := by decide +kernel
theorem tested80754 : Done 80754 80755 := one at80754
theorem at80755 : batch kept 80755 3 = true := by decide +kernel
theorem tested80755 : Done 80755 80758 := lane at80755
theorem at80758 : batch kept 80758 2 = true := by decide +kernel
theorem tested80758 : Done 80758 80760 := lane at80758
theorem at80760 : job kept 80760 = true := by decide +kernel
theorem tested80760 : Done 80760 80761 := one at80760
theorem at80761p0 : part 80761 0 = true := by decide +kernel
theorem at80761p1 : part 80761 1 = true := by decide +kernel
theorem at80761p2 : part 80761 2 = true := by decide +kernel
theorem at80761p3 : part 80761 3 = true := by decide +kernel
theorem tested80761 : Done 80761 80762 := one (join at80761p0 at80761p1 at80761p2 at80761p3)
theorem at80762 : batch kept 80762 2 = true := by decide +kernel
theorem tested80762 : Done 80762 80764 := lane at80762
theorem at80764 : job kept 80764 = true := by decide +kernel
theorem tested80764 : Done 80764 80765 := one at80764
theorem at80765 : batch kept 80765 3 = true := by decide +kernel
theorem tested80765 : Done 80765 80768 := lane at80765
theorem at80768 : job kept 80768 = true := by decide +kernel
theorem tested80768 : Done 80768 80769 := one at80768
theorem at80769 : job kept 80769 = true := by decide +kernel
theorem tested80769 : Done 80769 80770 := one at80769
theorem at80770 : batch kept 80770 2 = true := by decide +kernel
theorem tested80770 : Done 80770 80772 := lane at80770
theorem at80772 : job kept 80772 = true := by decide +kernel
theorem tested80772 : Done 80772 80773 := one at80772
theorem at80773 : batch kept 80773 3 = true := by decide +kernel
theorem tested80773 : Done 80773 80776 := lane at80773
theorem at80776 : job kept 80776 = true := by decide +kernel
theorem tested80776 : Done 80776 80777 := one at80776
theorem at80777 : batch kept 80777 2 = true := by decide +kernel
theorem tested80777 : Done 80777 80779 := lane at80777
theorem at80779 : batch kept 80779 2 = true := by decide +kernel
theorem tested80779 : Done 80779 80781 := lane at80779
theorem at80781 : job kept 80781 = true := by decide +kernel
theorem tested80781 : Done 80781 80782 := one at80781
theorem at80782 : batch kept 80782 2 = true := by decide +kernel
theorem tested80782 : Done 80782 80784 := lane at80782
theorem at80784 : job kept 80784 = true := by decide +kernel
theorem tested80784 : Done 80784 80785 := one at80784
theorem at80785 : job kept 80785 = true := by decide +kernel
theorem tested80785 : Done 80785 80786 := one at80785
theorem at80786 : batch kept 80786 2 = true := by decide +kernel
theorem tested80786 : Done 80786 80788 := lane at80786
theorem at80788 : job kept 80788 = true := by decide +kernel
theorem tested80788 : Done 80788 80789 := one at80788
theorem at80789 : batch kept 80789 2 = true := by decide +kernel
theorem tested80789 : Done 80789 80791 := lane at80789
theorem at80791 : batch kept 80791 2 = true := by decide +kernel
theorem tested80791 : Done 80791 80793 := lane at80791
theorem at80793 : job kept 80793 = true := by decide +kernel
theorem tested80793 : Done 80793 80794 := one at80793
theorem at80794 : job kept 80794 = true := by decide +kernel
theorem tested80794 : Done 80794 80795 := one at80794
theorem at80795 : job kept 80795 = true := by decide +kernel
theorem tested80795 : Done 80795 80796 := one at80795
theorem at80796 : job kept 80796 = true := by decide +kernel
theorem tested80796 : Done 80796 80797 := one at80796
theorem at80797 : batch kept 80797 3 = true := by decide +kernel
theorem tested80797 : Done 80797 80800 := lane at80797
theorem at80800 : job kept 80800 = true := by decide +kernel
theorem tested80800 : Done 80800 80801 := one at80800
theorem at80801 : batch kept 80801 2 = true := by decide +kernel
theorem tested80801 : Done 80801 80803 := lane at80801
theorem at80803 : batch kept 80803 3 = true := by decide +kernel
theorem tested80803 : Done 80803 80806 := lane at80803
theorem at80806 : job kept 80806 = true := by decide +kernel
theorem tested80806 : Done 80806 80807 := one at80806
theorem at80807 : batch kept 80807 2 = true := by decide +kernel
theorem tested80807 : Done 80807 80809 := lane at80807
theorem at80809p0 : part 80809 0 = true := by decide +kernel
theorem at80809p1 : part 80809 1 = true := by decide +kernel
theorem at80809p2 : part 80809 2 = true := by decide +kernel
theorem at80809p3 : part 80809 3 = true := by decide +kernel
theorem tested80809 : Done 80809 80810 := one (join at80809p0 at80809p1 at80809p2 at80809p3)
theorem at80810 : batch kept 80810 2 = true := by decide +kernel
theorem tested80810 : Done 80810 80812 := lane at80810
theorem at80812 : batch kept 80812 2 = true := by decide +kernel
theorem tested80812 : Done 80812 80814 := lane at80812
theorem at80814 : job kept 80814 = true := by decide +kernel
theorem tested80814 : Done 80814 80815 := one at80814
theorem at80815 : batch kept 80815 2 = true := by decide +kernel
theorem tested80815 : Done 80815 80817 := lane at80815
theorem at80817 : job kept 80817 = true := by decide +kernel
theorem tested80817 : Done 80817 80818 := one at80817
theorem at80818 : batch kept 80818 2 = true := by decide +kernel
theorem tested80818 : Done 80818 80820 := lane at80818
theorem at80820 : job kept 80820 = true := by decide +kernel
theorem tested80820 : Done 80820 80821 := one at80820
theorem at80821 : batch kept 80821 2 = true := by decide +kernel
theorem tested80821 : Done 80821 80823 := lane at80821
theorem at80823 : job kept 80823 = true := by decide +kernel
theorem tested80823 : Done 80823 80824 := one at80823
theorem at80824p0 : part 80824 0 = true := by decide +kernel
theorem at80824p1 : part 80824 1 = true := by decide +kernel
theorem at80824p2 : part 80824 2 = true := by decide +kernel
theorem at80824p3 : part 80824 3 = true := by decide +kernel
theorem tested80824 : Done 80824 80825 := one (join at80824p0 at80824p1 at80824p2 at80824p3)
theorem at80825 : batch kept 80825 2 = true := by decide +kernel
theorem tested80825 : Done 80825 80827 := lane at80825
theorem at80827 : batch kept 80827 3 = true := by decide +kernel
theorem tested80827 : Done 80827 80830 := lane at80827
theorem at80830 : job kept 80830 = true := by decide +kernel
theorem tested80830 : Done 80830 80831 := one at80830
theorem at80831 : batch kept 80831 2 = true := by decide +kernel
theorem tested80831 : Done 80831 80833 := lane at80831
theorem at80833 : job kept 80833 = true := by decide +kernel
theorem tested80833 : Done 80833 80834 := one at80833
theorem at80834 : batch kept 80834 2 = true := by decide +kernel
theorem tested80834 : Done 80834 80836 := lane at80834
theorem at80836 : job kept 80836 = true := by decide +kernel
theorem tested80836 : Done 80836 80837 := one at80836
theorem at80837 : batch kept 80837 3 = true := by decide +kernel
theorem tested80837 : Done 80837 80840 := lane at80837
theorem at80840 : job kept 80840 = true := by decide +kernel
theorem tested80840 : Done 80840 80841 := one at80840
theorem at80841 : job kept 80841 = true := by decide +kernel
theorem tested80841 : Done 80841 80842 := one at80841
theorem at80842 : batch kept 80842 2 = true := by decide +kernel
theorem tested80842 : Done 80842 80844 := lane at80842
theorem at80844 : job kept 80844 = true := by decide +kernel
theorem tested80844 : Done 80844 80845 := one at80844
theorem at80845 : batch kept 80845 3 = true := by decide +kernel
theorem tested80845 : Done 80845 80848 := lane at80845
theorem at80848 : job kept 80848 = true := by decide +kernel
theorem tested80848 : Done 80848 80849 := one at80848
theorem at80849 : batch kept 80849 2 = true := by decide +kernel
theorem tested80849 : Done 80849 80851 := lane at80849
theorem at80851 : job kept 80851 = true := by decide +kernel
theorem tested80851 : Done 80851 80852 := one at80851

theorem page80429 : Done 80429 80852 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested80429 tested80431) (pair tested80432 tested80434)) (pair (pair tested80435 tested80436) (pair tested80437 tested80440))) (pair (pair (pair tested80441 tested80443) (pair tested80446 tested80447)) (pair (pair tested80449 tested80450) (pair tested80452 tested80453)))) (pair (pair (pair (pair tested80456 tested80457) (pair tested80458 tested80460)) (pair (pair tested80461 tested80464) (pair tested80465 tested80466))) (pair (pair (pair tested80467 tested80470) (pair tested80472 tested80473)) (pair (pair tested80474 tested80476) (pair tested80477 tested80480))))) (pair (pair (pair (pair (pair tested80481 tested80482) (pair tested80484 tested80485)) (pair (pair tested80488 tested80489) (pair tested80491 tested80494))) (pair (pair (pair tested80495 tested80497) (pair tested80498 tested80500)) (pair (pair tested80501 tested80504) (pair tested80505 tested80506)))) (pair (pair (pair (pair tested80507 tested80509) (pair tested80511 tested80512)) (pair (pair tested80513 tested80515) (pair tested80516 tested80518))) (pair (pair (pair tested80520 tested80521) (pair tested80522 tested80524)) (pair (pair tested80525 tested80528) (pair tested80529 (pair tested80530 tested80531))))))) (pair (pair (pair (pair (pair (pair tested80534 tested80536) (pair tested80537 tested80539)) (pair (pair tested80541 tested80544) (pair tested80545 tested80546))) (pair (pair (pair tested80548 tested80549) (pair tested80551 tested80553)) (pair (pair tested80554 tested80555) (pair tested80556 tested80557)))) (pair (pair (pair (pair tested80560 tested80561) (pair tested80563 tested80565)) (pair (pair tested80566 tested80567) (pair tested80569 tested80570))) (pair (pair (pair tested80572 tested80573) (pair tested80575 tested80577)) (pair (pair tested80578 tested80580) (pair tested80581 (pair tested80584 tested80585)))))) (pair (pair (pair (pair (pair tested80586 tested80587) (pair tested80590 tested80591)) (pair (pair tested80593 tested80594) (pair tested80596 tested80597))) (pair (pair (pair tested80599 tested80600) (pair tested80601 tested80602)) (pair (pair tested80604 tested80605) (pair tested80608 tested80609)))) (pair (pair (pair (pair tested80611 tested80613) (pair tested80614 tested80615)) (pair (pair tested80617 tested80618) (pair tested80620 tested80621))) (pair (pair (pair tested80625 tested80626) (pair tested80627 tested80628)) (pair (pair tested80629 tested80632) (pair tested80633 (pair tested80635 tested80637)))))))) (pair (pair (pair (pair (pair (pair (pair tested80640 tested80641) (pair tested80642 tested80644)) (pair (pair tested80645 tested80646) (pair tested80647 tested80649))) (pair (pair (pair tested80650 tested80652) (pair tested80655 tested80656)) (pair (pair tested80657 tested80660) (pair tested80662 tested80664)))) (pair (pair (pair (pair tested80665 tested80666) (pair tested80668 tested80670)) (pair (pair tested80671 tested80673) (pair tested80674 tested80675))) (pair (pair (pair tested80676 tested80677) (pair tested80680 tested80681)) (pair (pair tested80683 tested80686) (pair tested80687 tested80689))))) (pair (pair (pair (pair (pair tested80690 tested80692) (pair tested80694 tested80695)) (pair (pair tested80697 tested80698) (pair tested80700 tested80701))) (pair (pair (pair tested80704 tested80705) (pair tested80707 tested80710)) (pair (pair tested80712 tested80713) (pair tested80714 tested80716)))) (pair (pair (pair (pair tested80717 tested80719) (pair tested80721 tested80722)) (pair (pair tested80724 tested80725) (pair tested80727 tested80729))) (pair (pair (pair tested80731 tested80734) (pair tested80735 tested80736)) (pair (pair tested80737 tested80738) (pair tested80740 (pair tested80741 tested80745))))))) (pair (pair (pair (pair (pair (pair tested80746 tested80747) (pair tested80750 tested80752)) (pair (pair tested80753 tested80754) (pair tested80755 tested80758))) (pair (pair (pair tested80760 tested80761) (pair tested80762 tested80764)) (pair (pair tested80765 tested80768) (pair tested80769 tested80770)))) (pair (pair (pair (pair tested80772 tested80773) (pair tested80776 tested80777)) (pair (pair tested80779 tested80781) (pair tested80782 tested80784))) (pair (pair (pair tested80785 tested80786) (pair tested80788 tested80789)) (pair (pair tested80791 tested80793) (pair tested80794 (pair tested80795 tested80796)))))) (pair (pair (pair (pair (pair tested80797 tested80800) (pair tested80801 tested80803)) (pair (pair tested80806 tested80807) (pair tested80809 tested80810))) (pair (pair (pair tested80812 tested80814) (pair tested80815 tested80817)) (pair (pair tested80818 tested80820) (pair tested80821 tested80823)))) (pair (pair (pair (pair tested80824 tested80825) (pair tested80827 tested80830)) (pair (pair tested80831 tested80833) (pair tested80834 tested80836))) (pair (pair (pair tested80837 tested80840) (pair tested80841 tested80842)) (pair (pair tested80844 tested80845) (pair tested80848 (pair tested80849 tested80851)))))))))

end A366724.Junco
#print axioms A366724.Junco.page80429
