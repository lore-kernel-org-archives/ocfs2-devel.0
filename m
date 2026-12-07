Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630556;
	b=PtObFEkkM+JylDWXLyCYbBEx2an7GowIRTQJff/DdzUl+kvxfPPLR+3EBk558cej9nYT
	 Ofg7qe+4MdWZu9FqzsYjNL1z9HoKQbnyv68WOz2nDfiqHL3UQduNjk7tVO3bg9/SoMEGW
	 Ah6CO+5aw/15bFjWK1ZghIcU0RDRdo7OqKRmut+XjjVDlqg24CjWz321nKmLRSMIczISD
	 xvpJ8mTdGMFY/weQKAIHBd1syZb7WhQIA69oHLaFMqFV7a9f2z3e71DfXFTh6dQL9NBz4
	 9WHAHgbAsdVGyi9cN+jqPxwo977t7/uUDT+z0ZUUUfIrjLUesCdZtoCetnX2ITnHDng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630556;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=QNoKcooTOU69F65INOS4uTfJQ/Ov+Sx4+ZfMRN96quQ=;
	b=wbIiOkhfJEqMAA1WUeAdBSh7qxcITn6as8p4OW7za6IpOt4dbmnqC1YNoMYQmshololD
	 WVIiiVZH1c6010g9QiY9ppe4Zxh3BJ1uLGdXwRpM55SNki146et8EXpNjeNt0rHtDhZ1s
	 KjURbCTDUDFFFSgiRMj1TGd1nmDlCcamK4+kCoLZ4MdW9f1syrXh11/CnsWIWreb8hTUs
	 WIQBXOvO+8M7tRFUH7yCAssh2UVuWfkZnEd7UvnEPD9iPKgroAegnptLGxKyUJtI1MJkl
	 R9shdXh9EAoqW7e56NlSOBVoSykQrqFaKKfnKcNA8lBX7dNbVVz1MC59bB6ltp+92NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=UR5GpCoL;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CID7IkfO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D935606A33B;
	Mon,  7 Dec 2026 08:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D935606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=UR5GpCoL;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CID7IkfO
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73pUku1071086;
	Mon, 7 Dec 2026 08:02:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=QNoKcooTOU69F65INOS4uTfJQ/Ov+Sx4+ZfMRN96quQ=; b=
	UR5GpCoLYGf1XgJ2h69w4hIZ4NqylU3mk04mEbce7CHkuw01wd6ouADN4JGqDQNq
	6MiLQp7b1Y559GMfgiBBD25t36MWDv6+azniBfBBk7oBr04/dPPT2fmh8CV2OlKJ
	zGJwupu3i8ukKFfIhNFQevFYt3Xej1XtAIHX71mxAf2TKLchV00TOo+Ky/a0UfCz
	aWS+YhDcZ8k5RHzKMK9aq2OOnDOWYuC7ra94HybReoPKPrATnK4b2SPvW3oeijrb
	c8jALl3EYk7zrg0SwjVsRobw94P7UlS4qwv0I6ki2H/svPthESx/+5MPoxqS2iji
	YFxGp1XZCY7KZbQhNicrWQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanahb70-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:27 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77HXpX291216;
	Mon, 7 Dec 2026 08:02:27 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdr9jbvg7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:27 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WMFpOpTzK6wPcIc85UIKPKYFOCC3CyEyx/MyNx9CaOR/IjIXim44P2/r1h18NHalGZ86XCz162KBIX40MOhsn8SOQLo/N7/zd8AEtOD3VEhoTjofqCnbyhs3IRPlWQjqrbvgOHCACl0fFu8ESBIOtmVM+tRgIBreHPwlh3QmSEkl/1dYOCjFDq98egpWEgCvh4JWe9pc1ErI080bkFcojXPl+wT+Yiq/KvpaAgcSyAUkBHiRIqDmy7McGuvy7GnFQkyAOsm6qDvYTv1JYBH/wJLslqxIHITCIETuL6T5x6BU5txgAF9zfD11xDO4wNUm3SFDsrGWpmlEqSX/yKdAeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QNoKcooTOU69F65INOS4uTfJQ/Ov+Sx4+ZfMRN96quQ=;
 b=xAspzJ3OsGVzcUruSyFlg0J/KoWhC+jQ3+Dszbvaqzf0lbv7q7Y3Ave5ndFxnNBb3ojARaWMvXMGYOJzJJrJdZcx80acUj7gs4FXX+/+bjGhcL+BrkuN7pPBKPJ+2ST/5X901jTZ9zemA2tlV+sd56BqkZbHcl/47YUOXHbOcfWHygySGFgrG6481XRbaM4/Obw6NVeDOE5ToNRp79sr2VclQ5itVVDCErCoyZH4OxGW8bgwUe0QHLeMliLfL+Ls9m5dhHOs+QnINDVB6y8rXqdgEUEldCMM19tS4Ru1AETSmMV3ptBGCLnoCbXZnqsJiYHPHaVIWVG17uS/XveQpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QNoKcooTOU69F65INOS4uTfJQ/Ov+Sx4+ZfMRN96quQ=;
 b=CID7IkfOOQJY3lVUw2MQnE3jRwNypakZQIOH75J4N/Kdy7WtXhn4CMSZBsibssv7rGFIA93haTNX6pmU4EquqhvjTB4N2AaT5j7+V6dYda6AT71E3GFegZVOyRcnGcPEIY49Q1lJCaKJg5dyzpcUXP3/KrGL0eoHSkl3q6jGMMQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:02:23 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:02:23 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 10/12] ocfs2: copy all xattr names and values when converting a block
