Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465725;
	b=TFf98Z5eKHyvRHOPKVpy5lpV0THeG8AR5wMxxBoFnSWf01izWUeZ16ZuHZV3vkiXOOk7
	 JmP6/tUKTG8XNVQH1KrkkNRGfHKe2aFor19ezdPZ8Kmxg8wuek4VxU6hVSnDUD3v6mf01
	 dRlRtRx5H4Vw0n71eFueAUIDlRue81xLvpbqVgrs4JUUQ1igLuyKxIppY6Gi4o8cBZ892
	 BsqBn0Z8wxCEC2u7LtG1/pjmoh5brAmx8FwMWLScGnE+15ZaQ+Lq4E5zOFiRu6ZEGRIof
	 7daK/Fm4CFgO862GMIhvqc0FPCNZf7f9T+k2C+0k8OMss1xqKs04z43SiFslBnAbdbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465725;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=2Ny/neSAFBNrAvdTvMkmJ/0q/WRYf6UD+ZmQRKn7AM8=;
	b=W65pY3pFhxgpIS1EQ9xQYB0W7VDaSRsUTaRVOwEdv0Eal+fPN46DqzKBAbDWJXGjXYO5
	 8YGYYg+oSn55T/w76gcS+tsKlUWY8frC+WHB1R8St35xi/IjJIZ8eLEoRMwQnJ/j/snkc
	 hd/Y2L7TzA19t9omyd4i03a+967dVQK45SHrHoNWBaVaOSV7v7m5vpIkojxgamcHPtzZ/
	 Sq7JNF4FKdQ3+ra2259NpymAtT1nLmRDqE2jkOJfjxh+F5FqtUNd4x1ZsUs10FPVxrSqW
	 ybjI7rUu8ypgZ5jdCJN2bvYZdJD72wRB15AFS5BB9apy9e1jU1nD1j2+3RgFAHbjN0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=jOzam4Kd;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=RIMGeklv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E73606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E73606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=jOzam4Kd;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=RIMGeklv
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59iVGB1823500;
	Sat, 5 Dec 2026 10:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=2Ny/neSAFBNrAvdTvMkmJ/0q/WRYf6UD+ZmQRKn7AM8=; b=
	jOzam4KdI3F4+hQwTcli06vkhpx/IG470UxziYUke3iDXAEDFGWkZtcZiX1vqvq5
	BZrQ0qsI7nYp1eg+wGMauLTJXmCked1PhXqZziEsmsFBn57VTR11FcxQEHe4iPv5
	+7YtikEGD+xL21ycgEnjNE2bkSmw5L1rvIS1tF2kPj+vo9/lzl5JGmdjiKEkilKT
	lbDPzvAKmTxQugLDUsP12Hlu73K1wGNDAqdLaUVnKUfSfvQ6qYkBiAe1hfzKesic
	TqJEFLTAzhkp472a6/uCoUJNkHvcRsASW25WVRN4rSDu9uzncwh0IkwjxsugYRjb
	2ACOuw4biQf4/fU8noSlcA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jca7qr5ah-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:15:16 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5A9WVo2933412;
	Sat, 5 Dec 2026 10:15:16 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013020.outbound.protection.outlook.com [40.93.201.20])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jcgm182kx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:15:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d6CLZXVubDS8Q7gRywayZKCiz4q6fAVwyT0ilNUQeUGknAfwqSE9gljX9i2oP2Cd+YmwNQ6HtnPTN9HggyJRW7XOZ2MHeTko/OF80RBxs4Mn/Ct0D+vEHuhDaBPF/M2+A/xIiC/SyinvSsKsuKgyRpigmgxcNvaIj+OjCQ3enM+lAA32OjFJR4vOgfAKM+kuP8rNslSbwonMGgqRKDPkqL5WbnCLTSE4uIZzniLYOyEAWFN8SA/iO45n6HWAc+1UYAr5zitq1cnyzAkS8ng373OKMmmKfdQywXPTdyFRiKKDH99A3WQvpcmvxyM0ZgRbnQNRaLrKXGJGNNydWhEVlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Ny/neSAFBNrAvdTvMkmJ/0q/WRYf6UD+ZmQRKn7AM8=;
 b=HoKAmHuv11xQaidwNBZtk1W4ZJXwr4VghUvBieUHa7exhJV+uzWg6hwT6CfkxRja1Dt2VQkPjYb5jKbXXAdwZiZtLgwn5nFtE2YbKJ5GVcT7/bi5oy2DI8MqigZYpTBNW6NZANS9BhWCMSLAsUdeyviufOLD8EJGDhfaj8q0FyaJ0NIkAiGkwxAnkXyqBPLrPnjCFFQ+Ht+gqbWZSfDCXofSdTn+gmA0Gq7K1Sj8pu+DuYsXnZCRuUe/NJDht1V6uQl9xJTYhWZhN3vAAWaTVBMCtWiW/NhfIfcz2NgrPyyrA2wW9/ToXfruU+5X8cwZFbyflYsL9kRn2pshJfprKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Ny/neSAFBNrAvdTvMkmJ/0q/WRYf6UD+ZmQRKn7AM8=;
 b=RIMGeklvXaOzTOWVPFFHAufhqAjaMhkAMkp+t5Chp1zE1kmmKqjmFk7XtHOf9adi3jPoIKVhhcqi6CgjQHceCdpFFz8y0uWZnVy6bq4bWnL+hU4iXOBGO18N9tT3E6dD0XYMaF4KRmUcy7QytEXjrLk3MiGkfAoUndATstuuDuE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:15:14 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:15:14 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 7/9] ocfs2: copy all xattr names and values when converting a block
