import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at63505p0 : part 63505 0 = true := by decide +kernel
theorem at63505p1 : part 63505 1 = true := by decide +kernel
theorem at63505p2 : part 63505 2 = true := by decide +kernel
theorem at63505p3 : part 63505 3 = true := by decide +kernel
theorem tested63505 : Done 63505 63506 := one (join at63505p0 at63505p1 at63505p2 at63505p3)
theorem at63506 : batch kept 63506 2 = true := by decide +kernel
theorem tested63506 : Done 63506 63508 := lane at63506
theorem at63508 : job kept 63508 = true := by decide +kernel
theorem tested63508 : Done 63508 63509 := one at63508
theorem at63509 : job kept 63509 = true := by decide +kernel
theorem tested63509 : Done 63509 63510 := one at63509
theorem at63510 : job kept 63510 = true := by decide +kernel
theorem tested63510 : Done 63510 63511 := one at63510
theorem at63511 : job kept 63511 = true := by decide +kernel
theorem tested63511 : Done 63511 63512 := one at63511
theorem at63512 : job kept 63512 = true := by decide +kernel
theorem tested63512 : Done 63512 63513 := one at63512
theorem at63513 : job kept 63513 = true := by decide +kernel
theorem tested63513 : Done 63513 63514 := one at63513
theorem at63514 : job kept 63514 = true := by decide +kernel
theorem tested63514 : Done 63514 63515 := one at63514
theorem at63515 : job kept 63515 = true := by decide +kernel
theorem tested63515 : Done 63515 63516 := one at63515
theorem at63516 : job kept 63516 = true := by decide +kernel
theorem tested63516 : Done 63516 63517 := one at63516
theorem at63517 : batch kept 63517 2 = true := by decide +kernel
theorem tested63517 : Done 63517 63519 := lane at63517
theorem at63519 : job kept 63519 = true := by decide +kernel
theorem tested63519 : Done 63519 63520 := one at63519
theorem at63520p0 : part 63520 0 = true := by decide +kernel
theorem at63520p1 : part 63520 1 = true := by decide +kernel
theorem at63520p2 : part 63520 2 = true := by decide +kernel
theorem at63520p3 : part 63520 3 = true := by decide +kernel
theorem tested63520 : Done 63520 63521 := one (join at63520p0 at63520p1 at63520p2 at63520p3)
theorem at63521 : batch kept 63521 2 = true := by decide +kernel
theorem tested63521 : Done 63521 63523 := lane at63521
theorem at63523 : job kept 63523 = true := by decide +kernel
theorem tested63523 : Done 63523 63524 := one at63523
theorem at63524 : job kept 63524 = true := by decide +kernel
theorem tested63524 : Done 63524 63525 := one at63524
theorem at63525 : job kept 63525 = true := by decide +kernel
theorem tested63525 : Done 63525 63526 := one at63525
theorem at63526p0 : part 63526 0 = true := by decide +kernel
theorem at63526p1 : part 63526 1 = true := by decide +kernel
theorem at63526p2 : part 63526 2 = true := by decide +kernel
theorem at63526p3 : part 63526 3 = true := by decide +kernel
theorem tested63526 : Done 63526 63527 := one (join at63526p0 at63526p1 at63526p2 at63526p3)
theorem at63527 : batch kept 63527 2 = true := by decide +kernel
theorem tested63527 : Done 63527 63529 := lane at63527
theorem at63529p0 : part 63529 0 = true := by decide +kernel
theorem at63529p1 : part 63529 1 = true := by decide +kernel
theorem at63529p2 : part 63529 2 = true := by decide +kernel
theorem at63529p3 : part 63529 3 = true := by decide +kernel
theorem tested63529 : Done 63529 63530 := one (join at63529p0 at63529p1 at63529p2 at63529p3)
theorem at63530 : batch kept 63530 2 = true := by decide +kernel
theorem tested63530 : Done 63530 63532 := lane at63530
theorem at63532 : job kept 63532 = true := by decide +kernel
theorem tested63532 : Done 63532 63533 := one at63532
theorem at63533 : job kept 63533 = true := by decide +kernel
theorem tested63533 : Done 63533 63534 := one at63533
theorem at63534 : job kept 63534 = true := by decide +kernel
theorem tested63534 : Done 63534 63535 := one at63534
theorem at63535 : batch kept 63535 2 = true := by decide +kernel
theorem tested63535 : Done 63535 63537 := lane at63535
theorem at63537 : job kept 63537 = true := by decide +kernel
theorem tested63537 : Done 63537 63538 := one at63537
theorem at63538 : job kept 63538 = true := by decide +kernel
theorem tested63538 : Done 63538 63539 := one at63538
theorem at63539 : job kept 63539 = true := by decide +kernel
theorem tested63539 : Done 63539 63540 := one at63539
theorem at63540 : job kept 63540 = true := by decide +kernel
theorem tested63540 : Done 63540 63541 := one at63540
theorem at63541 : job kept 63541 = true := by decide +kernel
theorem tested63541 : Done 63541 63542 := one at63541
theorem at63542 : batch kept 63542 2 = true := by decide +kernel
theorem tested63542 : Done 63542 63544 := lane at63542
theorem at63544p0 : part 63544 0 = true := by decide +kernel
theorem at63544p1 : part 63544 1 = true := by decide +kernel
theorem at63544p2 : part 63544 2 = true := by decide +kernel
theorem at63544p3 : part 63544 3 = true := by decide +kernel
theorem tested63544 : Done 63544 63545 := one (join at63544p0 at63544p1 at63544p2 at63544p3)
theorem at63545 : job kept 63545 = true := by decide +kernel
theorem tested63545 : Done 63545 63546 := one at63545
theorem at63546 : job kept 63546 = true := by decide +kernel
theorem tested63546 : Done 63546 63547 := one at63546
theorem at63547 : batch kept 63547 2 = true := by decide +kernel
theorem tested63547 : Done 63547 63549 := lane at63547
theorem at63549 : job kept 63549 = true := by decide +kernel
theorem tested63549 : Done 63549 63550 := one at63549
theorem at63550 : job kept 63550 = true := by decide +kernel
theorem tested63550 : Done 63550 63551 := one at63550
theorem at63551 : job kept 63551 = true := by decide +kernel
theorem tested63551 : Done 63551 63552 := one at63551
theorem at63552 : job kept 63552 = true := by decide +kernel
theorem tested63552 : Done 63552 63553 := one at63552
theorem at63553 : job kept 63553 = true := by decide +kernel
theorem tested63553 : Done 63553 63554 := one at63553
theorem at63554 : job kept 63554 = true := by decide +kernel
theorem tested63554 : Done 63554 63555 := one at63554
theorem at63555 : job kept 63555 = true := by decide +kernel
theorem tested63555 : Done 63555 63556 := one at63555
theorem at63556p0 : part 63556 0 = true := by decide +kernel
theorem at63556p1 : part 63556 1 = true := by decide +kernel
theorem at63556p2 : part 63556 2 = true := by decide +kernel
theorem at63556p3 : part 63556 3 = true := by decide +kernel
theorem tested63556 : Done 63556 63557 := one (join at63556p0 at63556p1 at63556p2 at63556p3)
theorem at63557 : batch kept 63557 2 = true := by decide +kernel
theorem tested63557 : Done 63557 63559 := lane at63557
theorem at63559 : job kept 63559 = true := by decide +kernel
theorem tested63559 : Done 63559 63560 := one at63559
theorem at63560 : job kept 63560 = true := by decide +kernel
theorem tested63560 : Done 63560 63561 := one at63560
theorem at63561p0 : part 63561 0 = true := by decide +kernel
theorem at63561p1 : part 63561 1 = true := by decide +kernel
theorem at63561p2 : part 63561 2 = true := by decide +kernel
theorem at63561p3 : part 63561 3 = true := by decide +kernel
theorem tested63561 : Done 63561 63562 := one (join at63561p0 at63561p1 at63561p2 at63561p3)
theorem at63562 : job kept 63562 = true := by decide +kernel
theorem tested63562 : Done 63562 63563 := one at63562
theorem at63563 : job kept 63563 = true := by decide +kernel
theorem tested63563 : Done 63563 63564 := one at63563
theorem at63564 : job kept 63564 = true := by decide +kernel
theorem tested63564 : Done 63564 63565 := one at63564
theorem at63565 : batch kept 63565 2 = true := by decide +kernel
theorem tested63565 : Done 63565 63567 := lane at63565
theorem at63567 : job kept 63567 = true := by decide +kernel
theorem tested63567 : Done 63567 63568 := one at63567
theorem at63568 : job kept 63568 = true := by decide +kernel
theorem tested63568 : Done 63568 63569 := one at63568
theorem at63569 : job kept 63569 = true := by decide +kernel
theorem tested63569 : Done 63569 63570 := one at63569
theorem at63570 : job kept 63570 = true := by decide +kernel
theorem tested63570 : Done 63570 63571 := one at63570
theorem at63571 : batch kept 63571 2 = true := by decide +kernel
theorem tested63571 : Done 63571 63573 := lane at63571
theorem at63573 : job kept 63573 = true := by decide +kernel
theorem tested63573 : Done 63573 63574 := one at63573
theorem at63574 : job kept 63574 = true := by decide +kernel
theorem tested63574 : Done 63574 63575 := one at63574
theorem at63575 : job kept 63575 = true := by decide +kernel
theorem tested63575 : Done 63575 63576 := one at63575
theorem at63576 : job kept 63576 = true := by decide +kernel
theorem tested63576 : Done 63576 63577 := one at63576
theorem at63577 : job kept 63577 = true := by decide +kernel
theorem tested63577 : Done 63577 63578 := one at63577
theorem at63578 : batch kept 63578 2 = true := by decide +kernel
theorem tested63578 : Done 63578 63580 := lane at63578
theorem at63580p0 : part 63580 0 = true := by decide +kernel
theorem at63580p1 : part 63580 1 = true := by decide +kernel
theorem at63580p2 : part 63580 2 = true := by decide +kernel
theorem at63580p3 : part 63580 3 = true := by decide +kernel
theorem tested63580 : Done 63580 63581 := one (join at63580p0 at63580p1 at63580p2 at63580p3)
theorem at63581 : batch kept 63581 2 = true := by decide +kernel
theorem tested63581 : Done 63581 63583 := lane at63581
theorem at63583 : batch kept 63583 2 = true := by decide +kernel
theorem tested63583 : Done 63583 63585 := lane at63583
theorem at63585 : job kept 63585 = true := by decide +kernel
theorem tested63585 : Done 63585 63586 := one at63585
theorem at63586 : job kept 63586 = true := by decide +kernel
theorem tested63586 : Done 63586 63587 := one at63586
theorem at63587 : batch kept 63587 2 = true := by decide +kernel
theorem tested63587 : Done 63587 63589 := lane at63587
theorem at63589 : job kept 63589 = true := by decide +kernel
theorem tested63589 : Done 63589 63590 := one at63589
theorem at63590 : batch kept 63590 2 = true := by decide +kernel
theorem tested63590 : Done 63590 63592 := lane at63590
theorem at63592 : job kept 63592 = true := by decide +kernel
theorem tested63592 : Done 63592 63593 := one at63592
theorem at63593 : job kept 63593 = true := by decide +kernel
theorem tested63593 : Done 63593 63594 := one at63593
theorem at63594 : job kept 63594 = true := by decide +kernel
theorem tested63594 : Done 63594 63595 := one at63594
theorem at63595 : job kept 63595 = true := by decide +kernel
theorem tested63595 : Done 63595 63596 := one at63595
theorem at63596 : batch kept 63596 2 = true := by decide +kernel
theorem tested63596 : Done 63596 63598 := lane at63596
theorem at63598 : batch kept 63598 2 = true := by decide +kernel
theorem tested63598 : Done 63598 63600 := lane at63598
theorem at63600 : job kept 63600 = true := by decide +kernel
theorem tested63600 : Done 63600 63601 := one at63600
theorem at63601p0 : part 63601 0 = true := by decide +kernel
theorem at63601p1 : part 63601 1 = true := by decide +kernel
theorem at63601p2 : part 63601 2 = true := by decide +kernel
theorem at63601p3 : part 63601 3 = true := by decide +kernel
theorem tested63601 : Done 63601 63602 := one (join at63601p0 at63601p1 at63601p2 at63601p3)
theorem at63602 : batch kept 63602 2 = true := by decide +kernel
theorem tested63602 : Done 63602 63604 := lane at63602
theorem at63604p0 : part 63604 0 = true := by decide +kernel
theorem at63604p1 : part 63604 1 = true := by decide +kernel
theorem at63604p2 : part 63604 2 = true := by decide +kernel
theorem at63604p3 : part 63604 3 = true := by decide +kernel
theorem tested63604 : Done 63604 63605 := one (join at63604p0 at63604p1 at63604p2 at63604p3)
theorem at63605 : batch kept 63605 2 = true := by decide +kernel
theorem tested63605 : Done 63605 63607 := lane at63605
theorem at63607 : batch kept 63607 2 = true := by decide +kernel
theorem tested63607 : Done 63607 63609 := lane at63607
theorem at63609p0 : part 63609 0 = true := by decide +kernel
theorem at63609p1 : part 63609 1 = true := by decide +kernel
theorem at63609p2 : part 63609 2 = true := by decide +kernel
theorem at63609p3 : part 63609 3 = true := by decide +kernel
theorem tested63609 : Done 63609 63610 := one (join at63609p0 at63609p1 at63609p2 at63609p3)
theorem at63610 : job kept 63610 = true := by decide +kernel
theorem tested63610 : Done 63610 63611 := one at63610
theorem at63611 : batch kept 63611 2 = true := by decide +kernel
theorem tested63611 : Done 63611 63613 := lane at63611
theorem at63613 : batch kept 63613 2 = true := by decide +kernel
theorem tested63613 : Done 63613 63615 := lane at63613
theorem at63615 : job kept 63615 = true := by decide +kernel
theorem tested63615 : Done 63615 63616 := one at63615
theorem at63616p0 : part 63616 0 = true := by decide +kernel
theorem at63616p1 : part 63616 1 = true := by decide +kernel
theorem at63616p2 : part 63616 2 = true := by decide +kernel
theorem at63616p3 : part 63616 3 = true := by decide +kernel
theorem tested63616 : Done 63616 63617 := one (join at63616p0 at63616p1 at63616p2 at63616p3)
theorem at63617 : job kept 63617 = true := by decide +kernel
theorem tested63617 : Done 63617 63618 := one at63617
theorem at63618 : job kept 63618 = true := by decide +kernel
theorem tested63618 : Done 63618 63619 := one at63618
theorem at63619 : job kept 63619 = true := by decide +kernel
theorem tested63619 : Done 63619 63620 := one at63619
theorem at63620 : batch kept 63620 2 = true := by decide +kernel
theorem tested63620 : Done 63620 63622 := lane at63620
theorem at63622 : job kept 63622 = true := by decide +kernel
theorem tested63622 : Done 63622 63623 := one at63622
theorem at63623 : job kept 63623 = true := by decide +kernel
theorem tested63623 : Done 63623 63624 := one at63623
theorem at63624 : job kept 63624 = true := by decide +kernel
theorem tested63624 : Done 63624 63625 := one at63624
theorem at63625p0 : part 63625 0 = true := by decide +kernel
theorem at63625p1 : part 63625 1 = true := by decide +kernel
theorem at63625p2 : part 63625 2 = true := by decide +kernel
theorem at63625p3 : part 63625 3 = true := by decide +kernel
theorem tested63625 : Done 63625 63626 := one (join at63625p0 at63625p1 at63625p2 at63625p3)
theorem at63626 : batch kept 63626 2 = true := by decide +kernel
theorem tested63626 : Done 63626 63628 := lane at63626
theorem at63628 : job kept 63628 = true := by decide +kernel
theorem tested63628 : Done 63628 63629 := one at63628
theorem at63629 : batch kept 63629 2 = true := by decide +kernel
theorem tested63629 : Done 63629 63631 := lane at63629
theorem at63631 : job kept 63631 = true := by decide +kernel
theorem tested63631 : Done 63631 63632 := one at63631
theorem at63632 : job kept 63632 = true := by decide +kernel
theorem tested63632 : Done 63632 63633 := one at63632
theorem at63633 : job kept 63633 = true := by decide +kernel
theorem tested63633 : Done 63633 63634 := one at63633
theorem at63634 : job kept 63634 = true := by decide +kernel
theorem tested63634 : Done 63634 63635 := one at63634
theorem at63635 : job kept 63635 = true := by decide +kernel
theorem tested63635 : Done 63635 63636 := one at63635
theorem at63636p0 : part 63636 0 = true := by decide +kernel
theorem at63636p1 : part 63636 1 = true := by decide +kernel
theorem at63636p2 : part 63636 2 = true := by decide +kernel
theorem at63636p3 : part 63636 3 = true := by decide +kernel
theorem tested63636 : Done 63636 63637 := one (join at63636p0 at63636p1 at63636p2 at63636p3)
theorem at63637 : batch kept 63637 2 = true := by decide +kernel
theorem tested63637 : Done 63637 63639 := lane at63637
theorem at63639 : job kept 63639 = true := by decide +kernel
theorem tested63639 : Done 63639 63640 := one at63639
theorem at63640 : job kept 63640 = true := by decide +kernel
theorem tested63640 : Done 63640 63641 := one at63640
theorem at63641 : batch kept 63641 2 = true := by decide +kernel
theorem tested63641 : Done 63641 63643 := lane at63641
theorem at63643 : batch kept 63643 2 = true := by decide +kernel
theorem tested63643 : Done 63643 63645 := lane at63643
theorem at63645 : job kept 63645 = true := by decide +kernel
theorem tested63645 : Done 63645 63646 := one at63645
theorem at63646p0 : part 63646 0 = true := by decide +kernel
theorem at63646p1 : part 63646 1 = true := by decide +kernel
theorem at63646p2 : part 63646 2 = true := by decide +kernel
theorem at63646p3 : part 63646 3 = true := by decide +kernel
theorem tested63646 : Done 63646 63647 := one (join at63646p0 at63646p1 at63646p2 at63646p3)
theorem at63647 : batch kept 63647 2 = true := by decide +kernel
theorem tested63647 : Done 63647 63649 := lane at63647
theorem at63649p0 : part 63649 0 = true := by decide +kernel
theorem at63649p1 : part 63649 1 = true := by decide +kernel
theorem at63649p2 : part 63649 2 = true := by decide +kernel
theorem at63649p3 : part 63649 3 = true := by decide +kernel
theorem tested63649 : Done 63649 63650 := one (join at63649p0 at63649p1 at63649p2 at63649p3)
theorem at63650 : batch kept 63650 2 = true := by decide +kernel
theorem tested63650 : Done 63650 63652 := lane at63650
theorem at63652p0 : part 63652 0 = true := by decide +kernel
theorem at63652p1 : part 63652 1 = true := by decide +kernel
theorem at63652p2 : part 63652 2 = true := by decide +kernel
theorem at63652p3 : part 63652 3 = true := by decide +kernel
theorem tested63652 : Done 63652 63653 := one (join at63652p0 at63652p1 at63652p2 at63652p3)
theorem at63653 : job kept 63653 = true := by decide +kernel
theorem tested63653 : Done 63653 63654 := one at63653
theorem at63654 : job kept 63654 = true := by decide +kernel
theorem tested63654 : Done 63654 63655 := one at63654
theorem at63655 : batch kept 63655 2 = true := by decide +kernel
theorem tested63655 : Done 63655 63657 := lane at63655
theorem at63657 : job kept 63657 = true := by decide +kernel
theorem tested63657 : Done 63657 63658 := one at63657
theorem at63658 : batch kept 63658 2 = true := by decide +kernel
theorem tested63658 : Done 63658 63660 := lane at63658
theorem at63660 : job kept 63660 = true := by decide +kernel
theorem tested63660 : Done 63660 63661 := one at63660
theorem at63661 : batch kept 63661 2 = true := by decide +kernel
theorem tested63661 : Done 63661 63663 := lane at63661
theorem at63663 : job kept 63663 = true := by decide +kernel
theorem tested63663 : Done 63663 63664 := one at63663
theorem at63664p0 : part 63664 0 = true := by decide +kernel
theorem at63664p1 : part 63664 1 = true := by decide +kernel
theorem at63664p2 : part 63664 2 = true := by decide +kernel
theorem at63664p3 : part 63664 3 = true := by decide +kernel
theorem tested63664 : Done 63664 63665 := one (join at63664p0 at63664p1 at63664p2 at63664p3)
theorem at63665 : job kept 63665 = true := by decide +kernel
theorem tested63665 : Done 63665 63666 := one at63665
theorem at63666 : job kept 63666 = true := by decide +kernel
theorem tested63666 : Done 63666 63667 := one at63666
theorem at63667 : batch kept 63667 2 = true := by decide +kernel
theorem tested63667 : Done 63667 63669 := lane at63667
theorem at63669 : job kept 63669 = true := by decide +kernel
theorem tested63669 : Done 63669 63670 := one at63669
theorem at63670 : job kept 63670 = true := by decide +kernel
theorem tested63670 : Done 63670 63671 := one at63670
theorem at63671 : batch kept 63671 2 = true := by decide +kernel
theorem tested63671 : Done 63671 63673 := lane at63671
theorem at63673p0 : part 63673 0 = true := by decide +kernel
theorem at63673p1 : part 63673 1 = true := by decide +kernel
theorem at63673p2 : part 63673 2 = true := by decide +kernel
theorem at63673p3 : part 63673 3 = true := by decide +kernel
theorem tested63673 : Done 63673 63674 := one (join at63673p0 at63673p1 at63673p2 at63673p3)
theorem at63674 : batch kept 63674 2 = true := by decide +kernel
theorem tested63674 : Done 63674 63676 := lane at63674
theorem at63676p0 : part 63676 0 = true := by decide +kernel
theorem at63676p1 : part 63676 1 = true := by decide +kernel
theorem at63676p2 : part 63676 2 = true := by decide +kernel
theorem at63676p3 : part 63676 3 = true := by decide +kernel
theorem tested63676 : Done 63676 63677 := one (join at63676p0 at63676p1 at63676p2 at63676p3)
theorem at63677 : batch kept 63677 2 = true := by decide +kernel
theorem tested63677 : Done 63677 63679 := lane at63677
theorem at63679 : job kept 63679 = true := by decide +kernel
theorem tested63679 : Done 63679 63680 := one at63679
theorem at63680 : job kept 63680 = true := by decide +kernel
theorem tested63680 : Done 63680 63681 := one at63680
theorem at63681p0 : part 63681 0 = true := by decide +kernel
theorem at63681p1 : part 63681 1 = true := by decide +kernel
theorem at63681p2 : part 63681 2 = true := by decide +kernel
theorem at63681p3 : part 63681 3 = true := by decide +kernel
theorem tested63681 : Done 63681 63682 := one (join at63681p0 at63681p1 at63681p2 at63681p3)
theorem at63682 : batch kept 63682 2 = true := by decide +kernel
theorem tested63682 : Done 63682 63684 := lane at63682
theorem at63684 : job kept 63684 = true := by decide +kernel
theorem tested63684 : Done 63684 63685 := one at63684
theorem at63685 : job kept 63685 = true := by decide +kernel
theorem tested63685 : Done 63685 63686 := one at63685
theorem at63686 : batch kept 63686 2 = true := by decide +kernel
theorem tested63686 : Done 63686 63688 := lane at63686
theorem at63688 : job kept 63688 = true := by decide +kernel
theorem tested63688 : Done 63688 63689 := one at63688
theorem at63689 : job kept 63689 = true := by decide +kernel
theorem tested63689 : Done 63689 63690 := one at63689
theorem at63690 : job kept 63690 = true := by decide +kernel
theorem tested63690 : Done 63690 63691 := one at63690
theorem at63691 : job kept 63691 = true := by decide +kernel
theorem tested63691 : Done 63691 63692 := one at63691
theorem at63692 : batch kept 63692 2 = true := by decide +kernel
theorem tested63692 : Done 63692 63694 := lane at63692
theorem at63694p0 : part 63694 0 = true := by decide +kernel
theorem at63694p1 : part 63694 1 = true := by decide +kernel
theorem at63694p2 : part 63694 2 = true := by decide +kernel
theorem at63694p3 : part 63694 3 = true := by decide +kernel
theorem tested63694 : Done 63694 63695 := one (join at63694p0 at63694p1 at63694p2 at63694p3)
theorem at63695 : job kept 63695 = true := by decide +kernel
theorem tested63695 : Done 63695 63696 := one at63695
theorem at63696 : job kept 63696 = true := by decide +kernel
theorem tested63696 : Done 63696 63697 := one at63696
theorem at63697 : job kept 63697 = true := by decide +kernel
theorem tested63697 : Done 63697 63698 := one at63697
theorem at63698 : batch kept 63698 2 = true := by decide +kernel
theorem tested63698 : Done 63698 63700 := lane at63698
theorem at63700 : job kept 63700 = true := by decide +kernel
theorem tested63700 : Done 63700 63701 := one at63700
theorem at63701 : batch kept 63701 2 = true := by decide +kernel
theorem tested63701 : Done 63701 63703 := lane at63701
theorem at63703 : batch kept 63703 2 = true := by decide +kernel
theorem tested63703 : Done 63703 63705 := lane at63703
theorem at63705 : job kept 63705 = true := by decide +kernel
theorem tested63705 : Done 63705 63706 := one at63705
theorem at63706p0 : part 63706 0 = true := by decide +kernel
theorem at63706p1 : part 63706 1 = true := by decide +kernel
theorem at63706p2 : part 63706 2 = true := by decide +kernel
theorem at63706p3 : part 63706 3 = true := by decide +kernel
theorem tested63706 : Done 63706 63707 := one (join at63706p0 at63706p1 at63706p2 at63706p3)
theorem at63707 : job kept 63707 = true := by decide +kernel
theorem tested63707 : Done 63707 63708 := one at63707
theorem at63708 : job kept 63708 = true := by decide +kernel
theorem tested63708 : Done 63708 63709 := one at63708
theorem at63709 : job kept 63709 = true := by decide +kernel
theorem tested63709 : Done 63709 63710 := one at63709
theorem at63710 : batch kept 63710 2 = true := by decide +kernel
theorem tested63710 : Done 63710 63712 := lane at63710
theorem at63712 : job kept 63712 = true := by decide +kernel
theorem tested63712 : Done 63712 63713 := one at63712
theorem at63713 : job kept 63713 = true := by decide +kernel
theorem tested63713 : Done 63713 63714 := one at63713
theorem at63714 : job kept 63714 = true := by decide +kernel
theorem tested63714 : Done 63714 63715 := one at63714
theorem at63715 : job kept 63715 = true := by decide +kernel
theorem tested63715 : Done 63715 63716 := one at63715
theorem at63716 : batch kept 63716 2 = true := by decide +kernel
theorem tested63716 : Done 63716 63718 := lane at63716
theorem at63718 : batch kept 63718 2 = true := by decide +kernel
theorem tested63718 : Done 63718 63720 := lane at63718
theorem at63720 : job kept 63720 = true := by decide +kernel
theorem tested63720 : Done 63720 63721 := one at63720
theorem at63721p0 : part 63721 0 = true := by decide +kernel
theorem at63721p1 : part 63721 1 = true := by decide +kernel
theorem at63721p2 : part 63721 2 = true := by decide +kernel
theorem at63721p3 : part 63721 3 = true := by decide +kernel
theorem tested63721 : Done 63721 63722 := one (join at63721p0 at63721p1 at63721p2 at63721p3)
theorem at63722 : batch kept 63722 2 = true := by decide +kernel
theorem tested63722 : Done 63722 63724 := lane at63722
theorem at63724p0 : part 63724 0 = true := by decide +kernel
theorem at63724p1 : part 63724 1 = true := by decide +kernel
theorem at63724p2 : part 63724 2 = true := by decide +kernel
theorem at63724p3 : part 63724 3 = true := by decide +kernel
theorem tested63724 : Done 63724 63725 := one (join at63724p0 at63724p1 at63724p2 at63724p3)
theorem at63725 : job kept 63725 = true := by decide +kernel
theorem tested63725 : Done 63725 63726 := one at63725
theorem at63726 : job kept 63726 = true := by decide +kernel
theorem tested63726 : Done 63726 63727 := one at63726
theorem at63727 : batch kept 63727 2 = true := by decide +kernel
theorem tested63727 : Done 63727 63729 := lane at63727
theorem at63729p0 : part 63729 0 = true := by decide +kernel
theorem at63729p1 : part 63729 1 = true := by decide +kernel
theorem at63729p2 : part 63729 2 = true := by decide +kernel
theorem at63729p3 : part 63729 3 = true := by decide +kernel
theorem tested63729 : Done 63729 63730 := one (join at63729p0 at63729p1 at63729p2 at63729p3)
theorem at63730 : job kept 63730 = true := by decide +kernel
theorem tested63730 : Done 63730 63731 := one at63730
theorem at63731 : batch kept 63731 2 = true := by decide +kernel
theorem tested63731 : Done 63731 63733 := lane at63731
theorem at63733 : batch kept 63733 2 = true := by decide +kernel
theorem tested63733 : Done 63733 63735 := lane at63733
theorem at63735 : job kept 63735 = true := by decide +kernel
theorem tested63735 : Done 63735 63736 := one at63735
theorem at63736p0 : part 63736 0 = true := by decide +kernel
theorem at63736p1 : part 63736 1 = true := by decide +kernel
theorem at63736p2 : part 63736 2 = true := by decide +kernel
theorem at63736p3 : part 63736 3 = true := by decide +kernel
theorem tested63736 : Done 63736 63737 := one (join at63736p0 at63736p1 at63736p2 at63736p3)
theorem at63737 : batch kept 63737 2 = true := by decide +kernel
theorem tested63737 : Done 63737 63739 := lane at63737
theorem at63739 : job kept 63739 = true := by decide +kernel
theorem tested63739 : Done 63739 63740 := one at63739
theorem at63740 : batch kept 63740 2 = true := by decide +kernel
theorem tested63740 : Done 63740 63742 := lane at63740
theorem at63742 : batch kept 63742 2 = true := by decide +kernel
theorem tested63742 : Done 63742 63744 := lane at63742
theorem at63744p0 : part 63744 0 = true := by decide +kernel
theorem at63744p1 : part 63744 1 = true := by decide +kernel
theorem at63744p2 : part 63744 2 = true := by decide +kernel
theorem at63744p3 : part 63744 3 = true := by decide +kernel
theorem tested63744 : Done 63744 63745 := one (join at63744p0 at63744p1 at63744p2 at63744p3)
theorem at63745p0 : part 63745 0 = true := by decide +kernel
theorem at63745p1 : part 63745 1 = true := by decide +kernel
theorem at63745p2 : part 63745 2 = true := by decide +kernel
theorem at63745p3 : part 63745 3 = true := by decide +kernel
theorem tested63745 : Done 63745 63746 := one (join at63745p0 at63745p1 at63745p2 at63745p3)
theorem at63746 : batch kept 63746 2 = true := by decide +kernel
theorem tested63746 : Done 63746 63748 := lane at63746
theorem at63748p0 : part 63748 0 = true := by decide +kernel
theorem at63748p1 : part 63748 1 = true := by decide +kernel
theorem at63748p2 : part 63748 2 = true := by decide +kernel
theorem at63748p3 : part 63748 3 = true := by decide +kernel
theorem tested63748 : Done 63748 63749 := one (join at63748p0 at63748p1 at63748p2 at63748p3)
theorem at63749 : job kept 63749 = true := by decide +kernel
theorem tested63749 : Done 63749 63750 := one at63749
theorem at63750 : job kept 63750 = true := by decide +kernel
theorem tested63750 : Done 63750 63751 := one at63750
theorem at63751 : job kept 63751 = true := by decide +kernel
theorem tested63751 : Done 63751 63752 := one at63751
theorem at63752 : job kept 63752 = true := by decide +kernel
theorem tested63752 : Done 63752 63753 := one at63752
theorem at63753 : job kept 63753 = true := by decide +kernel
theorem tested63753 : Done 63753 63754 := one at63753
theorem at63754 : job kept 63754 = true := by decide +kernel
theorem tested63754 : Done 63754 63755 := one at63754
theorem at63755 : job kept 63755 = true := by decide +kernel
theorem tested63755 : Done 63755 63756 := one at63755
theorem at63756 : job kept 63756 = true := by decide +kernel
theorem tested63756 : Done 63756 63757 := one at63756
theorem at63757 : batch kept 63757 2 = true := by decide +kernel
theorem tested63757 : Done 63757 63759 := lane at63757
theorem at63759 : job kept 63759 = true := by decide +kernel
theorem tested63759 : Done 63759 63760 := one at63759
theorem at63760 : job kept 63760 = true := by decide +kernel
theorem tested63760 : Done 63760 63761 := one at63760
theorem at63761 : job kept 63761 = true := by decide +kernel
theorem tested63761 : Done 63761 63762 := one at63761
theorem at63762 : job kept 63762 = true := by decide +kernel
theorem tested63762 : Done 63762 63763 := one at63762
theorem at63763 : job kept 63763 = true := by decide +kernel
theorem tested63763 : Done 63763 63764 := one at63763
theorem at63764 : job kept 63764 = true := by decide +kernel
theorem tested63764 : Done 63764 63765 := one at63764
theorem at63765 : job kept 63765 = true := by decide +kernel
theorem tested63765 : Done 63765 63766 := one at63765
theorem at63766 : job kept 63766 = true := by decide +kernel
theorem tested63766 : Done 63766 63767 := one at63766
theorem at63767 : batch kept 63767 2 = true := by decide +kernel
theorem tested63767 : Done 63767 63769 := lane at63767
theorem at63769p0 : part 63769 0 = true := by decide +kernel
theorem at63769p1 : part 63769 1 = true := by decide +kernel
theorem at63769p2 : part 63769 2 = true := by decide +kernel
theorem at63769p3 : part 63769 3 = true := by decide +kernel
theorem tested63769 : Done 63769 63770 := one (join at63769p0 at63769p1 at63769p2 at63769p3)
theorem at63770 : job kept 63770 = true := by decide +kernel
theorem tested63770 : Done 63770 63771 := one at63770
theorem at63771 : job kept 63771 = true := by decide +kernel
theorem tested63771 : Done 63771 63772 := one at63771
theorem at63772 : job kept 63772 = true := by decide +kernel
theorem tested63772 : Done 63772 63773 := one at63772
theorem at63773 : batch kept 63773 2 = true := by decide +kernel
theorem tested63773 : Done 63773 63775 := lane at63773
theorem at63775 : job kept 63775 = true := by decide +kernel
theorem tested63775 : Done 63775 63776 := one at63775
theorem at63776 : job kept 63776 = true := by decide +kernel
theorem tested63776 : Done 63776 63777 := one at63776
theorem at63777 : job kept 63777 = true := by decide +kernel
theorem tested63777 : Done 63777 63778 := one at63777
theorem at63778 : job kept 63778 = true := by decide +kernel
theorem tested63778 : Done 63778 63779 := one at63778
theorem at63779 : job kept 63779 = true := by decide +kernel
theorem tested63779 : Done 63779 63780 := one at63779