Date: Mon,  7 Dec 2026 13:31:21 +0530
Message-ID: <ad3799a93515f4dd7ac701434687463ca5dffa3c.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4PR01CA0113.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:266::10) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CC6PR10MB411082:EE_
X-MS-Office365-Filtering-Correlation-Id: efcfe83a-7c35-49e5-b2cc-08df54386c90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	KTKbpzQRfM2o5fkGEHVj2Ij8qtHDtO0Wla/t2KXgiwL2ZlBRylTqVPrBE8HNKE1/y37BNIm3OkQB/bqEJSfBmEmAJN6Lu1+0as/hT9PO60NIKPVvr5+bYsm6MsQIQVO2igfKmwoe/1wBvPW0ODRZAvGOaHTxbR6GyFbZBI2jy377kGTJVmbVRbqoCrry0m3nhDgRwbe1GwteQc2oGx6EV3GaoBW55RCDY6cPw5dHtPUYh+FRAEh0UusOU1/Cv/zwTh46/1KE2HcOIh4/5/lquALMI2Qm5+awbRPI1l2YQjbXSMNqMqNF9Nx71CG9XJkNLFkqr72JQzn2M5v7Ad1RF85leyo1nZNnCvXM6KLCzsBZN51bteISJX/9F8M732VIomRBzVGV4LIJeFLv8kmwqxLccgVomqqZTvsN9qpGByb5Z/WJ+ckhVXzWRXsvpR1LDI8sIQaMIJqY065E4QXBRLVc97r+4RacaO3jtrCf9KTPfNBwoTK/yjo+7sd+T6PW0zYJmb1M8lHGFgfgF0TaQ9JnUfrv0Mp+loosLQO5g6/6KZY8Uv+tvF7wFrBUlhoo2A2i9Kkegy3sMfWe9IjattbmzHPstm5BAiczoW+hHGPI4oMWdoJ9Ur8hZi3gC0GAspJSQ5PoLaET8cMMIqkckEQPpn59/o0cVRoAWZ+k0oI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IA4/lCBjWgfJXpNbtLN1FP+DchWKQzUULdIwK4xkcr1N9gnaPmOvHuNCR2Kx?=
 =?us-ascii?Q?BhtbmfINQOu5UQYKcxdiAniUy81370RVngjDrOYQ6LL3CxR1qUqMHpk3VFFg?=
 =?us-ascii?Q?1cTiezfNdiUJgu0TCGNjng+yNrzZ2jsbZec6REdjnMFTMkbG2qOZAeVmRfQf?=
 =?us-ascii?Q?C1hMomMW6KUL9VruLFykCgF8bs+lT3wXTDwa9nB3I3fQyKC/nrNUIxCr+muG?=
 =?us-ascii?Q?4bnN+U1H1zDyydqwvOsZdrReCjLnhD21CqMG8D57InvZ5fEHJe6zqbgSEPhf?=
 =?us-ascii?Q?Cy4q4piyvUjvuX7KHm+AvpPDn4Jrvf2MP5iFfj/uNUt+8sOoO/KABHt0XrA+?=
 =?us-ascii?Q?0nw9LKlsKjfXH2Q2tNbpWhTUQj2KuSvNjYrOLC0lKIndMZ+MkaPF4uvQv3A0?=
 =?us-ascii?Q?5gTZxG+uv9EFSX3EbJUK41PvJa8KdqpLfPnTrdsWy7ldGOi3xihgWTWhsKg5?=
 =?us-ascii?Q?/0taNt4KNd9H54Tkx0SdkpbuOrIyPL7toyOd/MasV/L0uNMCpZxAFPS/lSwH?=
 =?us-ascii?Q?bUlWkM2ipU5LFwXc7Vt4LltJEqCVFvvXYjrcJcyPsYM7w+0P1zcNu7CLnkCi?=
 =?us-ascii?Q?mpT422HpgIDAn61frhxGJMC2ux5wKkdyNRL7uHOe4EqEAxiXIJjzfeGCTIUg?=
 =?us-ascii?Q?MFXz5xzwvNTXMBXpgjRpB7nRKKWO13jF1RbrjhlCsK0f+hhFMRLob9pBfm0B?=
 =?us-ascii?Q?9qA9J3P5NVnKHcJilrf9pvYh2ymC3X/LIWQ4G4QaiAEE0GuOyDj6WkWRj2vv?=
 =?us-ascii?Q?gWF+FRaMR921f3WCp0h+q2CwZc9sQKwkdcN8Ywr7k+AFtlMNSrpzzfd5UnRt?=
 =?us-ascii?Q?S4Rt292SfedPEMMwLgJAbkz2GLtVYBu0KEB2ZTevcjkNfeqzF14XXuAmIGyG?=
 =?us-ascii?Q?JDVdLu9NAiSBSiFXRgaAJ1bzkf3Rau7f+XlGu4dgmo8l4EyMNrSItUawT5df?=
 =?us-ascii?Q?c0Q4TDzAa/QkUnI58swLX/TmS+cIuFoXunmFPv29vBETSPzqqRoR6mCDinLV?=
 =?us-ascii?Q?FLxcKWSnDCovzxC4OWMUBzGPgB/ollrrd3sDPPeeHyD02ErpSxJUxKoBz0YX?=
 =?us-ascii?Q?WwVCCU/h5e1SCRvdbdNdkq603VnCSQwnjMvwdbr2jDfVCRGwMF6/e9469Jxq?=
 =?us-ascii?Q?GZzveSdPIvrsY1j2IkmxqE0/fHKNFOfhFZtKxHgttW5AsWpPI+eErjcnoLYy?=
 =?us-ascii?Q?Gr9bkd9bumEA1fbYdKppFs3ivtFBlsKtAeyuKCvKmKUSMYdkWSFsW0E4x/5D?=
 =?us-ascii?Q?N93NReKuhweWAcU26kXzUhwAbqM4F3KlToa2vuJKU8MHkxyqqdxM6C+xNyB2?=
 =?us-ascii?Q?VdDrldR8HVr77p7LWCrMnsW/37z/PGOd+1tQ6piMp6tvTiSeRDiYG9mIbKlw?=
 =?us-ascii?Q?CxLCU1PvGUpMBmIGZicU6ntXAnCdh9pZZo2vlUyINl19T2tf/CeB6zRxP+Tr?=
 =?us-ascii?Q?51USYPmv3qIumHOmp9deQRhAhEP/IJq89HUCIwCB8LqgQbeDoeRD+YORWeQF?=
 =?us-ascii?Q?pfZhqX0AxX9NOfpCiOZrQnvuqpdw/kIttruINOO/FYUqhNKcWAqeCEm5zDOP?=
 =?us-ascii?Q?kj733CSh8SV2tBDzDCAfTmp76Kkr+yGTphqFL+pu7bEK8Q8i6CRid8Cw+ci0?=
 =?us-ascii?Q?7QCpkPUdjK/FS/UspUPG4ZSScgYm1bo4rX1O7ZLOTgzsfTRmQP/wrk1uv8do?=
 =?us-ascii?Q?vLwgFfq2FE1xXJFWI3EiqH2rGC0HOtUKUwkAPywsGqLGYcQblPXn2RUncJHf?=
 =?us-ascii?Q?MNMSG+Zojbpg3QwCq5FOCat2dZV12N/IVAe/p0Nvmo/uSzgNHwfetXZwQUVF?=
