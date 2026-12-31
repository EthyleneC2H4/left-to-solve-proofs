import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at4580 : job kept 4580 = true := by decide +kernel
theorem tested4580 : Done 4580 4581 := one at4580
theorem at4581 : job kept 4581 = true := by decide +kernel
theorem tested4581 : Done 4581 4582 := one at4581
theorem at4582 : batch kept 4582 2 = true := by decide +kernel
theorem tested4582 : Done 4582 4584 := lane at4582
theorem at4584p0 : part 4584 0 = true := by decide +kernel
theorem at4584p1 : part 4584 1 = true := by decide +kernel
theorem at4584p2 : part 4584 2 = true := by decide +kernel
theorem at4584p3 : part 4584 3 = true := by decide +kernel
theorem tested4584 : Done 4584 4585 := one (join at4584p0 at4584p1 at4584p2 at4584p3)
theorem at4585p0 : part 4585 0 = true := by decide +kernel
theorem at4585p1 : part 4585 1 = true := by decide +kernel
theorem at4585p2 : part 4585 2 = true := by decide +kernel
theorem at4585p3 : part 4585 3 = true := by decide +kernel
theorem tested4585 : Done 4585 4586 := one (join at4585p0 at4585p1 at4585p2 at4585p3)
theorem at4586 : batch kept 4586 2 = true := by decide +kernel
theorem tested4586 : Done 4586 4588 := lane at4586
theorem at4588 : job kept 4588 = true := by decide +kernel
theorem tested4588 : Done 4588 4589 := one at4588
theorem at4589 : batch kept 4589 2 = true := by decide +kernel
theorem tested4589 : Done 4589 4591 := lane at4589
theorem at4591 : job kept 4591 = true := by decide +kernel
theorem tested4591 : Done 4591 4592 := one at4591
theorem at4592 : job kept 4592 = true := by decide +kernel
theorem tested4592 : Done 4592 4593 := one at4592
theorem at4593 : job kept 4593 = true := by decide +kernel
theorem tested4593 : Done 4593 4594 := one at4593
theorem at4594p0 : part 4594 0 = true := by decide +kernel
theorem at4594p1 : part 4594 1 = true := by decide +kernel
theorem at4594p2 : part 4594 2 = true := by decide +kernel
theorem at4594p3 : part 4594 3 = true := by decide +kernel
theorem tested4594 : Done 4594 4595 := one (join at4594p0 at4594p1 at4594p2 at4594p3)
theorem at4595 : job kept 4595 = true := by decide +kernel
theorem tested4595 : Done 4595 4596 := one at4595
theorem at4596 : job kept 4596 = true := by decide +kernel
theorem tested4596 : Done 4596 4597 := one at4596
theorem at4597 : batch kept 4597 2 = true := by decide +kernel
theorem tested4597 : Done 4597 4599 := lane at4597
theorem at4599 : job kept 4599 = true := by decide +kernel
theorem tested4599 : Done 4599 4600 := one at4599
theorem at4600p0 : part 4600 0 = true := by decide +kernel
theorem at4600p1 : part 4600 1 = true := by decide +kernel
theorem at4600p2 : part 4600 2 = true := by decide +kernel
theorem at4600p3 : part 4600 3 = true := by decide +kernel
theorem tested4600 : Done 4600 4601 := one (join at4600p0 at4600p1 at4600p2 at4600p3)
theorem at4601 : job kept 4601 = true := by decide +kernel
theorem tested4601 : Done 4601 4602 := one at4601
theorem at4602 : batch kept 4602 2 = true := by decide +kernel
theorem tested4602 : Done 4602 4604 := lane at4602
theorem at4604 : job kept 4604 = true := by decide +kernel
theorem tested4604 : Done 4604 4605 := one at4604
theorem at4605 : job kept 4605 = true := by decide +kernel
theorem tested4605 : Done 4605 4606 := one at4605
theorem at4606 : job kept 4606 = true := by decide +kernel
theorem tested4606 : Done 4606 4607 := one at4606
theorem at4607 : job kept 4607 = true := by decide +kernel
theorem tested4607 : Done 4607 4608 := one at4607
theorem at4608 : job kept 4608 = true := by decide +kernel
theorem tested4608 : Done 4608 4609 := one at4608
theorem at4609p0 : part 4609 0 = true := by decide +kernel
theorem at4609p1 : part 4609 1 = true := by decide +kernel
theorem at4609p2 : part 4609 2 = true := by decide +kernel
theorem at4609p3 : part 4609 3 = true := by decide +kernel
theorem tested4609 : Done 4609 4610 := one (join at4609p0 at4609p1 at4609p2 at4609p3)
theorem at4610 : batch kept 4610 2 = true := by decide +kernel
theorem tested4610 : Done 4610 4612 := lane at4610
theorem at4612p0 : part 4612 0 = true := by decide +kernel
theorem at4612p1 : part 4612 1 = true := by decide +kernel
theorem at4612p2 : part 4612 2 = true := by decide +kernel
theorem at4612p3 : part 4612 3 = true := by decide +kernel
theorem tested4612 : Done 4612 4613 := one (join at4612p0 at4612p1 at4612p2 at4612p3)
theorem at4613 : job kept 4613 = true := by decide +kernel
theorem tested4613 : Done 4613 4614 := one at4613
theorem at4614 : job kept 4614 = true := by decide +kernel
theorem tested4614 : Done 4614 4615 := one at4614
theorem at4615 : job kept 4615 = true := by decide +kernel
theorem tested4615 : Done 4615 4616 := one at4615
theorem at4616 : job kept 4616 = true := by decide +kernel
theorem tested4616 : Done 4616 4617 := one at4616
theorem at4617 : job kept 4617 = true := by decide +kernel
theorem tested4617 : Done 4617 4618 := one at4617
theorem at4618 : job kept 4618 = true := by decide +kernel
theorem tested4618 : Done 4618 4619 := one at4618
theorem at4619 : job kept 4619 = true := by decide +kernel
theorem tested4619 : Done 4619 4620 := one at4619
theorem at4620 : job kept 4620 = true := by decide +kernel
theorem tested4620 : Done 4620 4621 := one at4620
theorem at4621 : job kept 4621 = true := by decide +kernel
theorem tested4621 : Done 4621 4622 := one at4621
theorem at4622 : batch kept 4622 2 = true := by decide +kernel
theorem tested4622 : Done 4622 4624 := lane at4622
theorem at4624p0 : part 4624 0 = true := by decide +kernel
theorem at4624p1 : part 4624 1 = true := by decide +kernel
theorem at4624p2 : part 4624 2 = true := by decide +kernel
theorem at4624p3 : part 4624 3 = true := by decide +kernel
theorem tested4624 : Done 4624 4625 := one (join at4624p0 at4624p1 at4624p2 at4624p3)
theorem at4625 : job kept 4625 = true := by decide +kernel
theorem tested4625 : Done 4625 4626 := one at4625
theorem at4626 : job kept 4626 = true := by decide +kernel
theorem tested4626 : Done 4626 4627 := one at4626
theorem at4627 : batch kept 4627 2 = true := by decide +kernel
theorem tested4627 : Done 4627 4629 := lane at4627
theorem at4629 : job kept 4629 = true := by decide +kernel
theorem tested4629 : Done 4629 4630 := one at4629
theorem at4630 : job kept 4630 = true := by decide +kernel
theorem tested4630 : Done 4630 4631 := one at4630
theorem at4631 : batch kept 4631 2 = true := by decide +kernel
theorem tested4631 : Done 4631 4633 := lane at4631
theorem at4633p0 : part 4633 0 = true := by decide +kernel
theorem at4633p1 : part 4633 1 = true := by decide +kernel
theorem at4633p2 : part 4633 2 = true := by decide +kernel
theorem at4633p3 : part 4633 3 = true := by decide +kernel
theorem tested4633 : Done 4633 4634 := one (join at4633p0 at4633p1 at4633p2 at4633p3)
theorem at4634 : batch kept 4634 2 = true := by decide +kernel
theorem tested4634 : Done 4634 4636 := lane at4634
theorem at4636p0 : part 4636 0 = true := by decide +kernel
theorem at4636p1 : part 4636 1 = true := by decide +kernel
theorem at4636p2 : part 4636 2 = true := by decide +kernel
theorem at4636p3 : part 4636 3 = true := by decide +kernel
theorem tested4636 : Done 4636 4637 := one (join at4636p0 at4636p1 at4636p2 at4636p3)
theorem at4637 : batch kept 4637 2 = true := by decide +kernel
theorem tested4637 : Done 4637 4639 := lane at4637
theorem at4639 : job kept 4639 = true := by decide +kernel
theorem tested4639 : Done 4639 4640 := one at4639
theorem at4640 : job kept 4640 = true := by decide +kernel
theorem tested4640 : Done 4640 4641 := one at4640
theorem at4641p0 : part 4641 0 = true := by decide +kernel
theorem at4641p1 : part 4641 1 = true := by decide +kernel
theorem at4641p2 : part 4641 2 = true := by decide +kernel
theorem at4641p3 : part 4641 3 = true := by decide +kernel
theorem tested4641 : Done 4641 4642 := one (join at4641p0 at4641p1 at4641p2 at4641p3)
theorem at4642 : job kept 4642 = true := by decide +kernel
theorem tested4642 : Done 4642 4643 := one at4642
theorem at4643 : job kept 4643 = true := by decide +kernel
theorem tested4643 : Done 4643 4644 := one at4643
theorem at4644 : job kept 4644 = true := by decide +kernel
theorem tested4644 : Done 4644 4645 := one at4644
theorem at4645 : batch kept 4645 2 = true := by decide +kernel
theorem tested4645 : Done 4645 4647 := lane at4645
theorem at4647 : job kept 4647 = true := by decide +kernel
theorem tested4647 : Done 4647 4648 := one at4647
theorem at4648 : job kept 4648 = true := by decide +kernel
theorem tested4648 : Done 4648 4649 := one at4648
theorem at4649 : job kept 4649 = true := by decide +kernel
theorem tested4649 : Done 4649 4650 := one at4649
theorem at4650 : job kept 4650 = true := by decide +kernel
theorem tested4650 : Done 4650 4651 := one at4650
theorem at4651 : job kept 4651 = true := by decide +kernel
theorem tested4651 : Done 4651 4652 := one at4651
theorem at4652 : batch kept 4652 2 = true := by decide +kernel
theorem tested4652 : Done 4652 4654 := lane at4652
theorem at4654p0 : part 4654 0 = true := by decide +kernel
theorem at4654p1 : part 4654 1 = true := by decide +kernel
theorem at4654p2 : part 4654 2 = true := by decide +kernel
theorem at4654p3 : part 4654 3 = true := by decide +kernel
theorem tested4654 : Done 4654 4655 := one (join at4654p0 at4654p1 at4654p2 at4654p3)
theorem at4655 : job kept 4655 = true := by decide +kernel
theorem tested4655 : Done 4655 4656 := one at4655
theorem at4656p0 : part 4656 0 = true := by decide +kernel
theorem at4656p1 : part 4656 1 = true := by decide +kernel
theorem at4656p2 : part 4656 2 = true := by decide +kernel
theorem at4656p3 : part 4656 3 = true := by decide +kernel
theorem tested4656 : Done 4656 4657 := one (join at4656p0 at4656p1 at4656p2 at4656p3)
theorem at4657p0 : part 4657 0 = true := by decide +kernel
theorem at4657p1 : part 4657 1 = true := by decide +kernel
theorem at4657p2 : part 4657 2 = true := by decide +kernel
theorem at4657p3 : part 4657 3 = true := by decide +kernel
theorem tested4657 : Done 4657 4658 := one (join at4657p0 at4657p1 at4657p2 at4657p3)
theorem at4658 : batch kept 4658 2 = true := by decide +kernel
theorem tested4658 : Done 4658 4660 := lane at4658
theorem at4660p0 : part 4660 0 = true := by decide +kernel
theorem at4660p1 : part 4660 1 = true := by decide +kernel
theorem at4660p2 : part 4660 2 = true := by decide +kernel
theorem at4660p3 : part 4660 3 = true := by decide +kernel
theorem tested4660 : Done 4660 4661 := one (join at4660p0 at4660p1 at4660p2 at4660p3)
theorem at4661 : batch kept 4661 2 = true := by decide +kernel
theorem tested4661 : Done 4661 4663 := lane at4661
theorem at4663 : job kept 4663 = true := by decide +kernel
theorem tested4663 : Done 4663 4664 := one at4663
theorem at4664 : job kept 4664 = true := by decide +kernel
theorem tested4664 : Done 4664 4665 := one at4664
theorem at4665 : job kept 4665 = true := by decide +kernel
theorem tested4665 : Done 4665 4666 := one at4665
theorem at4666 : job kept 4666 = true := by decide +kernel
theorem tested4666 : Done 4666 4667 := one at4666
theorem at4667 : job kept 4667 = true := by decide +kernel
theorem tested4667 : Done 4667 4668 := one at4667
theorem at4668 : job kept 4668 = true := by decide +kernel
theorem tested4668 : Done 4668 4669 := one at4668
theorem at4669 : job kept 4669 = true := by decide +kernel
theorem tested4669 : Done 4669 4670 := one at4669
theorem at4670 : job kept 4670 = true := by decide +kernel
theorem tested4670 : Done 4670 4671 := one at4670
theorem at4671 : job kept 4671 = true := by decide +kernel
theorem tested4671 : Done 4671 4672 := one at4671
theorem at4672 : job kept 4672 = true := by decide +kernel
theorem tested4672 : Done 4672 4673 := one at4672
theorem at4673 : job kept 4673 = true := by decide +kernel
theorem tested4673 : Done 4673 4674 := one at4673
theorem at4674 : job kept 4674 = true := by decide +kernel
theorem tested4674 : Done 4674 4675 := one at4674
theorem at4675 : job kept 4675 = true := by decide +kernel
theorem tested4675 : Done 4675 4676 := one at4675
theorem at4676 : batch kept 4676 2 = true := by decide +kernel
theorem tested4676 : Done 4676 4678 := lane at4676
theorem at4678 : job kept 4678 = true := by decide +kernel
theorem tested4678 : Done 4678 4679 := one at4678
theorem at4679 : job kept 4679 = true := by decide +kernel
theorem tested4679 : Done 4679 4680 := one at4679
theorem at4680 : job kept 4680 = true := by decide +kernel
theorem tested4680 : Done 4680 4681 := one at4680
theorem at4681p0 : part 4681 0 = true := by decide +kernel
theorem at4681p1 : part 4681 1 = true := by decide +kernel
theorem at4681p2 : part 4681 2 = true := by decide +kernel
theorem at4681p3 : part 4681 3 = true := by decide +kernel
theorem tested4681 : Done 4681 4682 := one (join at4681p0 at4681p1 at4681p2 at4681p3)
theorem at4682 : batch kept 4682 2 = true := by decide +kernel
theorem tested4682 : Done 4682 4684 := lane at4682
theorem at4684p0 : part 4684 0 = true := by decide +kernel
theorem at4684p1 : part 4684 1 = true := by decide +kernel
theorem at4684p2 : part 4684 2 = true := by decide +kernel
theorem at4684p3 : part 4684 3 = true := by decide +kernel
theorem tested4684 : Done 4684 4685 := one (join at4684p0 at4684p1 at4684p2 at4684p3)
theorem at4685 : job kept 4685 = true := by decide +kernel
theorem tested4685 : Done 4685 4686 := one at4685
theorem at4686 : job kept 4686 = true := by decide +kernel
theorem tested4686 : Done 4686 4687 := one at4686
theorem at4687 : batch kept 4687 2 = true := by decide +kernel
theorem tested4687 : Done 4687 4689 := lane at4687
theorem at4689p0 : part 4689 0 = true := by decide +kernel
theorem at4689p1 : part 4689 1 = true := by decide +kernel
theorem at4689p2 : part 4689 2 = true := by decide +kernel
theorem at4689p3 : part 4689 3 = true := by decide +kernel
theorem tested4689 : Done 4689 4690 := one (join at4689p0 at4689p1 at4689p2 at4689p3)
theorem at4690 : job kept 4690 = true := by decide +kernel
theorem tested4690 : Done 4690 4691 := one at4690
theorem at4691 : job kept 4691 = true := by decide +kernel
theorem tested4691 : Done 4691 4692 := one at4691
theorem at4692 : job kept 4692 = true := by decide +kernel
theorem tested4692 : Done 4692 4693 := one at4692
theorem at4693 : batch kept 4693 2 = true := by decide +kernel
theorem tested4693 : Done 4693 4695 := lane at4693
theorem at4695 : job kept 4695 = true := by decide +kernel
theorem tested4695 : Done 4695 4696 := one at4695
theorem at4696p0 : part 4696 0 = true := by decide +kernel
theorem at4696p1 : part 4696 1 = true := by decide +kernel
theorem at4696p2 : part 4696 2 = true := by decide +kernel
theorem at4696p3 : part 4696 3 = true := by decide +kernel
theorem tested4696 : Done 4696 4697 := one (join at4696p0 at4696p1 at4696p2 at4696p3)
theorem at4697 : job kept 4697 = true := by decide +kernel
theorem tested4697 : Done 4697 4698 := one at4697
theorem at4698 : job kept 4698 = true := by decide +kernel
theorem tested4698 : Done 4698 4699 := one at4698
theorem at4699 : job kept 4699 = true := by decide +kernel
theorem tested4699 : Done 4699 4700 := one at4699
theorem at4700 : batch kept 4700 2 = true := by decide +kernel
theorem tested4700 : Done 4700 4702 := lane at4700
theorem at4702 : batch kept 4702 2 = true := by decide +kernel
theorem tested4702 : Done 4702 4704 := lane at4702
theorem at4704 : job kept 4704 = true := by decide +kernel
theorem tested4704 : Done 4704 4705 := one at4704
theorem at4705p0 : part 4705 0 = true := by decide +kernel
theorem at4705p1 : part 4705 1 = true := by decide +kernel
theorem at4705p2 : part 4705 2 = true := by decide +kernel
theorem at4705p3 : part 4705 3 = true := by decide +kernel
theorem tested4705 : Done 4705 4706 := one (join at4705p0 at4705p1 at4705p2 at4705p3)
theorem at4706 : batch kept 4706 2 = true := by decide +kernel
theorem tested4706 : Done 4706 4708 := lane at4706
theorem at4708 : job kept 4708 = true := by decide +kernel
theorem tested4708 : Done 4708 4709 := one at4708
theorem at4709 : job kept 4709 = true := by decide +kernel
theorem tested4709 : Done 4709 4710 := one at4709
theorem at4710 : job kept 4710 = true := by decide +kernel
theorem tested4710 : Done 4710 4711 := one at4710
theorem at4711 : job kept 4711 = true := by decide +kernel
theorem tested4711 : Done 4711 4712 := one at4711
theorem at4712 : job kept 4712 = true := by decide +kernel
theorem tested4712 : Done 4712 4713 := one at4712
theorem at4713 : job kept 4713 = true := by decide +kernel
theorem tested4713 : Done 4713 4714 := one at4713
theorem at4714 : job kept 4714 = true := by decide +kernel
theorem tested4714 : Done 4714 4715 := one at4714
theorem at4715 : job kept 4715 = true := by decide +kernel
theorem tested4715 : Done 4715 4716 := one at4715
theorem at4716 : job kept 4716 = true := by decide +kernel
theorem tested4716 : Done 4716 4717 := one at4716
theorem at4717 : batch kept 4717 2 = true := by decide +kernel
theorem tested4717 : Done 4717 4719 := lane at4717
theorem at4719 : job kept 4719 = true := by decide +kernel
theorem tested4719 : Done 4719 4720 := one at4719
theorem at4720p0 : part 4720 0 = true := by decide +kernel
theorem at4720p1 : part 4720 1 = true := by decide +kernel
theorem at4720p2 : part 4720 2 = true := by decide +kernel
theorem at4720p3 : part 4720 3 = true := by decide +kernel
theorem tested4720 : Done 4720 4721 := one (join at4720p0 at4720p1 at4720p2 at4720p3)
theorem at4721 : job kept 4721 = true := by decide +kernel
theorem tested4721 : Done 4721 4722 := one at4721
theorem at4722 : batch kept 4722 2 = true := by decide +kernel
theorem tested4722 : Done 4722 4724 := lane at4722
theorem at4724 : job kept 4724 = true := by decide +kernel
theorem tested4724 : Done 4724 4725 := one at4724
theorem at4725 : job kept 4725 = true := by decide +kernel
theorem tested4725 : Done 4725 4726 := one at4725
theorem at4726p0 : part 4726 0 = true := by decide +kernel
theorem at4726p1 : part 4726 1 = true := by decide +kernel
theorem at4726p2 : part 4726 2 = true := by decide +kernel
theorem at4726p3 : part 4726 3 = true := by decide +kernel
theorem tested4726 : Done 4726 4727 := one (join at4726p0 at4726p1 at4726p2 at4726p3)
theorem at4727 : batch kept 4727 2 = true := by decide +kernel
theorem tested4727 : Done 4727 4729 := lane at4727
theorem at4729p0 : part 4729 0 = true := by decide +kernel
theorem at4729p1 : part 4729 1 = true := by decide +kernel
theorem at4729p2 : part 4729 2 = true := by decide +kernel
theorem at4729p3 : part 4729 3 = true := by decide +kernel
theorem tested4729 : Done 4729 4730 := one (join at4729p0 at4729p1 at4729p2 at4729p3)
theorem at4730 : job kept 4730 = true := by decide +kernel
theorem tested4730 : Done 4730 4731 := one at4730
theorem at4731 : job kept 4731 = true := by decide +kernel
theorem tested4731 : Done 4731 4732 := one at4731
theorem at4732 : job kept 4732 = true := by decide +kernel
theorem tested4732 : Done 4732 4733 := one at4732
theorem at4733 : job kept 4733 = true := by decide +kernel
theorem tested4733 : Done 4733 4734 := one at4733
theorem at4734 : job kept 4734 = true := by decide +kernel
theorem tested4734 : Done 4734 4735 := one at4734
theorem at4735 : job kept 4735 = true := by decide +kernel
theorem tested4735 : Done 4735 4736 := one at4735
theorem at4736 : job kept 4736 = true := by decide +kernel
theorem tested4736 : Done 4736 4737 := one at4736
theorem at4737 : job kept 4737 = true := by decide +kernel
theorem tested4737 : Done 4737 4738 := one at4737
theorem at4738 : job kept 4738 = true := by decide +kernel
theorem tested4738 : Done 4738 4739 := one at4738
theorem at4739 : job kept 4739 = true := by decide +kernel
theorem tested4739 : Done 4739 4740 := one at4739
theorem at4740p0 : part 4740 0 = true := by decide +kernel
theorem at4740p1 : part 4740 1 = true := by decide +kernel
theorem at4740p2 : part 4740 2 = true := by decide +kernel
theorem at4740p3 : part 4740 3 = true := by decide +kernel
theorem tested4740 : Done 4740 4741 := one (join at4740p0 at4740p1 at4740p2 at4740p3)
theorem at4741 : job kept 4741 = true := by decide +kernel
theorem tested4741 : Done 4741 4742 := one at4741
theorem at4742 : batch kept 4742 2 = true := by decide +kernel
theorem tested4742 : Done 4742 4744 := lane at4742
theorem at4744p0 : part 4744 0 = true := by decide +kernel
theorem at4744p1 : part 4744 1 = true := by decide +kernel
theorem at4744p2 : part 4744 2 = true := by decide +kernel
theorem at4744p3 : part 4744 3 = true := by decide +kernel
theorem tested4744 : Done 4744 4745 := one (join at4744p0 at4744p1 at4744p2 at4744p3)
theorem at4745 : job kept 4745 = true := by decide +kernel
theorem tested4745 : Done 4745 4746 := one at4745
theorem at4746 : job kept 4746 = true := by decide +kernel
theorem tested4746 : Done 4746 4747 := one at4746
theorem at4747 : job kept 4747 = true := by decide +kernel
theorem tested4747 : Done 4747 4748 := one at4747
theorem at4748 : batch kept 4748 2 = true := by decide +kernel
theorem tested4748 : Done 4748 4750 := lane at4748
theorem at4750 : job kept 4750 = true := by decide +kernel
theorem tested4750 : Done 4750 4751 := one at4750
theorem at4751 : job kept 4751 = true := by decide +kernel
theorem tested4751 : Done 4751 4752 := one at4751
theorem at4752 : job kept 4752 = true := by decide +kernel
theorem tested4752 : Done 4752 4753 := one at4752
theorem at4753 : job kept 4753 = true := by decide +kernel
theorem tested4753 : Done 4753 4754 := one at4753
theorem at4754 : job kept 4754 = true := by decide +kernel
theorem tested4754 : Done 4754 4755 := one at4754
theorem at4755 : job kept 4755 = true := by decide +kernel
theorem tested4755 : Done 4755 4756 := one at4755
theorem at4756p0 : part 4756 0 = true := by decide +kernel
theorem at4756p1 : part 4756 1 = true := by decide +kernel
theorem at4756p2 : part 4756 2 = true := by decide +kernel
theorem at4756p3 : part 4756 3 = true := by decide +kernel
theorem tested4756 : Done 4756 4757 := one (join at4756p0 at4756p1 at4756p2 at4756p3)
theorem at4757 : batch kept 4757 2 = true := by decide +kernel
theorem tested4757 : Done 4757 4759 := lane at4757
theorem at4759 : job kept 4759 = true := by decide +kernel
theorem tested4759 : Done 4759 4760 := one at4759
theorem at4760 : job kept 4760 = true := by decide +kernel
theorem tested4760 : Done 4760 4761 := one at4760
theorem at4761p0 : part 4761 0 = true := by decide +kernel
theorem at4761p1 : part 4761 1 = true := by decide +kernel
theorem at4761p2 : part 4761 2 = true := by decide +kernel
theorem at4761p3 : part 4761 3 = true := by decide +kernel
theorem tested4761 : Done 4761 4762 := one (join at4761p0 at4761p1 at4761p2 at4761p3)
theorem at4762 : job kept 4762 = true := by decide +kernel
theorem tested4762 : Done 4762 4763 := one at4762
theorem at4763 : job kept 4763 = true := by decide +kernel
theorem tested4763 : Done 4763 4764 := one at4763
theorem at4764 : job kept 4764 = true := by decide +kernel
theorem tested4764 : Done 4764 4765 := one at4764
theorem at4765 : job kept 4765 = true := by decide +kernel
theorem tested4765 : Done 4765 4766 := one at4765
theorem at4766 : batch kept 4766 2 = true := by decide +kernel
theorem tested4766 : Done 4766 4768 := lane at4766
theorem at4768p0 : part 4768 0 = true := by decide +kernel
theorem at4768p1 : part 4768 1 = true := by decide +kernel
theorem at4768p2 : part 4768 2 = true := by decide +kernel
theorem at4768p3 : part 4768 3 = true := by decide +kernel
theorem tested4768 : Done 4768 4769 := one (join at4768p0 at4768p1 at4768p2 at4768p3)
theorem at4769 : job kept 4769 = true := by decide +kernel
theorem tested4769 : Done 4769 4770 := one at4769
theorem at4770 : job kept 4770 = true := by decide +kernel
theorem tested4770 : Done 4770 4771 := one at4770
theorem at4771 : job kept 4771 = true := by decide +kernel
theorem tested4771 : Done 4771 4772 := one at4771
theorem at4772 : batch kept 4772 2 = true := by decide +kernel
theorem tested4772 : Done 4772 4774 := lane at4772
theorem at4774 : job kept 4774 = true := by decide +kernel
theorem tested4774 : Done 4774 4775 := one at4774
theorem at4775 : job kept 4775 = true := by decide +kernel
theorem tested4775 : Done 4775 4776 := one at4775
theorem at4776p0 : part 4776 0 = true := by decide +kernel
theorem at4776p1 : part 4776 1 = true := by decide +kernel
theorem at4776p2 : part 4776 2 = true := by decide +kernel
theorem at4776p3 : part 4776 3 = true := by decide +kernel
theorem tested4776 : Done 4776 4777 := one (join at4776p0 at4776p1 at4776p2 at4776p3)
theorem at4777 : job kept 4777 = true := by decide +kernel
theorem tested4777 : Done 4777 4778 := one at4777
theorem at4778 : batch kept 4778 2 = true := by decide +kernel
theorem tested4778 : Done 4778 4780 := lane at4778
theorem at4780p0 : part 4780 0 = true := by decide +kernel
theorem at4780p1 : part 4780 1 = true := by decide +kernel
theorem at4780p2 : part 4780 2 = true := by decide +kernel
theorem at4780p3 : part 4780 3 = true := by decide +kernel
theorem tested4780 : Done 4780 4781 := one (join at4780p0 at4780p1 at4780p2 at4780p3)
theorem at4781 : batch kept 4781 2 = true := by decide +kernel
theorem tested4781 : Done 4781 4783 := lane at4781
theorem at4783 : job kept 4783 = true := by decide +kernel
theorem tested4783 : Done 4783 4784 := one at4783
theorem at4784 : job kept 4784 = true := by decide +kernel
theorem tested4784 : Done 4784 4785 := one at4784
theorem at4785 : job kept 4785 = true := by decide +kernel
theorem tested4785 : Done 4785 4786 := one at4785
theorem at4786 : job kept 4786 = true := by decide +kernel
theorem tested4786 : Done 4786 4787 := one at4786
theorem at4787 : batch kept 4787 2 = true := by decide +kernel
theorem tested4787 : Done 4787 4789 := lane at4787
theorem at4789 : job kept 4789 = true := by decide +kernel
theorem tested4789 : Done 4789 4790 := one at4789
theorem at4790 : batch kept 4790 2 = true := by decide +kernel
theorem tested4790 : Done 4790 4792 := lane at4790
theorem at4792 : job kept 4792 = true := by decide +kernel
theorem tested4792 : Done 4792 4793 := one at4792
theorem at4793 : job kept 4793 = true := by decide +kernel
theorem tested4793 : Done 4793 4794 := one at4793
theorem at4794 : job kept 4794 = true := by decide +kernel
theorem tested4794 : Done 4794 4795 := one at4794
theorem at4795 : job kept 4795 = true := by decide +kernel
theorem tested4795 : Done 4795 4796 := one at4795
theorem at4796 : job kept 4796 = true := by decide +kernel
theorem tested4796 : Done 4796 4797 := one at4796
theorem at4797 : job kept 4797 = true := by decide +kernel
theorem tested4797 : Done 4797 4798 := one at4797
theorem at4798 : batch kept 4798 2 = true := by decide +kernel
theorem tested4798 : Done 4798 4800 := lane at4798
theorem at4800 : job kept 4800 = true := by decide +kernel
theorem tested4800 : Done 4800 4801 := one at4800
theorem at4801p0 : part 4801 0 = true := by decide +kernel
theorem at4801p1 : part 4801 1 = true := by decide +kernel
theorem at4801p2 : part 4801 2 = true := by decide +kernel
theorem at4801p3 : part 4801 3 = true := by decide +kernel
theorem tested4801 : Done 4801 4802 := one (join at4801p0 at4801p1 at4801p2 at4801p3)
theorem at4802 : batch kept 4802 2 = true := by decide +kernel
theorem tested4802 : Done 4802 4804 := lane at4802
theorem at4804p0 : part 4804 0 = true := by decide +kernel
theorem at4804p1 : part 4804 1 = true := by decide +kernel
theorem at4804p2 : part 4804 2 = true := by decide +kernel
theorem at4804p3 : part 4804 3 = true := by decide +kernel
theorem tested4804 : Done 4804 4805 := one (join at4804p0 at4804p1 at4804p2 at4804p3)
theorem at4805 : batch kept 4805 2 = true := by decide +kernel
theorem tested4805 : Done 4805 4807 := lane at4805
theorem at4807 : batch kept 4807 2 = true := by decide +kernel
theorem tested4807 : Done 4807 4809 := lane at4807
theorem at4809 : job kept 4809 = true := by decide +kernel
theorem tested4809 : Done 4809 4810 := one at4809
theorem at4810p0 : part 4810 0 = true := by decide +kernel
theorem at4810p1 : part 4810 1 = true := by decide +kernel
theorem at4810p2 : part 4810 2 = true := by decide +kernel
theorem at4810p3 : part 4810 3 = true := by decide +kernel
theorem tested4810 : Done 4810 4811 := one (join at4810p0 at4810p1 at4810p2 at4810p3)
theorem at4811 : job kept 4811 = true := by decide +kernel
theorem tested4811 : Done 4811 4812 := one at4811
theorem at4812 : job kept 4812 = true := by decide +kernel
theorem tested4812 : Done 4812 4813 := one at4812
theorem at4813 : batch kept 4813 2 = true := by decide +kernel
theorem tested4813 : Done 4813 4815 := lane at4813
theorem at4815 : job kept 4815 = true := by decide +kernel
theorem tested4815 : Done 4815 4816 := one at4815
theorem at4816p0 : part 4816 0 = true := by decide +kernel
theorem at4816p1 : part 4816 1 = true := by decide +kernel
theorem at4816p2 : part 4816 2 = true := by decide +kernel
theorem at4816p3 : part 4816 3 = true := by decide +kernel
theorem tested4816 : Done 4816 4817 := one (join at4816p0 at4816p1 at4816p2 at4816p3)
theorem at4817 : job kept 4817 = true := by decide +kernel
theorem tested4817 : Done 4817 4818 := one at4817
theorem at4818 : job kept 4818 = true := by decide +kernel
theorem tested4818 : Done 4818 4819 := one at4818
theorem at4819 : job kept 4819 = true := by decide +kernel
theorem tested4819 : Done 4819 4820 := one at4819
theorem at4820 : batch kept 4820 2 = true := by decide +kernel
theorem tested4820 : Done 4820 4822 := lane at4820
theorem at4822 : job kept 4822 = true := by decide +kernel
theorem tested4822 : Done 4822 4823 := one at4822
theorem at4823 : job kept 4823 = true := by decide +kernel
theorem tested4823 : Done 4823 4824 := one at4823
theorem at4824p0 : part 4824 0 = true := by decide +kernel
theorem at4824p1 : part 4824 1 = true := by decide +kernel
theorem at4824p2 : part 4824 2 = true := by decide +kernel
theorem at4824p3 : part 4824 3 = true := by decide +kernel
theorem tested4824 : Done 4824 4825 := one (join at4824p0 at4824p1 at4824p2 at4824p3)

