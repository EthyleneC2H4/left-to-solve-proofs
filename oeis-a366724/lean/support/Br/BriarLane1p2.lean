import BriarSieve
namespace A366724.Briar

def stored1p2 : List Ark.Mod := [
 ⟨5,3,0x3ab267⟩,
 ⟨7,2,0x155202c89a33b⟩,
 ⟨11,10,0x1e60896581fa5ee571bfef6f75a78b7⟩,
 ⟨13,11,0x15c5260d2f8237af6cbaf6a7fc96cdf015fd87f97ad⟩,
 ⟨17,8,0x9c099c2b86c54e391de89278db9616b9611b27bd13c1c73150c70af4a705fb3462fa6dfb⟩,
 ⟨19,3,0x132ec8fda6d7ce41f8d1591cc2ab91c0918ff3a15d10e88756e4b1bb3333c29b3d4462bfbd7ea380e8a162d50a6⟩,
 ⟨23,18,0x5ba87341bc8ccbe0fe4e376739f7ba870b3ef63d61dfb59feb37830e011ff392bc88a009fa3b690f39e9b05304151745d75dd851e6337bd13a8c953897e78342634b⟩,
 ⟨29,10,0x12b249de2c50dc2ab2c13223dd1b5bdebbc72d889d9994b7cc5d547cd2a24f86c5fe0df60b420223f350ebdf88f8e3d78ed88254a92d80a54d7f0c2edd0d58afd935db5d54e48f901d8c9890dec97eb3b4c007f222a4558eba817b9448d3025797bb8b3e11cfd4182d9⟩,
 ⟨31,1,0x5e1ebc74cc887f4071ffd627ae4bb9b3ae9178fe0e56c3e499e0848b1c88850840bb8fcac981d4b53fae5183ac989ac9a638985b318cb19ab4426fe019ee824bd5643638c00fea7a2e8c61ae424d5762f79e4dab466712f0cf88985494e20882ed2f0f5e3cdfe09f254df303cc198998c3f304d5d41009ce⟩,
 ⟨37,22,0x3360a4ec18d37ea2f15feb59af32746b7107e129edb0c39e3f2841a82a054cca913b6b3b6d1c76a63786bf9206f35ee9654d0c5adddb8bf70603cb6b0dbf289c976f33b117e8a7b31264e8a2f56fc6749fe5af9c07bad1e1aed1d12ceb0ca04dca5fd8c99fb0e8879e9fbcd7360fe843b1ac71880e5af95f95e0668391abb47fa601a735ee7eb028987149e663acb5fa70715633fb14fb93ef55fbe5232ac2428d3b6e89bdd1955dbb2aec⟩,
 ⟨41,9,0x18765e2603fc2d3b258431f10f381c97798e7a86a5581a8e35af2e73dad8868179a10454cdf67056a0f31dc2c2f3e36deffde062a1c302174e8a49664580145cd392623b1e4bd7e59a13a353b929d1562d2bcb701acf8068de2533bbeeee739ceec0375f6b1211a52d7121252a3b9755e1065937a30c9c10477b9b928bed590e2f7980f57bde684eff84528c880fcd8637cc50d2ed9641c5fd8d2378aa5b3883639d3cd2f2a7041c335e090272161a1596ffabe9637839ff42e26025fa77db1e6a7b0de178ac82c37bd6ab8f6acb01ebea899⟩,
 ⟨43,39,0x1441f5fcd0c36552afb4925cdf6425a164e51ae420768bf58e7921fed63a4aa77640a6d0d67319ef77fa01e859e61dba58a00449ea36fc8c58490417cb1b679f6de4b517a9798709e5b4e47e30c41f098e6f0118561bc80b9d4015991878e2cb9a8bd2a928f1e919e8a95cebf9272a100f461cbde91e81653c3d6625df337f63524de98894dd58fd5f632c3adb0561869408b2fb6103ec909c42bbe29496179439dfbd2f130b6ce1a06933462cca7e01b2efa19ce2e7f38de6f01185668cc9c821289ef63d00f83ec86fb765e92a2bb0a06310815aa6778c42703e98c917e7b5d70508670ff4022⟩,
 ⟨47,25,0xb8dc171457eea29c60acd654f03e04493bb73a12d81be71ec063fbf686e0523528ab4ce3b547d28015fe769550d794fd94b038efad42bf30b2bdaadef7eaa81a5f89d77bb57e11a07bff6fa8b1a42ec4016ff056c460c1c22cab9fa52241f3ffa5c0f0c6a2fd7f487192795f469028f703fd47c04e797ce9f82f0fb748f729bef3a78751b3e2a5b7ef9b2f8c06d6764f94d20933f8ac32581b78d1c6ea385899706836bdb6c13f95de5fcccd78cdbb76219e267b23e5c91547b7c225872db673cafc2f156e9498edbe095df22bd810dee179a783eeae5d3788c441f98a187a1ef84351b2756cd7cd35aedc9a241a14671a6d3d840178b76bc20dbbc73176929d6d22e5475b47249cbb374597d7e5960c71b0b398⟩,
 ⟨53,5,0x9fd235300db4f1246312ce388f01111e190cdcc9351b28123295d8ff3ee27ce8b815ca8cd7b175cff8c7193e01858429cfd6bbe42a314ff4b04f470eb5df21510a73842ccf1749072751d04b664350a721dff21867144b77a6795961464d6190007cfd5a70b1a312ac0432c39d88c644c8cdfe277768e8c076443cb74262f009fa78302c08e6209a9a4e445887ded4e397f2414b7e261dee4955979b195e17a96bb3697bdcb9d26d86b81498901b735bb8f9560bb41607d81b0ff323f7a83e8c33434fcd4e848fda2b5abc3da73b49146393286177a78e880adf6da3b4f70966d553574240f91a0fe11a339cfa3c21dcf75c37bba8deb490e357df93daa4c826fc7b1e7c6710f5ae86f95c7858b6b5d2bb00956f2c3a8d04c12b27aa51daced80954f8e30c14c28e6a62f269a5f86c0df40ffc4a764fade4011a8c842aff304e32fbe6889a3239c9ca5bb1aa28616394d817d5b1a62b80753262e06e1d2cda⟩,
 ⟨59,24,0x1fcef136fa6739726e8968298bda5399f41c31ebf355ba0f783316990931cd1e3b7401ec195da7e65526fe9e7a59be97a577e232fe8f68c01163f19a1f7e2e8d83c4e17590ddd5aa351711b516ea4ef3e0c67488adce336e91fd8fb0c3755e76fea057f7d0729b193bcf8308da8b7554e08f5ad2a77c6aaf871a4073145eb7018bd226e6d4fa2aca6341eda8c3c44251f94dafb11c9689827ffa10d0e5ccfeff842d946917f9d5eb0fbfed34ebbe32ba04f08d3690e5c3d9a0e56b4a9a674716630e1ca0555a03d34c4b9f23e2afe7307509fbe7cc026926fcfb9d5d0cf4dfc013f06ff8893b92173e1c3c069fb40ff717af570f5e390ba3e7ac17ebb9dd73eecc6350d9c3727b5c9ab857f955a2c58bd87d7faaeadc9dc8747b11b12a2ec150d162c5ec257f954a3b70ac197a5f7ea568e7e5ee25106539775948ebfefc969e4d9608b7861f2fbd1b04e1c8b5ae387d4c9129c10bc36099f54612cb7665bb26deef56fe9d715662d7365cc56774942ab8a4a37b7ef7366e763a1ffedfab627370c0fc4661c248fced5356b381ad9ce7857c58dffb61c9f95c2ca6b2f15bcf8308db8b7524e7b6ebd0838ce1cad793f6bcab7ae⟩,
 ⟨61,21,0x1e2cace3d7f02f75c7698da13c1dc77aefc00b9ef4a3210c7536221ac9887317fb39875eaeb3ad02ae905a8119ee9ec32933230c5966580ff7a512d0e84f8903a86bb7303b6d853bb6edc644d06f852f90f0561841552174d76e915cffd609cece3f91eea2d9b50e2ac42da8609bf5229e5f79db139c5e4f7f7521d8c724e9c8268d96479acebe3e8360a4180247b37015ffc188df5337e489a288018526a5bf608377d016b6e01749fdb67b0f8408971c88d31556667ea575e4da50434af64f7f1afbe2441c305fc6adc770ab362ed6c4d8da35a65067db61a6225e534d8bdf8be9b0c8faa05aa713de89049e123229c4f2a090a00d5a47279c1122f580b1bbfbd3be513a6ef0309b47146c2cb61dded072bb8398df8e635a968b4027db4e7be51d4a9aa26fb24ff878e895fc1f5dbeb1a59659b92e370475ad22bd39f0b22bb4eb03e97ec8edb5eba2c4567057f28eb7635fa77358f17212d2c579b7bcbcecb462b3cf10012c7f854b662782dd2e1ee5a5fd83935c6b2d5222f8f0cd32c997041e4d59298070686b47fc8a970ffd59619ca7803ec6ba8c6beaaa3fadffeb76cfa2095a72c99fc6f7413e05a7e0d195d3f61f78104bd4d4d3b03878cd0651882f6709ab3f17a50e2805be4b5addc2a5e7a⟩,
 ⟨67,44,0x1d24a65c3a7c3fbadeb32f6a4fcf3ec16b0be6a8c50bc0637cf2ab95a9a0ba4156c998b634e1ed415efb503b8050d7f83417e7946ebe9767db8270623581ed99108bafe7173161375401483f7c1952afc388c22d3d3dfa0b74fd40af21a7df54689f77e2edb3bc518e854d76f216ca63d7e45d81439d4dadabcb1f8440aa2117ce2979cd70a12f3e53a3e5f34e329d47afeb067b9e4c7dd65fdc4cff11eed0f31373f32e5664179663c9b7806707dd8d0912a7802c5d290ad115a02ce146a13e30c08d1c547b73ac19dfb850928cfe8c5fa9759ef1a66eed37ce5c37343f867b52d21033d88e1ead8625100b8ba741ea4dd666819a86a06a4b326f2cffee3ce1172947c0313465005555ba4e850dc87cb318b1216f1190abc995c884f86294881c59d1480f7c67bc1d0e99b95b6f87476a376c10078e093dccdb78d500c8d92a7acfbff7628cd7e23982aa4e03ce52c89fb444281750e9bd1113dd59bf08680c0ee36c268b5431495b653b53fc330bde65b5070b08c7eddb20955eb27b64797298cae62c682261ca0c4b29de8378dcf2444e821662d1742969cf544d5baac5aa1f80bee6caed9bdff6583c68397006ff010599429765317616ba464aeb54266650f5999bd1777e02b4fd3bbe46165ada8d682d5122dbc02b51ce47d1fe591633f0f0123a2555e815f538db09dd49ac38e20c1614f7f59b77c5e1370bf939581c3fdd84538257e1f34391b8c1d65b73dc46d1259db68db032a9c8de7cb3c47717209fa52d70839e3b30f81377173c2d6884b⟩,
 ⟨71,20,0x123b4b8b58ecbbf81145f395a3634040531708a21fa6d0de0a0d4b471fcda0751adecba4fe2dda26517fea34fb7b59bcc8190618c0c89a4c5e057f25f3bcd7c387730d8b4e2c44fdabd577d05b2011c4f2022f7c036eeb7ffd5da7936e7b67e651fccf3b90319c792ddbfe29809a78a8a08dd8b66f5440afd7e7fb6d93a58cc7ea7ba0792290155ae784f3cbc8cd7baddb9df597bdb0a08f9682c8fdc2bf1444a68bd6200db91d39d2b81f114aae987f7aaf406ef6725b6d0126c01ef7fa0a9ae27540a61eb749f0174210be20d3c24a338acffb3dc2bd2f7de77f4817b89772da1e7957971d0fbac20f1d0c48268ba737cec51dc73fb616a48a54bc6a143e2b8187f0951308ea729eb40d21bdb2adfbf23eb26ca85bc25f87e8e576b830edd619c8367fdf93ba7a3b764fbc269bf3df3c3c3043173662e68cb859ee676cb727e170a35c4b9a238b5c5e46d9ea762e99dd9c14383003aaabde9525b648999ba942f3dd143b935b57e9bc7720ac682f237d6ae53a3ff655d389df8eac842b53262149aca510a7ddb1b4930653586836ae22d566460a9ce8de9673fb24c1caac9e295324b152cf2f89a1e90ebd0eccf5876838c53634f72bf38582f54093b5546ccb4e976361dd9da83dd5e0db9d6d21cd679d78dba1d261be2d1be09c9fbe47958ee3c4f28d3083c51334f707363b3bbc91dfbbb34d6a2839f66b5a4e8c8db14512899d3cef07711b56dc87b9c620a08db0c7366879374440d5b7dc07883bae2a90a700f884d167dce2ff25688637177ac048afc8b1ca58eb38fffd0fb62cf6c824730ef1ecd20605d813a857d631fb1a15a8189f3491b67c777f176f40c8e3566d9e9f5243984f155232a10958556de4197bc1069eade⟩,
 ⟨73,16,0x121cc0be59ca840ba308071e92c9c9078925d0d82effc07a8c6883345ccf4cdcb1bafa7d257ee1b736a6eb4c66158a0631dea23faad9fcb5f0a1b6a6bb57796d638cfbe213a682c4797d63a39e2a907e287b41de06c5a7557e2b77b765e5d1138daa2059907a93608359f2ee7131df17f40a2b5cdf3fb9eee06db73c182b206d6d675b44c34d16611bd775ebbbff165a944ab514f4a908fdd98c16ed6926a1d30e85bef55c492dea7619aa783f272fe832ea5b5fc97cce8a90e735019016c65ab33a82709564f470f5c3d40a2c04acf7d8b2d2b5ae97facc4b3b63740047e7386833c5f63c6d8b4b5ad04fc88b29147e6012808f2d8636982e85d4f74162d62e427f34e6387f9c3d236e690e163d92534d7feaf9df788f5b30196858360f297ffbc4e069f193615447be25757facb6d6392c811786a0c164ede12ae0ad2d3a1b0d600bbb520e86fe8bfd9e6dae72f1f0cc81fb4e48454cf76ca7660c6d8c47fa77fdcbfc79017a3fdbf1964ddf79be6bdd5d94713e21e88a161c3929be936d3c2437ed99f0b068260270b867337e49dbb5604b24f7cd3a9407abffba532238cf2cc6ec22cfa4256116fffb91d7a61d455d26d1c5f3e929696ff2d377d1f80b78fc5d0f2ccdb65b8f2a3fc92d9b136ba37e4847aeef7daf8f7248b7d3dc9828b7b3ff31029c6ef999ddee5993d34f0fd1c195bb93b1cef6646ea382f5e76221f454906825dbdee5e8210bc625e9dba09d7556c95f43e7100e41938fd24619b687082e097ef2171a26bfeb22e74251bee29f11629045403b9749f2cdf16ee3c7a8641e80dda7816944b97ea1cf46bf2c27d56a5bc84beefc12905449c714a251bd59ec39a7e1572b9413c1b442946cb331c456b4c22a896f0c0579986e1fcb460683dd04489da24e055d7e385292c98c7bd449b585c7429c71e3dae⟩,
 ⟨79,42,0x109bcf762ff465d2b6338ef3a832068ef400c52c5589398c3558714a653ef398d42d41f6a2e255d0b2ac3bc416df72bee7e0f5deb8ac81125668a22203e9e76a72d6e0f7abb7f619ecabfdf5370dc50c9992712f2eb21f4c427537c9f54977bf9abda530489ae4517176c64eb507f9d3371e983eb57566bbf7080c9161675475514ef88351e43763e25aee7ed21f3b9d11041d3f27ae3789a860156633c80e5db19a3f58fcbf898d319d728198db1839b21cf97e5a74997cdb88bf05c5dfc9ad06a279169f7f51e476ad10382f3e60c571f6a0388463563394b98bf6e964f476ebad0d594caa97d852e460e4e709d589e4afa59d27e9c10f3e98a8b833e2fae683131b24892bf0664a0b989f859b6c1e486ab1a0393d2e45c2b65ffbd7141e29fb01fe40d70e9e5a39f0d6671fd44acf952ef40ff8f63427b120cd9b8c959d6357af55b6fd75cba19ed00d1b1b297c7238b140e4ea2be50efcace3825185fc638dbafa9364d54d2e0ebfdff3ce019cc348f94668af9ed07a9c2d26a42b6dc6bca9c7f392b95cc2a61a0e95f7ffd1164040759ef345577a7d9f448c92e90e8ff2e726a01a50e4c79dada35c24dbcd8c620283de5be456e6970aaff66ffd5effce41e5ea3c7626e93ceaa30dfa5e6e4c2d088a5878ce1acab082ada3d14b08fd13bcb5d0f6af7b5a7453e9e1cd0cf3087390fb25604fd51653e70b59726c706b5b85ca759be0c776f0d5f2febf0f71a4098df88649bd6ceb2dc0ee007ba03566aab78a79368a3ab185aeb923d9dc9b77de099b9375620ed64ba4697f6165f3a20975c1b696a1e33039a4c20ca05589248fdd5a1507baa53f03101fddb930b409e755186fd2f07da28a0c29cc06161afb17a0690ce0a5e42c6a0813ceaa30dfa5e6e4c2e18b72f078ee3164cb89c4bbf9d4db8f42da1042374ee9469751584bbad4468c734a0760a044d6fbdc881be10ae699ff4aecd6fd7432d93ee2afb902fc8c0cca5d51997b3e779beea1a6566676d3430476862396d30ed86a405b5d4e07d7cf0764ff5fb72766b8b7534f14eccf5aa51c3260f6d25cb4e90b4c30a2e9ca7b55ea6b939c4a6554bec297230⟩,
 ⟨83,13,0x411437177a9f77b14e4b83f8a0792c4f610b046b5375d53ed31c00d8b4b7121685f81e0b9d52401c1ac5ed0ba0ef9f712740b08e8ab15077bdb5dbd3b560198e8e8e943432c9c7695c1f59f5ab7706e6e93d29834cd3db68b770f7987cf52fd228dfbba09e75e4f8ad0da2627c44a941941f6909b3c7cc712bbb7464e51b772fa8cdaab2a20df9f712740b098bda1741df938d8f8e3009aea5e0b1b1052f3c96a14266513b25011420d8c15b0f77e3b1f3419170e3a20a27176300e3c078a60daeb7f02f6436a703d604bdc64599c00c03b3203fd79bcc901a555876c88668c4f2b64c8ff92cbcbacfb4b073e7150fb376dd5d84c9e7bd812f3e200e72cc3d196a085d8a371326710f240618feb399e7f3aa8df6d92e6e21194d2dd5b5e729adf7fa911826a88c5f824aef987c995119cdaf184fa3b67b96feda86c14d51c7778e41217fe7751ca80424aabdd1fafcd25c0ecbb9f46bd0c235d0a3942841b8e27fd1cb0c7cf82fa48dc3ce6a6ba94882f51658cb69e35879dc2a79f3552f942799a2e8eea14a4d55357f5098395739d32ff0536e5ac82d2d88738941955ed0b1603b1bdc1804fec196de409080337b9056f5d0f6bb0bdf35f2be49a0b3851edb18a48ebac2f8fd51aca25d74d01207b6a3957c72ad04349b64793731ce42a47aff2ede4d6da9def9b16035ffed5f3288ce9141bcffcb36ea39b1bcca2fd6c57e79633aa3d804cf1c44397da11ba98516f9eca3819811c6eb0ab439e7bf35ebe02e328d012a7cf8b8fcb51bb58c2733953423892a6a817623c4f635e94db11b5bb9ade7585934e212bc019803ed36ab7c827e4d5aa76da67e25dee188cf7611ce96fce12740135aa87ec1de425ea0db8baf9a82cc85d49c6a952f14de1525122d454789bab7db2142cc342fb16b30ded2ecb9ede564045f3a295589ddb436c42da39986a8c84489bfd4a4215bd2d7d922d214d6deb38632cb3d68cba382a89887bdff79c6505997a5a223a1b04cfbde6f358df809bfe43eb6152fe1093175d420b37ad2ad4df860b143622b559e714f04e4f380558e797e435113f5e5ddef47ba5f736a3af0fd83d5f6669212e23c76b7a1b7775462027015f37f761f817ea232ecf5c5d09a095f821ec8ff6f0dece36a2bcc7d83803ea19c768e46c2e716ccab61c93def6e9ad67bbbe8d4c98d686e075f5a40e0434ad6f0a6f3d71c4⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p2i0 : (stored1p2.take 14).all (genuine 32 2)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p2i1 : ((stored1p2.drop 14).take 3).all (genuine 32 2)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p2i2 : ((stored1p2.drop 17).take 2).all (genuine 32 2)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p2i3 : (stored1p2.drop 19).all (genuine 32 2)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p2 : Valid 32 2 stored1p2 :=
  convert ((combine (n:=14) portion1p2i0 (combine (n:=3) portion1p2i1 (combine (n:=2) portion1p2i2 portion1p2i3))))

def hit1p2 : Ark.Hits := [
  (2339832,315,2)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn1517 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn1097 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-1097) 308=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn789 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-789) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn733 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-733) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn677 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-677) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn621 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-621) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn565 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-565) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn509 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-509) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn453 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-453) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn397 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-397) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn341 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-341) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn285 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-285) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn229 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-229) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn173 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-173) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn117 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-117) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn61 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-61) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atn5 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) (-5) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp51 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 51 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp107 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 107 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp163 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 163 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp219 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 219 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp275 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 275 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp331 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 331 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp387 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 387 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp443 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 443 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp499 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 499 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp555 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 555 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp611 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 611 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp667 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 667 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp723 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 723 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp779 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 779 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp835 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 835 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp891 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 891 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp947 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 947 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp1003 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 1003 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp1059 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 1059 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p2atp1115 : Ark.batch (row 8340000 1 2 hit1p2 stored1p2) 1115 403=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p2j0 (X : Verdict) (v : ∀ y ∈ hit1p2, X y.1 y.2.1 y.2.2) : Pane 8340000 1 2 (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1624) (r₀:=107) (m:=1411) (j:=3035)
      (stitch (l:=(-1517)) (n:=1120) (r₀:=(-397)) (m:=504) (j:=1624)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=280) (j:=1120)
      (stitch (l:=(-1517)) (n:=728) (r₀:=(-789)) (m:=112) (j:=840)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=308) (j:=728)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=420) (b:=(-1517)) (by decide) tested1p2 survey1p2atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=308) (b:=(-1097)) (by decide) tested1p2 survey1p2atn1097 v) (by decide) (by decide))
      (stitch (l:=(-789)) (n:=56) (r₀:=(-733)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-789)) (by decide) tested1p2 survey1p2atn789 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-733)) (by decide) tested1p2 survey1p2atn733 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=112) (r₀:=(-565)) (m:=168) (j:=280)
      (stitch (l:=(-677)) (n:=56) (r₀:=(-621)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-677)) (by decide) tested1p2 survey1p2atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-621)) (by decide) tested1p2 survey1p2atn621 v) (by decide) (by decide))
      (stitch (l:=(-565)) (n:=56) (r₀:=(-509)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-565)) (by decide) tested1p2 survey1p2atn565 v)
      (stitch (l:=(-509)) (n:=56) (r₀:=(-453)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-509)) (by decide) tested1p2 survey1p2atn509 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-453)) (by decide) tested1p2 survey1p2atn453 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-397)) (n:=224) (r₀:=(-173)) (m:=280) (j:=504)
      (stitch (l:=(-397)) (n:=112) (r₀:=(-285)) (m:=112) (j:=224)
      (stitch (l:=(-397)) (n:=56) (r₀:=(-341)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-397)) (by decide) tested1p2 survey1p2atn397 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-341)) (by decide) tested1p2 survey1p2atn341 v) (by decide) (by decide))
      (stitch (l:=(-285)) (n:=56) (r₀:=(-229)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-285)) (by decide) tested1p2 survey1p2atn285 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-229)) (by decide) tested1p2 survey1p2atn229 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-173)) (n:=112) (r₀:=(-61)) (m:=168) (j:=280)
      (stitch (l:=(-173)) (n:=56) (r₀:=(-117)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-173)) (by decide) tested1p2 survey1p2atn173 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-117)) (by decide) tested1p2 survey1p2atn117 v) (by decide) (by decide))
      (stitch (l:=(-61)) (n:=56) (r₀:=(-5)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-61)) (by decide) tested1p2 survey1p2atn61 v)
      (stitch (l:=(-5)) (n:=56) (r₀:=51) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=(-5)) (by decide) tested1p2 survey1p2atn5 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=51) (by decide) tested1p2 survey1p2atp51 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=107) (n:=504) (r₀:=611) (m:=907) (j:=1411)
      (stitch (l:=107) (n:=224) (r₀:=331) (m:=280) (j:=504)
      (stitch (l:=107) (n:=112) (r₀:=219) (m:=112) (j:=224)
      (stitch (l:=107) (n:=56) (r₀:=163) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=107) (by decide) tested1p2 survey1p2atp107 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=163) (by decide) tested1p2 survey1p2atp163 v) (by decide) (by decide))
      (stitch (l:=219) (n:=56) (r₀:=275) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=219) (by decide) tested1p2 survey1p2atp219 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=275) (by decide) tested1p2 survey1p2atp275 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=331) (n:=112) (r₀:=443) (m:=168) (j:=280)
      (stitch (l:=331) (n:=56) (r₀:=387) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=331) (by decide) tested1p2 survey1p2atp331 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=387) (by decide) tested1p2 survey1p2atp387 v) (by decide) (by decide))
      (stitch (l:=443) (n:=56) (r₀:=499) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=443) (by decide) tested1p2 survey1p2atp443 v)
      (stitch (l:=499) (n:=56) (r₀:=555) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=499) (by decide) tested1p2 survey1p2atp499 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=555) (by decide) tested1p2 survey1p2atp555 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=611) (n:=280) (r₀:=891) (m:=627) (j:=907)
      (stitch (l:=611) (n:=112) (r₀:=723) (m:=168) (j:=280)
      (stitch (l:=611) (n:=56) (r₀:=667) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=611) (by decide) tested1p2 survey1p2atp611 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=667) (by decide) tested1p2 survey1p2atp667 v) (by decide) (by decide))
      (stitch (l:=723) (n:=56) (r₀:=779) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=723) (by decide) tested1p2 survey1p2atp723 v)
      (stitch (l:=779) (n:=56) (r₀:=835) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=779) (by decide) tested1p2 survey1p2atp779 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=835) (by decide) tested1p2 survey1p2atp835 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=891) (n:=112) (r₀:=1003) (m:=515) (j:=627)
      (stitch (l:=891) (n:=56) (r₀:=947) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=891) (by decide) tested1p2 survey1p2atp891 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=947) (by decide) tested1p2 survey1p2atp947 v) (by decide) (by decide))
      (stitch (l:=1003) (n:=56) (r₀:=1059) (m:=459) (j:=515)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=1003) (by decide) tested1p2 survey1p2atp1003 v)
      (stitch (l:=1059) (n:=56) (r₀:=1115) (m:=403) (j:=459)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=56) (b:=1059) (by decide) tested1p2 survey1p2atp1059 v)
      (apply_pane (h:=8340000) (g:=1) (k:=2) (n:=403) (b:=1115) (by decide) tested1p2 survey1p2atp1115 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p2 (X : Verdict) (v : ∀ y ∈ hit1p2, X y.1 y.2.1 y.2.2) : Strip 8340000 1 2 1 X :=
  of_pane (span1p2j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1p2
