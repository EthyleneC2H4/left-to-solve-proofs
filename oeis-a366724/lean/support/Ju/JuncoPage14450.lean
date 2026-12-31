import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at14450 : job kept 14450 = true := by decide +kernel
theorem tested14450 : Done 14450 14451 := one at14450
theorem at14451 : job kept 14451 = true := by decide +kernel
theorem tested14451 : Done 14451 14452 := one at14451
theorem at14452p0 : part 14452 0 = true := by decide +kernel
theorem at14452p1 : part 14452 1 = true := by decide +kernel
theorem at14452p2 : part 14452 2 = true := by decide +kernel
theorem at14452p3 : part 14452 3 = true := by decide +kernel
theorem tested14452 : Done 14452 14453 := one (join at14452p0 at14452p1 at14452p2 at14452p3)
theorem at14453 : job kept 14453 = true := by decide +kernel
theorem tested14453 : Done 14453 14454 := one at14453
theorem at14454 : job kept 14454 = true := by decide +kernel
theorem tested14454 : Done 14454 14455 := one at14454
theorem at14455 : job kept 14455 = true := by decide +kernel
theorem tested14455 : Done 14455 14456 := one at14455
theorem at14456 : job kept 14456 = true := by decide +kernel
theorem tested14456 : Done 14456 14457 := one at14456
theorem at14457p0 : part 14457 0 = true := by decide +kernel
theorem at14457p1 : part 14457 1 = true := by decide +kernel
theorem at14457p2 : part 14457 2 = true := by decide +kernel
theorem at14457p3 : part 14457 3 = true := by decide +kernel
theorem tested14457 : Done 14457 14458 := one (join at14457p0 at14457p1 at14457p2 at14457p3)
theorem at14458 : job kept 14458 = true := by decide +kernel
theorem tested14458 : Done 14458 14459 := one at14458
theorem at14459 : job kept 14459 = true := by decide +kernel
theorem tested14459 : Done 14459 14460 := one at14459
theorem at14460 : job kept 14460 = true := by decide +kernel
theorem tested14460 : Done 14460 14461 := one at14460
theorem at14461 : job kept 14461 = true := by decide +kernel
theorem tested14461 : Done 14461 14462 := one at14461
theorem at14462 : batch kept 14462 2 = true := by decide +kernel
theorem tested14462 : Done 14462 14464 := lane at14462
theorem at14464p0 : part 14464 0 = true := by decide +kernel
theorem at14464p1 : part 14464 1 = true := by decide +kernel
theorem at14464p2 : part 14464 2 = true := by decide +kernel
theorem at14464p3 : part 14464 3 = true := by decide +kernel
theorem tested14464 : Done 14464 14465 := one (join at14464p0 at14464p1 at14464p2 at14464p3)
theorem at14465 : job kept 14465 = true := by decide +kernel
theorem tested14465 : Done 14465 14466 := one at14465
theorem at14466 : job kept 14466 = true := by decide +kernel
theorem tested14466 : Done 14466 14467 := one at14466
theorem at14467 : job kept 14467 = true := by decide +kernel
theorem tested14467 : Done 14467 14468 := one at14467
theorem at14468 : job kept 14468 = true := by decide +kernel
theorem tested14468 : Done 14468 14469 := one at14468
theorem at14469 : job kept 14469 = true := by decide +kernel
theorem tested14469 : Done 14469 14470 := one at14469
theorem at14470p0 : part 14470 0 = true := by decide +kernel
theorem at14470p1 : part 14470 1 = true := by decide +kernel
theorem at14470p2 : part 14470 2 = true := by decide +kernel
theorem at14470p3 : part 14470 3 = true := by decide +kernel
theorem tested14470 : Done 14470 14471 := one (join at14470p0 at14470p1 at14470p2 at14470p3)
theorem at14471 : job kept 14471 = true := by decide +kernel
theorem tested14471 : Done 14471 14472 := one at14471
theorem at14472 : job kept 14472 = true := by decide +kernel
theorem tested14472 : Done 14472 14473 := one at14472
theorem at14473p0 : part 14473 0 = true := by decide +kernel
theorem at14473p1 : part 14473 1 = true := by decide +kernel
theorem at14473p2 : part 14473 2 = true := by decide +kernel
theorem at14473p3 : part 14473 3 = true := by decide +kernel
theorem tested14473 : Done 14473 14474 := one (join at14473p0 at14473p1 at14473p2 at14473p3)
theorem at14474 : job kept 14474 = true := by decide +kernel
theorem tested14474 : Done 14474 14475 := one at14474
theorem at14475 : job kept 14475 = true := by decide +kernel
theorem tested14475 : Done 14475 14476 := one at14475
theorem at14476p0 : part 14476 0 = true := by decide +kernel
theorem at14476p1 : part 14476 1 = true := by decide +kernel
theorem at14476p2 : part 14476 2 = true := by decide +kernel
theorem at14476p3 : part 14476 3 = true := by decide +kernel
theorem tested14476 : Done 14476 14477 := one (join at14476p0 at14476p1 at14476p2 at14476p3)
theorem at14477 : job kept 14477 = true := by decide +kernel
theorem tested14477 : Done 14477 14478 := one at14477
theorem at14478 : job kept 14478 = true := by decide +kernel
theorem tested14478 : Done 14478 14479 := one at14478
theorem at14479 : job kept 14479 = true := by decide +kernel
theorem tested14479 : Done 14479 14480 := one at14479
theorem at14480 : job kept 14480 = true := by decide +kernel
theorem tested14480 : Done 14480 14481 := one at14480
theorem at14481p0 : part 14481 0 = true := by decide +kernel
theorem at14481p1 : part 14481 1 = true := by decide +kernel
theorem at14481p2 : part 14481 2 = true := by decide +kernel
theorem at14481p3 : part 14481 3 = true := by decide +kernel
theorem tested14481 : Done 14481 14482 := one (join at14481p0 at14481p1 at14481p2 at14481p3)
theorem at14482 : job kept 14482 = true := by decide +kernel
theorem tested14482 : Done 14482 14483 := one at14482
theorem at14483 : job kept 14483 = true := by decide +kernel
theorem tested14483 : Done 14483 14484 := one at14483
theorem at14484p0 : part 14484 0 = true := by decide +kernel
theorem at14484p1 : part 14484 1 = true := by decide +kernel
theorem at14484p2 : part 14484 2 = true := by decide +kernel
theorem at14484p3 : part 14484 3 = true := by decide +kernel
theorem tested14484 : Done 14484 14485 := one (join at14484p0 at14484p1 at14484p2 at14484p3)
theorem at14485 : job kept 14485 = true := by decide +kernel
theorem tested14485 : Done 14485 14486 := one at14485
theorem at14486 : batch kept 14486 2 = true := by decide +kernel
theorem tested14486 : Done 14486 14488 := lane at14486
theorem at14488 : job kept 14488 = true := by decide +kernel
theorem tested14488 : Done 14488 14489 := one at14488
theorem at14489 : job kept 14489 = true := by decide +kernel
theorem tested14489 : Done 14489 14490 := one at14489
theorem at14490 : job kept 14490 = true := by decide +kernel
theorem tested14490 : Done 14490 14491 := one at14490
theorem at14491 : job kept 14491 = true := by decide +kernel
theorem tested14491 : Done 14491 14492 := one at14491
theorem at14492 : batch kept 14492 2 = true := by decide +kernel
theorem tested14492 : Done 14492 14494 := lane at14492
theorem at14494p0 : part 14494 0 = true := by decide +kernel
theorem at14494p1 : part 14494 1 = true := by decide +kernel
theorem at14494p2 : part 14494 2 = true := by decide +kernel
theorem at14494p3 : part 14494 3 = true := by decide +kernel
theorem tested14494 : Done 14494 14495 := one (join at14494p0 at14494p1 at14494p2 at14494p3)
theorem at14495 : job kept 14495 = true := by decide +kernel
theorem tested14495 : Done 14495 14496 := one at14495
theorem at14496p0 : part 14496 0 = true := by decide +kernel
theorem at14496p1 : part 14496 1 = true := by decide +kernel
theorem at14496p2 : part 14496 2 = true := by decide +kernel
theorem at14496p3 : part 14496 3 = true := by decide +kernel
theorem tested14496 : Done 14496 14497 := one (join at14496p0 at14496p1 at14496p2 at14496p3)
theorem at14497p0 : part 14497 0 = true := by decide +kernel
theorem at14497p1 : part 14497 1 = true := by decide +kernel
theorem at14497p2 : part 14497 2 = true := by decide +kernel
theorem at14497p3 : part 14497 3 = true := by decide +kernel
theorem tested14497 : Done 14497 14498 := one (join at14497p0 at14497p1 at14497p2 at14497p3)
theorem at14498 : job kept 14498 = true := by decide +kernel
theorem tested14498 : Done 14498 14499 := one at14498
theorem at14499 : job kept 14499 = true := by decide +kernel
theorem tested14499 : Done 14499 14500 := one at14499
theorem at14500p0 : part 14500 0 = true := by decide +kernel
theorem at14500p1 : part 14500 1 = true := by decide +kernel
theorem at14500p2 : part 14500 2 = true := by decide +kernel
theorem at14500p3 : part 14500 3 = true := by decide +kernel
theorem tested14500 : Done 14500 14501 := one (join at14500p0 at14500p1 at14500p2 at14500p3)
theorem at14501 : batch kept 14501 2 = true := by decide +kernel
theorem tested14501 : Done 14501 14503 := lane at14501
theorem at14503 : job kept 14503 = true := by decide +kernel
theorem tested14503 : Done 14503 14504 := one at14503
theorem at14504 : job kept 14504 = true := by decide +kernel
theorem tested14504 : Done 14504 14505 := one at14504
theorem at14505p0 : part 14505 0 = true := by decide +kernel
theorem at14505p1 : part 14505 1 = true := by decide +kernel
theorem at14505p2 : part 14505 2 = true := by decide +kernel
theorem at14505p3 : part 14505 3 = true := by decide +kernel
theorem tested14505 : Done 14505 14506 := one (join at14505p0 at14505p1 at14505p2 at14505p3)
theorem at14506p0 : part 14506 0 = true := by decide +kernel
theorem at14506p1 : part 14506 1 = true := by decide +kernel
theorem at14506p2 : part 14506 2 = true := by decide +kernel
theorem at14506p3 : part 14506 3 = true := by decide +kernel
theorem tested14506 : Done 14506 14507 := one (join at14506p0 at14506p1 at14506p2 at14506p3)
theorem at14507 : job kept 14507 = true := by decide +kernel
theorem tested14507 : Done 14507 14508 := one at14507
theorem at14508 : job kept 14508 = true := by decide +kernel
theorem tested14508 : Done 14508 14509 := one at14508
theorem at14509 : job kept 14509 = true := by decide +kernel
theorem tested14509 : Done 14509 14510 := one at14509
theorem at14510 : job kept 14510 = true := by decide +kernel
theorem tested14510 : Done 14510 14511 := one at14510
theorem at14511 : job kept 14511 = true := by decide +kernel
theorem tested14511 : Done 14511 14512 := one at14511
theorem at14512p0 : part 14512 0 = true := by decide +kernel
theorem at14512p1 : part 14512 1 = true := by decide +kernel
theorem at14512p2 : part 14512 2 = true := by decide +kernel
theorem at14512p3 : part 14512 3 = true := by decide +kernel
theorem tested14512 : Done 14512 14513 := one (join at14512p0 at14512p1 at14512p2 at14512p3)
theorem at14513 : job kept 14513 = true := by decide +kernel
theorem tested14513 : Done 14513 14514 := one at14513
theorem at14514 : job kept 14514 = true := by decide +kernel
theorem tested14514 : Done 14514 14515 := one at14514
theorem at14515 : job kept 14515 = true := by decide +kernel
theorem tested14515 : Done 14515 14516 := one at14515
theorem at14516 : job kept 14516 = true := by decide +kernel
theorem tested14516 : Done 14516 14517 := one at14516
theorem at14517 : job kept 14517 = true := by decide +kernel
theorem tested14517 : Done 14517 14518 := one at14517
theorem at14518 : job kept 14518 = true := by decide +kernel
theorem tested14518 : Done 14518 14519 := one at14518
theorem at14519 : job kept 14519 = true := by decide +kernel
theorem tested14519 : Done 14519 14520 := one at14519
theorem at14520p0 : part 14520 0 = true := by decide +kernel
theorem at14520p1 : part 14520 1 = true := by decide +kernel
theorem at14520p2 : part 14520 2 = true := by decide +kernel
theorem at14520p3 : part 14520 3 = true := by decide +kernel
theorem tested14520 : Done 14520 14521 := one (join at14520p0 at14520p1 at14520p2 at14520p3)
theorem at14521p0 : part 14521 0 = true := by decide +kernel
theorem at14521p1 : part 14521 1 = true := by decide +kernel
theorem at14521p2 : part 14521 2 = true := by decide +kernel
theorem at14521p3 : part 14521 3 = true := by decide +kernel
theorem tested14521 : Done 14521 14522 := one (join at14521p0 at14521p1 at14521p2 at14521p3)
theorem at14522 : batch kept 14522 2 = true := by decide +kernel
theorem tested14522 : Done 14522 14524 := lane at14522
theorem at14524p0 : part 14524 0 = true := by decide +kernel
theorem at14524p1 : part 14524 1 = true := by decide +kernel
theorem at14524p2 : part 14524 2 = true := by decide +kernel
theorem at14524p3 : part 14524 3 = true := by decide +kernel
theorem tested14524 : Done 14524 14525 := one (join at14524p0 at14524p1 at14524p2 at14524p3)
theorem at14525 : job kept 14525 = true := by decide +kernel
theorem tested14525 : Done 14525 14526 := one at14525
theorem at14526 : job kept 14526 = true := by decide +kernel
theorem tested14526 : Done 14526 14527 := one at14526
theorem at14527 : job kept 14527 = true := by decide +kernel
theorem tested14527 : Done 14527 14528 := one at14527
theorem at14528 : job kept 14528 = true := by decide +kernel
theorem tested14528 : Done 14528 14529 := one at14528
theorem at14529p0 : part 14529 0 = true := by decide +kernel
theorem at14529p1 : part 14529 1 = true := by decide +kernel
theorem at14529p2 : part 14529 2 = true := by decide +kernel
theorem at14529p3 : part 14529 3 = true := by decide +kernel
theorem tested14529 : Done 14529 14530 := one (join at14529p0 at14529p1 at14529p2 at14529p3)
theorem at14530 : job kept 14530 = true := by decide +kernel
theorem tested14530 : Done 14530 14531 := one at14530
theorem at14531 : job kept 14531 = true := by decide +kernel
theorem tested14531 : Done 14531 14532 := one at14531
theorem at14532 : job kept 14532 = true := by decide +kernel
theorem tested14532 : Done 14532 14533 := one at14532
theorem at14533 : job kept 14533 = true := by decide +kernel
theorem tested14533 : Done 14533 14534 := one at14533
theorem at14534 : job kept 14534 = true := by decide +kernel
theorem tested14534 : Done 14534 14535 := one at14534
theorem at14535 : job kept 14535 = true := by decide +kernel
theorem tested14535 : Done 14535 14536 := one at14535
theorem at14536p0 : part 14536 0 = true := by decide +kernel
theorem at14536p1 : part 14536 1 = true := by decide +kernel
theorem at14536p2 : part 14536 2 = true := by decide +kernel
theorem at14536p3 : part 14536 3 = true := by decide +kernel
theorem tested14536 : Done 14536 14537 := one (join at14536p0 at14536p1 at14536p2 at14536p3)
theorem at14537 : job kept 14537 = true := by decide +kernel
theorem tested14537 : Done 14537 14538 := one at14537
theorem at14538 : job kept 14538 = true := by decide +kernel
theorem tested14538 : Done 14538 14539 := one at14538
theorem at14539 : job kept 14539 = true := by decide +kernel
theorem tested14539 : Done 14539 14540 := one at14539
theorem at14540 : job kept 14540 = true := by decide +kernel
theorem tested14540 : Done 14540 14541 := one at14540
theorem at14541 : job kept 14541 = true := by decide +kernel
theorem tested14541 : Done 14541 14542 := one at14541
theorem at14542 : job kept 14542 = true := by decide +kernel
theorem tested14542 : Done 14542 14543 := one at14542
theorem at14543 : job kept 14543 = true := by decide +kernel
theorem tested14543 : Done 14543 14544 := one at14543
theorem at14544 : job kept 14544 = true := by decide +kernel
theorem tested14544 : Done 14544 14545 := one at14544
theorem at14545p0 : part 14545 0 = true := by decide +kernel
theorem at14545p1 : part 14545 1 = true := by decide +kernel
theorem at14545p2 : part 14545 2 = true := by decide +kernel
theorem at14545p3 : part 14545 3 = true := by decide +kernel
theorem tested14545 : Done 14545 14546 := one (join at14545p0 at14545p1 at14545p2 at14545p3)
theorem at14546 : batch kept 14546 2 = true := by decide +kernel
theorem tested14546 : Done 14546 14548 := lane at14546
theorem at14548p0 : part 14548 0 = true := by decide +kernel
theorem at14548p1 : part 14548 1 = true := by decide +kernel
theorem at14548p2 : part 14548 2 = true := by decide +kernel
theorem at14548p3 : part 14548 3 = true := by decide +kernel
theorem tested14548 : Done 14548 14549 := one (join at14548p0 at14548p1 at14548p2 at14548p3)
theorem at14549 : job kept 14549 = true := by decide +kernel
theorem tested14549 : Done 14549 14550 := one at14549
theorem at14550 : job kept 14550 = true := by decide +kernel
theorem tested14550 : Done 14550 14551 := one at14550
theorem at14551 : job kept 14551 = true := by decide +kernel
theorem tested14551 : Done 14551 14552 := one at14551
theorem at14552 : job kept 14552 = true := by decide +kernel
theorem tested14552 : Done 14552 14553 := one at14552
theorem at14553 : job kept 14553 = true := by decide +kernel
theorem tested14553 : Done 14553 14554 := one at14553
theorem at14554p0 : part 14554 0 = true := by decide +kernel
theorem at14554p1 : part 14554 1 = true := by decide +kernel
theorem at14554p2 : part 14554 2 = true := by decide +kernel
theorem at14554p3 : part 14554 3 = true := by decide +kernel
theorem tested14554 : Done 14554 14555 := one (join at14554p0 at14554p1 at14554p2 at14554p3)
theorem at14555 : job kept 14555 = true := by decide +kernel
theorem tested14555 : Done 14555 14556 := one at14555
theorem at14556 : job kept 14556 = true := by decide +kernel
theorem tested14556 : Done 14556 14557 := one at14556
theorem at14557 : batch kept 14557 2 = true := by decide +kernel
theorem tested14557 : Done 14557 14559 := lane at14557
theorem at14559 : job kept 14559 = true := by decide +kernel
theorem tested14559 : Done 14559 14560 := one at14559
theorem at14560p0 : part 14560 0 = true := by decide +kernel
theorem at14560p1 : part 14560 1 = true := by decide +kernel
theorem at14560p2 : part 14560 2 = true := by decide +kernel
theorem at14560p3 : part 14560 3 = true := by decide +kernel
theorem tested14560 : Done 14560 14561 := one (join at14560p0 at14560p1 at14560p2 at14560p3)
theorem at14561 : job kept 14561 = true := by decide +kernel
theorem tested14561 : Done 14561 14562 := one at14561
theorem at14562 : job kept 14562 = true := by decide +kernel
theorem tested14562 : Done 14562 14563 := one at14562
theorem at14563 : job kept 14563 = true := by decide +kernel
theorem tested14563 : Done 14563 14564 := one at14563
theorem at14564 : job kept 14564 = true := by decide +kernel
theorem tested14564 : Done 14564 14565 := one at14564
theorem at14565 : job kept 14565 = true := by decide +kernel
theorem tested14565 : Done 14565 14566 := one at14565
theorem at14566p0 : part 14566 0 = true := by decide +kernel
theorem at14566p1 : part 14566 1 = true := by decide +kernel
theorem at14566p2 : part 14566 2 = true := by decide +kernel
theorem at14566p3 : part 14566 3 = true := by decide +kernel
theorem tested14566 : Done 14566 14567 := one (join at14566p0 at14566p1 at14566p2 at14566p3)
theorem at14567 : job kept 14567 = true := by decide +kernel
theorem tested14567 : Done 14567 14568 := one at14567
theorem at14568 : job kept 14568 = true := by decide +kernel
theorem tested14568 : Done 14568 14569 := one at14568
theorem at14569p0 : part 14569 0 = true := by decide +kernel
theorem at14569p1 : part 14569 1 = true := by decide +kernel
theorem at14569p2 : part 14569 2 = true := by decide +kernel
theorem at14569p3 : part 14569 3 = true := by decide +kernel
theorem tested14569 : Done 14569 14570 := one (join at14569p0 at14569p1 at14569p2 at14569p3)
theorem at14570 : batch kept 14570 2 = true := by decide +kernel
theorem tested14570 : Done 14570 14572 := lane at14570
theorem at14572 : job kept 14572 = true := by decide +kernel
theorem tested14572 : Done 14572 14573 := one at14572
theorem at14573 : job kept 14573 = true := by decide +kernel
theorem tested14573 : Done 14573 14574 := one at14573
theorem at14574 : job kept 14574 = true := by decide +kernel
theorem tested14574 : Done 14574 14575 := one at14574
theorem at14575 : job kept 14575 = true := by decide +kernel
theorem tested14575 : Done 14575 14576 := one at14575
theorem at14576 : job kept 14576 = true := by decide +kernel
theorem tested14576 : Done 14576 14577 := one at14576
theorem at14577 : job kept 14577 = true := by decide +kernel
theorem tested14577 : Done 14577 14578 := one at14577
theorem at14578 : job kept 14578 = true := by decide +kernel
theorem tested14578 : Done 14578 14579 := one at14578
theorem at14579 : job kept 14579 = true := by decide +kernel
theorem tested14579 : Done 14579 14580 := one at14579
theorem at14580p0 : part 14580 0 = true := by decide +kernel
theorem at14580p1 : part 14580 1 = true := by decide +kernel
theorem at14580p2 : part 14580 2 = true := by decide +kernel
theorem at14580p3 : part 14580 3 = true := by decide +kernel
theorem tested14580 : Done 14580 14581 := one (join at14580p0 at14580p1 at14580p2 at14580p3)
theorem at14581 : job kept 14581 = true := by decide +kernel
theorem tested14581 : Done 14581 14582 := one at14581
theorem at14582 : batch kept 14582 2 = true := by decide +kernel
theorem tested14582 : Done 14582 14584 := lane at14582
theorem at14584p0 : part 14584 0 = true := by decide +kernel
theorem at14584p1 : part 14584 1 = true := by decide +kernel
theorem at14584p2 : part 14584 2 = true := by decide +kernel
theorem at14584p3 : part 14584 3 = true := by decide +kernel
theorem tested14584 : Done 14584 14585 := one (join at14584p0 at14584p1 at14584p2 at14584p3)
theorem at14585 : job kept 14585 = true := by decide +kernel
theorem tested14585 : Done 14585 14586 := one at14585
theorem at14586 : job kept 14586 = true := by decide +kernel
theorem tested14586 : Done 14586 14587 := one at14586
theorem at14587 : job kept 14587 = true := by decide +kernel
theorem tested14587 : Done 14587 14588 := one at14587
theorem at14588 : job kept 14588 = true := by decide +kernel
theorem tested14588 : Done 14588 14589 := one at14588
theorem at14589 : job kept 14589 = true := by decide +kernel
theorem tested14589 : Done 14589 14590 := one at14589
theorem at14590p0 : part 14590 0 = true := by decide +kernel
theorem at14590p1 : part 14590 1 = true := by decide +kernel
theorem at14590p2 : part 14590 2 = true := by decide +kernel
theorem at14590p3 : part 14590 3 = true := by decide +kernel
theorem tested14590 : Done 14590 14591 := one (join at14590p0 at14590p1 at14590p2 at14590p3)
theorem at14591 : job kept 14591 = true := by decide +kernel
theorem tested14591 : Done 14591 14592 := one at14591
theorem at14592 : job kept 14592 = true := by decide +kernel
theorem tested14592 : Done 14592 14593 := one at14592
theorem at14593p0 : part 14593 0 = true := by decide +kernel
theorem at14593p1 : part 14593 1 = true := by decide +kernel
theorem at14593p2 : part 14593 2 = true := by decide +kernel
theorem at14593p3 : part 14593 3 = true := by decide +kernel
theorem tested14593 : Done 14593 14594 := one (join at14593p0 at14593p1 at14593p2 at14593p3)
theorem at14594 : job kept 14594 = true := by decide +kernel
theorem tested14594 : Done 14594 14595 := one at14594
theorem at14595 : job kept 14595 = true := by decide +kernel
theorem tested14595 : Done 14595 14596 := one at14595
theorem at14596p0 : part 14596 0 = true := by decide +kernel
theorem at14596p1 : part 14596 1 = true := by decide +kernel
theorem at14596p2 : part 14596 2 = true := by decide +kernel
theorem at14596p3 : part 14596 3 = true := by decide +kernel
theorem tested14596 : Done 14596 14597 := one (join at14596p0 at14596p1 at14596p2 at14596p3)
theorem at14597 : batch kept 14597 2 = true := by decide +kernel
theorem tested14597 : Done 14597 14599 := lane at14597
theorem at14599 : job kept 14599 = true := by decide +kernel
theorem tested14599 : Done 14599 14600 := one at14599
theorem at14600 : job kept 14600 = true := by decide +kernel
theorem tested14600 : Done 14600 14601 := one at14600
theorem at14601p0 : part 14601 0 = true := by decide +kernel
theorem at14601p1 : part 14601 1 = true := by decide +kernel
theorem at14601p2 : part 14601 2 = true := by decide +kernel
theorem at14601p3 : part 14601 3 = true := by decide +kernel
theorem tested14601 : Done 14601 14602 := one (join at14601p0 at14601p1 at14601p2 at14601p3)
theorem at14602 : job kept 14602 = true := by decide +kernel
theorem tested14602 : Done 14602 14603 := one at14602
theorem at14603 : job kept 14603 = true := by decide +kernel
theorem tested14603 : Done 14603 14604 := one at14603
theorem at14604p0 : part 14604 0 = true := by decide +kernel
theorem at14604p1 : part 14604 1 = true := by decide +kernel
theorem at14604p2 : part 14604 2 = true := by decide +kernel
theorem at14604p3 : part 14604 3 = true := by decide +kernel
theorem tested14604 : Done 14604 14605 := one (join at14604p0 at14604p1 at14604p2 at14604p3)
theorem at14605 : job kept 14605 = true := by decide +kernel
theorem tested14605 : Done 14605 14606 := one at14605
theorem at14606 : batch kept 14606 2 = true := by decide +kernel
theorem tested14606 : Done 14606 14608 := lane at14606
theorem at14608p0 : part 14608 0 = true := by decide +kernel
theorem at14608p1 : part 14608 1 = true := by decide +kernel
theorem at14608p2 : part 14608 2 = true := by decide +kernel
theorem at14608p3 : part 14608 3 = true := by decide +kernel
theorem tested14608 : Done 14608 14609 := one (join at14608p0 at14608p1 at14608p2 at14608p3)
theorem at14609 : job kept 14609 = true := by decide +kernel
theorem tested14609 : Done 14609 14610 := one at14609
theorem at14610 : job kept 14610 = true := by decide +kernel
theorem tested14610 : Done 14610 14611 := one at14610
theorem at14611 : job kept 14611 = true := by decide +kernel
theorem tested14611 : Done 14611 14612 := one at14611
theorem at14612 : batch kept 14612 2 = true := by decide +kernel
theorem tested14612 : Done 14612 14614 := lane at14612
theorem at14614p0 : part 14614 0 = true := by decide +kernel
theorem at14614p1 : part 14614 1 = true := by decide +kernel
theorem at14614p2 : part 14614 2 = true := by decide +kernel
theorem at14614p3 : part 14614 3 = true := by decide +kernel
theorem tested14614 : Done 14614 14615 := one (join at14614p0 at14614p1 at14614p2 at14614p3)
theorem at14615 : job kept 14615 = true := by decide +kernel
theorem tested14615 : Done 14615 14616 := one at14615
theorem at14616 : job kept 14616 = true := by decide +kernel
theorem tested14616 : Done 14616 14617 := one at14616
theorem at14617p0 : part 14617 0 = true := by decide +kernel
theorem at14617p1 : part 14617 1 = true := by decide +kernel
theorem at14617p2 : part 14617 2 = true := by decide +kernel
theorem at14617p3 : part 14617 3 = true := by decide +kernel
theorem tested14617 : Done 14617 14618 := one (join at14617p0 at14617p1 at14617p2 at14617p3)

