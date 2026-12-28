import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part2986 : block 2986 4=true := by decide +kernel
theorem part2990 : block 2990 4=true := by decide +kernel
theorem part2994 : block 2994 4=true := by decide +kernel
theorem part2998 : block 2998 4=true := by decide +kernel
theorem part3002 : block 3002 4=true := by decide +kernel
theorem part3006 : block 3006 4=true := by decide +kernel
theorem part3010 : block 3010 4=true := by decide +kernel
theorem part3014 : block 3014 4=true := by decide +kernel
theorem part3018 : block 3018 4=true := by decide +kernel
theorem part3022 : block 3022 4=true := by decide +kernel
theorem part3026 : block 3026 4=true := by decide +kernel
theorem part3030 : block 3030 4=true := by decide +kernel
theorem part3034 : block 3034 4=true := by decide +kernel
theorem part3038 : block 3038 4=true := by decide +kernel
theorem part3042 : block 3042 4=true := by decide +kernel
theorem part3046 : block 3046 4=true := by decide +kernel
theorem part3050 : block 3050 5=true := by decide +kernel
theorem part3055 : block 3055 4=true := by decide +kernel
theorem part3059 : block 3059 4=true := by decide +kernel
theorem part3063 : block 3063 4=true := by decide +kernel
theorem part3067 : block 3067 4=true := by decide +kernel
theorem part3071 : block 3071 4=true := by decide +kernel
theorem part3075 : block 3075 4=true := by decide +kernel
theorem part3079 : block 3079 4=true := by decide +kernel

theorem range2986to3083 : Safe 2986 3083 :=
  (glue
    (glue
    (glue
    (glue (section_ok part2986)
    (glue (section_ok part2990) (section_ok part2994)))
    (glue (section_ok part2998)
    (glue (section_ok part3002) (section_ok part3006))))
    (glue
    (glue (section_ok part3010)
    (glue (section_ok part3014) (section_ok part3018)))
    (glue (section_ok part3022)
    (glue (section_ok part3026) (section_ok part3030)))))
    (glue
    (glue
    (glue (section_ok part3034)
    (glue (section_ok part3038) (section_ok part3042)))
    (glue (section_ok part3046)
    (glue (section_ok part3050) (section_ok part3055))))
    (glue
    (glue (section_ok part3059)
    (glue (section_ok part3063) (section_ok part3067)))
    (glue (section_ok part3071)
    (glue (section_ok part3075) (section_ok part3079))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range2986to3083
