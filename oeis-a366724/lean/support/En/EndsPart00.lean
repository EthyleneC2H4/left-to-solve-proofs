import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1 : block 1 55=true := by decide +kernel
theorem part56 : block 56 35=true := by decide +kernel
theorem part91 : block 91 32=true := by decide +kernel
theorem part123 : block 123 28=true := by decide +kernel
theorem part151 : block 151 25=true := by decide +kernel
theorem part176 : block 176 22=true := by decide +kernel
theorem part198 : block 198 20=true := by decide +kernel
theorem part218 : block 218 19=true := by decide +kernel
theorem part237 : block 237 17=true := by decide +kernel
theorem part254 : block 254 16=true := by decide +kernel
theorem part270 : block 270 17=true := by decide +kernel
theorem part287 : block 287 16=true := by decide +kernel
theorem part303 : block 303 17=true := by decide +kernel
theorem part320 : block 320 15=true := by decide +kernel
theorem part335 : block 335 17=true := by decide +kernel
theorem part352 : block 352 16=true := by decide +kernel
theorem part368 : block 368 16=true := by decide +kernel
theorem part384 : block 384 14=true := by decide +kernel
theorem part398 : block 398 15=true := by decide +kernel
theorem part413 : block 413 14=true := by decide +kernel
theorem part427 : block 427 14=true := by decide +kernel
theorem part441 : block 441 14=true := by decide +kernel
theorem part455 : block 455 14=true := by decide +kernel
theorem part469 : block 469 14=true := by decide +kernel

theorem range1to483 : Safe 1 483 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1)
    (glue (section_ok part56) (section_ok part91)))
    (glue (section_ok part123)
    (glue (section_ok part151) (section_ok part176))))
    (glue
    (glue (section_ok part198)
    (glue (section_ok part218) (section_ok part237)))
    (glue (section_ok part254)
    (glue (section_ok part270) (section_ok part287)))))
    (glue
    (glue
    (glue (section_ok part303)
    (glue (section_ok part320) (section_ok part335)))
    (glue (section_ok part352)
    (glue (section_ok part368) (section_ok part384))))
    (glue
    (glue (section_ok part398)
    (glue (section_ok part413) (section_ok part427)))
    (glue (section_ok part441)
    (glue (section_ok part455) (section_ok part469))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1to483
