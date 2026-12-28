import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part4619 : block 4619 12=true := by decide +kernel
theorem part4631 : block 4631 12=true := by decide +kernel
theorem part4643 : block 4643 12=true := by decide +kernel
theorem part4655 : block 4655 13=true := by decide +kernel
theorem part4668 : block 4668 13=true := by decide +kernel
theorem part4681 : block 4681 14=true := by decide +kernel
theorem part4695 : block 4695 14=true := by decide +kernel
theorem part4709 : block 4709 14=true := by decide +kernel
theorem part4723 : block 4723 15=true := by decide +kernel
theorem part4738 : block 4738 16=true := by decide +kernel
theorem part4754 : block 4754 17=true := by decide +kernel
theorem part4771 : block 4771 18=true := by decide +kernel
theorem part4789 : block 4789 19=true := by decide +kernel
theorem part4808 : block 4808 21=true := by decide +kernel
theorem part4829 : block 4829 23=true := by decide +kernel
theorem part4852 : block 4852 26=true := by decide +kernel
theorem part4878 : block 4878 31=true := by decide +kernel
theorem part4909 : block 4909 40=true := by decide +kernel
theorem part4949 : block 4949 52=true := by decide +kernel

theorem range4619to5001 : Safe 4619 5001 :=
  (glue
    (glue
    (glue
    (glue (section_ok part4619) (section_ok part4631))
    (glue (section_ok part4643) (section_ok part4655)))
    (glue
    (glue (section_ok part4668) (section_ok part4681))
    (glue (section_ok part4695)
    (glue (section_ok part4709) (section_ok part4723)))))
    (glue
    (glue
    (glue (section_ok part4738) (section_ok part4754))
    (glue (section_ok part4771)
    (glue (section_ok part4789) (section_ok part4808))))
    (glue
    (glue (section_ok part4829) (section_ok part4852))
    (glue (section_ok part4878)
    (glue (section_ok part4909) (section_ok part4949))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range4619to5001
