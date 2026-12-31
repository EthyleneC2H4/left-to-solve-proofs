import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at20509 : job kept 20509 = true := by decide +kernel
theorem tested20509 : Done 20509 20510 := one at20509
theorem at20510 : job kept 20510 = true := by decide +kernel
theorem tested20510 : Done 20510 20511 := one at20510
theorem at20511 : job kept 20511 = true := by decide +kernel
theorem tested20511 : Done 20511 20512 := one at20511
theorem at20512p0 : part 20512 0 = true := by decide +kernel
theorem at20512p1 : part 20512 1 = true := by decide +kernel
theorem at20512p2 : part 20512 2 = true := by decide +kernel
theorem at20512p3 : part 20512 3 = true := by decide +kernel
theorem tested20512 : Done 20512 20513 := one (join at20512p0 at20512p1 at20512p2 at20512p3)
theorem at20513 : job kept 20513 = true := by decide +kernel
theorem tested20513 : Done 20513 20514 := one at20513
theorem at20514 : job kept 20514 = true := by decide +kernel
theorem tested20514 : Done 20514 20515 := one at20514
theorem at20515 : job kept 20515 = true := by decide +kernel
theorem tested20515 : Done 20515 20516 := one at20515
theorem at20516 : job kept 20516 = true := by decide +kernel
theorem tested20516 : Done 20516 20517 := one at20516
theorem at20517 : job kept 20517 = true := by decide +kernel
theorem tested20517 : Done 20517 20518 := one at20517
theorem at20518 : job kept 20518 = true := by decide +kernel
theorem tested20518 : Done 20518 20519 := one at20518
theorem at20519 : job kept 20519 = true := by decide +kernel
theorem tested20519 : Done 20519 20520 := one at20519
theorem at20520 : job kept 20520 = true := by decide +kernel
theorem tested20520 : Done 20520 20521 := one at20520
theorem at20521p0 : part 20521 0 = true := by decide +kernel
theorem at20521p1 : part 20521 1 = true := by decide +kernel
theorem at20521p2 : part 20521 2 = true := by decide +kernel
theorem at20521p3 : part 20521 3 = true := by decide +kernel
theorem tested20521 : Done 20521 20522 := one (join at20521p0 at20521p1 at20521p2 at20521p3)
theorem at20522 : batch kept 20522 2 = true := by decide +kernel
theorem tested20522 : Done 20522 20524 := lane at20522
theorem at20524p0 : part 20524 0 = true := by decide +kernel
theorem at20524p1 : part 20524 1 = true := by decide +kernel
theorem at20524p2 : part 20524 2 = true := by decide +kernel
theorem at20524p3 : part 20524 3 = true := by decide +kernel
theorem tested20524 : Done 20524 20525 := one (join at20524p0 at20524p1 at20524p2 at20524p3)
theorem at20525 : job kept 20525 = true := by decide +kernel
theorem tested20525 : Done 20525 20526 := one at20525
theorem at20526p0 : part 20526 0 = true := by decide +kernel
theorem at20526p1 : part 20526 1 = true := by decide +kernel
theorem at20526p2 : part 20526 2 = true := by decide +kernel
theorem at20526p3 : part 20526 3 = true := by decide +kernel
theorem tested20526 : Done 20526 20527 := one (join at20526p0 at20526p1 at20526p2 at20526p3)
theorem at20527 : batch kept 20527 2 = true := by decide +kernel
theorem tested20527 : Done 20527 20529 := lane at20527
theorem at20529p0 : part 20529 0 = true := by decide +kernel
theorem at20529p1 : part 20529 1 = true := by decide +kernel
theorem at20529p2 : part 20529 2 = true := by decide +kernel
theorem at20529p3 : part 20529 3 = true := by decide +kernel
theorem tested20529 : Done 20529 20530 := one (join at20529p0 at20529p1 at20529p2 at20529p3)
theorem at20530p0 : part 20530 0 = true := by decide +kernel
theorem at20530p1 : part 20530 1 = true := by decide +kernel
theorem at20530p2 : part 20530 2 = true := by decide +kernel
theorem at20530p3 : part 20530 3 = true := by decide +kernel
theorem tested20530 : Done 20530 20531 := one (join at20530p0 at20530p1 at20530p2 at20530p3)
theorem at20531 : job kept 20531 = true := by decide +kernel
theorem tested20531 : Done 20531 20532 := one at20531
theorem at20532 : job kept 20532 = true := by decide +kernel
theorem tested20532 : Done 20532 20533 := one at20532
theorem at20533 : job kept 20533 = true := by decide +kernel
theorem tested20533 : Done 20533 20534 := one at20533
theorem at20534 : job kept 20534 = true := by decide +kernel
theorem tested20534 : Done 20534 20535 := one at20534
theorem at20535 : job kept 20535 = true := by decide +kernel
theorem tested20535 : Done 20535 20536 := one at20535
theorem at20536p0 : part 20536 0 = true := by decide +kernel
theorem at20536p1 : part 20536 1 = true := by decide +kernel
theorem at20536p2 : part 20536 2 = true := by decide +kernel
theorem at20536p3 : part 20536 3 = true := by decide +kernel
theorem tested20536 : Done 20536 20537 := one (join at20536p0 at20536p1 at20536p2 at20536p3)
theorem at20537 : job kept 20537 = true := by decide +kernel
theorem tested20537 : Done 20537 20538 := one at20537
theorem at20538 : job kept 20538 = true := by decide +kernel
theorem tested20538 : Done 20538 20539 := one at20538
theorem at20539 : job kept 20539 = true := by decide +kernel
theorem tested20539 : Done 20539 20540 := one at20539
theorem at20540 : job kept 20540 = true := by decide +kernel
theorem tested20540 : Done 20540 20541 := one at20540
theorem at20541 : job kept 20541 = true := by decide +kernel
theorem tested20541 : Done 20541 20542 := one at20541
theorem at20542 : job kept 20542 = true := by decide +kernel
theorem tested20542 : Done 20542 20543 := one at20542
theorem at20543 : job kept 20543 = true := by decide +kernel
theorem tested20543 : Done 20543 20544 := one at20543
theorem at20544p0 : part 20544 0 = true := by decide +kernel
theorem at20544p1 : part 20544 1 = true := by decide +kernel
theorem at20544p2 : part 20544 2 = true := by decide +kernel
theorem at20544p3 : part 20544 3 = true := by decide +kernel
theorem tested20544 : Done 20544 20545 := one (join at20544p0 at20544p1 at20544p2 at20544p3)
theorem at20545p0 : part 20545 0 = true := by decide +kernel
theorem at20545p1 : part 20545 1 = true := by decide +kernel
theorem at20545p2 : part 20545 2 = true := by decide +kernel
theorem at20545p3 : part 20545 3 = true := by decide +kernel
theorem tested20545 : Done 20545 20546 := one (join at20545p0 at20545p1 at20545p2 at20545p3)
theorem at20546 : job kept 20546 = true := by decide +kernel
theorem tested20546 : Done 20546 20547 := one at20546
theorem at20547 : job kept 20547 = true := by decide +kernel
theorem tested20547 : Done 20547 20548 := one at20547
theorem at20548p0 : part 20548 0 = true := by decide +kernel
theorem at20548p1 : part 20548 1 = true := by decide +kernel
theorem at20548p2 : part 20548 2 = true := by decide +kernel
theorem at20548p3 : part 20548 3 = true := by decide +kernel
theorem tested20548 : Done 20548 20549 := one (join at20548p0 at20548p1 at20548p2 at20548p3)
theorem at20549 : job kept 20549 = true := by decide +kernel
theorem tested20549 : Done 20549 20550 := one at20549
theorem at20550 : job kept 20550 = true := by decide +kernel
theorem tested20550 : Done 20550 20551 := one at20550
theorem at20551 : job kept 20551 = true := by decide +kernel
theorem tested20551 : Done 20551 20552 := one at20551
theorem at20552 : job kept 20552 = true := by decide +kernel
theorem tested20552 : Done 20552 20553 := one at20552
theorem at20553p0 : part 20553 0 = true := by decide +kernel
theorem at20553p1 : part 20553 1 = true := by decide +kernel
theorem at20553p2 : part 20553 2 = true := by decide +kernel
theorem at20553p3 : part 20553 3 = true := by decide +kernel
theorem tested20553 : Done 20553 20554 := one (join at20553p0 at20553p1 at20553p2 at20553p3)
theorem at20554p0 : part 20554 0 = true := by decide +kernel
theorem at20554p1 : part 20554 1 = true := by decide +kernel
theorem at20554p2 : part 20554 2 = true := by decide +kernel
theorem at20554p3 : part 20554 3 = true := by decide +kernel
theorem tested20554 : Done 20554 20555 := one (join at20554p0 at20554p1 at20554p2 at20554p3)
theorem at20555 : job kept 20555 = true := by decide +kernel
theorem tested20555 : Done 20555 20556 := one at20555
theorem at20556 : job kept 20556 = true := by decide +kernel
theorem tested20556 : Done 20556 20557 := one at20556
theorem at20557 : batch kept 20557 2 = true := by decide +kernel
theorem tested20557 : Done 20557 20559 := lane at20557
theorem at20559 : job kept 20559 = true := by decide +kernel
theorem tested20559 : Done 20559 20560 := one at20559
theorem at20560p0 : part 20560 0 = true := by decide +kernel
theorem at20560p1 : part 20560 1 = true := by decide +kernel
theorem at20560p2 : part 20560 2 = true := by decide +kernel
theorem at20560p3 : part 20560 3 = true := by decide +kernel
theorem tested20560 : Done 20560 20561 := one (join at20560p0 at20560p1 at20560p2 at20560p3)
theorem at20561 : job kept 20561 = true := by decide +kernel
theorem tested20561 : Done 20561 20562 := one at20561
theorem at20562 : job kept 20562 = true := by decide +kernel
theorem tested20562 : Done 20562 20563 := one at20562
theorem at20563 : job kept 20563 = true := by decide +kernel
theorem tested20563 : Done 20563 20564 := one at20563
theorem at20564 : job kept 20564 = true := by decide +kernel
theorem tested20564 : Done 20564 20565 := one at20564
theorem at20565 : job kept 20565 = true := by decide +kernel
theorem tested20565 : Done 20565 20566 := one at20565
theorem at20566p0 : part 20566 0 = true := by decide +kernel
theorem at20566p1 : part 20566 1 = true := by decide +kernel
theorem at20566p2 : part 20566 2 = true := by decide +kernel
theorem at20566p3 : part 20566 3 = true := by decide +kernel
theorem tested20566 : Done 20566 20567 := one (join at20566p0 at20566p1 at20566p2 at20566p3)
theorem at20567 : job kept 20567 = true := by decide +kernel
theorem tested20567 : Done 20567 20568 := one at20567
theorem at20568 : job kept 20568 = true := by decide +kernel
theorem tested20568 : Done 20568 20569 := one at20568
theorem at20569p0 : part 20569 0 = true := by decide +kernel
theorem at20569p1 : part 20569 1 = true := by decide +kernel
theorem at20569p2 : part 20569 2 = true := by decide +kernel
theorem at20569p3 : part 20569 3 = true := by decide +kernel
theorem tested20569 : Done 20569 20570 := one (join at20569p0 at20569p1 at20569p2 at20569p3)
theorem at20570 : job kept 20570 = true := by decide +kernel
theorem tested20570 : Done 20570 20571 := one at20570
theorem at20571 : job kept 20571 = true := by decide +kernel
theorem tested20571 : Done 20571 20572 := one at20571
theorem at20572p0 : part 20572 0 = true := by decide +kernel
theorem at20572p1 : part 20572 1 = true := by decide +kernel
theorem at20572p2 : part 20572 2 = true := by decide +kernel
theorem at20572p3 : part 20572 3 = true := by decide +kernel
theorem tested20572 : Done 20572 20573 := one (join at20572p0 at20572p1 at20572p2 at20572p3)
theorem at20573 : job kept 20573 = true := by decide +kernel
theorem tested20573 : Done 20573 20574 := one at20573
theorem at20574 : job kept 20574 = true := by decide +kernel
theorem tested20574 : Done 20574 20575 := one at20574
theorem at20575 : job kept 20575 = true := by decide +kernel
theorem tested20575 : Done 20575 20576 := one at20575
theorem at20576 : job kept 20576 = true := by decide +kernel
theorem tested20576 : Done 20576 20577 := one at20576
theorem at20577 : job kept 20577 = true := by decide +kernel
theorem tested20577 : Done 20577 20578 := one at20577
theorem at20578 : job kept 20578 = true := by decide +kernel
theorem tested20578 : Done 20578 20579 := one at20578
theorem at20579 : job kept 20579 = true := by decide +kernel
theorem tested20579 : Done 20579 20580 := one at20579
theorem at20580p0 : part 20580 0 = true := by decide +kernel
theorem at20580p1 : part 20580 1 = true := by decide +kernel
theorem at20580p2 : part 20580 2 = true := by decide +kernel
theorem at20580p3 : part 20580 3 = true := by decide +kernel
theorem tested20580 : Done 20580 20581 := one (join at20580p0 at20580p1 at20580p2 at20580p3)
theorem at20581 : job kept 20581 = true := by decide +kernel
theorem tested20581 : Done 20581 20582 := one at20581
theorem at20582 : batch kept 20582 2 = true := by decide +kernel
theorem tested20582 : Done 20582 20584 := lane at20582
theorem at20584p0 : part 20584 0 = true := by decide +kernel
theorem at20584p1 : part 20584 1 = true := by decide +kernel
theorem at20584p2 : part 20584 2 = true := by decide +kernel
theorem at20584p3 : part 20584 3 = true := by decide +kernel
theorem tested20584 : Done 20584 20585 := one (join at20584p0 at20584p1 at20584p2 at20584p3)
theorem at20585 : job kept 20585 = true := by decide +kernel
theorem tested20585 : Done 20585 20586 := one at20585
theorem at20586 : job kept 20586 = true := by decide +kernel
theorem tested20586 : Done 20586 20587 := one at20586
theorem at20587 : job kept 20587 = true := by decide +kernel
theorem tested20587 : Done 20587 20588 := one at20587
theorem at20588 : job kept 20588 = true := by decide +kernel
theorem tested20588 : Done 20588 20589 := one at20588
theorem at20589 : job kept 20589 = true := by decide +kernel
theorem tested20589 : Done 20589 20590 := one at20589
theorem at20590 : job kept 20590 = true := by decide +kernel
theorem tested20590 : Done 20590 20591 := one at20590
theorem at20591 : job kept 20591 = true := by decide +kernel
theorem tested20591 : Done 20591 20592 := one at20591
theorem at20592 : job kept 20592 = true := by decide +kernel
theorem tested20592 : Done 20592 20593 := one at20592
theorem at20593p0 : part 20593 0 = true := by decide +kernel
theorem at20593p1 : part 20593 1 = true := by decide +kernel
theorem at20593p2 : part 20593 2 = true := by decide +kernel
theorem at20593p3 : part 20593 3 = true := by decide +kernel
theorem tested20593 : Done 20593 20594 := one (join at20593p0 at20593p1 at20593p2 at20593p3)
theorem at20594 : job kept 20594 = true := by decide +kernel
theorem tested20594 : Done 20594 20595 := one at20594
theorem at20595 : job kept 20595 = true := by decide +kernel
theorem tested20595 : Done 20595 20596 := one at20595
theorem at20596p0 : part 20596 0 = true := by decide +kernel
theorem at20596p1 : part 20596 1 = true := by decide +kernel
theorem at20596p2 : part 20596 2 = true := by decide +kernel
theorem at20596p3 : part 20596 3 = true := by decide +kernel
theorem tested20596 : Done 20596 20597 := one (join at20596p0 at20596p1 at20596p2 at20596p3)
theorem at20597 : batch kept 20597 2 = true := by decide +kernel
theorem tested20597 : Done 20597 20599 := lane at20597
theorem at20599 : job kept 20599 = true := by decide +kernel
theorem tested20599 : Done 20599 20600 := one at20599
theorem at20600 : job kept 20600 = true := by decide +kernel
theorem tested20600 : Done 20600 20601 := one at20600
theorem at20601p0 : part 20601 0 = true := by decide +kernel
theorem at20601p1 : part 20601 1 = true := by decide +kernel
theorem at20601p2 : part 20601 2 = true := by decide +kernel
theorem at20601p3 : part 20601 3 = true := by decide +kernel
theorem tested20601 : Done 20601 20602 := one (join at20601p0 at20601p1 at20601p2 at20601p3)
theorem at20602 : job kept 20602 = true := by decide +kernel
theorem tested20602 : Done 20602 20603 := one at20602
theorem at20603 : job kept 20603 = true := by decide +kernel
theorem tested20603 : Done 20603 20604 := one at20603
theorem at20604 : job kept 20604 = true := by decide +kernel
theorem tested20604 : Done 20604 20605 := one at20604
theorem at20605 : job kept 20605 = true := by decide +kernel
theorem tested20605 : Done 20605 20606 := one at20605
theorem at20606 : job kept 20606 = true := by decide +kernel
theorem tested20606 : Done 20606 20607 := one at20606
theorem at20607 : job kept 20607 = true := by decide +kernel
theorem tested20607 : Done 20607 20608 := one at20607
theorem at20608 : job kept 20608 = true := by decide +kernel
theorem tested20608 : Done 20608 20609 := one at20608
theorem at20609 : job kept 20609 = true := by decide +kernel
theorem tested20609 : Done 20609 20610 := one at20609
theorem at20610 : job kept 20610 = true := by decide +kernel
theorem tested20610 : Done 20610 20611 := one at20610
theorem at20611 : job kept 20611 = true := by decide +kernel
theorem tested20611 : Done 20611 20612 := one at20611
theorem at20612 : batch kept 20612 2 = true := by decide +kernel
theorem tested20612 : Done 20612 20614 := lane at20612
theorem at20614p0 : part 20614 0 = true := by decide +kernel
theorem at20614p1 : part 20614 1 = true := by decide +kernel
theorem at20614p2 : part 20614 2 = true := by decide +kernel
theorem at20614p3 : part 20614 3 = true := by decide +kernel
theorem tested20614 : Done 20614 20615 := one (join at20614p0 at20614p1 at20614p2 at20614p3)
theorem at20615 : job kept 20615 = true := by decide +kernel
theorem tested20615 : Done 20615 20616 := one at20615
theorem at20616p0 : part 20616 0 = true := by decide +kernel
theorem at20616p1 : part 20616 1 = true := by decide +kernel
theorem at20616p2 : part 20616 2 = true := by decide +kernel
theorem at20616p3 : part 20616 3 = true := by decide +kernel
theorem tested20616 : Done 20616 20617 := one (join at20616p0 at20616p1 at20616p2 at20616p3)
theorem at20617p0 : part 20617 0 = true := by decide +kernel
theorem at20617p1 : part 20617 1 = true := by decide +kernel
theorem at20617p2 : part 20617 2 = true := by decide +kernel
theorem at20617p3 : part 20617 3 = true := by decide +kernel
theorem tested20617 : Done 20617 20618 := one (join at20617p0 at20617p1 at20617p2 at20617p3)
theorem at20618 : batch kept 20618 2 = true := by decide +kernel
theorem tested20618 : Done 20618 20620 := lane at20618
theorem at20620p0 : part 20620 0 = true := by decide +kernel
theorem at20620p1 : part 20620 1 = true := by decide +kernel
theorem at20620p2 : part 20620 2 = true := by decide +kernel
theorem at20620p3 : part 20620 3 = true := by decide +kernel
theorem tested20620 : Done 20620 20621 := one (join at20620p0 at20620p1 at20620p2 at20620p3)
theorem at20621 : batch kept 20621 2 = true := by decide +kernel
theorem tested20621 : Done 20621 20623 := lane at20621
theorem at20623 : job kept 20623 = true := by decide +kernel
theorem tested20623 : Done 20623 20624 := one at20623
theorem at20624 : job kept 20624 = true := by decide +kernel
theorem tested20624 : Done 20624 20625 := one at20624
theorem at20625p0 : part 20625 0 = true := by decide +kernel
theorem at20625p1 : part 20625 1 = true := by decide +kernel
theorem at20625p2 : part 20625 2 = true := by decide +kernel
theorem at20625p3 : part 20625 3 = true := by decide +kernel
theorem tested20625 : Done 20625 20626 := one (join at20625p0 at20625p1 at20625p2 at20625p3)
theorem at20626p0 : part 20626 0 = true := by decide +kernel
theorem at20626p1 : part 20626 1 = true := by decide +kernel
theorem at20626p2 : part 20626 2 = true := by decide +kernel
theorem at20626p3 : part 20626 3 = true := by decide +kernel
theorem tested20626 : Done 20626 20627 := one (join at20626p0 at20626p1 at20626p2 at20626p3)
theorem at20627 : job kept 20627 = true := by decide +kernel
theorem tested20627 : Done 20627 20628 := one at20627
theorem at20628 : job kept 20628 = true := by decide +kernel
theorem tested20628 : Done 20628 20629 := one at20628
theorem at20629 : job kept 20629 = true := by decide +kernel
theorem tested20629 : Done 20629 20630 := one at20629
theorem at20630 : job kept 20630 = true := by decide +kernel
theorem tested20630 : Done 20630 20631 := one at20630
theorem at20631 : job kept 20631 = true := by decide +kernel
theorem tested20631 : Done 20631 20632 := one at20631
theorem at20632 : job kept 20632 = true := by decide +kernel
theorem tested20632 : Done 20632 20633 := one at20632
theorem at20633 : job kept 20633 = true := by decide +kernel
theorem tested20633 : Done 20633 20634 := one at20633
theorem at20634 : job kept 20634 = true := by decide +kernel
theorem tested20634 : Done 20634 20635 := one at20634
theorem at20635 : job kept 20635 = true := by decide +kernel
theorem tested20635 : Done 20635 20636 := one at20635
theorem at20636 : job kept 20636 = true := by decide +kernel
theorem tested20636 : Done 20636 20637 := one at20636
theorem at20637 : job kept 20637 = true := by decide +kernel
theorem tested20637 : Done 20637 20638 := one at20637
theorem at20638 : job kept 20638 = true := by decide +kernel
theorem tested20638 : Done 20638 20639 := one at20638
theorem at20639 : job kept 20639 = true := by decide +kernel
theorem tested20639 : Done 20639 20640 := one at20639
theorem at20640 : job kept 20640 = true := by decide +kernel
theorem tested20640 : Done 20640 20641 := one at20640
theorem at20641p0 : part 20641 0 = true := by decide +kernel
theorem at20641p1 : part 20641 1 = true := by decide +kernel
theorem at20641p2 : part 20641 2 = true := by decide +kernel
theorem at20641p3 : part 20641 3 = true := by decide +kernel
theorem tested20641 : Done 20641 20642 := one (join at20641p0 at20641p1 at20641p2 at20641p3)
theorem at20642 : batch kept 20642 2 = true := by decide +kernel
theorem tested20642 : Done 20642 20644 := lane at20642
theorem at20644p0 : part 20644 0 = true := by decide +kernel
theorem at20644p1 : part 20644 1 = true := by decide +kernel
theorem at20644p2 : part 20644 2 = true := by decide +kernel
theorem at20644p3 : part 20644 3 = true := by decide +kernel
theorem tested20644 : Done 20644 20645 := one (join at20644p0 at20644p1 at20644p2 at20644p3)
theorem at20645 : job kept 20645 = true := by decide +kernel
theorem tested20645 : Done 20645 20646 := one at20645
theorem at20646 : job kept 20646 = true := by decide +kernel
theorem tested20646 : Done 20646 20647 := one at20646
theorem at20647 : batch kept 20647 2 = true := by decide +kernel
theorem tested20647 : Done 20647 20649 := lane at20647
theorem at20649p0 : part 20649 0 = true := by decide +kernel
theorem at20649p1 : part 20649 1 = true := by decide +kernel
theorem at20649p2 : part 20649 2 = true := by decide +kernel
theorem at20649p3 : part 20649 3 = true := by decide +kernel
theorem tested20649 : Done 20649 20650 := one (join at20649p0 at20649p1 at20649p2 at20649p3)
theorem at20650 : job kept 20650 = true := by decide +kernel
theorem tested20650 : Done 20650 20651 := one at20650
theorem at20651 : job kept 20651 = true := by decide +kernel
theorem tested20651 : Done 20651 20652 := one at20651
theorem at20652 : job kept 20652 = true := by decide +kernel
theorem tested20652 : Done 20652 20653 := one at20652
theorem at20653 : job kept 20653 = true := by decide +kernel
theorem tested20653 : Done 20653 20654 := one at20653
theorem at20654 : batch kept 20654 2 = true := by decide +kernel
theorem tested20654 : Done 20654 20656 := lane at20654
theorem at20656p0 : part 20656 0 = true := by decide +kernel
theorem at20656p1 : part 20656 1 = true := by decide +kernel
theorem at20656p2 : part 20656 2 = true := by decide +kernel
theorem at20656p3 : part 20656 3 = true := by decide +kernel
theorem tested20656 : Done 20656 20657 := one (join at20656p0 at20656p1 at20656p2 at20656p3)
theorem at20657 : job kept 20657 = true := by decide +kernel
theorem tested20657 : Done 20657 20658 := one at20657
theorem at20658 : job kept 20658 = true := by decide +kernel
theorem tested20658 : Done 20658 20659 := one at20658
theorem at20659 : job kept 20659 = true := by decide +kernel
theorem tested20659 : Done 20659 20660 := one at20659
theorem at20660 : job kept 20660 = true := by decide +kernel
theorem tested20660 : Done 20660 20661 := one at20660
theorem at20661 : job kept 20661 = true := by decide +kernel
theorem tested20661 : Done 20661 20662 := one at20661
theorem at20662 : job kept 20662 = true := by decide +kernel
theorem tested20662 : Done 20662 20663 := one at20662
theorem at20663 : job kept 20663 = true := by decide +kernel
theorem tested20663 : Done 20663 20664 := one at20663
theorem at20664 : job kept 20664 = true := by decide +kernel
theorem tested20664 : Done 20664 20665 := one at20664
theorem at20665p0 : part 20665 0 = true := by decide +kernel
theorem at20665p1 : part 20665 1 = true := by decide +kernel
theorem at20665p2 : part 20665 2 = true := by decide +kernel
theorem at20665p3 : part 20665 3 = true := by decide +kernel
theorem tested20665 : Done 20665 20666 := one (join at20665p0 at20665p1 at20665p2 at20665p3)
theorem at20666 : batch kept 20666 2 = true := by decide +kernel
theorem tested20666 : Done 20666 20668 := lane at20666
theorem at20668 : job kept 20668 = true := by decide +kernel
theorem tested20668 : Done 20668 20669 := one at20668
theorem at20669 : job kept 20669 = true := by decide +kernel
theorem tested20669 : Done 20669 20670 := one at20669
theorem at20670 : job kept 20670 = true := by decide +kernel
theorem tested20670 : Done 20670 20671 := one at20670
theorem at20671 : job kept 20671 = true := by decide +kernel
theorem tested20671 : Done 20671 20672 := one at20671
theorem at20672 : job kept 20672 = true := by decide +kernel
theorem tested20672 : Done 20672 20673 := one at20672
theorem at20673p0 : part 20673 0 = true := by decide +kernel
theorem at20673p1 : part 20673 1 = true := by decide +kernel
theorem at20673p2 : part 20673 2 = true := by decide +kernel
theorem at20673p3 : part 20673 3 = true := by decide +kernel
theorem tested20673 : Done 20673 20674 := one (join at20673p0 at20673p1 at20673p2 at20673p3)
theorem at20674p0 : part 20674 0 = true := by decide +kernel
theorem at20674p1 : part 20674 1 = true := by decide +kernel
theorem at20674p2 : part 20674 2 = true := by decide +kernel
theorem at20674p3 : part 20674 3 = true := by decide +kernel
theorem tested20674 : Done 20674 20675 := one (join at20674p0 at20674p1 at20674p2 at20674p3)
theorem at20675 : job kept 20675 = true := by decide +kernel
theorem tested20675 : Done 20675 20676 := one at20675
theorem at20676p0 : part 20676 0 = true := by decide +kernel
theorem at20676p1 : part 20676 1 = true := by decide +kernel
theorem at20676p2 : part 20676 2 = true := by decide +kernel
theorem at20676p3 : part 20676 3 = true := by decide +kernel
theorem tested20676 : Done 20676 20677 := one (join at20676p0 at20676p1 at20676p2 at20676p3)
theorem at20677 : job kept 20677 = true := by decide +kernel
theorem tested20677 : Done 20677 20678 := one at20677
theorem at20678 : job kept 20678 = true := by decide +kernel
theorem tested20678 : Done 20678 20679 := one at20678
theorem at20679 : job kept 20679 = true := by decide +kernel
theorem tested20679 : Done 20679 20680 := one at20679

