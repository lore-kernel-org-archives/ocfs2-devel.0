Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458200;
	b=Qs1JTFZ/YyxTIj9x1U+/aJsavnetI+jhUhj9A25wCJ7Y3PQ7WH5LOg4VWvnWyQVNvN1d
	 t1Z+BcL277Gpp2rS1xYMoXXkt3/anYoz4rdqfYxR3QDst5dJ94H8HoTauFSZmdp+sJKUC
	 IGWIAhQzscq62qx8FZRnINkK1YK1nG0WcGaNJSM8SSiGF5vdYcoXvLbD1fZC/EmbIUMtT
	 kSirRqkHL/PbmKzA4YpXIey7ZTJ1gp+ngGPmkfqNBV6J9GC7A9rI/WXcih8LPn8x+zeZD
	 WELqi60kGJqKQ2TRUUCO8Fa5gpSVcrudUcw9BCQJa0fWbZtLwzu34iJoFTQZj3FICag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458200;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=2H5iTOVEOy3/p0A1K9GSsGl853OkO8b2+THc+oqbY9c=;
	b=SN7wUdtC+WuNwGyP9hqSAnj0KnAyTG3+GueZhP/sBK6nzpVqr8CxuXg7q/UDLEpYtNeg
	 r1TL9DUooNsFqEbef8tatOhNCj0JCPrMwpUdQBofvjcob58mPi1xiBG+S+7g8l8AVlub7
	 7YWdllj0CwBy543kOZeqtCELmWwfd/1x+El2cZKCAerfOJtcMg++bF0qi4735iQN6kZvG
	 AS3BfLn1/FncLBgH888mx2hlEYw3FlI/M/4S4TgeEtmq/UM3M1g9DH4Uzuba7qGe+fYzf
	 0wYgE2B9zCzCWdkdKv3XP2LN5rfq+n+smpeIb7Qvp6VyDYaTN4vdVOdEihlBGE+MK+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=AIiQdeht;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zZ90WuGO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357CE606A334;
	Sat,  5 Dec 2026 08:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=AIiQdeht;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zZ90WuGO
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5802ts2415244;
	Sat, 5 Dec 2026 08:09:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=2H5iTOVEOy3/p0A1K9GSsGl853OkO8b2+THc+oqbY9c=; b=
	AIiQdehtzTtNrrsJJynFK4ijjLkjSzjN/Q0eyV5KYuZX+fPq+X5NhZ1dPwI6bWVP
	GiwiOiMRTeOE3RpWP5fAUyJ/jbDVmcAVYA2PpN5HiF19A6qvpZGXY6ViZKgBa5NC
	7EklrSlckIkaIKMQmex9Yh/IPT6HZjoknKpAJOD32pQxBrsPomPs+eODVQpuRKMa
	NnlZLEo1G8r4TMGfc5WusB6fmg1+81OZB6e1FHW0Mdx9WJtksh/naECGNc292FzR
	NVbT00xxbsMTgCDx1z0NM2hhVlALRdFooFeG2GHuyOAnak6yiOwq5x5SAaI9meKp
	UXEp25w+eHXObhn0awe4Mg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcag683p6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:50 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55E7fI1667002;
	Sat, 5 Dec 2026 08:09:49 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013067.outbound.protection.outlook.com [40.93.196.67])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jc92962y9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:49 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EmfXTgej8Rx9sli7fu2M9BQpQ+KqyZwP1zo+gnavOekL81Dvk9amqgVJYzSd6U6ArfJmSKt2Uf4nLdCNOzAH0+yzHu2nFdvdrfF9Fyac2slLSkgV3DCs9/UI5pSICRvHS9+/LmncjQLIoPj9k04Nm1Msdy8z0XBNECkuasfP4otZZUDm1+F9OtY+ljUCXMVcmeFQ2kcVpTngXHp9NqQ0w5kvYubzcaSkaCh782RYYOhhJ4ndevOXfm/YqswQgx59AwU0l/d6xgcelRc7K/syASqUZrZdono52B1u6JL5V5hIshxFSHYJudJFPR4p5v5NWQk18zCI+BQP9q9unM3tag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2H5iTOVEOy3/p0A1K9GSsGl853OkO8b2+THc+oqbY9c=;
 b=aCtnQWTBf1w+pSSlg6csp7BzlhfUAtDc6q2RSWp0GxKEANk9cFABBNlSAPjJ1BPyLZsdlr/Og1JcY4HyiKPDZOBpAvcYWC2c2D8MEi4UPiE7JmyE0EUE0Fw1qGerD1nDYjm3z+gk6udrWiCBfk/klz6Jg6P0EdMDBwfjYJ0X3ncAAiPeNtfLxPK5IFXOHLYuH8vx6APqcr32zH3TFFf959WR5E0kQvr0FKvoaQI/kUD6iArKG5Y1nV0VN1So3OkUGh82J+CmIgCcnriARw6qozP7bw4dG7TW36jDMloIXGX1DS3WHW0lABSa8GHgMeMKNCWz9+Ev/Q9Bgx32G0TlHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2H5iTOVEOy3/p0A1K9GSsGl853OkO8b2+THc+oqbY9c=;
 b=zZ90WuGONfD9eZFp6maMvmDdEJvZCFUU3/KspeT7y9Oq3U0SbxYx0iJOfSJIz1dla1Y+ojZjeAAIiuXuYRQaj1Y1oNWc50ASS/B/xkQ1ue+DyHBWOEs7UF+usWIHcBLZwflFZgX0yVcxrRktmt4ePUbukdbc2EOm0EQHYvZ8zFg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:45 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:44 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 8/9] ocfs2: exclude holes from the xattr bucket's name/value length
