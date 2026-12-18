Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582787;
	b=sUt3/Cr4Z5olMi/SFCqAhIJJi8mjCEMrt0z9Jc8HRs75q3uqAx0no/UaannQAIlZzPet
	 J7C1uQHzWGgCPcJXtCuNybztgeLjd/ac5dE5Ci+6Aqmp10ZpBrHDU4fyfmj2sw4uMXLxb
	 eeL7L99fvf26RCzvOZBva7veylyQZZw6y+AP6N2J98ogHhbauv+n97mAMZ5OfDFG9Ow16
	 /k3DdQ1bmvgEeS3iLVkNyvv5SmUBqgulQLirF834UX4bQMZMWxVz9fSMcG05qL7jJnyND
	 ooQrYz6Xn7uZEUC6IRvvMFm8tNGTKhJTD+/oQUj/6kXzbQbyCaCfKV/GStU3tJJ2NPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582787;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=KiPvpJ5WmybAhA4z/iePRDUbBKg1WNVoDb8qxw2xGQs=;
	b=X4akoEUjaP2hTLr/qawLG5kkAuIXwscvoCCWcYCnvi5Orm3w9Hlg85IItL7wBSElJd+D
	 JHW7J6bqsJpzzOvm6OZlSy4bXKMV7WAShod6oX/U/4lIKxodEyCzOZiB/UYu9UW56JCcR
	 onXFvCrUUrXlV+9vEh21Iw5xGxpcQ569P0J5Cyc3UFEgXazDTssw313T/zXubV7m8c8sM
	 uuKDI/oCWqZ3ka2T6mb/F88/Yt5UOIMmouLiGPUNr4GuP9ngmxC9lWxnYN6bK7kLOoUcw
	 fUaPTH9bpSHqCGfboQ5qUhAT5tIIt2fHpj2VdyhWYdRsQ08ut+h06e2ef8rRa14GtWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TnChzokt;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FocBrktd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF5F606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TnChzokt;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FocBrktd
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI1q3cv1864068;
	Fri, 18 Dec 2026 08:32:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=KiPvpJ5WmybAhA4z
	/iePRDUbBKg1WNVoDb8qxw2xGQs=; b=TnChzoktSefiIg6X1i6QPqCZe/G9AqX8
	Pj1cjGaYF73i9Yx+BVX6sGcjFS1oCi/gzASbD8c504qqgOupCsjkhYCmOWFnQoxI
	Jg0LVAeNByI6RnIgpTBKE+81Ocm5t6+4c3KGVt+3YM0OXT2suO6/RxwtaMoWBEUG
	StoZxxvbrE0LLE0oezTio+6LsxdAJsIYEf57a9ZvU/XtThLqRglO7q5j301IFOuc
	tkKm4k9H5RW2gSsJGsNhMWN9SIEdOvrPK94IkAg/Xqt7Zu/6/Ggzq+ExAijSvJkM
	Sie5aEEIkXPmfbkjsJY34qjxE6QdHI5h1p3JCYgqTC+DVfKQerQOHw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgygb9tsw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:32:52 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Nsox729928;
	Fri, 18 Dec 2026 08:32:52 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012004.outbound.protection.outlook.com [40.93.195.4])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn01kjggq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:32:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hXrA0b9GERRRqMfyZHo0quM+lAcPfhTvs64FJE1gbw77OGoeo/I8lDQRG7G3LKQkui0Amu5cRz/qNC9resZx1wSfcP4fgMSU8NXBBm2xLQRP3TiXAwJrW3e11tdfJ+BLa+rTUJB2KR4O3snTjDrBGzgy3kmn9g7ITA+6ETONFUU79ml/e/otrAlc+hJSOtHj5oLxLszByTIMBpGsRsZEAiONs/FjrUAcQdOTdGwBITi2EHjquMoPykYbflq/ao5Vm8576djqztO0X8ctZsE9a3CbYy+KuM6oGLKYVVKGEh7Pb4GY3rwDsh+beMQ8Ke3nnBmLZ6+jPA49+WSZyMIvXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KiPvpJ5WmybAhA4z/iePRDUbBKg1WNVoDb8qxw2xGQs=;
 b=r4Qt7vw/vJSB7ua6CzMl9YavHf/90HUYuU0Dimj81vrLBQFgfH4vmvq3+mYUqqx1ccsnGBEBP8xIE4iICMOXo+dhOx1sHvzoFghJxt3Ll7DusQBhSOuGTgWTuvmpIk2p50l4+JiU3os3dRjsiDn074ueaRMSBuzUdKXmEQDiPyva1o/WW/jiHtFaBxOd/avm1x+C2o7nawUgS/x9JdSqk+QaF1jLxOESwuhUBb/7gAJ8nNVvBtWH12+rjwKQsAgxrjNz8U98BrFF/VLBxgYe6rH69/4/oKp4zq1ws+6v2nk/XarJUxjN+019L7kRw1dME4trF3BVdhBRkuXZrRb2ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KiPvpJ5WmybAhA4z/iePRDUbBKg1WNVoDb8qxw2xGQs=;
 b=FocBrktdG7e+cYahJBwE6Z70fuZKI/jDkoh1ijWXtT+Fko5TyrD7XfOGouLgDI6uXS0axP8x8JE/MKHrDlWLwez6/KwEcY6V5fU2xugs9VSMJX5/bgm4ArDY50Zv00X2MdoSOYCpy18fY7JF/gMekqtmD2uZP21FAEFWmtMbsmM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:32:50 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:32:50 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 00/12] Sashiko inspired OCFS2 fixes
