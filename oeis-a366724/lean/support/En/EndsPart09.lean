import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1877 : block 1877 5=true := by decide +kernel
theorem part1882 : block 1882 5=true := by decide +kernel
theorem part1887 : block 1887 5=true := by decide +kernel
theorem part1892 : block 1892 5=true := by decide +kernel
theorem part1897 : block 1897 5=true := by decide +kernel
theorem part1902 : block 1902 5=true := by decide +kernel
theorem part1907 : block 1907 5=true := by decide +kernel
theorem part1912 : block 1912 5=true := by decide +kernel
theorem part1917 : block 1917 5=true := by decide +kernel
theorem part1922 : block 1922 5=true := by decide +kernel
theorem part1927 : block 1927 5=true := by decide +kernel
theorem part1932 : block 1932 5=true := by decide +kernel
theorem part1937 : block 1937 5=true := by decide +kernel
theorem part1942 : block 1942 5=true := by decide +kernel
theorem part1947 : block 1947 5=true := by decide +kernel
theorem part1952 : block 1952 5=true := by decide +kernel
theorem part1957 : block 1957 5=true := by decide +kernel
theorem part1962 : block 1962 5=true := by decide +kernel
theorem part1967 : block 1967 5=true := by decide +kernel
theorem part1972 : block 1972 5=true := by decide +kernel
theorem part1977 : block 1977 5=true := by decide +kernel
theorem part1982 : block 1982 5=true := by decide +kernel
theorem part1987 : block 1987 5=true := by decide +kernel
theorem part1992 : block 1992 5=true := by decide +kernel

theorem range1877to1997 : Safe 1877 1997 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1877)
    (glue (section_ok part1882) (section_ok part1887)))
    (glue (section_ok part1892)
    (glue (section_ok part1897) (section_ok part1902))))
    (glue
    (glue (section_ok part1907)
    (glue (section_ok part1912) (section_ok part1917)))
    (glue (section_ok part1922)
    (glue (section_ok part1927) (section_ok part1932)))))
    (glue
    (glue
    (glue (section_ok part1937)
    (glue (section_ok part1942) (section_ok part1947)))
    (glue (section_ok part1952)
    (glue (section_ok part1957) (section_ok part1962))))
    (glue
    (glue (section_ok part1967)
    (glue (section_ok part1972) (section_ok part1977)))
    (glue (section_ok part1982)
    (glue (section_ok part1987) (section_ok part1992))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1877to1997