theorem page63505 : Done 63505 63780 :=
  (pair (pair (pair (pair (pair (pair (pair tested63505 (pair tested63506 tested63508)) (pair tested63509 (pair tested63510 tested63511))) (pair (pair tested63512 (pair tested63513 tested63514)) (pair (pair tested63515 tested63516) (pair tested63517 tested63519)))) (pair (pair (pair tested63520 (pair tested63521 tested63523)) (pair (pair tested63524 tested63525) (pair tested63526 tested63527))) (pair (pair tested63529 (pair tested63530 tested63532)) (pair (pair tested63533 tested63534) (pair tested63535 tested63537))))) (pair (pair (pair (pair tested63538 (pair tested63539 tested63540)) (pair tested63541 (pair tested63542 tested63544))) (pair (pair tested63545 (pair tested63546 tested63547)) (pair (pair tested63549 tested63550) (pair tested63551 tested63552)))) (pair (pair (pair tested63553 (pair tested63554 tested63555)) (pair (pair tested63556 tested63557) (pair tested63559 tested63560))) (pair (pair tested63561 (pair tested63562 tested63563)) (pair (pair tested63564 tested63565) (pair tested63567 tested63568)))))) (pair (pair (pair (pair (pair tested63569 (pair tested63570 tested63571)) (pair tested63573 (pair tested63574 tested63575))) (pair (pair tested63576 (pair tested63577 tested63578)) (pair (pair tested63580 tested63581) (pair tested63583 tested63585)))) (pair (pair (pair tested63586 (pair tested63587 tested63589)) (pair (pair tested63590 tested63592) (pair tested63593 tested63594))) (pair (pair tested63595 (pair tested63596 tested63598)) (pair (pair tested63600 tested63601) (pair tested63602 tested63604))))) (pair (pair (pair (pair tested63605 (pair tested63607 tested63609)) (pair tested63610 (pair tested63611 tested63613))) (pair (pair tested63615 (pair tested63616 tested63617)) (pair (pair tested63618 tested63619) (pair tested63620 tested63622)))) (pair (pair (pair tested63623 (pair tested63624 tested63625)) (pair (pair tested63626 tested63628) (pair tested63629 tested63631))) (pair (pair tested63632 (pair tested63633 tested63634)) (pair (pair tested63635 tested63636) (pair tested63637 tested63639))))))) (pair (pair (pair (pair (pair (pair tested63640 (pair tested63641 tested63643)) (pair tested63645 (pair tested63646 tested63647))) (pair (pair tested63649 (pair tested63650 tested63652)) (pair (pair tested63653 tested63654) (pair tested63655 tested63657)))) (pair (pair (pair tested63658 (pair tested63660 tested63661)) (pair (pair tested63663 tested63664) (pair tested63665 tested63666))) (pair (pair tested63667 (pair tested63669 tested63670)) (pair (pair tested63671 tested63673) (pair tested63674 tested63676))))) (pair (pair (pair (pair tested63677 (pair tested63679 tested63680)) (pair tested63681 (pair tested63682 tested63684))) (pair (pair tested63685 (pair tested63686 tested63688)) (pair (pair tested63689 tested63690) (pair tested63691 tested63692)))) (pair (pair (pair tested63694 (pair tested63695 tested63696)) (pair (pair tested63697 tested63698) (pair tested63700 tested63701))) (pair (pair tested63703 (pair tested63705 tested63706)) (pair (pair tested63707 tested63708) (pair tested63709 tested63710)))))) (pair (pair (pair (pair (pair tested63712 (pair tested63713 tested63714)) (pair tested63715 (pair tested63716 tested63718))) (pair (pair tested63720 (pair tested63721 tested63722)) (pair (pair tested63724 tested63725) (pair tested63726 tested63727)))) (pair (pair (pair tested63729 (pair tested63730 tested63731)) (pair (pair tested63733 tested63735) (pair tested63736 tested63737))) (pair (pair tested63739 (pair tested63740 tested63742)) (pair (pair tested63744 tested63745) (pair tested63746 tested63748))))) (pair (pair (pair (pair tested63749 (pair tested63750 tested63751)) (pair (pair tested63752 tested63753) (pair tested63754 tested63755))) (pair (pair tested63756 (pair tested63757 tested63759)) (pair (pair tested63760 tested63761) (pair tested63762 tested63763)))) (pair (pair (pair tested63764 (pair tested63765 tested63766)) (pair (pair tested63767 tested63769) (pair tested63770 tested63771))) (pair (pair tested63772 (pair tested63773 tested63775)) (pair (pair tested63776 tested63777) (pair tested63778 tested63779))))))))

end A366724.Junco
#print axioms A366724.Junco.page63505