Date: Fri, 18 Dec 2026 14:02:28 +0530
Message-ID: <cover.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0148.apcprd02.prod.outlook.com (2603:1096:4:c9::9)
 To DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7)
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|SA1PR10MB7595:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e01ad2f-e098-4379-8175-08df5ce18034
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|10067099003|261028144727099003|56012099006|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Mk5y8ltUz7Az/7YAA3839PdWsVYclNn0UOAzVNgRSnNlc2TfvV6gDwBQcwRrDlk0hVOW6AIvlxnUtEGpJ6ORS4hfdFacTAIDk+rCntEVrztXeRt6lr5C1mDuyPf5SdWnGPFv8IVG5CHjWRt6GhOE+li39RJn9E7Ri/QXsmP1viNzmu2cX6+Oa974eQpLnaePI3aQ40PX3dkhXlwTM3I8ogHdkZjdX+X8PkrkhFwKaTUVdI4Mbwx8vqb3BqyXmCLCOAbB4ClXt7EB8OZ1ZzVe5vyS9PKWE4VGI+Bht0uz9V8jW6z3CzSUzU0szw5zH1l2NOT6dUI79ybBnW2/Jq8ZRMCp3OmvX2jLLiToo6xbAztWfughD72Q/+rCnIROU7TzAfMm5n+hX1A093jXKTeoB1r+h0yDqQU3BaR9GunLUxHj0+8KifrnWVybC+f+SPjZNgOH7RbXEj/AVBq3wAmL88yB8GfmuNVAslk44gMmIYCkC1YDI9ENAVXH8fyD55Z8e1zaOLo+MNZDevYH5iDGtghSwhRmcZ0UpRG5mHd11bZ6oEVJSqMuvqkWrqdoYu6/3DY4jmzmtrEvfRLqRb8q8tmAqkoUDxjoJTWkS5jc9EZPyepCpz3Q+F96cLZPMaeLfhkJyFGDS1frp3RY8liGTn2RMiJhBHOkAa4ljNs7TtQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bDFtfgE4q8SApokhs+wUU+hmKj50Al59/xIdnBuRjq0XgREj4G0lDFLjQr2I?=
 =?us-ascii?Q?khJqvj3JiWVSV7nqJE/U4rNE5wEMnYT8O3UEzWlST9iTQWNXa/xZRke0PyBG?=
 =?us-ascii?Q?a0bXmc1nMF1W35AeXtF9/TbE2n5w1LX3eAIHrVUWzG5s2geO2OEL+WbT7jak?=
 =?us-ascii?Q?/+licVIA5pcAujazlQq/Vi1ZxDVhF6vbVtD5yfbZo2iZv7TFJ2PTeFRo+oRX?=
 =?us-ascii?Q?M5seai+3WPj4wdm8z1l0AzMpqDOlws/bSpv9VoBKDq9KFD4IWrRM28EfW1IT?=
 =?us-ascii?Q?bdcFKlZEJYkSA3TI8iOiYAxEqL5Pvz7kx02A/Sury9e2Br4jW4nDRwOxDA1n?=
 =?us-ascii?Q?kbEfHhPz7J38+jxRx9WuHvJD8gfx8lzwQs8TLt9jxCYqgG5wJUdsMyZaa1PS?=
 =?us-ascii?Q?/p6L+6BrtgYJ4z4Z+csgg8tz2fXAyEzhMpDn8k1jExgX2jXcUvFwX8kHhXKd?=
 =?us-ascii?Q?ugditGqFvxVead42jzc0uywkRa1R4GU9rRcNKqEPnWd8AGtZBHSemzIHGo6o?=
 =?us-ascii?Q?k5mWZPeU1yNylUizO2oUWpUobdE/aHifcd0ItRLy5MsvW3X3Wktod6EbN37+?=
 =?us-ascii?Q?JVignofQ6XBtrWa5fVqweB19TeDTAyROoequSVGYcMLgxO8vQF/SS9Jcug+x?=
 =?us-ascii?Q?+4t4/9dUPs4HsdyUeUzOM6J5nK2E6OCstcHnDfx/PpfjscabcdH9KFHSiPyn?=
 =?us-ascii?Q?wEGE50hrHB4mTFVZA/+xjf5/VCTwO6o+An64RtxGwdv09tyX2iSYueqaIaf4?=
 =?us-ascii?Q?3TrwlHYJS8C+bKknPr5f51gaOef7nWn08riIGZ5ixnlHe97WAfAlHSEsXc7p?=
 =?us-ascii?Q?4mLTchm+3VZC4WWiGgdStUQpf6djSdjBfcTbZRycjzDzzEdg3CSZ1eMJ3cnT?=
 =?us-ascii?Q?FYyeEug0w15hzKJr+ouOKIKIaMRMuzjg3LgeUShW6PTvWvcfJHLnC/8DpddU?=
 =?us-ascii?Q?N5AmSZd/XOiWxeFj9Kqt8Ffx1FcjxTlnuFJAUQ6q7NHVVSBKdTRlGajY+44g?=
 =?us-ascii?Q?Mrzm8RX7J0IeYY8EJmVQlCli3GOGIcctvn7QOrfQutkEnNootdUPOVg/g0+O?=
 =?us-ascii?Q?eXVOj5DBuNM8xdnPzn+3mqe1vLRWbnL4Lm8PmeCRJelgZMCAkaaXE4ozXnb3?=
 =?us-ascii?Q?jNRWOUZQ8Ut1O+YGWWMfSNIVOF8tC8dfSocKhSZPk2YvgIk/45K+gLbwmh2G?=
 =?us-ascii?Q?WKGLDMFTv4nYVY+kfvgQrHmMPh+ggga3ym09ZttlHOQ/GqFM08f5PcCQxgi9?=
 =?us-ascii?Q?5ZChV/UG1jvfdXWZUmz15CBKOzhlniiVr9FzxmkzRWHu4fsbRtH36exSZxY+?=
 =?us-ascii?Q?xQkM0/BYW3F4HtUpLIq7OvoSBhFBA1nZqstTMdHOEepcnEdTC7BEV4p6agQ3?=
 =?us-ascii?Q?JD7Dd/W0W2RNgQ241Z9MubtSL2wN/7QCcYljiTeBK11ERRSK5PiYxh1KRnEq?=
 =?us-ascii?Q?hHudU1JjvxS62P4099NyzQCL7mY84xSQiLfFsy2GJUbJeFAm1KdIgE79vQRJ?=
 =?us-ascii?Q?PMFYJ6rZMsokGRqIBv6f8riV2xRTYK8n7iGVUQZusWXxXDAqWb1tpLcLr/Cz?=
 =?us-ascii?Q?bMS4ydP6dbQoT7TMm37saxB78lqv+BQA+t0Etlncm+9VuNsILKXW/h/RxCUp?=
 =?us-ascii?Q?ygxjGXhn2jqe6m3ASLKrJDVfmnP6xS9RqeX5ReW72mAjOdPcH/nuVsQMmI5T?=
 =?us-ascii?Q?r4NQJdrFeJJj95zjXNS2ghZZHnuV8AUNFHJOCM0XMTOR0oQ2WHqEM325BxUk?=
 =?us-ascii?Q?reucjkgivGCHx8uJA0nXJcj9ik9fdOs7Yr7YZc0RgOXjyxV3TLre1dcKFnTx?=
