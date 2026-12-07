Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639395;
	b=xJ5AeM0cQoaC6s7o+dGbHLeRe9KrqHc+D/tI+8OjbEdT4vu2iuW46ZKkOB9skWXZ8uO4
	 4XxbdjQ23PksBZb8uSccNo7/Es2yt9G88VMlSczLM3JeQrzP4R+CIwif5sSKGgreswfc7
	 Z3CxObOr7RZNky9+8kgRqXtcCSgqqRseP0Cnb/RdC8/xF7F0kkidr+hUC5y3DSD4MZaYc
	 PkJ1PJ6F9lDyDmpssDBHbQqg4xlVi9ros0OBpN5y5PaGX2telOt6OgJx684M+R3cqpV5B
	 uFMProHhMrpa6ldfS0fKpNHjw/msafwjYx1fqMh2sKz3Ds0vwWw+K0bjWMjdXVeJiMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639395;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=YgZ1Z0+J2NJxQQXo8sdcTJowdQwPTGmm6nXRuE/C6vY=;
	b=eLsZMdENzfA0TPXeulgfwhewT98RFUyqHsoHwlpppq5UeyLWwU/c9PIopnNu9Wq0yIi/
	 /1ayv+tEi/NY6YcAO2q5QTadXaU6b5c9C23hD4Z6KTIcMXHfIKDl5IDplV9ZPl1e5KJQ0
	 vBJAsJsiXpereVthLStaPfse0TCF2fsIqny9A1L16QstBwWqtjQHC8oj9kV7Comc30ejE
	 txMddZVra1mBBeRM5V38UpX9uxRzX+wVEQrT2DH5LzEfbTjAHYbUuEBIcEiR+Y3g/jgOM
	 nOtksoNKl41HuvWmr5aky1wUcxQTfysZdS2vGZWsUKBwqgqfsdK2xmQQVypVaDmWpZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YmNRenyF;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ad2v1Lx5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF1B606A336
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF1B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YmNRenyF;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ad2v1Lx5
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70cpgb486684;
	Mon, 7 Dec 2026 10:29:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=YgZ1Z0+J2NJxQQXo8sdcTJowdQwPTGmm6nXRuE/C6vY=; b=
	YmNRenyFYAXb8ywvLhjIunpJqyHJT9jDkkweM+wejvhI1jigaF8I9YngWRRVwX7M
	x8sbnuSmOvP6Jkm7MHhtx4fDfD6CBKBSInhURw+DCUBGqYvA5PPpsn/stc8az0ft
	B0bcFtKQAtwaoyg2S+0MAH2tvP/73GjPw1Jbn0+/VaO2EiIX36fDAx8kgzICjIRZ
	lpl83yOy9UEJ1CZCvHKAJrR3wqInCTK58T2jprGVbvJFTlHhhxT1yHZUq8ZaDYOB
	7XXVbAwH8FTPl3yYlOoenYDKMKUlb85pYMoG/Au8O14B7QLuhih+pLxv/bjhjaab
	HJM2i/Tt/2c1x9PogrLPXg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a9h5t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:47 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOiR1108408;
	Mon, 7 Dec 2026 10:29:46 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdqc9utcw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:46 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LL0keBBBqRk6cKL6dRaXGks+tvRUGP4uxX3DOsGf4O/w/OPRvBBmUMk42987NQ/j0MOBM8G4egC9Ey5SP6/ivOh09Lba1sOr8tkBn0uYlFBYe/8629xI0nRZCd3kOsjRifIema6fm3O4zupfSPyGMyWToUS3S92t63Fcq3flAPCpmr2fo54fZz1OwLbczZ6pLoLkX1p+kYldDWWntkcfIy6yhF6ChkeFw48ZH3e+XIaLyQdFRGR/3BSUAkD7zBzKMo0MXJGXPdjfXLTixq6cIIteZwbMiLBjhVIVNc2BYko9ma6o8ft5UYMXEg7uGbGJq2gx9HxiVnrsbmZe3dUqnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YgZ1Z0+J2NJxQQXo8sdcTJowdQwPTGmm6nXRuE/C6vY=;
 b=IL//irSnkRs2hPnumkAkyRmZGzDWBgl+jTS5ZbuPPb+LgMztQQHR0BszvKjCRLKye30ogDWqV27hAq6t14T5SGmfdmeqQSvF1/IE6G8vTeIGPPNE81mq/1eS7onDb708t05k+q6S8+3EWwISGz2Nd0cQ+/1MIJy1VXQz/VwJTSlovivuhkRSGoMUGT9gPKYkAZXnCh/7jWeO475e+014hPjXgqTgzu5rbaNsHYtqwyWybW/85aY7mFGvJvLHN0xYtL6fQ2Xgr7CKE+JZ94rIaw231niBDfek4Dp+87EYGxSofMS8VbeJ+XGXigTZBT8YSUK1FsnDC3gSvA8jHb5wLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YgZ1Z0+J2NJxQQXo8sdcTJowdQwPTGmm6nXRuE/C6vY=;
 b=Ad2v1Lx5COnsL6VvJ4P4jvELV+w5PjJl35iq5NlZT74qk04m297AJtQMBTb1U4Wr06Sg7Y3PEd48B8DApiCXjdHnmVFR2N3u1FbMIbqbHouTgh4e0jHRWKaTfm4jpsjyQpaIpW/pbuguFfzGgTvc8KJwZp0oR5T8nzjyEMu1wfI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:42 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:42 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 07/12] ocfs2: reject invalid short external xattr values