X-MS-Exchange-AntiSpam-MessageData-1: hw6fCgL1eDsxyvYPv7N6CQE6TfHOb1czyco=
X-Exchange-RoutingPolicyChecked:
	KqnY/C9wr3p6TdiWR070GawzM+/iKVAaZ50FxAdxkmZPESOTJ4VM21lvO4ItAGcApMhDo3MWb1Y9e5cl1j3CqlPv9Lc1dtLoUap92w8FLDZpiaklZw3WgVy/1nydZbkAHGbGFFoRM5vMpybjxwokMEZQiYxR2a7sMyDcXoLrXzaNfDel9nHAkpW4ghV2BylJpLhbJWNmh7+5/tV3TWPOhXA8UQt7DVL7zKfZ/8h3ZdTiFbqIaOMaYddMGqMsbP1WOOrn4RBO8F5M3YfPONXmJulXKmC647ylbijJW8xdhS4LoSH5Tyb8lceBhQMi0K9hm1a4H+4Lshlg2ZA4WqyRmg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ZSRTxXzg/3/d2hrJN8m0Tr32ZweAzZjt0ZndsbcZekA7Pk3ixoYp+RcAv++wu8npzQKAFtvIBcb7IWl/TD5eBPdO9xgnsMFbINfVoaQFTzdND0ew2+f4pWCLqVG+LMJ3hx+X41bhAfQGQlNQoiDl2/FyoaS4+ipKNXQRdXJiIuwzeVUGrc4ZEJeSgHh5nDt/97km9B6eTVxaXysRxzr9G6WOArNVRWrxROHvbM6Nf+r375mL6exneumaOX53n+B6r8pXEUUAbTlpAiiLzyxs5dh/bVTeGr/8dYnrAFMK0rztcfxE3BvDBhq87sY6QUnv999LefwufmGVyVZqoIT4F3HjZJIATyrZujRWnobKKURnd2Kp7C5wC+/1HbrX4joHkU4aUTkoxDrq4PtjYiVhnbUkhOclDDEn6KmlslIl2TGZYeofFn4wkorcVAzHlFs1VKGtkMQPGMGVSiMEr3b89QcJCKLTZR6nqm6U/fixOXaDi3MunNrsjYfFP1L3KdnuwcWiY18TmjozI6tIqJ9tqXUjPtJtq/TNpvrSbya/iX1ukdJAZq+I838hF/ydZQu56yxerjHczIafUqIku+pyalCLPVnlK44QRAjUoX/EF0o=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efcfe83a-7c35-49e5-b2cc-08df54386c90
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:02:23.0440
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BZbWy6V66fTXbTsp99anru2klvza3CTnfxCjvtMdNK0r4uy64+8GVa2bGpBkUOAMo0UNnkpAGiKN+aTzx53QOOSfTH8f/eEI2YHGaq/qcjY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0 phishscore=0 bulkscore=0 suspectscore=0 adultscore=0
 mlxlogscore=999 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX6UPauqJd2hj3
 x7jeI8GtCEbOiwRrBFSyDbDvSbb6ZT5iDab63E13Nai2xkG2424cze6ONIIH+p9RlNs0qYLwITo
 +B4BmrXbPtRn1k1UphtS5DGqQ30lXnM00RdM1xkfL6oWeQZpcXE1
