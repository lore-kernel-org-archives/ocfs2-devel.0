Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458380;
	b=mBwNyVAKGRz3SbUdueshh58OmzYV+VAPCgL42UsDPYsSXGqus3RQdVB/rUukKTmQjh2n
	 XF6cKko34z6wvmGNeAwmEHsWo5+KqoduiCV0rm8M01wnno02eo/rGB/Q1lEmMn1+P0jQ4
	 BizLfE9RqiCDxwzknNsoDbBfy7ECzWqS8bB8OyJ/X6pcJ/CuJr8RDhEpY4ZkyrEEsFpBN
	 V57Xt6VxeOp9O+NQU87JvPf2jpvOfaGweM97ShPjdiX+Hn682vagUaG61PcI+G6NlLjAq
	 CzozY4nkFt2ujTE+rc/zula+U7UxGeOL10FEJVZH4ITW0U0vs11HdKPEeET9u4u/0Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=7xez54vh+VRv8kpYVdV2QxEchiGZ3qZCKZZRr1YpcLk=;
	b=y8drieFTWAY3KJMuP4w9Dkoc7wlPJ+hOTGCcDsUCzvyZMPoOgH4178Aew37+UD7mt+sD
	 wNO8fttFjDO4tB3UT1WLF2h0CmtsqgNaVSjxbSqaP1S7IQIcID2ryjnY4dhbKE4ld8zHS
	 Z13Sgm6jgUNsdS9ZhPsoAMgHKYIlAthkWydNQOSDqX/sshrm+24eCnWAODIdap8Moqih4
	 M5onJFZyc1vKw2gFpi9UwRZFFG4ma3CDBQfEUc2HBYdLf6g15WSdqXXpwU9K8S6kvEE66
	 AmhaHtLWhvvKAs8If7hVLGlLjM2gIzJTXHzyFYb7hyPZ0vz+YJIv2bxCVauu4nWlV4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="s/oOnHNj";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=w+9nDNCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1BF606A322;
	Sat,  5 Dec 2026 08:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=s/oOnHNj;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=w+9nDNCV
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57NOqI1593760;
	Sat, 5 Dec 2026 08:12:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=7xez54vh+VRv8kpYVd
	V2QxEchiGZ3qZCKZZRr1YpcLk=; b=s/oOnHNjHOs0SOxQyCpQtkEJMW1nVUxyga
	tT3+O/eCAVwgMxda7PbOwp5fDwd0BNJ5XQBpV17BU5Xy0pMgGLn/FtRI5SYEjqw0
	EOnl/C28rmIeP+J8boEenDJWYJNQEWx5Q5opl32p0nhygQOjtN75LhjDhl0l6AU2
	pzt0+9CrrjIO0DsTqeFh3pe6WieiMEulcgKdDq4qAtSSdTwBI8ptJkJM5UV0avCn
	b6Z+W5ZezLU2pNIQmsDyTq/lSP8OwxgYhdKmiTDptsAynMGNX3JB1TL5Ji6B2058
	Cpc8x0elBqJD2qrjd5fUOLfgCeOfH74dIYujDl5AQtzcuS5Ue3DA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jca7qr3xj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:12:50 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55Dxbo3735847;
	Sat, 5 Dec 2026 08:12:50 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011019.outbound.protection.outlook.com [52.101.52.19])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jc928x5bf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:12:50 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B4NboJPdFDpuHlc1x4O85WSPw6rpCi2P1rChjZxTy6qovFoI2edF1fuHy/Yomit0N8VlS4rrASlq7IcOeiiRXBQNcwPkUucIaWTadkkHpYLbL5KIztRs7PMz4Llgc3raqEQqcj3c91vxK4EB27+CMAf1usSTrryAV70obCbLIET4iWUwAc3A0iWFmeof4/6V9WM77K9VIjkYnFiLYDHD0gKVjWMFZSIyvSR3ai5WAN2c0mf7bTwjdsndAhnNa/2ZlcrV9EUSfHlTPUc+6posdANHT5xytBWKpceVZqjaDWo4KJZ0/li16L0O7WpT60Tjr2lKYNEv137FQFPCExq00w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xez54vh+VRv8kpYVdV2QxEchiGZ3qZCKZZRr1YpcLk=;
 b=I83+oDQO0DYjuLSQICaeZifJxTWpbfHbSHXni8/NV3pQ2heHDimSykvLULAHYxR8OG+ag3GaI5PBnS6ECLrOjiy9LSkiIt7v4YlOIdL+Y8yawWK8LlQOQFmO6L/O0vya+u+8Ioiu5/JFr0KQJvqWkY8Dm/+DQCjDOnRa4BFD8agQBEp0BYULYVCpQ0pKx0b3JXpU4Qaq8vXPJikHSkUSg37+uV6DP936Vk9YnO1FRRELNXiHhMRhArTbIzPlhUXMv54JyWQXhO1OYK8q+8G4UV5qqKybXIV2NVyt1LcVDAQK7RG3b63CcRAfaApD9YMB3V/ob0RBZnbr0fbR1KqlmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7xez54vh+VRv8kpYVdV2QxEchiGZ3qZCKZZRr1YpcLk=;
 b=w+9nDNCVTp1Mc0bCz9qc+VRKATE32iAzSdIUZBH23Jl+37lGd15pNqPLdo0IzvNUvKYniSgG+4MuBXUlIpww3eIRDmGmpw6eXa23aeCvrq3cKT1xV31z0S+G8ijrmFxttBtJTgqIIuBjHMOsndHRp+15/yfSxlHH0mgj4wVp6LM=
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:12:39 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:12:39 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: "mark@fasheh.com" <mark@fasheh.com>,
        "jlbec@evilplan.org"
	<jlbec@evilplan.org>,
        "joseph.qi@linux.alibaba.com"
	<joseph.qi@linux.alibaba.com>,
        "heming.zhao@suse.com" <heming.zhao@suse.com>