Date: Mon,  7 Dec 2026 15:58:51 +0530
Message-ID: <53541d6a8ade0278a4f72cd14b3772636cedb497.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:297::10) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|IA1PR10MB5945:EE_
X-MS-Office365-Filtering-Correlation-Id: d233a878-f540-4d15-edcf-08df544d017a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	7ihfiNgmJOampHZbLC5EvfVk40oAmHw6l8vCwJ2UJBaJi6mglRiluO4HWZrQZ/e65tomT5YBMtP0jpK3AVZwlJrFGXkUJuvuw7oK5Ei8Y1fSvTS8LOazJOYmw+fbYJQTkH7kFyQTx+XmC6Mdvl5fdlgfTD3t/tGzNQmDfdf1Olz7j5gztHZjul32KPtiRrXGe3W0pwjWFwPnYZloOAcWknkCBqQai84qrSbL+idY0HlHu+cwcsT/GoPvhLC9Egq1Rdp5rTonoh4HWaxd5LVdP78tnm0X3BNjpfLwM66GaYXcJRkuFMvFsVyvkwncJ6WyUZIzkGISo+MXKX5kWZkez+0H/uLMCU2jnzUIfioweS33IYXcAJsEjF8b8COftbRuT97vwMss4LvXxx99ShWU0BWqKPNEH2ANs441E/y9YFCTJDivuzKzHb2VKVWYWXSJZ/6uZeM7v5QxEJr47glN2lPnx06RUQ7D2yMp97LoWxKy5b0cqGYrZJfOStG9E6cSxXi7mP/OWdd3FZzWnghOOg0iYA42s9ytrBMm9qy0e330rnDA92HyWnoBLdB+pwFBCwuDvl5qlrD2fSIgfL4aDoYJKUWrT4aVoziBCWJe/CTqr+WRv1s32vj+lqEqIJo+M1l6bkZjfQY1qPQbMDnjj4zOzAyi6W57RLMUkpQM/zg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?u1xUMGBHQf7bi9rAxdgzhU2FlWMvw2ZNbck8TAn+ORFUXhRNqeqQw8ots9eU?=
 =?us-ascii?Q?84N2mdGvmg4sv5zneCt9IoymsAtYQAfkJ5s9gtgUKlBCIMXjrmueODDoMplq?=
 =?us-ascii?Q?mBNRbUFoFlRAtemmJuqMgx64Z8WJuwCIL+flCD2Dy6qsAltDoH3hQXYS89Kg?=
 =?us-ascii?Q?nuC/Usq5zbccvjQ6DnCGmXUS8pbVqPtJq1F+2wRgCK63XR3OXg6OHaxBtV0+?=
 =?us-ascii?Q?40vo2u5OgpRBeHEgJdyGkgscebUiOfuEhKmd4t3FpXdhDY2keALv0jRvk3Qy?=
 =?us-ascii?Q?xUm8mn8mqSFg7zd3ZjzBr2OH/YNLpIdxe4KCX0lvDI/ZC+65gcpTp1K9eGmM?=
 =?us-ascii?Q?2ojYIvH/OJtmbTbrAfEh873B7bFarlA8tp17hSkFD5P8eYguh4kf+GSTPecY?=
 =?us-ascii?Q?NJNg2ygTUJqWoe6XbnFvA38wVbFLSHgFuvk53R+jKac7bss4D0V/BtIFz0Bo?=
 =?us-ascii?Q?8mewouWavT4trfVbtpnL3+2gp2y+J/zqDEt2ihtcskHOEVVTyQfpX5wJvNdr?=
 =?us-ascii?Q?c0SbvkbjZWRC8t2Z7VibLg0T6UFC8F7LSVR4Z+59gqfBr3w8J+JQkD88iZM1?=
 =?us-ascii?Q?USSduqDm0eDW4bhj7eoL8UUK5im3gVXZhPH64jrg0DO8p2q+0XLix5KRLRe0?=
 =?us-ascii?Q?XSCPnwDBACofB5GLWY3I5HxZTkeDkjfAvgHmOYeTudgcznN8T68dUYV6W+At?=
 =?us-ascii?Q?JZqASEUcOEMPvzMkxBq1de7+WkWY3PByjMuwzQglFHDjmVq/LKobN82NgCBF?=
 =?us-ascii?Q?Mn/Av8nKPEbWlYsjt9PkGkFb35DvzFcT36FVeKDnqk1KodK4lpmSSs2WQ+dN?=
 =?us-ascii?Q?2y/b7Yk2/fnL8RPCVFBZwvPBZJ5KMa4mimwCwCI5omhfY4LkwVShOEOuxWMO?=
 =?us-ascii?Q?t22C7tOJK14AAxVLzf/b+nYM7mKFzVO6fNBLZC/IHP9iIsG2x2pDECOoIbkb?=
 =?us-ascii?Q?ZVFEm5fDT5tcOXqKMDMxoQVv2yrOtVJpJLHaDWI3g6Z3rFCMAaKFC00xuB4R?=
 =?us-ascii?Q?E9StX1pOnJ4ac156GogW29zoMME56OqDQoRBKr7ERNKMhrdT8B0MnYpPiJ2O?=
 =?us-ascii?Q?lCy+liWxhgCxcggrxnfdGwTtd1wnIMWcL2FQgHnEzKxd6LwHNSpguTXPoxYd?=
 =?us-ascii?Q?Op+0pJid6IcEsj/zjnqYjWvG7TqbJnkMy1yszykhOtETG4oGGrI5iCw0RLP7?=
 =?us-ascii?Q?wl83hUJMkR6fQkgfPU7rcx7JpOWu1vfwj+8VTkFCyev8poBWS/+OJwrsG2H8?=
 =?us-ascii?Q?V1bMjMoBCdphjDPBew6Zbnu9lCvM5kvIl7Xl6vwxaCJll/E/0OAWpH5KNqvq?=
 =?us-ascii?Q?5I8oXcTQAxMpKilXDXpFDZapVkcPntD0Lh0xWyxNou+oMkOns6WSkUorKo01?=
 =?us-ascii?Q?JErFLUnkrho5PwgEMuw6ebDHexVBXxEKRfiqM1Pahyj3FA1F0d3sYYgJrVOz?=
 =?us-ascii?Q?iC7yIlv/uVUldvT7MmaM7zVkuseyGkChVRRlPfGykLq0EURnwArYCjZKFuQK?=
 =?us-ascii?Q?4VkDQC+S+drC/tpCmjbVw2aJ+Lne3p6CxZ1QZbuayCIpljrti4DaX0UxqbUn?=
 =?us-ascii?Q?0K36Rvuhlac1mp+XWzF7YBd7xAUFGp39QunI75GSGVsEkPj0eY/4DLbQ4HLu?=
 =?us-ascii?Q?yccAOAJeqVNWUpdKZK0mybVezu93VLteDHlEQlNk/SS25m94byzBiItWvKTc?=
 =?us-ascii?Q?y8TjrucnaRwWxx90q4qzl2xnsS63MqcLNfUA9uTKWi4dhDFtf0SJo8W2kBPs?=
 =?us-ascii?Q?HQ2/Bt2f2DmWg64DWQh8LsGZf/Vxdf/wbcfdinjKZ4EdOVlM/cXDIa0Vlsbt?=
