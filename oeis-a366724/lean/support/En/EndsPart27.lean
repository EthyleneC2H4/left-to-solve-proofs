import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part3918 : block 3918 6=true := by decide +kernel
theorem part3924 : block 3924 6=true := by decide +kernel
theorem part3930 : block 3930 6=true := by decide +kernel
theorem part3936 : block 3936 6=true := by decide +kernel
theorem part3942 : block 3942 6=true := by decide +kernel
theorem part3948 : block 3948 6=true := by decide +kernel
theorem part3954 : block 3954 6=true := by decide +kernel
theorem part3960 : block 3960 6=true := by decide +kernel
theorem part3966 : block 3966 6=true := by decide +kernel
theorem part3972 : block 3972 6=true := by decide +kernel
theorem part3978 : block 3978 6=true := by decide +kernel
theorem part3984 : block 3984 6=true := by decide +kernel
theorem part3990 : block 3990 6=true := by decide +kernel
theorem part3996 : block 3996 6=true := by decide +kernel
theorem part4002 : block 4002 6=true := by decide +kernel
theorem part4008 : block 4008 6=true := by decide +kernel
theorem part4014 : block 4014 6=true := by decide +kernel
theorem part4020 : block 4020 6=true := by decide +kernel
theorem part4026 : block 4026 6=true := by decide +kernel
theorem part4032 : block 4032 6=true := by decide +kernel
theorem part4038 : block 4038 6=true := by decide +kernel
theorem part4044 : block 4044 6=true := by decide +kernel
theorem part4050 : block 4050 6=true := by decide +kernel
theorem part4056 : block 4056 6=true := by decide +kernel

theorem range3918to4062 : Safe 3918 4062 :=
  (glue
    (glue
    (glue
    (glue (section_ok part3918)
    (glue (section_ok part3924) (section_ok part3930)))
    (glue (section_ok part3936)
    (glue (section_ok part3942) (section_ok part3948))))
    (glue
    (glue (section_ok part3954)
    (glue (section_ok part3960) (section_ok part3966)))
    (glue (section_ok part3972)
    (glue (section_ok part3978) (section_ok part3984)))))
    (glue
    (glue
    (glue (section_ok part3990)
    (glue (section_ok part3996) (section_ok part4002)))
    (glue (section_ok part4008)
    (glue (section_ok part4014) (section_ok part4020))))
    (glue
    (glue (section_ok part4026)
    (glue (section_ok part4032) (section_ok part4038)))
    (glue (section_ok part4044)
    (glue (section_ok part4050) (section_ok part4056))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range3918to4062
