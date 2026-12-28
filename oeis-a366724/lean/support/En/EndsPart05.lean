import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1328 : block 1328 7=true := by decide +kernel
theorem part1335 : block 1335 7=true := by decide +kernel
theorem part1342 : block 1342 6=true := by decide +kernel
theorem part1348 : block 1348 7=true := by decide +kernel
theorem part1355 : block 1355 6=true := by decide +kernel
theorem part1361 : block 1361 6=true := by decide +kernel
theorem part1367 : block 1367 6=true := by decide +kernel
theorem part1373 : block 1373 6=true := by decide +kernel
theorem part1379 : block 1379 6=true := by decide +kernel
theorem part1385 : block 1385 6=true := by decide +kernel
theorem part1391 : block 1391 6=true := by decide +kernel
theorem part1397 : block 1397 6=true := by decide +kernel
theorem part1403 : block 1403 6=true := by decide +kernel
theorem part1409 : block 1409 6=true := by decide +kernel
theorem part1415 : block 1415 6=true := by decide +kernel
theorem part1421 : block 1421 6=true := by decide +kernel
theorem part1427 : block 1427 6=true := by decide +kernel
theorem part1433 : block 1433 6=true := by decide +kernel
theorem part1439 : block 1439 6=true := by decide +kernel
theorem part1445 : block 1445 6=true := by decide +kernel
theorem part1451 : block 1451 6=true := by decide +kernel
theorem part1457 : block 1457 6=true := by decide +kernel
theorem part1463 : block 1463 6=true := by decide +kernel
theorem part1469 : block 1469 6=true := by decide +kernel

theorem range1328to1475 : Safe 1328 1475 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1328)
    (glue (section_ok part1335) (section_ok part1342)))
    (glue (section_ok part1348)
    (glue (section_ok part1355) (section_ok part1361))))
    (glue
    (glue (section_ok part1367)
    (glue (section_ok part1373) (section_ok part1379)))
    (glue (section_ok part1385)
    (glue (section_ok part1391) (section_ok part1397)))))
    (glue
    (glue
    (glue (section_ok part1403)
    (glue (section_ok part1409) (section_ok part1415)))
    (glue (section_ok part1421)
    (glue (section_ok part1427) (section_ok part1433))))
    (glue
    (glue (section_ok part1439)
    (glue (section_ok part1445) (section_ok part1451)))
    (glue (section_ok part1457)
    (glue (section_ok part1463) (section_ok part1469))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1328to1475
