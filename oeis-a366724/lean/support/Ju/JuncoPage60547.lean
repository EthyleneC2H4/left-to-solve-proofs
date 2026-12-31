import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at60547 : batch kept 60547 2 = true := by decide +kernel
theorem tested60547 : Done 60547 60549 := lane at60547
theorem at60549 : job kept 60549 = true := by decide +kernel
theorem tested60549 : Done 60549 60550 := one at60549
theorem at60550 : job kept 60550 = true := by decide +kernel
theorem tested60550 : Done 60550 60551 := one at60550
theorem at60551 : job kept 60551 = true := by decide +kernel
theorem tested60551 : Done 60551 60552 := one at60551
theorem at60552 : job kept 60552 = true := by decide +kernel
theorem tested60552 : Done 60552 60553 := one at60552
theorem at60553 : job kept 60553 = true := by decide +kernel
theorem tested60553 : Done 60553 60554 := one at60553
theorem at60554 : batch kept 60554 2 = true := by decide +kernel
theorem tested60554 : Done 60554 60556 := lane at60554
theorem at60556p0 : part 60556 0 = true := by decide +kernel
theorem at60556p1 : part 60556 1 = true := by decide +kernel
theorem at60556p2 : part 60556 2 = true := by decide +kernel
theorem at60556p3 : part 60556 3 = true := by decide +kernel
theorem tested60556 : Done 60556 60557 := one (join at60556p0 at60556p1 at60556p2 at60556p3)
theorem at60557 : batch kept 60557 2 = true := by decide +kernel
theorem tested60557 : Done 60557 60559 := lane at60557
theorem at60559 : job kept 60559 = true := by decide +kernel
theorem tested60559 : Done 60559 60560 := one at60559
theorem at60560 : job kept 60560 = true := by decide +kernel
theorem tested60560 : Done 60560 60561 := one at60560
theorem at60561 : job kept 60561 = true := by decide +kernel
theorem tested60561 : Done 60561 60562 := one at60561
theorem at60562 : batch kept 60562 2 = true := by decide +kernel
theorem tested60562 : Done 60562 60564 := lane at60562
theorem at60564 : job kept 60564 = true := by decide +kernel
theorem tested60564 : Done 60564 60565 := one at60564
theorem at60565 : job kept 60565 = true := by decide +kernel
theorem tested60565 : Done 60565 60566 := one at60565
theorem at60566 : batch kept 60566 2 = true := by decide +kernel
theorem tested60566 : Done 60566 60568 := lane at60566
theorem at60568 : job kept 60568 = true := by decide +kernel
theorem tested60568 : Done 60568 60569 := one at60568
theorem at60569 : job kept 60569 = true := by decide +kernel
theorem tested60569 : Done 60569 60570 := one at60569
theorem at60570 : job kept 60570 = true := by decide +kernel
theorem tested60570 : Done 60570 60571 := one at60570
theorem at60571 : job kept 60571 = true := by decide +kernel
theorem tested60571 : Done 60571 60572 := one at60571
theorem at60572 : batch kept 60572 2 = true := by decide +kernel
theorem tested60572 : Done 60572 60574 := lane at60572
theorem at60574 : job kept 60574 = true := by decide +kernel
theorem tested60574 : Done 60574 60575 := one at60574
theorem at60575 : job kept 60575 = true := by decide +kernel
theorem tested60575 : Done 60575 60576 := one at60575
theorem at60576 : job kept 60576 = true := by decide +kernel
theorem tested60576 : Done 60576 60577 := one at60576
theorem at60577p0 : part 60577 0 = true := by decide +kernel
theorem at60577p1 : part 60577 1 = true := by decide +kernel
theorem at60577p2 : part 60577 2 = true := by decide +kernel
theorem at60577p3 : part 60577 3 = true := by decide +kernel
theorem tested60577 : Done 60577 60578 := one (join at60577p0 at60577p1 at60577p2 at60577p3)
theorem at60578 : batch kept 60578 2 = true := by decide +kernel
theorem tested60578 : Done 60578 60580 := lane at60578
theorem at60580p0 : part 60580 0 = true := by decide +kernel
theorem at60580p1 : part 60580 1 = true := by decide +kernel
theorem at60580p2 : part 60580 2 = true := by decide +kernel
theorem at60580p3 : part 60580 3 = true := by decide +kernel
theorem tested60580 : Done 60580 60581 := one (join at60580p0 at60580p1 at60580p2 at60580p3)
theorem at60581 : batch kept 60581 3 = true := by decide +kernel
theorem tested60581 : Done 60581 60584 := lane at60581
theorem at60584 : job kept 60584 = true := by decide +kernel
theorem tested60584 : Done 60584 60585 := one at60584
theorem at60585 : job kept 60585 = true := by decide +kernel
theorem tested60585 : Done 60585 60586 := one at60585
theorem at60586p0 : part 60586 0 = true := by decide +kernel
theorem at60586p1 : part 60586 1 = true := by decide +kernel
theorem at60586p2 : part 60586 2 = true := by decide +kernel
theorem at60586p3 : part 60586 3 = true := by decide +kernel
theorem tested60586 : Done 60586 60587 := one (join at60586p0 at60586p1 at60586p2 at60586p3)
theorem at60587 : batch kept 60587 2 = true := by decide +kernel
theorem tested60587 : Done 60587 60589 := lane at60587
theorem at60589 : batch kept 60589 2 = true := by decide +kernel
theorem tested60589 : Done 60589 60591 := lane at60589
theorem at60591 : job kept 60591 = true := by decide +kernel
theorem tested60591 : Done 60591 60592 := one at60591
theorem at60592 : job kept 60592 = true := by decide +kernel
theorem tested60592 : Done 60592 60593 := one at60592
theorem at60593 : job kept 60593 = true := by decide +kernel
theorem tested60593 : Done 60593 60594 := one at60593
theorem at60594 : job kept 60594 = true := by decide +kernel
theorem tested60594 : Done 60594 60595 := one at60594
theorem at60595 : job kept 60595 = true := by decide +kernel
theorem tested60595 : Done 60595 60596 := one at60595
theorem at60596 : batch kept 60596 2 = true := by decide +kernel
theorem tested60596 : Done 60596 60598 := lane at60596
theorem at60598 : job kept 60598 = true := by decide +kernel
theorem tested60598 : Done 60598 60599 := one at60598
theorem at60599 : job kept 60599 = true := by decide +kernel
theorem tested60599 : Done 60599 60600 := one at60599
theorem at60600 : job kept 60600 = true := by decide +kernel
theorem tested60600 : Done 60600 60601 := one at60600
theorem at60601p0 : part 60601 0 = true := by decide +kernel
theorem at60601p1 : part 60601 1 = true := by decide +kernel
theorem at60601p2 : part 60601 2 = true := by decide +kernel
theorem at60601p3 : part 60601 3 = true := by decide +kernel
theorem tested60601 : Done 60601 60602 := one (join at60601p0 at60601p1 at60601p2 at60601p3)
theorem at60602 : batch kept 60602 2 = true := by decide +kernel
theorem tested60602 : Done 60602 60604 := lane at60602
theorem at60604p0 : part 60604 0 = true := by decide +kernel
theorem at60604p1 : part 60604 1 = true := by decide +kernel
theorem at60604p2 : part 60604 2 = true := by decide +kernel
theorem at60604p3 : part 60604 3 = true := by decide +kernel
theorem tested60604 : Done 60604 60605 := one (join at60604p0 at60604p1 at60604p2 at60604p3)
theorem at60605 : batch kept 60605 2 = true := by decide +kernel
theorem tested60605 : Done 60605 60607 := lane at60605
theorem at60607 : batch kept 60607 2 = true := by decide +kernel
theorem tested60607 : Done 60607 60609 := lane at60607
theorem at60609 : job kept 60609 = true := by decide +kernel
theorem tested60609 : Done 60609 60610 := one at60609
theorem at60610 : job kept 60610 = true := by decide +kernel
theorem tested60610 : Done 60610 60611 := one at60610
theorem at60611 : job kept 60611 = true := by decide +kernel
theorem tested60611 : Done 60611 60612 := one at60611
theorem at60612 : job kept 60612 = true := by decide +kernel
theorem tested60612 : Done 60612 60613 := one at60612
theorem at60613 : batch kept 60613 2 = true := by decide +kernel
theorem tested60613 : Done 60613 60615 := lane at60613
theorem at60615 : job kept 60615 = true := by decide +kernel
theorem tested60615 : Done 60615 60616 := one at60615
theorem at60616p0 : part 60616 0 = true := by decide +kernel
theorem at60616p1 : part 60616 1 = true := by decide +kernel
theorem at60616p2 : part 60616 2 = true := by decide +kernel
theorem at60616p3 : part 60616 3 = true := by decide +kernel
theorem tested60616 : Done 60616 60617 := one (join at60616p0 at60616p1 at60616p2 at60616p3)
theorem at60617 : batch kept 60617 2 = true := by decide +kernel
theorem tested60617 : Done 60617 60619 := lane at60617
theorem at60619 : job kept 60619 = true := by decide +kernel
theorem tested60619 : Done 60619 60620 := one at60619
theorem at60620 : job kept 60620 = true := by decide +kernel
theorem tested60620 : Done 60620 60621 := one at60620
theorem at60621 : job kept 60621 = true := by decide +kernel
theorem tested60621 : Done 60621 60622 := one at60621
theorem at60622 : job kept 60622 = true := by decide +kernel
theorem tested60622 : Done 60622 60623 := one at60622
theorem at60623 : job kept 60623 = true := by decide +kernel
theorem tested60623 : Done 60623 60624 := one at60623
theorem at60624 : job kept 60624 = true := by decide +kernel
theorem tested60624 : Done 60624 60625 := one at60624
theorem at60625p0 : part 60625 0 = true := by decide +kernel
theorem at60625p1 : part 60625 1 = true := by decide +kernel
theorem at60625p2 : part 60625 2 = true := by decide +kernel
theorem at60625p3 : part 60625 3 = true := by decide +kernel
theorem tested60625 : Done 60625 60626 := one (join at60625p0 at60625p1 at60625p2 at60625p3)
theorem at60626 : batch kept 60626 2 = true := by decide +kernel
theorem tested60626 : Done 60626 60628 := lane at60626
theorem at60628p0 : part 60628 0 = true := by decide +kernel
theorem at60628p1 : part 60628 1 = true := by decide +kernel
theorem at60628p2 : part 60628 2 = true := by decide +kernel
theorem at60628p3 : part 60628 3 = true := by decide +kernel
theorem tested60628 : Done 60628 60629 := one (join at60628p0 at60628p1 at60628p2 at60628p3)
theorem at60629 : job kept 60629 = true := by decide +kernel
theorem tested60629 : Done 60629 60630 := one at60629
theorem at60630 : job kept 60630 = true := by decide +kernel
theorem tested60630 : Done 60630 60631 := one at60630
theorem at60631 : batch kept 60631 2 = true := by decide +kernel
theorem tested60631 : Done 60631 60633 := lane at60631
theorem at60633 : job kept 60633 = true := by decide +kernel
theorem tested60633 : Done 60633 60634 := one at60633
theorem at60634 : job kept 60634 = true := by decide +kernel
theorem tested60634 : Done 60634 60635 := one at60634
theorem at60635 : job kept 60635 = true := by decide +kernel
theorem tested60635 : Done 60635 60636 := one at60635
theorem at60636 : job kept 60636 = true := by decide +kernel
theorem tested60636 : Done 60636 60637 := one at60636
theorem at60637 : batch kept 60637 2 = true := by decide +kernel
theorem tested60637 : Done 60637 60639 := lane at60637
theorem at60639 : job kept 60639 = true := by decide +kernel
theorem tested60639 : Done 60639 60640 := one at60639
theorem at60640p0 : part 60640 0 = true := by decide +kernel
theorem at60640p1 : part 60640 1 = true := by decide +kernel
theorem at60640p2 : part 60640 2 = true := by decide +kernel
theorem at60640p3 : part 60640 3 = true := by decide +kernel
theorem tested60640 : Done 60640 60641 := one (join at60640p0 at60640p1 at60640p2 at60640p3)
theorem at60641 : job kept 60641 = true := by decide +kernel
theorem tested60641 : Done 60641 60642 := one at60641
theorem at60642 : job kept 60642 = true := by decide +kernel
theorem tested60642 : Done 60642 60643 := one at60642
theorem at60643 : job kept 60643 = true := by decide +kernel
theorem tested60643 : Done 60643 60644 := one at60643
theorem at60644 : batch kept 60644 2 = true := by decide +kernel
theorem tested60644 : Done 60644 60646 := lane at60644
theorem at60646 : job kept 60646 = true := by decide +kernel
theorem tested60646 : Done 60646 60647 := one at60646
theorem at60647 : batch kept 60647 2 = true := by decide +kernel
theorem tested60647 : Done 60647 60649 := lane at60647
theorem at60649p0 : part 60649 0 = true := by decide +kernel
theorem at60649p1 : part 60649 1 = true := by decide +kernel
theorem at60649p2 : part 60649 2 = true := by decide +kernel
theorem at60649p3 : part 60649 3 = true := by decide +kernel
theorem tested60649 : Done 60649 60650 := one (join at60649p0 at60649p1 at60649p2 at60649p3)
theorem at60650 : batch kept 60650 2 = true := by decide +kernel
theorem tested60650 : Done 60650 60652 := lane at60650
theorem at60652 : job kept 60652 = true := by decide +kernel
theorem tested60652 : Done 60652 60653 := one at60652
theorem at60653 : job kept 60653 = true := by decide +kernel
theorem tested60653 : Done 60653 60654 := one at60653
theorem at60654 : job kept 60654 = true := by decide +kernel
theorem tested60654 : Done 60654 60655 := one at60654
theorem at60655 : job kept 60655 = true := by decide +kernel
theorem tested60655 : Done 60655 60656 := one at60655
theorem at60656 : job kept 60656 = true := by decide +kernel
theorem tested60656 : Done 60656 60657 := one at60656
theorem at60657 : job kept 60657 = true := by decide +kernel
theorem tested60657 : Done 60657 60658 := one at60657
theorem at60658 : batch kept 60658 2 = true := by decide +kernel
theorem tested60658 : Done 60658 60660 := lane at60658
theorem at60660 : job kept 60660 = true := by decide +kernel
theorem tested60660 : Done 60660 60661 := one at60660
theorem at60661 : job kept 60661 = true := by decide +kernel
theorem tested60661 : Done 60661 60662 := one at60661
theorem at60662 : batch kept 60662 2 = true := by decide +kernel
theorem tested60662 : Done 60662 60664 := lane at60662
theorem at60664p0 : part 60664 0 = true := by decide +kernel
theorem at60664p1 : part 60664 1 = true := by decide +kernel
theorem at60664p2 : part 60664 2 = true := by decide +kernel
theorem at60664p3 : part 60664 3 = true := by decide +kernel
theorem tested60664 : Done 60664 60665 := one (join at60664p0 at60664p1 at60664p2 at60664p3)
theorem at60665 : job kept 60665 = true := by decide +kernel
theorem tested60665 : Done 60665 60666 := one at60665
theorem at60666 : job kept 60666 = true := by decide +kernel
theorem tested60666 : Done 60666 60667 := one at60666
theorem at60667 : batch kept 60667 2 = true := by decide +kernel
theorem tested60667 : Done 60667 60669 := lane at60667
theorem at60669 : job kept 60669 = true := by decide +kernel
theorem tested60669 : Done 60669 60670 := one at60669
theorem at60670 : job kept 60670 = true := by decide +kernel
theorem tested60670 : Done 60670 60671 := one at60670
theorem at60671 : batch kept 60671 2 = true := by decide +kernel
theorem tested60671 : Done 60671 60673 := lane at60671
theorem at60673 : job kept 60673 = true := by decide +kernel
theorem tested60673 : Done 60673 60674 := one at60673
theorem at60674 : batch kept 60674 2 = true := by decide +kernel
theorem tested60674 : Done 60674 60676 := lane at60674
theorem at60676p0 : part 60676 0 = true := by decide +kernel
theorem at60676p1 : part 60676 1 = true := by decide +kernel
theorem at60676p2 : part 60676 2 = true := by decide +kernel
theorem at60676p3 : part 60676 3 = true := by decide +kernel
theorem tested60676 : Done 60676 60677 := one (join at60676p0 at60676p1 at60676p2 at60676p3)
theorem at60677 : batch kept 60677 2 = true := by decide +kernel
theorem tested60677 : Done 60677 60679 := lane at60677
theorem at60679 : job kept 60679 = true := by decide +kernel
theorem tested60679 : Done 60679 60680 := one at60679
theorem at60680 : job kept 60680 = true := by decide +kernel
theorem tested60680 : Done 60680 60681 := one at60680
theorem at60681 : job kept 60681 = true := by decide +kernel
theorem tested60681 : Done 60681 60682 := one at60681
theorem at60682 : job kept 60682 = true := by decide +kernel
theorem tested60682 : Done 60682 60683 := one at60682
theorem at60683 : job kept 60683 = true := by decide +kernel
theorem tested60683 : Done 60683 60684 := one at60683
theorem at60684p0 : part 60684 0 = true := by decide +kernel
theorem at60684p1 : part 60684 1 = true := by decide +kernel
theorem at60684p2 : part 60684 2 = true := by decide +kernel
theorem at60684p3 : part 60684 3 = true := by decide +kernel
theorem tested60684 : Done 60684 60685 := one (join at60684p0 at60684p1 at60684p2 at60684p3)
theorem at60685 : job kept 60685 = true := by decide +kernel
theorem tested60685 : Done 60685 60686 := one at60685
theorem at60686 : batch kept 60686 2 = true := by decide +kernel
theorem tested60686 : Done 60686 60688 := lane at60686
theorem at60688 : job kept 60688 = true := by decide +kernel
theorem tested60688 : Done 60688 60689 := one at60688
theorem at60689 : job kept 60689 = true := by decide +kernel
theorem tested60689 : Done 60689 60690 := one at60689
theorem at60690 : job kept 60690 = true := by decide +kernel
theorem tested60690 : Done 60690 60691 := one at60690
theorem at60691 : job kept 60691 = true := by decide +kernel
theorem tested60691 : Done 60691 60692 := one at60691
theorem at60692 : batch kept 60692 2 = true := by decide +kernel
theorem tested60692 : Done 60692 60694 := lane at60692
theorem at60694 : job kept 60694 = true := by decide +kernel
theorem tested60694 : Done 60694 60695 := one at60694
theorem at60695 : job kept 60695 = true := by decide +kernel
theorem tested60695 : Done 60695 60696 := one at60695
theorem at60696 : job kept 60696 = true := by decide +kernel
theorem tested60696 : Done 60696 60697 := one at60696
theorem at60697 : job kept 60697 = true := by decide +kernel
theorem tested60697 : Done 60697 60698 := one at60697
theorem at60698 : batch kept 60698 2 = true := by decide +kernel
theorem tested60698 : Done 60698 60700 := lane at60698
theorem at60700 : job kept 60700 = true := by decide +kernel
theorem tested60700 : Done 60700 60701 := one at60700
theorem at60701 : batch kept 60701 2 = true := by decide +kernel
theorem tested60701 : Done 60701 60703 := lane at60701
theorem at60703 : job kept 60703 = true := by decide +kernel
theorem tested60703 : Done 60703 60704 := one at60703
theorem at60704 : job kept 60704 = true := by decide +kernel
theorem tested60704 : Done 60704 60705 := one at60704
theorem at60705p0 : part 60705 0 = true := by decide +kernel
theorem at60705p1 : part 60705 1 = true := by decide +kernel
theorem at60705p2 : part 60705 2 = true := by decide +kernel
theorem at60705p3 : part 60705 3 = true := by decide +kernel
theorem tested60705 : Done 60705 60706 := one (join at60705p0 at60705p1 at60705p2 at60705p3)
theorem at60706p0 : part 60706 0 = true := by decide +kernel
theorem at60706p1 : part 60706 1 = true := by decide +kernel
theorem at60706p2 : part 60706 2 = true := by decide +kernel
theorem at60706p3 : part 60706 3 = true := by decide +kernel
theorem tested60706 : Done 60706 60707 := one (join at60706p0 at60706p1 at60706p2 at60706p3)
theorem at60707 : batch kept 60707 2 = true := by decide +kernel
theorem tested60707 : Done 60707 60709 := lane at60707
theorem at60709 : job kept 60709 = true := by decide +kernel
theorem tested60709 : Done 60709 60710 := one at60709
theorem at60710 : batch kept 60710 2 = true := by decide +kernel
theorem tested60710 : Done 60710 60712 := lane at60710
theorem at60712 : job kept 60712 = true := by decide +kernel
theorem tested60712 : Done 60712 60713 := one at60712
theorem at60713 : job kept 60713 = true := by decide +kernel
theorem tested60713 : Done 60713 60714 := one at60713
theorem at60714 : job kept 60714 = true := by decide +kernel
theorem tested60714 : Done 60714 60715 := one at60714
theorem at60715 : batch kept 60715 2 = true := by decide +kernel
theorem tested60715 : Done 60715 60717 := lane at60715
theorem at60717 : job kept 60717 = true := by decide +kernel
theorem tested60717 : Done 60717 60718 := one at60717
theorem at60718 : job kept 60718 = true := by decide +kernel
theorem tested60718 : Done 60718 60719 := one at60718
theorem at60719 : job kept 60719 = true := by decide +kernel
theorem tested60719 : Done 60719 60720 := one at60719
theorem at60720 : job kept 60720 = true := by decide +kernel
theorem tested60720 : Done 60720 60721 := one at60720
theorem at60721p0 : part 60721 0 = true := by decide +kernel
theorem at60721p1 : part 60721 1 = true := by decide +kernel
theorem at60721p2 : part 60721 2 = true := by decide +kernel
theorem at60721p3 : part 60721 3 = true := by decide +kernel
theorem tested60721 : Done 60721 60722 := one (join at60721p0 at60721p1 at60721p2 at60721p3)
theorem at60722 : batch kept 60722 2 = true := by decide +kernel
theorem tested60722 : Done 60722 60724 := lane at60722
theorem at60724p0 : part 60724 0 = true := by decide +kernel
theorem at60724p1 : part 60724 1 = true := by decide +kernel
theorem at60724p2 : part 60724 2 = true := by decide +kernel
theorem at60724p3 : part 60724 3 = true := by decide +kernel
theorem tested60724 : Done 60724 60725 := one (join at60724p0 at60724p1 at60724p2 at60724p3)
theorem at60725 : job kept 60725 = true := by decide +kernel
theorem tested60725 : Done 60725 60726 := one at60725
theorem at60726 : job kept 60726 = true := by decide +kernel
theorem tested60726 : Done 60726 60727 := one at60726
theorem at60727 : batch kept 60727 2 = true := by decide +kernel
theorem tested60727 : Done 60727 60729 := lane at60727
theorem at60729p0 : part 60729 0 = true := by decide +kernel
theorem at60729p1 : part 60729 1 = true := by decide +kernel
theorem at60729p2 : part 60729 2 = true := by decide +kernel
theorem at60729p3 : part 60729 3 = true := by decide +kernel
theorem tested60729 : Done 60729 60730 := one (join at60729p0 at60729p1 at60729p2 at60729p3)
theorem at60730 : job kept 60730 = true := by decide +kernel
theorem tested60730 : Done 60730 60731 := one at60730
theorem at60731 : batch kept 60731 2 = true := by decide +kernel
theorem tested60731 : Done 60731 60733 := lane at60731
theorem at60733 : job kept 60733 = true := by decide +kernel
theorem tested60733 : Done 60733 60734 := one at60733
theorem at60734 : batch kept 60734 2 = true := by decide +kernel
theorem tested60734 : Done 60734 60736 := lane at60734
theorem at60736p0 : part 60736 0 = true := by decide +kernel
theorem at60736p1 : part 60736 1 = true := by decide +kernel
theorem at60736p2 : part 60736 2 = true := by decide +kernel
theorem at60736p3 : part 60736 3 = true := by decide +kernel
theorem tested60736 : Done 60736 60737 := one (join at60736p0 at60736p1 at60736p2 at60736p3)
theorem at60737 : job kept 60737 = true := by decide +kernel
theorem tested60737 : Done 60737 60738 := one at60737
theorem at60738 : job kept 60738 = true := by decide +kernel
theorem tested60738 : Done 60738 60739 := one at60738
theorem at60739 : job kept 60739 = true := by decide +kernel
theorem tested60739 : Done 60739 60740 := one at60739
theorem at60740 : job kept 60740 = true := by decide +kernel
theorem tested60740 : Done 60740 60741 := one at60740
theorem at60741 : job kept 60741 = true := by decide +kernel
theorem tested60741 : Done 60741 60742 := one at60741
theorem at60742 : batch kept 60742 2 = true := by decide +kernel
theorem tested60742 : Done 60742 60744 := lane at60742
theorem at60744 : job kept 60744 = true := by decide +kernel
theorem tested60744 : Done 60744 60745 := one at60744
theorem at60745p0 : part 60745 0 = true := by decide +kernel
theorem at60745p1 : part 60745 1 = true := by decide +kernel
theorem at60745p2 : part 60745 2 = true := by decide +kernel
theorem at60745p3 : part 60745 3 = true := by decide +kernel
theorem tested60745 : Done 60745 60746 := one (join at60745p0 at60745p1 at60745p2 at60745p3)
theorem at60746 : batch kept 60746 2 = true := by decide +kernel
theorem tested60746 : Done 60746 60748 := lane at60746
theorem at60748 : job kept 60748 = true := by decide +kernel
theorem tested60748 : Done 60748 60749 := one at60748
theorem at60749 : batch kept 60749 2 = true := by decide +kernel
theorem tested60749 : Done 60749 60751 := lane at60749
theorem at60751 : job kept 60751 = true := by decide +kernel
theorem tested60751 : Done 60751 60752 := one at60751
theorem at60752 : job kept 60752 = true := by decide +kernel
theorem tested60752 : Done 60752 60753 := one at60752
theorem at60753 : job kept 60753 = true := by decide +kernel
theorem tested60753 : Done 60753 60754 := one at60753
theorem at60754p0 : part 60754 0 = true := by decide +kernel
theorem at60754p1 : part 60754 1 = true := by decide +kernel
theorem at60754p2 : part 60754 2 = true := by decide +kernel
theorem at60754p3 : part 60754 3 = true := by decide +kernel
theorem tested60754 : Done 60754 60755 := one (join at60754p0 at60754p1 at60754p2 at60754p3)
theorem at60755 : job kept 60755 = true := by decide +kernel
theorem tested60755 : Done 60755 60756 := one at60755
theorem at60756 : job kept 60756 = true := by decide +kernel
theorem tested60756 : Done 60756 60757 := one at60756
theorem at60757 : batch kept 60757 2 = true := by decide +kernel
theorem tested60757 : Done 60757 60759 := lane at60757
theorem at60759 : job kept 60759 = true := by decide +kernel
theorem tested60759 : Done 60759 60760 := one at60759
theorem at60760 : job kept 60760 = true := by decide +kernel
theorem tested60760 : Done 60760 60761 := one at60760
theorem at60761 : job kept 60761 = true := by decide +kernel
theorem tested60761 : Done 60761 60762 := one at60761
theorem at60762 : job kept 60762 = true := by decide +kernel
theorem tested60762 : Done 60762 60763 := one at60762
theorem at60763 : batch kept 60763 2 = true := by decide +kernel
theorem tested60763 : Done 60763 60765 := lane at60763
theorem at60765 : job kept 60765 = true := by decide +kernel
theorem tested60765 : Done 60765 60766 := one at60765
theorem at60766p0 : part 60766 0 = true := by decide +kernel
theorem at60766p1 : part 60766 1 = true := by decide +kernel
theorem at60766p2 : part 60766 2 = true := by decide +kernel
theorem at60766p3 : part 60766 3 = true := by decide +kernel
theorem tested60766 : Done 60766 60767 := one (join at60766p0 at60766p1 at60766p2 at60766p3)
theorem at60767 : job kept 60767 = true := by decide +kernel
theorem tested60767 : Done 60767 60768 := one at60767
theorem at60768 : job kept 60768 = true := by decide +kernel
theorem tested60768 : Done 60768 60769 := one at60768
theorem at60769p0 : part 60769 0 = true := by decide +kernel
theorem at60769p1 : part 60769 1 = true := by decide +kernel
theorem at60769p2 : part 60769 2 = true := by decide +kernel
theorem at60769p3 : part 60769 3 = true := by decide +kernel
theorem tested60769 : Done 60769 60770 := one (join at60769p0 at60769p1 at60769p2 at60769p3)
theorem at60770 : batch kept 60770 2 = true := by decide +kernel
theorem tested60770 : Done 60770 60772 := lane at60770
theorem at60772 : job kept 60772 = true := by decide +kernel
theorem tested60772 : Done 60772 60773 := one at60772
theorem at60773 : job kept 60773 = true := by decide +kernel
theorem tested60773 : Done 60773 60774 := one at60773
theorem at60774 : job kept 60774 = true := by decide +kernel
theorem tested60774 : Done 60774 60775 := one at60774
theorem at60775 : job kept 60775 = true := by decide +kernel
theorem tested60775 : Done 60775 60776 := one at60775
theorem at60776 : job kept 60776 = true := by decide +kernel
theorem tested60776 : Done 60776 60777 := one at60776
theorem at60777 : job kept 60777 = true := by decide +kernel
theorem tested60777 : Done 60777 60778 := one at60777
theorem at60778 : batch kept 60778 2 = true := by decide +kernel
theorem tested60778 : Done 60778 60780 := lane at60778
theorem at60780 : job kept 60780 = true := by decide +kernel
theorem tested60780 : Done 60780 60781 := one at60780
theorem at60781 : job kept 60781 = true := by decide +kernel
theorem tested60781 : Done 60781 60782 := one at60781
theorem at60782 : batch kept 60782 2 = true := by decide +kernel
theorem tested60782 : Done 60782 60784 := lane at60782
theorem at60784p0 : part 60784 0 = true := by decide +kernel
theorem at60784p1 : part 60784 1 = true := by decide +kernel
theorem at60784p2 : part 60784 2 = true := by decide +kernel
theorem at60784p3 : part 60784 3 = true := by decide +kernel
theorem tested60784 : Done 60784 60785 := one (join at60784p0 at60784p1 at60784p2 at60784p3)
theorem at60785 : job kept 60785 = true := by decide +kernel
theorem tested60785 : Done 60785 60786 := one at60785
theorem at60786 : job kept 60786 = true := by decide +kernel
theorem tested60786 : Done 60786 60787 := one at60786
theorem at60787 : batch kept 60787 2 = true := by decide +kernel
theorem tested60787 : Done 60787 60789 := lane at60787
theorem at60789 : job kept 60789 = true := by decide +kernel
theorem tested60789 : Done 60789 60790 := one at60789
theorem at60790 : job kept 60790 = true := by decide +kernel
theorem tested60790 : Done 60790 60791 := one at60790
theorem at60791 : batch kept 60791 2 = true := by decide +kernel
theorem tested60791 : Done 60791 60793 := lane at60791
theorem at60793 : job kept 60793 = true := by decide +kernel
theorem tested60793 : Done 60793 60794 := one at60793
theorem at60794 : batch kept 60794 2 = true := by decide +kernel
theorem tested60794 : Done 60794 60796 := lane at60794
theorem at60796p0 : part 60796 0 = true := by decide +kernel
theorem at60796p1 : part 60796 1 = true := by decide +kernel
theorem at60796p2 : part 60796 2 = true := by decide +kernel
theorem at60796p3 : part 60796 3 = true := by decide +kernel
theorem tested60796 : Done 60796 60797 := one (join at60796p0 at60796p1 at60796p2 at60796p3)
theorem at60797 : batch kept 60797 2 = true := by decide +kernel
theorem tested60797 : Done 60797 60799 := lane at60797
theorem at60799 : job kept 60799 = true := by decide +kernel
theorem tested60799 : Done 60799 60800 := one at60799
theorem at60800 : job kept 60800 = true := by decide +kernel
theorem tested60800 : Done 60800 60801 := one at60800
theorem at60801p0 : part 60801 0 = true := by decide +kernel
theorem at60801p1 : part 60801 1 = true := by decide +kernel
theorem at60801p2 : part 60801 2 = true := by decide +kernel
theorem at60801p3 : part 60801 3 = true := by decide +kernel
theorem tested60801 : Done 60801 60802 := one (join at60801p0 at60801p1 at60801p2 at60801p3)
theorem at60802 : batch kept 60802 2 = true := by decide +kernel
theorem tested60802 : Done 60802 60804 := lane at60802
theorem at60804p0 : part 60804 0 = true := by decide +kernel
theorem at60804p1 : part 60804 1 = true := by decide +kernel
theorem at60804p2 : part 60804 2 = true := by decide +kernel
theorem at60804p3 : part 60804 3 = true := by decide +kernel
theorem tested60804 : Done 60804 60805 := one (join at60804p0 at60804p1 at60804p2 at60804p3)
theorem at60805 : batch kept 60805 2 = true := by decide +kernel
theorem tested60805 : Done 60805 60807 := lane at60805
theorem at60807 : job kept 60807 = true := by decide +kernel
theorem tested60807 : Done 60807 60808 := one at60807
theorem at60808 : job kept 60808 = true := by decide +kernel
theorem tested60808 : Done 60808 60809 := one at60808

