import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2793 : block 2793 4=true := by decide +kernel
theorem part2797 : block 2797 4=true := by decide +kernel
theorem part2801 : block 2801 4=true := by decide +kernel
theorem part2805 : block 2805 4=true := by decide +kernel
theorem part2809 : block 2809 4=true := by decide +kernel
theorem part2813 : block 2813 4=true := by decide +kernel
theorem part2817 : block 2817 4=true := by decide +kernel
theorem part2821 : block 2821 4=true := by decide +kernel
theorem part2825 : block 2825 4=true := by decide +kernel
theorem part2829 : block 2829 4=true := by decide +kernel
theorem part2833 : block 2833 4=true := by decide +kernel
theorem part2837 : block 2837 4=true := by decide +kernel
theorem part2841 : block 2841 4=true := by decide +kernel
theorem part2845 : block 2845 4=true := by decide +kernel
theorem part2849 : block 2849 4=true := by decide +kernel
theorem part2853 : block 2853 4=true := by decide +kernel
theorem part2857 : block 2857 4=true := by decide +kernel
theorem part2861 : block 2861 4=true := by decide +kernel
theorem part2865 : block 2865 4=true := by decide +kernel
theorem part2869 : block 2869 4=true := by decide +kernel
theorem part2873 : block 2873 4=true := by decide +kernel
theorem part2877 : block 2877 4=true := by decide +kernel
theorem part2881 : block 2881 4=true := by decide +kernel
theorem part2885 : block 2885 4=true := by decide +kernel

theorem range2793to2889 : Safe 2793 2889 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2793)
    (glue (section_ok part2797) (section_ok part2801)))
    (glue (section_ok part2805)
    (glue (section_ok part2809) (section_ok part2813))))
    (glue
    (glue (section_ok part2817)
    (glue (section_ok part2821) (section_ok part2825)))
    (glue (section_ok part2829)
    (glue (section_ok part2833) (section_ok part2837)))))
    (glue
    (glue
    (glue (section_ok part2841)
    (glue (section_ok part2845) (section_ok part2849)))
    (glue (section_ok part2853)
    (glue (section_ok part2857) (section_ok part2861))))
    (glue
    (glue (section_ok part2865)
    (glue (section_ok part2869) (section_ok part2873)))
    (glue (section_ok part2877)
    (glue (section_ok part2881) (section_ok part2885))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2793to2889
