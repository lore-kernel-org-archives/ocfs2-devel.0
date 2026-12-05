Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465737;
	b=l96KuQU/DxAemEYuv41A4Zmr8rGBIOhci2pozlkJgli8L/j4K6cWwUrGgejQqgqWCdhq
	 x4N+AYJ0tHjO/HF3aA05l93HRCg6JynqCvJ/pUXfxzGIyYj1jI5bHFj3BVdP/q/YdzA+H
	 DhbWhKU0ycunuSlyaC/4iS5N/VB6dCvDjmWAbDcHzHbqGnCUMH5yydysowHUkcRh+YMk0
	 xSxp3rhjNCSeNyfW7aOnZJTIff79WsIpRlFL0J5GqvrV3ZkMYZvtDz4571Z7fzoh57T4o
	 qcOhr4iNji+qrkar62sKahgseiWeumo/NaSfS7nH0fenYDayuqRGcph3uivgMXtzkdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465737;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=y+IkHI2FcuzhgmN4rMQU+0kSsonPOg+F7pyo3Hr8VAc=;
	b=PZo+tpeJ7FbBx0TLKy0MLGd1FZwYpJguzL5m7kUU5Q8zQEFFxiuR9tMlYB5iwHuO5fNM
	 1gBa0Mb2VlRwlC2MlKTbTlpVGYvxqjcef3jsqzYVFU1wMRIgpsUoNSlDaZH5lxnbXhDpk
	 zsOQqM/IWVNl7fPCNHJ0JTARgqR8Ex/e57B4jbbCTi87BXKwHLVoXDtC25xG+J1qf5IuL
	 FuPUuuuBE2rAMk2z6Cnkzra3ZUePN20XyFHyp5fpj7LlznESsnu9JOXIZVZXv3zVdVu0D
	 Qu6NzW36X18JkDzVu5w3j0XtzklvFVVDnzMLpi+z4Ny/bPbG8bQ71YzPl4U/39F57Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TxExy7VO;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Z0Y5I9JP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38858606A33C
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38858606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TxExy7VO;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Z0Y5I9JP
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5AF2vL081319;
	Sat, 5 Dec 2026 10:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=y+IkHI2FcuzhgmN4rMQU+0kSsonPOg+F7pyo3Hr8VAc=; b=
	TxExy7VOsCQ6VuQSL2uMD53WLcQ5G0MUsU6bxptPSYy4bYljibtzai/q1akijZPB
	fV/aksaimFizeIWHdR/3KO8h0g12XNZbNAXjsisnIuhfsDkRti5J9gttzgD3bWvF
	c5IrvHknkbP8dr+dLXyHEFS5g66jTMtnqtc66ITx9yv2/1z1dUEV9vfd3nwmciKt
	H53xFM2RZ27uCf6vEvw2EljprfQvCKnKxUgTZO8WyTbjtZMu0imVuBpNj8OfRDk7
	eJwYKI+PZSZo/NDa0rK82NC+2MtPXhBEJX00SX8hB3hZHXT7eu3jI8uO9SALqLU0
	bwLMw3SrPxPLFPJytQZr3Q==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcb5r04mf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:15:26 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59h4sQ006453;
	Sat, 5 Dec 2026 10:15:25 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013039.outbound.protection.outlook.com [40.93.201.39])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jcg7p0gn1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:15:25 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uTNMiamPUHbykRAmRPpdabKUw+fffsct4FGhyDWDBp7E9zfWrvpdmX/581u/6hGTYvRr4WmUaVmTtcPQEtzvJkZT8M2yUpKZ2xqSj991rsQWlZF+Tja1EF09xWv5flBx9vNWpxN15wDqP5kBuuhfW+AVF0FDUl1tiO/9UVjaNEig6R1YqSINGVr7rbggsO+qe1oHVtyA+NZLcSU51BhDv4CW18PnkvcCyHtpp43fWtIJNuvr/b8WpmpoPmcPYSbG5xg1q1reK2Vxo6RbXBbf7hwXieMZTX4PBUFy0kV8r0dKrHb84r4P5cMrrwcUeaM8u8Rm/lRZkLr5Y93YdXH2mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y+IkHI2FcuzhgmN4rMQU+0kSsonPOg+F7pyo3Hr8VAc=;
 b=dkmf21xAt4nEcr6hfTvH+G4lZQSJYUkoWCXwSCZZrZjzGMiVn9Q0L7AtSjPceV2M60ArKz6i3YtXJn7RsuWTCIdoKzgtw3VGv2Z+r+bpGcu0CvOmUl67TJ+AXJpPyOWe9aZAv9MCdGGLQlz+aPysn9LDsfbqqpCXMMPjf5FcCujHDN67t+cLeD81SijLc5Cv6aTdVwHr1G9RA7QhQIV3KOtjXNMwzEGBITKULanc3Kj2U/OoNHSrvODzt9/1Y/EHcWa7u8oEOeGBv9KoUzuznAUwyWCDaWAcU3p5xhdFySe26F3NWFdFdosGNNd/aZJ/V+Yx/LISwBvjcbITPv9aQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y+IkHI2FcuzhgmN4rMQU+0kSsonPOg+F7pyo3Hr8VAc=;
 b=Z0Y5I9JPZ3JWQLgLERu9jMFw4hbcG5ZFGgvKSciF+Dc56Ez0OSZzfP4pCVbq0K63ZPzoynGYGn18hrd8XM+vYDbnUIxZv7LmnjFSPAnRygSEGvrzwzkOead91k0+DNr5cpn8+/Df2WgG2CA7jkWOaJlJi4L3Yv9/7Ej3lUBKQiQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:15:23 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:15:23 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 9/9] ocfs2: use the bucket accessor when restoring xattr search
