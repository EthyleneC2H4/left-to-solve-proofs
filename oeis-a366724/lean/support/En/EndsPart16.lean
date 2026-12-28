import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2696 : block 2696 4=true := by decide +kernel
theorem part2700 : block 2700 4=true := by decide +kernel
theorem part2704 : block 2704 4=true := by decide +kernel
theorem part2708 : block 2708 4=true := by decide +kernel
theorem part2712 : block 2712 4=true := by decide +kernel
theorem part2716 : block 2716 5=true := by decide +kernel
theorem part2721 : block 2721 4=true := by decide +kernel
theorem part2725 : block 2725 4=true := by decide +kernel
theorem part2729 : block 2729 4=true := by decide +kernel
theorem part2733 : block 2733 4=true := by decide +kernel
theorem part2737 : block 2737 4=true := by decide +kernel
theorem part2741 : block 2741 4=true := by decide +kernel
theorem part2745 : block 2745 4=true := by decide +kernel
theorem part2749 : block 2749 4=true := by decide +kernel
theorem part2753 : block 2753 4=true := by decide +kernel
theorem part2757 : block 2757 4=true := by decide +kernel
theorem part2761 : block 2761 4=true := by decide +kernel
theorem part2765 : block 2765 4=true := by decide +kernel
theorem part2769 : block 2769 4=true := by decide +kernel
theorem part2773 : block 2773 4=true := by decide +kernel
theorem part2777 : block 2777 4=true := by decide +kernel
theorem part2781 : block 2781 4=true := by decide +kernel
theorem part2785 : block 2785 4=true := by decide +kernel
theorem part2789 : block 2789 4=true := by decide +kernel

theorem range2696to2793 : Safe 2696 2793 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2696)
    (glue (section_ok part2700) (section_ok part2704)))
    (glue (section_ok part2708)
    (glue (section_ok part2712) (section_ok part2716))))
    (glue
    (glue (section_ok part2721)
    (glue (section_ok part2725) (section_ok part2729)))
    (glue (section_ok part2733)
    (glue (section_ok part2737) (section_ok part2741)))))
    (glue
    (glue
    (glue (section_ok part2745)
    (glue (section_ok part2749) (section_ok part2753)))
    (glue (section_ok part2757)
    (glue (section_ok part2761) (section_ok part2765))))
    (glue
    (glue (section_ok part2769)
    (glue (section_ok part2773) (section_ok part2777)))
    (glue (section_ok part2781)
    (glue (section_ok part2785) (section_ok part2789))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2696to2793