X-MS-Exchange-AntiSpam-MessageData-1: MVvLWX8DbbUul3w2SKQ1WJN9I1soSlpV28g=
X-Exchange-RoutingPolicyChecked:
	lsp/DYi33DHH+8J49frT8JVtvUVvMkuSSqi0h2QGQWzp8O6accCKOJjjS2/icWPl/dgTaIc4OivvbjAXfYzmDkMv8odQWuayrH9uDqc9xE/bzP0njOkwf2A0jLlJLdvmi5uJHgrT70LaCTGudY6baz43E2I+RRMto46x7CUH/3V9yzUA67IDA7cY0Emq4ydfoyPLxSnAvDWDFEMqpVptK1Tl8R5/bvPgfMVQ3B7Au9MjzA4/OqZRxwQCrEDLRG+8nXuZvFWezaD1KXQbGJ67hAr/4oll3ipbUNMPghGpJC3M25sJ4mYJgan5e6jKKUPS4l7qyghenyjcLA2hIaT8eg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/a86GYybyz+12diIWFbvPkmPIOqSA21tceo8Hbzgb5lFIQePRipmHmQ5/lqiW68HgKWIolHpWZUsvPjBE8z8kVr4oS/KJ3xdE1FbNTYgWf1Bd5Cqg5ELOehgfMMUFrnAY+9bnC++fa/Jrm49NNjHlo3Wj5bBJkwaFkO6X7gJGmhrcFc7St0I3bMfVGWglw7jiP5nA4iXD3yfQK+3KaycWw0uqnGR0Ges7dvFMntXisjRaYedoghlOy7CySPw1PHELR9wnMpEYsdRs0vxdm0BeNPTIptMS8qPTBr4CIDfi4wFHZLLvdaFqsHpC63gcmwg3Um5t1BhrUu8N2UmPBTYlv9s7qBqmZBFr9PhRxjABziYN2HiTwBxniAztoCMxpZpN+59haklCxayiF8apsPtwfFWte2WRS7Cbh4g72oGNYVA6gbCspiJqzFHIs7t08pmu9gfHvEcVHAGVyN0chMMIYaUxwopEbsWrYdY3GQmIptUVTT1hMX6VzJIBevCB+a1tySQk/IE15qS71fTWDZ4nGHpu9Y00NJOpLI60h3HgtQumCaRbbskrMeVCxgdoktNqN4sTJINpLLdSFShzzaAeCkWCAwRT0kkPGkNhK1uLbw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d233a878-f540-4d15-edcf-08df544d017a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:42.4945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bYX3BP+3AjdtQYpjGXegjB9qZYWi3lKvhnsQzbWJjPwe4SZSiDmcbQeM7tpHSknyxV4rHP/ZLyDfbQNyfPWkVaWBS/7CQFOCfndhp10WohA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-GUID: n88xYkSjHi4MWJTo90iRGLqdzgsfVVKO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXx7RwsLTv5HJQ
 itCL502XFAtYsNHPU+ZSlrLCHBu7rMs5C/STFiE/lYdmy9JGpW/XcTQyeOq/ivWrtZDnT4I2skq
 pjbdjgHRdCj/yXlj/80z4xgW64jP8746wn+yk0lFy62xiWo9qm+NvimosPkLcKyI2NOOaHIbbfi
 eojiVr9xbQxXl8FHM0LW4Igwkz2CtM6mFKEtbQ0D5nqBZ1Nz4a4a2YPYLXbNCz6PL9XgmHXV8l+
 mMBoIIKsaZAbWJ/UP1Tz3Zq1CyvB4NiAKIeRY6VR6Q6t8H8awTaxucyEl5XvCoTpPBKeIK22AGs
 XTkNsGcEh06BjLKvxMQiBCqgpTULJwEV9Uo9EFGbykVbVi+xoTigi9sNqMkKDcGs5YhzI6YPnUL
 T9otK179KQWPuHBHuwPRA8+tzmZP/JU1EaAH4q04VDSpzsGc+ccN/C3rr3ciMCC0T35tVhXHnuz
 FAEM8RMg1vleyKOXLeQ==
