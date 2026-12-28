import BriarSieve
namespace A366724.Briar

def stored3n10 : List Ark.Mod := [
 ⟨5,1,0x1f80bf3⟩,
 ⟨7,3,0x12f1c7f79e630⟩,
 ⟨11,7,0x90b197af64b8a27816b2d107fa9dba⟩,
 ⟨13,8,0x1994692f015c027bed6ddb06ac5dfa4a4b71a794741⟩,
 ⟨17,14,0x3be11283acfa4e37248e634e0cd3831239938dd2b3c1c49f08fa1ffc64592e77c645fa1f⟩,
 ⟨19,1,0x13a785e12947a79ce0ddd87006cfaebb6f736af2012f806fc6852357d9c6bf5287b09349253acc4f015e6c1e268⟩,
 ⟨23,6,0x798cdc67a17437fb797602bcb7160b2bf96d8e8085c33d923fe7d53cfc18c705212a458540ba506fde74c6301cf77ea57a7e6ad6ad35b8d4f5d8cc9b49f4764501f3⟩,
 ⟨29,13,0x549ab376511f435c9c7bffb75628189741e9ea9179b7655f8f7af1881c57bbf65abe71d4a4515f893ec006f4fba797305ee8a15dfd80fdfbe8bd369f4f25835626b96be4e141b6ced1b15e38e135bfb046cb30a5e9439f25c178a557ca3655e9a02ba6bfe1d7f091e⟩,
 ⟨31,21,0x254ecb485fceacbbf7494a94d002674d447b1d1dd8180511cb8f099e51bda708018e37a41161e2bb3b7046c0681547bb99a4f21eb6c64e4943d9a4cf7733df10c77b7ec09b1bba42620ba0421c766d987de60e02ff35049716238a3e0f687e9da97b3f64d5fa5053738231e82bd612fe8a056aa58f6180a2⟩,
 ⟨37,32,0xbddb450973baff22b9c815b601cfe261816565b200be2cd0fcfc2ffe0f16bbc058069ea60ae0c11e527ca13621a9b7a230b5f701ab3fd6338978ed0d7309273ea1d520be30d903983cf4c579b848ac7f51ed9589bdd19b7743bdc2ca952541ff9cfec397f3128c610a3562d1e2115fe9104a5e7101ca699329668dbd3914da3057719107544544bd7fa3bfd2a9d9f7979c78adce4f1526a766584c2d324b914da8cd8dbfd3a61561b2441b⟩,
 ⟨41,3,0x107ab8dec514cca447c44c98fa95f19981b80b94bc3d2c59fa517389acb26ccb02af1fa7303c6a154477e630b613bc1ee9f4b3dd85fec7741dd419b39c55f35fe0dbc0d80110af31b4490550755a6b2dd0a5c983998a5ccb4ffcbda76335de808de9094488e7995c07ee26bba0d6add0e8e37bfdd0f3b554aad3cdf93ff79768b51bde8457359e9fc282acf322eff8c3c840c8bddd8bf9b9dc66203fffc9c69cacb53d4df7179313c70ec6212f4965a6789b507d01e0caec71142dee9ef46f9f6347ad407d3c4dcd7dd7d8fa47939c049fa3f⟩,
 ⟨43,13,0x1b15c075f6aaee5a1df51badd7b1d9678ad396314eec3003be9bf2863af9000b27ff9ad11de1aa0fd6930386302ba94a14a6a1dc26baa89e9ce22a84b603eb64e9e55703e454bd6e26c61388b2e95e12990a0edf4fc3a7e5b6c55bb4ad4ab897eb7df0373a7b641bf02a4aae18bd60e1bbe6e4fd0bde5a7ce21b36435fa2e1279cfc87e397f1dcbc438fcbe4921865a88d685a426fb3af62b1a0ef68817facb9ded64b331b1b648a988441b8cc43ef7ea554ab897ee9598d1c6820b19f6f6e6c315411dc7ae0e6d532cf783aaa1e9a0580f4a862c03ed82f1c491bf24a44a6d37dd73ad6a2bf39⟩,
 ⟨47,24,0x547ad897d448627ed6c085ab127b2eb70a1368b120aa0db2ce2831dfe17646b92b4f6eab2f8ea80acdd5055dffe9ec7e7b0fe0857d22940c74ed07e6757cbae8cf9253dcbd2c97e13b93b9ca5edfdf748694749362aff6fd6e94ab7996fa9a1c4a2b65d209c79065f6bc49fdd39ce75b6de4be5e60d1365de4ed7b37b69ef41e3ae97816dd3ecbb3c613da954591a53088f19d1b2753df086bbd6baf4a5693b547d28015d3948635e9d567260d3754aa037877ec5607280bbdecbb3292015e90be7d8c7c6acc6c30eefe957caf306d1b85a1e533c0abea59a81d330cea8fcae32bec70da3fbfadecd2b0e82d98e3cc40491236b36c5e005a456037c909af7a408ba0f16ebb4512e2cff379a9aff08a556e2cb086⟩,
 ⟨53,37,0x31d2b6210dfea603e69fb1074f20647126a03770840b5115eb0ec12019406f997fd3c8f09d0e462e24b50addd219e78c1c68c042385dd2d1aa696aba0db885cc850e764f83850eae66cbefd162d8ed4be21bf3be2da668b0a8958858a581781407ff597c668ea2fa22b708f37025afb5894a526b6c511829789c83ae2e7f200f976e8edf98bed266f2bd159a63318591114977b68814da1021cd6f37a60418571b106488f1882b390d863faed146ea3573284f9cc93fede468c3ae09c8f4af9d32d10a28c83c5ba9dff60157bd999108827c0fcf460d7a5071826d41d1b9a91033b4ecae6f538ae2fc22317615bbff7b831d4659edef4ee65441b82cbba5a354d2d541de252d0c6e4b1fa771bdf0f50c7de6350e6fcd594046dffe90cd4343f1e2836011d38d98c9a17daacb0eb2303245a4344aa90cb44ce86fd7ce75479f265ecbf64ed168d16b056616536d665adbb300a199f7a3bf8689034e2dd74ae8⟩,
 ⟨59,8,0x94a7ea6058ef902643c54295c403f532ba0f6fbb3cf74224f82906d7a8d98fc19275f37f7f3418695da6442a25ec6b4e52dce8cbbaca475ff7e5392d4b024c0d2f30df872ee55a591b6f79f0691b516ea46a2dd49df7c1847879d0c5a66229f7858502e7b0a7db03fdcacc895672e60e3cafed0681b25faf1c85d1f3d62bfe5b01dd2f688feab8ebed382e21013453b67c2e6022b1baccbdb3881a66e2a6193a2788efb64d8696c3e35b5ea087ed21c0e7be95aa8b1d5f139534ce8e2c395ad400e9eeadb9a2eb77c4b6914044761636524593abf779b516ea4ef3e0c2433b989edef7fc60b20d8eacd6eaa1adc4ae0c74ad7f5f8ab3ee520545c46b9ee1c9b3253c06c295aa84bb0b451daef394b3fc50a970f54dfdce2fdb3f3b54d5ace06e716d9f5e47c27a66c24dca301ab19a562b53de3654cbd59593879c73baef0662d321262826cc16f99b46667423801339e8b579112ea4145b59159265f5dec12f563c46b9ee1c9b3253e7e246646baeed0ed4d412fdbc5ef93753a17754388e40f2db288ee5cd61fb71ae42538af9b039fdb82a3abe29964d6d2e6652feff63e94f11b941e35e1bff59e3a6e807c2ebb644a413⟩,
 ⟨61,7,0x1035f39121929a0d481c876f0fcb4d4747d15cd15180f31cadd8fcfaef2c86a59856cdad5e7a634583fe6a31a2d5e1d707e829e784d88d068828a88576b6a972c2b936f16776dee679f1d4d41ac66b3a32abb05cc188d3b3ddbe121ed14616599ea388de71153a773b30f61608f2bdc6122e4b91b52c48ca87ba804167a2f211fb83e4b128b618218e7a53f9a9e12ecb628a735c039130a30348e351e301f71bdd53f5d453c21c6e57e8e1c8c0a89a1488c2f17f21534a73bbc76270dd0bea7c7cff37b499413b619250ecc40d6d67321aae4ea498195ceabc8bb9b779cb14618723d504ad3ebb55e3142093fd550b4c96a62886e971fb865e4ea6cc4f0ef44c1a64bb891f372ef46614ebb377a9aa5414a4091ed99ca4ead7718a445f4b5bdf1b1fbcc5a79b37def0b9267bd6ae0afe1d0dbb1bf5c3e4e8203492fbbcc1749ab97a426ecb9a29958b78bc2fa691bb7ff5918203a558d8b777058b587fcf72cedbefe82cac4ff1e0eade684a50b2e3bfe76a523af5da506b8672f00bd4294702cca30cc5da83b45e7d0c1ba6b069ca7df013e8b182f2006894f2304b399bd55ec1881de39566ce3c7859213deabf4f037f0d4dc57ff33485cf3434e5ce4b12411cbfe7f59e40a593b53e9b35b3edb9b2f62⟩,
 ⟨67,37,0x12fbbf0ae23ceb8e9174be2eac3947ea3d4c8746f62ff9b535999635a8ad2a51ab0e6fea8967c5fccf3ee21dde74560c755239c176db95d51f07bb908c0a6dbd5da9466e2c9f78d7434f80f153cdb1f291c0034c9957f28d83fffb38c4bac26c72414305c2e106742e3e3018ab914a395ebb9f821be47f5ac8139f7c152ad33fc5f41280906b75f3406b2df6ccd28688689e460d2e0e520f970e99492fdaefe4b2381073fe52fec609445cd45150a759ccc64c76a5b96ebb12f27bcbd54041348bcdffb31ccf7a98da9d72e47af2e1a2f999bd1d3cc573ebd4cab9aabd0ce95a0380f7cf49685fa4f2a9cd5ca514505f84c661f294157e810bc5d7ada5f07d25926aa6fff7d83ae1f79c11fecc3d2977b48fd911d15d4486740bbdc7babae4cf488478f0cb535ee6c380d814115e646e83520606d723c39d6ee21655ff429384968c9c101a9b854ad84ebd37eb5f24f0ed0abd7d65f9b3920ed3c2847ffb4cc9a0f4fc0ece9f715852a88217ddf73f71cff066c15d80bfb4eb88a18cfa98e8c079186b492e3f1b2ab06cfbc9ea1ead533843fd2c97f299eacf75964032c69490fd83497b3af34d1394db0c54237854d8d37a1381058b8b4e9ad876a77e4d03401e3b5ff525ad6aebcbaab38b607c83e449f9e4efaeffac5d47df7ed5948d9faf194dace140dd44ceaa98c35bf8a08d9a006ab1c97ee0d6e2e25ea264ecdd42d4dceeaf16ef044659a15369623671ca8aafc67d777828949014498828712dae21ba46b34edfbcd58bb77b764a58bee4260f4⟩,
 ⟨71,54,0x42f987a2aa12ae34414f4b013d312b78c6aa29e21a84454ecd11a91a7a4eff5be7021c162ccdfc92c3d7e410cdce82c3b11981731986f91eefb305f0a44c424bfed6fd05b9f03ed60d870e3192c9a42517ecce61bd7b4561b8a9a4fc002f97a92d202596f5c98f06ba53812cd177b74f952a5be746535c0569527d75b26fcf7573f76288bba6a15716664f25e58ba77be5c8120e2a06a74e7c4f8ddde3fb1a0ca1735aa0b631b8a2365e4ab3d6a261ebb64977be182d6fb96ddac07bed18f4432bddc6f1cb73bb5b619b2970347358513aeb80faad5341939c279da3ceddb97cb63caf2477391d6bb35cbfce84569213eb8da782047077a0c1f4abc9224586290531e807fceeb48a3eaf6af8ad76bc920b8040742bd4e3a3470581303319ac39c556aa420b784bf0fd1caed72a79e8b913e97dc0cbca91a1c4bfb35041c24db442218381edbad6e9b3341051438e6a5f5173c09b4a1f948b3773cd6e94fd0bd70fa82e76aea19de4d0ffa9e858c34c225ada3cf098256f98f18ab5738775c19440f5d5bb5ae00a3491ca1406b2796ba6bb9632e8951a51cb7351ff32cb9c5415d1aa9075808c85ac98ae206d211417d9dc871dab3e1a72b934f9f2e8731d84899a82c4711d59a19ee579cda79d62a99abb7d21f549fd1ddfb248ab3fe7e86b105c471dd7d4e45068b2394b8b58ecbbf80bfd9c11e3359361a07c699989c95608543846a00e97fb8be93172696e8db673dcd13257b0fb25f4d92d39b18ea7eaf923dcbd8f7165074a4b16a509ea319e9bdff34ffd070468747e9301c76d164653980e1798061e7c63fc934cf5327034800b6b4901d71d140bd4a3a96987da089848ba16d95d1e3b8559e5f5895b08e75448ca9fb1e91⟩,
 ⟨73,54,0x135fb4b38677c15f955c740f1d5f63ef69526e16b1daa9e1cd6810e610220a70e2c6c457d603f9919b64c49389e000e09f459df7917e56a7f60d6da71904f953341ac633890f1bab533e79a4b07069dbd398599c418baacf2a16ba74d4173bb20181f8ed7f6f3fda1e312f714bb3c2ae5728278368852bcc38f9d333362419e096734e170beb8a107df91051d06511ebfbaa2dbd1b085cbc54a6dbaf01acf96b887dd9f20053bcbf72efaea2a7afc1b06f2c0e47bffd29aed47549276b7a079521657f4cd90794cdc1303c40441f9483eb1abb3a52d95404a700415cc5083e064094cf59d77e136918b565e770c7bf55b07ea5e442f0516c334a442de3bbdcf914fdaf9903112b39004dbfcbfd7d1ac9675c7200aa715e31a58ceb979065b1c1f1da6db9db95bf7df807bdd6c70a26bfeb22c742790b8d12a4db8285ef9dbb49d4874b34f9e31d82988e713407dd78be6713a257a0ae428f0dc89be6a7976368ac3871af4a65d63c6eef147ae245a3c122a25f87c32642580a5c52f406a7c2bbae8d68b4adfcd7b935f28bd7c5c3d4a5b18c1018f73c13ad7e13bfebd2b565041b975128218146f0b01756f6157e25f450aaa276f079cee009e9b9f9f662b4e326965997fd3dafcdbc332a91ed96343a95407c59970494190f5851b215e2c72534d4cc14ee939b69fd020fa0eeda8223908e2bec1f2a827f5986f4b832da910a6918ca53e0e3860469b5ea42fa7f771ea6cea43fdf3c2a806c9d9ff91353fe4d0fd4d87965721ae1120dfa596cfda3fa657d635e1aca39afad4c773884c7f49cb7af96d7cb00bd4c4642668c4ca6952d0d8412b95169c1212534d8a5cf820f1fd59aae6282ad207425e369e250e27c1ac68a0808f6f51cfa0236d512716fe0bd9b805eb8a81349351b18d950b50888568548413768a98b91ad8ff⟩,
 ⟨79,14,0x16e63e334a9483ea602c5353b7c694f879bc9623c46952e9378942204b8df6b336fcbf413f788a31f4e856d7a341cc4e6e6102d0c9d9e97ec3155cf5cd3407e07a975d9aad8dbb6e87dcdafa33ece4d70ae55af60b37b6aeb36c1971bd0da6ae135f19eae7d605aae0e3f78a2ef904369fef78849c3c69a246184dae2ce5ab7eb55fda995629a57e23ff0aa25d33720eabdca4593ddcf3689f74aeb085ccfe98af69586a9dc520de6ab9e40b432767a5fb0c61875773b54c8134dd6487f50f005d3bfc8cfa28a9efea49fd69e1cc7d4d7a66ac3a799813584f34157c635669048ead54dbfccef1e1198068057fb7340b67fa998e264440e3c3642ffec4a9c5456c89fbbcab658c19d33709566b81b8a68262b1efb8c0caeb1b2f62ec1f45b770ebf2a04c87ba37036006ed39ce8eea1ffc57d49566d82b632dc3bed0eb6f9a12f6ed1890245b4712fd20c1fc1513fd906b9f2b4c26c7641160e4ba637bdf7fec9f13603b112b2a273af99028e7dd886e27e66bef7f973656d7817296cba7ad5333f4ec54d9dffc69e33325cef0a6891d2fa7f65cdeac592f43d4e075ce0aa10b68065b321b576fea10cf9a418c020ccd7a65dcb993874935ffc16faaae9e48f7a821c32033f31c3e9aa39750d919507da0fca89a4732864251791a13d283984b02f4685615f74ed34d91ce7c55e8d56f304ed5c98805b2a59e97ec3155cf205a193b9b7f6771409e76a5dc1c076c68c91bcaf3e11395f9b4c0bb88e4e363b8c947bdf5583f58229ae725a2bf716cdfd67b1215fb3777499f49be27e7e8f16bd2553fac240f5c217b7eb14749dffa7585ea8dcab3f7a0bab15bd73bb56bad0c6ae28b64f28d14c0b7c4dbe5024c6bc5cc7660fece6bade34785bf9621470191a6d9d0e5398126ddc0faa5569ce80a38a641f79890f2a0b2e9232e1225cd37028c6906ea465abd5502e4000fe81617768590708f1cce14f44d7a824a9e004446834b3f44d624f4f06e9ed6e78c9c296015938a3de3be9a761dbff46b998e14347d603cfc1210b008494cc0de4f735934e66b92d573fe40778df030bf215dd9ba61b839ee984d8ec822c1c9ae7ca⟩,
 ⟨83,32,0x12603861ba6e86474e10c58a9240cb85daea2d36c2f59daa11abeab7ea6ece632becdb0eebc4217e68a89892291c4c8f914aec7e07751c7c1b8a0d0115f21fd5b5ed630986845bda501b9ca355b69f852039cb9c117388cd2e84f543448df6960e7ce2bfe4b2f2eb66fd1249d44ebe25d43652abd7cea51dff3418f16d40407a0c97bdbe4de70221e261a8b3285a2d431fe21ba29ed5307efe879f303336ed04ebb88f62fe78ee10d0b8895af385ad821cd184d478469384a3ab6ca0dddd69e1df57a2b8e729b2431d7dead60a69fb6db3e29109f061075f0f9f3b2da06cd8ca29fe2cead4a61228c645e398628a93a68016d3b0c71426d7afb6dbcb1086f0222637121c48a7e4f972ab4cebeeb15360d9eba71c6a739feb2fbb51c60ccac5a67756714a8c75bc76fce37b17bb1abbcf447ad57e26fc4f94df9ff2001457ee0d7dd955854dd6aa61420467f25f79486c3fa1ac137f937048509e2c9ce42c9e58b5d3c7f3655a70b8053ce35918b7f86fed8b007d858e37b38da8af31f7647fb7b9445677f742cf8a05916a40739706e728d56da7e1fcf09272d66a046238a8707ba6ba0db82f013af09a7bfc7db2ec5acda2839f0f5900ba247abffd76d3718dc4b13267f6ae313f4dac0d69148fd2c37ad40839e3f9b39ef1a3b3d1344b7ee4af75e7408129081e2e6ba53ff81955329cdc7e6a19988bd681863104ee1d09e526302e2b7998352dcd83c74993944fe938d69dbe749fad95a72652feb7dbb4b948810c12670cbf1f5c3851b14c8b96e8b9b89d7280e79fdb0f719ba15218f84671fbd77de6da704eb819cd4aa05bf4d7f46e97c496810901131d55a98d9e32c516e0be2c4e55a778e10f4d36f2efdf682c45ea23fa89089867569442d93d8692f0e6b40284eb2e22e063b386051b9ed5588ee64d134ba2a0110ed85ae268339be1a9d40061fb7cf058a88ba2c98456365aa2c3b86ba56d59a107c6b2b9f94912f48c152b75c61c3e5577b3cf1d1b6d1e10ef7a71f769ea060912bb98a04cdda62c60f09b6780cb7b8b02e62fd288afd5d5d3e3772323f66516d57088e8d3c936b69aa2224f4252387716fd556e4b87a5d55f79d12d24ef834a50880ce16e479193eefb4deaa9a4f34ebd4b347d7a4a7daba0a672f62b0b789e2704f5ea25ed81f5141ffcd53a1a925914456c6f2eee88cd407bc368c22277f9589ad222e⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n10i0 : (stored3n10.take 14).all (genuine 96 (-30))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n10i1 : ((stored3n10.drop 14).take 3).all (genuine 96 (-30))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n10i2 : ((stored3n10.drop 17).take 2).all (genuine 96 (-30))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n10i3 : (stored3n10.drop 19).all (genuine 96 (-30))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n10 : Valid 96 (-30) stored3n10 :=
  convert ((combine (n:=14) portion3n10i0 (combine (n:=3) portion3n10i1 (combine (n:=2) portion3n10i2 portion3n10i3))))

def hit3n10 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn3155 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-3155) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn2735 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-2735) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn2315 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-2315) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn1895 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-1895) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn1475 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-1475) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn1055 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-1055) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn635 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-635) 62=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn573 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-573) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn517 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-517) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn461 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-461) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn405 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-405) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn349 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-349) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn293 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-293) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn237 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-237) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn181 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-181) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn125 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-125) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn69 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-69) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atn13 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) (-13) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp43 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 43 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp99 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 99 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp155 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 155 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp211 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 211 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp267 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 267 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp323 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 323 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp379 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 379 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp435 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 435 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp491 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 491 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp547 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 547 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp603 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 603 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp659 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 659 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp715 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 715 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp771 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 771 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp827 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 827 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp883 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 883 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp939 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 939 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp995 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 995 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp1051 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 1051 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp1471 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 1471 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp1891 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 1891 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp2311 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 2311 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp2731 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 2731 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n10atp3151 : Ark.batch (row 17350000 3 (-30) hit3n10 stored3n10) 3151 5=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n10j0 (X : Verdict) (v : ∀ y ∈ hit3n10, X y.1 y.2.1 y.2.2) : Pane 17350000 3 (-10) (-3155) 6311 X :=
  (stitch (l:=(-3155)) (n:=3366) (r₀:=211) (m:=2945) (j:=6311)
      (stitch (l:=(-3155)) (n:=2750) (r₀:=(-405)) (m:=616) (j:=3366)
      (stitch (l:=(-3155)) (n:=2100) (r₀:=(-1055)) (m:=650) (j:=2750)
      (stitch (l:=(-3155)) (n:=840) (r₀:=(-2315)) (m:=1260) (j:=2100)
      (stitch (l:=(-3155)) (n:=420) (r₀:=(-2735)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=(-3155)) (by decide) tested3n10 survey3n10atn3155 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=(-2735)) (by decide) tested3n10 survey3n10atn2735 v) (by decide) (by decide))
      (stitch (l:=(-2315)) (n:=420) (r₀:=(-1895)) (m:=840) (j:=1260)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=(-2315)) (by decide) tested3n10 survey3n10atn2315 v)
      (stitch (l:=(-1895)) (n:=420) (r₀:=(-1475)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=(-1895)) (by decide) tested3n10 survey3n10atn1895 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=(-1475)) (by decide) tested3n10 survey3n10atn1475 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1055)) (n:=482) (r₀:=(-573)) (m:=168) (j:=650)
      (stitch (l:=(-1055)) (n:=420) (r₀:=(-635)) (m:=62) (j:=482)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=(-1055)) (by decide) tested3n10 survey3n10atn1055 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=62) (b:=(-635)) (by decide) tested3n10 survey3n10atn635 v) (by decide) (by decide))
      (stitch (l:=(-573)) (n:=56) (r₀:=(-517)) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-573)) (by decide) tested3n10 survey3n10atn573 v)
      (stitch (l:=(-517)) (n:=56) (r₀:=(-461)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-517)) (by decide) tested3n10 survey3n10atn517 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-461)) (by decide) tested3n10 survey3n10atn461 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-405)) (n:=280) (r₀:=(-125)) (m:=336) (j:=616)
      (stitch (l:=(-405)) (n:=112) (r₀:=(-293)) (m:=168) (j:=280)
      (stitch (l:=(-405)) (n:=56) (r₀:=(-349)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-405)) (by decide) tested3n10 survey3n10atn405 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-349)) (by decide) tested3n10 survey3n10atn349 v) (by decide) (by decide))
      (stitch (l:=(-293)) (n:=56) (r₀:=(-237)) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-293)) (by decide) tested3n10 survey3n10atn293 v)
      (stitch (l:=(-237)) (n:=56) (r₀:=(-181)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-237)) (by decide) tested3n10 survey3n10atn237 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-181)) (by decide) tested3n10 survey3n10atn181 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-125)) (n:=168) (r₀:=43) (m:=168) (j:=336)
      (stitch (l:=(-125)) (n:=56) (r₀:=(-69)) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-125)) (by decide) tested3n10 survey3n10atn125 v)
      (stitch (l:=(-69)) (n:=56) (r₀:=(-13)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-69)) (by decide) tested3n10 survey3n10atn69 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=(-13)) (by decide) tested3n10 survey3n10atn13 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=43) (n:=56) (r₀:=99) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=43) (by decide) tested3n10 survey3n10atp43 v)
      (stitch (l:=99) (n:=56) (r₀:=155) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=99) (by decide) tested3n10 survey3n10atp99 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=155) (by decide) tested3n10 survey3n10atp155 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=211) (n:=560) (r₀:=771) (m:=2385) (j:=2945)
      (stitch (l:=211) (n:=280) (r₀:=491) (m:=280) (j:=560)
      (stitch (l:=211) (n:=112) (r₀:=323) (m:=168) (j:=280)
      (stitch (l:=211) (n:=56) (r₀:=267) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=211) (by decide) tested3n10 survey3n10atp211 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=267) (by decide) tested3n10 survey3n10atp267 v) (by decide) (by decide))
      (stitch (l:=323) (n:=56) (r₀:=379) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=323) (by decide) tested3n10 survey3n10atp323 v)
      (stitch (l:=379) (n:=56) (r₀:=435) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=379) (by decide) tested3n10 survey3n10atp379 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=435) (by decide) tested3n10 survey3n10atp435 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=491) (n:=112) (r₀:=603) (m:=168) (j:=280)
      (stitch (l:=491) (n:=56) (r₀:=547) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=491) (by decide) tested3n10 survey3n10atp491 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=547) (by decide) tested3n10 survey3n10atp547 v) (by decide) (by decide))
      (stitch (l:=603) (n:=56) (r₀:=659) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=603) (by decide) tested3n10 survey3n10atp603 v)
      (stitch (l:=659) (n:=56) (r₀:=715) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=659) (by decide) tested3n10 survey3n10atp659 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=715) (by decide) tested3n10 survey3n10atp715 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=771) (n:=280) (r₀:=1051) (m:=2105) (j:=2385)
      (stitch (l:=771) (n:=112) (r₀:=883) (m:=168) (j:=280)
      (stitch (l:=771) (n:=56) (r₀:=827) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=771) (by decide) tested3n10 survey3n10atp771 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=827) (by decide) tested3n10 survey3n10atp827 v) (by decide) (by decide))
      (stitch (l:=883) (n:=56) (r₀:=939) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=883) (by decide) tested3n10 survey3n10atp883 v)
      (stitch (l:=939) (n:=56) (r₀:=995) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=939) (by decide) tested3n10 survey3n10atp939 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=56) (b:=995) (by decide) tested3n10 survey3n10atp995 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1051) (n:=1260) (r₀:=2311) (m:=845) (j:=2105)
      (stitch (l:=1051) (n:=420) (r₀:=1471) (m:=840) (j:=1260)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=1051) (by decide) tested3n10 survey3n10atp1051 v)
      (stitch (l:=1471) (n:=420) (r₀:=1891) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=1471) (by decide) tested3n10 survey3n10atp1471 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=1891) (by decide) tested3n10 survey3n10atp1891 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2311) (n:=420) (r₀:=2731) (m:=425) (j:=845)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=2311) (by decide) tested3n10 survey3n10atp2311 v)
      (stitch (l:=2731) (n:=420) (r₀:=3151) (m:=5) (j:=425)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=420) (b:=2731) (by decide) tested3n10 survey3n10atp2731 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-10)) (n:=5) (b:=3151) (by decide) tested3n10 survey3n10atp3151 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n10 (X : Verdict) (v : ∀ y ∈ hit3n10, X y.1 y.2.1 y.2.2) : Strip 17350000 3 (-10) 1 X :=
  of_pane (span3n10j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset3n10
