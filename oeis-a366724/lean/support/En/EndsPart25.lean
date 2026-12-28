import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3672 : block 3672 5=true := by decide +kernel
theorem part3677 : block 3677 5=true := by decide +kernel
theorem part3682 : block 3682 5=true := by decide +kernel
theorem part3687 : block 3687 5=true := by decide +kernel
theorem part3692 : block 3692 5=true := by decide +kernel
theorem part3697 : block 3697 5=true := by decide +kernel
theorem part3702 : block 3702 5=true := by decide +kernel
theorem part3707 : block 3707 5=true := by decide +kernel
theorem part3712 : block 3712 5=true := by decide +kernel
theorem part3717 : block 3717 5=true := by decide +kernel
theorem part3722 : block 3722 5=true := by decide +kernel
theorem part3727 : block 3727 5=true := by decide +kernel
theorem part3732 : block 3732 5=true := by decide +kernel
theorem part3737 : block 3737 5=true := by decide +kernel
theorem part3742 : block 3742 5=true := by decide +kernel
theorem part3747 : block 3747 5=true := by decide +kernel
theorem part3752 : block 3752 5=true := by decide +kernel
theorem part3757 : block 3757 5=true := by decide +kernel
theorem part3762 : block 3762 5=true := by decide +kernel
theorem part3767 : block 3767 5=true := by decide +kernel
theorem part3772 : block 3772 5=true := by decide +kernel
theorem part3777 : block 3777 5=true := by decide +kernel
theorem part3782 : block 3782 5=true := by decide +kernel
theorem part3787 : block 3787 5=true := by decide +kernel

theorem range3672to3792 : Safe 3672 3792 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3672)
    (glue (section_ok part3677) (section_ok part3682)))
    (glue (section_ok part3687)
    (glue (section_ok part3692) (section_ok part3697))))
    (glue
    (glue (section_ok part3702)
    (glue (section_ok part3707) (section_ok part3712)))
    (glue (section_ok part3717)
    (glue (section_ok part3722) (section_ok part3727)))))
    (glue
    (glue
    (glue (section_ok part3732)
    (glue (section_ok part3737) (section_ok part3742)))
    (glue (section_ok part3747)
    (glue (section_ok part3752) (section_ok part3757))))
    (glue
    (glue (section_ok part3762)
    (glue (section_ok part3767) (section_ok part3772)))
    (glue (section_ok part3777)
    (glue (section_ok part3782) (section_ok part3787))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3672to3792
