import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at21359 : job kept 21359 = true := by decide +kernel
theorem tested21359 : Done 21359 21360 := one at21359
theorem at21360 : job kept 21360 = true := by decide +kernel
theorem tested21360 : Done 21360 21361 := one at21360
theorem at21361p0 : part 21361 0 = true := by decide +kernel
theorem at21361p1 : part 21361 1 = true := by decide +kernel
theorem at21361p2 : part 21361 2 = true := by decide +kernel
theorem at21361p3 : part 21361 3 = true := by decide +kernel
theorem tested21361 : Done 21361 21362 := one (join at21361p0 at21361p1 at21361p2 at21361p3)
theorem at21362 : batch kept 21362 2 = true := by decide +kernel
theorem tested21362 : Done 21362 21364 := lane at21362
theorem at21364p0 : part 21364 0 = true := by decide +kernel
theorem at21364p1 : part 21364 1 = true := by decide +kernel
theorem at21364p2 : part 21364 2 = true := by decide +kernel
theorem at21364p3 : part 21364 3 = true := by decide +kernel
theorem tested21364 : Done 21364 21365 := one (join at21364p0 at21364p1 at21364p2 at21364p3)
theorem at21365 : job kept 21365 = true := by decide +kernel
theorem tested21365 : Done 21365 21366 := one at21365
theorem at21366 : job kept 21366 = true := by decide +kernel
theorem tested21366 : Done 21366 21367 := one at21366
theorem at21367 : batch kept 21367 2 = true := by decide +kernel
theorem tested21367 : Done 21367 21369 := lane at21367
theorem at21369p0 : part 21369 0 = true := by decide +kernel
theorem at21369p1 : part 21369 1 = true := by decide +kernel
theorem at21369p2 : part 21369 2 = true := by decide +kernel
theorem at21369p3 : part 21369 3 = true := by decide +kernel
theorem tested21369 : Done 21369 21370 := one (join at21369p0 at21369p1 at21369p2 at21369p3)
theorem at21370p0 : part 21370 0 = true := by decide +kernel
theorem at21370p1 : part 21370 1 = true := by decide +kernel
theorem at21370p2 : part 21370 2 = true := by decide +kernel
theorem at21370p3 : part 21370 3 = true := by decide +kernel
theorem tested21370 : Done 21370 21371 := one (join at21370p0 at21370p1 at21370p2 at21370p3)
theorem at21371 : job kept 21371 = true := by decide +kernel
theorem tested21371 : Done 21371 21372 := one at21371
theorem at21372 : job kept 21372 = true := by decide +kernel
theorem tested21372 : Done 21372 21373 := one at21372
theorem at21373 : job kept 21373 = true := by decide +kernel
theorem tested21373 : Done 21373 21374 := one at21373
theorem at21374 : batch kept 21374 2 = true := by decide +kernel
theorem tested21374 : Done 21374 21376 := lane at21374
theorem at21376p0 : part 21376 0 = true := by decide +kernel
theorem at21376p1 : part 21376 1 = true := by decide +kernel
theorem at21376p2 : part 21376 2 = true := by decide +kernel
theorem at21376p3 : part 21376 3 = true := by decide +kernel
theorem tested21376 : Done 21376 21377 := one (join at21376p0 at21376p1 at21376p2 at21376p3)
theorem at21377 : job kept 21377 = true := by decide +kernel
theorem tested21377 : Done 21377 21378 := one at21377
theorem at21378 : job kept 21378 = true := by decide +kernel
theorem tested21378 : Done 21378 21379 := one at21378
theorem at21379 : job kept 21379 = true := by decide +kernel
theorem tested21379 : Done 21379 21380 := one at21379
theorem at21380 : job kept 21380 = true := by decide +kernel
theorem tested21380 : Done 21380 21381 := one at21380
theorem at21381 : job kept 21381 = true := by decide +kernel
theorem tested21381 : Done 21381 21382 := one at21381
theorem at21382 : job kept 21382 = true := by decide +kernel
theorem tested21382 : Done 21382 21383 := one at21382
theorem at21383 : job kept 21383 = true := by decide +kernel
theorem tested21383 : Done 21383 21384 := one at21383
theorem at21384p0 : part 21384 0 = true := by decide +kernel
theorem at21384p1 : part 21384 1 = true := by decide +kernel
theorem at21384p2 : part 21384 2 = true := by decide +kernel
theorem at21384p3 : part 21384 3 = true := by decide +kernel
theorem tested21384 : Done 21384 21385 := one (join at21384p0 at21384p1 at21384p2 at21384p3)
theorem at21385p0 : part 21385 0 = true := by decide +kernel
theorem at21385p1 : part 21385 1 = true := by decide +kernel
theorem at21385p2 : part 21385 2 = true := by decide +kernel
theorem at21385p3 : part 21385 3 = true := by decide +kernel
theorem tested21385 : Done 21385 21386 := one (join at21385p0 at21385p1 at21385p2 at21385p3)
theorem at21386 : job kept 21386 = true := by decide +kernel
theorem tested21386 : Done 21386 21387 := one at21386
theorem at21387 : job kept 21387 = true := by decide +kernel
theorem tested21387 : Done 21387 21388 := one at21387
theorem at21388 : job kept 21388 = true := by decide +kernel
theorem tested21388 : Done 21388 21389 := one at21388
theorem at21389 : job kept 21389 = true := by decide +kernel
theorem tested21389 : Done 21389 21390 := one at21389
theorem at21390 : job kept 21390 = true := by decide +kernel
theorem tested21390 : Done 21390 21391 := one at21390
theorem at21391 : job kept 21391 = true := by decide +kernel
theorem tested21391 : Done 21391 21392 := one at21391
theorem at21392 : job kept 21392 = true := by decide +kernel
theorem tested21392 : Done 21392 21393 := one at21392
theorem at21393p0 : part 21393 0 = true := by decide +kernel
theorem at21393p1 : part 21393 1 = true := by decide +kernel
theorem at21393p2 : part 21393 2 = true := by decide +kernel
theorem at21393p3 : part 21393 3 = true := by decide +kernel
theorem tested21393 : Done 21393 21394 := one (join at21393p0 at21393p1 at21393p2 at21393p3)
theorem at21394p0 : part 21394 0 = true := by decide +kernel
theorem at21394p1 : part 21394 1 = true := by decide +kernel
theorem at21394p2 : part 21394 2 = true := by decide +kernel
theorem at21394p3 : part 21394 3 = true := by decide +kernel
theorem tested21394 : Done 21394 21395 := one (join at21394p0 at21394p1 at21394p2 at21394p3)
theorem at21395 : job kept 21395 = true := by decide +kernel
theorem tested21395 : Done 21395 21396 := one at21395
theorem at21396p0 : part 21396 0 = true := by decide +kernel
theorem at21396p1 : part 21396 1 = true := by decide +kernel
theorem at21396p2 : part 21396 2 = true := by decide +kernel
theorem at21396p3 : part 21396 3 = true := by decide +kernel
theorem tested21396 : Done 21396 21397 := one (join at21396p0 at21396p1 at21396p2 at21396p3)
theorem at21397 : batch kept 21397 2 = true := by decide +kernel
theorem tested21397 : Done 21397 21399 := lane at21397
theorem at21399 : job kept 21399 = true := by decide +kernel
theorem tested21399 : Done 21399 21400 := one at21399
theorem at21400p0 : part 21400 0 = true := by decide +kernel
theorem at21400p1 : part 21400 1 = true := by decide +kernel
theorem at21400p2 : part 21400 2 = true := by decide +kernel
theorem at21400p3 : part 21400 3 = true := by decide +kernel
theorem tested21400 : Done 21400 21401 := one (join at21400p0 at21400p1 at21400p2 at21400p3)
theorem at21401 : job kept 21401 = true := by decide +kernel
theorem tested21401 : Done 21401 21402 := one at21401
theorem at21402 : job kept 21402 = true := by decide +kernel
theorem tested21402 : Done 21402 21403 := one at21402
theorem at21403 : job kept 21403 = true := by decide +kernel
theorem tested21403 : Done 21403 21404 := one at21403
theorem at21404 : job kept 21404 = true := by decide +kernel
theorem tested21404 : Done 21404 21405 := one at21404
theorem at21405 : job kept 21405 = true := by decide +kernel
theorem tested21405 : Done 21405 21406 := one at21405
theorem at21406p0 : part 21406 0 = true := by decide +kernel
theorem at21406p1 : part 21406 1 = true := by decide +kernel
theorem at21406p2 : part 21406 2 = true := by decide +kernel
theorem at21406p3 : part 21406 3 = true := by decide +kernel
theorem tested21406 : Done 21406 21407 := one (join at21406p0 at21406p1 at21406p2 at21406p3)
theorem at21407 : job kept 21407 = true := by decide +kernel
theorem tested21407 : Done 21407 21408 := one at21407
theorem at21408 : job kept 21408 = true := by decide +kernel
theorem tested21408 : Done 21408 21409 := one at21408
theorem at21409p0 : part 21409 0 = true := by decide +kernel
theorem at21409p1 : part 21409 1 = true := by decide +kernel
theorem at21409p2 : part 21409 2 = true := by decide +kernel
theorem at21409p3 : part 21409 3 = true := by decide +kernel
theorem tested21409 : Done 21409 21410 := one (join at21409p0 at21409p1 at21409p2 at21409p3)
theorem at21410 : batch kept 21410 2 = true := by decide +kernel
theorem tested21410 : Done 21410 21412 := lane at21410
theorem at21412p0 : part 21412 0 = true := by decide +kernel
theorem at21412p1 : part 21412 1 = true := by decide +kernel
theorem at21412p2 : part 21412 2 = true := by decide +kernel
theorem at21412p3 : part 21412 3 = true := by decide +kernel
theorem tested21412 : Done 21412 21413 := one (join at21412p0 at21412p1 at21412p2 at21412p3)
theorem at21413 : job kept 21413 = true := by decide +kernel
theorem tested21413 : Done 21413 21414 := one at21413
theorem at21414 : job kept 21414 = true := by decide +kernel
theorem tested21414 : Done 21414 21415 := one at21414
theorem at21415 : job kept 21415 = true := by decide +kernel
theorem tested21415 : Done 21415 21416 := one at21415
theorem at21416 : job kept 21416 = true := by decide +kernel
theorem tested21416 : Done 21416 21417 := one at21416
theorem at21417 : job kept 21417 = true := by decide +kernel
theorem tested21417 : Done 21417 21418 := one at21417
theorem at21418 : job kept 21418 = true := by decide +kernel
theorem tested21418 : Done 21418 21419 := one at21418
theorem at21419 : job kept 21419 = true := by decide +kernel
theorem tested21419 : Done 21419 21420 := one at21419
theorem at21420 : job kept 21420 = true := by decide +kernel
theorem tested21420 : Done 21420 21421 := one at21420
theorem at21421 : job kept 21421 = true := by decide +kernel
theorem tested21421 : Done 21421 21422 := one at21421
theorem at21422 : batch kept 21422 2 = true := by decide +kernel
theorem tested21422 : Done 21422 21424 := lane at21422
theorem at21424p0 : part 21424 0 = true := by decide +kernel
theorem at21424p1 : part 21424 1 = true := by decide +kernel
theorem at21424p2 : part 21424 2 = true := by decide +kernel
theorem at21424p3 : part 21424 3 = true := by decide +kernel
theorem tested21424 : Done 21424 21425 := one (join at21424p0 at21424p1 at21424p2 at21424p3)
theorem at21425 : job kept 21425 = true := by decide +kernel
theorem tested21425 : Done 21425 21426 := one at21425
theorem at21426p0 : part 21426 0 = true := by decide +kernel
theorem at21426p1 : part 21426 1 = true := by decide +kernel
theorem at21426p2 : part 21426 2 = true := by decide +kernel
theorem at21426p3 : part 21426 3 = true := by decide +kernel
theorem tested21426 : Done 21426 21427 := one (join at21426p0 at21426p1 at21426p2 at21426p3)
theorem at21427 : job kept 21427 = true := by decide +kernel
theorem tested21427 : Done 21427 21428 := one at21427
theorem at21428 : job kept 21428 = true := by decide +kernel
theorem tested21428 : Done 21428 21429 := one at21428
theorem at21429 : job kept 21429 = true := by decide +kernel
theorem tested21429 : Done 21429 21430 := one at21429
theorem at21430 : job kept 21430 = true := by decide +kernel
theorem tested21430 : Done 21430 21431 := one at21430
theorem at21431 : job kept 21431 = true := by decide +kernel
theorem tested21431 : Done 21431 21432 := one at21431
theorem at21432 : job kept 21432 = true := by decide +kernel
theorem tested21432 : Done 21432 21433 := one at21432
theorem at21433p0 : part 21433 0 = true := by decide +kernel
theorem at21433p1 : part 21433 1 = true := by decide +kernel
theorem at21433p2 : part 21433 2 = true := by decide +kernel
theorem at21433p3 : part 21433 3 = true := by decide +kernel
theorem tested21433 : Done 21433 21434 := one (join at21433p0 at21433p1 at21433p2 at21433p3)
theorem at21434 : job kept 21434 = true := by decide +kernel
theorem tested21434 : Done 21434 21435 := one at21434
theorem at21435 : job kept 21435 = true := by decide +kernel
theorem tested21435 : Done 21435 21436 := one at21435
theorem at21436p0 : part 21436 0 = true := by decide +kernel
theorem at21436p1 : part 21436 1 = true := by decide +kernel
theorem at21436p2 : part 21436 2 = true := by decide +kernel
theorem at21436p3 : part 21436 3 = true := by decide +kernel
theorem tested21436 : Done 21436 21437 := one (join at21436p0 at21436p1 at21436p2 at21436p3)
theorem at21437 : batch kept 21437 2 = true := by decide +kernel
theorem tested21437 : Done 21437 21439 := lane at21437
theorem at21439 : job kept 21439 = true := by decide +kernel
theorem tested21439 : Done 21439 21440 := one at21439
theorem at21440 : job kept 21440 = true := by decide +kernel
theorem tested21440 : Done 21440 21441 := one at21440
theorem at21441p0 : part 21441 0 = true := by decide +kernel
theorem at21441p1 : part 21441 1 = true := by decide +kernel
theorem at21441p2 : part 21441 2 = true := by decide +kernel
theorem at21441p3 : part 21441 3 = true := by decide +kernel
theorem tested21441 : Done 21441 21442 := one (join at21441p0 at21441p1 at21441p2 at21441p3)
theorem at21442 : job kept 21442 = true := by decide +kernel
theorem tested21442 : Done 21442 21443 := one at21442
theorem at21443 : job kept 21443 = true := by decide +kernel
theorem tested21443 : Done 21443 21444 := one at21443
theorem at21444p0 : part 21444 0 = true := by decide +kernel
theorem at21444p1 : part 21444 1 = true := by decide +kernel
theorem at21444p2 : part 21444 2 = true := by decide +kernel
theorem at21444p3 : part 21444 3 = true := by decide +kernel
theorem tested21444 : Done 21444 21445 := one (join at21444p0 at21444p1 at21444p2 at21444p3)
theorem at21445 : job kept 21445 = true := by decide +kernel
theorem tested21445 : Done 21445 21446 := one at21445
theorem at21446 : batch kept 21446 2 = true := by decide +kernel
theorem tested21446 : Done 21446 21448 := lane at21446
theorem at21448 : job kept 21448 = true := by decide +kernel
theorem tested21448 : Done 21448 21449 := one at21448
theorem at21449 : job kept 21449 = true := by decide +kernel
theorem tested21449 : Done 21449 21450 := one at21449
theorem at21450 : job kept 21450 = true := by decide +kernel
theorem tested21450 : Done 21450 21451 := one at21450
theorem at21451 : job kept 21451 = true := by decide +kernel
theorem tested21451 : Done 21451 21452 := one at21451
theorem at21452 : batch kept 21452 2 = true := by decide +kernel
theorem tested21452 : Done 21452 21454 := lane at21452
theorem at21454p0 : part 21454 0 = true := by decide +kernel
theorem at21454p1 : part 21454 1 = true := by decide +kernel
theorem at21454p2 : part 21454 2 = true := by decide +kernel
theorem at21454p3 : part 21454 3 = true := by decide +kernel
theorem tested21454 : Done 21454 21455 := one (join at21454p0 at21454p1 at21454p2 at21454p3)
theorem at21455 : job kept 21455 = true := by decide +kernel
theorem tested21455 : Done 21455 21456 := one at21455
theorem at21456p0 : part 21456 0 = true := by decide +kernel
theorem at21456p1 : part 21456 1 = true := by decide +kernel
theorem at21456p2 : part 21456 2 = true := by decide +kernel
theorem at21456p3 : part 21456 3 = true := by decide +kernel
theorem tested21456 : Done 21456 21457 := one (join at21456p0 at21456p1 at21456p2 at21456p3)
theorem at21457p0 : part 21457 0 = true := by decide +kernel
theorem at21457p1 : part 21457 1 = true := by decide +kernel
theorem at21457p2 : part 21457 2 = true := by decide +kernel
theorem at21457p3 : part 21457 3 = true := by decide +kernel
theorem tested21457 : Done 21457 21458 := one (join at21457p0 at21457p1 at21457p2 at21457p3)
theorem at21458 : batch kept 21458 2 = true := by decide +kernel
theorem tested21458 : Done 21458 21460 := lane at21458
theorem at21460p0 : part 21460 0 = true := by decide +kernel
theorem at21460p1 : part 21460 1 = true := by decide +kernel
theorem at21460p2 : part 21460 2 = true := by decide +kernel
theorem at21460p3 : part 21460 3 = true := by decide +kernel
theorem tested21460 : Done 21460 21461 := one (join at21460p0 at21460p1 at21460p2 at21460p3)
theorem at21461 : job kept 21461 = true := by decide +kernel
theorem tested21461 : Done 21461 21462 := one at21461
theorem at21462 : job kept 21462 = true := by decide +kernel
theorem tested21462 : Done 21462 21463 := one at21462
theorem at21463 : job kept 21463 = true := by decide +kernel
theorem tested21463 : Done 21463 21464 := one at21463
theorem at21464 : job kept 21464 = true := by decide +kernel
theorem tested21464 : Done 21464 21465 := one at21464
theorem at21465 : job kept 21465 = true := by decide +kernel
theorem tested21465 : Done 21465 21466 := one at21465
theorem at21466p0 : part 21466 0 = true := by decide +kernel
theorem at21466p1 : part 21466 1 = true := by decide +kernel
theorem at21466p2 : part 21466 2 = true := by decide +kernel
theorem at21466p3 : part 21466 3 = true := by decide +kernel
theorem tested21466 : Done 21466 21467 := one (join at21466p0 at21466p1 at21466p2 at21466p3)
theorem at21467 : job kept 21467 = true := by decide +kernel
theorem tested21467 : Done 21467 21468 := one at21467
theorem at21468 : job kept 21468 = true := by decide +kernel
theorem tested21468 : Done 21468 21469 := one at21468
theorem at21469 : job kept 21469 = true := by decide +kernel
theorem tested21469 : Done 21469 21470 := one at21469
theorem at21470 : job kept 21470 = true := by decide +kernel
theorem tested21470 : Done 21470 21471 := one at21470
theorem at21471 : job kept 21471 = true := by decide +kernel
theorem tested21471 : Done 21471 21472 := one at21471
theorem at21472 : job kept 21472 = true := by decide +kernel
theorem tested21472 : Done 21472 21473 := one at21472
theorem at21473 : job kept 21473 = true := by decide +kernel
theorem tested21473 : Done 21473 21474 := one at21473
theorem at21474 : job kept 21474 = true := by decide +kernel
theorem tested21474 : Done 21474 21475 := one at21474
theorem at21475 : job kept 21475 = true := by decide +kernel
theorem tested21475 : Done 21475 21476 := one at21475
theorem at21476 : job kept 21476 = true := by decide +kernel
theorem tested21476 : Done 21476 21477 := one at21476
theorem at21477 : job kept 21477 = true := by decide +kernel
theorem tested21477 : Done 21477 21478 := one at21477
theorem at21478 : job kept 21478 = true := by decide +kernel
theorem tested21478 : Done 21478 21479 := one at21478
theorem at21479 : job kept 21479 = true := by decide +kernel
theorem tested21479 : Done 21479 21480 := one at21479
theorem at21480 : job kept 21480 = true := by decide +kernel
theorem tested21480 : Done 21480 21481 := one at21480
theorem at21481p0 : part 21481 0 = true := by decide +kernel
theorem at21481p1 : part 21481 1 = true := by decide +kernel
theorem at21481p2 : part 21481 2 = true := by decide +kernel
theorem at21481p3 : part 21481 3 = true := by decide +kernel
theorem tested21481 : Done 21481 21482 := one (join at21481p0 at21481p1 at21481p2 at21481p3)
theorem at21482 : batch kept 21482 2 = true := by decide +kernel
theorem tested21482 : Done 21482 21484 := lane at21482
theorem at21484p0 : part 21484 0 = true := by decide +kernel
theorem at21484p1 : part 21484 1 = true := by decide +kernel
theorem at21484p2 : part 21484 2 = true := by decide +kernel
theorem at21484p3 : part 21484 3 = true := by decide +kernel
theorem tested21484 : Done 21484 21485 := one (join at21484p0 at21484p1 at21484p2 at21484p3)
theorem at21485 : job kept 21485 = true := by decide +kernel
theorem tested21485 : Done 21485 21486 := one at21485
theorem at21486 : job kept 21486 = true := by decide +kernel
theorem tested21486 : Done 21486 21487 := one at21486
theorem at21487 : batch kept 21487 2 = true := by decide +kernel
theorem tested21487 : Done 21487 21489 := lane at21487
theorem at21489p0 : part 21489 0 = true := by decide +kernel
theorem at21489p1 : part 21489 1 = true := by decide +kernel
theorem at21489p2 : part 21489 2 = true := by decide +kernel
theorem at21489p3 : part 21489 3 = true := by decide +kernel
theorem tested21489 : Done 21489 21490 := one (join at21489p0 at21489p1 at21489p2 at21489p3)
theorem at21490 : job kept 21490 = true := by decide +kernel
theorem tested21490 : Done 21490 21491 := one at21490
theorem at21491 : job kept 21491 = true := by decide +kernel
theorem tested21491 : Done 21491 21492 := one at21491
theorem at21492 : job kept 21492 = true := by decide +kernel
theorem tested21492 : Done 21492 21493 := one at21492
theorem at21493 : job kept 21493 = true := by decide +kernel
theorem tested21493 : Done 21493 21494 := one at21493
theorem at21494 : batch kept 21494 2 = true := by decide +kernel
theorem tested21494 : Done 21494 21496 := lane at21494
theorem at21496p0 : part 21496 0 = true := by decide +kernel
theorem at21496p1 : part 21496 1 = true := by decide +kernel
theorem at21496p2 : part 21496 2 = true := by decide +kernel
theorem at21496p3 : part 21496 3 = true := by decide +kernel
theorem tested21496 : Done 21496 21497 := one (join at21496p0 at21496p1 at21496p2 at21496p3)
theorem at21497 : job kept 21497 = true := by decide +kernel
theorem tested21497 : Done 21497 21498 := one at21497
theorem at21498 : job kept 21498 = true := by decide +kernel
theorem tested21498 : Done 21498 21499 := one at21498
theorem at21499 : job kept 21499 = true := by decide +kernel
theorem tested21499 : Done 21499 21500 := one at21499
theorem at21500 : job kept 21500 = true := by decide +kernel
theorem tested21500 : Done 21500 21501 := one at21500
theorem at21501 : job kept 21501 = true := by decide +kernel
theorem tested21501 : Done 21501 21502 := one at21501
theorem at21502 : job kept 21502 = true := by decide +kernel
theorem tested21502 : Done 21502 21503 := one at21502
theorem at21503 : job kept 21503 = true := by decide +kernel
theorem tested21503 : Done 21503 21504 := one at21503
theorem at21504 : job kept 21504 = true := by decide +kernel
theorem tested21504 : Done 21504 21505 := one at21504
theorem at21505p0 : part 21505 0 = true := by decide +kernel
theorem at21505p1 : part 21505 1 = true := by decide +kernel
theorem at21505p2 : part 21505 2 = true := by decide +kernel
theorem at21505p3 : part 21505 3 = true := by decide +kernel
theorem tested21505 : Done 21505 21506 := one (join at21505p0 at21505p1 at21505p2 at21505p3)
theorem at21506 : job kept 21506 = true := by decide +kernel
theorem tested21506 : Done 21506 21507 := one at21506
theorem at21507 : job kept 21507 = true := by decide +kernel
theorem tested21507 : Done 21507 21508 := one at21507
theorem at21508p0 : part 21508 0 = true := by decide +kernel
theorem at21508p1 : part 21508 1 = true := by decide +kernel
theorem at21508p2 : part 21508 2 = true := by decide +kernel
theorem at21508p3 : part 21508 3 = true := by decide +kernel
theorem tested21508 : Done 21508 21509 := one (join at21508p0 at21508p1 at21508p2 at21508p3)
theorem at21509 : job kept 21509 = true := by decide +kernel
theorem tested21509 : Done 21509 21510 := one at21509
theorem at21510 : job kept 21510 = true := by decide +kernel
theorem tested21510 : Done 21510 21511 := one at21510
theorem at21511 : job kept 21511 = true := by decide +kernel
theorem tested21511 : Done 21511 21512 := one at21511
theorem at21512 : job kept 21512 = true := by decide +kernel
theorem tested21512 : Done 21512 21513 := one at21512
theorem at21513p0 : part 21513 0 = true := by decide +kernel
theorem at21513p1 : part 21513 1 = true := by decide +kernel
theorem at21513p2 : part 21513 2 = true := by decide +kernel
theorem at21513p3 : part 21513 3 = true := by decide +kernel
theorem tested21513 : Done 21513 21514 := one (join at21513p0 at21513p1 at21513p2 at21513p3)
theorem at21514p0 : part 21514 0 = true := by decide +kernel
theorem at21514p1 : part 21514 1 = true := by decide +kernel
theorem at21514p2 : part 21514 2 = true := by decide +kernel
theorem at21514p3 : part 21514 3 = true := by decide +kernel
theorem tested21514 : Done 21514 21515 := one (join at21514p0 at21514p1 at21514p2 at21514p3)
theorem at21515 : job kept 21515 = true := by decide +kernel
theorem tested21515 : Done 21515 21516 := one at21515
theorem at21516p0 : part 21516 0 = true := by decide +kernel
theorem at21516p1 : part 21516 1 = true := by decide +kernel
theorem at21516p2 : part 21516 2 = true := by decide +kernel
theorem at21516p3 : part 21516 3 = true := by decide +kernel
theorem tested21516 : Done 21516 21517 := one (join at21516p0 at21516p1 at21516p2 at21516p3)
theorem at21517 : job kept 21517 = true := by decide +kernel
theorem tested21517 : Done 21517 21518 := one at21517
theorem at21518 : job kept 21518 = true := by decide +kernel
theorem tested21518 : Done 21518 21519 := one at21518
theorem at21519 : job kept 21519 = true := by decide +kernel
theorem tested21519 : Done 21519 21520 := one at21519
theorem at21520p0 : part 21520 0 = true := by decide +kernel
theorem at21520p1 : part 21520 1 = true := by decide +kernel
theorem at21520p2 : part 21520 2 = true := by decide +kernel
theorem at21520p3 : part 21520 3 = true := by decide +kernel
theorem tested21520 : Done 21520 21521 := one (join at21520p0 at21520p1 at21520p2 at21520p3)
theorem at21521 : job kept 21521 = true := by decide +kernel
theorem tested21521 : Done 21521 21522 := one at21521
theorem at21522 : job kept 21522 = true := by decide +kernel
theorem tested21522 : Done 21522 21523 := one at21522
theorem at21523 : job kept 21523 = true := by decide +kernel
theorem tested21523 : Done 21523 21524 := one at21523
theorem at21524 : job kept 21524 = true := by decide +kernel
theorem tested21524 : Done 21524 21525 := one at21524
theorem at21525 : job kept 21525 = true := by decide +kernel
theorem tested21525 : Done 21525 21526 := one at21525
theorem at21526p0 : part 21526 0 = true := by decide +kernel
theorem at21526p1 : part 21526 1 = true := by decide +kernel
theorem at21526p2 : part 21526 2 = true := by decide +kernel
theorem at21526p3 : part 21526 3 = true := by decide +kernel
theorem tested21526 : Done 21526 21527 := one (join at21526p0 at21526p1 at21526p2 at21526p3)
theorem at21527 : job kept 21527 = true := by decide +kernel
theorem tested21527 : Done 21527 21528 := one at21527
theorem at21528 : job kept 21528 = true := by decide +kernel
theorem tested21528 : Done 21528 21529 := one at21528

