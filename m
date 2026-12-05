Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465698;
	b=wX51C3E8OhfWazL5UoK8kRnbl7gAwkpJpCp2lmU4hhIaLRIVrKDDfysJAnpC94OAUrB0
	 92+cbwg5lZeb5twPvPWk98mgv/ALpKb2Erbu9G97L2n8C/QEj/rZ9URN4UIqvjp3Dlm/8
	 QTawv71VYkNuNU6azzwPkZBelFvpMVgh0JOBBprPgTSb+wr0AW4qUBO0rNuC6fydE/hyG
	 /+MFh25FGqoFrqeA51mPgWZQ4tskpM0iEZzObi6gxLHo4yYJbnpjtcg4M+awieXARn8+I
	 f4ZfmWzSdbPjZ/7LktPXO+n51rMvQLubWRuVzUR8V1OGb9/Gj3lnK2dtu6ZoW6j2AIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465698;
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
	bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
	b=Di0zu5A9A6lEONObBDdvnjr111vtsYp5XE0tV0IcN2wIha4NjuvZYok8ENQ24C1ue+ZN
	 elbqxPpTCmZ0Q3E75okYxRT+I+8T2zFgScr2E0n5ZZF7/yBq7N9mZCTlixPfiB004y/UV
	 Oo8K7ISr5IdMjbM9mgSHfi7UvNcnCSSHua88gk1YcoaZU2eSiJTQvp1UsgCQtNqjCJS50
	 8dXjQVPtrGNIjYxpzVH1Kg2UAc4/t0VyzYwpqTv+hz2B0PudaGJAerYGSCJsxxC6m16F8
	 IehKvBhcuq8rlxEvMCq5+3YIpy040a4C+6QZQBEubfFL1xRQgEn0LQk/+sqxYzJk7oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=kbASj93E;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PrD0obgb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F696606A33B
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F696606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=kbASj93E;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PrD0obgb
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5A0feJ894582;
	Sat, 5 Dec 2026 10:14:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=; b=
	kbASj93E+I1kr0bwE8WF9z3uRmGZ2SOjDcXsJ5mE/ZM5cQQreVzfBHyV8hU01CZu
	gWN89/XiT9BFR7A+fq5HcDhSRB7JE50G8rAP+y2goY1aQXGY5bNCScIrsbsPhrTn
	RsZFJPQ33h+V4SdHK0GbVtrmoGZxEZZdIUzGPbLzRd1ZsbwNsNJZs+/8RU3t6YoP
	heB9w1jrRAEpIt8b+DcAWgpl3R7i3ubvB38YMHl4TuCL8rzOVkyk5dsU6LXYQzAi
	zfnEJ7ktT6wxOy2/OcnQUaEpl7NfN0u2yO+q1+NSvm0FikGpLkFAamCBLy2zeIvx
	L+Pp9p8UrjPgAdZGPctqow==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a86h4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:14:48 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59gp6p006322;
	Sat, 5 Dec 2026 10:14:47 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013039.outbound.protection.outlook.com [40.93.201.39])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jcg7p0g4y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:14:47 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UbClO/Gg44xYpStHnL4yTMRXKXT2YoI0+Ro/jPgSvjG0lNpN88gIOZGmttmvU4VMOEznmHX9hNSqzBBnDNeeoHcJ6BFvhc7QCrStIMyjgslBgZBeLzIRFDjuCUqr1F0spm6Fq74JUIk2b7U5UOpd9w1ofZzYKddKmSRAdEWsusG+I6NDvoGFgZek5jAlkWkyd+WgXn4gAg3aA7re3wNXAO2e4jdW+o+4CgUuELMvkCpftuilArso9ldTSLodwXVtYgKR9iDg3usXYJVdI3fP4nObluCl9jl7pODiPjienowZylifO7jH1J92X6X1EnS3WFcBduBdStRPPJVd0+CHJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=ouvkiAxB+TjeGuz3jMwFKo1Fm0mEjy62qDZY/6noxwcGyZltOAfDTYc7fPlgqLKUOftJEUuldk45YYDulo6j4bJo3vJvKVXcIjqNFwlmUfnMFCY17KrgTOOQy6zCkL9ncQp0BdzEGJbSPUy/m2gBbTlj1Q7t7QKSx6++VHNTF0kgKC53bPpLrwDBhOvZ8CLseOWGtW8Arh5lmhKGtDy94Bi0IFtRCvw24tzg14HCgxrw6KADcUv4iaiKmidBSekaQqHuWCo0vp4UgGXvni6uLifuB+OyRoM+6N0fgSZY9j2LfYkVDjazjeaubxqlEXHVOjR74MrVnoTqnrKEsJXW0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=PrD0obgb3hbJD5L/VIPArtljcttOhCzXf9Zqvnao+uRxUvHUWYmLszlVkFD9wL1E8Z2vFVjx0SqGHVmXTvMLBGvrtAtrnlvP1U6C0hlsTFVHnWulkTp+jA1gSS93wcx/jXHC4lYL8ZRselcub7mFrHj/Dpe2EcVt5uzmhDCpSPY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:14:45 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:14:45 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/9] ocfs2: reject local xattrs with both an empty name and an empty value
