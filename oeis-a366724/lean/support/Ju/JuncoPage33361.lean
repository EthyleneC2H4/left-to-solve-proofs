import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at33361p0 : part 33361 0 = true := by decide +kernel
theorem at33361p1 : part 33361 1 = true := by decide +kernel
theorem at33361p2 : part 33361 2 = true := by decide +kernel
theorem at33361p3 : part 33361 3 = true := by decide +kernel
theorem tested33361 : Done 33361 33362 := one (join at33361p0 at33361p1 at33361p2 at33361p3)
theorem at33362 : batch kept 33362 2 = true := by decide +kernel
theorem tested33362 : Done 33362 33364 := lane at33362
theorem at33364p0 : part 33364 0 = true := by decide +kernel
theorem at33364p1 : part 33364 1 = true := by decide +kernel
theorem at33364p2 : part 33364 2 = true := by decide +kernel
theorem at33364p3 : part 33364 3 = true := by decide +kernel
theorem tested33364 : Done 33364 33365 := one (join at33364p0 at33364p1 at33364p2 at33364p3)
theorem at33365 : job kept 33365 = true := by decide +kernel
theorem tested33365 : Done 33365 33366 := one at33365
theorem at33366 : job kept 33366 = true := by decide +kernel
theorem tested33366 : Done 33366 33367 := one at33366
theorem at33367 : job kept 33367 = true := by decide +kernel
theorem tested33367 : Done 33367 33368 := one at33367
theorem at33368 : job kept 33368 = true := by decide +kernel
theorem tested33368 : Done 33368 33369 := one at33368
theorem at33369p0 : part 33369 0 = true := by decide +kernel
theorem at33369p1 : part 33369 1 = true := by decide +kernel
theorem at33369p2 : part 33369 2 = true := by decide +kernel
theorem at33369p3 : part 33369 3 = true := by decide +kernel
theorem tested33369 : Done 33369 33370 := one (join at33369p0 at33369p1 at33369p2 at33369p3)
theorem at33370p0 : part 33370 0 = true := by decide +kernel
theorem at33370p1 : part 33370 1 = true := by decide +kernel
theorem at33370p2 : part 33370 2 = true := by decide +kernel
theorem at33370p3 : part 33370 3 = true := by decide +kernel
theorem tested33370 : Done 33370 33371 := one (join at33370p0 at33370p1 at33370p2 at33370p3)
theorem at33371 : job kept 33371 = true := by decide +kernel
theorem tested33371 : Done 33371 33372 := one at33371
theorem at33372 : job kept 33372 = true := by decide +kernel
theorem tested33372 : Done 33372 33373 := one at33372
theorem at33373 : batch kept 33373 2 = true := by decide +kernel
theorem tested33373 : Done 33373 33375 := lane at33373
theorem at33375 : job kept 33375 = true := by decide +kernel
theorem tested33375 : Done 33375 33376 := one at33375
theorem at33376p0 : part 33376 0 = true := by decide +kernel
theorem at33376p1 : part 33376 1 = true := by decide +kernel
theorem at33376p2 : part 33376 2 = true := by decide +kernel
theorem at33376p3 : part 33376 3 = true := by decide +kernel
theorem tested33376 : Done 33376 33377 := one (join at33376p0 at33376p1 at33376p2 at33376p3)
theorem at33377 : job kept 33377 = true := by decide +kernel
theorem tested33377 : Done 33377 33378 := one at33377
theorem at33378 : job kept 33378 = true := by decide +kernel
theorem tested33378 : Done 33378 33379 := one at33378
theorem at33379 : job kept 33379 = true := by decide +kernel
theorem tested33379 : Done 33379 33380 := one at33379
theorem at33380 : job kept 33380 = true := by decide +kernel
theorem tested33380 : Done 33380 33381 := one at33380
theorem at33381 : job kept 33381 = true := by decide +kernel
theorem tested33381 : Done 33381 33382 := one at33381
theorem at33382 : job kept 33382 = true := by decide +kernel
theorem tested33382 : Done 33382 33383 := one at33382
theorem at33383 : job kept 33383 = true := by decide +kernel
theorem tested33383 : Done 33383 33384 := one at33383
theorem at33384p0 : part 33384 0 = true := by decide +kernel
theorem at33384p1 : part 33384 1 = true := by decide +kernel
theorem at33384p2 : part 33384 2 = true := by decide +kernel
theorem at33384p3 : part 33384 3 = true := by decide +kernel
theorem tested33384 : Done 33384 33385 := one (join at33384p0 at33384p1 at33384p2 at33384p3)
theorem at33385p0 : part 33385 0 = true := by decide +kernel
theorem at33385p1 : part 33385 1 = true := by decide +kernel
theorem at33385p2 : part 33385 2 = true := by decide +kernel
theorem at33385p3 : part 33385 3 = true := by decide +kernel
theorem tested33385 : Done 33385 33386 := one (join at33385p0 at33385p1 at33385p2 at33385p3)
theorem at33386 : batch kept 33386 2 = true := by decide +kernel
theorem tested33386 : Done 33386 33388 := lane at33386
theorem at33388 : job kept 33388 = true := by decide +kernel
theorem tested33388 : Done 33388 33389 := one at33388
theorem at33389 : job kept 33389 = true := by decide +kernel
theorem tested33389 : Done 33389 33390 := one at33389
theorem at33390 : job kept 33390 = true := by decide +kernel
theorem tested33390 : Done 33390 33391 := one at33390
theorem at33391 : job kept 33391 = true := by decide +kernel
theorem tested33391 : Done 33391 33392 := one at33391
theorem at33392 : job kept 33392 = true := by decide +kernel
theorem tested33392 : Done 33392 33393 := one at33392
theorem at33393 : job kept 33393 = true := by decide +kernel
theorem tested33393 : Done 33393 33394 := one at33393
theorem at33394p0 : part 33394 0 = true := by decide +kernel
theorem at33394p1 : part 33394 1 = true := by decide +kernel
theorem at33394p2 : part 33394 2 = true := by decide +kernel
theorem at33394p3 : part 33394 3 = true := by decide +kernel
theorem tested33394 : Done 33394 33395 := one (join at33394p0 at33394p1 at33394p2 at33394p3)
theorem at33395 : job kept 33395 = true := by decide +kernel
theorem tested33395 : Done 33395 33396 := one at33395
theorem at33396p0 : part 33396 0 = true := by decide +kernel
theorem at33396p1 : part 33396 1 = true := by decide +kernel
theorem at33396p2 : part 33396 2 = true := by decide +kernel
theorem at33396p3 : part 33396 3 = true := by decide +kernel
theorem tested33396 : Done 33396 33397 := one (join at33396p0 at33396p1 at33396p2 at33396p3)
theorem at33397 : batch kept 33397 2 = true := by decide +kernel
theorem tested33397 : Done 33397 33399 := lane at33397
theorem at33399 : job kept 33399 = true := by decide +kernel
theorem tested33399 : Done 33399 33400 := one at33399
theorem at33400p0 : part 33400 0 = true := by decide +kernel
theorem at33400p1 : part 33400 1 = true := by decide +kernel
theorem at33400p2 : part 33400 2 = true := by decide +kernel
theorem at33400p3 : part 33400 3 = true := by decide +kernel
theorem tested33400 : Done 33400 33401 := one (join at33400p0 at33400p1 at33400p2 at33400p3)
theorem at33401 : job kept 33401 = true := by decide +kernel
theorem tested33401 : Done 33401 33402 := one at33401
theorem at33402 : job kept 33402 = true := by decide +kernel
theorem tested33402 : Done 33402 33403 := one at33402
theorem at33403 : job kept 33403 = true := by decide +kernel
theorem tested33403 : Done 33403 33404 := one at33403
theorem at33404 : job kept 33404 = true := by decide +kernel
theorem tested33404 : Done 33404 33405 := one at33404
theorem at33405 : job kept 33405 = true := by decide +kernel
theorem tested33405 : Done 33405 33406 := one at33405
theorem at33406p0 : part 33406 0 = true := by decide +kernel
theorem at33406p1 : part 33406 1 = true := by decide +kernel
theorem at33406p2 : part 33406 2 = true := by decide +kernel
theorem at33406p3 : part 33406 3 = true := by decide +kernel
theorem tested33406 : Done 33406 33407 := one (join at33406p0 at33406p1 at33406p2 at33406p3)
theorem at33407 : batch kept 33407 2 = true := by decide +kernel
theorem tested33407 : Done 33407 33409 := lane at33407
theorem at33409p0 : part 33409 0 = true := by decide +kernel
theorem at33409p1 : part 33409 1 = true := by decide +kernel
theorem at33409p2 : part 33409 2 = true := by decide +kernel
theorem at33409p3 : part 33409 3 = true := by decide +kernel
theorem tested33409 : Done 33409 33410 := one (join at33409p0 at33409p1 at33409p2 at33409p3)
theorem at33410 : job kept 33410 = true := by decide +kernel
theorem tested33410 : Done 33410 33411 := one at33410
theorem at33411 : job kept 33411 = true := by decide +kernel
theorem tested33411 : Done 33411 33412 := one at33411
theorem at33412p0 : part 33412 0 = true := by decide +kernel
theorem at33412p1 : part 33412 1 = true := by decide +kernel
theorem at33412p2 : part 33412 2 = true := by decide +kernel
theorem at33412p3 : part 33412 3 = true := by decide +kernel
theorem tested33412 : Done 33412 33413 := one (join at33412p0 at33412p1 at33412p2 at33412p3)
theorem at33413 : job kept 33413 = true := by decide +kernel
theorem tested33413 : Done 33413 33414 := one at33413
theorem at33414 : job kept 33414 = true := by decide +kernel
theorem tested33414 : Done 33414 33415 := one at33414
theorem at33415 : job kept 33415 = true := by decide +kernel
theorem tested33415 : Done 33415 33416 := one at33415
theorem at33416 : job kept 33416 = true := by decide +kernel
theorem tested33416 : Done 33416 33417 := one at33416
theorem at33417 : job kept 33417 = true := by decide +kernel
theorem tested33417 : Done 33417 33418 := one at33417
theorem at33418 : job kept 33418 = true := by decide +kernel
theorem tested33418 : Done 33418 33419 := one at33418
theorem at33419 : job kept 33419 = true := by decide +kernel
theorem tested33419 : Done 33419 33420 := one at33419
theorem at33420p0 : part 33420 0 = true := by decide +kernel
theorem at33420p1 : part 33420 1 = true := by decide +kernel
theorem at33420p2 : part 33420 2 = true := by decide +kernel
theorem at33420p3 : part 33420 3 = true := by decide +kernel
theorem tested33420 : Done 33420 33421 := one (join at33420p0 at33420p1 at33420p2 at33420p3)
theorem at33421 : job kept 33421 = true := by decide +kernel
theorem tested33421 : Done 33421 33422 := one at33421
theorem at33422 : batch kept 33422 2 = true := by decide +kernel
theorem tested33422 : Done 33422 33424 := lane at33422
theorem at33424p0 : part 33424 0 = true := by decide +kernel
theorem at33424p1 : part 33424 1 = true := by decide +kernel
theorem at33424p2 : part 33424 2 = true := by decide +kernel
theorem at33424p3 : part 33424 3 = true := by decide +kernel
theorem tested33424 : Done 33424 33425 := one (join at33424p0 at33424p1 at33424p2 at33424p3)
theorem at33425 : job kept 33425 = true := by decide +kernel
theorem tested33425 : Done 33425 33426 := one at33425
theorem at33426 : job kept 33426 = true := by decide +kernel
theorem tested33426 : Done 33426 33427 := one at33426
theorem at33427 : job kept 33427 = true := by decide +kernel
theorem tested33427 : Done 33427 33428 := one at33427
theorem at33428 : batch kept 33428 2 = true := by decide +kernel
theorem tested33428 : Done 33428 33430 := lane at33428
theorem at33430 : job kept 33430 = true := by decide +kernel
theorem tested33430 : Done 33430 33431 := one at33430
theorem at33431 : job kept 33431 = true := by decide +kernel
theorem tested33431 : Done 33431 33432 := one at33431
theorem at33432 : job kept 33432 = true := by decide +kernel
theorem tested33432 : Done 33432 33433 := one at33432
theorem at33433p0 : part 33433 0 = true := by decide +kernel
theorem at33433p1 : part 33433 1 = true := by decide +kernel
theorem at33433p2 : part 33433 2 = true := by decide +kernel
theorem at33433p3 : part 33433 3 = true := by decide +kernel
theorem tested33433 : Done 33433 33434 := one (join at33433p0 at33433p1 at33433p2 at33433p3)
theorem at33434 : job kept 33434 = true := by decide +kernel
theorem tested33434 : Done 33434 33435 := one at33434
theorem at33435 : job kept 33435 = true := by decide +kernel
theorem tested33435 : Done 33435 33436 := one at33435
theorem at33436p0 : part 33436 0 = true := by decide +kernel
theorem at33436p1 : part 33436 1 = true := by decide +kernel
theorem at33436p2 : part 33436 2 = true := by decide +kernel
theorem at33436p3 : part 33436 3 = true := by decide +kernel
theorem tested33436 : Done 33436 33437 := one (join at33436p0 at33436p1 at33436p2 at33436p3)
theorem at33437 : job kept 33437 = true := by decide +kernel
theorem tested33437 : Done 33437 33438 := one at33437
theorem at33438 : job kept 33438 = true := by decide +kernel
theorem tested33438 : Done 33438 33439 := one at33438
theorem at33439 : job kept 33439 = true := by decide +kernel
theorem tested33439 : Done 33439 33440 := one at33439
theorem at33440 : job kept 33440 = true := by decide +kernel
theorem tested33440 : Done 33440 33441 := one at33440
theorem at33441p0 : part 33441 0 = true := by decide +kernel
theorem at33441p1 : part 33441 1 = true := by decide +kernel
theorem at33441p2 : part 33441 2 = true := by decide +kernel
theorem at33441p3 : part 33441 3 = true := by decide +kernel
theorem tested33441 : Done 33441 33442 := one (join at33441p0 at33441p1 at33441p2 at33441p3)
theorem at33442 : job kept 33442 = true := by decide +kernel
theorem tested33442 : Done 33442 33443 := one at33442
theorem at33443 : job kept 33443 = true := by decide +kernel
theorem tested33443 : Done 33443 33444 := one at33443
theorem at33444 : job kept 33444 = true := by decide +kernel
theorem tested33444 : Done 33444 33445 := one at33444
theorem at33445 : job kept 33445 = true := by decide +kernel
theorem tested33445 : Done 33445 33446 := one at33445
theorem at33446 : batch kept 33446 2 = true := by decide +kernel
theorem tested33446 : Done 33446 33448 := lane at33446
theorem at33448p0 : part 33448 0 = true := by decide +kernel
theorem at33448p1 : part 33448 1 = true := by decide +kernel
theorem at33448p2 : part 33448 2 = true := by decide +kernel
theorem at33448p3 : part 33448 3 = true := by decide +kernel
theorem tested33448 : Done 33448 33449 := one (join at33448p0 at33448p1 at33448p2 at33448p3)
theorem at33449 : job kept 33449 = true := by decide +kernel
theorem tested33449 : Done 33449 33450 := one at33449
theorem at33450 : job kept 33450 = true := by decide +kernel
theorem tested33450 : Done 33450 33451 := one at33450
theorem at33451 : job kept 33451 = true := by decide +kernel
theorem tested33451 : Done 33451 33452 := one at33451
theorem at33452 : batch kept 33452 2 = true := by decide +kernel
theorem tested33452 : Done 33452 33454 := lane at33452
theorem at33454p0 : part 33454 0 = true := by decide +kernel
theorem at33454p1 : part 33454 1 = true := by decide +kernel
theorem at33454p2 : part 33454 2 = true := by decide +kernel
theorem at33454p3 : part 33454 3 = true := by decide +kernel
theorem tested33454 : Done 33454 33455 := one (join at33454p0 at33454p1 at33454p2 at33454p3)
theorem at33455 : job kept 33455 = true := by decide +kernel
theorem tested33455 : Done 33455 33456 := one at33455
theorem at33456 : job kept 33456 = true := by decide +kernel
theorem tested33456 : Done 33456 33457 := one at33456
theorem at33457p0 : part 33457 0 = true := by decide +kernel
theorem at33457p1 : part 33457 1 = true := by decide +kernel
theorem at33457p2 : part 33457 2 = true := by decide +kernel
theorem at33457p3 : part 33457 3 = true := by decide +kernel
theorem tested33457 : Done 33457 33458 := one (join at33457p0 at33457p1 at33457p2 at33457p3)
theorem at33458 : job kept 33458 = true := by decide +kernel
theorem tested33458 : Done 33458 33459 := one at33458
theorem at33459 : job kept 33459 = true := by decide +kernel
theorem tested33459 : Done 33459 33460 := one at33459
theorem at33460p0 : part 33460 0 = true := by decide +kernel
theorem at33460p1 : part 33460 1 = true := by decide +kernel
theorem at33460p2 : part 33460 2 = true := by decide +kernel
theorem at33460p3 : part 33460 3 = true := by decide +kernel
theorem tested33460 : Done 33460 33461 := one (join at33460p0 at33460p1 at33460p2 at33460p3)
theorem at33461 : job kept 33461 = true := by decide +kernel
theorem tested33461 : Done 33461 33462 := one at33461
theorem at33462 : job kept 33462 = true := by decide +kernel
theorem tested33462 : Done 33462 33463 := one at33462
theorem at33463 : job kept 33463 = true := by decide +kernel
theorem tested33463 : Done 33463 33464 := one at33463
theorem at33464 : job kept 33464 = true := by decide +kernel
theorem tested33464 : Done 33464 33465 := one at33464
theorem at33465 : job kept 33465 = true := by decide +kernel
theorem tested33465 : Done 33465 33466 := one at33465
theorem at33466p0 : part 33466 0 = true := by decide +kernel
theorem at33466p1 : part 33466 1 = true := by decide +kernel
theorem at33466p2 : part 33466 2 = true := by decide +kernel
theorem at33466p3 : part 33466 3 = true := by decide +kernel
theorem tested33466 : Done 33466 33467 := one (join at33466p0 at33466p1 at33466p2 at33466p3)
theorem at33467 : job kept 33467 = true := by decide +kernel
theorem tested33467 : Done 33467 33468 := one at33467
theorem at33468 : job kept 33468 = true := by decide +kernel
theorem tested33468 : Done 33468 33469 := one at33468
theorem at33469 : job kept 33469 = true := by decide +kernel
theorem tested33469 : Done 33469 33470 := one at33469
theorem at33470 : batch kept 33470 2 = true := by decide +kernel
theorem tested33470 : Done 33470 33472 := lane at33470
theorem at33472 : job kept 33472 = true := by decide +kernel
theorem tested33472 : Done 33472 33473 := one at33472
theorem at33473 : job kept 33473 = true := by decide +kernel
theorem tested33473 : Done 33473 33474 := one at33473
theorem at33474 : job kept 33474 = true := by decide +kernel
theorem tested33474 : Done 33474 33475 := one at33474
theorem at33475 : job kept 33475 = true := by decide +kernel
theorem tested33475 : Done 33475 33476 := one at33475
theorem at33476 : job kept 33476 = true := by decide +kernel
theorem tested33476 : Done 33476 33477 := one at33476
theorem at33477 : job kept 33477 = true := by decide +kernel
theorem tested33477 : Done 33477 33478 := one at33477
theorem at33478 : job kept 33478 = true := by decide +kernel
theorem tested33478 : Done 33478 33479 := one at33478
theorem at33479 : job kept 33479 = true := by decide +kernel
theorem tested33479 : Done 33479 33480 := one at33479
theorem at33480p0 : part 33480 0 = true := by decide +kernel
theorem at33480p1 : part 33480 1 = true := by decide +kernel
theorem at33480p2 : part 33480 2 = true := by decide +kernel
theorem at33480p3 : part 33480 3 = true := by decide +kernel
theorem tested33480 : Done 33480 33481 := one (join at33480p0 at33480p1 at33480p2 at33480p3)
theorem at33481p0 : part 33481 0 = true := by decide +kernel
theorem at33481p1 : part 33481 1 = true := by decide +kernel
theorem at33481p2 : part 33481 2 = true := by decide +kernel
theorem at33481p3 : part 33481 3 = true := by decide +kernel
theorem tested33481 : Done 33481 33482 := one (join at33481p0 at33481p1 at33481p2 at33481p3)
theorem at33482 : batch kept 33482 2 = true := by decide +kernel
theorem tested33482 : Done 33482 33484 := lane at33482
theorem at33484p0 : part 33484 0 = true := by decide +kernel
theorem at33484p1 : part 33484 1 = true := by decide +kernel
theorem at33484p2 : part 33484 2 = true := by decide +kernel
theorem at33484p3 : part 33484 3 = true := by decide +kernel
theorem tested33484 : Done 33484 33485 := one (join at33484p0 at33484p1 at33484p2 at33484p3)
theorem at33485 : job kept 33485 = true := by decide +kernel
theorem tested33485 : Done 33485 33486 := one at33485
theorem at33486 : job kept 33486 = true := by decide +kernel
theorem tested33486 : Done 33486 33487 := one at33486
theorem at33487 : job kept 33487 = true := by decide +kernel
theorem tested33487 : Done 33487 33488 := one at33487
theorem at33488 : job kept 33488 = true := by decide +kernel
theorem tested33488 : Done 33488 33489 := one at33488
theorem at33489p0 : part 33489 0 = true := by decide +kernel
theorem at33489p1 : part 33489 1 = true := by decide +kernel
theorem at33489p2 : part 33489 2 = true := by decide +kernel
theorem at33489p3 : part 33489 3 = true := by decide +kernel
theorem tested33489 : Done 33489 33490 := one (join at33489p0 at33489p1 at33489p2 at33489p3)
theorem at33490p0 : part 33490 0 = true := by decide +kernel
theorem at33490p1 : part 33490 1 = true := by decide +kernel
theorem at33490p2 : part 33490 2 = true := by decide +kernel
theorem at33490p3 : part 33490 3 = true := by decide +kernel
theorem tested33490 : Done 33490 33491 := one (join at33490p0 at33490p1 at33490p2 at33490p3)
theorem at33491 : job kept 33491 = true := by decide +kernel
theorem tested33491 : Done 33491 33492 := one at33491
theorem at33492 : job kept 33492 = true := by decide +kernel
theorem tested33492 : Done 33492 33493 := one at33492
theorem at33493 : job kept 33493 = true := by decide +kernel
theorem tested33493 : Done 33493 33494 := one at33493
theorem at33494 : job kept 33494 = true := by decide +kernel
theorem tested33494 : Done 33494 33495 := one at33494
theorem at33495 : job kept 33495 = true := by decide +kernel
theorem tested33495 : Done 33495 33496 := one at33495
theorem at33496p0 : part 33496 0 = true := by decide +kernel
theorem at33496p1 : part 33496 1 = true := by decide +kernel
theorem at33496p2 : part 33496 2 = true := by decide +kernel
theorem at33496p3 : part 33496 3 = true := by decide +kernel
theorem tested33496 : Done 33496 33497 := one (join at33496p0 at33496p1 at33496p2 at33496p3)
theorem at33497 : job kept 33497 = true := by decide +kernel
theorem tested33497 : Done 33497 33498 := one at33497
theorem at33498 : job kept 33498 = true := by decide +kernel
theorem tested33498 : Done 33498 33499 := one at33498
theorem at33499 : job kept 33499 = true := by decide +kernel
theorem tested33499 : Done 33499 33500 := one at33499
theorem at33500 : job kept 33500 = true := by decide +kernel
theorem tested33500 : Done 33500 33501 := one at33500
theorem at33501 : job kept 33501 = true := by decide +kernel
theorem tested33501 : Done 33501 33502 := one at33501
theorem at33502 : job kept 33502 = true := by decide +kernel
theorem tested33502 : Done 33502 33503 := one at33502
theorem at33503 : job kept 33503 = true := by decide +kernel
theorem tested33503 : Done 33503 33504 := one at33503
theorem at33504p0 : part 33504 0 = true := by decide +kernel
theorem at33504p1 : part 33504 1 = true := by decide +kernel
theorem at33504p2 : part 33504 2 = true := by decide +kernel
theorem at33504p3 : part 33504 3 = true := by decide +kernel
theorem tested33504 : Done 33504 33505 := one (join at33504p0 at33504p1 at33504p2 at33504p3)
theorem at33505p0 : part 33505 0 = true := by decide +kernel
theorem at33505p1 : part 33505 1 = true := by decide +kernel
theorem at33505p2 : part 33505 2 = true := by decide +kernel
theorem at33505p3 : part 33505 3 = true := by decide +kernel
theorem tested33505 : Done 33505 33506 := one (join at33505p0 at33505p1 at33505p2 at33505p3)
theorem at33506 : batch kept 33506 2 = true := by decide +kernel
theorem tested33506 : Done 33506 33508 := lane at33506
theorem at33508p0 : part 33508 0 = true := by decide +kernel
theorem at33508p1 : part 33508 1 = true := by decide +kernel
theorem at33508p2 : part 33508 2 = true := by decide +kernel
theorem at33508p3 : part 33508 3 = true := by decide +kernel
theorem tested33508 : Done 33508 33509 := one (join at33508p0 at33508p1 at33508p2 at33508p3)
theorem at33509 : job kept 33509 = true := by decide +kernel
theorem tested33509 : Done 33509 33510 := one at33509
theorem at33510 : job kept 33510 = true := by decide +kernel
theorem tested33510 : Done 33510 33511 := one at33510
theorem at33511 : job kept 33511 = true := by decide +kernel
theorem tested33511 : Done 33511 33512 := one at33511
theorem at33512 : job kept 33512 = true := by decide +kernel
theorem tested33512 : Done 33512 33513 := one at33512
theorem at33513 : job kept 33513 = true := by decide +kernel
theorem tested33513 : Done 33513 33514 := one at33513
theorem at33514p0 : part 33514 0 = true := by decide +kernel
theorem at33514p1 : part 33514 1 = true := by decide +kernel
theorem at33514p2 : part 33514 2 = true := by decide +kernel
theorem at33514p3 : part 33514 3 = true := by decide +kernel
theorem tested33514 : Done 33514 33515 := one (join at33514p0 at33514p1 at33514p2 at33514p3)
theorem at33515 : job kept 33515 = true := by decide +kernel
theorem tested33515 : Done 33515 33516 := one at33515
theorem at33516 : job kept 33516 = true := by decide +kernel
theorem tested33516 : Done 33516 33517 := one at33516
theorem at33517 : job kept 33517 = true := by decide +kernel
theorem tested33517 : Done 33517 33518 := one at33517
theorem at33518 : batch kept 33518 2 = true := by decide +kernel
theorem tested33518 : Done 33518 33520 := lane at33518
theorem at33520p0 : part 33520 0 = true := by decide +kernel
theorem at33520p1 : part 33520 1 = true := by decide +kernel
theorem at33520p2 : part 33520 2 = true := by decide +kernel
theorem at33520p3 : part 33520 3 = true := by decide +kernel
theorem tested33520 : Done 33520 33521 := one (join at33520p0 at33520p1 at33520p2 at33520p3)
theorem at33521 : job kept 33521 = true := by decide +kernel
theorem tested33521 : Done 33521 33522 := one at33521
theorem at33522 : job kept 33522 = true := by decide +kernel
theorem tested33522 : Done 33522 33523 := one at33522
theorem at33523 : job kept 33523 = true := by decide +kernel
theorem tested33523 : Done 33523 33524 := one at33523
theorem at33524 : job kept 33524 = true := by decide +kernel
theorem tested33524 : Done 33524 33525 := one at33524
theorem at33525 : job kept 33525 = true := by decide +kernel
theorem tested33525 : Done 33525 33526 := one at33525
theorem at33526p0 : part 33526 0 = true := by decide +kernel
theorem at33526p1 : part 33526 1 = true := by decide +kernel
theorem at33526p2 : part 33526 2 = true := by decide +kernel
theorem at33526p3 : part 33526 3 = true := by decide +kernel
theorem tested33526 : Done 33526 33527 := one (join at33526p0 at33526p1 at33526p2 at33526p3)
theorem at33527 : batch kept 33527 2 = true := by decide +kernel
theorem tested33527 : Done 33527 33529 := lane at33527
theorem at33529p0 : part 33529 0 = true := by decide +kernel
theorem at33529p1 : part 33529 1 = true := by decide +kernel
theorem at33529p2 : part 33529 2 = true := by decide +kernel
theorem at33529p3 : part 33529 3 = true := by decide +kernel
theorem tested33529 : Done 33529 33530 := one (join at33529p0 at33529p1 at33529p2 at33529p3)
theorem at33530 : job kept 33530 = true := by decide +kernel
theorem tested33530 : Done 33530 33531 := one at33530
theorem at33531 : job kept 33531 = true := by decide +kernel
theorem tested33531 : Done 33531 33532 := one at33531
theorem at33532p0 : part 33532 0 = true := by decide +kernel
theorem at33532p1 : part 33532 1 = true := by decide +kernel
theorem at33532p2 : part 33532 2 = true := by decide +kernel
theorem at33532p3 : part 33532 3 = true := by decide +kernel
theorem tested33532 : Done 33532 33533 := one (join at33532p0 at33532p1 at33532p2 at33532p3)
theorem at33533 : job kept 33533 = true := by decide +kernel
theorem tested33533 : Done 33533 33534 := one at33533
theorem at33534 : job kept 33534 = true := by decide +kernel
theorem tested33534 : Done 33534 33535 := one at33534
theorem at33535 : job kept 33535 = true := by decide +kernel
theorem tested33535 : Done 33535 33536 := one at33535
theorem at33536 : job kept 33536 = true := by decide +kernel
theorem tested33536 : Done 33536 33537 := one at33536
theorem at33537 : job kept 33537 = true := by decide +kernel
theorem tested33537 : Done 33537 33538 := one at33537
theorem at33538 : job kept 33538 = true := by decide +kernel
theorem tested33538 : Done 33538 33539 := one at33538

