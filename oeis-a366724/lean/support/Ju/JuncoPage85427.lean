import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at85427 : batch kept 85427 2 = true := by decide +kernel
theorem tested85427 : Done 85427 85429 := lane at85427
theorem at85429 : batch kept 85429 2 = true := by decide +kernel
theorem tested85429 : Done 85429 85431 := lane at85429
theorem at85431 : batch kept 85431 3 = true := by decide +kernel
theorem tested85431 : Done 85431 85434 := lane at85431
theorem at85434 : job kept 85434 = true := by decide +kernel
theorem tested85434 : Done 85434 85435 := one at85434
theorem at85435 : batch kept 85435 3 = true := by decide +kernel
theorem tested85435 : Done 85435 85438 := lane at85435
theorem at85438 : batch kept 85438 3 = true := by decide +kernel
theorem tested85438 : Done 85438 85441 := lane at85438
theorem at85441p0 : part 85441 0 = true := by decide +kernel
theorem at85441p1 : part 85441 1 = true := by decide +kernel
theorem at85441p2 : part 85441 2 = true := by decide +kernel
theorem at85441p3 : part 85441 3 = true := by decide +kernel
theorem tested85441 : Done 85441 85442 := one (join at85441p0 at85441p1 at85441p2 at85441p3)
theorem at85442 : batch kept 85442 2 = true := by decide +kernel
theorem tested85442 : Done 85442 85444 := lane at85442
theorem at85444p0 : part 85444 0 = true := by decide +kernel
theorem at85444p1 : part 85444 1 = true := by decide +kernel
theorem at85444p2 : part 85444 2 = true := by decide +kernel
theorem at85444p3 : part 85444 3 = true := by decide +kernel
theorem tested85444 : Done 85444 85445 := one (join at85444p0 at85444p1 at85444p2 at85444p3)
theorem at85445 : batch kept 85445 4 = true := by decide +kernel
theorem tested85445 : Done 85445 85449 := lane at85445
theorem at85449 : job kept 85449 = true := by decide +kernel
theorem tested85449 : Done 85449 85450 := one at85449
theorem at85450 : job kept 85450 = true := by decide +kernel
theorem tested85450 : Done 85450 85451 := one at85450
theorem at85451 : batch kept 85451 4 = true := by decide +kernel
theorem tested85451 : Done 85451 85455 := lane at85451
theorem at85455 : job kept 85455 = true := by decide +kernel
theorem tested85455 : Done 85455 85456 := one at85455
theorem at85456 : job kept 85456 = true := by decide +kernel
theorem tested85456 : Done 85456 85457 := one at85456
theorem at85457 : batch kept 85457 2 = true := by decide +kernel
theorem tested85457 : Done 85457 85459 := lane at85457
theorem at85459 : batch kept 85459 3 = true := by decide +kernel
theorem tested85459 : Done 85459 85462 := lane at85459
theorem at85462 : batch kept 85462 2 = true := by decide +kernel
theorem tested85462 : Done 85462 85464 := lane at85462
theorem at85464 : job kept 85464 = true := by decide +kernel
theorem tested85464 : Done 85464 85465 := one at85464
theorem at85465p0 : part 85465 0 = true := by decide +kernel
theorem at85465p1 : part 85465 1 = true := by decide +kernel
theorem at85465p2 : part 85465 2 = true := by decide +kernel
theorem at85465p3 : part 85465 3 = true := by decide +kernel
theorem tested85465 : Done 85465 85466 := one (join at85465p0 at85465p1 at85465p2 at85465p3)
theorem at85466 : batch kept 85466 4 = true := by decide +kernel
theorem tested85466 : Done 85466 85470 := lane at85466
theorem at85470 : job kept 85470 = true := by decide +kernel
theorem tested85470 : Done 85470 85471 := one at85470
theorem at85471 : batch kept 85471 2 = true := by decide +kernel
theorem tested85471 : Done 85471 85473 := lane at85471
theorem at85473 : job kept 85473 = true := by decide +kernel
theorem tested85473 : Done 85473 85474 := one at85473
theorem at85474 : batch kept 85474 2 = true := by decide +kernel
theorem tested85474 : Done 85474 85476 := lane at85474
theorem at85476 : job kept 85476 = true := by decide +kernel
theorem tested85476 : Done 85476 85477 := one at85476
theorem at85477 : batch kept 85477 3 = true := by decide +kernel
theorem tested85477 : Done 85477 85480 := lane at85477
theorem at85480 : job kept 85480 = true := by decide +kernel
theorem tested85480 : Done 85480 85481 := one at85480
theorem at85481 : batch kept 85481 3 = true := by decide +kernel
theorem tested85481 : Done 85481 85484 := lane at85481
theorem at85484 : batch kept 85484 2 = true := by decide +kernel
theorem tested85484 : Done 85484 85486 := lane at85484
theorem at85486 : job kept 85486 = true := by decide +kernel
theorem tested85486 : Done 85486 85487 := one at85486
theorem at85487 : batch kept 85487 2 = true := by decide +kernel
theorem tested85487 : Done 85487 85489 := lane at85487
theorem at85489 : job kept 85489 = true := by decide +kernel
theorem tested85489 : Done 85489 85490 := one at85489
theorem at85490 : batch kept 85490 2 = true := by decide +kernel
theorem tested85490 : Done 85490 85492 := lane at85490
theorem at85492 : job kept 85492 = true := by decide +kernel
theorem tested85492 : Done 85492 85493 := one at85492
theorem at85493 : batch kept 85493 4 = true := by decide +kernel
theorem tested85493 : Done 85493 85497 := lane at85493
theorem at85497 : job kept 85497 = true := by decide +kernel
theorem tested85497 : Done 85497 85498 := one at85497
theorem at85498 : batch kept 85498 2 = true := by decide +kernel
theorem tested85498 : Done 85498 85500 := lane at85498
theorem at85500 : job kept 85500 = true := by decide +kernel
theorem tested85500 : Done 85500 85501 := one at85500
theorem at85501 : batch kept 85501 3 = true := by decide +kernel
theorem tested85501 : Done 85501 85504 := lane at85501
theorem at85504 : job kept 85504 = true := by decide +kernel
theorem tested85504 : Done 85504 85505 := one at85504
theorem at85505 : job kept 85505 = true := by decide +kernel
theorem tested85505 : Done 85505 85506 := one at85505
theorem at85506 : job kept 85506 = true := by decide +kernel
theorem tested85506 : Done 85506 85507 := one at85506
theorem at85507 : batch kept 85507 3 = true := by decide +kernel
theorem tested85507 : Done 85507 85510 := lane at85507
theorem at85510 : batch kept 85510 2 = true := by decide +kernel
theorem tested85510 : Done 85510 85512 := lane at85510
theorem at85512 : job kept 85512 = true := by decide +kernel
theorem tested85512 : Done 85512 85513 := one at85512
theorem at85513 : job kept 85513 = true := by decide +kernel
theorem tested85513 : Done 85513 85514 := one at85513
theorem at85514 : batch kept 85514 2 = true := by decide +kernel
theorem tested85514 : Done 85514 85516 := lane at85514
theorem at85516 : job kept 85516 = true := by decide +kernel
theorem tested85516 : Done 85516 85517 := one at85516
theorem at85517 : batch kept 85517 3 = true := by decide +kernel
theorem tested85517 : Done 85517 85520 := lane at85517
theorem at85520 : job kept 85520 = true := by decide +kernel
theorem tested85520 : Done 85520 85521 := one at85520
theorem at85521 : job kept 85521 = true := by decide +kernel
theorem tested85521 : Done 85521 85522 := one at85521
theorem at85522 : batch kept 85522 2 = true := by decide +kernel
theorem tested85522 : Done 85522 85524 := lane at85522
theorem at85524 : job kept 85524 = true := by decide +kernel
theorem tested85524 : Done 85524 85525 := one at85524
theorem at85525 : batch kept 85525 3 = true := by decide +kernel
theorem tested85525 : Done 85525 85528 := lane at85525
theorem at85528 : job kept 85528 = true := by decide +kernel
theorem tested85528 : Done 85528 85529 := one at85528
theorem at85529 : batch kept 85529 2 = true := by decide +kernel
theorem tested85529 : Done 85529 85531 := lane at85529
theorem at85531 : batch kept 85531 3 = true := by decide +kernel
theorem tested85531 : Done 85531 85534 := lane at85531
theorem at85534 : job kept 85534 = true := by decide +kernel
theorem tested85534 : Done 85534 85535 := one at85534
theorem at85535 : batch kept 85535 2 = true := by decide +kernel
theorem tested85535 : Done 85535 85537 := lane at85535
theorem at85537 : batch kept 85537 2 = true := by decide +kernel
theorem tested85537 : Done 85537 85539 := lane at85537
theorem at85539 : job kept 85539 = true := by decide +kernel
theorem tested85539 : Done 85539 85540 := one at85539
theorem at85540 : job kept 85540 = true := by decide +kernel
theorem tested85540 : Done 85540 85541 := one at85540
theorem at85541 : batch kept 85541 4 = true := by decide +kernel
theorem tested85541 : Done 85541 85545 := lane at85541
theorem at85545 : job kept 85545 = true := by decide +kernel
theorem tested85545 : Done 85545 85546 := one at85545
theorem at85546 : job kept 85546 = true := by decide +kernel
theorem tested85546 : Done 85546 85547 := one at85546
theorem at85547 : batch kept 85547 2 = true := by decide +kernel
theorem tested85547 : Done 85547 85549 := lane at85547
theorem at85549 : batch kept 85549 2 = true := by decide +kernel
theorem tested85549 : Done 85549 85551 := lane at85549
theorem at85551 : batch kept 85551 2 = true := by decide +kernel
theorem tested85551 : Done 85551 85553 := lane at85551
theorem at85553 : batch kept 85553 2 = true := by decide +kernel
theorem tested85553 : Done 85553 85555 := lane at85553
theorem at85555 : batch kept 85555 2 = true := by decide +kernel
theorem tested85555 : Done 85555 85557 := lane at85555
theorem at85557 : batch kept 85557 3 = true := by decide +kernel
theorem tested85557 : Done 85557 85560 := lane at85557
theorem at85560 : job kept 85560 = true := by decide +kernel
theorem tested85560 : Done 85560 85561 := one at85560
theorem at85561 : job kept 85561 = true := by decide +kernel
theorem tested85561 : Done 85561 85562 := one at85561
theorem at85562 : batch kept 85562 2 = true := by decide +kernel
theorem tested85562 : Done 85562 85564 := lane at85562
theorem at85564 : job kept 85564 = true := by decide +kernel
theorem tested85564 : Done 85564 85565 := one at85564
theorem at85565 : batch kept 85565 4 = true := by decide +kernel
theorem tested85565 : Done 85565 85569 := lane at85565
theorem at85569 : job kept 85569 = true := by decide +kernel
theorem tested85569 : Done 85569 85570 := one at85569
theorem at85570 : job kept 85570 = true := by decide +kernel
theorem tested85570 : Done 85570 85571 := one at85570
theorem at85571 : batch kept 85571 4 = true := by decide +kernel
theorem tested85571 : Done 85571 85575 := lane at85571
theorem at85575 : job kept 85575 = true := by decide +kernel
theorem tested85575 : Done 85575 85576 := one at85575
theorem at85576 : job kept 85576 = true := by decide +kernel
theorem tested85576 : Done 85576 85577 := one at85576
theorem at85577 : batch kept 85577 3 = true := by decide +kernel
theorem tested85577 : Done 85577 85580 := lane at85577
theorem at85580 : batch kept 85580 4 = true := by decide +kernel
theorem tested85580 : Done 85580 85584 := lane at85580
theorem at85584 : job kept 85584 = true := by decide +kernel
theorem tested85584 : Done 85584 85585 := one at85584
theorem at85585 : job kept 85585 = true := by decide +kernel
theorem tested85585 : Done 85585 85586 := one at85585
theorem at85586 : batch kept 85586 2 = true := by decide +kernel
theorem tested85586 : Done 85586 85588 := lane at85586
theorem at85588 : job kept 85588 = true := by decide +kernel
theorem tested85588 : Done 85588 85589 := one at85588
theorem at85589 : batch kept 85589 2 = true := by decide +kernel
theorem tested85589 : Done 85589 85591 := lane at85589
theorem at85591 : batch kept 85591 2 = true := by decide +kernel
theorem tested85591 : Done 85591 85593 := lane at85591
theorem at85593 : job kept 85593 = true := by decide +kernel
theorem tested85593 : Done 85593 85594 := one at85593
theorem at85594 : batch kept 85594 2 = true := by decide +kernel
theorem tested85594 : Done 85594 85596 := lane at85594
theorem at85596 : job kept 85596 = true := by decide +kernel
theorem tested85596 : Done 85596 85597 := one at85596
theorem at85597 : batch kept 85597 3 = true := by decide +kernel
theorem tested85597 : Done 85597 85600 := lane at85597
theorem at85600 : job kept 85600 = true := by decide +kernel
theorem tested85600 : Done 85600 85601 := one at85600
theorem at85601 : batch kept 85601 3 = true := by decide +kernel
theorem tested85601 : Done 85601 85604 := lane at85601
theorem at85604 : batch kept 85604 2 = true := by decide +kernel
theorem tested85604 : Done 85604 85606 := lane at85604
theorem at85606 : batch kept 85606 2 = true := by decide +kernel
theorem tested85606 : Done 85606 85608 := lane at85606
theorem at85608 : job kept 85608 = true := by decide +kernel
theorem tested85608 : Done 85608 85609 := one at85608
theorem at85609p0 : part 85609 0 = true := by decide +kernel
theorem at85609p1 : part 85609 1 = true := by decide +kernel
theorem at85609p2 : part 85609 2 = true := by decide +kernel
theorem at85609p3 : part 85609 3 = true := by decide +kernel
theorem tested85609 : Done 85609 85610 := one (join at85609p0 at85609p1 at85609p2 at85609p3)
theorem at85610 : batch kept 85610 2 = true := by decide +kernel
theorem tested85610 : Done 85610 85612 := lane at85610
theorem at85612 : job kept 85612 = true := by decide +kernel
theorem tested85612 : Done 85612 85613 := one at85612
theorem at85613 : batch kept 85613 3 = true := by decide +kernel
theorem tested85613 : Done 85613 85616 := lane at85613
theorem at85616 : batch kept 85616 2 = true := by decide +kernel
theorem tested85616 : Done 85616 85618 := lane at85616
theorem at85618 : batch kept 85618 2 = true := by decide +kernel
theorem tested85618 : Done 85618 85620 := lane at85618
theorem at85620 : batch kept 85620 2 = true := by decide +kernel
theorem tested85620 : Done 85620 85622 := lane at85620
theorem at85622 : batch kept 85622 2 = true := by decide +kernel
theorem tested85622 : Done 85622 85624 := lane at85622
theorem at85624 : job kept 85624 = true := by decide +kernel
theorem tested85624 : Done 85624 85625 := one at85624
theorem at85625 : job kept 85625 = true := by decide +kernel
theorem tested85625 : Done 85625 85626 := one at85625
theorem at85626 : batch kept 85626 3 = true := by decide +kernel
theorem tested85626 : Done 85626 85629 := lane at85626
theorem at85629 : job kept 85629 = true := by decide +kernel
theorem tested85629 : Done 85629 85630 := one at85629
theorem at85630 : job kept 85630 = true := by decide +kernel
theorem tested85630 : Done 85630 85631 := one at85630
theorem at85631 : batch kept 85631 2 = true := by decide +kernel
theorem tested85631 : Done 85631 85633 := lane at85631
theorem at85633 : job kept 85633 = true := by decide +kernel
theorem tested85633 : Done 85633 85634 := one at85633
theorem at85634 : batch kept 85634 2 = true := by decide +kernel
theorem tested85634 : Done 85634 85636 := lane at85634
theorem at85636 : job kept 85636 = true := by decide +kernel
theorem tested85636 : Done 85636 85637 := one at85636
theorem at85637 : batch kept 85637 3 = true := by decide +kernel
theorem tested85637 : Done 85637 85640 := lane at85637
theorem at85640 : job kept 85640 = true := by decide +kernel
theorem tested85640 : Done 85640 85641 := one at85640
theorem at85641 : job kept 85641 = true := by decide +kernel
theorem tested85641 : Done 85641 85642 := one at85641
theorem at85642 : batch kept 85642 2 = true := by decide +kernel
theorem tested85642 : Done 85642 85644 := lane at85642
theorem at85644 : job kept 85644 = true := by decide +kernel
theorem tested85644 : Done 85644 85645 := one at85644
theorem at85645 : batch kept 85645 3 = true := by decide +kernel
theorem tested85645 : Done 85645 85648 := lane at85645
theorem at85648 : batch kept 85648 2 = true := by decide +kernel
theorem tested85648 : Done 85648 85650 := lane at85648
theorem at85650 : job kept 85650 = true := by decide +kernel
theorem tested85650 : Done 85650 85651 := one at85650
theorem at85651 : batch kept 85651 3 = true := by decide +kernel
theorem tested85651 : Done 85651 85654 := lane at85651
theorem at85654 : job kept 85654 = true := by decide +kernel
theorem tested85654 : Done 85654 85655 := one at85654
theorem at85655 : batch kept 85655 2 = true := by decide +kernel
theorem tested85655 : Done 85655 85657 := lane at85655
theorem at85657 : batch kept 85657 2 = true := by decide +kernel
theorem tested85657 : Done 85657 85659 := lane at85657
theorem at85659 : job kept 85659 = true := by decide +kernel
theorem tested85659 : Done 85659 85660 := one at85659
theorem at85660 : job kept 85660 = true := by decide +kernel
theorem tested85660 : Done 85660 85661 := one at85660
theorem at85661 : batch kept 85661 4 = true := by decide +kernel
theorem tested85661 : Done 85661 85665 := lane at85661
theorem at85665 : job kept 85665 = true := by decide +kernel
theorem tested85665 : Done 85665 85666 := one at85665
theorem at85666 : batch kept 85666 2 = true := by decide +kernel
theorem tested85666 : Done 85666 85668 := lane at85666
theorem at85668 : job kept 85668 = true := by decide +kernel
theorem tested85668 : Done 85668 85669 := one at85668
theorem at85669 : batch kept 85669 3 = true := by decide +kernel
theorem tested85669 : Done 85669 85672 := lane at85669
theorem at85672 : job kept 85672 = true := by decide +kernel
theorem tested85672 : Done 85672 85673 := one at85672
theorem at85673 : batch kept 85673 2 = true := by decide +kernel
theorem tested85673 : Done 85673 85675 := lane at85673
theorem at85675 : batch kept 85675 3 = true := by decide +kernel
theorem tested85675 : Done 85675 85678 := lane at85675
theorem at85678 : batch kept 85678 3 = true := by decide +kernel
theorem tested85678 : Done 85678 85681 := lane at85678
theorem at85681p0 : part 85681 0 = true := by decide +kernel
theorem at85681p1 : part 85681 1 = true := by decide +kernel
theorem at85681p2 : part 85681 2 = true := by decide +kernel
theorem at85681p3 : part 85681 3 = true := by decide +kernel
theorem tested85681 : Done 85681 85682 := one (join at85681p0 at85681p1 at85681p2 at85681p3)
theorem at85682 : batch kept 85682 2 = true := by decide +kernel
theorem tested85682 : Done 85682 85684 := lane at85682
theorem at85684 : job kept 85684 = true := by decide +kernel
theorem tested85684 : Done 85684 85685 := one at85684
theorem at85685 : batch kept 85685 2 = true := by decide +kernel
theorem tested85685 : Done 85685 85687 := lane at85685
theorem at85687 : batch kept 85687 2 = true := by decide +kernel
theorem tested85687 : Done 85687 85689 := lane at85687
theorem at85689 : job kept 85689 = true := by decide +kernel
theorem tested85689 : Done 85689 85690 := one at85689
theorem at85690 : batch kept 85690 3 = true := by decide +kernel
theorem tested85690 : Done 85690 85693 := lane at85690
theorem at85693 : batch kept 85693 3 = true := by decide +kernel
theorem tested85693 : Done 85693 85696 := lane at85693
theorem at85696 : job kept 85696 = true := by decide +kernel
theorem tested85696 : Done 85696 85697 := one at85696
theorem at85697 : batch kept 85697 3 = true := by decide +kernel
theorem tested85697 : Done 85697 85700 := lane at85697
theorem at85700 : batch kept 85700 2 = true := by decide +kernel
theorem tested85700 : Done 85700 85702 := lane at85700
theorem at85702 : batch kept 85702 2 = true := by decide +kernel
theorem tested85702 : Done 85702 85704 := lane at85702
theorem at85704 : job kept 85704 = true := by decide +kernel
theorem tested85704 : Done 85704 85705 := one at85704
theorem at85705 : job kept 85705 = true := by decide +kernel
theorem tested85705 : Done 85705 85706 := one at85705
theorem at85706 : batch kept 85706 3 = true := by decide +kernel
theorem tested85706 : Done 85706 85709 := lane at85706
theorem at85709 : batch kept 85709 2 = true := by decide +kernel
theorem tested85709 : Done 85709 85711 := lane at85709
theorem at85711 : batch kept 85711 2 = true := by decide +kernel
theorem tested85711 : Done 85711 85713 := lane at85711
theorem at85713 : job kept 85713 = true := by decide +kernel
theorem tested85713 : Done 85713 85714 := one at85713
theorem at85714 : job kept 85714 = true := by decide +kernel
theorem tested85714 : Done 85714 85715 := one at85714
theorem at85715 : job kept 85715 = true := by decide +kernel
theorem tested85715 : Done 85715 85716 := one at85715
theorem at85716 : job kept 85716 = true := by decide +kernel
theorem tested85716 : Done 85716 85717 := one at85716
theorem at85717 : batch kept 85717 3 = true := by decide +kernel
theorem tested85717 : Done 85717 85720 := lane at85717
theorem at85720 : job kept 85720 = true := by decide +kernel
theorem tested85720 : Done 85720 85721 := one at85720
theorem at85721 : batch kept 85721 2 = true := by decide +kernel
theorem tested85721 : Done 85721 85723 := lane at85721
theorem at85723 : batch kept 85723 3 = true := by decide +kernel
theorem tested85723 : Done 85723 85726 := lane at85723
theorem at85726 : batch kept 85726 2 = true := by decide +kernel
theorem tested85726 : Done 85726 85728 := lane at85726
theorem at85728 : job kept 85728 = true := by decide +kernel
theorem tested85728 : Done 85728 85729 := one at85728
theorem at85729 : job kept 85729 = true := by decide +kernel
theorem tested85729 : Done 85729 85730 := one at85729
theorem at85730 : batch kept 85730 2 = true := by decide +kernel
theorem tested85730 : Done 85730 85732 := lane at85730
theorem at85732 : batch kept 85732 2 = true := by decide +kernel
theorem tested85732 : Done 85732 85734 := lane at85732
theorem at85734 : batch kept 85734 2 = true := by decide +kernel
theorem tested85734 : Done 85734 85736 := lane at85734
theorem at85736 : batch kept 85736 2 = true := by decide +kernel
theorem tested85736 : Done 85736 85738 := lane at85736
theorem at85738 : batch kept 85738 2 = true := by decide +kernel
theorem tested85738 : Done 85738 85740 := lane at85738
theorem at85740 : job kept 85740 = true := by decide +kernel
theorem tested85740 : Done 85740 85741 := one at85740
theorem at85741 : batch kept 85741 3 = true := by decide +kernel
theorem tested85741 : Done 85741 85744 := lane at85741
theorem at85744 : job kept 85744 = true := by decide +kernel
theorem tested85744 : Done 85744 85745 := one at85744
theorem at85745 : batch kept 85745 3 = true := by decide +kernel
theorem tested85745 : Done 85745 85748 := lane at85745
theorem at85748 : batch kept 85748 2 = true := by decide +kernel
theorem tested85748 : Done 85748 85750 := lane at85748
theorem at85750 : batch kept 85750 2 = true := by decide +kernel
theorem tested85750 : Done 85750 85752 := lane at85750
theorem at85752 : job kept 85752 = true := by decide +kernel
theorem tested85752 : Done 85752 85753 := one at85752
theorem at85753 : job kept 85753 = true := by decide +kernel
theorem tested85753 : Done 85753 85754 := one at85753
theorem at85754 : batch kept 85754 2 = true := by decide +kernel
theorem tested85754 : Done 85754 85756 := lane at85754
theorem at85756 : job kept 85756 = true := by decide +kernel
theorem tested85756 : Done 85756 85757 := one at85756
theorem at85757 : batch kept 85757 2 = true := by decide +kernel
theorem tested85757 : Done 85757 85759 := lane at85757
theorem at85759 : batch kept 85759 2 = true := by decide +kernel
theorem tested85759 : Done 85759 85761 := lane at85759
theorem at85761 : job kept 85761 = true := by decide +kernel
theorem tested85761 : Done 85761 85762 := one at85761
theorem at85762 : batch kept 85762 2 = true := by decide +kernel
theorem tested85762 : Done 85762 85764 := lane at85762
theorem at85764 : job kept 85764 = true := by decide +kernel
theorem tested85764 : Done 85764 85765 := one at85764
theorem at85765 : batch kept 85765 3 = true := by decide +kernel
theorem tested85765 : Done 85765 85768 := lane at85765
theorem at85768 : batch kept 85768 2 = true := by decide +kernel
theorem tested85768 : Done 85768 85770 := lane at85768
theorem at85770 : batch kept 85770 2 = true := by decide +kernel
theorem tested85770 : Done 85770 85772 := lane at85770
theorem at85772 : batch kept 85772 2 = true := by decide +kernel
theorem tested85772 : Done 85772 85774 := lane at85772
theorem at85774 : batch kept 85774 2 = true := by decide +kernel
theorem tested85774 : Done 85774 85776 := lane at85774
theorem at85776 : job kept 85776 = true := by decide +kernel
theorem tested85776 : Done 85776 85777 := one at85776
theorem at85777 : job kept 85777 = true := by decide +kernel
theorem tested85777 : Done 85777 85778 := one at85777
theorem at85778 : batch kept 85778 2 = true := by decide +kernel
theorem tested85778 : Done 85778 85780 := lane at85778
theorem at85780 : job kept 85780 = true := by decide +kernel
theorem tested85780 : Done 85780 85781 := one at85780
theorem at85781 : batch kept 85781 4 = true := by decide +kernel
theorem tested85781 : Done 85781 85785 := lane at85781
theorem at85785 : job kept 85785 = true := by decide +kernel
theorem tested85785 : Done 85785 85786 := one at85785
theorem at85786 : job kept 85786 = true := by decide +kernel
theorem tested85786 : Done 85786 85787 := one at85786
theorem at85787 : batch kept 85787 4 = true := by decide +kernel
theorem tested85787 : Done 85787 85791 := lane at85787
theorem at85791 : batch kept 85791 2 = true := by decide +kernel
theorem tested85791 : Done 85791 85793 := lane at85791
theorem at85793 : job kept 85793 = true := by decide +kernel
theorem tested85793 : Done 85793 85794 := one at85793
theorem at85794 : job kept 85794 = true := by decide +kernel
theorem tested85794 : Done 85794 85795 := one at85794
theorem at85795 : batch kept 85795 3 = true := by decide +kernel
theorem tested85795 : Done 85795 85798 := lane at85795
theorem at85798 : batch kept 85798 2 = true := by decide +kernel
theorem tested85798 : Done 85798 85800 := lane at85798
theorem at85800 : job kept 85800 = true := by decide +kernel
theorem tested85800 : Done 85800 85801 := one at85800
theorem at85801p0 : part 85801 0 = true := by decide +kernel
theorem at85801p1 : part 85801 1 = true := by decide +kernel
theorem at85801p2 : part 85801 2 = true := by decide +kernel
theorem at85801p3 : part 85801 3 = true := by decide +kernel
theorem tested85801 : Done 85801 85802 := one (join at85801p0 at85801p1 at85801p2 at85801p3)
theorem at85802 : batch kept 85802 2 = true := by decide +kernel
theorem tested85802 : Done 85802 85804 := lane at85802
theorem at85804 : job kept 85804 = true := by decide +kernel
theorem tested85804 : Done 85804 85805 := one at85804
theorem at85805 : batch kept 85805 3 = true := by decide +kernel
theorem tested85805 : Done 85805 85808 := lane at85805
theorem at85808 : job kept 85808 = true := by decide +kernel
theorem tested85808 : Done 85808 85809 := one at85808
theorem at85809 : job kept 85809 = true := by decide +kernel
theorem tested85809 : Done 85809 85810 := one at85809
theorem at85810 : batch kept 85810 2 = true := by decide +kernel
theorem tested85810 : Done 85810 85812 := lane at85810
theorem at85812 : batch kept 85812 2 = true := by decide +kernel
theorem tested85812 : Done 85812 85814 := lane at85812
theorem at85814 : batch kept 85814 2 = true := by decide +kernel
theorem tested85814 : Done 85814 85816 := lane at85814
theorem at85816 : job kept 85816 = true := by decide +kernel
theorem tested85816 : Done 85816 85817 := one at85816
theorem at85817 : batch kept 85817 2 = true := by decide +kernel
theorem tested85817 : Done 85817 85819 := lane at85817
theorem at85819 : batch kept 85819 2 = true := by decide +kernel
theorem tested85819 : Done 85819 85821 := lane at85819
theorem at85821 : job kept 85821 = true := by decide +kernel
theorem tested85821 : Done 85821 85822 := one at85821
theorem at85822 : batch kept 85822 2 = true := by decide +kernel
theorem tested85822 : Done 85822 85824 := lane at85822
theorem at85824 : job kept 85824 = true := by decide +kernel
theorem tested85824 : Done 85824 85825 := one at85824
theorem at85825 : job kept 85825 = true := by decide +kernel
theorem tested85825 : Done 85825 85826 := one at85825
theorem at85826 : batch kept 85826 2 = true := by decide +kernel
theorem tested85826 : Done 85826 85828 := lane at85826
theorem at85828 : job kept 85828 = true := by decide +kernel
theorem tested85828 : Done 85828 85829 := one at85828
theorem at85829 : batch kept 85829 3 = true := by decide +kernel
theorem tested85829 : Done 85829 85832 := lane at85829
theorem at85832 : batch kept 85832 2 = true := by decide +kernel
theorem tested85832 : Done 85832 85834 := lane at85832
theorem at85834 : batch kept 85834 2 = true := by decide +kernel
theorem tested85834 : Done 85834 85836 := lane at85834
theorem at85836 : job kept 85836 = true := by decide +kernel
theorem tested85836 : Done 85836 85837 := one at85836
theorem at85837 : batch kept 85837 3 = true := by decide +kernel
theorem tested85837 : Done 85837 85840 := lane at85837
theorem at85840 : job kept 85840 = true := by decide +kernel
theorem tested85840 : Done 85840 85841 := one at85840
theorem at85841 : batch kept 85841 3 = true := by decide +kernel
theorem tested85841 : Done 85841 85844 := lane at85841
theorem at85844 : batch kept 85844 2 = true := by decide +kernel
theorem tested85844 : Done 85844 85846 := lane at85844
theorem at85846 : batch kept 85846 2 = true := by decide +kernel
theorem tested85846 : Done 85846 85848 := lane at85846
theorem at85848 : job kept 85848 = true := by decide +kernel
theorem tested85848 : Done 85848 85849 := one at85848
theorem at85849p0 : part 85849 0 = true := by decide +kernel
theorem at85849p1 : part 85849 1 = true := by decide +kernel
theorem at85849p2 : part 85849 2 = true := by decide +kernel
theorem at85849p3 : part 85849 3 = true := by decide +kernel
theorem tested85849 : Done 85849 85850 := one (join at85849p0 at85849p1 at85849p2 at85849p3)
theorem at85850 : batch kept 85850 3 = true := by decide +kernel
theorem tested85850 : Done 85850 85853 := lane at85850
theorem at85853 : batch kept 85853 2 = true := by decide +kernel
theorem tested85853 : Done 85853 85855 := lane at85853
theorem at85855 : batch kept 85855 2 = true := by decide +kernel
theorem tested85855 : Done 85855 85857 := lane at85855
theorem at85857 : job kept 85857 = true := by decide +kernel
theorem tested85857 : Done 85857 85858 := one at85857
theorem at85858 : batch kept 85858 2 = true := by decide +kernel
theorem tested85858 : Done 85858 85860 := lane at85858
theorem at85860 : job kept 85860 = true := by decide +kernel
theorem tested85860 : Done 85860 85861 := one at85860
theorem at85861 : batch kept 85861 3 = true := by decide +kernel
theorem tested85861 : Done 85861 85864 := lane at85861
theorem at85864 : job kept 85864 = true := by decide +kernel
theorem tested85864 : Done 85864 85865 := one at85864
theorem at85865 : batch kept 85865 3 = true := by decide +kernel
theorem tested85865 : Done 85865 85868 := lane at85865
theorem at85868 : batch kept 85868 2 = true := by decide +kernel
theorem tested85868 : Done 85868 85870 := lane at85868
theorem at85870 : job kept 85870 = true := by decide +kernel
theorem tested85870 : Done 85870 85871 := one at85870
theorem at85871 : batch kept 85871 2 = true := by decide +kernel
theorem tested85871 : Done 85871 85873 := lane at85871
theorem at85873 : batch kept 85873 2 = true := by decide +kernel
theorem tested85873 : Done 85873 85875 := lane at85873
theorem at85875 : job kept 85875 = true := by decide +kernel
theorem tested85875 : Done 85875 85876 := one at85875
theorem at85876 : job kept 85876 = true := by decide +kernel
theorem tested85876 : Done 85876 85877 := one at85876
theorem at85877 : batch kept 85877 4 = true := by decide +kernel
theorem tested85877 : Done 85877 85881 := lane at85877
theorem at85881 : job kept 85881 = true := by decide +kernel
theorem tested85881 : Done 85881 85882 := one at85881
theorem at85882 : batch kept 85882 2 = true := by decide +kernel
theorem tested85882 : Done 85882 85884 := lane at85882
theorem at85884 : job kept 85884 = true := by decide +kernel
theorem tested85884 : Done 85884 85885 := one at85884
theorem at85885 : batch kept 85885 3 = true := by decide +kernel
theorem tested85885 : Done 85885 85888 := lane at85885
theorem at85888 : job kept 85888 = true := by decide +kernel
theorem tested85888 : Done 85888 85889 := one at85888
theorem at85889 : batch kept 85889 2 = true := by decide +kernel
theorem tested85889 : Done 85889 85891 := lane at85889
theorem at85891 : batch kept 85891 2 = true := by decide +kernel
theorem tested85891 : Done 85891 85893 := lane at85891
theorem at85893 : batch kept 85893 3 = true := by decide +kernel
theorem tested85893 : Done 85893 85896 := lane at85893
theorem at85896 : job kept 85896 = true := by decide +kernel
theorem tested85896 : Done 85896 85897 := one at85896
theorem at85897 : batch kept 85897 2 = true := by decide +kernel
theorem tested85897 : Done 85897 85899 := lane at85897
theorem at85899 : job kept 85899 = true := by decide +kernel
theorem tested85899 : Done 85899 85900 := one at85899
theorem at85900 : batch kept 85900 2 = true := by decide +kernel
theorem tested85900 : Done 85900 85902 := lane at85900
theorem at85902 : batch kept 85902 3 = true := by decide +kernel
theorem tested85902 : Done 85902 85905 := lane at85902
theorem at85905 : job kept 85905 = true := by decide +kernel
theorem tested85905 : Done 85905 85906 := one at85905
theorem at85906 : job kept 85906 = true := by decide +kernel
theorem tested85906 : Done 85906 85907 := one at85906

