Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578301;
	b=A7IysqDtj2C6xZfZ7/Rw1iECNct0dnrsJbofc/rIJmWEuK9ScXDT0rbVXZYL/tpjWzPo
	 KP6CiyldsRFkgdhMDUz2j+m3O1qqITPs/1DfkMcWeekAi0gTL7QUDGv/K+UXfXl2BKyqz
	 XDigLtAOuXmyrhCG/bDpKsOPeBBdFNFTqpWpwETzIxh3BUBgg1iWilEjl/Zatzmlupist
	 JOK1c6DEAN7CwnNnvwPU2ub85xkfbn2WVsis4GqQvj8ipl3+JJCMRGfCH8tlriPsv7IsQ
	 3c9sxpxQkVsax4sO9Gac1sJ80jQsWoYgPDISgS497XPtM8KSH8/jPzjzwU93FLcovmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=+WlNg2b9AI8+0QF24hkTHDTa7JWQHyjZxnrHQLT3g0g=;
	b=WyDXJt/4jJ/vrRGSzrj4+V0lGAdeeDi1pBSzHxFAcAFU17YZFDHUu6fAR/2qTO1lXXN0
	 x7E+BiJn1hI+f+e4zM65/gHjb68Ta5SNtMPCA8wJR2uQex2UCFxNSsSFh6GurgOtorW3p
	 7iybadTM9gO/SJ49zG7q7GeODJucahDzlN8l0/uvLTxfbDCoh8qfe2cU9ui91oFrjR9bl
	 dTxjaZYPtji0McYF7VDEoTrvBQQrKc5NciYHV2RX6jPncEGblkvKV5ZhidrSA8JFHS6l9
	 CVC9PCl8vIzrJ8uF9kpeLnytdBZEIB342hvYpEhbqN6rKHLsXztaPi+nPL9yUymFiww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=GdklkDz+;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=JIRTWJ89;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4698A606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4698A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=GdklkDz+;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=JIRTWJ89
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNWGU51467962;
	Fri, 18 Dec 2026 07:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=+WlNg2b9AI8+0QF2
	4hkTHDTa7JWQHyjZxnrHQLT3g0g=; b=GdklkDz+/3n8QAz69cprdk8VjSxtre9E
	ENONUuRj+wSP4YE05jYhwEFogNc+ocMXOdbr4FlyRsTenHy1q/CkiR+zC4kudJhr
	h151y/CoErtf2hCeCRhBtAIhZ5XvLZwn6hM98JxtE9MWNVj+rPhsj7PFY1qyfXxT
	wKPf5SPya17/5YKQCET0L1fysNJBuQFPJp7L2Taxjax4Ady8tBblrMBHmMfnrNb5
	CBKSQcSgqY8M7cAfUoOugDZrXJM7bXHubKx3uJtv9k26/Z6lc8/qr5nKZsbiE8OQ
	pdOHGXkfN8QNUr7PhpXeuaRzq4/Tv4PO/CPP9TvRYUys7inq5V9LgQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhpyx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:02 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5j1432552577;
	Fri, 18 Dec 2026 07:18:02 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011071.outbound.protection.outlook.com [40.93.194.71])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy72g2h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G+bG3wryOP/v4xCJ92bhQWj/s3/vhMmnkfwhujA9+4UY0XZMfwYEViT3NtzQb/IrBrUnkN6u5T/RQPSOdxWc09IsH+l5XUjX4M8hhF8oQ2O3w3iWO6Q4gS6Wv8lLbLtnUv0tMCHC/3qb/YGw5GfgPOoMsmXNHlpezhPJz5e7UhLd3I528suB+OlrLkQtYpn/NNksBC51QbKTjxqojbLpfF3zq9ekliVDJfMDjVnn1oiypQZSAL8hyUNuIyHl+Qw3FWMdDH0nnNCdLCwvBfAugWnkIC3pxFr+cAwoFoa0XP8zsyLto4IFM6z8GURvH3Y1FS/DUXDky/qtNwbcciOHig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+WlNg2b9AI8+0QF24hkTHDTa7JWQHyjZxnrHQLT3g0g=;
 b=Vv8AY6xoFNcuLhjQ9KpT8ZUvdkNX1TGN75zTHmRR9OmC1RRg4KeK0kZXzE4pUa8O+mKMcOMyhizzFzYHIVTMs9srRTuw86ENyWgMwVO5QX7bOpdFymJp6kTSWkrMoEyHFYe1VwTKuT4ebu+EcRHxnw6VcOqJQJqfgdmHumnTCe+SL92KjTln1w26yyKpaZ5IbOltGIAST0dBmVh8EMHeZHPYO9FdClVRUxPtVI6QC2sU8yk3bTf1tIxKYEGik1WYttEVz26ZDXMJN6TP38KvMIeWTQW+XHwmwsFCjRxmPxRNjV+oQEFOgfw+9tch98dZUV6iinrk1+dJuw+6obHwaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+WlNg2b9AI8+0QF24hkTHDTa7JWQHyjZxnrHQLT3g0g=;
 b=JIRTWJ89O/8QwBYOGV8R+5H1b7rlKWiSDaIbFaPpIFgDy/SrB8x5ZW2VxznRIMPg7CmWNPmZJZo0XqG8ydMBdY0JN1Ru80pLUx3/mvqSXlj+7nofh9utTtFjzOL451cHWkd2EOFiVIDF0vz4TP1TLzBpOgUrhG0Ek5c/YtZ+wQo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:00 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:00 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 00/12] Sashiko inspired OCFS2 fixes
