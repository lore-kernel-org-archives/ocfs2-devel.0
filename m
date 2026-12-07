Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639373;
	b=ihnd5WYZeBAfK7qomruvmR/T2IAjDtq4acTHbU38190qN8PZyim7neqQKwE94faJ7uFq
	 uSmr5Xkxuaab9rbxf8hRor2/29qOFtQLbWV1KZQ66ZzgFs66+Ul2AzxhoSlXfbXs15twS
	 VAVvpSgaaAHjFOFdjiImKNx+a5Hrkbd4LlAO9p7mxvkQ/AhrVdxHmLbo/IDV2h6/fD2L7
	 j/wN9G8HEfi3CffEOVfhUvpNi71Q2Tf1iBI1S2Sr4Bvrw1u68eM19Zj06Nz8K5wuuH1oK
	 4NHFwxEyfARxaPt21ixKe6t2f4y1B8NwmJuD64YVUon9pPhBuXCPC1hBiyAb4dGYr6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639373;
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
	bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=;
	b=i94e6SSB0FD6QD+auqcG+I5v93V2E07aqB/zTUB4irpDN7madOjTsiEepkvHz4VUfn6/
	 foYzR+DXgANT+7d2ck/jMHK0raVLG2usvOk5aLR94fBway4BjRKfXRrS/xF4xkJmNvK26
	 VScepe6RpvD0ziLFPZ8h0NiYddn/1Uo/TBQnG3eNzL6owexPp0QTEGAfmmLh2KPYhBYMq
	 Qm/TgFW3Fsw/82gou0G/nR5ZPtFbwvfDB0ARLN8jsNpEXLREUY+Z8Jjq57Ekx6yTpVw7O
	 EGMTm4qcVjHe7CgaBZn1JVer6PdZC75RjBb28fCHzrginIjyhGJMAqMQoGwKHSFIrYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=e8TKJGi3;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=pC2lY7w5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AF7606A322
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=e8TKJGi3;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=pC2lY7w5
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73mgd31066927;
	Mon, 7 Dec 2026 10:29:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=; b=
	e8TKJGi3rcih+8kzLrUcYrWkoi2go3U5FwmYFGxfXVPq8d7AFaDKzh6xFOwH6qgM
	hZi8tQjLskY6ZvqsdAcJDcPDwQtxp+6agDr3R9EE8ArI5ssvV6pJ8C764j10dV0G
	p31BmPaFWzcWR7oNWlnlGwwpzIBr7Y7VZUQcBFoA0xBfZKkUu8bXYpMMRXTfNmE6
	iXgZ926BcqYKvvWtbaHxIhgIyIrX2bdPfCFd3fzswKA5iEwI4ESROGw4tD5+eSGX
	/o1Ff0gOhXns6md2QwmyqoI2FL0rY+e+CHGbse14DkgWxyEdTqGEtHbi+JILgkt7
	tdFyyuB6mnPYPeaLdacOTg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanahgas-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:25 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOtii3768308;
	Mon, 7 Dec 2026 10:29:25 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011017.outbound.protection.outlook.com [52.101.57.17])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtugrd0k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:25 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJjhNvfjUN7oxgk8tz5mdHb8w5Q/muL+o2wiIN5kGLPaoIQRkhPMgSVn54/9BsBR0ADzvJBQygvsaP154RmbIYWNkXwpyM9OOEeLDVbsBxeZPVSnn8oTW6I3f61HnW8O7F6UYqfUtIeiIFAYrCc9hOmeY+sa4XwDQQ+ilvwmfIrd4nHtHd6d1gQn/mQc7GoVxx8Wh5Fl1bK1ySz+wxFFvO9f15xGDymPwqlOiFSTtqOfyt9y+AU38qvjU0D4ts/UeYaSC/2qmaSI5Bu3XGlLdpLVULV/Go/LTxyU0bQYz+qeYah2lY5qPiytdu5R1iXYV6FMpqn0PTfHlS91idcEog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=;
 b=bzbxy4gajrbd+x0j8o7fO1WpQ+UMfej2eEprTVzhQa6aHwOF3TyOOg1ViE7dd0LoOMEzi9zshxh9QIaMfVYzziPo6ShNbzqVLYBZa6v9s0KmdJXcElyWMDkU7/6ckJMEX+1+Y+ra3pY3o6P6/fLUAkS61by3UnEM4kwBCMarQCWAsy+m3u8v2yNroWYcm/4mt8CDg2BHAZE1gZBtNukUmF9lxAoo4NEX2QiPKCYv7ccBTVgtWzLO2XtrXFS0EwvSa7Ys6lDwLiRi28zywXw5QsQPg0FMs6C3WxZMS6KKnvXjNdLM8CwFJ4RKhEEW9xbmgJSe+LlKru1/y5l7tLtEVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=;
 b=pC2lY7w52aXS3mweu6ai7LP3Jol8/cdThWk/8JLASknAEtx6xrQ0n99kitAMPPgKC6Dbcfo/kvMI6YT5a5MzLeihZXyKPXoF6OmhEltujCTipv/6a1zi4MU0dLZUH6kqQpVmejRpnUGw7IXYlE4CzlyRabO49EiOaM6o1gZ6Akg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:23 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:23 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 03/12] ocfs2: reject xattr bucket entries that overlap the header
