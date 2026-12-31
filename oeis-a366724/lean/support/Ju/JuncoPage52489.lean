import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at52489p0 : part 52489 0 = true := by decide +kernel
theorem at52489p1 : part 52489 1 = true := by decide +kernel
theorem at52489p2 : part 52489 2 = true := by decide +kernel
theorem at52489p3 : part 52489 3 = true := by decide +kernel
theorem tested52489 : Done 52489 52490 := one (join at52489p0 at52489p1 at52489p2 at52489p3)
theorem at52490 : batch kept 52490 2 = true := by decide +kernel
theorem tested52490 : Done 52490 52492 := lane at52490
theorem at52492p0 : part 52492 0 = true := by decide +kernel
theorem at52492p1 : part 52492 1 = true := by decide +kernel
theorem at52492p2 : part 52492 2 = true := by decide +kernel
theorem at52492p3 : part 52492 3 = true := by decide +kernel
theorem tested52492 : Done 52492 52493 := one (join at52492p0 at52492p1 at52492p2 at52492p3)
theorem at52493 : job kept 52493 = true := by decide +kernel
theorem tested52493 : Done 52493 52494 := one at52493
theorem at52494 : job kept 52494 = true := by decide +kernel
theorem tested52494 : Done 52494 52495 := one at52494
theorem at52495 : job kept 52495 = true := by decide +kernel
theorem tested52495 : Done 52495 52496 := one at52495
theorem at52496 : job kept 52496 = true := by decide +kernel
theorem tested52496 : Done 52496 52497 := one at52496
theorem at52497 : job kept 52497 = true := by decide +kernel
theorem tested52497 : Done 52497 52498 := one at52497
theorem at52498 : job kept 52498 = true := by decide +kernel
theorem tested52498 : Done 52498 52499 := one at52498
theorem at52499 : job kept 52499 = true := by decide +kernel
theorem tested52499 : Done 52499 52500 := one at52499
theorem at52500 : job kept 52500 = true := by decide +kernel
theorem tested52500 : Done 52500 52501 := one at52500
theorem at52501 : job kept 52501 = true := by decide +kernel
theorem tested52501 : Done 52501 52502 := one at52501
theorem at52502 : batch kept 52502 2 = true := by decide +kernel
theorem tested52502 : Done 52502 52504 := lane at52502
theorem at52504p0 : part 52504 0 = true := by decide +kernel
theorem at52504p1 : part 52504 1 = true := by decide +kernel
theorem at52504p2 : part 52504 2 = true := by decide +kernel
theorem at52504p3 : part 52504 3 = true := by decide +kernel
theorem tested52504 : Done 52504 52505 := one (join at52504p0 at52504p1 at52504p2 at52504p3)
theorem at52505 : job kept 52505 = true := by decide +kernel
theorem tested52505 : Done 52505 52506 := one at52505
theorem at52506 : job kept 52506 = true := by decide +kernel
theorem tested52506 : Done 52506 52507 := one at52506
theorem at52507 : batch kept 52507 2 = true := by decide +kernel
theorem tested52507 : Done 52507 52509 := lane at52507
theorem at52509 : job kept 52509 = true := by decide +kernel
theorem tested52509 : Done 52509 52510 := one at52509
theorem at52510 : job kept 52510 = true := by decide +kernel
theorem tested52510 : Done 52510 52511 := one at52510
theorem at52511 : job kept 52511 = true := by decide +kernel
theorem tested52511 : Done 52511 52512 := one at52511
theorem at52512 : job kept 52512 = true := by decide +kernel
theorem tested52512 : Done 52512 52513 := one at52512
theorem at52513p0 : part 52513 0 = true := by decide +kernel
theorem at52513p1 : part 52513 1 = true := by decide +kernel
theorem at52513p2 : part 52513 2 = true := by decide +kernel
theorem at52513p3 : part 52513 3 = true := by decide +kernel
theorem tested52513 : Done 52513 52514 := one (join at52513p0 at52513p1 at52513p2 at52513p3)
theorem at52514 : batch kept 52514 2 = true := by decide +kernel
theorem tested52514 : Done 52514 52516 := lane at52514
theorem at52516p0 : part 52516 0 = true := by decide +kernel
theorem at52516p1 : part 52516 1 = true := by decide +kernel
theorem at52516p2 : part 52516 2 = true := by decide +kernel
theorem at52516p3 : part 52516 3 = true := by decide +kernel
theorem tested52516 : Done 52516 52517 := one (join at52516p0 at52516p1 at52516p2 at52516p3)
theorem at52517 : batch kept 52517 2 = true := by decide +kernel
theorem tested52517 : Done 52517 52519 := lane at52517
theorem at52519 : job kept 52519 = true := by decide +kernel
theorem tested52519 : Done 52519 52520 := one at52519
theorem at52520 : job kept 52520 = true := by decide +kernel
theorem tested52520 : Done 52520 52521 := one at52520
theorem at52521p0 : part 52521 0 = true := by decide +kernel
theorem at52521p1 : part 52521 1 = true := by decide +kernel
theorem at52521p2 : part 52521 2 = true := by decide +kernel
theorem at52521p3 : part 52521 3 = true := by decide +kernel
theorem tested52521 : Done 52521 52522 := one (join at52521p0 at52521p1 at52521p2 at52521p3)
theorem at52522 : job kept 52522 = true := by decide +kernel
theorem tested52522 : Done 52522 52523 := one at52522
theorem at52523 : job kept 52523 = true := by decide +kernel
theorem tested52523 : Done 52523 52524 := one at52523
theorem at52524 : job kept 52524 = true := by decide +kernel
theorem tested52524 : Done 52524 52525 := one at52524
theorem at52525 : batch kept 52525 2 = true := by decide +kernel
theorem tested52525 : Done 52525 52527 := lane at52525
theorem at52527 : job kept 52527 = true := by decide +kernel
theorem tested52527 : Done 52527 52528 := one at52527
theorem at52528 : job kept 52528 = true := by decide +kernel
theorem tested52528 : Done 52528 52529 := one at52528
theorem at52529 : job kept 52529 = true := by decide +kernel
theorem tested52529 : Done 52529 52530 := one at52529
theorem at52530 : job kept 52530 = true := by decide +kernel
theorem tested52530 : Done 52530 52531 := one at52530
theorem at52531 : job kept 52531 = true := by decide +kernel
theorem tested52531 : Done 52531 52532 := one at52531
theorem at52532 : batch kept 52532 2 = true := by decide +kernel
theorem tested52532 : Done 52532 52534 := lane at52532
theorem at52534p0 : part 52534 0 = true := by decide +kernel
theorem at52534p1 : part 52534 1 = true := by decide +kernel
theorem at52534p2 : part 52534 2 = true := by decide +kernel
theorem at52534p3 : part 52534 3 = true := by decide +kernel
theorem tested52534 : Done 52534 52535 := one (join at52534p0 at52534p1 at52534p2 at52534p3)
theorem at52535 : job kept 52535 = true := by decide +kernel
theorem tested52535 : Done 52535 52536 := one at52535
theorem at52536p0 : part 52536 0 = true := by decide +kernel
theorem at52536p1 : part 52536 1 = true := by decide +kernel
theorem at52536p2 : part 52536 2 = true := by decide +kernel
theorem at52536p3 : part 52536 3 = true := by decide +kernel
theorem tested52536 : Done 52536 52537 := one (join at52536p0 at52536p1 at52536p2 at52536p3)
theorem at52537p0 : part 52537 0 = true := by decide +kernel
theorem at52537p1 : part 52537 1 = true := by decide +kernel
theorem at52537p2 : part 52537 2 = true := by decide +kernel
theorem at52537p3 : part 52537 3 = true := by decide +kernel
theorem tested52537 : Done 52537 52538 := one (join at52537p0 at52537p1 at52537p2 at52537p3)
theorem at52538 : batch kept 52538 2 = true := by decide +kernel
theorem tested52538 : Done 52538 52540 := lane at52538
theorem at52540 : job kept 52540 = true := by decide +kernel
theorem tested52540 : Done 52540 52541 := one at52540
theorem at52541 : batch kept 52541 2 = true := by decide +kernel
theorem tested52541 : Done 52541 52543 := lane at52541
theorem at52543 : job kept 52543 = true := by decide +kernel
theorem tested52543 : Done 52543 52544 := one at52543
theorem at52544 : job kept 52544 = true := by decide +kernel
theorem tested52544 : Done 52544 52545 := one at52544
theorem at52545 : job kept 52545 = true := by decide +kernel
theorem tested52545 : Done 52545 52546 := one at52545
theorem at52546 : job kept 52546 = true := by decide +kernel
theorem tested52546 : Done 52546 52547 := one at52546
theorem at52547 : job kept 52547 = true := by decide +kernel
theorem tested52547 : Done 52547 52548 := one at52547
theorem at52548 : job kept 52548 = true := by decide +kernel
theorem tested52548 : Done 52548 52549 := one at52548
theorem at52549 : job kept 52549 = true := by decide +kernel
theorem tested52549 : Done 52549 52550 := one at52549
theorem at52550 : job kept 52550 = true := by decide +kernel
theorem tested52550 : Done 52550 52551 := one at52550
theorem at52551 : job kept 52551 = true := by decide +kernel
theorem tested52551 : Done 52551 52552 := one at52551
theorem at52552 : job kept 52552 = true := by decide +kernel
theorem tested52552 : Done 52552 52553 := one at52552
theorem at52553 : job kept 52553 = true := by decide +kernel
theorem tested52553 : Done 52553 52554 := one at52553
theorem at52554 : job kept 52554 = true := by decide +kernel
theorem tested52554 : Done 52554 52555 := one at52554
theorem at52555 : job kept 52555 = true := by decide +kernel
theorem tested52555 : Done 52555 52556 := one at52555
theorem at52556 : batch kept 52556 2 = true := by decide +kernel
theorem tested52556 : Done 52556 52558 := lane at52556
theorem at52558 : job kept 52558 = true := by decide +kernel
theorem tested52558 : Done 52558 52559 := one at52558
theorem at52559 : job kept 52559 = true := by decide +kernel
theorem tested52559 : Done 52559 52560 := one at52559
theorem at52560 : job kept 52560 = true := by decide +kernel
theorem tested52560 : Done 52560 52561 := one at52560
theorem at52561p0 : part 52561 0 = true := by decide +kernel
theorem at52561p1 : part 52561 1 = true := by decide +kernel
theorem at52561p2 : part 52561 2 = true := by decide +kernel
theorem at52561p3 : part 52561 3 = true := by decide +kernel
theorem tested52561 : Done 52561 52562 := one (join at52561p0 at52561p1 at52561p2 at52561p3)
theorem at52562 : batch kept 52562 2 = true := by decide +kernel
theorem tested52562 : Done 52562 52564 := lane at52562
theorem at52564p0 : part 52564 0 = true := by decide +kernel
theorem at52564p1 : part 52564 1 = true := by decide +kernel
theorem at52564p2 : part 52564 2 = true := by decide +kernel
theorem at52564p3 : part 52564 3 = true := by decide +kernel
theorem tested52564 : Done 52564 52565 := one (join at52564p0 at52564p1 at52564p2 at52564p3)
theorem at52565 : job kept 52565 = true := by decide +kernel
theorem tested52565 : Done 52565 52566 := one at52565
theorem at52566 : job kept 52566 = true := by decide +kernel
theorem tested52566 : Done 52566 52567 := one at52566
theorem at52567 : batch kept 52567 2 = true := by decide +kernel
theorem tested52567 : Done 52567 52569 := lane at52567
theorem at52569p0 : part 52569 0 = true := by decide +kernel
theorem at52569p1 : part 52569 1 = true := by decide +kernel
theorem at52569p2 : part 52569 2 = true := by decide +kernel
theorem at52569p3 : part 52569 3 = true := by decide +kernel
theorem tested52569 : Done 52569 52570 := one (join at52569p0 at52569p1 at52569p2 at52569p3)
theorem at52570 : job kept 52570 = true := by decide +kernel
theorem tested52570 : Done 52570 52571 := one at52570
theorem at52571 : job kept 52571 = true := by decide +kernel
theorem tested52571 : Done 52571 52572 := one at52571
theorem at52572 : job kept 52572 = true := by decide +kernel
theorem tested52572 : Done 52572 52573 := one at52572
theorem at52573 : batch kept 52573 2 = true := by decide +kernel
theorem tested52573 : Done 52573 52575 := lane at52573
theorem at52575 : job kept 52575 = true := by decide +kernel
theorem tested52575 : Done 52575 52576 := one at52575
theorem at52576p0 : part 52576 0 = true := by decide +kernel
theorem at52576p1 : part 52576 1 = true := by decide +kernel
theorem at52576p2 : part 52576 2 = true := by decide +kernel
theorem at52576p3 : part 52576 3 = true := by decide +kernel
theorem tested52576 : Done 52576 52577 := one (join at52576p0 at52576p1 at52576p2 at52576p3)
theorem at52577 : job kept 52577 = true := by decide +kernel
theorem tested52577 : Done 52577 52578 := one at52577
theorem at52578 : job kept 52578 = true := by decide +kernel
theorem tested52578 : Done 52578 52579 := one at52578
theorem at52579 : job kept 52579 = true := by decide +kernel
theorem tested52579 : Done 52579 52580 := one at52579
theorem at52580 : batch kept 52580 2 = true := by decide +kernel
theorem tested52580 : Done 52580 52582 := lane at52580
theorem at52582 : job kept 52582 = true := by decide +kernel
theorem tested52582 : Done 52582 52583 := one at52582
theorem at52583 : job kept 52583 = true := by decide +kernel
theorem tested52583 : Done 52583 52584 := one at52583
theorem at52584 : job kept 52584 = true := by decide +kernel
theorem tested52584 : Done 52584 52585 := one at52584
theorem at52585p0 : part 52585 0 = true := by decide +kernel
theorem at52585p1 : part 52585 1 = true := by decide +kernel
theorem at52585p2 : part 52585 2 = true := by decide +kernel
theorem at52585p3 : part 52585 3 = true := by decide +kernel
theorem tested52585 : Done 52585 52586 := one (join at52585p0 at52585p1 at52585p2 at52585p3)
theorem at52586 : batch kept 52586 2 = true := by decide +kernel
theorem tested52586 : Done 52586 52588 := lane at52586
theorem at52588 : job kept 52588 = true := by decide +kernel
theorem tested52588 : Done 52588 52589 := one at52588
theorem at52589 : job kept 52589 = true := by decide +kernel
theorem tested52589 : Done 52589 52590 := one at52589
theorem at52590 : job kept 52590 = true := by decide +kernel
theorem tested52590 : Done 52590 52591 := one at52590
theorem at52591 : job kept 52591 = true := by decide +kernel
theorem tested52591 : Done 52591 52592 := one at52591
theorem at52592 : job kept 52592 = true := by decide +kernel
theorem tested52592 : Done 52592 52593 := one at52592
theorem at52593p0 : part 52593 0 = true := by decide +kernel
theorem at52593p1 : part 52593 1 = true := by decide +kernel
theorem at52593p2 : part 52593 2 = true := by decide +kernel
theorem at52593p3 : part 52593 3 = true := by decide +kernel
theorem tested52593 : Done 52593 52594 := one (join at52593p0 at52593p1 at52593p2 at52593p3)
theorem at52594 : job kept 52594 = true := by decide +kernel
theorem tested52594 : Done 52594 52595 := one at52594
theorem at52595 : job kept 52595 = true := by decide +kernel
theorem tested52595 : Done 52595 52596 := one at52595
theorem at52596 : job kept 52596 = true := by decide +kernel
theorem tested52596 : Done 52596 52597 := one at52596
theorem at52597 : batch kept 52597 2 = true := by decide +kernel
theorem tested52597 : Done 52597 52599 := lane at52597
theorem at52599 : job kept 52599 = true := by decide +kernel
theorem tested52599 : Done 52599 52600 := one at52599
theorem at52600p0 : part 52600 0 = true := by decide +kernel
theorem at52600p1 : part 52600 1 = true := by decide +kernel
theorem at52600p2 : part 52600 2 = true := by decide +kernel
theorem at52600p3 : part 52600 3 = true := by decide +kernel
theorem tested52600 : Done 52600 52601 := one (join at52600p0 at52600p1 at52600p2 at52600p3)
theorem at52601 : job kept 52601 = true := by decide +kernel
theorem tested52601 : Done 52601 52602 := one at52601
theorem at52602 : job kept 52602 = true := by decide +kernel
theorem tested52602 : Done 52602 52603 := one at52602
theorem at52603 : job kept 52603 = true := by decide +kernel
theorem tested52603 : Done 52603 52604 := one at52603
theorem at52604 : job kept 52604 = true := by decide +kernel
theorem tested52604 : Done 52604 52605 := one at52604
theorem at52605 : job kept 52605 = true := by decide +kernel
theorem tested52605 : Done 52605 52606 := one at52605
theorem at52606p0 : part 52606 0 = true := by decide +kernel
theorem at52606p1 : part 52606 1 = true := by decide +kernel
theorem at52606p2 : part 52606 2 = true := by decide +kernel
theorem at52606p3 : part 52606 3 = true := by decide +kernel
theorem tested52606 : Done 52606 52607 := one (join at52606p0 at52606p1 at52606p2 at52606p3)
theorem at52607 : batch kept 52607 2 = true := by decide +kernel
theorem tested52607 : Done 52607 52609 := lane at52607
theorem at52609p0 : part 52609 0 = true := by decide +kernel
theorem at52609p1 : part 52609 1 = true := by decide +kernel
theorem at52609p2 : part 52609 2 = true := by decide +kernel
theorem at52609p3 : part 52609 3 = true := by decide +kernel
theorem tested52609 : Done 52609 52610 := one (join at52609p0 at52609p1 at52609p2 at52609p3)
theorem at52610 : job kept 52610 = true := by decide +kernel
theorem tested52610 : Done 52610 52611 := one at52610
theorem at52611 : job kept 52611 = true := by decide +kernel
theorem tested52611 : Done 52611 52612 := one at52611
theorem at52612 : job kept 52612 = true := by decide +kernel
theorem tested52612 : Done 52612 52613 := one at52612
theorem at52613 : job kept 52613 = true := by decide +kernel
theorem tested52613 : Done 52613 52614 := one at52613
theorem at52614 : job kept 52614 = true := by decide +kernel
theorem tested52614 : Done 52614 52615 := one at52614
theorem at52615 : job kept 52615 = true := by decide +kernel
theorem tested52615 : Done 52615 52616 := one at52615
theorem at52616 : job kept 52616 = true := by decide +kernel
theorem tested52616 : Done 52616 52617 := one at52616
theorem at52617 : job kept 52617 = true := by decide +kernel
theorem tested52617 : Done 52617 52618 := one at52617
theorem at52618 : job kept 52618 = true := by decide +kernel
theorem tested52618 : Done 52618 52619 := one at52618
theorem at52619 : job kept 52619 = true := by decide +kernel
theorem tested52619 : Done 52619 52620 := one at52619
theorem at52620p0 : part 52620 0 = true := by decide +kernel
theorem at52620p1 : part 52620 1 = true := by decide +kernel
theorem at52620p2 : part 52620 2 = true := by decide +kernel
theorem at52620p3 : part 52620 3 = true := by decide +kernel
theorem tested52620 : Done 52620 52621 := one (join at52620p0 at52620p1 at52620p2 at52620p3)
theorem at52621 : job kept 52621 = true := by decide +kernel
theorem tested52621 : Done 52621 52622 := one at52621
theorem at52622 : batch kept 52622 2 = true := by decide +kernel
theorem tested52622 : Done 52622 52624 := lane at52622
theorem at52624p0 : part 52624 0 = true := by decide +kernel
theorem at52624p1 : part 52624 1 = true := by decide +kernel
theorem at52624p2 : part 52624 2 = true := by decide +kernel
theorem at52624p3 : part 52624 3 = true := by decide +kernel
theorem tested52624 : Done 52624 52625 := one (join at52624p0 at52624p1 at52624p2 at52624p3)
theorem at52625 : job kept 52625 = true := by decide +kernel
theorem tested52625 : Done 52625 52626 := one at52625
theorem at52626 : job kept 52626 = true := by decide +kernel
theorem tested52626 : Done 52626 52627 := one at52626
theorem at52627 : job kept 52627 = true := by decide +kernel
theorem tested52627 : Done 52627 52628 := one at52627
theorem at52628 : job kept 52628 = true := by decide +kernel
theorem tested52628 : Done 52628 52629 := one at52628
theorem at52629 : job kept 52629 = true := by decide +kernel
theorem tested52629 : Done 52629 52630 := one at52629
theorem at52630 : job kept 52630 = true := by decide +kernel
theorem tested52630 : Done 52630 52631 := one at52630
theorem at52631 : job kept 52631 = true := by decide +kernel
theorem tested52631 : Done 52631 52632 := one at52631
theorem at52632 : job kept 52632 = true := by decide +kernel
theorem tested52632 : Done 52632 52633 := one at52632
theorem at52633 : job kept 52633 = true := by decide +kernel
theorem tested52633 : Done 52633 52634 := one at52633
theorem at52634 : job kept 52634 = true := by decide +kernel
theorem tested52634 : Done 52634 52635 := one at52634
theorem at52635 : job kept 52635 = true := by decide +kernel
theorem tested52635 : Done 52635 52636 := one at52635
theorem at52636p0 : part 52636 0 = true := by decide +kernel
theorem at52636p1 : part 52636 1 = true := by decide +kernel
theorem at52636p2 : part 52636 2 = true := by decide +kernel
theorem at52636p3 : part 52636 3 = true := by decide +kernel
theorem tested52636 : Done 52636 52637 := one (join at52636p0 at52636p1 at52636p2 at52636p3)
theorem at52637 : batch kept 52637 2 = true := by decide +kernel
theorem tested52637 : Done 52637 52639 := lane at52637
theorem at52639 : job kept 52639 = true := by decide +kernel
theorem tested52639 : Done 52639 52640 := one at52639
theorem at52640 : job kept 52640 = true := by decide +kernel
theorem tested52640 : Done 52640 52641 := one at52640
theorem at52641p0 : part 52641 0 = true := by decide +kernel
theorem at52641p1 : part 52641 1 = true := by decide +kernel
theorem at52641p2 : part 52641 2 = true := by decide +kernel
theorem at52641p3 : part 52641 3 = true := by decide +kernel
theorem tested52641 : Done 52641 52642 := one (join at52641p0 at52641p1 at52641p2 at52641p3)
theorem at52642 : job kept 52642 = true := by decide +kernel
theorem tested52642 : Done 52642 52643 := one at52642
theorem at52643 : job kept 52643 = true := by decide +kernel
theorem tested52643 : Done 52643 52644 := one at52643
theorem at52644 : job kept 52644 = true := by decide +kernel
theorem tested52644 : Done 52644 52645 := one at52644
theorem at52645 : job kept 52645 = true := by decide +kernel
theorem tested52645 : Done 52645 52646 := one at52645
theorem at52646 : batch kept 52646 2 = true := by decide +kernel
theorem tested52646 : Done 52646 52648 := lane at52646
theorem at52648p0 : part 52648 0 = true := by decide +kernel
theorem at52648p1 : part 52648 1 = true := by decide +kernel
theorem at52648p2 : part 52648 2 = true := by decide +kernel
theorem at52648p3 : part 52648 3 = true := by decide +kernel
theorem tested52648 : Done 52648 52649 := one (join at52648p0 at52648p1 at52648p2 at52648p3)
theorem at52649 : job kept 52649 = true := by decide +kernel
theorem tested52649 : Done 52649 52650 := one at52649
theorem at52650 : job kept 52650 = true := by decide +kernel
theorem tested52650 : Done 52650 52651 := one at52650
theorem at52651 : job kept 52651 = true := by decide +kernel
theorem tested52651 : Done 52651 52652 := one at52651
theorem at52652 : batch kept 52652 2 = true := by decide +kernel
theorem tested52652 : Done 52652 52654 := lane at52652
theorem at52654 : job kept 52654 = true := by decide +kernel
theorem tested52654 : Done 52654 52655 := one at52654
theorem at52655 : job kept 52655 = true := by decide +kernel
theorem tested52655 : Done 52655 52656 := one at52655
theorem at52656p0 : part 52656 0 = true := by decide +kernel
theorem at52656p1 : part 52656 1 = true := by decide +kernel
theorem at52656p2 : part 52656 2 = true := by decide +kernel
theorem at52656p3 : part 52656 3 = true := by decide +kernel
theorem tested52656 : Done 52656 52657 := one (join at52656p0 at52656p1 at52656p2 at52656p3)
theorem at52657 : job kept 52657 = true := by decide +kernel
theorem tested52657 : Done 52657 52658 := one at52657
theorem at52658 : batch kept 52658 2 = true := by decide +kernel
theorem tested52658 : Done 52658 52660 := lane at52658
theorem at52660p0 : part 52660 0 = true := by decide +kernel
theorem at52660p1 : part 52660 1 = true := by decide +kernel
theorem at52660p2 : part 52660 2 = true := by decide +kernel
theorem at52660p3 : part 52660 3 = true := by decide +kernel
theorem tested52660 : Done 52660 52661 := one (join at52660p0 at52660p1 at52660p2 at52660p3)
theorem at52661 : batch kept 52661 2 = true := by decide +kernel
theorem tested52661 : Done 52661 52663 := lane at52661
theorem at52663 : job kept 52663 = true := by decide +kernel
theorem tested52663 : Done 52663 52664 := one at52663
theorem at52664 : job kept 52664 = true := by decide +kernel
theorem tested52664 : Done 52664 52665 := one at52664
theorem at52665 : job kept 52665 = true := by decide +kernel
theorem tested52665 : Done 52665 52666 := one at52665
theorem at52666 : job kept 52666 = true := by decide +kernel
theorem tested52666 : Done 52666 52667 := one at52666
theorem at52667 : batch kept 52667 2 = true := by decide +kernel
theorem tested52667 : Done 52667 52669 := lane at52667
theorem at52669 : job kept 52669 = true := by decide +kernel
theorem tested52669 : Done 52669 52670 := one at52669
theorem at52670 : batch kept 52670 2 = true := by decide +kernel
theorem tested52670 : Done 52670 52672 := lane at52670
theorem at52672 : job kept 52672 = true := by decide +kernel
theorem tested52672 : Done 52672 52673 := one at52672
theorem at52673 : job kept 52673 = true := by decide +kernel
theorem tested52673 : Done 52673 52674 := one at52673
theorem at52674 : job kept 52674 = true := by decide +kernel
theorem tested52674 : Done 52674 52675 := one at52674
theorem at52675 : job kept 52675 = true := by decide +kernel
theorem tested52675 : Done 52675 52676 := one at52675
theorem at52676 : job kept 52676 = true := by decide +kernel
theorem tested52676 : Done 52676 52677 := one at52676
theorem at52677 : job kept 52677 = true := by decide +kernel
theorem tested52677 : Done 52677 52678 := one at52677
theorem at52678 : job kept 52678 = true := by decide +kernel
theorem tested52678 : Done 52678 52679 := one at52678
theorem at52679 : job kept 52679 = true := by decide +kernel
theorem tested52679 : Done 52679 52680 := one at52679
theorem at52680 : job kept 52680 = true := by decide +kernel
theorem tested52680 : Done 52680 52681 := one at52680
theorem at52681p0 : part 52681 0 = true := by decide +kernel
theorem at52681p1 : part 52681 1 = true := by decide +kernel
theorem at52681p2 : part 52681 2 = true := by decide +kernel
theorem at52681p3 : part 52681 3 = true := by decide +kernel
theorem tested52681 : Done 52681 52682 := one (join at52681p0 at52681p1 at52681p2 at52681p3)
theorem at52682 : batch kept 52682 2 = true := by decide +kernel
theorem tested52682 : Done 52682 52684 := lane at52682
theorem at52684p0 : part 52684 0 = true := by decide +kernel
theorem at52684p1 : part 52684 1 = true := by decide +kernel
theorem at52684p2 : part 52684 2 = true := by decide +kernel
theorem at52684p3 : part 52684 3 = true := by decide +kernel
theorem tested52684 : Done 52684 52685 := one (join at52684p0 at52684p1 at52684p2 at52684p3)
theorem at52685 : job kept 52685 = true := by decide +kernel
theorem tested52685 : Done 52685 52686 := one at52685
theorem at52686 : job kept 52686 = true := by decide +kernel
theorem tested52686 : Done 52686 52687 := one at52686
theorem at52687 : batch kept 52687 2 = true := by decide +kernel
theorem tested52687 : Done 52687 52689 := lane at52687
theorem at52689 : job kept 52689 = true := by decide +kernel
theorem tested52689 : Done 52689 52690 := one at52689
theorem at52690p0 : part 52690 0 = true := by decide +kernel
theorem at52690p1 : part 52690 1 = true := by decide +kernel
theorem at52690p2 : part 52690 2 = true := by decide +kernel
theorem at52690p3 : part 52690 3 = true := by decide +kernel
theorem tested52690 : Done 52690 52691 := one (join at52690p0 at52690p1 at52690p2 at52690p3)
theorem at52691 : job kept 52691 = true := by decide +kernel
theorem tested52691 : Done 52691 52692 := one at52691
theorem at52692 : job kept 52692 = true := by decide +kernel
theorem tested52692 : Done 52692 52693 := one at52692
theorem at52693 : batch kept 52693 2 = true := by decide +kernel
theorem tested52693 : Done 52693 52695 := lane at52693
theorem at52695 : job kept 52695 = true := by decide +kernel
theorem tested52695 : Done 52695 52696 := one at52695
theorem at52696p0 : part 52696 0 = true := by decide +kernel
theorem at52696p1 : part 52696 1 = true := by decide +kernel
theorem at52696p2 : part 52696 2 = true := by decide +kernel
theorem at52696p3 : part 52696 3 = true := by decide +kernel
theorem tested52696 : Done 52696 52697 := one (join at52696p0 at52696p1 at52696p2 at52696p3)
theorem at52697 : job kept 52697 = true := by decide +kernel
theorem tested52697 : Done 52697 52698 := one at52697
theorem at52698 : job kept 52698 = true := by decide +kernel
theorem tested52698 : Done 52698 52699 := one at52698
theorem at52699 : job kept 52699 = true := by decide +kernel
theorem tested52699 : Done 52699 52700 := one at52699
theorem at52700 : batch kept 52700 2 = true := by decide +kernel
theorem tested52700 : Done 52700 52702 := lane at52700
theorem at52702 : job kept 52702 = true := by decide +kernel
theorem tested52702 : Done 52702 52703 := one at52702
theorem at52703 : job kept 52703 = true := by decide +kernel
theorem tested52703 : Done 52703 52704 := one at52703
theorem at52704p0 : part 52704 0 = true := by decide +kernel
theorem at52704p1 : part 52704 1 = true := by decide +kernel
theorem at52704p2 : part 52704 2 = true := by decide +kernel
theorem at52704p3 : part 52704 3 = true := by decide +kernel
theorem tested52704 : Done 52704 52705 := one (join at52704p0 at52704p1 at52704p2 at52704p3)
theorem at52705p0 : part 52705 0 = true := by decide +kernel
theorem at52705p1 : part 52705 1 = true := by decide +kernel
theorem at52705p2 : part 52705 2 = true := by decide +kernel
theorem at52705p3 : part 52705 3 = true := by decide +kernel
theorem tested52705 : Done 52705 52706 := one (join at52705p0 at52705p1 at52705p2 at52705p3)
theorem at52706 : batch kept 52706 2 = true := by decide +kernel
theorem tested52706 : Done 52706 52708 := lane at52706
theorem at52708 : job kept 52708 = true := by decide +kernel
theorem tested52708 : Done 52708 52709 := one at52708
theorem at52709 : job kept 52709 = true := by decide +kernel
theorem tested52709 : Done 52709 52710 := one at52709
theorem at52710 : job kept 52710 = true := by decide +kernel
theorem tested52710 : Done 52710 52711 := one at52710
theorem at52711 : job kept 52711 = true := by decide +kernel
theorem tested52711 : Done 52711 52712 := one at52711
theorem at52712 : job kept 52712 = true := by decide +kernel
theorem tested52712 : Done 52712 52713 := one at52712
theorem at52713 : job kept 52713 = true := by decide +kernel
theorem tested52713 : Done 52713 52714 := one at52713
theorem at52714 : job kept 52714 = true := by decide +kernel
theorem tested52714 : Done 52714 52715 := one at52714
theorem at52715 : job kept 52715 = true := by decide +kernel
theorem tested52715 : Done 52715 52716 := one at52715
theorem at52716p0 : part 52716 0 = true := by decide +kernel
theorem at52716p1 : part 52716 1 = true := by decide +kernel
theorem at52716p2 : part 52716 2 = true := by decide +kernel
theorem at52716p3 : part 52716 3 = true := by decide +kernel
theorem tested52716 : Done 52716 52717 := one (join at52716p0 at52716p1 at52716p2 at52716p3)