Date: Fri, 18 Dec 2026 12:47:20 +0530
Message-ID: <cover.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0043.apcprd02.prod.outlook.com
 (2603:1096:4:196::12) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 536fbe0f-c826-4b4f-8cdc-08df5cd70c10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4cTMikKomqA0FTBoy8cxabhhhuHJIOP+YN+YZj32mieI0UB0D4GjVdWZpu5JOVe1jvGL+I3vxhah3Nb2U+TltGAIr7UIMnNsbDgjhsJCo9nDk6+5dR5MRHzQlMhXfUZcEtTNWY/3hcbgrtL4EP0Nbq28hHFawEsKWRAKhcl66PNeUj7JUq0dR9x5XUCKfOjmtbpKZ9LJXBZmO2jfwspWgiJIxfd5j6Ei24vMnwnMIGWiANLnqXmaKBEzEjm5D+HE1RAkWhck1hSrkLXjZVngXbmbkAFZh3xvZa9uMnxfxfUmhRCr3wnzgZuBwdgDxtmNJ+D39W88fLAzOCh3Tsytmn/GdRD8IhChq0fVZlb/u6v8Ck7zEExPBDJJpmu6/yHhUQhK4K9FFfuapioSgFf5AimLWx5vwnBwz8WVsUqAqqlCTbMiQRbMD151c1v/ddfs/moge52ze/UHM4GQR7eTNHzsI4OncEosWQEvB8szWO6MnlqzCrPNhQlmmxZ/U2G4B+pWtHQ5+0Pl2HmMdGxbrHWOKOk1jUTGAcQ5Cv1+HD8RQeCcbjXhmwgDhXQYUhTw7ayj6pXQRmo3d+wEDNOs14c25BwqvXOTrYINCP7a0AEM8Tt6evLAmoeEVn3e8TD+ePLHwxrKKFwj6kCu61Y0QrrAqyEoXWOuYrMtQrBlRos=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PNS8/9Zzv5CE+ocaqIYfc1PKCJ/buOSp9V1+P4vG/gMLOQA8atgJj4SVckST?=
 =?us-ascii?Q?Lk1xy5g9ond1rDi5UYem1tJfUf6vuMnEbP+8nODxda70Tgo6+6TmWr231CU0?=
 =?us-ascii?Q?VJgIFLhjH5LYZouqn9U0PgiDRzyaP60303LHV+fOnLN4mQt84mRiU+HYnZ4A?=
 =?us-ascii?Q?FiW23mr2jJ2kwXUr2JPg+tqa3PZuM2WBu1vQ3awGszwtxOmSII7pgfME2nqo?=
 =?us-ascii?Q?aMdpLIqE7NY54FDozMITXGqflx5WWviz02u/8kOd8V8TPWrUi26/qkRirmMU?=
 =?us-ascii?Q?52rtOtl3solwa6eAaQI3sTV/tROl2K7ji6JGUdko60Qsg5EmFfOPXwrmuS1p?=
 =?us-ascii?Q?/R/sQqgDrtGvreBmJBbSYt4Q3XHOp/uQAvB+aIyeMuO0he0kyD/HZRD1IpLH?=
 =?us-ascii?Q?WZqZh9BhYAPvEw4aDOJfwcKoIhxqELmG+g2ju1z2gwECKhWPMFbp1ZA07dmU?=
 =?us-ascii?Q?KW8fpwcSgmJdmkC+GZQs21s6FWVHWeckHw0V33r+kPwH7ZMpaWDiwVRkNM7c?=
 =?us-ascii?Q?v9bxI0a3PBdxuShBmC5lAE9qPpqB1vdC16XBzkLahTZYd9ikGuk0cr8oTWAr?=
 =?us-ascii?Q?lrYL8rCiUlCLkZnwpmFirV3sWvygieZoAUHo2QxtT/BvY7aCfsUb6O1cf2XE?=
 =?us-ascii?Q?CGySFRbTN4fyzcJNUnQ0cw44QFumMZnkmNadMkl97ayNxcMBeSjOl2qvRxkC?=
 =?us-ascii?Q?xODC0fC3FnGbdjB6+AGJl1bmNVdhUsww+uRn+ZIFEZoA0pGbMMkAVlem4eJR?=
 =?us-ascii?Q?HuJWgorLITldNVUspZJDLecD+YwBaqEehpPFw3HDGxKSLnH5RbhvVvj7Ywfu?=
 =?us-ascii?Q?60yqC7hPPijYW1okJ5mt2oglWZ+eM7ZVswPrrIppxyX053+/zWs1nM3E/9Ox?=
 =?us-ascii?Q?pQpU496x144iVK/t6dBIXbglezYZdAI5JyQqacMsohivuQNCD62t36dyafCp?=
 =?us-ascii?Q?OJZSI7cn82amBXDsEBXH8/yy5zZs+oUotGHpu1JsCT/p8PuWJWDqKlwvYYQj?=
 =?us-ascii?Q?O0/yuKnE2iAbky6/R+e2N6tC7GHQgpK2m0MeqMfcQEPoz6DSCrffk2VpqyOS?=
 =?us-ascii?Q?169yXWWMgqSP+m0zvij9H1W5Xfrj2zn5alEUdiAzvPZuswpl6E6HWRnbzEFp?=
 =?us-ascii?Q?BoVMDl3BnTDD9VxQJiUxyhE9prYvKt6SlxgpgcI/NTlFjd681GAk1BRQZ5Q3?=
 =?us-ascii?Q?959n7VX0bHWM4muDFgYiQ9aW2YjbZHgHLIaryAkcLSVsTOwDlYQat/Df9fQy?=
 =?us-ascii?Q?EeiKAA2ptBuhZNsnN4KN3zxwaFr4awWE0Hp+rBc3U5DyM0zbPnUKDb+BLcTi?=
 =?us-ascii?Q?mSdqyaobUS7W2hRxOOScOp7ym0w9AfxYvld+KKB+w9mkOvjTFFVrhKSF3430?=
 =?us-ascii?Q?pWwzdpxc1wc2bJiKkKxMYvTJ59vV3NyjU/Yl8lz1AfGwGRRvNBjZhDS6uQSE?=
 =?us-ascii?Q?JTtZw0GK9rDZ+F9hRI6O6k80YndxOQXf8kmcR0HNA6/5Ehm/c0X2laq6dOF3?=
 =?us-ascii?Q?YCGgzWBJsBI5BAnhKdMBTDX6rofNo0sWg2vTvt4wZLyuhJ3m1XeJ68iOMHL4?=
 =?us-ascii?Q?wgd50RMBuGCTYRqN9rm5Z1VJEZaRfqFF35PwW3ePXMEF3AzTlnw49jQi5KrO?=
 =?us-ascii?Q?qQjFeP+2mVrXUbRvBngVPrCCn9s9e0E4Cc5iCpvXi9L/H5j+NZTwcc0qSrma?=
 =?us-ascii?Q?8IjESbAH7vVI966w1W8EYBcNwlFroHZkDpeLDkTqUNDgwegJk/TszVOaR0Vn?=
 =?us-ascii?Q?U3um2ROcUIQfD+zNu8USy4gwGEt0fKMbAl8IKy95ylqE04SkWpPFBL9Ztpdv?=
