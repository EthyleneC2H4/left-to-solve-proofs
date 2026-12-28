import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2592 : block 2592 4=true := by decide +kernel
theorem part2596 : block 2596 4=true := by decide +kernel
theorem part2600 : block 2600 4=true := by decide +kernel
theorem part2604 : block 2604 5=true := by decide +kernel
theorem part2609 : block 2609 4=true := by decide +kernel
theorem part2613 : block 2613 4=true := by decide +kernel
theorem part2617 : block 2617 4=true := by decide +kernel
theorem part2621 : block 2621 4=true := by decide +kernel
theorem part2625 : block 2625 5=true := by decide +kernel
theorem part2630 : block 2630 5=true := by decide +kernel
theorem part2635 : block 2635 4=true := by decide +kernel
theorem part2639 : block 2639 4=true := by decide +kernel
theorem part2643 : block 2643 4=true := by decide +kernel
theorem part2647 : block 2647 5=true := by decide +kernel
theorem part2652 : block 2652 4=true := by decide +kernel
theorem part2656 : block 2656 4=true := by decide +kernel
theorem part2660 : block 2660 5=true := by decide +kernel
theorem part2665 : block 2665 5=true := by decide +kernel
theorem part2670 : block 2670 5=true := by decide +kernel
theorem part2675 : block 2675 4=true := by decide +kernel
theorem part2679 : block 2679 5=true := by decide +kernel
theorem part2684 : block 2684 4=true := by decide +kernel
theorem part2688 : block 2688 4=true := by decide +kernel
theorem part2692 : block 2692 4=true := by decide +kernel

theorem range2592to2696 : Safe 2592 2696 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2592)
    (glue (section_ok part2596) (section_ok part2600)))
    (glue (section_ok part2604)
    (glue (section_ok part2609) (section_ok part2613))))
    (glue
    (glue (section_ok part2617)
    (glue (section_ok part2621) (section_ok part2625)))
    (glue (section_ok part2630)
    (glue (section_ok part2635) (section_ok part2639)))))
    (glue
    (glue
    (glue (section_ok part2643)
    (glue (section_ok part2647) (section_ok part2652)))
    (glue (section_ok part2656)
    (glue (section_ok part2660) (section_ok part2665))))
    (glue
    (glue (section_ok part2670)
    (glue (section_ok part2675) (section_ok part2679)))
    (glue (section_ok part2684)
    (glue (section_ok part2688) (section_ok part2692))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2592to2696