theorem page20509 : Done 20509 20680 :=
  (pair (pair (pair (pair (pair (pair (pair tested20509 tested20510) (pair tested20511 tested20512)) (pair (pair tested20513 tested20514) (pair tested20515 (pair tested20516 tested20517)))) (pair (pair (pair tested20518 tested20519) (pair tested20520 (pair tested20521 tested20522))) (pair (pair tested20524 tested20525) (pair tested20526 (pair tested20527 tested20529))))) (pair (pair (pair (pair tested20530 tested20531) (pair tested20532 (pair tested20533 tested20534))) (pair (pair tested20535 tested20536) (pair tested20537 (pair tested20538 tested20539)))) (pair (pair (pair tested20540 tested20541) (pair tested20542 (pair tested20543 tested20544))) (pair (pair tested20545 tested20546) (pair tested20547 (pair tested20548 tested20549)))))) (pair (pair (pair (pair (pair tested20550 tested20551) (pair tested20552 (pair tested20553 tested20554))) (pair (pair tested20555 tested20556) (pair tested20557 (pair tested20559 tested20560)))) (pair (pair (pair tested20561 tested20562) (pair tested20563 (pair tested20564 tested20565))) (pair (pair tested20566 tested20567) (pair tested20568 (pair tested20569 tested20570))))) (pair (pair (pair (pair tested20571 tested20572) (pair tested20573 (pair tested20574 tested20575))) (pair (pair tested20576 tested20577) (pair tested20578 (pair tested20579 tested20580)))) (pair (pair (pair tested20581 tested20582) (pair tested20584 (pair tested20585 tested20586))) (pair (pair tested20587 tested20588) (pair tested20589 (pair tested20590 tested20591))))))) (pair (pair (pair (pair (pair (pair tested20592 tested20593) (pair tested20594 (pair tested20595 tested20596))) (pair (pair tested20597 tested20599) (pair tested20600 (pair tested20601 tested20602)))) (pair (pair (pair tested20603 tested20604) (pair tested20605 (pair tested20606 tested20607))) (pair (pair tested20608 tested20609) (pair tested20610 (pair tested20611 tested20612))))) (pair (pair (pair (pair tested20614 tested20615) (pair tested20616 (pair tested20617 tested20618))) (pair (pair tested20620 tested20621) (pair tested20623 (pair tested20624 tested20625)))) (pair (pair (pair tested20626 tested20627) (pair tested20628 (pair tested20629 tested20630))) (pair (pair tested20631 tested20632) (pair tested20633 (pair tested20634 tested20635)))))) (pair (pair (pair (pair (pair tested20636 tested20637) (pair tested20638 (pair tested20639 tested20640))) (pair (pair tested20641 tested20642) (pair tested20644 (pair tested20645 tested20646)))) (pair (pair (pair tested20647 tested20649) (pair tested20650 (pair tested20651 tested20652))) (pair (pair tested20653 tested20654) (pair tested20656 (pair tested20657 tested20658))))) (pair (pair (pair (pair tested20659 tested20660) (pair tested20661 (pair tested20662 tested20663))) (pair (pair tested20664 tested20665) (pair tested20666 (pair tested20668 tested20669)))) (pair (pair (pair tested20670 tested20671) (pair tested20672 (pair tested20673 tested20674))) (pair (pair tested20675 tested20676) (pair tested20677 (pair tested20678 tested20679))))))))

end A366724.Junco
#print axioms A366724.Junco.page20509