X-MS-Exchange-AntiSpam-MessageData-1: Gw8AIfaPCswWOcXvVXEvfWQxq0JRIV3F7pQ=
X-Exchange-RoutingPolicyChecked:
	ZqV4Nuveb/HJO5vcTRniweC/i7rdJARg5atYPRkupOQv8x8sO4vbxtTQ0dTxiPNRNpIlo9LZU5U4l7whewDRZv8gjAbbkl9R53nWdc+Xy6oOKGjNei5U1H8pZ0gg7vJlXwBk/4B7igEEQVO4iJn+EJdVCO8t+k81o0+n67aqMDbMdKy4No3dMfFRE3OgPA+vWSYhmJ531s+qnYi2k8k0eFtjS/j4qgregg1aXSKD/++puD6VfdhNjBpSJyiBMEhL+Y86tE+QNuYCF8oyX5znA2/Rft9Iy3nzMJJDJSjgYDo2lAMjM5iqEAn5kFKa4H0lZvXZNpDm5zJm2EQtHBa/MA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vBjZIToSqZGbM8lErwmoZbj1Mzd9E4GIt3mUtdKZ+xZwPSibPQsv2+xHMd/wnPthY2YjyN8zOsAEtKW11QsrY3ZDcUEyTQTcUeFFzPARIT/kHcp/XS6USwJF3Vrv0QMZtY3KyDuedO2C65AVoZEwk8KSzYs4NOFVUBBjS6a40PzMMM3KxHYLFxOmU3OyesDqL4QHixNxvHMgt3gyIMaCIRi1pB3qLrZsUbnFoTdbFGnOWOJbaf26Xldnk9X4hJBdtr36Im3IiMHFHJPcaO171lIdsHm8VoSRP0M4ivJDxvrPDALUB2uh2arU9IsW+L9mbAbtLsPdzmL1/GQS2KaRzCR+Y3EV0V1PDzckXnaBBr3SU23y1OiIX17xIXoMWiVLKHyqnxicXnv6yHi37+dIvP43PDuF1Q4pCgtTlNpZtApTyeOfz9kitbrQytzoreyIJoiMAVLU3+H4SAFHdPoeLMLN5UA6BRFF73STk6gp72LCednTqISEiBDr4ftUjzGiExEddyHZY+SsL+FKO2tiOh5q1mTKQRHhzRUsk1b46/c4I7PtbaFmnzjJDiln0fNfgjVwF/ivJNbEEGGhYxyk4QLJlTsF6tJhyLAPg19ndJQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 536fbe0f-c826-4b4f-8cdc-08df5cd70c10
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:00.2263
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RPDpzgYp5qrpKgyhukQKxvef4Jgx7awdAkv/08z9sfofwS8ix9OuGRiNdls5sg2kIxMKeaKtRLjNcCyhz2wupP9NMx8IkVIq+mHIEZCoweU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-GUID: ae8e7BxHq0aG5qnHlBdyLjoFHNsgXqoW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXyvbh6pJuVE98
 UAOqjN8H9IfD2R5F6p31zI0+ws0XTFXonDVTzfE1/I6CRlV4Y4s+bFBqYw2udKF1r9XLBieJpn3
 Rf+idlIm3bVa4kJ1RWufAmxPfztzEQzacA84Ws7oGkbD8YYZD0HU
