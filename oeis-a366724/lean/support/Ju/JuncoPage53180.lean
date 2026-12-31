import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at53180 : job kept 53180 = true := by decide +kernel
theorem tested53180 : Done 53180 53181 := one at53180
theorem at53181 : job kept 53181 = true := by decide +kernel
theorem tested53181 : Done 53181 53182 := one at53181
theorem at53182 : batch kept 53182 2 = true := by decide +kernel
theorem tested53182 : Done 53182 53184 := lane at53182
theorem at53184 : job kept 53184 = true := by decide +kernel
theorem tested53184 : Done 53184 53185 := one at53184
theorem at53185p0 : part 53185 0 = true := by decide +kernel
theorem at53185p1 : part 53185 1 = true := by decide +kernel
theorem at53185p2 : part 53185 2 = true := by decide +kernel
theorem at53185p3 : part 53185 3 = true := by decide +kernel
theorem tested53185 : Done 53185 53186 := one (join at53185p0 at53185p1 at53185p2 at53185p3)
theorem at53186 : batch kept 53186 2 = true := by decide +kernel
theorem tested53186 : Done 53186 53188 := lane at53186
theorem at53188p0 : part 53188 0 = true := by decide +kernel
theorem at53188p1 : part 53188 1 = true := by decide +kernel
theorem at53188p2 : part 53188 2 = true := by decide +kernel
theorem at53188p3 : part 53188 3 = true := by decide +kernel
theorem tested53188 : Done 53188 53189 := one (join at53188p0 at53188p1 at53188p2 at53188p3)
theorem at53189 : batch kept 53189 2 = true := by decide +kernel
theorem tested53189 : Done 53189 53191 := lane at53189
theorem at53191 : job kept 53191 = true := by decide +kernel
theorem tested53191 : Done 53191 53192 := one at53191
theorem at53192 : job kept 53192 = true := by decide +kernel
theorem tested53192 : Done 53192 53193 := one at53192
theorem at53193 : job kept 53193 = true := by decide +kernel
theorem tested53193 : Done 53193 53194 := one at53193
theorem at53194p0 : part 53194 0 = true := by decide +kernel
theorem at53194p1 : part 53194 1 = true := by decide +kernel
theorem at53194p2 : part 53194 2 = true := by decide +kernel
theorem at53194p3 : part 53194 3 = true := by decide +kernel
theorem tested53194 : Done 53194 53195 := one (join at53194p0 at53194p1 at53194p2 at53194p3)
theorem at53195 : job kept 53195 = true := by decide +kernel
theorem tested53195 : Done 53195 53196 := one at53195
theorem at53196 : job kept 53196 = true := by decide +kernel
theorem tested53196 : Done 53196 53197 := one at53196
theorem at53197 : batch kept 53197 2 = true := by decide +kernel
theorem tested53197 : Done 53197 53199 := lane at53197
theorem at53199 : job kept 53199 = true := by decide +kernel
theorem tested53199 : Done 53199 53200 := one at53199
theorem at53200 : job kept 53200 = true := by decide +kernel
theorem tested53200 : Done 53200 53201 := one at53200
theorem at53201 : job kept 53201 = true := by decide +kernel
theorem tested53201 : Done 53201 53202 := one at53201
theorem at53202 : job kept 53202 = true := by decide +kernel
theorem tested53202 : Done 53202 53203 := one at53202
theorem at53203 : batch kept 53203 2 = true := by decide +kernel
theorem tested53203 : Done 53203 53205 := lane at53203
theorem at53205 : job kept 53205 = true := by decide +kernel
theorem tested53205 : Done 53205 53206 := one at53205
theorem at53206p0 : part 53206 0 = true := by decide +kernel
theorem at53206p1 : part 53206 1 = true := by decide +kernel
theorem at53206p2 : part 53206 2 = true := by decide +kernel
theorem at53206p3 : part 53206 3 = true := by decide +kernel
theorem tested53206 : Done 53206 53207 := one (join at53206p0 at53206p1 at53206p2 at53206p3)
theorem at53207 : job kept 53207 = true := by decide +kernel
theorem tested53207 : Done 53207 53208 := one at53207
theorem at53208 : job kept 53208 = true := by decide +kernel
theorem tested53208 : Done 53208 53209 := one at53208
theorem at53209p0 : part 53209 0 = true := by decide +kernel
theorem at53209p1 : part 53209 1 = true := by decide +kernel
theorem at53209p2 : part 53209 2 = true := by decide +kernel
theorem at53209p3 : part 53209 3 = true := by decide +kernel
theorem tested53209 : Done 53209 53210 := one (join at53209p0 at53209p1 at53209p2 at53209p3)
theorem at53210 : batch kept 53210 2 = true := by decide +kernel
theorem tested53210 : Done 53210 53212 := lane at53210
theorem at53212 : job kept 53212 = true := by decide +kernel
theorem tested53212 : Done 53212 53213 := one at53212
theorem at53213 : job kept 53213 = true := by decide +kernel
theorem tested53213 : Done 53213 53214 := one at53213
theorem at53214 : job kept 53214 = true := by decide +kernel
theorem tested53214 : Done 53214 53215 := one at53214
theorem at53215 : job kept 53215 = true := by decide +kernel
theorem tested53215 : Done 53215 53216 := one at53215
theorem at53216 : job kept 53216 = true := by decide +kernel
theorem tested53216 : Done 53216 53217 := one at53216
theorem at53217 : job kept 53217 = true := by decide +kernel
theorem tested53217 : Done 53217 53218 := one at53217
theorem at53218 : job kept 53218 = true := by decide +kernel
theorem tested53218 : Done 53218 53219 := one at53218
theorem at53219 : job kept 53219 = true := by decide +kernel
theorem tested53219 : Done 53219 53220 := one at53219
theorem at53220 : job kept 53220 = true := by decide +kernel
theorem tested53220 : Done 53220 53221 := one at53220
theorem at53221 : job kept 53221 = true := by decide +kernel
theorem tested53221 : Done 53221 53222 := one at53221
theorem at53222 : batch kept 53222 2 = true := by decide +kernel
theorem tested53222 : Done 53222 53224 := lane at53222
theorem at53224p0 : part 53224 0 = true := by decide +kernel
theorem at53224p1 : part 53224 1 = true := by decide +kernel
theorem at53224p2 : part 53224 2 = true := by decide +kernel
theorem at53224p3 : part 53224 3 = true := by decide +kernel
theorem tested53224 : Done 53224 53225 := one (join at53224p0 at53224p1 at53224p2 at53224p3)
theorem at53225 : job kept 53225 = true := by decide +kernel
theorem tested53225 : Done 53225 53226 := one at53225
theorem at53226 : job kept 53226 = true := by decide +kernel
theorem tested53226 : Done 53226 53227 := one at53226
theorem at53227 : batch kept 53227 2 = true := by decide +kernel
theorem tested53227 : Done 53227 53229 := lane at53227
theorem at53229 : job kept 53229 = true := by decide +kernel
theorem tested53229 : Done 53229 53230 := one at53229
theorem at53230p0 : part 53230 0 = true := by decide +kernel
theorem at53230p1 : part 53230 1 = true := by decide +kernel
theorem at53230p2 : part 53230 2 = true := by decide +kernel
theorem at53230p3 : part 53230 3 = true := by decide +kernel
theorem tested53230 : Done 53230 53231 := one (join at53230p0 at53230p1 at53230p2 at53230p3)
theorem at53231 : job kept 53231 = true := by decide +kernel
theorem tested53231 : Done 53231 53232 := one at53231
theorem at53232 : job kept 53232 = true := by decide +kernel
theorem tested53232 : Done 53232 53233 := one at53232
theorem at53233 : job kept 53233 = true := by decide +kernel
theorem tested53233 : Done 53233 53234 := one at53233
theorem at53234 : batch kept 53234 2 = true := by decide +kernel
theorem tested53234 : Done 53234 53236 := lane at53234
theorem at53236p0 : part 53236 0 = true := by decide +kernel
theorem at53236p1 : part 53236 1 = true := by decide +kernel
theorem at53236p2 : part 53236 2 = true := by decide +kernel
theorem at53236p3 : part 53236 3 = true := by decide +kernel
theorem tested53236 : Done 53236 53237 := one (join at53236p0 at53236p1 at53236p2 at53236p3)
theorem at53237 : batch kept 53237 2 = true := by decide +kernel
theorem tested53237 : Done 53237 53239 := lane at53237
theorem at53239 : job kept 53239 = true := by decide +kernel
theorem tested53239 : Done 53239 53240 := one at53239
theorem at53240 : job kept 53240 = true := by decide +kernel
theorem tested53240 : Done 53240 53241 := one at53240
theorem at53241p0 : part 53241 0 = true := by decide +kernel
theorem at53241p1 : part 53241 1 = true := by decide +kernel
theorem at53241p2 : part 53241 2 = true := by decide +kernel
theorem at53241p3 : part 53241 3 = true := by decide +kernel
theorem tested53241 : Done 53241 53242 := one (join at53241p0 at53241p1 at53241p2 at53241p3)
theorem at53242 : job kept 53242 = true := by decide +kernel
theorem tested53242 : Done 53242 53243 := one at53242
theorem at53243 : job kept 53243 = true := by decide +kernel
theorem tested53243 : Done 53243 53244 := one at53243
theorem at53244p0 : part 53244 0 = true := by decide +kernel
theorem at53244p1 : part 53244 1 = true := by decide +kernel
theorem at53244p2 : part 53244 2 = true := by decide +kernel
theorem at53244p3 : part 53244 3 = true := by decide +kernel
theorem tested53244 : Done 53244 53245 := one (join at53244p0 at53244p1 at53244p2 at53244p3)
theorem at53245 : batch kept 53245 2 = true := by decide +kernel
theorem tested53245 : Done 53245 53247 := lane at53245
theorem at53247 : job kept 53247 = true := by decide +kernel
theorem tested53247 : Done 53247 53248 := one at53247
theorem at53248p0 : part 53248 0 = true := by decide +kernel
theorem at53248p1 : part 53248 1 = true := by decide +kernel
theorem at53248p2 : part 53248 2 = true := by decide +kernel
theorem at53248p3 : part 53248 3 = true := by decide +kernel
theorem tested53248 : Done 53248 53249 := one (join at53248p0 at53248p1 at53248p2 at53248p3)
theorem at53249 : job kept 53249 = true := by decide +kernel
theorem tested53249 : Done 53249 53250 := one at53249
theorem at53250 : job kept 53250 = true := by decide +kernel
theorem tested53250 : Done 53250 53251 := one at53250
theorem at53251 : job kept 53251 = true := by decide +kernel
theorem tested53251 : Done 53251 53252 := one at53251
theorem at53252 : batch kept 53252 2 = true := by decide +kernel
theorem tested53252 : Done 53252 53254 := lane at53252
theorem at53254 : job kept 53254 = true := by decide +kernel
theorem tested53254 : Done 53254 53255 := one at53254
theorem at53255 : job kept 53255 = true := by decide +kernel
theorem tested53255 : Done 53255 53256 := one at53255
theorem at53256 : job kept 53256 = true := by decide +kernel
theorem tested53256 : Done 53256 53257 := one at53256
theorem at53257p0 : part 53257 0 = true := by decide +kernel
theorem at53257p1 : part 53257 1 = true := by decide +kernel
theorem at53257p2 : part 53257 2 = true := by decide +kernel
theorem at53257p3 : part 53257 3 = true := by decide +kernel
theorem tested53257 : Done 53257 53258 := one (join at53257p0 at53257p1 at53257p2 at53257p3)
theorem at53258 : batch kept 53258 2 = true := by decide +kernel
theorem tested53258 : Done 53258 53260 := lane at53258
theorem at53260 : job kept 53260 = true := by decide +kernel
theorem tested53260 : Done 53260 53261 := one at53260
theorem at53261 : batch kept 53261 2 = true := by decide +kernel
theorem tested53261 : Done 53261 53263 := lane at53261
theorem at53263 : job kept 53263 = true := by decide +kernel
theorem tested53263 : Done 53263 53264 := one at53263
theorem at53264 : job kept 53264 = true := by decide +kernel
theorem tested53264 : Done 53264 53265 := one at53264
theorem at53265p0 : part 53265 0 = true := by decide +kernel
theorem at53265p1 : part 53265 1 = true := by decide +kernel
theorem at53265p2 : part 53265 2 = true := by decide +kernel
theorem at53265p3 : part 53265 3 = true := by decide +kernel
theorem tested53265 : Done 53265 53266 := one (join at53265p0 at53265p1 at53265p2 at53265p3)
theorem at53266 : job kept 53266 = true := by decide +kernel
theorem tested53266 : Done 53266 53267 := one at53266
theorem at53267 : job kept 53267 = true := by decide +kernel
theorem tested53267 : Done 53267 53268 := one at53267
theorem at53268 : job kept 53268 = true := by decide +kernel
theorem tested53268 : Done 53268 53269 := one at53268
theorem at53269 : job kept 53269 = true := by decide +kernel
theorem tested53269 : Done 53269 53270 := one at53269
theorem at53270 : batch kept 53270 2 = true := by decide +kernel
theorem tested53270 : Done 53270 53272 := lane at53270
theorem at53272p0 : part 53272 0 = true := by decide +kernel
theorem at53272p1 : part 53272 1 = true := by decide +kernel
theorem at53272p2 : part 53272 2 = true := by decide +kernel
theorem at53272p3 : part 53272 3 = true := by decide +kernel
theorem tested53272 : Done 53272 53273 := one (join at53272p0 at53272p1 at53272p2 at53272p3)
theorem at53273 : job kept 53273 = true := by decide +kernel
theorem tested53273 : Done 53273 53274 := one at53273
theorem at53274 : job kept 53274 = true := by decide +kernel
theorem tested53274 : Done 53274 53275 := one at53274
theorem at53275 : job kept 53275 = true := by decide +kernel
theorem tested53275 : Done 53275 53276 := one at53275
theorem at53276 : job kept 53276 = true := by decide +kernel
theorem tested53276 : Done 53276 53277 := one at53276
theorem at53277 : job kept 53277 = true := by decide +kernel
theorem tested53277 : Done 53277 53278 := one at53277
theorem at53278 : job kept 53278 = true := by decide +kernel
theorem tested53278 : Done 53278 53279 := one at53278
theorem at53279 : job kept 53279 = true := by decide +kernel
theorem tested53279 : Done 53279 53280 := one at53279
theorem at53280 : job kept 53280 = true := by decide +kernel
theorem tested53280 : Done 53280 53281 := one at53280
theorem at53281p0 : part 53281 0 = true := by decide +kernel
theorem at53281p1 : part 53281 1 = true := by decide +kernel
theorem at53281p2 : part 53281 2 = true := by decide +kernel
theorem at53281p3 : part 53281 3 = true := by decide +kernel
theorem tested53281 : Done 53281 53282 := one (join at53281p0 at53281p1 at53281p2 at53281p3)
theorem at53282 : batch kept 53282 2 = true := by decide +kernel
theorem tested53282 : Done 53282 53284 := lane at53282
theorem at53284p0 : part 53284 0 = true := by decide +kernel
theorem at53284p1 : part 53284 1 = true := by decide +kernel
theorem at53284p2 : part 53284 2 = true := by decide +kernel
theorem at53284p3 : part 53284 3 = true := by decide +kernel
theorem tested53284 : Done 53284 53285 := one (join at53284p0 at53284p1 at53284p2 at53284p3)
theorem at53285 : job kept 53285 = true := by decide +kernel
theorem tested53285 : Done 53285 53286 := one at53285
theorem at53286 : job kept 53286 = true := by decide +kernel
theorem tested53286 : Done 53286 53287 := one at53286
theorem at53287 : batch kept 53287 2 = true := by decide +kernel
theorem tested53287 : Done 53287 53289 := lane at53287
theorem at53289 : job kept 53289 = true := by decide +kernel
theorem tested53289 : Done 53289 53290 := one at53289
theorem at53290p0 : part 53290 0 = true := by decide +kernel
theorem at53290p1 : part 53290 1 = true := by decide +kernel
theorem at53290p2 : part 53290 2 = true := by decide +kernel
theorem at53290p3 : part 53290 3 = true := by decide +kernel
theorem tested53290 : Done 53290 53291 := one (join at53290p0 at53290p1 at53290p2 at53290p3)
theorem at53291 : job kept 53291 = true := by decide +kernel
theorem tested53291 : Done 53291 53292 := one at53291
theorem at53292 : job kept 53292 = true := by decide +kernel
theorem tested53292 : Done 53292 53293 := one at53292
theorem at53293 : job kept 53293 = true := by decide +kernel
theorem tested53293 : Done 53293 53294 := one at53293
theorem at53294 : batch kept 53294 2 = true := by decide +kernel
theorem tested53294 : Done 53294 53296 := lane at53294
theorem at53296p0 : part 53296 0 = true := by decide +kernel
theorem at53296p1 : part 53296 1 = true := by decide +kernel
theorem at53296p2 : part 53296 2 = true := by decide +kernel
theorem at53296p3 : part 53296 3 = true := by decide +kernel
theorem tested53296 : Done 53296 53297 := one (join at53296p0 at53296p1 at53296p2 at53296p3)
theorem at53297 : batch kept 53297 2 = true := by decide +kernel
theorem tested53297 : Done 53297 53299 := lane at53297
theorem at53299 : job kept 53299 = true := by decide +kernel
theorem tested53299 : Done 53299 53300 := one at53299
theorem at53300 : job kept 53300 = true := by decide +kernel
theorem tested53300 : Done 53300 53301 := one at53300
theorem at53301 : job kept 53301 = true := by decide +kernel
theorem tested53301 : Done 53301 53302 := one at53301
theorem at53302 : batch kept 53302 2 = true := by decide +kernel
theorem tested53302 : Done 53302 53304 := lane at53302
theorem at53304p0 : part 53304 0 = true := by decide +kernel
theorem at53304p1 : part 53304 1 = true := by decide +kernel
theorem at53304p2 : part 53304 2 = true := by decide +kernel
theorem at53304p3 : part 53304 3 = true := by decide +kernel
theorem tested53304 : Done 53304 53305 := one (join at53304p0 at53304p1 at53304p2 at53304p3)
theorem at53305p0 : part 53305 0 = true := by decide +kernel
theorem at53305p1 : part 53305 1 = true := by decide +kernel
theorem at53305p2 : part 53305 2 = true := by decide +kernel
theorem at53305p3 : part 53305 3 = true := by decide +kernel
theorem tested53305 : Done 53305 53306 := one (join at53305p0 at53305p1 at53305p2 at53305p3)
theorem at53306 : batch kept 53306 2 = true := by decide +kernel
theorem tested53306 : Done 53306 53308 := lane at53306
theorem at53308 : job kept 53308 = true := by decide +kernel
theorem tested53308 : Done 53308 53309 := one at53308
theorem at53309 : batch kept 53309 2 = true := by decide +kernel
theorem tested53309 : Done 53309 53311 := lane at53309
theorem at53311 : job kept 53311 = true := by decide +kernel
theorem tested53311 : Done 53311 53312 := one at53311
theorem at53312 : job kept 53312 = true := by decide +kernel
theorem tested53312 : Done 53312 53313 := one at53312
theorem at53313p0 : part 53313 0 = true := by decide +kernel
theorem at53313p1 : part 53313 1 = true := by decide +kernel
theorem at53313p2 : part 53313 2 = true := by decide +kernel
theorem at53313p3 : part 53313 3 = true := by decide +kernel
theorem tested53313 : Done 53313 53314 := one (join at53313p0 at53313p1 at53313p2 at53313p3)
theorem at53314p0 : part 53314 0 = true := by decide +kernel
theorem at53314p1 : part 53314 1 = true := by decide +kernel
theorem at53314p2 : part 53314 2 = true := by decide +kernel
theorem at53314p3 : part 53314 3 = true := by decide +kernel
theorem tested53314 : Done 53314 53315 := one (join at53314p0 at53314p1 at53314p2 at53314p3)
theorem at53315 : job kept 53315 = true := by decide +kernel
theorem tested53315 : Done 53315 53316 := one at53315
theorem at53316 : job kept 53316 = true := by decide +kernel
theorem tested53316 : Done 53316 53317 := one at53316
theorem at53317 : batch kept 53317 2 = true := by decide +kernel
theorem tested53317 : Done 53317 53319 := lane at53317
theorem at53319 : job kept 53319 = true := by decide +kernel
theorem tested53319 : Done 53319 53320 := one at53319
theorem at53320p0 : part 53320 0 = true := by decide +kernel
theorem at53320p1 : part 53320 1 = true := by decide +kernel
theorem at53320p2 : part 53320 2 = true := by decide +kernel
theorem at53320p3 : part 53320 3 = true := by decide +kernel
theorem tested53320 : Done 53320 53321 := one (join at53320p0 at53320p1 at53320p2 at53320p3)
theorem at53321 : job kept 53321 = true := by decide +kernel
theorem tested53321 : Done 53321 53322 := one at53321
theorem at53322 : job kept 53322 = true := by decide +kernel
theorem tested53322 : Done 53322 53323 := one at53322
theorem at53323 : batch kept 53323 2 = true := by decide +kernel
theorem tested53323 : Done 53323 53325 := lane at53323
theorem at53325 : job kept 53325 = true := by decide +kernel
theorem tested53325 : Done 53325 53326 := one at53325
theorem at53326 : job kept 53326 = true := by decide +kernel
theorem tested53326 : Done 53326 53327 := one at53326
theorem at53327 : job kept 53327 = true := by decide +kernel
theorem tested53327 : Done 53327 53328 := one at53327
theorem at53328 : job kept 53328 = true := by decide +kernel
theorem tested53328 : Done 53328 53329 := one at53328
theorem at53329p0 : part 53329 0 = true := by decide +kernel
theorem at53329p1 : part 53329 1 = true := by decide +kernel
theorem at53329p2 : part 53329 2 = true := by decide +kernel
theorem at53329p3 : part 53329 3 = true := by decide +kernel
theorem tested53329 : Done 53329 53330 := one (join at53329p0 at53329p1 at53329p2 at53329p3)
theorem at53330 : batch kept 53330 2 = true := by decide +kernel
theorem tested53330 : Done 53330 53332 := lane at53330
theorem at53332p0 : part 53332 0 = true := by decide +kernel
theorem at53332p1 : part 53332 1 = true := by decide +kernel
theorem at53332p2 : part 53332 2 = true := by decide +kernel
theorem at53332p3 : part 53332 3 = true := by decide +kernel
theorem tested53332 : Done 53332 53333 := one (join at53332p0 at53332p1 at53332p2 at53332p3)
theorem at53333 : job kept 53333 = true := by decide +kernel
theorem tested53333 : Done 53333 53334 := one at53333
theorem at53334 : job kept 53334 = true := by decide +kernel
theorem tested53334 : Done 53334 53335 := one at53334
theorem at53335 : job kept 53335 = true := by decide +kernel
theorem tested53335 : Done 53335 53336 := one at53335
theorem at53336 : job kept 53336 = true := by decide +kernel
theorem tested53336 : Done 53336 53337 := one at53336
theorem at53337 : job kept 53337 = true := by decide +kernel
theorem tested53337 : Done 53337 53338 := one at53337
theorem at53338 : job kept 53338 = true := by decide +kernel
theorem tested53338 : Done 53338 53339 := one at53338
theorem at53339 : job kept 53339 = true := by decide +kernel
theorem tested53339 : Done 53339 53340 := one at53339
theorem at53340 : job kept 53340 = true := by decide +kernel
theorem tested53340 : Done 53340 53341 := one at53340
theorem at53341 : job kept 53341 = true := by decide +kernel
theorem tested53341 : Done 53341 53342 := one at53341
theorem at53342 : batch kept 53342 2 = true := by decide +kernel
theorem tested53342 : Done 53342 53344 := lane at53342
theorem at53344p0 : part 53344 0 = true := by decide +kernel
theorem at53344p1 : part 53344 1 = true := by decide +kernel
theorem at53344p2 : part 53344 2 = true := by decide +kernel
theorem at53344p3 : part 53344 3 = true := by decide +kernel
theorem tested53344 : Done 53344 53345 := one (join at53344p0 at53344p1 at53344p2 at53344p3)
theorem at53345 : job kept 53345 = true := by decide +kernel
theorem tested53345 : Done 53345 53346 := one at53345
theorem at53346 : job kept 53346 = true := by decide +kernel
theorem tested53346 : Done 53346 53347 := one at53346
theorem at53347 : batch kept 53347 2 = true := by decide +kernel
theorem tested53347 : Done 53347 53349 := lane at53347
theorem at53349 : job kept 53349 = true := by decide +kernel
theorem tested53349 : Done 53349 53350 := one at53349
theorem at53350 : job kept 53350 = true := by decide +kernel
theorem tested53350 : Done 53350 53351 := one at53350
theorem at53351 : batch kept 53351 2 = true := by decide +kernel
theorem tested53351 : Done 53351 53353 := lane at53351
theorem at53353p0 : part 53353 0 = true := by decide +kernel
theorem at53353p1 : part 53353 1 = true := by decide +kernel
theorem at53353p2 : part 53353 2 = true := by decide +kernel
theorem at53353p3 : part 53353 3 = true := by decide +kernel
theorem tested53353 : Done 53353 53354 := one (join at53353p0 at53353p1 at53353p2 at53353p3)
theorem at53354 : batch kept 53354 2 = true := by decide +kernel
theorem tested53354 : Done 53354 53356 := lane at53354
theorem at53356p0 : part 53356 0 = true := by decide +kernel
theorem at53356p1 : part 53356 1 = true := by decide +kernel
theorem at53356p2 : part 53356 2 = true := by decide +kernel
theorem at53356p3 : part 53356 3 = true := by decide +kernel
theorem tested53356 : Done 53356 53357 := one (join at53356p0 at53356p1 at53356p2 at53356p3)
theorem at53357 : batch kept 53357 2 = true := by decide +kernel
theorem tested53357 : Done 53357 53359 := lane at53357
theorem at53359 : job kept 53359 = true := by decide +kernel
theorem tested53359 : Done 53359 53360 := one at53359
theorem at53360 : job kept 53360 = true := by decide +kernel
theorem tested53360 : Done 53360 53361 := one at53360
theorem at53361 : job kept 53361 = true := by decide +kernel
theorem tested53361 : Done 53361 53362 := one at53361
theorem at53362 : job kept 53362 = true := by decide +kernel
theorem tested53362 : Done 53362 53363 := one at53362
theorem at53363 : job kept 53363 = true := by decide +kernel
theorem tested53363 : Done 53363 53364 := one at53363
theorem at53364 : job kept 53364 = true := by decide +kernel
theorem tested53364 : Done 53364 53365 := one at53364
theorem at53365 : batch kept 53365 2 = true := by decide +kernel
theorem tested53365 : Done 53365 53367 := lane at53365
theorem at53367 : job kept 53367 = true := by decide +kernel
theorem tested53367 : Done 53367 53368 := one at53367
theorem at53368 : job kept 53368 = true := by decide +kernel
theorem tested53368 : Done 53368 53369 := one at53368
theorem at53369 : job kept 53369 = true := by decide +kernel
theorem tested53369 : Done 53369 53370 := one at53369
theorem at53370 : job kept 53370 = true := by decide +kernel
theorem tested53370 : Done 53370 53371 := one at53370
theorem at53371 : job kept 53371 = true := by decide +kernel
theorem tested53371 : Done 53371 53372 := one at53371
theorem at53372 : batch kept 53372 2 = true := by decide +kernel
theorem tested53372 : Done 53372 53374 := lane at53372
theorem at53374p0 : part 53374 0 = true := by decide +kernel
theorem at53374p1 : part 53374 1 = true := by decide +kernel
theorem at53374p2 : part 53374 2 = true := by decide +kernel
theorem at53374p3 : part 53374 3 = true := by decide +kernel
theorem tested53374 : Done 53374 53375 := one (join at53374p0 at53374p1 at53374p2 at53374p3)
theorem at53375 : job kept 53375 = true := by decide +kernel
theorem tested53375 : Done 53375 53376 := one at53375
theorem at53376p0 : part 53376 0 = true := by decide +kernel
theorem at53376p1 : part 53376 1 = true := by decide +kernel
theorem at53376p2 : part 53376 2 = true := by decide +kernel
theorem at53376p3 : part 53376 3 = true := by decide +kernel
theorem tested53376 : Done 53376 53377 := one (join at53376p0 at53376p1 at53376p2 at53376p3)
theorem at53377p0 : part 53377 0 = true := by decide +kernel
theorem at53377p1 : part 53377 1 = true := by decide +kernel
theorem at53377p2 : part 53377 2 = true := by decide +kernel
theorem at53377p3 : part 53377 3 = true := by decide +kernel
theorem tested53377 : Done 53377 53378 := one (join at53377p0 at53377p1 at53377p2 at53377p3)
theorem at53378 : batch kept 53378 2 = true := by decide +kernel
theorem tested53378 : Done 53378 53380 := lane at53378
theorem at53380p0 : part 53380 0 = true := by decide +kernel
theorem at53380p1 : part 53380 1 = true := by decide +kernel
theorem at53380p2 : part 53380 2 = true := by decide +kernel
theorem at53380p3 : part 53380 3 = true := by decide +kernel
theorem tested53380 : Done 53380 53381 := one (join at53380p0 at53380p1 at53380p2 at53380p3)
theorem at53381 : batch kept 53381 2 = true := by decide +kernel
theorem tested53381 : Done 53381 53383 := lane at53381
theorem at53383 : job kept 53383 = true := by decide +kernel
theorem tested53383 : Done 53383 53384 := one at53383
theorem at53384 : job kept 53384 = true := by decide +kernel
theorem tested53384 : Done 53384 53385 := one at53384
theorem at53385 : job kept 53385 = true := by decide +kernel
theorem tested53385 : Done 53385 53386 := one at53385
theorem at53386 : job kept 53386 = true := by decide +kernel
theorem tested53386 : Done 53386 53387 := one at53386
theorem at53387 : job kept 53387 = true := by decide +kernel
theorem tested53387 : Done 53387 53388 := one at53387
theorem at53388 : job kept 53388 = true := by decide +kernel
theorem tested53388 : Done 53388 53389 := one at53388
theorem at53389 : job kept 53389 = true := by decide +kernel
theorem tested53389 : Done 53389 53390 := one at53389
theorem at53390 : job kept 53390 = true := by decide +kernel
theorem tested53390 : Done 53390 53391 := one at53390
theorem at53391 : job kept 53391 = true := by decide +kernel
theorem tested53391 : Done 53391 53392 := one at53391
theorem at53392 : job kept 53392 = true := by decide +kernel
theorem tested53392 : Done 53392 53393 := one at53392
theorem at53393 : job kept 53393 = true := by decide +kernel
theorem tested53393 : Done 53393 53394 := one at53393
theorem at53394 : job kept 53394 = true := by decide +kernel
theorem tested53394 : Done 53394 53395 := one at53394
theorem at53395 : job kept 53395 = true := by decide +kernel
theorem tested53395 : Done 53395 53396 := one at53395
theorem at53396 : batch kept 53396 2 = true := by decide +kernel
theorem tested53396 : Done 53396 53398 := lane at53396
theorem at53398 : job kept 53398 = true := by decide +kernel
theorem tested53398 : Done 53398 53399 := one at53398
theorem at53399 : job kept 53399 = true := by decide +kernel
theorem tested53399 : Done 53399 53400 := one at53399
theorem at53400 : job kept 53400 = true := by decide +kernel
theorem tested53400 : Done 53400 53401 := one at53400
theorem at53401p0 : part 53401 0 = true := by decide +kernel
theorem at53401p1 : part 53401 1 = true := by decide +kernel
theorem at53401p2 : part 53401 2 = true := by decide +kernel
theorem at53401p3 : part 53401 3 = true := by decide +kernel
theorem tested53401 : Done 53401 53402 := one (join at53401p0 at53401p1 at53401p2 at53401p3)
theorem at53402 : batch kept 53402 2 = true := by decide +kernel
theorem tested53402 : Done 53402 53404 := lane at53402
theorem at53404p0 : part 53404 0 = true := by decide +kernel
theorem at53404p1 : part 53404 1 = true := by decide +kernel
theorem at53404p2 : part 53404 2 = true := by decide +kernel
theorem at53404p3 : part 53404 3 = true := by decide +kernel
theorem tested53404 : Done 53404 53405 := one (join at53404p0 at53404p1 at53404p2 at53404p3)
theorem at53405 : job kept 53405 = true := by decide +kernel
theorem tested53405 : Done 53405 53406 := one at53405
theorem at53406 : job kept 53406 = true := by decide +kernel
theorem tested53406 : Done 53406 53407 := one at53406
theorem at53407 : batch kept 53407 2 = true := by decide +kernel
theorem tested53407 : Done 53407 53409 := lane at53407
theorem at53409p0 : part 53409 0 = true := by decide +kernel
theorem at53409p1 : part 53409 1 = true := by decide +kernel
theorem at53409p2 : part 53409 2 = true := by decide +kernel
theorem at53409p3 : part 53409 3 = true := by decide +kernel
theorem tested53409 : Done 53409 53410 := one (join at53409p0 at53409p1 at53409p2 at53409p3)
theorem at53410 : job kept 53410 = true := by decide +kernel
theorem tested53410 : Done 53410 53411 := one at53410

