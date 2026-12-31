import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at51353 : job kept 51353 = true := by decide +kernel
theorem tested51353 : Done 51353 51354 := one at51353
theorem at51354 : job kept 51354 = true := by decide +kernel
theorem tested51354 : Done 51354 51355 := one at51354
theorem at51355 : job kept 51355 = true := by decide +kernel
theorem tested51355 : Done 51355 51356 := one at51355
theorem at51356 : batch kept 51356 2 = true := by decide +kernel
theorem tested51356 : Done 51356 51358 := lane at51356
theorem at51358 : job kept 51358 = true := by decide +kernel
theorem tested51358 : Done 51358 51359 := one at51358
theorem at51359 : job kept 51359 = true := by decide +kernel
theorem tested51359 : Done 51359 51360 := one at51359
theorem at51360p0 : part 51360 0 = true := by decide +kernel
theorem at51360p1 : part 51360 1 = true := by decide +kernel
theorem at51360p2 : part 51360 2 = true := by decide +kernel
theorem at51360p3 : part 51360 3 = true := by decide +kernel
theorem tested51360 : Done 51360 51361 := one (join at51360p0 at51360p1 at51360p2 at51360p3)
theorem at51361p0 : part 51361 0 = true := by decide +kernel
theorem at51361p1 : part 51361 1 = true := by decide +kernel
theorem at51361p2 : part 51361 2 = true := by decide +kernel
theorem at51361p3 : part 51361 3 = true := by decide +kernel
theorem tested51361 : Done 51361 51362 := one (join at51361p0 at51361p1 at51361p2 at51361p3)
theorem at51362 : batch kept 51362 2 = true := by decide +kernel
theorem tested51362 : Done 51362 51364 := lane at51362
theorem at51364p0 : part 51364 0 = true := by decide +kernel
theorem at51364p1 : part 51364 1 = true := by decide +kernel
theorem at51364p2 : part 51364 2 = true := by decide +kernel
theorem at51364p3 : part 51364 3 = true := by decide +kernel
theorem tested51364 : Done 51364 51365 := one (join at51364p0 at51364p1 at51364p2 at51364p3)
theorem at51365 : job kept 51365 = true := by decide +kernel
theorem tested51365 : Done 51365 51366 := one at51365
theorem at51366 : job kept 51366 = true := by decide +kernel
theorem tested51366 : Done 51366 51367 := one at51366
theorem at51367 : job kept 51367 = true := by decide +kernel
theorem tested51367 : Done 51367 51368 := one at51367
theorem at51368 : job kept 51368 = true := by decide +kernel
theorem tested51368 : Done 51368 51369 := one at51368
theorem at51369p0 : part 51369 0 = true := by decide +kernel
theorem at51369p1 : part 51369 1 = true := by decide +kernel
theorem at51369p2 : part 51369 2 = true := by decide +kernel
theorem at51369p3 : part 51369 3 = true := by decide +kernel
theorem tested51369 : Done 51369 51370 := one (join at51369p0 at51369p1 at51369p2 at51369p3)
theorem at51370 : job kept 51370 = true := by decide +kernel
theorem tested51370 : Done 51370 51371 := one at51370
theorem at51371 : job kept 51371 = true := by decide +kernel
theorem tested51371 : Done 51371 51372 := one at51371
theorem at51372 : job kept 51372 = true := by decide +kernel
theorem tested51372 : Done 51372 51373 := one at51372
theorem at51373 : batch kept 51373 2 = true := by decide +kernel
theorem tested51373 : Done 51373 51375 := lane at51373
theorem at51375 : job kept 51375 = true := by decide +kernel
theorem tested51375 : Done 51375 51376 := one at51375
theorem at51376p0 : part 51376 0 = true := by decide +kernel
theorem at51376p1 : part 51376 1 = true := by decide +kernel
theorem at51376p2 : part 51376 2 = true := by decide +kernel
theorem at51376p3 : part 51376 3 = true := by decide +kernel
theorem tested51376 : Done 51376 51377 := one (join at51376p0 at51376p1 at51376p2 at51376p3)
theorem at51377 : batch kept 51377 2 = true := by decide +kernel
theorem tested51377 : Done 51377 51379 := lane at51377
theorem at51379 : job kept 51379 = true := by decide +kernel
theorem tested51379 : Done 51379 51380 := one at51379
theorem at51380 : job kept 51380 = true := by decide +kernel
theorem tested51380 : Done 51380 51381 := one at51380
theorem at51381 : job kept 51381 = true := by decide +kernel
theorem tested51381 : Done 51381 51382 := one at51381
theorem at51382 : job kept 51382 = true := by decide +kernel
theorem tested51382 : Done 51382 51383 := one at51382
theorem at51383 : job kept 51383 = true := by decide +kernel
theorem tested51383 : Done 51383 51384 := one at51383
theorem at51384 : job kept 51384 = true := by decide +kernel
theorem tested51384 : Done 51384 51385 := one at51384
theorem at51385p0 : part 51385 0 = true := by decide +kernel
theorem at51385p1 : part 51385 1 = true := by decide +kernel
theorem at51385p2 : part 51385 2 = true := by decide +kernel
theorem at51385p3 : part 51385 3 = true := by decide +kernel
theorem tested51385 : Done 51385 51386 := one (join at51385p0 at51385p1 at51385p2 at51385p3)
theorem at51386 : batch kept 51386 2 = true := by decide +kernel
theorem tested51386 : Done 51386 51388 := lane at51386
theorem at51388p0 : part 51388 0 = true := by decide +kernel
theorem at51388p1 : part 51388 1 = true := by decide +kernel
theorem at51388p2 : part 51388 2 = true := by decide +kernel
theorem at51388p3 : part 51388 3 = true := by decide +kernel
theorem tested51388 : Done 51388 51389 := one (join at51388p0 at51388p1 at51388p2 at51388p3)
theorem at51389 : batch kept 51389 2 = true := by decide +kernel
theorem tested51389 : Done 51389 51391 := lane at51389
theorem at51391 : job kept 51391 = true := by decide +kernel
theorem tested51391 : Done 51391 51392 := one at51391
theorem at51392 : job kept 51392 = true := by decide +kernel
theorem tested51392 : Done 51392 51393 := one at51392
theorem at51393 : job kept 51393 = true := by decide +kernel
theorem tested51393 : Done 51393 51394 := one at51393
theorem at51394 : job kept 51394 = true := by decide +kernel
theorem tested51394 : Done 51394 51395 := one at51394
theorem at51395 : job kept 51395 = true := by decide +kernel
theorem tested51395 : Done 51395 51396 := one at51395
theorem at51396p0 : part 51396 0 = true := by decide +kernel
theorem at51396p1 : part 51396 1 = true := by decide +kernel
theorem at51396p2 : part 51396 2 = true := by decide +kernel
theorem at51396p3 : part 51396 3 = true := by decide +kernel
theorem tested51396 : Done 51396 51397 := one (join at51396p0 at51396p1 at51396p2 at51396p3)
theorem at51397 : batch kept 51397 2 = true := by decide +kernel
theorem tested51397 : Done 51397 51399 := lane at51397
theorem at51399 : job kept 51399 = true := by decide +kernel
theorem tested51399 : Done 51399 51400 := one at51399
theorem at51400p0 : part 51400 0 = true := by decide +kernel
theorem at51400p1 : part 51400 1 = true := by decide +kernel
theorem at51400p2 : part 51400 2 = true := by decide +kernel
theorem at51400p3 : part 51400 3 = true := by decide +kernel
theorem tested51400 : Done 51400 51401 := one (join at51400p0 at51400p1 at51400p2 at51400p3)
theorem at51401 : job kept 51401 = true := by decide +kernel
theorem tested51401 : Done 51401 51402 := one at51401
theorem at51402 : job kept 51402 = true := by decide +kernel
theorem tested51402 : Done 51402 51403 := one at51402
theorem at51403 : job kept 51403 = true := by decide +kernel
theorem tested51403 : Done 51403 51404 := one at51403
theorem at51404 : batch kept 51404 2 = true := by decide +kernel
theorem tested51404 : Done 51404 51406 := lane at51404
theorem at51406 : job kept 51406 = true := by decide +kernel
theorem tested51406 : Done 51406 51407 := one at51406
theorem at51407 : batch kept 51407 2 = true := by decide +kernel
theorem tested51407 : Done 51407 51409 := lane at51407
theorem at51409p0 : part 51409 0 = true := by decide +kernel
theorem at51409p1 : part 51409 1 = true := by decide +kernel
theorem at51409p2 : part 51409 2 = true := by decide +kernel
theorem at51409p3 : part 51409 3 = true := by decide +kernel
theorem tested51409 : Done 51409 51410 := one (join at51409p0 at51409p1 at51409p2 at51409p3)
theorem at51410 : batch kept 51410 2 = true := by decide +kernel
theorem tested51410 : Done 51410 51412 := lane at51410
theorem at51412 : job kept 51412 = true := by decide +kernel
theorem tested51412 : Done 51412 51413 := one at51412
theorem at51413 : job kept 51413 = true := by decide +kernel
theorem tested51413 : Done 51413 51414 := one at51413
theorem at51414 : job kept 51414 = true := by decide +kernel
theorem tested51414 : Done 51414 51415 := one at51414
theorem at51415 : job kept 51415 = true := by decide +kernel
theorem tested51415 : Done 51415 51416 := one at51415
theorem at51416 : job kept 51416 = true := by decide +kernel
theorem tested51416 : Done 51416 51417 := one at51416
theorem at51417 : job kept 51417 = true := by decide +kernel
theorem tested51417 : Done 51417 51418 := one at51417
theorem at51418 : job kept 51418 = true := by decide +kernel
theorem tested51418 : Done 51418 51419 := one at51418
theorem at51419 : job kept 51419 = true := by decide +kernel
theorem tested51419 : Done 51419 51420 := one at51419
theorem at51420 : job kept 51420 = true := by decide +kernel
theorem tested51420 : Done 51420 51421 := one at51420
theorem at51421 : job kept 51421 = true := by decide +kernel
theorem tested51421 : Done 51421 51422 := one at51421
theorem at51422 : batch kept 51422 2 = true := by decide +kernel
theorem tested51422 : Done 51422 51424 := lane at51422
theorem at51424p0 : part 51424 0 = true := by decide +kernel
theorem at51424p1 : part 51424 1 = true := by decide +kernel
theorem at51424p2 : part 51424 2 = true := by decide +kernel
theorem at51424p3 : part 51424 3 = true := by decide +kernel
theorem tested51424 : Done 51424 51425 := one (join at51424p0 at51424p1 at51424p2 at51424p3)
theorem at51425 : job kept 51425 = true := by decide +kernel
theorem tested51425 : Done 51425 51426 := one at51425
theorem at51426 : job kept 51426 = true := by decide +kernel
theorem tested51426 : Done 51426 51427 := one at51426
theorem at51427 : batch kept 51427 2 = true := by decide +kernel
theorem tested51427 : Done 51427 51429 := lane at51427
theorem at51429 : job kept 51429 = true := by decide +kernel
theorem tested51429 : Done 51429 51430 := one at51429
theorem at51430p0 : part 51430 0 = true := by decide +kernel
theorem at51430p1 : part 51430 1 = true := by decide +kernel
theorem at51430p2 : part 51430 2 = true := by decide +kernel
theorem at51430p3 : part 51430 3 = true := by decide +kernel
theorem tested51430 : Done 51430 51431 := one (join at51430p0 at51430p1 at51430p2 at51430p3)
theorem at51431 : job kept 51431 = true := by decide +kernel
theorem tested51431 : Done 51431 51432 := one at51431
theorem at51432 : job kept 51432 = true := by decide +kernel
theorem tested51432 : Done 51432 51433 := one at51432
theorem at51433 : job kept 51433 = true := by decide +kernel
theorem tested51433 : Done 51433 51434 := one at51433
theorem at51434 : batch kept 51434 2 = true := by decide +kernel
theorem tested51434 : Done 51434 51436 := lane at51434
theorem at51436p0 : part 51436 0 = true := by decide +kernel
theorem at51436p1 : part 51436 1 = true := by decide +kernel
theorem at51436p2 : part 51436 2 = true := by decide +kernel
theorem at51436p3 : part 51436 3 = true := by decide +kernel
theorem tested51436 : Done 51436 51437 := one (join at51436p0 at51436p1 at51436p2 at51436p3)
theorem at51437 : batch kept 51437 2 = true := by decide +kernel
theorem tested51437 : Done 51437 51439 := lane at51437
theorem at51439 : job kept 51439 = true := by decide +kernel
theorem tested51439 : Done 51439 51440 := one at51439
theorem at51440 : job kept 51440 = true := by decide +kernel
theorem tested51440 : Done 51440 51441 := one at51440
theorem at51441p0 : part 51441 0 = true := by decide +kernel
theorem at51441p1 : part 51441 1 = true := by decide +kernel
theorem at51441p2 : part 51441 2 = true := by decide +kernel
theorem at51441p3 : part 51441 3 = true := by decide +kernel
theorem tested51441 : Done 51441 51442 := one (join at51441p0 at51441p1 at51441p2 at51441p3)
theorem at51442 : job kept 51442 = true := by decide +kernel
theorem tested51442 : Done 51442 51443 := one at51442
theorem at51443 : job kept 51443 = true := by decide +kernel
theorem tested51443 : Done 51443 51444 := one at51443
theorem at51444p0 : part 51444 0 = true := by decide +kernel
theorem at51444p1 : part 51444 1 = true := by decide +kernel
theorem at51444p2 : part 51444 2 = true := by decide +kernel
theorem at51444p3 : part 51444 3 = true := by decide +kernel
theorem tested51444 : Done 51444 51445 := one (join at51444p0 at51444p1 at51444p2 at51444p3)
theorem at51445 : job kept 51445 = true := by decide +kernel
theorem tested51445 : Done 51445 51446 := one at51445
theorem at51446 : batch kept 51446 2 = true := by decide +kernel
theorem tested51446 : Done 51446 51448 := lane at51446
theorem at51448 : job kept 51448 = true := by decide +kernel
theorem tested51448 : Done 51448 51449 := one at51448
theorem at51449 : job kept 51449 = true := by decide +kernel
theorem tested51449 : Done 51449 51450 := one at51449
theorem at51450 : job kept 51450 = true := by decide +kernel
theorem tested51450 : Done 51450 51451 := one at51450
theorem at51451 : job kept 51451 = true := by decide +kernel
theorem tested51451 : Done 51451 51452 := one at51451
theorem at51452 : batch kept 51452 2 = true := by decide +kernel
theorem tested51452 : Done 51452 51454 := lane at51452
theorem at51454 : job kept 51454 = true := by decide +kernel
theorem tested51454 : Done 51454 51455 := one at51454
theorem at51455 : job kept 51455 = true := by decide +kernel
theorem tested51455 : Done 51455 51456 := one at51455
theorem at51456p0 : part 51456 0 = true := by decide +kernel
theorem at51456p1 : part 51456 1 = true := by decide +kernel
theorem at51456p2 : part 51456 2 = true := by decide +kernel
theorem at51456p3 : part 51456 3 = true := by decide +kernel
theorem tested51456 : Done 51456 51457 := one (join at51456p0 at51456p1 at51456p2 at51456p3)
theorem at51457 : job kept 51457 = true := by decide +kernel
theorem tested51457 : Done 51457 51458 := one at51457
theorem at51458 : job kept 51458 = true := by decide +kernel
theorem tested51458 : Done 51458 51459 := one at51458
theorem at51459 : job kept 51459 = true := by decide +kernel
theorem tested51459 : Done 51459 51460 := one at51459
theorem at51460p0 : part 51460 0 = true := by decide +kernel
theorem at51460p1 : part 51460 1 = true := by decide +kernel
theorem at51460p2 : part 51460 2 = true := by decide +kernel
theorem at51460p3 : part 51460 3 = true := by decide +kernel
theorem tested51460 : Done 51460 51461 := one (join at51460p0 at51460p1 at51460p2 at51460p3)
theorem at51461 : batch kept 51461 2 = true := by decide +kernel
theorem tested51461 : Done 51461 51463 := lane at51461
theorem at51463 : job kept 51463 = true := by decide +kernel
theorem tested51463 : Done 51463 51464 := one at51463
theorem at51464 : job kept 51464 = true := by decide +kernel
theorem tested51464 : Done 51464 51465 := one at51464
theorem at51465p0 : part 51465 0 = true := by decide +kernel
theorem at51465p1 : part 51465 1 = true := by decide +kernel
theorem at51465p2 : part 51465 2 = true := by decide +kernel
theorem at51465p3 : part 51465 3 = true := by decide +kernel
theorem tested51465 : Done 51465 51466 := one (join at51465p0 at51465p1 at51465p2 at51465p3)
theorem at51466p0 : part 51466 0 = true := by decide +kernel
theorem at51466p1 : part 51466 1 = true := by decide +kernel
theorem at51466p2 : part 51466 2 = true := by decide +kernel
theorem at51466p3 : part 51466 3 = true := by decide +kernel
theorem tested51466 : Done 51466 51467 := one (join at51466p0 at51466p1 at51466p2 at51466p3)
theorem at51467 : batch kept 51467 2 = true := by decide +kernel
theorem tested51467 : Done 51467 51469 := lane at51467
theorem at51469 : job kept 51469 = true := by decide +kernel
theorem tested51469 : Done 51469 51470 := one at51469
theorem at51470 : batch kept 51470 2 = true := by decide +kernel
theorem tested51470 : Done 51470 51472 := lane at51470
theorem at51472p0 : part 51472 0 = true := by decide +kernel
theorem at51472p1 : part 51472 1 = true := by decide +kernel
theorem at51472p2 : part 51472 2 = true := by decide +kernel
theorem at51472p3 : part 51472 3 = true := by decide +kernel
theorem tested51472 : Done 51472 51473 := one (join at51472p0 at51472p1 at51472p2 at51472p3)
theorem at51473 : job kept 51473 = true := by decide +kernel
theorem tested51473 : Done 51473 51474 := one at51473
theorem at51474 : job kept 51474 = true := by decide +kernel
theorem tested51474 : Done 51474 51475 := one at51474
theorem at51475 : job kept 51475 = true := by decide +kernel
theorem tested51475 : Done 51475 51476 := one at51475
theorem at51476 : job kept 51476 = true := by decide +kernel
theorem tested51476 : Done 51476 51477 := one at51476
theorem at51477 : job kept 51477 = true := by decide +kernel
theorem tested51477 : Done 51477 51478 := one at51477
theorem at51478 : job kept 51478 = true := by decide +kernel
theorem tested51478 : Done 51478 51479 := one at51478
theorem at51479 : job kept 51479 = true := by decide +kernel
theorem tested51479 : Done 51479 51480 := one at51479
theorem at51480 : job kept 51480 = true := by decide +kernel
theorem tested51480 : Done 51480 51481 := one at51480
theorem at51481p0 : part 51481 0 = true := by decide +kernel
theorem at51481p1 : part 51481 1 = true := by decide +kernel
theorem at51481p2 : part 51481 2 = true := by decide +kernel
theorem at51481p3 : part 51481 3 = true := by decide +kernel
theorem tested51481 : Done 51481 51482 := one (join at51481p0 at51481p1 at51481p2 at51481p3)
theorem at51482 : batch kept 51482 2 = true := by decide +kernel
theorem tested51482 : Done 51482 51484 := lane at51482
theorem at51484p0 : part 51484 0 = true := by decide +kernel
theorem at51484p1 : part 51484 1 = true := by decide +kernel
theorem at51484p2 : part 51484 2 = true := by decide +kernel
theorem at51484p3 : part 51484 3 = true := by decide +kernel
theorem tested51484 : Done 51484 51485 := one (join at51484p0 at51484p1 at51484p2 at51484p3)
theorem at51485 : job kept 51485 = true := by decide +kernel
theorem tested51485 : Done 51485 51486 := one at51485
theorem at51486 : job kept 51486 = true := by decide +kernel
theorem tested51486 : Done 51486 51487 := one at51486
theorem at51487 : batch kept 51487 2 = true := by decide +kernel
theorem tested51487 : Done 51487 51489 := lane at51487
theorem at51489 : job kept 51489 = true := by decide +kernel
theorem tested51489 : Done 51489 51490 := one at51489
theorem at51490 : job kept 51490 = true := by decide +kernel
theorem tested51490 : Done 51490 51491 := one at51490
theorem at51491 : job kept 51491 = true := by decide +kernel
theorem tested51491 : Done 51491 51492 := one at51491
theorem at51492 : job kept 51492 = true := by decide +kernel
theorem tested51492 : Done 51492 51493 := one at51492
theorem at51493 : job kept 51493 = true := by decide +kernel
theorem tested51493 : Done 51493 51494 := one at51493
theorem at51494 : batch kept 51494 2 = true := by decide +kernel
theorem tested51494 : Done 51494 51496 := lane at51494
theorem at51496p0 : part 51496 0 = true := by decide +kernel
theorem at51496p1 : part 51496 1 = true := by decide +kernel
theorem at51496p2 : part 51496 2 = true := by decide +kernel
theorem at51496p3 : part 51496 3 = true := by decide +kernel
theorem tested51496 : Done 51496 51497 := one (join at51496p0 at51496p1 at51496p2 at51496p3)
theorem at51497 : job kept 51497 = true := by decide +kernel
theorem tested51497 : Done 51497 51498 := one at51497
theorem at51498 : job kept 51498 = true := by decide +kernel
theorem tested51498 : Done 51498 51499 := one at51498
theorem at51499 : job kept 51499 = true := by decide +kernel
theorem tested51499 : Done 51499 51500 := one at51499
theorem at51500 : job kept 51500 = true := by decide +kernel
theorem tested51500 : Done 51500 51501 := one at51500
theorem at51501 : job kept 51501 = true := by decide +kernel
theorem tested51501 : Done 51501 51502 := one at51501
theorem at51502 : batch kept 51502 2 = true := by decide +kernel
theorem tested51502 : Done 51502 51504 := lane at51502
theorem at51504 : job kept 51504 = true := by decide +kernel
theorem tested51504 : Done 51504 51505 := one at51504
theorem at51505p0 : part 51505 0 = true := by decide +kernel
theorem at51505p1 : part 51505 1 = true := by decide +kernel
theorem at51505p2 : part 51505 2 = true := by decide +kernel
theorem at51505p3 : part 51505 3 = true := by decide +kernel
theorem tested51505 : Done 51505 51506 := one (join at51505p0 at51505p1 at51505p2 at51505p3)
theorem at51506 : batch kept 51506 2 = true := by decide +kernel
theorem tested51506 : Done 51506 51508 := lane at51506
theorem at51508p0 : part 51508 0 = true := by decide +kernel
theorem at51508p1 : part 51508 1 = true := by decide +kernel
theorem at51508p2 : part 51508 2 = true := by decide +kernel
theorem at51508p3 : part 51508 3 = true := by decide +kernel
theorem tested51508 : Done 51508 51509 := one (join at51508p0 at51508p1 at51508p2 at51508p3)
theorem at51509 : batch kept 51509 2 = true := by decide +kernel
theorem tested51509 : Done 51509 51511 := lane at51509
theorem at51511 : job kept 51511 = true := by decide +kernel
theorem tested51511 : Done 51511 51512 := one at51511
theorem at51512 : job kept 51512 = true := by decide +kernel
theorem tested51512 : Done 51512 51513 := one at51512
theorem at51513 : job kept 51513 = true := by decide +kernel
theorem tested51513 : Done 51513 51514 := one at51513
theorem at51514p0 : part 51514 0 = true := by decide +kernel
theorem at51514p1 : part 51514 1 = true := by decide +kernel
theorem at51514p2 : part 51514 2 = true := by decide +kernel
theorem at51514p3 : part 51514 3 = true := by decide +kernel
theorem tested51514 : Done 51514 51515 := one (join at51514p0 at51514p1 at51514p2 at51514p3)
theorem at51515 : job kept 51515 = true := by decide +kernel
theorem tested51515 : Done 51515 51516 := one at51515
theorem at51516 : job kept 51516 = true := by decide +kernel
theorem tested51516 : Done 51516 51517 := one at51516
theorem at51517 : batch kept 51517 2 = true := by decide +kernel
theorem tested51517 : Done 51517 51519 := lane at51517
theorem at51519 : job kept 51519 = true := by decide +kernel
theorem tested51519 : Done 51519 51520 := one at51519
theorem at51520 : job kept 51520 = true := by decide +kernel
theorem tested51520 : Done 51520 51521 := one at51520
theorem at51521 : job kept 51521 = true := by decide +kernel
theorem tested51521 : Done 51521 51522 := one at51521
theorem at51522 : job kept 51522 = true := by decide +kernel
theorem tested51522 : Done 51522 51523 := one at51522
theorem at51523 : batch kept 51523 2 = true := by decide +kernel
theorem tested51523 : Done 51523 51525 := lane at51523
theorem at51525 : job kept 51525 = true := by decide +kernel
theorem tested51525 : Done 51525 51526 := one at51525
theorem at51526p0 : part 51526 0 = true := by decide +kernel
theorem at51526p1 : part 51526 1 = true := by decide +kernel
theorem at51526p2 : part 51526 2 = true := by decide +kernel
theorem at51526p3 : part 51526 3 = true := by decide +kernel
theorem tested51526 : Done 51526 51527 := one (join at51526p0 at51526p1 at51526p2 at51526p3)
theorem at51527 : job kept 51527 = true := by decide +kernel
theorem tested51527 : Done 51527 51528 := one at51527
theorem at51528 : job kept 51528 = true := by decide +kernel
theorem tested51528 : Done 51528 51529 := one at51528
theorem at51529p0 : part 51529 0 = true := by decide +kernel
theorem at51529p1 : part 51529 1 = true := by decide +kernel
theorem at51529p2 : part 51529 2 = true := by decide +kernel
theorem at51529p3 : part 51529 3 = true := by decide +kernel
theorem tested51529 : Done 51529 51530 := one (join at51529p0 at51529p1 at51529p2 at51529p3)
theorem at51530 : batch kept 51530 2 = true := by decide +kernel
theorem tested51530 : Done 51530 51532 := lane at51530
theorem at51532 : job kept 51532 = true := by decide +kernel
theorem tested51532 : Done 51532 51533 := one at51532
theorem at51533 : job kept 51533 = true := by decide +kernel
theorem tested51533 : Done 51533 51534 := one at51533
theorem at51534 : job kept 51534 = true := by decide +kernel
theorem tested51534 : Done 51534 51535 := one at51534
theorem at51535 : job kept 51535 = true := by decide +kernel
theorem tested51535 : Done 51535 51536 := one at51535
theorem at51536 : job kept 51536 = true := by decide +kernel
theorem tested51536 : Done 51536 51537 := one at51536
theorem at51537 : job kept 51537 = true := by decide +kernel
theorem tested51537 : Done 51537 51538 := one at51537
theorem at51538 : job kept 51538 = true := by decide +kernel
theorem tested51538 : Done 51538 51539 := one at51538
theorem at51539 : job kept 51539 = true := by decide +kernel
theorem tested51539 : Done 51539 51540 := one at51539
theorem at51540p0 : part 51540 0 = true := by decide +kernel
theorem at51540p1 : part 51540 1 = true := by decide +kernel
theorem at51540p2 : part 51540 2 = true := by decide +kernel
theorem at51540p3 : part 51540 3 = true := by decide +kernel
theorem tested51540 : Done 51540 51541 := one (join at51540p0 at51540p1 at51540p2 at51540p3)
theorem at51541 : job kept 51541 = true := by decide +kernel
theorem tested51541 : Done 51541 51542 := one at51541
theorem at51542 : batch kept 51542 2 = true := by decide +kernel
theorem tested51542 : Done 51542 51544 := lane at51542
theorem at51544p0 : part 51544 0 = true := by decide +kernel
theorem at51544p1 : part 51544 1 = true := by decide +kernel
theorem at51544p2 : part 51544 2 = true := by decide +kernel
theorem at51544p3 : part 51544 3 = true := by decide +kernel
theorem tested51544 : Done 51544 51545 := one (join at51544p0 at51544p1 at51544p2 at51544p3)
theorem at51545 : job kept 51545 = true := by decide +kernel
theorem tested51545 : Done 51545 51546 := one at51545
theorem at51546 : job kept 51546 = true := by decide +kernel
theorem tested51546 : Done 51546 51547 := one at51546
theorem at51547 : batch kept 51547 2 = true := by decide +kernel
theorem tested51547 : Done 51547 51549 := lane at51547
theorem at51549 : job kept 51549 = true := by decide +kernel
theorem tested51549 : Done 51549 51550 := one at51549
theorem at51550p0 : part 51550 0 = true := by decide +kernel
theorem at51550p1 : part 51550 1 = true := by decide +kernel
theorem at51550p2 : part 51550 2 = true := by decide +kernel
theorem at51550p3 : part 51550 3 = true := by decide +kernel
theorem tested51550 : Done 51550 51551 := one (join at51550p0 at51550p1 at51550p2 at51550p3)
theorem at51551 : batch kept 51551 2 = true := by decide +kernel
theorem tested51551 : Done 51551 51553 := lane at51551
theorem at51553 : job kept 51553 = true := by decide +kernel
theorem tested51553 : Done 51553 51554 := one at51553
theorem at51554 : batch kept 51554 2 = true := by decide +kernel
theorem tested51554 : Done 51554 51556 := lane at51554
theorem at51556p0 : part 51556 0 = true := by decide +kernel
theorem at51556p1 : part 51556 1 = true := by decide +kernel
theorem at51556p2 : part 51556 2 = true := by decide +kernel
theorem at51556p3 : part 51556 3 = true := by decide +kernel
theorem tested51556 : Done 51556 51557 := one (join at51556p0 at51556p1 at51556p2 at51556p3)
theorem at51557 : batch kept 51557 2 = true := by decide +kernel
theorem tested51557 : Done 51557 51559 := lane at51557
theorem at51559 : job kept 51559 = true := by decide +kernel
theorem tested51559 : Done 51559 51560 := one at51559
theorem at51560 : job kept 51560 = true := by decide +kernel
theorem tested51560 : Done 51560 51561 := one at51560
theorem at51561p0 : part 51561 0 = true := by decide +kernel
theorem at51561p1 : part 51561 1 = true := by decide +kernel
theorem at51561p2 : part 51561 2 = true := by decide +kernel
theorem at51561p3 : part 51561 3 = true := by decide +kernel
theorem tested51561 : Done 51561 51562 := one (join at51561p0 at51561p1 at51561p2 at51561p3)
theorem at51562 : job kept 51562 = true := by decide +kernel
theorem tested51562 : Done 51562 51563 := one at51562
theorem at51563 : job kept 51563 = true := by decide +kernel
theorem tested51563 : Done 51563 51564 := one at51563
theorem at51564p0 : part 51564 0 = true := by decide +kernel
theorem at51564p1 : part 51564 1 = true := by decide +kernel
theorem at51564p2 : part 51564 2 = true := by decide +kernel
theorem at51564p3 : part 51564 3 = true := by decide +kernel
theorem tested51564 : Done 51564 51565 := one (join at51564p0 at51564p1 at51564p2 at51564p3)
theorem at51565 : batch kept 51565 2 = true := by decide +kernel
theorem tested51565 : Done 51565 51567 := lane at51565
theorem at51567 : job kept 51567 = true := by decide +kernel
theorem tested51567 : Done 51567 51568 := one at51567
theorem at51568p0 : part 51568 0 = true := by decide +kernel
theorem at51568p1 : part 51568 1 = true := by decide +kernel
theorem at51568p2 : part 51568 2 = true := by decide +kernel
theorem at51568p3 : part 51568 3 = true := by decide +kernel
theorem tested51568 : Done 51568 51569 := one (join at51568p0 at51568p1 at51568p2 at51568p3)
theorem at51569 : job kept 51569 = true := by decide +kernel
theorem tested51569 : Done 51569 51570 := one at51569
theorem at51570 : job kept 51570 = true := by decide +kernel
theorem tested51570 : Done 51570 51571 := one at51570
theorem at51571 : job kept 51571 = true := by decide +kernel
theorem tested51571 : Done 51571 51572 := one at51571
theorem at51572 : batch kept 51572 2 = true := by decide +kernel
theorem tested51572 : Done 51572 51574 := lane at51572
theorem at51574 : job kept 51574 = true := by decide +kernel
theorem tested51574 : Done 51574 51575 := one at51574
theorem at51575 : job kept 51575 = true := by decide +kernel
theorem tested51575 : Done 51575 51576 := one at51575
theorem at51576 : job kept 51576 = true := by decide +kernel
theorem tested51576 : Done 51576 51577 := one at51576