Date: Sat,  5 Dec 2026 15:44:23 +0530
Message-ID: <e9ee64159d106aa235fef34aed420bee73cd4ce8.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0191.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e8::18) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CH0PR10MB5100:EE_
X-MS-Office365-Filtering-Correlation-Id: aeadf9b6-4cf9-418e-8175-08df52b8a6ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sx+8E7Q58MauoMbCWvW86DoB+MM0+AUE1W+jiFgB9bC3W0++79284Gsx8Zj37fcFsL9byiDdox9241h4Oi1wlvPvOGz24k3Bz8vLax86cDXkOk4p5xmDkAuLQB0VHnd0ZOIGQ5i75rzEfbZiQGY15Bu0o8tUo2nSX5HSihvs2JqU2dA2eJ7TygVnvFqIvrZ//BD5JN6LlRbMfggUUstPTBeP5iyovTFMcui5QcxabRBTgxP0SnF4p8NnKS9oVBJmaytQZELFZ+NdRrgJRKh0r6C+zPS0TqhX9LBOdmkZzTMWus+FQZvEFvYOoPT3LCnQa0fU03iF7+KrPlu+JewapBgtcGZzC02/9fdrG0/zxwYvh0x1PDp2vb0I3nktIzE/66Ja1HVNlKoaGzDeMJZr6hmqPwcWh06B65sHYdnIbJkVVs5DKU8uRHVYnCyn3CycLcsXTe1BW9qVFNqRUDWIfEY+jokFz5aDQEIV/u83s1F7oUvPJF6fAjZ6wqJrf8W63hAUm+A5fn9VrYtViWHgWrNAwHNVtV4LbUP8bsqG0y4QA6W7qt5zZRQbUJDb4dI2ozjvoNrSQKukhMRFrQYzrR3oLFFPajhZxcifkuU4OePm9kDTEdNf7yKrwoRx1/ral4xAWvNMP4twXBceqmrN9WmXecB5v+df/jN8SScaLY0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CD6PqFbHXf4RSFaC2QgtUtFVdhOudZiz/g8x4Nib0i6SmrDDg9vUl4uQ1sKw?=
 =?us-ascii?Q?22kmr6Aa8nbqDyLxYeJyt2e1LWVqKFqe+lGObBW8XWWqiPvefqJ8Z1sIdKxI?=
 =?us-ascii?Q?c9XHNbL2j9uv6fOIyw9snZR0/ze0YRaAmnYLRzqxtxwAlAFDqbVTSyk3IlSI?=
 =?us-ascii?Q?1lWWj57szQauExdnOXJCdnsPIy7JP6ndmWnIwsGy1UcOig3w1OoZkwtW/OaV?=
 =?us-ascii?Q?QxzjpkUaavZ7rJ4ztSAZBchljrwGL8V0P/n6qr12mtPF7lT+Fl2x8DYjnt2o?=
 =?us-ascii?Q?VuE5Wrn+rKZwp0gDWHq8ILj6avzPMdKOj6jvmm5dSPMtF3pneu9T9nJSQWpQ?=
 =?us-ascii?Q?dIpDfkjRRFy+KL1Vw1v7TKYtOgeSJmfiu+6FX3+1INK+xmMYfAmaXNsVYLgg?=
 =?us-ascii?Q?3hoZ4KmE0M3nLi51r0mVb8St/D/dCny3suCMohSmTMPKbhgIHAjH3yynDfxp?=
 =?us-ascii?Q?fUmGYLoW6pj4TSD7y7nhqBYC3VwcumI6iSHOuzcvAZhzdkGp82ghHBYUGG7l?=
 =?us-ascii?Q?cV0w9h6VbJBP+C38DuY2r0RotwEqIWRv1u16u+oYHW6DX9D4hMcxEIaY8t1p?=
 =?us-ascii?Q?JnJdC1ywhVG318GxhdwgCSZSBNng1ZfXEQOo9aSMHSPk5IFquIq8Z/T7rppa?=
 =?us-ascii?Q?xoK38YUFYp/SzIw/73dLLcXoL8snjkFoJefUqWHIWNc3vdWoyYbwMrWM/NRv?=
 =?us-ascii?Q?bnwtM6vr3f6ZmCxMYIO5mBKZDLXGM8ZCg+a2vnXOE5atvlIdR8f7gdKx3eq6?=
 =?us-ascii?Q?spWE7LZlzfo6vR+bbiLWoYPaShFxyVM9dVYy00ZfjOw4XZzMUU4YkbTMe3P0?=
 =?us-ascii?Q?1UkrSn0twmR0Hfp/MNFYwycTc2g57TTD1GjGrhQ6HxTlua66f4VoT1lDB444?=
 =?us-ascii?Q?Q0W5yzQRtYylmyYT7AtL9A+Gd3BK48sgyY2KwDiDdjTINmWVmgO+lSYNeB8d?=
 =?us-ascii?Q?otf18B+xMFWxAsv5pGybC91bBJiImjQ0pkjHYR7HQmWs0PAFHEAFxwJGswcL?=
 =?us-ascii?Q?WpW2zVdjLxq5w4FSfAuV9kYzhfLQ1UnjoYsqSAZFzb2J7nTPSUtEPH4lcNCI?=
 =?us-ascii?Q?wzhv5zczFIAabgAaobHZcsW3qnU0HN4PLsYTnQIScGp3ap2Qf/2o0rD5ovKT?=
 =?us-ascii?Q?3Z8HQV7Tpsyn3uXqfPKKL1LQpYyEL4xc36ogQmzFLG1aHQZLOrmm18v4BgIA?=
 =?us-ascii?Q?ArhgVj+prWHJXaRhosfGy5L9ej5oT1LOUB4RSmorC9u6glA0pXSLC1gRqMUu?=
 =?us-ascii?Q?OONN+aBQ/ESTmxjerfdlBPJf0y1PIiBiehc/+0zknxgAoXbVq2/JsB+NKv4Q?=
 =?us-ascii?Q?CPaLvpIpgHVCpzre8nb83M8EtUr9B83UdO3/OGSOLifNBsU0xCtamtA+OVZp?=
 =?us-ascii?Q?eVAckY5zQFBOW7mv5HSirpqu175H+QIVnatN/kQ0X7CpmSIAZvfjWAtj5hxc?=
 =?us-ascii?Q?v4dm2wGZl0tOt/23QLOb+Yk1S/Qu9XlkzYTPYD+V1tichS2eu0dEGXbx9mU+?=
 =?us-ascii?Q?DIrN947SX5d67oqdA8GWyjvu67kNS8PfK+JWqRCjHF6tefl6/rztCR6iTUR2?=
 =?us-ascii?Q?IdmQkgFanevief/t1iUMU010cNIlbVaNwU5c+nFf/OJpaEEI9WRlIJn8D45o?=
 =?us-ascii?Q?Qy7JEs+cIfPpczNgDJhKh/K8tNyekMvXtmEg7BcigtE0PdvcgfBugMPrydvM?=
 =?us-ascii?Q?Ur6oHrPRIjp0686lwN7RDUqPVsnqfaBcl4lYT78led0FXEL8d5WjQyk4INsZ?=
 =?us-ascii?Q?Dqrm06FYpRgCyhngGTwJ9g44chZFjWQNCEMIK69dS2MOwqo6OqJP5G3mYTAC?=
