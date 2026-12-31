import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at2277 : batch kept 2277 3 = true := by decide +kernel
theorem tested2277 : Done 2277 2280 := lane at2277
theorem at2280 : job kept 2280 = true := by decide +kernel
theorem tested2280 : Done 2280 2281 := one at2280
theorem at2281p0 : part 2281 0 = true := by decide +kernel
theorem at2281p1 : part 2281 1 = true := by decide +kernel
theorem at2281p2 : part 2281 2 = true := by decide +kernel
theorem at2281p3 : part 2281 3 = true := by decide +kernel
theorem tested2281 : Done 2281 2282 := one (join at2281p0 at2281p1 at2281p2 at2281p3)
theorem at2282 : batch kept 2282 2 = true := by decide +kernel
theorem tested2282 : Done 2282 2284 := lane at2282
theorem at2284p0 : part 2284 0 = true := by decide +kernel
theorem at2284p1 : part 2284 1 = true := by decide +kernel
theorem at2284p2 : part 2284 2 = true := by decide +kernel
theorem at2284p3 : part 2284 3 = true := by decide +kernel
theorem tested2284 : Done 2284 2285 := one (join at2284p0 at2284p1 at2284p2 at2284p3)
theorem at2285 : batch kept 2285 3 = true := by decide +kernel
theorem tested2285 : Done 2285 2288 := lane at2285
theorem at2288 : job kept 2288 = true := by decide +kernel
theorem tested2288 : Done 2288 2289 := one at2288
theorem at2289 : job kept 2289 = true := by decide +kernel
theorem tested2289 : Done 2289 2290 := one at2289
theorem at2290 : job kept 2290 = true := by decide +kernel
theorem tested2290 : Done 2290 2291 := one at2290
theorem at2291 : batch kept 2291 2 = true := by decide +kernel
theorem tested2291 : Done 2291 2293 := lane at2291
theorem at2293 : batch kept 2293 3 = true := by decide +kernel
theorem tested2293 : Done 2293 2296 := lane at2293
theorem at2296 : job kept 2296 = true := by decide +kernel
theorem tested2296 : Done 2296 2297 := one at2296
theorem at2297 : batch kept 2297 2 = true := by decide +kernel
theorem tested2297 : Done 2297 2299 := lane at2297
theorem at2299 : batch kept 2299 2 = true := by decide +kernel
theorem tested2299 : Done 2299 2301 := lane at2299
theorem at2301 : job kept 2301 = true := by decide +kernel
theorem tested2301 : Done 2301 2302 := one at2301
theorem at2302 : job kept 2302 = true := by decide +kernel
theorem tested2302 : Done 2302 2303 := one at2302
theorem at2303 : job kept 2303 = true := by decide +kernel
theorem tested2303 : Done 2303 2304 := one at2303
theorem at2304 : job kept 2304 = true := by decide +kernel
theorem tested2304 : Done 2304 2305 := one at2304
theorem at2305p0 : part 2305 0 = true := by decide +kernel
theorem at2305p1 : part 2305 1 = true := by decide +kernel
theorem at2305p2 : part 2305 2 = true := by decide +kernel
theorem at2305p3 : part 2305 3 = true := by decide +kernel
theorem tested2305 : Done 2305 2306 := one (join at2305p0 at2305p1 at2305p2 at2305p3)
theorem at2306 : batch kept 2306 2 = true := by decide +kernel
theorem tested2306 : Done 2306 2308 := lane at2306
theorem at2308 : job kept 2308 = true := by decide +kernel
theorem tested2308 : Done 2308 2309 := one at2308
theorem at2309 : batch kept 2309 2 = true := by decide +kernel
theorem tested2309 : Done 2309 2311 := lane at2309
theorem at2311 : job kept 2311 = true := by decide +kernel
theorem tested2311 : Done 2311 2312 := one at2311
theorem at2312 : batch kept 2312 2 = true := by decide +kernel
theorem tested2312 : Done 2312 2314 := lane at2312
theorem at2314 : job kept 2314 = true := by decide +kernel
theorem tested2314 : Done 2314 2315 := one at2314
theorem at2315 : job kept 2315 = true := by decide +kernel
theorem tested2315 : Done 2315 2316 := one at2315
theorem at2316 : job kept 2316 = true := by decide +kernel
theorem tested2316 : Done 2316 2317 := one at2316
theorem at2317 : batch kept 2317 2 = true := by decide +kernel
theorem tested2317 : Done 2317 2319 := lane at2317
theorem at2319 : job kept 2319 = true := by decide +kernel
theorem tested2319 : Done 2319 2320 := one at2319
theorem at2320 : job kept 2320 = true := by decide +kernel
theorem tested2320 : Done 2320 2321 := one at2320
theorem at2321 : batch kept 2321 2 = true := by decide +kernel
theorem tested2321 : Done 2321 2323 := lane at2321
theorem at2323 : batch kept 2323 2 = true := by decide +kernel
theorem tested2323 : Done 2323 2325 := lane at2323
theorem at2325 : job kept 2325 = true := by decide +kernel
theorem tested2325 : Done 2325 2326 := one at2325
theorem at2326 : job kept 2326 = true := by decide +kernel
theorem tested2326 : Done 2326 2327 := one at2326
theorem at2327 : batch kept 2327 2 = true := by decide +kernel
theorem tested2327 : Done 2327 2329 := lane at2327
theorem at2329p0 : part 2329 0 = true := by decide +kernel
theorem at2329p1 : part 2329 1 = true := by decide +kernel
theorem at2329p2 : part 2329 2 = true := by decide +kernel
theorem at2329p3 : part 2329 3 = true := by decide +kernel
theorem tested2329 : Done 2329 2330 := one (join at2329p0 at2329p1 at2329p2 at2329p3)
theorem at2330 : batch kept 2330 2 = true := by decide +kernel
theorem tested2330 : Done 2330 2332 := lane at2330
theorem at2332 : job kept 2332 = true := by decide +kernel
theorem tested2332 : Done 2332 2333 := one at2332
theorem at2333 : batch kept 2333 2 = true := by decide +kernel
theorem tested2333 : Done 2333 2335 := lane at2333
theorem at2335 : batch kept 2335 2 = true := by decide +kernel
theorem tested2335 : Done 2335 2337 := lane at2335
theorem at2337 : job kept 2337 = true := by decide +kernel
theorem tested2337 : Done 2337 2338 := one at2337
theorem at2338 : batch kept 2338 2 = true := by decide +kernel
theorem tested2338 : Done 2338 2340 := lane at2338
theorem at2340 : job kept 2340 = true := by decide +kernel
theorem tested2340 : Done 2340 2341 := one at2340
theorem at2341 : batch kept 2341 3 = true := by decide +kernel
theorem tested2341 : Done 2341 2344 := lane at2341
theorem at2344p0 : part 2344 0 = true := by decide +kernel
theorem at2344p1 : part 2344 1 = true := by decide +kernel
theorem at2344p2 : part 2344 2 = true := by decide +kernel
theorem at2344p3 : part 2344 3 = true := by decide +kernel
theorem tested2344 : Done 2344 2345 := one (join at2344p0 at2344p1 at2344p2 at2344p3)
theorem at2345 : job kept 2345 = true := by decide +kernel
theorem tested2345 : Done 2345 2346 := one at2345
theorem at2346 : job kept 2346 = true := by decide +kernel
theorem tested2346 : Done 2346 2347 := one at2346
theorem at2347 : batch kept 2347 3 = true := by decide +kernel
theorem tested2347 : Done 2347 2350 := lane at2347
theorem at2350 : job kept 2350 = true := by decide +kernel
theorem tested2350 : Done 2350 2351 := one at2350
theorem at2351 : batch kept 2351 2 = true := by decide +kernel
theorem tested2351 : Done 2351 2353 := lane at2351
theorem at2353p0 : part 2353 0 = true := by decide +kernel
theorem at2353p1 : part 2353 1 = true := by decide +kernel
theorem at2353p2 : part 2353 2 = true := by decide +kernel
theorem at2353p3 : part 2353 3 = true := by decide +kernel
theorem tested2353 : Done 2353 2354 := one (join at2353p0 at2353p1 at2353p2 at2353p3)
theorem at2354 : batch kept 2354 2 = true := by decide +kernel
theorem tested2354 : Done 2354 2356 := lane at2354
theorem at2356p0 : part 2356 0 = true := by decide +kernel
theorem at2356p1 : part 2356 1 = true := by decide +kernel
theorem at2356p2 : part 2356 2 = true := by decide +kernel
theorem at2356p3 : part 2356 3 = true := by decide +kernel
theorem tested2356 : Done 2356 2357 := one (join at2356p0 at2356p1 at2356p2 at2356p3)
theorem at2357 : batch kept 2357 2 = true := by decide +kernel
theorem tested2357 : Done 2357 2359 := lane at2357
theorem at2359 : batch kept 2359 2 = true := by decide +kernel
theorem tested2359 : Done 2359 2361 := lane at2359
theorem at2361p0 : part 2361 0 = true := by decide +kernel
theorem at2361p1 : part 2361 1 = true := by decide +kernel
theorem at2361p2 : part 2361 2 = true := by decide +kernel
theorem at2361p3 : part 2361 3 = true := by decide +kernel
theorem tested2361 : Done 2361 2362 := one (join at2361p0 at2361p1 at2361p2 at2361p3)
theorem at2362 : batch kept 2362 2 = true := by decide +kernel
theorem tested2362 : Done 2362 2364 := lane at2362
theorem at2364 : job kept 2364 = true := by decide +kernel
theorem tested2364 : Done 2364 2365 := one at2364
theorem at2365 : batch kept 2365 2 = true := by decide +kernel
theorem tested2365 : Done 2365 2367 := lane at2365
theorem at2367 : job kept 2367 = true := by decide +kernel
theorem tested2367 : Done 2367 2368 := one at2367
theorem at2368 : job kept 2368 = true := by decide +kernel
theorem tested2368 : Done 2368 2369 := one at2368
theorem at2369 : batch kept 2369 2 = true := by decide +kernel
theorem tested2369 : Done 2369 2371 := lane at2369
theorem at2371 : batch kept 2371 2 = true := by decide +kernel
theorem tested2371 : Done 2371 2373 := lane at2371
theorem at2373 : job kept 2373 = true := by decide +kernel
theorem tested2373 : Done 2373 2374 := one at2373
theorem at2374 : job kept 2374 = true := by decide +kernel
theorem tested2374 : Done 2374 2375 := one at2374
theorem at2375 : job kept 2375 = true := by decide +kernel
theorem tested2375 : Done 2375 2376 := one at2375
theorem at2376 : job kept 2376 = true := by decide +kernel
theorem tested2376 : Done 2376 2377 := one at2376
theorem at2377 : job kept 2377 = true := by decide +kernel
theorem tested2377 : Done 2377 2378 := one at2377
theorem at2378 : batch kept 2378 2 = true := by decide +kernel
theorem tested2378 : Done 2378 2380 := lane at2378
theorem at2380 : job kept 2380 = true := by decide +kernel
theorem tested2380 : Done 2380 2381 := one at2380
theorem at2381 : batch kept 2381 2 = true := by decide +kernel
theorem tested2381 : Done 2381 2383 := lane at2381
theorem at2383 : batch kept 2383 2 = true := by decide +kernel
theorem tested2383 : Done 2383 2385 := lane at2383
theorem at2385 : job kept 2385 = true := by decide +kernel
theorem tested2385 : Done 2385 2386 := one at2385
theorem at2386 : job kept 2386 = true := by decide +kernel
theorem tested2386 : Done 2386 2387 := one at2386
theorem at2387 : batch kept 2387 2 = true := by decide +kernel
theorem tested2387 : Done 2387 2389 := lane at2387
theorem at2389 : job kept 2389 = true := by decide +kernel
theorem tested2389 : Done 2389 2390 := one at2389
theorem at2390 : batch kept 2390 2 = true := by decide +kernel
theorem tested2390 : Done 2390 2392 := lane at2390
theorem at2392 : job kept 2392 = true := by decide +kernel
theorem tested2392 : Done 2392 2393 := one at2392
theorem at2393 : batch kept 2393 2 = true := by decide +kernel
theorem tested2393 : Done 2393 2395 := lane at2393
theorem at2395 : job kept 2395 = true := by decide +kernel
theorem tested2395 : Done 2395 2396 := one at2395
theorem at2396 : batch kept 2396 2 = true := by decide +kernel
theorem tested2396 : Done 2396 2398 := lane at2396
theorem at2398 : batch kept 2398 2 = true := by decide +kernel
theorem tested2398 : Done 2398 2400 := lane at2398
theorem at2400 : job kept 2400 = true := by decide +kernel
theorem tested2400 : Done 2400 2401 := one at2400
theorem at2401p0 : part 2401 0 = true := by decide +kernel
theorem at2401p1 : part 2401 1 = true := by decide +kernel
theorem at2401p2 : part 2401 2 = true := by decide +kernel
theorem at2401p3 : part 2401 3 = true := by decide +kernel
theorem tested2401 : Done 2401 2402 := one (join at2401p0 at2401p1 at2401p2 at2401p3)
theorem at2402 : batch kept 2402 2 = true := by decide +kernel
theorem tested2402 : Done 2402 2404 := lane at2402
theorem at2404p0 : part 2404 0 = true := by decide +kernel
theorem at2404p1 : part 2404 1 = true := by decide +kernel
theorem at2404p2 : part 2404 2 = true := by decide +kernel
theorem at2404p3 : part 2404 3 = true := by decide +kernel
theorem tested2404 : Done 2404 2405 := one (join at2404p0 at2404p1 at2404p2 at2404p3)
theorem at2405 : batch kept 2405 2 = true := by decide +kernel
theorem tested2405 : Done 2405 2407 := lane at2405
theorem at2407 : batch kept 2407 2 = true := by decide +kernel
theorem tested2407 : Done 2407 2409 := lane at2407
theorem at2409p0 : part 2409 0 = true := by decide +kernel
theorem at2409p1 : part 2409 1 = true := by decide +kernel
theorem at2409p2 : part 2409 2 = true := by decide +kernel
theorem at2409p3 : part 2409 3 = true := by decide +kernel
theorem tested2409 : Done 2409 2410 := one (join at2409p0 at2409p1 at2409p2 at2409p3)
theorem at2410 : job kept 2410 = true := by decide +kernel
theorem tested2410 : Done 2410 2411 := one at2410
theorem at2411 : batch kept 2411 3 = true := by decide +kernel
theorem tested2411 : Done 2411 2414 := lane at2411
theorem at2414 : batch kept 2414 2 = true := by decide +kernel
theorem tested2414 : Done 2414 2416 := lane at2414
theorem at2416p0 : part 2416 0 = true := by decide +kernel
theorem at2416p1 : part 2416 1 = true := by decide +kernel
theorem at2416p2 : part 2416 2 = true := by decide +kernel
theorem at2416p3 : part 2416 3 = true := by decide +kernel
theorem tested2416 : Done 2416 2417 := one (join at2416p0 at2416p1 at2416p2 at2416p3)
theorem at2417 : batch kept 2417 2 = true := by decide +kernel
theorem tested2417 : Done 2417 2419 := lane at2417
theorem at2419 : batch kept 2419 2 = true := by decide +kernel
theorem tested2419 : Done 2419 2421 := lane at2419
theorem at2421 : job kept 2421 = true := by decide +kernel
theorem tested2421 : Done 2421 2422 := one at2421
theorem at2422 : batch kept 2422 2 = true := by decide +kernel
theorem tested2422 : Done 2422 2424 := lane at2422
theorem at2424 : job kept 2424 = true := by decide +kernel
theorem tested2424 : Done 2424 2425 := one at2424
theorem at2425 : job kept 2425 = true := by decide +kernel
theorem tested2425 : Done 2425 2426 := one at2425
theorem at2426 : batch kept 2426 2 = true := by decide +kernel
theorem tested2426 : Done 2426 2428 := lane at2426
theorem at2428 : job kept 2428 = true := by decide +kernel
theorem tested2428 : Done 2428 2429 := one at2428
theorem at2429 : batch kept 2429 2 = true := by decide +kernel
theorem tested2429 : Done 2429 2431 := lane at2429
theorem at2431 : job kept 2431 = true := by decide +kernel
theorem tested2431 : Done 2431 2432 := one at2431
theorem at2432 : batch kept 2432 2 = true := by decide +kernel
theorem tested2432 : Done 2432 2434 := lane at2432
theorem at2434 : job kept 2434 = true := by decide +kernel
theorem tested2434 : Done 2434 2435 := one at2434
theorem at2435 : job kept 2435 = true := by decide +kernel
theorem tested2435 : Done 2435 2436 := one at2435
theorem at2436 : job kept 2436 = true := by decide +kernel
theorem tested2436 : Done 2436 2437 := one at2436
theorem at2437 : batch kept 2437 3 = true := by decide +kernel
theorem tested2437 : Done 2437 2440 := lane at2437
theorem at2440 : job kept 2440 = true := by decide +kernel
theorem tested2440 : Done 2440 2441 := one at2440
theorem at2441 : batch kept 2441 2 = true := by decide +kernel
theorem tested2441 : Done 2441 2443 := lane at2441
theorem at2443 : batch kept 2443 2 = true := by decide +kernel
theorem tested2443 : Done 2443 2445 := lane at2443
theorem at2445 : job kept 2445 = true := by decide +kernel
theorem tested2445 : Done 2445 2446 := one at2445
theorem at2446 : job kept 2446 = true := by decide +kernel
theorem tested2446 : Done 2446 2447 := one at2446
theorem at2447 : batch kept 2447 2 = true := by decide +kernel
theorem tested2447 : Done 2447 2449 := lane at2447
theorem at2449p0 : part 2449 0 = true := by decide +kernel
theorem at2449p1 : part 2449 1 = true := by decide +kernel
theorem at2449p2 : part 2449 2 = true := by decide +kernel
theorem at2449p3 : part 2449 3 = true := by decide +kernel
theorem tested2449 : Done 2449 2450 := one (join at2449p0 at2449p1 at2449p2 at2449p3)
theorem at2450 : batch kept 2450 2 = true := by decide +kernel
theorem tested2450 : Done 2450 2452 := lane at2450
theorem at2452 : job kept 2452 = true := by decide +kernel
theorem tested2452 : Done 2452 2453 := one at2452
theorem at2453 : batch kept 2453 2 = true := by decide +kernel
theorem tested2453 : Done 2453 2455 := lane at2453
theorem at2455 : batch kept 2455 2 = true := by decide +kernel
theorem tested2455 : Done 2455 2457 := lane at2455
theorem at2457 : job kept 2457 = true := by decide +kernel
theorem tested2457 : Done 2457 2458 := one at2457
theorem at2458 : job kept 2458 = true := by decide +kernel
theorem tested2458 : Done 2458 2459 := one at2458
theorem at2459 : batch kept 2459 2 = true := by decide +kernel
theorem tested2459 : Done 2459 2461 := lane at2459
theorem at2461 : batch kept 2461 2 = true := by decide +kernel
theorem tested2461 : Done 2461 2463 := lane at2461
theorem at2463 : job kept 2463 = true := by decide +kernel
theorem tested2463 : Done 2463 2464 := one at2463
theorem at2464 : job kept 2464 = true := by decide +kernel
theorem tested2464 : Done 2464 2465 := one at2464
theorem at2465 : job kept 2465 = true := by decide +kernel
theorem tested2465 : Done 2465 2466 := one at2465
theorem at2466 : job kept 2466 = true := by decide +kernel
theorem tested2466 : Done 2466 2467 := one at2466
theorem at2467 : batch kept 2467 3 = true := by decide +kernel
theorem tested2467 : Done 2467 2470 := lane at2467
theorem at2470 : job kept 2470 = true := by decide +kernel
theorem tested2470 : Done 2470 2471 := one at2470
theorem at2471 : job kept 2471 = true := by decide +kernel
theorem tested2471 : Done 2471 2472 := one at2471
theorem at2472 : job kept 2472 = true := by decide +kernel
theorem tested2472 : Done 2472 2473 := one at2472
theorem at2473p0 : part 2473 0 = true := by decide +kernel
theorem at2473p1 : part 2473 1 = true := by decide +kernel
theorem at2473p2 : part 2473 2 = true := by decide +kernel
theorem at2473p3 : part 2473 3 = true := by decide +kernel
theorem tested2473 : Done 2473 2474 := one (join at2473p0 at2473p1 at2473p2 at2473p3)
theorem at2474 : batch kept 2474 2 = true := by decide +kernel
theorem tested2474 : Done 2474 2476 := lane at2474
theorem at2476 : job kept 2476 = true := by decide +kernel
theorem tested2476 : Done 2476 2477 := one at2476
theorem at2477 : batch kept 2477 2 = true := by decide +kernel
theorem tested2477 : Done 2477 2479 := lane at2477
theorem at2479 : job kept 2479 = true := by decide +kernel
theorem tested2479 : Done 2479 2480 := one at2479
theorem at2480 : job kept 2480 = true := by decide +kernel
theorem tested2480 : Done 2480 2481 := one at2480
theorem at2481 : job kept 2481 = true := by decide +kernel
theorem tested2481 : Done 2481 2482 := one at2481
theorem at2482 : batch kept 2482 2 = true := by decide +kernel
theorem tested2482 : Done 2482 2484 := lane at2482
theorem at2484 : job kept 2484 = true := by decide +kernel
theorem tested2484 : Done 2484 2485 := one at2484
theorem at2485 : batch kept 2485 2 = true := by decide +kernel
theorem tested2485 : Done 2485 2487 := lane at2485
theorem at2487 : job kept 2487 = true := by decide +kernel
theorem tested2487 : Done 2487 2488 := one at2487
theorem at2488 : job kept 2488 = true := by decide +kernel
theorem tested2488 : Done 2488 2489 := one at2488
theorem at2489 : job kept 2489 = true := by decide +kernel
theorem tested2489 : Done 2489 2490 := one at2489
theorem at2490 : job kept 2490 = true := by decide +kernel
theorem tested2490 : Done 2490 2491 := one at2490
theorem at2491 : job kept 2491 = true := by decide +kernel
theorem tested2491 : Done 2491 2492 := one at2491
theorem at2492 : batch kept 2492 2 = true := by decide +kernel
theorem tested2492 : Done 2492 2494 := lane at2492
theorem at2494 : job kept 2494 = true := by decide +kernel
theorem tested2494 : Done 2494 2495 := one at2494
theorem at2495 : batch kept 2495 2 = true := by decide +kernel
theorem tested2495 : Done 2495 2497 := lane at2495
theorem at2497 : job kept 2497 = true := by decide +kernel
theorem tested2497 : Done 2497 2498 := one at2497
theorem at2498 : batch kept 2498 2 = true := by decide +kernel
theorem tested2498 : Done 2498 2500 := lane at2498
theorem at2500p0 : part 2500 0 = true := by decide +kernel
theorem at2500p1 : part 2500 1 = true := by decide +kernel
theorem at2500p2 : part 2500 2 = true := by decide +kernel
theorem at2500p3 : part 2500 3 = true := by decide +kernel
theorem tested2500 : Done 2500 2501 := one (join at2500p0 at2500p1 at2500p2 at2500p3)
theorem at2501 : batch kept 2501 3 = true := by decide +kernel
theorem tested2501 : Done 2501 2504 := lane at2501
theorem at2504 : job kept 2504 = true := by decide +kernel
theorem tested2504 : Done 2504 2505 := one at2504
theorem at2505 : job kept 2505 = true := by decide +kernel
theorem tested2505 : Done 2505 2506 := one at2505
theorem at2506 : job kept 2506 = true := by decide +kernel
theorem tested2506 : Done 2506 2507 := one at2506
theorem at2507 : job kept 2507 = true := by decide +kernel
theorem tested2507 : Done 2507 2508 := one at2507
theorem at2508 : job kept 2508 = true := by decide +kernel
theorem tested2508 : Done 2508 2509 := one at2508
theorem at2509 : batch kept 2509 2 = true := by decide +kernel
theorem tested2509 : Done 2509 2511 := lane at2509
theorem at2511 : job kept 2511 = true := by decide +kernel
theorem tested2511 : Done 2511 2512 := one at2511
theorem at2512 : job kept 2512 = true := by decide +kernel
theorem tested2512 : Done 2512 2513 := one at2512
theorem at2513 : job kept 2513 = true := by decide +kernel
theorem tested2513 : Done 2513 2514 := one at2513
theorem at2514 : job kept 2514 = true := by decide +kernel
theorem tested2514 : Done 2514 2515 := one at2514
theorem at2515 : job kept 2515 = true := by decide +kernel
theorem tested2515 : Done 2515 2516 := one at2515
theorem at2516 : batch kept 2516 2 = true := by decide +kernel
theorem tested2516 : Done 2516 2518 := lane at2516
theorem at2518 : batch kept 2518 2 = true := by decide +kernel
theorem tested2518 : Done 2518 2520 := lane at2518
theorem at2520 : job kept 2520 = true := by decide +kernel
theorem tested2520 : Done 2520 2521 := one at2520
theorem at2521p0 : part 2521 0 = true := by decide +kernel
theorem at2521p1 : part 2521 1 = true := by decide +kernel
theorem at2521p2 : part 2521 2 = true := by decide +kernel
theorem at2521p3 : part 2521 3 = true := by decide +kernel
theorem tested2521 : Done 2521 2522 := one (join at2521p0 at2521p1 at2521p2 at2521p3)
theorem at2522 : batch kept 2522 2 = true := by decide +kernel
theorem tested2522 : Done 2522 2524 := lane at2522
theorem at2524 : job kept 2524 = true := by decide +kernel
theorem tested2524 : Done 2524 2525 := one at2524
theorem at2525 : job kept 2525 = true := by decide +kernel
theorem tested2525 : Done 2525 2526 := one at2525
theorem at2526 : job kept 2526 = true := by decide +kernel
theorem tested2526 : Done 2526 2527 := one at2526
theorem at2527 : batch kept 2527 2 = true := by decide +kernel
theorem tested2527 : Done 2527 2529 := lane at2527
theorem at2529p0 : part 2529 0 = true := by decide +kernel
theorem at2529p1 : part 2529 1 = true := by decide +kernel
theorem at2529p2 : part 2529 2 = true := by decide +kernel
theorem at2529p3 : part 2529 3 = true := by decide +kernel
theorem tested2529 : Done 2529 2530 := one (join at2529p0 at2529p1 at2529p2 at2529p3)
theorem at2530 : job kept 2530 = true := by decide +kernel
theorem tested2530 : Done 2530 2531 := one at2530
theorem at2531 : batch kept 2531 2 = true := by decide +kernel
theorem tested2531 : Done 2531 2533 := lane at2531
theorem at2533 : batch kept 2533 2 = true := by decide +kernel
theorem tested2533 : Done 2533 2535 := lane at2533
theorem at2535 : job kept 2535 = true := by decide +kernel
theorem tested2535 : Done 2535 2536 := one at2535
theorem at2536p0 : part 2536 0 = true := by decide +kernel
theorem at2536p1 : part 2536 1 = true := by decide +kernel
theorem at2536p2 : part 2536 2 = true := by decide +kernel
theorem at2536p3 : part 2536 3 = true := by decide +kernel
theorem tested2536 : Done 2536 2537 := one (join at2536p0 at2536p1 at2536p2 at2536p3)
theorem at2537 : batch kept 2537 2 = true := by decide +kernel
theorem tested2537 : Done 2537 2539 := lane at2537
theorem at2539 : job kept 2539 = true := by decide +kernel
theorem tested2539 : Done 2539 2540 := one at2539
theorem at2540 : batch kept 2540 2 = true := by decide +kernel
theorem tested2540 : Done 2540 2542 := lane at2540
theorem at2542 : job kept 2542 = true := by decide +kernel
theorem tested2542 : Done 2542 2543 := one at2542
theorem at2543 : job kept 2543 = true := by decide +kernel
theorem tested2543 : Done 2543 2544 := one at2543
theorem at2544 : job kept 2544 = true := by decide +kernel
theorem tested2544 : Done 2544 2545 := one at2544
theorem at2545 : job kept 2545 = true := by decide +kernel
theorem tested2545 : Done 2545 2546 := one at2545
theorem at2546 : batch kept 2546 2 = true := by decide +kernel
theorem tested2546 : Done 2546 2548 := lane at2546
theorem at2548 : job kept 2548 = true := by decide +kernel
theorem tested2548 : Done 2548 2549 := one at2548
theorem at2549 : batch kept 2549 2 = true := by decide +kernel
theorem tested2549 : Done 2549 2551 := lane at2549
theorem at2551 : batch kept 2551 2 = true := by decide +kernel
theorem tested2551 : Done 2551 2553 := lane at2551
theorem at2553 : job kept 2553 = true := by decide +kernel
theorem tested2553 : Done 2553 2554 := one at2553
theorem at2554 : job kept 2554 = true := by decide +kernel
theorem tested2554 : Done 2554 2555 := one at2554
theorem at2555 : job kept 2555 = true := by decide +kernel
theorem tested2555 : Done 2555 2556 := one at2555
theorem at2556 : job kept 2556 = true := by decide +kernel
theorem tested2556 : Done 2556 2557 := one at2556
theorem at2557 : batch kept 2557 3 = true := by decide +kernel
theorem tested2557 : Done 2557 2560 := lane at2557
theorem at2560 : job kept 2560 = true := by decide +kernel
theorem tested2560 : Done 2560 2561 := one at2560
theorem at2561 : job kept 2561 = true := by decide +kernel
theorem tested2561 : Done 2561 2562 := one at2561
theorem at2562 : batch kept 2562 2 = true := by decide +kernel
theorem tested2562 : Done 2562 2564 := lane at2562
theorem at2564 : batch kept 2564 2 = true := by decide +kernel
theorem tested2564 : Done 2564 2566 := lane at2564
theorem at2566 : job kept 2566 = true := by decide +kernel
theorem tested2566 : Done 2566 2567 := one at2566
theorem at2567 : batch kept 2567 2 = true := by decide +kernel
theorem tested2567 : Done 2567 2569 := lane at2567
theorem at2569p0 : part 2569 0 = true := by decide +kernel
theorem at2569p1 : part 2569 1 = true := by decide +kernel
theorem at2569p2 : part 2569 2 = true := by decide +kernel
theorem at2569p3 : part 2569 3 = true := by decide +kernel
theorem tested2569 : Done 2569 2570 := one (join at2569p0 at2569p1 at2569p2 at2569p3)
theorem at2570 : batch kept 2570 2 = true := by decide +kernel
theorem tested2570 : Done 2570 2572 := lane at2570
theorem at2572 : batch kept 2572 2 = true := by decide +kernel
theorem tested2572 : Done 2572 2574 := lane at2572
theorem at2574 : job kept 2574 = true := by decide +kernel
theorem tested2574 : Done 2574 2575 := one at2574
theorem at2575 : job kept 2575 = true := by decide +kernel
theorem tested2575 : Done 2575 2576 := one at2575
theorem at2576 : job kept 2576 = true := by decide +kernel
theorem tested2576 : Done 2576 2577 := one at2576
theorem at2577 : job kept 2577 = true := by decide +kernel
theorem tested2577 : Done 2577 2578 := one at2577
theorem at2578 : job kept 2578 = true := by decide +kernel
theorem tested2578 : Done 2578 2579 := one at2578
theorem at2579 : job kept 2579 = true := by decide +kernel
theorem tested2579 : Done 2579 2580 := one at2579
theorem at2580 : job kept 2580 = true := by decide +kernel
theorem tested2580 : Done 2580 2581 := one at2580
theorem at2581 : batch kept 2581 3 = true := by decide +kernel
theorem tested2581 : Done 2581 2584 := lane at2581
theorem at2584p0 : part 2584 0 = true := by decide +kernel
theorem at2584p1 : part 2584 1 = true := by decide +kernel
theorem at2584p2 : part 2584 2 = true := by decide +kernel
theorem at2584p3 : part 2584 3 = true := by decide +kernel
theorem tested2584 : Done 2584 2585 := one (join at2584p0 at2584p1 at2584p2 at2584p3)
theorem at2585 : job kept 2585 = true := by decide +kernel
theorem tested2585 : Done 2585 2586 := one at2585
theorem at2586 : batch kept 2586 2 = true := by decide +kernel
theorem tested2586 : Done 2586 2588 := lane at2586
theorem at2588 : batch kept 2588 2 = true := by decide +kernel
theorem tested2588 : Done 2588 2590 := lane at2588
theorem at2590 : job kept 2590 = true := by decide +kernel
theorem tested2590 : Done 2590 2591 := one at2590
theorem at2591 : batch kept 2591 2 = true := by decide +kernel
theorem tested2591 : Done 2591 2593 := lane at2591
theorem at2593 : job kept 2593 = true := by decide +kernel
theorem tested2593 : Done 2593 2594 := one at2593
theorem at2594 : batch kept 2594 2 = true := by decide +kernel
theorem tested2594 : Done 2594 2596 := lane at2594
theorem at2596p0 : part 2596 0 = true := by decide +kernel
theorem at2596p1 : part 2596 1 = true := by decide +kernel
theorem at2596p2 : part 2596 2 = true := by decide +kernel
theorem at2596p3 : part 2596 3 = true := by decide +kernel
theorem tested2596 : Done 2596 2597 := one (join at2596p0 at2596p1 at2596p2 at2596p3)
theorem at2597 : batch kept 2597 2 = true := by decide +kernel
theorem tested2597 : Done 2597 2599 := lane at2597
theorem at2599 : job kept 2599 = true := by decide +kernel
theorem tested2599 : Done 2599 2600 := one at2599
theorem at2600 : job kept 2600 = true := by decide +kernel
theorem tested2600 : Done 2600 2601 := one at2600
theorem at2601 : job kept 2601 = true := by decide +kernel
theorem tested2601 : Done 2601 2602 := one at2601
theorem at2602 : batch kept 2602 2 = true := by decide +kernel
theorem tested2602 : Done 2602 2604 := lane at2602
theorem at2604 : job kept 2604 = true := by decide +kernel
theorem tested2604 : Done 2604 2605 := one at2604
theorem at2605 : job kept 2605 = true := by decide +kernel
theorem tested2605 : Done 2605 2606 := one at2605
theorem at2606 : batch kept 2606 2 = true := by decide +kernel
theorem tested2606 : Done 2606 2608 := lane at2606
theorem at2608 : job kept 2608 = true := by decide +kernel
theorem tested2608 : Done 2608 2609 := one at2608
theorem at2609 : job kept 2609 = true := by decide +kernel
theorem tested2609 : Done 2609 2610 := one at2609
theorem at2610 : job kept 2610 = true := by decide +kernel
theorem tested2610 : Done 2610 2611 := one at2610
theorem at2611 : batch kept 2611 2 = true := by decide +kernel
theorem tested2611 : Done 2611 2613 := lane at2611
theorem at2613 : job kept 2613 = true := by decide +kernel
theorem tested2613 : Done 2613 2614 := one at2613
theorem at2614 : job kept 2614 = true := by decide +kernel
theorem tested2614 : Done 2614 2615 := one at2614
theorem at2615 : job kept 2615 = true := by decide +kernel
theorem tested2615 : Done 2615 2616 := one at2615
theorem at2616 : job kept 2616 = true := by decide +kernel
theorem tested2616 : Done 2616 2617 := one at2616