theorem page21359 : Done 21359 21529 :=
  (pair (pair (pair (pair (pair (pair (pair tested21359 tested21360) (pair tested21361 tested21362)) (pair (pair tested21364 tested21365) (pair tested21366 (pair tested21367 tested21369)))) (pair (pair (pair tested21370 tested21371) (pair tested21372 (pair tested21373 tested21374))) (pair (pair tested21376 tested21377) (pair tested21378 (pair tested21379 tested21380))))) (pair (pair (pair (pair tested21381 tested21382) (pair tested21383 (pair tested21384 tested21385))) (pair (pair tested21386 tested21387) (pair tested21388 (pair tested21389 tested21390)))) (pair (pair (pair tested21391 tested21392) (pair tested21393 (pair tested21394 tested21395))) (pair (pair tested21396 tested21397) (pair tested21399 (pair tested21400 tested21401)))))) (pair (pair (pair (pair (pair tested21402 tested21403) (pair tested21404 tested21405)) (pair (pair tested21406 tested21407) (pair tested21408 (pair tested21409 tested21410)))) (pair (pair (pair tested21412 tested21413) (pair tested21414 (pair tested21415 tested21416))) (pair (pair tested21417 tested21418) (pair tested21419 (pair tested21420 tested21421))))) (pair (pair (pair (pair tested21422 tested21424) (pair tested21425 (pair tested21426 tested21427))) (pair (pair tested21428 tested21429) (pair tested21430 (pair tested21431 tested21432)))) (pair (pair (pair tested21433 tested21434) (pair tested21435 (pair tested21436 tested21437))) (pair (pair tested21439 tested21440) (pair tested21441 (pair tested21442 tested21443))))))) (pair (pair (pair (pair (pair (pair tested21444 tested21445) (pair tested21446 tested21448)) (pair (pair tested21449 tested21450) (pair tested21451 (pair tested21452 tested21454)))) (pair (pair (pair tested21455 tested21456) (pair tested21457 (pair tested21458 tested21460))) (pair (pair tested21461 tested21462) (pair tested21463 (pair tested21464 tested21465))))) (pair (pair (pair (pair tested21466 tested21467) (pair tested21468 (pair tested21469 tested21470))) (pair (pair tested21471 tested21472) (pair tested21473 (pair tested21474 tested21475)))) (pair (pair (pair tested21476 tested21477) (pair tested21478 (pair tested21479 tested21480))) (pair (pair tested21481 tested21482) (pair tested21484 (pair tested21485 tested21486)))))) (pair (pair (pair (pair (pair tested21487 tested21489) (pair tested21490 (pair tested21491 tested21492))) (pair (pair tested21493 tested21494) (pair tested21496 (pair tested21497 tested21498)))) (pair (pair (pair tested21499 tested21500) (pair tested21501 (pair tested21502 tested21503))) (pair (pair tested21504 tested21505) (pair tested21506 (pair tested21507 tested21508))))) (pair (pair (pair (pair tested21509 tested21510) (pair tested21511 (pair tested21512 tested21513))) (pair (pair tested21514 tested21515) (pair tested21516 (pair tested21517 tested21518)))) (pair (pair (pair tested21519 tested21520) (pair tested21521 (pair tested21522 tested21523))) (pair (pair tested21524 tested21525) (pair tested21526 (pair tested21527 tested21528))))))))

end A366724.Junco
#print axioms A366724.Junco.page21359