X-MS-Exchange-AntiSpam-MessageData-1: jc9EeA/F8eBNLuKPAMbgLxbC1ghd9undaKM=
X-Exchange-RoutingPolicyChecked:
	g1xPKADNNFRIekljPG5TtsvICMrkF2qONZ1fcmpjpO3HDKPQkiZaaFI+lkm04T7Ec7sgvf7nszmnSS1XOZwUoxCqpCi0U+QQiju/xcF4zDOTBXW6gzedHJMYpOApQJkZFEOI0iXb0pnyjRQ7BkFf+ER35FeMvf+cxamRhTuMCsS9oPOMnWvWZXjzJHh0cr/yXHQFy9g7JOGR6hE7HLB4Fqv6E2+BUF411UOLuenRzo/80zFSjMDRPfjVWkFvQ4EFx8p7Q74jpmxWU5/oFrMoQkZk4vZUVtrMZA4hZLdTSFBHoSbsVjwhl4CGfDWkGMvoc5qd3JBHNVprfaCVEsOHSg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	WGalNsANE5Gj71z+iNJkDl3P5mj+Ltxo57F8qXT/SW7t2r+u/4y5ZPOPbskhPxSgXV23CAopR75whYjGsZ2f1/8KN+0ZRuXkAGjYb8C2OF1n6eF5mmFWWh+NYxXZ/svaINjptklIjpPn+tCaEzASEdiLSX4YO8p0Au2M1FoGNfOZU7BKCv2SLeBZ1ZQZWvOmb1QRAwglo76iwKkVQsCYXAc6cyCJOhK276eXokHSENx04hgVcPGDWvPNMJkcYGK6SSfs0EJ3oo89qJOmFzYAhZ5PGUTJ9Annq471SaCvhod1QEh5E2323p3+DwCw3uBP79DFpRpfY9RRcuAT7NQ6V2pyVbNzbRwhUJX3Re2/cHAtpWcqkCwidNbGRq0uPT/00q9MN3/yVVJX0rAjdyb6fJpqlzf/aHCIghDK6GpH/tPEch1Bm1CMXlvjboiyxLB2OanQQ5pzbwonD85x1ITZTykmlaxA/Gw9uYu//In7M0sRQhIP4Zfrt+bL7HKFjQzOCqMFmUBYHp/Bqv+tq/d8GCWfWn4YROExIq5GQxhVFWlOgZwmT4nqSeIiact9QfyTIyxaxfOEMR1F7zPdmDMW4YDzsb+tVsWqpbRpHesPz84=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aeadf9b6-4cf9-418e-8175-08df52b8a6ca
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:15:13.9586
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8mUvRN8lSfW+S37B8WuRJoKVo2OhinunPk0Gt24gM5GoSLjr4UsO6PHByY/uql0nJQnQPNZeMTsSn38r1FHo7MMpPq1DQlC6g9HU4Ec6vz8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfXzF+8XeBZUJLc
 y9oQnjuwJgs842EdSIyqYYxURT3zW+0BUy/7ss8SiqfhMaHme/mZaqbR15RzRheVBHcS1+yO6Av
 7YloT2WkatQfXc1Nw7vxDiyS8wUhdFo0sRJOeAeEO2qS8WDRLQkxRDj24AXzZYG0aaD8VA05T+b
 0atDTBA30Xz6rOIttcxfeKcSFLQTUcRBhs8kbTmGfbZEcKuzkPBcBNbMAPW3n9Eu8kpRMSXZREw
 WmQ6v63bpqgskYyOGcLao7o7C56oqA/Utwh0Ur0JerSKKR9imXS7YOOAyGRx1Hk9MzBIkZvoUMm
 MQqIK+jtkMQ0jH9cxrdQiTSN6kCm9+RsgwH2HPx4peZ81uPQZQhEVPq+WCN8WLgPOLyfYik21d4
 Qh13i8nj9v9oSMVqBLOioJBlLsmxEqMVtz/oFG6gvha58Tep5rnLPdh/myERVZ+d1qJURGWr5kV
 lhMxXU/WRGe1m0+71eUA5CdDUaPjUtns15dmKvUY=
