import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at42203 : job kept 42203 = true := by decide +kernel
theorem tested42203 : Done 42203 42204 := one at42203
theorem at42204p0 : part 42204 0 = true := by decide +kernel
theorem at42204p1 : part 42204 1 = true := by decide +kernel
theorem at42204p2 : part 42204 2 = true := by decide +kernel
theorem at42204p3 : part 42204 3 = true := by decide +kernel
theorem tested42204 : Done 42204 42205 := one (join at42204p0 at42204p1 at42204p2 at42204p3)
theorem at42205 : job kept 42205 = true := by decide +kernel
theorem tested42205 : Done 42205 42206 := one at42205
theorem at42206 : batch kept 42206 2 = true := by decide +kernel
theorem tested42206 : Done 42206 42208 := lane at42206
theorem at42208 : job kept 42208 = true := by decide +kernel
theorem tested42208 : Done 42208 42209 := one at42208
theorem at42209 : job kept 42209 = true := by decide +kernel
theorem tested42209 : Done 42209 42210 := one at42209
theorem at42210 : job kept 42210 = true := by decide +kernel
theorem tested42210 : Done 42210 42211 := one at42210
theorem at42211 : job kept 42211 = true := by decide +kernel
theorem tested42211 : Done 42211 42212 := one at42211
theorem at42212 : batch kept 42212 2 = true := by decide +kernel
theorem tested42212 : Done 42212 42214 := lane at42212
theorem at42214 : job kept 42214 = true := by decide +kernel
theorem tested42214 : Done 42214 42215 := one at42214
theorem at42215 : job kept 42215 = true := by decide +kernel
theorem tested42215 : Done 42215 42216 := one at42215
theorem at42216p0 : part 42216 0 = true := by decide +kernel
theorem at42216p1 : part 42216 1 = true := by decide +kernel
theorem at42216p2 : part 42216 2 = true := by decide +kernel
theorem at42216p3 : part 42216 3 = true := by decide +kernel
theorem tested42216 : Done 42216 42217 := one (join at42216p0 at42216p1 at42216p2 at42216p3)
theorem at42217p0 : part 42217 0 = true := by decide +kernel
theorem at42217p1 : part 42217 1 = true := by decide +kernel
theorem at42217p2 : part 42217 2 = true := by decide +kernel
theorem at42217p3 : part 42217 3 = true := by decide +kernel
theorem tested42217 : Done 42217 42218 := one (join at42217p0 at42217p1 at42217p2 at42217p3)
theorem at42218 : job kept 42218 = true := by decide +kernel
theorem tested42218 : Done 42218 42219 := one at42218
theorem at42219 : job kept 42219 = true := by decide +kernel
theorem tested42219 : Done 42219 42220 := one at42219
theorem at42220p0 : part 42220 0 = true := by decide +kernel
theorem at42220p1 : part 42220 1 = true := by decide +kernel
theorem at42220p2 : part 42220 2 = true := by decide +kernel
theorem at42220p3 : part 42220 3 = true := by decide +kernel
theorem tested42220 : Done 42220 42221 := one (join at42220p0 at42220p1 at42220p2 at42220p3)
theorem at42221 : batch kept 42221 2 = true := by decide +kernel
theorem tested42221 : Done 42221 42223 := lane at42221
theorem at42223 : job kept 42223 = true := by decide +kernel
theorem tested42223 : Done 42223 42224 := one at42223
theorem at42224 : job kept 42224 = true := by decide +kernel
theorem tested42224 : Done 42224 42225 := one at42224
theorem at42225p0 : part 42225 0 = true := by decide +kernel
theorem at42225p1 : part 42225 1 = true := by decide +kernel
theorem at42225p2 : part 42225 2 = true := by decide +kernel
theorem at42225p3 : part 42225 3 = true := by decide +kernel
theorem tested42225 : Done 42225 42226 := one (join at42225p0 at42225p1 at42225p2 at42225p3)
theorem at42226p0 : part 42226 0 = true := by decide +kernel
theorem at42226p1 : part 42226 1 = true := by decide +kernel
theorem at42226p2 : part 42226 2 = true := by decide +kernel
theorem at42226p3 : part 42226 3 = true := by decide +kernel
theorem tested42226 : Done 42226 42227 := one (join at42226p0 at42226p1 at42226p2 at42226p3)
theorem at42227 : batch kept 42227 2 = true := by decide +kernel
theorem tested42227 : Done 42227 42229 := lane at42227
theorem at42229 : job kept 42229 = true := by decide +kernel
theorem tested42229 : Done 42229 42230 := one at42229
theorem at42230 : batch kept 42230 2 = true := by decide +kernel
theorem tested42230 : Done 42230 42232 := lane at42230
theorem at42232p0 : part 42232 0 = true := by decide +kernel
theorem at42232p1 : part 42232 1 = true := by decide +kernel
theorem at42232p2 : part 42232 2 = true := by decide +kernel
theorem at42232p3 : part 42232 3 = true := by decide +kernel
theorem tested42232 : Done 42232 42233 := one (join at42232p0 at42232p1 at42232p2 at42232p3)
theorem at42233 : job kept 42233 = true := by decide +kernel
theorem tested42233 : Done 42233 42234 := one at42233
theorem at42234 : job kept 42234 = true := by decide +kernel
theorem tested42234 : Done 42234 42235 := one at42234
theorem at42235 : job kept 42235 = true := by decide +kernel
theorem tested42235 : Done 42235 42236 := one at42235
theorem at42236 : batch kept 42236 2 = true := by decide +kernel
theorem tested42236 : Done 42236 42238 := lane at42236
theorem at42238 : job kept 42238 = true := by decide +kernel
theorem tested42238 : Done 42238 42239 := one at42238
theorem at42239 : job kept 42239 = true := by decide +kernel
theorem tested42239 : Done 42239 42240 := one at42239
theorem at42240 : job kept 42240 = true := by decide +kernel
theorem tested42240 : Done 42240 42241 := one at42240
theorem at42241p0 : part 42241 0 = true := by decide +kernel
theorem at42241p1 : part 42241 1 = true := by decide +kernel
theorem at42241p2 : part 42241 2 = true := by decide +kernel
theorem at42241p3 : part 42241 3 = true := by decide +kernel
theorem tested42241 : Done 42241 42242 := one (join at42241p0 at42241p1 at42241p2 at42241p3)
theorem at42242 : batch kept 42242 2 = true := by decide +kernel
theorem tested42242 : Done 42242 42244 := lane at42242
theorem at42244p0 : part 42244 0 = true := by decide +kernel
theorem at42244p1 : part 42244 1 = true := by decide +kernel
theorem at42244p2 : part 42244 2 = true := by decide +kernel
theorem at42244p3 : part 42244 3 = true := by decide +kernel
theorem tested42244 : Done 42244 42245 := one (join at42244p0 at42244p1 at42244p2 at42244p3)
theorem at42245 : job kept 42245 = true := by decide +kernel
theorem tested42245 : Done 42245 42246 := one at42245
theorem at42246 : job kept 42246 = true := by decide +kernel
theorem tested42246 : Done 42246 42247 := one at42246
theorem at42247 : job kept 42247 = true := by decide +kernel
theorem tested42247 : Done 42247 42248 := one at42247
theorem at42248 : job kept 42248 = true := by decide +kernel
theorem tested42248 : Done 42248 42249 := one at42248
theorem at42249p0 : part 42249 0 = true := by decide +kernel
theorem at42249p1 : part 42249 1 = true := by decide +kernel
theorem at42249p2 : part 42249 2 = true := by decide +kernel
theorem at42249p3 : part 42249 3 = true := by decide +kernel
theorem tested42249 : Done 42249 42250 := one (join at42249p0 at42249p1 at42249p2 at42249p3)
theorem at42250 : job kept 42250 = true := by decide +kernel
theorem tested42250 : Done 42250 42251 := one at42250
theorem at42251 : job kept 42251 = true := by decide +kernel
theorem tested42251 : Done 42251 42252 := one at42251
theorem at42252 : job kept 42252 = true := by decide +kernel
theorem tested42252 : Done 42252 42253 := one at42252
theorem at42253 : job kept 42253 = true := by decide +kernel
theorem tested42253 : Done 42253 42254 := one at42253
theorem at42254 : batch kept 42254 2 = true := by decide +kernel
theorem tested42254 : Done 42254 42256 := lane at42254
theorem at42256p0 : part 42256 0 = true := by decide +kernel
theorem at42256p1 : part 42256 1 = true := by decide +kernel
theorem at42256p2 : part 42256 2 = true := by decide +kernel
theorem at42256p3 : part 42256 3 = true := by decide +kernel
theorem tested42256 : Done 42256 42257 := one (join at42256p0 at42256p1 at42256p2 at42256p3)
theorem at42257 : job kept 42257 = true := by decide +kernel
theorem tested42257 : Done 42257 42258 := one at42257
theorem at42258 : job kept 42258 = true := by decide +kernel
theorem tested42258 : Done 42258 42259 := one at42258
theorem at42259 : job kept 42259 = true := by decide +kernel
theorem tested42259 : Done 42259 42260 := one at42259
theorem at42260 : job kept 42260 = true := by decide +kernel
theorem tested42260 : Done 42260 42261 := one at42260
theorem at42261 : job kept 42261 = true := by decide +kernel
theorem tested42261 : Done 42261 42262 := one at42261
theorem at42262 : job kept 42262 = true := by decide +kernel
theorem tested42262 : Done 42262 42263 := one at42262
theorem at42263 : job kept 42263 = true := by decide +kernel
theorem tested42263 : Done 42263 42264 := one at42263
theorem at42264 : job kept 42264 = true := by decide +kernel
theorem tested42264 : Done 42264 42265 := one at42264
theorem at42265p0 : part 42265 0 = true := by decide +kernel
theorem at42265p1 : part 42265 1 = true := by decide +kernel
theorem at42265p2 : part 42265 2 = true := by decide +kernel
theorem at42265p3 : part 42265 3 = true := by decide +kernel
theorem tested42265 : Done 42265 42266 := one (join at42265p0 at42265p1 at42265p2 at42265p3)
theorem at42266 : batch kept 42266 2 = true := by decide +kernel
theorem tested42266 : Done 42266 42268 := lane at42266
theorem at42268p0 : part 42268 0 = true := by decide +kernel
theorem at42268p1 : part 42268 1 = true := by decide +kernel
theorem at42268p2 : part 42268 2 = true := by decide +kernel
theorem at42268p3 : part 42268 3 = true := by decide +kernel
theorem tested42268 : Done 42268 42269 := one (join at42268p0 at42268p1 at42268p2 at42268p3)
theorem at42269 : job kept 42269 = true := by decide +kernel
theorem tested42269 : Done 42269 42270 := one at42269
theorem at42270 : job kept 42270 = true := by decide +kernel
theorem tested42270 : Done 42270 42271 := one at42270
theorem at42271 : job kept 42271 = true := by decide +kernel
theorem tested42271 : Done 42271 42272 := one at42271
theorem at42272 : job kept 42272 = true := by decide +kernel
theorem tested42272 : Done 42272 42273 := one at42272
theorem at42273 : job kept 42273 = true := by decide +kernel
theorem tested42273 : Done 42273 42274 := one at42273
theorem at42274p0 : part 42274 0 = true := by decide +kernel
theorem at42274p1 : part 42274 1 = true := by decide +kernel
theorem at42274p2 : part 42274 2 = true := by decide +kernel
theorem at42274p3 : part 42274 3 = true := by decide +kernel
theorem tested42274 : Done 42274 42275 := one (join at42274p0 at42274p1 at42274p2 at42274p3)
theorem at42275 : job kept 42275 = true := by decide +kernel
theorem tested42275 : Done 42275 42276 := one at42275
theorem at42276 : job kept 42276 = true := by decide +kernel
theorem tested42276 : Done 42276 42277 := one at42276
theorem at42277 : batch kept 42277 2 = true := by decide +kernel
theorem tested42277 : Done 42277 42279 := lane at42277
theorem at42279 : job kept 42279 = true := by decide +kernel
theorem tested42279 : Done 42279 42280 := one at42279
theorem at42280p0 : part 42280 0 = true := by decide +kernel
theorem at42280p1 : part 42280 1 = true := by decide +kernel
theorem at42280p2 : part 42280 2 = true := by decide +kernel
theorem at42280p3 : part 42280 3 = true := by decide +kernel
theorem tested42280 : Done 42280 42281 := one (join at42280p0 at42280p1 at42280p2 at42280p3)
theorem at42281 : job kept 42281 = true := by decide +kernel
theorem tested42281 : Done 42281 42282 := one at42281
theorem at42282 : job kept 42282 = true := by decide +kernel
theorem tested42282 : Done 42282 42283 := one at42282
theorem at42283 : job kept 42283 = true := by decide +kernel
theorem tested42283 : Done 42283 42284 := one at42283
theorem at42284 : batch kept 42284 2 = true := by decide +kernel
theorem tested42284 : Done 42284 42286 := lane at42284
theorem at42286p0 : part 42286 0 = true := by decide +kernel
theorem at42286p1 : part 42286 1 = true := by decide +kernel
theorem at42286p2 : part 42286 2 = true := by decide +kernel
theorem at42286p3 : part 42286 3 = true := by decide +kernel
theorem tested42286 : Done 42286 42287 := one (join at42286p0 at42286p1 at42286p2 at42286p3)
theorem at42287 : job kept 42287 = true := by decide +kernel
theorem tested42287 : Done 42287 42288 := one at42287
theorem at42288 : job kept 42288 = true := by decide +kernel
theorem tested42288 : Done 42288 42289 := one at42288
theorem at42289p0 : part 42289 0 = true := by decide +kernel
theorem at42289p1 : part 42289 1 = true := by decide +kernel
theorem at42289p2 : part 42289 2 = true := by decide +kernel
theorem at42289p3 : part 42289 3 = true := by decide +kernel
theorem tested42289 : Done 42289 42290 := one (join at42289p0 at42289p1 at42289p2 at42289p3)
theorem at42290 : batch kept 42290 2 = true := by decide +kernel
theorem tested42290 : Done 42290 42292 := lane at42290
theorem at42292 : job kept 42292 = true := by decide +kernel
theorem tested42292 : Done 42292 42293 := one at42292
theorem at42293 : job kept 42293 = true := by decide +kernel
theorem tested42293 : Done 42293 42294 := one at42293
theorem at42294 : job kept 42294 = true := by decide +kernel
theorem tested42294 : Done 42294 42295 := one at42294
theorem at42295 : job kept 42295 = true := by decide +kernel
theorem tested42295 : Done 42295 42296 := one at42295
theorem at42296 : job kept 42296 = true := by decide +kernel
theorem tested42296 : Done 42296 42297 := one at42296
theorem at42297 : job kept 42297 = true := by decide +kernel
theorem tested42297 : Done 42297 42298 := one at42297
theorem at42298 : job kept 42298 = true := by decide +kernel
theorem tested42298 : Done 42298 42299 := one at42298
theorem at42299 : job kept 42299 = true := by decide +kernel
theorem tested42299 : Done 42299 42300 := one at42299
theorem at42300 : job kept 42300 = true := by decide +kernel
theorem tested42300 : Done 42300 42301 := one at42300
theorem at42301 : job kept 42301 = true := by decide +kernel
theorem tested42301 : Done 42301 42302 := one at42301
theorem at42302 : batch kept 42302 2 = true := by decide +kernel
theorem tested42302 : Done 42302 42304 := lane at42302
theorem at42304p0 : part 42304 0 = true := by decide +kernel
theorem at42304p1 : part 42304 1 = true := by decide +kernel
theorem at42304p2 : part 42304 2 = true := by decide +kernel
theorem at42304p3 : part 42304 3 = true := by decide +kernel
theorem tested42304 : Done 42304 42305 := one (join at42304p0 at42304p1 at42304p2 at42304p3)
theorem at42305 : job kept 42305 = true := by decide +kernel
theorem tested42305 : Done 42305 42306 := one at42305
theorem at42306 : job kept 42306 = true := by decide +kernel
theorem tested42306 : Done 42306 42307 := one at42306
theorem at42307 : job kept 42307 = true := by decide +kernel
theorem tested42307 : Done 42307 42308 := one at42307
theorem at42308 : job kept 42308 = true := by decide +kernel
theorem tested42308 : Done 42308 42309 := one at42308
theorem at42309 : job kept 42309 = true := by decide +kernel
theorem tested42309 : Done 42309 42310 := one at42309
theorem at42310p0 : part 42310 0 = true := by decide +kernel
theorem at42310p1 : part 42310 1 = true := by decide +kernel
theorem at42310p2 : part 42310 2 = true := by decide +kernel
theorem at42310p3 : part 42310 3 = true := by decide +kernel
theorem tested42310 : Done 42310 42311 := one (join at42310p0 at42310p1 at42310p2 at42310p3)
theorem at42311 : batch kept 42311 2 = true := by decide +kernel
theorem tested42311 : Done 42311 42313 := lane at42311
theorem at42313p0 : part 42313 0 = true := by decide +kernel
theorem at42313p1 : part 42313 1 = true := by decide +kernel
theorem at42313p2 : part 42313 2 = true := by decide +kernel
theorem at42313p3 : part 42313 3 = true := by decide +kernel
theorem tested42313 : Done 42313 42314 := one (join at42313p0 at42313p1 at42313p2 at42313p3)
theorem at42314 : job kept 42314 = true := by decide +kernel
theorem tested42314 : Done 42314 42315 := one at42314
theorem at42315 : job kept 42315 = true := by decide +kernel
theorem tested42315 : Done 42315 42316 := one at42315
theorem at42316p0 : part 42316 0 = true := by decide +kernel
theorem at42316p1 : part 42316 1 = true := by decide +kernel
theorem at42316p2 : part 42316 2 = true := by decide +kernel
theorem at42316p3 : part 42316 3 = true := by decide +kernel
theorem tested42316 : Done 42316 42317 := one (join at42316p0 at42316p1 at42316p2 at42316p3)
theorem at42317 : batch kept 42317 2 = true := by decide +kernel
theorem tested42317 : Done 42317 42319 := lane at42317
theorem at42319 : job kept 42319 = true := by decide +kernel
theorem tested42319 : Done 42319 42320 := one at42319
theorem at42320 : job kept 42320 = true := by decide +kernel
theorem tested42320 : Done 42320 42321 := one at42320
theorem at42321p0 : part 42321 0 = true := by decide +kernel
theorem at42321p1 : part 42321 1 = true := by decide +kernel
theorem at42321p2 : part 42321 2 = true := by decide +kernel
theorem at42321p3 : part 42321 3 = true := by decide +kernel
theorem tested42321 : Done 42321 42322 := one (join at42321p0 at42321p1 at42321p2 at42321p3)
theorem at42322 : job kept 42322 = true := by decide +kernel
theorem tested42322 : Done 42322 42323 := one at42322
theorem at42323 : job kept 42323 = true := by decide +kernel
theorem tested42323 : Done 42323 42324 := one at42323
theorem at42324p0 : part 42324 0 = true := by decide +kernel
theorem at42324p1 : part 42324 1 = true := by decide +kernel
theorem at42324p2 : part 42324 2 = true := by decide +kernel
theorem at42324p3 : part 42324 3 = true := by decide +kernel
theorem tested42324 : Done 42324 42325 := one (join at42324p0 at42324p1 at42324p2 at42324p3)
theorem at42325 : job kept 42325 = true := by decide +kernel
theorem tested42325 : Done 42325 42326 := one at42325
theorem at42326 : batch kept 42326 2 = true := by decide +kernel
theorem tested42326 : Done 42326 42328 := lane at42326
theorem at42328p0 : part 42328 0 = true := by decide +kernel
theorem at42328p1 : part 42328 1 = true := by decide +kernel
theorem at42328p2 : part 42328 2 = true := by decide +kernel
theorem at42328p3 : part 42328 3 = true := by decide +kernel
theorem tested42328 : Done 42328 42329 := one (join at42328p0 at42328p1 at42328p2 at42328p3)
theorem at42329 : job kept 42329 = true := by decide +kernel
theorem tested42329 : Done 42329 42330 := one at42329
theorem at42330 : job kept 42330 = true := by decide +kernel
theorem tested42330 : Done 42330 42331 := one at42330
theorem at42331 : job kept 42331 = true := by decide +kernel
theorem tested42331 : Done 42331 42332 := one at42331
theorem at42332 : batch kept 42332 2 = true := by decide +kernel
theorem tested42332 : Done 42332 42334 := lane at42332
theorem at42334 : job kept 42334 = true := by decide +kernel
theorem tested42334 : Done 42334 42335 := one at42334
theorem at42335 : job kept 42335 = true := by decide +kernel
theorem tested42335 : Done 42335 42336 := one at42335
theorem at42336 : job kept 42336 = true := by decide +kernel
theorem tested42336 : Done 42336 42337 := one at42336
theorem at42337p0 : part 42337 0 = true := by decide +kernel
theorem at42337p1 : part 42337 1 = true := by decide +kernel
theorem at42337p2 : part 42337 2 = true := by decide +kernel
theorem at42337p3 : part 42337 3 = true := by decide +kernel
theorem tested42337 : Done 42337 42338 := one (join at42337p0 at42337p1 at42337p2 at42337p3)
theorem at42338 : batch kept 42338 2 = true := by decide +kernel
theorem tested42338 : Done 42338 42340 := lane at42338
theorem at42340p0 : part 42340 0 = true := by decide +kernel
theorem at42340p1 : part 42340 1 = true := by decide +kernel
theorem at42340p2 : part 42340 2 = true := by decide +kernel
theorem at42340p3 : part 42340 3 = true := by decide +kernel
theorem tested42340 : Done 42340 42341 := one (join at42340p0 at42340p1 at42340p2 at42340p3)
theorem at42341 : job kept 42341 = true := by decide +kernel
theorem tested42341 : Done 42341 42342 := one at42341
theorem at42342 : job kept 42342 = true := by decide +kernel
theorem tested42342 : Done 42342 42343 := one at42342
theorem at42343 : job kept 42343 = true := by decide +kernel
theorem tested42343 : Done 42343 42344 := one at42343
theorem at42344 : job kept 42344 = true := by decide +kernel
theorem tested42344 : Done 42344 42345 := one at42344
theorem at42345p0 : part 42345 0 = true := by decide +kernel
theorem at42345p1 : part 42345 1 = true := by decide +kernel
theorem at42345p2 : part 42345 2 = true := by decide +kernel
theorem at42345p3 : part 42345 3 = true := by decide +kernel
theorem tested42345 : Done 42345 42346 := one (join at42345p0 at42345p1 at42345p2 at42345p3)
theorem at42346 : job kept 42346 = true := by decide +kernel
theorem tested42346 : Done 42346 42347 := one at42346
theorem at42347 : batch kept 42347 2 = true := by decide +kernel
theorem tested42347 : Done 42347 42349 := lane at42347
theorem at42349 : job kept 42349 = true := by decide +kernel
theorem tested42349 : Done 42349 42350 := one at42349
theorem at42350 : job kept 42350 = true := by decide +kernel
theorem tested42350 : Done 42350 42351 := one at42350
theorem at42351 : job kept 42351 = true := by decide +kernel
theorem tested42351 : Done 42351 42352 := one at42351
theorem at42352p0 : part 42352 0 = true := by decide +kernel
theorem at42352p1 : part 42352 1 = true := by decide +kernel
theorem at42352p2 : part 42352 2 = true := by decide +kernel
theorem at42352p3 : part 42352 3 = true := by decide +kernel
theorem tested42352 : Done 42352 42353 := one (join at42352p0 at42352p1 at42352p2 at42352p3)
theorem at42353 : job kept 42353 = true := by decide +kernel
theorem tested42353 : Done 42353 42354 := one at42353
theorem at42354 : job kept 42354 = true := by decide +kernel
theorem tested42354 : Done 42354 42355 := one at42354
theorem at42355 : job kept 42355 = true := by decide +kernel
theorem tested42355 : Done 42355 42356 := one at42355
theorem at42356 : job kept 42356 = true := by decide +kernel
theorem tested42356 : Done 42356 42357 := one at42356
theorem at42357 : job kept 42357 = true := by decide +kernel
theorem tested42357 : Done 42357 42358 := one at42357
theorem at42358 : job kept 42358 = true := by decide +kernel
theorem tested42358 : Done 42358 42359 := one at42358
theorem at42359 : job kept 42359 = true := by decide +kernel
theorem tested42359 : Done 42359 42360 := one at42359
theorem at42360 : job kept 42360 = true := by decide +kernel
theorem tested42360 : Done 42360 42361 := one at42360
theorem at42361p0 : part 42361 0 = true := by decide +kernel
theorem at42361p1 : part 42361 1 = true := by decide +kernel
theorem at42361p2 : part 42361 2 = true := by decide +kernel
theorem at42361p3 : part 42361 3 = true := by decide +kernel
theorem tested42361 : Done 42361 42362 := one (join at42361p0 at42361p1 at42361p2 at42361p3)
theorem at42362 : batch kept 42362 2 = true := by decide +kernel
theorem tested42362 : Done 42362 42364 := lane at42362
theorem at42364p0 : part 42364 0 = true := by decide +kernel
theorem at42364p1 : part 42364 1 = true := by decide +kernel
theorem at42364p2 : part 42364 2 = true := by decide +kernel
theorem at42364p3 : part 42364 3 = true := by decide +kernel
theorem tested42364 : Done 42364 42365 := one (join at42364p0 at42364p1 at42364p2 at42364p3)
theorem at42365 : job kept 42365 = true := by decide +kernel
theorem tested42365 : Done 42365 42366 := one at42365
theorem at42366 : job kept 42366 = true := by decide +kernel
theorem tested42366 : Done 42366 42367 := one at42366
theorem at42367 : batch kept 42367 2 = true := by decide +kernel
theorem tested42367 : Done 42367 42369 := lane at42367
theorem at42369p0 : part 42369 0 = true := by decide +kernel
theorem at42369p1 : part 42369 1 = true := by decide +kernel
theorem at42369p2 : part 42369 2 = true := by decide +kernel
theorem at42369p3 : part 42369 3 = true := by decide +kernel
theorem tested42369 : Done 42369 42370 := one (join at42369p0 at42369p1 at42369p2 at42369p3)
theorem at42370p0 : part 42370 0 = true := by decide +kernel
theorem at42370p1 : part 42370 1 = true := by decide +kernel
theorem at42370p2 : part 42370 2 = true := by decide +kernel
theorem at42370p3 : part 42370 3 = true := by decide +kernel
theorem tested42370 : Done 42370 42371 := one (join at42370p0 at42370p1 at42370p2 at42370p3)
theorem at42371 : job kept 42371 = true := by decide +kernel
theorem tested42371 : Done 42371 42372 := one at42371
theorem at42372 : job kept 42372 = true := by decide +kernel
theorem tested42372 : Done 42372 42373 := one at42372
theorem at42373 : job kept 42373 = true := by decide +kernel
theorem tested42373 : Done 42373 42374 := one at42373
theorem at42374 : batch kept 42374 2 = true := by decide +kernel
theorem tested42374 : Done 42374 42376 := lane at42374
theorem at42376p0 : part 42376 0 = true := by decide +kernel
theorem at42376p1 : part 42376 1 = true := by decide +kernel
theorem at42376p2 : part 42376 2 = true := by decide +kernel
theorem at42376p3 : part 42376 3 = true := by decide +kernel
theorem tested42376 : Done 42376 42377 := one (join at42376p0 at42376p1 at42376p2 at42376p3)
theorem at42377 : job kept 42377 = true := by decide +kernel
theorem tested42377 : Done 42377 42378 := one at42377
theorem at42378 : job kept 42378 = true := by decide +kernel
theorem tested42378 : Done 42378 42379 := one at42378
theorem at42379 : job kept 42379 = true := by decide +kernel
theorem tested42379 : Done 42379 42380 := one at42379
theorem at42380 : job kept 42380 = true := by decide +kernel
theorem tested42380 : Done 42380 42381 := one at42380
theorem at42381 : job kept 42381 = true := by decide +kernel
theorem tested42381 : Done 42381 42382 := one at42381
theorem at42382 : job kept 42382 = true := by decide +kernel
theorem tested42382 : Done 42382 42383 := one at42382
theorem at42383 : job kept 42383 = true := by decide +kernel
theorem tested42383 : Done 42383 42384 := one at42383
theorem at42384p0 : part 42384 0 = true := by decide +kernel
theorem at42384p1 : part 42384 1 = true := by decide +kernel
theorem at42384p2 : part 42384 2 = true := by decide +kernel
theorem at42384p3 : part 42384 3 = true := by decide +kernel
theorem tested42384 : Done 42384 42385 := one (join at42384p0 at42384p1 at42384p2 at42384p3)
theorem at42385p0 : part 42385 0 = true := by decide +kernel
theorem at42385p1 : part 42385 1 = true := by decide +kernel
theorem at42385p2 : part 42385 2 = true := by decide +kernel
theorem at42385p3 : part 42385 3 = true := by decide +kernel
theorem tested42385 : Done 42385 42386 := one (join at42385p0 at42385p1 at42385p2 at42385p3)
theorem at42386 : job kept 42386 = true := by decide +kernel
theorem tested42386 : Done 42386 42387 := one at42386
theorem at42387 : job kept 42387 = true := by decide +kernel
theorem tested42387 : Done 42387 42388 := one at42387
theorem at42388 : job kept 42388 = true := by decide +kernel
theorem tested42388 : Done 42388 42389 := one at42388
theorem at42389 : batch kept 42389 2 = true := by decide +kernel
theorem tested42389 : Done 42389 42391 := lane at42389
theorem at42391 : job kept 42391 = true := by decide +kernel
theorem tested42391 : Done 42391 42392 := one at42391
theorem at42392 : job kept 42392 = true := by decide +kernel
theorem tested42392 : Done 42392 42393 := one at42392
theorem at42393 : job kept 42393 = true := by decide +kernel
theorem tested42393 : Done 42393 42394 := one at42393
theorem at42394p0 : part 42394 0 = true := by decide +kernel
theorem at42394p1 : part 42394 1 = true := by decide +kernel
theorem at42394p2 : part 42394 2 = true := by decide +kernel
theorem at42394p3 : part 42394 3 = true := by decide +kernel
theorem tested42394 : Done 42394 42395 := one (join at42394p0 at42394p1 at42394p2 at42394p3)
theorem at42395 : job kept 42395 = true := by decide +kernel
theorem tested42395 : Done 42395 42396 := one at42395
theorem at42396 : job kept 42396 = true := by decide +kernel
theorem tested42396 : Done 42396 42397 := one at42396
theorem at42397 : batch kept 42397 2 = true := by decide +kernel
theorem tested42397 : Done 42397 42399 := lane at42397
theorem at42399 : job kept 42399 = true := by decide +kernel
theorem tested42399 : Done 42399 42400 := one at42399
theorem at42400p0 : part 42400 0 = true := by decide +kernel
theorem at42400p1 : part 42400 1 = true := by decide +kernel
theorem at42400p2 : part 42400 2 = true := by decide +kernel
theorem at42400p3 : part 42400 3 = true := by decide +kernel
theorem tested42400 : Done 42400 42401 := one (join at42400p0 at42400p1 at42400p2 at42400p3)
theorem at42401 : job kept 42401 = true := by decide +kernel
theorem tested42401 : Done 42401 42402 := one at42401
theorem at42402 : job kept 42402 = true := by decide +kernel
theorem tested42402 : Done 42402 42403 := one at42402
theorem at42403 : job kept 42403 = true := by decide +kernel
theorem tested42403 : Done 42403 42404 := one at42403
theorem at42404 : job kept 42404 = true := by decide +kernel
theorem tested42404 : Done 42404 42405 := one at42404
theorem at42405 : job kept 42405 = true := by decide +kernel
theorem tested42405 : Done 42405 42406 := one at42405

