import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2117 : block 2117 5=true := by decide +kernel
theorem part2122 : block 2122 5=true := by decide +kernel
theorem part2127 : block 2127 5=true := by decide +kernel
theorem part2132 : block 2132 5=true := by decide +kernel
theorem part2137 : block 2137 5=true := by decide +kernel
theorem part2142 : block 2142 5=true := by decide +kernel
theorem part2147 : block 2147 5=true := by decide +kernel
theorem part2152 : block 2152 5=true := by decide +kernel
theorem part2157 : block 2157 5=true := by decide +kernel
theorem part2162 : block 2162 5=true := by decide +kernel
theorem part2167 : block 2167 5=true := by decide +kernel
theorem part2172 : block 2172 5=true := by decide +kernel
theorem part2177 : block 2177 5=true := by decide +kernel
theorem part2182 : block 2182 5=true := by decide +kernel
theorem part2187 : block 2187 5=true := by decide +kernel
theorem part2192 : block 2192 5=true := by decide +kernel
theorem part2197 : block 2197 5=true := by decide +kernel
theorem part2202 : block 2202 5=true := by decide +kernel
theorem part2207 : block 2207 5=true := by decide +kernel
theorem part2212 : block 2212 5=true := by decide +kernel
theorem part2217 : block 2217 5=true := by decide +kernel
theorem part2222 : block 2222 5=true := by decide +kernel
theorem part2227 : block 2227 5=true := by decide +kernel
theorem part2232 : block 2232 5=true := by decide +kernel

theorem range2117to2237 : Safe 2117 2237 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2117)
    (glue (section_ok part2122) (section_ok part2127)))
    (glue (section_ok part2132)
    (glue (section_ok part2137) (section_ok part2142))))
    (glue
    (glue (section_ok part2147)
    (glue (section_ok part2152) (section_ok part2157)))
    (glue (section_ok part2162)
    (glue (section_ok part2167) (section_ok part2172)))))
    (glue
    (glue
    (glue (section_ok part2177)
    (glue (section_ok part2182) (section_ok part2187)))
    (glue (section_ok part2192)
    (glue (section_ok part2197) (section_ok part2202))))
    (glue
    (glue (section_ok part2207)
    (glue (section_ok part2212) (section_ok part2217)))
    (glue (section_ok part2222)
    (glue (section_ok part2227) (section_ok part2232))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2117to2237
