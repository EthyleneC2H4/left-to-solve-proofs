import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3792 : block 3792 5=true := by decide +kernel
theorem part3797 : block 3797 5=true := by decide +kernel
theorem part3802 : block 3802 5=true := by decide +kernel
theorem part3807 : block 3807 5=true := by decide +kernel
theorem part3812 : block 3812 5=true := by decide +kernel
theorem part3817 : block 3817 5=true := by decide +kernel
theorem part3822 : block 3822 5=true := by decide +kernel
theorem part3827 : block 3827 5=true := by decide +kernel
theorem part3832 : block 3832 5=true := by decide +kernel
theorem part3837 : block 3837 5=true := by decide +kernel
theorem part3842 : block 3842 5=true := by decide +kernel
theorem part3847 : block 3847 5=true := by decide +kernel
theorem part3852 : block 3852 5=true := by decide +kernel
theorem part3857 : block 3857 5=true := by decide +kernel
theorem part3862 : block 3862 5=true := by decide +kernel
theorem part3867 : block 3867 5=true := by decide +kernel
theorem part3872 : block 3872 5=true := by decide +kernel
theorem part3877 : block 3877 5=true := by decide +kernel
theorem part3882 : block 3882 6=true := by decide +kernel
theorem part3888 : block 3888 6=true := by decide +kernel
theorem part3894 : block 3894 6=true := by decide +kernel
theorem part3900 : block 3900 6=true := by decide +kernel
theorem part3906 : block 3906 6=true := by decide +kernel
theorem part3912 : block 3912 6=true := by decide +kernel

theorem range3792to3918 : Safe 3792 3918 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3792)
    (glue (section_ok part3797) (section_ok part3802)))
    (glue (section_ok part3807)
    (glue (section_ok part3812) (section_ok part3817))))
    (glue
    (glue (section_ok part3822)
    (glue (section_ok part3827) (section_ok part3832)))
    (glue (section_ok part3837)
    (glue (section_ok part3842) (section_ok part3847)))))
    (glue
    (glue
    (glue (section_ok part3852)
    (glue (section_ok part3857) (section_ok part3862)))
    (glue (section_ok part3867)
    (glue (section_ok part3872) (section_ok part3877))))
    (glue
    (glue (section_ok part3882)
    (glue (section_ok part3888) (section_ok part3894)))
    (glue (section_ok part3900)
    (glue (section_ok part3906) (section_ok part3912))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3792to3918
