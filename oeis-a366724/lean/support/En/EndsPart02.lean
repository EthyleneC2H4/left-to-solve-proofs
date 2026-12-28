import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part756 : block 756 10=true := by decide +kernel
theorem part766 : block 766 10=true := by decide +kernel
theorem part776 : block 776 10=true := by decide +kernel
theorem part786 : block 786 10=true := by decide +kernel
theorem part796 : block 796 10=true := by decide +kernel
theorem part806 : block 806 10=true := by decide +kernel
theorem part816 : block 816 9=true := by decide +kernel
theorem part825 : block 825 9=true := by decide +kernel
theorem part834 : block 834 9=true := by decide +kernel
theorem part843 : block 843 9=true := by decide +kernel
theorem part852 : block 852 9=true := by decide +kernel
theorem part861 : block 861 9=true := by decide +kernel
theorem part870 : block 870 9=true := by decide +kernel
theorem part879 : block 879 9=true := by decide +kernel
theorem part888 : block 888 9=true := by decide +kernel
theorem part897 : block 897 9=true := by decide +kernel
theorem part906 : block 906 9=true := by decide +kernel
theorem part915 : block 915 9=true := by decide +kernel
theorem part924 : block 924 9=true := by decide +kernel
theorem part933 : block 933 9=true := by decide +kernel
theorem part942 : block 942 9=true := by decide +kernel
theorem part951 : block 951 8=true := by decide +kernel
theorem part959 : block 959 9=true := by decide +kernel
theorem part968 : block 968 8=true := by decide +kernel

theorem range756to976 : Safe 756 976 :=
  (glue
    (glue
    (glue
    (glue (section_ok part756)
    (glue (section_ok part766) (section_ok part776)))
    (glue (section_ok part786)
    (glue (section_ok part796) (section_ok part806))))
    (glue
    (glue (section_ok part816)
    (glue (section_ok part825) (section_ok part834)))
    (glue (section_ok part843)
    (glue (section_ok part852) (section_ok part861)))))
    (glue
    (glue
    (glue (section_ok part870)
    (glue (section_ok part879) (section_ok part888)))
    (glue (section_ok part897)
    (glue (section_ok part906) (section_ok part915))))
    (glue
    (glue (section_ok part924)
    (glue (section_ok part933) (section_ok part942)))
    (glue (section_ok part951)
    (glue (section_ok part959) (section_ok part968))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range756to976
