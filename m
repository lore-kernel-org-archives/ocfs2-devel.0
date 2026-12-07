Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639399;
	b=uUe1dDM3rzfvybaGfKRdL3VwBOvIi7lp0h41ySRFVTi3tRlvoAK84ZKnHjpUddE9kmVA
	 G1MwDytmKWoYiVf9HfREqX6yQanuc8hoF0ckIhs3MLskOONpng27VXvhBPI8+R34XgHsv
	 V3Uo6evp1JRKkIjWdC0hkfUbXWmYJkKcPa1OZwG7Bj2oHNu024f50zLAtQkZt7fian7SQ
	 ziB1oWS23nRaS7jptgO0lZA1TTj76uvfFX9SwE2BkjtLQpWMUW3apvRsCMrIA5//sWvxI
	 Scph/zTEfPTNkZTKQzWGk60WqhLaojcasWnYzXlbdWnhp/gA3vrne6jAkBXb8+RKRWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639399;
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
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=7U9aboHLotYm3O6fNHG8l3qH+G6QJgA0vi4VKWOiwTs=;
	b=N/b1zqhJLn91A7IvnLqFaAw2j0VNFuLKnMwJJyfBSdvCiCwX2F5FwGzsGFKMEhXs0Nk7
	 DMIuVIXhknp7RDpFFA5YaWYwi3VRmYezRsWQqzk8MJqnJWaFTpSrH3B1OojvkZzT99S90
	 gAvnH3vJDl8YyGpoFeBL3qwjMMzTXfkERcxRUySDVmEMf7C//l9GU3CsJJUInEdwhEju2
	 ubvX1cIU/9Z9LBq6rY+LrnRzzc3JUgq75WtElaGtF/Aafq0bedwphud4Y3Felxm14POsX
	 XVvfJ6tz37DpYGjMA1qAXOfaSUiuXETQiD3MW7P2oZV6MmtTm0o+nca2m42xyJ6cUNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=H6d2E48B;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=aeDiInBG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E726606A334
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E726606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=H6d2E48B;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=aeDiInBG
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B72a8vc3108457;
	Mon, 7 Dec 2026 10:29:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=7U9aboHLotYm3O6fNHG8l3qH+G6QJgA0vi4VKWOiwTs=; b=
	H6d2E48BUZOcF/Sa+8O1sRBzgpZRUNSythDu8Vo7VE9diXIfXvJ1/iQGRT0IEyQZ
	7ZhpS29JQ5Kt8IbYnW7L7XJUENgBCpkeH+u5+7nU9rmJ/boegQZbY/IeEx3MoTZW
	bCGmBXWWLVzywBhd1pPP5xqdJt58+XwZ2pEPGQInqWbFvjUWoS6ByzkWhd4BcLmd
	P7vGuf77UCecHQmH+3ZNzYmGrsy6pyrMHMoh8zqWZdCf1VQh8GvQkx4rZce3om96
	6M1eQWTIbtPqSvm1j7rMfu1AaBjxjCy9ddAb3afFcQPgAD4jThWo7TKsWPG4Sugs
	kzkR6j1Q2njNAn4cvySSdw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9h7shst-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:51 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOsfb3768234;
	Mon, 7 Dec 2026 10:29:50 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011021.outbound.protection.outlook.com [52.101.57.21])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtugrd8m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:50 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X4yS+syD59GmhYFExogKFxvUY1vMHBI4gdCo4ykWoccvkdzA8vz6T8rwIkDE6UYBQH0AGSK/+YsvJlEyUoOmmCAcFmf//aO1gIjtrGmDZzhMZQWs9uTQtiHKHW+DiqEQLwQUR5iKZVQqk+4DuKLnccGi3O1Dgg/PG6KzhDn/vvba9ppK1illZsma/2W+gRbXCa4C0jhW+xN2R7Vs5fV9Vg6a1DWP6M3J03TreXEVOiAFE9NnKVI1vVN1Uieuca259qD50zCjbozOpDr1akHfv1hSD1q8L5bfe76fTwFkPU7ZAt72czmkmao9EAAq4rhMsDIFpNexDnXtTiYq8JI4pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7U9aboHLotYm3O6fNHG8l3qH+G6QJgA0vi4VKWOiwTs=;
 b=J2Qe/PJuLcoUhzxJZzl/q/jm1riu6qnpI4KEVSFCH6qad+Z7/M+WMWe85ftOMAPiyM8VksI3pnCRKcNaTEJCaRKG/5+1BnvF/qxXk30Q5LfsZDR42XNfHRt95TKgaaRWXW3d31znZYhN67DGBauVdoyZ0qqvN67fOL4aEYOwN/QTqajS7eD926aB70F/4Qnu9dhki2WKlP7+alm69qMXx3eJAh+GxbYhGHFB3RcOqImMVkvCY40IcTTpg3J0EevF/40duub7062k7SwFPELrxYvhcxiMDQ+tj8fOJ+VTPe7VP2U0zmx3vrYk9ABOpP3/zqizMDiGgzFgIekO2cHavQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7U9aboHLotYm3O6fNHG8l3qH+G6QJgA0vi4VKWOiwTs=;
 b=aeDiInBG4HQXrLJe1yqi+QVY7LIN+j9nBqpOu20GTrTaHTolnBrahPirJWdMnIu7LBtLymVJDqT8B/pAPstqXnRLXf5+1XAZ5Bfo8HK2f6B6aCe4qhbT4evCCV+Lnaq+Lw1LMzQoE+BtkzLKR6gfA06UX2t7eaBMZL1yZiGfAew=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:46 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:46 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 08/12] ocfs2: reject misaligned xattr name offsets