theorem page2277 : Done 2277 2617 :=
  (pair (pair (pair (pair (pair (pair (pair tested2277 (pair tested2280 tested2281)) (pair (pair tested2282 tested2284) (pair tested2285 tested2288))) (pair (pair tested2289 (pair tested2290 tested2291)) (pair (pair tested2293 tested2296) (pair tested2297 tested2299)))) (pair (pair (pair tested2301 (pair tested2302 tested2303)) (pair (pair tested2304 tested2305) (pair tested2306 tested2308))) (pair (pair (pair tested2309 tested2311) (pair tested2312 tested2314)) (pair (pair tested2315 tested2316) (pair tested2317 tested2319))))) (pair (pair (pair (pair tested2320 (pair tested2321 tested2323)) (pair (pair tested2325 tested2326) (pair tested2327 tested2329))) (pair (pair (pair tested2330 tested2332) (pair tested2333 tested2335)) (pair (pair tested2337 tested2338) (pair tested2340 tested2341)))) (pair (pair (pair tested2344 (pair tested2345 tested2346)) (pair (pair tested2347 tested2350) (pair tested2351 tested2353))) (pair (pair (pair tested2354 tested2356) (pair tested2357 tested2359)) (pair (pair tested2361 tested2362) (pair tested2364 tested2365)))))) (pair (pair (pair (pair (pair tested2367 (pair tested2368 tested2369)) (pair (pair tested2371 tested2373) (pair tested2374 tested2375))) (pair (pair tested2376 (pair tested2377 tested2378)) (pair (pair tested2380 tested2381) (pair tested2383 tested2385)))) (pair (pair (pair tested2386 (pair tested2387 tested2389)) (pair (pair tested2390 tested2392) (pair tested2393 tested2395))) (pair (pair (pair tested2396 tested2398) (pair tested2400 tested2401)) (pair (pair tested2402 tested2404) (pair tested2405 tested2407))))) (pair (pair (pair (pair tested2409 (pair tested2410 tested2411)) (pair (pair tested2414 tested2416) (pair tested2417 tested2419))) (pair (pair (pair tested2421 tested2422) (pair tested2424 tested2425)) (pair (pair tested2426 tested2428) (pair tested2429 tested2431)))) (pair (pair (pair tested2432 (pair tested2434 tested2435)) (pair (pair tested2436 tested2437) (pair tested2440 tested2441))) (pair (pair (pair tested2443 tested2445) (pair tested2446 tested2447)) (pair (pair tested2449 tested2450) (pair tested2452 tested2453))))))) (pair (pair (pair (pair (pair (pair tested2455 (pair tested2457 tested2458)) (pair (pair tested2459 tested2461) (pair tested2463 tested2464))) (pair (pair tested2465 (pair tested2466 tested2467)) (pair (pair tested2470 tested2471) (pair tested2472 tested2473)))) (pair (pair (pair tested2474 (pair tested2476 tested2477)) (pair (pair tested2479 tested2480) (pair tested2481 tested2482))) (pair (pair (pair tested2484 tested2485) (pair tested2487 tested2488)) (pair (pair tested2489 tested2490) (pair tested2491 tested2492))))) (pair (pair (pair (pair tested2494 (pair tested2495 tested2497)) (pair (pair tested2498 tested2500) (pair tested2501 tested2504))) (pair (pair (pair tested2505 tested2506) (pair tested2507 tested2508)) (pair (pair tested2509 tested2511) (pair tested2512 tested2513)))) (pair (pair (pair tested2514 (pair tested2515 tested2516)) (pair (pair tested2518 tested2520) (pair tested2521 tested2522))) (pair (pair (pair tested2524 tested2525) (pair tested2526 tested2527)) (pair (pair tested2529 tested2530) (pair tested2531 tested2533)))))) (pair (pair (pair (pair (pair tested2535 (pair tested2536 tested2537)) (pair (pair tested2539 tested2540) (pair tested2542 tested2543))) (pair (pair (pair tested2544 tested2545) (pair tested2546 tested2548)) (pair (pair tested2549 tested2551) (pair tested2553 tested2554)))) (pair (pair (pair tested2555 (pair tested2556 tested2557)) (pair (pair tested2560 tested2561) (pair tested2562 tested2564))) (pair (pair (pair tested2566 tested2567) (pair tested2569 tested2570)) (pair (pair tested2572 tested2574) (pair tested2575 tested2576))))) (pair (pair (pair (pair tested2577 (pair tested2578 tested2579)) (pair (pair tested2580 tested2581) (pair tested2584 tested2585))) (pair (pair (pair tested2586 tested2588) (pair tested2590 tested2591)) (pair (pair tested2593 tested2594) (pair tested2596 tested2597)))) (pair (pair (pair tested2599 (pair tested2600 tested2601)) (pair (pair tested2602 tested2604) (pair tested2605 tested2606))) (pair (pair (pair tested2608 tested2609) (pair tested2610 tested2611)) (pair (pair tested2613 tested2614) (pair tested2615 tested2616))))))))

end A366724.Junco
#print axioms A366724.Junco.page2277