X-Proofpoint-GUID: EdLYTMhZszpGc6IYP0V1zfOtXz1Srjpq
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b166813 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=KAyOUqT1Vkeu5F-3sKEA:9
X-Proofpoint-ORIG-GUID: EdLYTMhZszpGc6IYP0V1zfOtXz1Srjpq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX9dqtnO69iOWR
 cwTN39sH9Lz2NhTfcl6yh9uup44aOR3RKXBiZZJZTl9LAFWcNBHrcHtWdk1n4Zorx0QPWDDQGuA
 R+HmfJUDgW7Wv/f18oJdWt6R52D3IWebhGhYPuKCb44NappWZP5ghoQsq0Q9Px5KcDLwklnsi4h
 fWdXzTo5XekHJCiLR51np+oF06iO/KEvGMsxqi6ftjLJgWwJq7tSaspEP7WOOQECpzi4BCXuF8+
 6dR1VL8nWcp6YQRMeC0O4kLMr0y15ZeOSJLa0PoaUltGeIiO+pZPt2iX07oZPMTQN/CYF+9WdY4
 Q2MR3VJVxcuxr0giK4Ev3M9EI4vdve1lf2OiLolizMM39/Fqj6jsL5Uw1PEuq+pOj7ZV1O6AiGa
 QCW3Vl2330oi8Su5fvrVcYtPh2P+aT4TIl/fq6VU/Yo0NFK2kwjjUSfrdlexn73LjGfDEErqqQm
 eoqnP6AkKuzkU1k2Zng==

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
index ea978142c0f8..534aa0ffc5d3 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -2054,11 +2054,10 @@ static int ocfs2_xa_block_can_reuse(struct ocfs2_xa_loc *loc,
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
@@ -2069,6 +2068,11 @@ static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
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
@@ -4781,7 +4785,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
 	u16 offset, size, off_change;
-	struct ocfs2_xattr_entry *xe;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4798,11 +4801,8 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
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
@@ -4813,13 +4813,12 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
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