Date: Mon,  7 Dec 2026 15:58:52 +0530
Message-ID: <2a314892102ebc7047c10032afa30679c432a155.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0050.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::21) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d3f656e5-d9cc-4930-89c8-08df544d0404
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	NuY11FYLi4jYR6VRJpQKH9IqFULPBAHqb7P9NAwcfMtZgNs6UE2oUWshuodyO/nJ4JTm0YrvTwyXr63M9E9F16GnfD6S0fxevNZLcDjOVMIDlvbhmxzPp4/Lu3UFGB9ORShewB8tI0DnBrFZkoBUt28vGC6VEbZUyUVLRmizXgB0jPPztnWlYCrZV5TMVHF3HnakYGWb5AOkEL29/X5yTtBtKO6vrc+y5nSc5C6yc8VaUJahCJKdDXIFbnDUNXjknpl+C8KGy1+LEtsEmo8BwvFzDZFrvcXq6dCdnek+3Bwuf3mWYoQJm40CALQzPFIa0p7feuKhLHs6FSGEYSbWoS3fle4N9YXuDScUBOghjCK21WwEGPZ876nlp7qBnir8h3Iz0Mjfp50/AhCbzlfYfqrsDFzw01JN2/Kv4ywV6aVhFwY7PgmjkQS6QdbY3VhfyYbH3So440Lq3lJDyBXJcwgpGqO3fFhTLRBaLKKOFIm/LXRDw463pTmRcxGOMJFCRh+4L0jJx26qeSrNsZkumlBv/1HvJBhtcdtU5Z+KE/h0ZCFIQsxnjPQuMjaSYTgZ/0hqBrtDWY8ypFN5NpkXGnRRLuniMWxirWqod/pqivQcmLT+xMXuVqancEqx5v+ji6jUaB3ZyLvSDQ3sHsTjrpBarj9gqFL86DNYZTpJc0Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wybukB7UDriVRq94EQxp2JztYARcxb/vaCAXTc9p1nHst1UhXFXeKqgJ9fNZ?=
 =?us-ascii?Q?Hz+nACKIt+cgMNNpQf7AQNW2UgQrUExVbLsv+786nIB56zyUCfKMrJpUE3V1?=
 =?us-ascii?Q?ATHFM/w0g83zGPGVdOujJ/ZBPeYkyy3Jpi9eCkEy/bBlcbDMxVaJTeKSpkk6?=
 =?us-ascii?Q?fMsSaA4nunkC/UbsBfs4x+0GK9M+lSpuO+L/O2Arg7kwnJzu3X/wh8AcIETA?=
 =?us-ascii?Q?QWICy6CGct97MlDeKBW21XIRHEaksFWxXfydgUeHCGdpihCnPk78t7RQSGpy?=
 =?us-ascii?Q?rZwaGcRtsaoIkrlv0Yk3v87Fx1vK894R8hr/xgjqxpDI/4SoeAgiE3Ufks9m?=
 =?us-ascii?Q?xu2yvG9fFb//Sx9/6sQ/O0ltSUO65yDpIvkeCa77xUlj7wg8JbanCX7Dmh0/?=
 =?us-ascii?Q?tGLQyjq4L0kKrdH7QkANc3uSkiBMWnZsLLDQqOCgjjv0/X8F88CgMt7AO3nA?=
 =?us-ascii?Q?Sw49wziul1HMFyn78AJfj92HCWIk2yo4T3mrsSmIcDQGOjUOtf21wmP4u0GI?=
 =?us-ascii?Q?XhST45nc00eFEQABU4cDIrcApIaT9TscXZZoMqtJtWuRb0zGbGMWZaRVFwQ3?=
 =?us-ascii?Q?R+Xy7+sokadnu2yoGt7m7mqdY8sVjT9ZJLp5dyBGHNPxLSW7YQ4CR8vckfLn?=
 =?us-ascii?Q?yoAI3y8cXdSljEACFSqN7zr1z3iibb9h2SUID9XxbnVzh/X6WnG5iHVrZalE?=
 =?us-ascii?Q?eoBozPyPDtUEPNU5s0RDmLnCcoUOIPwcbGHXHgWKS7GgFk+pKobcIVvyjnpk?=
 =?us-ascii?Q?tBz34th8UIetqqbUbPJhvud/FUxt6AUDQE78MHPxPWCUnVtacUCyk8nFdb/E?=
 =?us-ascii?Q?0RVq+uFVaYdzp0IqeNO88qD/y2FlGD6S0Hr9rvybaOG/EVUt/8oBCbj4iTzz?=
 =?us-ascii?Q?a3aRHWMFSHyQgQHQBPrAduJi8Sgy3+gkBzlKkETCQeWFU0LtnD14FSgKbAcx?=
 =?us-ascii?Q?fLk3VJKS5C2tDopyCISqSTkxmR/ETh4hC+n/7oYjNNUmn+lsIMj/US85/Z/F?=
 =?us-ascii?Q?iaWLq2rCQRYiONFSXX2jXHB6z2FTf7JsA2MrppctGKVBrmAjC7d21KytYoUh?=
 =?us-ascii?Q?3aFlZGM13JoEpP4ks/6qqPXoIkqUuw76xdSH36qy6bOpk8iHbC1aLIJfHy32?=
 =?us-ascii?Q?ekzEibhqOduEEtoL+NOS6p3ntQGo+YTlZeD/SpcB8T+fAUNrzEA4KXuW9/SN?=
 =?us-ascii?Q?3yRMONbRRdRXTwJTKv4LQ38l0peJYKe7fMIyNdkWAP3qk9aFKUWchDCtF/Hu?=
 =?us-ascii?Q?Cc2mdyKYWL04p7N9oeNMpLnEbYEYZ5C4ECpYW3nBQZf6xsqTnPGbV1RwI2EV?=
 =?us-ascii?Q?pKWutTxhKrYmGzxWbgT2VmaCGCbHYuskXEGRqBRIctVijtrprVzJM4h46JDa?=
 =?us-ascii?Q?ba/rm3SEQ3LmCqc8LBwy1Z7V6y/rIWis65rzoJo2pfks4HwKbwH/wgCB2fCh?=
 =?us-ascii?Q?KlFOdZj3ltzmQXIM4Z7jTqweeBQWT824Agb5jFFpTB84hNC8UuihbaZPbhmH?=
 =?us-ascii?Q?vIw+9V1rKvQTm0WpNl+TOXQMGw6s9QcLmtw21IxcyFhPX/Pu6dftJQN96xW3?=
 =?us-ascii?Q?TTxH7XWd3+Ahj9dBpIEWFQAWa9iq9MqoNSXZ6BnFtBMzeUYegPjq1IfitP44?=
 =?us-ascii?Q?BbkwtN6Uc/KvUHvuiVE8Y8dAPdwmvabx3WuTlyD71kQZXP2U+Rx/v0v9n/HD?=
 =?us-ascii?Q?lWGhyxYS+UBjK8j/YmG/TePMgtLXyAcTNve5qBaDrGQAXNg4VKB6uh8so4ZC?=
 =?us-ascii?Q?mQJXr224FjaWDlNn6IbOfefZFw/1M5mu3gfsgvCbj+XOqUeXl2EdbQe0IdDq?=
