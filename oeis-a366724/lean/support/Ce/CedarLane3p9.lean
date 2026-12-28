import CedarSieve
namespace A366724.Cedar

def stored3p9 : List Ark.Mod := [
 ⟨5,1,0x779ee7⟩,
 ⟨7,3,0xa6ffdb5daf2c⟩,
 ⟨11,7,0xb1ddaf44cbf8b7da7776e5f527d8e0⟩,
 ⟨13,8,0x1c9f3623ad01b6d7fe3de54d71744999de3ed51bd7e⟩,
 ⟨17,14,0x8dc87f8aae0d37df3117e749f3d7817ef765ce9d25f753a1df75b7feee571ca59f8f7b5f⟩,
 ⟨19,1,0x1bf25d7df924f6b0cb50579b6abae5e6c27dbf19c74379ecb2fe7579b1be3868c93fedcce9afc5d317b5dfb9f6b⟩,
 ⟨23,6,0x126176c61271e07b52d335f104744b1d6f36bb4fdffc4c3db0184daabb23c0ff1556a84d84eb764bbb96df9e57f86dce625e594bee5fb0d6b3b6fbfe402a4c75b28cd⟩,
 ⟨29,13,0x1d659090f18d1d6524286e13fcd399f3649411aad9842eb172a77ced0bdb93fae8bbd4443570201795ae78ef696426fbefaab2e7dafdc9843a46b54eb27b46c5b1eb9e8997b3156945b5b8eeadb1552c6b9bde9184e435b5eefdb81a9c5ac8b91efb74236db46735ffc⟩,
 ⟨31,21,0x13730cbb987977da7e7939c82573ee630608c9af2a2ce0ec5ac2ffee41c1b0613a54557bb99a4cd11ec746ec8f873f083cc9300d4744a9a82eea4809320b465bb16d062afbfdbafe569a23c98a4ae47f06372ed0faad6d5dd9ebbb34e8b5a3d32c64ae7dcc06c69a7c82093e9b34459e61d38dddeef8df439⟩,
 ⟨37,32,0x17cafd0f594cd041b6edabff741df8253ff1c7ad0c6c2287e664168df5ff295db576debfe53b7e664168686361146cffc71f04a83bdabff6ea66820dbf2bf43d66fc1bf5963e8d7274e8729d2b113fe94fde3135a7ae7efa481a9e336660ac7dff7763af290fd953c3bdc02c652bf8907e92fc19f70b2a6877497e0cc1cafe2058cbb85953c3bbb1d79487ab1f7fdcc3c66cc81a8fa6d3d73fba53f78c4ba56227f2a74e8746b8b1ff06fd6⟩,
 ⟨41,3,0x1ed4d7783f2c5d6dee776b1149288daffae2d30bff5f1924c7d474ba21371c0ddaa5aff95d1f8b9efbd93d59d82ee19534efd042e5ecf9e7f3349f05fd5397a40fcf7ea0726e0cff11cdfeb9ec7d59d82eec900c299d3cfdd72ce083fdf781d450f0df66b19fbe98fa95f1922dfb71beb17c64931f52ac624d8a5a6cf6c7bf616e1d839dc3484bbe96dc5de7f0f0cf6adf2cc1f59c068dc9ac29699ee08e879e0a896a93b7e546543be7ff2b97a754e538c91965255e3336fd3b1d33df694bc113db16007961b1c4fa243a3a365b799a1bf78⟩,
 ⟨43,13,0x1e65fc28a51ef7959495ec65391844d509232fa56e4ede7a7a2ca5d69f3886cd929768f60b87ad396314ef0926e30a75303d9c4e79df44c7be8c6562d59d6b684c6b2cce0ca0dfbd376fb09cbd9abb2911668d81ee3f161a4b1b871fd94567f31fb36764bfd579f28144de9af01421e608c7d302ca140d5a81083dccb57513d7e720b46b852d939bdff8c23ce1b2507f25badd9a1124df0b0eecdff959c966f761d4416af88b0d1c2d8eeb7c423e635dc566bc53a5fd92efc2bbb81f0576ee60714803cf22129a5614e98d5102150b80a71597adc4d8c27cfc867f0dacbbb5bc2b458fc3346c0f7⟩,
 ⟨47,24,0x1ecced27078b64086f70bcd3d46adbb73a964c94a02d1e57c6ce90395de6ee29ddeacf896bf77a1d65036fbb423fae7cdb33dd8d9dea0b23bdba21bde2d77af89d90eec115be084351b2753df100a8acd623677638dc7220b46d9e9b0677f5e94ad2ef5ad302fd6e56c969e63c84e31083ce51910efa552d3b44bdfcffb4e44ca19b903d6b8bac14e701d88e2c73faab25f17cb6ccd2590f34e796a7baf6e1063fbf686fd96ab544d3e7c418a2e6299cb3721c6cd00d9e92015e90be61bfc11e702867f7c68534c5d98efa2d26729a9ef5de86c1d847c079254a50ae45b82d659698300bfb7e8ca6fb4d60ccb9d61e02a6212b08db98112ea37f5d7f24f8e7fe8fa8296d9d17977d6d157faa1d390c1c59606df22⟩,
 ⟨53,37,0x187327686d8445b6e3c27b61647f9b48d8846daff59f5840180edd1340b0829c35d7830f837be6246204f1c97b0bffa77d5ec24cefdc162d117d026d167f6613b8f2b93fd1cf019cb9ee91986226a04274f7d3749acadaedec29fe45d2588c2b96828d2358ddbae5300cfdb947b916fee803303aed396eba6c3e2c6a02d4634569d4d2b44a9576edacbedcbbb5a3f2738bfb274aadf40237c0e6f847afe9c92fe94e6df2eb71ea4239eb74913ad8f9479bf0f92f56abeadc85581d9a346efb89bec7dfbd6b2b3c063aa3d4c34ed561779656b3984ea5736e63a1cec336102e66cc46710288e66e7efe4c7da1ba409b59bcfd6ba87ad2dcedc637d5be9029f3d60f2b84b1071463c98ee35cc90e4f96f34284fcc4b729a49f9a32c9cfebb0ec2ec626ece0c18b5b7d87a4a84312ceee1495cd9e150f365818882ccfd22f01477e91315fcf9ba1186d31e121e90b26fceb157a5b5c289d27f4df48aaff482a94f⟩,
 ⟨59,8,0x15e76ffb1f6186eb01ab18cd849b9430bf24357dcd33dd8f14c5bb2d6cc8eefebb497f08f96809bfa6183bf3ca185ddad371f04978bff1d1172e724d08484797b7928e42ad0b7f2eb5d3ca6d65e6dcc49c5cae62ce2ebd6f30e6f948b39ca3b191d8ce6f948b39ce78f3887f4aabff5fda0d0365838f31d6ee0fb45fba958f13dfdf4da85fb76f2775f1de047d9fe03bc0f2853a0f589c7fb2155896666d253659c0dab74f03ec33c12a46d45ba93bcf831e71cee9eacac9c1906c7566b7550095d0e579989d0ecb31db5fd1c7b37d501c9acfd24077e35e2974fb09a218ccab4a068da39ba58497befff8f70db7a37fe1a875be977bec4797ac2c56b4a9a6747161c510b95c1587ac88518e3f7f098915498d903d215741d56339ca2e6b2b8bd5c3fda07fb8bd7125fe8d9c77a6a8c9ae5dbf1fa6bec36a9dada3daa1a9dd40f89e931f40779f0611b516ea6258296f6287e6cd735712e0c7c067db8e9d7168bb92741cd891ccde1122ee657a0fcebb9a51bdbf7b9b373a443b2e96b678497bd6f052742490947e5f7a3609c39102965ebc4b04f50b62a99ef757a2fef27ed7ecddffb0237cdd2dae3dee006a4ef3e1c236a2d⟩,
 ⟨61,7,0x2f50aa0d70ce5e0c40191c2a48fbae06e59595e9040f6a25632eb0d639d9096f5ed0e7cb176db81dbf952aaad944a56e7fdc2dd7ac7dc1c20b43fddb5cab260f71ca555ba849253df4b1eefa26f13bf7504bef0dc9b0f891f58c2d2d2127a7bdb3d4647cb33da12f416c8b2a52bfaa69bdb973e7a79f6b90f69f21644b81663aa27db727f91a9a0bfa22239d92eb8a1d5a2b16331374cbc8e500ae976a0f324d20032546cf0aa458b40e165a7499adefc6d5ef9ccab245ee184805c7f27835d4ebb084d15258a8b2a51615625fcf725b7e5e6343345c3e397f1d80812d0bea9dde3b1386dbc80f9ddb536fa40efb1de2a86ce122487244990d63d1faa4a3237e32b3b05ece078cd065188b05659612d24e30d48b5a5fe25aee25b81d2abed60019bd3be09f4a6891d32ded083d25514a9ae0fd053cf09b61363e9db4cc859a8b4bcbcb13b137053b67b6fc855aa3559c15fca3d74588a71619612495ec78e46a682fefb6e4fc9f455c6681d2268187a1745bddc8ea00ebf98ef9f5adb6675c5ccbf7b276c7c13779f9be65d3d39f0b22bb56915e4c43a67bd47f3f25368ffb873d9cd749d9a69a5710763c6c57cf5714210ddd305b09aa7dca62614a8b0d82cd655dd24b10769dfad40a4c02a430c7dd1⟩,
 ⟨67,37,0x16846a0b5d4d40453fd632404a2ea15ff659c281ba27ebc6536d54e9da87363f48d15beea75f2f458e29a6e8515d75e89b87c4d73b0f31f7957b8ae397ebe8d3bbd78a35caa9a913b8b15ff4bc2aacf774d3ac7a1432e097fdb3212b587e46436938c78eb575c931679532617c376c25c55e4e3ed9a56248712ccf5c5d9c13d6ffd419c8e15409512b5be8c4493c731f365ba804aa14017e778e708609598e2d2978162fab102d76e8327a5bd65eb6e9e678dc122ce2f59ac4ce677927852bb3f8da7fc712edf58c56f049a96cafb8bdaf65f66ce8d8ffa36a7d737f489331f6714fbd40bcd8a8299a41965e01d5c48b5ee466c0ca57ab4fc41c187951b8b89905f3816d63abbb75fc59f19fc6e89faf19cdace1410314c72e1132d8772b2ec7950b026f204fb669bb612e2af2713a8b783d6b3def56ff34c4fad7c3e0a503d5f7a2855ba7d47fcc846d83518da52bcf53ad9e99a2fc677eefbeb4ec4d7e06f61a922d877b74fd738c273115ff9a797c52bc6536b38503744fd2f14273474eda15add1ae173f3df739828e7b929090b02eaf291a1e5470575bbbff2ea5add2a5c9ea65edb169f3637a47e221c7c0ce3968d6a0c0001ff9e7ed9ee139a53764675df30bb13efe039e531ff555bb1a35f2e77c797f1c9eb788c1fc3f042b05dd919849955cabf79a7b573f57cdd455e1a420ed5dca9e28316a213634dce0b1e6edb75230d7de2de523cc55e6ebf576b78cc4b7feee81bfdb5124684cca3466eeb111874b924bb85de1394dc68feea9c47c2fd⟩,
 ⟨71,54,0x1b9ab46282ec41d8d02147fa616575e171370dea5d95f1cfb7226d1e37bff80bc92f2a5f03a6c17b2b8af7e98fc38a5242bdd8ed9839998265cc70a7758c4b30e03d0c24a72709414b15a257d7f3eb543cebc1f444c451bc9bf150d5adef7a6c44bec8104fe6daa39e5046e251ed23b4dadf22457d0595d664d01ab1c41b8bcf9ace7226a6cda8d54475b5f9c74be7be3a6be5fcdad66173d4001e7e2febc498dcbf83e1dc0f331a6a127b51e08cde2d556e29c70cd2a82c6a4c1385fafaf491fc8f0581dc14841b6e2ad7510d7f7cad3793635d62dd62399566aa7db8a92bfa1f51054c1d9efbf2f51f6936f47984dafe9d5eaf865c2398d5bd4819db008d0498c13700ba5cc329ba1e52c2f2dd97a38ca882cf4058070cee48a58cf3a7e3f66e1a7f9d44d55fbd732e96eb4b35027e75d7e68ad61605b6a805c83249229f11330fc4783e02c5534c845754313fe4e1e90e870de70410f7663e9e561f13cbe5ef9c24af457a9aab413a9f2c6ddaef0352caf88eb6815c23f73a600b0434bccb4926b1bfe7504e5a0826e824872ebf3edd524af25c6160e34b4e18efc6909ba3e8dafa3aedd412fb031d080f07bbf594ade370c9750778a806b5f1e805c746289de27f2bc275733b635fd9a790550d8f9ad64d35ed35e98e106e578c39f2b620ec681b9ab46282ec4844e6627a013f4ac038cf0fff2ce7666bcd1201cf61156640c3c3ef73b9b990db7b4cf8f326cffc12d8711f7e95e9d0ff141ea198bd87afcfe81d7c5fc61e6696d89d295f16ef0d7588478baa8e5410a61879de228568af87703fd53b296a65e68a01d351562fd17c51c6e85bc6f08e7b1046ad22711a911c4d56c3cd383683f7d3b92924c7cb7469c5b09258054⟩,
 ⟨73,54,0x5b99553d89ba10250e765c86988d05228ac5890b69177da6ec664299da1b2b7649eecc888bc677eed95df1ba67db24b78fa9b96d53b25c36567e9eb34dec5b3768b8041e90942b546a4bd3a803eaa1eae65e5670f97d8bb62163648a70f630a2fac08e09db91c4942d130260cf54ff3e0b0e9d8cad8b579cd296810d6c6a405254119f9e97ad8ee9cb6df147bc9da06b431e342972cd2d577725573293eae39659e616efde7c1dfeb86cb0b957635995c06265d74b1839a63fdf85589fb339b05e7714ce28a38aaa6c9979dc3c1b50b551f0877aae0e94ab31035587f94fa90c12ac7f0125c9d661c1b94a75a8691c4bf98f67b10f7e6e37f657d24e656c397a6329f574edb38da0a4148f1cd5d8639c6fa4b26e87f3c7a9e3d3c0326b66ea4392ec18159658830471c0fb4f4f0c729a760e4641e686e712483ca5666419be370058077077788da7bd849c8c43dcceabaf9d8f7034c7fb85e1c91556acfdf859533fc75afdbe1859b6bb81b50dd26d12e34aeda4dc981dc125f1e53811bd63ccc2d6d8e81238f7e4f9d3e27cce77719306b59355a7d9cd9fef10edfa0e2e226667b74abc1e92ec0346ea6ec13b256c1e82f71ae588c6229237be1c88f2deb6cfdd15eb34eef3306a681eb49fb632796945b61cf0e15ab0ea0889fdae21924f8de887c49fe8856b67c82c9ba4fc55bba45ae677750e759c7697b7567e00eedde069516274f0c242231ddce67c8f973e60cc8fd573d14549f56adce583fa400316ac209c55577b72e2a5838b54c165c324524fa654113e871c06927465f9411f5df5fcbe1384b6656f6d9c264db07ab1c431a12807139c96a71d60889ce0099bec70c65f39cbd94e871eb3d9dce8464230d1d10a2d6fc4fb6ebe9af29d6304836a8d64924a1e98cc9cd5d8639c6fd20a4781cca3e443ebf58e750⟩,
 ⟨79,14,0x1e1f168677f7a6c9dc9586f2a7d1d9ed67a587e5fd02cf66f6067e338540e216a202ba8e613917e0369b8d9a9bcad6396ed82f2f383fe5ad7468ff59f7a803eff57681ede254dfcb55c6746d40c2671afec91b0f9d283bb8a7cca6fa2dd70c2f360a744d9861e9faa5782f4291dd3bebe00e07a5895b3c397ce6d13ef3c7c8e74655aa366d30ff39fcda8b3149cfa3fc6ff0b9fc97b2796548188922cbd012781bc8169580fd3d0c8018b563a658e2fa4eab57527738084495bcd9f278f0139683215a4bb1f34f87b4ccaba3fd710560bdb940fcd9bff23018bc95342507ae8752b6fe4c0d5ea19e025a431024a7b4b7f0cf50a9f8b6fde84a0f5d0ea56dfc9254f80f8ee6d9942eab4a48899f44a34a530d2694e83048a840de5675b038dd59aa87cbc87639d7880a8bd1e3a42692dd81390c1e49024b4764c1872631fccc93ef9b6216af8b74c5cb7f509e38c913eec644ba90306b2a1671b833b16a3474ea402d3b74487cfaed6b785276e1db5359f12441e86b379318b053870b8d75960959423a6fe9beed4a217b640e0350177b6e9701a71de6113bdb9a76a405b46dbbb7fee7613d8c7292c578a7e414d05e53a0e59854acb75cb3d8a16a842802cdaaf83441a0db1ae4ff087bfb3760ad8fb1eacc5dbdf36cbfa51f4e3a1084d728a7c68101caecbee408e48ffcf0dcadd441a5ed9714c3663b877dd176c74228e9526fd1030157c92f2bf7068ee91861b76aca506aa6b5e5c3bc85ec2f161acd0ba30f1e33f7533b0b55cc1900b7fa7ce89cd5daeae013051cb13df28f770992525b5576579ab7e653d829a587362f21484917d54dc2104dfccf7b4bfbb65cbd04d8e0214e4d5918ef6a1fccb0cab58868766723608ec0fbbda276be222ee0eafd42e758e501672b013e0397ef91af084a04bc4e66bda9f2f8e4a3edb7b8bad2af0de826e9c6e7fbc06bd67d17062b9638d145e5588bf15e7fe72086288225542779b71d061aaef83f36fc6cb19da347058d47472710d2b64f6e936872c116c92ccd64ae331f96bedf814789ef20b87cc3fd99c93c61ca4e797b045c889507bb0e255a5e5b35322f43a83d91c1a00⟩,
 ⟨83,32,0xbbe3909957acb09ff9027fef6fd849e8a12bec4261e2f7f0f87ffea24802a11d49f0328678fc0deb29c21f2f30ad6cebe0fa631ee8226e9a71fe17ca4db149cc5f7cf48eaba59e0d6182f1f601273548c7ddb870283f6145b612a7f8a3469fdddda87c3c0b2be71cef27a025b6fdc44f6f80c403792121174a3488b7335fcdce6679979f49316d4619b32ae0a8396e0355da6d4bf6d8ec5c8974d694e2afa1e9d9925fe654eef1dbf38dec5eeca5463ae1566d67c1971391aa51ac1911341651d5f1181c6edb7b6b5d45b55cd84376734ed0b76d6062b29c1f7b31be95580d4f923bddecf599558b9c9e6bb198749a519cc1f8490e03541ddfcc91b7c9f0aa44847d0133a933ddd9bed65da73c353b2a67625725461681847c4c58a0ea7701fbae0d3f59d58ec5b374b314466eef7d3136f0c65de51ddad71561d59678d0b769edb0070ad4f41a00a42d5df570cf50e0a6df5f105bea650fcc9e292c4cda04a586b62a8f45039ea581843c2577cc2911826a88c5f8204df8cffdf9a601e7dbb75aae14616d26c8f1bce00faea0fc996da9e8d53009126537b128f54deaef1b8dadabaf0b3c7ba331b88b747efece3cda7fd50a30c82cd59182dcb33e4950eb68b3c773016854c363c09cc91b7c9f0aa44847d0b6185afb93237599bd7af328d60b5fa102257945fc24ecd2298652f48f5d5db28de5049d109dafa0e15ddf2d137d5e8b324a6ad841b182b61eefc76140459266444a1a5688777513b289df512952511f0cd576bfc783afcf2f4ab39a1a1c307c1f8d2faae9bcad6652c6dbc300f571dcefd540e0bca28edae724875eb2178f905216fab93f1632077edc9e13401a0a4afa738c8f5d2fac71471facfeb4238e797b243bae5a6a203bd627cdc068ae8a91285a4a1f7e80a4ef0483658a0a19f638024443b2ea2bdda5fbedf6b219e5319f836a3c6b284fc0e19eb6ba8b4db0ac5492065c2e3422452576b42f15b8958b488ba1b461113bfcac4f96543f55c64a11ee4ce89a042b374c09460f2788ee53975b1d8a076fa2e7b1ef94e2adf3281cd13b69805140b30bddfbc83b11487523fa7d787a09aa7f0254e5a7c56562deca327a94d51c7778e72dfdb50d83ab9765cbbb20e49b9fabda809a1f9f37e6bde741c31d08c18a53269e0fe4365b5fa2c6acf79a27442fe227355f40ab3948ef1a2ba91d585002fa38c196d6⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p9i0 : (stored3p9.take 14).all (genuine 96 27)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p9i1 : ((stored3p9.drop 14).take 3).all (genuine 96 27)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p9i2 : ((stored3p9.drop 17).take 2).all (genuine 96 27)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p9i3 : (stored3p9.drop 19).all (genuine 96 27)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p9 : Valid 96 27 stored3p9 :=
  convert ((combine (n:=14) portion3p9i0 (combine (n:=3) portion3p9i1 (combine (n:=2) portion3p9i2 portion3p9i3))))

def hit3p9 : Ark.Hits := [
  (-11298093,-159,27),
  (-9797850,-99,27),
  (-9781083,-126,27),
  (-9299295,-234,27),
  (-9229194,-243,27),
  (-8991243,-270,27),
  (-8902710,-279,27),
  (-7898103,-126,27),
  (-7480890,-387,27),
  (-7021755,-414,27),
  (-4770495,-522,27),
  (-4552938,-531,27),
  (-3872619,-558,27),
  (-3636630,-567,27),
  (-445338,-675,27),
  (456165,-702,27)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn1355 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-1355) 243=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn1112 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-1112) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn1074 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-1074) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn1034 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-1034) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn995 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-995) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn958 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-958) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn919 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-919) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn880 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-880) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn840 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-840) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn802 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-802) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn762 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-762) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn723 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-723) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn684 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-684) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn644 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-644) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn606 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-606) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn567 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-567) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn528 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-528) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn488 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-488) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn450 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-450) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn410 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-410) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn371 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-371) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn332 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-332) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn292 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-292) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn254 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-254) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn215 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-215) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn176 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-176) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn138 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-138) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn119 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-119) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn99 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-99) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn80 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-80) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn62 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-62) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn43 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-43) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atn23 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) (-23) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atp16 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) 16 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atp56 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) 56 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atp94 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) 94 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atp514 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) 514 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atp934 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) 934 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p9atp1354 : Ark.batch (row 32511000 3 27 hit3p9 stored3p9) 1354 2=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p9j0 (X : Verdict) (v : ∀ y ∈ hit3p9, X y.1 y.2.1 y.2.2) : Pane 32511000 3 9 (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=945) (r₀:=(-410)) (m:=1766) (j:=2711)
      (stitch (l:=(-1355)) (n:=553) (r₀:=(-802)) (m:=392) (j:=945)
      (stitch (l:=(-1355)) (n:=360) (r₀:=(-995)) (m:=193) (j:=553)
      (stitch (l:=(-1355)) (n:=281) (r₀:=(-1074)) (m:=79) (j:=360)
      (stitch (l:=(-1355)) (n:=243) (r₀:=(-1112)) (m:=38) (j:=281)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=243) (b:=(-1355)) (by decide) tested3p9 survey3p9atn1355 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=38) (b:=(-1112)) (by decide) tested3p9 survey3p9atn1112 v) (by decide) (by decide))
      (stitch (l:=(-1074)) (n:=40) (r₀:=(-1034)) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=(-1074)) (by decide) tested3p9 survey3p9atn1074 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-1034)) (by decide) tested3p9 survey3p9atn1034 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-995)) (n:=76) (r₀:=(-919)) (m:=117) (j:=193)
      (stitch (l:=(-995)) (n:=37) (r₀:=(-958)) (m:=39) (j:=76)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=37) (b:=(-995)) (by decide) tested3p9 survey3p9atn995 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-958)) (by decide) tested3p9 survey3p9atn958 v) (by decide) (by decide))
      (stitch (l:=(-919)) (n:=39) (r₀:=(-880)) (m:=78) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-919)) (by decide) tested3p9 survey3p9atn919 v)
      (stitch (l:=(-880)) (n:=40) (r₀:=(-840)) (m:=38) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=(-880)) (by decide) tested3p9 survey3p9atn880 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=38) (b:=(-840)) (by decide) tested3p9 survey3p9atn840 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-802)) (n:=196) (r₀:=(-606)) (m:=196) (j:=392)
      (stitch (l:=(-802)) (n:=79) (r₀:=(-723)) (m:=117) (j:=196)
      (stitch (l:=(-802)) (n:=40) (r₀:=(-762)) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=(-802)) (by decide) tested3p9 survey3p9atn802 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-762)) (by decide) tested3p9 survey3p9atn762 v) (by decide) (by decide))
      (stitch (l:=(-723)) (n:=39) (r₀:=(-684)) (m:=78) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-723)) (by decide) tested3p9 survey3p9atn723 v)
      (stitch (l:=(-684)) (n:=40) (r₀:=(-644)) (m:=38) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=(-684)) (by decide) tested3p9 survey3p9atn684 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=38) (b:=(-644)) (by decide) tested3p9 survey3p9atn644 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-606)) (n:=78) (r₀:=(-528)) (m:=118) (j:=196)
      (stitch (l:=(-606)) (n:=39) (r₀:=(-567)) (m:=39) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-606)) (by decide) tested3p9 survey3p9atn606 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-567)) (by decide) tested3p9 survey3p9atn567 v) (by decide) (by decide))
      (stitch (l:=(-528)) (n:=40) (r₀:=(-488)) (m:=78) (j:=118)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=(-528)) (by decide) tested3p9 survey3p9atn528 v)
      (stitch (l:=(-488)) (n:=38) (r₀:=(-450)) (m:=40) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=38) (b:=(-488)) (by decide) tested3p9 survey3p9atn488 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=(-450)) (by decide) tested3p9 survey3p9atn450 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-410)) (n:=330) (r₀:=(-80)) (m:=1436) (j:=1766)
      (stitch (l:=(-410)) (n:=195) (r₀:=(-215)) (m:=135) (j:=330)
      (stitch (l:=(-410)) (n:=78) (r₀:=(-332)) (m:=117) (j:=195)
      (stitch (l:=(-410)) (n:=39) (r₀:=(-371)) (m:=39) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-410)) (by decide) tested3p9 survey3p9atn410 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-371)) (by decide) tested3p9 survey3p9atn371 v) (by decide) (by decide))
      (stitch (l:=(-332)) (n:=40) (r₀:=(-292)) (m:=77) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=(-332)) (by decide) tested3p9 survey3p9atn332 v)
      (stitch (l:=(-292)) (n:=38) (r₀:=(-254)) (m:=39) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=38) (b:=(-292)) (by decide) tested3p9 survey3p9atn292 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-254)) (by decide) tested3p9 survey3p9atn254 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-215)) (n:=77) (r₀:=(-138)) (m:=58) (j:=135)
      (stitch (l:=(-215)) (n:=39) (r₀:=(-176)) (m:=38) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-215)) (by decide) tested3p9 survey3p9atn215 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=38) (b:=(-176)) (by decide) tested3p9 survey3p9atn176 v) (by decide) (by decide))
      (stitch (l:=(-138)) (n:=19) (r₀:=(-119)) (m:=39) (j:=58)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=19) (b:=(-138)) (by decide) tested3p9 survey3p9atn138 v)
      (stitch (l:=(-119)) (n:=20) (r₀:=(-99)) (m:=19) (j:=39)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=20) (b:=(-119)) (by decide) tested3p9 survey3p9atn119 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=19) (b:=(-99)) (by decide) tested3p9 survey3p9atn99 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-80)) (n:=136) (r₀:=56) (m:=1300) (j:=1436)
      (stitch (l:=(-80)) (n:=37) (r₀:=(-43)) (m:=99) (j:=136)
      (stitch (l:=(-80)) (n:=18) (r₀:=(-62)) (m:=19) (j:=37)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=18) (b:=(-80)) (by decide) tested3p9 survey3p9atn80 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=19) (b:=(-62)) (by decide) tested3p9 survey3p9atn62 v) (by decide) (by decide))
      (stitch (l:=(-43)) (n:=20) (r₀:=(-23)) (m:=79) (j:=99)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=20) (b:=(-43)) (by decide) tested3p9 survey3p9atn43 v)
      (stitch (l:=(-23)) (n:=39) (r₀:=16) (m:=40) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=39) (b:=(-23)) (by decide) tested3p9 survey3p9atn23 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=40) (b:=16) (by decide) tested3p9 survey3p9atp16 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=56) (n:=458) (r₀:=514) (m:=842) (j:=1300)
      (stitch (l:=56) (n:=38) (r₀:=94) (m:=420) (j:=458)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=38) (b:=56) (by decide) tested3p9 survey3p9atp56 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=420) (b:=94) (by decide) tested3p9 survey3p9atp94 v) (by decide) (by decide))
      (stitch (l:=514) (n:=420) (r₀:=934) (m:=422) (j:=842)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=420) (b:=514) (by decide) tested3p9 survey3p9atp514 v)
      (stitch (l:=934) (n:=420) (r₀:=1354) (m:=2) (j:=422)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=420) (b:=934) (by decide) tested3p9 survey3p9atp934 v)
      (apply_pane (h:=32511000) (g:=3) (k:=9) (n:=2) (b:=1354) (by decide) tested3p9 survey3p9atp1354 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p9 (X : Verdict) (v : ∀ y ∈ hit3p9, X y.1 y.2.1 y.2.2) : Strip 32511000 3 9 1 X :=
  of_pane (span3p9j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p9
