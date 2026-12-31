import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at22379 : job kept 22379 = true := by decide +kernel
theorem tested22379 : Done 22379 22380 := one at22379
theorem at22380p0 : part 22380 0 = true := by decide +kernel
theorem at22380p1 : part 22380 1 = true := by decide +kernel
theorem at22380p2 : part 22380 2 = true := by decide +kernel
theorem at22380p3 : part 22380 3 = true := by decide +kernel
theorem tested22380 : Done 22380 22381 := one (join at22380p0 at22380p1 at22380p2 at22380p3)
theorem at22381 : job kept 22381 = true := by decide +kernel
theorem tested22381 : Done 22381 22382 := one at22381
theorem at22382 : batch kept 22382 2 = true := by decide +kernel
theorem tested22382 : Done 22382 22384 := lane at22382
theorem at22384p0 : part 22384 0 = true := by decide +kernel
theorem at22384p1 : part 22384 1 = true := by decide +kernel
theorem at22384p2 : part 22384 2 = true := by decide +kernel
theorem at22384p3 : part 22384 3 = true := by decide +kernel
theorem tested22384 : Done 22384 22385 := one (join at22384p0 at22384p1 at22384p2 at22384p3)
theorem at22385 : job kept 22385 = true := by decide +kernel
theorem tested22385 : Done 22385 22386 := one at22385
theorem at22386 : job kept 22386 = true := by decide +kernel
theorem tested22386 : Done 22386 22387 := one at22386
theorem at22387 : job kept 22387 = true := by decide +kernel
theorem tested22387 : Done 22387 22388 := one at22387
theorem at22388 : job kept 22388 = true := by decide +kernel
theorem tested22388 : Done 22388 22389 := one at22388
theorem at22389 : job kept 22389 = true := by decide +kernel
theorem tested22389 : Done 22389 22390 := one at22389
theorem at22390 : job kept 22390 = true := by decide +kernel
theorem tested22390 : Done 22390 22391 := one at22390
theorem at22391 : job kept 22391 = true := by decide +kernel
theorem tested22391 : Done 22391 22392 := one at22391
theorem at22392 : job kept 22392 = true := by decide +kernel
theorem tested22392 : Done 22392 22393 := one at22392
theorem at22393p0 : part 22393 0 = true := by decide +kernel
theorem at22393p1 : part 22393 1 = true := by decide +kernel
theorem at22393p2 : part 22393 2 = true := by decide +kernel
theorem at22393p3 : part 22393 3 = true := by decide +kernel
theorem tested22393 : Done 22393 22394 := one (join at22393p0 at22393p1 at22393p2 at22393p3)
theorem at22394 : job kept 22394 = true := by decide +kernel
theorem tested22394 : Done 22394 22395 := one at22394
theorem at22395 : job kept 22395 = true := by decide +kernel
theorem tested22395 : Done 22395 22396 := one at22395
theorem at22396p0 : part 22396 0 = true := by decide +kernel
theorem at22396p1 : part 22396 1 = true := by decide +kernel
theorem at22396p2 : part 22396 2 = true := by decide +kernel
theorem at22396p3 : part 22396 3 = true := by decide +kernel
theorem tested22396 : Done 22396 22397 := one (join at22396p0 at22396p1 at22396p2 at22396p3)
theorem at22397 : batch kept 22397 2 = true := by decide +kernel
theorem tested22397 : Done 22397 22399 := lane at22397
theorem at22399 : job kept 22399 = true := by decide +kernel
theorem tested22399 : Done 22399 22400 := one at22399
theorem at22400 : job kept 22400 = true := by decide +kernel
theorem tested22400 : Done 22400 22401 := one at22400
theorem at22401p0 : part 22401 0 = true := by decide +kernel
theorem at22401p1 : part 22401 1 = true := by decide +kernel
theorem at22401p2 : part 22401 2 = true := by decide +kernel
theorem at22401p3 : part 22401 3 = true := by decide +kernel
theorem tested22401 : Done 22401 22402 := one (join at22401p0 at22401p1 at22401p2 at22401p3)
theorem at22402 : job kept 22402 = true := by decide +kernel
theorem tested22402 : Done 22402 22403 := one at22402
theorem at22403 : job kept 22403 = true := by decide +kernel
theorem tested22403 : Done 22403 22404 := one at22403
theorem at22404p0 : part 22404 0 = true := by decide +kernel
theorem at22404p1 : part 22404 1 = true := by decide +kernel
theorem at22404p2 : part 22404 2 = true := by decide +kernel
theorem at22404p3 : part 22404 3 = true := by decide +kernel
theorem tested22404 : Done 22404 22405 := one (join at22404p0 at22404p1 at22404p2 at22404p3)
theorem at22405 : job kept 22405 = true := by decide +kernel
theorem tested22405 : Done 22405 22406 := one at22405
theorem at22406 : job kept 22406 = true := by decide +kernel
theorem tested22406 : Done 22406 22407 := one at22406
theorem at22407 : job kept 22407 = true := by decide +kernel
theorem tested22407 : Done 22407 22408 := one at22407
theorem at22408p0 : part 22408 0 = true := by decide +kernel
theorem at22408p1 : part 22408 1 = true := by decide +kernel
theorem at22408p2 : part 22408 2 = true := by decide +kernel
theorem at22408p3 : part 22408 3 = true := by decide +kernel
theorem tested22408 : Done 22408 22409 := one (join at22408p0 at22408p1 at22408p2 at22408p3)
theorem at22409 : job kept 22409 = true := by decide +kernel
theorem tested22409 : Done 22409 22410 := one at22409
theorem at22410 : job kept 22410 = true := by decide +kernel
theorem tested22410 : Done 22410 22411 := one at22410
theorem at22411 : job kept 22411 = true := by decide +kernel
theorem tested22411 : Done 22411 22412 := one at22411
theorem at22412 : batch kept 22412 2 = true := by decide +kernel
theorem tested22412 : Done 22412 22414 := lane at22412
theorem at22414p0 : part 22414 0 = true := by decide +kernel
theorem at22414p1 : part 22414 1 = true := by decide +kernel
theorem at22414p2 : part 22414 2 = true := by decide +kernel
theorem at22414p3 : part 22414 3 = true := by decide +kernel
theorem tested22414 : Done 22414 22415 := one (join at22414p0 at22414p1 at22414p2 at22414p3)
theorem at22415 : job kept 22415 = true := by decide +kernel
theorem tested22415 : Done 22415 22416 := one at22415
theorem at22416p0 : part 22416 0 = true := by decide +kernel
theorem at22416p1 : part 22416 1 = true := by decide +kernel
theorem at22416p2 : part 22416 2 = true := by decide +kernel
theorem at22416p3 : part 22416 3 = true := by decide +kernel
theorem tested22416 : Done 22416 22417 := one (join at22416p0 at22416p1 at22416p2 at22416p3)
theorem at22417p0 : part 22417 0 = true := by decide +kernel
theorem at22417p1 : part 22417 1 = true := by decide +kernel
theorem at22417p2 : part 22417 2 = true := by decide +kernel
theorem at22417p3 : part 22417 3 = true := by decide +kernel
theorem tested22417 : Done 22417 22418 := one (join at22417p0 at22417p1 at22417p2 at22417p3)
theorem at22418 : batch kept 22418 2 = true := by decide +kernel
theorem tested22418 : Done 22418 22420 := lane at22418
theorem at22420p0 : part 22420 0 = true := by decide +kernel
theorem at22420p1 : part 22420 1 = true := by decide +kernel
theorem at22420p2 : part 22420 2 = true := by decide +kernel
theorem at22420p3 : part 22420 3 = true := by decide +kernel
theorem tested22420 : Done 22420 22421 := one (join at22420p0 at22420p1 at22420p2 at22420p3)
theorem at22421 : job kept 22421 = true := by decide +kernel
theorem tested22421 : Done 22421 22422 := one at22421
theorem at22422 : job kept 22422 = true := by decide +kernel
theorem tested22422 : Done 22422 22423 := one at22422
theorem at22423 : job kept 22423 = true := by decide +kernel
theorem tested22423 : Done 22423 22424 := one at22423
theorem at22424 : job kept 22424 = true := by decide +kernel
theorem tested22424 : Done 22424 22425 := one at22424
theorem at22425p0 : part 22425 0 = true := by decide +kernel
theorem at22425p1 : part 22425 1 = true := by decide +kernel
theorem at22425p2 : part 22425 2 = true := by decide +kernel
theorem at22425p3 : part 22425 3 = true := by decide +kernel
theorem tested22425 : Done 22425 22426 := one (join at22425p0 at22425p1 at22425p2 at22425p3)
theorem at22426p0 : part 22426 0 = true := by decide +kernel
theorem at22426p1 : part 22426 1 = true := by decide +kernel
theorem at22426p2 : part 22426 2 = true := by decide +kernel
theorem at22426p3 : part 22426 3 = true := by decide +kernel
theorem tested22426 : Done 22426 22427 := one (join at22426p0 at22426p1 at22426p2 at22426p3)
theorem at22427 : job kept 22427 = true := by decide +kernel
theorem tested22427 : Done 22427 22428 := one at22427
theorem at22428 : job kept 22428 = true := by decide +kernel
theorem tested22428 : Done 22428 22429 := one at22428
theorem at22429 : job kept 22429 = true := by decide +kernel
theorem tested22429 : Done 22429 22430 := one at22429
theorem at22430 : job kept 22430 = true := by decide +kernel
theorem tested22430 : Done 22430 22431 := one at22430
theorem at22431 : job kept 22431 = true := by decide +kernel
theorem tested22431 : Done 22431 22432 := one at22431
theorem at22432 : job kept 22432 = true := by decide +kernel
theorem tested22432 : Done 22432 22433 := one at22432
theorem at22433 : job kept 22433 = true := by decide +kernel
theorem tested22433 : Done 22433 22434 := one at22433
theorem at22434p0 : part 22434 0 = true := by decide +kernel
theorem at22434p1 : part 22434 1 = true := by decide +kernel
theorem at22434p2 : part 22434 2 = true := by decide +kernel
theorem at22434p3 : part 22434 3 = true := by decide +kernel
theorem tested22434 : Done 22434 22435 := one (join at22434p0 at22434p1 at22434p2 at22434p3)
theorem at22435 : job kept 22435 = true := by decide +kernel
theorem tested22435 : Done 22435 22436 := one at22435
theorem at22436 : job kept 22436 = true := by decide +kernel
theorem tested22436 : Done 22436 22437 := one at22436
theorem at22437 : job kept 22437 = true := by decide +kernel
theorem tested22437 : Done 22437 22438 := one at22437
theorem at22438 : job kept 22438 = true := by decide +kernel
theorem tested22438 : Done 22438 22439 := one at22438
theorem at22439 : job kept 22439 = true := by decide +kernel
theorem tested22439 : Done 22439 22440 := one at22439
theorem at22440 : job kept 22440 = true := by decide +kernel
theorem tested22440 : Done 22440 22441 := one at22440
theorem at22441p0 : part 22441 0 = true := by decide +kernel
theorem at22441p1 : part 22441 1 = true := by decide +kernel
theorem at22441p2 : part 22441 2 = true := by decide +kernel
theorem at22441p3 : part 22441 3 = true := by decide +kernel
theorem tested22441 : Done 22441 22442 := one (join at22441p0 at22441p1 at22441p2 at22441p3)
theorem at22442 : batch kept 22442 2 = true := by decide +kernel
theorem tested22442 : Done 22442 22444 := lane at22442
theorem at22444p0 : part 22444 0 = true := by decide +kernel
theorem at22444p1 : part 22444 1 = true := by decide +kernel
theorem at22444p2 : part 22444 2 = true := by decide +kernel
theorem at22444p3 : part 22444 3 = true := by decide +kernel
theorem tested22444 : Done 22444 22445 := one (join at22444p0 at22444p1 at22444p2 at22444p3)
theorem at22445 : job kept 22445 = true := by decide +kernel
theorem tested22445 : Done 22445 22446 := one at22445
theorem at22446 : job kept 22446 = true := by decide +kernel
theorem tested22446 : Done 22446 22447 := one at22446
theorem at22447 : job kept 22447 = true := by decide +kernel
theorem tested22447 : Done 22447 22448 := one at22447
theorem at22448 : job kept 22448 = true := by decide +kernel
theorem tested22448 : Done 22448 22449 := one at22448
theorem at22449p0 : part 22449 0 = true := by decide +kernel
theorem at22449p1 : part 22449 1 = true := by decide +kernel
theorem at22449p2 : part 22449 2 = true := by decide +kernel
theorem at22449p3 : part 22449 3 = true := by decide +kernel
theorem tested22449 : Done 22449 22450 := one (join at22449p0 at22449p1 at22449p2 at22449p3)
theorem at22450p0 : part 22450 0 = true := by decide +kernel
theorem at22450p1 : part 22450 1 = true := by decide +kernel
theorem at22450p2 : part 22450 2 = true := by decide +kernel
theorem at22450p3 : part 22450 3 = true := by decide +kernel
theorem tested22450 : Done 22450 22451 := one (join at22450p0 at22450p1 at22450p2 at22450p3)
theorem at22451 : job kept 22451 = true := by decide +kernel
theorem tested22451 : Done 22451 22452 := one at22451
theorem at22452 : job kept 22452 = true := by decide +kernel
theorem tested22452 : Done 22452 22453 := one at22452
theorem at22453 : job kept 22453 = true := by decide +kernel
theorem tested22453 : Done 22453 22454 := one at22453
theorem at22454 : job kept 22454 = true := by decide +kernel
theorem tested22454 : Done 22454 22455 := one at22454
theorem at22455 : job kept 22455 = true := by decide +kernel
theorem tested22455 : Done 22455 22456 := one at22455
theorem at22456p0 : part 22456 0 = true := by decide +kernel
theorem at22456p1 : part 22456 1 = true := by decide +kernel
theorem at22456p2 : part 22456 2 = true := by decide +kernel
theorem at22456p3 : part 22456 3 = true := by decide +kernel
theorem tested22456 : Done 22456 22457 := one (join at22456p0 at22456p1 at22456p2 at22456p3)
theorem at22457 : job kept 22457 = true := by decide +kernel
theorem tested22457 : Done 22457 22458 := one at22457
theorem at22458 : job kept 22458 = true := by decide +kernel
theorem tested22458 : Done 22458 22459 := one at22458
theorem at22459 : job kept 22459 = true := by decide +kernel
theorem tested22459 : Done 22459 22460 := one at22459
theorem at22460 : job kept 22460 = true := by decide +kernel
theorem tested22460 : Done 22460 22461 := one at22460
theorem at22461 : job kept 22461 = true := by decide +kernel
theorem tested22461 : Done 22461 22462 := one at22461
theorem at22462 : job kept 22462 = true := by decide +kernel
theorem tested22462 : Done 22462 22463 := one at22462
theorem at22463 : job kept 22463 = true := by decide +kernel
theorem tested22463 : Done 22463 22464 := one at22463
theorem at22464p0 : part 22464 0 = true := by decide +kernel
theorem at22464p1 : part 22464 1 = true := by decide +kernel
theorem at22464p2 : part 22464 2 = true := by decide +kernel
theorem at22464p3 : part 22464 3 = true := by decide +kernel
theorem tested22464 : Done 22464 22465 := one (join at22464p0 at22464p1 at22464p2 at22464p3)
theorem at22465p0 : part 22465 0 = true := by decide +kernel
theorem at22465p1 : part 22465 1 = true := by decide +kernel
theorem at22465p2 : part 22465 2 = true := by decide +kernel
theorem at22465p3 : part 22465 3 = true := by decide +kernel
theorem tested22465 : Done 22465 22466 := one (join at22465p0 at22465p1 at22465p2 at22465p3)
theorem at22466 : batch kept 22466 2 = true := by decide +kernel
theorem tested22466 : Done 22466 22468 := lane at22466
theorem at22468p0 : part 22468 0 = true := by decide +kernel
theorem at22468p1 : part 22468 1 = true := by decide +kernel
theorem at22468p2 : part 22468 2 = true := by decide +kernel
theorem at22468p3 : part 22468 3 = true := by decide +kernel
theorem tested22468 : Done 22468 22469 := one (join at22468p0 at22468p1 at22468p2 at22468p3)
theorem at22469 : job kept 22469 = true := by decide +kernel
theorem tested22469 : Done 22469 22470 := one at22469
theorem at22470 : job kept 22470 = true := by decide +kernel
theorem tested22470 : Done 22470 22471 := one at22470
theorem at22471 : job kept 22471 = true := by decide +kernel
theorem tested22471 : Done 22471 22472 := one at22471
theorem at22472 : job kept 22472 = true := by decide +kernel
theorem tested22472 : Done 22472 22473 := one at22472
theorem at22473 : job kept 22473 = true := by decide +kernel
theorem tested22473 : Done 22473 22474 := one at22473
theorem at22474p0 : part 22474 0 = true := by decide +kernel
theorem at22474p1 : part 22474 1 = true := by decide +kernel
theorem at22474p2 : part 22474 2 = true := by decide +kernel
theorem at22474p3 : part 22474 3 = true := by decide +kernel
theorem tested22474 : Done 22474 22475 := one (join at22474p0 at22474p1 at22474p2 at22474p3)
theorem at22475 : job kept 22475 = true := by decide +kernel
theorem tested22475 : Done 22475 22476 := one at22475
theorem at22476p0 : part 22476 0 = true := by decide +kernel
theorem at22476p1 : part 22476 1 = true := by decide +kernel
theorem at22476p2 : part 22476 2 = true := by decide +kernel
theorem at22476p3 : part 22476 3 = true := by decide +kernel
theorem tested22476 : Done 22476 22477 := one (join at22476p0 at22476p1 at22476p2 at22476p3)
theorem at22477 : batch kept 22477 2 = true := by decide +kernel
theorem tested22477 : Done 22477 22479 := lane at22477
theorem at22479 : job kept 22479 = true := by decide +kernel
theorem tested22479 : Done 22479 22480 := one at22479
theorem at22480p0 : part 22480 0 = true := by decide +kernel
theorem at22480p1 : part 22480 1 = true := by decide +kernel
theorem at22480p2 : part 22480 2 = true := by decide +kernel
theorem at22480p3 : part 22480 3 = true := by decide +kernel
theorem tested22480 : Done 22480 22481 := one (join at22480p0 at22480p1 at22480p2 at22480p3)
theorem at22481 : job kept 22481 = true := by decide +kernel
theorem tested22481 : Done 22481 22482 := one at22481
theorem at22482 : job kept 22482 = true := by decide +kernel
theorem tested22482 : Done 22482 22483 := one at22482
theorem at22483 : job kept 22483 = true := by decide +kernel
theorem tested22483 : Done 22483 22484 := one at22483
theorem at22484 : job kept 22484 = true := by decide +kernel
theorem tested22484 : Done 22484 22485 := one at22484
theorem at22485 : job kept 22485 = true := by decide +kernel
theorem tested22485 : Done 22485 22486 := one at22485
theorem at22486p0 : part 22486 0 = true := by decide +kernel
theorem at22486p1 : part 22486 1 = true := by decide +kernel
theorem at22486p2 : part 22486 2 = true := by decide +kernel
theorem at22486p3 : part 22486 3 = true := by decide +kernel
theorem tested22486 : Done 22486 22487 := one (join at22486p0 at22486p1 at22486p2 at22486p3)
theorem at22487 : job kept 22487 = true := by decide +kernel
theorem tested22487 : Done 22487 22488 := one at22487
theorem at22488 : job kept 22488 = true := by decide +kernel
theorem tested22488 : Done 22488 22489 := one at22488
theorem at22489p0 : part 22489 0 = true := by decide +kernel
theorem at22489p1 : part 22489 1 = true := by decide +kernel
theorem at22489p2 : part 22489 2 = true := by decide +kernel
theorem at22489p3 : part 22489 3 = true := by decide +kernel
theorem tested22489 : Done 22489 22490 := one (join at22489p0 at22489p1 at22489p2 at22489p3)
theorem at22490 : job kept 22490 = true := by decide +kernel
theorem tested22490 : Done 22490 22491 := one at22490
theorem at22491 : job kept 22491 = true := by decide +kernel
theorem tested22491 : Done 22491 22492 := one at22491
theorem at22492p0 : part 22492 0 = true := by decide +kernel
theorem at22492p1 : part 22492 1 = true := by decide +kernel
theorem at22492p2 : part 22492 2 = true := by decide +kernel
theorem at22492p3 : part 22492 3 = true := by decide +kernel
theorem tested22492 : Done 22492 22493 := one (join at22492p0 at22492p1 at22492p2 at22492p3)
theorem at22493 : job kept 22493 = true := by decide +kernel
theorem tested22493 : Done 22493 22494 := one at22493
theorem at22494 : job kept 22494 = true := by decide +kernel
theorem tested22494 : Done 22494 22495 := one at22494
theorem at22495 : job kept 22495 = true := by decide +kernel
theorem tested22495 : Done 22495 22496 := one at22495
theorem at22496 : job kept 22496 = true := by decide +kernel
theorem tested22496 : Done 22496 22497 := one at22496
theorem at22497p0 : part 22497 0 = true := by decide +kernel
theorem at22497p1 : part 22497 1 = true := by decide +kernel
theorem at22497p2 : part 22497 2 = true := by decide +kernel
theorem at22497p3 : part 22497 3 = true := by decide +kernel
theorem tested22497 : Done 22497 22498 := one (join at22497p0 at22497p1 at22497p2 at22497p3)
theorem at22498 : job kept 22498 = true := by decide +kernel
theorem tested22498 : Done 22498 22499 := one at22498
theorem at22499 : job kept 22499 = true := by decide +kernel
theorem tested22499 : Done 22499 22500 := one at22499
theorem at22500p0 : part 22500 0 = true := by decide +kernel
theorem at22500p1 : part 22500 1 = true := by decide +kernel
theorem at22500p2 : part 22500 2 = true := by decide +kernel
theorem at22500p3 : part 22500 3 = true := by decide +kernel
theorem tested22500 : Done 22500 22501 := one (join at22500p0 at22500p1 at22500p2 at22500p3)
theorem at22501 : job kept 22501 = true := by decide +kernel
theorem tested22501 : Done 22501 22502 := one at22501
theorem at22502 : batch kept 22502 2 = true := by decide +kernel
theorem tested22502 : Done 22502 22504 := lane at22502
theorem at22504p0 : part 22504 0 = true := by decide +kernel
theorem at22504p1 : part 22504 1 = true := by decide +kernel
theorem at22504p2 : part 22504 2 = true := by decide +kernel
theorem at22504p3 : part 22504 3 = true := by decide +kernel
theorem tested22504 : Done 22504 22505 := one (join at22504p0 at22504p1 at22504p2 at22504p3)
theorem at22505 : job kept 22505 = true := by decide +kernel
theorem tested22505 : Done 22505 22506 := one at22505
theorem at22506p0 : part 22506 0 = true := by decide +kernel
theorem at22506p1 : part 22506 1 = true := by decide +kernel
theorem at22506p2 : part 22506 2 = true := by decide +kernel
theorem at22506p3 : part 22506 3 = true := by decide +kernel
theorem tested22506 : Done 22506 22507 := one (join at22506p0 at22506p1 at22506p2 at22506p3)
theorem at22507 : job kept 22507 = true := by decide +kernel
theorem tested22507 : Done 22507 22508 := one at22507
theorem at22508 : batch kept 22508 2 = true := by decide +kernel
theorem tested22508 : Done 22508 22510 := lane at22508
theorem at22510 : job kept 22510 = true := by decide +kernel
theorem tested22510 : Done 22510 22511 := one at22510
theorem at22511 : job kept 22511 = true := by decide +kernel
theorem tested22511 : Done 22511 22512 := one at22511
theorem at22512 : job kept 22512 = true := by decide +kernel
theorem tested22512 : Done 22512 22513 := one at22512
theorem at22513p0 : part 22513 0 = true := by decide +kernel
theorem at22513p1 : part 22513 1 = true := by decide +kernel
theorem at22513p2 : part 22513 2 = true := by decide +kernel
theorem at22513p3 : part 22513 3 = true := by decide +kernel
theorem tested22513 : Done 22513 22514 := one (join at22513p0 at22513p1 at22513p2 at22513p3)
theorem at22514 : job kept 22514 = true := by decide +kernel
theorem tested22514 : Done 22514 22515 := one at22514
theorem at22515 : job kept 22515 = true := by decide +kernel
theorem tested22515 : Done 22515 22516 := one at22515
theorem at22516p0 : part 22516 0 = true := by decide +kernel
theorem at22516p1 : part 22516 1 = true := by decide +kernel
theorem at22516p2 : part 22516 2 = true := by decide +kernel
theorem at22516p3 : part 22516 3 = true := by decide +kernel
theorem tested22516 : Done 22516 22517 := one (join at22516p0 at22516p1 at22516p2 at22516p3)
theorem at22517 : job kept 22517 = true := by decide +kernel
theorem tested22517 : Done 22517 22518 := one at22517
theorem at22518 : job kept 22518 = true := by decide +kernel
theorem tested22518 : Done 22518 22519 := one at22518
theorem at22519 : job kept 22519 = true := by decide +kernel
theorem tested22519 : Done 22519 22520 := one at22519
theorem at22520 : job kept 22520 = true := by decide +kernel
theorem tested22520 : Done 22520 22521 := one at22520
theorem at22521p0 : part 22521 0 = true := by decide +kernel
theorem at22521p1 : part 22521 1 = true := by decide +kernel
theorem at22521p2 : part 22521 2 = true := by decide +kernel
theorem at22521p3 : part 22521 3 = true := by decide +kernel
theorem tested22521 : Done 22521 22522 := one (join at22521p0 at22521p1 at22521p2 at22521p3)
theorem at22522 : job kept 22522 = true := by decide +kernel
theorem tested22522 : Done 22522 22523 := one at22522
theorem at22523 : job kept 22523 = true := by decide +kernel
theorem tested22523 : Done 22523 22524 := one at22523
theorem at22524p0 : part 22524 0 = true := by decide +kernel
theorem at22524p1 : part 22524 1 = true := by decide +kernel
theorem at22524p2 : part 22524 2 = true := by decide +kernel
theorem at22524p3 : part 22524 3 = true := by decide +kernel
theorem tested22524 : Done 22524 22525 := one (join at22524p0 at22524p1 at22524p2 at22524p3)
theorem at22525 : job kept 22525 = true := by decide +kernel
theorem tested22525 : Done 22525 22526 := one at22525
theorem at22526 : batch kept 22526 2 = true := by decide +kernel
theorem tested22526 : Done 22526 22528 := lane at22526
theorem at22528p0 : part 22528 0 = true := by decide +kernel
theorem at22528p1 : part 22528 1 = true := by decide +kernel
theorem at22528p2 : part 22528 2 = true := by decide +kernel
theorem at22528p3 : part 22528 3 = true := by decide +kernel
theorem tested22528 : Done 22528 22529 := one (join at22528p0 at22528p1 at22528p2 at22528p3)
theorem at22529 : job kept 22529 = true := by decide +kernel
theorem tested22529 : Done 22529 22530 := one at22529
theorem at22530 : job kept 22530 = true := by decide +kernel
theorem tested22530 : Done 22530 22531 := one at22530
theorem at22531 : job kept 22531 = true := by decide +kernel
theorem tested22531 : Done 22531 22532 := one at22531
theorem at22532 : batch kept 22532 2 = true := by decide +kernel
theorem tested22532 : Done 22532 22534 := lane at22532
theorem at22534p0 : part 22534 0 = true := by decide +kernel
theorem at22534p1 : part 22534 1 = true := by decide +kernel
theorem at22534p2 : part 22534 2 = true := by decide +kernel
theorem at22534p3 : part 22534 3 = true := by decide +kernel
theorem tested22534 : Done 22534 22535 := one (join at22534p0 at22534p1 at22534p2 at22534p3)
theorem at22535 : job kept 22535 = true := by decide +kernel
theorem tested22535 : Done 22535 22536 := one at22535
theorem at22536 : job kept 22536 = true := by decide +kernel
theorem tested22536 : Done 22536 22537 := one at22536
theorem at22537p0 : part 22537 0 = true := by decide +kernel
theorem at22537p1 : part 22537 1 = true := by decide +kernel
theorem at22537p2 : part 22537 2 = true := by decide +kernel
theorem at22537p3 : part 22537 3 = true := by decide +kernel
theorem tested22537 : Done 22537 22538 := one (join at22537p0 at22537p1 at22537p2 at22537p3)
theorem at22538 : job kept 22538 = true := by decide +kernel
theorem tested22538 : Done 22538 22539 := one at22538
theorem at22539 : job kept 22539 = true := by decide +kernel
theorem tested22539 : Done 22539 22540 := one at22539
theorem at22540p0 : part 22540 0 = true := by decide +kernel
theorem at22540p1 : part 22540 1 = true := by decide +kernel
theorem at22540p2 : part 22540 2 = true := by decide +kernel
theorem at22540p3 : part 22540 3 = true := by decide +kernel
theorem tested22540 : Done 22540 22541 := one (join at22540p0 at22540p1 at22540p2 at22540p3)
theorem at22541 : job kept 22541 = true := by decide +kernel
theorem tested22541 : Done 22541 22542 := one at22541
theorem at22542 : job kept 22542 = true := by decide +kernel
theorem tested22542 : Done 22542 22543 := one at22542
theorem at22543 : job kept 22543 = true := by decide +kernel
theorem tested22543 : Done 22543 22544 := one at22543
theorem at22544 : job kept 22544 = true := by decide +kernel
theorem tested22544 : Done 22544 22545 := one at22544
theorem at22545 : job kept 22545 = true := by decide +kernel
theorem tested22545 : Done 22545 22546 := one at22545
theorem at22546p0 : part 22546 0 = true := by decide +kernel
theorem at22546p1 : part 22546 1 = true := by decide +kernel
theorem at22546p2 : part 22546 2 = true := by decide +kernel
theorem at22546p3 : part 22546 3 = true := by decide +kernel
theorem tested22546 : Done 22546 22547 := one (join at22546p0 at22546p1 at22546p2 at22546p3)
theorem at22547 : job kept 22547 = true := by decide +kernel
theorem tested22547 : Done 22547 22548 := one at22547
theorem at22548 : job kept 22548 = true := by decide +kernel
theorem tested22548 : Done 22548 22549 := one at22548
theorem at22549 : job kept 22549 = true := by decide +kernel
theorem tested22549 : Done 22549 22550 := one at22549

