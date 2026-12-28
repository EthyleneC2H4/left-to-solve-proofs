import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1756 : block 1756 5=true := by decide +kernel
theorem part1761 : block 1761 5=true := by decide +kernel
theorem part1766 : block 1766 6=true := by decide +kernel
theorem part1772 : block 1772 5=true := by decide +kernel
theorem part1777 : block 1777 5=true := by decide +kernel
theorem part1782 : block 1782 5=true := by decide +kernel
theorem part1787 : block 1787 5=true := by decide +kernel
theorem part1792 : block 1792 5=true := by decide +kernel
theorem part1797 : block 1797 5=true := by decide +kernel
theorem part1802 : block 1802 5=true := by decide +kernel
theorem part1807 : block 1807 5=true := by decide +kernel
theorem part1812 : block 1812 5=true := by decide +kernel
theorem part1817 : block 1817 5=true := by decide +kernel
theorem part1822 : block 1822 5=true := by decide +kernel
theorem part1827 : block 1827 5=true := by decide +kernel
theorem part1832 : block 1832 5=true := by decide +kernel
theorem part1837 : block 1837 5=true := by decide +kernel
theorem part1842 : block 1842 5=true := by decide +kernel
theorem part1847 : block 1847 5=true := by decide +kernel
theorem part1852 : block 1852 5=true := by decide +kernel
theorem part1857 : block 1857 5=true := by decide +kernel
theorem part1862 : block 1862 5=true := by decide +kernel
theorem part1867 : block 1867 5=true := by decide +kernel
theorem part1872 : block 1872 5=true := by decide +kernel

theorem range1756to1877 : Safe 1756 1877 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1756)
    (glue (section_ok part1761) (section_ok part1766)))
    (glue (section_ok part1772)
    (glue (section_ok part1777) (section_ok part1782))))
    (glue
    (glue (section_ok part1787)
    (glue (section_ok part1792) (section_ok part1797)))
    (glue (section_ok part1802)
    (glue (section_ok part1807) (section_ok part1812)))))
    (glue
    (glue
    (glue (section_ok part1817)
    (glue (section_ok part1822) (section_ok part1827)))
    (glue (section_ok part1832)
    (glue (section_ok part1837) (section_ok part1842))))
    (glue
    (glue (section_ok part1847)
    (glue (section_ok part1852) (section_ok part1857)))
    (glue (section_ok part1862)
    (glue (section_ok part1867) (section_ok part1872))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1756to1877
