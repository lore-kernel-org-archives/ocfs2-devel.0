Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639420;
	b=swx3frVulfocyXdXQS4XY4ik4dXoM2MvDE7RSA4qNTxlTg82HB/rbs9QqL8w5rJKIt22
	 JyzCE3mVAl75pP0UClCJSknHa4p/bwLNe/HNVAilRD6Mb7/RFjhH15iFutLamZsuu6+4I
	 zeDXAONj39TTcKOYafUls48F55DHBIC4KTah0IxHBJ3Aunnm1uh5ZScPIIs33pfXgzTCU
	 9r/WAxomb7Pab3OATm/MSFiYGgOSe+pd1ZC4rVWvMCu9PaKG1iHPyPv9gImeYOmp2D592
	 T682Wm28hO7w4GUIpJ4+jMcs6g03zu812SIYTcvZBV1n/DsaXQAQirmySey3WFzd5bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639420;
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
	bh=ib4snWPfpQbNGQOING66KsBMZIxAqutw/zH1Pw53a/A=;
	b=setHe0dbdjYBXJU5ZlrENk6rhdrBDHnlS8xlnHEvT2mMCBYNw4h+l0/LQvJmOFnwPaix
	 oqEnK12wbp5x06d2nVauH039uE6IWZ53iFCN8IuBrawZiKay6YZvXyaxwfecUSWo0sR/j
	 045Kbo2BYcukSkPkjdJ1u5tM1NMd58PC14/x9uMC9uXRpPRLNK0kiXshfabjBLY8FfBpH
	 L61eVbwH7Lf9AhFVlPVfh84bL6UFFQSytKE0CqeQc/H5ylRsWKgi0vNy83uPVyCmYo1qo
	 wqmK3u3I8l030U53/IVS1C5QzAh/V1Mur5fLOsfnCwcHc+vifrugJ2+kIJ4P2QVv7Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=OM3hCfB4;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=yXHzZmfn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548B9606A680
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548B9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=OM3hCfB4;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=yXHzZmfn
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6NRrx2637047;
	Mon, 7 Dec 2026 10:30:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=ib4snWPfpQbNGQOING66KsBMZIxAqutw/zH1Pw53a/A=; b=
	OM3hCfB4FErdwK2YyBgB+/u9XiZBhlCVolDdyYyv/btPXrZnYmsDVHmiBTJt/UKO
	icGfz3eM5m8z6QGcLC5DLLM2bmz+s9W3i/6aoHo1gzSEvyHLVNb/E7KaEOP0GXmr
	XHU3xZD+KhtYOZOORQcn6aT2YyqzWdsZgz8zUGcN0Mr7BNlYJ69rpCcwcXyHVymi
	1dcoeTtHPjhJ8mM9CDc+N5Pwk4CNNRwlwH47j/lAm5TD9NLzxXhx6xSQMf8bk9Ll
	czVSD7iQbkq/7pPIbgzOPyW9kDogIUV2m4yeaQ8q8e8WQn56SEtODTV0TDJke4Kd
	LK082Ff6rY0m7qprldpP3w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanahgbw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:30:12 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOiSq108408;
	Mon, 7 Dec 2026 10:30:12 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011011.outbound.protection.outlook.com [52.101.57.11])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdqc9uttn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:30:12 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bGJOE9F2DJxA6rK67x4EHMVmmrenbP4TshQkaUQWCjrwRWOuWczKv+C1qqRZEYA4NJ9oUXgY/JrZI45qAMp4yDsQDvAnzocCJCcnIKdTztTO9N7WuP88tYU+J52Wldz1QVT2BbjU9ee8ddC3mrh1WKRG9L+aSFWf/pPTUN28qlKt5uc+pTo/D67LpX85h8Fj0x2Lz7ugA1g/4H+buHyES0k/esuHss/g4eN6w1YOJNkiYGo14DrI8EuIwRxsebj7msfrm9Qw7UkhIeVh6X1eQPymAjYPIqygiptNsLnLW7cAgVx4D/s/qvms7YeChEMWK88OxK7OsmSWYKmYfQD/YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ib4snWPfpQbNGQOING66KsBMZIxAqutw/zH1Pw53a/A=;
 b=LW55tsZs5lsShA0QutbbWOg3mfa/sV+qeKE5OLeJVzS8EbV6/mz/ov1Oe6piZhGtCkq2WHmAwIKMciwnUXVd9SfWjNsdOlSoPQO4y5K4ghTymJgO5xOFH10xoBO95DLE3tkMZTVqc3rEtj+kM7nmVNqmDdXLaFohnce/2DRDBGUdkeYGx6ckzA0xVMEmL235BmQ1RoFQmFeriLr4vvFziy5MXbcAwGWdpycgESI4zS+2Mw+W3z+fIuIA8zjdE0uXdBOgUDr7PEe3OJ55mwA5ta1FG/CZKd3cfM2o73gk3f/aMFvVt/EaitxCaoxYXac2yd+gVLtOcS9neyHLt37jfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ib4snWPfpQbNGQOING66KsBMZIxAqutw/zH1Pw53a/A=;
 b=yXHzZmfn1hdqGPRO8Ovypf6p0huKp5OONo6PM2f/RJERXV+UhgxVMYCzH/3pRSD9uFuCdby4xxmE3fu9WXkufMPrn/zxx3VHbYzfxQ357WoxA3HURZ1gwhWfvaliX51+dpgbsLPFWatXdeDVZVglac+761NX5nRJ8TnzNck8+6s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:30:06 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:30:05 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 12/12] ocfs2: use the bucket accessor when restoring xattr search