X-Proofpoint-ORIG-GUID: n88xYkSjHi4MWJTo90iRGLqdzgsfVVKO
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b168a9b cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8 a=0zuaFdyB5ndFcpWiBXQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX2cQM8hq8yOMK
 jj8DDm9FJNRQBKKN1Djs+yotX0LQp1B5AW8anqmtJWrGi9iG6XfDdmIPz1+bf5AJv1YTu0ysaOg
 g2XoDzAgB50H3BYxBc/TRg1RuOmvTGP547JAKjZkY5vdMx5e33Tf

OCFS2 stores values up to OCFS2_XATTR_INLINE_SIZE locally. If a
short value is marked external, removal expects a value root, but
namevalue_size_xe() uses the value length to calculate its storage
size. The mismatch can hit BUG_ON() in ocfs2_xa_fill_value_buf().

Reject a nonzero external value at or below the inline size limit in
ocfs2_validate_xattr_entry(). A zero-length external value can be
journaled by ocfs2_xattr_bucket_value_truncate() during inode
deletion, after all its clusters have been removed. Allow that entry
and use its local flag to account for the root during compaction and
removal.

The value-root validator already checks that an empty external entry
has no clusters or live extent records before its storage is reused.

Fixes: 3fc12afa0cea ("ocfs2: Provide ocfs2_xa_fill_value_buf() for external value processing")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 999586166fb6..5eccad5ce0ce 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -242,7 +242,7 @@ static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 
 	BUG_ON((value_len > OCFS2_XATTR_INLINE_SIZE) &&
 	       ocfs2_xattr_is_local(xe));
-	return namevalue_size(xe->xe_name_len, value_len);
+	return OCFS2_XATTR_SIZE(xe->xe_name_len) + ocfs2_xattr_value_size(xe);
 }
 
 static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
@@ -262,6 +262,14 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 				   (unsigned long long)blkno,
 				   (unsigned long long)value_len);
 
+	/* Inode deletion can leave a truncated external value in a bucket. */
+	if (!ocfs2_xattr_is_local(xe) && value_len &&
+	    value_len <= OCFS2_XATTR_INLINE_SIZE)
+		return ocfs2_error(sb,
+				   "Invalid external xattr in block %llu: value size %llu\n",
+				   (unsigned long long)blkno,
+				   (unsigned long long)value_len);
+
 	return 0;
 }
 
@@ -1998,8 +2006,6 @@ static void ocfs2_xa_fill_value_buf(struct ocfs2_xa_loc *loc,
 
 	/* Value bufs are for value trees */
 	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
-	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
-	       (name_size + OCFS2_XATTR_ROOT_SIZE));
 
 	loc->xl_ops->xlo_fill_value_buf(loc, vb);
 	vb->vb_xv =
-- 
2.53.0

