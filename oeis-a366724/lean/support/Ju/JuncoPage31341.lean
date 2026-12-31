import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at31341 : job kept 31341 = true := by decide +kernel
theorem tested31341 : Done 31341 31342 := one at31341
theorem at31342 : job kept 31342 = true := by decide +kernel
theorem tested31342 : Done 31342 31343 := one at31342
theorem at31343 : job kept 31343 = true := by decide +kernel
theorem tested31343 : Done 31343 31344 := one at31343
theorem at31344p0 : part 31344 0 = true := by decide +kernel
theorem at31344p1 : part 31344 1 = true := by decide +kernel
theorem at31344p2 : part 31344 2 = true := by decide +kernel
theorem at31344p3 : part 31344 3 = true := by decide +kernel
theorem tested31344 : Done 31344 31345 := one (join at31344p0 at31344p1 at31344p2 at31344p3)
theorem at31345p0 : part 31345 0 = true := by decide +kernel
theorem at31345p1 : part 31345 1 = true := by decide +kernel
theorem at31345p2 : part 31345 2 = true := by decide +kernel
theorem at31345p3 : part 31345 3 = true := by decide +kernel
theorem tested31345 : Done 31345 31346 := one (join at31345p0 at31345p1 at31345p2 at31345p3)
theorem at31346 : batch kept 31346 2 = true := by decide +kernel
theorem tested31346 : Done 31346 31348 := lane at31346
theorem at31348p0 : part 31348 0 = true := by decide +kernel
theorem at31348p1 : part 31348 1 = true := by decide +kernel
theorem at31348p2 : part 31348 2 = true := by decide +kernel
theorem at31348p3 : part 31348 3 = true := by decide +kernel
theorem tested31348 : Done 31348 31349 := one (join at31348p0 at31348p1 at31348p2 at31348p3)
theorem at31349 : job kept 31349 = true := by decide +kernel
theorem tested31349 : Done 31349 31350 := one at31349
theorem at31350 : job kept 31350 = true := by decide +kernel
theorem tested31350 : Done 31350 31351 := one at31350
theorem at31351 : job kept 31351 = true := by decide +kernel
theorem tested31351 : Done 31351 31352 := one at31351
theorem at31352 : job kept 31352 = true := by decide +kernel
theorem tested31352 : Done 31352 31353 := one at31352
theorem at31353 : job kept 31353 = true := by decide +kernel
theorem tested31353 : Done 31353 31354 := one at31353
theorem at31354p0 : part 31354 0 = true := by decide +kernel
theorem at31354p1 : part 31354 1 = true := by decide +kernel
theorem at31354p2 : part 31354 2 = true := by decide +kernel
theorem at31354p3 : part 31354 3 = true := by decide +kernel
theorem tested31354 : Done 31354 31355 := one (join at31354p0 at31354p1 at31354p2 at31354p3)
theorem at31355 : job kept 31355 = true := by decide +kernel
theorem tested31355 : Done 31355 31356 := one at31355
theorem at31356 : job kept 31356 = true := by decide +kernel
theorem tested31356 : Done 31356 31357 := one at31356
theorem at31357 : batch kept 31357 2 = true := by decide +kernel
theorem tested31357 : Done 31357 31359 := lane at31357
theorem at31359 : job kept 31359 = true := by decide +kernel
theorem tested31359 : Done 31359 31360 := one at31359
theorem at31360p0 : part 31360 0 = true := by decide +kernel
theorem at31360p1 : part 31360 1 = true := by decide +kernel
theorem at31360p2 : part 31360 2 = true := by decide +kernel
theorem at31360p3 : part 31360 3 = true := by decide +kernel
theorem tested31360 : Done 31360 31361 := one (join at31360p0 at31360p1 at31360p2 at31360p3)
theorem at31361 : job kept 31361 = true := by decide +kernel
theorem tested31361 : Done 31361 31362 := one at31361
theorem at31362 : job kept 31362 = true := by decide +kernel
theorem tested31362 : Done 31362 31363 := one at31362
theorem at31363 : job kept 31363 = true := by decide +kernel
theorem tested31363 : Done 31363 31364 := one at31363
theorem at31364 : job kept 31364 = true := by decide +kernel
theorem tested31364 : Done 31364 31365 := one at31364
theorem at31365 : job kept 31365 = true := by decide +kernel
theorem tested31365 : Done 31365 31366 := one at31365
theorem at31366p0 : part 31366 0 = true := by decide +kernel
theorem at31366p1 : part 31366 1 = true := by decide +kernel
theorem at31366p2 : part 31366 2 = true := by decide +kernel
theorem at31366p3 : part 31366 3 = true := by decide +kernel
theorem tested31366 : Done 31366 31367 := one (join at31366p0 at31366p1 at31366p2 at31366p3)
theorem at31367 : job kept 31367 = true := by decide +kernel
theorem tested31367 : Done 31367 31368 := one at31367
theorem at31368 : job kept 31368 = true := by decide +kernel
theorem tested31368 : Done 31368 31369 := one at31368
theorem at31369p0 : part 31369 0 = true := by decide +kernel
theorem at31369p1 : part 31369 1 = true := by decide +kernel
theorem at31369p2 : part 31369 2 = true := by decide +kernel
theorem at31369p3 : part 31369 3 = true := by decide +kernel
theorem tested31369 : Done 31369 31370 := one (join at31369p0 at31369p1 at31369p2 at31369p3)
theorem at31370 : job kept 31370 = true := by decide +kernel
theorem tested31370 : Done 31370 31371 := one at31370
theorem at31371 : job kept 31371 = true := by decide +kernel
theorem tested31371 : Done 31371 31372 := one at31371
theorem at31372 : job kept 31372 = true := by decide +kernel
theorem tested31372 : Done 31372 31373 := one at31372
theorem at31373 : job kept 31373 = true := by decide +kernel
theorem tested31373 : Done 31373 31374 := one at31373
theorem at31374 : job kept 31374 = true := by decide +kernel
theorem tested31374 : Done 31374 31375 := one at31374
theorem at31375 : job kept 31375 = true := by decide +kernel
theorem tested31375 : Done 31375 31376 := one at31375
theorem at31376 : job kept 31376 = true := by decide +kernel
theorem tested31376 : Done 31376 31377 := one at31376
theorem at31377 : job kept 31377 = true := by decide +kernel
theorem tested31377 : Done 31377 31378 := one at31377
theorem at31378 : job kept 31378 = true := by decide +kernel
theorem tested31378 : Done 31378 31379 := one at31378
theorem at31379 : job kept 31379 = true := by decide +kernel
theorem tested31379 : Done 31379 31380 := one at31379
theorem at31380p0 : part 31380 0 = true := by decide +kernel
theorem at31380p1 : part 31380 1 = true := by decide +kernel
theorem at31380p2 : part 31380 2 = true := by decide +kernel
theorem at31380p3 : part 31380 3 = true := by decide +kernel
theorem tested31380 : Done 31380 31381 := one (join at31380p0 at31380p1 at31380p2 at31380p3)
theorem at31381 : job kept 31381 = true := by decide +kernel
theorem tested31381 : Done 31381 31382 := one at31381
theorem at31382 : batch kept 31382 2 = true := by decide +kernel
theorem tested31382 : Done 31382 31384 := lane at31382
theorem at31384p0 : part 31384 0 = true := by decide +kernel
theorem at31384p1 : part 31384 1 = true := by decide +kernel
theorem at31384p2 : part 31384 2 = true := by decide +kernel
theorem at31384p3 : part 31384 3 = true := by decide +kernel
theorem tested31384 : Done 31384 31385 := one (join at31384p0 at31384p1 at31384p2 at31384p3)
theorem at31385 : job kept 31385 = true := by decide +kernel
theorem tested31385 : Done 31385 31386 := one at31385
theorem at31386 : job kept 31386 = true := by decide +kernel
theorem tested31386 : Done 31386 31387 := one at31386
theorem at31387 : job kept 31387 = true := by decide +kernel
theorem tested31387 : Done 31387 31388 := one at31387
theorem at31388 : job kept 31388 = true := by decide +kernel
theorem tested31388 : Done 31388 31389 := one at31388
theorem at31389 : job kept 31389 = true := by decide +kernel
theorem tested31389 : Done 31389 31390 := one at31389
theorem at31390p0 : part 31390 0 = true := by decide +kernel
theorem at31390p1 : part 31390 1 = true := by decide +kernel
theorem at31390p2 : part 31390 2 = true := by decide +kernel
theorem at31390p3 : part 31390 3 = true := by decide +kernel
theorem tested31390 : Done 31390 31391 := one (join at31390p0 at31390p1 at31390p2 at31390p3)
theorem at31391 : job kept 31391 = true := by decide +kernel
theorem tested31391 : Done 31391 31392 := one at31391
theorem at31392 : job kept 31392 = true := by decide +kernel
theorem tested31392 : Done 31392 31393 := one at31392
theorem at31393p0 : part 31393 0 = true := by decide +kernel
theorem at31393p1 : part 31393 1 = true := by decide +kernel
theorem at31393p2 : part 31393 2 = true := by decide +kernel
theorem at31393p3 : part 31393 3 = true := by decide +kernel
theorem tested31393 : Done 31393 31394 := one (join at31393p0 at31393p1 at31393p2 at31393p3)
theorem at31394 : job kept 31394 = true := by decide +kernel
theorem tested31394 : Done 31394 31395 := one at31394
theorem at31395 : job kept 31395 = true := by decide +kernel
theorem tested31395 : Done 31395 31396 := one at31395
theorem at31396p0 : part 31396 0 = true := by decide +kernel
theorem at31396p1 : part 31396 1 = true := by decide +kernel
theorem at31396p2 : part 31396 2 = true := by decide +kernel
theorem at31396p3 : part 31396 3 = true := by decide +kernel
theorem tested31396 : Done 31396 31397 := one (join at31396p0 at31396p1 at31396p2 at31396p3)
theorem at31397 : batch kept 31397 2 = true := by decide +kernel
theorem tested31397 : Done 31397 31399 := lane at31397
theorem at31399 : job kept 31399 = true := by decide +kernel
theorem tested31399 : Done 31399 31400 := one at31399
theorem at31400 : job kept 31400 = true := by decide +kernel
theorem tested31400 : Done 31400 31401 := one at31400
theorem at31401p0 : part 31401 0 = true := by decide +kernel
theorem at31401p1 : part 31401 1 = true := by decide +kernel
theorem at31401p2 : part 31401 2 = true := by decide +kernel
theorem at31401p3 : part 31401 3 = true := by decide +kernel
theorem tested31401 : Done 31401 31402 := one (join at31401p0 at31401p1 at31401p2 at31401p3)
theorem at31402 : job kept 31402 = true := by decide +kernel
theorem tested31402 : Done 31402 31403 := one at31402
theorem at31403 : job kept 31403 = true := by decide +kernel
theorem tested31403 : Done 31403 31404 := one at31403
theorem at31404p0 : part 31404 0 = true := by decide +kernel
theorem at31404p1 : part 31404 1 = true := by decide +kernel
theorem at31404p2 : part 31404 2 = true := by decide +kernel
theorem at31404p3 : part 31404 3 = true := by decide +kernel
theorem tested31404 : Done 31404 31405 := one (join at31404p0 at31404p1 at31404p2 at31404p3)
theorem at31405 : job kept 31405 = true := by decide +kernel
theorem tested31405 : Done 31405 31406 := one at31405
theorem at31406 : batch kept 31406 2 = true := by decide +kernel
theorem tested31406 : Done 31406 31408 := lane at31406
theorem at31408p0 : part 31408 0 = true := by decide +kernel
theorem at31408p1 : part 31408 1 = true := by decide +kernel
theorem at31408p2 : part 31408 2 = true := by decide +kernel
theorem at31408p3 : part 31408 3 = true := by decide +kernel
theorem tested31408 : Done 31408 31409 := one (join at31408p0 at31408p1 at31408p2 at31408p3)
theorem at31409 : job kept 31409 = true := by decide +kernel
theorem tested31409 : Done 31409 31410 := one at31409
theorem at31410 : job kept 31410 = true := by decide +kernel
theorem tested31410 : Done 31410 31411 := one at31410
theorem at31411 : job kept 31411 = true := by decide +kernel
theorem tested31411 : Done 31411 31412 := one at31411
theorem at31412 : batch kept 31412 2 = true := by decide +kernel
theorem tested31412 : Done 31412 31414 := lane at31412
theorem at31414p0 : part 31414 0 = true := by decide +kernel
theorem at31414p1 : part 31414 1 = true := by decide +kernel
theorem at31414p2 : part 31414 2 = true := by decide +kernel
theorem at31414p3 : part 31414 3 = true := by decide +kernel
theorem tested31414 : Done 31414 31415 := one (join at31414p0 at31414p1 at31414p2 at31414p3)
theorem at31415 : job kept 31415 = true := by decide +kernel
theorem tested31415 : Done 31415 31416 := one at31415
theorem at31416p0 : part 31416 0 = true := by decide +kernel
theorem at31416p1 : part 31416 1 = true := by decide +kernel
theorem at31416p2 : part 31416 2 = true := by decide +kernel
theorem at31416p3 : part 31416 3 = true := by decide +kernel
theorem tested31416 : Done 31416 31417 := one (join at31416p0 at31416p1 at31416p2 at31416p3)
theorem at31417p0 : part 31417 0 = true := by decide +kernel
theorem at31417p1 : part 31417 1 = true := by decide +kernel
theorem at31417p2 : part 31417 2 = true := by decide +kernel
theorem at31417p3 : part 31417 3 = true := by decide +kernel
theorem tested31417 : Done 31417 31418 := one (join at31417p0 at31417p1 at31417p2 at31417p3)
theorem at31418 : batch kept 31418 2 = true := by decide +kernel
theorem tested31418 : Done 31418 31420 := lane at31418
theorem at31420p0 : part 31420 0 = true := by decide +kernel
theorem at31420p1 : part 31420 1 = true := by decide +kernel
theorem at31420p2 : part 31420 2 = true := by decide +kernel
theorem at31420p3 : part 31420 3 = true := by decide +kernel
theorem tested31420 : Done 31420 31421 := one (join at31420p0 at31420p1 at31420p2 at31420p3)
theorem at31421 : job kept 31421 = true := by decide +kernel
theorem tested31421 : Done 31421 31422 := one at31421
theorem at31422 : job kept 31422 = true := by decide +kernel
theorem tested31422 : Done 31422 31423 := one at31422
theorem at31423 : job kept 31423 = true := by decide +kernel
theorem tested31423 : Done 31423 31424 := one at31423
theorem at31424 : job kept 31424 = true := by decide +kernel
theorem tested31424 : Done 31424 31425 := one at31424
theorem at31425p0 : part 31425 0 = true := by decide +kernel
theorem at31425p1 : part 31425 1 = true := by decide +kernel
theorem at31425p2 : part 31425 2 = true := by decide +kernel
theorem at31425p3 : part 31425 3 = true := by decide +kernel
theorem tested31425 : Done 31425 31426 := one (join at31425p0 at31425p1 at31425p2 at31425p3)
theorem at31426p0 : part 31426 0 = true := by decide +kernel
theorem at31426p1 : part 31426 1 = true := by decide +kernel
theorem at31426p2 : part 31426 2 = true := by decide +kernel
theorem at31426p3 : part 31426 3 = true := by decide +kernel
theorem tested31426 : Done 31426 31427 := one (join at31426p0 at31426p1 at31426p2 at31426p3)
theorem at31427 : job kept 31427 = true := by decide +kernel
theorem tested31427 : Done 31427 31428 := one at31427
theorem at31428 : job kept 31428 = true := by decide +kernel
theorem tested31428 : Done 31428 31429 := one at31428
theorem at31429 : job kept 31429 = true := by decide +kernel
theorem tested31429 : Done 31429 31430 := one at31429
theorem at31430 : job kept 31430 = true := by decide +kernel
theorem tested31430 : Done 31430 31431 := one at31430
theorem at31431 : job kept 31431 = true := by decide +kernel
theorem tested31431 : Done 31431 31432 := one at31431
theorem at31432p0 : part 31432 0 = true := by decide +kernel
theorem at31432p1 : part 31432 1 = true := by decide +kernel
theorem at31432p2 : part 31432 2 = true := by decide +kernel
theorem at31432p3 : part 31432 3 = true := by decide +kernel
theorem tested31432 : Done 31432 31433 := one (join at31432p0 at31432p1 at31432p2 at31432p3)
theorem at31433 : job kept 31433 = true := by decide +kernel
theorem tested31433 : Done 31433 31434 := one at31433
theorem at31434 : job kept 31434 = true := by decide +kernel
theorem tested31434 : Done 31434 31435 := one at31434
theorem at31435 : job kept 31435 = true := by decide +kernel
theorem tested31435 : Done 31435 31436 := one at31435
theorem at31436 : job kept 31436 = true := by decide +kernel
theorem tested31436 : Done 31436 31437 := one at31436
theorem at31437 : job kept 31437 = true := by decide +kernel
theorem tested31437 : Done 31437 31438 := one at31437
theorem at31438 : job kept 31438 = true := by decide +kernel
theorem tested31438 : Done 31438 31439 := one at31438
theorem at31439 : job kept 31439 = true := by decide +kernel
theorem tested31439 : Done 31439 31440 := one at31439
theorem at31440 : job kept 31440 = true := by decide +kernel
theorem tested31440 : Done 31440 31441 := one at31440
theorem at31441p0 : part 31441 0 = true := by decide +kernel
theorem at31441p1 : part 31441 1 = true := by decide +kernel
theorem at31441p2 : part 31441 2 = true := by decide +kernel
theorem at31441p3 : part 31441 3 = true := by decide +kernel
theorem tested31441 : Done 31441 31442 := one (join at31441p0 at31441p1 at31441p2 at31441p3)
theorem at31442 : batch kept 31442 2 = true := by decide +kernel
theorem tested31442 : Done 31442 31444 := lane at31442
theorem at31444p0 : part 31444 0 = true := by decide +kernel
theorem at31444p1 : part 31444 1 = true := by decide +kernel
theorem at31444p2 : part 31444 2 = true := by decide +kernel
theorem at31444p3 : part 31444 3 = true := by decide +kernel
theorem tested31444 : Done 31444 31445 := one (join at31444p0 at31444p1 at31444p2 at31444p3)
theorem at31445 : job kept 31445 = true := by decide +kernel
theorem tested31445 : Done 31445 31446 := one at31445
theorem at31446 : job kept 31446 = true := by decide +kernel
theorem tested31446 : Done 31446 31447 := one at31446
theorem at31447 : batch kept 31447 2 = true := by decide +kernel
theorem tested31447 : Done 31447 31449 := lane at31447
theorem at31449p0 : part 31449 0 = true := by decide +kernel
theorem at31449p1 : part 31449 1 = true := by decide +kernel
theorem at31449p2 : part 31449 2 = true := by decide +kernel
theorem at31449p3 : part 31449 3 = true := by decide +kernel
theorem tested31449 : Done 31449 31450 := one (join at31449p0 at31449p1 at31449p2 at31449p3)
theorem at31450p0 : part 31450 0 = true := by decide +kernel
theorem at31450p1 : part 31450 1 = true := by decide +kernel
theorem at31450p2 : part 31450 2 = true := by decide +kernel
theorem at31450p3 : part 31450 3 = true := by decide +kernel
theorem tested31450 : Done 31450 31451 := one (join at31450p0 at31450p1 at31450p2 at31450p3)
theorem at31451 : job kept 31451 = true := by decide +kernel
theorem tested31451 : Done 31451 31452 := one at31451
theorem at31452 : job kept 31452 = true := by decide +kernel
theorem tested31452 : Done 31452 31453 := one at31452
theorem at31453 : job kept 31453 = true := by decide +kernel
theorem tested31453 : Done 31453 31454 := one at31453
theorem at31454 : batch kept 31454 2 = true := by decide +kernel
theorem tested31454 : Done 31454 31456 := lane at31454
theorem at31456p0 : part 31456 0 = true := by decide +kernel
theorem at31456p1 : part 31456 1 = true := by decide +kernel
theorem at31456p2 : part 31456 2 = true := by decide +kernel
theorem at31456p3 : part 31456 3 = true := by decide +kernel
theorem tested31456 : Done 31456 31457 := one (join at31456p0 at31456p1 at31456p2 at31456p3)
theorem at31457 : job kept 31457 = true := by decide +kernel
theorem tested31457 : Done 31457 31458 := one at31457
theorem at31458 : job kept 31458 = true := by decide +kernel
theorem tested31458 : Done 31458 31459 := one at31458
theorem at31459 : job kept 31459 = true := by decide +kernel
theorem tested31459 : Done 31459 31460 := one at31459
theorem at31460 : job kept 31460 = true := by decide +kernel
theorem tested31460 : Done 31460 31461 := one at31460
theorem at31461 : job kept 31461 = true := by decide +kernel
theorem tested31461 : Done 31461 31462 := one at31461
theorem at31462 : job kept 31462 = true := by decide +kernel
theorem tested31462 : Done 31462 31463 := one at31462
theorem at31463 : job kept 31463 = true := by decide +kernel
theorem tested31463 : Done 31463 31464 := one at31463
theorem at31464p0 : part 31464 0 = true := by decide +kernel
theorem at31464p1 : part 31464 1 = true := by decide +kernel
theorem at31464p2 : part 31464 2 = true := by decide +kernel
theorem at31464p3 : part 31464 3 = true := by decide +kernel
theorem tested31464 : Done 31464 31465 := one (join at31464p0 at31464p1 at31464p2 at31464p3)
theorem at31465p0 : part 31465 0 = true := by decide +kernel
theorem at31465p1 : part 31465 1 = true := by decide +kernel
theorem at31465p2 : part 31465 2 = true := by decide +kernel
theorem at31465p3 : part 31465 3 = true := by decide +kernel
theorem tested31465 : Done 31465 31466 := one (join at31465p0 at31465p1 at31465p2 at31465p3)
theorem at31466 : job kept 31466 = true := by decide +kernel
theorem tested31466 : Done 31466 31467 := one at31466
theorem at31467 : job kept 31467 = true := by decide +kernel
theorem tested31467 : Done 31467 31468 := one at31467
theorem at31468 : job kept 31468 = true := by decide +kernel
theorem tested31468 : Done 31468 31469 := one at31468
theorem at31469 : job kept 31469 = true := by decide +kernel
theorem tested31469 : Done 31469 31470 := one at31469
theorem at31470 : job kept 31470 = true := by decide +kernel
theorem tested31470 : Done 31470 31471 := one at31470
theorem at31471 : job kept 31471 = true := by decide +kernel
theorem tested31471 : Done 31471 31472 := one at31471
theorem at31472 : job kept 31472 = true := by decide +kernel
theorem tested31472 : Done 31472 31473 := one at31472
theorem at31473 : job kept 31473 = true := by decide +kernel
theorem tested31473 : Done 31473 31474 := one at31473
theorem at31474p0 : part 31474 0 = true := by decide +kernel
theorem at31474p1 : part 31474 1 = true := by decide +kernel
theorem at31474p2 : part 31474 2 = true := by decide +kernel
theorem at31474p3 : part 31474 3 = true := by decide +kernel
theorem tested31474 : Done 31474 31475 := one (join at31474p0 at31474p1 at31474p2 at31474p3)
theorem at31475 : job kept 31475 = true := by decide +kernel
theorem tested31475 : Done 31475 31476 := one at31475
theorem at31476 : job kept 31476 = true := by decide +kernel
theorem tested31476 : Done 31476 31477 := one at31476
theorem at31477 : batch kept 31477 2 = true := by decide +kernel
theorem tested31477 : Done 31477 31479 := lane at31477
theorem at31479 : job kept 31479 = true := by decide +kernel
theorem tested31479 : Done 31479 31480 := one at31479
theorem at31480p0 : part 31480 0 = true := by decide +kernel
theorem at31480p1 : part 31480 1 = true := by decide +kernel
theorem at31480p2 : part 31480 2 = true := by decide +kernel
theorem at31480p3 : part 31480 3 = true := by decide +kernel
theorem tested31480 : Done 31480 31481 := one (join at31480p0 at31480p1 at31480p2 at31480p3)
theorem at31481 : job kept 31481 = true := by decide +kernel
theorem tested31481 : Done 31481 31482 := one at31481
theorem at31482 : job kept 31482 = true := by decide +kernel
theorem tested31482 : Done 31482 31483 := one at31482
theorem at31483 : job kept 31483 = true := by decide +kernel
theorem tested31483 : Done 31483 31484 := one at31483
theorem at31484 : job kept 31484 = true := by decide +kernel
theorem tested31484 : Done 31484 31485 := one at31484
theorem at31485 : job kept 31485 = true := by decide +kernel
theorem tested31485 : Done 31485 31486 := one at31485
theorem at31486p0 : part 31486 0 = true := by decide +kernel
theorem at31486p1 : part 31486 1 = true := by decide +kernel
theorem at31486p2 : part 31486 2 = true := by decide +kernel
theorem at31486p3 : part 31486 3 = true := by decide +kernel
theorem tested31486 : Done 31486 31487 := one (join at31486p0 at31486p1 at31486p2 at31486p3)
theorem at31487 : job kept 31487 = true := by decide +kernel
theorem tested31487 : Done 31487 31488 := one at31487
theorem at31488 : job kept 31488 = true := by decide +kernel
theorem tested31488 : Done 31488 31489 := one at31488
theorem at31489p0 : part 31489 0 = true := by decide +kernel
theorem at31489p1 : part 31489 1 = true := by decide +kernel
theorem at31489p2 : part 31489 2 = true := by decide +kernel
theorem at31489p3 : part 31489 3 = true := by decide +kernel
theorem tested31489 : Done 31489 31490 := one (join at31489p0 at31489p1 at31489p2 at31489p3)
theorem at31490 : batch kept 31490 2 = true := by decide +kernel
theorem tested31490 : Done 31490 31492 := lane at31490
theorem at31492p0 : part 31492 0 = true := by decide +kernel
theorem at31492p1 : part 31492 1 = true := by decide +kernel
theorem at31492p2 : part 31492 2 = true := by decide +kernel
theorem at31492p3 : part 31492 3 = true := by decide +kernel
theorem tested31492 : Done 31492 31493 := one (join at31492p0 at31492p1 at31492p2 at31492p3)
theorem at31493 : job kept 31493 = true := by decide +kernel
theorem tested31493 : Done 31493 31494 := one at31493
theorem at31494 : job kept 31494 = true := by decide +kernel
theorem tested31494 : Done 31494 31495 := one at31494
theorem at31495 : job kept 31495 = true := by decide +kernel
theorem tested31495 : Done 31495 31496 := one at31495
theorem at31496 : job kept 31496 = true := by decide +kernel
theorem tested31496 : Done 31496 31497 := one at31496
theorem at31497 : job kept 31497 = true := by decide +kernel
theorem tested31497 : Done 31497 31498 := one at31497
theorem at31498 : job kept 31498 = true := by decide +kernel
theorem tested31498 : Done 31498 31499 := one at31498
theorem at31499 : job kept 31499 = true := by decide +kernel
theorem tested31499 : Done 31499 31500 := one at31499
theorem at31500 : job kept 31500 = true := by decide +kernel
theorem tested31500 : Done 31500 31501 := one at31500
theorem at31501 : job kept 31501 = true := by decide +kernel
theorem tested31501 : Done 31501 31502 := one at31501
theorem at31502 : batch kept 31502 2 = true := by decide +kernel
theorem tested31502 : Done 31502 31504 := lane at31502
theorem at31504p0 : part 31504 0 = true := by decide +kernel
theorem at31504p1 : part 31504 1 = true := by decide +kernel
theorem at31504p2 : part 31504 2 = true := by decide +kernel
theorem at31504p3 : part 31504 3 = true := by decide +kernel
theorem tested31504 : Done 31504 31505 := one (join at31504p0 at31504p1 at31504p2 at31504p3)
theorem at31505 : job kept 31505 = true := by decide +kernel
theorem tested31505 : Done 31505 31506 := one at31505
theorem at31506p0 : part 31506 0 = true := by decide +kernel
theorem at31506p1 : part 31506 1 = true := by decide +kernel
theorem at31506p2 : part 31506 2 = true := by decide +kernel
theorem at31506p3 : part 31506 3 = true := by decide +kernel
theorem tested31506 : Done 31506 31507 := one (join at31506p0 at31506p1 at31506p2 at31506p3)
theorem at31507 : job kept 31507 = true := by decide +kernel
theorem tested31507 : Done 31507 31508 := one at31507
theorem at31508 : job kept 31508 = true := by decide +kernel
theorem tested31508 : Done 31508 31509 := one at31508
theorem at31509 : job kept 31509 = true := by decide +kernel
theorem tested31509 : Done 31509 31510 := one at31509
theorem at31510 : job kept 31510 = true := by decide +kernel
theorem tested31510 : Done 31510 31511 := one at31510
theorem at31511 : job kept 31511 = true := by decide +kernel
theorem tested31511 : Done 31511 31512 := one at31511
theorem at31512 : job kept 31512 = true := by decide +kernel
theorem tested31512 : Done 31512 31513 := one at31512
theorem at31513p0 : part 31513 0 = true := by decide +kernel
theorem at31513p1 : part 31513 1 = true := by decide +kernel
theorem at31513p2 : part 31513 2 = true := by decide +kernel
theorem at31513p3 : part 31513 3 = true := by decide +kernel
theorem tested31513 : Done 31513 31514 := one (join at31513p0 at31513p1 at31513p2 at31513p3)
theorem at31514 : job kept 31514 = true := by decide +kernel
theorem tested31514 : Done 31514 31515 := one at31514
theorem at31515 : job kept 31515 = true := by decide +kernel
theorem tested31515 : Done 31515 31516 := one at31515
theorem at31516p0 : part 31516 0 = true := by decide +kernel
theorem at31516p1 : part 31516 1 = true := by decide +kernel
theorem at31516p2 : part 31516 2 = true := by decide +kernel
theorem at31516p3 : part 31516 3 = true := by decide +kernel
theorem tested31516 : Done 31516 31517 := one (join at31516p0 at31516p1 at31516p2 at31516p3)
theorem at31517 : batch kept 31517 2 = true := by decide +kernel
theorem tested31517 : Done 31517 31519 := lane at31517
theorem at31519 : job kept 31519 = true := by decide +kernel
theorem tested31519 : Done 31519 31520 := one at31519
theorem at31520 : job kept 31520 = true := by decide +kernel
theorem tested31520 : Done 31520 31521 := one at31520
theorem at31521p0 : part 31521 0 = true := by decide +kernel
theorem at31521p1 : part 31521 1 = true := by decide +kernel
theorem at31521p2 : part 31521 2 = true := by decide +kernel
theorem at31521p3 : part 31521 3 = true := by decide +kernel
theorem tested31521 : Done 31521 31522 := one (join at31521p0 at31521p1 at31521p2 at31521p3)