Date: Sat,  5 Dec 2026 15:44:17 +0530
Message-ID: <2eddceed54b363de19b9b14611a9bb990aaa8746.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0254.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:21a::20) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6b56ff52-b58b-48d4-7ceb-08df52b895ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|6133799003|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Qf8m1N9lg93OW0RCyO8xpIXfvoeaXgMJRH2RUDj6bLpx0aIN68kAZhrCydFl7gVq7MlyOTb14lRFIzwG2mILUBo8q/TW/E9Ok3yrNNWVEloRgXdMQMYQskYHSMfCbAjCjn6DhSAsgg+9sgrOdyQ0VAhnQzzu8rS0m7p4CPbrH5YIB/3izzv731emKckSNrayoEYxfwsI6O0+0AFkMKXFow/0CY/rO4+AIxfslI6miVwKMxEKu5MOr/e9Xs1uFFbZL5g685TcDnSilXZSHnKZTYklEVA/nPil5LU2ai73JUNPowhUnKaE95dY/we25DND7DXgaMoGoqwgxJHfDi6UHZpCYGULlO9vpfpKPOWFNSkFuofKszVSNUwaAGjIrfyfPenAwKLzgUbZbA6u3KZ4wTnyF4ydFvONZS7JkIBBqv/YHuFwJ6abFMDjuYMU4XbmlhyJlKGj4ZveSwvzD7GEW1Lk4IrXBaE8oxVFueVhkuam/WqPnGazAAZatye03VLavO+vZJwAP++6u0FSK5GGqLjqlWqDVS7S+61Lvg9vSCM1UGTelpjYFqGYVgIfrXM8Qr6MVqL0OCxjpHG+hExP+WQtEA8Kb55hxCQtaRNa8k0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(6133799003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UxWR54DGv0Tj1y1YDBBp9D+c8ZTe4abzRrGskjWmXeO7mt48/gXQuVO4TtWg?=
 =?us-ascii?Q?BzmtgEAnr131pGGlNtYPuX1a0saw/uVAND+SjzJDMzGa8Rm3WaEWwc1WCwUy?=
 =?us-ascii?Q?dZ4fJ44RUuHH6uqjmJ40DUU7j7GG/5vp+Rugs/OXxl7CkxAvfQCQjunp0tSf?=
 =?us-ascii?Q?dFHQHknnwktADh8pR5Ghev45jBHVIwfhKBD7pU/yeJQ07xWd6u9+H/3CtTZf?=
 =?us-ascii?Q?N4Y+/ksQZOFF4kZUeWG/TWBTGVUQsCQkkYpA4iTx6s7qcc8bCFGKqUTWmbLT?=
 =?us-ascii?Q?cO5wuh0MT3I3sZgoabqZlQcEq1/cyWDhDB4Ditcm9etmWUVPvnf2hlQLHn/z?=
 =?us-ascii?Q?T1UL9nkLas9GaUjjI+VZdf3SFebSZhRz+3JSJutXNZvkEoxJFfTRAyV4WDAr?=
 =?us-ascii?Q?EeL0nVqhoA2Wj4nMamGMf+DLZ6MMZT3uH9U4bK2ubjrASKP1Y/9dym2fAqSv?=
 =?us-ascii?Q?lYEG4DU6Y810L/a+LZp/m5UXdytLr0fm/w54ajSaAX1CPY5inWyRtuBzwiI+?=
 =?us-ascii?Q?c42tTMSW3P08NuQoNDUIw8q/FLXU9EIwiV3/qnRRwC6Mrn6sBV2J8C3h4mJJ?=
 =?us-ascii?Q?uZlWmvT5x8HWLY4Xh5GFLverah7fJSScH9ibEf4USiA2msc9oLtoTrUHehE6?=
 =?us-ascii?Q?dLB4ZJyxpS3T5ltfOB6djkXjd/5GxMdLBd5JVQkM3AGr0zjYOmWmFG1YE/4O?=
 =?us-ascii?Q?9QN1yfvRExOD3ru4ySRmcejsorizj9uQRC4GytzG1Rylt31IFytpUJZwtrfr?=
 =?us-ascii?Q?FOY9xdByeFS7pl8192etXCl8EjXwWRgLv3Kw24KMwA1hJIYHj5wnjwcJCtFR?=
 =?us-ascii?Q?w/EvG7qtTYfFFy3iyRID2gLtYNQq8v2Dm71bnnT5UcqiKif3DaUnODiMvVEQ?=
 =?us-ascii?Q?xnu5mOnlvQ3V6Ey5NzZQHlHneeWQ6FlKX/fKgelE+f5pZEuygOHq0glmucTM?=
 =?us-ascii?Q?GUk3Zw6sTg6QTz5gZ7XhDxsGIHhXL9m6OLLFCaLS3mA8HKiZJPEOz97Xkc4x?=
 =?us-ascii?Q?+Ae+b8ZtVdBjlqY9FbtTYCahGJlgMj2ZEXZIUgWuGir9GJsK70nM+9rYmClN?=
 =?us-ascii?Q?YTs5t6dbF65UbiZgGilob+YHxCNcvrXh8ZObZOlMfX/dcEw5vDJ1K/6b83PN?=
 =?us-ascii?Q?TFH7K9UN1zxaieLuVpsBc0g01ussGKcWTTxHizmd7HsGiBTPqe4hp8wNS/UE?=
 =?us-ascii?Q?x/Oh0NmT/eBJzz0v2nZQ+G8cdUBQENDBcnL2QYbJvAp6a7hNvumPjKMZy+9c?=
 =?us-ascii?Q?jFdNuW0+83sc70kM/891Q4wy7OK4deQuN9dSg8Fj3iCrlILlcaucvjDH7/B0?=
 =?us-ascii?Q?570uJK7N7YnWmY6pNG36lFgiiTp2a8TLo3PpsCW7FZa6j1ohyw6JLC0RSok2?=
 =?us-ascii?Q?zYQoGjqzzfx6kgGd3q4uT/xOf0RIZVXG8fTYuIWcsqKrqBV2oWUk2v0g1F2y?=
 =?us-ascii?Q?RV49hb0rojordIQIoj4tQxvFApdt+YVA4ilcFVbuVa6BT7dGZtTomLVwjStn?=
 =?us-ascii?Q?8imZ5dN1nlKE+N0zsORpBVZVaweCnS317yKnMP6r4wgHjhgia6c8iu7iiAIy?=
 =?us-ascii?Q?N+xk9XM0tNPPTCdQvhNjWTkkuaHqWR4OMkMjuqO+F82lVXgzmGvo6KDWvljX?=
 =?us-ascii?Q?9LCFDNOJEh0Mvtwg6PA4cMoKr91LDMUQ3HB0pLBGAGKW8zSFKKEF7o8VC86y?=
 =?us-ascii?Q?CdQztACcFu+tifl5DvbjEoBOIUfKOZ0xAIwHFGA4jYG9E1sGxo7Ul0C7YbI3?=
 =?us-ascii?Q?rlRzW/w9HM/cKMZqjKqQIQEda2plVU5woacJEzLkbw5pg/2RBEfiTfzFXPnR?=
X-MS-Exchange-AntiSpam-MessageData-1: Dxzinc+5sCMZ+wYhmOoeHU9RTQHCaSrEZGI=
X-Exchange-RoutingPolicyChecked:
	GPj7lCBz+X+E/CTsktZtkUj3MLCVH3r1EVJhu8G+QWXeh8meu+oHaYF1G8UxR6RRAq7wiBLGIYyVYZN92oHhT/rReGhO9UeiXxsOKC0mHnCYqvgNpi1MtCNB4dx4HGOYQRiVtZ+Hxg/Quk8h2oeoI502HyJV0bV5d6cFXvtQsJff23pVqnw/fmYcLXKBIA9ONYiR9bQu4HI+Q6YqXP14nh7DlvKzYdPR3m9nfKrzED6lbjhrok6HahQy9csMpiVa3f/4LiIgOTZrWIl7rhvbnpVyKuJjUPIruIhKUDZUVxvbo5m0FheG8MdfLZ3+d+uMdLzeNeSrtNz2Xio6PkUT7w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	dtjGb7TPHVoHltEYBGYS2TiQZlEgQpHMUYETwehPgaCLfTJ8kW2CXUqEXXbiA+KR84EgVmR+kXN+JHGMqyAoWj7il2eZoWLHo43FFZnAaKogLSYUmNzboqTbQ4BPOvxrDpsLRcQoPsDstsEkAHzNMG/B0/gTJ1I43bkyQw6Kt+0p1+4Q+6tI1HYPEw6vpLthhDtfMfCsoz3h72zP0djblUTn1P9eMQYhJmDFv8iUckPKF1e6lLVD82pLfNrkxV2GFgL67GcqfiTiEZPprP9WyrBi9/XlJpHZq8EMvBAAUMcTKasnnNzNC+9F/44nUXHftVJ0QrIdI40w1nFb6F7G/9SonO18x19jNTlbnf3lXGpF0SCv/8Z6egWU756tBrRMn4BZG/zRP9JzYrDC724I2HD6LSERBfXMh79Ep8KjaesL1tXLyr6M4O0ISgqAxTGOZvFhEah96lWOE7h8dA3xtDhz/QGcDoVgiCH8B6MI5pnjsArGVjNeXzew4oMlwo0b+NC/CduOFWP/8n9yyzNhah771JSjcGrJU1zK1CNNXD11hKm0M1TimG88etjmcONYi4u7wE1x6ju0cYZYqHwMIvzwIiWmIJhOd+sgNLZNEFY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b56ff52-b58b-48d4-7ceb-08df52b895ac
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:14:45.2365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aJROQkfCgG8dxuLY4vfk0DOSo8IlHWvpRK871tnC07xPBXyOqdgQLE3jiyWsMAn5GA/xHCxOcV0rj/RE6et3Yb1Q4V1LES1n884AqS24nRo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0 mlxscore=0
 adultscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-GUID: 1mIlOww-vgJ1LPnzK35G1LLlwDeEEXb5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX6DGfi7mkngUc
 75Ky5j8+jHu7XflxT6z8n4/aGJxMwN4OihzOdqqn5UqaOGG+I+hm3s6kxp9laimNE4fW5Sfe9YT
 p3ZHKFiWtRCcvvLIVRUbVPhAuTsTdZfE6WxwYMY5WI3PY+DeAicMUWL74yh5L4Sdr/BtIPdOm7N
 tz80nh5yXiSlxrEqpqs7Sj8rkxTlMNXM5NlmicgXiC1JaXTT47xQXhnbPX/7BMko90FQlqS4RGn
 NCisBIqRjOANn5OreHaLUr+Cma4LQyyNISsm+HDec8XQmPfXYzKWzGvWsyk601S2TUv4cQ8MzV3
 AQ9TAvWCp8mycSR/ZrEmuHugpNvKurTzn4XVQbUmCU0Q7PYTNBzqboMcVq7T3FzwcV+klYpmwIG
 eUJF8f5N7kSTOgZcagWo5lKuzUj32GqWP33neSQfO0Jb2hHbDKKvloiGjZRTktrCvsy3fJtMb/J
 cFfSTF0buLbcy+TCFRw==
X-Proofpoint-ORIG-GUID: 1mIlOww-vgJ1LPnzK35G1LLlwDeEEXb5
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b13e418 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=r3Y_eVV57GrTxlb8baAA:9 a=WmVTiCyuxqgg3mnwYu6p:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfXwbVwn7B+XEm5
 xFbvJPjTe+JDU0FoRNa4hZ76UM/godLdyOR7P5B0ahniXxQ8kFpfrAuWi/MmHY01KFfb+bwMGoX
 sT9F78imPQGbaqTaUkBN+3WZqswpYLthMK3+i84PXsVfLMYABT0t

ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
region_size when both the name and local value are empty. Converting
the block to a bucket moves that offset to OCFS2_XATTR_BUCKET_SIZE.
If the entry survives the update, ocfs2_validate_xattr_bucket()
rejects it on the next read and makes the filesystem read-only.

Even an empty pair that starts inside its block can reach the end.
ocfs2_xa_block_wipe_namevalue() can shift it there when removing
another entry. ocfs2_defrag_xattr_bucket() can also place it there
when packing a bucket, and the next lookup uses a nonexistent buffer.

Reject an empty local pair in ocfs2_validate_xattr_entry(), which
checks both blocks and buckets. An ACL has an empty name and a
value. A named attribute can still have an empty value.

A Sashiko review of another patch exposed this missing bounds check.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=2
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 71e5986bafaa..5fc71934b069 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -242,6 +242,11 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
 
+	if (ocfs2_xattr_is_local(xe) && !xe->xe_name_len && !value_len)
+		return ocfs2_error(sb,
+				   "Xattr in block %llu has neither a name nor a value\n",
+				   (unsigned long long)blkno);
+
 	if (value_len > OCFS2_XATTR_INLINE_SIZE &&
 	    ocfs2_xattr_is_local(xe))
 		return ocfs2_error(sb,
-- 
2.53.0

