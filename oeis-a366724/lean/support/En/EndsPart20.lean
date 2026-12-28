import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3083 : block 3083 4=true := by decide +kernel
theorem part3087 : block 3087 4=true := by decide +kernel
theorem part3091 : block 3091 5=true := by decide +kernel
theorem part3096 : block 3096 4=true := by decide +kernel
theorem part3100 : block 3100 5=true := by decide +kernel
theorem part3105 : block 3105 4=true := by decide +kernel
theorem part3109 : block 3109 5=true := by decide +kernel
theorem part3114 : block 3114 4=true := by decide +kernel
theorem part3118 : block 3118 5=true := by decide +kernel
theorem part3123 : block 3123 5=true := by decide +kernel
theorem part3128 : block 3128 5=true := by decide +kernel
theorem part3133 : block 3133 4=true := by decide +kernel
theorem part3137 : block 3137 5=true := by decide +kernel
theorem part3142 : block 3142 5=true := by decide +kernel
theorem part3147 : block 3147 5=true := by decide +kernel
theorem part3152 : block 3152 4=true := by decide +kernel
theorem part3156 : block 3156 4=true := by decide +kernel
theorem part3160 : block 3160 4=true := by decide +kernel
theorem part3164 : block 3164 5=true := by decide +kernel
theorem part3169 : block 3169 4=true := by decide +kernel
theorem part3173 : block 3173 5=true := by decide +kernel
theorem part3178 : block 3178 5=true := by decide +kernel
theorem part3183 : block 3183 5=true := by decide +kernel
theorem part3188 : block 3188 5=true := by decide +kernel

theorem range3083to3193 : Safe 3083 3193 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3083)
    (glue (section_ok part3087) (section_ok part3091)))
    (glue (section_ok part3096)
    (glue (section_ok part3100) (section_ok part3105))))
    (glue
    (glue (section_ok part3109)
    (glue (section_ok part3114) (section_ok part3118)))
    (glue (section_ok part3123)
    (glue (section_ok part3128) (section_ok part3133)))))
    (glue
    (glue
    (glue (section_ok part3137)
    (glue (section_ok part3142) (section_ok part3147)))
    (glue (section_ok part3152)
    (glue (section_ok part3156) (section_ok part3160))))
    (glue
    (glue (section_ok part3164)
    (glue (section_ok part3169) (section_ok part3173)))
    (glue (section_ok part3178)
    (glue (section_ok part3183) (section_ok part3188))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3083to3193
