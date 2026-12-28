import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part4390 : block 4390 8=true := by decide +kernel
theorem part4398 : block 4398 8=true := by decide +kernel
theorem part4406 : block 4406 8=true := by decide +kernel
theorem part4414 : block 4414 8=true := by decide +kernel
theorem part4422 : block 4422 9=true := by decide +kernel
theorem part4431 : block 4431 9=true := by decide +kernel
theorem part4440 : block 4440 9=true := by decide +kernel
theorem part4449 : block 4449 9=true := by decide +kernel
theorem part4458 : block 4458 9=true := by decide +kernel
theorem part4467 : block 4467 9=true := by decide +kernel
theorem part4476 : block 4476 9=true := by decide +kernel
theorem part4485 : block 4485 9=true := by decide +kernel
theorem part4494 : block 4494 10=true := by decide +kernel
theorem part4504 : block 4504 9=true := by decide +kernel
theorem part4513 : block 4513 10=true := by decide +kernel
theorem part4523 : block 4523 10=true := by decide +kernel
theorem part4533 : block 4533 10=true := by decide +kernel
theorem part4543 : block 4543 10=true := by decide +kernel
theorem part4553 : block 4553 10=true := by decide +kernel
theorem part4563 : block 4563 11=true := by decide +kernel
theorem part4574 : block 4574 11=true := by decide +kernel
theorem part4585 : block 4585 11=true := by decide +kernel
theorem part4596 : block 4596 11=true := by decide +kernel
theorem part4607 : block 4607 12=true := by decide +kernel

theorem range4390to4619 : Safe 4390 4619 :=
  (glue
    (glue
    (glue
    (glue (section_ok part4390)
    (glue (section_ok part4398) (section_ok part4406)))
    (glue (section_ok part4414)
    (glue (section_ok part4422) (section_ok part4431))))
    (glue
    (glue (section_ok part4440)
    (glue (section_ok part4449) (section_ok part4458)))
    (glue (section_ok part4467)
    (glue (section_ok part4476) (section_ok part4485)))))
    (glue
    (glue
    (glue (section_ok part4494)
    (glue (section_ok part4504) (section_ok part4513)))
    (glue (section_ok part4523)
    (glue (section_ok part4533) (section_ok part4543))))
    (glue
    (glue (section_ok part4553)
    (glue (section_ok part4563) (section_ok part4574)))
    (glue (section_ok part4585)
    (glue (section_ok part4596) (section_ok part4607))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range4390to4619