theorem page85427 : Done 85427 85907 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested85427 tested85429) (pair tested85431 tested85434)) (pair (pair tested85435 tested85438) (pair tested85441 tested85442))) (pair (pair (pair tested85444 tested85445) (pair tested85449 tested85450)) (pair (pair tested85451 tested85455) (pair tested85456 tested85457)))) (pair (pair (pair (pair tested85459 tested85462) (pair tested85464 tested85465)) (pair (pair tested85466 tested85470) (pair tested85471 tested85473))) (pair (pair (pair tested85474 tested85476) (pair tested85477 tested85480)) (pair (pair tested85481 tested85484) (pair tested85486 (pair tested85487 tested85489)))))) (pair (pair (pair (pair (pair tested85490 tested85492) (pair tested85493 tested85497)) (pair (pair tested85498 tested85500) (pair tested85501 tested85504))) (pair (pair (pair tested85505 tested85506) (pair tested85507 tested85510)) (pair (pair tested85512 tested85513) (pair tested85514 tested85516)))) (pair (pair (pair (pair tested85517 tested85520) (pair tested85521 tested85522)) (pair (pair tested85524 tested85525) (pair tested85528 tested85529))) (pair (pair (pair tested85531 tested85534) (pair tested85535 tested85537)) (pair (pair tested85539 tested85540) (pair tested85541 (pair tested85545 tested85546))))))) (pair (pair (pair (pair (pair (pair tested85547 tested85549) (pair tested85551 tested85553)) (pair (pair tested85555 tested85557) (pair tested85560 tested85561))) (pair (pair (pair tested85562 tested85564) (pair tested85565 tested85569)) (pair (pair tested85570 tested85571) (pair tested85575 tested85576)))) (pair (pair (pair (pair tested85577 tested85580) (pair tested85584 tested85585)) (pair (pair tested85586 tested85588) (pair tested85589 tested85591))) (pair (pair (pair tested85593 tested85594) (pair tested85596 tested85597)) (pair (pair tested85600 tested85601) (pair tested85604 (pair tested85606 tested85608)))))) (pair (pair (pair (pair (pair tested85609 tested85610) (pair tested85612 tested85613)) (pair (pair tested85616 tested85618) (pair tested85620 tested85622))) (pair (pair (pair tested85624 tested85625) (pair tested85626 tested85629)) (pair (pair tested85630 tested85631) (pair tested85633 (pair tested85634 tested85636))))) (pair (pair (pair (pair tested85637 tested85640) (pair tested85641 tested85642)) (pair (pair tested85644 tested85645) (pair tested85648 tested85650))) (pair (pair (pair tested85651 tested85654) (pair tested85655 tested85657)) (pair (pair tested85659 tested85660) (pair tested85661 (pair tested85665 tested85666)))))))) (pair (pair (pair (pair (pair (pair (pair tested85668 tested85669) (pair tested85672 tested85673)) (pair (pair tested85675 tested85678) (pair tested85681 tested85682))) (pair (pair (pair tested85684 tested85685) (pair tested85687 tested85689)) (pair (pair tested85690 tested85693) (pair tested85696 tested85697)))) (pair (pair (pair (pair tested85700 tested85702) (pair tested85704 tested85705)) (pair (pair tested85706 tested85709) (pair tested85711 tested85713))) (pair (pair (pair tested85714 tested85715) (pair tested85716 tested85717)) (pair (pair tested85720 tested85721) (pair tested85723 (pair tested85726 tested85728)))))) (pair (pair (pair (pair (pair tested85729 tested85730) (pair tested85732 tested85734)) (pair (pair tested85736 tested85738) (pair tested85740 tested85741))) (pair (pair (pair tested85744 tested85745) (pair tested85748 tested85750)) (pair (pair tested85752 tested85753) (pair tested85754 tested85756)))) (pair (pair (pair (pair tested85757 tested85759) (pair tested85761 tested85762)) (pair (pair tested85764 tested85765) (pair tested85768 tested85770))) (pair (pair (pair tested85772 tested85774) (pair tested85776 tested85777)) (pair (pair tested85778 tested85780) (pair tested85781 (pair tested85785 tested85786))))))) (pair (pair (pair (pair (pair (pair tested85787 tested85791) (pair tested85793 tested85794)) (pair (pair tested85795 tested85798) (pair tested85800 tested85801))) (pair (pair (pair tested85802 tested85804) (pair tested85805 tested85808)) (pair (pair tested85809 tested85810) (pair tested85812 tested85814)))) (pair (pair (pair (pair tested85816 tested85817) (pair tested85819 tested85821)) (pair (pair tested85822 tested85824) (pair tested85825 tested85826))) (pair (pair (pair tested85828 tested85829) (pair tested85832 tested85834)) (pair (pair tested85836 tested85837) (pair tested85840 (pair tested85841 tested85844)))))) (pair (pair (pair (pair (pair tested85846 tested85848) (pair tested85849 tested85850)) (pair (pair tested85853 tested85855) (pair tested85857 tested85858))) (pair (pair (pair tested85860 tested85861) (pair tested85864 tested85865)) (pair (pair tested85868 tested85870) (pair tested85871 (pair tested85873 tested85875))))) (pair (pair (pair (pair tested85876 tested85877) (pair tested85881 tested85882)) (pair (pair tested85884 tested85885) (pair tested85888 tested85889))) (pair (pair (pair tested85891 tested85893) (pair tested85896 tested85897)) (pair (pair tested85899 tested85900) (pair tested85902 (pair tested85905 tested85906)))))))))

end A366724.Junco
#print axioms A366724.Junco.page85427