Date: Mon,  7 Dec 2026 15:58:56 +0530
Message-ID: <48b014778952d8a11c4e2591c5c89ebfcc641eed.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0019.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::12) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: fa017c3d-bfec-442a-e016-08df544d0f63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nffhjIbdVJ1Zz4HLczK8QXKAedchQ/PKpq1UM4+Myke40U0JT7P8/876At2maHrsDocdIv+9kVzu31xc4pE5+PWRECKBkIZ3IFe8OnZdO9YMwlGGhqD2r7i0UzjpwX7UtQBxk8Xjv9HSGxmI/d/2NHbfnPXduC9lWXMdP5R9lWCXL0B+m76iWDZc4Oeve3AZASmlBwKmfmm292dJCMCP1zoXPhyZaeq6IaHW9hQjifuqkTnYTPE42osRQdS4RWHHIkYukWdzrcVtBexvV2dJEyclbHm/AdDsPAD9wns9Rfjwx3IwRhrL4q5tXmNvP5PEQzu2e8VgZvA39iArvXkch9jpo+zxPIh/DByj9worqeRDX9veneF2Psw6o3Fsjm7RwRugr4WdgGhT9HjNsh8xvfK9zpwriEUNWmNwp8OgKryYMEHqcsgAzy0868ZbYv0X01bvvHJe1amiSNcznbH32Ynuvj/1rVKyNDvD5q3/eV2My6CvtFcTx6uDS6de8k1yWKVp1UHaap6+8Hqyau0p1wuQsvbe+ydYLnYcx9x8Y+aZIQaxYj9xpYDLweB6uoZcpoEUujRhI/urJnmKKSqCLMcx6KzKnsDtP1tWfhR0qipG7odIHg8ZuLvMmiFZqtij/rF76a7mwKkyTJY449/6HXzsWe1akDYN8lM5SDHwhGc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5GPKeYXxaVaybuHZqlp0RkAFwgQ5UHsBoJyUH6hJ/1RL/gmI/vkm6kVPQ+9T?=
 =?us-ascii?Q?Vryt9gwioWQmZ/NlQUbFh3CEI7sxckuLds1wWrkW187ybQui9bVgi5+ANh4e?=
 =?us-ascii?Q?RemPTTnEBocZoidM8MuE4FhOqgy9MtytjPsTF7+3txt9eLutA2ttJZhB1cb5?=
 =?us-ascii?Q?rcZnceG/zRRnwUDkuSR11MZnDKgWznGhQGqnxVuxxRwqpI8rN4R/oAXDQXLH?=
 =?us-ascii?Q?0HIDRMqorvoDGpAnKaKgHZS3PLuI7m/3YRPc4RJK688WntXORsZNGdjuCuf0?=
 =?us-ascii?Q?koGghcbg3bdVbB/G0WIw7gEiUlKMprxsBowHrd4H6T6Hel2qeDbN8DA7ojgX?=
 =?us-ascii?Q?X0Ow9+hA8dipDP3CW+ZW/ykirXMsULjPsbaAHmXbMfgEymAibnw1/Q9WIpf8?=
 =?us-ascii?Q?xprKqFjkhzrixA3YX+GS1qeeP/qVSbk8jgVKi9erm1HPIGzWUAfPTEcMrQ0L?=
 =?us-ascii?Q?GJRPZ9wU68YE3NGUmiKrPbVw2HE+AkTwmi3jO3WMbtLarikc8yemLdcyRo6A?=
 =?us-ascii?Q?iw1G7sR/4qupnuOKsJlFhTSULt8ValG+tV7h7SW7lhKRb+RvCG3ITpqS2ksw?=
 =?us-ascii?Q?9TpcT77k8C0smgFXi/S8UIoOL4FFsteG5CmrdifdTKBarNKPDUoW7HqctQSZ?=
 =?us-ascii?Q?fxx6HtpBhi20ANGSGwaJLW6LE6N8eOvrUnMPwDz53hzV0crM2EwYKX7p3xQ/?=
 =?us-ascii?Q?q8lBk0dHSCsL7USRN9jz9ewwo9B0LPhvGlesXM5MBcJhEZxu51zYHdUL9kjw?=
 =?us-ascii?Q?B1u+dxDVmxRRFtehr0Pvpzrd8vdEFWbmELPi35bnYuqYc1JAVgNDH+Pj6tS6?=
 =?us-ascii?Q?zN0pMSESxQJBjf+ECbvGKzMOt6vZzOVe6v9lMVkDwSDATcHRM8kmAqbQE+2t?=
 =?us-ascii?Q?ujWIoRzyznDA82jBKa3YI5F2Go03jn8buc5HNN4eoHv147FueG3IQyEQaPMj?=
 =?us-ascii?Q?nOjf2i9ULFTN757F79fm9/LwuyiG7xf8t1PwmZhX2IfeAhspyjtzhY4lKYxU?=
 =?us-ascii?Q?ErNen9ITowkUwonhqqZJcNRlqi83rOOuLWPCAhwgQ1vgmeb5KfpgthbjDai+?=
 =?us-ascii?Q?axC4qtVN6iBd4rPhiHh6S5svt3nW44Qz0h5GpgtSwQxm1Ic8qF6mQutANcba?=
 =?us-ascii?Q?btkr5NiS9GS0Tz/XrtQqSlML5jehF5JA5UiNvePeP/fOFHuB8tepwzbxd9tX?=
 =?us-ascii?Q?hqtPb+5dStXqb+Ksh2OHWhgugKjQtGmUHCj+uxUUxQNF42sMB9ydiGpL7hil?=
 =?us-ascii?Q?3xJkQ5IGyqzvKLeNJDDdnWsDkRm/NAsyJWw+Z3zD5qb1u36PkMvWMvalDvlD?=
 =?us-ascii?Q?Vzrgum4Y2YK6fRgw5vS6AU3TH0fUdpk8C94n2ilNtpxfG6e0ek74tnKAB3Z2?=
 =?us-ascii?Q?TDI32moiC3z4Zow64XOq6naXwW36zaI2iLj9FXuGB/R6T12CUPbSZh0IsRvn?=
 =?us-ascii?Q?VEpz6BPznsMTIx3o+vhrBsIJRDwjpDcf8nvJhUXBZkUrMtKQRhoUNvVZ9WRW?=
 =?us-ascii?Q?4qnJvHgk9Zm5uw9/u8rVOhLDvsHC7xMy/4s2SKahMNl6ZEJA7nOYWEI5bOq/?=
 =?us-ascii?Q?sGEkkrsp0X+PYg8AczUpC43XQGpxuFJcq0kWNa0OiEf7VjF99tUZUG4maG3a?=
 =?us-ascii?Q?XSDZBdzh3p/aY4cAFsJ2YwD7zrdEvfR2WlyOP+iHMn/y9dsf0sf7/svaCh4k?=
 =?us-ascii?Q?tFlaHgAc4hxR5BD/Qfzm8udIOSu2vswvfs522bFVFdPzmJnYz/q+2dEgOI6j?=
 =?us-ascii?Q?0cuKufP5BuxvAwXVJbh6AmBmpcQaoTPKoUvyiChGpf6IiDSIZ0NI/5+Wzie/?=
