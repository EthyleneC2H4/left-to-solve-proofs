import CedarSieve
namespace A366724.Cedar

def stored3n7 : List Ark.Mod := [
 ⟨5,1,0xe7b9de⟩,
 ⟨7,3,0x191c6d95afce9⟩,
 ⟨11,7,0x2df97ebdbb93532d1dbdbfe44ef502⟩,
 ⟨13,8,0x1d9209fb188d85252f75752f36df548f7bc60e81241⟩,
 ⟨17,14,0x749745fa3f5beecf2e8b0632db855329e367dfce92c55fc3790f9d2eb12cb4fd38f2aa38⟩,
 ⟨19,1,0x15e127c0b973635b955d4065adeed0fa8c0fc9e20bdf7e1f6d6933ed6f9b0ad7b8851a8b5e6e3d488ffbd3d4b68⟩,
 ⟨23,6,0x9348a75f4a65ed93afa9f12c157f9f800f7a5a9fbf38f3b6591f95cee82b39251727b1c637010cba7ce96fb09d1363c63ca3aca66e5bdad4ea3cf2bd3fc37a36ad0b⟩,
 ⟨29,13,0x117cf0fadecf5aeb7d2ec958e4be5cd384c01b5c95aac703d4aac78cde419d1bd9d6f3f0c9bce7a39b6c14353ac9eed9918186598bf07a3dfcbcd0232d2d1cac4d696af9c49552696ce313da4eda3fb2380dc37adb0ebd890b51a9ddf0be7d739fe30b6c2f14ef76ae⟩,
 ⟨31,21,0x108655139515509d7eea9ee022bbe2471a6e8aee68d97042ac2e7081a6444bb499ce69f5623e329f71578ee2dbea642ba269c5d5c1f7687017fa6d723f8311a7200d2c0b902a3278c5ab8602887ad03c96d1fcd6e3efaf0f4b8431deef84cf7832a823d28391c7bdfa2da340f223025acca26a506a7893890⟩,
 ⟨37,32,0x5b8d4fab9f71f35ade89efc77b7dbb86344ea13b81585f7223c2cae32b8e44787e13b81585dc31a2756f1dedf13db5bdf71f3792dc6a7d569beccf35b7529ff5ecbbdc2ca995b61986db5e7e6e07e82d1b7e661300fd362e13e4faa0e2cb8d4d01b67ae6f64ade5b78dc2abf9c88d7a1dee1654fce446baade3705bcb6c9b67ae6f165c6a680f93ea83c27a6c59300e664168dbf579f9b81f6c330db55c2ca9a5defaf6dd4a7f6d37d99e6⟩,
 ⟨41,3,0x1b14b4ec62434a7ae191c42801dcd9cbdd7d137abbfb3891bcebd27e1b2010dd5f3e97a33f940f4b64e19ed5e7f0f12948d2aa5af8d9263ea4606314f9470b883bccb74bf8c9263e94e43677fed7783f2f6a7389e0a730b0726e0cff56b6bc4a3cfed7a4528fc57d2172acb7b6135370858f37928accc61f5815bceb9efbce8fc49eeb8ddc2cda14ee729bd4af8e9263704c96e3e5f00c8e361a34c3db4270aed7b8eaa3c5cca1807cff5815bce30d4a730d1567e6af2be878876549c505f5fd8f97c5276a7cbd56337807e902683c8e74339⟩,
 ⟨43,13,0xe59170db7501b2c545406c612f613aed91f9e899e26d9283f92de0e1c8c04f950d3c2beef27d27b3d2bd149cb70213ac6f9f52d8d35aab5bfbccc0b924b034895d6ba2bf8bf70882bc34e362c5c1ccf2abe21c2d8eebb8c39a72b0ff462bfea66c12455438cbcbda1971eea03fcdf6ca824c3193df1ca780cf6060a8dab12fc874306fc098f746b40ef0edcd190043c7c1c7af48103be76aa9efcd75d8abbc37f1f946a4fe891bef03b6bc0043f1cbf8efe95712fdd2b4bbe33abcd9a928f8432cde542e22ed0f5ba06128a3f36d0c8f4bd866e9b776f0032bac801cf1abdfe101b0007f9bed95⟩,
 ⟨47,24,0xa2cfb0e37c2a9d64bbde2e9729ee69a66c2809b37f59a655a28f48c4b943253ef6477417615af57e9331ccf64df9afe728c8877d833b92be2f3f383bd2249331401989c76a04dd5b69d0e8aed3f6b6042d46109289d8f4763df086a36ceac9635cc60ee63885d11cc15921d31ed30374520b308eda6cb4d4df65499b29b35bdd13bc498fcdee6e0d41451911fb6265c1a0daf75051bca31c03adc7e6e8b25d6ad0c1490913056a429786e6a6bfc27f9ba14e08fedb18e5f5192a4f60d6a48d3ab34e68d1bc9b85f1db6faa47892ef9e869698bb5f38d75565b0ca45c2fc980812b23b895acd440f2308875cb031a063fc921b13e7449bbdb9fb5165847b59736983ece399543233488d5b40469353038efadfb29⟩,
 ⟨53,37,0xe33b6752b9ce16ba2780273060d69b2bb49201805a3a0f997fe733ca101bb2f04f83315045eb92145d192f818d679a8a229d9d285ff58ce7b168bf3df994f81ef9a7909257a13cc36d6ffafbc22ea7c922c6da3ae758e1bb5528176a38fa794f5d4a23fe232025a1da2f48d54a8ea7e6dba51b635856d536a9efe60ff3648294c11fa8a3feec85f478084fb42f9b1bc6f48ed656037a1459cabb25a682fa9ec2ef2cad67309dc6001a092197bb4315d489bbd77db4f2b2b43bd40fff48a0890d57b463eff9d0f5cab381e71d0ddb913bf2de4cd827476a5571f575054847c5f7bd2ff0ea63d5f6d9dde1c33f2abfbe88766b73c65f09d56d96020fe40ebb4e5bae06788d88d88e3cf18391da920f0f65a1b1cf3b5ea6ff36196ff44838c8bb55082d47c0a17fd37f3e42a266b642d30c6bbc6bd4bff8397d9f10d6b3abc92c4fb3dcede94e6d8c4146705186a8cc90ce742bbd186b07f476622f3e18f0f86b⟩,
 ⟨59,8,0x4ef3e0ca36a2dd40a4f125a7ef4764083d38dc3e6eeb7edaf56f228a25de9afa64d72edf8e03e7d7ef996e537e9db2501a9a1050cec27badd0012875d9223dc8776cbc66dd5c2faab0085d30178206c9cf72eb21bbab546a372942df53523842698e2a7f605e50de6b9cd30be19e04bd58f132faef61a22e5ce49e2ffc749e7d22d4c17025cacc895672e07f580796d944772e6da90975c02b40b75509761681b0a567ee3246dca372b0c236a2ddc9de7d1054ad1cfcbdc487b46008b1f8cfeb11ee27165186bbd355125fe8d9c7795a0bc99ef07b7b81aee5d86ce310a05be75abf75dcf6a4d288874553c2a07c4f498fa09dff9cb6df81f0b37bbae041e9c6e1f3fade7adb4371d67a0f6d467a2aca63ff3d039dc8932ceca7023031785e116f96133bf2e6d8cc62903850cf1f150b1b5e50196c0a57fe8cf68d338c555ffe78f3887f4f68c242aa6e043868c958bec130c5212bc4dbf76e4f479eb89d9dc3756dad67e42e79ab591123b29bb2c7dad16d7e2958e8fe2de6ca5ecde317d7807b8c3872815568a8ca60aa3fe210e3cb45c8bf9dd262f46a2763bef54c1d41e9d0faafc712ff32c9ada5ccc88da8b752779f06⟩,
 ⟨61,7,0x144c4868482a791ca965f454ce3486744884d2e3549456b7492eb70ee94ad6bb08a32b4996855359f7356b15a5c6c61ce004d7024fca9654c19b908efe4eb28d32f701197e3ae2e65fbd93b798a7f5073511a2ebdb3dfec6797ec3a176466346a2c4f4c47cb33da12f416cfe786b1be817ffc082e4f875fb1bb6034a9c45e5a4631bdbc87dcd745333424365eae106398072b086684a942e56a2d540b2e06e23f570182db9232814ce7525b303cd61e12a7614a7796c29e8844d3532146bf0ab2857d3a919945bfaebf940e1c4cf7d76abc6284127fa382fc0fa5406c95a292f154066f017c062ec723b5afb935aba18f345eaf90f92d6b770a979ebacdca86fee40f0e0220a974023ea9d4ad8b4aa448e227707417fae7814cf8da41f5b835410802694c88c2f17f2167e47d0939b71735f3d41de33bd50874a354f013848ad87120750d76e6076ff842af731ee0af3bcd1ed93a869d2aaf37128a04c8e16db835410806d20f8536718a98e33d32ecca97360dda7fa86d8512848d7dcf8b66d438ab10b7d63874f78f12cf327bdd5c2dac9c2ec85a452f7f80d285c3710933e04c74a741bc50f1155b4843a09ccee5ab78dc5214160c7bf4b433137382b4dcf2b58cecc40d6d5b0c928ade7b2ee43d57de⟩,
 ⟨67,37,0x7acedf7efe758818fe9de1b725a1bb8db61a6d76c654dbae63abed494b73b1a5d34c46b4bbd093bded6a1b2ce905f7d657bbbde90f1b1a85dea5d2c0421f9ad42da64ad3877d45c150315215a301751ad9211bc08569f6f47da37dae75b71f7bba4eb1bc8b604d876ee5cd07488abd9ec512f92fcede12cb1672aa53ea4f8fb81b542b5bf87d0afcb06f8ffd8aefa1f9a4e1febef1be36e89faf394dace140f194dace140dd13f4394e91f26e06b5b03b69de59a2f94162f3c36ddce8a52f756e47a1c21418fb0af7437b01b9a1eb38f7cfcff1b7729307e53ed3ac28af2eddc011d79e81271f0b2618d303a164733b275848600b279762c765ff63a07fdf5e556af3a94dace140dd13f5e33096afc12679ca90f870a290d48d93dea801337755ed197e1a0bdceff35bd0ef03349845b62eab4ebc136ad29dcdb90846de82e9aabed494b73b1a4920eaee22a7edb6c3ca8e0aeb777fa46bf481d4e54077cec276b955352277162bff248e158868fd574a74b270765383d1a3d617175e617fd95e39b07d58cf4db3f2ff1896a4f54c1207dc838a81fd5d7ff26c03f6bfe890d19e7973c9783fa8055296d67692865a893da67072a00b1f365ba804aa1a1db396c766f3deeef2ae6760933ac47ffc9d9c9d43c98fb49dbafe2cf8cfe63aba4e04e6ed47eb15c27cff7c90727d56bd1d6bcfc6c3b0a5d0ebfd419c8e154027adf7c7e350e88c32c470ee9519af33eadd641e6265ea72e7dd19d9a49c80b4557ad02bbb002019f9d8aa95afd26435b539e1dbf⟩,
 ⟨71,54,0x362434f16e7b7eb0f133373486513e0b18de7f5ff0bba4aa75572e3d651218533f7a5ae4e74fc7ecdc34ff3a922a04c619ad9223c974e8ed16dd2cfcd6e32872de2de1bd8d19b22544e70cc028c82ef25368cf8fe136d8279724e4bc0e4f169a4aaab0b526b77a3f4c4e117ab77b968c937ecf1a6cab3e9cd5d5e0dd7f8372968238080ee84b355a287c836bf46b460fbddc7288e422d76964749c62d804884a38bef0ac06e11bae772c658bf4fecc6a4603aa4d3762776d762d5fdcd825c7d445a2fa7657457335f512a7d6b304355e1b36970dc19b8a2e3c5e2e7ec5155dcb7090d331673330937e4f6f9529eeaabcbcc3b8b86c06ecb1a541b223fb3116c17bba949e7ac138af691e21cc17145072331ca2e987efb411e8e2e4ef7a6655fad626ed37e982126a2b3677db4226e91b785f4decdc1931a41e5c828b9d12ed60b05c138fbcd94e114713b463898dd0721baeac8c6f0350a45e5e2b217c9a3f1cd0215c994d850558a976e0d5f6069ee6bf6e9377195615b283c1e850b805a08e0203ba3fc1b95379b90b6afa5ec32f797cd6c587173b8b3c183ce9d67cb68669530ab29f4679efc3beb61035a081e2333639bb14eccb5cec7a6dbe120c3dca0eab4e80d5f4770506ab1ed44bbc348db241832fb5df915103b8290836dc55ae890a624db4bbdfa2cad4ac717479726c06d82bdc5938e867ccc1d7c3ca048625c34f6e4d1a914cc418227452f98d5b66bf4d6437eb2e0faa82386b548ae0a176e9f8f477679498d9e061a33be032e1ffdd64cc9a56773862cce10772ccac3aff7e706f6761baa6b7080f3b2f98bde9a4ba4518ebf20296de034e4d2a870fefd750e4d9e3dafa566abbcd8ef1df082cdb450b00fe6c186c⟩,
 ⟨73,54,0x34b0736636c3217dd6d63273761f9c5f86fb901965f14cee5b0d952d7568ee0247fce915712a3310c6fc860fce73276e2b1743b6a3baec0d030b560f2a1883b8c38694e58bb11cd20993258a6aa8c9fe2596c1ae5faed523f6931f30cf26bea1c5d062c463db151501020590bdeb1d915c98d93d5aac1f74a803861949692a51bf739815e4791cfcf8b632f9be7b4560b646c34b0736636c3217ddc7a4a02ecf42e47052ea148ff6099c331512126f207eb5d1f444a2a587125796ad2cce510f29fe1a87f1aa4184ac7f4d97a01f5db4945cda6a68fc823bcfc7e36efbfd5203668188670d78803899c61b5391036159f3474b015838491a9de7485a47942c92d70cefb65a57b519cce742fcdcd14c0dbcdc88f5f683d7703184a89259dcffcfc1e1b1d6dce9850ba845ba8b36bc45075d7eec79f923804bf62d874b6c4114d48e322bda9f50538805b96675534415c527080d2c48d4c1c7771a0ef5d44c33e77a44eb3e3bce168f6ae8ddeae61654cff1d2aad59fbf1193a0d190552a670d09d01818af39e1fcfd0549ef000a2f2e183ebf336a84bf580f9cc5e9568df8f02f28fe1f7e19a8b3142caf648fd395528854932cebc45e5447d14420cab0ddfdca08fa1c701a49d197b67a467622c2262f0c170e81ec04b0e3dc5995d4645bae98b7c8fbd5735d41dc9e8bb0fbdab7a898e25011ca0afb6352d61feb758f2cb69136686450fe2680b6c8f6ab128617a5f0a9ba5941a256c847b53627de0889c64ba81de4e500ece440018ce766c74cf74b030c65657be61cfbd402e8f9181bc9cd67e18e4e75ca7323f43744ee234dc7ec3d94c8f641a57639eed15439c42c072be488d22cfb8ab80443f7fe7e8899bbc9376a6c2dcca504c2c0699c43c4d67876c300c712c8d7a6ea9a06e89771c67c568558bd8c81d78852c99f⟩,
 ⟨79,14,0x48d95736758147d9d32be2962dfd1d380811748c2518254be7ebae22c5d46fa7564b6ec11a5e5f19355536e29357fb83e6486b58a4505c2fa40ea9d72394380a21ee709695d3bdedb7183e34e67ba03f597ccac2ecc323d027f5f86528e23f8f26c467769ed548845242eb044102dbdbb36c230e6467606cc4ea093f1885dfee43e745c4b7ef86e7a8fa1760a0f1bcf1e6e17029f6726edf79a853893736039f05829b87bdf76d6baab8f66226ccc56fc9cf6c3881c4d111a6a9281b5705e47f13646f086d3dc57c6be46a39c0b1368150f8d735ed78804be8e067db3f734771e42c0d694b6d6fad70d1a0285cb1152de7a336d8d97bf47e6958becbb09708b4553d83e005bf8939ffae7e2e15fbbf4d1c19f98ea76b414d8ac94fd92676051c3beb3c093e6de3a058c72694b879c39bd0e70f3f836286b239b004a91fccc93ef9b6216af8b6152e81c2b882420b47695a5fb09f86d67a1a07f2a815b23b19cbe9ec18804eb9550acdee61d81db96d84172327c75a71a38816477dfb8eb8134ca9be1e76d9a34ed9a7b640fdb61f1cd8f3e6c8e96dabc91d2fbdbee2bc7e8a48b2f403d93cb2a40c4fc729d50e5d037688249fb2966630f9d15a8d4a3f6aad43d58274155dcda5c91f76440970d32f36be667afe2bb0abb59746e52a9ec30339830a883997612e1168a1f9a562f946b4ba8931951aaf3c63eea844e10c68662e1c96d515aa6ec4149b1ebb99d59507679760310b91db9e58d9e1c8eade0a87ae94ad31a735f176657f82a880e21c7cfb1b5619fd07b6ff23d3a8003183a7e60df6b59be237344a7f278516d37df4f6768b6deecc9d6d9ad10cd75305f883cfcccf680396539eabc9c4b69cc26ae7fa87dc80eb23529561f1e14ca0748994517d3cb80c83d23aef1a21ce54a61a2fe0dcb4eb20e45e1ef78394ac77fe494fd739e68a971681ca8a0ec3ede6cadf745f18338afd03493b17b052a5989f598fd59611a4f76f2bfb420bbc86950e3ed389bf115a3120668ce801eaf89a80d1548927db8af444a130f6851ba50125063c685789aed58ee39e0779d74efdc44d3dfd91a4af8b46a4807074b8aa5aac⟩,
 ⟨83,32,0xd9151f4adbc0be1b3026fe370dc25e572016ea14374af0781b626bc11e579bb1a3a4bd0455c7c168fca6a00e14db6f41e4920db4965207783090a233d6d7647ccb946d9acf9f9659845daca3d1f465fdc935c1015ed1a59b574f5de27abd1af98d8ace1bdaf109177c68ba8c87d1373522d365297bd0bcb99ecf8adde3f4b0deb5020d606b48a61ea814bb1e39228c0b04aaa50595d9863439793b2a66855d2af9a15223c6082e60d3b9d6aa023a241dcb4c88e47a5d667e605c7ae32297c1cb97242a79a2da2aa02b067e14bae2c159a766941c2594080e7fc59088476c1a9fcaad04e61e09c9e700ab1ad5679c5776deb5e760fae4d5dc48a287685acf35da646de4476e9ea86f45a67718bbe08a7fef8d338b020708b12bb169629473e1cd1f71dd0b172044cdbd51b30e083667df8f52671cfc369536c7d1271c0b320149f8b08e6a6944411b1b6222edd6534c994286bd8e07960fe768e5a7a0c21e1ff35f53a5eaaf3c274327c80766845b13285ac842342bd5d7f93854e0aa275e5ffc13fb065858b01d8dee0c76801191bf01f7711daa54aeb20629214415a6f3b7058252daed5161a66c027da42ce89115b8e60e193455df42da3a72581d2f83bf287e3527bf19976710b63c81465074954c621a3beda0f7a7e3bc7c61ccf92934ee435a3df0d62d074a7eee1bf943eaea7228a282093fbc8037152944bca84cd8c7c53911b84d00333672695f24aadc75b8a43fdbb42b21d5332827938e9d9304c9224472f47f280634c1cfd3198ae3610fe0e43ec2fedce875d8fe284db3c065bdc58173160e5803ec2c7918b7f86fed934862d699bbd5370f170cf5b2520dbbb4f43f68fd3d41907dcf2e820be5042ddedd407750bb97d246790b4fb4dae6df5bee016ae920e60186a5b964a712f572546168184a7654cec574ae5b57fc3e7f600c466c8c16e599f24a80c82cd7bb532386da7ca1d20ebf4afb9a8d3c4e6d237fb8ab2d7d2a914541e3f7ee21e1373692597f6b142b009b6e559f3df52503fe49a752301261decce304208607f2f8d47303b46a2dc28a4bb4867b3f8b9b68f2699ff0adee34d9549a41ff257b86233dd8473a5bf388462d391abb55aa36eff50c3e03bcf685062812a09d9ddd8400af1a6210628ad25100651a47e5e76ae63f0af9059c34a01a59a18fddc37f287d5d4e45146ec9f00f6f80f79466df8b⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n7i0 : (stored3n7.take 14).all (genuine 96 (-21))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n7i1 : ((stored3n7.drop 14).take 3).all (genuine 96 (-21))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n7i2 : ((stored3n7.drop 17).take 2).all (genuine 96 (-21))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n7i3 : (stored3n7.drop 19).all (genuine 96 (-21))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n7 : Valid 96 (-21) stored3n7 :=
  convert ((combine (n:=14) portion3n7i0 (combine (n:=3) portion3n7i1 (combine (n:=2) portion3n7i2 portion3n7i3))))

def hit3n7 : Ark.Hits := [
  (12577916,-140,-21)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn1355 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn935 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-935) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn515 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-515) 187=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn328 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-328) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn290 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-290) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn251 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-251) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn211 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-211) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn172 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-172) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn131 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-131) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn94 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-94) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn55 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-55) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atn16 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) (-16) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp24 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 24 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp62 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 62 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp101 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 101 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp141 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 141 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp180 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 180 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp221 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 221 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp258 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 258 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp297 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 297 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp717 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 717 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n7atp1137 : Ark.batch (row 32511000 3 (-21) hit3n7 stored3n7) 1137 219=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n7j0 (X : Verdict) (v : ∀ y ∈ hit3n7, X y.1 y.2.1 y.2.2) : Pane 32511000 3 (-7) (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1339) (r₀:=(-16)) (m:=1372) (j:=2711)
      (stitch (l:=(-1355)) (n:=1104) (r₀:=(-251)) (m:=235) (j:=1339)
      (stitch (l:=(-1355)) (n:=840) (r₀:=(-515)) (m:=264) (j:=1104)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=420) (b:=(-1355)) (by decide) tested3n7 survey3n7atn1355 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=420) (b:=(-935)) (by decide) tested3n7 survey3n7atn935 v) (by decide) (by decide))
      (stitch (l:=(-515)) (n:=187) (r₀:=(-328)) (m:=77) (j:=264)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=187) (b:=(-515)) (by decide) tested3n7 survey3n7atn515 v)
      (stitch (l:=(-328)) (n:=38) (r₀:=(-290)) (m:=39) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=38) (b:=(-328)) (by decide) tested3n7 survey3n7atn328 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=39) (b:=(-290)) (by decide) tested3n7 survey3n7atn290 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-251)) (n:=120) (r₀:=(-131)) (m:=115) (j:=235)
      (stitch (l:=(-251)) (n:=40) (r₀:=(-211)) (m:=80) (j:=120)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=40) (b:=(-251)) (by decide) tested3n7 survey3n7atn251 v)
      (stitch (l:=(-211)) (n:=39) (r₀:=(-172)) (m:=41) (j:=80)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=39) (b:=(-211)) (by decide) tested3n7 survey3n7atn211 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=41) (b:=(-172)) (by decide) tested3n7 survey3n7atn172 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-131)) (n:=37) (r₀:=(-94)) (m:=78) (j:=115)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=37) (b:=(-131)) (by decide) tested3n7 survey3n7atn131 v)
      (stitch (l:=(-94)) (n:=39) (r₀:=(-55)) (m:=39) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=39) (b:=(-94)) (by decide) tested3n7 survey3n7atn94 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=39) (b:=(-55)) (by decide) tested3n7 survey3n7atn55 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-16)) (n:=196) (r₀:=180) (m:=1176) (j:=1372)
      (stitch (l:=(-16)) (n:=78) (r₀:=62) (m:=118) (j:=196)
      (stitch (l:=(-16)) (n:=40) (r₀:=24) (m:=38) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=40) (b:=(-16)) (by decide) tested3n7 survey3n7atn16 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=38) (b:=24) (by decide) tested3n7 survey3n7atp24 v) (by decide) (by decide))
      (stitch (l:=62) (n:=39) (r₀:=101) (m:=79) (j:=118)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=39) (b:=62) (by decide) tested3n7 survey3n7atp62 v)
      (stitch (l:=101) (n:=40) (r₀:=141) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=40) (b:=101) (by decide) tested3n7 survey3n7atp101 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=39) (b:=141) (by decide) tested3n7 survey3n7atp141 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=180) (n:=117) (r₀:=297) (m:=1059) (j:=1176)
      (stitch (l:=180) (n:=41) (r₀:=221) (m:=76) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=41) (b:=180) (by decide) tested3n7 survey3n7atp180 v)
      (stitch (l:=221) (n:=37) (r₀:=258) (m:=39) (j:=76)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=37) (b:=221) (by decide) tested3n7 survey3n7atp221 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=39) (b:=258) (by decide) tested3n7 survey3n7atp258 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=297) (n:=420) (r₀:=717) (m:=639) (j:=1059)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=420) (b:=297) (by decide) tested3n7 survey3n7atp297 v)
      (stitch (l:=717) (n:=420) (r₀:=1137) (m:=219) (j:=639)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=420) (b:=717) (by decide) tested3n7 survey3n7atp717 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-7)) (n:=219) (b:=1137) (by decide) tested3n7 survey3n7atp1137 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n7 (X : Verdict) (v : ∀ y ∈ hit3n7, X y.1 y.2.1 y.2.2) : Strip 32511000 3 (-7) 1 X :=
  of_pane (span3n7j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3n7
