import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at76489p0 : part 76489 0 = true := by decide +kernel
theorem at76489p1 : part 76489 1 = true := by decide +kernel
theorem at76489p2 : part 76489 2 = true := by decide +kernel
theorem at76489p3 : part 76489 3 = true := by decide +kernel
theorem tested76489 : Done 76489 76490 := one (join at76489p0 at76489p1 at76489p2 at76489p3)
theorem at76490 : batch kept 76490 2 = true := by decide +kernel
theorem tested76490 : Done 76490 76492 := lane at76490
theorem at76492 : batch kept 76492 2 = true := by decide +kernel
theorem tested76492 : Done 76492 76494 := lane at76492
theorem at76494 : job kept 76494 = true := by decide +kernel
theorem tested76494 : Done 76494 76495 := one at76494
theorem at76495 : batch kept 76495 2 = true := by decide +kernel
theorem tested76495 : Done 76495 76497 := lane at76495
theorem at76497 : job kept 76497 = true := by decide +kernel
theorem tested76497 : Done 76497 76498 := one at76497
theorem at76498 : job kept 76498 = true := by decide +kernel
theorem tested76498 : Done 76498 76499 := one at76498
theorem at76499 : batch kept 76499 2 = true := by decide +kernel
theorem tested76499 : Done 76499 76501 := lane at76499
theorem at76501 : batch kept 76501 3 = true := by decide +kernel
theorem tested76501 : Done 76501 76504 := lane at76501
theorem at76504p0 : part 76504 0 = true := by decide +kernel
theorem at76504p1 : part 76504 1 = true := by decide +kernel
theorem at76504p2 : part 76504 2 = true := by decide +kernel
theorem at76504p3 : part 76504 3 = true := by decide +kernel
theorem tested76504 : Done 76504 76505 := one (join at76504p0 at76504p1 at76504p2 at76504p3)
theorem at76505 : job kept 76505 = true := by decide +kernel
theorem tested76505 : Done 76505 76506 := one at76505
theorem at76506 : job kept 76506 = true := by decide +kernel
theorem tested76506 : Done 76506 76507 := one at76506
theorem at76507 : batch kept 76507 3 = true := by decide +kernel
theorem tested76507 : Done 76507 76510 := lane at76507
theorem at76510 : batch kept 76510 2 = true := by decide +kernel
theorem tested76510 : Done 76510 76512 := lane at76510
theorem at76512 : job kept 76512 = true := by decide +kernel
theorem tested76512 : Done 76512 76513 := one at76512
theorem at76513 : job kept 76513 = true := by decide +kernel
theorem tested76513 : Done 76513 76514 := one at76513
theorem at76514 : batch kept 76514 2 = true := by decide +kernel
theorem tested76514 : Done 76514 76516 := lane at76514
theorem at76516p0 : part 76516 0 = true := by decide +kernel
theorem at76516p1 : part 76516 1 = true := by decide +kernel
theorem at76516p2 : part 76516 2 = true := by decide +kernel
theorem at76516p3 : part 76516 3 = true := by decide +kernel
theorem tested76516 : Done 76516 76517 := one (join at76516p0 at76516p1 at76516p2 at76516p3)
theorem at76517 : batch kept 76517 2 = true := by decide +kernel
theorem tested76517 : Done 76517 76519 := lane at76517
theorem at76519 : job kept 76519 = true := by decide +kernel
theorem tested76519 : Done 76519 76520 := one at76519
theorem at76520 : job kept 76520 = true := by decide +kernel
theorem tested76520 : Done 76520 76521 := one at76520
theorem at76521 : job kept 76521 = true := by decide +kernel
theorem tested76521 : Done 76521 76522 := one at76521
theorem at76522 : batch kept 76522 2 = true := by decide +kernel
theorem tested76522 : Done 76522 76524 := lane at76522
theorem at76524 : job kept 76524 = true := by decide +kernel
theorem tested76524 : Done 76524 76525 := one at76524
theorem at76525 : job kept 76525 = true := by decide +kernel
theorem tested76525 : Done 76525 76526 := one at76525
theorem at76526 : batch kept 76526 2 = true := by decide +kernel
theorem tested76526 : Done 76526 76528 := lane at76526
theorem at76528 : job kept 76528 = true := by decide +kernel
theorem tested76528 : Done 76528 76529 := one at76528
theorem at76529 : job kept 76529 = true := by decide +kernel
theorem tested76529 : Done 76529 76530 := one at76529
theorem at76530 : job kept 76530 = true := by decide +kernel
theorem tested76530 : Done 76530 76531 := one at76530
theorem at76531 : batch kept 76531 2 = true := by decide +kernel
theorem tested76531 : Done 76531 76533 := lane at76531
theorem at76533 : job kept 76533 = true := by decide +kernel
theorem tested76533 : Done 76533 76534 := one at76533
theorem at76534 : job kept 76534 = true := by decide +kernel
theorem tested76534 : Done 76534 76535 := one at76534
theorem at76535 : batch kept 76535 2 = true := by decide +kernel
theorem tested76535 : Done 76535 76537 := lane at76535
theorem at76537 : job kept 76537 = true := by decide +kernel
theorem tested76537 : Done 76537 76538 := one at76537
theorem at76538 : batch kept 76538 2 = true := by decide +kernel
theorem tested76538 : Done 76538 76540 := lane at76538
theorem at76540 : job kept 76540 = true := by decide +kernel
theorem tested76540 : Done 76540 76541 := one at76540
theorem at76541 : batch kept 76541 3 = true := by decide +kernel
theorem tested76541 : Done 76541 76544 := lane at76541
theorem at76544 : job kept 76544 = true := by decide +kernel
theorem tested76544 : Done 76544 76545 := one at76544
theorem at76545 : job kept 76545 = true := by decide +kernel
theorem tested76545 : Done 76545 76546 := one at76545
theorem at76546 : job kept 76546 = true := by decide +kernel
theorem tested76546 : Done 76546 76547 := one at76546
theorem at76547 : batch kept 76547 2 = true := by decide +kernel
theorem tested76547 : Done 76547 76549 := lane at76547
theorem at76549 : batch kept 76549 2 = true := by decide +kernel
theorem tested76549 : Done 76549 76551 := lane at76549
theorem at76551 : job kept 76551 = true := by decide +kernel
theorem tested76551 : Done 76551 76552 := one at76551
theorem at76552 : job kept 76552 = true := by decide +kernel
theorem tested76552 : Done 76552 76553 := one at76552
theorem at76553 : job kept 76553 = true := by decide +kernel
theorem tested76553 : Done 76553 76554 := one at76553
theorem at76554 : job kept 76554 = true := by decide +kernel
theorem tested76554 : Done 76554 76555 := one at76554
theorem at76555 : batch kept 76555 3 = true := by decide +kernel
theorem tested76555 : Done 76555 76558 := lane at76555
theorem at76558 : job kept 76558 = true := by decide +kernel
theorem tested76558 : Done 76558 76559 := one at76558
theorem at76559 : job kept 76559 = true := by decide +kernel
theorem tested76559 : Done 76559 76560 := one at76559
theorem at76560 : job kept 76560 = true := by decide +kernel
theorem tested76560 : Done 76560 76561 := one at76560
theorem at76561p0 : part 76561 0 = true := by decide +kernel
theorem at76561p1 : part 76561 1 = true := by decide +kernel
theorem at76561p2 : part 76561 2 = true := by decide +kernel
theorem at76561p3 : part 76561 3 = true := by decide +kernel
theorem tested76561 : Done 76561 76562 := one (join at76561p0 at76561p1 at76561p2 at76561p3)
theorem at76562 : batch kept 76562 2 = true := by decide +kernel
theorem tested76562 : Done 76562 76564 := lane at76562
theorem at76564 : job kept 76564 = true := by decide +kernel
theorem tested76564 : Done 76564 76565 := one at76564
theorem at76565 : batch kept 76565 2 = true := by decide +kernel
theorem tested76565 : Done 76565 76567 := lane at76565
theorem at76567 : batch kept 76567 2 = true := by decide +kernel
theorem tested76567 : Done 76567 76569 := lane at76567
theorem at76569 : job kept 76569 = true := by decide +kernel
theorem tested76569 : Done 76569 76570 := one at76569
theorem at76570 : batch kept 76570 2 = true := by decide +kernel
theorem tested76570 : Done 76570 76572 := lane at76570
theorem at76572 : batch kept 76572 2 = true := by decide +kernel
theorem tested76572 : Done 76572 76574 := lane at76572
theorem at76574 : batch kept 76574 2 = true := by decide +kernel
theorem tested76574 : Done 76574 76576 := lane at76574
theorem at76576 : job kept 76576 = true := by decide +kernel
theorem tested76576 : Done 76576 76577 := one at76576
theorem at76577 : batch kept 76577 2 = true := by decide +kernel
theorem tested76577 : Done 76577 76579 := lane at76577
theorem at76579 : job kept 76579 = true := by decide +kernel
theorem tested76579 : Done 76579 76580 := one at76579
theorem at76580 : batch kept 76580 2 = true := by decide +kernel
theorem tested76580 : Done 76580 76582 := lane at76580
theorem at76582 : batch kept 76582 2 = true := by decide +kernel
theorem tested76582 : Done 76582 76584 := lane at76582
theorem at76584 : job kept 76584 = true := by decide +kernel
theorem tested76584 : Done 76584 76585 := one at76584
theorem at76585 : job kept 76585 = true := by decide +kernel
theorem tested76585 : Done 76585 76586 := one at76585
theorem at76586 : batch kept 76586 2 = true := by decide +kernel
theorem tested76586 : Done 76586 76588 := lane at76586
theorem at76588 : job kept 76588 = true := by decide +kernel
theorem tested76588 : Done 76588 76589 := one at76588
theorem at76589 : batch kept 76589 2 = true := by decide +kernel
theorem tested76589 : Done 76589 76591 := lane at76589
theorem at76591 : batch kept 76591 2 = true := by decide +kernel
theorem tested76591 : Done 76591 76593 := lane at76591
theorem at76593 : job kept 76593 = true := by decide +kernel
theorem tested76593 : Done 76593 76594 := one at76593
theorem at76594 : job kept 76594 = true := by decide +kernel
theorem tested76594 : Done 76594 76595 := one at76594
theorem at76595 : job kept 76595 = true := by decide +kernel
theorem tested76595 : Done 76595 76596 := one at76595
theorem at76596p0 : part 76596 0 = true := by decide +kernel
theorem at76596p1 : part 76596 1 = true := by decide +kernel
theorem at76596p2 : part 76596 2 = true := by decide +kernel
theorem at76596p3 : part 76596 3 = true := by decide +kernel
theorem tested76596 : Done 76596 76597 := one (join at76596p0 at76596p1 at76596p2 at76596p3)
theorem at76597 : batch kept 76597 3 = true := by decide +kernel
theorem tested76597 : Done 76597 76600 := lane at76597
theorem at76600 : job kept 76600 = true := by decide +kernel
theorem tested76600 : Done 76600 76601 := one at76600
theorem at76601 : batch kept 76601 2 = true := by decide +kernel
theorem tested76601 : Done 76601 76603 := lane at76601
theorem at76603 : batch kept 76603 2 = true := by decide +kernel
theorem tested76603 : Done 76603 76605 := lane at76603
theorem at76605 : job kept 76605 = true := by decide +kernel
theorem tested76605 : Done 76605 76606 := one at76605
theorem at76606 : job kept 76606 = true := by decide +kernel
theorem tested76606 : Done 76606 76607 := one at76606
theorem at76607 : batch kept 76607 2 = true := by decide +kernel
theorem tested76607 : Done 76607 76609 := lane at76607
theorem at76609p0 : part 76609 0 = true := by decide +kernel
theorem at76609p1 : part 76609 1 = true := by decide +kernel
theorem at76609p2 : part 76609 2 = true := by decide +kernel
theorem at76609p3 : part 76609 3 = true := by decide +kernel
theorem tested76609 : Done 76609 76610 := one (join at76609p0 at76609p1 at76609p2 at76609p3)
theorem at76610 : batch kept 76610 2 = true := by decide +kernel
theorem tested76610 : Done 76610 76612 := lane at76610
theorem at76612 : job kept 76612 = true := by decide +kernel
theorem tested76612 : Done 76612 76613 := one at76612
theorem at76613 : job kept 76613 = true := by decide +kernel
theorem tested76613 : Done 76613 76614 := one at76613
theorem at76614 : job kept 76614 = true := by decide +kernel
theorem tested76614 : Done 76614 76615 := one at76614
theorem at76615 : batch kept 76615 2 = true := by decide +kernel
theorem tested76615 : Done 76615 76617 := lane at76615
theorem at76617 : job kept 76617 = true := by decide +kernel
theorem tested76617 : Done 76617 76618 := one at76617
theorem at76618 : batch kept 76618 2 = true := by decide +kernel
theorem tested76618 : Done 76618 76620 := lane at76618
theorem at76620 : job kept 76620 = true := by decide +kernel
theorem tested76620 : Done 76620 76621 := one at76620
theorem at76621 : job kept 76621 = true := by decide +kernel
theorem tested76621 : Done 76621 76622 := one at76621
theorem at76622 : batch kept 76622 2 = true := by decide +kernel
theorem tested76622 : Done 76622 76624 := lane at76622
theorem at76624p0 : part 76624 0 = true := by decide +kernel
theorem at76624p1 : part 76624 1 = true := by decide +kernel
theorem at76624p2 : part 76624 2 = true := by decide +kernel
theorem at76624p3 : part 76624 3 = true := by decide +kernel
theorem tested76624 : Done 76624 76625 := one (join at76624p0 at76624p1 at76624p2 at76624p3)
theorem at76625 : batch kept 76625 2 = true := by decide +kernel
theorem tested76625 : Done 76625 76627 := lane at76625
theorem at76627 : batch kept 76627 3 = true := by decide +kernel
theorem tested76627 : Done 76627 76630 := lane at76627
theorem at76630 : job kept 76630 = true := by decide +kernel
theorem tested76630 : Done 76630 76631 := one at76630
theorem at76631 : batch kept 76631 2 = true := by decide +kernel
theorem tested76631 : Done 76631 76633 := lane at76631
theorem at76633 : job kept 76633 = true := by decide +kernel
theorem tested76633 : Done 76633 76634 := one at76633
theorem at76634 : batch kept 76634 2 = true := by decide +kernel
theorem tested76634 : Done 76634 76636 := lane at76634
theorem at76636 : job kept 76636 = true := by decide +kernel
theorem tested76636 : Done 76636 76637 := one at76636
theorem at76637 : batch kept 76637 2 = true := by decide +kernel
theorem tested76637 : Done 76637 76639 := lane at76637
theorem at76639 : batch kept 76639 2 = true := by decide +kernel
theorem tested76639 : Done 76639 76641 := lane at76639
theorem at76641 : job kept 76641 = true := by decide +kernel
theorem tested76641 : Done 76641 76642 := one at76641
theorem at76642 : batch kept 76642 2 = true := by decide +kernel
theorem tested76642 : Done 76642 76644 := lane at76642
theorem at76644 : job kept 76644 = true := by decide +kernel
theorem tested76644 : Done 76644 76645 := one at76644
theorem at76645 : batch kept 76645 2 = true := by decide +kernel
theorem tested76645 : Done 76645 76647 := lane at76645
theorem at76647 : batch kept 76647 2 = true := by decide +kernel
theorem tested76647 : Done 76647 76649 := lane at76647
theorem at76649 : job kept 76649 = true := by decide +kernel
theorem tested76649 : Done 76649 76650 := one at76649
theorem at76650 : job kept 76650 = true := by decide +kernel
theorem tested76650 : Done 76650 76651 := one at76650
theorem at76651 : job kept 76651 = true := by decide +kernel
theorem tested76651 : Done 76651 76652 := one at76651
theorem at76652 : batch kept 76652 2 = true := by decide +kernel
theorem tested76652 : Done 76652 76654 := lane at76652
theorem at76654 : job kept 76654 = true := by decide +kernel
theorem tested76654 : Done 76654 76655 := one at76654
theorem at76655 : job kept 76655 = true := by decide +kernel
theorem tested76655 : Done 76655 76656 := one at76655
theorem at76656 : job kept 76656 = true := by decide +kernel
theorem tested76656 : Done 76656 76657 := one at76656
theorem at76657 : job kept 76657 = true := by decide +kernel
theorem tested76657 : Done 76657 76658 := one at76657
theorem at76658 : batch kept 76658 2 = true := by decide +kernel
theorem tested76658 : Done 76658 76660 := lane at76658
theorem at76660 : job kept 76660 = true := by decide +kernel
theorem tested76660 : Done 76660 76661 := one at76660
theorem at76661 : batch kept 76661 3 = true := by decide +kernel
theorem tested76661 : Done 76661 76664 := lane at76661
theorem at76664 : job kept 76664 = true := by decide +kernel
theorem tested76664 : Done 76664 76665 := one at76664
theorem at76665 : job kept 76665 = true := by decide +kernel
theorem tested76665 : Done 76665 76666 := one at76665
theorem at76666 : job kept 76666 = true := by decide +kernel
theorem tested76666 : Done 76666 76667 := one at76666
theorem at76667 : batch kept 76667 2 = true := by decide +kernel
theorem tested76667 : Done 76667 76669 := lane at76667
theorem at76669 : batch kept 76669 2 = true := by decide +kernel
theorem tested76669 : Done 76669 76671 := lane at76669
theorem at76671 : job kept 76671 = true := by decide +kernel
theorem tested76671 : Done 76671 76672 := one at76671
theorem at76672 : job kept 76672 = true := by decide +kernel
theorem tested76672 : Done 76672 76673 := one at76672
theorem at76673 : batch kept 76673 2 = true := by decide +kernel
theorem tested76673 : Done 76673 76675 := lane at76673
theorem at76675 : batch kept 76675 2 = true := by decide +kernel
theorem tested76675 : Done 76675 76677 := lane at76675
theorem at76677 : batch kept 76677 2 = true := by decide +kernel
theorem tested76677 : Done 76677 76679 := lane at76677
theorem at76679 : job kept 76679 = true := by decide +kernel
theorem tested76679 : Done 76679 76680 := one at76679
theorem at76680 : job kept 76680 = true := by decide +kernel
theorem tested76680 : Done 76680 76681 := one at76680
theorem at76681p0 : part 76681 0 = true := by decide +kernel
theorem at76681p1 : part 76681 1 = true := by decide +kernel
theorem at76681p2 : part 76681 2 = true := by decide +kernel
theorem at76681p3 : part 76681 3 = true := by decide +kernel
theorem tested76681 : Done 76681 76682 := one (join at76681p0 at76681p1 at76681p2 at76681p3)
theorem at76682 : batch kept 76682 2 = true := by decide +kernel
theorem tested76682 : Done 76682 76684 := lane at76682
theorem at76684p0 : part 76684 0 = true := by decide +kernel
theorem at76684p1 : part 76684 1 = true := by decide +kernel
theorem at76684p2 : part 76684 2 = true := by decide +kernel
theorem at76684p3 : part 76684 3 = true := by decide +kernel
theorem tested76684 : Done 76684 76685 := one (join at76684p0 at76684p1 at76684p2 at76684p3)
theorem at76685 : job kept 76685 = true := by decide +kernel
theorem tested76685 : Done 76685 76686 := one at76685
theorem at76686 : job kept 76686 = true := by decide +kernel
theorem tested76686 : Done 76686 76687 := one at76686
theorem at76687 : batch kept 76687 2 = true := by decide +kernel
theorem tested76687 : Done 76687 76689 := lane at76687
theorem at76689 : job kept 76689 = true := by decide +kernel
theorem tested76689 : Done 76689 76690 := one at76689
theorem at76690 : batch kept 76690 2 = true := by decide +kernel
theorem tested76690 : Done 76690 76692 := lane at76690
theorem at76692 : batch kept 76692 2 = true := by decide +kernel
theorem tested76692 : Done 76692 76694 := lane at76692
theorem at76694 : batch kept 76694 2 = true := by decide +kernel
theorem tested76694 : Done 76694 76696 := lane at76694
theorem at76696 : job kept 76696 = true := by decide +kernel
theorem tested76696 : Done 76696 76697 := one at76696
theorem at76697 : batch kept 76697 2 = true := by decide +kernel
theorem tested76697 : Done 76697 76699 := lane at76697
theorem at76699 : batch kept 76699 2 = true := by decide +kernel
theorem tested76699 : Done 76699 76701 := lane at76699
theorem at76701 : job kept 76701 = true := by decide +kernel
theorem tested76701 : Done 76701 76702 := one at76701
theorem at76702 : batch kept 76702 2 = true := by decide +kernel
theorem tested76702 : Done 76702 76704 := lane at76702
theorem at76704 : job kept 76704 = true := by decide +kernel
theorem tested76704 : Done 76704 76705 := one at76704
theorem at76705p0 : part 76705 0 = true := by decide +kernel
theorem at76705p1 : part 76705 1 = true := by decide +kernel
theorem at76705p2 : part 76705 2 = true := by decide +kernel
theorem at76705p3 : part 76705 3 = true := by decide +kernel
theorem tested76705 : Done 76705 76706 := one (join at76705p0 at76705p1 at76705p2 at76705p3)
theorem at76706 : batch kept 76706 2 = true := by decide +kernel
theorem tested76706 : Done 76706 76708 := lane at76706
theorem at76708 : job kept 76708 = true := by decide +kernel
theorem tested76708 : Done 76708 76709 := one at76708
theorem at76709 : batch kept 76709 2 = true := by decide +kernel
theorem tested76709 : Done 76709 76711 := lane at76709
theorem at76711 : batch kept 76711 2 = true := by decide +kernel
theorem tested76711 : Done 76711 76713 := lane at76711
theorem at76713 : job kept 76713 = true := by decide +kernel
theorem tested76713 : Done 76713 76714 := one at76713
theorem at76714 : job kept 76714 = true := by decide +kernel
theorem tested76714 : Done 76714 76715 := one at76714
theorem at76715 : batch kept 76715 2 = true := by decide +kernel
theorem tested76715 : Done 76715 76717 := lane at76715
theorem at76717 : batch kept 76717 3 = true := by decide +kernel
theorem tested76717 : Done 76717 76720 := lane at76717
theorem at76720 : job kept 76720 = true := by decide +kernel
theorem tested76720 : Done 76720 76721 := one at76720
theorem at76721 : job kept 76721 = true := by decide +kernel
theorem tested76721 : Done 76721 76722 := one at76721
theorem at76722 : batch kept 76722 2 = true := by decide +kernel
theorem tested76722 : Done 76722 76724 := lane at76722
theorem at76724 : batch kept 76724 2 = true := by decide +kernel
theorem tested76724 : Done 76724 76726 := lane at76724
theorem at76726 : job kept 76726 = true := by decide +kernel
theorem tested76726 : Done 76726 76727 := one at76726
theorem at76727 : batch kept 76727 2 = true := by decide +kernel
theorem tested76727 : Done 76727 76729 := lane at76727
theorem at76729p0 : part 76729 0 = true := by decide +kernel
theorem at76729p1 : part 76729 1 = true := by decide +kernel
theorem at76729p2 : part 76729 2 = true := by decide +kernel
theorem at76729p3 : part 76729 3 = true := by decide +kernel
theorem tested76729 : Done 76729 76730 := one (join at76729p0 at76729p1 at76729p2 at76729p3)
theorem at76730 : batch kept 76730 2 = true := by decide +kernel
theorem tested76730 : Done 76730 76732 := lane at76730
theorem at76732 : batch kept 76732 2 = true := by decide +kernel
theorem tested76732 : Done 76732 76734 := lane at76732
theorem at76734 : job kept 76734 = true := by decide +kernel
theorem tested76734 : Done 76734 76735 := one at76734
theorem at76735 : job kept 76735 = true := by decide +kernel
theorem tested76735 : Done 76735 76736 := one at76735
theorem at76736 : job kept 76736 = true := by decide +kernel
theorem tested76736 : Done 76736 76737 := one at76736
theorem at76737 : job kept 76737 = true := by decide +kernel
theorem tested76737 : Done 76737 76738 := one at76737
theorem at76738 : batch kept 76738 2 = true := by decide +kernel
theorem tested76738 : Done 76738 76740 := lane at76738
theorem at76740 : job kept 76740 = true := by decide +kernel
theorem tested76740 : Done 76740 76741 := one at76740
theorem at76741 : batch kept 76741 3 = true := by decide +kernel
theorem tested76741 : Done 76741 76744 := lane at76741
theorem at76744 : job kept 76744 = true := by decide +kernel
theorem tested76744 : Done 76744 76745 := one at76744
theorem at76745 : batch kept 76745 2 = true := by decide +kernel
theorem tested76745 : Done 76745 76747 := lane at76745
theorem at76747 : batch kept 76747 2 = true := by decide +kernel
theorem tested76747 : Done 76747 76749 := lane at76747
theorem at76749 : job kept 76749 = true := by decide +kernel
theorem tested76749 : Done 76749 76750 := one at76749
theorem at76750 : job kept 76750 = true := by decide +kernel
theorem tested76750 : Done 76750 76751 := one at76750
theorem at76751 : batch kept 76751 2 = true := by decide +kernel
theorem tested76751 : Done 76751 76753 := lane at76751
theorem at76753 : job kept 76753 = true := by decide +kernel
theorem tested76753 : Done 76753 76754 := one at76753
theorem at76754 : batch kept 76754 2 = true := by decide +kernel
theorem tested76754 : Done 76754 76756 := lane at76754
theorem at76756p0 : part 76756 0 = true := by decide +kernel
theorem at76756p1 : part 76756 1 = true := by decide +kernel
theorem at76756p2 : part 76756 2 = true := by decide +kernel
theorem at76756p3 : part 76756 3 = true := by decide +kernel
theorem tested76756 : Done 76756 76757 := one (join at76756p0 at76756p1 at76756p2 at76756p3)
theorem at76757 : batch kept 76757 3 = true := by decide +kernel
theorem tested76757 : Done 76757 76760 := lane at76757
theorem at76760 : job kept 76760 = true := by decide +kernel
theorem tested76760 : Done 76760 76761 := one at76760
theorem at76761 : job kept 76761 = true := by decide +kernel
theorem tested76761 : Done 76761 76762 := one at76761
theorem at76762 : batch kept 76762 2 = true := by decide +kernel
theorem tested76762 : Done 76762 76764 := lane at76762
theorem at76764 : job kept 76764 = true := by decide +kernel
theorem tested76764 : Done 76764 76765 := one at76764
theorem at76765 : batch kept 76765 3 = true := by decide +kernel
theorem tested76765 : Done 76765 76768 := lane at76765
theorem at76768 : job kept 76768 = true := by decide +kernel
theorem tested76768 : Done 76768 76769 := one at76768
theorem at76769 : job kept 76769 = true := by decide +kernel
theorem tested76769 : Done 76769 76770 := one at76769
theorem at76770 : job kept 76770 = true := by decide +kernel
theorem tested76770 : Done 76770 76771 := one at76770
theorem at76771 : job kept 76771 = true := by decide +kernel
theorem tested76771 : Done 76771 76772 := one at76771
theorem at76772 : batch kept 76772 2 = true := by decide +kernel
theorem tested76772 : Done 76772 76774 := lane at76772
theorem at76774 : job kept 76774 = true := by decide +kernel
theorem tested76774 : Done 76774 76775 := one at76774
theorem at76775 : job kept 76775 = true := by decide +kernel
theorem tested76775 : Done 76775 76776 := one at76775
theorem at76776 : job kept 76776 = true := by decide +kernel
theorem tested76776 : Done 76776 76777 := one at76776
theorem at76777 : job kept 76777 = true := by decide +kernel
theorem tested76777 : Done 76777 76778 := one at76777
theorem at76778 : batch kept 76778 2 = true := by decide +kernel
theorem tested76778 : Done 76778 76780 := lane at76778
theorem at76780 : job kept 76780 = true := by decide +kernel
theorem tested76780 : Done 76780 76781 := one at76780
theorem at76781 : batch kept 76781 3 = true := by decide +kernel
theorem tested76781 : Done 76781 76784 := lane at76781
theorem at76784 : job kept 76784 = true := by decide +kernel
theorem tested76784 : Done 76784 76785 := one at76784
theorem at76785 : job kept 76785 = true := by decide +kernel
theorem tested76785 : Done 76785 76786 := one at76785
theorem at76786 : job kept 76786 = true := by decide +kernel
theorem tested76786 : Done 76786 76787 := one at76786
theorem at76787 : batch kept 76787 2 = true := by decide +kernel
theorem tested76787 : Done 76787 76789 := lane at76787
theorem at76789 : job kept 76789 = true := by decide +kernel
theorem tested76789 : Done 76789 76790 := one at76789
theorem at76790 : batch kept 76790 2 = true := by decide +kernel
theorem tested76790 : Done 76790 76792 := lane at76790
theorem at76792 : job kept 76792 = true := by decide +kernel
theorem tested76792 : Done 76792 76793 := one at76792
theorem at76793 : batch kept 76793 2 = true := by decide +kernel
theorem tested76793 : Done 76793 76795 := lane at76793
theorem at76795 : batch kept 76795 2 = true := by decide +kernel
theorem tested76795 : Done 76795 76797 := lane at76795
theorem at76797 : job kept 76797 = true := by decide +kernel
theorem tested76797 : Done 76797 76798 := one at76797
theorem at76798 : job kept 76798 = true := by decide +kernel
theorem tested76798 : Done 76798 76799 := one at76798
theorem at76799 : batch kept 76799 2 = true := by decide +kernel
theorem tested76799 : Done 76799 76801 := lane at76799
theorem at76801p0 : part 76801 0 = true := by decide +kernel
theorem at76801p1 : part 76801 1 = true := by decide +kernel
theorem at76801p2 : part 76801 2 = true := by decide +kernel
theorem at76801p3 : part 76801 3 = true := by decide +kernel
theorem tested76801 : Done 76801 76802 := one (join at76801p0 at76801p1 at76801p2 at76801p3)
theorem at76802 : batch kept 76802 2 = true := by decide +kernel
theorem tested76802 : Done 76802 76804 := lane at76802
theorem at76804 : job kept 76804 = true := by decide +kernel
theorem tested76804 : Done 76804 76805 := one at76804
theorem at76805 : job kept 76805 = true := by decide +kernel
theorem tested76805 : Done 76805 76806 := one at76805
theorem at76806 : job kept 76806 = true := by decide +kernel
theorem tested76806 : Done 76806 76807 := one at76806
theorem at76807 : batch kept 76807 2 = true := by decide +kernel
theorem tested76807 : Done 76807 76809 := lane at76807
theorem at76809 : job kept 76809 = true := by decide +kernel
theorem tested76809 : Done 76809 76810 := one at76809
theorem at76810 : job kept 76810 = true := by decide +kernel
theorem tested76810 : Done 76810 76811 := one at76810
theorem at76811 : job kept 76811 = true := by decide +kernel
theorem tested76811 : Done 76811 76812 := one at76811
theorem at76812 : job kept 76812 = true := by decide +kernel
theorem tested76812 : Done 76812 76813 := one at76812
theorem at76813 : batch kept 76813 3 = true := by decide +kernel
theorem tested76813 : Done 76813 76816 := lane at76813
theorem at76816 : job kept 76816 = true := by decide +kernel
theorem tested76816 : Done 76816 76817 := one at76816
theorem at76817 : batch kept 76817 2 = true := by decide +kernel
theorem tested76817 : Done 76817 76819 := lane at76817
theorem at76819 : job kept 76819 = true := by decide +kernel
theorem tested76819 : Done 76819 76820 := one at76819
theorem at76820 : batch kept 76820 2 = true := by decide +kernel
theorem tested76820 : Done 76820 76822 := lane at76820
theorem at76822 : batch kept 76822 2 = true := by decide +kernel
theorem tested76822 : Done 76822 76824 := lane at76822
theorem at76824 : job kept 76824 = true := by decide +kernel
theorem tested76824 : Done 76824 76825 := one at76824
theorem at76825 : job kept 76825 = true := by decide +kernel
theorem tested76825 : Done 76825 76826 := one at76825
theorem at76826 : batch kept 76826 2 = true := by decide +kernel
theorem tested76826 : Done 76826 76828 := lane at76826
theorem at76828 : batch kept 76828 2 = true := by decide +kernel
theorem tested76828 : Done 76828 76830 := lane at76828
theorem at76830 : job kept 76830 = true := by decide +kernel
theorem tested76830 : Done 76830 76831 := one at76830
theorem at76831 : job kept 76831 = true := by decide +kernel
theorem tested76831 : Done 76831 76832 := one at76831
theorem at76832 : job kept 76832 = true := by decide +kernel
theorem tested76832 : Done 76832 76833 := one at76832
theorem at76833 : job kept 76833 = true := by decide +kernel
theorem tested76833 : Done 76833 76834 := one at76833
theorem at76834 : job kept 76834 = true := by decide +kernel
theorem tested76834 : Done 76834 76835 := one at76834
theorem at76835 : job kept 76835 = true := by decide +kernel
theorem tested76835 : Done 76835 76836 := one at76835
theorem at76836 : job kept 76836 = true := by decide +kernel
theorem tested76836 : Done 76836 76837 := one at76836
theorem at76837 : batch kept 76837 3 = true := by decide +kernel
theorem tested76837 : Done 76837 76840 := lane at76837
theorem at76840 : job kept 76840 = true := by decide +kernel
theorem tested76840 : Done 76840 76841 := one at76840
theorem at76841 : batch kept 76841 2 = true := by decide +kernel
theorem tested76841 : Done 76841 76843 := lane at76841
theorem at76843 : batch kept 76843 3 = true := by decide +kernel
theorem tested76843 : Done 76843 76846 := lane at76843
theorem at76846 : job kept 76846 = true := by decide +kernel
theorem tested76846 : Done 76846 76847 := one at76846
theorem at76847 : batch kept 76847 2 = true := by decide +kernel
theorem tested76847 : Done 76847 76849 := lane at76847
theorem at76849p0 : part 76849 0 = true := by decide +kernel
theorem at76849p1 : part 76849 1 = true := by decide +kernel
theorem at76849p2 : part 76849 2 = true := by decide +kernel
theorem at76849p3 : part 76849 3 = true := by decide +kernel
theorem tested76849 : Done 76849 76850 := one (join at76849p0 at76849p1 at76849p2 at76849p3)
theorem at76850 : batch kept 76850 2 = true := by decide +kernel
theorem tested76850 : Done 76850 76852 := lane at76850
theorem at76852 : job kept 76852 = true := by decide +kernel
theorem tested76852 : Done 76852 76853 := one at76852
theorem at76853 : batch kept 76853 2 = true := by decide +kernel
theorem tested76853 : Done 76853 76855 := lane at76853
theorem at76855 : batch kept 76855 2 = true := by decide +kernel
theorem tested76855 : Done 76855 76857 := lane at76855
theorem at76857 : job kept 76857 = true := by decide +kernel
theorem tested76857 : Done 76857 76858 := one at76857
theorem at76858 : batch kept 76858 2 = true := by decide +kernel
theorem tested76858 : Done 76858 76860 := lane at76858
theorem at76860 : job kept 76860 = true := by decide +kernel
theorem tested76860 : Done 76860 76861 := one at76860
theorem at76861 : job kept 76861 = true := by decide +kernel
theorem tested76861 : Done 76861 76862 := one at76861
theorem at76862 : job kept 76862 = true := by decide +kernel
theorem tested76862 : Done 76862 76863 := one at76862

