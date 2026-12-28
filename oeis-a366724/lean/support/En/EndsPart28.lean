import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part4062 : block 4062 6=true := by decide +kernel
theorem part4068 : block 4068 6=true := by decide +kernel
theorem part4074 : block 4074 6=true := by decide +kernel
theorem part4080 : block 4080 6=true := by decide +kernel
theorem part4086 : block 4086 6=true := by decide +kernel
theorem part4092 : block 4092 6=true := by decide +kernel
theorem part4098 : block 4098 6=true := by decide +kernel
theorem part4104 : block 4104 6=true := by decide +kernel
theorem part4110 : block 4110 6=true := by decide +kernel
theorem part4116 : block 4116 6=true := by decide +kernel
theorem part4122 : block 4122 6=true := by decide +kernel
theorem part4128 : block 4128 6=true := by decide +kernel
theorem part4134 : block 4134 6=true := by decide +kernel
theorem part4140 : block 4140 6=true := by decide +kernel
theorem part4146 : block 4146 6=true := by decide +kernel
theorem part4152 : block 4152 6=true := by decide +kernel
theorem part4158 : block 4158 6=true := by decide +kernel
theorem part4164 : block 4164 7=true := by decide +kernel
theorem part4171 : block 4171 7=true := by decide +kernel
theorem part4178 : block 4178 7=true := by decide +kernel
theorem part4185 : block 4185 7=true := by decide +kernel
theorem part4192 : block 4192 7=true := by decide +kernel
theorem part4199 : block 4199 7=true := by decide +kernel
theorem part4206 : block 4206 7=true := by decide +kernel

theorem range4062to4213 : Safe 4062 4213 :=
  (glue
    (glue
    (glue
    (glue (section_ok part4062)
    (glue (section_ok part4068) (section_ok part4074)))
    (glue (section_ok part4080)
    (glue (section_ok part4086) (section_ok part4092))))
    (glue
    (glue (section_ok part4098)
    (glue (section_ok part4104) (section_ok part4110)))
    (glue (section_ok part4116)
    (glue (section_ok part4122) (section_ok part4128)))))
    (glue
    (glue
    (glue (section_ok part4134)
    (glue (section_ok part4140) (section_ok part4146)))
    (glue (section_ok part4152)
    (glue (section_ok part4158) (section_ok part4164))))
    (glue
    (glue (section_ok part4171)
    (glue (section_ok part4178) (section_ok part4185)))
    (glue (section_ok part4192)
    (glue (section_ok part4199) (section_ok part4206))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range4062to4213
