import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1161 : block 1161 7=true := by decide +kernel
theorem part1168 : block 1168 7=true := by decide +kernel
theorem part1175 : block 1175 7=true := by decide +kernel
theorem part1182 : block 1182 7=true := by decide +kernel
theorem part1189 : block 1189 7=true := by decide +kernel
theorem part1196 : block 1196 7=true := by decide +kernel
theorem part1203 : block 1203 7=true := by decide +kernel
theorem part1210 : block 1210 7=true := by decide +kernel
theorem part1217 : block 1217 7=true := by decide +kernel
theorem part1224 : block 1224 7=true := by decide +kernel
theorem part1231 : block 1231 7=true := by decide +kernel
theorem part1238 : block 1238 7=true := by decide +kernel
theorem part1245 : block 1245 7=true := by decide +kernel
theorem part1252 : block 1252 7=true := by decide +kernel
theorem part1259 : block 1259 7=true := by decide +kernel
theorem part1266 : block 1266 7=true := by decide +kernel
theorem part1273 : block 1273 7=true := by decide +kernel
theorem part1280 : block 1280 7=true := by decide +kernel
theorem part1287 : block 1287 7=true := by decide +kernel
theorem part1294 : block 1294 7=true := by decide +kernel
theorem part1301 : block 1301 6=true := by decide +kernel
theorem part1307 : block 1307 7=true := by decide +kernel
theorem part1314 : block 1314 7=true := by decide +kernel
theorem part1321 : block 1321 7=true := by decide +kernel

theorem range1161to1328 : Safe 1161 1328 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1161)
    (glue (section_ok part1168) (section_ok part1175)))
    (glue (section_ok part1182)
    (glue (section_ok part1189) (section_ok part1196))))
    (glue
    (glue (section_ok part1203)
    (glue (section_ok part1210) (section_ok part1217)))
    (glue (section_ok part1224)
    (glue (section_ok part1231) (section_ok part1238)))))
    (glue
    (glue
    (glue (section_ok part1245)
    (glue (section_ok part1252) (section_ok part1259)))
    (glue (section_ok part1266)
    (glue (section_ok part1273) (section_ok part1280))))
    (glue
    (glue (section_ok part1287)
    (glue (section_ok part1294) (section_ok part1301)))
    (glue (section_ok part1307)
    (glue (section_ok part1314) (section_ok part1321))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1161to1328