theorem page76489 : Done 76489 76863 :=
  (pair (pair (pair (pair (pair (pair (pair tested76489 (pair tested76490 tested76492)) (pair (pair tested76494 tested76495) (pair tested76497 tested76498))) (pair (pair (pair tested76499 tested76501) (pair tested76504 tested76505)) (pair (pair tested76506 tested76507) (pair tested76510 tested76512)))) (pair (pair (pair (pair tested76513 tested76514) (pair tested76516 tested76517)) (pair (pair tested76519 tested76520) (pair tested76521 tested76522))) (pair (pair (pair tested76524 tested76525) (pair tested76526 tested76528)) (pair (pair tested76529 tested76530) (pair tested76531 tested76533))))) (pair (pair (pair (pair (pair tested76534 tested76535) (pair tested76537 tested76538)) (pair (pair tested76540 tested76541) (pair tested76544 tested76545))) (pair (pair (pair tested76546 tested76547) (pair tested76549 tested76551)) (pair (pair tested76552 tested76553) (pair tested76554 tested76555)))) (pair (pair (pair (pair tested76558 tested76559) (pair tested76560 tested76561)) (pair (pair tested76562 tested76564) (pair tested76565 tested76567))) (pair (pair (pair tested76569 tested76570) (pair tested76572 tested76574)) (pair (pair tested76576 tested76577) (pair tested76579 tested76580)))))) (pair (pair (pair (pair (pair tested76582 (pair tested76584 tested76585)) (pair (pair tested76586 tested76588) (pair tested76589 tested76591))) (pair (pair (pair tested76593 tested76594) (pair tested76595 tested76596)) (pair (pair tested76597 tested76600) (pair tested76601 tested76603)))) (pair (pair (pair (pair tested76605 tested76606) (pair tested76607 tested76609)) (pair (pair tested76610 tested76612) (pair tested76613 tested76614))) (pair (pair (pair tested76615 tested76617) (pair tested76618 tested76620)) (pair (pair tested76621 tested76622) (pair tested76624 tested76625))))) (pair (pair (pair (pair (pair tested76627 tested76630) (pair tested76631 tested76633)) (pair (pair tested76634 tested76636) (pair tested76637 tested76639))) (pair (pair (pair tested76641 tested76642) (pair tested76644 tested76645)) (pair (pair tested76647 tested76649) (pair tested76650 tested76651)))) (pair (pair (pair (pair tested76652 tested76654) (pair tested76655 tested76656)) (pair (pair tested76657 tested76658) (pair tested76660 tested76661))) (pair (pair (pair tested76664 tested76665) (pair tested76666 tested76667)) (pair (pair tested76669 tested76671) (pair tested76672 tested76673))))))) (pair (pair (pair (pair (pair (pair tested76675 (pair tested76677 tested76679)) (pair (pair tested76680 tested76681) (pair tested76682 tested76684))) (pair (pair (pair tested76685 tested76686) (pair tested76687 tested76689)) (pair (pair tested76690 tested76692) (pair tested76694 tested76696)))) (pair (pair (pair (pair tested76697 tested76699) (pair tested76701 tested76702)) (pair (pair tested76704 tested76705) (pair tested76706 tested76708))) (pair (pair (pair tested76709 tested76711) (pair tested76713 tested76714)) (pair (pair tested76715 tested76717) (pair tested76720 tested76721))))) (pair (pair (pair (pair (pair tested76722 tested76724) (pair tested76726 tested76727)) (pair (pair tested76729 tested76730) (pair tested76732 tested76734))) (pair (pair (pair tested76735 tested76736) (pair tested76737 tested76738)) (pair (pair tested76740 tested76741) (pair tested76744 tested76745)))) (pair (pair (pair (pair tested76747 tested76749) (pair tested76750 tested76751)) (pair (pair tested76753 tested76754) (pair tested76756 tested76757))) (pair (pair (pair tested76760 tested76761) (pair tested76762 tested76764)) (pair (pair tested76765 tested76768) (pair tested76769 tested76770)))))) (pair (pair (pair (pair (pair (pair tested76771 tested76772) (pair tested76774 tested76775)) (pair (pair tested76776 tested76777) (pair tested76778 tested76780))) (pair (pair (pair tested76781 tested76784) (pair tested76785 tested76786)) (pair (pair tested76787 tested76789) (pair tested76790 tested76792)))) (pair (pair (pair (pair tested76793 tested76795) (pair tested76797 tested76798)) (pair (pair tested76799 tested76801) (pair tested76802 tested76804))) (pair (pair (pair tested76805 tested76806) (pair tested76807 tested76809)) (pair (pair tested76810 tested76811) (pair tested76812 tested76813))))) (pair (pair (pair (pair (pair tested76816 tested76817) (pair tested76819 tested76820)) (pair (pair tested76822 tested76824) (pair tested76825 tested76826))) (pair (pair (pair tested76828 tested76830) (pair tested76831 tested76832)) (pair (pair tested76833 tested76834) (pair tested76835 tested76836)))) (pair (pair (pair (pair tested76837 tested76840) (pair tested76841 tested76843)) (pair (pair tested76846 tested76847) (pair tested76849 tested76850))) (pair (pair (pair tested76852 tested76853) (pair tested76855 tested76857)) (pair (pair tested76858 tested76860) (pair tested76861 tested76862))))))))

end A366724.Junco
#print axioms A366724.Junco.page76489
