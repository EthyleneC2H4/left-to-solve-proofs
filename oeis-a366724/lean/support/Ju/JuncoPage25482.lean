import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at25482 : job kept 25482 = true := by decide +kernel
theorem tested25482 : Done 25482 25483 := one at25482
theorem at25483 : job kept 25483 = true := by decide +kernel
theorem tested25483 : Done 25483 25484 := one at25483
theorem at25484 : job kept 25484 = true := by decide +kernel
theorem tested25484 : Done 25484 25485 := one at25484
theorem at25485 : job kept 25485 = true := by decide +kernel
theorem tested25485 : Done 25485 25486 := one at25485
theorem at25486p0 : part 25486 0 = true := by decide +kernel
theorem at25486p1 : part 25486 1 = true := by decide +kernel
theorem at25486p2 : part 25486 2 = true := by decide +kernel
theorem at25486p3 : part 25486 3 = true := by decide +kernel
theorem tested25486 : Done 25486 25487 := one (join at25486p0 at25486p1 at25486p2 at25486p3)
theorem at25487 : job kept 25487 = true := by decide +kernel
theorem tested25487 : Done 25487 25488 := one at25487
theorem at25488 : job kept 25488 = true := by decide +kernel
theorem tested25488 : Done 25488 25489 := one at25488
theorem at25489p0 : part 25489 0 = true := by decide +kernel
theorem at25489p1 : part 25489 1 = true := by decide +kernel
theorem at25489p2 : part 25489 2 = true := by decide +kernel
theorem at25489p3 : part 25489 3 = true := by decide +kernel
theorem tested25489 : Done 25489 25490 := one (join at25489p0 at25489p1 at25489p2 at25489p3)
theorem at25490 : batch kept 25490 2 = true := by decide +kernel
theorem tested25490 : Done 25490 25492 := lane at25490
theorem at25492p0 : part 25492 0 = true := by decide +kernel
theorem at25492p1 : part 25492 1 = true := by decide +kernel
theorem at25492p2 : part 25492 2 = true := by decide +kernel
theorem at25492p3 : part 25492 3 = true := by decide +kernel
theorem tested25492 : Done 25492 25493 := one (join at25492p0 at25492p1 at25492p2 at25492p3)
theorem at25493 : job kept 25493 = true := by decide +kernel
theorem tested25493 : Done 25493 25494 := one at25493
theorem at25494 : job kept 25494 = true := by decide +kernel
theorem tested25494 : Done 25494 25495 := one at25494
theorem at25495 : job kept 25495 = true := by decide +kernel
theorem tested25495 : Done 25495 25496 := one at25495
theorem at25496 : job kept 25496 = true := by decide +kernel
theorem tested25496 : Done 25496 25497 := one at25496
theorem at25497 : job kept 25497 = true := by decide +kernel
theorem tested25497 : Done 25497 25498 := one at25497
theorem at25498 : job kept 25498 = true := by decide +kernel
theorem tested25498 : Done 25498 25499 := one at25498
theorem at25499 : job kept 25499 = true := by decide +kernel
theorem tested25499 : Done 25499 25500 := one at25499
theorem at25500p0 : part 25500 0 = true := by decide +kernel
theorem at25500p1 : part 25500 1 = true := by decide +kernel
theorem at25500p2 : part 25500 2 = true := by decide +kernel
theorem at25500p3 : part 25500 3 = true := by decide +kernel
theorem tested25500 : Done 25500 25501 := one (join at25500p0 at25500p1 at25500p2 at25500p3)
theorem at25501 : job kept 25501 = true := by decide +kernel
theorem tested25501 : Done 25501 25502 := one at25501
theorem at25502 : batch kept 25502 2 = true := by decide +kernel
theorem tested25502 : Done 25502 25504 := lane at25502
theorem at25504p0 : part 25504 0 = true := by decide +kernel
theorem at25504p1 : part 25504 1 = true := by decide +kernel
theorem at25504p2 : part 25504 2 = true := by decide +kernel
theorem at25504p3 : part 25504 3 = true := by decide +kernel
theorem tested25504 : Done 25504 25505 := one (join at25504p0 at25504p1 at25504p2 at25504p3)
theorem at25505 : job kept 25505 = true := by decide +kernel
theorem tested25505 : Done 25505 25506 := one at25505
theorem at25506 : job kept 25506 = true := by decide +kernel
theorem tested25506 : Done 25506 25507 := one at25506
theorem at25507 : job kept 25507 = true := by decide +kernel
theorem tested25507 : Done 25507 25508 := one at25507
theorem at25508 : job kept 25508 = true := by decide +kernel
theorem tested25508 : Done 25508 25509 := one at25508
theorem at25509 : job kept 25509 = true := by decide +kernel
theorem tested25509 : Done 25509 25510 := one at25509
theorem at25510p0 : part 25510 0 = true := by decide +kernel
theorem at25510p1 : part 25510 1 = true := by decide +kernel
theorem at25510p2 : part 25510 2 = true := by decide +kernel
theorem at25510p3 : part 25510 3 = true := by decide +kernel
theorem tested25510 : Done 25510 25511 := one (join at25510p0 at25510p1 at25510p2 at25510p3)
theorem at25511 : job kept 25511 = true := by decide +kernel
theorem tested25511 : Done 25511 25512 := one at25511
theorem at25512 : job kept 25512 = true := by decide +kernel
theorem tested25512 : Done 25512 25513 := one at25512
theorem at25513p0 : part 25513 0 = true := by decide +kernel
theorem at25513p1 : part 25513 1 = true := by decide +kernel
theorem at25513p2 : part 25513 2 = true := by decide +kernel
theorem at25513p3 : part 25513 3 = true := by decide +kernel
theorem tested25513 : Done 25513 25514 := one (join at25513p0 at25513p1 at25513p2 at25513p3)
theorem at25514 : job kept 25514 = true := by decide +kernel
theorem tested25514 : Done 25514 25515 := one at25514
theorem at25515 : job kept 25515 = true := by decide +kernel
theorem tested25515 : Done 25515 25516 := one at25515
theorem at25516p0 : part 25516 0 = true := by decide +kernel
theorem at25516p1 : part 25516 1 = true := by decide +kernel
theorem at25516p2 : part 25516 2 = true := by decide +kernel
theorem at25516p3 : part 25516 3 = true := by decide +kernel
theorem tested25516 : Done 25516 25517 := one (join at25516p0 at25516p1 at25516p2 at25516p3)
theorem at25517 : batch kept 25517 2 = true := by decide +kernel
theorem tested25517 : Done 25517 25519 := lane at25517
theorem at25519 : job kept 25519 = true := by decide +kernel
theorem tested25519 : Done 25519 25520 := one at25519
theorem at25520 : job kept 25520 = true := by decide +kernel
theorem tested25520 : Done 25520 25521 := one at25520
theorem at25521p0 : part 25521 0 = true := by decide +kernel
theorem at25521p1 : part 25521 1 = true := by decide +kernel
theorem at25521p2 : part 25521 2 = true := by decide +kernel
theorem at25521p3 : part 25521 3 = true := by decide +kernel
theorem tested25521 : Done 25521 25522 := one (join at25521p0 at25521p1 at25521p2 at25521p3)
theorem at25522 : job kept 25522 = true := by decide +kernel
theorem tested25522 : Done 25522 25523 := one at25522
theorem at25523 : job kept 25523 = true := by decide +kernel
theorem tested25523 : Done 25523 25524 := one at25523
theorem at25524p0 : part 25524 0 = true := by decide +kernel
theorem at25524p1 : part 25524 1 = true := by decide +kernel
theorem at25524p2 : part 25524 2 = true := by decide +kernel
theorem at25524p3 : part 25524 3 = true := by decide +kernel
theorem tested25524 : Done 25524 25525 := one (join at25524p0 at25524p1 at25524p2 at25524p3)
theorem at25525 : job kept 25525 = true := by decide +kernel
theorem tested25525 : Done 25525 25526 := one at25525
theorem at25526 : batch kept 25526 2 = true := by decide +kernel
theorem tested25526 : Done 25526 25528 := lane at25526
theorem at25528p0 : part 25528 0 = true := by decide +kernel
theorem at25528p1 : part 25528 1 = true := by decide +kernel
theorem at25528p2 : part 25528 2 = true := by decide +kernel
theorem at25528p3 : part 25528 3 = true := by decide +kernel
theorem tested25528 : Done 25528 25529 := one (join at25528p0 at25528p1 at25528p2 at25528p3)
theorem at25529 : job kept 25529 = true := by decide +kernel
theorem tested25529 : Done 25529 25530 := one at25529
theorem at25530 : job kept 25530 = true := by decide +kernel
theorem tested25530 : Done 25530 25531 := one at25530
theorem at25531 : job kept 25531 = true := by decide +kernel
theorem tested25531 : Done 25531 25532 := one at25531
theorem at25532 : batch kept 25532 2 = true := by decide +kernel
theorem tested25532 : Done 25532 25534 := lane at25532
theorem at25534p0 : part 25534 0 = true := by decide +kernel
theorem at25534p1 : part 25534 1 = true := by decide +kernel
theorem at25534p2 : part 25534 2 = true := by decide +kernel
theorem at25534p3 : part 25534 3 = true := by decide +kernel
theorem tested25534 : Done 25534 25535 := one (join at25534p0 at25534p1 at25534p2 at25534p3)
theorem at25535 : job kept 25535 = true := by decide +kernel
theorem tested25535 : Done 25535 25536 := one at25535
theorem at25536 : job kept 25536 = true := by decide +kernel
theorem tested25536 : Done 25536 25537 := one at25536
theorem at25537p0 : part 25537 0 = true := by decide +kernel
theorem at25537p1 : part 25537 1 = true := by decide +kernel
theorem at25537p2 : part 25537 2 = true := by decide +kernel
theorem at25537p3 : part 25537 3 = true := by decide +kernel
theorem tested25537 : Done 25537 25538 := one (join at25537p0 at25537p1 at25537p2 at25537p3)
theorem at25538 : job kept 25538 = true := by decide +kernel
theorem tested25538 : Done 25538 25539 := one at25538
theorem at25539 : job kept 25539 = true := by decide +kernel
theorem tested25539 : Done 25539 25540 := one at25539
theorem at25540p0 : part 25540 0 = true := by decide +kernel
theorem at25540p1 : part 25540 1 = true := by decide +kernel
theorem at25540p2 : part 25540 2 = true := by decide +kernel
theorem at25540p3 : part 25540 3 = true := by decide +kernel
theorem tested25540 : Done 25540 25541 := one (join at25540p0 at25540p1 at25540p2 at25540p3)
theorem at25541 : job kept 25541 = true := by decide +kernel
theorem tested25541 : Done 25541 25542 := one at25541
theorem at25542 : job kept 25542 = true := by decide +kernel
theorem tested25542 : Done 25542 25543 := one at25542
theorem at25543 : job kept 25543 = true := by decide +kernel
theorem tested25543 : Done 25543 25544 := one at25543
theorem at25544 : job kept 25544 = true := by decide +kernel
theorem tested25544 : Done 25544 25545 := one at25544
theorem at25545p0 : part 25545 0 = true := by decide +kernel
theorem at25545p1 : part 25545 1 = true := by decide +kernel
theorem at25545p2 : part 25545 2 = true := by decide +kernel
theorem at25545p3 : part 25545 3 = true := by decide +kernel
theorem tested25545 : Done 25545 25546 := one (join at25545p0 at25545p1 at25545p2 at25545p3)
theorem at25546p0 : part 25546 0 = true := by decide +kernel
theorem at25546p1 : part 25546 1 = true := by decide +kernel
theorem at25546p2 : part 25546 2 = true := by decide +kernel
theorem at25546p3 : part 25546 3 = true := by decide +kernel
theorem tested25546 : Done 25546 25547 := one (join at25546p0 at25546p1 at25546p2 at25546p3)
theorem at25547 : job kept 25547 = true := by decide +kernel
theorem tested25547 : Done 25547 25548 := one at25547
theorem at25548 : job kept 25548 = true := by decide +kernel
theorem tested25548 : Done 25548 25549 := one at25548
theorem at25549 : job kept 25549 = true := by decide +kernel
theorem tested25549 : Done 25549 25550 := one at25549
theorem at25550 : job kept 25550 = true := by decide +kernel
theorem tested25550 : Done 25550 25551 := one at25550
theorem at25551 : job kept 25551 = true := by decide +kernel
theorem tested25551 : Done 25551 25552 := one at25551
theorem at25552p0 : part 25552 0 = true := by decide +kernel
theorem at25552p1 : part 25552 1 = true := by decide +kernel
theorem at25552p2 : part 25552 2 = true := by decide +kernel
theorem at25552p3 : part 25552 3 = true := by decide +kernel
theorem tested25552 : Done 25552 25553 := one (join at25552p0 at25552p1 at25552p2 at25552p3)
theorem at25553 : job kept 25553 = true := by decide +kernel
theorem tested25553 : Done 25553 25554 := one at25553
theorem at25554 : job kept 25554 = true := by decide +kernel
theorem tested25554 : Done 25554 25555 := one at25554
theorem at25555 : job kept 25555 = true := by decide +kernel
theorem tested25555 : Done 25555 25556 := one at25555
theorem at25556 : job kept 25556 = true := by decide +kernel
theorem tested25556 : Done 25556 25557 := one at25556
theorem at25557 : job kept 25557 = true := by decide +kernel
theorem tested25557 : Done 25557 25558 := one at25557
theorem at25558 : job kept 25558 = true := by decide +kernel
theorem tested25558 : Done 25558 25559 := one at25558
theorem at25559 : job kept 25559 = true := by decide +kernel
theorem tested25559 : Done 25559 25560 := one at25559
theorem at25560 : job kept 25560 = true := by decide +kernel
theorem tested25560 : Done 25560 25561 := one at25560
theorem at25561p0 : part 25561 0 = true := by decide +kernel
theorem at25561p1 : part 25561 1 = true := by decide +kernel
theorem at25561p2 : part 25561 2 = true := by decide +kernel
theorem at25561p3 : part 25561 3 = true := by decide +kernel
theorem tested25561 : Done 25561 25562 := one (join at25561p0 at25561p1 at25561p2 at25561p3)
theorem at25562 : batch kept 25562 2 = true := by decide +kernel
theorem tested25562 : Done 25562 25564 := lane at25562
theorem at25564p0 : part 25564 0 = true := by decide +kernel
theorem at25564p1 : part 25564 1 = true := by decide +kernel
theorem at25564p2 : part 25564 2 = true := by decide +kernel
theorem at25564p3 : part 25564 3 = true := by decide +kernel
theorem tested25564 : Done 25564 25565 := one (join at25564p0 at25564p1 at25564p2 at25564p3)
theorem at25565 : job kept 25565 = true := by decide +kernel
theorem tested25565 : Done 25565 25566 := one at25565
theorem at25566p0 : part 25566 0 = true := by decide +kernel
theorem at25566p1 : part 25566 1 = true := by decide +kernel
theorem at25566p2 : part 25566 2 = true := by decide +kernel
theorem at25566p3 : part 25566 3 = true := by decide +kernel
theorem tested25566 : Done 25566 25567 := one (join at25566p0 at25566p1 at25566p2 at25566p3)
theorem at25567 : batch kept 25567 2 = true := by decide +kernel
theorem tested25567 : Done 25567 25569 := lane at25567
theorem at25569p0 : part 25569 0 = true := by decide +kernel
theorem at25569p1 : part 25569 1 = true := by decide +kernel
theorem at25569p2 : part 25569 2 = true := by decide +kernel
theorem at25569p3 : part 25569 3 = true := by decide +kernel
theorem tested25569 : Done 25569 25570 := one (join at25569p0 at25569p1 at25569p2 at25569p3)
theorem at25570p0 : part 25570 0 = true := by decide +kernel
theorem at25570p1 : part 25570 1 = true := by decide +kernel
theorem at25570p2 : part 25570 2 = true := by decide +kernel
theorem at25570p3 : part 25570 3 = true := by decide +kernel
theorem tested25570 : Done 25570 25571 := one (join at25570p0 at25570p1 at25570p2 at25570p3)
theorem at25571 : job kept 25571 = true := by decide +kernel
theorem tested25571 : Done 25571 25572 := one at25571
theorem at25572 : job kept 25572 = true := by decide +kernel
theorem tested25572 : Done 25572 25573 := one at25572
theorem at25573 : job kept 25573 = true := by decide +kernel
theorem tested25573 : Done 25573 25574 := one at25573
theorem at25574 : batch kept 25574 2 = true := by decide +kernel
theorem tested25574 : Done 25574 25576 := lane at25574
theorem at25576p0 : part 25576 0 = true := by decide +kernel
theorem at25576p1 : part 25576 1 = true := by decide +kernel
theorem at25576p2 : part 25576 2 = true := by decide +kernel
theorem at25576p3 : part 25576 3 = true := by decide +kernel
theorem tested25576 : Done 25576 25577 := one (join at25576p0 at25576p1 at25576p2 at25576p3)
theorem at25577 : job kept 25577 = true := by decide +kernel
theorem tested25577 : Done 25577 25578 := one at25577
theorem at25578 : job kept 25578 = true := by decide +kernel
theorem tested25578 : Done 25578 25579 := one at25578
theorem at25579 : job kept 25579 = true := by decide +kernel
theorem tested25579 : Done 25579 25580 := one at25579
theorem at25580 : job kept 25580 = true := by decide +kernel
theorem tested25580 : Done 25580 25581 := one at25580
theorem at25581 : job kept 25581 = true := by decide +kernel
theorem tested25581 : Done 25581 25582 := one at25581
theorem at25582 : job kept 25582 = true := by decide +kernel
theorem tested25582 : Done 25582 25583 := one at25582
theorem at25583 : job kept 25583 = true := by decide +kernel
theorem tested25583 : Done 25583 25584 := one at25583
theorem at25584p0 : part 25584 0 = true := by decide +kernel
theorem at25584p1 : part 25584 1 = true := by decide +kernel
theorem at25584p2 : part 25584 2 = true := by decide +kernel
theorem at25584p3 : part 25584 3 = true := by decide +kernel
theorem tested25584 : Done 25584 25585 := one (join at25584p0 at25584p1 at25584p2 at25584p3)
theorem at25585p0 : part 25585 0 = true := by decide +kernel
theorem at25585p1 : part 25585 1 = true := by decide +kernel
theorem at25585p2 : part 25585 2 = true := by decide +kernel
theorem at25585p3 : part 25585 3 = true := by decide +kernel
theorem tested25585 : Done 25585 25586 := one (join at25585p0 at25585p1 at25585p2 at25585p3)
theorem at25586 : job kept 25586 = true := by decide +kernel
theorem tested25586 : Done 25586 25587 := one at25586
theorem at25587 : job kept 25587 = true := by decide +kernel
theorem tested25587 : Done 25587 25588 := one at25587
theorem at25588p0 : part 25588 0 = true := by decide +kernel
theorem at25588p1 : part 25588 1 = true := by decide +kernel
theorem at25588p2 : part 25588 2 = true := by decide +kernel
theorem at25588p3 : part 25588 3 = true := by decide +kernel
theorem tested25588 : Done 25588 25589 := one (join at25588p0 at25588p1 at25588p2 at25588p3)
theorem at25589 : job kept 25589 = true := by decide +kernel
theorem tested25589 : Done 25589 25590 := one at25589
theorem at25590 : job kept 25590 = true := by decide +kernel
theorem tested25590 : Done 25590 25591 := one at25590
theorem at25591 : job kept 25591 = true := by decide +kernel
theorem tested25591 : Done 25591 25592 := one at25591
theorem at25592 : job kept 25592 = true := by decide +kernel
theorem tested25592 : Done 25592 25593 := one at25592
theorem at25593p0 : part 25593 0 = true := by decide +kernel
theorem at25593p1 : part 25593 1 = true := by decide +kernel
theorem at25593p2 : part 25593 2 = true := by decide +kernel
theorem at25593p3 : part 25593 3 = true := by decide +kernel
theorem tested25593 : Done 25593 25594 := one (join at25593p0 at25593p1 at25593p2 at25593p3)
theorem at25594p0 : part 25594 0 = true := by decide +kernel
theorem at25594p1 : part 25594 1 = true := by decide +kernel
theorem at25594p2 : part 25594 2 = true := by decide +kernel
theorem at25594p3 : part 25594 3 = true := by decide +kernel
theorem tested25594 : Done 25594 25595 := one (join at25594p0 at25594p1 at25594p2 at25594p3)
theorem at25595 : job kept 25595 = true := by decide +kernel
theorem tested25595 : Done 25595 25596 := one at25595
theorem at25596 : job kept 25596 = true := by decide +kernel
theorem tested25596 : Done 25596 25597 := one at25596
theorem at25597 : batch kept 25597 2 = true := by decide +kernel
theorem tested25597 : Done 25597 25599 := lane at25597
theorem at25599 : job kept 25599 = true := by decide +kernel
theorem tested25599 : Done 25599 25600 := one at25599
theorem at25600p0 : part 25600 0 = true := by decide +kernel
theorem at25600p1 : part 25600 1 = true := by decide +kernel
theorem at25600p2 : part 25600 2 = true := by decide +kernel
theorem at25600p3 : part 25600 3 = true := by decide +kernel
theorem tested25600 : Done 25600 25601 := one (join at25600p0 at25600p1 at25600p2 at25600p3)
theorem at25601 : job kept 25601 = true := by decide +kernel
theorem tested25601 : Done 25601 25602 := one at25601
theorem at25602 : job kept 25602 = true := by decide +kernel
theorem tested25602 : Done 25602 25603 := one at25602
theorem at25603 : job kept 25603 = true := by decide +kernel
theorem tested25603 : Done 25603 25604 := one at25603
theorem at25604 : job kept 25604 = true := by decide +kernel
theorem tested25604 : Done 25604 25605 := one at25604
theorem at25605 : job kept 25605 = true := by decide +kernel
theorem tested25605 : Done 25605 25606 := one at25605
theorem at25606p0 : part 25606 0 = true := by decide +kernel
theorem at25606p1 : part 25606 1 = true := by decide +kernel
theorem at25606p2 : part 25606 2 = true := by decide +kernel
theorem at25606p3 : part 25606 3 = true := by decide +kernel
theorem tested25606 : Done 25606 25607 := one (join at25606p0 at25606p1 at25606p2 at25606p3)
theorem at25607 : job kept 25607 = true := by decide +kernel
theorem tested25607 : Done 25607 25608 := one at25607
theorem at25608 : job kept 25608 = true := by decide +kernel
theorem tested25608 : Done 25608 25609 := one at25608
theorem at25609p0 : part 25609 0 = true := by decide +kernel
theorem at25609p1 : part 25609 1 = true := by decide +kernel
theorem at25609p2 : part 25609 2 = true := by decide +kernel
theorem at25609p3 : part 25609 3 = true := by decide +kernel
theorem tested25609 : Done 25609 25610 := one (join at25609p0 at25609p1 at25609p2 at25609p3)
theorem at25610 : job kept 25610 = true := by decide +kernel
theorem tested25610 : Done 25610 25611 := one at25610
theorem at25611 : job kept 25611 = true := by decide +kernel
theorem tested25611 : Done 25611 25612 := one at25611
theorem at25612p0 : part 25612 0 = true := by decide +kernel
theorem at25612p1 : part 25612 1 = true := by decide +kernel
theorem at25612p2 : part 25612 2 = true := by decide +kernel
theorem at25612p3 : part 25612 3 = true := by decide +kernel
theorem tested25612 : Done 25612 25613 := one (join at25612p0 at25612p1 at25612p2 at25612p3)
theorem at25613 : job kept 25613 = true := by decide +kernel
theorem tested25613 : Done 25613 25614 := one at25613
theorem at25614 : job kept 25614 = true := by decide +kernel
theorem tested25614 : Done 25614 25615 := one at25614
theorem at25615 : job kept 25615 = true := by decide +kernel
theorem tested25615 : Done 25615 25616 := one at25615
theorem at25616 : job kept 25616 = true := by decide +kernel
theorem tested25616 : Done 25616 25617 := one at25616
theorem at25617 : job kept 25617 = true := by decide +kernel
theorem tested25617 : Done 25617 25618 := one at25617
theorem at25618 : job kept 25618 = true := by decide +kernel
theorem tested25618 : Done 25618 25619 := one at25618
theorem at25619 : job kept 25619 = true := by decide +kernel
theorem tested25619 : Done 25619 25620 := one at25619
theorem at25620p0 : part 25620 0 = true := by decide +kernel
theorem at25620p1 : part 25620 1 = true := by decide +kernel
theorem at25620p2 : part 25620 2 = true := by decide +kernel
theorem at25620p3 : part 25620 3 = true := by decide +kernel
theorem tested25620 : Done 25620 25621 := one (join at25620p0 at25620p1 at25620p2 at25620p3)
theorem at25621 : job kept 25621 = true := by decide +kernel
theorem tested25621 : Done 25621 25622 := one at25621
theorem at25622 : batch kept 25622 2 = true := by decide +kernel
theorem tested25622 : Done 25622 25624 := lane at25622
theorem at25624p0 : part 25624 0 = true := by decide +kernel
theorem at25624p1 : part 25624 1 = true := by decide +kernel
theorem at25624p2 : part 25624 2 = true := by decide +kernel
theorem at25624p3 : part 25624 3 = true := by decide +kernel
theorem tested25624 : Done 25624 25625 := one (join at25624p0 at25624p1 at25624p2 at25624p3)
theorem at25625 : job kept 25625 = true := by decide +kernel
theorem tested25625 : Done 25625 25626 := one at25625
theorem at25626 : job kept 25626 = true := by decide +kernel
theorem tested25626 : Done 25626 25627 := one at25626
theorem at25627 : job kept 25627 = true := by decide +kernel
theorem tested25627 : Done 25627 25628 := one at25627
theorem at25628 : job kept 25628 = true := by decide +kernel
theorem tested25628 : Done 25628 25629 := one at25628
theorem at25629 : job kept 25629 = true := by decide +kernel
theorem tested25629 : Done 25629 25630 := one at25629
theorem at25630 : job kept 25630 = true := by decide +kernel
theorem tested25630 : Done 25630 25631 := one at25630
theorem at25631 : job kept 25631 = true := by decide +kernel
theorem tested25631 : Done 25631 25632 := one at25631
theorem at25632 : job kept 25632 = true := by decide +kernel
theorem tested25632 : Done 25632 25633 := one at25632
theorem at25633p0 : part 25633 0 = true := by decide +kernel
theorem at25633p1 : part 25633 1 = true := by decide +kernel
theorem at25633p2 : part 25633 2 = true := by decide +kernel
theorem at25633p3 : part 25633 3 = true := by decide +kernel
theorem tested25633 : Done 25633 25634 := one (join at25633p0 at25633p1 at25633p2 at25633p3)
theorem at25634 : job kept 25634 = true := by decide +kernel
theorem tested25634 : Done 25634 25635 := one at25634
theorem at25635 : job kept 25635 = true := by decide +kernel
theorem tested25635 : Done 25635 25636 := one at25635
theorem at25636p0 : part 25636 0 = true := by decide +kernel
theorem at25636p1 : part 25636 1 = true := by decide +kernel
theorem at25636p2 : part 25636 2 = true := by decide +kernel
theorem at25636p3 : part 25636 3 = true := by decide +kernel
theorem tested25636 : Done 25636 25637 := one (join at25636p0 at25636p1 at25636p2 at25636p3)
theorem at25637 : batch kept 25637 2 = true := by decide +kernel
theorem tested25637 : Done 25637 25639 := lane at25637
theorem at25639 : job kept 25639 = true := by decide +kernel
theorem tested25639 : Done 25639 25640 := one at25639
theorem at25640 : job kept 25640 = true := by decide +kernel
theorem tested25640 : Done 25640 25641 := one at25640
theorem at25641p0 : part 25641 0 = true := by decide +kernel
theorem at25641p1 : part 25641 1 = true := by decide +kernel
theorem at25641p2 : part 25641 2 = true := by decide +kernel
theorem at25641p3 : part 25641 3 = true := by decide +kernel
theorem tested25641 : Done 25641 25642 := one (join at25641p0 at25641p1 at25641p2 at25641p3)
theorem at25642 : job kept 25642 = true := by decide +kernel
theorem tested25642 : Done 25642 25643 := one at25642
theorem at25643 : job kept 25643 = true := by decide +kernel
theorem tested25643 : Done 25643 25644 := one at25643
theorem at25644 : job kept 25644 = true := by decide +kernel
theorem tested25644 : Done 25644 25645 := one at25644
theorem at25645 : job kept 25645 = true := by decide +kernel
theorem tested25645 : Done 25645 25646 := one at25645
theorem at25646 : job kept 25646 = true := by decide +kernel
theorem tested25646 : Done 25646 25647 := one at25646
theorem at25647 : job kept 25647 = true := by decide +kernel
theorem tested25647 : Done 25647 25648 := one at25647
theorem at25648 : job kept 25648 = true := by decide +kernel
theorem tested25648 : Done 25648 25649 := one at25648
theorem at25649 : job kept 25649 = true := by decide +kernel
theorem tested25649 : Done 25649 25650 := one at25649
theorem at25650 : job kept 25650 = true := by decide +kernel
theorem tested25650 : Done 25650 25651 := one at25650
theorem at25651 : job kept 25651 = true := by decide +kernel
theorem tested25651 : Done 25651 25652 := one at25651
theorem at25652 : batch kept 25652 2 = true := by decide +kernel
theorem tested25652 : Done 25652 25654 := lane at25652
theorem at25654p0 : part 25654 0 = true := by decide +kernel
theorem at25654p1 : part 25654 1 = true := by decide +kernel
theorem at25654p2 : part 25654 2 = true := by decide +kernel
theorem at25654p3 : part 25654 3 = true := by decide +kernel
theorem tested25654 : Done 25654 25655 := one (join at25654p0 at25654p1 at25654p2 at25654p3)
theorem at25655 : job kept 25655 = true := by decide +kernel
theorem tested25655 : Done 25655 25656 := one at25655
theorem at25656p0 : part 25656 0 = true := by decide +kernel
theorem at25656p1 : part 25656 1 = true := by decide +kernel
theorem at25656p2 : part 25656 2 = true := by decide +kernel
theorem at25656p3 : part 25656 3 = true := by decide +kernel
theorem tested25656 : Done 25656 25657 := one (join at25656p0 at25656p1 at25656p2 at25656p3)