X-Proofpoint-ORIG-GUID: 6xuQKSJOXkhJOE1xBkrtCdyXc9I0H0j1
X-Authority-Analysis: v=2.4 cv=V6zoQuni c=1 sm=1 tr=0 ts=6b13e434 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8 a=KAyOUqT1Vkeu5F-3sKEA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfXygb/caJaFYvq
 Gm9yWGTT1AOiO92gQAPNCN0pxR/RPJ8+A9BWxlP1k88VYbkaMiMrzFNhYxKzLPCkfsifRJT1Q1X
 dhDl++IKOzmW3RbJqChMh3n5QKNdaPOFspt79PcUqzReTiWQ4l2c
X-Proofpoint-GUID: 6xuQKSJOXkhJOE1xBkrtCdyXc9I0H0j1

ocfs2_cp_xattr_block_to_bucket() starts copying names and values at
the offset in the last entry. Resizing an earlier xattr can move its
name and value to a lower offset without changing its position in the
entry array. If the block then fills up, conversion skips those bytes
and the resized attribute can no longer be found.

Find the lowest name offset across all entries, as the block allocator
already does, and copy from there to the end of the block.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index a390bcd82f76..63f62a15a68e 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -2015,11 +2015,10 @@ static int ocfs2_xa_block_can_reuse(struct ocfs2_xa_loc *loc,
 		namevalue_size_xi(xi);
 }
 
