import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part1475 : block 1475 6=true := by decide +kernel
theorem part1481 : block 1481 6=true := by decide +kernel
theorem part1487 : block 1487 6=true := by decide +kernel
theorem part1493 : block 1493 6=true := by decide +kernel
theorem part1499 : block 1499 6=true := by decide +kernel
theorem part1505 : block 1505 6=true := by decide +kernel
theorem part1511 : block 1511 6=true := by decide +kernel
theorem part1517 : block 1517 6=true := by decide +kernel
theorem part1523 : block 1523 6=true := by decide +kernel
theorem part1529 : block 1529 6=true := by decide +kernel
theorem part1535 : block 1535 6=true := by decide +kernel
theorem part1541 : block 1541 6=true := by decide +kernel
theorem part1547 : block 1547 6=true := by decide +kernel
theorem part1553 : block 1553 6=true := by decide +kernel
theorem part1559 : block 1559 6=true := by decide +kernel
theorem part1565 : block 1565 6=true := by decide +kernel
theorem part1571 : block 1571 6=true := by decide +kernel
theorem part1577 : block 1577 6=true := by decide +kernel
theorem part1583 : block 1583 6=true := by decide +kernel
theorem part1589 : block 1589 6=true := by decide +kernel
theorem part1595 : block 1595 6=true := by decide +kernel
theorem part1601 : block 1601 6=true := by decide +kernel
theorem part1607 : block 1607 6=true := by decide +kernel
theorem part1613 : block 1613 6=true := by decide +kernel

theorem range1475to1619 : Safe 1475 1619 :=
  (glue
    (glue
    (glue
    (glue (section_ok part1475)
    (glue (section_ok part1481) (section_ok part1487)))
    (glue (section_ok part1493)
    (glue (section_ok part1499) (section_ok part1505))))
    (glue
    (glue (section_ok part1511)
    (glue (section_ok part1517) (section_ok part1523)))
    (glue (section_ok part1529)
    (glue (section_ok part1535) (section_ok part1541)))))
    (glue
    (glue
    (glue (section_ok part1547)
    (glue (section_ok part1553) (section_ok part1559)))
    (glue (section_ok part1565)
    (glue (section_ok part1571) (section_ok part1577))))
    (glue
    (glue (section_ok part1583)
    (glue (section_ok part1589) (section_ok part1595)))
    (glue (section_ok part1601)
    (glue (section_ok part1607) (section_ok part1613))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range1475to1619
