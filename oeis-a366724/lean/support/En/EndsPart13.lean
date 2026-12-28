import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2357 : block 2357 5=true := by decide +kernel
theorem part2362 : block 2362 5=true := by decide +kernel
theorem part2367 : block 2367 5=true := by decide +kernel
theorem part2372 : block 2372 5=true := by decide +kernel
theorem part2377 : block 2377 5=true := by decide +kernel
theorem part2382 : block 2382 5=true := by decide +kernel
theorem part2387 : block 2387 5=true := by decide +kernel
theorem part2392 : block 2392 5=true := by decide +kernel
theorem part2397 : block 2397 5=true := by decide +kernel
theorem part2402 : block 2402 5=true := by decide +kernel
theorem part2407 : block 2407 5=true := by decide +kernel
theorem part2412 : block 2412 5=true := by decide +kernel
theorem part2417 : block 2417 5=true := by decide +kernel
theorem part2422 : block 2422 5=true := by decide +kernel
theorem part2427 : block 2427 5=true := by decide +kernel
theorem part2432 : block 2432 5=true := by decide +kernel
theorem part2437 : block 2437 5=true := by decide +kernel
theorem part2442 : block 2442 5=true := by decide +kernel
theorem part2447 : block 2447 5=true := by decide +kernel
theorem part2452 : block 2452 5=true := by decide +kernel
theorem part2457 : block 2457 5=true := by decide +kernel
theorem part2462 : block 2462 4=true := by decide +kernel
theorem part2466 : block 2466 5=true := by decide +kernel
theorem part2471 : block 2471 5=true := by decide +kernel

theorem range2357to2476 : Safe 2357 2476 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2357)
    (glue (section_ok part2362) (section_ok part2367)))
    (glue (section_ok part2372)
    (glue (section_ok part2377) (section_ok part2382))))
    (glue
    (glue (section_ok part2387)
    (glue (section_ok part2392) (section_ok part2397)))
    (glue (section_ok part2402)
    (glue (section_ok part2407) (section_ok part2412)))))
    (glue
    (glue
    (glue (section_ok part2417)
    (glue (section_ok part2422) (section_ok part2427)))
    (glue (section_ok part2432)
    (glue (section_ok part2437) (section_ok part2442))))
    (glue
    (glue (section_ok part2447)
    (glue (section_ok part2452) (section_ok part2457)))
    (glue (section_ok part2462)
    (glue (section_ok part2466) (section_ok part2471))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2357to2476
