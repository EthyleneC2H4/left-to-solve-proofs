import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1619 : block 1619 6=true := by decide +kernel
theorem part1625 : block 1625 6=true := by decide +kernel
theorem part1631 : block 1631 6=true := by decide +kernel
theorem part1637 : block 1637 6=true := by decide +kernel
theorem part1643 : block 1643 6=true := by decide +kernel
theorem part1649 : block 1649 6=true := by decide +kernel
theorem part1655 : block 1655 6=true := by decide +kernel
theorem part1661 : block 1661 6=true := by decide +kernel
theorem part1667 : block 1667 6=true := by decide +kernel
theorem part1673 : block 1673 6=true := by decide +kernel
theorem part1679 : block 1679 6=true := by decide +kernel
theorem part1685 : block 1685 6=true := by decide +kernel
theorem part1691 : block 1691 6=true := by decide +kernel
theorem part1697 : block 1697 6=true := by decide +kernel
theorem part1703 : block 1703 5=true := by decide +kernel
theorem part1708 : block 1708 6=true := by decide +kernel
theorem part1714 : block 1714 5=true := by decide +kernel
theorem part1719 : block 1719 6=true := by decide +kernel
theorem part1725 : block 1725 5=true := by decide +kernel
theorem part1730 : block 1730 6=true := by decide +kernel
theorem part1736 : block 1736 5=true := by decide +kernel
theorem part1741 : block 1741 5=true := by decide +kernel
theorem part1746 : block 1746 5=true := by decide +kernel
theorem part1751 : block 1751 5=true := by decide +kernel

theorem range1619to1756 : Safe 1619 1756 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1619)
    (glue (section_ok part1625) (section_ok part1631)))
    (glue (section_ok part1637)
    (glue (section_ok part1643) (section_ok part1649))))
    (glue
    (glue (section_ok part1655)
    (glue (section_ok part1661) (section_ok part1667)))
    (glue (section_ok part1673)
    (glue (section_ok part1679) (section_ok part1685)))))
    (glue
    (glue
    (glue (section_ok part1691)
    (glue (section_ok part1697) (section_ok part1703)))
    (glue (section_ok part1708)
    (glue (section_ok part1714) (section_ok part1719))))
    (glue
    (glue (section_ok part1725)
    (glue (section_ok part1730) (section_ok part1736)))
    (glue (section_ok part1741)
    (glue (section_ok part1746) (section_ok part1751))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1619to1756