X-MS-Exchange-AntiSpam-MessageData-1: lEBKqSkH77qQHU9qtvHYa2Mb99t9RrqKFkE=
X-Exchange-RoutingPolicyChecked:
	FiSlPm+ilXx1k5TdmoNS2+THRmU5CEya6hAbiywnATX4f1Pj/Rc7aHOdnwXyJJlXY6HH4wgCbTbhnWvqyv2Mal/LcUXnuCA9bLUJS2QGa5EeTuDtF2tUT6fyaLdr9r5WgheI9DuuoAVZX9s60herFYShbcYWNnIW8iBA4XCu+AELt733P6797zSH/OB8FNJ9U/vW7GhhCAqyTrigcK1lOcYGM44KLEvFFzIFZv99pXQUCenbMiCijA0QUzeTRqe6QqkdKN0/r+7HlVqkwAe2eCTTO9ye76x25uxe1TNVqi/9+IhPXK5OfPLmSwVCU+aAeIcl1Pk4Ic4I+Dx35dPkRw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	WiCH6L2u0lLj7SS6aqnGWKIkSym9A49bq/jTXBGEpFr0BkV5ZDV/jZh3818Qc1ga5I5JgazmeWW5R97iDG7qqHuEQCKZSeJgKyHDseA68F1kz5I8Bmanzw3yGA/69iFC/UPlfoi7cxxywyYXT1TZXOdYaKYXPWyY26cy1H7oF4crULvCS09R4zMNg980IabSjkeCS/BP0nmsCTCvqv+SltAp6Hv0890yJF6xTqKQRuqEPQCFUVVIR7sIEP5pOk3MHiab54BRhFFCwuUvQSSeM/5aHKgjlxfIG81qdk7Mfnb9/hIfBlSHn8a88/YA3uhZw6ZfYRtjJ+b6aq/ibHrW/GhiFEU/Cd8OwVOLeFV1GuBmMNM6HFUXUXVk6toQ3CWDq5TGR8P5k7pJY/uDOav5+7JEzxI7IH3DChgnD85r+VUfnEVUZmqS986iBaE3YQDo2TknEO8DxV42+lk2BExkSS2Bxee0tpgEt1t6Pdd+Q1inM3p8s+Xozz4zJslNMVzUDQLQ2TNHqkx4IPEhxOAR5+6EA50KX3UlWjSGAUlqKu/DOw9w8XUwk6BwvSb+iv/lCNpzcs8rRQUwirRBNDAUjnDu8yHGbpYG/U4Oqkt90iw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3f656e5-d9cc-4930-89c8-08df544d0404
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:46.8248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nw7cHLkysKz3dXUjPjp/JGHUJPdWS05yoDIrI9osplHoztnAKnI2Zkv6XllRqZ4AyN9QDmc6LCNM3U0FCO8+p5Out+aszBZ1rpt09wiGXgo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 mlxlogscore=999 bulkscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-GUID: KFrK6gY-Rnh4RNHnEGe4V5SNbEQ6XNnr
X-Authority-Analysis: v=2.4 cv=WIXqzXsR c=1 sm=1 tr=0 ts=6b168a9f b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8 a=zn26aNVPWnbDpJHJBd4A:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: KFrK6gY-Rnh4RNHnEGe4V5SNbEQ6XNnr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX6F7d7jWmHx28
 Y+OuGTl8EA08noorQHEJWbUrP8GvNHd9UjIeZlDCwnE6MYvFBGLltIdOuBkLe379cHfqD/Ww3NM
 xLoL/jYlydjXoT6flWnt6pGEtTSXzzGYpT4JgnVL8UeJMd1YE1gmiMBKycBVtfWQYpbA4S9eGyY
 sGZMCR5Mo/0kPn6MHVv2J+OpEw61hg+pQ8LUcJ81lpQKh9PxuJL7VW6SdCOVS+LqlDZy2462gyU
 R1wXpnGVYFvGLX06x5thZNElfh8IFP91UINeb3sdzwqQKp+xhMsdJ8WGx8PlThEZsizCatnaQ2p
 A1H3A4C4el8+aVLYtFMraw1wIiCkimz9we1oc9cpREmsc6wHw6hrycyS+SfsCqwOzAb0fwDNivi
 CPEwoJ1dMTouauP9gITuFt1n3HkEvWdbI29sV5GIY8zSPxA/pS1os3XPVEti1/abGhzKtBkRtVE
 Gds03rdAaKrTM8n0fEO1NtLYXIrdGZEm5Uyck4Eo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXwI/snGuueSi2
 M7uy2ZBlJMOGsHsVi3JqaqxauM2uLt2BRcE+qyehwNimxFd1551riFXHOEh/LmNi1+H3cxr7oY9
 xk4J6vmPlQ4epg0z6HHeWEZ9VLOIllF5f7GKFhNtgReaINhGbaRM