CC: "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>,
        "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: Ignore this patch: [PATCH v3 8/8] ocfs2: use the bucket accessor
 when restoring xattr search
Thread-Topic: Ignore this patch: [PATCH v3 8/8] ocfs2: use the bucket accessor
 when restoring xattr search
Thread-Index: AQHdhI//Mu1mkR0m70a9IHMZTcAbnLdOF6MA
Date: Sat, 5 Dec 2026 08:12:39 +0000
Message-ID: <d25b16e6cbcd824e814af3ab7c74bb34ec83abba.camel@oracle.com>
References: <cover.1796456441.git.siddh.raman.pant@oracle.com>
	 <95453273b8daef1fb36dbdf2c6079decba4619e5.1796456441.git.siddh.raman.pant@oracle.com>
In-Reply-To:
 <95453273b8daef1fb36dbdf2c6079decba4619e5.1796456441.git.siddh.raman.pant@oracle.com>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR10MB7505:EE_|PH7PR10MB6967:EE_
x-ms-office365-filtering-correlation-id: e8d78edd-6509-4dfa-b00b-08df52a78799
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|6049299003|10070799003|38070700021|10067099003|56012099006|22082099003|18002099003|4143699003|4053099003;
x-microsoft-antispam-message-info:
 a1VCxE1WMRzuz+vTu5nhyZOGaMBq4HGzfsQOEWdVxHYLbGLaEStzyv2PbgThht7NJ1vIiwhdBH8nukpeZH3/U6nddWoUvb6zU7e9qdfm1tEHJHV3SyZrgg7yZRu5Sx9sh8waudQNiHnzmiOg9KH4eUwEjEdiYo1UnrE77H5DbfbnjVMZCzdHzdxClEmfbNFT/BDzJcBQcRFH3dWstf9JdMIIgaTib4P8NFjFRZHx7DxKY0PS+x6zxUbXbuminLcmXdxK1zptcFGPf+12ENBS4kO286POb2T9wYu2RpJ4h3G5QRRy5z0D/trM7RbG8UkT7YRlR+KNxK8LBt82uMPFv/qxmiigZHNyAff+Y4WChWNhTj4OYX880ABZWmU7g44SKrRUqitp0bY+W+y7+oG2JYEuwYoOmVxCl78xPH0/EGrwdyIUYm8JI83Ym0Luu0R7fmbDMCjg7wa90ivGa/0tAjUGW2GJjT81L8uO2JzIJ+SCy+wTdMXPsAuUMHKP6Q68azJ3EN6Jz+fIm4hbzp7bPvjnNWJbvuttr6vRifmAvTVFsqSQCN+OuEUgOvEErccXrBLO1C6WkF9hqZNkjHdI3Z5hfP4fydWI8vM/93QBJCHV6L3xu/gIsGTycx9lTTBaWzLlaoSJ6vB+bqfBUZTlySlDRiLykSRr4pFTihqV7EZKDdSh5NNVhcPZ9UmmZRPHvuGV/uSTPVxesH+WZ5wXHNc7R6Fs7upnq528SmD4VeE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(6049299003)(10070799003)(38070700021)(10067099003)(56012099006)(22082099003)(18002099003)(4143699003)(4053099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?US9aWFZzZHBWOWlqTVdmb3MrTFgxK0gyNkVIQmk0aXExMEFiRHhqNmY5YUU0?=
 =?utf-8?B?NWhoZldja1VVeTJrNE42RlYzamFVLzAwV21rUDB5SEZISFpOV0xsWUh3dk9i?=
 =?utf-8?B?alZ2aWF4bHQvUnU0Q1JXTjFjUVJjVG1CQm0wTkhtcHZiSUZiajNZYk5TVGdZ?=
 =?utf-8?B?a1oyMCtSdG93SGV0R295cVRvREpqcjYzL3hMZkU2L1p2VFZoek5XQW5ibDQ3?=
 =?utf-8?B?MCtFUXpIa2ZwcEpRV0VjVkxYRFdpTXRDaEhyaXJOK0I1ZnZ0UlpBOUh4Y0NE?=
 =?utf-8?B?UHhmcmowYUFPT2NTaUp2ZTFjazFWYVdMM0VJZlg2Y0pndWxQRUtVRXVqMDAv?=
 =?utf-8?B?YzJJOVRCYUdvTm56cUZBRzJnMW5nSVpneTRjMktrd3JkWm1nKzAxZVoycGpS?=
 =?utf-8?B?Q2JKaXBuSkxMOExIRTgyTUtRYWs0RlczckVxOElJcjc3dTNtbks4ejVxeVFW?=
 =?utf-8?B?SFZlME9sdjlFYlBNbERlQkVpekkwdE5LWVhSY3hHT2JId2ZnUHU1MG82Mjlm?=
 =?utf-8?B?dzhaVWc3V1RHUGpwaERKWUd4U2VlL0NUZmR5Vk5jSmNzVTBhd1hrVGU2eXBS?=
 =?utf-8?B?blY1OHpuRThWU2dzVW41VEpWWFQ2Q3E1cUgrUDl4aFNrMytHbGQ4eE1Gbncy?=
 =?utf-8?B?K2piM0FsQW5sak10UHluOFpUMXZoVXhUWFZtWHhxYkpwOFM4c0o1Q2ZySjl0?=
 =?utf-8?B?WDhRcTBQcDQ0dHJBdHNpcC9mWFlFVTJ5d1FiNC9Sbk1zVWp3U0w0UkVJaXlH?=
 =?utf-8?B?UHBWNFNkUDAwVHZvNmhMcXcvUmlrUy9hbnh1OHR1WkVVTEpZMUdqMEFBbTJI?=
 =?utf-8?B?ekJYQW8rc3RBeE5JTzZmMVpXK0Zjd2JtamFCamIvL1RldlVUQXloN2Nncmht?=
 =?utf-8?B?Q1BpcUJKcEZkWEh5ZGtWT09STWNMbGdOVC9GNTZuV29iQVpENUN3clZzTXV0?=
 =?utf-8?B?bDFwMkc1Y3hzNjNKUGxXTklHd2pBd1hnZGdYUnlyVGN3bFJDR2NDbjBKUUtB?=
 =?utf-8?B?M3hCTWE5RFFNdFlLdy9nMWI3Y2pvd0U2NHBqNEt6MlRJTSt5NDI5SVFWUVJq?=
 =?utf-8?B?SzFsMXZmd3l4bkhhRmYxYlViVktHREU0Q1ROS0J5a2ljMkVDVkd6RFhaTkpC?=
 =?utf-8?B?YVhndHBoQXRXYnA4azlXQlZKSmFONHRtZmtlS2NvZGVHdFNXM2MrVUN6SEc3?=
 =?utf-8?B?bE8xem91UmNlYWNqNVUzaUU5VnBiODlXRmpCYUVNeEt4SlVHcDloR1Yvb0tw?=
 =?utf-8?B?K1BqOFlnem9wTFNOMEJuMWJPbkZ4YmVpUUgrU1ZvT0ovdmpHT3hmRjNNYUE3?=
 =?utf-8?B?cjlhZEpjbUpScEw0ZmxBWnN3eFE2MVRxSkpucmozNW1qR1dsb1paSFhYcC9K?=
 =?utf-8?B?cUhzL1F6QW1qV3Qrc09qNGZodUhLTm9GQWxHSTdkbFp4cjl2a1Z4bUZadG91?=
 =?utf-8?B?OUhsS3N1VWx5WjEvYXhwWWltU0dZMnFzbnVKREVCZzhXVjRDVk9aUTFvYng1?=
 =?utf-8?B?QW81eVZkT1FIa1poN2JmOW1hbHFrWWp5T24vMjBGb253UVF1OTYxbXJGbXN6?=
 =?utf-8?B?ODMzNlpkZ3FZTVJ0dVZ4cU1NNnVNZGZQY3luaE1PWUg1VC8zL0tnaCthNndN?=
 =?utf-8?B?UmdVQ1JUL3hCR0NRWk5zaTZWYUJORmUreUR0bEJaOUZKZkxxQmN1TDE5RFRh?=
 =?utf-8?B?ajNPVDVtb2p3ekhOQ3lrZFFwQVVaeVpabURFYmh2NjlpY1FacUZ0TzZXVC9H?=
 =?utf-8?B?RzBINnlFdGNLTVNOU05PNHpzUGtJak5zKy9Jbkp6d29kK2VEWlh2TEFwL0Zt?=
 =?utf-8?B?R0ZjaWMwRWxRRVlaRDBRam9oV0ZPbklHNGp4MUtuV1huSmoyR1NKbGxLK1FD?=
 =?utf-8?B?YXpicDBlUFgzMUJLelhoUmJKN0tjTUpZV1ZGQmpMSW5XZ01lWE10Z25mWjhk?=
 =?utf-8?B?ekhFTk5qVDZGcUZScGNnU29zUm1NUlBpUmxKV3ZERCtvam5OS3VvT2VndWIz?=
 =?utf-8?B?N1BxdEVJbnRhbUVqeW1RRy9MTkNUbE5SZytobEFPRWxTSHhkdEN2K05uNVhS?=
 =?utf-8?B?N2M1aGJnZnRXU3JIKzR3UnBNT1N6bG1UR095aDhkNzdIYUNqTnRxYW9HSndC?=
 =?utf-8?B?MUpyTWtxTU9KNVJpaGpjTVVkVXlqZTNPNGYrdllwcWZqcXBuNmVpWHpkVFAz?=
 =?utf-8?B?UlFBUDBTV2pEQnBuQmllU0hvbEtTTkUzcnNYa1dpUDlST2RVMW04TUhPaVNk?=
 =?utf-8?B?QmRrUWFkaVZNdEMrREFjVEpGaGxXWkFsZXJ6dW1UcHcrSzUvYkVldDY2NTVo?=
 =?utf-8?B?NGlGQ3NFZnBvcTRSaGZYdm1LNDdnblBucnJwYXNFcHYvTTRROEdLaExUcEFt?=
 =?utf-8?Q?GveU7EZ6Opd4+xvQt//O/hAA6/u3EzXKaNCqm4OrfMsXp?=
x-ms-exchange-antispam-messagedata-1: oVSRSzfUIUiDFexb3Ro8Icepjytq6A7Tsk4=
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="=-RS/lvMbTVzMnGG+GwZVt"
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	nEpkp2z05kpEYgJl1+ZzbdILOfre1q05pN0fw2UhsH6VMfUnVIJTeBDDYXHv/tAa3uupzC9rQGaEi/xipDI1DcW4jux/zsrnRz1VjoILoiiZYcdwfVLlp+twcRSP6rujQL71xbcZj9AvzwPqLhWj+cRdi1te9+/9331oKQ9cfmIPimm9ixDi0QSwUlUZz798982YisRy9V48hUwG6SN0xSlBn1USsdP/TFqjl70bVo02xv3bl/rFp8DnzAsBSv+pOnlpCc5eN6xFCwwO3VUIlR3w08n0g1VWZWChsmvb1FyDoXJwgmhzDR1NazMLjoc5cD7OJbZkXQAFL/ahqP+jXg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	1ygJbT2WKLFid3i8rX1kE2T54TYpC2xB5SW3RjcgQ58KmmN5JjTUeBhWB7Hwm3/XgYlj1aiVpOdSzceNAeu5Gl98897jzzZN0pIZf9C8PpZIHo3Co3+oqNSIfxofIo3eSdYF4l3SALkwam4XYi3O/o81ABoA8CWLHJhFOne1O4yzMiqU8kkIDC5ccfOTsPvXa722L1OQocEo8r93kfYGKDJArTiPSZWJvblcizbtBXY0wPOwogTovYB4Ztxi0XIUQXjxqLmJk90YlEJU0j9f66iHpNCB1Wmkn1mAJGKcQuzL/XB/un39SD70U1hMP1Pyls6IY43LKYMUb/ir6atMk5L8YZw65H4QqNNQWgZqZBQ1bunVYitKHpbSX2rLbHgIhZSYzuh3pjQ1RWcqVgK3Q6IGqk7L/YU5xLBqsr+0ka2QC2jH3Z6LqOmzVz9fytfW1/owKL4NzmfT42Y3kKmNIxV3RWN9RHpOHMGDaVrHv3lcqXguDi4t/MonTA3TWyy/woLprtDd/t+oDkBvJ5WuHoeQDSoaZrerqXaPR42ZfpSyshsznW3fZmtuLEEB3eZssBqixhYzqFYzCGtmr26ZCyctz7Z5sC/4Aip79L0Ba7c=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8d78edd-6509-4dfa-b00b-08df52a78799
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 08:12:39.7781
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xzvldwW/pGudeH/N/hqXS92wbaWBloyNyqrbxUaGt3mD6rJyVdBAvQuiluvZMXjzM4RCORnD5lOmnrWtDraCL59pF5J8gT7+XmvXJKMt9A4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 phishscore=0 mlxlogscore=859 malwarescore=0
 suspectscore=0 mlxscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfXyTyOYyr05Rwz
 0F7sBYm4YWANJ98Us9OWUg+Bms4vkiGvHNUzxQDwZpdEQ2zmFFiywkA6c/wOuVxrsFHWnQ5+kND
 N8rthBmxnyfKiQSDyn2vaD6NOyIS2gLZs6L1irqfI8n0bRV3RPahYG4Ls4LMTniHtNpVUBQHuBL
 6W1XiWDOx/Az6RE0cULqMfrnsDcSrDHxr0MJoZXHdYdGUhIexvoXqDR3dUwWBHx0AW1C0dyLGYS
 alogoemVH509m8l1GiTsGvbTstAkvuCuQcueQf7iy5o9y41hBAEI7hWaFI8zl8isiP9EQVM7QQe
 M02QO7Y7OyK8K3a08TtISE21sFM9uYyZoDZl+K+SUQOcihAIXYlmQQdNTmQMlHSFX0qQyAU3jaB
 vBUGP0qy4h+mhqa9zNWKQfOoZhzalb4Yh4w3AfyHZ9rZnT4TQWHkIXQhBDQPhweYuid97PnLr/J
 yufvTHCAC8IpYTbS/oA==
X-Proofpoint-ORIG-GUID: xcukWurSsqsl4isqfnjpdtapKn58RpcR
X-Authority-Analysis: v=2.4 cv=V6zoQuni c=1 sm=1 tr=0 ts=6b13c782 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22
 a=ZyeD7LkmkLXM-h6OyIgA:9 a=8-wRxuQsBO5J8SNp4RYA:9 a=FfaGCDsud1wA:10
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX+iqaWcCVXSnp
 WmbPM/Wk9I1xdt6MLF9Q/eXmLaNE+fQjPsEnPFmMGV4FRqhnJOviZ7PcOQwReESyxZSMsbdZQ9Y
 6mVrioduUqZMTqmjCXNDSBRyU3RwuW/zTpzUXCJYIu77oGh88oC0
X-Proofpoint-GUID: xcukWurSsqsl4isqfnjpdtapKn58RpcR

--=-RS/lvMbTVzMnGG+GwZVt
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Ignore this patch, there was a stale patch file.

Thanks,
Siddh

--=-RS/lvMbTVzMnGG+GwZVt
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEQ4+7hHLv3y1dvdaRBwq/MEwk8ioFAmsTx3EACgkQBwq/MEwk
8iqvIw//VVPZJah8RAHydkjsu2GXjIPPu2dj9GMSACIxy82zEUWlw1GQV+ptV69b
kODLq+NIHiyTbwOKHfWmesXGWBRLYypOPG48A4Ac0yMuzxTU/J04w9QxmV6YWP+A
/XxVRe5f9ncZZO7o2R/etSyxNtA/jUyiMyujnQysmMjnsR5vXZKoDYCpLCNsR+jj
8FUM097rpD4fpdEN42Pg7K15LTTdcf0FK1czVPaxIEU1mkIoBd3ZdyMnuxk4lE9h
Sfu9i8B+yTrOSIM7jLVqqZ6lVJtxe5HmAQnvTwt33SRyLKmmd5YSZxsK1PN0NdSY
R+XdLUgurgx84QPfsX10qK1Xjv8RlsXWlY5u6GHYP7IgMn8/CfCkw8hRfaA34/Rv
dEBkXBcKmUpnjBoNVittzIG70eC9CzSVes2+KpURhaWdG2+IdTGdzI4oeL+1TCbN
TypYqODgg77YTulPlzQtmuPxUl67Vvp65iFnqRCTLiMQm8+oJX6HcEi6LxEWKrj8
yFSGAy42qcZlGjevhaOqWDIkaOcq+i1OEvIZreM3xPgJQzF+BJMyWG9dCgAud3Sd
89Y4V63ddgKPHGUaxWBvaAXnXV94+l4w/ymf7cSamwfAkc926tu5+XPQG/CeNk/f
vocoKRqRn9a2stHSiVGlqEZ8OBwjpVYK9GzXIqn1aA4eW7PAiD8=
=SiyF
-----END PGP SIGNATURE-----

--=-RS/lvMbTVzMnGG+GwZVt--