Date: Mon,  7 Dec 2026 15:58:47 +0530
Message-ID: <9622f0dfeb3e0fe9ba2bbeeaeb2e513c64964f61.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA5P287CA0162.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::17) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3860a1b4-e4ed-4ceb-87b0-08df544cf5e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0PdWr0ebq24rLzWThCQJHcN5f9SGO4v0MatBvgfhXMfd1gfsgebVK/ejK7vl2ZZLdofXACI6lQQvH5EtCBBV6qQp+vavPK4mSD4pG7guTnqpzBxP8ENF9HAsaBa2n6bvbuHCa2YeNQGJl3eGh4XE8hfd1hAzjYAxxWcvNQslqc3zuya9C5jWMPsc2iG6dnwUF5JbtFaGPodF/CJzzJrQcnWZp31DdshC8xwheSpw1oTd0HpCGeCJO3t88F9/pZIkRabeN5ChKgXMZhuv4BjFkAy+wAzrpJlRecUiGQSMkZ4+gvWVQ1GVJRrKESg5XtPXyWNpMB4rtUCAM3FxYCdWBW8wPGvaMJqeHQLPtL6OYcpkUDUcKCLAHWwUFrl3Y+jAY6vuYkvK/WkQfRdp5Ss1MpQqBDF9FllsYnudw9ynZG/3kPY27VxREGbVt8F6qzBs/CR1FllZ6QQ45cWtSowtwBqr0mz6BuABwPpsUOqTS3SZRqzX0MlwoaFFsrUPlzyekZYRNwzLivHu1ozVxvzqdqgoynqMhO8R9GNR5rWIPYsq9nOkQYze7ouo64qUBJSczCzYdy2F1Hyh94dLJNy6NneSpiyk5jWRcHUJY7pEtJQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cCLPjk+LV2UIUggOumkgxAda2u11njKwpIpQ9MxMBTEpaalpQnVAWVvPhLvu?=
 =?us-ascii?Q?h4jWQ8k0JOn7ZKr0/zOtKonStuqMnTQ7g/H3Gd5PkE1tCpqVLYxcJGS/PjQG?=
 =?us-ascii?Q?VrtZbEEY4F1x2S5wnZyFIq1ZowSYioD/QaO0AuziMcsM6+lB5iX8iNHitrlt?=
 =?us-ascii?Q?2ja9nats9g2KEXSow1dz5VUawrQFrpbE9Jzm/1A/JEUlMvGqV4hV5hjiddf+?=
 =?us-ascii?Q?JGRVTy45E7jnw5alN7EHZcS1lY9KJkzCfBtDitsOxf8A1V8J6lJa+use3/y8?=
 =?us-ascii?Q?jZzS0IyD+DY/aQNRPoBZF5k7OG13cNXzrDTa97p3rCJAK6XCC/5dc3ihvQOW?=
 =?us-ascii?Q?vdBrLYGd9Dfm14TNE8I/aWtM+BIHad4kgLPuKfO8i62ua/Yav4JxroW7N9rm?=
 =?us-ascii?Q?fjrUGPL/9meRu5w3en+fqjsjj039/+hy9ROK2arRNzhj0DwJhnwGhQPeZXDn?=
 =?us-ascii?Q?cD1dkqvH15lWiPG5s3liRaT7e6bRwMkGdY0j4zDFhIISIpRaqZ63TJdeidu4?=
 =?us-ascii?Q?kESqgst40ubvRUy9gTCcy/pM+nAPkTXvoYLRaJ8rLCzk3PrV4T+fWM91wuZp?=
 =?us-ascii?Q?Z1WTpqmxq++R8htsai32PrM0LS2I83Kq70t7QRvhmc4H6urGo55mtyWC0rUb?=
 =?us-ascii?Q?zbXvap6wfvdxj01727Y4tI5PhpxqNR8OtwcsyHs4aTrw6SOXdOdNgcv0+Kie?=
 =?us-ascii?Q?JY8G+uUJABlLAkj6D9V8VptmHXjHk8JVoeWrOeZK4l8GWV6LORpCnd+/VvVS?=
 =?us-ascii?Q?VmI6Hh41Y+w2wbx5F9XahFZQKvhhAcurO6acPD20xmb/q+1xoeGTkI96wjUh?=
 =?us-ascii?Q?nF+ZRoTVdy5rhPzrqpvjqt5dbyxJ7ykXVzJTyQYSmufYybAhzXSQvwU3/c18?=
 =?us-ascii?Q?8jj3Tbkq6ZNfm2qvU6QqgnEfqXY/swQfUz7xVxC0YCr57yOuh6j1awLe2+C7?=
 =?us-ascii?Q?Z4VyZNVMjP2wO02EO05z6/s0qp6dCScvJgAHQGq0ZvNQmOEngVDjkg2RYkaU?=
 =?us-ascii?Q?HDkNAi9SVaXbyyGLRtwhoVTSUnxcBav5eFOSADyzYL8sOBHjCx5IUyJfsGSQ?=
 =?us-ascii?Q?qAejhMYs774tSVz42bNDZMDDRbu4+02NrYl3qQ409c6up7D1uF4ShPoI3Fz5?=
 =?us-ascii?Q?8VvBwytMsMZXuzg5H6hDD+4OxXMUSlNuUsmTl+gRrkcdiHshQQYbwJ/I4FIO?=
 =?us-ascii?Q?ljekzh8jOpoXcN9A50O/x4dqZC57TPdRo9I8AW+NdNwAF3cEzB2KzXyFTGUc?=
 =?us-ascii?Q?5CJ+APrwVGiLi8ivdRabIw7Y4F+Zyp57jlF8i+ir53/c3KUx8M78YKQ4797y?=
 =?us-ascii?Q?IrZWQVnz4hN2VDAWtO3/+X9r8AplsTtGSpwxSDcr12qaNnZJuvJltIzxIq3G?=
 =?us-ascii?Q?YTJiL1kAQcyULWK1aOGAE5JTDr8dCOYuEFVBnuJ2bnEOGJJ0OpfyOWK/oqv4?=
 =?us-ascii?Q?6B41fxkn3kyW5SzxxxDA5TIrZFEG3w/ZjakFeMmghT6kWhrKKZmCjy/cUsfd?=
 =?us-ascii?Q?gdHkzx0VRoR9ojzNUNf6iAl16A3UqIa1oxCoBbh0ICa+m++lw0aPK9jTd6WJ?=
 =?us-ascii?Q?KOIhxCD88EGYWiZ1qnJCFf8WMVxNXC9I5Km1lQLMWR31rz0uBkOPaHFskzaP?=
 =?us-ascii?Q?tWZ7YTm4ilsdLIs8CBUu9BHhwU4dUTaKNXyiaSCjOYNiDnQ0CNcODQIxpdda?=
 =?us-ascii?Q?wd4zJ3yG0u/BD1nnARxVHyGzWAeGAlqGwnnQz5FEI0nxs2SChU/nwmK9AL8h?=
 =?us-ascii?Q?Q0qI3qbryPMVY9qhxbjHtzFpM+VcNVuzyhK0Lm9Vp5nH1i1PcXTA2KUUC3Vg?=
