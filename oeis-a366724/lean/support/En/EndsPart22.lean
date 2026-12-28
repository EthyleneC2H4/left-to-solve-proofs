import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3312 : block 3312 5=true := by decide +kernel
theorem part3317 : block 3317 5=true := by decide +kernel
theorem part3322 : block 3322 5=true := by decide +kernel
theorem part3327 : block 3327 5=true := by decide +kernel
theorem part3332 : block 3332 5=true := by decide +kernel
theorem part3337 : block 3337 5=true := by decide +kernel
theorem part3342 : block 3342 5=true := by decide +kernel
theorem part3347 : block 3347 5=true := by decide +kernel
theorem part3352 : block 3352 5=true := by decide +kernel
theorem part3357 : block 3357 5=true := by decide +kernel
theorem part3362 : block 3362 5=true := by decide +kernel
theorem part3367 : block 3367 5=true := by decide +kernel
theorem part3372 : block 3372 5=true := by decide +kernel
theorem part3377 : block 3377 5=true := by decide +kernel
theorem part3382 : block 3382 5=true := by decide +kernel
theorem part3387 : block 3387 5=true := by decide +kernel
theorem part3392 : block 3392 5=true := by decide +kernel
theorem part3397 : block 3397 5=true := by decide +kernel
theorem part3402 : block 3402 5=true := by decide +kernel
theorem part3407 : block 3407 5=true := by decide +kernel
theorem part3412 : block 3412 5=true := by decide +kernel
theorem part3417 : block 3417 5=true := by decide +kernel
theorem part3422 : block 3422 5=true := by decide +kernel
theorem part3427 : block 3427 5=true := by decide +kernel

theorem range3312to3432 : Safe 3312 3432 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3312)
    (glue (section_ok part3317) (section_ok part3322)))
    (glue (section_ok part3327)
    (glue (section_ok part3332) (section_ok part3337))))
    (glue
    (glue (section_ok part3342)
    (glue (section_ok part3347) (section_ok part3352)))
    (glue (section_ok part3357)
    (glue (section_ok part3362) (section_ok part3367)))))
    (glue
    (glue
    (glue (section_ok part3372)
    (glue (section_ok part3377) (section_ok part3382)))
    (glue (section_ok part3387)
    (glue (section_ok part3392) (section_ok part3397))))
    (glue
    (glue (section_ok part3402)
    (glue (section_ok part3407) (section_ok part3412)))
    (glue (section_ok part3417)
    (glue (section_ok part3422) (section_ok part3427))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3312to3432
