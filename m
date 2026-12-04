Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385975;
	b=Dp+Lq+XWX/tTE0wEvxMq1NQRVis5xiaR2D/scKrLMXctMdQSrbEXrocrCklhVicWkkaM
	 8g8ioc4GdS2emNejZOuRXfPcr4Vzi54OPfVGEeiC30+V8gWPpaKh2eROEho0+pBTqY4+R
	 myaCUp2NWvfiTzpvIBgYYKeIdMFXxyjdOHdkbyfJdG/zA/Yn31uveU2TzFh+9iqwtqF4C
	 9vV/q+HJ50aYGfKTBng7RDXgurCGtTUe0T4uJzOlVAZesRDTMkUZloQJV9Eyof6GJyV4h
	 I1EKoKm1X3PoKWY8C+aieJB1OeW1e2DHx3RPw8ca2G4groIssx13UojJo0SuaHBbHEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385975;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=RyOQat7E9RI3CmpHB8BAWD6oJW/aWqlss8WqHvGPILg=;
	b=z4AEXfb+N9zqtL2GPSu10JFO1yq0jS2c3FSvsowjs3JpE9BvpRS0B4MV9Ab9wZoB29Zb
	 F9FuhRZ2C/VKa1N/s3Tzjn48Bxsqnpa+1pknxBb8VItg7DxqS20WfnrK9xm4SHMTJKf/6
	 Bx2w0zGqO52GqDxHk86kIpqvRyShLWHhuynP5037SFGQRehATwc7yJNiE83dF9AVMb96e
	 /PiQrvFBozJ5vkjLolcYGfO0QLXb55Qz5UA1vtmYdn+LWqEgh2LZdCQjQjCZXM2JjOEhN
	 kRTyMAL5SFXGXtT6DqUkgxH2pzg8yEonpUwLEClknsJDOEDDvw1FbfQFDiUhs5nPMGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ovDbnVgq;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="w4cy0B/s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFE0606A322
	for <ocfs2-devel@lists.linux.dev>; Fri,  4 Dec 2026 12:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ovDbnVgq;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=w4cy0B/s
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BxRI52241039;
	Fri, 4 Dec 2026 12:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=RyOQat7E9RI3CmpH
	B8BAWD6oJW/aWqlss8WqHvGPILg=; b=ovDbnVgqVec9abZm+yu04xuun+8KVtyO
	+ag2703Lg4jok5cYmTlE1Opt9y2KSUlrF3Dc18aeDNwzB5u/CUpql+q0NHwSIezQ
	oQhWMLCP4UgnROsUQE02LM19Dm4jPkLPgXKGKE7Dzhrh26t50PI8bJMxK9eQpd5F
	TQXPtFx7t0NmFsxqzaCNfVB+FZPnNBvYiF2I4soSKK99QgWi196XKVkM+ZNjUFNl
	iPQoZ/wQuizgCQ8UWaRl9gOX22DfH3TWp42SU3N4e1CYLsIRBN7NvKxCxfycde7q
	JdpeOhrtJr2BlTYEC6xOuzN0D2hZ3wNJ+9ig0YpQoumtXRa6ZVkqWg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jbq7r0buh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 04 Dec 2026 12:05:57 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIoWp4069055;
	Fri, 4 Dec 2026 12:05:57 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010008.outbound.protection.outlook.com [52.101.56.8])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jbu0km87s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 04 Dec 2026 12:05:57 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OUTBJlx6KuYtlIFHz8+UFgPuFLUdKAxm4PnZQ1ERRdPFMiMg+vDoTpRig2Ni4N07ZfYPY4oSJS/lZC+zXvrYdc01cQUQV9w7IuE0t5g7Flyg7Y+e1dONjReO2tkNtUwMx23bIdgcO3ieDSqIq4QY9HlLcFQ0jdvLgkQeVlqCkDuvTcEAZbgsLwTbkwIO00T7uaj5J9U/DW5Got0x4SIxZ5likLMkaytOOCrCDPKRCCos0rM9aohylVZF78wTa3nvQMC+ySjthyTBTCYsMNKnL69wYdZY3RVoEhq89ZGv/rnKmsqhTw4+oJhW7BkIxhM2rs8++jthfB4cjoxPcVcvtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RyOQat7E9RI3CmpHB8BAWD6oJW/aWqlss8WqHvGPILg=;
 b=ZsZan/OZTODZ8kOmz+nMGJAc0Ov/v93qT1GpchbdoXTxvRHPYps/MC2XQcdiWM+b5xEIp7rMd94jB9LVAEyoEUdEU9a2p+JYtpOANuQcGzz7JA/NO1rYy8NHai5WKT3zBJUl9leTyf88FMEh+4oTAObcl7y3m9N0zY2X8UcfBvl02AgBshxfiRC26JCgmomkY81ndAXvyq2h6UoVt6Ou7uDrWdLDOcYsubzyuWCYFnldQ3V/YhURPl9SAc2Z2H+G1yFwRxNHijyVaJMO90kT5B3pEQPRATwtWhi3530o9s9Au5ENvtMFHhrprnyUxTp2sDCZs4/zD9kGyV3kxXXAHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RyOQat7E9RI3CmpHB8BAWD6oJW/aWqlss8WqHvGPILg=;
 b=w4cy0B/ssJLS38tQe2kl1/YVtfafUzJ2IO3LTvi0T2kB4H5tsv5SrZOfV4nRUlGqjcRDPp1mm9q7VSGwNGScoBur/6RoSbHHOtYrLFymm8QCicqNH0iE7qt/1hZ/70ZgV6i+TmnLpSk/x9OBwjQWzlqbxH2hhWEp0qkry3zni/I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 DS0PR10MB6221.namprd10.prod.outlook.com (2603:10b6:8:c1::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 12:05:51 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 12:05:51 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] ocfs2: use the bucket accessor when restoring xattr search