theorem page14450 : Done 14450 14618 :=
  (pair (pair (pair (pair (pair (pair (pair tested14450 tested14451) (pair tested14452 tested14453)) (pair (pair tested14454 tested14455) (pair tested14456 (pair tested14457 tested14458)))) (pair (pair (pair tested14459 tested14460) (pair tested14461 (pair tested14462 tested14464))) (pair (pair tested14465 tested14466) (pair tested14467 (pair tested14468 tested14469))))) (pair (pair (pair (pair tested14470 tested14471) (pair tested14472 (pair tested14473 tested14474))) (pair (pair tested14475 tested14476) (pair tested14477 (pair tested14478 tested14479)))) (pair (pair (pair tested14480 tested14481) (pair tested14482 (pair tested14483 tested14484))) (pair (pair tested14485 tested14486) (pair tested14488 (pair tested14489 tested14490)))))) (pair (pair (pair (pair (pair tested14491 tested14492) (pair tested14494 tested14495)) (pair (pair tested14496 tested14497) (pair tested14498 (pair tested14499 tested14500)))) (pair (pair (pair tested14501 tested14503) (pair tested14504 (pair tested14505 tested14506))) (pair (pair tested14507 tested14508) (pair tested14509 (pair tested14510 tested14511))))) (pair (pair (pair (pair tested14512 tested14513) (pair tested14514 (pair tested14515 tested14516))) (pair (pair tested14517 tested14518) (pair tested14519 (pair tested14520 tested14521)))) (pair (pair (pair tested14522 tested14524) (pair tested14525 (pair tested14526 tested14527))) (pair (pair tested14528 tested14529) (pair tested14530 (pair tested14531 tested14532))))))) (pair (pair (pair (pair (pair (pair tested14533 tested14534) (pair tested14535 tested14536)) (pair (pair tested14537 tested14538) (pair tested14539 (pair tested14540 tested14541)))) (pair (pair (pair tested14542 tested14543) (pair tested14544 (pair tested14545 tested14546))) (pair (pair tested14548 tested14549) (pair tested14550 (pair tested14551 tested14552))))) (pair (pair (pair (pair tested14553 tested14554) (pair tested14555 (pair tested14556 tested14557))) (pair (pair tested14559 tested14560) (pair tested14561 (pair tested14562 tested14563)))) (pair (pair (pair tested14564 tested14565) (pair tested14566 (pair tested14567 tested14568))) (pair (pair tested14569 tested14570) (pair tested14572 (pair tested14573 tested14574)))))) (pair (pair (pair (pair (pair tested14575 tested14576) (pair tested14577 tested14578)) (pair (pair tested14579 tested14580) (pair tested14581 (pair tested14582 tested14584)))) (pair (pair (pair tested14585 tested14586) (pair tested14587 (pair tested14588 tested14589))) (pair (pair tested14590 tested14591) (pair tested14592 (pair tested14593 tested14594))))) (pair (pair (pair (pair tested14595 tested14596) (pair tested14597 (pair tested14599 tested14600))) (pair (pair tested14601 tested14602) (pair tested14603 (pair tested14604 tested14605)))) (pair (pair (pair tested14606 tested14608) (pair tested14609 (pair tested14610 tested14611))) (pair (pair tested14612 tested14614) (pair tested14615 (pair tested14616 tested14617))))))))

end A366724.Junco
#print axioms A366724.Junco.page14450