X-MS-Exchange-AntiSpam-MessageData-1: ty4BRqP2WztqJZq1UDrk76lgc3Js0Y+pDPg=
X-Exchange-RoutingPolicyChecked:
	TALAVUsskP/axkL9JcNAsaSV0y4hmmrABHTujJSEWxEv1Vyad7C2LyIL5HzldDJ1DkVJ6aPmqa/GU2/bOHLLpPaUV71V+f4WrnIjWMc8hwGGxZclnx3geb5fIK4ruMgRLlphS923tauJQ2b+079vH1tdW/p1I3ule4m1FQtojI7bwYEY6yNcxfhKa5QtZ5xLptjDjE7MG26uRr+BLQa+CP6jQND6ZeZyVKfZ14eHDn70TMmUTRN67uGpH0nD7A/88EiVaft37ee2An1jhX10HMqx/rdvh8l10uaKaFhlg55x0FON7Zc+DzPAbD11xsgguyjh6gPVKIHbydEqDrpj4Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	uhtvL4zaAlDsKwii86dwrtserUqqlwwDHLD5mBVzqw5QWc3/rRQwVZ/vG1T3Z+5x3KfFfjBprtdm5pxGKuY2/2zSwMkLeCLWM4jH4Z/+bzLEfY8b+kA4pHIqSaiaIBOqOQn5G4dB5Ydiksokx3wSfjDzbmsNBGoGOqukXPXrt9tGj3s4ckzEDxnX4aAXDkRKn0PrbMrxqUTe8HsRbJsoM7FKMh7WvUIzWVlENu82qhcg8rFn6yL9Lsfflj6DQDQ2xUXdvf5KdEpst2Lk9JnzQJjhAIqBtyEimpF7QrOqvKVynLHF1CWQRREYah4OhmBGMahShXe2WYjJjsgdlGumv/5JKq0N0k5XkFgznAzxB/cb/mljQi5QXMjXHAeRBgB9dZzk+rWkGIIekDrkjGEUEDd+paEY/v7K683ZJ7SYBBTE5/4pWZCzRgjloV50pr1hSU2SuQpyvxIIhiIMPfSukuE1dixy3audiy/DY0CFxu0cWo8gDmYCOsE7+OW9mA2mKCY3KgXmJlq1Bb9I+KU1SXRtVgL1C7sEiQsJwNe9uzMqA4V3cuF5pBl9vIosVhuX4NeyIvjV8RamJE0yDZtWZFEnWxrl0YwUXJd6Kp83xag=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e01ad2f-e098-4379-8175-08df5ce18034
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:32:50.0874
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LX9efAG0/SrGXwWbkovmrJq8MiHYcp+aqiR+wE8UdtgRjc2WUnosTbeEcFu4r3Xmp2ZOf0JnLoZk9q85pvTWkyK3zenxN62Ay3TeNAfy1fY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX22uBCn24LVym
 72dZZ4Cw2ppyLDykqiey1L5SgFYoYJyqFlFGszNyGqkybUGP4swIYPzo8mnFNCwj8ji1M/IQChu
 Rhu+bz+mGzjtiYdPRScuMkb1KnxT0NhjF+g9+EdghrDktqwqbSWeS+9qTbAQc+nUDhXSfe2M02p
 NuH3JN0N6/YgumLFGM/NoDWQj/iOA9fAtfD2ARq6riz+N2eBb26wH1adAwZk396rHG520I0BMdx
 ++HW2MyvWG2jjzYivQCKcBxdxhcgviK8QfsFnNtX9sqfj44yOY7OK4m9A96LCAxWZgOu58HR5TP
 e+nyT1JeIez5BwGtFcEKcqnbNjFLtNaL4h8B+/HhjW+faosOIWeJsTCuOP4QXyxW4MC6g70BsBf
 DsA5LEDQyjXsqcRHPYzPRD2A3c8lN/UmC5BPAV9KUkSBwb+sC46o8Ay9RpE/COKJTiI9uH6nEZ6
 eSIi3a2idAeD8sAYVsw==
X-Authority-Analysis: v=2.4 cv=d/5gWhjE c=1 sm=1 tr=0 ts=6b24efb4 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=NkZLgYav9_lGwFL5SWoA:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-GUID: Epzwcp_XB-bTMIJ0-Dv5qVXgVbzGQhTh
X-Proofpoint-ORIG-GUID: Epzwcp_XB-bTMIJ0-Dv5qVXgVbzGQhTh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX5kbp6CT99VXi
 xmqRIil2BAXPc0wju+W0oFH4yjWrskkFdLKzmyiVf02+gRhe+FauNJMsKsZpZqmpzSrOGp5oP8W
 tHd5x5QvnBWmKG+om67qfGCxwvZflCWcTxPdqt+osypqQlxH6zqG

Initially had posted the last commit (== v1), but Sashiko review loop
led to a rabbit hole with AI fun.

v7 -> v8 : Address Sashiko review for patch 04.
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
 1 file changed, 199 insertions(+), 59 deletions(-)

-- 
2.53.0

