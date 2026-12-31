import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at6176 : job kept 6176 = true := by decide +kernel
theorem tested6176 : Done 6176 6177 := one at6176
theorem at6177 : job kept 6177 = true := by decide +kernel
theorem tested6177 : Done 6177 6178 := one at6177
theorem at6178 : job kept 6178 = true := by decide +kernel
theorem tested6178 : Done 6178 6179 := one at6178
theorem at6179 : job kept 6179 = true := by decide +kernel
theorem tested6179 : Done 6179 6180 := one at6179
theorem at6180p0 : part 6180 0 = true := by decide +kernel
theorem at6180p1 : part 6180 1 = true := by decide +kernel
theorem at6180p2 : part 6180 2 = true := by decide +kernel
theorem at6180p3 : part 6180 3 = true := by decide +kernel
theorem tested6180 : Done 6180 6181 := one (join at6180p0 at6180p1 at6180p2 at6180p3)
theorem at6181 : job kept 6181 = true := by decide +kernel
theorem tested6181 : Done 6181 6182 := one at6181
theorem at6182 : batch kept 6182 2 = true := by decide +kernel
theorem tested6182 : Done 6182 6184 := lane at6182
theorem at6184p0 : part 6184 0 = true := by decide +kernel
theorem at6184p1 : part 6184 1 = true := by decide +kernel
theorem at6184p2 : part 6184 2 = true := by decide +kernel
theorem at6184p3 : part 6184 3 = true := by decide +kernel
theorem tested6184 : Done 6184 6185 := one (join at6184p0 at6184p1 at6184p2 at6184p3)
theorem at6185 : job kept 6185 = true := by decide +kernel
theorem tested6185 : Done 6185 6186 := one at6185
theorem at6186 : job kept 6186 = true := by decide +kernel
theorem tested6186 : Done 6186 6187 := one at6186
theorem at6187 : job kept 6187 = true := by decide +kernel
theorem tested6187 : Done 6187 6188 := one at6187
theorem at6188 : job kept 6188 = true := by decide +kernel
theorem tested6188 : Done 6188 6189 := one at6188
theorem at6189 : job kept 6189 = true := by decide +kernel
theorem tested6189 : Done 6189 6190 := one at6189
theorem at6190p0 : part 6190 0 = true := by decide +kernel
theorem at6190p1 : part 6190 1 = true := by decide +kernel
theorem at6190p2 : part 6190 2 = true := by decide +kernel
theorem at6190p3 : part 6190 3 = true := by decide +kernel
theorem tested6190 : Done 6190 6191 := one (join at6190p0 at6190p1 at6190p2 at6190p3)
theorem at6191 : batch kept 6191 2 = true := by decide +kernel
theorem tested6191 : Done 6191 6193 := lane at6191
theorem at6193 : job kept 6193 = true := by decide +kernel
theorem tested6193 : Done 6193 6194 := one at6193
theorem at6194 : batch kept 6194 2 = true := by decide +kernel
theorem tested6194 : Done 6194 6196 := lane at6194
theorem at6196p0 : part 6196 0 = true := by decide +kernel
theorem at6196p1 : part 6196 1 = true := by decide +kernel
theorem at6196p2 : part 6196 2 = true := by decide +kernel
theorem at6196p3 : part 6196 3 = true := by decide +kernel
theorem tested6196 : Done 6196 6197 := one (join at6196p0 at6196p1 at6196p2 at6196p3)
theorem at6197 : batch kept 6197 2 = true := by decide +kernel
theorem tested6197 : Done 6197 6199 := lane at6197
theorem at6199 : job kept 6199 = true := by decide +kernel
theorem tested6199 : Done 6199 6200 := one at6199
theorem at6200 : job kept 6200 = true := by decide +kernel
theorem tested6200 : Done 6200 6201 := one at6200
theorem at6201p0 : part 6201 0 = true := by decide +kernel
theorem at6201p1 : part 6201 1 = true := by decide +kernel
theorem at6201p2 : part 6201 2 = true := by decide +kernel
theorem at6201p3 : part 6201 3 = true := by decide +kernel
theorem tested6201 : Done 6201 6202 := one (join at6201p0 at6201p1 at6201p2 at6201p3)
theorem at6202 : job kept 6202 = true := by decide +kernel
theorem tested6202 : Done 6202 6203 := one at6202
theorem at6203 : job kept 6203 = true := by decide +kernel
theorem tested6203 : Done 6203 6204 := one at6203
theorem at6204p0 : part 6204 0 = true := by decide +kernel
theorem at6204p1 : part 6204 1 = true := by decide +kernel
theorem at6204p2 : part 6204 2 = true := by decide +kernel
theorem at6204p3 : part 6204 3 = true := by decide +kernel
theorem tested6204 : Done 6204 6205 := one (join at6204p0 at6204p1 at6204p2 at6204p3)
theorem at6205 : job kept 6205 = true := by decide +kernel
theorem tested6205 : Done 6205 6206 := one at6205
theorem at6206 : batch kept 6206 2 = true := by decide +kernel
theorem tested6206 : Done 6206 6208 := lane at6206
theorem at6208p0 : part 6208 0 = true := by decide +kernel
theorem at6208p1 : part 6208 1 = true := by decide +kernel
theorem at6208p2 : part 6208 2 = true := by decide +kernel
theorem at6208p3 : part 6208 3 = true := by decide +kernel
theorem tested6208 : Done 6208 6209 := one (join at6208p0 at6208p1 at6208p2 at6208p3)
theorem at6209 : job kept 6209 = true := by decide +kernel
theorem tested6209 : Done 6209 6210 := one at6209
theorem at6210 : job kept 6210 = true := by decide +kernel
theorem tested6210 : Done 6210 6211 := one at6210
theorem at6211 : job kept 6211 = true := by decide +kernel
theorem tested6211 : Done 6211 6212 := one at6211
theorem at6212 : batch kept 6212 2 = true := by decide +kernel
theorem tested6212 : Done 6212 6214 := lane at6212
theorem at6214 : job kept 6214 = true := by decide +kernel
theorem tested6214 : Done 6214 6215 := one at6214
theorem at6215 : job kept 6215 = true := by decide +kernel
theorem tested6215 : Done 6215 6216 := one at6215
theorem at6216 : job kept 6216 = true := by decide +kernel
theorem tested6216 : Done 6216 6217 := one at6216
theorem at6217p0 : part 6217 0 = true := by decide +kernel
theorem at6217p1 : part 6217 1 = true := by decide +kernel
theorem at6217p2 : part 6217 2 = true := by decide +kernel
theorem at6217p3 : part 6217 3 = true := by decide +kernel
theorem tested6217 : Done 6217 6218 := one (join at6217p0 at6217p1 at6217p2 at6217p3)
theorem at6218 : batch kept 6218 2 = true := by decide +kernel
theorem tested6218 : Done 6218 6220 := lane at6218
theorem at6220p0 : part 6220 0 = true := by decide +kernel
theorem at6220p1 : part 6220 1 = true := by decide +kernel
theorem at6220p2 : part 6220 2 = true := by decide +kernel
theorem at6220p3 : part 6220 3 = true := by decide +kernel
theorem tested6220 : Done 6220 6221 := one (join at6220p0 at6220p1 at6220p2 at6220p3)
theorem at6221 : batch kept 6221 2 = true := by decide +kernel
theorem tested6221 : Done 6221 6223 := lane at6221
theorem at6223 : job kept 6223 = true := by decide +kernel
theorem tested6223 : Done 6223 6224 := one at6223
theorem at6224 : job kept 6224 = true := by decide +kernel
theorem tested6224 : Done 6224 6225 := one at6224
theorem at6225p0 : part 6225 0 = true := by decide +kernel
theorem at6225p1 : part 6225 1 = true := by decide +kernel
theorem at6225p2 : part 6225 2 = true := by decide +kernel
theorem at6225p3 : part 6225 3 = true := by decide +kernel
theorem tested6225 : Done 6225 6226 := one (join at6225p0 at6225p1 at6225p2 at6225p3)
theorem at6226 : job kept 6226 = true := by decide +kernel
theorem tested6226 : Done 6226 6227 := one at6226
theorem at6227 : batch kept 6227 2 = true := by decide +kernel
theorem tested6227 : Done 6227 6229 := lane at6227
theorem at6229 : job kept 6229 = true := by decide +kernel
theorem tested6229 : Done 6229 6230 := one at6229
theorem at6230 : job kept 6230 = true := by decide +kernel
theorem tested6230 : Done 6230 6231 := one at6230
theorem at6231 : job kept 6231 = true := by decide +kernel
theorem tested6231 : Done 6231 6232 := one at6231
theorem at6232p0 : part 6232 0 = true := by decide +kernel
theorem at6232p1 : part 6232 1 = true := by decide +kernel
theorem at6232p2 : part 6232 2 = true := by decide +kernel
theorem at6232p3 : part 6232 3 = true := by decide +kernel
theorem tested6232 : Done 6232 6233 := one (join at6232p0 at6232p1 at6232p2 at6232p3)
theorem at6233 : job kept 6233 = true := by decide +kernel
theorem tested6233 : Done 6233 6234 := one at6233
theorem at6234 : job kept 6234 = true := by decide +kernel
theorem tested6234 : Done 6234 6235 := one at6234
theorem at6235 : job kept 6235 = true := by decide +kernel
theorem tested6235 : Done 6235 6236 := one at6235
theorem at6236 : job kept 6236 = true := by decide +kernel
theorem tested6236 : Done 6236 6237 := one at6236
theorem at6237 : job kept 6237 = true := by decide +kernel
theorem tested6237 : Done 6237 6238 := one at6237
theorem at6238 : job kept 6238 = true := by decide +kernel
theorem tested6238 : Done 6238 6239 := one at6238
theorem at6239 : job kept 6239 = true := by decide +kernel
theorem tested6239 : Done 6239 6240 := one at6239
theorem at6240 : job kept 6240 = true := by decide +kernel
theorem tested6240 : Done 6240 6241 := one at6240
theorem at6241p0 : part 6241 0 = true := by decide +kernel
theorem at6241p1 : part 6241 1 = true := by decide +kernel
theorem at6241p2 : part 6241 2 = true := by decide +kernel
theorem at6241p3 : part 6241 3 = true := by decide +kernel
theorem tested6241 : Done 6241 6242 := one (join at6241p0 at6241p1 at6241p2 at6241p3)
theorem at6242 : batch kept 6242 2 = true := by decide +kernel
theorem tested6242 : Done 6242 6244 := lane at6242
theorem at6244p0 : part 6244 0 = true := by decide +kernel
theorem at6244p1 : part 6244 1 = true := by decide +kernel
theorem at6244p2 : part 6244 2 = true := by decide +kernel
theorem at6244p3 : part 6244 3 = true := by decide +kernel
theorem tested6244 : Done 6244 6245 := one (join at6244p0 at6244p1 at6244p2 at6244p3)
theorem at6245 : job kept 6245 = true := by decide +kernel
theorem tested6245 : Done 6245 6246 := one at6245
theorem at6246 : job kept 6246 = true := by decide +kernel
theorem tested6246 : Done 6246 6247 := one at6246
theorem at6247 : batch kept 6247 2 = true := by decide +kernel
theorem tested6247 : Done 6247 6249 := lane at6247
theorem at6249 : job kept 6249 = true := by decide +kernel
theorem tested6249 : Done 6249 6250 := one at6249
theorem at6250p0 : part 6250 0 = true := by decide +kernel
theorem at6250p1 : part 6250 1 = true := by decide +kernel
theorem at6250p2 : part 6250 2 = true := by decide +kernel
theorem at6250p3 : part 6250 3 = true := by decide +kernel
theorem tested6250 : Done 6250 6251 := one (join at6250p0 at6250p1 at6250p2 at6250p3)
theorem at6251 : job kept 6251 = true := by decide +kernel
theorem tested6251 : Done 6251 6252 := one at6251
theorem at6252 : job kept 6252 = true := by decide +kernel
theorem tested6252 : Done 6252 6253 := one at6252
theorem at6253 : job kept 6253 = true := by decide +kernel
theorem tested6253 : Done 6253 6254 := one at6253
theorem at6254 : batch kept 6254 2 = true := by decide +kernel
theorem tested6254 : Done 6254 6256 := lane at6254
theorem at6256p0 : part 6256 0 = true := by decide +kernel
theorem at6256p1 : part 6256 1 = true := by decide +kernel
theorem at6256p2 : part 6256 2 = true := by decide +kernel
theorem at6256p3 : part 6256 3 = true := by decide +kernel
theorem tested6256 : Done 6256 6257 := one (join at6256p0 at6256p1 at6256p2 at6256p3)
theorem at6257 : job kept 6257 = true := by decide +kernel
theorem tested6257 : Done 6257 6258 := one at6257
theorem at6258 : job kept 6258 = true := by decide +kernel
theorem tested6258 : Done 6258 6259 := one at6258
theorem at6259 : job kept 6259 = true := by decide +kernel
theorem tested6259 : Done 6259 6260 := one at6259
theorem at6260 : job kept 6260 = true := by decide +kernel
theorem tested6260 : Done 6260 6261 := one at6260
theorem at6261 : job kept 6261 = true := by decide +kernel
theorem tested6261 : Done 6261 6262 := one at6261
theorem at6262 : job kept 6262 = true := by decide +kernel
theorem tested6262 : Done 6262 6263 := one at6262
theorem at6263 : job kept 6263 = true := by decide +kernel
theorem tested6263 : Done 6263 6264 := one at6263
theorem at6264p0 : part 6264 0 = true := by decide +kernel
theorem at6264p1 : part 6264 1 = true := by decide +kernel
theorem at6264p2 : part 6264 2 = true := by decide +kernel
theorem at6264p3 : part 6264 3 = true := by decide +kernel
theorem tested6264 : Done 6264 6265 := one (join at6264p0 at6264p1 at6264p2 at6264p3)
theorem at6265p0 : part 6265 0 = true := by decide +kernel
theorem at6265p1 : part 6265 1 = true := by decide +kernel
theorem at6265p2 : part 6265 2 = true := by decide +kernel
theorem at6265p3 : part 6265 3 = true := by decide +kernel
theorem tested6265 : Done 6265 6266 := one (join at6265p0 at6265p1 at6265p2 at6265p3)
theorem at6266 : batch kept 6266 2 = true := by decide +kernel
theorem tested6266 : Done 6266 6268 := lane at6266
theorem at6268 : job kept 6268 = true := by decide +kernel
theorem tested6268 : Done 6268 6269 := one at6268
theorem at6269 : job kept 6269 = true := by decide +kernel
theorem tested6269 : Done 6269 6270 := one at6269
theorem at6270 : job kept 6270 = true := by decide +kernel
theorem tested6270 : Done 6270 6271 := one at6270
theorem at6271 : job kept 6271 = true := by decide +kernel
theorem tested6271 : Done 6271 6272 := one at6271
theorem at6272 : job kept 6272 = true := by decide +kernel
theorem tested6272 : Done 6272 6273 := one at6272
theorem at6273 : job kept 6273 = true := by decide +kernel
theorem tested6273 : Done 6273 6274 := one at6273
theorem at6274p0 : part 6274 0 = true := by decide +kernel
theorem at6274p1 : part 6274 1 = true := by decide +kernel
theorem at6274p2 : part 6274 2 = true := by decide +kernel
theorem at6274p3 : part 6274 3 = true := by decide +kernel
theorem tested6274 : Done 6274 6275 := one (join at6274p0 at6274p1 at6274p2 at6274p3)
theorem at6275 : job kept 6275 = true := by decide +kernel
theorem tested6275 : Done 6275 6276 := one at6275
theorem at6276 : job kept 6276 = true := by decide +kernel
theorem tested6276 : Done 6276 6277 := one at6276
theorem at6277 : batch kept 6277 2 = true := by decide +kernel
theorem tested6277 : Done 6277 6279 := lane at6277
theorem at6279 : job kept 6279 = true := by decide +kernel
theorem tested6279 : Done 6279 6280 := one at6279
theorem at6280p0 : part 6280 0 = true := by decide +kernel
theorem at6280p1 : part 6280 1 = true := by decide +kernel
theorem at6280p2 : part 6280 2 = true := by decide +kernel
theorem at6280p3 : part 6280 3 = true := by decide +kernel
theorem tested6280 : Done 6280 6281 := one (join at6280p0 at6280p1 at6280p2 at6280p3)
theorem at6281 : job kept 6281 = true := by decide +kernel
theorem tested6281 : Done 6281 6282 := one at6281
theorem at6282 : batch kept 6282 2 = true := by decide +kernel
theorem tested6282 : Done 6282 6284 := lane at6282
theorem at6284 : job kept 6284 = true := by decide +kernel
theorem tested6284 : Done 6284 6285 := one at6284
theorem at6285 : job kept 6285 = true := by decide +kernel
theorem tested6285 : Done 6285 6286 := one at6285
theorem at6286 : job kept 6286 = true := by decide +kernel
theorem tested6286 : Done 6286 6287 := one at6286
theorem at6287 : job kept 6287 = true := by decide +kernel
theorem tested6287 : Done 6287 6288 := one at6287
theorem at6288 : job kept 6288 = true := by decide +kernel
theorem tested6288 : Done 6288 6289 := one at6288
theorem at6289p0 : part 6289 0 = true := by decide +kernel
theorem at6289p1 : part 6289 1 = true := by decide +kernel
theorem at6289p2 : part 6289 2 = true := by decide +kernel
theorem at6289p3 : part 6289 3 = true := by decide +kernel
theorem tested6289 : Done 6289 6290 := one (join at6289p0 at6289p1 at6289p2 at6289p3)
theorem at6290 : batch kept 6290 2 = true := by decide +kernel
theorem tested6290 : Done 6290 6292 := lane at6290
theorem at6292p0 : part 6292 0 = true := by decide +kernel
theorem at6292p1 : part 6292 1 = true := by decide +kernel
theorem at6292p2 : part 6292 2 = true := by decide +kernel
theorem at6292p3 : part 6292 3 = true := by decide +kernel
theorem tested6292 : Done 6292 6293 := one (join at6292p0 at6292p1 at6292p2 at6292p3)
theorem at6293 : job kept 6293 = true := by decide +kernel
theorem tested6293 : Done 6293 6294 := one at6293
theorem at6294 : job kept 6294 = true := by decide +kernel
theorem tested6294 : Done 6294 6295 := one at6294
theorem at6295 : job kept 6295 = true := by decide +kernel
theorem tested6295 : Done 6295 6296 := one at6295
theorem at6296 : job kept 6296 = true := by decide +kernel
theorem tested6296 : Done 6296 6297 := one at6296
theorem at6297 : job kept 6297 = true := by decide +kernel
theorem tested6297 : Done 6297 6298 := one at6297
theorem at6298 : job kept 6298 = true := by decide +kernel
theorem tested6298 : Done 6298 6299 := one at6298
theorem at6299 : job kept 6299 = true := by decide +kernel
theorem tested6299 : Done 6299 6300 := one at6299
theorem at6300 : job kept 6300 = true := by decide +kernel
theorem tested6300 : Done 6300 6301 := one at6300
theorem at6301 : job kept 6301 = true := by decide +kernel
theorem tested6301 : Done 6301 6302 := one at6301
theorem at6302 : batch kept 6302 2 = true := by decide +kernel
theorem tested6302 : Done 6302 6304 := lane at6302
theorem at6304p0 : part 6304 0 = true := by decide +kernel
theorem at6304p1 : part 6304 1 = true := by decide +kernel
theorem at6304p2 : part 6304 2 = true := by decide +kernel
theorem at6304p3 : part 6304 3 = true := by decide +kernel
theorem tested6304 : Done 6304 6305 := one (join at6304p0 at6304p1 at6304p2 at6304p3)
theorem at6305 : job kept 6305 = true := by decide +kernel
theorem tested6305 : Done 6305 6306 := one at6305
theorem at6306p0 : part 6306 0 = true := by decide +kernel
theorem at6306p1 : part 6306 1 = true := by decide +kernel
theorem at6306p2 : part 6306 2 = true := by decide +kernel
theorem at6306p3 : part 6306 3 = true := by decide +kernel
theorem tested6306 : Done 6306 6307 := one (join at6306p0 at6306p1 at6306p2 at6306p3)
theorem at6307 : batch kept 6307 2 = true := by decide +kernel
theorem tested6307 : Done 6307 6309 := lane at6307
theorem at6309 : job kept 6309 = true := by decide +kernel
theorem tested6309 : Done 6309 6310 := one at6309
theorem at6310 : job kept 6310 = true := by decide +kernel
theorem tested6310 : Done 6310 6311 := one at6310
theorem at6311 : batch kept 6311 2 = true := by decide +kernel
theorem tested6311 : Done 6311 6313 := lane at6311
theorem at6313p0 : part 6313 0 = true := by decide +kernel
theorem at6313p1 : part 6313 1 = true := by decide +kernel
theorem at6313p2 : part 6313 2 = true := by decide +kernel
theorem at6313p3 : part 6313 3 = true := by decide +kernel
theorem tested6313 : Done 6313 6314 := one (join at6313p0 at6313p1 at6313p2 at6313p3)
theorem at6314 : job kept 6314 = true := by decide +kernel
theorem tested6314 : Done 6314 6315 := one at6314
theorem at6315 : job kept 6315 = true := by decide +kernel
theorem tested6315 : Done 6315 6316 := one at6315
theorem at6316p0 : part 6316 0 = true := by decide +kernel
theorem at6316p1 : part 6316 1 = true := by decide +kernel
theorem at6316p2 : part 6316 2 = true := by decide +kernel
theorem at6316p3 : part 6316 3 = true := by decide +kernel
theorem tested6316 : Done 6316 6317 := one (join at6316p0 at6316p1 at6316p2 at6316p3)
theorem at6317 : batch kept 6317 2 = true := by decide +kernel
theorem tested6317 : Done 6317 6319 := lane at6317
theorem at6319 : job kept 6319 = true := by decide +kernel
theorem tested6319 : Done 6319 6320 := one at6319
theorem at6320 : job kept 6320 = true := by decide +kernel
theorem tested6320 : Done 6320 6321 := one at6320
theorem at6321p0 : part 6321 0 = true := by decide +kernel
theorem at6321p1 : part 6321 1 = true := by decide +kernel
theorem at6321p2 : part 6321 2 = true := by decide +kernel
theorem at6321p3 : part 6321 3 = true := by decide +kernel
theorem tested6321 : Done 6321 6322 := one (join at6321p0 at6321p1 at6321p2 at6321p3)
theorem at6322 : job kept 6322 = true := by decide +kernel
theorem tested6322 : Done 6322 6323 := one at6322
theorem at6323 : job kept 6323 = true := by decide +kernel
theorem tested6323 : Done 6323 6324 := one at6323
theorem at6324p0 : part 6324 0 = true := by decide +kernel
theorem at6324p1 : part 6324 1 = true := by decide +kernel
theorem at6324p2 : part 6324 2 = true := by decide +kernel
theorem at6324p3 : part 6324 3 = true := by decide +kernel
theorem tested6324 : Done 6324 6325 := one (join at6324p0 at6324p1 at6324p2 at6324p3)
theorem at6325 : job kept 6325 = true := by decide +kernel
theorem tested6325 : Done 6325 6326 := one at6325
theorem at6326 : batch kept 6326 2 = true := by decide +kernel
theorem tested6326 : Done 6326 6328 := lane at6326
theorem at6328 : job kept 6328 = true := by decide +kernel
theorem tested6328 : Done 6328 6329 := one at6328
theorem at6329 : job kept 6329 = true := by decide +kernel
theorem tested6329 : Done 6329 6330 := one at6329
theorem at6330 : job kept 6330 = true := by decide +kernel
theorem tested6330 : Done 6330 6331 := one at6330
theorem at6331 : job kept 6331 = true := by decide +kernel
theorem tested6331 : Done 6331 6332 := one at6331
theorem at6332 : batch kept 6332 2 = true := by decide +kernel
theorem tested6332 : Done 6332 6334 := lane at6332
theorem at6334p0 : part 6334 0 = true := by decide +kernel
theorem at6334p1 : part 6334 1 = true := by decide +kernel
theorem at6334p2 : part 6334 2 = true := by decide +kernel
theorem at6334p3 : part 6334 3 = true := by decide +kernel
theorem tested6334 : Done 6334 6335 := one (join at6334p0 at6334p1 at6334p2 at6334p3)
theorem at6335 : job kept 6335 = true := by decide +kernel
theorem tested6335 : Done 6335 6336 := one at6335
theorem at6336p0 : part 6336 0 = true := by decide +kernel
theorem at6336p1 : part 6336 1 = true := by decide +kernel
theorem at6336p2 : part 6336 2 = true := by decide +kernel
theorem at6336p3 : part 6336 3 = true := by decide +kernel
theorem tested6336 : Done 6336 6337 := one (join at6336p0 at6336p1 at6336p2 at6336p3)
theorem at6337p0 : part 6337 0 = true := by decide +kernel
theorem at6337p1 : part 6337 1 = true := by decide +kernel
theorem at6337p2 : part 6337 2 = true := by decide +kernel
theorem at6337p3 : part 6337 3 = true := by decide +kernel
theorem tested6337 : Done 6337 6338 := one (join at6337p0 at6337p1 at6337p2 at6337p3)
theorem at6338 : batch kept 6338 2 = true := by decide +kernel
theorem tested6338 : Done 6338 6340 := lane at6338
theorem at6340p0 : part 6340 0 = true := by decide +kernel
theorem at6340p1 : part 6340 1 = true := by decide +kernel
theorem at6340p2 : part 6340 2 = true := by decide +kernel
theorem at6340p3 : part 6340 3 = true := by decide +kernel
theorem tested6340 : Done 6340 6341 := one (join at6340p0 at6340p1 at6340p2 at6340p3)
theorem at6341 : batch kept 6341 2 = true := by decide +kernel
theorem tested6341 : Done 6341 6343 := lane at6341
theorem at6343 : job kept 6343 = true := by decide +kernel
theorem tested6343 : Done 6343 6344 := one at6343
theorem at6344 : job kept 6344 = true := by decide +kernel
theorem tested6344 : Done 6344 6345 := one at6344
theorem at6345 : job kept 6345 = true := by decide +kernel
theorem tested6345 : Done 6345 6346 := one at6345
theorem at6346 : job kept 6346 = true := by decide +kernel
theorem tested6346 : Done 6346 6347 := one at6346
theorem at6347 : job kept 6347 = true := by decide +kernel
theorem tested6347 : Done 6347 6348 := one at6347
theorem at6348 : job kept 6348 = true := by decide +kernel
theorem tested6348 : Done 6348 6349 := one at6348
theorem at6349 : job kept 6349 = true := by decide +kernel
theorem tested6349 : Done 6349 6350 := one at6349
theorem at6350 : job kept 6350 = true := by decide +kernel
theorem tested6350 : Done 6350 6351 := one at6350
theorem at6351 : job kept 6351 = true := by decide +kernel
theorem tested6351 : Done 6351 6352 := one at6351
theorem at6352 : job kept 6352 = true := by decide +kernel
theorem tested6352 : Done 6352 6353 := one at6352
theorem at6353 : job kept 6353 = true := by decide +kernel
theorem tested6353 : Done 6353 6354 := one at6353
theorem at6354 : job kept 6354 = true := by decide +kernel
theorem tested6354 : Done 6354 6355 := one at6354
theorem at6355 : job kept 6355 = true := by decide +kernel
theorem tested6355 : Done 6355 6356 := one at6355
theorem at6356 : batch kept 6356 2 = true := by decide +kernel
theorem tested6356 : Done 6356 6358 := lane at6356
theorem at6358 : job kept 6358 = true := by decide +kernel
theorem tested6358 : Done 6358 6359 := one at6358
theorem at6359 : job kept 6359 = true := by decide +kernel
theorem tested6359 : Done 6359 6360 := one at6359
theorem at6360 : job kept 6360 = true := by decide +kernel
theorem tested6360 : Done 6360 6361 := one at6360
theorem at6361p0 : part 6361 0 = true := by decide +kernel
theorem at6361p1 : part 6361 1 = true := by decide +kernel
theorem at6361p2 : part 6361 2 = true := by decide +kernel
theorem at6361p3 : part 6361 3 = true := by decide +kernel
theorem tested6361 : Done 6361 6362 := one (join at6361p0 at6361p1 at6361p2 at6361p3)
theorem at6362 : batch kept 6362 2 = true := by decide +kernel
theorem tested6362 : Done 6362 6364 := lane at6362
theorem at6364p0 : part 6364 0 = true := by decide +kernel
theorem at6364p1 : part 6364 1 = true := by decide +kernel
theorem at6364p2 : part 6364 2 = true := by decide +kernel
theorem at6364p3 : part 6364 3 = true := by decide +kernel
theorem tested6364 : Done 6364 6365 := one (join at6364p0 at6364p1 at6364p2 at6364p3)
theorem at6365 : job kept 6365 = true := by decide +kernel
theorem tested6365 : Done 6365 6366 := one at6365
theorem at6366 : job kept 6366 = true := by decide +kernel
theorem tested6366 : Done 6366 6367 := one at6366
theorem at6367 : batch kept 6367 2 = true := by decide +kernel
theorem tested6367 : Done 6367 6369 := lane at6367
theorem at6369p0 : part 6369 0 = true := by decide +kernel
theorem at6369p1 : part 6369 1 = true := by decide +kernel
theorem at6369p2 : part 6369 2 = true := by decide +kernel
theorem at6369p3 : part 6369 3 = true := by decide +kernel
theorem tested6369 : Done 6369 6370 := one (join at6369p0 at6369p1 at6369p2 at6369p3)
theorem at6370 : job kept 6370 = true := by decide +kernel
theorem tested6370 : Done 6370 6371 := one at6370
theorem at6371 : job kept 6371 = true := by decide +kernel
theorem tested6371 : Done 6371 6372 := one at6371
theorem at6372 : job kept 6372 = true := by decide +kernel
theorem tested6372 : Done 6372 6373 := one at6372
theorem at6373 : batch kept 6373 2 = true := by decide +kernel
theorem tested6373 : Done 6373 6375 := lane at6373
theorem at6375 : job kept 6375 = true := by decide +kernel
theorem tested6375 : Done 6375 6376 := one at6375
theorem at6376p0 : part 6376 0 = true := by decide +kernel
theorem at6376p1 : part 6376 1 = true := by decide +kernel
theorem at6376p2 : part 6376 2 = true := by decide +kernel
theorem at6376p3 : part 6376 3 = true := by decide +kernel
theorem tested6376 : Done 6376 6377 := one (join at6376p0 at6376p1 at6376p2 at6376p3)
theorem at6377 : job kept 6377 = true := by decide +kernel
theorem tested6377 : Done 6377 6378 := one at6377
theorem at6378 : job kept 6378 = true := by decide +kernel
theorem tested6378 : Done 6378 6379 := one at6378
theorem at6379 : job kept 6379 = true := by decide +kernel
theorem tested6379 : Done 6379 6380 := one at6379
theorem at6380 : batch kept 6380 2 = true := by decide +kernel
theorem tested6380 : Done 6380 6382 := lane at6380
theorem at6382 : job kept 6382 = true := by decide +kernel
theorem tested6382 : Done 6382 6383 := one at6382
theorem at6383 : job kept 6383 = true := by decide +kernel
theorem tested6383 : Done 6383 6384 := one at6383
theorem at6384 : job kept 6384 = true := by decide +kernel
theorem tested6384 : Done 6384 6385 := one at6384
theorem at6385p0 : part 6385 0 = true := by decide +kernel
theorem at6385p1 : part 6385 1 = true := by decide +kernel
theorem at6385p2 : part 6385 2 = true := by decide +kernel
theorem at6385p3 : part 6385 3 = true := by decide +kernel
theorem tested6385 : Done 6385 6386 := one (join at6385p0 at6385p1 at6385p2 at6385p3)

