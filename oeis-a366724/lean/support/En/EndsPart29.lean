import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part4213 : block 4213 7=true := by decide +kernel
theorem part4220 : block 4220 7=true := by decide +kernel
theorem part4227 : block 4227 7=true := by decide +kernel
theorem part4234 : block 4234 7=true := by decide +kernel
theorem part4241 : block 4241 7=true := by decide +kernel
theorem part4248 : block 4248 7=true := by decide +kernel
theorem part4255 : block 4255 7=true := by decide +kernel
theorem part4262 : block 4262 7=true := by decide +kernel
theorem part4269 : block 4269 7=true := by decide +kernel
theorem part4276 : block 4276 7=true := by decide +kernel
theorem part4283 : block 4283 7=true := by decide +kernel
theorem part4290 : block 4290 7=true := by decide +kernel
theorem part4297 : block 4297 7=true := by decide +kernel
theorem part4304 : block 4304 7=true := by decide +kernel
theorem part4311 : block 4311 8=true := by decide +kernel
theorem part4319 : block 4319 7=true := by decide +kernel
theorem part4326 : block 4326 8=true := by decide +kernel
theorem part4334 : block 4334 8=true := by decide +kernel
theorem part4342 : block 4342 8=true := by decide +kernel
theorem part4350 : block 4350 8=true := by decide +kernel
theorem part4358 : block 4358 8=true := by decide +kernel
theorem part4366 : block 4366 8=true := by decide +kernel
theorem part4374 : block 4374 8=true := by decide +kernel
theorem part4382 : block 4382 8=true := by decide +kernel

theorem range4213to4390 : Safe 4213 4390 :=
  (glue
    (glue
    (glue
    (glue (section_ok part4213)
    (glue (section_ok part4220) (section_ok part4227)))
    (glue (section_ok part4234)
    (glue (section_ok part4241) (section_ok part4248))))
    (glue
    (glue (section_ok part4255)
    (glue (section_ok part4262) (section_ok part4269)))
    (glue (section_ok part4276)
    (glue (section_ok part4283) (section_ok part4290)))))
    (glue
    (glue
    (glue (section_ok part4297)
    (glue (section_ok part4304) (section_ok part4311)))
    (glue (section_ok part4319)
    (glue (section_ok part4326) (section_ok part4334))))
    (glue
    (glue (section_ok part4342)
    (glue (section_ok part4350) (section_ok part4358)))
    (glue (section_ok part4366)
    (glue (section_ok part4374) (section_ok part4382))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range4213to4390