Date: Sat,  5 Dec 2026 15:44:25 +0530
Message-ID: <f032a1963a792e9b1e5d0cf49448ff1f7e0f3e52.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4PR01CA0119.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:275::14) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b6afbc6c-fac2-4738-e01c-08df52b8acb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	R3J/D7WVHRRFKCEc6pFMleWeCSTvZi4naFHpWQ1Bf25JQH8taBhQ5RYcRCIAA+FdNvctK0GHxxeB7KpOU1kgkWtl1EBtZFIKyGmd/8uLelNAExKoTn0udffCeGTvHfVT/CVpvdLQ8RUbs68uyiZOPTWUTr/EwfB0BaGM2lActMuOkk+1lPPpc9ldAiz/Kzs8UAC0rAu5js5lyktNDIWXCnIbQEIIREQrmeMnnMqejSuDiONERtWa6x4QktW5fwj2qyZMHzrspT6aJt3ByZAdFwmYTNs1trZK8HJEm2g0c89m12Rxu9O1cJOGEZLIjSksGX4nNESIm/3i35jcj2YILeQWhRuNAabqWeP3M6WJJ5fjFb1M6oTGeZY+BKVDJJNT2S4/y56jB5m2ttxsoHggVVJWYyea6aZmCV2p3OwesPCCqAWMQlmACuCjaqHzr2oOdlAdx5Df9Fs04f8P3zu6TH4rSoXUb0ZTgOyTJD0hREPJAFvo5PnchmT8dqf7ODHrfUbuu7RA+hG18NRCYKNkOyuWDW/IumkTg9rFAVEEUvF4aHvrHxtD9OEojna60fKpgRL5HFjdSKCbnnzVNYuhu0QVOimSvopByv0ke+VeVDMtJOE3sbjI1eVVZnhVLlZLum8HnuXNXrcleap6tG6j6wz/daUrzrppZ2wbcFxIsbs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KJLByFQMoL4ydMHL5Tk4nKaKsh5P9WUqlhsaM4oKjl4s1RtVq9/ljaTzw3+W?=
 =?us-ascii?Q?5Rmgik2Bmcg0F9kO24FykL9egUEiF3HotqSIzXhnQVPm9vUH1HphW9U9IzMB?=
 =?us-ascii?Q?lCvEWoPtLyXlKXDeXAniRyszDnIfzuvAo1u2vdU4hRjK1rIjH53NQSLNgXGh?=
 =?us-ascii?Q?tU75CQFtzUTYoDvD4hIB2/JV2ZFv110x7jnJTY7AfNEOYU6T5jfm9DECdE0V?=
 =?us-ascii?Q?IV8gm1mYIwnjGfEJ3fJlc+bzAsfv63sLMO4rnzTnxDAWxTJSLPUDn45dqM6l?=
 =?us-ascii?Q?+/OYmZHVpiGCQEzqUB4UR2hpxaT6Ze5KXSQ7SRD7seHbKrJrPpF0wjcTQk4v?=
 =?us-ascii?Q?8dnC1Ty4GWtUB6f4bN7STDrZ10otLsAuH362zHumA1iip71D0TO9QGyO6oOH?=
 =?us-ascii?Q?gqxgYiZrmsYMgyBir4miVeEUqkvW3CGhIRIZtRgy9YQmm3V8uFRECVTM/b6z?=
 =?us-ascii?Q?eZzhGHxJSffVZ+zjOhyt28Zz0kUxLhWJVxIA/wk6Qtf1xKlGIEdh3xTZLChK?=
 =?us-ascii?Q?cDWbVNNRUPuGDjTeQQTJeXIA0lS9z2QLSoHTRryZulzIMFEMH/UyhtKTo3un?=
 =?us-ascii?Q?keujTjC3IPROLPnAQCGUU/iHIc94gfGkDmbt904VHf/gfsHrA1G33BOWm/mW?=
 =?us-ascii?Q?nGgEB5A0xoncSKVYy9n5k6czGsBOcd4VhoYrmNn5FgjgH5ebaUipWjgVPUro?=
 =?us-ascii?Q?IDA8awOOMJWInd2WFJrmwYsEdztZxuKJrALAGF7Ho342qfR0NVSc8YSOB/8F?=
 =?us-ascii?Q?TtUdWBm8IDG5nP9rIsWzMf333TrIIWNrnVILqmXeAORyPIrTvFn2jmfsDTUU?=
 =?us-ascii?Q?cAXlobmXf5qxMApKjqFJKZA2fhKlQR35tk5RGsmhrkYnsYdAIF8vpi4o06aP?=
 =?us-ascii?Q?59dO7bLrzPbYivpENf4Ei0Lv8wQT18whXfu7YMlPVwidqDCxd/nZpN0vmRmw?=
 =?us-ascii?Q?IrDd9lDUuIH9HigRCJ6L8nIgKfVAwZVaL/45nzvbB+8foMvubx3XN81GlmP8?=
 =?us-ascii?Q?/CniaHROQTiZVineg+VsVgdBpdFsdy+oHQKmqkk6pzo4lbsgdllXohfes9W8?=
 =?us-ascii?Q?8qEAHG+U05xJjxonmVs8NrFn0cC6mbqLIayMqAWs7YwdhEV/Y+Q6kSgnw38w?=
 =?us-ascii?Q?sA187p0GjCL5TOxDTWd5U8726TmHjb3XEuEKsEcox3u3+5XL5J0U7SyxNPVF?=
 =?us-ascii?Q?7E5w/JpBdJ+N6gO0T9q1uEq1fWl3FGv46HizNltu5cSykIv0gy5J7SwxklwY?=
 =?us-ascii?Q?m3QgvQ1kvOy0GoKmQ7hciXvJXFsr0GfAS0sqI8yqDsR0J39KLj0EL+CwpSkJ?=
 =?us-ascii?Q?O/iFgEWA9gcUusMBQ59kqBqnt6tOOg6dOoVokESTy7fgELgl4o29g9Ko+xQi?=
 =?us-ascii?Q?X6TWcPJqmc9ECyD/1zj8IL6mfw4DgsnAA6Hnu0oEStiyI2Dt3IyMEX7AmOe/?=
 =?us-ascii?Q?7hAueVubeFAGJPV9qw9krUCzhaHxDPSF4obn8YAucFqPtqKrj22EGQDPdAhT?=
 =?us-ascii?Q?JNfNCwpXAWpr1dHaa0Wyluz9ar9CBm3Qbs8jbPDpgxRfih3m/8mW5uCx+kuG?=
 =?us-ascii?Q?iByGKLjRg0RBkkE1vdhuEopwFl8DPQu+hESMv2Nu9zswa+W9bEk7H3SnIx72?=
 =?us-ascii?Q?5DnYnaCq+qZgagxECNVeH7Kyc3Dhk3TbAXJLCR7xlMaGImhDRK2epCNEEFpa?=
 =?us-ascii?Q?7bdx3nK9idxsdS4aUJLo1Ca242nxlJfE749+C4krFlzmZmVaYogg7x3rscSK?=
 =?us-ascii?Q?FOAeOPsdekeYmxLyaU4y6XC3P6kVLcAhcyDnp67bqS3TE6aO6hAP3XTSUuT0?=
