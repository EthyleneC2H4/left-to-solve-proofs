import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2889 : block 2889 4=true := by decide +kernel
theorem part2893 : block 2893 4=true := by decide +kernel
theorem part2897 : block 2897 4=true := by decide +kernel
theorem part2901 : block 2901 4=true := by decide +kernel
theorem part2905 : block 2905 4=true := by decide +kernel
theorem part2909 : block 2909 4=true := by decide +kernel
theorem part2913 : block 2913 4=true := by decide +kernel
theorem part2917 : block 2917 4=true := by decide +kernel
theorem part2921 : block 2921 4=true := by decide +kernel
theorem part2925 : block 2925 4=true := by decide +kernel
theorem part2929 : block 2929 4=true := by decide +kernel
theorem part2933 : block 2933 4=true := by decide +kernel
theorem part2937 : block 2937 4=true := by decide +kernel
theorem part2941 : block 2941 4=true := by decide +kernel
theorem part2945 : block 2945 4=true := by decide +kernel
theorem part2949 : block 2949 4=true := by decide +kernel
theorem part2953 : block 2953 4=true := by decide +kernel
theorem part2957 : block 2957 4=true := by decide +kernel
theorem part2961 : block 2961 4=true := by decide +kernel
theorem part2965 : block 2965 4=true := by decide +kernel
theorem part2969 : block 2969 4=true := by decide +kernel
theorem part2973 : block 2973 4=true := by decide +kernel
theorem part2977 : block 2977 5=true := by decide +kernel
theorem part2982 : block 2982 4=true := by decide +kernel

theorem range2889to2986 : Safe 2889 2986 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2889)
    (glue (section_ok part2893) (section_ok part2897)))
    (glue (section_ok part2901)
    (glue (section_ok part2905) (section_ok part2909))))
    (glue
    (glue (section_ok part2913)
    (glue (section_ok part2917) (section_ok part2921)))
    (glue (section_ok part2925)
    (glue (section_ok part2929) (section_ok part2933)))))
    (glue
    (glue
    (glue (section_ok part2937)
    (glue (section_ok part2941) (section_ok part2945)))
    (glue (section_ok part2949)
    (glue (section_ok part2953) (section_ok part2957))))
    (glue
    (glue (section_ok part2961)
    (glue (section_ok part2965) (section_ok part2969)))
    (glue (section_ok part2973)
    (glue (section_ok part2977) (section_ok part2982))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2889to2986