X-Proofpoint-ORIG-GUID: ae8e7BxHq0aG5qnHlBdyLjoFHNsgXqoW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX+u9xrcEe9/Jx
 rLy3CtO+Az6dKDRJfnOLtflE+u7+pizhuDyu8J7DvSxyga3V/is+ih2lqwbuqADoETMIpk4aPOF
 L8xmLFLWIhkovFho80IOEQSxvSXKhfUq8Xz4E4b6UY78CF26HyFVrnlxit0ymaP2awCGe0ndf/+
 3VUxFNFVedHoDEsOQ6C0U3SZCDQ0rsk/yIz3XbvcCTF/9uzNonkVaJG453T3JiUw2Nnk0YvNhnN
 q7msUIbyErgBeEHnaQhYQ1M9lLZmgeXvY6lZGanMAF7r7LwvRkpRECQevp8OMTwt6HdwwNYFNol
 +axib8AVGf7bnqlwgkYkvo9Id/oPA/AKlyG88smG0ieyYbk5rnfbviJ2VmsLIXdCQ28HNxD0yXa
 oBX6Gb5hoARdFxiOt4rk+imPwwXKHFMepEVUYXjRrbv4MwNHBbApcq0mwmQfDdO+y6ldfgsg6bY
 /u0bjHkX3qb5Xd011nyKX85ORN/q0/0omC9xVsFU=
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24de2a b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=NkZLgYav9_lGwFL5SWoA:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12092

Initially had posted the last commit (== v1), but Sashiko review loop
led to a rabbit hole with AI fun.

v6 -> v7 : Addressed comments by Joseph on patches 04/06/11 and added Rbs.
 
Thanks,
Siddh

Siddh Raman Pant (12):
  ocfs2: reject local xattrs with both an empty name and an empty value
  ocfs2: reject xattr names that overlap the header or entries
  ocfs2: reject xattr bucket entries that overlap the header
  ocfs2: check the layout of cached xattr blocks
  ocfs2: check the space used by xattr values and value roots
  ocfs2: validate the extent list in external xattr value roots
  ocfs2: reject invalid short external xattr values
  ocfs2: reject misaligned xattr name offsets
  ocfs2: reject overlapping entries in xattr blocks
  ocfs2: copy all xattr names and values when converting a block
  ocfs2: exclude holes from the xattr bucket's name/value length
  ocfs2: use the bucket accessor when restoring xattr search

 fs/ocfs2/xattr.c | 258 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 198 insertions(+), 60 deletions(-)

-- 
2.53.0

