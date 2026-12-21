Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875491;
	b=clw+XHNafd3bgg9Qtbf+yovJ8/vBzlSICj6+ZqXvUMUeKUjjYQt0GXVMUcenXYREWkFR
	 9k/OZsiH00GTE3wSL5tfZdRrDG5FIgq1MJtaGaXgoGQCkQT/WGxiUfwKpAGJGhNmCvVYk
	 RnmMOQrK34FbnbYbWI374OnFEaAtq11hI7QUy1mnY90N5Ozrh+qYjpjl5fm8VKJc4BA0Q
	 rzQ0H+GG94g4pA9+VmUzStJV3S+A7jJjvnoMB12dvUQ6LFEJKYTBVVn+vixsYMzwYR6Wz
	 SNVlLV43M9IlfeKNrW8DLXQJm7RRV5DVkpUN/+1aR7QfyTNPUpxHqS0qbu83Vyad2+Q==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875491;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OLagntQh64Vmuf0EHJDsCekEn5BX7Zo5O+KRB75rAFQ=;
	b=s5LuC7CkODMsvUCcgejAp2FYlnyFJMdZLcJ8nHowJ0ZaYFx9QAJ5UJcoiny/jbFNCNH4
	 2A1KzS3yYHmg8E3Dq+0k+Na8xgz5G/Z07MMw84lbTnXlmmLVcNV45sLJV0JlVAxSbRCE/
	 3DdObI3DI3sGR7B1GDVQ2ABTr5JrklKlw9ov8e+T/AQEwrGE5iaMmSI8BbtJT62Wr2HJB
	 e0v91KFVOLV6W8h5b9/xFdOdJXVg8gxSgWXx7D6LsI+nuSXiNBsD/CetfCnm310S72Qpk
	 ym/kmu4qrW4N69ULevchWJ9z5d7Icl1lhlahcdkA5EIIDYnuCnMNgSJeUuwDBwMNseQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=HQZntZ90;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46A5608FD3B
	for <keys@linux.kernel.org>; Mon, 21 Dec 2026 17:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=HQZntZ90