theorem page31341 : Done 31341 31522 :=
  (pair (pair (pair (pair (pair (pair (pair tested31341 tested31342) (pair tested31343 (pair tested31344 tested31345))) (pair (pair tested31346 tested31348) (pair tested31349 (pair tested31350 tested31351)))) (pair (pair (pair tested31352 tested31353) (pair tested31354 (pair tested31355 tested31356))) (pair (pair tested31357 tested31359) (pair tested31360 (pair tested31361 tested31362))))) (pair (pair (pair (pair tested31363 tested31364) (pair tested31365 (pair tested31366 tested31367))) (pair (pair tested31368 tested31369) (pair tested31370 (pair tested31371 tested31372)))) (pair (pair (pair tested31373 tested31374) (pair tested31375 (pair tested31376 tested31377))) (pair (pair tested31378 (pair tested31379 tested31380)) (pair tested31381 (pair tested31382 tested31384)))))) (pair (pair (pair (pair (pair tested31385 tested31386) (pair tested31387 (pair tested31388 tested31389))) (pair (pair tested31390 tested31391) (pair tested31392 (pair tested31393 tested31394)))) (pair (pair (pair tested31395 tested31396) (pair tested31397 (pair tested31399 tested31400))) (pair (pair tested31401 (pair tested31402 tested31403)) (pair tested31404 (pair tested31405 tested31406))))) (pair (pair (pair (pair tested31408 tested31409) (pair tested31410 (pair tested31411 tested31412))) (pair (pair tested31414 tested31415) (pair tested31416 (pair tested31417 tested31418)))) (pair (pair (pair tested31420 tested31421) (pair tested31422 (pair tested31423 tested31424))) (pair (pair tested31425 (pair tested31426 tested31427)) (pair tested31428 (pair tested31429 tested31430))))))) (pair (pair (pair (pair (pair (pair tested31431 tested31432) (pair tested31433 (pair tested31434 tested31435))) (pair (pair tested31436 tested31437) (pair tested31438 (pair tested31439 tested31440)))) (pair (pair (pair tested31441 tested31442) (pair tested31444 (pair tested31445 tested31446))) (pair (pair tested31447 (pair tested31449 tested31450)) (pair tested31451 (pair tested31452 tested31453))))) (pair (pair (pair (pair tested31454 tested31456) (pair tested31457 (pair tested31458 tested31459))) (pair (pair tested31460 tested31461) (pair tested31462 (pair tested31463 tested31464)))) (pair (pair (pair tested31465 tested31466) (pair tested31467 (pair tested31468 tested31469))) (pair (pair tested31470 (pair tested31471 tested31472)) (pair tested31473 (pair tested31474 tested31475)))))) (pair (pair (pair (pair (pair tested31476 tested31477) (pair tested31479 (pair tested31480 tested31481))) (pair (pair tested31482 tested31483) (pair tested31484 (pair tested31485 tested31486)))) (pair (pair (pair tested31487 tested31488) (pair tested31489 (pair tested31490 tested31492))) (pair (pair tested31493 (pair tested31494 tested31495)) (pair tested31496 (pair tested31497 tested31498))))) (pair (pair (pair (pair tested31499 tested31500) (pair tested31501 (pair tested31502 tested31504))) (pair (pair tested31505 tested31506) (pair tested31507 (pair tested31508 tested31509)))) (pair (pair (pair tested31510 tested31511) (pair tested31512 (pair tested31513 tested31514))) (pair (pair tested31515 (pair tested31516 tested31517)) (pair tested31519 (pair tested31520 tested31521))))))))

end A366724.Junco
#print axioms A366724.Junco.page31341
