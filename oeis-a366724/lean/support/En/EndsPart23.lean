import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3432 : block 3432 5=true := by decide +kernel
theorem part3437 : block 3437 5=true := by decide +kernel
theorem part3442 : block 3442 5=true := by decide +kernel
theorem part3447 : block 3447 5=true := by decide +kernel
theorem part3452 : block 3452 5=true := by decide +kernel
theorem part3457 : block 3457 5=true := by decide +kernel
theorem part3462 : block 3462 5=true := by decide +kernel
theorem part3467 : block 3467 5=true := by decide +kernel
theorem part3472 : block 3472 5=true := by decide +kernel
theorem part3477 : block 3477 5=true := by decide +kernel
theorem part3482 : block 3482 5=true := by decide +kernel
theorem part3487 : block 3487 5=true := by decide +kernel
theorem part3492 : block 3492 5=true := by decide +kernel
theorem part3497 : block 3497 5=true := by decide +kernel
theorem part3502 : block 3502 5=true := by decide +kernel
theorem part3507 : block 3507 5=true := by decide +kernel
theorem part3512 : block 3512 5=true := by decide +kernel
theorem part3517 : block 3517 5=true := by decide +kernel
theorem part3522 : block 3522 5=true := by decide +kernel
theorem part3527 : block 3527 5=true := by decide +kernel
theorem part3532 : block 3532 5=true := by decide +kernel
theorem part3537 : block 3537 5=true := by decide +kernel
theorem part3542 : block 3542 5=true := by decide +kernel
theorem part3547 : block 3547 5=true := by decide +kernel

theorem range3432to3552 : Safe 3432 3552 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3432)
    (glue (section_ok part3437) (section_ok part3442)))
    (glue (section_ok part3447)
    (glue (section_ok part3452) (section_ok part3457))))
    (glue
    (glue (section_ok part3462)
    (glue (section_ok part3467) (section_ok part3472)))
    (glue (section_ok part3477)
    (glue (section_ok part3482) (section_ok part3487)))))
    (glue
    (glue
    (glue (section_ok part3492)
    (glue (section_ok part3497) (section_ok part3502)))
    (glue (section_ok part3507)
    (glue (section_ok part3512) (section_ok part3517))))
    (glue
    (glue (section_ok part3522)
    (glue (section_ok part3527) (section_ok part3532)))
    (glue (section_ok part3537)
    (glue (section_ok part3542) (section_ok part3547))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3432to3552