OCFS2 packs name/value pairs backwards from the end of xattr storage.
ocfs2_xa_block_add_namevalue() subtracts the aligned size of a new
pair from the lowest existing offset. If that offset is misaligned,
each new pair inherits the misalignment.

Check the alignment of xe_name_offset relative to the end of xattr
storage in ocfs2_validate_xattr_entries_flat().

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 5eccad5ce0ce..572994321762 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -79,6 +79,7 @@ struct ocfs2_xattr_set_ctxt {
 #define OCFS2_XATTR_ROOT_SIZE	(sizeof(struct ocfs2_xattr_def_value_root))
 #define OCFS2_XATTR_INLINE_SIZE	80
 #define OCFS2_XATTR_HEADER_GAP	4
+#define OCFS2_XATTR_ALIGN	(OCFS2_XATTR_ROUND + 1)
 #define OCFS2_XATTR_FREE_IN_IBODY	(OCFS2_MIN_XATTR_INLINE_SIZE \
 					 - sizeof(struct ocfs2_xattr_header) \
 					 - OCFS2_XATTR_HEADER_GAP)
@@ -1226,6 +1227,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
 					   (unsigned long long)blkno, i);
 
+		if (!IS_ALIGNED(nv_limit - name_offset, OCFS2_XATTR_ALIGN))
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d name offset %zu is misaligned\n",
+					   (unsigned long long)blkno, i, name_offset);
+
 		value_offset = name_offset + OCFS2_XATTR_SIZE(xe->xe_name_len);
 		if (value_offset > nv_limit)
 			return ocfs2_error(sb,
-- 
2.53.0

