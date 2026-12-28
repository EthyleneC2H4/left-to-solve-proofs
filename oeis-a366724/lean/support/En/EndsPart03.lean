import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part976 : block 976 8=true := by decide +kernel
theorem part984 : block 984 8=true := by decide +kernel
theorem part992 : block 992 8=true := by decide +kernel
theorem part1000 : block 1000 8=true := by decide +kernel
theorem part1008 : block 1008 8=true := by decide +kernel
theorem part1016 : block 1016 8=true := by decide +kernel
theorem part1024 : block 1024 8=true := by decide +kernel
theorem part1032 : block 1032 8=true := by decide +kernel
theorem part1040 : block 1040 8=true := by decide +kernel
theorem part1048 : block 1048 8=true := by decide +kernel
theorem part1056 : block 1056 8=true := by decide +kernel
theorem part1064 : block 1064 8=true := by decide +kernel
theorem part1072 : block 1072 8=true := by decide +kernel
theorem part1080 : block 1080 8=true := by decide +kernel
theorem part1088 : block 1088 8=true := by decide +kernel
theorem part1096 : block 1096 8=true := by decide +kernel
theorem part1104 : block 1104 8=true := by decide +kernel
theorem part1112 : block 1112 7=true := by decide +kernel
theorem part1119 : block 1119 7=true := by decide +kernel
theorem part1126 : block 1126 7=true := by decide +kernel
theorem part1133 : block 1133 7=true := by decide +kernel
theorem part1140 : block 1140 7=true := by decide +kernel
theorem part1147 : block 1147 7=true := by decide +kernel
theorem part1154 : block 1154 7=true := by decide +kernel

theorem range976to1161 : Safe 976 1161 :=
  (glue
    (glue
    (glue
    (glue (section_ok part976)
    (glue (section_ok part984) (section_ok part992)))
    (glue (section_ok part1000)
    (glue (section_ok part1008) (section_ok part1016))))
    (glue
    (glue (section_ok part1024)
    (glue (section_ok part1032) (section_ok part1040)))
    (glue (section_ok part1048)
    (glue (section_ok part1056) (section_ok part1064)))))
    (glue
    (glue
    (glue (section_ok part1072)
    (glue (section_ok part1080) (section_ok part1088)))
    (glue (section_ok part1096)
    (glue (section_ok part1104) (section_ok part1112))))
    (glue
    (glue (section_ok part1119)
    (glue (section_ok part1126) (section_ok part1133)))
    (glue (section_ok part1140)
    (glue (section_ok part1147) (section_ok part1154))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range976to1161