Date: Sat,  5 Dec 2026 13:38:58 +0530
Message-ID: <247b16d402ac637f95bd4abdcc547b4915ef96f8.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0237.apcprd06.prod.outlook.com
 (2603:1096:4:c8::20) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|PH7PR10MB6967:EE_
X-MS-Office365-Filtering-Correlation-Id: 37961629-b3c8-4c16-a415-08df52a71f44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261022113327099003|261028144727099003|261026121527099003|261021135927099003|261026130827099003|261022105027099003|261022075727099003|261021133027099003|261026135527099003|261021130227099003|261022115727099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	GRuqBeQFAXVzAmXw92zknvxhOZDlXej70Om9EcuzQ4Bm0X4RLnpRHrBmQJJbvrpFFCicIh+L6bZukyGiZfZPcTvgIXuF3tKrGcsaCIdt5EfuJOauqKFLbkFE0H6QJcCez2NMLOQwlSnFEalA7jlt+C8VfoNP3Lz+cM7zgnztaueHw9vWom8aEQWli+D2UlfFEVRz1WVIXp3i8NrA6I0igRGIDqAPy5lpRZZeoN22awS7VI8x3mqj+F0VM+6U7LYP2NdLNsgv6BkxtldS3ov/tyCeVHxiWrcf3YkcOdyYmJs4KPV6HjKIXWwOC+pbjLSjQJ/WGjjlxJESos6ccxU00/zYhZO5eTktiGA0ixHV5mDeI5AEhtryEb+mS20f7X+HekOdxCyCEYNkjFdR0SALRn5lyxEgFbShqci1n+hUWMcP/DDWvUfqeKWEaO2yn2hzH4XXFzWES90IP8aTWmu6AsK7VshR4NqpDXEwxqKw35Uxc0dYai2C2RQYepwAHQ0hGlvwJ74n2EAVT2uY4jaci7T9pnmv9FAi5a1Uf8zhZoVVmqjFFX3DZzmPRF9n9DOMv6n+y3NxRmfhKUmDbNWMHuaH+9oHVhfIx4wRIohT4qWYpMndfzibZmWMVjVIClOSilgjn1V6T2N2r7XPzueW+K+4qotIh57Z8novlJCEicw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261022113327099003)(261028144727099003)(261026121527099003)(261021135927099003)(261026130827099003)(261022105027099003)(261022075727099003)(261021133027099003)(261026135527099003)(261021130227099003)(261022115727099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mXsUn4QgPM9cHmey0ngnNOvN9NjCBR4f2xOVsqjbaff0WqpbwQNCiQIF/hoR?=
 =?us-ascii?Q?sZ69RNx49g7K32O2BZ13Rtn+OZUSQIMpFST1EjB5Qxa1d4+IZKUF9E8G726N?=
 =?us-ascii?Q?AjTjUyEhj70sQzqy7d+SqBrKwncRRJjj982JSCB21uGqY+OYxVgxhmBRSoXX?=
 =?us-ascii?Q?Jlxb0qdfcCH9b5gQVUkjCwGHe3ZAZvlnzXOVQiYogqPbLx3AoBF16l8mUIQY?=
 =?us-ascii?Q?vAfpcQPzp+FVnCaeYi1vZnbEqfGsAK2kP8KX+H3Bm+M7Nk4L7+RA7g/QKh1r?=
 =?us-ascii?Q?jlfC3M4SXeZcfEo9LZ3KYI1LOew9ZZczYKUL8yexMiIY2CSWQpy/N3unZLO7?=
 =?us-ascii?Q?x7ajtWkWvLHMXHmd1+ksFVFMs0Fs3xI5HzvmYJ8oAwN1a48EF9lqXRZj0T0F?=
 =?us-ascii?Q?ZjugYIY81TKFUUU7JMiMLlCnvEPexeTfUqy+0I7ORDLPWM83Al2fpg6L8LPe?=
 =?us-ascii?Q?8iXYbmTL7rhX8yyKKzG2G/mFN8PsFMKPOTcpyf4KjhctBvLLpzHalBIPg+gR?=
 =?us-ascii?Q?bEejzBIYY1eSP0hXIeAqPNlqwRZj1w3UIVy0TlwUSsA3w4ZR3I7n88I6DGNK?=
 =?us-ascii?Q?/oRNKy/9wrcD/J8TOTBiWP1OE85mn5dIq/RtzRhj1LEyQVxqKR//tKa6xvBs?=
 =?us-ascii?Q?YNf3nxXrTeqtcuWZJ5jHWgcDGRKjspnlz7/R1+3Qnb10HJ+tm8wO7XNeftLk?=
 =?us-ascii?Q?6ATBxGfGK18mady1eYMbqHVDxytaUvXTYnl+NhAXJPFz7FuoQ72YpvTwCAeY?=
 =?us-ascii?Q?Es7OGR6bY2ztXNrX976BVC5R3Ly2S5+YT6ES4/lWWxu4EoD+FufUtDD4IF0A?=
 =?us-ascii?Q?X9s9EQZ60Sg1szEaWEB2xpTN7n5BlNSslJClY//ebJNOFl3VmATSZmOFKXXa?=
 =?us-ascii?Q?QMUmYmuor+PUHtR09LylMXKmJUlrrIvsR3HWq2HKBnQQh0Lpdq5Ri5Tjr45t?=
 =?us-ascii?Q?llMMwmKlrIaoBxPRHFqaW3gyfgXds83IAFvE4ZWC8SMw8BmPbLmm2M8uFZ+l?=
 =?us-ascii?Q?MN/W1fYex38jYAmozop7m+v92ZUdUDaP/4ggvuFWUlBvBauLKeVu3QCg8TMh?=
 =?us-ascii?Q?i7+mrlxfhcYJJgYj4lYaLUYoZ4PZxwUA41wC2hQ7kaTg4+ytxGQTtpMIn194?=
 =?us-ascii?Q?LBtuc907RaGrxEn20aR0d2XDXl3mAZM8DBjFL0+l8//ZuBrafIqF/sBTJntO?=
 =?us-ascii?Q?gMnEYeapIQ8xV7RArHd6d/cKhmx1X2gpgbiiYKB/K1YYhOyGB7Y3JAaMzl0/?=
 =?us-ascii?Q?bA/A/zJpApwRPTHX+1CV8TwD3EgFhQ7GjIQGYajaYa6cm5j1C+T0GWERNXTn?=
 =?us-ascii?Q?phYroNWWzPyLgmsM68+A5KkkuT/ikDFoTU2pvRgtEhT2JDlhx1ldqxteuI3Y?=
 =?us-ascii?Q?yrYPL1WEhiQaV30YPE8OYfk8eJcn/wOgOQzNMhe4Y4+hkKSqV+B7aqRMNIcn?=
 =?us-ascii?Q?sRM4XMGvDtaUtYKZ56Ij6SfoUlUnwpHdsHYA0DD5mNvAemvQmU5sdRibyGoq?=
 =?us-ascii?Q?doIwIAWKVVWQd6t3PrJHpcHOHQvA1q6nzZBCacIRwOoFV08vZZadmZBKF7Ze?=
 =?us-ascii?Q?G6IBuXIJ+KBMNUTeGpfyauPF6Wuc69/Zpu3ik3cM5OgNEnkc4gRfiqwp0xUy?=
 =?us-ascii?Q?CZpugJIECTI6MDRapxe3oPK6Bm/ySesfMQf1jl6MA+49MR2h8KzaHjDuCCbi?=
 =?us-ascii?Q?WNNuQmAYQ8n1S7emFwpIk1WBED0fqjchXGBJvf93w/Y7sd8naHT6H1GtAOl5?=
 =?us-ascii?Q?WC1wN+zF+gQRSHOdelDJYtq3Ug5Z+3ctHEOqo7TGmwIVL43d4j4B7nBVT62t?=
X-MS-Exchange-AntiSpam-MessageData-1: y6C9Ns1El49ffIsgWmFZtFaoaqBgFYpcFB4=
X-Exchange-RoutingPolicyChecked:
	VHGwMfKMwqaiQE/YkT4qY56tl2K6Trt6+oDcBTHgQ8hwwmPUVjJIRBqqTsCGQKQzC68ZQeN5+V8zP/BiVylib/EccS4y/ftCTjP5DC1nFXl08YlpfF0TjfuI5P9M0L6MniWqs4BVLpVPa5mP1m4ayDnyUm9gWr1yFwdcUZhSjdNoB1afJ2O8eN7IY5no+xFnPiefvvGjdOFFj6PY/RMVvYycmR+YBMK66wfxAdzqNaecaapjCHwnFAF432Di15YICqpq4k0tVlGY0HqoDGJ9UvOBZHH4lZFtjkS4QHONUOrUZRjaoPEHALyBcp+2aLZxblwo5XrsWy8PkKHq52lCWA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yzDzj7xbkC7TENj/vay4S/Vc+7PFSqsamKp2FT6WBZBZEQ2CAScq57v41m4eAL+0FshR49W57vkcYQsQ3uvPXLEIVq0VUPg0YJ9RA2YC5Bhmif4QB5paS2kP5zr1qXkpob0bp3Ie30I0rtlW4+kzsQhGn9H4twE1ZqWTuKDvHJ0484616qPRQNLHfiWpK8vsQF5npwWMgakbhpatW9Wv1MISImg8QsTbx+E1ZHPme6baTIijwhpWEiYe8iFboAwPgMv8oWxrfmIlSPQMcL2nT/ffGv7+oPuz/0E9+2HJi+l5+eR6L/Qv9vP/JZHYektwE+TiYVvNWu5pA4EQ5QtPSNH+Z0sUdkPi0JAXJe5/IduUDejhnQppl8hO7RzrpS5nsPKfLhq/8ywAHW/FOCBmGc3tHIKATXbbViokjouP6KVEq76U4xK1/lyRFX69pVihNfB0PfMt5xo6Uyi/3sgaa29GHYK3WZbJ1f2sOlyDBaZhQfTfySfmWQ5Y2bX4Z901clwQIYsBVFeTHxTwll06QcF1vY7R72YjZAGV/24EFT2mHfyCq3OnAQ/w+B7ZSfoZqD6b2ssPCKxAqoT8HkwQPDXjPRf4op++QOjXKTwucaI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37961629-b3c8-4c16-a415-08df52a71f44
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:44.8554
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PmcKpnc4vqZga/Gklp565iAO1tHdUEJ9e6wY+Y7AbXa+xVmJsbdGtiaWcEafD577n+jPyUx12SWuT8VdJv+Hg+W5Uv0D30YbyPQ99AXsp0g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 suspectscore=0
 bulkscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b13c6ce b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=PVQuu1JMX3QSB-OXObEA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: 46_w4sSZk1I-6JCfgSgYLmTU4cp3_tV9
X-Proofpoint-GUID: 46_w4sSZk1I-6JCfgSgYLmTU4cp3_tV9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfXzjJPL5OF5Xgj
 c+pOCBWDF4QLlF8j08WYCY54YkHmRRZbYve8CyJHSEGE1pqnJ7H4t+3RMJKSgQFYQKOxLd25RgS
 /69tWIfIXlPXwkYPmvD3u4NYAvqQbmZM3GzQYP/r1rxswkFf8lKrUgYK2xzH+rYuuFADzfdGC6M
 NY1KEQ7bpj0KKtP5DIRUpJPTiMoLcymm01T9LjK9QCG1ywyZVBgFl8wD0nmjfpSz0iNI1+WgW5W
 hDOsreS86IhHlTmfUVw7fsJJAiXwoly0PLLma6dk1iHk1lmh+x6VTYHOJy1wG2wwIOUmz0TGZs1
 K+0znFwBVHTzBSmT9drEE3RqjQzmfVSxeE5TsLWHmBPwjgiaue6pRZ9phBlJ3PcrvCwdamK9VeP
 Cb9UwyJKtxI3p7IVBuecuSn7otJD6iSB+VA3VXk2B5cXB/3PZLNnyG2qCx0xyTXyqHcuzwNyDtT
 P1iGcQL06DdbDtmi/okySVqfFHkjcKL5x4jF814E=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX1sC51F1XAKJs
 bF6KXaBRdKWeczHPVOVikmweqprYQcPQfS1QLjoelx9YtUS7uXWrbQLM9osAzpSKKIXQMPE2mVN
 KruHrghdKeqQdlt28trbsuhVsGV+B+9yy9FeuH9nGgLhB8PA2plt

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
index 2ea5a3c036bf..9f21a0d3ebae 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4713,7 +4713,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 {
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
-	u16 offset, size, off_change;
+	u16 offset, size, off_change, name_value_len = 0;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4756,7 +4756,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	/* Init new header now. */
 	xh->xh_count = xb_xh->xh_count;
 	xh->xh_num_buckets = cpu_to_le16(1);
-	xh->xh_name_value_len = cpu_to_le16(size);
 	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
 
 	/* copy all the entries. */
@@ -4765,11 +4764,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	size = count * sizeof(struct ocfs2_xattr_entry);
 	memcpy(target + offset, (char *)xb_xh + offset, size);
 
-	/* Change the xe offset for all the xe because of the move. */
+	/**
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