theorem page52489 : Done 52489 52717 :=
  (pair (pair (pair (pair (pair (pair (pair tested52489 (pair tested52490 tested52492)) (pair tested52493 (pair tested52494 tested52495))) (pair (pair tested52496 (pair tested52497 tested52498)) (pair tested52499 (pair tested52500 tested52501)))) (pair (pair (pair tested52502 (pair tested52504 tested52505)) (pair tested52506 (pair tested52507 tested52509))) (pair (pair tested52510 (pair tested52511 tested52512)) (pair tested52513 (pair tested52514 tested52516))))) (pair (pair (pair (pair tested52517 (pair tested52519 tested52520)) (pair tested52521 (pair tested52522 tested52523))) (pair (pair tested52524 (pair tested52525 tested52527)) (pair tested52528 (pair tested52529 tested52530)))) (pair (pair (pair tested52531 (pair tested52532 tested52534)) (pair tested52535 (pair tested52536 tested52537))) (pair (pair tested52538 (pair tested52540 tested52541)) (pair (pair tested52543 tested52544) (pair tested52545 tested52546)))))) (pair (pair (pair (pair (pair tested52547 (pair tested52548 tested52549)) (pair tested52550 (pair tested52551 tested52552))) (pair (pair tested52553 (pair tested52554 tested52555)) (pair tested52556 (pair tested52558 tested52559)))) (pair (pair (pair tested52560 (pair tested52561 tested52562)) (pair tested52564 (pair tested52565 tested52566))) (pair (pair tested52567 (pair tested52569 tested52570)) (pair (pair tested52571 tested52572) (pair tested52573 tested52575))))) (pair (pair (pair (pair tested52576 (pair tested52577 tested52578)) (pair tested52579 (pair tested52580 tested52582))) (pair (pair tested52583 (pair tested52584 tested52585)) (pair tested52586 (pair tested52588 tested52589)))) (pair (pair (pair tested52590 (pair tested52591 tested52592)) (pair tested52593 (pair tested52594 tested52595))) (pair (pair tested52596 (pair tested52597 tested52599)) (pair (pair tested52600 tested52601) (pair tested52602 tested52603))))))) (pair (pair (pair (pair (pair (pair tested52604 (pair tested52605 tested52606)) (pair tested52607 (pair tested52609 tested52610))) (pair (pair tested52611 (pair tested52612 tested52613)) (pair tested52614 (pair tested52615 tested52616)))) (pair (pair (pair tested52617 (pair tested52618 tested52619)) (pair tested52620 (pair tested52621 tested52622))) (pair (pair tested52624 (pair tested52625 tested52626)) (pair tested52627 (pair tested52628 tested52629))))) (pair (pair (pair (pair tested52630 (pair tested52631 tested52632)) (pair tested52633 (pair tested52634 tested52635))) (pair (pair tested52636 (pair tested52637 tested52639)) (pair tested52640 (pair tested52641 tested52642)))) (pair (pair (pair tested52643 (pair tested52644 tested52645)) (pair tested52646 (pair tested52648 tested52649))) (pair (pair tested52650 (pair tested52651 tested52652)) (pair (pair tested52654 tested52655) (pair tested52656 tested52657)))))) (pair (pair (pair (pair (pair tested52658 (pair tested52660 tested52661)) (pair tested52663 (pair tested52664 tested52665))) (pair (pair tested52666 (pair tested52667 tested52669)) (pair tested52670 (pair tested52672 tested52673)))) (pair (pair (pair tested52674 (pair tested52675 tested52676)) (pair tested52677 (pair tested52678 tested52679))) (pair (pair tested52680 (pair tested52681 tested52682)) (pair (pair tested52684 tested52685) (pair tested52686 tested52687))))) (pair (pair (pair (pair tested52689 (pair tested52690 tested52691)) (pair tested52692 (pair tested52693 tested52695))) (pair (pair tested52696 (pair tested52697 tested52698)) (pair tested52699 (pair tested52700 tested52702)))) (pair (pair (pair tested52703 (pair tested52704 tested52705)) (pair tested52706 (pair tested52708 tested52709))) (pair (pair tested52710 (pair tested52711 tested52712)) (pair (pair tested52713 tested52714) (pair tested52715 tested52716))))))))

end A366724.Junco
#print axioms A366724.Junco.page52489