theorem page42203 : Done 42203 42406 :=
  (pair (pair (pair (pair (pair (pair (pair tested42203 tested42204) (pair tested42205 (pair tested42206 tested42208))) (pair (pair tested42209 (pair tested42210 tested42211)) (pair tested42212 (pair tested42214 tested42215)))) (pair (pair (pair tested42216 tested42217) (pair tested42218 (pair tested42219 tested42220))) (pair (pair tested42221 (pair tested42223 tested42224)) (pair tested42225 (pair tested42226 tested42227))))) (pair (pair (pair (pair tested42229 tested42230) (pair tested42232 (pair tested42233 tested42234))) (pair (pair tested42235 (pair tested42236 tested42238)) (pair tested42239 (pair tested42240 tested42241)))) (pair (pair (pair tested42242 tested42244) (pair tested42245 (pair tested42246 tested42247))) (pair (pair tested42248 (pair tested42249 tested42250)) (pair tested42251 (pair tested42252 tested42253)))))) (pair (pair (pair (pair (pair tested42254 tested42256) (pair tested42257 (pair tested42258 tested42259))) (pair (pair tested42260 (pair tested42261 tested42262)) (pair tested42263 (pair tested42264 tested42265)))) (pair (pair (pair tested42266 tested42268) (pair tested42269 (pair tested42270 tested42271))) (pair (pair tested42272 (pair tested42273 tested42274)) (pair tested42275 (pair tested42276 tested42277))))) (pair (pair (pair (pair tested42279 tested42280) (pair tested42281 (pair tested42282 tested42283))) (pair (pair tested42284 (pair tested42286 tested42287)) (pair tested42288 (pair tested42289 tested42290)))) (pair (pair (pair tested42292 (pair tested42293 tested42294)) (pair tested42295 (pair tested42296 tested42297))) (pair (pair tested42298 (pair tested42299 tested42300)) (pair tested42301 (pair tested42302 tested42304))))))) (pair (pair (pair (pair (pair (pair tested42305 tested42306) (pair tested42307 (pair tested42308 tested42309))) (pair (pair tested42310 (pair tested42311 tested42313)) (pair tested42314 (pair tested42315 tested42316)))) (pair (pair (pair tested42317 tested42319) (pair tested42320 (pair tested42321 tested42322))) (pair (pair tested42323 (pair tested42324 tested42325)) (pair tested42326 (pair tested42328 tested42329))))) (pair (pair (pair (pair tested42330 tested42331) (pair tested42332 (pair tested42334 tested42335))) (pair (pair tested42336 (pair tested42337 tested42338)) (pair tested42340 (pair tested42341 tested42342)))) (pair (pair (pair tested42343 (pair tested42344 tested42345)) (pair tested42346 (pair tested42347 tested42349))) (pair (pair tested42350 (pair tested42351 tested42352)) (pair tested42353 (pair tested42354 tested42355)))))) (pair (pair (pair (pair (pair tested42356 tested42357) (pair tested42358 (pair tested42359 tested42360))) (pair (pair tested42361 (pair tested42362 tested42364)) (pair tested42365 (pair tested42366 tested42367)))) (pair (pair (pair tested42369 tested42370) (pair tested42371 (pair tested42372 tested42373))) (pair (pair tested42374 (pair tested42376 tested42377)) (pair tested42378 (pair tested42379 tested42380))))) (pair (pair (pair (pair tested42381 tested42382) (pair tested42383 (pair tested42384 tested42385))) (pair (pair tested42386 (pair tested42387 tested42388)) (pair tested42389 (pair tested42391 tested42392)))) (pair (pair (pair tested42393 (pair tested42394 tested42395)) (pair tested42396 (pair tested42397 tested42399))) (pair (pair tested42400 (pair tested42401 tested42402)) (pair tested42403 (pair tested42404 tested42405))))))))

end A366724.Junco
#print axioms A366724.Junco.page42203
