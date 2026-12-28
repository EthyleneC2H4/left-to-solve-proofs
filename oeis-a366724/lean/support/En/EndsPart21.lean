import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3193 : block 3193 5=true := by decide +kernel
theorem part3198 : block 3198 5=true := by decide +kernel
theorem part3203 : block 3203 5=true := by decide +kernel
theorem part3208 : block 3208 5=true := by decide +kernel
theorem part3213 : block 3213 4=true := by decide +kernel
theorem part3217 : block 3217 5=true := by decide +kernel
theorem part3222 : block 3222 5=true := by decide +kernel
theorem part3227 : block 3227 5=true := by decide +kernel
theorem part3232 : block 3232 5=true := by decide +kernel
theorem part3237 : block 3237 5=true := by decide +kernel
theorem part3242 : block 3242 5=true := by decide +kernel
theorem part3247 : block 3247 5=true := by decide +kernel
theorem part3252 : block 3252 5=true := by decide +kernel
theorem part3257 : block 3257 5=true := by decide +kernel
theorem part3262 : block 3262 5=true := by decide +kernel
theorem part3267 : block 3267 5=true := by decide +kernel
theorem part3272 : block 3272 5=true := by decide +kernel
theorem part3277 : block 3277 5=true := by decide +kernel
theorem part3282 : block 3282 5=true := by decide +kernel
theorem part3287 : block 3287 5=true := by decide +kernel
theorem part3292 : block 3292 5=true := by decide +kernel
theorem part3297 : block 3297 5=true := by decide +kernel
theorem part3302 : block 3302 5=true := by decide +kernel
theorem part3307 : block 3307 5=true := by decide +kernel

theorem range3193to3312 : Safe 3193 3312 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3193)
    (glue (section_ok part3198) (section_ok part3203)))
    (glue (section_ok part3208)
    (glue (section_ok part3213) (section_ok part3217))))
    (glue
    (glue (section_ok part3222)
    (glue (section_ok part3227) (section_ok part3232)))
    (glue (section_ok part3237)
    (glue (section_ok part3242) (section_ok part3247)))))
    (glue
    (glue
    (glue (section_ok part3252)
    (glue (section_ok part3257) (section_ok part3262)))
    (glue (section_ok part3267)
    (glue (section_ok part3272) (section_ok part3277))))
    (glue
    (glue (section_ok part3282)
    (glue (section_ok part3287) (section_ok part3292)))
    (glue (section_ok part3297)
    (glue (section_ok part3302) (section_ok part3307))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3193to3312
