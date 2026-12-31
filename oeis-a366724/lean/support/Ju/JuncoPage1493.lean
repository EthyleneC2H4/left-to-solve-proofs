import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at1493 : batch kept 1493 3 = true := by decide +kernel
theorem tested1493 : Done 1493 1496 := lane at1493
theorem at1496 : job kept 1496 = true := by decide +kernel
theorem tested1496 : Done 1496 1497 := one at1496
theorem at1497 : job kept 1497 = true := by decide +kernel
theorem tested1497 : Done 1497 1498 := one at1497
theorem at1498 : batch kept 1498 2 = true := by decide +kernel
theorem tested1498 : Done 1498 1500 := lane at1498
theorem at1500 : job kept 1500 = true := by decide +kernel
theorem tested1500 : Done 1500 1501 := one at1500
theorem at1501 : batch kept 1501 3 = true := by decide +kernel
theorem tested1501 : Done 1501 1504 := lane at1501
theorem at1504p0 : part 1504 0 = true := by decide +kernel
theorem at1504p1 : part 1504 1 = true := by decide +kernel
theorem at1504p2 : part 1504 2 = true := by decide +kernel
theorem at1504p3 : part 1504 3 = true := by decide +kernel
theorem tested1504 : Done 1504 1505 := one (join at1504p0 at1504p1 at1504p2 at1504p3)
theorem at1505 : job kept 1505 = true := by decide +kernel
theorem tested1505 : Done 1505 1506 := one at1505
theorem at1506 : job kept 1506 = true := by decide +kernel
theorem tested1506 : Done 1506 1507 := one at1506
theorem at1507 : batch kept 1507 3 = true := by decide +kernel
theorem tested1507 : Done 1507 1510 := lane at1507
theorem at1510 : batch kept 1510 2 = true := by decide +kernel
theorem tested1510 : Done 1510 1512 := lane at1510
theorem at1512 : job kept 1512 = true := by decide +kernel
theorem tested1512 : Done 1512 1513 := one at1512
theorem at1513 : job kept 1513 = true := by decide +kernel
theorem tested1513 : Done 1513 1514 := one at1513
theorem at1514 : batch kept 1514 2 = true := by decide +kernel
theorem tested1514 : Done 1514 1516 := lane at1514
theorem at1516 : job kept 1516 = true := by decide +kernel
theorem tested1516 : Done 1516 1517 := one at1516
theorem at1517 : batch kept 1517 2 = true := by decide +kernel
theorem tested1517 : Done 1517 1519 := lane at1517
theorem at1519 : batch kept 1519 2 = true := by decide +kernel
theorem tested1519 : Done 1519 1521 := lane at1519
theorem at1521 : job kept 1521 = true := by decide +kernel
theorem tested1521 : Done 1521 1522 := one at1521
theorem at1522 : batch kept 1522 2 = true := by decide +kernel
theorem tested1522 : Done 1522 1524 := lane at1522
theorem at1524 : job kept 1524 = true := by decide +kernel
theorem tested1524 : Done 1524 1525 := one at1524
theorem at1525 : batch kept 1525 2 = true := by decide +kernel
theorem tested1525 : Done 1525 1527 := lane at1525
theorem at1527 : job kept 1527 = true := by decide +kernel
theorem tested1527 : Done 1527 1528 := one at1527
theorem at1528 : job kept 1528 = true := by decide +kernel
theorem tested1528 : Done 1528 1529 := one at1528
theorem at1529 : batch kept 1529 2 = true := by decide +kernel
theorem tested1529 : Done 1529 1531 := lane at1529
theorem at1531 : batch kept 1531 3 = true := by decide +kernel
theorem tested1531 : Done 1531 1534 := lane at1531
theorem at1534 : job kept 1534 = true := by decide +kernel
theorem tested1534 : Done 1534 1535 := one at1534
theorem at1535 : job kept 1535 = true := by decide +kernel
theorem tested1535 : Done 1535 1536 := one at1535
theorem at1536 : job kept 1536 = true := by decide +kernel
theorem tested1536 : Done 1536 1537 := one at1536
theorem at1537 : job kept 1537 = true := by decide +kernel
theorem tested1537 : Done 1537 1538 := one at1537
theorem at1538 : batch kept 1538 2 = true := by decide +kernel
theorem tested1538 : Done 1538 1540 := lane at1538
theorem at1540 : job kept 1540 = true := by decide +kernel
theorem tested1540 : Done 1540 1541 := one at1540
theorem at1541 : batch kept 1541 3 = true := by decide +kernel
theorem tested1541 : Done 1541 1544 := lane at1541
theorem at1544 : job kept 1544 = true := by decide +kernel
theorem tested1544 : Done 1544 1545 := one at1544
theorem at1545 : job kept 1545 = true := by decide +kernel
theorem tested1545 : Done 1545 1546 := one at1545
theorem at1546 : job kept 1546 = true := by decide +kernel
theorem tested1546 : Done 1546 1547 := one at1546
theorem at1547 : batch kept 1547 2 = true := by decide +kernel
theorem tested1547 : Done 1547 1549 := lane at1547
theorem at1549 : batch kept 1549 2 = true := by decide +kernel
theorem tested1549 : Done 1549 1551 := lane at1549
theorem at1551 : batch kept 1551 2 = true := by decide +kernel
theorem tested1551 : Done 1551 1553 := lane at1551
theorem at1553 : batch kept 1553 2 = true := by decide +kernel
theorem tested1553 : Done 1553 1555 := lane at1553
theorem at1555 : job kept 1555 = true := by decide +kernel
theorem tested1555 : Done 1555 1556 := one at1555
theorem at1556 : batch kept 1556 2 = true := by decide +kernel
theorem tested1556 : Done 1556 1558 := lane at1556
theorem at1558 : batch kept 1558 2 = true := by decide +kernel
theorem tested1558 : Done 1558 1560 := lane at1558
theorem at1560 : job kept 1560 = true := by decide +kernel
theorem tested1560 : Done 1560 1561 := one at1560
theorem at1561 : job kept 1561 = true := by decide +kernel
theorem tested1561 : Done 1561 1562 := one at1561
theorem at1562 : batch kept 1562 2 = true := by decide +kernel
theorem tested1562 : Done 1562 1564 := lane at1562
theorem at1564 : job kept 1564 = true := by decide +kernel
theorem tested1564 : Done 1564 1565 := one at1564
theorem at1565 : batch kept 1565 3 = true := by decide +kernel
theorem tested1565 : Done 1565 1568 := lane at1565
theorem at1568 : job kept 1568 = true := by decide +kernel
theorem tested1568 : Done 1568 1569 := one at1568
theorem at1569 : job kept 1569 = true := by decide +kernel
theorem tested1569 : Done 1569 1570 := one at1569
theorem at1570 : job kept 1570 = true := by decide +kernel
theorem tested1570 : Done 1570 1571 := one at1570
theorem at1571 : batch kept 1571 3 = true := by decide +kernel
theorem tested1571 : Done 1571 1574 := lane at1571
theorem at1574 : batch kept 1574 2 = true := by decide +kernel
theorem tested1574 : Done 1574 1576 := lane at1574
theorem at1576p0 : part 1576 0 = true := by decide +kernel
theorem at1576p1 : part 1576 1 = true := by decide +kernel
theorem at1576p2 : part 1576 2 = true := by decide +kernel
theorem at1576p3 : part 1576 3 = true := by decide +kernel
theorem tested1576 : Done 1576 1577 := one (join at1576p0 at1576p1 at1576p2 at1576p3)
theorem at1577 : batch kept 1577 2 = true := by decide +kernel
theorem tested1577 : Done 1577 1579 := lane at1577
theorem at1579 : batch kept 1579 2 = true := by decide +kernel
theorem tested1579 : Done 1579 1581 := lane at1579
theorem at1581 : job kept 1581 = true := by decide +kernel
theorem tested1581 : Done 1581 1582 := one at1581
theorem at1582 : batch kept 1582 2 = true := by decide +kernel
theorem tested1582 : Done 1582 1584 := lane at1582
theorem at1584 : job kept 1584 = true := by decide +kernel
theorem tested1584 : Done 1584 1585 := one at1584
theorem at1585 : job kept 1585 = true := by decide +kernel
theorem tested1585 : Done 1585 1586 := one at1585
theorem at1586 : batch kept 1586 2 = true := by decide +kernel
theorem tested1586 : Done 1586 1588 := lane at1586
theorem at1588 : job kept 1588 = true := by decide +kernel
theorem tested1588 : Done 1588 1589 := one at1588
theorem at1589 : batch kept 1589 2 = true := by decide +kernel
theorem tested1589 : Done 1589 1591 := lane at1589
theorem at1591 : batch kept 1591 2 = true := by decide +kernel
theorem tested1591 : Done 1591 1593 := lane at1591
theorem at1593 : job kept 1593 = true := by decide +kernel
theorem tested1593 : Done 1593 1594 := one at1593
theorem at1594 : job kept 1594 = true := by decide +kernel
theorem tested1594 : Done 1594 1595 := one at1594
theorem at1595 : batch kept 1595 2 = true := by decide +kernel
theorem tested1595 : Done 1595 1597 := lane at1595
theorem at1597 : batch kept 1597 3 = true := by decide +kernel
theorem tested1597 : Done 1597 1600 := lane at1597
theorem at1600 : job kept 1600 = true := by decide +kernel
theorem tested1600 : Done 1600 1601 := one at1600
theorem at1601 : batch kept 1601 3 = true := by decide +kernel
theorem tested1601 : Done 1601 1604 := lane at1601
theorem at1604 : batch kept 1604 2 = true := by decide +kernel
theorem tested1604 : Done 1604 1606 := lane at1604
theorem at1606 : job kept 1606 = true := by decide +kernel
theorem tested1606 : Done 1606 1607 := one at1606
theorem at1607 : batch kept 1607 2 = true := by decide +kernel
theorem tested1607 : Done 1607 1609 := lane at1607
theorem at1609p0 : part 1609 0 = true := by decide +kernel
theorem at1609p1 : part 1609 1 = true := by decide +kernel
theorem at1609p2 : part 1609 2 = true := by decide +kernel
theorem at1609p3 : part 1609 3 = true := by decide +kernel
theorem tested1609 : Done 1609 1610 := one (join at1609p0 at1609p1 at1609p2 at1609p3)
theorem at1610 : batch kept 1610 2 = true := by decide +kernel
theorem tested1610 : Done 1610 1612 := lane at1610
theorem at1612 : job kept 1612 = true := by decide +kernel
theorem tested1612 : Done 1612 1613 := one at1612
theorem at1613 : batch kept 1613 3 = true := by decide +kernel
theorem tested1613 : Done 1613 1616 := lane at1613
theorem at1616 : job kept 1616 = true := by decide +kernel
theorem tested1616 : Done 1616 1617 := one at1616
theorem at1617 : job kept 1617 = true := by decide +kernel
theorem tested1617 : Done 1617 1618 := one at1617
theorem at1618 : batch kept 1618 2 = true := by decide +kernel
theorem tested1618 : Done 1618 1620 := lane at1618
theorem at1620 : job kept 1620 = true := by decide +kernel
theorem tested1620 : Done 1620 1621 := one at1620
theorem at1621 : batch kept 1621 3 = true := by decide +kernel
theorem tested1621 : Done 1621 1624 := lane at1621
theorem at1624 : job kept 1624 = true := by decide +kernel
theorem tested1624 : Done 1624 1625 := one at1624
theorem at1625 : job kept 1625 = true := by decide +kernel
theorem tested1625 : Done 1625 1626 := one at1625
theorem at1626 : job kept 1626 = true := by decide +kernel
theorem tested1626 : Done 1626 1627 := one at1626
theorem at1627 : batch kept 1627 3 = true := by decide +kernel
theorem tested1627 : Done 1627 1630 := lane at1627
theorem at1630 : job kept 1630 = true := by decide +kernel
theorem tested1630 : Done 1630 1631 := one at1630
theorem at1631 : batch kept 1631 2 = true := by decide +kernel
theorem tested1631 : Done 1631 1633 := lane at1631
theorem at1633 : job kept 1633 = true := by decide +kernel
theorem tested1633 : Done 1633 1634 := one at1633
theorem at1634 : batch kept 1634 2 = true := by decide +kernel
theorem tested1634 : Done 1634 1636 := lane at1634
theorem at1636 : job kept 1636 = true := by decide +kernel
theorem tested1636 : Done 1636 1637 := one at1636
theorem at1637 : batch kept 1637 2 = true := by decide +kernel
theorem tested1637 : Done 1637 1639 := lane at1637
theorem at1639 : job kept 1639 = true := by decide +kernel
theorem tested1639 : Done 1639 1640 := one at1639
theorem at1640 : job kept 1640 = true := by decide +kernel
theorem tested1640 : Done 1640 1641 := one at1640
theorem at1641 : job kept 1641 = true := by decide +kernel
theorem tested1641 : Done 1641 1642 := one at1641
theorem at1642 : batch kept 1642 2 = true := by decide +kernel
theorem tested1642 : Done 1642 1644 := lane at1642
theorem at1644 : job kept 1644 = true := by decide +kernel
theorem tested1644 : Done 1644 1645 := one at1644
theorem at1645 : batch kept 1645 3 = true := by decide +kernel
theorem tested1645 : Done 1645 1648 := lane at1645
theorem at1648 : job kept 1648 = true := by decide +kernel
theorem tested1648 : Done 1648 1649 := one at1648
theorem at1649 : batch kept 1649 2 = true := by decide +kernel
theorem tested1649 : Done 1649 1651 := lane at1649
theorem at1651 : batch kept 1651 2 = true := by decide +kernel
theorem tested1651 : Done 1651 1653 := lane at1651
theorem at1653 : job kept 1653 = true := by decide +kernel
theorem tested1653 : Done 1653 1654 := one at1653
theorem at1654 : job kept 1654 = true := by decide +kernel
theorem tested1654 : Done 1654 1655 := one at1654
theorem at1655 : batch kept 1655 2 = true := by decide +kernel
theorem tested1655 : Done 1655 1657 := lane at1655
theorem at1657 : job kept 1657 = true := by decide +kernel
theorem tested1657 : Done 1657 1658 := one at1657
theorem at1658 : batch kept 1658 2 = true := by decide +kernel
theorem tested1658 : Done 1658 1660 := lane at1658
theorem at1660 : job kept 1660 = true := by decide +kernel
theorem tested1660 : Done 1660 1661 := one at1660
theorem at1661 : batch kept 1661 4 = true := by decide +kernel
theorem tested1661 : Done 1661 1665 := lane at1661
theorem at1665 : job kept 1665 = true := by decide +kernel
theorem tested1665 : Done 1665 1666 := one at1665
theorem at1666 : job kept 1666 = true := by decide +kernel
theorem tested1666 : Done 1666 1667 := one at1666
theorem at1667 : batch kept 1667 2 = true := by decide +kernel
theorem tested1667 : Done 1667 1669 := lane at1667
theorem at1669 : batch kept 1669 3 = true := by decide +kernel
theorem tested1669 : Done 1669 1672 := lane at1669
theorem at1672 : job kept 1672 = true := by decide +kernel
theorem tested1672 : Done 1672 1673 := one at1672
theorem at1673 : job kept 1673 = true := by decide +kernel
theorem tested1673 : Done 1673 1674 := one at1673
theorem at1674 : job kept 1674 = true := by decide +kernel
theorem tested1674 : Done 1674 1675 := one at1674
theorem at1675 : batch kept 1675 2 = true := by decide +kernel
theorem tested1675 : Done 1675 1677 := lane at1675
theorem at1677 : batch kept 1677 3 = true := by decide +kernel
theorem tested1677 : Done 1677 1680 := lane at1677
theorem at1680 : job kept 1680 = true := by decide +kernel
theorem tested1680 : Done 1680 1681 := one at1680
theorem at1681p0 : part 1681 0 = true := by decide +kernel
theorem at1681p1 : part 1681 1 = true := by decide +kernel
theorem at1681p2 : part 1681 2 = true := by decide +kernel
theorem at1681p3 : part 1681 3 = true := by decide +kernel
theorem tested1681 : Done 1681 1682 := one (join at1681p0 at1681p1 at1681p2 at1681p3)
theorem at1682 : batch kept 1682 2 = true := by decide +kernel
theorem tested1682 : Done 1682 1684 := lane at1682
theorem at1684 : job kept 1684 = true := by decide +kernel
theorem tested1684 : Done 1684 1685 := one at1684
theorem at1685 : batch kept 1685 2 = true := by decide +kernel
theorem tested1685 : Done 1685 1687 := lane at1685
theorem at1687 : batch kept 1687 2 = true := by decide +kernel
theorem tested1687 : Done 1687 1689 := lane at1687
theorem at1689p0 : part 1689 0 = true := by decide +kernel
theorem at1689p1 : part 1689 1 = true := by decide +kernel
theorem at1689p2 : part 1689 2 = true := by decide +kernel
theorem at1689p3 : part 1689 3 = true := by decide +kernel
theorem tested1689 : Done 1689 1690 := one (join at1689p0 at1689p1 at1689p2 at1689p3)
theorem at1690 : batch kept 1690 2 = true := by decide +kernel
theorem tested1690 : Done 1690 1692 := lane at1690
theorem at1692 : batch kept 1692 3 = true := by decide +kernel
theorem tested1692 : Done 1692 1695 := lane at1692
theorem at1695 : job kept 1695 = true := by decide +kernel
theorem tested1695 : Done 1695 1696 := one at1695
theorem at1696p0 : part 1696 0 = true := by decide +kernel
theorem at1696p1 : part 1696 1 = true := by decide +kernel
theorem at1696p2 : part 1696 2 = true := by decide +kernel
theorem at1696p3 : part 1696 3 = true := by decide +kernel
theorem tested1696 : Done 1696 1697 := one (join at1696p0 at1696p1 at1696p2 at1696p3)
theorem at1697 : batch kept 1697 2 = true := by decide +kernel
theorem tested1697 : Done 1697 1699 := lane at1697
theorem at1699 : batch kept 1699 2 = true := by decide +kernel
theorem tested1699 : Done 1699 1701 := lane at1699
theorem at1701 : job kept 1701 = true := by decide +kernel
theorem tested1701 : Done 1701 1702 := one at1701
theorem at1702 : batch kept 1702 2 = true := by decide +kernel
theorem tested1702 : Done 1702 1704 := lane at1702
theorem at1704 : job kept 1704 = true := by decide +kernel
theorem tested1704 : Done 1704 1705 := one at1704
theorem at1705 : job kept 1705 = true := by decide +kernel
theorem tested1705 : Done 1705 1706 := one at1705
theorem at1706 : batch kept 1706 2 = true := by decide +kernel
theorem tested1706 : Done 1706 1708 := lane at1706
theorem at1708 : batch kept 1708 2 = true := by decide +kernel
theorem tested1708 : Done 1708 1710 := lane at1708
theorem at1710 : job kept 1710 = true := by decide +kernel
theorem tested1710 : Done 1710 1711 := one at1710
theorem at1711 : batch kept 1711 2 = true := by decide +kernel
theorem tested1711 : Done 1711 1713 := lane at1711
theorem at1713 : job kept 1713 = true := by decide +kernel
theorem tested1713 : Done 1713 1714 := one at1713
theorem at1714 : job kept 1714 = true := by decide +kernel
theorem tested1714 : Done 1714 1715 := one at1714
theorem at1715 : job kept 1715 = true := by decide +kernel
theorem tested1715 : Done 1715 1716 := one at1715
theorem at1716 : job kept 1716 = true := by decide +kernel
theorem tested1716 : Done 1716 1717 := one at1716
theorem at1717 : batch kept 1717 3 = true := by decide +kernel
theorem tested1717 : Done 1717 1720 := lane at1717
theorem at1720 : job kept 1720 = true := by decide +kernel
theorem tested1720 : Done 1720 1721 := one at1720
theorem at1721 : batch kept 1721 2 = true := by decide +kernel
theorem tested1721 : Done 1721 1723 := lane at1721
theorem at1723 : batch kept 1723 2 = true := by decide +kernel
theorem tested1723 : Done 1723 1725 := lane at1723
theorem at1725 : job kept 1725 = true := by decide +kernel
theorem tested1725 : Done 1725 1726 := one at1725
theorem at1726 : job kept 1726 = true := by decide +kernel
theorem tested1726 : Done 1726 1727 := one at1726
theorem at1727 : batch kept 1727 2 = true := by decide +kernel
theorem tested1727 : Done 1727 1729 := lane at1727
theorem at1729p0 : part 1729 0 = true := by decide +kernel
theorem at1729p1 : part 1729 1 = true := by decide +kernel
theorem at1729p2 : part 1729 2 = true := by decide +kernel
theorem at1729p3 : part 1729 3 = true := by decide +kernel
theorem tested1729 : Done 1729 1730 := one (join at1729p0 at1729p1 at1729p2 at1729p3)
theorem at1730 : batch kept 1730 2 = true := by decide +kernel
theorem tested1730 : Done 1730 1732 := lane at1730
theorem at1732 : batch kept 1732 2 = true := by decide +kernel
theorem tested1732 : Done 1732 1734 := lane at1732
theorem at1734 : job kept 1734 = true := by decide +kernel
theorem tested1734 : Done 1734 1735 := one at1734
theorem at1735 : batch kept 1735 2 = true := by decide +kernel
theorem tested1735 : Done 1735 1737 := lane at1735
theorem at1737 : job kept 1737 = true := by decide +kernel
theorem tested1737 : Done 1737 1738 := one at1737
theorem at1738 : batch kept 1738 2 = true := by decide +kernel
theorem tested1738 : Done 1738 1740 := lane at1738
theorem at1740 : job kept 1740 = true := by decide +kernel
theorem tested1740 : Done 1740 1741 := one at1740
theorem at1741 : batch kept 1741 3 = true := by decide +kernel
theorem tested1741 : Done 1741 1744 := lane at1741
theorem at1744p0 : part 1744 0 = true := by decide +kernel
theorem at1744p1 : part 1744 1 = true := by decide +kernel
theorem at1744p2 : part 1744 2 = true := by decide +kernel
theorem at1744p3 : part 1744 3 = true := by decide +kernel
theorem tested1744 : Done 1744 1745 := one (join at1744p0 at1744p1 at1744p2 at1744p3)
theorem at1745 : batch kept 1745 2 = true := by decide +kernel
theorem tested1745 : Done 1745 1747 := lane at1745
theorem at1747 : batch kept 1747 3 = true := by decide +kernel
theorem tested1747 : Done 1747 1750 := lane at1747
theorem at1750 : batch kept 1750 2 = true := by decide +kernel
theorem tested1750 : Done 1750 1752 := lane at1750
theorem at1752 : job kept 1752 = true := by decide +kernel
theorem tested1752 : Done 1752 1753 := one at1752
theorem at1753 : job kept 1753 = true := by decide +kernel
theorem tested1753 : Done 1753 1754 := one at1753
theorem at1754 : batch kept 1754 2 = true := by decide +kernel
theorem tested1754 : Done 1754 1756 := lane at1754
theorem at1756p0 : part 1756 0 = true := by decide +kernel
theorem at1756p1 : part 1756 1 = true := by decide +kernel
theorem at1756p2 : part 1756 2 = true := by decide +kernel
theorem at1756p3 : part 1756 3 = true := by decide +kernel
theorem tested1756 : Done 1756 1757 := one (join at1756p0 at1756p1 at1756p2 at1756p3)
theorem at1757 : batch kept 1757 2 = true := by decide +kernel
theorem tested1757 : Done 1757 1759 := lane at1757
theorem at1759 : job kept 1759 = true := by decide +kernel
theorem tested1759 : Done 1759 1760 := one at1759
theorem at1760 : job kept 1760 = true := by decide +kernel
theorem tested1760 : Done 1760 1761 := one at1760
theorem at1761 : job kept 1761 = true := by decide +kernel
theorem tested1761 : Done 1761 1762 := one at1761
theorem at1762 : batch kept 1762 2 = true := by decide +kernel
theorem tested1762 : Done 1762 1764 := lane at1762
theorem at1764 : job kept 1764 = true := by decide +kernel
theorem tested1764 : Done 1764 1765 := one at1764
theorem at1765 : batch kept 1765 2 = true := by decide +kernel
theorem tested1765 : Done 1765 1767 := lane at1765
theorem at1767 : batch kept 1767 2 = true := by decide +kernel
theorem tested1767 : Done 1767 1769 := lane at1767
theorem at1769 : job kept 1769 = true := by decide +kernel
theorem tested1769 : Done 1769 1770 := one at1769
theorem at1770 : job kept 1770 = true := by decide +kernel
theorem tested1770 : Done 1770 1771 := one at1770
theorem at1771 : batch kept 1771 3 = true := by decide +kernel
theorem tested1771 : Done 1771 1774 := lane at1771
theorem at1774 : job kept 1774 = true := by decide +kernel
theorem tested1774 : Done 1774 1775 := one at1774
theorem at1775 : batch kept 1775 2 = true := by decide +kernel
theorem tested1775 : Done 1775 1777 := lane at1775
theorem at1777 : job kept 1777 = true := by decide +kernel
theorem tested1777 : Done 1777 1778 := one at1777
theorem at1778 : batch kept 1778 2 = true := by decide +kernel
theorem tested1778 : Done 1778 1780 := lane at1778
theorem at1780p0 : part 1780 0 = true := by decide +kernel
theorem at1780p1 : part 1780 1 = true := by decide +kernel
theorem at1780p2 : part 1780 2 = true := by decide +kernel
theorem at1780p3 : part 1780 3 = true := by decide +kernel
theorem tested1780 : Done 1780 1781 := one (join at1780p0 at1780p1 at1780p2 at1780p3)
theorem at1781 : batch kept 1781 3 = true := by decide +kernel
theorem tested1781 : Done 1781 1784 := lane at1781
theorem at1784 : job kept 1784 = true := by decide +kernel
theorem tested1784 : Done 1784 1785 := one at1784
theorem at1785 : job kept 1785 = true := by decide +kernel
theorem tested1785 : Done 1785 1786 := one at1785
theorem at1786 : job kept 1786 = true := by decide +kernel
theorem tested1786 : Done 1786 1787 := one at1786
theorem at1787 : batch kept 1787 2 = true := by decide +kernel
theorem tested1787 : Done 1787 1789 := lane at1787
theorem at1789 : batch kept 1789 2 = true := by decide +kernel
theorem tested1789 : Done 1789 1791 := lane at1789
theorem at1791 : job kept 1791 = true := by decide +kernel
theorem tested1791 : Done 1791 1792 := one at1791
theorem at1792 : job kept 1792 = true := by decide +kernel
theorem tested1792 : Done 1792 1793 := one at1792
theorem at1793 : job kept 1793 = true := by decide +kernel
theorem tested1793 : Done 1793 1794 := one at1793
theorem at1794 : job kept 1794 = true := by decide +kernel
theorem tested1794 : Done 1794 1795 := one at1794
theorem at1795 : batch kept 1795 3 = true := by decide +kernel
theorem tested1795 : Done 1795 1798 := lane at1795
theorem at1798 : batch kept 1798 2 = true := by decide +kernel
theorem tested1798 : Done 1798 1800 := lane at1798
theorem at1800 : job kept 1800 = true := by decide +kernel
theorem tested1800 : Done 1800 1801 := one at1800
theorem at1801p0 : part 1801 0 = true := by decide +kernel
theorem at1801p1 : part 1801 1 = true := by decide +kernel
theorem at1801p2 : part 1801 2 = true := by decide +kernel
theorem at1801p3 : part 1801 3 = true := by decide +kernel
theorem tested1801 : Done 1801 1802 := one (join at1801p0 at1801p1 at1801p2 at1801p3)
theorem at1802 : batch kept 1802 2 = true := by decide +kernel
theorem tested1802 : Done 1802 1804 := lane at1802
theorem at1804 : job kept 1804 = true := by decide +kernel
theorem tested1804 : Done 1804 1805 := one at1804
theorem at1805 : batch kept 1805 2 = true := by decide +kernel
theorem tested1805 : Done 1805 1807 := lane at1805
theorem at1807 : batch kept 1807 2 = true := by decide +kernel
theorem tested1807 : Done 1807 1809 := lane at1807
theorem at1809 : job kept 1809 = true := by decide +kernel
theorem tested1809 : Done 1809 1810 := one at1809
theorem at1810 : batch kept 1810 2 = true := by decide +kernel
theorem tested1810 : Done 1810 1812 := lane at1810
theorem at1812 : job kept 1812 = true := by decide +kernel
theorem tested1812 : Done 1812 1813 := one at1812
theorem at1813 : batch kept 1813 3 = true := by decide +kernel
theorem tested1813 : Done 1813 1816 := lane at1813
theorem at1816 : job kept 1816 = true := by decide +kernel
theorem tested1816 : Done 1816 1817 := one at1816
theorem at1817 : batch kept 1817 2 = true := by decide +kernel
theorem tested1817 : Done 1817 1819 := lane at1817
theorem at1819 : job kept 1819 = true := by decide +kernel
theorem tested1819 : Done 1819 1820 := one at1819
theorem at1820 : batch kept 1820 2 = true := by decide +kernel
theorem tested1820 : Done 1820 1822 := lane at1820
theorem at1822 : batch kept 1822 2 = true := by decide +kernel
theorem tested1822 : Done 1822 1824 := lane at1822
theorem at1824 : job kept 1824 = true := by decide +kernel
theorem tested1824 : Done 1824 1825 := one at1824
theorem at1825 : job kept 1825 = true := by decide +kernel
theorem tested1825 : Done 1825 1826 := one at1825
theorem at1826 : batch kept 1826 2 = true := by decide +kernel
theorem tested1826 : Done 1826 1828 := lane at1826
theorem at1828 : job kept 1828 = true := by decide +kernel
theorem tested1828 : Done 1828 1829 := one at1828
theorem at1829 : batch kept 1829 2 = true := by decide +kernel
theorem tested1829 : Done 1829 1831 := lane at1829
theorem at1831 : batch kept 1831 2 = true := by decide +kernel
theorem tested1831 : Done 1831 1833 := lane at1831
theorem at1833 : job kept 1833 = true := by decide +kernel
theorem tested1833 : Done 1833 1834 := one at1833
theorem at1834 : job kept 1834 = true := by decide +kernel
theorem tested1834 : Done 1834 1835 := one at1834
theorem at1835 : job kept 1835 = true := by decide +kernel
theorem tested1835 : Done 1835 1836 := one at1835
theorem at1836 : job kept 1836 = true := by decide +kernel
theorem tested1836 : Done 1836 1837 := one at1836
theorem at1837 : batch kept 1837 3 = true := by decide +kernel
theorem tested1837 : Done 1837 1840 := lane at1837
theorem at1840 : job kept 1840 = true := by decide +kernel
theorem tested1840 : Done 1840 1841 := one at1840
theorem at1841 : batch kept 1841 2 = true := by decide +kernel
theorem tested1841 : Done 1841 1843 := lane at1841
theorem at1843 : batch kept 1843 3 = true := by decide +kernel
theorem tested1843 : Done 1843 1846 := lane at1843
theorem at1846 : job kept 1846 = true := by decide +kernel
theorem tested1846 : Done 1846 1847 := one at1846
theorem at1847 : batch kept 1847 2 = true := by decide +kernel
theorem tested1847 : Done 1847 1849 := lane at1847
theorem at1849p0 : part 1849 0 = true := by decide +kernel
theorem at1849p1 : part 1849 1 = true := by decide +kernel
theorem at1849p2 : part 1849 2 = true := by decide +kernel
theorem at1849p3 : part 1849 3 = true := by decide +kernel
theorem tested1849 : Done 1849 1850 := one (join at1849p0 at1849p1 at1849p2 at1849p3)
theorem at1850 : batch kept 1850 2 = true := by decide +kernel
theorem tested1850 : Done 1850 1852 := lane at1850
theorem at1852 : batch kept 1852 2 = true := by decide +kernel
theorem tested1852 : Done 1852 1854 := lane at1852
theorem at1854 : job kept 1854 = true := by decide +kernel
theorem tested1854 : Done 1854 1855 := one at1854
theorem at1855 : batch kept 1855 2 = true := by decide +kernel
theorem tested1855 : Done 1855 1857 := lane at1855
theorem at1857 : job kept 1857 = true := by decide +kernel
theorem tested1857 : Done 1857 1858 := one at1857
theorem at1858 : batch kept 1858 2 = true := by decide +kernel
theorem tested1858 : Done 1858 1860 := lane at1858
theorem at1860 : job kept 1860 = true := by decide +kernel
theorem tested1860 : Done 1860 1861 := one at1860
theorem at1861 : batch kept 1861 2 = true := by decide +kernel
theorem tested1861 : Done 1861 1863 := lane at1861
theorem at1863 : job kept 1863 = true := by decide +kernel
theorem tested1863 : Done 1863 1864 := one at1863
theorem at1864p0 : part 1864 0 = true := by decide +kernel
theorem at1864p1 : part 1864 1 = true := by decide +kernel
theorem at1864p2 : part 1864 2 = true := by decide +kernel
theorem at1864p3 : part 1864 3 = true := by decide +kernel
theorem tested1864 : Done 1864 1865 := one (join at1864p0 at1864p1 at1864p2 at1864p3)
theorem at1865 : batch kept 1865 2 = true := by decide +kernel
theorem tested1865 : Done 1865 1867 := lane at1865
theorem at1867 : batch kept 1867 3 = true := by decide +kernel
theorem tested1867 : Done 1867 1870 := lane at1867
theorem at1870 : job kept 1870 = true := by decide +kernel
theorem tested1870 : Done 1870 1871 := one at1870
theorem at1871 : batch kept 1871 2 = true := by decide +kernel
theorem tested1871 : Done 1871 1873 := lane at1871
theorem at1873 : job kept 1873 = true := by decide +kernel
theorem tested1873 : Done 1873 1874 := one at1873
theorem at1874 : batch kept 1874 2 = true := by decide +kernel
theorem tested1874 : Done 1874 1876 := lane at1874
theorem at1876 : job kept 1876 = true := by decide +kernel
theorem tested1876 : Done 1876 1877 := one at1876
theorem at1877 : batch kept 1877 2 = true := by decide +kernel
theorem tested1877 : Done 1877 1879 := lane at1877
theorem at1879 : batch kept 1879 2 = true := by decide +kernel
theorem tested1879 : Done 1879 1881 := lane at1879
theorem at1881 : job kept 1881 = true := by decide +kernel
theorem tested1881 : Done 1881 1882 := one at1881
theorem at1882 : batch kept 1882 2 = true := by decide +kernel
theorem tested1882 : Done 1882 1884 := lane at1882
theorem at1884 : job kept 1884 = true := by decide +kernel
theorem tested1884 : Done 1884 1885 := one at1884
theorem at1885 : batch kept 1885 2 = true := by decide +kernel
theorem tested1885 : Done 1885 1887 := lane at1885
theorem at1887 : batch kept 1887 2 = true := by decide +kernel
theorem tested1887 : Done 1887 1889 := lane at1887
theorem at1889 : job kept 1889 = true := by decide +kernel
theorem tested1889 : Done 1889 1890 := one at1889
theorem at1890 : job kept 1890 = true := by decide +kernel
theorem tested1890 : Done 1890 1891 := one at1890
theorem at1891 : job kept 1891 = true := by decide +kernel
theorem tested1891 : Done 1891 1892 := one at1891
theorem at1892 : batch kept 1892 2 = true := by decide +kernel
theorem tested1892 : Done 1892 1894 := lane at1892
theorem at1894 : job kept 1894 = true := by decide +kernel
theorem tested1894 : Done 1894 1895 := one at1894
theorem at1895 : job kept 1895 = true := by decide +kernel
theorem tested1895 : Done 1895 1896 := one at1895
theorem at1896 : job kept 1896 = true := by decide +kernel
theorem tested1896 : Done 1896 1897 := one at1896
theorem at1897 : job kept 1897 = true := by decide +kernel
theorem tested1897 : Done 1897 1898 := one at1897
theorem at1898 : batch kept 1898 2 = true := by decide +kernel
theorem tested1898 : Done 1898 1900 := lane at1898
theorem at1900 : job kept 1900 = true := by decide +kernel
theorem tested1900 : Done 1900 1901 := one at1900
theorem at1901 : batch kept 1901 3 = true := by decide +kernel
theorem tested1901 : Done 1901 1904 := lane at1901
theorem at1904 : job kept 1904 = true := by decide +kernel
theorem tested1904 : Done 1904 1905 := one at1904
theorem at1905 : job kept 1905 = true := by decide +kernel
theorem tested1905 : Done 1905 1906 := one at1905

