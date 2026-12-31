import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at9410 : job kept 9410 = true := by decide +kernel
theorem tested9410 : Done 9410 9411 := one at9410
theorem at9411 : job kept 9411 = true := by decide +kernel
theorem tested9411 : Done 9411 9412 := one at9411
theorem at9412p0 : part 9412 0 = true := by decide +kernel
theorem at9412p1 : part 9412 1 = true := by decide +kernel
theorem at9412p2 : part 9412 2 = true := by decide +kernel
theorem at9412p3 : part 9412 3 = true := by decide +kernel
theorem tested9412 : Done 9412 9413 := one (join at9412p0 at9412p1 at9412p2 at9412p3)
theorem at9413 : job kept 9413 = true := by decide +kernel
theorem tested9413 : Done 9413 9414 := one at9413
theorem at9414 : job kept 9414 = true := by decide +kernel
theorem tested9414 : Done 9414 9415 := one at9414
theorem at9415 : job kept 9415 = true := by decide +kernel
theorem tested9415 : Done 9415 9416 := one at9415
theorem at9416 : job kept 9416 = true := by decide +kernel
theorem tested9416 : Done 9416 9417 := one at9416
theorem at9417p0 : part 9417 0 = true := by decide +kernel
theorem at9417p1 : part 9417 1 = true := by decide +kernel
theorem at9417p2 : part 9417 2 = true := by decide +kernel
theorem at9417p3 : part 9417 3 = true := by decide +kernel
theorem tested9417 : Done 9417 9418 := one (join at9417p0 at9417p1 at9417p2 at9417p3)
theorem at9418 : job kept 9418 = true := by decide +kernel
theorem tested9418 : Done 9418 9419 := one at9418
theorem at9419 : job kept 9419 = true := by decide +kernel
theorem tested9419 : Done 9419 9420 := one at9419
theorem at9420 : job kept 9420 = true := by decide +kernel
theorem tested9420 : Done 9420 9421 := one at9420
theorem at9421 : job kept 9421 = true := by decide +kernel
theorem tested9421 : Done 9421 9422 := one at9421
theorem at9422 : batch kept 9422 2 = true := by decide +kernel
theorem tested9422 : Done 9422 9424 := lane at9422
theorem at9424p0 : part 9424 0 = true := by decide +kernel
theorem at9424p1 : part 9424 1 = true := by decide +kernel
theorem at9424p2 : part 9424 2 = true := by decide +kernel
theorem at9424p3 : part 9424 3 = true := by decide +kernel
theorem tested9424 : Done 9424 9425 := one (join at9424p0 at9424p1 at9424p2 at9424p3)
theorem at9425 : job kept 9425 = true := by decide +kernel
theorem tested9425 : Done 9425 9426 := one at9425
theorem at9426 : job kept 9426 = true := by decide +kernel
theorem tested9426 : Done 9426 9427 := one at9426
theorem at9427 : job kept 9427 = true := by decide +kernel
theorem tested9427 : Done 9427 9428 := one at9427
theorem at9428 : job kept 9428 = true := by decide +kernel
theorem tested9428 : Done 9428 9429 := one at9428
theorem at9429 : job kept 9429 = true := by decide +kernel
theorem tested9429 : Done 9429 9430 := one at9429
theorem at9430p0 : part 9430 0 = true := by decide +kernel
theorem at9430p1 : part 9430 1 = true := by decide +kernel
theorem at9430p2 : part 9430 2 = true := by decide +kernel
theorem at9430p3 : part 9430 3 = true := by decide +kernel
theorem tested9430 : Done 9430 9431 := one (join at9430p0 at9430p1 at9430p2 at9430p3)
theorem at9431 : job kept 9431 = true := by decide +kernel
theorem tested9431 : Done 9431 9432 := one at9431
theorem at9432 : job kept 9432 = true := by decide +kernel
theorem tested9432 : Done 9432 9433 := one at9432
theorem at9433p0 : part 9433 0 = true := by decide +kernel
theorem at9433p1 : part 9433 1 = true := by decide +kernel
theorem at9433p2 : part 9433 2 = true := by decide +kernel
theorem at9433p3 : part 9433 3 = true := by decide +kernel
theorem tested9433 : Done 9433 9434 := one (join at9433p0 at9433p1 at9433p2 at9433p3)
theorem at9434 : job kept 9434 = true := by decide +kernel
theorem tested9434 : Done 9434 9435 := one at9434
theorem at9435 : job kept 9435 = true := by decide +kernel
theorem tested9435 : Done 9435 9436 := one at9435
theorem at9436p0 : part 9436 0 = true := by decide +kernel
theorem at9436p1 : part 9436 1 = true := by decide +kernel
theorem at9436p2 : part 9436 2 = true := by decide +kernel
theorem at9436p3 : part 9436 3 = true := by decide +kernel
theorem tested9436 : Done 9436 9437 := one (join at9436p0 at9436p1 at9436p2 at9436p3)
theorem at9437 : job kept 9437 = true := by decide +kernel
theorem tested9437 : Done 9437 9438 := one at9437
theorem at9438 : job kept 9438 = true := by decide +kernel
theorem tested9438 : Done 9438 9439 := one at9438
theorem at9439 : job kept 9439 = true := by decide +kernel
theorem tested9439 : Done 9439 9440 := one at9439
theorem at9440 : job kept 9440 = true := by decide +kernel
theorem tested9440 : Done 9440 9441 := one at9440
theorem at9441p0 : part 9441 0 = true := by decide +kernel
theorem at9441p1 : part 9441 1 = true := by decide +kernel
theorem at9441p2 : part 9441 2 = true := by decide +kernel
theorem at9441p3 : part 9441 3 = true := by decide +kernel
theorem tested9441 : Done 9441 9442 := one (join at9441p0 at9441p1 at9441p2 at9441p3)
theorem at9442 : job kept 9442 = true := by decide +kernel
theorem tested9442 : Done 9442 9443 := one at9442
theorem at9443 : job kept 9443 = true := by decide +kernel
theorem tested9443 : Done 9443 9444 := one at9443
theorem at9444p0 : part 9444 0 = true := by decide +kernel
theorem at9444p1 : part 9444 1 = true := by decide +kernel
theorem at9444p2 : part 9444 2 = true := by decide +kernel
theorem at9444p3 : part 9444 3 = true := by decide +kernel
theorem tested9444 : Done 9444 9445 := one (join at9444p0 at9444p1 at9444p2 at9444p3)
theorem at9445 : job kept 9445 = true := by decide +kernel
theorem tested9445 : Done 9445 9446 := one at9445
theorem at9446 : batch kept 9446 2 = true := by decide +kernel
theorem tested9446 : Done 9446 9448 := lane at9446
theorem at9448 : job kept 9448 = true := by decide +kernel
theorem tested9448 : Done 9448 9449 := one at9448
theorem at9449 : job kept 9449 = true := by decide +kernel
theorem tested9449 : Done 9449 9450 := one at9449
theorem at9450 : job kept 9450 = true := by decide +kernel
theorem tested9450 : Done 9450 9451 := one at9450
theorem at9451 : job kept 9451 = true := by decide +kernel
theorem tested9451 : Done 9451 9452 := one at9451
theorem at9452 : batch kept 9452 2 = true := by decide +kernel
theorem tested9452 : Done 9452 9454 := lane at9452
theorem at9454p0 : part 9454 0 = true := by decide +kernel
theorem at9454p1 : part 9454 1 = true := by decide +kernel
theorem at9454p2 : part 9454 2 = true := by decide +kernel
theorem at9454p3 : part 9454 3 = true := by decide +kernel
theorem tested9454 : Done 9454 9455 := one (join at9454p0 at9454p1 at9454p2 at9454p3)
theorem at9455 : job kept 9455 = true := by decide +kernel
theorem tested9455 : Done 9455 9456 := one at9455
theorem at9456p0 : part 9456 0 = true := by decide +kernel
theorem at9456p1 : part 9456 1 = true := by decide +kernel
theorem at9456p2 : part 9456 2 = true := by decide +kernel
theorem at9456p3 : part 9456 3 = true := by decide +kernel
theorem tested9456 : Done 9456 9457 := one (join at9456p0 at9456p1 at9456p2 at9456p3)
theorem at9457p0 : part 9457 0 = true := by decide +kernel
theorem at9457p1 : part 9457 1 = true := by decide +kernel
theorem at9457p2 : part 9457 2 = true := by decide +kernel
theorem at9457p3 : part 9457 3 = true := by decide +kernel
theorem tested9457 : Done 9457 9458 := one (join at9457p0 at9457p1 at9457p2 at9457p3)
theorem at9458 : job kept 9458 = true := by decide +kernel
theorem tested9458 : Done 9458 9459 := one at9458
theorem at9459 : job kept 9459 = true := by decide +kernel
theorem tested9459 : Done 9459 9460 := one at9459
theorem at9460p0 : part 9460 0 = true := by decide +kernel
theorem at9460p1 : part 9460 1 = true := by decide +kernel
theorem at9460p2 : part 9460 2 = true := by decide +kernel
theorem at9460p3 : part 9460 3 = true := by decide +kernel
theorem tested9460 : Done 9460 9461 := one (join at9460p0 at9460p1 at9460p2 at9460p3)
theorem at9461 : batch kept 9461 2 = true := by decide +kernel
theorem tested9461 : Done 9461 9463 := lane at9461
theorem at9463 : job kept 9463 = true := by decide +kernel
theorem tested9463 : Done 9463 9464 := one at9463
theorem at9464 : job kept 9464 = true := by decide +kernel
theorem tested9464 : Done 9464 9465 := one at9464
theorem at9465p0 : part 9465 0 = true := by decide +kernel
theorem at9465p1 : part 9465 1 = true := by decide +kernel
theorem at9465p2 : part 9465 2 = true := by decide +kernel
theorem at9465p3 : part 9465 3 = true := by decide +kernel
theorem tested9465 : Done 9465 9466 := one (join at9465p0 at9465p1 at9465p2 at9465p3)
theorem at9466p0 : part 9466 0 = true := by decide +kernel
theorem at9466p1 : part 9466 1 = true := by decide +kernel
theorem at9466p2 : part 9466 2 = true := by decide +kernel
theorem at9466p3 : part 9466 3 = true := by decide +kernel
theorem tested9466 : Done 9466 9467 := one (join at9466p0 at9466p1 at9466p2 at9466p3)
theorem at9467 : job kept 9467 = true := by decide +kernel
theorem tested9467 : Done 9467 9468 := one at9467
theorem at9468 : job kept 9468 = true := by decide +kernel
theorem tested9468 : Done 9468 9469 := one at9468
theorem at9469 : job kept 9469 = true := by decide +kernel
theorem tested9469 : Done 9469 9470 := one at9469
theorem at9470 : job kept 9470 = true := by decide +kernel
theorem tested9470 : Done 9470 9471 := one at9470
theorem at9471 : job kept 9471 = true := by decide +kernel
theorem tested9471 : Done 9471 9472 := one at9471
theorem at9472p0 : part 9472 0 = true := by decide +kernel
theorem at9472p1 : part 9472 1 = true := by decide +kernel
theorem at9472p2 : part 9472 2 = true := by decide +kernel
theorem at9472p3 : part 9472 3 = true := by decide +kernel
theorem tested9472 : Done 9472 9473 := one (join at9472p0 at9472p1 at9472p2 at9472p3)
theorem at9473 : job kept 9473 = true := by decide +kernel
theorem tested9473 : Done 9473 9474 := one at9473
theorem at9474 : job kept 9474 = true := by decide +kernel
theorem tested9474 : Done 9474 9475 := one at9474
theorem at9475 : job kept 9475 = true := by decide +kernel
theorem tested9475 : Done 9475 9476 := one at9475
theorem at9476 : job kept 9476 = true := by decide +kernel
theorem tested9476 : Done 9476 9477 := one at9476
theorem at9477 : job kept 9477 = true := by decide +kernel
theorem tested9477 : Done 9477 9478 := one at9477
theorem at9478 : job kept 9478 = true := by decide +kernel
theorem tested9478 : Done 9478 9479 := one at9478
theorem at9479 : job kept 9479 = true := by decide +kernel
theorem tested9479 : Done 9479 9480 := one at9479
theorem at9480p0 : part 9480 0 = true := by decide +kernel
theorem at9480p1 : part 9480 1 = true := by decide +kernel
theorem at9480p2 : part 9480 2 = true := by decide +kernel
theorem at9480p3 : part 9480 3 = true := by decide +kernel
theorem tested9480 : Done 9480 9481 := one (join at9480p0 at9480p1 at9480p2 at9480p3)
theorem at9481p0 : part 9481 0 = true := by decide +kernel
theorem at9481p1 : part 9481 1 = true := by decide +kernel
theorem at9481p2 : part 9481 2 = true := by decide +kernel
theorem at9481p3 : part 9481 3 = true := by decide +kernel
theorem tested9481 : Done 9481 9482 := one (join at9481p0 at9481p1 at9481p2 at9481p3)
theorem at9482 : batch kept 9482 2 = true := by decide +kernel
theorem tested9482 : Done 9482 9484 := lane at9482
theorem at9484p0 : part 9484 0 = true := by decide +kernel
theorem at9484p1 : part 9484 1 = true := by decide +kernel
theorem at9484p2 : part 9484 2 = true := by decide +kernel
theorem at9484p3 : part 9484 3 = true := by decide +kernel
theorem tested9484 : Done 9484 9485 := one (join at9484p0 at9484p1 at9484p2 at9484p3)
theorem at9485 : job kept 9485 = true := by decide +kernel
theorem tested9485 : Done 9485 9486 := one at9485
theorem at9486 : job kept 9486 = true := by decide +kernel
theorem tested9486 : Done 9486 9487 := one at9486
theorem at9487 : job kept 9487 = true := by decide +kernel
theorem tested9487 : Done 9487 9488 := one at9487
theorem at9488 : job kept 9488 = true := by decide +kernel
theorem tested9488 : Done 9488 9489 := one at9488
theorem at9489p0 : part 9489 0 = true := by decide +kernel
theorem at9489p1 : part 9489 1 = true := by decide +kernel
theorem at9489p2 : part 9489 2 = true := by decide +kernel
theorem at9489p3 : part 9489 3 = true := by decide +kernel
theorem tested9489 : Done 9489 9490 := one (join at9489p0 at9489p1 at9489p2 at9489p3)
theorem at9490 : job kept 9490 = true := by decide +kernel
theorem tested9490 : Done 9490 9491 := one at9490
theorem at9491 : job kept 9491 = true := by decide +kernel
theorem tested9491 : Done 9491 9492 := one at9491
theorem at9492 : job kept 9492 = true := by decide +kernel
theorem tested9492 : Done 9492 9493 := one at9492
theorem at9493 : job kept 9493 = true := by decide +kernel
theorem tested9493 : Done 9493 9494 := one at9493
theorem at9494 : job kept 9494 = true := by decide +kernel
theorem tested9494 : Done 9494 9495 := one at9494
theorem at9495 : job kept 9495 = true := by decide +kernel
theorem tested9495 : Done 9495 9496 := one at9495
theorem at9496p0 : part 9496 0 = true := by decide +kernel
theorem at9496p1 : part 9496 1 = true := by decide +kernel
theorem at9496p2 : part 9496 2 = true := by decide +kernel
theorem at9496p3 : part 9496 3 = true := by decide +kernel
theorem tested9496 : Done 9496 9497 := one (join at9496p0 at9496p1 at9496p2 at9496p3)
theorem at9497 : job kept 9497 = true := by decide +kernel
theorem tested9497 : Done 9497 9498 := one at9497
theorem at9498 : job kept 9498 = true := by decide +kernel
theorem tested9498 : Done 9498 9499 := one at9498
theorem at9499 : job kept 9499 = true := by decide +kernel
theorem tested9499 : Done 9499 9500 := one at9499
theorem at9500 : job kept 9500 = true := by decide +kernel
theorem tested9500 : Done 9500 9501 := one at9500
theorem at9501 : job kept 9501 = true := by decide +kernel
theorem tested9501 : Done 9501 9502 := one at9501
theorem at9502 : job kept 9502 = true := by decide +kernel
theorem tested9502 : Done 9502 9503 := one at9502
theorem at9503 : job kept 9503 = true := by decide +kernel
theorem tested9503 : Done 9503 9504 := one at9503
theorem at9504 : job kept 9504 = true := by decide +kernel
theorem tested9504 : Done 9504 9505 := one at9504
theorem at9505p0 : part 9505 0 = true := by decide +kernel
theorem at9505p1 : part 9505 1 = true := by decide +kernel
theorem at9505p2 : part 9505 2 = true := by decide +kernel
theorem at9505p3 : part 9505 3 = true := by decide +kernel
theorem tested9505 : Done 9505 9506 := one (join at9505p0 at9505p1 at9505p2 at9505p3)
theorem at9506 : batch kept 9506 2 = true := by decide +kernel
theorem tested9506 : Done 9506 9508 := lane at9506
theorem at9508p0 : part 9508 0 = true := by decide +kernel
theorem at9508p1 : part 9508 1 = true := by decide +kernel
theorem at9508p2 : part 9508 2 = true := by decide +kernel
theorem at9508p3 : part 9508 3 = true := by decide +kernel
theorem tested9508 : Done 9508 9509 := one (join at9508p0 at9508p1 at9508p2 at9508p3)
theorem at9509 : job kept 9509 = true := by decide +kernel
theorem tested9509 : Done 9509 9510 := one at9509
theorem at9510 : job kept 9510 = true := by decide +kernel
theorem tested9510 : Done 9510 9511 := one at9510
theorem at9511 : job kept 9511 = true := by decide +kernel
theorem tested9511 : Done 9511 9512 := one at9511
theorem at9512 : job kept 9512 = true := by decide +kernel
theorem tested9512 : Done 9512 9513 := one at9512
theorem at9513 : job kept 9513 = true := by decide +kernel
theorem tested9513 : Done 9513 9514 := one at9513
theorem at9514p0 : part 9514 0 = true := by decide +kernel
theorem at9514p1 : part 9514 1 = true := by decide +kernel
theorem at9514p2 : part 9514 2 = true := by decide +kernel
theorem at9514p3 : part 9514 3 = true := by decide +kernel
theorem tested9514 : Done 9514 9515 := one (join at9514p0 at9514p1 at9514p2 at9514p3)
theorem at9515 : job kept 9515 = true := by decide +kernel
theorem tested9515 : Done 9515 9516 := one at9515
theorem at9516 : job kept 9516 = true := by decide +kernel
theorem tested9516 : Done 9516 9517 := one at9516
theorem at9517 : batch kept 9517 2 = true := by decide +kernel
theorem tested9517 : Done 9517 9519 := lane at9517
theorem at9519 : job kept 9519 = true := by decide +kernel
theorem tested9519 : Done 9519 9520 := one at9519
theorem at9520p0 : part 9520 0 = true := by decide +kernel
theorem at9520p1 : part 9520 1 = true := by decide +kernel
theorem at9520p2 : part 9520 2 = true := by decide +kernel
theorem at9520p3 : part 9520 3 = true := by decide +kernel
theorem tested9520 : Done 9520 9521 := one (join at9520p0 at9520p1 at9520p2 at9520p3)
theorem at9521 : job kept 9521 = true := by decide +kernel
theorem tested9521 : Done 9521 9522 := one at9521
theorem at9522 : job kept 9522 = true := by decide +kernel
theorem tested9522 : Done 9522 9523 := one at9522
theorem at9523 : job kept 9523 = true := by decide +kernel
theorem tested9523 : Done 9523 9524 := one at9523
theorem at9524 : job kept 9524 = true := by decide +kernel
theorem tested9524 : Done 9524 9525 := one at9524
theorem at9525 : job kept 9525 = true := by decide +kernel
theorem tested9525 : Done 9525 9526 := one at9525
theorem at9526p0 : part 9526 0 = true := by decide +kernel
theorem at9526p1 : part 9526 1 = true := by decide +kernel
theorem at9526p2 : part 9526 2 = true := by decide +kernel
theorem at9526p3 : part 9526 3 = true := by decide +kernel
theorem tested9526 : Done 9526 9527 := one (join at9526p0 at9526p1 at9526p2 at9526p3)
theorem at9527 : job kept 9527 = true := by decide +kernel
theorem tested9527 : Done 9527 9528 := one at9527
theorem at9528 : job kept 9528 = true := by decide +kernel
theorem tested9528 : Done 9528 9529 := one at9528
theorem at9529p0 : part 9529 0 = true := by decide +kernel
theorem at9529p1 : part 9529 1 = true := by decide +kernel
theorem at9529p2 : part 9529 2 = true := by decide +kernel
theorem at9529p3 : part 9529 3 = true := by decide +kernel
theorem tested9529 : Done 9529 9530 := one (join at9529p0 at9529p1 at9529p2 at9529p3)
theorem at9530 : batch kept 9530 2 = true := by decide +kernel
theorem tested9530 : Done 9530 9532 := lane at9530
theorem at9532 : job kept 9532 = true := by decide +kernel
theorem tested9532 : Done 9532 9533 := one at9532
theorem at9533 : job kept 9533 = true := by decide +kernel
theorem tested9533 : Done 9533 9534 := one at9533
theorem at9534 : job kept 9534 = true := by decide +kernel
theorem tested9534 : Done 9534 9535 := one at9534
theorem at9535 : job kept 9535 = true := by decide +kernel
theorem tested9535 : Done 9535 9536 := one at9535
theorem at9536 : job kept 9536 = true := by decide +kernel
theorem tested9536 : Done 9536 9537 := one at9536
theorem at9537 : job kept 9537 = true := by decide +kernel
theorem tested9537 : Done 9537 9538 := one at9537
theorem at9538 : job kept 9538 = true := by decide +kernel
theorem tested9538 : Done 9538 9539 := one at9538
theorem at9539 : job kept 9539 = true := by decide +kernel
theorem tested9539 : Done 9539 9540 := one at9539
theorem at9540p0 : part 9540 0 = true := by decide +kernel
theorem at9540p1 : part 9540 1 = true := by decide +kernel
theorem at9540p2 : part 9540 2 = true := by decide +kernel
theorem at9540p3 : part 9540 3 = true := by decide +kernel
theorem tested9540 : Done 9540 9541 := one (join at9540p0 at9540p1 at9540p2 at9540p3)
theorem at9541 : job kept 9541 = true := by decide +kernel
theorem tested9541 : Done 9541 9542 := one at9541
theorem at9542 : batch kept 9542 2 = true := by decide +kernel
theorem tested9542 : Done 9542 9544 := lane at9542
theorem at9544p0 : part 9544 0 = true := by decide +kernel
theorem at9544p1 : part 9544 1 = true := by decide +kernel
theorem at9544p2 : part 9544 2 = true := by decide +kernel
theorem at9544p3 : part 9544 3 = true := by decide +kernel
theorem tested9544 : Done 9544 9545 := one (join at9544p0 at9544p1 at9544p2 at9544p3)
theorem at9545 : job kept 9545 = true := by decide +kernel
theorem tested9545 : Done 9545 9546 := one at9545
theorem at9546 : job kept 9546 = true := by decide +kernel
theorem tested9546 : Done 9546 9547 := one at9546
theorem at9547 : job kept 9547 = true := by decide +kernel
theorem tested9547 : Done 9547 9548 := one at9547
theorem at9548 : job kept 9548 = true := by decide +kernel
theorem tested9548 : Done 9548 9549 := one at9548
theorem at9549 : job kept 9549 = true := by decide +kernel
theorem tested9549 : Done 9549 9550 := one at9549
theorem at9550p0 : part 9550 0 = true := by decide +kernel
theorem at9550p1 : part 9550 1 = true := by decide +kernel
theorem at9550p2 : part 9550 2 = true := by decide +kernel
theorem at9550p3 : part 9550 3 = true := by decide +kernel
theorem tested9550 : Done 9550 9551 := one (join at9550p0 at9550p1 at9550p2 at9550p3)
theorem at9551 : job kept 9551 = true := by decide +kernel
theorem tested9551 : Done 9551 9552 := one at9551
theorem at9552 : job kept 9552 = true := by decide +kernel
theorem tested9552 : Done 9552 9553 := one at9552
theorem at9553p0 : part 9553 0 = true := by decide +kernel
theorem at9553p1 : part 9553 1 = true := by decide +kernel
theorem at9553p2 : part 9553 2 = true := by decide +kernel
theorem at9553p3 : part 9553 3 = true := by decide +kernel
theorem tested9553 : Done 9553 9554 := one (join at9553p0 at9553p1 at9553p2 at9553p3)
theorem at9554 : job kept 9554 = true := by decide +kernel
theorem tested9554 : Done 9554 9555 := one at9554
theorem at9555 : job kept 9555 = true := by decide +kernel
theorem tested9555 : Done 9555 9556 := one at9555
theorem at9556p0 : part 9556 0 = true := by decide +kernel
theorem at9556p1 : part 9556 1 = true := by decide +kernel
theorem at9556p2 : part 9556 2 = true := by decide +kernel
theorem at9556p3 : part 9556 3 = true := by decide +kernel
theorem tested9556 : Done 9556 9557 := one (join at9556p0 at9556p1 at9556p2 at9556p3)
theorem at9557 : batch kept 9557 2 = true := by decide +kernel
theorem tested9557 : Done 9557 9559 := lane at9557
theorem at9559 : job kept 9559 = true := by decide +kernel
theorem tested9559 : Done 9559 9560 := one at9559
theorem at9560 : job kept 9560 = true := by decide +kernel
theorem tested9560 : Done 9560 9561 := one at9560
theorem at9561p0 : part 9561 0 = true := by decide +kernel
theorem at9561p1 : part 9561 1 = true := by decide +kernel
theorem at9561p2 : part 9561 2 = true := by decide +kernel
theorem at9561p3 : part 9561 3 = true := by decide +kernel
theorem tested9561 : Done 9561 9562 := one (join at9561p0 at9561p1 at9561p2 at9561p3)
theorem at9562 : job kept 9562 = true := by decide +kernel
theorem tested9562 : Done 9562 9563 := one at9562
theorem at9563 : job kept 9563 = true := by decide +kernel
theorem tested9563 : Done 9563 9564 := one at9563
theorem at9564p0 : part 9564 0 = true := by decide +kernel
theorem at9564p1 : part 9564 1 = true := by decide +kernel
theorem at9564p2 : part 9564 2 = true := by decide +kernel
theorem at9564p3 : part 9564 3 = true := by decide +kernel
theorem tested9564 : Done 9564 9565 := one (join at9564p0 at9564p1 at9564p2 at9564p3)
theorem at9565 : job kept 9565 = true := by decide +kernel
theorem tested9565 : Done 9565 9566 := one at9565
theorem at9566 : batch kept 9566 2 = true := by decide +kernel
theorem tested9566 : Done 9566 9568 := lane at9566
theorem at9568p0 : part 9568 0 = true := by decide +kernel
theorem at9568p1 : part 9568 1 = true := by decide +kernel
theorem at9568p2 : part 9568 2 = true := by decide +kernel
theorem at9568p3 : part 9568 3 = true := by decide +kernel
theorem tested9568 : Done 9568 9569 := one (join at9568p0 at9568p1 at9568p2 at9568p3)
theorem at9569 : job kept 9569 = true := by decide +kernel
theorem tested9569 : Done 9569 9570 := one at9569
theorem at9570 : job kept 9570 = true := by decide +kernel
theorem tested9570 : Done 9570 9571 := one at9570
theorem at9571 : job kept 9571 = true := by decide +kernel
theorem tested9571 : Done 9571 9572 := one at9571
theorem at9572 : batch kept 9572 2 = true := by decide +kernel
theorem tested9572 : Done 9572 9574 := lane at9572
theorem at9574p0 : part 9574 0 = true := by decide +kernel
theorem at9574p1 : part 9574 1 = true := by decide +kernel
theorem at9574p2 : part 9574 2 = true := by decide +kernel
theorem at9574p3 : part 9574 3 = true := by decide +kernel
theorem tested9574 : Done 9574 9575 := one (join at9574p0 at9574p1 at9574p2 at9574p3)
theorem at9575 : job kept 9575 = true := by decide +kernel
theorem tested9575 : Done 9575 9576 := one at9575
theorem at9576 : job kept 9576 = true := by decide +kernel
theorem tested9576 : Done 9576 9577 := one at9576
theorem at9577p0 : part 9577 0 = true := by decide +kernel
theorem at9577p1 : part 9577 1 = true := by decide +kernel
theorem at9577p2 : part 9577 2 = true := by decide +kernel
theorem at9577p3 : part 9577 3 = true := by decide +kernel
theorem tested9577 : Done 9577 9578 := one (join at9577p0 at9577p1 at9577p2 at9577p3)
theorem at9578 : batch kept 9578 2 = true := by decide +kernel
theorem tested9578 : Done 9578 9580 := lane at9578
theorem at9580p0 : part 9580 0 = true := by decide +kernel
theorem at9580p1 : part 9580 1 = true := by decide +kernel
theorem at9580p2 : part 9580 2 = true := by decide +kernel
theorem at9580p3 : part 9580 3 = true := by decide +kernel
theorem tested9580 : Done 9580 9581 := one (join at9580p0 at9580p1 at9580p2 at9580p3)
theorem at9581 : job kept 9581 = true := by decide +kernel
theorem tested9581 : Done 9581 9582 := one at9581
theorem at9582 : job kept 9582 = true := by decide +kernel
theorem tested9582 : Done 9582 9583 := one at9582

