import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at5524p0 : part 5524 0 = true := by decide +kernel
theorem at5524p1 : part 5524 1 = true := by decide +kernel
theorem at5524p2 : part 5524 2 = true := by decide +kernel
theorem at5524p3 : part 5524 3 = true := by decide +kernel
theorem tested5524 : Done 5524 5525 := one (join at5524p0 at5524p1 at5524p2 at5524p3)
theorem at5525 : job kept 5525 = true := by decide +kernel
theorem tested5525 : Done 5525 5526 := one at5525
theorem at5526 : job kept 5526 = true := by decide +kernel
theorem tested5526 : Done 5526 5527 := one at5526
theorem at5527 : batch kept 5527 2 = true := by decide +kernel
theorem tested5527 : Done 5527 5529 := lane at5527
theorem at5529p0 : part 5529 0 = true := by decide +kernel
theorem at5529p1 : part 5529 1 = true := by decide +kernel
theorem at5529p2 : part 5529 2 = true := by decide +kernel
theorem at5529p3 : part 5529 3 = true := by decide +kernel
theorem tested5529 : Done 5529 5530 := one (join at5529p0 at5529p1 at5529p2 at5529p3)
theorem at5530 : job kept 5530 = true := by decide +kernel
theorem tested5530 : Done 5530 5531 := one at5530
theorem at5531 : job kept 5531 = true := by decide +kernel
theorem tested5531 : Done 5531 5532 := one at5531
theorem at5532 : job kept 5532 = true := by decide +kernel
theorem tested5532 : Done 5532 5533 := one at5532
theorem at5533 : batch kept 5533 2 = true := by decide +kernel
theorem tested5533 : Done 5533 5535 := lane at5533
theorem at5535 : job kept 5535 = true := by decide +kernel
theorem tested5535 : Done 5535 5536 := one at5535
theorem at5536p0 : part 5536 0 = true := by decide +kernel
theorem at5536p1 : part 5536 1 = true := by decide +kernel
theorem at5536p2 : part 5536 2 = true := by decide +kernel
theorem at5536p3 : part 5536 3 = true := by decide +kernel
theorem tested5536 : Done 5536 5537 := one (join at5536p0 at5536p1 at5536p2 at5536p3)
theorem at5537 : job kept 5537 = true := by decide +kernel
theorem tested5537 : Done 5537 5538 := one at5537
theorem at5538 : job kept 5538 = true := by decide +kernel
theorem tested5538 : Done 5538 5539 := one at5538
theorem at5539 : job kept 5539 = true := by decide +kernel
theorem tested5539 : Done 5539 5540 := one at5539
theorem at5540 : job kept 5540 = true := by decide +kernel
theorem tested5540 : Done 5540 5541 := one at5540
theorem at5541 : job kept 5541 = true := by decide +kernel
theorem tested5541 : Done 5541 5542 := one at5541
theorem at5542 : job kept 5542 = true := by decide +kernel
theorem tested5542 : Done 5542 5543 := one at5542
theorem at5543 : job kept 5543 = true := by decide +kernel
theorem tested5543 : Done 5543 5544 := one at5543
theorem at5544 : job kept 5544 = true := by decide +kernel
theorem tested5544 : Done 5544 5545 := one at5544
theorem at5545p0 : part 5545 0 = true := by decide +kernel
theorem at5545p1 : part 5545 1 = true := by decide +kernel
theorem at5545p2 : part 5545 2 = true := by decide +kernel
theorem at5545p3 : part 5545 3 = true := by decide +kernel
theorem tested5545 : Done 5545 5546 := one (join at5545p0 at5545p1 at5545p2 at5545p3)
theorem at5546 : batch kept 5546 2 = true := by decide +kernel
theorem tested5546 : Done 5546 5548 := lane at5546
theorem at5548 : job kept 5548 = true := by decide +kernel
theorem tested5548 : Done 5548 5549 := one at5548
theorem at5549 : job kept 5549 = true := by decide +kernel
theorem tested5549 : Done 5549 5550 := one at5549
theorem at5550 : job kept 5550 = true := by decide +kernel
theorem tested5550 : Done 5550 5551 := one at5550
theorem at5551 : job kept 5551 = true := by decide +kernel
theorem tested5551 : Done 5551 5552 := one at5551
theorem at5552 : job kept 5552 = true := by decide +kernel
theorem tested5552 : Done 5552 5553 := one at5552
theorem at5553 : job kept 5553 = true := by decide +kernel
theorem tested5553 : Done 5553 5554 := one at5553
theorem at5554 : job kept 5554 = true := by decide +kernel
theorem tested5554 : Done 5554 5555 := one at5554
theorem at5555 : job kept 5555 = true := by decide +kernel
theorem tested5555 : Done 5555 5556 := one at5555
theorem at5556 : job kept 5556 = true := by decide +kernel
theorem tested5556 : Done 5556 5557 := one at5556
theorem at5557 : batch kept 5557 2 = true := by decide +kernel
theorem tested5557 : Done 5557 5559 := lane at5557
theorem at5559 : job kept 5559 = true := by decide +kernel
theorem tested5559 : Done 5559 5560 := one at5559
theorem at5560p0 : part 5560 0 = true := by decide +kernel
theorem at5560p1 : part 5560 1 = true := by decide +kernel
theorem at5560p2 : part 5560 2 = true := by decide +kernel
theorem at5560p3 : part 5560 3 = true := by decide +kernel
theorem tested5560 : Done 5560 5561 := one (join at5560p0 at5560p1 at5560p2 at5560p3)
theorem at5561 : job kept 5561 = true := by decide +kernel
theorem tested5561 : Done 5561 5562 := one at5561
theorem at5562 : batch kept 5562 2 = true := by decide +kernel
theorem tested5562 : Done 5562 5564 := lane at5562
theorem at5564 : job kept 5564 = true := by decide +kernel
theorem tested5564 : Done 5564 5565 := one at5564
theorem at5565 : job kept 5565 = true := by decide +kernel
theorem tested5565 : Done 5565 5566 := one at5565
theorem at5566p0 : part 5566 0 = true := by decide +kernel
theorem at5566p1 : part 5566 1 = true := by decide +kernel
theorem at5566p2 : part 5566 2 = true := by decide +kernel
theorem at5566p3 : part 5566 3 = true := by decide +kernel
theorem tested5566 : Done 5566 5567 := one (join at5566p0 at5566p1 at5566p2 at5566p3)
theorem at5567 : job kept 5567 = true := by decide +kernel
theorem tested5567 : Done 5567 5568 := one at5567
theorem at5568 : job kept 5568 = true := by decide +kernel
theorem tested5568 : Done 5568 5569 := one at5568
theorem at5569p0 : part 5569 0 = true := by decide +kernel
theorem at5569p1 : part 5569 1 = true := by decide +kernel
theorem at5569p2 : part 5569 2 = true := by decide +kernel
theorem at5569p3 : part 5569 3 = true := by decide +kernel
theorem tested5569 : Done 5569 5570 := one (join at5569p0 at5569p1 at5569p2 at5569p3)
theorem at5570 : job kept 5570 = true := by decide +kernel
theorem tested5570 : Done 5570 5571 := one at5570
theorem at5571 : job kept 5571 = true := by decide +kernel
theorem tested5571 : Done 5571 5572 := one at5571
theorem at5572 : job kept 5572 = true := by decide +kernel
theorem tested5572 : Done 5572 5573 := one at5572
theorem at5573 : job kept 5573 = true := by decide +kernel
theorem tested5573 : Done 5573 5574 := one at5573
theorem at5574 : job kept 5574 = true := by decide +kernel
theorem tested5574 : Done 5574 5575 := one at5574
theorem at5575 : job kept 5575 = true := by decide +kernel
theorem tested5575 : Done 5575 5576 := one at5575
theorem at5576 : job kept 5576 = true := by decide +kernel
theorem tested5576 : Done 5576 5577 := one at5576
theorem at5577 : job kept 5577 = true := by decide +kernel
theorem tested5577 : Done 5577 5578 := one at5577
theorem at5578 : job kept 5578 = true := by decide +kernel
theorem tested5578 : Done 5578 5579 := one at5578
theorem at5579 : job kept 5579 = true := by decide +kernel
theorem tested5579 : Done 5579 5580 := one at5579
theorem at5580 : job kept 5580 = true := by decide +kernel
theorem tested5580 : Done 5580 5581 := one at5580
theorem at5581 : job kept 5581 = true := by decide +kernel
theorem tested5581 : Done 5581 5582 := one at5581
theorem at5582 : batch kept 5582 2 = true := by decide +kernel
theorem tested5582 : Done 5582 5584 := lane at5582
theorem at5584p0 : part 5584 0 = true := by decide +kernel
theorem at5584p1 : part 5584 1 = true := by decide +kernel
theorem at5584p2 : part 5584 2 = true := by decide +kernel
theorem at5584p3 : part 5584 3 = true := by decide +kernel
theorem tested5584 : Done 5584 5585 := one (join at5584p0 at5584p1 at5584p2 at5584p3)
theorem at5585 : job kept 5585 = true := by decide +kernel
theorem tested5585 : Done 5585 5586 := one at5585
theorem at5586 : job kept 5586 = true := by decide +kernel
theorem tested5586 : Done 5586 5587 := one at5586
theorem at5587 : job kept 5587 = true := by decide +kernel
theorem tested5587 : Done 5587 5588 := one at5587
theorem at5588 : batch kept 5588 2 = true := by decide +kernel
theorem tested5588 : Done 5588 5590 := lane at5588
theorem at5590 : job kept 5590 = true := by decide +kernel
theorem tested5590 : Done 5590 5591 := one at5590
theorem at5591 : job kept 5591 = true := by decide +kernel
theorem tested5591 : Done 5591 5592 := one at5591
theorem at5592 : job kept 5592 = true := by decide +kernel
theorem tested5592 : Done 5592 5593 := one at5592
theorem at5593 : job kept 5593 = true := by decide +kernel
theorem tested5593 : Done 5593 5594 := one at5593
theorem at5594 : job kept 5594 = true := by decide +kernel
theorem tested5594 : Done 5594 5595 := one at5594
theorem at5595 : job kept 5595 = true := by decide +kernel
theorem tested5595 : Done 5595 5596 := one at5595
theorem at5596p0 : part 5596 0 = true := by decide +kernel
theorem at5596p1 : part 5596 1 = true := by decide +kernel
theorem at5596p2 : part 5596 2 = true := by decide +kernel
theorem at5596p3 : part 5596 3 = true := by decide +kernel
theorem tested5596 : Done 5596 5597 := one (join at5596p0 at5596p1 at5596p2 at5596p3)
theorem at5597 : batch kept 5597 2 = true := by decide +kernel
theorem tested5597 : Done 5597 5599 := lane at5597
theorem at5599 : job kept 5599 = true := by decide +kernel
theorem tested5599 : Done 5599 5600 := one at5599
theorem at5600 : job kept 5600 = true := by decide +kernel
theorem tested5600 : Done 5600 5601 := one at5600
theorem at5601p0 : part 5601 0 = true := by decide +kernel
theorem at5601p1 : part 5601 1 = true := by decide +kernel
theorem at5601p2 : part 5601 2 = true := by decide +kernel
theorem at5601p3 : part 5601 3 = true := by decide +kernel
theorem tested5601 : Done 5601 5602 := one (join at5601p0 at5601p1 at5601p2 at5601p3)
theorem at5602 : job kept 5602 = true := by decide +kernel
theorem tested5602 : Done 5602 5603 := one at5602
theorem at5603 : job kept 5603 = true := by decide +kernel
theorem tested5603 : Done 5603 5604 := one at5603
theorem at5604p0 : part 5604 0 = true := by decide +kernel
theorem at5604p1 : part 5604 1 = true := by decide +kernel
theorem at5604p2 : part 5604 2 = true := by decide +kernel
theorem at5604p3 : part 5604 3 = true := by decide +kernel
theorem tested5604 : Done 5604 5605 := one (join at5604p0 at5604p1 at5604p2 at5604p3)
theorem at5605 : job kept 5605 = true := by decide +kernel
theorem tested5605 : Done 5605 5606 := one at5605
theorem at5606 : batch kept 5606 2 = true := by decide +kernel
theorem tested5606 : Done 5606 5608 := lane at5606
theorem at5608p0 : part 5608 0 = true := by decide +kernel
theorem at5608p1 : part 5608 1 = true := by decide +kernel
theorem at5608p2 : part 5608 2 = true := by decide +kernel
theorem at5608p3 : part 5608 3 = true := by decide +kernel
theorem tested5608 : Done 5608 5609 := one (join at5608p0 at5608p1 at5608p2 at5608p3)
theorem at5609 : job kept 5609 = true := by decide +kernel
theorem tested5609 : Done 5609 5610 := one at5609
theorem at5610 : job kept 5610 = true := by decide +kernel
theorem tested5610 : Done 5610 5611 := one at5610
theorem at5611 : job kept 5611 = true := by decide +kernel
theorem tested5611 : Done 5611 5612 := one at5611
theorem at5612 : batch kept 5612 2 = true := by decide +kernel
theorem tested5612 : Done 5612 5614 := lane at5612
theorem at5614 : job kept 5614 = true := by decide +kernel
theorem tested5614 : Done 5614 5615 := one at5614
theorem at5615 : job kept 5615 = true := by decide +kernel
theorem tested5615 : Done 5615 5616 := one at5615
theorem at5616p0 : part 5616 0 = true := by decide +kernel
theorem at5616p1 : part 5616 1 = true := by decide +kernel
theorem at5616p2 : part 5616 2 = true := by decide +kernel
theorem at5616p3 : part 5616 3 = true := by decide +kernel
theorem tested5616 : Done 5616 5617 := one (join at5616p0 at5616p1 at5616p2 at5616p3)
theorem at5617 : job kept 5617 = true := by decide +kernel
theorem tested5617 : Done 5617 5618 := one at5617
theorem at5618 : batch kept 5618 2 = true := by decide +kernel
theorem tested5618 : Done 5618 5620 := lane at5618
theorem at5620p0 : part 5620 0 = true := by decide +kernel
theorem at5620p1 : part 5620 1 = true := by decide +kernel
theorem at5620p2 : part 5620 2 = true := by decide +kernel
theorem at5620p3 : part 5620 3 = true := by decide +kernel
theorem tested5620 : Done 5620 5621 := one (join at5620p0 at5620p1 at5620p2 at5620p3)
theorem at5621 : job kept 5621 = true := by decide +kernel
theorem tested5621 : Done 5621 5622 := one at5621
theorem at5622 : job kept 5622 = true := by decide +kernel
theorem tested5622 : Done 5622 5623 := one at5622
theorem at5623 : job kept 5623 = true := by decide +kernel
theorem tested5623 : Done 5623 5624 := one at5623
theorem at5624 : job kept 5624 = true := by decide +kernel
theorem tested5624 : Done 5624 5625 := one at5624
theorem at5625 : job kept 5625 = true := by decide +kernel
theorem tested5625 : Done 5625 5626 := one at5625
theorem at5626 : job kept 5626 = true := by decide +kernel
theorem tested5626 : Done 5626 5627 := one at5626
theorem at5627 : batch kept 5627 2 = true := by decide +kernel
theorem tested5627 : Done 5627 5629 := lane at5627
theorem at5629 : job kept 5629 = true := by decide +kernel
theorem tested5629 : Done 5629 5630 := one at5629
theorem at5630 : job kept 5630 = true := by decide +kernel
theorem tested5630 : Done 5630 5631 := one at5630
theorem at5631 : job kept 5631 = true := by decide +kernel
theorem tested5631 : Done 5631 5632 := one at5631
theorem at5632 : job kept 5632 = true := by decide +kernel
theorem tested5632 : Done 5632 5633 := one at5632
theorem at5633 : job kept 5633 = true := by decide +kernel
theorem tested5633 : Done 5633 5634 := one at5633
theorem at5634 : job kept 5634 = true := by decide +kernel
theorem tested5634 : Done 5634 5635 := one at5634
theorem at5635 : job kept 5635 = true := by decide +kernel
theorem tested5635 : Done 5635 5636 := one at5635
theorem at5636 : job kept 5636 = true := by decide +kernel
theorem tested5636 : Done 5636 5637 := one at5636
theorem at5637 : job kept 5637 = true := by decide +kernel
theorem tested5637 : Done 5637 5638 := one at5637
theorem at5638 : job kept 5638 = true := by decide +kernel
theorem tested5638 : Done 5638 5639 := one at5638
theorem at5639 : job kept 5639 = true := by decide +kernel
theorem tested5639 : Done 5639 5640 := one at5639
theorem at5640 : job kept 5640 = true := by decide +kernel
theorem tested5640 : Done 5640 5641 := one at5640
theorem at5641p0 : part 5641 0 = true := by decide +kernel
theorem at5641p1 : part 5641 1 = true := by decide +kernel
theorem at5641p2 : part 5641 2 = true := by decide +kernel
theorem at5641p3 : part 5641 3 = true := by decide +kernel
theorem tested5641 : Done 5641 5642 := one (join at5641p0 at5641p1 at5641p2 at5641p3)
theorem at5642 : batch kept 5642 2 = true := by decide +kernel
theorem tested5642 : Done 5642 5644 := lane at5642
theorem at5644p0 : part 5644 0 = true := by decide +kernel
theorem at5644p1 : part 5644 1 = true := by decide +kernel
theorem at5644p2 : part 5644 2 = true := by decide +kernel
theorem at5644p3 : part 5644 3 = true := by decide +kernel
theorem tested5644 : Done 5644 5645 := one (join at5644p0 at5644p1 at5644p2 at5644p3)
theorem at5645 : job kept 5645 = true := by decide +kernel
theorem tested5645 : Done 5645 5646 := one at5645
theorem at5646 : job kept 5646 = true := by decide +kernel
theorem tested5646 : Done 5646 5647 := one at5646
theorem at5647 : batch kept 5647 2 = true := by decide +kernel
theorem tested5647 : Done 5647 5649 := lane at5647
theorem at5649p0 : part 5649 0 = true := by decide +kernel
theorem at5649p1 : part 5649 1 = true := by decide +kernel
theorem at5649p2 : part 5649 2 = true := by decide +kernel
theorem at5649p3 : part 5649 3 = true := by decide +kernel
theorem tested5649 : Done 5649 5650 := one (join at5649p0 at5649p1 at5649p2 at5649p3)
theorem at5650p0 : part 5650 0 = true := by decide +kernel
theorem at5650p1 : part 5650 1 = true := by decide +kernel
theorem at5650p2 : part 5650 2 = true := by decide +kernel
theorem at5650p3 : part 5650 3 = true := by decide +kernel
theorem tested5650 : Done 5650 5651 := one (join at5650p0 at5650p1 at5650p2 at5650p3)
theorem at5651 : job kept 5651 = true := by decide +kernel
theorem tested5651 : Done 5651 5652 := one at5651
theorem at5652 : job kept 5652 = true := by decide +kernel
theorem tested5652 : Done 5652 5653 := one at5652
theorem at5653 : batch kept 5653 2 = true := by decide +kernel
theorem tested5653 : Done 5653 5655 := lane at5653
theorem at5655 : job kept 5655 = true := by decide +kernel
theorem tested5655 : Done 5655 5656 := one at5655
theorem at5656p0 : part 5656 0 = true := by decide +kernel
theorem at5656p1 : part 5656 1 = true := by decide +kernel
theorem at5656p2 : part 5656 2 = true := by decide +kernel
theorem at5656p3 : part 5656 3 = true := by decide +kernel
theorem tested5656 : Done 5656 5657 := one (join at5656p0 at5656p1 at5656p2 at5656p3)
theorem at5657 : job kept 5657 = true := by decide +kernel
theorem tested5657 : Done 5657 5658 := one at5657
theorem at5658 : job kept 5658 = true := by decide +kernel
theorem tested5658 : Done 5658 5659 := one at5658
theorem at5659 : job kept 5659 = true := by decide +kernel
theorem tested5659 : Done 5659 5660 := one at5659
theorem at5660 : batch kept 5660 2 = true := by decide +kernel
theorem tested5660 : Done 5660 5662 := lane at5660
theorem at5662 : job kept 5662 = true := by decide +kernel
theorem tested5662 : Done 5662 5663 := one at5662
theorem at5663 : job kept 5663 = true := by decide +kernel
theorem tested5663 : Done 5663 5664 := one at5663
theorem at5664p0 : part 5664 0 = true := by decide +kernel
theorem at5664p1 : part 5664 1 = true := by decide +kernel
theorem at5664p2 : part 5664 2 = true := by decide +kernel
theorem at5664p3 : part 5664 3 = true := by decide +kernel
theorem tested5664 : Done 5664 5665 := one (join at5664p0 at5664p1 at5664p2 at5664p3)
theorem at5665p0 : part 5665 0 = true := by decide +kernel
theorem at5665p1 : part 5665 1 = true := by decide +kernel
theorem at5665p2 : part 5665 2 = true := by decide +kernel
theorem at5665p3 : part 5665 3 = true := by decide +kernel
theorem tested5665 : Done 5665 5666 := one (join at5665p0 at5665p1 at5665p2 at5665p3)
theorem at5666 : batch kept 5666 2 = true := by decide +kernel
theorem tested5666 : Done 5666 5668 := lane at5666
theorem at5668 : job kept 5668 = true := by decide +kernel
theorem tested5668 : Done 5668 5669 := one at5668
theorem at5669 : batch kept 5669 2 = true := by decide +kernel
theorem tested5669 : Done 5669 5671 := lane at5669
theorem at5671 : job kept 5671 = true := by decide +kernel
theorem tested5671 : Done 5671 5672 := one at5671
theorem at5672 : job kept 5672 = true := by decide +kernel
theorem tested5672 : Done 5672 5673 := one at5672
theorem at5673 : job kept 5673 = true := by decide +kernel
theorem tested5673 : Done 5673 5674 := one at5673
theorem at5674 : job kept 5674 = true := by decide +kernel
theorem tested5674 : Done 5674 5675 := one at5674
theorem at5675 : job kept 5675 = true := by decide +kernel
theorem tested5675 : Done 5675 5676 := one at5675
theorem at5676p0 : part 5676 0 = true := by decide +kernel
theorem at5676p1 : part 5676 1 = true := by decide +kernel
theorem at5676p2 : part 5676 2 = true := by decide +kernel
theorem at5676p3 : part 5676 3 = true := by decide +kernel
theorem tested5676 : Done 5676 5677 := one (join at5676p0 at5676p1 at5676p2 at5676p3)
theorem at5677 : batch kept 5677 2 = true := by decide +kernel
theorem tested5677 : Done 5677 5679 := lane at5677
theorem at5679 : job kept 5679 = true := by decide +kernel
theorem tested5679 : Done 5679 5680 := one at5679
theorem at5680p0 : part 5680 0 = true := by decide +kernel
theorem at5680p1 : part 5680 1 = true := by decide +kernel
theorem at5680p2 : part 5680 2 = true := by decide +kernel
theorem at5680p3 : part 5680 3 = true := by decide +kernel
theorem tested5680 : Done 5680 5681 := one (join at5680p0 at5680p1 at5680p2 at5680p3)
theorem at5681 : job kept 5681 = true := by decide +kernel
theorem tested5681 : Done 5681 5682 := one at5681
theorem at5682 : job kept 5682 = true := by decide +kernel
theorem tested5682 : Done 5682 5683 := one at5682
theorem at5683 : job kept 5683 = true := by decide +kernel
theorem tested5683 : Done 5683 5684 := one at5683
theorem at5684 : job kept 5684 = true := by decide +kernel
theorem tested5684 : Done 5684 5685 := one at5684
theorem at5685 : job kept 5685 = true := by decide +kernel
theorem tested5685 : Done 5685 5686 := one at5685
theorem at5686p0 : part 5686 0 = true := by decide +kernel
theorem at5686p1 : part 5686 1 = true := by decide +kernel
theorem at5686p2 : part 5686 2 = true := by decide +kernel
theorem at5686p3 : part 5686 3 = true := by decide +kernel
theorem tested5686 : Done 5686 5687 := one (join at5686p0 at5686p1 at5686p2 at5686p3)
theorem at5687 : batch kept 5687 2 = true := by decide +kernel
theorem tested5687 : Done 5687 5689 := lane at5687
theorem at5689p0 : part 5689 0 = true := by decide +kernel
theorem at5689p1 : part 5689 1 = true := by decide +kernel
theorem at5689p2 : part 5689 2 = true := by decide +kernel
theorem at5689p3 : part 5689 3 = true := by decide +kernel
theorem tested5689 : Done 5689 5690 := one (join at5689p0 at5689p1 at5689p2 at5689p3)
theorem at5690 : batch kept 5690 2 = true := by decide +kernel
theorem tested5690 : Done 5690 5692 := lane at5690
theorem at5692p0 : part 5692 0 = true := by decide +kernel
theorem at5692p1 : part 5692 1 = true := by decide +kernel
theorem at5692p2 : part 5692 2 = true := by decide +kernel
theorem at5692p3 : part 5692 3 = true := by decide +kernel
theorem tested5692 : Done 5692 5693 := one (join at5692p0 at5692p1 at5692p2 at5692p3)
theorem at5693 : job kept 5693 = true := by decide +kernel
theorem tested5693 : Done 5693 5694 := one at5693
theorem at5694 : job kept 5694 = true := by decide +kernel
theorem tested5694 : Done 5694 5695 := one at5694
theorem at5695 : job kept 5695 = true := by decide +kernel
theorem tested5695 : Done 5695 5696 := one at5695
theorem at5696 : job kept 5696 = true := by decide +kernel
theorem tested5696 : Done 5696 5697 := one at5696
theorem at5697 : job kept 5697 = true := by decide +kernel
theorem tested5697 : Done 5697 5698 := one at5697
theorem at5698 : job kept 5698 = true := by decide +kernel
theorem tested5698 : Done 5698 5699 := one at5698
theorem at5699 : job kept 5699 = true := by decide +kernel
theorem tested5699 : Done 5699 5700 := one at5699
theorem at5700 : job kept 5700 = true := by decide +kernel
theorem tested5700 : Done 5700 5701 := one at5700
theorem at5701 : job kept 5701 = true := by decide +kernel
theorem tested5701 : Done 5701 5702 := one at5701
theorem at5702 : batch kept 5702 2 = true := by decide +kernel
theorem tested5702 : Done 5702 5704 := lane at5702
theorem at5704p0 : part 5704 0 = true := by decide +kernel
theorem at5704p1 : part 5704 1 = true := by decide +kernel
theorem at5704p2 : part 5704 2 = true := by decide +kernel
theorem at5704p3 : part 5704 3 = true := by decide +kernel
theorem tested5704 : Done 5704 5705 := one (join at5704p0 at5704p1 at5704p2 at5704p3)
theorem at5705 : job kept 5705 = true := by decide +kernel
theorem tested5705 : Done 5705 5706 := one at5705
theorem at5706 : job kept 5706 = true := by decide +kernel
theorem tested5706 : Done 5706 5707 := one at5706
theorem at5707 : job kept 5707 = true := by decide +kernel
theorem tested5707 : Done 5707 5708 := one at5707
theorem at5708 : batch kept 5708 2 = true := by decide +kernel
theorem tested5708 : Done 5708 5710 := lane at5708
theorem at5710 : job kept 5710 = true := by decide +kernel
theorem tested5710 : Done 5710 5711 := one at5710
theorem at5711 : job kept 5711 = true := by decide +kernel
theorem tested5711 : Done 5711 5712 := one at5711
theorem at5712 : job kept 5712 = true := by decide +kernel
theorem tested5712 : Done 5712 5713 := one at5712
theorem at5713p0 : part 5713 0 = true := by decide +kernel
theorem at5713p1 : part 5713 1 = true := by decide +kernel
theorem at5713p2 : part 5713 2 = true := by decide +kernel
theorem at5713p3 : part 5713 3 = true := by decide +kernel
theorem tested5713 : Done 5713 5714 := one (join at5713p0 at5713p1 at5713p2 at5713p3)
theorem at5714 : batch kept 5714 2 = true := by decide +kernel
theorem tested5714 : Done 5714 5716 := lane at5714
theorem at5716p0 : part 5716 0 = true := by decide +kernel
theorem at5716p1 : part 5716 1 = true := by decide +kernel
theorem at5716p2 : part 5716 2 = true := by decide +kernel
theorem at5716p3 : part 5716 3 = true := by decide +kernel
theorem tested5716 : Done 5716 5717 := one (join at5716p0 at5716p1 at5716p2 at5716p3)
theorem at5717 : batch kept 5717 2 = true := by decide +kernel
theorem tested5717 : Done 5717 5719 := lane at5717
theorem at5719 : job kept 5719 = true := by decide +kernel
theorem tested5719 : Done 5719 5720 := one at5719
theorem at5720 : job kept 5720 = true := by decide +kernel
theorem tested5720 : Done 5720 5721 := one at5720
theorem at5721p0 : part 5721 0 = true := by decide +kernel
theorem at5721p1 : part 5721 1 = true := by decide +kernel
theorem at5721p2 : part 5721 2 = true := by decide +kernel
theorem at5721p3 : part 5721 3 = true := by decide +kernel
theorem tested5721 : Done 5721 5722 := one (join at5721p0 at5721p1 at5721p2 at5721p3)
theorem at5722 : job kept 5722 = true := by decide +kernel
theorem tested5722 : Done 5722 5723 := one at5722
theorem at5723 : job kept 5723 = true := by decide +kernel
theorem tested5723 : Done 5723 5724 := one at5723
theorem at5724 : job kept 5724 = true := by decide +kernel
theorem tested5724 : Done 5724 5725 := one at5724
theorem at5725 : job kept 5725 = true := by decide +kernel
theorem tested5725 : Done 5725 5726 := one at5725
theorem at5726 : batch kept 5726 2 = true := by decide +kernel
theorem tested5726 : Done 5726 5728 := lane at5726
theorem at5728p0 : part 5728 0 = true := by decide +kernel
theorem at5728p1 : part 5728 1 = true := by decide +kernel
theorem at5728p2 : part 5728 2 = true := by decide +kernel
theorem at5728p3 : part 5728 3 = true := by decide +kernel
theorem tested5728 : Done 5728 5729 := one (join at5728p0 at5728p1 at5728p2 at5728p3)
theorem at5729 : job kept 5729 = true := by decide +kernel
theorem tested5729 : Done 5729 5730 := one at5729
theorem at5730 : job kept 5730 = true := by decide +kernel
theorem tested5730 : Done 5730 5731 := one at5730
theorem at5731 : job kept 5731 = true := by decide +kernel
theorem tested5731 : Done 5731 5732 := one at5731
theorem at5732 : batch kept 5732 2 = true := by decide +kernel
theorem tested5732 : Done 5732 5734 := lane at5732
theorem at5734p0 : part 5734 0 = true := by decide +kernel
theorem at5734p1 : part 5734 1 = true := by decide +kernel
theorem at5734p2 : part 5734 2 = true := by decide +kernel
theorem at5734p3 : part 5734 3 = true := by decide +kernel
theorem tested5734 : Done 5734 5735 := one (join at5734p0 at5734p1 at5734p2 at5734p3)
theorem at5735 : job kept 5735 = true := by decide +kernel
theorem tested5735 : Done 5735 5736 := one at5735
theorem at5736 : job kept 5736 = true := by decide +kernel
theorem tested5736 : Done 5736 5737 := one at5736
theorem at5737 : job kept 5737 = true := by decide +kernel
theorem tested5737 : Done 5737 5738 := one at5737
theorem at5738 : job kept 5738 = true := by decide +kernel
theorem tested5738 : Done 5738 5739 := one at5738
theorem at5739 : job kept 5739 = true := by decide +kernel
theorem tested5739 : Done 5739 5740 := one at5739
theorem at5740p0 : part 5740 0 = true := by decide +kernel
theorem at5740p1 : part 5740 1 = true := by decide +kernel
theorem at5740p2 : part 5740 2 = true := by decide +kernel
theorem at5740p3 : part 5740 3 = true := by decide +kernel
theorem tested5740 : Done 5740 5741 := one (join at5740p0 at5740p1 at5740p2 at5740p3)
theorem at5741 : job kept 5741 = true := by decide +kernel
theorem tested5741 : Done 5741 5742 := one at5741
theorem at5742 : job kept 5742 = true := by decide +kernel
theorem tested5742 : Done 5742 5743 := one at5742
theorem at5743 : batch kept 5743 2 = true := by decide +kernel
theorem tested5743 : Done 5743 5745 := lane at5743
theorem at5745 : job kept 5745 = true := by decide +kernel
theorem tested5745 : Done 5745 5746 := one at5745