theorem page51353 : Done 51353 51577 :=
  (pair (pair (pair (pair (pair (pair (pair tested51353 tested51354) (pair tested51355 (pair tested51356 tested51358))) (pair (pair tested51359 (pair tested51360 tested51361)) (pair tested51362 (pair tested51364 tested51365)))) (pair (pair (pair tested51366 (pair tested51367 tested51368)) (pair tested51369 (pair tested51370 tested51371))) (pair (pair tested51372 (pair tested51373 tested51375)) (pair tested51376 (pair tested51377 tested51379))))) (pair (pair (pair (pair tested51380 (pair tested51381 tested51382)) (pair tested51383 (pair tested51384 tested51385))) (pair (pair tested51386 (pair tested51388 tested51389)) (pair tested51391 (pair tested51392 tested51393)))) (pair (pair (pair tested51394 (pair tested51395 tested51396)) (pair tested51397 (pair tested51399 tested51400))) (pair (pair tested51401 (pair tested51402 tested51403)) (pair tested51404 (pair tested51406 tested51407)))))) (pair (pair (pair (pair (pair tested51409 tested51410) (pair tested51412 (pair tested51413 tested51414))) (pair (pair tested51415 (pair tested51416 tested51417)) (pair tested51418 (pair tested51419 tested51420)))) (pair (pair (pair tested51421 (pair tested51422 tested51424)) (pair tested51425 (pair tested51426 tested51427))) (pair (pair tested51429 (pair tested51430 tested51431)) (pair tested51432 (pair tested51433 tested51434))))) (pair (pair (pair (pair tested51436 (pair tested51437 tested51439)) (pair tested51440 (pair tested51441 tested51442))) (pair (pair tested51443 (pair tested51444 tested51445)) (pair tested51446 (pair tested51448 tested51449)))) (pair (pair (pair tested51450 (pair tested51451 tested51452)) (pair tested51454 (pair tested51455 tested51456))) (pair (pair tested51457 (pair tested51458 tested51459)) (pair tested51460 (pair tested51461 tested51463))))))) (pair (pair (pair (pair (pair (pair tested51464 tested51465) (pair tested51466 (pair tested51467 tested51469))) (pair (pair tested51470 (pair tested51472 tested51473)) (pair tested51474 (pair tested51475 tested51476)))) (pair (pair (pair tested51477 (pair tested51478 tested51479)) (pair tested51480 (pair tested51481 tested51482))) (pair (pair tested51484 (pair tested51485 tested51486)) (pair tested51487 (pair tested51489 tested51490))))) (pair (pair (pair (pair tested51491 (pair tested51492 tested51493)) (pair tested51494 (pair tested51496 tested51497))) (pair (pair tested51498 (pair tested51499 tested51500)) (pair tested51501 (pair tested51502 tested51504)))) (pair (pair (pair tested51505 (pair tested51506 tested51508)) (pair tested51509 (pair tested51511 tested51512))) (pair (pair tested51513 (pair tested51514 tested51515)) (pair tested51516 (pair tested51517 tested51519)))))) (pair (pair (pair (pair (pair tested51520 (pair tested51521 tested51522)) (pair tested51523 (pair tested51525 tested51526))) (pair (pair tested51527 (pair tested51528 tested51529)) (pair tested51530 (pair tested51532 tested51533)))) (pair (pair (pair tested51534 (pair tested51535 tested51536)) (pair tested51537 (pair tested51538 tested51539))) (pair (pair tested51540 (pair tested51541 tested51542)) (pair tested51544 (pair tested51545 tested51546))))) (pair (pair (pair (pair tested51547 (pair tested51549 tested51550)) (pair tested51551 (pair tested51553 tested51554))) (pair (pair tested51556 (pair tested51557 tested51559)) (pair tested51560 (pair tested51561 tested51562)))) (pair (pair (pair tested51563 (pair tested51564 tested51565)) (pair tested51567 (pair tested51568 tested51569))) (pair (pair tested51570 (pair tested51571 tested51572)) (pair tested51574 (pair tested51575 tested51576))))))))

end A366724.Junco
#print axioms A366724.Junco.page51353