X-MS-Exchange-AntiSpam-MessageData-1: rry3hBTmHgXhbNWK6qpMV7DpZCYeVXvXKzY=
X-Exchange-RoutingPolicyChecked:
	LgKrj6MH5be6VIAJkrmPfFjlRD4a0I7YaNiuVtMirqTNCS0GdqFYI0PBGrH7fvF4Zf99imWTKxbuPnw7lAGXd9MxVSPYP+xxqST45QZZndsTx08GTon7ITioVH/SrWkKJ4ttHFOPy0jbZnb8I6Ia3S9oex2tkoxdbpp0yYHYVzWgqPNQHEYwj6+IKYwXYsCSFjb5hKPpFIg47XObU87+4cmxknFqOnDMVMMvdKiazwhk5/x2HIghLxYgYkiZOOlL/sms8qo4iIwUYSiSFhUIHAbZBf3qJRJvRvwf4a8QJZTJg+ysDuF5sY/0sZzdpIz50MNJhqzWM7klPOWFrbrwyg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VXFVEAtX0R2dvk/ykwtbBmPLhvfF/2bJ5BcmX6DPZPJTuWrDSgGXMZ9VuywI9m/se2UK2SZYyYOV893bLNyvDuyz9QOyVI233EPA05IYs/q2CsKhOA4Jj9vfQ8kzVAk6toqBup1N4hAlRG/N6HNqwNWfTZLv7vwdvBGOvKE1fSkrlAEqj9vgFvj7CQIKfqUqkRh0K243VWp8xMngIBkkRtvupgOLpFm/5FKIpfbUjg8H5W5TEpL9v3kXB5jSDEj6Sq6ZDVODXoeF3qOTw3HDbrE9SpLVjokgoXJdRatAik0e6UqS8bZRPnpagsRf6oKwmUuZWHz6b5l6CyU1nUj13YMTCxMpJohqFyQ41exhB20EvxwHi/WGJCMhECBUe4PBsF6QbbpdRxRA7hCBmIEBBMR5X1khNpc+LamLG4Cy3ep5+JsHyn3cP5YXXXq6P/2/T2Q26kDQoW/M0TA1wleOCexh1URUctE7w8aAvOqLn3x08y/5uRJ+mYXNPAXs0l2jV3rn4V+FIUBdH/oXWEUugheOX6pDwUWBxljnNLU6IIkz+3APsOEP4Pp7EIyu788QTAzXeA6Z82CBmfM1XYvMu415w3ZW1M64lDKi8bzqceE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa017c3d-bfec-442a-e016-08df544d0f63
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:30:05.8877
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jND7nQhNu7vovmlB+D19zow2OSFc2hAlP4IfaCXT2An9vXTDVHayEl+Ilne2KIqf8T5qlKIkVrdSmI9NNCne5XKK2Iuq6iZFUEEm2mR8rpM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX5CMkvfBKyVi4
 wzyyIUYWFakugVJC/8Cvb8dxP3CKjj0+DYmVoUtjeY+VfgDmSxHqt/SjnDx5tQ/CQJefsvjY8hA
 bBWVlRJxbi61JuYowqhjlwS+Jd6kirNEePpuetJKc8MT40fn1NL2
