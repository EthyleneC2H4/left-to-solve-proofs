import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3552 : block 3552 5=true := by decide +kernel
theorem part3557 : block 3557 5=true := by decide +kernel
theorem part3562 : block 3562 5=true := by decide +kernel
theorem part3567 : block 3567 5=true := by decide +kernel
theorem part3572 : block 3572 5=true := by decide +kernel
theorem part3577 : block 3577 5=true := by decide +kernel
theorem part3582 : block 3582 5=true := by decide +kernel
theorem part3587 : block 3587 5=true := by decide +kernel
theorem part3592 : block 3592 5=true := by decide +kernel
theorem part3597 : block 3597 5=true := by decide +kernel
theorem part3602 : block 3602 5=true := by decide +kernel
theorem part3607 : block 3607 5=true := by decide +kernel
theorem part3612 : block 3612 5=true := by decide +kernel
theorem part3617 : block 3617 5=true := by decide +kernel
theorem part3622 : block 3622 5=true := by decide +kernel
theorem part3627 : block 3627 5=true := by decide +kernel
theorem part3632 : block 3632 5=true := by decide +kernel
theorem part3637 : block 3637 5=true := by decide +kernel
theorem part3642 : block 3642 5=true := by decide +kernel
theorem part3647 : block 3647 5=true := by decide +kernel
theorem part3652 : block 3652 5=true := by decide +kernel
theorem part3657 : block 3657 5=true := by decide +kernel
theorem part3662 : block 3662 5=true := by decide +kernel
theorem part3667 : block 3667 5=true := by decide +kernel

theorem range3552to3672 : Safe 3552 3672 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3552)
    (glue (section_ok part3557) (section_ok part3562)))
    (glue (section_ok part3567)
    (glue (section_ok part3572) (section_ok part3577))))
    (glue
    (glue (section_ok part3582)
    (glue (section_ok part3587) (section_ok part3592)))
    (glue (section_ok part3597)
    (glue (section_ok part3602) (section_ok part3607)))))
    (glue
    (glue
    (glue (section_ok part3612)
    (glue (section_ok part3617) (section_ok part3622)))
    (glue (section_ok part3627)
    (glue (section_ok part3632) (section_ok part3637))))
    (glue
    (glue (section_ok part3642)
    (glue (section_ok part3647) (section_ok part3652)))
    (glue (section_ok part3657)
    (glue (section_ok part3662) (section_ok part3667))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3552to3672