theorem page60547 : Done 60547 60809 :=
  (pair (pair (pair (pair (pair (pair (pair tested60547 (pair tested60549 tested60550)) (pair tested60551 (pair tested60552 tested60553))) (pair (pair tested60554 (pair tested60556 tested60557)) (pair (pair tested60559 tested60560) (pair tested60561 tested60562)))) (pair (pair (pair tested60564 (pair tested60565 tested60566)) (pair tested60568 (pair tested60569 tested60570))) (pair (pair tested60571 (pair tested60572 tested60574)) (pair (pair tested60575 tested60576) (pair tested60577 tested60578))))) (pair (pair (pair (pair tested60580 (pair tested60581 tested60584)) (pair tested60585 (pair tested60586 tested60587))) (pair (pair tested60589 (pair tested60591 tested60592)) (pair (pair tested60593 tested60594) (pair tested60595 tested60596)))) (pair (pair (pair tested60598 (pair tested60599 tested60600)) (pair tested60601 (pair tested60602 tested60604))) (pair (pair tested60605 (pair tested60607 tested60609)) (pair (pair tested60610 tested60611) (pair tested60612 tested60613)))))) (pair (pair (pair (pair (pair tested60615 (pair tested60616 tested60617)) (pair tested60619 (pair tested60620 tested60621))) (pair (pair tested60622 (pair tested60623 tested60624)) (pair (pair tested60625 tested60626) (pair tested60628 tested60629)))) (pair (pair (pair tested60630 (pair tested60631 tested60633)) (pair tested60634 (pair tested60635 tested60636))) (pair (pair tested60637 (pair tested60639 tested60640)) (pair (pair tested60641 tested60642) (pair tested60643 tested60644))))) (pair (pair (pair (pair tested60646 (pair tested60647 tested60649)) (pair tested60650 (pair tested60652 tested60653))) (pair (pair tested60654 (pair tested60655 tested60656)) (pair (pair tested60657 tested60658) (pair tested60660 tested60661)))) (pair (pair (pair tested60662 (pair tested60664 tested60665)) (pair tested60666 (pair tested60667 tested60669))) (pair (pair tested60670 (pair tested60671 tested60673)) (pair (pair tested60674 tested60676) (pair tested60677 tested60679))))))) (pair (pair (pair (pair (pair (pair tested60680 (pair tested60681 tested60682)) (pair tested60683 (pair tested60684 tested60685))) (pair (pair tested60686 (pair tested60688 tested60689)) (pair (pair tested60690 tested60691) (pair tested60692 tested60694)))) (pair (pair (pair tested60695 (pair tested60696 tested60697)) (pair tested60698 (pair tested60700 tested60701))) (pair (pair tested60703 (pair tested60704 tested60705)) (pair (pair tested60706 tested60707) (pair tested60709 tested60710))))) (pair (pair (pair (pair tested60712 (pair tested60713 tested60714)) (pair tested60715 (pair tested60717 tested60718))) (pair (pair tested60719 (pair tested60720 tested60721)) (pair (pair tested60722 tested60724) (pair tested60725 tested60726)))) (pair (pair (pair tested60727 (pair tested60729 tested60730)) (pair tested60731 (pair tested60733 tested60734))) (pair (pair tested60736 (pair tested60737 tested60738)) (pair (pair tested60739 tested60740) (pair tested60741 tested60742)))))) (pair (pair (pair (pair (pair tested60744 (pair tested60745 tested60746)) (pair tested60748 (pair tested60749 tested60751))) (pair (pair tested60752 (pair tested60753 tested60754)) (pair (pair tested60755 tested60756) (pair tested60757 tested60759)))) (pair (pair (pair tested60760 (pair tested60761 tested60762)) (pair tested60763 (pair tested60765 tested60766))) (pair (pair tested60767 (pair tested60768 tested60769)) (pair (pair tested60770 tested60772) (pair tested60773 tested60774))))) (pair (pair (pair (pair tested60775 (pair tested60776 tested60777)) (pair tested60778 (pair tested60780 tested60781))) (pair (pair tested60782 (pair tested60784 tested60785)) (pair (pair tested60786 tested60787) (pair tested60789 tested60790)))) (pair (pair (pair tested60791 (pair tested60793 tested60794)) (pair tested60796 (pair tested60797 tested60799))) (pair (pair tested60800 (pair tested60801 tested60802)) (pair (pair tested60804 tested60805) (pair tested60807 tested60808))))))))

end A366724.Junco
#print axioms A366724.Junco.page60547