theorem page53180 : Done 53180 53411 :=
  (pair (pair (pair (pair (pair (pair (pair tested53180 (pair tested53181 tested53182)) (pair tested53184 (pair tested53185 tested53186))) (pair (pair tested53188 (pair tested53189 tested53191)) (pair tested53192 (pair tested53193 tested53194)))) (pair (pair (pair tested53195 (pair tested53196 tested53197)) (pair tested53199 (pair tested53200 tested53201))) (pair (pair tested53202 (pair tested53203 tested53205)) (pair tested53206 (pair tested53207 tested53208))))) (pair (pair (pair (pair tested53209 (pair tested53210 tested53212)) (pair tested53213 (pair tested53214 tested53215))) (pair (pair tested53216 (pair tested53217 tested53218)) (pair tested53219 (pair tested53220 tested53221)))) (pair (pair (pair tested53222 (pair tested53224 tested53225)) (pair tested53226 (pair tested53227 tested53229))) (pair (pair tested53230 (pair tested53231 tested53232)) (pair tested53233 (pair tested53234 tested53236)))))) (pair (pair (pair (pair (pair tested53237 (pair tested53239 tested53240)) (pair tested53241 (pair tested53242 tested53243))) (pair (pair tested53244 (pair tested53245 tested53247)) (pair tested53248 (pair tested53249 tested53250)))) (pair (pair (pair tested53251 (pair tested53252 tested53254)) (pair tested53255 (pair tested53256 tested53257))) (pair (pair tested53258 (pair tested53260 tested53261)) (pair tested53263 (pair tested53264 tested53265))))) (pair (pair (pair (pair tested53266 (pair tested53267 tested53268)) (pair tested53269 (pair tested53270 tested53272))) (pair (pair tested53273 (pair tested53274 tested53275)) (pair tested53276 (pair tested53277 tested53278)))) (pair (pair (pair tested53279 (pair tested53280 tested53281)) (pair tested53282 (pair tested53284 tested53285))) (pair (pair tested53286 (pair tested53287 tested53289)) (pair (pair tested53290 tested53291) (pair tested53292 tested53293))))))) (pair (pair (pair (pair (pair (pair tested53294 (pair tested53296 tested53297)) (pair tested53299 (pair tested53300 tested53301))) (pair (pair tested53302 (pair tested53304 tested53305)) (pair tested53306 (pair tested53308 tested53309)))) (pair (pair (pair tested53311 (pair tested53312 tested53313)) (pair tested53314 (pair tested53315 tested53316))) (pair (pair tested53317 (pair tested53319 tested53320)) (pair tested53321 (pair tested53322 tested53323))))) (pair (pair (pair (pair tested53325 (pair tested53326 tested53327)) (pair tested53328 (pair tested53329 tested53330))) (pair (pair tested53332 (pair tested53333 tested53334)) (pair tested53335 (pair tested53336 tested53337)))) (pair (pair (pair tested53338 (pair tested53339 tested53340)) (pair tested53341 (pair tested53342 tested53344))) (pair (pair tested53345 (pair tested53346 tested53347)) (pair tested53349 (pair tested53350 tested53351)))))) (pair (pair (pair (pair (pair tested53353 (pair tested53354 tested53356)) (pair tested53357 (pair tested53359 tested53360))) (pair (pair tested53361 (pair tested53362 tested53363)) (pair tested53364 (pair tested53365 tested53367)))) (pair (pair (pair tested53368 (pair tested53369 tested53370)) (pair tested53371 (pair tested53372 tested53374))) (pair (pair tested53375 (pair tested53376 tested53377)) (pair tested53378 (pair tested53380 tested53381))))) (pair (pair (pair (pair tested53383 (pair tested53384 tested53385)) (pair tested53386 (pair tested53387 tested53388))) (pair (pair tested53389 (pair tested53390 tested53391)) (pair tested53392 (pair tested53393 tested53394)))) (pair (pair (pair tested53395 (pair tested53396 tested53398)) (pair tested53399 (pair tested53400 tested53401))) (pair (pair tested53402 (pair tested53404 tested53405)) (pair (pair tested53406 tested53407) (pair tested53409 tested53410))))))))

end A366724.Junco
#print axioms A366724.Junco.page53180
