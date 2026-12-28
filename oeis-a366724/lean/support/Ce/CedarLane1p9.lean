import CedarSieve
namespace A366724.Cedar

def stored1p9 : List Ark.Mod := [
 ⟨5,3,0x1adeb5e⟩,
 ⟨7,2,0x191a197d9adb⟩,
 ⟨11,10,0x1d13da7d458f97fbbcfb76b8b5b90e0⟩,
 ⟨13,11,0xeb4e3dd12551a6c46bfae2f1f7c9f06de54e677d7e⟩,
 ⟨17,8,0x15fcf8be8be8c5e3587ad7fb3bb047a5d3fc5f4d2d04e8e605defec3aa5228adc576aa4aa⟩,
 ⟨19,3,0x16f2597553f9e2fa86de1cacc4e2c5cc0dd436724c5ee8ac3f6f8f5774c0dbbcfbbe1b3d25d4ce1c7c5b4ac70d6⟩,
 ⟨23,18,0x181ed4b1d6f376c0611556a8e5b7e5e594bbeff90930bb7a66be35da7e9b557626c275caff0f72fd805498e1849c704744bff130a3c0ffdd92eedce6275aceddb28cd⟩,
 ⟨29,10,0xb7f5e47e55267f91b2145fa518710609448dbb3a4e11291c4d67b5bca5d1b841314d3fb7dc0658ce8a747ac88d77794b4deca4f79b72ab0bb74249d57a7518812397b924d439eb8a70c9b6be20c4fd0aafdfe8504155b4ab54d8433aa5af9464a16fd58e94d98ca103⟩,
 ⟨31,1,0x61b18dcd5d31f17b16aeaa137078c195f4456f9d5040246e03e72444cb175e4e5960e2c722214f0d104b7cfb9b2837c7c9f17709c5cfe57176acd227497b86ceb694951130b6a3046765dd30cec8cf34476a304673a53d001111996ccf7c336cdfdb37d2c501a965344bc154a5c2cd39f7db05910720bc6⟩,
 ⟨37,22,0x16affdd0777e664168dedf99905a283bdabff7f06fd658fe94fde313182b1f7fdc2c652bf89d25f83307bb1d79487be9b4f5cfe74e8746b899a0836ddd686361142edbd7fca67fe38f825e57e87acd94e95889f90353c66ceca9e1dee1ee1654d0edc2ca9e1df8cd990351d2b113f957cafd0f59e094ffc71f5ff295db5a18d8451aea66820dba35c9d3a1da7ae7efa5d8ebca43f07e92fc192bf881632ab1f7fdcc2e94fde312b1ff06fd6⟩,
 ⟨41,9,0x13bedb7dc9c9f4ddec8e3bb0b989f464cb60fe0eadb8c817194ea2cdb1f7c059e15a839bdb9dba77a59ed10da68f8fb723657dea46ae7af146dab5cdc903ff1e7d38ec5959443f0680a3a59ea87932adaa035cd79ea05f7b42ff8384085cc4fa32ef443f55d787a5191c82dd9849c614f6c301e5ef128b31afb8bc70e1a8d0b156271e6105b8bb78bebb34e8b484e2a4e0e6fb382b8b99d18490d3a1366180d7eb647dc06ff3d662d35ca2653dc10039bfce0ad47cdf1a8f2d30d33e0aebc7d5da75b331bcf36ee9af0fbf293a64866de50c7⟩,
 ⟨43,39,0x6b1b9eecabe960c779326db6473d62b3d2a629497b2d0995135bb826ba980ce043faf7867dc4a8aec2818c7936be0369263699089e2f7067288ea6a89119f8eb77abd1fd63ab444a43d4ba210d4d6d42790c2c2e9ad0a58d39d621dd9c20b9cd4c08591209ec4f2da723c70c1afd7642c952bf7be1198c8400e7b867a788990035c7a4e22907481ea223f07d3d62ce55df181bcc0792819a03d75ae1b73416a46c5689709f478f098ec6188394d331f35f265c9f84703cc989b402a8e0b3f4d7afdf4b947ad26d48997bb6c83be950774f250eb16809b5fc30dded659a148ec9cf6703ccb93f08⟩,
 ⟨47,25,0x151ab6edcea5aee29ddeacf8f36ccf76367790eec115be09dd8e371c882d302fd6e56c9154b4ed12f7f4e701d88e2c79e5a9eebdb8418a2e6299cb06ff0479c0a19a9ef5de86c165a60c02fede12b08db98115b6745e5df5bf66769383c5a9929405a3cacb5fbbd0eb285416477b744321a8d93a9ef88db3d360ceff4f31e4271881ff69c8994339fd5592f8be40c7f7ed0dfb1b90e366806ccfef8d0a698bec23e03c92a5d194df69ac19751bfaebf9222aff543a7219021bdc2f34fc6ce90395de4dbeed08feb9bde2d77af89d402a2b3588d95e94ad2ef5ae0f3946443beb903d6b8bac1db3349643cd36ab544d3e7c7a48057a42f9d98efa2d2672942b916e0b58cb9d61e02a63e39ffa3ea0a41c59606df22⟩,
 ⟨53,5,0x192de9dee4940c7cf07c8419db8fa74bba0ff64916e6f9dd95fbd9dcf51a5f5cb7fccfd512d69145aa26494d048d31907b8501636f49c1ae1943c1b138284294d4c3c56a32467178cc1b3825e55bf65bf5a30a7c351ebd7b033b48d67cf9d2920de16d777db302dd0febbd3640c53aa1e3c66c4bd93ddd14c34f7fcfe244efd871b427a21d30133dc8e1a8c58c1645b29a914e448a359fee2c9e0e9dafe95c896b81b18e80980b58c9068a672152a82e46f54fceaae159e58947993dfa3326f75321815a2bc2969ff1d7386ce21b032e69b182a2f79da6623d6d4c48b7675018324947aec5b01e412470f7127a6e0eebf4f7d63ca21620a84f6ce40ec02e34fe634614c84f5806e8b6246b846e9091772ea59acb52ed5ab5520bfdc83c56f718522fbb1e265cf9104764afa21a6a5319e98efd77199981348c49e720a905ea336f1b0690c3c4f44e7664c7b261eef0c9a7e5fb9e4b387b784b75500b7dd6b0⟩,
 ⟨59,24,0xc2fc90d5f734cf6809bfa6183bf3cb421211e5ede4a3cae62ce2ebd6f319e3ce21fd2aaffd8f13dfdf4da85f83d6271fec8556246d45ba93bcf830574395e662743b235e2974fb09a21b6de8dff86a1d6f510b95c1587ac8958ce728b9acae2cc9ae5dbf1fa6be9de7c1846d45ba9db8e9d7168bb92746f6fdee6cdce93e5f7a3609c391049fb5fb377fec08af3b7fd8fb0c375b1e298b765ad9910c2eed69b8f824c855a16fe5d6ba7737ca459ce51d8cbfb41a06cb071e5bb793baf8ef023acccda4a6cb381bf38e774f56564e1663b6bfa38f66f86655a50346d1cdd2ef7d88f2f585828c71fbf84c48abab87fb40ff717ae1b54ed6d1ed50d44b052dec50fcd9a0e6c48e66f08908765d2d6cf092f54b2f5e25827a85ef9ba5b5c7bdc00c06ac6336126e50eefebb497f08f95e2ffc7445cb9c94a6d65e6dcc49c5476339be522ce731d6ee0fb45fba9767f80ef03ca14eab74f03ec33c12a641b1d59add5403501c9acfd24077e96125efbffe3dc56b4a9a6747161c263640f4855d075125fe8d9c77a6aa77503e27a4c7d05735712e0c7c067bb995e83f3aee69d6f0527424909458aa67bdd5e8bfbea4ef3e1c236a2d⟩,
 ⟨61,21,0x181b965657a4103ddb81dbf952aaad972ac983dc729556cdc9b0f891f58c2c2ca94afea9a6f6e7db727f91a9a0bfb9402ba5da83cc91efc6d5ef9ccab242a2ca945855897fd0bea9dde3b13868921c91264358f44b05659612d24e30f4ef827d29a2474363e9db4cc859a8e7057f28f5d162289f455c6681d226999d71732fdec9dbe4c43a67bd47f3f71b15f3d5c508435dd24b10769dfad4188032385491f7584b7af6873e58bb0fb83841687fbb6913789dfba825f788f9667b425e82d9f90b225c0b31d5134562c6626e99792c5a070b2d3a4cd66ba9d76109a2a4b2e1f1cbf8ec040901df63bc550d9c242f6703c668328c4b703a557dac0033d707e829e784db0f6cf6df90ab546ab2353417f7db727e01d7f31df3eb5b6e9cf85915dab48ae93b34d34ae20ec530a54586c166b2a02f50aa0d70ce5ea8958cbac358e7644a56e7fdc2dd7aea12494f7d2c7bbf2d2127a7bdb3d465cf9e9e7dae43da222239d92eb8a1d74800c951b3c2a905ee184805c7f2783dc96df9798d0cd5bc80f9ddb536fa7ea928c8df8cacecd48b5a5fe25aee2cb7b420f495452a34bcbcb13b137051c5865849257b1e2187a1745bddc8ea1f04dde7e6f9974a5368ffb873d9cd774c16c26a9f72980a4c02a430c7dd1⟩,
 ⟨67,44,0x98f5f9176054e6b65917aeba8a17647c3aed5595bb11d3aa02781bbfc96c73a714aa76de3becc28f898ce2cba457fb75ebfec5f361690a68d3658359038ed520a73a903213ddb338663ac13fb5a855b03be3ef8645d81439ad94c7af4499e449ed1d51d8f8a82175fa9160ae4110494b13b381f90dd0e6b65b1ebf22ec071846d6f6fcfd170e493a5c32721ee8775ac89bb8a20cf54ec8d25fcf80f03ef53ee5bdf16a2356dd7cf0cfa865506a2521ce7cb46db447e25ec685b9b7f6ba2bd60175228ac50ea5d38eb278f02a2e588850ebb5e68fb413266f7a51127b4754763a24cfb577a528b9ddb61e65bd0fd3a0a9dfa79198cc576c3f6a2603c1326ae4f00b93b05d0ff351dba518dccd38a88914075c9cd06ae99c757a7ec86fd91967e0a507c3eb5f85e2930bb2e89cc407b19dd600eb8d07595f28f460610463be9e2b4a45bb46c6b34fff0430d09308f637cbd41a3d070d01c6f2c25460541d15f70a4915bde5843a475bfcbf99ae5cc88b77697bb7f4a2b2bfbbc0aac5897e3670adcbb28d5f0ce0a6a8475d0f554c222cf16e1f8ab6ce986aed9e83fb0b408af9adc7aafa588719f79f6a671d661c8fb75d752994efb65697504743509cbfd0c9ddf5996f9b6aec74766fa0cfeb2bf3acef67bb349e22c5f487c29cc211a90cdee69f2b9c9ef50e56dd278948b0a8cfb47ff632e2c497a956e5e1eb8fa8e446038e8fcc71edca57cf901fe61ace20eaa448c9b99ed9aa8d507097dec9cb335f4e192ed203445f90092bb72397011f63b83d02⟩,
 ⟨71,20,0x37a97657c73edc89b7c38a5242bdd8ed983852c56895f5fcfad50c8104fe6daa39e504706e2f3e6b39c89a9b33d4001e7e2febc4988a71c334aa0b1a9304d7f7cad3793635d62dcbd47da4dbd1e613693700ba5cc329ba1e54e9f8fd9b869fe7513b6a805c83249229f11a1c379c1043dd98fa6ddaef0352caf88eb6968209ba0921cbafcfafa3aedd412fb031d0171d18a27789fcaf098e106e578c39f2b62633c3ffcb39d99af34f326cffc12d8711f7f99a5b6274a57c5bbc303fd53b296a65e68a489c46a4471355b0f3dcd5a31417620ec6803c6f7ff017925e54bcccc132e63853bac6279d783e88988a379377128f691da6d6f9123b51aa88eb6bf38e97ee5fc1f0ee07998d3570bf5f5e923f91e0b0eb11ccab3553edc549fd3abd5f0cb84731a961796ecbd1c6544162abf7ae65d2dd6966a9987e23c1f0162a9a7cac3e2797cbdf384940ae11fb9d3005821a5baa495e4b8c2c1c6940783ddfaca56f1b86eae676c6bfb34f20a876340dcd5a314176224039ec22acc8187874af4e87f8a0f50cc5faeb108f17551ca82140e9a8ab17e8be28e32706d07efa77252498851fe98595d785c4dd03a6c17b2b8af7e98ecc380f430929c9c257150d5adef7a6c44be5f416575993406ac707be3a6be5fcdad661449ed47823378b555b9dc14841b6e2ad7510afe87d441530767befbd4819db008d0498c3d01601c33b9229633827e75d7e68ad616052115d50c4ff9387a42f457a9aab413a9f2c6f32d249ac6ff9d413b4e18efc6909ba3e8d25d41de2a01ad7c7a10d8f9ad64d35ed35ea1139989e804fd2b00ef73b9b990db7b4cf861ebf3fa075f17f18661879de228568af877a16f1bc239ec411ab7cb7469c5b09258054⟩,
 ⟨73,16,0x16242da45df69bb1990db24b78fa9b96d53b2292f4ea00faa87ab995db91c4942d130260cf4950467e7a5eb63ba773293eae39659e616e8e698ff7e15627ecce70877aae0e94ab310341a4712fe63d9ec43dfa4148f1cd5d8639c6fd659620c11c703ed3d2370058077077788da6555ab3f7e1654cff1d81dc125f1e53811bd62d64d569f67367fbc43b256c1e82f71ae588c9a07ad27ed8c9e5a519fe8856b67c82c9ba4f781a54589d3c309088e583fa400316ac209cfa1c701a49d197e5041a12807139c96a71d63a11908c3474428b5bdcd5d8639c6fd20a479cecb90d311a0a4515845e33bf76caef8dd33eed170083d212856a8e45387b18517d604704af39a52d021ad8d480f1a14b96696abbb92aec6b32b80c4cbae963364cbcee1e0da85aa8e24b93acc3837294eb5bd3194faba76d9c6d00064d6cdd48725d83037389241e52b3320cdf3b1ee0698ff70bc3926e9368971a576d26e49f3a7c4f99ceee3260de0f497601a37537608d9fba2bd669dde660dfed710c927c6f443e26b38ed2f6eacfc01dda47eab9e8a2a4fab56f82cb8648a49f4ca8227b6ce1326d83d58e21e7397b29d0e3d67b3b81b546b249250f4c66405b99553d89ba10250a67686cadd927bb3225c36567e9eb34dec5b3959c3e5f62ed8858d954ff3e0b0e9d8cad8b2db7c51ef27681ad0c7de7c1dfeb86cb0b956c179dc5338a28e2aa9587f94fa90c12ac7f09b8dfd95f493995b0e24b26e87f3c7a9e3d3fc31ca69d83919079a1bd849c8c43dcceabaf6bf6f86166daee06d43ccc2d6d8e81238f7e7b7e838b889999edd2a6229237be1c88f2deb6d873c3856ac3a82227c55bba45ae677750e4c777399f23e5cf983255577b72e2a5838b547d77d7f2f84e12d9958889ce0099bec70c65f13edbafa6bca758c121cca3e443ebf58e750⟩,
 ⟨79,42,0xbf4c26427e60731eaffd0d0c7c01a528b9700a1404db93c18b5f111d6022c4141ff1f85a76a4c333ad8c1700e403d180dbfe74a9c59a71d05b154ac1e12ccd51700a3bea73f2a15e61fda5bcefdb41fc1c46499af4552d6dea65578343789c62877f380ccdb0419277a541d2cc4e95cb8b15bfd2c48bd3eb1e3d1ca29a7da9ad9eec42465895bfa4b926ad4d228d309d7a55ef5533a2420c93405ae0b1caef96849a3acf26711e2e79e489535af95594a19bfd20160c5d8ca8945427d65a78c9d0deb7b6e9b9c425780cd3cd529de5afe98d4fec1fc68106e05f6458e46010fe50a60bd88648e2f9e55107c0cfba4db4cca6d473381a7a3776af844f1daa5a1a721ab05c4c2530b4f034e4b23932b21a94e3489364069547317257e7b31d933cf0b02ad43e85eb7354ab93259e018c064ae6c3f21bf4b53f816179b0e1fd8d2f9bd4b689c19b565ed7c28bc56a480daf6be145e2b52406db56e7dbabdf90d4c527e3907c36dfb6971367cf1b39cdda2b7e7ca6af4c7239594c1db77c2f2990d9c8fe57f44248b47f2c7110eb037d65f4358be34cd807bc202644fa938270a68237ee36e0061e46a47e7f541b686a047cb88b9e1c398115989e95467f6d6d25544d432a40cd60934685f64e3fbd636544a0eee88f8a815e8c5380e36b824908e8a5aa1e60750c00c6fbcebbeed571b1de5a936122d92f1a01331b61cf1ad8c3427c1e0e97988085936236a477a577f515c67b1ba07e0857fc100a897e121dacd641748a3cf4327d62fc683192ec10c383718ba1361a6adf9ddb74d0bfa8ad88c7f7bb6a43260dd091afc0c9900373f9d184b480f30af560749021d982ed72d6b3cb65ac5d742e1c5bd96d227ec6f2ce8d202bd871cdbb045b78305129487ad891e277164059044ad77a126fc44801189ec2738d6d3aff4c9541f2ef97c939465ef7b28d758397efe35208ba24e2f75c5ab640ba3c437a13d0e9e532f457fb3eb8d3b0835c223d82ab23defb2033084b405e2663727dc4fc11097650f7b5fb43b19942560dba3e751a71cbae86a9dc903934e625cb8fa72b890481fae1d8437d1e0cf4cacdd0bc57c26e3e5ff⟩,
 ⟨83,13,0x78bdfc3e1fffa89200a86e8226e9a71fe17ca4db11c0a0fd8516d84a9fe28dc403792121174a3488b7369b52fdb63b17225d35a61566d67c1971391aa51acd3b42ddb5818aca707dea519cc1f8490e03541ddf4eca99d895c95185a0612ef7d3136f0c65de51ddadc33d43829b7d7c416fa92577cc2911826a88c5f823eba83f265b6a7a354c00b747efece3cda7fd50a30273246df27c2a91211f4c24ecd2298652f48f5d5c106c60ad87bbf1d850116bfc783afcf2f4ab39a1a50382f28a3b6b9c921d7a738c8f5d2fac71471facea169287dfa0293bc120d9f836a3c6b284fc0e19eb2d222e86d18444eff2b13e53975b1d8a076fa2e7b01d48fe9f5e1e826a9fc0bab9765cbbb20e49b9fab96d7e8b1ab3de689d10bf5df1c84cabd6584ffc8123a93e0650cf1f81bd653a4e62fbe7a4755d2cf06b0d3fbbbb50f8781657ce39afe6e7333ccbcfa498b69c55f43d3b324bfcca9de0c889a0b28eaf88c0e376637d2ab01a9f2477bbd9e648dbe4f85522423e808f898b141d4ee03f75c1a6b8ab0eacb3c685bb4f6dca1f993c525899b4094b0026fc67fefcd300f3eddb224ca6f6251ea9bd5de3464166ac8c16e599f24a816c30b5f72646eb337af5d946f2824e884ed7d070b24cc889434ad10eeea274e183e0fc697d574de56b642f1f20a42df5727e2c6f5a11c73cbd921dd72d34b141433ec7004888765d75d45a6d8562a49032e1772ca87eab8c9423dc99d1f7ca7156f9940e689db4ca9cb4f8acac5bd9464f52d404d0fcf9bf35ef3a0e444e6abe81567291de345ffbdbf6127a284afb109821f2f30ad6cebe0fa631c60bc7d8049cd5231f76e4ef27a025b6fdc44f6f8051866ccab82a0e5b80d56f1dbf38dec5eeca5463af6dedad7516d573610dd9f599558b9c9e6bb198749cea4cf7766fb59769cf0df59d58ec5b374b314466c01c2b53d0680290b577d6b62a8f45039ea581843cd6ab85185b49b23c6f3818dadabaf0b3c7ba331b8bada2cf1dcc05a1530d8f7328d60b5fa102257945f777cb44df57a2cc929ab7289df512952511f0cd57594b1b6f0c03d5c773bf52077edc9e13401a0a4afa880ef589f3701a2ba2a442bdda5fbedf6b219e5318d0891495dad0bc56e2561a042b374c09460f2788e014502cc2f77ef20ec4534d51c7778e72dfdb50d80c742306294c9a783f90dba91d585002fa38c196d6⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p9i0 : (stored1p9.take 14).all (genuine 32 9)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p9i1 : ((stored1p9.drop 14).take 3).all (genuine 32 9)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p9i2 : ((stored1p9.drop 17).take 2).all (genuine 32 9)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p9i3 : (stored1p9.drop 19).all (genuine 32 9)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p9 : Valid 32 9 stored1p9 :=
  convert ((combine (n:=14) portion1p9i0 (combine (n:=3) portion1p9i1 (combine (n:=2) portion1p9i2 portion1p9i3))))

def hit1p9 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn652 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-652) 142=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn510 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-510) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn471 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-471) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn431 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-431) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn394 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-394) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn354 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-354) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn317 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-317) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn275 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-275) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn238 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-238) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn199 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-199) 22=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn177 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-177) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn158 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-158) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn139 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-139) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn119 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-119) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn99 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-99) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn79 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-79) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn62 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-62) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn43 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-43) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atn23 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) (-23) 24=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atp1 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) 1 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atp38 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) 38 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atp79 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) 79 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atp117 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) 117 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atp158 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) 158 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atp195 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) 195 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p9atp615 : Ark.batch (row 15630000 1 9 hit1p9 stored1p9) 615 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p9j0 (X : Verdict) (v : ∀ y ∈ hit1p9, X y.1 y.2.1 y.2.2) : Pane 15630000 1 9 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=533) (r₀:=(-119)) (m:=772) (j:=1305)
      (stitch (l:=(-652)) (n:=335) (r₀:=(-317)) (m:=198) (j:=533)
      (stitch (l:=(-652)) (n:=221) (r₀:=(-431)) (m:=114) (j:=335)
      (stitch (l:=(-652)) (n:=142) (r₀:=(-510)) (m:=79) (j:=221)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=142) (b:=(-652)) (by decide) tested1p9 survey1p9atn652 v)
      (stitch (l:=(-510)) (n:=39) (r₀:=(-471)) (m:=40) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=39) (b:=(-510)) (by decide) tested1p9 survey1p9atn510 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=40) (b:=(-471)) (by decide) tested1p9 survey1p9atn471 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-431)) (n:=37) (r₀:=(-394)) (m:=77) (j:=114)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=37) (b:=(-431)) (by decide) tested1p9 survey1p9atn431 v)
      (stitch (l:=(-394)) (n:=40) (r₀:=(-354)) (m:=37) (j:=77)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=40) (b:=(-394)) (by decide) tested1p9 survey1p9atn394 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=37) (b:=(-354)) (by decide) tested1p9 survey1p9atn354 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-317)) (n:=118) (r₀:=(-199)) (m:=80) (j:=198)
      (stitch (l:=(-317)) (n:=42) (r₀:=(-275)) (m:=76) (j:=118)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=42) (b:=(-317)) (by decide) tested1p9 survey1p9atn317 v)
      (stitch (l:=(-275)) (n:=37) (r₀:=(-238)) (m:=39) (j:=76)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=37) (b:=(-275)) (by decide) tested1p9 survey1p9atn275 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=39) (b:=(-238)) (by decide) tested1p9 survey1p9atn238 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-199)) (n:=41) (r₀:=(-158)) (m:=39) (j:=80)
      (stitch (l:=(-199)) (n:=22) (r₀:=(-177)) (m:=19) (j:=41)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=22) (b:=(-199)) (by decide) tested1p9 survey1p9atn199 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=19) (b:=(-177)) (by decide) tested1p9 survey1p9atn177 v) (by decide) (by decide))
      (stitch (l:=(-158)) (n:=19) (r₀:=(-139)) (m:=20) (j:=39)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=19) (b:=(-158)) (by decide) tested1p9 survey1p9atn158 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=20) (b:=(-139)) (by decide) tested1p9 survey1p9atn139 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-119)) (n:=120) (r₀:=1) (m:=652) (j:=772)
      (stitch (l:=(-119)) (n:=57) (r₀:=(-62)) (m:=63) (j:=120)
      (stitch (l:=(-119)) (n:=20) (r₀:=(-99)) (m:=37) (j:=57)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=20) (b:=(-119)) (by decide) tested1p9 survey1p9atn119 v)
      (stitch (l:=(-99)) (n:=20) (r₀:=(-79)) (m:=17) (j:=37)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=20) (b:=(-99)) (by decide) tested1p9 survey1p9atn99 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=17) (b:=(-79)) (by decide) tested1p9 survey1p9atn79 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-62)) (n:=19) (r₀:=(-43)) (m:=44) (j:=63)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=19) (b:=(-62)) (by decide) tested1p9 survey1p9atn62 v)
      (stitch (l:=(-43)) (n:=20) (r₀:=(-23)) (m:=24) (j:=44)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=20) (b:=(-43)) (by decide) tested1p9 survey1p9atn43 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=24) (b:=(-23)) (by decide) tested1p9 survey1p9atn23 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1) (n:=116) (r₀:=117) (m:=536) (j:=652)
      (stitch (l:=1) (n:=37) (r₀:=38) (m:=79) (j:=116)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=37) (b:=1) (by decide) tested1p9 survey1p9atp1 v)
      (stitch (l:=38) (n:=41) (r₀:=79) (m:=38) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=41) (b:=38) (by decide) tested1p9 survey1p9atp38 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=38) (b:=79) (by decide) tested1p9 survey1p9atp79 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=117) (n:=78) (r₀:=195) (m:=458) (j:=536)
      (stitch (l:=117) (n:=41) (r₀:=158) (m:=37) (j:=78)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=41) (b:=117) (by decide) tested1p9 survey1p9atp117 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=37) (b:=158) (by decide) tested1p9 survey1p9atp158 v) (by decide) (by decide))
      (stitch (l:=195) (n:=420) (r₀:=615) (m:=38) (j:=458)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=420) (b:=195) (by decide) tested1p9 survey1p9atp195 v)
      (apply_pane (h:=15630000) (g:=1) (k:=9) (n:=38) (b:=615) (by decide) tested1p9 survey1p9atp615 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p9 (X : Verdict) (v : ∀ y ∈ hit1p9, X y.1 y.2.1 y.2.2) : Strip 15630000 1 9 1 X :=
  of_pane (span1p9j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p9
