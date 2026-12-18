Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578345;
	b=rS1KhMZMWJcyG/a1K26/jOfiYjXMB1gkhXxmvDmF3N90CumAGHKjEbbyqH+blecoaAp0
	 YWs4b9VgFtK00V7X8uozPdRUUg11VSGY2UzT5FWMnWKpgwm7oIl6nLEx3J7zcvXlRhYoq
	 XK0k0+YzOaZdQ52lnQ8ncn5MGNjfaO1R1G1XEXuLv0IvbyANHLjgXEz9IeXdQyOxI90l5
	 8ywqMlrY+OljrSOviICIji5wXo8/QLYfe4DXeOpoKr9XErxCJVmRWJLPJfhc16TuTZKMT
	 yNrb29r5F0KQWGQO4jvwQ8t2KBnfhy+fHwxfrXOWca4OL2DCT/dPkXAao2QBqeaeU8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID;
	bh=EJ2Rol9eND8dftXWf2ZegRyabSTdIXRxzbAjLA5QEh0=;
	b=jwz4jGjAjA9eoY/cqmV24ipJpU0quhKY2yhvScgmqAzKD+SZdg4Ecr/cmmH4XOtS8pVZ
	 pHj25ZUlVk54HzEepTvj80DVvRnhAmF88gSmmd5TgD+7otLv5sH9LY2fth5wDPUPKdqMo
	 PnskZ+/My/mQy1lN1m0/tPve5ZrU2eewdJHq5cc1jFKEm2bZsTC3rMUH54g0nx6LXCdD7
	 ZYDx9Q81hVRBRNpYGRlerU3bcu5hSoV6pNXtf1n03dtRYVlc4ky3nrA0GsUe/zh8vXvm+
	 K/G/UPuQNoVuKkQcUe99DYXr/2chMAjKb23rsUXwS+o6jCxUBuZwSDXaWb+lPuruzVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SaD1L9Ze;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=X2k7IO6I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE054606A32E
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE054606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SaD1L9Ze;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=X2k7IO6I
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKdXcL2207348;
	Fri, 18 Dec 2026 07:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=EJ2Rol9eND8dftXWf2ZegRyabSTdIXRxzbAjLA5QEh0=; b=
	SaD1L9ZezzkngKg1/KJR8urpjMhSr9dUg07s6H1H+5pXNsEyxXA4laLsDMj3nvBv
	8iys+q7HJDf4MlvtEEZmtXZpaFSryTNdKHudsqc3dr5NxG1bGCXSL+J+ncqZI1L8
	TgGV7fsUEUxFdNmTnV2nHABYr1hoELq4xtxP9IuN4rtMIFYV9ovFvLdohQuo9Viw
	vmxvftMHhclieKY7cCl47odCdcqe9ZCSrDXoHmwTGb8Piv0cMBP1fYZlYFvVSo3J
	g/idBeQYUd+osN/EMnnIpC9b0TepuCDwteV+TzcqAFj6q1bGAbiqGZrr0S++Zly4
	Ls/pwailY3brV68dPzJYfg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhask52-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:55 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6waio662202;
	Fri, 18 Dec 2026 07:18:55 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011026.outbound.protection.outlook.com [40.107.208.26])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn01kgke8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:55 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F/acfr1R0xfKb0NEOAHq3F85f5GrfzjlyyiJ0JlNZUpAXZBneneEfrjoQhY+iYcOTp16RB5WUqH9KtN51/LMs52+icV6B+hDgrTh+o+hRiNAc9DenL3SOYgprZQ9lGoVXnMKWC3I81UfALrPK0SripyZgO9KzBH/IW0/H32VM6Vzydx0H3z93X28/Fqx5sBVPLwqkRRY4+NgU+31QPD70ELwjAt2A4P4bkhrXQG6BShPvo2nyfAFFySs55Umct+WdjJ8RKvCTmH3Wmspu3EnCzR9qQdcaSW1x7juHSQEj7smEDlkBO+H492VC0+4EX7SY2y3KgDHmphOFrqcua5peg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EJ2Rol9eND8dftXWf2ZegRyabSTdIXRxzbAjLA5QEh0=;
 b=pqB6U9uYoui2ouZngrwsmHohECEQ/jD5alOYru9N+9nuQ8rRfmxRlDALRm4KN3hOABIIf+GCDDaeA4HWXYK9HCOa6EVJipyWEhdqiJm2UZg2B/MvZwV//hLk8x9K1hxtg2aAbe9DYye3TyRHIKNo3YXb7OFzUF9BdJABfxFM4SrH/GTgbj8jNfBb+m7BpcgQKES5wF0buwNK+/rSx3KPl1CTfjKvY30Xxm9uyuT+xroCqt3kYVJKpQ4S7jnKYxbvMpi9rQetGISpkpC5M+8nSiBBZTg21iwCUhj56Z6Jdx8GIb8H0KCp/Xu9MfsroB1L9NxLet+v5NhZD+mkVwbwKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EJ2Rol9eND8dftXWf2ZegRyabSTdIXRxzbAjLA5QEh0=;
 b=X2k7IO6IPD5TngR4mzzaYv+mfqxihbMPH5WLo0LRVub2LT8723Wx4hTC52P9ee9T0vorr+/RvluS+Bd4WOjmbEfmnxH/pY6obaDxUITx2GgFUsTqdqnoCTpQTX43V2uiOsAdq55v1Z/KBPEUA1ZHYUMOVYMc/jYHHX1tSGeG+6Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:52 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:52 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 11/12] ocfs2: exclude holes from the xattr bucket's name/value length