X-Proofpoint-GUID: kiuSIxAO_Xpympz21sVJ5jx_39EdKi92
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b168ab4 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=hFZ8nodPW6Hbl2LkvtAA:9
X-Proofpoint-ORIG-GUID: kiuSIxAO_Xpympz21sVJ5jx_39EdKi92
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX+I7OGmrOqwZc
 QLBZMtu6+jk8RzrwEdw3n/2slI08XYMLmhNG1pQk2X3w9Qij7Kn9rz3vxxa/2w6UCdBiaCOKbTg
 qj6ki0r2qAGbQ69F22rvgTpaoPkxPrBYILs1Eeq/f3HZSgH8kcDOgb3EydlNn1OOSPEUlj/OpUX
 ksdsXt5YJNZqWmi32U8E3yqGtK+M/Eoah9meffYs+VmNijyolbXaW9XBo8lpgO+jJvdljcwemD3
 V7QwK9bmtq9ayZi7p0/u3xyGr6IYs25zcKi6+AVsaxliWFj9Q7GqeJwoHj+af+2PXU+cbu4/LYI
 JwCFI3sw3Cv5NJF0uTGiTbfATSeztiosfO2OVEEI7pSpp/etlMn6bSb/EtX090q3153xiUnRCfd
 tWmOljdfshdeohM2AQnWj2dP33c6HZ6wsDx4znN5pNFsMdW73OjR3rBNKhMYhInyDohuVuu+CiO
 83A2PIBC8wqOPn3yuQQ==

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
index 5d9601ef9bea..4030aaf7a4bb 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4913,16 +4913,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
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