X-MS-Exchange-AntiSpam-MessageData-1: 4DxPtf7V6KkiXJJ+9fkT/mvPRZGoTcnXejs=
X-Exchange-RoutingPolicyChecked:
	ebzki5WsrvmRIVxVg3nXocE4IIWm20Y2uIjmWqjAjQjmwoz6LvXU9wkOT9jpcJN0Nv5exJhBTx0k2S4ff96wKjQqz1PbgpRHzWX05l7+jdmFrzjFvuuuwpzC4lb5iaR1h5ikkfAKPlI8C//3etpnQRf0M6pgcqX5urc21TW++Cqea/dHabS9p1ZtVdN4JN/kp6+G/krIJECM8e+4sMLorcm9pAxh8MBawXu4I5aiipb8N6s4Ny/1NUlvCXNyZzMuT3jbWIGOdw1ac29oJLoD2RpC3v0Ic+1JPMi0OTenZmhkMjRSCAxYXkT0MQlYphbMv/hLrqApKI8d4Z+hNIbr7w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	HfSsgnOf2AIesW4krj69iydvnCJobMyccN2xn4rGS4JsvSLmEOdzL4wPpnnJA+ZMKs+k+53v+r1ONLoKpC8XBieCNWtR9fbSEDYlbQpmX6a1CScC+MDawC1tE9w1XXzo54FU+D2XA0v9nLwd2N3mPkLPNsi5cRpU08TlSUbtwwxWllUCHWYTcn3Hhb64E14x70acWNrhyhHxX7gQfCP1rrw/Oa/GfXhnFz9gdYXpkIfEs1Sr3gAAnSbqsYnBmS+m4B4A0AZmabVzgGWn7RPNoBbb3F3PQLXqSCx9Z8p8bwWRkcAdhLuvYw/hmo4sTjllGHnwxPmLXDIUIsZlQ5eaenVJkIvK70tB48Xp2/bP9uTp7B2rJ7gBdsPHMjjMsKPsyJyxNSEqKj5kczWn4l6ITqQsGQNlWgRhl/o9oTeIKQtGovJwVjvWUgoZIr9iF3pBeWy/jAOTDQDDfWIsBcgFU5c3ojh8s5dyAoDHtkzJ8xykKiKOBjDNocUscEJzfHSNlbh2hksPNv0l+CdIXBfm9Z/aEAKbpKI5K1z2mhbRGnS2A8vitu3G4wAJ3ZUvJRcH+o+gdm+JpHtZ0OmFYuHk54gHlwr7+fRp7wYRz1hjzQA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3860a1b4-e4ed-4ceb-87b0-08df544cf5e8
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:23.1713
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wZMCDwv3Q86PpxnD+Jv7yin9RyljpBe+ayZ9QQJo61Mg3QFBXXc/33FDRyojtb636poqUdoF8sICZ0JizwtE0mDbydP0hWFn8Y+CJEQhGX8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 mlxlogscore=999 bulkscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXxS8Ti4WBi6UK
 yx/AnwFYD/GQ93MTJi+Jh9zAFagM9F4uhj4hNf+qKhLV4faG1JqEcuBQTUcrhZfHDKkvNp+ChVQ
 BlicITZQBYOePoh/Dz3Lpd1+zIt7oo8Qcnn9h+WaYIO2COEmcL8W
