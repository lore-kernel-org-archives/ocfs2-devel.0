Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630532;
	b=msXTU7948qwY7Nt0VDGj3JBnGzidXNKV8tZlszAiKLkQsDHerMF6gj9JJSJDjhAOMs+s
	 NiDVk4BpeJMab0VxSvfPzDGKYByc1JA2xB4mPYjBhuITRsNz1FKuXQMxJTH4PUrDHQLTY
	 wL9+ucMzt3121sWktnzDc3epmHV3TXyvorUIUKzZpE1UHWArfSsm5LwLZf6cbtkn/NVxE
	 aUu10VUy34YGMHP1M7nju4SlZ3WQF4Dni1nHNVs5e74fzOjr9287/N1Z0PjfIbiRSl6Qd
	 P4rlNqxhauhteV/k9PzgX3UvA7SqnJtYNFcl1AFeEAWQpMbTgYXW13GH512jSDhdHXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630532;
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
	bh=VEYw5y2UC8s8LswIamuRE/n+7O0o8WKBYpVIPJ3Y3iE=;
	b=xHM3Ld5dpm7ns1fXP7PJLpNnwTtIUGTVEsM3Gpc5icipN1EsclvWG4VNzkPeQ/iU0/UA
	 2r6vTZqctKIsA5KrllYdC0uUYUpHzMx/iuRS9lfCzQ5VnB60u9gOFTOOP44GFmcpCvlRk
	 rV2TN2WZo74GwGBvsNlq01HRrSRmVYvpevVIP2/GOpVTC8/vYoGr8Gqx2rjQcQOQTIfpX
	 fQu0yEcCelo6iQjjVfeG3eVStsB9XsDvSqZZqRozYkRXzhdJTesXUJ7mewRR6iEcfOrWs
	 Y9HebQKAume5MbqtWDUhVjhumTQpZqae9qCLlxYMrY9b3DWgm30GW+tO8/zMJRMeS1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Xg6TgReg;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=r8v7HTIs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF4A606A31D;
	Mon,  7 Dec 2026 08:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Xg6TgReg;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=r8v7HTIs
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70P0od463814;
	Mon, 7 Dec 2026 08:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=VEYw5y2UC8s8LswIamuRE/n+7O0o8WKBYpVIPJ3Y3iE=; b=
	Xg6TgRegIlzi5KlW4LsgYXpUR8XfyNtvDOlJpT8zNEu7kS3/42dBDUEBAsMbAY3m
	IB7BalhairI3+1Giu46EvKdGLSJmdWCcg0Kvo5QhRevIpyAyzNJZLBclM5gMYWXF
	+lqp55ixz3L0ZUChudU5t+UDIQl/6rUPnsTVYeK4hn9s8IbO5ni7AyslhNHL1QMA
	UgrP7mZvHj+B+6tUYF6Kq1vlXeVXDcDgs89dUimbBL8fwgU4S3cKlzMp6120m+FW
	lP5ju7O3ZM6Yh6QqUEbJqaaH7djMmlGIQBedv8uzqVHHvGlrIDgy5dvyYtHU4npY
	AjOOTXtlsMGa4KHCelkpdA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a9c40-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:02 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77ugC73714658;
	Mon, 7 Dec 2026 08:02:02 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012030.outbound.protection.outlook.com [40.93.195.30])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdqc9hs4w-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GMfYVqmgezA1YT9EjnOsaNBPjjENbckYbrqipag0ol2V/t3rKn+47vreA7a7fNkFvoY5PS2900XWp92giosIiPlFkY2uzoJjU3T0RS3q5hT48ql/l/38St5Mu/QrpsitMEr6t0rIlCA1j3W++hpmh61ZCZn0lsdQ02q5BDSdteDfYzxHky9y9hoYVEDv70dRHqcsGUrDDpO/kvl28MGDv0JMPq7HR5a0ac+IVEY5SkrMSLboXseBpVhUz+/Nj5tN78/g8KIgd4IV/x18xOpigAYPGdGsHBSxscb788El66B7R5NxGBfkMN4dfztATxg6wqVd/70rBwQrV4C6eBY7+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VEYw5y2UC8s8LswIamuRE/n+7O0o8WKBYpVIPJ3Y3iE=;
 b=mqZwlBqz0lAlMPGHneZe55TMTM9K/RlCd9yksyGT7AEHRRcgEyb9487MVLFcYwdAwoByV5NP4VENYox/Cd5LGPDUsaX/rrRlBnFqOMsyNA3RQ6UXE8oPWXB+JTDt1YxqgZ/gQPv6bxI6/TxAbdiYwASsx4LTCY16ifNfkUvUT0IsyB4gkUqENNuBLD/PcRlTkp4o1zw/65cNsdmEnuJBaP1qHYP1lhthQx2os59EZevSGRhBgReDU2Jc1Z2/WYy0yApT8FR0oyH5xx0T8bUEfw59VrYiq13t0p60Pf+SHgzQMwKOoEEMl9LZYjsGSOnepzRXmv661rl5xBOkPJDHTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VEYw5y2UC8s8LswIamuRE/n+7O0o8WKBYpVIPJ3Y3iE=;
 b=r8v7HTIsnU/xRAvLQ8bpwCwVXfvKLDaUGGWV4ees4dkyVwReQxsiD/jSHzOJL/5yd4s7rKtY+T7wdQxDk2w+bcKgANJWGiWND+hkbCVj28P8R6DFHUINkED1+Y8JXb7yIKNxgMkndysPd8RV1n0/ZIPW0G/xR9lYmNXItzVAEW0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:01:52 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:01:52 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 04/12] ocfs2: reject a dinode used as its own xattr block
