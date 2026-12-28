import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1997 : block 1997 5=true := by decide +kernel
theorem part2002 : block 2002 5=true := by decide +kernel
theorem part2007 : block 2007 5=true := by decide +kernel
theorem part2012 : block 2012 5=true := by decide +kernel
theorem part2017 : block 2017 5=true := by decide +kernel
theorem part2022 : block 2022 5=true := by decide +kernel
theorem part2027 : block 2027 5=true := by decide +kernel
theorem part2032 : block 2032 5=true := by decide +kernel
theorem part2037 : block 2037 5=true := by decide +kernel
theorem part2042 : block 2042 5=true := by decide +kernel
theorem part2047 : block 2047 5=true := by decide +kernel
theorem part2052 : block 2052 5=true := by decide +kernel
theorem part2057 : block 2057 5=true := by decide +kernel
theorem part2062 : block 2062 5=true := by decide +kernel
theorem part2067 : block 2067 5=true := by decide +kernel
theorem part2072 : block 2072 5=true := by decide +kernel
theorem part2077 : block 2077 5=true := by decide +kernel
theorem part2082 : block 2082 5=true := by decide +kernel
theorem part2087 : block 2087 5=true := by decide +kernel
theorem part2092 : block 2092 5=true := by decide +kernel
theorem part2097 : block 2097 5=true := by decide +kernel
theorem part2102 : block 2102 5=true := by decide +kernel
theorem part2107 : block 2107 5=true := by decide +kernel
theorem part2112 : block 2112 5=true := by decide +kernel

theorem range1997to2117 : Safe 1997 2117 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1997)
    (glue (section_ok part2002) (section_ok part2007)))
    (glue (section_ok part2012)
    (glue (section_ok part2017) (section_ok part2022))))
    (glue
    (glue (section_ok part2027)
    (glue (section_ok part2032) (section_ok part2037)))
    (glue (section_ok part2042)
    (glue (section_ok part2047) (section_ok part2052)))))
    (glue
    (glue
    (glue (section_ok part2057)
    (glue (section_ok part2062) (section_ok part2067)))
    (glue (section_ok part2072)
    (glue (section_ok part2077) (section_ok part2082))))
    (glue
    (glue (section_ok part2087)
    (glue (section_ok part2092) (section_ok part2097)))
    (glue (section_ok part2102)
    (glue (section_ok part2107) (section_ok part2112))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1997to2117