X-MS-Exchange-AntiSpam-MessageData-1: 2qzo9QfZqaTY4bDD4sGy/lsNs0ml6vJVU4M=
X-Exchange-RoutingPolicyChecked:
	dwF9smrdf0zYqz7oG93RAfUumnA610re91rWBMYpljk62NrswB3/5Q3Ao7pof1upTpEpf7ZTC02BoclF2u5R3jRdPrCi0mTPoe/QkF74UWqdjOZIicRYllngaihC9rCCX27VnjnR1bUde4v2hmFSCVfVJbKJI/mT3oDiriE/GPtyNjWpjsbwX2V5HC6VlwSXSz4DcCzMIzOhoARxVdUmpaX3fSY5YOz6K2FrlsftOJ1pSBvR7AlUQRCBH4/8aQDBkTybiU3aWwcB/EmUyvC03+NyWmu+RU7S8KqYTJpSvkuh+GieuxUQeW6XX3Tu+vId5ES0Rp5iYPfKpZFEuGwDaA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	5w1WiBbNCNziIUcYFZLhNpwE0uc2IssRQPBbOY9hU4v4+slcnx2td0t334/XdOIUL2GxOl7+GvakyAAB20FaEDp/dgqmLfZTpXpvOL+bfCn5t5JE0CgsCTS/HtpSHu6u1+2Wz8SHKAFDHm9SbdN5ClgDY0n1COGCRKvIN4qwHOzvcKKdViFbeEFzd1XBTb08x99QH8T3FPoTn3T5O5nOOizPSWJ09xKPoUXOAz45gAguGCtiH9vRFLIga/Ew7BdFk4oveCsqWUR0DzdclfEOoB93pJgGDcIGB0GaViGlzrp09kUoKrjnSQ1/sjQrSF15IBPdOdpM3MQm1h9hWAnbHQbRPw48XK08K+fFk97YhUo0FAGfXLWNjU1og8WVCfB+Vt+lCGS6ELxv3ekJ2/Cb+79dhuckV+bYLsuS48V54Q1437R3LtEcinAdX9bfQ56fPfxndzKQ5nIbebFMlRLToOhmRmQptyacv1fUNVJV/B/6WL9I7xzhBgqz246YariOPPldU2QgqLI4xs2ck44rByV8Wv6t5b3HeqP+AhOHPTPnGyyRVfbgzeekcatMKbAiuOLRECV6Lvp0QB2DRC8n0s5tqWOSRNYLpoUIIYy+3Go=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6afbc6c-fac2-4738-e01c-08df52b8acb0
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:15:23.5788
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XBjay4/gQzuqMYPwLKG1F7xLiBP0RtUwTRkZeGLf+GUvvCFPtiVBfEc4xfvyw2hDqMfZAm9ZWPHIlAAddJqsNyANKBiwL4sicCdua7sgkKo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0 mlxscore=0
 adultscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfXzcdZcGDp0+zm
 tghR24+FgN2l93CiGx09c/y8EvibDxcX9FDLO/fy76HvDo35iDagM78Ku+MO5YEuFt+RR0cSf8R
 1cGW7GHyNO2xw4VlY1+uqk7wD+udl4c21+uQ1RIR7PqiQfcDulp4mDA+3BQ8NTum9Cux4c+bMR0
 7MKsYS9++2bV6AW2d9LZuZgGYOLuRCxMQkyjEmDTBht94tfPbXtq9r35Uu6XM/Eav0Zm9QO9qsn
 glTqaKoHVY/r24sUyAdtQn31nCll6zkNy5wn7wd/38Cw9vZmvkai7O8Kc5nCf6UuRhNigvbd3Px
 ttE2mcBHcOvRwc5sWBspO2NiEyMLtWovCQl+fZlf6Dv7VGvrvnoU4DwsuB6UddeualwWncEi1JP
 hBzTwxlmUHDp4JQVlGgB7beqp4ELM1WePGgTKp7PwR3ttdlfcThcCk9GtfskJfnDMWJ+3J932dR
 3ZgWZWJnOoqJPALFqug==
