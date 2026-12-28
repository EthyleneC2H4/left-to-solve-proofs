import EndsRun

namespace A366724.LastFour
section
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

theorem part483 : block 483 13=true := by decide +kernel
theorem part496 : block 496 13=true := by decide +kernel
theorem part509 : block 509 12=true := by decide +kernel
theorem part521 : block 521 13=true := by decide +kernel
theorem part534 : block 534 12=true := by decide +kernel
theorem part546 : block 546 12=true := by decide +kernel
theorem part558 : block 558 12=true := by decide +kernel
theorem part570 : block 570 12=true := by decide +kernel
theorem part582 : block 582 12=true := by decide +kernel
theorem part594 : block 594 12=true := by decide +kernel
theorem part606 : block 606 11=true := by decide +kernel
theorem part617 : block 617 12=true := by decide +kernel
theorem part629 : block 629 11=true := by decide +kernel
theorem part640 : block 640 11=true := by decide +kernel
theorem part651 : block 651 11=true := by decide +kernel
theorem part662 : block 662 11=true := by decide +kernel
theorem part673 : block 673 11=true := by decide +kernel
theorem part684 : block 684 11=true := by decide +kernel
theorem part695 : block 695 10=true := by decide +kernel
theorem part705 : block 705 10=true := by decide +kernel
theorem part715 : block 715 11=true := by decide +kernel
theorem part726 : block 726 10=true := by decide +kernel
theorem part736 : block 736 10=true := by decide +kernel
theorem part746 : block 746 10=true := by decide +kernel

theorem range483to756 : Safe 483 756 :=
  (glue
    (glue
    (glue
    (glue (section_ok part483)
    (glue (section_ok part496) (section_ok part509)))
    (glue (section_ok part521)
    (glue (section_ok part534) (section_ok part546))))
    (glue
    (glue (section_ok part558)
    (glue (section_ok part570) (section_ok part582)))
    (glue (section_ok part594)
    (glue (section_ok part606) (section_ok part617)))))
    (glue
    (glue
    (glue (section_ok part629)
    (glue (section_ok part640) (section_ok part651)))
    (glue (section_ok part662)
    (glue (section_ok part673) (section_ok part684))))
    (glue
    (glue (section_ok part695)
    (glue (section_ok part705) (section_ok part715)))
    (glue (section_ok part726)
    (glue (section_ok part736) (section_ok part746))))))

end
end A366724.LastFour
#print axioms A366724.LastFour.range483to756
