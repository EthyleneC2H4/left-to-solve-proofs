import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2237 : block 2237 5=true := by decide +kernel
theorem part2242 : block 2242 5=true := by decide +kernel
theorem part2247 : block 2247 5=true := by decide +kernel
theorem part2252 : block 2252 5=true := by decide +kernel
theorem part2257 : block 2257 5=true := by decide +kernel
theorem part2262 : block 2262 5=true := by decide +kernel
theorem part2267 : block 2267 5=true := by decide +kernel
theorem part2272 : block 2272 5=true := by decide +kernel
theorem part2277 : block 2277 5=true := by decide +kernel
theorem part2282 : block 2282 5=true := by decide +kernel
theorem part2287 : block 2287 5=true := by decide +kernel
theorem part2292 : block 2292 5=true := by decide +kernel
theorem part2297 : block 2297 5=true := by decide +kernel
theorem part2302 : block 2302 5=true := by decide +kernel
theorem part2307 : block 2307 5=true := by decide +kernel
theorem part2312 : block 2312 5=true := by decide +kernel
theorem part2317 : block 2317 5=true := by decide +kernel
theorem part2322 : block 2322 5=true := by decide +kernel
theorem part2327 : block 2327 5=true := by decide +kernel
theorem part2332 : block 2332 5=true := by decide +kernel
theorem part2337 : block 2337 5=true := by decide +kernel
theorem part2342 : block 2342 5=true := by decide +kernel
theorem part2347 : block 2347 5=true := by decide +kernel
theorem part2352 : block 2352 5=true := by decide +kernel

theorem range2237to2357 : Safe 2237 2357 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2237)
    (glue (section_ok part2242) (section_ok part2247)))
    (glue (section_ok part2252)
    (glue (section_ok part2257) (section_ok part2262))))
    (glue
    (glue (section_ok part2267)
    (glue (section_ok part2272) (section_ok part2277)))
    (glue (section_ok part2282)
    (glue (section_ok part2287) (section_ok part2292)))))
    (glue
    (glue
    (glue (section_ok part2297)
    (glue (section_ok part2302) (section_ok part2307)))
    (glue (section_ok part2312)
    (glue (section_ok part2317) (section_ok part2322))))
    (glue
    (glue (section_ok part2327)
    (glue (section_ok part2332) (section_ok part2337)))
    (glue (section_ok part2342)
    (glue (section_ok part2347) (section_ok part2352))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2237to2357