X-Proofpoint-GUID: lo0ryuJpTsGNq2cvAc76a2McXjRjEYDz
X-Authority-Analysis: v=2.4 cv=e4WT2qp/ c=1 sm=1 tr=0 ts=6b13e43e b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8 a=hFZ8nodPW6Hbl2LkvtAA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-ORIG-GUID: lo0ryuJpTsGNq2cvAc76a2McXjRjEYDz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfXy5PTwyobwTUx
 BqTIsxda/zWyghW4xfdDUW5M182yhgZx4d2ghUq1Bm2fZg/xwn7awFTRiBuB7X67IwGz0kn7vMN
 SOcQ5VIkeUWCDHZhHyZFwlN39Qs+kmktpyxGEm0d2rIG6C4sCKfy

ocfs2_xattr_update_xattr_search() compares candidate names using a
bucket-relative offset from the first buffer. Cluster alignment keeps
the whole bucket in one page, so valid names are already reached
correctly.

ocfs2_validate_xattr_bucket() already documents that the entry array
is contiguous across the bucket's buffer heads and that cluster
alignment keeps the whole bucket in one page. It rejects an unaligned
bucket block number before accessing the entry array. Here,
ocfs2_xattr_create_index_block() places the bucket at the start of a
newly allocated cluster. The conversion adjusts each xe_name_offset
to be relative to the whole bucket.