Date: Fri, 18 Dec 2026 12:47:31 +0530
Message-ID: <77982d93b44c37e06a027664a0c5d21e2578b1d2.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0033.apcprd02.prod.outlook.com
 (2603:1096:4:195::20) To DM4PR10MB7505.namprd10.prod.outlook.com
 (2603:10b6:8:18a::7)
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|LV3PR10MB8156:EE_
X-MS-Office365-Filtering-Correlation-Id: de94ae58-b8ad-466c-7276-08df5cd72b72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|261026135527099003|261028144727099003|261026140227099003|261009223027099003|261022075727099003|261021130227099003|261021135927099003|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261021133027099003|261026121527099003|261022115727099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	K84OkP44Z548FA1KghaSWLfDIiwE1OgmMmvvMGp6VjTUMliZgivpSiiIll0kDaQNzQ0PI7qbdbq5QQgNcf3p5OitTCUd4mIZQ+fDDlq41hv2+CIVkHqeIC2TmVLsgRgPvi+NX+XJB1Wsoto49ZS4s9GkaFGQU5qMoxKBE8qIrFGTw4y2dWsbos2J4OPGjo2Pd9kzAdGMxrPYr6Iv/ANi1flScUG5YEGDHCCDkYCgFJCFQhLP4njiNes65GfwQ2ZC9Rljz6IXmMJXtlKroqLyY6QLyPlsLeWMetkQnro/o5iykbuzDyrmPPbZeaij8wpuuaaj3HuU4tlVtGrQNMLO6PRnyjsTG7GkwLWlKFWaN2FvNPmmWuhwnfKI2REOgYjk6qrPYP6SouEgO2tGQmgVMC/xxNC+3A06xmgtVCyq4t4paQddXl2yt6SXfz6HIR2V4rAKVJlWqPJMccDln6bCNcXSJxKCgRovNFJX0ed8ddqqN0KOlgRy1sVw93ng9pLzKSos9YIIQUo2x1ftHF2n3HFjxUtVfl6Q3ls03IXfcqls8ZiaFQGpl4Vf+dRkeeo4/2Q8NXT9AjSTNWiQB6U3aXgfLL9pr7oeJZyNeiv0tumkW6fknMzQKRDq2MuYeM6A0TJXYzqF9ffTpSRuDJVNqetaIEeo0uRoJ1nr7zAwndQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(261026135527099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022075727099003)(261021130227099003)(261021135927099003)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261021133027099003)(261026121527099003)(261022115727099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kdFBI10eY23rbJSjqXRSk4nGH+Do8QaVOg712Psa4Id3FPZOb6lgZJ3CkLRv?=
 =?us-ascii?Q?pTkvEwJHWtQNOWmRWUue/hoQX6hUsDFEMw3R5rk08kCLflJaiRPq7tGK2eUK?=
 =?us-ascii?Q?jkTv5KkV0xT84lcZC8MLM+F325nc5DR9eFEjfHJc0VqNlUwmLwJrL0q1/ek5?=
 =?us-ascii?Q?jY/gKDCOr37f2Bleor/ECSpR7YwRn+MvF6HpxHbX/jQ+e7spYJRGqeaiBvYw?=
 =?us-ascii?Q?hgWKYdtEHGHXB5iKmMVCG5Ca8KORnKiYq28KyM0PkvXUC2OE/lzHXPx03GGU?=
 =?us-ascii?Q?IgZfbKvF3YNShoSZA0w7krDSJLAwGLxDURTN2b2ti0EXni5cIcYmfKrHi5Lv?=
 =?us-ascii?Q?gFDpJr8OXw1GcFWj07c40erS3ItQgbDOdN54EmTx/7JvLbmsEoPreVLtRcvk?=
 =?us-ascii?Q?mPhvsnkThAajdBJR0teQ4NTtRUD46uCPP/gCV9jYaMGIEgwQ/qMXnXrK/cU0?=
 =?us-ascii?Q?BBxD4tGQX274gRMMJ6R3Zt1tXI955Hg/IUqW0GzfHRq6xMryosZ+7b/4h0Uw?=
 =?us-ascii?Q?o25xfNcWTLmKcg0Nf7JxQDIRUC0WsVhUt/vE+QDrhWJLanZWor5BLuItvEjD?=
 =?us-ascii?Q?c9RIFyh7jDcikB3EGH5W+nhAH1F2L/pPLhmGPmaWhpKLKsoVNz46drOfotDr?=
 =?us-ascii?Q?KDG+JjsBNgVttdHUyVMzD31nfnKZmm2KEgvT6b2ijFCy+YM1wYXY3fCp375o?=
 =?us-ascii?Q?jG3O3JvgVLQVhKM0PCIg7ajtRfvos99Ww8Vg9HdFxNNnVltP3dnSKiRob+GW?=
 =?us-ascii?Q?XXc9wKoKZB2Pp52t8NYb45r8pNJLlwsy2BbP+Bz7KxFQPnO1fBKQIIeOX/ch?=
 =?us-ascii?Q?B9oZ/i3n3o/cLL5a6dDRTMTiAYTZ6r4QgkA7WavCK6nuf9fZUI5yCvHidWdD?=
 =?us-ascii?Q?fr0bm1YiItY31gqyPLBQXgUlY0GuFnqD/f3a4MeStFxQxN+W+SLx+H0elxpX?=
 =?us-ascii?Q?qyGL44fjAaY6OLpI9c2USbrwNoObb2f7hE2lVqQt2UI4l/jCUodIvBf5qyu+?=
 =?us-ascii?Q?Bo6PTCWscbwllyp87WSh+MJqzBb7X81bouXQaWKIaPUjr9K6Lu5sdE8gHyXj?=
 =?us-ascii?Q?EE5Hez3boKa/FuOLCCtsCzMVlXZm4asXC9C9/mG9oDsAlFA24+xAZOOQmNzL?=
 =?us-ascii?Q?ZUhXOim6ISGGS7CyKE/nqlxKSnXlmuYO8V85aCLHa/mF+5b5LWD3Gwy/2aXv?=
 =?us-ascii?Q?i9jnB7zrhi8onT+uBduTrytkCif8+qgQ7SG3EjVrJBy7thdiN2Hl/hdNGWjt?=
 =?us-ascii?Q?sBzFVuBwz1F+qRsfkLaWtkPA+IWO95xb54iz30cfhMBwYmwQ6+gbequjzc3z?=
 =?us-ascii?Q?Yk2BOUFVEY2oTwJAJLRs0Wp4zfG87TpcX7rHmMrY/qqQNLwaW584OMyC5gMY?=
 =?us-ascii?Q?1DiCqQ9MqSx8FYdy+pecnypWEJ9cQWy2ebhkWKZmxM0USflb9eE8gMxOR2kS?=
 =?us-ascii?Q?eH5bsw3JqHrPSw9tnmIVcIfPhyDHjfhrsoehg1VJ6CPyfMXDlHOnJTcwhR3R?=
 =?us-ascii?Q?9sSyECiVeI4ByghgsY4cnL5gbvmraslbbUcMZSMkxTySeaWI9ztbzOscI328?=
 =?us-ascii?Q?nUGS4/vd1rF+zqrsmzrdw0kqk4rVAV5pH+7wvy6fb1YS6FxTWI9AWRifXEXm?=
 =?us-ascii?Q?Iciy1MseMVT3oNMMtQvmlM8CDq6mQ/IQQWgG1+KLyPzN6ZP8NT6GaiF7tnKc?=
 =?us-ascii?Q?Z4pkTKjUEBxGqN/exjvUjBV6aX+iu0GjSbjXAJZYH+UlCgnj2Snsvfu6F1JW?=
 =?us-ascii?Q?h35LU0fBSV2/L2Ispxa87WOOkLunT6YgfUhYPOPd/QUJjsvle90jjG7qyhr6?=
X-MS-Exchange-AntiSpam-MessageData-1: S1mOdB1jR1yOMd7CfEvrfpGDSRjGUqC1ppc=
X-Exchange-RoutingPolicyChecked:
	f6S1/M1GHtxepG8zQFA0zQk0qI7muUBM+2hhGM8xUWfBUCu07riLjysQfKGYnPtUBMUNQVphyejIcUJzHZdRcceYXoOWkuKIbGv2V5D6zWR8far25bRRkUVoC0EwVzNfRPcC1B8DbCE/RkEvRK5bL5yw3McZAUAJ++VamIB4iFOMSMDOxXdNIesgBCzYkELrpPe1KEoJqyQbP3t9J9bBgTZR8JQBdnVWIa+hzRDyvO3c8SPxAtLlZ7+U2mi6I6/psnZh9kDDReernSWP0VrWD/b8JurbMBOaJOwb2IA7B66FHsN/QRRTpqsovF+xJ+3iSCobpjExbq1W9NiAXPdXYA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	XpY5HthgZXMHCOdrPkJpvn5vF5hdqi1UUwddVhxN+kkBwb6rTg7LpbUBmlWMGeX2F6IprIgDIUviuc+9id3AId0Yoy8uhdQgDP9sZa7qRv7cAGD4uHdDbayXq0FmfbEJ+6HmlcX1gB7KWR6QscKKRt/eyKPWOwqDKpB8T9ABsyqwkha1nvF6AU01lZovjgrHREfjIO5rpQYWUkdh+k3ySW/PntvJB8GajQ8aDqzp/mwRdhQyGC2nK8iPOwUv0j6SWaluFsliGZb1eFcRzCNcYbPbNwTkODyIyQ1DJy+ydVvjOngrk+HdA5cZrzouHTX1Rj/sNHHXefgEKUmjkwucMfRSK3BIoZ0777QDqgA+TDD/JcaPzlY0LiaYJuySa0U7nPTfYU3KhcXVcr1n9hb2H0WYBG37wG7HbajgeQu+yPKrRHSZet/+ashWzHRuY5PtOQ/Tjg071KdBadM1OxAhson6ejIkZE/PSvXDyz6851v5PBm/L4aADMOt58ounXAFSU2t6eI0OlL2un8T6ESDvgzk5GMYzM4iZRVsAPzGGg3h7JitLCdRvmiYf2VIrkYsDmVS8geSLrdQtumdoULHOSGc9KS2GoGcd8+0kWQWibQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de94ae58-b8ad-466c-7276-08df5cd72b72
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:52.7624
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NmS9PLyhMoT5R53cEaPhDKi6gkOIfv5dicNUQx/R7zG40FS97Fmj6jHgIk8pOjZHHZWZpKFKLNfZNZyjG5kja/A4P1kk6wk5Ip+lt2SKW9w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Authority-Analysis: v=2.4 cv=cZtHPXDM c=1 sm=1 tr=0 ts=6b24de60 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=PVQuu1JMX3QSB-OXObEA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX2iL1OeDfgrd0
 zgTheC0V0up47S67OI9FRACK/sMqA/6rwh2XZ7Ho5nv1V0VleT7aY0H1X0MrAwKWW8CSxqQ2+cQ
 +GlaHwTQIWhVSDvNWkXmLCFYCy+8XvNWjWPDEOk/JeiQcagFntg2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX5jesmfGjmSxj
 WdfKGYlq20uKiHPPYnRXy4Ra6BUBQjQ8b/TsZiyqAyMCBXAFxqjdgTAcXdezGchDlWw6tjiirpS
 p5NIvxP03CJ4J1VpsPY7WTyKzLrWCAuovNfrvjGf9HoUbT8PJmElguX5Mr9CmOtIbb1kO9ruGCI
 3tRnOZihr+LF0sM6uF8c0wHvcuTWFh/hZ/bPbatcA07tLXjZEPFK481MNt1YELWJtWy71rQ4Xq9
 Rzo5809Qzuqojx3smWXm9F68lV6khFB+ErNYGhgzg+Zexu4gBMhzfDcBZCVevmEq2Xe4MIi+0bV
 CxfLxPvtVddA6ktXMYWDA3hp+rU3AM2PbzD+XWUJrGfwP2xxBiITh/1n9tNFmajFutxoWtHs9DK
 IXoE91XN2M8JNxMKUh8LHfBGGzkIctkYvfZPlkkhq/Wu/oGgoo2gYVnrlyDAUTpOIP2bWB0PKRz
 x6HgsaQXSqyGXaqqoYA==
X-Proofpoint-GUID: mTMKgg8VFqmJEZ-K0fLFHD5gEOyLKSK8
X-Proofpoint-ORIG-GUID: mTMKgg8VFqmJEZ-K0fLFHD5gEOyLKSK8

A reflink made without preserving security attributes copies the flat
xattr block and drops the entries for ACLs and security xattrs. Their
payloads can leave holes between a surviving name/value pair and the
end of the block.

On conversion to an indexed bucket, the span copied from the lowest
name offset includes those holes. Using that span for xh_name_value_len
causes fsck.ocfs2 to report XATTR_VALUE_LEN_INVALID on an otherwise
readable bucket. On a 512-byte block filesystem, dropping a five-entry
ACL and converting the clone produced a length of 536 instead of 496.

Keep the span for the copy and xh_free_start. Sum each entry's occupied
space while rebasing its offset and store that sum in xh_name_value_len.

Fixes: 0fe9b66c65f3 ("ocfs2: Add preserve to reflink.")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 31cedb97887f..176a552aa65a 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4805,7 +4805,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 {
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
-	u16 offset, size, off_change;
+	u16 offset, size, off_change, name_value_len = 0;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4848,7 +4848,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	/* Init new header now. */
 	xh->xh_count = xb_xh->xh_count;
 	xh->xh_num_buckets = cpu_to_le16(1);
-	xh->xh_name_value_len = cpu_to_le16(size);
 	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
 
 	/* copy all the entries. */
@@ -4857,11 +4856,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	size = count * sizeof(struct ocfs2_xattr_entry);
 	memcpy(target + offset, (char *)xb_xh + offset, size);
 
-	/* Change the xe offset for all the xe because of the move. */
+	/*
+	 * Rebase the offsets and count each pair. Dropping ACLs or security
+	 * xattrs during a reflink can leave holes in the copied region.
+	 */
 	off_change = OCFS2_XATTR_BUCKET_SIZE - blocksize +
 		 offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	for (i = 0; i < count; i++)
-		le16_add_cpu(&xh->xh_entries[i].xe_name_offset, off_change);
+
+	for (i = 0; i < count; i++) {
+		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
+
+		le16_add_cpu(&xe->xe_name_offset, off_change);
+		name_value_len += namevalue_size_xe(xe);
+	}
+
+	xh->xh_name_value_len = cpu_to_le16(name_value_len);
 
 	trace_ocfs2_cp_xattr_block_to_bucket_end(offset, size, off_change);
 
-- 
2.53.0