Date: Mon,  7 Dec 2026 13:31:15 +0530
Message-ID: <d963307f4ce4ca2643560a17f3d1ba5f7497d614.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0176.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26::31) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ee0b7d00-626e-4959-12be-08df54385a5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261026140227099003|261022115727099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0Dm5a/aRBjFJIv5NZFvpEHb6mTphyp4UK8jpSYIE8AkEeEK3AKYvWyj6QrQP3kCG0pZlWuCnRoqUB7fNAf+EH0SRDgCVkIm+myMQnbPPBmFr7O6m76ovoEV21H6X6vTT4OLQdQ0yiggQoa1vuSrVIHzlBE3HlTv4rDiyEaRXAKDY4Ofn4bpx5Y5ARPKWX3yJuKVKEteB9L3FTjcje7qqLngelryIg2Sidk+AvW1nWjvzyNQAthNf1Ky50GTJneZjsp5F2ey73CZeC2k7FwStXw0XA6eLr7YouCtWfrG6nKWuw/MiQj/jbftPqlpRbUAa9PiS/6bFqEbc1oFgC4rpJpiRIQwr78z7e5uXo6D9FEQaSjNXIwPEMtuD9t/ZkLwhoeXtmwwG+l0f1iU/JKC4VitOlJACdHhuWqMtYJhQx/qWjMxFXvTAz6bBZysVvQdMKfZuSvtTbiInitGXpWxmqcu0sDU0wRc7isynAsjiZW1BSqENs9KcwmsvT9pe2tHga4XIv/3Qw7FFQoFAwuI3vLvzF28VRRK/LqhYNlfbOYN3Pkm5cOipJSpUVYraFQzz1eQnn9QF+594v/dsfylTHdFlts1wciGiCBew9oDmtV8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261026140227099003)(261022115727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GRHcdqGJ5O3O+GXz2QzSr01nrGT85o/XNZga2MVs+AD0BeqANwmLuGULlN24?=
 =?us-ascii?Q?e97GRzCZH7Yid6Sr8dPLYKYT1Ld5xIqWMwvByP0srk2kdOVJ7XBHvPHZC4Qg?=
 =?us-ascii?Q?o7+FX1YgkeeLQd3Li7ljYSG5IoYdePU0oXG3fI7E05GlYrshJkrHFTeFcNhK?=
 =?us-ascii?Q?8g2pEMUCt9o3gwPA4v+Qh5IdXR8yWB/S1geqMfHveRlF9ev+hP4UqpoWLjlV?=
 =?us-ascii?Q?LFvWH3Z+KXFoUpdSf2wJf3jCX/hdbChHosUWkGRWqCBwlemyJpybNwG5gY9N?=
 =?us-ascii?Q?DTw/Z/7WF/k8BL7VSLwpTb0/wERZYOTgPZmQ49BlW2mw2QEyxBwmajMlQEvo?=
 =?us-ascii?Q?fZl0aFf52OWqIU4oz7xSDazxCfYrfKRc09s+FkOMz4m4OQsSi3ysaw/NIig+?=
 =?us-ascii?Q?Dge+wbS0hVLS0hE44K24HjBo8ZLjt077zEzoRnhZFcZ3FYGyygSTkPYb4GVG?=
 =?us-ascii?Q?x3bxS/idGH0caiObLZAa+H+GdybQE2yK2mF6gJ8tG84cAsfyXSUgFwxt5Q6d?=
 =?us-ascii?Q?cSLPz41qQygest+bbjPBw9FllSqp17G/5Hxb5Yo9XQfFtYY0Hg0mZnJ2QC9K?=
 =?us-ascii?Q?q2AWhdcYDxe5i9odzVJhlNOX0qGZKj/lfkfv+1u9XIblEJC+SvDlKFsu5LF7?=
 =?us-ascii?Q?bxQ8u16fuUot9jXQ4HUS3fEZYw0dETlJ8LnaZ0vYFPbSpZVH1pRugEt66Leq?=
 =?us-ascii?Q?7goMpVRQrbIa5ID2xKdS7MKx+Rgyg6b6ZPJDlzL3MmNUMyqCIIznUIuWMvun?=
 =?us-ascii?Q?hwym81/FJy1Tv55PUw+B3sd3OJsO0ybdgZOI4u648X05UQ6G2ORrftnz1AOL?=
 =?us-ascii?Q?QOH50Z3h0yFUqMjJ1vedwS5LUvGhMFhWzGsngHWkmAwEAp59NxencklmW80K?=
 =?us-ascii?Q?WaBHcRm0CVt4g2nFyugg7rgFcvWVYM7dNJlLxtPlHUviMCCpqHe2LaJZXuQD?=
 =?us-ascii?Q?eGnfecsHnyy2LJM+G4uIL7NwVV46PhKckNSfGZBPRWg7GzHYj3L8Dzt3i6Vb?=
 =?us-ascii?Q?N8BDIQiQRqXMkT9kLlnHIkiICd27dlWDjkgdeGuFBD7Nm18//tv81Sy39sqg?=
 =?us-ascii?Q?/0Cf7YG+llmLDzBMevZFzpdeaIDk3uYDgiETBZ6PY6K2CPLMxuBTPHNCED9/?=
 =?us-ascii?Q?mfAsH9tSh5fIduJ4nDlnvdoFDqrRkiAy2qX9sGWuTVT8Z6sHvhqBzOuOEn71?=
 =?us-ascii?Q?tWixuNluBqGJaEYqCxlYBnVCOCAubE+Xd7OV5jqLmM71+jWv2XhOxxqg3Fl7?=
 =?us-ascii?Q?dGLXh6ovyMi/I+oncqGNCHooQLkxm+Gvu7Usna2y10WEPwtYjd8ABX+IBVFh?=
 =?us-ascii?Q?nTNV66hmmXmlclDMWgJPzBgbUAVjBnRVEM8lbhu8uYovDrKmcn0tbuhdFwTp?=
 =?us-ascii?Q?CYtw2x3ZQ+njNeJuJUd1FMOkJnTqIGg5l2tZH/SOD0OONrwtLPH5WlHf0E/I?=
 =?us-ascii?Q?QyHDTOL1Ud8tCr7x0dWmxtRZ5b4LwyPacOH3fI9qpVxLdU/57MvFXsH+I7lu?=
 =?us-ascii?Q?7BmNC90ShosTST/CvaSaAZRka0xp+SV8s5a4ZGtuHNbqE3hthW/5ce2USj0p?=
 =?us-ascii?Q?eBcnrTnVDJFCZ6RhVcF+NFecxBOXGj7xDYft7lyhI1kmlqmrJKNjZS6lhwb1?=
 =?us-ascii?Q?T0RvuKh0h0u3b7ye9Lok0mVmBCoTc2EcagzF/riUKVTz0mtGXjiIpE7JOecW?=
 =?us-ascii?Q?Mkd51FUQTpRoivuKQ89l27PBqMFlFj/yXdAbCRnMXtbF0gG46uDYyQvjmfbf?=
 =?us-ascii?Q?J5XMDD6rigDe731JPbF41IBb/JkUwZh6src1yig2K9edT//uzVaV8LhEY6Xf?=
X-MS-Exchange-AntiSpam-MessageData-1: f89mTEMn9cSBvra7htxSWE8uVh9t78bgtSY=
X-Exchange-RoutingPolicyChecked:
	pGJdmHX9zmKoLvNWumAIDwFm7GyqSJuNSZ2hTsyD1Y0BESv9CUe+dKl5YjiZdTd4ZL+IEi9AxA/7Dag8CKe2f0BgNKvR/qMoGXg8Fo3UJR8KmxEH71PhNHZAmvekXrDXJd8ajwAXyphwqnJE1Woi7WvYqGWGLN0fx2QnMk2Q1ufyqngp7kDKH15PeM1jBtGLJKj5aONtOma6tb/1ABNtmG2tnGyIjSgcyeS0VM2QKtqPm0mJTuS7JVrDh/9qv04E5NU5TT5ZrZg7ulErxGdm8olhpsIfNRdNF+/bnfukRx0hVHqLkpZfaQwp/ZORkqfYUV+DC7s90bew706InxEg3Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ADuX9e8D2XFHn86R9aT10ahFS8r4K0q24QyVmUTkK8j0Ba4ZK8oouBArupqHni337l73a84QwOeV1+H1DOT9ozoqky0WPFvfv4U0s15ehA7gO8KJvUOh/MrTBY9nSelwqhyuTMwo54rR4eRp/ZD6/di0xNUgRktlKS5rfPPxyd9thIinzPmk625L1gBH30Ou5hqeC9+nRAV7QRbgNSxndzkqAJ1Jw2GD5UWZhUWxofkd9e9AMHm60oUZNe5XI+V56tVi1xObEf7i8BrG8a14ReB7whit/4pm5R2x/lSmJWefoTLXInsXw4/NbwyqgHarmOVKbWuxK6MO1CX2prdHcZwnueCJFY82JjmXXi2cFPsM0630m+UQOmjsB4SQ0rzDCtvP9CYvsi1SjS/kd48H048SWgLObLTD25/ZKnMxXOgOT7XJEU3fwj2FyTXCXgQip3tu8zRqg8LbjBsUKZv7y9N+2vs9ikQFhxdD6Li+2HGTiNH4DUzODiTZvAagunRYtF6AnTBfF0mI7QSNgDHjc238qWQsm987XqkuTriwVmhnjILmphESjRvw3kvjirCHaUiKtMpePn5JOAHfOI0fX2kuN+d7JKyQT5jUFEguDCw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee0b7d00-626e-4959-12be-08df54385a5c
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:01:52.3467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NpGuihnDQEodSgUDy7BvjKhc+4qzVnkGTXmgzLDbDugX/TYpYdSs9OvyxhbZSw0KBi/PfpSkp9APMQThMiOaqLNTHLz8GvACXzy6SEkCp9M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-GUID: qAK8i6WwYOS1zzXq9qtmZ0Mqem-l7Xcn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX9K9K6UTyP0Ou
 6Yf3pWt/eHjmXwlJ7bIwqcPdV02yQ3gLSeTPm9hvOKT5YX76bgSk8ebwy2CKWlwHy56/nQOIZe/
 voy9Y0A5zWVXGmEVbZOJR2f02LmQAXk222gUYKnRak4XvmbYpQf+Eq0++xk6qdRU3bZM/pGpfnP
 2Q+U4SXfoPlt3EGPyI15/C3r8wgEM2Z9rVclAqajlypBJ80dNL7Xpg6zbpckwgpOtnB7VgnHZNM
 eNqUZ0BN1l+Yj5zz7IyzmHncLjIuOyuN39gqXzN5D7b0g3B3KkcEScioIYyj+OFW68UVHSCf7KY
 Bc8ug7VJyNy0Sa1I9pXjQaHzi+68TQ416QeLdy21L2Wg33ki79XFDq727JAohz1e8UzZOWnX3UL
 DcF70nR81ohyfACHZtq3FAPfLwkaG6P7xNksXp9WIdLbHpVe7KyiQI43caTtCv+md4ePy44nMfM
 HLf4jANCjnWH4t5S4aQ==
X-Proofpoint-ORIG-GUID: qAK8i6WwYOS1zzXq9qtmZ0Mqem-l7Xcn
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b1667fb cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=q9z9AUu-eij6lGoH1nUA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX1V1slPXYj3xd
 nroHxwWC2mcLfVvZIZ9BjFoKKZqyftSZv1pb6F/pAKqe2kVw6CcUzQ0VW84Xded39IA/8p9mnPh
 mleJLwwXzFVsUjsJ1A4pVitGAwMvGWRs4M/L+/24IZ+pIqznJykC

Reading a block already in the inode's metadata cache skips the xattr
block validator. If i_xattr_loc points to the dinode itself, lookup
can interpret inode fields as a flat xattr header. On a mounted image,
getxattr() returned an attribute from the dinode's timestamp fields.

Reject the inode's own block number in ocfs2_read_xattr_block() before
consulting the cache. This covers lookup, listing and removal through
the common read path.

Fixes: 970e4936d7d1 ("ocfs2: Validate metadata only when it's read from disk.")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index d9ce7a79a92f..a8b46727146b 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -613,6 +613,12 @@ static int ocfs2_read_xattr_block(struct inode *inode, u64 xb_blkno,
 	int rc;
 	struct buffer_head *tmp = *bh;
 
+	/* A cached dinode would bypass the xattr block read validator. */
+	if (xb_blkno == OCFS2_I(inode)->ip_blkno)
+		return ocfs2_error(inode->i_sb,
+				   "Inode %llu points to itself as its xattr block\n",
+				   (unsigned long long)xb_blkno);
+
 	rc = ocfs2_read_block(INODE_CACHE(inode), xb_blkno, &tmp,
 			      ocfs2_validate_xattr_block);
 
-- 
2.53.0