-static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+static int ocfs2_xattr_min_offset(struct ocfs2_xattr_header *xh, int free_start)
 {
-	struct ocfs2_xattr_header *xh = loc->xl_header;
 	int i, count = le16_to_cpu(xh->xh_count);
-	int offset, free_start = loc->xl_size;
+	int offset;
 
 	for (i = 0; i < count; i++) {
 		offset = le16_to_cpu(xh->xh_entries[i].xe_name_offset);
@@ -2030,6 +2029,11 @@ static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
 	return free_start;
 }
 
+static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+{
+	return ocfs2_xattr_min_offset(loc->xl_header, loc->xl_size);
+}
+
 static int ocfs2_xa_block_check_space(struct ocfs2_xa_loc *loc,
 				      struct ocfs2_xattr_info *xi)
 {
@@ -4742,7 +4746,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
 	u16 offset, size, off_change;
-	struct ocfs2_xattr_entry *xe;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4759,11 +4762,8 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 		memset(bucket_block(bucket, i), 0, blocksize);
 
 	/*
-	 * An empty block has no names or values to carry over, and the
-	 * xh_entries[count - 1] below would be xh_entries[-1].  Leave the
-	 * bucket empty, but carry over the hash ocfs2_xa_remove_entry() left
-	 * in the block's xh_entries[0] so that the bucket still holds the key
-	 * it is looked up by.
+	 * An empty bucket still needs the hash ocfs2_xa_remove_entry()
+	 * left in the block's first entry.
 	 */
 	if (!count) {
 		xh->xh_num_buckets = cpu_to_le16(1);
@@ -4774,13 +4774,12 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	}
 
 	/*
-	 * Since the xe_name_offset is based on ocfs2_xattr_header,
-	 * there is a offset change corresponding to the change of
-	 * ocfs2_xattr_header's position.
+	 * Resizing an xattr can move its name/value pair below the last
+	 * entry's pair. Copy from the lowest name offset in the block.
 	 */
 	off_change = offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	xe = &xb_xh->xh_entries[count - 1];
-	offset = le16_to_cpu(xe->xe_name_offset) + off_change;
+	offset = ocfs2_xattr_min_offset(xb_xh, blocksize - off_change);
+	offset += off_change;
 	size = blocksize - offset;
 
 	/* copy all the names and values. */
-- 
2.53.0