theorem page5524 : Done 5524 5746 :=
  (pair (pair (pair (pair (pair (pair (pair tested5524 (pair tested5525 tested5526)) (pair tested5527 (pair tested5529 tested5530))) (pair (pair tested5531 (pair tested5532 tested5533)) (pair tested5535 (pair tested5536 tested5537)))) (pair (pair (pair tested5538 (pair tested5539 tested5540)) (pair tested5541 (pair tested5542 tested5543))) (pair (pair tested5544 (pair tested5545 tested5546)) (pair tested5548 (pair tested5549 tested5550))))) (pair (pair (pair (pair tested5551 (pair tested5552 tested5553)) (pair tested5554 (pair tested5555 tested5556))) (pair (pair tested5557 (pair tested5559 tested5560)) (pair tested5561 (pair tested5562 tested5564)))) (pair (pair (pair tested5565 (pair tested5566 tested5567)) (pair tested5568 (pair tested5569 tested5570))) (pair (pair tested5571 (pair tested5572 tested5573)) (pair tested5574 (pair tested5575 tested5576)))))) (pair (pair (pair (pair (pair tested5577 (pair tested5578 tested5579)) (pair tested5580 (pair tested5581 tested5582))) (pair (pair tested5584 (pair tested5585 tested5586)) (pair tested5587 (pair tested5588 tested5590)))) (pair (pair (pair tested5591 (pair tested5592 tested5593)) (pair tested5594 (pair tested5595 tested5596))) (pair (pair tested5597 (pair tested5599 tested5600)) (pair tested5601 (pair tested5602 tested5603))))) (pair (pair (pair (pair tested5604 (pair tested5605 tested5606)) (pair tested5608 (pair tested5609 tested5610))) (pair (pair tested5611 (pair tested5612 tested5614)) (pair tested5615 (pair tested5616 tested5617)))) (pair (pair (pair tested5618 (pair tested5620 tested5621)) (pair tested5622 (pair tested5623 tested5624))) (pair (pair tested5625 (pair tested5626 tested5627)) (pair (pair tested5629 tested5630) (pair tested5631 tested5632))))))) (pair (pair (pair (pair (pair (pair tested5633 (pair tested5634 tested5635)) (pair tested5636 (pair tested5637 tested5638))) (pair (pair tested5639 (pair tested5640 tested5641)) (pair tested5642 (pair tested5644 tested5645)))) (pair (pair (pair tested5646 (pair tested5647 tested5649)) (pair tested5650 (pair tested5651 tested5652))) (pair (pair tested5653 (pair tested5655 tested5656)) (pair tested5657 (pair tested5658 tested5659))))) (pair (pair (pair (pair tested5660 (pair tested5662 tested5663)) (pair tested5664 (pair tested5665 tested5666))) (pair (pair tested5668 (pair tested5669 tested5671)) (pair tested5672 (pair tested5673 tested5674)))) (pair (pair (pair tested5675 (pair tested5676 tested5677)) (pair tested5679 (pair tested5680 tested5681))) (pair (pair tested5682 (pair tested5683 tested5684)) (pair tested5685 (pair tested5686 tested5687)))))) (pair (pair (pair (pair (pair tested5689 (pair tested5690 tested5692)) (pair tested5693 (pair tested5694 tested5695))) (pair (pair tested5696 (pair tested5697 tested5698)) (pair tested5699 (pair tested5700 tested5701)))) (pair (pair (pair tested5702 (pair tested5704 tested5705)) (pair tested5706 (pair tested5707 tested5708))) (pair (pair tested5710 (pair tested5711 tested5712)) (pair tested5713 (pair tested5714 tested5716))))) (pair (pair (pair (pair tested5717 (pair tested5719 tested5720)) (pair tested5721 (pair tested5722 tested5723))) (pair (pair tested5724 (pair tested5725 tested5726)) (pair tested5728 (pair tested5729 tested5730)))) (pair (pair (pair tested5731 (pair tested5732 tested5734)) (pair tested5735 (pair tested5736 tested5737))) (pair (pair tested5738 (pair tested5739 tested5740)) (pair (pair tested5741 tested5742) (pair tested5743 tested5745))))))))

end A366724.Junco
#print axioms A366724.Junco.page5524