theorem page25482 : Done 25482 25657 :=
  (pair (pair (pair (pair (pair (pair (pair tested25482 tested25483) (pair tested25484 (pair tested25485 tested25486))) (pair (pair tested25487 tested25488) (pair tested25489 (pair tested25490 tested25492)))) (pair (pair (pair tested25493 tested25494) (pair tested25495 (pair tested25496 tested25497))) (pair (pair tested25498 tested25499) (pair tested25500 (pair tested25501 tested25502))))) (pair (pair (pair (pair tested25504 tested25505) (pair tested25506 (pair tested25507 tested25508))) (pair (pair tested25509 tested25510) (pair tested25511 (pair tested25512 tested25513)))) (pair (pair (pair tested25514 tested25515) (pair tested25516 (pair tested25517 tested25519))) (pair (pair tested25520 tested25521) (pair tested25522 (pair tested25523 tested25524)))))) (pair (pair (pair (pair (pair tested25525 tested25526) (pair tested25528 (pair tested25529 tested25530))) (pair (pair tested25531 tested25532) (pair tested25534 (pair tested25535 tested25536)))) (pair (pair (pair tested25537 tested25538) (pair tested25539 (pair tested25540 tested25541))) (pair (pair tested25542 tested25543) (pair tested25544 (pair tested25545 tested25546))))) (pair (pair (pair (pair tested25547 tested25548) (pair tested25549 (pair tested25550 tested25551))) (pair (pair tested25552 tested25553) (pair tested25554 (pair tested25555 tested25556)))) (pair (pair (pair tested25557 tested25558) (pair tested25559 (pair tested25560 tested25561))) (pair (pair tested25562 (pair tested25564 tested25565)) (pair tested25566 (pair tested25567 tested25569))))))) (pair (pair (pair (pair (pair (pair tested25570 tested25571) (pair tested25572 (pair tested25573 tested25574))) (pair (pair tested25576 tested25577) (pair tested25578 (pair tested25579 tested25580)))) (pair (pair (pair tested25581 tested25582) (pair tested25583 (pair tested25584 tested25585))) (pair (pair tested25586 tested25587) (pair tested25588 (pair tested25589 tested25590))))) (pair (pair (pair (pair tested25591 tested25592) (pair tested25593 (pair tested25594 tested25595))) (pair (pair tested25596 tested25597) (pair tested25599 (pair tested25600 tested25601)))) (pair (pair (pair tested25602 tested25603) (pair tested25604 (pair tested25605 tested25606))) (pair (pair tested25607 (pair tested25608 tested25609)) (pair tested25610 (pair tested25611 tested25612)))))) (pair (pair (pair (pair (pair tested25613 tested25614) (pair tested25615 (pair tested25616 tested25617))) (pair (pair tested25618 tested25619) (pair tested25620 (pair tested25621 tested25622)))) (pair (pair (pair tested25624 tested25625) (pair tested25626 (pair tested25627 tested25628))) (pair (pair tested25629 tested25630) (pair tested25631 (pair tested25632 tested25633))))) (pair (pair (pair (pair tested25634 tested25635) (pair tested25636 (pair tested25637 tested25639))) (pair (pair tested25640 tested25641) (pair tested25642 (pair tested25643 tested25644)))) (pair (pair (pair tested25645 tested25646) (pair tested25647 (pair tested25648 tested25649))) (pair (pair tested25650 (pair tested25651 tested25652)) (pair tested25654 (pair tested25655 tested25656))))))))

end A366724.Junco
#print axioms A366724.Junco.page25482