Received: by smtp.kernel.org (Postfix)
	id 6E0821F000D9; Mon, 21 Dec 2026 17:51:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.133
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797875491;
	b=z1DJQgc8Qq2Fi7JxET0wHYVU2hiMi3sW5iCSd0hxF2PrLLtktaAR1BJdJ32KJ+NB6BKk
	 0gYWHWLa3Cprj5txosAC6n6tUd5bkcG5W78ViwmtAPeHldDOhu7ckxv+M9o6o9PcvTEaZ
	 rhKW+1N7vH+MhpQtJePVdHkrYO35Mmx+SU4c6d7NRjkC5ZrhSFUG5cd2dVWLJDBSO305Y
	 wmoTrtV220v7YIpmcFP6vnRpFU1d8Jy4q8DinWo29rV6EkO5ZOQn/zjoZTK+VnvS/Oodv
	 lVOPuFPWba0LEJs1h6B8aRS2AXAsG17sZ2TV0xJEKfVy2R6LDFx16nPdUTGLw8eTF8w==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797875491;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OLagntQh64Vmuf0EHJDsCekEn5BX7Zo5O+KRB75rAFQ=;
	b=MXzZhQZFkKoubkuTG47b78GkPqD+Z5bgjF+mljIWKJ3MUBel87gkMFVgsaySYjltlf8H
	 bpQFUp4N5j2jp/qRvrtvEvxxx68UzEEr3wjALRCfUsElq7TU/wyZGm+ts++ox30rbPYKQ
	 /3fSxHR3HPlxEDiBMqajKlRCOGe1E02FLMUf06pv/LJHtfG/aPlO8eaNA0QIbGWXJq+ts
	 Fo60GsriEJarcj4fpH10alnbxYvj8sSEY+YBJf4GfusLIPvuiGouyxELLmXO4OhN36yiY
	 WuQE51GFJujFKMPzy7O0CZEIxW5sNkVVa3ApQ8P1E5alUw5uSP8bAk+KHjdXz33AxMA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=HQZntZ90;
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.133
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022133.outbound.protection.outlook.com [40.107.75.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83DE01F000DA;
	Mon, 21 Dec 2026 17:51:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=HQZntZ90
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 83DE01F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=microsoft.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hBEbpiBEBGeEEDWssAM2NiPldLh9ifmdvw4NtP9ryIOPhGpafzBqT+1BiaE3C/ti3iU4xOeDMQ7SBTiTlJF/HQwEUgI13ewzbw2axzt32+AcSmmh1ogH7Px2hor8+qvrAFtGqh+HjU1hH0pXgf9TjFhY3e+cPokNNOcFc3EF3OAKbDQ7r4whhEsXybMI7IRlmhR+bT1fTNHxFXaLOpuBn1EIw1g5bywrclDVELM6ocoa6eS6udzTs0eS33eh/XbsGl0emHrrDqem23laf2qSRL1mau/41mLDOKaK/L32m3k/LXcQ6OxtxLo+JzRiFCeJhTVQ2Dn1bd1Ol5+jDgLajg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=OLagntQh64Vmuf0EHJDsCekEn5BX7Zo5O+KRB75rAFQ=;
 b=akvHZZSf6cc4113/SyvSdFyrPRHfn2GeVjCMhvArm2jMpj+3EJezF6M8WgSbFE14jAbVipSyCZ+zTXb+VSaGmdvbqoK0IqyEFWIZ8CknIt7fbM8TzbwwtNh9n6OesWK5o7MDQaIYOUd4jqnTmAME78nSwQbg2BDUM37v2vMkQS/UlCRKDMUfyo1rGojiIHjjrlqhGZNL00LiVyKRUqWtpyyOgOh+w3FgZ3uOlDTK3DDd/Tqsbo2jCe69/HS7adlF6lGLlkJTkNXwCWQKNfR3DkL28SveRL7lc8uknO+6XTeQ3f+zpviGHZIn0dVaBr0AAHOpdI85y4dq0k8s/liFDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OLagntQh64Vmuf0EHJDsCekEn5BX7Zo5O+KRB75rAFQ=;
 b=HQZntZ90fKVdHFhKTuizD9hhb39Z1aJ/MDV51ioe2rISKlZaCvPFXvvUkiR6zTD1g4efs0eXDfAcODqFrCrNBO9MmcUAaHjecRNe1nKQotkkLPwZEHJJZzJhPzsiDZ1HG3M8mfHvk285ibTOaO19zfdkzbX+wDE1W5T8oxTYCrg=
Received: from SE3P153MB1824.APCP153.PROD.OUTLOOK.COM (2603:1096:101:343::16)
 by SE3P153MB2040.APCP153.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec 2026
 17:51:26 +0000
Received: from SE3P153MB1824.APCP153.PROD.OUTLOOK.COM
 ([fe80::7c1e:f1c6:f16a:30a3]) by SE3P153MB1824.APCP153.PROD.OUTLOOK.COM
 ([fe80::7c1e:f1c6:f16a:30a3%4]) with mapi id 15.21.0779.002; Mon, 21 Dec 2026
 17:51:26 +0000
From: Saurabh Singh Sengar <ssengar@microsoft.com>
To: Konstantin Ryabitsev <mricon@kernel.org>, "keys@kernel.org"
	<keys@kernel.org>
CC: "helpdesk@kernel.org" <helpdesk@kernel.org>
Subject: RE: [EXTERNAL] Re: Account request for Saurabh Sengar
Thread-Topic: [EXTERNAL] Re: Account request for Saurabh Sengar
Thread-Index: Ad2Ov+ZAwuv4mwXiTS+47mWNqnTrhwAWWKWAAJacUPA=
Date: Mon, 21 Dec 2026 17:51:26 +0000
Message-ID:
 <SE3P153MB1824E0C100C6F045E6A91D5BBE592@SE3P153MB1824.APCP153.PROD.OUTLOOK.COM>
References:
 <SE3P153MB1824B33DA7EA7D7B5106D213BE5C2@SE3P153MB1824.APCP153.PROD.OUTLOOK.COM>
 <20261218-axiomatic-fast-shellfish-ffbc8e@toolbx>
In-Reply-To: <20261218-axiomatic-fast-shellfish-ffbc8e@toolbx>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=89e9af12-bef3-4a6f-a71b-8da7d2151eb0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-21T17:50:12Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: SE3P153MB1824:EE_|SE3P153MB2040:EE_
x-ms-publictraffictype: Email
client-request-id: 917612d8-9b02-4083-b28b-3ca29148a5b0
request-id: f59bfccb-4637-41c7-f3c3-08df5f8b08db
x-ms-office365-filtering-correlation-id: f59bfccb-4637-41c7-f3c3-08df5f8b08db
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|6049299003|366016|1800799024|376014|38070700021|56012099006|11063799006|4143699003|22082099003|18002099003|7053199004|7146999003|4053099003|10067099003|4013099003|261021123027099003|261021121427099003|261022113327099003|261022115727099003|261021135927099003|261021133027099003|261009223027099003|261022105027099003|261022075727099003|261021130227099003|261026121527099003|261026130827099003|261028144727099003|261026140227099003|261026135527099003|261102123227099003|4133799003;
x-microsoft-antispam-message-info:
 nIiBIK3XiZUlVUc2lUpCb7sE6m52PignkI1vI3WVYDibUrvnTn8cXKf36jT5VR8Qv7VFkPBqSouLaNgF6r8RbnttH8RHuwInmHjNuPYByYWlayWb5WlYhxrbod+djYhdhzoiWa8j8ZKW6Wh5tUhMI0yIBXhn8/p/PtiPs+pHPBDCDL8La3+8xGKbFWij6j84UCrvAN5gMCGFVnPKmDjLYivzK+ucRbq8C5DMf8Kkj4+qJlMn1mLiOTPutZXoqfN9ErWiuflby1lhOigUvsO/yCsIz4v+EuO05nn7J9/BYIGgG4a7dgWZHpJVNcLIii9t0L31nCOtGKIBx+9paLKjYutUZoUMf7UGsra2CWhw8bfwxJclEnLiLFFjk4Wt/4HyZcVmiedBO/ZyIMNKe2NosPcdbjUEKoDTDH3Rw4FqwqzYIfMSOP/0uu/1/QAgK+ROAMBeRcFCk6zEPmxZNnMom4Fe/JKykRcCOle9Ext9uYXqpzsOyaEWerZU8x0Zcg5MFj6IexnDS5ywOlunXbHvEkA9YRFPdStziN5nNmsFv2RK6SkkiDuCdHurDIu19Dpvd0xJRal0BFjw6wZlQ8dWurkdIJa0099YxvPLacsNVkDTsCpYy1OBZ2+5s/nAyK+R7FdHDcRP4ft5/SFI8EHm70veJr6cTu7ij1PTK9LJmT0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(6049299003)(366016)(1800799024)(376014)(38070700021)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(7053199004)(7146999003)(4053099003)(10067099003)(4013099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022115727099003)(261021135927099003)(261021133027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021130227099003)(261026121527099003)(261026130827099003)(261028144727099003)(261026140227099003)(261026135527099003)(261102123227099003)(4133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?schEeBDyTJoVPq1NXOosqDxCPR5Z24radKtyJogwXvh0rho9+ZrFQ97RGvFY?=
 =?us-ascii?Q?cSri2yhqiSgmCFdHJ4JUMRKL87XB5uOzofMEstGqPQ9qF50mlxSxdSraG8QA?=
 =?us-ascii?Q?LD/tiHvhenAOjfd/TeC9JNeOZSWGHdt+LM/012LgP4A80Vskjm5COPI8XI4P?=
 =?us-ascii?Q?UO6P+CSzBmFz9s2vAElRsRAimXwwC8zbEYB42vCENjSj5zt2k+8dDGGeJSzs?=
 =?us-ascii?Q?AA52YWBVT+imbzjWNdbf5rnrRd+vh/SuiJSir++pgXRI0F4BEMpJ/PFFabQu?=
 =?us-ascii?Q?c4JCHVkqHF+b9jmEPpSc+GlMJ+uigNUTe7Q0rpdnmhU4dc/SKZs/gYB6QNav?=
 =?us-ascii?Q?FqDWNir6OBiJLte+bjer/pzHNlobokDIx2p2ch8t6LU/SlSZ+EgNHpsHIbaJ?=
 =?us-ascii?Q?mI5Frfbc/YTJ4n1xRro0O9vpYMrIfW26IlE8yRoavadUCt4uIqdFsFBI+88y?=
 =?us-ascii?Q?wPaW4AOQWMTga0h6axwSQP+F19HE4zjJXJwnYaL2zqxhf53iwMtwin2k2rx7?=
 =?us-ascii?Q?aCI/mHTTHOSvkuyV0VJE/TBtiODWcoEXh3E2Nqf25FSCOpPsCzRm2RNd0kni?=
 =?us-ascii?Q?4ee7WmibicYd61CBT5kZoKjIVx+XqvKx9QJOBdoqy6wn9L9Zv5psvGUlbhJj?=
 =?us-ascii?Q?zjhJYcVfzi2vwl9oFdVjK1j27oXQvUcAegI9/et28il7ZQr7hlYE6YZIOxfZ?=
 =?us-ascii?Q?t3bfYnzGEDiK/qICoEEkM1vJbfhTlSE9QxInJ5k9/6Q+P9MX0VwRtQd+IET4?=
 =?us-ascii?Q?IoGBcwwfmO9mLA79XIi0Lo4ieuPKQhjY+r41TqV8DAfznhk5fu4oJTu89opr?=
 =?us-ascii?Q?Dtjgpaz2SLy6VvyNg3lRHMAmaZ35u6lQsDYVPqUUAuER/0q3ov3LQvnsbuuK?=
 =?us-ascii?Q?s1NXWrRklnD8LW5xPsF+vTvB1v6vHSsxFNI9QcxjFZwg3KjBtDTgTnbrQDSc?=
 =?us-ascii?Q?geC+vYaOSkPeqSIV4K2vRc6AlhTIZtt4BFfW3thxSJ5Kr8eOWwnhlBX8fbl2?=
 =?us-ascii?Q?aXtrp9/KVwZoSB0e0DnMNPNxr9jUDazc3QPDzhCen6pstyzN1Xwob0EQ6Wgh?=
 =?us-ascii?Q?yReBJWHWcrY2x8Wqs56bNZeEA8uQ6RDltQ5bxBa9CH/NKvyKZ57Ovl947tfM?=
 =?us-ascii?Q?uiHigDgE+HMXqCTPBIQ0zhW6F8/of+gnIa0dA6/ZwcI5gid0UWorym6QU1DA?=
 =?us-ascii?Q?kwrkmprZ9qhp9x5vzxSvvtT+ir10pGIkpv39eOHI8ptkL24p1ts3wN5PlKrO?=
 =?us-ascii?Q?85vrgvvbfe0Hk4KuV6NqPLDJuCVXizT8uOOyKMDjA30PF9Te9N513AzYcwDB?=
 =?us-ascii?Q?a0YVpkFx85FbWDamQZ5Od85M8xr5jusSvufZokpFIn0OXL7I4bS4QNIvz9oo?=
 =?us-ascii?Q?ro64ga3b9kSLZOYnViRzIsUrqgqrcfnIAMy9Ab5AHvTK7Jsm8E5OcPi2BnNV?=
 =?us-ascii?Q?myiqreC6yFHMFLM3VV1FR0+dPs6iSfoJIcZMdlkPzhjspQ66Wa2hhxawkrDK?=
 =?us-ascii?Q?HwwJ1exvIPlAKFfdLhyKztw28hCVF+EH/m+DVKTceSMHhrIUKKvj27mnLUS/?=
 =?us-ascii?Q?pBRKctnW17qGs/IcEYUoipImgIL68ChtGrZsKWklemD98paXC53eiD4coBGn?=
 =?us-ascii?Q?iLupyqYA9qcy3Cv3zp/9TS3nJIbtMKN4/I49QCzC4UAl?=
Content-Type: multipart/mixed;
	boundary="_002_SE3P153MB1824E0C100C6F045E6A91D5BBE592SE3P153MB1824APCP_"
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SE3P153MB1824.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f59bfccb-4637-41c7-f3c3-08df5f8b08db
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 17:51:26.3552
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8SXhmvhQG/sII/r3i2Qmcm1PrDvn3w9ImsmOPxMr2hqGDLzEahPEwr8lebcguVHcKr8yN08nUS72j0wX/BmMWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3P153MB2040

--_002_SE3P153MB1824E0C100C6F045E6A91D5BBE592SE3P153MB1824APCP_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Got the key signed by " James Bottomley " and " Wei Liu". Please setup my k=
ernel.org account.

Regards,
Saurabh

> -----Original Message-----
> From: Konstantin Ryabitsev <mricon@kernel.org>
> Sent: 18 December 2026 23:28
> To: Saurabh Singh Sengar <ssengar@microsoft.com>
> Cc: helpdesk@kernel.org
> Subject: [EXTERNAL] Re: Account request for Saurabh Sengar
>
> [You don't often get email from mricon@kernel.org. Learn why this is impo=
rtant
> at https://aka.ms/LearnAboutSenderIdentification ]
>
> On Fri, Dec 18, 2026 at 07:32:27AM +0000, Saurabh Singh Sengar wrote:
> > I will be maintaining Hyper-V/Azure CORE AND DRIVERS for Microsoft.
>
> Hi, Saurabh:
>
> Thanks for the request, and congratulations on the new maintainer role!
>
> Before we can create the account, your key will need signatures from at l=
east
> two existing kernel.org account holders. So far it has one, from Wei Liu,=
 so
> you're already halfway there:
>
> https://korg.do/
> cs.kernel.org%2Faccounts.html%23pgp-web-of-
> trust&data=3D05%7C02%7Cssengar%40microsoft.com%7Cbe75ec3605274fcc4c6
> b08df5d306d05%7C72f988bf86f141af91ab2d7cd011db47%7C1%7C0%7C63933
> 2134733315518%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydW
> UsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3
> D%7C0%7C%7C%7C&sdata=3D0J08YF6lkKVKd2BX68GPwYfx%2F%2FCmbG5UXmE
> m1Jwzczo%3D&reserved=3D0
>
> Once you've collected a second signature, please send the updated key to
> keys@kernel.org and we'll be happy to set up your account.
>
> Thanks, and let me know if you have any questions!
> -K

--_002_SE3P153MB1824E0C100C6F045E6A91D5BBE592SE3P153MB1824APCP_
Content-Type: application/octet-stream; name="export.asc"
Content-Description: export.asc
Content-Disposition: attachment; filename="export.asc"; size=3650;
	creation-date="Fri, 18 Dec 2026 07:30:11 GMT";
	modification-date="Mon, 21 Dec 2026 17:51:26 GMT"
Content-Transfer-Encoding: base64

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCgptRE1FYXVHYkxCWUpLd1lCQkFI
YVJ3OEJBUWRBSFN5bVhvL3RnQU13dGJBNTc3TkxlWXBmZnFFQkJKRFBqbi9JCmROYmNWWEswTEZO
aGRYSmhZbWdnVTJWdVoyRnlJRHh6YzJWdVoyRnlRR3hwYm5WNExtMXBZM0p2YzI5bWRDNWoKYjIw
K2lKTUVFeFlLQURzV0lRUS9LVEtzRGZkQ0JuSWppUkRnbXd4VlpuQ0VKd1VDYXVHYkxBSWJBd1VM
Q1FnSApBZ0lpQWdZVkNna0lDd0lFRmdJREFRSWVCd0lYZ0FBS0NSRGdtd3hWWm5DRUp3RENBUDl0
ZTVXSzR6bEV2N2ZwCkZIT21VTzBYb1ZaSjZlU1JFWmJIY0pseVVKamJSZ0QvZTBCdGxScUE1NmNL
WmZlaXVXU05qL3ZiNys1ZzlFeHQKc3hHSWRKSGVGdytKQWpNRUVBRUtBQjBXSVFUWUQwbXZTbTc1
cXB3cUxDMllRSWZVL21xelN3VUNhdWczNXdBSwpDUkNZUUlmVS9tcXpTNGx1RC85b1ExQ0loUHpM
cHp1eUp2ZlJ6dTJaZHZIeU9kK1Fua01Wcm44cUg5T2Q1NUMyCktobDFucTIxNGhoN2Y4azJ2cG9W
VjVBb2R2aW1EU3FxcXpyckpWY3pUcHlxakFUU2psd2lYV0xWd3gwZmdQQW0KVWdudXhMbFNVdUpq
bG1XQnFJeFJUMWRoMHhzODRvWkhhZy90SnBVWnd6WXM5V2V0Y3NtdTVJVUNjZ1J3dlkySgpodGl4
d01ZMDNaNUpKUW1GdUc1WGNoWFhnQjFKNlRIN0Q2UmQ0QVBRWUk3a3E4YVJlUEhPSzhFenJJSlVN
L3hvCkVQd0JPZHp6dklIRUYybUt1b2FuQlJxSlVvekU4YkJjZ3ZEUG1tR3dsa3VHUWxyUDRBYTNj
YWlXY0dhT2dOT0oKKzFlZjBPVnBIVTBjQWtybWFORVQ3QWNzd1E5M2ZMY2N3c1pXL0l5WWxkdXFt
eG0vbE1JNEhraHN5cHI4ZHhZTQovTFdJYUw4QTF5M3FKS0U4bENDL2x6bUk2Z0JLNmtER0UvaGFx
SXFJaTJZTFRaSkJYV1lnY0Z2dXE4UFh3RjBiClZ0ajNNcDZ3QWQwMno5dXoxck1sL2dhZlVvRHRo
eDJZT1JjaVFOU2Qya2E5Tk9oSW9ydURMWk8vdXBhbzVBRUMKeU1CNVhDVWRhdkJicmVrVDUzSkdL
Tk9QMHk4UnBMN0FwQllEU0VNNXNlRUtYak5BTUE3L2QzOWVZSXdqZ2IrVgpDRXhnMmJ2WSszQlpm
YjZLbFNnOXNCUFNyOWRVVjd6MHA0UEFHbHJxVTlVVU1xR2VJbW1sNEc4Q2pEb0o4SVE0Cmt3RVJU
aFVubk1WU0JGdzFlRXp2VkdHUWJvWWpOWmNZUHlNR0J5R1A5VlVtY01sQmhEcGdRbWVnVklQVEVv
a0IKTXdRUUFRZ0FIUlloQk5WZ2JuUEl0R0p4dnEyYTM0Rks1SHdoU0ZUV0JRSnJLVXlTQUFvSkVJ
Rks1SHdoU0ZUVwpTNWtILzFxZEZEeGlvYytHaThVVGVRQjFCRG1INE8rdTMwWElFNEdEM3VJa0tl
UkZiRTh2Sktsd2t2OGFvVXlHCnhXT053czhJU3VpUUhSY2szcDJ5SExGckllbnZDVWtuc0R3Rk03
ekh2V2hMMEZ6aG1JRzJ6MVBTOEY3MkJnU2wKcDVXajBRZVp5RExnNG5jaWNVdXk1SlV2N25tMmht
K2xjQXpDanVDSEthaWZsbXQ2MDEvUlpTUjRsdUMzd2J0dgp3ODFERFIxNG5UaXlZek04RTluWkpI
Z0JGbFZpL1NNOEVrbmVCamRGL2QrM3Q1ZnIxWlFpUG1zTGZ1WHNpaDFzCndNbGZOc3VWLzlObEor
NmJ3UGRrY0lCakRMckR2T3NYWGdhVXBQbkFneTdYaGN3MHZhcjFLWjFYNEdqMjhsSzgKazNUbHlh
M0tUTFlyMjVka1N2SlRDWGVpcnB5NE13UnE0WnQ4RmdrckJnRUVBZHBIRHdFQkIwQTl0bjY3UlJs
Vgp3R0FQOUxwbUEyek5wdVV3Q1hNajUxUVQ3ZWpSZ291OTg0anZCQmdXQ2dBZ0ZpRUVQeWt5ckEz
M1FnWnlJNGtRCjRKc01WV1p3aENjRkFtcmhtM3dDR3dJQWdRa1E0SnNNVldad2hDZDJJQVFaRmdv
QUhSWWhCSTZwYXN5SWZmOXoKVXNxYVNWc2N0dW42Wm9tbUJRSnE0WnQ4QUFvSkVGc2N0dW42Wm9t
bXdOa0EvM2thNlUwbkJ5V3VGcjJBS0l1ZwpFb1htYTFRSjZmQTVqRjFTNUtCSWVUbDdBUHdJbVM0
cDdHZmw5UnhIb1JNYWFkVDdhR1d3L203ekdJMDV3QUdqCml1WWdEeE5NQVB3TkxUK0lUSVhQZmdJ
TThjL1VJTm9wakVJNTQvSndoOEUvS1dKRzJodjJkQUQrTnVMQTFnclQKUS9jSGw2QkJnVVpkSjc3
eTJtNCt5ZFlmT010MThvajE0Z0c1QWcwRWF5bFE5d0VRQUtTZ3U5cjZNMG8xM1kwOApWdGZCby9o
Z0t0bmNsUVdFRy90MVhmeFEwRzB5TUR1cGJsZ2NNSzE2M1VLNnhoQjd4dzJqQkZzZlNOeGpDOWxU
CkpORS9yelpBOGEyMnV5QWxpN3BsdGJZTWdNbWdvckNKLzVQRVYzSHJXTTJmREl2QWdMSlJWMW5n
VUpUdlpQWkYKY1hBMU9lbXJRQnNCTS9vMWpZdDhhbUYycEhFY2V6WkszVjU0TjI5SHUrTjFpdnVr
UnZUWDZKVkt2enM5ZE1LeApuYjcvVFF5YXFLS2laRkZiYWN2cm5WOThyT1d6WFNsbVROSkgveGtH
ME9sWitIcHZtdzkxY2lCVFJWb29pWmx4ClViN21JZFJ3K1JWVXp1RHdDTzc5aHEyYUxTK21KZHZt
SUo1TTdkamdjTS8zTFJTQVl3SHlpdCt0OVVtWGZqM1EKK2FiV21zODVjUEg3NWlrdUpHbFVLOEV2
ejlDZDRJZEhLS2R2VDdLUnExNXBETGlqenN2Nm1HNFZoRmpwamUzUQpONTFyaXBaOWtFU0NGM0pp
dUF1Yy9jTUdIb0VkaGo5NTZrOTlwVUZhNXF0VUVJS3JXbDBsYmlib2hVUFF1ckdCCm9wMldzYUdV
NG1iMExrUlJDa0NjbkdLRTNnRzBzcnhIYTlLU2l4RWYzVjVUV05JblhUdS9qTUt1RkkxTndQUHEK
NjVXN01SbEh6MWZUNzY1ZUszYXl1MStJeGZMa05oVWFLd0tEZGFtR2V0Ry9mVFg0Sy82SEhwU2Va
RjRFaTQwcgpzd01Xb2JwdkxkdEEvZmE5VzMyN2pqMDBmS2pNbnFXb2lueXJyVTU3M293bzUxVXN0
cE1xV3REVi9WekxONllYCkxyOVJSaTFIakpyYTE3K3hleHIwcTZBdVdNYlZBQkVCQUFHSkFxNEVH
QllLQUNBV0lRUS9LVEtzRGZkQ0JuSWoKaVJEZ213eFZabkNFSndVQ2F5bFE5d0liQWdKQUNSRGdt
d3hWWm5DRUo4RjBJQVFaQVFvQUhSWWhCTitPVy9ibQpOUUUwMWxPS0U1cGFKakdVUncreUJRSnJL
VkQzQUFvSkVKcGFKakdVUncreU1IVVAvajlFUThaMFBSVytUanpnCkRkci93MXkwaGFlRWNxTDE0
WUt6NjdzZDRjczA4ZThnYTB3c3A2QTBNenorakRIRlQvbzVPeTV5WVR4WkpScjMKbmR3YUdqZUVM
MmJaMUl4aUMxLzZMKzVxbTNUS1hjMmYwQUw2eWRXblhKWUtkRGVjUDc2dXZuenZZZlk5WEc2WQp2
amIzQkUwNDFoSEpYcmNacUV2dXN3ZEpGUFpaUFVGKzZhWUprcWRTMDI3WTN1bTNrM2orUVpZd09r
K3lINFcwCjNJRGpvQkFKdktFRkMvb0hqdm9yczZZYjZpT0ExUEM2QWhydWt3ZG5XSzByeGwwVGQy
ZHRQb1ZrL1M0bGEwMnIKQXVoc1JOUUVsUXRBbjY2eWpqbDIxVmd5YjVoekRqU2RiRGdzb3BDT2hq
M3JrcDhiQ0JzZVd0dXR4bnJ4ZnVkNwpOU2Y4NTl1aC9UMGpMZXZpZml1dE84aXBRbUc0cDhUWWZK
SGRQUUtzY2xPeTdRVzkyM0ZPNWtDMFNLY0MwRjE1CktYc2lFS005dTB3QmdjVk4zeFRtMTBURjF4
VkZxTE5rU25uWVh0Zm9qbmxSSFdPdmJaajJGQk9jdDVXQ3F0c0cKT2FpZFhyWUx2VnprMzR1dDJI
WVl3VVRFVHdRei9leXFUQWJPWDJxRUcvVzVvZGxvVmFMNzNDeVBFMlZyVG1lZAphUU1IOXplU3Rr
SjBMZ2orTDNRWGVRVEU2dCs1VzNoc3VGMG9DS2ZRcFloK1kxM2RrZWdwZnI2dGR0OTg3ZHQwClUw
VGxqSU1LMlJSRE9JMThrOGNGVlRIQTM3NWU1M0dSRjNzeUpjV1lMUWxGWHhkRXFDN3VQRXNWQnVV
T3cvMjEKTzlzSWgrb2ZCcWozb3VsczF0YTZnL1lLNGN6ak5zNEEvMm5BZmt3NlArK2phMnBzM0ZG
L2YvbTNvU0VYTHRIawpySmo1TWNGY1BHa29BUUNLalk3bFJnWXNVNXd3b2U0elF3YjVsVFBDNUlr
Sngxa21WdloxYWRkc0NBPT0KPXlSTlMKLS0tLS1FTkQgUEdQIFBVQkxJQyBLRVkgQkxPQ0stLS0t
LQo=

--_002_SE3P153MB1824E0C100C6F045E6A91D5BBE592SE3P153MB1824APCP_--