theorem page33361 : Done 33361 33539 :=
  (pair (pair (pair (pair (pair (pair (pair tested33361 tested33362) (pair tested33364 (pair tested33365 tested33366))) (pair (pair tested33367 tested33368) (pair tested33369 (pair tested33370 tested33371)))) (pair (pair (pair tested33372 tested33373) (pair tested33375 (pair tested33376 tested33377))) (pair (pair tested33378 tested33379) (pair tested33380 (pair tested33381 tested33382))))) (pair (pair (pair (pair tested33383 tested33384) (pair tested33385 (pair tested33386 tested33388))) (pair (pair tested33389 tested33390) (pair tested33391 (pair tested33392 tested33393)))) (pair (pair (pair tested33394 tested33395) (pair tested33396 (pair tested33397 tested33399))) (pair (pair tested33400 (pair tested33401 tested33402)) (pair tested33403 (pair tested33404 tested33405)))))) (pair (pair (pair (pair (pair tested33406 tested33407) (pair tested33409 (pair tested33410 tested33411))) (pair (pair tested33412 tested33413) (pair tested33414 (pair tested33415 tested33416)))) (pair (pair (pair tested33417 tested33418) (pair tested33419 (pair tested33420 tested33421))) (pair (pair tested33422 tested33424) (pair tested33425 (pair tested33426 tested33427))))) (pair (pair (pair (pair tested33428 tested33430) (pair tested33431 (pair tested33432 tested33433))) (pair (pair tested33434 tested33435) (pair tested33436 (pair tested33437 tested33438)))) (pair (pair (pair tested33439 tested33440) (pair tested33441 (pair tested33442 tested33443))) (pair (pair tested33444 (pair tested33445 tested33446)) (pair tested33448 (pair tested33449 tested33450))))))) (pair (pair (pair (pair (pair (pair tested33451 tested33452) (pair tested33454 (pair tested33455 tested33456))) (pair (pair tested33457 tested33458) (pair tested33459 (pair tested33460 tested33461)))) (pair (pair (pair tested33462 tested33463) (pair tested33464 (pair tested33465 tested33466))) (pair (pair tested33467 tested33468) (pair tested33469 (pair tested33470 tested33472))))) (pair (pair (pair (pair tested33473 tested33474) (pair tested33475 (pair tested33476 tested33477))) (pair (pair tested33478 tested33479) (pair tested33480 (pair tested33481 tested33482)))) (pair (pair (pair tested33484 tested33485) (pair tested33486 (pair tested33487 tested33488))) (pair (pair tested33489 (pair tested33490 tested33491)) (pair tested33492 (pair tested33493 tested33494)))))) (pair (pair (pair (pair (pair tested33495 tested33496) (pair tested33497 (pair tested33498 tested33499))) (pair (pair tested33500 tested33501) (pair tested33502 (pair tested33503 tested33504)))) (pair (pair (pair tested33505 tested33506) (pair tested33508 (pair tested33509 tested33510))) (pair (pair tested33511 tested33512) (pair tested33513 (pair tested33514 tested33515))))) (pair (pair (pair (pair tested33516 tested33517) (pair tested33518 (pair tested33520 tested33521))) (pair (pair tested33522 tested33523) (pair tested33524 (pair tested33525 tested33526)))) (pair (pair (pair tested33527 tested33529) (pair tested33530 (pair tested33531 tested33532))) (pair (pair tested33533 (pair tested33534 tested33535)) (pair tested33536 (pair tested33537 tested33538))))))))

end A366724.Junco
#print axioms A366724.Junco.page33361