theorem page1493 : Done 1493 1906 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested1493 tested1496) (pair tested1497 tested1498)) (pair (pair tested1500 tested1501) (pair tested1504 tested1505))) (pair (pair (pair tested1506 tested1507) (pair tested1510 tested1512)) (pair (pair tested1513 tested1514) (pair tested1516 tested1517)))) (pair (pair (pair (pair tested1519 tested1521) (pair tested1522 tested1524)) (pair (pair tested1525 tested1527) (pair tested1528 tested1529))) (pair (pair (pair tested1531 tested1534) (pair tested1535 tested1536)) (pair (pair tested1537 tested1538) (pair tested1540 tested1541))))) (pair (pair (pair (pair (pair tested1544 tested1545) (pair tested1546 tested1547)) (pair (pair tested1549 tested1551) (pair tested1553 tested1555))) (pair (pair (pair tested1556 tested1558) (pair tested1560 tested1561)) (pair (pair tested1562 tested1564) (pair tested1565 tested1568)))) (pair (pair (pair (pair tested1569 tested1570) (pair tested1571 tested1574)) (pair (pair tested1576 tested1577) (pair tested1579 tested1581))) (pair (pair (pair tested1582 tested1584) (pair tested1585 tested1586)) (pair (pair tested1588 tested1589) (pair tested1591 (pair tested1593 tested1594))))))) (pair (pair (pair (pair (pair (pair tested1595 tested1597) (pair tested1600 tested1601)) (pair (pair tested1604 tested1606) (pair tested1607 tested1609))) (pair (pair (pair tested1610 tested1612) (pair tested1613 tested1616)) (pair (pair tested1617 tested1618) (pair tested1620 tested1621)))) (pair (pair (pair (pair tested1624 tested1625) (pair tested1626 tested1627)) (pair (pair tested1630 tested1631) (pair tested1633 tested1634))) (pair (pair (pair tested1636 tested1637) (pair tested1639 tested1640)) (pair (pair tested1641 tested1642) (pair tested1644 (pair tested1645 tested1648)))))) (pair (pair (pair (pair (pair tested1649 tested1651) (pair tested1653 tested1654)) (pair (pair tested1655 tested1657) (pair tested1658 tested1660))) (pair (pair (pair tested1661 tested1665) (pair tested1666 tested1667)) (pair (pair tested1669 tested1672) (pair tested1673 tested1674)))) (pair (pair (pair (pair tested1675 tested1677) (pair tested1680 tested1681)) (pair (pair tested1682 tested1684) (pair tested1685 tested1687))) (pair (pair (pair tested1689 tested1690) (pair tested1692 tested1695)) (pair (pair tested1696 tested1697) (pair tested1699 (pair tested1701 tested1702)))))))) (pair (pair (pair (pair (pair (pair (pair tested1704 tested1705) (pair tested1706 tested1708)) (pair (pair tested1710 tested1711) (pair tested1713 tested1714))) (pair (pair (pair tested1715 tested1716) (pair tested1717 tested1720)) (pair (pair tested1721 tested1723) (pair tested1725 tested1726)))) (pair (pair (pair (pair tested1727 tested1729) (pair tested1730 tested1732)) (pair (pair tested1734 tested1735) (pair tested1737 tested1738))) (pair (pair (pair tested1740 tested1741) (pair tested1744 tested1745)) (pair (pair tested1747 tested1750) (pair tested1752 tested1753))))) (pair (pair (pair (pair (pair tested1754 tested1756) (pair tested1757 tested1759)) (pair (pair tested1760 tested1761) (pair tested1762 tested1764))) (pair (pair (pair tested1765 tested1767) (pair tested1769 tested1770)) (pair (pair tested1771 tested1774) (pair tested1775 tested1777)))) (pair (pair (pair (pair tested1778 tested1780) (pair tested1781 tested1784)) (pair (pair tested1785 tested1786) (pair tested1787 tested1789))) (pair (pair (pair tested1791 tested1792) (pair tested1793 tested1794)) (pair (pair tested1795 tested1798) (pair tested1800 (pair tested1801 tested1802))))))) (pair (pair (pair (pair (pair (pair tested1804 tested1805) (pair tested1807 tested1809)) (pair (pair tested1810 tested1812) (pair tested1813 tested1816))) (pair (pair (pair tested1817 tested1819) (pair tested1820 tested1822)) (pair (pair tested1824 tested1825) (pair tested1826 tested1828)))) (pair (pair (pair (pair tested1829 tested1831) (pair tested1833 tested1834)) (pair (pair tested1835 tested1836) (pair tested1837 tested1840))) (pair (pair (pair tested1841 tested1843) (pair tested1846 tested1847)) (pair (pair tested1849 tested1850) (pair tested1852 (pair tested1854 tested1855)))))) (pair (pair (pair (pair (pair tested1857 tested1858) (pair tested1860 tested1861)) (pair (pair tested1863 tested1864) (pair tested1865 tested1867))) (pair (pair (pair tested1870 tested1871) (pair tested1873 tested1874)) (pair (pair tested1876 tested1877) (pair tested1879 tested1881)))) (pair (pair (pair (pair tested1882 tested1884) (pair tested1885 tested1887)) (pair (pair tested1889 tested1890) (pair tested1891 tested1892))) (pair (pair (pair tested1894 tested1895) (pair tested1896 tested1897)) (pair (pair tested1898 tested1900) (pair tested1901 (pair tested1904 tested1905)))))))))

end A366724.Junco
#print axioms A366724.Junco.page1493