theorem page6176 : Done 6176 6386 :=
  (pair (pair (pair (pair (pair (pair (pair tested6176 tested6177) (pair tested6178 (pair tested6179 tested6180))) (pair (pair tested6181 (pair tested6182 tested6184)) (pair tested6185 (pair tested6186 tested6187)))) (pair (pair (pair tested6188 tested6189) (pair tested6190 (pair tested6191 tested6193))) (pair (pair tested6194 (pair tested6196 tested6197)) (pair tested6199 (pair tested6200 tested6201))))) (pair (pair (pair (pair tested6202 tested6203) (pair tested6204 (pair tested6205 tested6206))) (pair (pair tested6208 (pair tested6209 tested6210)) (pair tested6211 (pair tested6212 tested6214)))) (pair (pair (pair tested6215 (pair tested6216 tested6217)) (pair tested6218 (pair tested6220 tested6221))) (pair (pair tested6223 (pair tested6224 tested6225)) (pair tested6226 (pair tested6227 tested6229)))))) (pair (pair (pair (pair (pair tested6230 tested6231) (pair tested6232 (pair tested6233 tested6234))) (pair (pair tested6235 (pair tested6236 tested6237)) (pair tested6238 (pair tested6239 tested6240)))) (pair (pair (pair tested6241 tested6242) (pair tested6244 (pair tested6245 tested6246))) (pair (pair tested6247 (pair tested6249 tested6250)) (pair tested6251 (pair tested6252 tested6253))))) (pair (pair (pair (pair tested6254 tested6256) (pair tested6257 (pair tested6258 tested6259))) (pair (pair tested6260 (pair tested6261 tested6262)) (pair tested6263 (pair tested6264 tested6265)))) (pair (pair (pair tested6266 (pair tested6268 tested6269)) (pair tested6270 (pair tested6271 tested6272))) (pair (pair tested6273 (pair tested6274 tested6275)) (pair tested6276 (pair tested6277 tested6279))))))) (pair (pair (pair (pair (pair (pair tested6280 tested6281) (pair tested6282 (pair tested6284 tested6285))) (pair (pair tested6286 (pair tested6287 tested6288)) (pair tested6289 (pair tested6290 tested6292)))) (pair (pair (pair tested6293 tested6294) (pair tested6295 (pair tested6296 tested6297))) (pair (pair tested6298 (pair tested6299 tested6300)) (pair tested6301 (pair tested6302 tested6304))))) (pair (pair (pair (pair tested6305 tested6306) (pair tested6307 (pair tested6309 tested6310))) (pair (pair tested6311 (pair tested6313 tested6314)) (pair tested6315 (pair tested6316 tested6317)))) (pair (pair (pair tested6319 (pair tested6320 tested6321)) (pair tested6322 (pair tested6323 tested6324))) (pair (pair tested6325 (pair tested6326 tested6328)) (pair tested6329 (pair tested6330 tested6331)))))) (pair (pair (pair (pair (pair tested6332 tested6334) (pair tested6335 (pair tested6336 tested6337))) (pair (pair tested6338 (pair tested6340 tested6341)) (pair tested6343 (pair tested6344 tested6345)))) (pair (pair (pair tested6346 (pair tested6347 tested6348)) (pair tested6349 (pair tested6350 tested6351))) (pair (pair tested6352 (pair tested6353 tested6354)) (pair tested6355 (pair tested6356 tested6358))))) (pair (pair (pair (pair tested6359 tested6360) (pair tested6361 (pair tested6362 tested6364))) (pair (pair tested6365 (pair tested6366 tested6367)) (pair tested6369 (pair tested6370 tested6371)))) (pair (pair (pair tested6372 (pair tested6373 tested6375)) (pair tested6376 (pair tested6377 tested6378))) (pair (pair tested6379 (pair tested6380 tested6382)) (pair tested6383 (pair tested6384 tested6385))))))))

end A366724.Junco
#print axioms A366724.Junco.page6176