Let's resolve the offset with ocfs2_xattr_bucket_get_name_value() and
select the corresponding buffer, matching the other lookup paths, so
that we avoid inlined cross-buffer pointer arithmetic past xs->end
(which can also trick less intelligent AI models into a false OOB).

When both names are empty and the namespaces match, skip the buffer
lookup. The old memcmp() read zero bytes even when an empty pair
pointed just past the last buffer.

Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index d45cea78c7e0..254cfc291892 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4856,16 +4856,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
 	count = le16_to_cpu(xs->header->xh_count);
 	for (i = 0; i < count; i++) {
 		struct ocfs2_xattr_entry *xe = &xs->header->xh_entries[i];
+		int block_off, name_off;
 
 		if (ocfs2_xattr_get_type(xe) != xi->xi_name_index)
 			continue;
+
 		if (xe->xe_name_len != xi->xi_name_len)
 			continue;
-		if (!memcmp(xs->base + le16_to_cpu(xe->xe_name_offset),
-			    xi->xi_name, xi->xi_name_len)) {
-			xs->here = xe;
-			return;
+
+		/* Empty names already match; no buffer access is needed. */
+		if (xi->xi_name_len) {
+			const char *name;
+
+			if (ocfs2_xattr_bucket_get_name_value(inode->i_sb,
+							      xs->header, i,
+							      &block_off,
+							      &name_off))
+				continue;
+
+			name = bucket_block(xs->bucket, block_off) + name_off;
+
+			if (memcmp(name, xi->xi_name, xi->xi_name_len))
+				continue;
 		}
+
+		xs->here = xe;
+		return;
 	}
 
 	/*
-- 
2.53.0