Date: Fri,  4 Dec 2026 17:35:36 +0530
Message-ID: <20261204120536.161006-1-siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0003.APCP153.PROD.OUTLOOK.COM (2603:1096::13) To
 DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7)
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|DS0PR10MB6221:EE_
X-MS-Office365-Filtering-Correlation-Id: adf8c75e-b895-4b63-5f9f-08df51fef0ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|10070799003|23010399003|366016|18002099003|56012099006|10067099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261009223027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	oEYhPVY5nzg2KHh5GMLble4ob7ab/7EoV9utCnUvvPsdzYCbaFzwWeBfXJQ5ylRcu0rT+GtkbIgMOmpnJp7hbehJ8oG1ga+ul14B43qZj93Pwm8QPxWaPOqXcyRf/esb21v6TxsOXxhoKAz2VwBBDRCcOldV3MRS1OMoiSnQ7uX5tZ2yV8b2ZHl7CJyG13sOV72cZJTqM9yJaz5fsIiL/WBDM3PaZFb7p8ut5Ff7wYxTuTqCdG5cFzxR4bEj1ih5jFKj+FynoIP61GJDGywJYEKjRkCk8TkYXytEegJUrsMgZomcF3TOleqdjhKCv+J4FBCC4epxQnOUec8TQX4ZetjxnPWGfI/xaatkNdr7EKp1B96SgiAEiiB3mINly6+/+tuBaXvNPWa0x1vqgTnFmJVPEVEVUnvY9395MtpV4bZp0Yvczo6zIJSRef4zvtVUi2W5l7pjRvv6dGcMYsKQ4eMACF5ktzzGalRBJzR4OKde24SS2pMmcg4sVsidSovWDG1T1o3P6irf32vtFsW5rsB39kRuTIi8P/7V4oPackZzy40fohfy/c6wq4yRDn43v/WfHCz2o14rgh00oBfXzN8Y4QEmOc+i4+p6FPapGusuSWUcCMPfgCC5gnfTIa+XgMEdmO+s+AB529HHQnvEecUm/0A+XLMV2w77Tu1SL4M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(18002099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PkbMayQbpKq/o80j50014oz04NnruSbMn/V0ELNWZ99z7pDUIjYImtRYGY/J?=
 =?us-ascii?Q?s0+B1NhjbThU7OKopodT0bPQhRLCiF35wvQEzvriL+QKTL6NQxMysMG7/EbW?=
 =?us-ascii?Q?Jo6uwAZ26Ym8eD1UXaIx+n/6NHZDIlkTn5a25cURZgtpYeUG9aA8ILZFNdsV?=
 =?us-ascii?Q?sELYV/DEdfH8WCuz+itP9Uvw+SEn9Y+T8GFfLKx8sKgcJlGznEJQBQI6qpSd?=
 =?us-ascii?Q?60vCVpzr7soGwdJ80q1RWiGpUEmpDK+rVlCmzptQav8gG45UohWFTR7r1AZM?=
 =?us-ascii?Q?g1Jo4lYDCCIk/oqR7aXwiDlmyVR9e/gAMRqzAv+45Ahp1/ykrrc3tZGEXCsP?=
 =?us-ascii?Q?BvoydyzGmfe4rbCqlhUdYG9EhRGg+94JZC40270fYoPdinemnxFm9CW9Wxzu?=
 =?us-ascii?Q?N7/VlvkFYld4hLth0geTC60NpgdUV68QTDAmaNV69+WMO7kJHFGruBDmk5Pr?=
 =?us-ascii?Q?2aNNaUvRRkIq2vzciP6N3TGS4rNUetQhHosV9p9/occVg5eN0kzuXK/WIoNW?=
 =?us-ascii?Q?w8Img/w+6HGBrDMn4iSnl7Vott/jXJ3iNwI8HTzf2qB0tdx/+Y7tZeKuhWEJ?=
 =?us-ascii?Q?mMfJMOuPIGz3fhNuFWpwWXp+v12ENfYo3rboMkY4VPTd80hzNZws+f3QwNUb?=
 =?us-ascii?Q?/2mBWPJteEmCAa3PIVlWTXqB2GyMrrgqWmPeZlUFRPspWU0sH6WoT7f3ppZg?=
 =?us-ascii?Q?uTL+Q3FkjXLNMoiDhcSoYo3b1w2i4itd2IrMh2RkpTCdgImtS62gm9m0vFed?=
 =?us-ascii?Q?2TfPjter4B6yeg/IkAudG1E+rkVIkMp4uBbuvXhQ5FeFkSqFniRoLuzMrX+F?=
 =?us-ascii?Q?p2DGk28oDgsrc8CD2eTJcyJXRB10qvgPiLZMLGU7e4WmDCGtuHh0sINtbT82?=
 =?us-ascii?Q?W3UXtSlUABuZWuDkqxKkE7gNhE8EKx2fdtf8cmzrkg6FTiNiFt2U9yRnGlru?=
 =?us-ascii?Q?viOXImPG6BRAjVAeSsIUf4U7qZ5STU/FCl014vYUih+4j1T0AuKNk3Fb6z1L?=
 =?us-ascii?Q?5V6DJRmknLTVkEB7ckel+rwmiUvPYpzwpp/On+AXrGuylJ77REHNNjuk1lvU?=
 =?us-ascii?Q?X2dUtP4mXTk6vQS6M3pcAN5n4yT7hLz3MNuaY4Z7XHCC8Z/F3OFJv86oOkTA?=
 =?us-ascii?Q?GehCTdOCH1jt2SzzuNR6dynZ0opG6hpY2aNRfzti9/JQ57k7vGwE1f4YD0f8?=
 =?us-ascii?Q?gBImXaGN870z4DaxfrCvHMuuVtFRw38I+2yTZUQKJ8vOGubbZnLntoyDxs8G?=
 =?us-ascii?Q?0Vbt5vzY4G2aRHV1CxmR0IMhvWcrV9jS9Q/eJ6FAOmIckSl5WlAY1ModZZ9X?=
 =?us-ascii?Q?LDv2NyT3EkDnvzRx6HeBlvjNXgIQ6ScmFcOicpYjqecER8Z1TET7twhFMJLs?=
 =?us-ascii?Q?c8/T1wMNCbAH4qq/Phie/Pl4wiHvFRr94N7vltcXZGnR/0qw/d4xJ3kUDHZw?=
 =?us-ascii?Q?oAaTsAFsbQ+MhnAa7mNxaFp3Rg+wMcbEbk062KPrHSorW+NvshVu0mCs9s1k?=
 =?us-ascii?Q?lUCPlnyoOJtDtgLMDXAOgnj8SrUZf7XgQtx7sUzcoutkzMfAp7onS3qifNrq?=
 =?us-ascii?Q?xmP6MZjuGtcOnkL2Z4pAhdbeEqDPFLBGH6OfVjKyoxvHYzsPzULysBuB0FFZ?=
 =?us-ascii?Q?3IJL0Hcg0XaIy7JjBlDkXVd83d3Dk7j+/52x8a4GZWx319P4JuacsSpz0ZMd?=
 =?us-ascii?Q?UuDjrxqX8JJxr42hA9R+dvxA/LR0Lt7En/86AmBQqaRe9MhphQoiHndowvCB?=
 =?us-ascii?Q?VO10defqVRSRmfeOPM7DKE2e9tOwyogalL8Bde9TPuTMV5GhYdpddyKkBwIt?=
X-MS-Exchange-AntiSpam-MessageData-1: hbwzJmTja/XpeNiUijZY8lPcLKvE6tkJ+Iw=
X-Exchange-RoutingPolicyChecked:
	Uevv9tMh5HYp4gxllWMUt8/2HVH1Rv+4I4Mu6UzSE2GkTh7W82yRVmNXIvMyL9C6GQXrd03V3y4cfvuSWYgtQWfZZ77ps6/xJOn/3T3VQmfNceHLeg8pDRPJT0M1otBrw6pI1EmT2tc8u7LDky9lAwq3NruD9We2gWUi79BP9YxXpomWiSDDJz9MnADQFofgj+0YQdqYwidKQHQsrIJPOtHTyDtI61wgkZTz2VyVuPIyYkZlWNc98uosXdP9uP1yF3MB7hpWf5VNOjekOGGMfymx8oqtGcyb3GH/T19QW3JsyIWGiaqgIBgpAB8X+USftb1eA/kZygCyglkXxn110A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mpIjHF+h/u8zx1LWGPU98GKPU0VGZmnKjlXdjRocrfVGquOhywpH5PqjTsrTbnMzkHGWHu4gcbBqbu5kyI8qwkTwHABdAH/m9C11w9Cps1D5FrdN3ojjFLjh05TsnT80YTyAzCOnqOlih+IC9n6iBV109hsIiKsvv2cHw28TYqpS9ZdoyFqEJSZ6xZMOQw93yfy869ANtRXJkA50/nusD7ntrdYUUNqnpAw3JOfQ2MsV+sYz9E3aW2VWbaGYoq+g/Qg/eycZvFAihYSpL6GBNUv3iEAw9RyFBisN3xWU0QXXF9UJV2aG+r3x/p/hylkvB3h4poV4VKVZE1rDEzBEBvU5qaz5rN7VUivObw/Q8blWbKJZVJfE2E3S2hHWcvkDyRN114dPxdZgZRbiIYPkNX/mnzQ/eYhAmZqEPMNizg4lSdzOh0JjOC5AudKJvuuQ8MGRxKighPsmJO9zSoOUM1+pmHQTiJWpYBgZrFWo35buaczFDfFjwDH0WLWCEeIUTCh68jLbdwNIulznMqzt9vPx/Xrr3uedFl8Qo8FjYSPg0gYfZzgCyjVENFY46ctpxxAhukmzEBppOf+CTH49OvusKzRNQCz1Kkd5EmXb6R0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: adf8c75e-b895-4b63-5f9f-08df51fef0ab
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:05:51.3070
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V0Dcjq6cerdeNY+dQj9DXBOHa+ZDwFFVBr7lzYKGypSWfXcWviRLzTm7WgcWzGq4UiuVSDkNbrLE53eiQcfaoqO4h2aLcawk9XE5xsR4Gus=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6221
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 malwarescore=0 mlxlogscore=999 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048
X-Authority-Analysis: v=2.4 cv=Ip6L47/g c=1 sm=1 tr=0 ts=6b12aca6 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8 a=DDyhPG-L5DXCVSisv_kA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: 28ckIcVwuMGBvyTv2g4LQLWTDeXi8stW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX/9GjlDTyFerI
 FcfTJ7iD+XzKJNPVJQhxydSIGmuh4nLnW8dlm6ZUyAqHGDPnUicaqHiNkQfMKU4AmfjY7SeUOSF
 /hbGN8PoZtmrnsAFTLLy9ZeUhkCDUTl7L3AjFOtyfixgFD2N0jIr
X-Proofpoint-GUID: 28ckIcVwuMGBvyTv2g4LQLWTDeXi8stW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX1G7QbxbAWBlI
 TQ9UKhq7yLqr4Bpi79YOiWjKtSXbUmdjghWxai4fUfoHs32CYUsKMA17Ax/32QwG6CWoe+Iekyk
 hwDRK4TjGT+EX0riUHlg1Ax1u0d3hvU+2nWFduzOr8FSTP3WCJqqYnijiVmgTb9Q+g2YZiLaJJu
 svPNpSi9vDjXisDI4Jrt11RnraV3K+ESYvpWMjpRn+4bXpYH/SAsMewfYSUiwaIl4ZZq9SdceA7
 /xCRGz/Y4myvqwbr83XHA1Oe9rwPOqIrfi0InqhtrLVnnrncpNO/rEVmTD/y69wOZwmIK4rqd/Y
 x5FjoboCIUV6vadnc8saBv+kuyp7fzpnmCN9O04JyTjzWWUFlhtjfShB8KKle5K7oeeffCp45Q5
 2zkJj1cVqyq/Q57o40zmiLoRrKuBs7wHQZDTqVmSU0/EcXIcOCT7R4cj9xw7bf+/NsFV6tb0076
 RRbFdsqFYwnx6bLrjLDhFGxCrH+VdTbbMDm7F9W0=

ocfs2_xattr_update_xattr_search() compares candidate names using a
bucket-relative offset from the first buffer. Cluster alignment keeps
the whole bucket in one page, so valid names are already reached
correctly.

ocfs2_validate_xattr_bucket() already documents that the entry array
is contiguous across the bucket's buffer heads and that cluster
alignment keeps the whole bucket in one page. It rejects an unaligned
bucket block number before accessing the entry array. The conversion
adjusts each xe_name_offset to be relative to the whole bucket.

But "stupider" AI models can trip on this code and complain about an
OOB access because it forgot to see the context around the call path.

So let's resolve the offset with ocfs2_xattr_bucket_get_name_value()
and select the corresponding buffer, matching the other bucket lookup
paths which also operate under the same guarantee.

The original comparison adds xe_name_offset to the start of the first
bucket buffer. The accessor divides that offset by the fs block size
to select a buffer, then uses the remainder as the offset within it.

With 1 KiB blocks, offset 3172 selects the fourth buffer (block
index 3) and offset 100 within it, since 3 * 1024 + 100 = 3172.
The bucket's buffers occupy consecutive regions of one page, so
both calculations produce the same address.

Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 71e5986bafaa..ae3743e448ea 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4794,12 +4794,20 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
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
+
+		if (ocfs2_xattr_bucket_get_name_value(inode->i_sb, xs->header,
+						      i, &block_off,
+						      &name_off))
+			continue;
+
+		if (!memcmp(bucket_block(xs->bucket, block_off) + name_off,
 			    xi->xi_name, xi->xi_name_len)) {
 			xs->here = xe;
 			return;
-- 
2.53.0