theorem page9410 : Done 9410 9583 :=
  (pair (pair (pair (pair (pair (pair (pair tested9410 tested9411) (pair tested9412 (pair tested9413 tested9414))) (pair (pair tested9415 tested9416) (pair tested9417 (pair tested9418 tested9419)))) (pair (pair (pair tested9420 tested9421) (pair tested9422 (pair tested9424 tested9425))) (pair (pair tested9426 tested9427) (pair tested9428 (pair tested9429 tested9430))))) (pair (pair (pair (pair tested9431 tested9432) (pair tested9433 (pair tested9434 tested9435))) (pair (pair tested9436 tested9437) (pair tested9438 (pair tested9439 tested9440)))) (pair (pair (pair tested9441 tested9442) (pair tested9443 (pair tested9444 tested9445))) (pair (pair tested9446 tested9448) (pair tested9449 (pair tested9450 tested9451)))))) (pair (pair (pair (pair (pair tested9452 tested9454) (pair tested9455 (pair tested9456 tested9457))) (pair (pair tested9458 tested9459) (pair tested9460 (pair tested9461 tested9463)))) (pair (pair (pair tested9464 tested9465) (pair tested9466 (pair tested9467 tested9468))) (pair (pair tested9469 tested9470) (pair tested9471 (pair tested9472 tested9473))))) (pair (pair (pair (pair tested9474 tested9475) (pair tested9476 (pair tested9477 tested9478))) (pair (pair tested9479 tested9480) (pair tested9481 (pair tested9482 tested9484)))) (pair (pair (pair tested9485 tested9486) (pair tested9487 (pair tested9488 tested9489))) (pair (pair tested9490 tested9491) (pair tested9492 (pair tested9493 tested9494))))))) (pair (pair (pair (pair (pair (pair tested9495 tested9496) (pair tested9497 (pair tested9498 tested9499))) (pair (pair tested9500 tested9501) (pair tested9502 (pair tested9503 tested9504)))) (pair (pair (pair tested9505 tested9506) (pair tested9508 (pair tested9509 tested9510))) (pair (pair tested9511 tested9512) (pair tested9513 (pair tested9514 tested9515))))) (pair (pair (pair (pair tested9516 tested9517) (pair tested9519 (pair tested9520 tested9521))) (pair (pair tested9522 tested9523) (pair tested9524 (pair tested9525 tested9526)))) (pair (pair (pair tested9527 tested9528) (pair tested9529 (pair tested9530 tested9532))) (pair (pair tested9533 tested9534) (pair tested9535 (pair tested9536 tested9537)))))) (pair (pair (pair (pair (pair tested9538 tested9539) (pair tested9540 (pair tested9541 tested9542))) (pair (pair tested9544 tested9545) (pair tested9546 (pair tested9547 tested9548)))) (pair (pair (pair tested9549 tested9550) (pair tested9551 (pair tested9552 tested9553))) (pair (pair tested9554 tested9555) (pair tested9556 (pair tested9557 tested9559))))) (pair (pair (pair (pair tested9560 tested9561) (pair tested9562 (pair tested9563 tested9564))) (pair (pair tested9565 tested9566) (pair tested9568 (pair tested9569 tested9570)))) (pair (pair (pair tested9571 tested9572) (pair tested9574 (pair tested9575 tested9576))) (pair (pair tested9577 tested9578) (pair tested9580 (pair tested9581 tested9582))))))))

end A366724.Junco
#print axioms A366724.Junco.page9410
