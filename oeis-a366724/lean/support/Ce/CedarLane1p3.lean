import CedarSieve
namespace A366724.Cedar

def stored1p3 : List Ark.Mod := [
 ⟨5,3,0x1dadeb5⟩,
 ⟨7,2,0x1bf36e277fe1a⟩,
 ⟨11,10,0x17b3deb8bb185757be3cfd06ffb4a44⟩,
 ⟨13,11,0x1017bf3fcccdb7757c163d5cf2bd68495ae2dc0f7f6⟩,
 ⟨17,8,0x15f4661932317fad73da765a582af3d5f7ff8df3c6b72ddbe9c56a2bb39a74db5cdffdcdf⟩,
 ⟨19,3,0xb69537fe5fdf26f112bea1b2bfe354adef3dcd4367e13e8b8b0253aea4fc3dea1b2ff3cf6f1aff3c56d3fd373f⟩,
 ⟨23,18,0x1ca03960abfc8ae6beec660474950b97876ec34d3392738b548b3e2f7c23feb7d93b7a097515993d3bce7975f7b4979fa1c27793f76b147d9db032ac41fe1f2e9f407⟩,
 ⟨29,10,0xfacd33e619b51da7d9437d34a67a71308ab9df5bcf95f300f17eff42aab7e72f8e342c113adbb954d5f6e5d00a9bf0b4f8ad0585dba38819fc7cb9ecfc6915a6bf9b1a24bc88d82f4eea6ffc9386961bf4d4f1be78089e28e4baea3e695560683499452ee617f6b89e⟩,
 ⟨31,1,0x7132a254bf5593fb04d587e044a2a3e2b132687af776391aac1f5eefb60b27e7de0b6808036bf95584d73c70bb4517c38bcb69ebfc544923ad6ca20973c21f2a9c285f63ee71c600436db9ba883fa699a5ba7cd635cc93ab63eda4f577a6c59106ce0ddf01ac2e77ade8d6172b8043178cafb68eaf5c9773⟩,
 ⟨37,22,0x701e6dec68e9ef39d4468fe2c6656c9c9725cf71fbc8fb663127dc9e54d0ef70b93663127d791f6f71f9392e4b9698d1fc58ce7511d3de79b7b18e039fddd5c618b630e96736affdd076d01165c6abd4999ecfd4d0ef72b2e1a8c73896eb1f5075dd7b00443ee1cb8b56d7ea7d9af1bc67a7bf5aef19e9efcd785fa9f65c5ab7b86ebd80221f75b758fa84738970d450ef72b2a7bd4999ecf8d4d01165fba0ef6afec61d2ce0a73fbbab8c⟩,
 ⟨41,9,0x5c39997d6e5e1e887eab8e1453b7fe469e2b1f67de07ebbf5a739fd8d7c377ef87b97250553d89de356d6829f130daaadbf33f035656510fecd5358516ed70c42968f81317a3207a6ea11cfced5a839bece0cf82c8c3143da08162b49bbd91c79f732fadc5c39f7123eeeb8fb9393bedb3f6e46cafbdcfe9ab6fade5d7f3c92ffca917dd19108cd38e3ebe7494d48157f62f789a9a08678e46ee45faa7732bacdc53cfd83d855c187af21f954a69595d6defa25afd914377fc15a839bec9e7c98e22b50737d9c15a262977682648ef8ebbbe⟩,
 ⟨43,39,0x3447d5a08db5fb82cfd358067798597f4c52f4b7b21cbb3c19ae38bcb6a463d62030e5ef48f6cf0aff873a3186294aea0799179f89cfeaa52021994391a5078120e02d9b1aad90b3cc3b748a0fbaf3d307dc8cece503a2d1ddda9eceb233d152bf39ab281f9bd569c468e5d7ca816ba197faa9f0add3b2cdd7373a48d46f2dee0a92bbdae69ebbfb8cf4e1af882c81cf3f2900f9a141e30569396513539670c77844438552471c36effa24c448d490a4ca74d7fa04bdcfbf7bc838f9917180db22c852aefc9b73861bbdacb7910b376bec9e1da3362cacdd0193e0a335f06cfe89cb70ed19b165⟩,
 ⟨47,25,0x1e58ef66e1f7536607efe33023f2ad5cf9bd3d6dd7c09d99d673e2ac37ff7c80d953ede3bc73ed7841b77ede85ed4c8f4f3f155ac0d3afa9fc77ac4736b44ab85f0be61491224d17219d5232f606340c7f972f4481ac6ae8ab1d32e6e9fb05af7612070e2ee790dda707a1852ab71658b81fea3e02739f2fd922616e0b844fcaeca9394fa12aa685b8e5e383fbd99f2190f51117930f5c5694fc5e7f3b1635cc5d73f2c66e3fab9023c27e50177bd97665731d7aadf70adbdd6ccc7abd682d2c72d2d4cb18c8e92abd5218e478a161c5146233a0e1b8082731ae9ef84351b2771827e6b7a31cb006bcd888f5ff66f4704200cfe3da8b48d17977d6edb32d0f7194545fb17b685897d5273e6160b61153eaf092078⟩,
 ⟨53,5,0x16c4386b8241cf12d69147e67e28d4ddbbe4e8bb251838f787b88f47d817f46311e3300d71d14772ae1a5fdab19375b5180b217631bb733dbb1195cafef3cde989655a973a1ed110d0fb213e8ee8af87f7333a854ca5d510dc3bc0db4cb16a0f1f74b3cfba5e3279375de2481ea7a5e5788321fe27f661dc69cbca2048444f1785ffee9c4faef29ee2b7e5e9ddd0bc480a96c4f60bb3103849540ffc24cc09d3f0b7eff151239bd3fd95ec66e2ad5c5606596e714f62aa5a228b667c70bbdf16b260ac00c4e557fe33ee3c44d7a1de1c490765e482ac85fcb730f42e91383deb13ecbd0e2d5a2030e5bf084d46b1cd2b84c90408daeb9bc245d0f5e7e5c9531b5b7a9899ee470d474c10e9611d30fdd74539c778f0a37af40f9f619969737fcf44971f5a319ca0312e9723c17faa7a63ed687ec4931f58fef6ef3b8df581dd67a9b8738b7e8b91d958385fca2b3a8177d24dccce5449d5ba39afad978442c27⟩,
 ⟨59,24,0x119e48413f70578697f999fb3d7d09d349324e6475b36091629b3514d47952779f0611b516e58296f6287e6cc1b1e3d5618d0f7c902d2f6b1b79d5860ea13f7cf9804cdcc2230bbb4435b7cd6d79eda61e7ac4c12365038bccbf5e390ba3e7ac2f46a2763bef54c3e77ba643c5af69db2501a9a105fd38ac86706a9cf569cc8768cf634b9449cf0ba602f040d9ebae3078571af655592cef7b625e99bcb14be49cb0a289009bfb974b95cb6592c3eab551657063a56bfbadc4efbc799fc1fcf1058502e7b0a7db77b014f2695c07af5ab8bacc4aafaf3fc9c4d2b1179eb39848b67730beea3f886446bd69f861901a65de254c69fdceec46202fa29ce51d8ce6f948b8fe0b127ce9160fb9ce88314c6228b3159dd250aae32d16c72df6f97add8e07507a743eabebacbea8f5fa9cbdde7c1846d45ba979e2f0cec9fbe9789efefa6d42fd8f3dbdeff8d0cee637ceb57eebb9e811635fccff511e49feaa2736e393ecb23affbf29cbbacaaf908af0d25b6280f5893c9e746372d028fb2330eee7bff1df6352e87352f6b1b79d59205b27767e42194ea2e1fed03fdc5ebd419d7a3c5d5fb58ad8ebf6dbd319ac3a93bcfa308da8b⟩,
 ⟨61,21,0x1a159745d693cd17f99a3f9e7747c83ae55195027a0d99f403e93f010157149c50b8f6b156bd2e2f5b8bb9b922df21a7521287882475e7afa2743c6de154c8b9b59ee11384daec34a6c82de8012521f3bc1325f04d1fcf3ba3e41fe63fe8d3018de54a9b2aec4c42b85f4b389fc83d76f07c50011220e793896ade770846fbdc2c7f1c442f1629bc3d629df2ac86d065d995cbc3cdcb7002ec4f35fcfcadc9a5051d590ceff7370758d47fb7da3bbb40239d81c051d069bb7c243c188d3b3d6b1c7d57fc9cdb3e11ecd051f3f8dd950dfdc81e1cacdd1092bc38559c9d8f7a512d0e852c079a5d4b25011e64d3fe597be25a239a552265d85bb3bbc11908b34959195d740f8fa03f6cfa95d1654a2c2ac4bf8bcf26ec1e88bfba283f3dcc70a37376400335b81d2abed40f3eb6eadcf7a92616051e30735dd3cd8cb3d8f160b545298841fcbb092e0eda6273d972b5973beb5b89c6e8c04f52422372735438455885bea2d9b50dee74c7751e1c5e8d238d478c07dc6f82f79325c2d90279ed5c1ee9a14a42d3aa02b1f3b9857a5eebe2cace3d7f045b7ed2b250c008877beb379b4cf45ddff3b5291d7aed1a8164eb3646017ea198bdd3b3e23ae4bcc5794cc8f19c11fbd1baf8986cbe922bc7103800d55⟩,
 ⟨67,44,0x1ae6a724662f6a1b7d82091afc122f69a07ce75f3c2915c1bd78bdccbfc15ef0e2a4b6531ebf22ec0a1cdc57b90e7c4f7354cd52d39cdfb2a5edfafdf855edb6b94a6a0e2a517b997f82bde09fc766d149b6c4df55fbdf6f755972c66b6e19f222ed6fddae4fc96f8c9e15c9cdfebaeb1ddf554db2366170225a22e23d17cbf09995abb2a5fa9d5012ed5595bb11d13caf584460336823a13976dcbf66bb2f723539ba3af3348e12ca1d7f1ebade56f4dfb8c49fc7e21e9fd92fc6ce15b972ab16c2f7390495d9d0ea43a4abee8f27faff271ebf22ec8a1cd6ca55cf98f8c67ffb2c60dec67de39af0b3b014e7520d640e3b54b80a9cae04bf21b9f42fe0cb8e318a1f9939b93e32582e43a378d073b2c6c8456ecfe66ccc3e90b52f684a756abb7f6725bd014d7d17eebb66ba691853c10d9d2668e90b7735589f73daaad1fab485f09539e64807d5d826f3cbc1d9e424dac574062d43db1dfea3b5cd900cbd295dc0b15992cd094d30c3c9d6b4c07a57439ad94c7afc8bb0193eab3804d2cd95769f58b04e3fa78fb906d884cdea52d8c5778595ef4966d69fdd60c3a57065af308bfa334972ec4649b0dbc298e906f213f9597f76d56e3d14d2dd49920ac3e9f4b3c857d6f1fc6399273776539842352317d21f032e2c497a9568ffec3afed0ebd8c3fc527b0f7811545fe5f704b9de2b9462d996cd455772f130de1f090b0ed272d5935813f4c8140b66f392b1a76713cf2090d83b58c6954fe393f62545bf1016db91b5dcdd4f91ad4cd7c99f6ea6f⟩,
 ⟨71,20,0x2676b0edafe9107d9142cf7582dd1707bb0f503409bfeefb39ca6e11fb9d3005821a01583bab40103f5ae04be8dab8906aa65598ee3f91da9066bec7398c715c69ac8c619a12995232ffb710cee68a4664cb56ed490bcd9cf7b775aeda129cb6a262cd9a18c985eda912ba1f42bc31120bd2b5d86684a638ae34d646285d61f94a94a4d4a15f75671d0b22585e5d46784e99ef3e57bb08769b5be448b8947b4b17202e181bad8e108954f9c0a3cb05c9ca35773a45741738b0e6d338784d90640499ccd749a955c21a05a9bb33abc6e46a60deef9e2ff2aa06ebc7061505a2432aa88a00af59c312b7413e025e135ce22aaedaf03292d079fd4872a9f5f11d784595e2e7ddeb3d49fd941e71bd9d86ea9adc205b8fcecf9852bf88e7087fe12f6c9adc83866b1e94de19b5fbd900fdaab58f2c0cb1a22c5feaf2c93a16cb7c226c3b06facb64bf3942d4c283ca16e50714946c55229ec53d4dd43cf5b52d8ae240d9fa8be0c9dd3cab82886aa014a305ebd331e6860560bc45bb98c8c458c5b74dbb1bdad4123e744d04683d8aa4eb1b603d7b33f76ddbc34e57859dca53c58b0ca82c8ba39ee32c36f22f2ceedbf440ca9639f843efa7fa9ded9942dcaf4cdf0db7b37d1ca4b9ffe3d506cc32e5439b0a537d5b2d3323f7a7f0e027dee355899442c90bb734c97596a8f2c3934860d5a848bea7b4f74f2a8d7e5a579d2d24a723df42ebfe25b8889bed37e35d4465360d423b801b73fe958f286ceb888dbac99934acee70c5a07b002ed33eccfdc2892e91d1a0e253032dea98f551bf91dff6479d437dd833fb9454abbf0e11abd881d6a59eff3d7b84f62802f42df15fad483ac33fe1ab63dc0f72badbe59ac5dc01d94022fc5be4⟩,
 ⟨73,16,0x363ab11d14d6f21a6d82d546b350516faff7a5eb63ba7a4a8233f3d80cd3d8cab4244679a4448f58b7bf8fdf768618ef874fc44f9340fe5231c753e7aa501582754c0aa15f4ddadc34d8384be8233584b099a746b2b11171c4feee89e9b707458dbc94625bdc9a740b30f408e1facb68abcedb8e5cba1f80ccccafd85f485d602efe8de80854a08d81c8034c2ff9d8d2051105a860b9f2cfb79ff6fd7c227c533805738d6f62272ef01b462d6b2af137a20d2235acc296c20bdc7d35c91d857ea9aa8ea4c4107536255ca112b39d697ea4b1fbf122451dc27fab5602c7b1feedcfc75c2ce1d3151179ef8a6f6c8b4e71c6a9a4576448bf029f951548e0514e860ba3857d64f30d11a4c3c42e73df805f12ec302c0bb8230a9e0d5b2419664150bd196a0ed78563677b962df7bd7463ccaf00d068e5180ec844fba99ae16dcd48c88d011c7c07fb489fcbb998047f84dd207f57ed8ded1f11c65a59d41f39aea2dedb53657097f75ed56ecd964db061703b9fe36378cc9b6e5d5f298cbd05b1ceb555058412edad5501daca7f9f6b444d5df7d1d99fd7f9c64214291f47d2e74ae40d323db73d516d35c2e9d38c687d5c98c915141ea30f50cc603dd98e7f90e5cc319a2083720d8abdf53921f2732ad99ef4ddadc353aa60550af4f61b4b5ee3a59e57bf08eb9cec6e9866d22670cacf0b2815253d00625e5112d35d8130d58d480579cd296810d60a57152b8bc4d9a1441ec9fe644352e9a428b42f0b1db4fbb17af40d9deced41e699cad28910b70d8cc8d4fc1dc2b3bc5cbe563fa3e6321605a7f076a1e9f32a6d4e441af10071338ccb7398b9278b95fa2354fdad76b404fe7af349dc469b8fd87bf4374dc8dab832b5fe24e6bfaccfef151b9992324d69b7569ee696782dcf76d8c7fe441957e5f6873fb4b616a86a5b2c⟩,
 ⟨79,42,0xfc2e6bdc6e563e1b43ac35d48b164173446bafa4dbd2c115e1dc66c328eb6d603cc4766e66520e53fac68a5a24c8617e8895ce08e80d654caf85bd4b980ca596edc979ea901bb5a9a7e81763452bce5692f6b3df258f26fc3c54da6675b98c383d364d8b484da6018d28733f7048bb2d68650b411e792fc2c48c571a65a604ff58f39d371fc377d5cd1d5ae8db02af6352b3b62cf1cd9a4caaf2ed465a6aea670224e1266907ffd660ea468d15b3a88a4363edfd2cb795762507595ccdfe0de9e7253863c9235c8635947f88b680c62b8b2603f7e0f88fe69c104161312d60361eba4b00a516c2a3f789973ad2a024bbe33b79cc233393e59ed84ca512bf0bc2e973badacae3c71e9f25fc3dbdb24a732c2edde7e6c43a046b808f2ca7085b15cd8787f1aecfe11d83e30ee9bae1c699e607af0b65507e02d84eabb202b70eea1c9019f4630f727e5f82b69d71ede19a4968ca617ade318c48f714c40bfb66261b55cb44c64cd93ce1a5e2067c20f67fc329630a2d27c1b2c222c842f3b4788a52ac76253700ed1475163c47f35b92c770d050bcabec6865e9ba47a1c0851e7f02a5abb540b6e840db0bbcce58f831db6f7b97da1e60215204ddf5b5b9a4e475d8477a8d00fa1e46a44d046fdc6dc00cdff29cc6a79cb0b670e87d813908a56ea0dd803a6390475e6da4b531af926633f67608ee5935961ed62868c16d65f79c4a704c59467fc6c9cb33a917e279ff5892373a2631776af844f1daa5a1a74649bb5425249747af1b62992547015a80ad52fec39d7e524ffdc6a5383de819676b9f713f43fad4b42c65a439393ec5823f2007e978ff26db5890a601116476decefdf67cac2581ac468d7b66cfddfd28b49f0707b3fe194b1841e8a95f0de1d200614662f20b84624ad23ff3adc5dd662c47467e11fb7e0a3cec7d74f003bb5db43f576eeff22ba50de6391574ccc543e3ef8caef87d090b1fb3dba2de798862033fe10786544eb1c6b2c3bf8a77e8f726f46f3a1ea8e2b979f4a87e7b79097d86b0bfd92bdf44a9f38e838657b293d5a1de3ee2fde744065f98ba052a5aab30522d74f6c8c8131b22410caf58⟩,
 ⟨83,13,0x1275e3c507005d12c5d9ad45392dcff09911335664e366565b59b90438c4460de90a582a0853878cb89adc4c99c43c901863fac53d2fc91db5a75d3a7ace818789db417c1839e58e80d5b0fa91fb4f6d644923ddb3eb0c30ca19dfaaf94cca8d28f5eebfb93f95122739feb2a6c1b3d74e38dc7f58a371326710f24060b14300b3909e386f78cc00a5d3e22707a137898e2060e0e9f12997618c35a3e2afb418af83df654c575e6a0b32175271aa6dc5d7037d78e3b5ced113cfa91ba6a695e9f6451231ef52e32584875479b51a289736a491289bfda3d4cacbc4d0035099b18f8a722373eb1792b1e554d8eaf66cd076e38f62c3d77df680e5e5c0e873c8d1e7c8083b376349a089936081f37172d5f16aaf63e0156afccde4f404b6dfb889edf0129f0225a181483a08cf70c6625d2f8fe217ae389675f38aaffd0afd668fa319559f328f980ec0d1ef4b01f6b8aee4acef630019aa583ef748abb0589d450b6150e456eca657ccbc65c676b178465a0b2b7f3730ecd81c150357e3d35f38c77920d3fb365eadcb4ea841564ba3bae493103516c6ad3a4b1363e194266ae19df14cf5f53f077f02ffa3993d80f869b35ae7cec36fbf952695675663a2c2148c3e85e8245a8e816bdae087fe9f4e768a59580d72b2ac4a1c3827725b685ceb394d024be5b838aea77bd94bd66e4bbd330aecf9e35685c947776fffa19695c1fa416154569c9140accadbab4103f7b0cda4e0834bb5313741ecea2e1a7811a2e59ba539c954313c17ca49444a81e1a4959105305146133245bf7b83f779dd1572028e166f9f3ed3fb66130a01fd991f598255c6b042692374c7c54ff1ed657abc5c8160bf795bca2dd43a2cfeff4830df44409d76816a1b6168d2a2fb4a7aacd6fe55a83b51ec71049f3ca706c9a7ae8db68f0877bd38fba895d8f5798b385982b358fa7bfc7db2ec5acda283a4a6f6c9f648b6dc838ffcd858d1515531eaafc7fe1b36f5701856f0ef9636c3029f2e95c1a277866748d03d319b18b35cba3dec57d2077edc9e13401a0a4c288d155e5be9a76e70f3ce21a4f7834707fde8f3323fd3cd301cfc7e1f4481f4175dfcaeb0fe3dd8335587e13edb229f327c94da47e5e76ae75a4a200ca693e261b76c1ab8419077c7d356c1782dbb70a35bcd9fe08563492b4ffffbd00137190a47d1814edfa5e583a8146212afb543a3c⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p3i0 : (stored1p3.take 14).all (genuine 32 3)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p3i1 : ((stored1p3.drop 14).take 3).all (genuine 32 3)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p3i2 : ((stored1p3.drop 17).take 2).all (genuine 32 3)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p3i3 : (stored1p3.drop 19).all (genuine 32 3)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p3 : Valid 32 3 stored1p3 :=
  convert ((combine (n:=14) portion1p3i0 (combine (n:=3) portion1p3i1 (combine (n:=2) portion1p3i2 portion1p3i3))))

def hit1p3 : Ark.Hits := [
  (-1465957,-311,3),
  (-1088650,-11,3),
  (-1086787,-14,3),
  (-1033255,-26,3),
  (-1025466,-27,3),
  (-999027,-30,3),
  (-989190,-31,3),
  (-877567,-14,3),
  (-831210,-43,3),
  (-780195,-46,3),
  (-530055,-58,3),
  (-505882,-59,3),
  (-430291,-62,3),
  (-404070,-63,3),
  (-49482,-75,3),
  (50685,-78,3),
  (497433,-90,3),
  (537990,-91,3),
  (662733,-94,3),
  (702118,-75,3),
  (705338,-95,3),
  (1256534,-107,3),
  (1405853,-110,3),
  (1968909,98,3),
  (2049209,-122,3),
  (2106150,-123,3),
  (2139078,101,3),
  (2196825,102,3),
  (2280045,-126,3),
  (2339034,-127,3),
  (2410059,113,3),
  (2779174,-139,3),
  (2929725,114,3),
  (3086838,-139,3),
  (3124470,117,3),
  (3285309,-142,3),
  (3337030,69,3),
  (3949530,129,3),
  (4021613,130,3),
  (4100454,69,3),
  (4125273,-154,3),
  (4198598,-155,3),
  (4240934,133,3),
  (4315065,134,3),
  (4421645,-158,3),
  (4497018,-159,3),
  (5244573,146,3),
  (5441430,-171,3),
  (5488470,149,3),
  (5689053,-174,3),
  (6510138,161,3),
  (6598605,162,3),
  (6725625,-186,3),
  (6815334,-187,3),
  (6867078,165,3),
  (6957593,166,3),
  (7087533,-190,3),
  (7179290,-191,3),
  (8083709,178,3),
  (8320310,-203,3),
  (8376758,181,3),
  (11393313,-78,3),
  (13791009,18,3)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn652 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-652) 145=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn507 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-507) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn467 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-467) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn430 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-430) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn392 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-392) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn351 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-351) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn314 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-314) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn272 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-272) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn254 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-254) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn235 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-235) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn216 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-216) 21=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn195 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-195) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn175 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-175) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn156 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-156) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn139 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-139) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn120 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-120) 21=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn99 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-99) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn79 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-79) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn60 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-60) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn43 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-43) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn24 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-24) 21=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atn3 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) (-3) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp34 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) 34 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp73 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) 73 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp113 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) 113 36=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp149 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) 149 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp189 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) 189 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp228 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) 228 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p3atp648 : Ark.batch (row 15630000 1 3 hit1p3 stored1p3) 648 5=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p3j0 (X : Verdict) (v : ∀ y ∈ hit1p3, X y.1 y.2.1 y.2.2) : Pane 15630000 1 3 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=513) (r₀:=(-139)) (m:=792) (j:=1305)
      (stitch (l:=(-652)) (n:=380) (r₀:=(-272)) (m:=133) (j:=513)
      (stitch (l:=(-652)) (n:=222) (r₀:=(-430)) (m:=158) (j:=380)
      (stitch (l:=(-652)) (n:=145) (r₀:=(-507)) (m:=77) (j:=222)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=145) (b:=(-652)) (by decide) tested1p3 survey1p3atn652 v)
      (stitch (l:=(-507)) (n:=40) (r₀:=(-467)) (m:=37) (j:=77)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=40) (b:=(-507)) (by decide) tested1p3 survey1p3atn507 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=37) (b:=(-467)) (by decide) tested1p3 survey1p3atn467 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-430)) (n:=79) (r₀:=(-351)) (m:=79) (j:=158)
      (stitch (l:=(-430)) (n:=38) (r₀:=(-392)) (m:=41) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=38) (b:=(-430)) (by decide) tested1p3 survey1p3atn430 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=41) (b:=(-392)) (by decide) tested1p3 survey1p3atn392 v) (by decide) (by decide))
      (stitch (l:=(-351)) (n:=37) (r₀:=(-314)) (m:=42) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=37) (b:=(-351)) (by decide) tested1p3 survey1p3atn351 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=42) (b:=(-314)) (by decide) tested1p3 survey1p3atn314 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-272)) (n:=56) (r₀:=(-216)) (m:=77) (j:=133)
      (stitch (l:=(-272)) (n:=18) (r₀:=(-254)) (m:=38) (j:=56)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=18) (b:=(-272)) (by decide) tested1p3 survey1p3atn272 v)
      (stitch (l:=(-254)) (n:=19) (r₀:=(-235)) (m:=19) (j:=38)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=19) (b:=(-254)) (by decide) tested1p3 survey1p3atn254 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=19) (b:=(-235)) (by decide) tested1p3 survey1p3atn235 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-216)) (n:=41) (r₀:=(-175)) (m:=36) (j:=77)
      (stitch (l:=(-216)) (n:=21) (r₀:=(-195)) (m:=20) (j:=41)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=21) (b:=(-216)) (by decide) tested1p3 survey1p3atn216 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=20) (b:=(-195)) (by decide) tested1p3 survey1p3atn195 v) (by decide) (by decide))
      (stitch (l:=(-175)) (n:=19) (r₀:=(-156)) (m:=17) (j:=36)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=19) (b:=(-175)) (by decide) tested1p3 survey1p3atn175 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=17) (b:=(-156)) (by decide) tested1p3 survey1p3atn156 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-139)) (n:=136) (r₀:=(-3)) (m:=656) (j:=792)
      (stitch (l:=(-139)) (n:=60) (r₀:=(-79)) (m:=76) (j:=136)
      (stitch (l:=(-139)) (n:=19) (r₀:=(-120)) (m:=41) (j:=60)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=19) (b:=(-139)) (by decide) tested1p3 survey1p3atn139 v)
      (stitch (l:=(-120)) (n:=21) (r₀:=(-99)) (m:=20) (j:=41)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=21) (b:=(-120)) (by decide) tested1p3 survey1p3atn120 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=20) (b:=(-99)) (by decide) tested1p3 survey1p3atn99 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-79)) (n:=36) (r₀:=(-43)) (m:=40) (j:=76)
      (stitch (l:=(-79)) (n:=19) (r₀:=(-60)) (m:=17) (j:=36)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=19) (b:=(-79)) (by decide) tested1p3 survey1p3atn79 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=17) (b:=(-60)) (by decide) tested1p3 survey1p3atn60 v) (by decide) (by decide))
      (stitch (l:=(-43)) (n:=19) (r₀:=(-24)) (m:=21) (j:=40)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=19) (b:=(-43)) (by decide) tested1p3 survey1p3atn43 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=21) (b:=(-24)) (by decide) tested1p3 survey1p3atn24 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3)) (n:=152) (r₀:=149) (m:=504) (j:=656)
      (stitch (l:=(-3)) (n:=76) (r₀:=73) (m:=76) (j:=152)
      (stitch (l:=(-3)) (n:=37) (r₀:=34) (m:=39) (j:=76)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=37) (b:=(-3)) (by decide) tested1p3 survey1p3atn3 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=39) (b:=34) (by decide) tested1p3 survey1p3atp34 v) (by decide) (by decide))
      (stitch (l:=73) (n:=40) (r₀:=113) (m:=36) (j:=76)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=40) (b:=73) (by decide) tested1p3 survey1p3atp73 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=36) (b:=113) (by decide) tested1p3 survey1p3atp113 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=149) (n:=79) (r₀:=228) (m:=425) (j:=504)
      (stitch (l:=149) (n:=40) (r₀:=189) (m:=39) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=40) (b:=149) (by decide) tested1p3 survey1p3atp149 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=39) (b:=189) (by decide) tested1p3 survey1p3atp189 v) (by decide) (by decide))
      (stitch (l:=228) (n:=420) (r₀:=648) (m:=5) (j:=425)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=420) (b:=228) (by decide) tested1p3 survey1p3atp228 v)
      (apply_pane (h:=15630000) (g:=1) (k:=3) (n:=5) (b:=648) (by decide) tested1p3 survey1p3atp648 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p3 (X : Verdict) (v : ∀ y ∈ hit1p3, X y.1 y.2.1 y.2.2) : Strip 15630000 1 3 1 X :=
  of_pane (span1p3j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p3
