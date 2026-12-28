import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2476 : block 2476 5=true := by decide +kernel
theorem part2481 : block 2481 5=true := by decide +kernel
theorem part2486 : block 2486 5=true := by decide +kernel
theorem part2491 : block 2491 5=true := by decide +kernel
theorem part2496 : block 2496 5=true := by decide +kernel
theorem part2501 : block 2501 5=true := by decide +kernel
theorem part2506 : block 2506 4=true := by decide +kernel
theorem part2510 : block 2510 5=true := by decide +kernel
theorem part2515 : block 2515 5=true := by decide +kernel
theorem part2520 : block 2520 5=true := by decide +kernel
theorem part2525 : block 2525 4=true := by decide +kernel
theorem part2529 : block 2529 5=true := by decide +kernel
theorem part2534 : block 2534 5=true := by decide +kernel
theorem part2539 : block 2539 5=true := by decide +kernel
theorem part2544 : block 2544 5=true := by decide +kernel
theorem part2549 : block 2549 5=true := by decide +kernel
theorem part2554 : block 2554 5=true := by decide +kernel
theorem part2559 : block 2559 5=true := by decide +kernel
theorem part2564 : block 2564 5=true := by decide +kernel
theorem part2569 : block 2569 5=true := by decide +kernel
theorem part2574 : block 2574 5=true := by decide +kernel
theorem part2579 : block 2579 4=true := by decide +kernel
theorem part2583 : block 2583 5=true := by decide +kernel
theorem part2588 : block 2588 4=true := by decide +kernel

theorem range2476to2592 : Safe 2476 2592 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2476)
    (glue (section_ok part2481) (section_ok part2486)))
    (glue (section_ok part2491)
    (glue (section_ok part2496) (section_ok part2501))))
    (glue
    (glue (section_ok part2506)
    (glue (section_ok part2510) (section_ok part2515)))
    (glue (section_ok part2520)
    (glue (section_ok part2525) (section_ok part2529)))))
    (glue
    (glue
    (glue (section_ok part2534)
    (glue (section_ok part2539) (section_ok part2544)))
    (glue (section_ok part2549)
    (glue (section_ok part2554) (section_ok part2559))))
    (glue
    (glue (section_ok part2564)
    (glue (section_ok part2569) (section_ok part2574)))
    (glue (section_ok part2579)
    (glue (section_ok part2583) (section_ok part2588))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2476to2592