theorem page22379 : Done 22379 22550 :=
  (pair (pair (pair (pair (pair (pair (pair tested22379 tested22380) (pair tested22381 (pair tested22382 tested22384))) (pair (pair tested22385 tested22386) (pair tested22387 (pair tested22388 tested22389)))) (pair (pair (pair tested22390 tested22391) (pair tested22392 (pair tested22393 tested22394))) (pair (pair tested22395 tested22396) (pair tested22397 (pair tested22399 tested22400))))) (pair (pair (pair (pair tested22401 tested22402) (pair tested22403 (pair tested22404 tested22405))) (pair (pair tested22406 tested22407) (pair tested22408 (pair tested22409 tested22410)))) (pair (pair (pair tested22411 tested22412) (pair tested22414 (pair tested22415 tested22416))) (pair (pair tested22417 tested22418) (pair tested22420 (pair tested22421 tested22422)))))) (pair (pair (pair (pair (pair tested22423 tested22424) (pair tested22425 (pair tested22426 tested22427))) (pair (pair tested22428 tested22429) (pair tested22430 (pair tested22431 tested22432)))) (pair (pair (pair tested22433 tested22434) (pair tested22435 (pair tested22436 tested22437))) (pair (pair tested22438 tested22439) (pair tested22440 (pair tested22441 tested22442))))) (pair (pair (pair (pair tested22444 tested22445) (pair tested22446 (pair tested22447 tested22448))) (pair (pair tested22449 tested22450) (pair tested22451 (pair tested22452 tested22453)))) (pair (pair (pair tested22454 tested22455) (pair tested22456 (pair tested22457 tested22458))) (pair (pair tested22459 tested22460) (pair tested22461 (pair tested22462 tested22463))))))) (pair (pair (pair (pair (pair (pair tested22464 tested22465) (pair tested22466 (pair tested22468 tested22469))) (pair (pair tested22470 tested22471) (pair tested22472 (pair tested22473 tested22474)))) (pair (pair (pair tested22475 tested22476) (pair tested22477 (pair tested22479 tested22480))) (pair (pair tested22481 tested22482) (pair tested22483 (pair tested22484 tested22485))))) (pair (pair (pair (pair tested22486 tested22487) (pair tested22488 (pair tested22489 tested22490))) (pair (pair tested22491 tested22492) (pair tested22493 (pair tested22494 tested22495)))) (pair (pair (pair tested22496 tested22497) (pair tested22498 (pair tested22499 tested22500))) (pair (pair tested22501 tested22502) (pair tested22504 (pair tested22505 tested22506)))))) (pair (pair (pair (pair (pair tested22507 tested22508) (pair tested22510 (pair tested22511 tested22512))) (pair (pair tested22513 tested22514) (pair tested22515 (pair tested22516 tested22517)))) (pair (pair (pair tested22518 tested22519) (pair tested22520 (pair tested22521 tested22522))) (pair (pair tested22523 tested22524) (pair tested22525 (pair tested22526 tested22528))))) (pair (pair (pair (pair tested22529 tested22530) (pair tested22531 (pair tested22532 tested22534))) (pair (pair tested22535 tested22536) (pair tested22537 (pair tested22538 tested22539)))) (pair (pair (pair tested22540 tested22541) (pair tested22542 (pair tested22543 tested22544))) (pair (pair tested22545 tested22546) (pair tested22547 (pair tested22548 tested22549))))))))

end A366724.Junco
#print axioms A366724.Junco.page22379