X-Proofpoint-GUID: 5iKTvnrxcZKFKGs3aZbrvgh7uZZkAoBO
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b168a85 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=w7RSh8BcLZZv001Tw8EA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: 5iKTvnrxcZKFKGs3aZbrvgh7uZZkAoBO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX0md4RawCfhND
 zMJIAMnIU9iICJYKTlC9sdxkT1mlxnZWYZQ+3PNsjeHZQfH4GjG5gZ+lUYvyXUrQSMj4Z3eJJqB
 NJDXQwnft+bVHd6+fkLPev22eTdUOu0TvctLJRYslXY+n5it53NoOix2krmsOe/7jE3WKxU0Llx
 2xeE9gY+lfLkrRepWnCawHHIFxBoZSVM12U9/WCHykieM46OEs8nSKRWqQ4TgBNPnIxHBi/3Yg8
 V6f6ANV/Afu6EPv1eAdgTv4CUq3JtHQO4rtmau2V8MqBO82QvM0ZuTEju5jkNzl9tY4nGasDnXX
 aJEKH2XAU84cUc11MpDyvZ45bddhpIiSVWoeTMgRM/D173kqCQ+CDTeeAZQGNPCsA+rvGDxs4vb
 cRFJNpQRkCUcA1a3RxMtDNoh7yZqS3jdvtZku/YlcwfLgVKugL48Lng6PhGWkUKL7CX117PwRZ3
 LUd1UsR4s40tCHhBiV+aOHtRnO4Cb7xtQWxcpiME=

A bucket stores the xattr header and entry array before the names and
values. The bounds check allows a name to start inside the header. If
the name is empty, its value starts at that same offset and can overlap
xh_check, the field that stores the bucket's CRC and ECC.

OCFS2 computes those check values over the whole bucket with xh_check
cleared so the checksum does not include itself. To verify a read,
ocfs2_block_check_validate_bhs() saves the stored CRC and ECC, clears
xh_check in the cached buffer, recomputes the CRC, then restores the
saved fields. The caller holds osb_xattr_lock during verification and
releases it before validating the xattr entries.

Two readers can hold the inode and xattr locks in shared mode. While
one verifies the checksum, the other can read an external value root
that overlaps xh_check and see a zero cluster count in place of the
stored CRC.

Require each name to start after the entry array before computing a
pointer to its value. Use the bucket-relative offset because the entry
array can span multiple blocks.

Fixes: 2cf82b46d5e4 ("ocfs2: validate external xattr entries when reading metadata")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2d32cba2a36f..d9ce7a79a92f 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1280,7 +1280,8 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		if (ret)
 			return ret;
 
-		if (name_offset >= region_size || block_off >= bucket->bu_blocks)
+		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
+		    name_offset >= region_size || block_off >= bucket->bu_blocks)
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d name is out of bounds\n",
 					   (unsigned long long)blkno, i);
-- 
2.53.0