theorem page4580 : Done 4580 4825 :=
  (pair (pair (pair (pair (pair (pair (pair tested4580 (pair tested4581 tested4582)) (pair tested4584 (pair tested4585 tested4586))) (pair (pair tested4588 (pair tested4589 tested4591)) (pair tested4592 (pair tested4593 tested4594)))) (pair (pair (pair tested4595 (pair tested4596 tested4597)) (pair tested4599 (pair tested4600 tested4601))) (pair (pair tested4602 (pair tested4604 tested4605)) (pair (pair tested4606 tested4607) (pair tested4608 tested4609))))) (pair (pair (pair (pair tested4610 (pair tested4612 tested4613)) (pair tested4614 (pair tested4615 tested4616))) (pair (pair tested4617 (pair tested4618 tested4619)) (pair (pair tested4620 tested4621) (pair tested4622 tested4624)))) (pair (pair (pair tested4625 (pair tested4626 tested4627)) (pair tested4629 (pair tested4630 tested4631))) (pair (pair tested4633 (pair tested4634 tested4636)) (pair (pair tested4637 tested4639) (pair tested4640 tested4641)))))) (pair (pair (pair (pair (pair tested4642 (pair tested4643 tested4644)) (pair tested4645 (pair tested4647 tested4648))) (pair (pair tested4649 (pair tested4650 tested4651)) (pair tested4652 (pair tested4654 tested4655)))) (pair (pair (pair tested4656 (pair tested4657 tested4658)) (pair tested4660 (pair tested4661 tested4663))) (pair (pair tested4664 (pair tested4665 tested4666)) (pair (pair tested4667 tested4668) (pair tested4669 tested4670))))) (pair (pair (pair (pair tested4671 (pair tested4672 tested4673)) (pair tested4674 (pair tested4675 tested4676))) (pair (pair tested4678 (pair tested4679 tested4680)) (pair (pair tested4681 tested4682) (pair tested4684 tested4685)))) (pair (pair (pair tested4686 (pair tested4687 tested4689)) (pair tested4690 (pair tested4691 tested4692))) (pair (pair tested4693 (pair tested4695 tested4696)) (pair (pair tested4697 tested4698) (pair tested4699 tested4700))))))) (pair (pair (pair (pair (pair (pair tested4702 (pair tested4704 tested4705)) (pair tested4706 (pair tested4708 tested4709))) (pair (pair tested4710 (pair tested4711 tested4712)) (pair tested4713 (pair tested4714 tested4715)))) (pair (pair (pair tested4716 (pair tested4717 tested4719)) (pair tested4720 (pair tested4721 tested4722))) (pair (pair tested4724 (pair tested4725 tested4726)) (pair (pair tested4727 tested4729) (pair tested4730 tested4731))))) (pair (pair (pair (pair tested4732 (pair tested4733 tested4734)) (pair tested4735 (pair tested4736 tested4737))) (pair (pair tested4738 (pair tested4739 tested4740)) (pair (pair tested4741 tested4742) (pair tested4744 tested4745)))) (pair (pair (pair tested4746 (pair tested4747 tested4748)) (pair tested4750 (pair tested4751 tested4752))) (pair (pair tested4753 (pair tested4754 tested4755)) (pair (pair tested4756 tested4757) (pair tested4759 tested4760)))))) (pair (pair (pair (pair (pair tested4761 (pair tested4762 tested4763)) (pair tested4764 (pair tested4765 tested4766))) (pair (pair tested4768 (pair tested4769 tested4770)) (pair (pair tested4771 tested4772) (pair tested4774 tested4775)))) (pair (pair (pair tested4776 (pair tested4777 tested4778)) (pair tested4780 (pair tested4781 tested4783))) (pair (pair tested4784 (pair tested4785 tested4786)) (pair (pair tested4787 tested4789) (pair tested4790 tested4792))))) (pair (pair (pair (pair tested4793 (pair tested4794 tested4795)) (pair tested4796 (pair tested4797 tested4798))) (pair (pair tested4800 (pair tested4801 tested4802)) (pair (pair tested4804 tested4805) (pair tested4807 tested4809)))) (pair (pair (pair tested4810 (pair tested4811 tested4812)) (pair tested4813 (pair tested4815 tested4816))) (pair (pair tested4817 (pair tested4818 tested4819)) (pair (pair tested4820 tested4822) (pair tested4823 tested4824))))))))

end A366724.Junco
#print axioms A366724.Junco.page4580
