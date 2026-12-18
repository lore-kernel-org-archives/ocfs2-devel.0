Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582829;
	b=lbg4dPz9BwRRcafkJ4ThWRiRCQbnVN2QeNRK0K2Jy/l4ymvtpPj5MVyGCeC6bpl8QYK5
	 +T4oe+7DYQNDlGGL90wjVBOVyb9HtZ4fZG6/9k8r0yC9vknz5q5pUN1N3immDlf/vqbQC
	 WH8bKvncodYRRtnE8fhxpHQqrP+6dVKnqXEHR+mKUT4BKbZw0TMmF8JK7mtqeIhfDCjbE
	 pDUROm5+rzoPP5eqWwxOy7Nab5qmuMEwrVHduthy27SUHxVpSZQQkiHa1XJfyc/a5Nia0
	 Qup6WqabiOahBCWu9/CO6zYJnqzP2YbkPskRa1n2XnH0knn52yPO6BDrAQbvsEUqFtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582829;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc;
	bh=0euFn6CSPtgvQJ7/0a+YkS2BbV/BEfIfDYp2FkQeSoE=;
	b=RRAk4BNM+npfSYFfe4SkDRIinzQiJL3kiL5YH2ds62KnQ9V4SuZ099oZ1xMGIOLjxSoJ
	 NAW354zK9v4HK+jTznLFWnIgEkrmEs4F00gYU8oXJJSahW1rokY7Mf+TQ1QYnV0dA1tW6
	 zUvgXZdtlrZzVHAf6sSSdU0qJGADMzox/zAjEUp8hQgbuklFd8xeOcxYV5vQVUTtCrxuc
	 SgxcgN5HB0wakRNfGpKJLxdbdM+URa2zJqz8mTAGldcpp9p4Ae9erjTNAyqKbVqsAVWCz
	 IrVBgc4rF0l8QoQvSRIkpjjOdpXfZRvK6cN5cEccvs3JaxWkPg3FtphSyuy3fhUClUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Q7emTnzA;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=yaRQAlmC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A0B606A337
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A0B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Q7emTnzA;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=yaRQAlmC
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5pXOD2903052;
	Fri, 18 Dec 2026 08:33:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=0euFn6CSPtgvQJ7/0a+YkS2BbV/BEfIfDYp2FkQeSoE=; b=
	Q7emTnzAABWibQ/FbIwnPhxbPIOpe9kQ/HNpXq9E1950N3DRVOSARAO7wc4Sdf7W
	uTApMi8MuInzfkGejERuRRZmagpQ+7ZgUjeM8SVyQoa+OTNMlG/SAOF97aE/p7lg
	83ASCaMYP6KMnAml0xbJmakh6SMhbL7MlS4eWH3fcCHwut6EvKoDrNMgeMc83MXV
	sZjBvuI4wkAJ4AJWsS59chw3vvvIQnx60xNqwwgQivo73EDlCp5p0xYbWTHP879G
	vE1QuUM/uW8H3Lz1p/+wXVei4WwIiYniF11sM7HH0XMqkbFibdVVkTD0ssAh83JS
	WUTDq6fNAFgis+bWAt436Q==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyh59te2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:25 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7OR8B2798526;
	Fri, 18 Dec 2026 08:33:24 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011013.outbound.protection.outlook.com [40.107.208.13])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy74dea-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:24 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WtIHR4uPd3mQz6qKQ7iphQdhq8KXhKFvVXFYs1yvMyqB+LoPspd03Pdykryg122edhpH6cdacKdKnhGD5OACSm/c7UQfL84ABJZF5jKKELfaHJdU8Ssy12ZwvIFbwQ3DaV5l4sxhZVX/CQTl2O4uZXgaGvU2+Hm6bHEw8cHtcVZtvToptFxeiodf6n1715KJa8GhBq7QGR2wxg/P9GM7iaWApZz0divxnXuC71fqm3uhGalKGqzeZcuGb/CqIwXniOjusuAt8mdz56az8qVT0prCjZoe9pH0OgLoBIsVB/AdNF7GHQleoM1HrbB9jyNaVpiH/N5F/KK9brpoEI/EXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0euFn6CSPtgvQJ7/0a+YkS2BbV/BEfIfDYp2FkQeSoE=;
 b=eu09D09DbJsV1TNg566LdyVkeSD26e5OcpfwzKpFF9i27jKS6ln6j141dJcrrloaqLQB5MhnDxMbSUrHYRgDx/u+xHwDYq+GWpPKwcJEGUK692XJADeIqzaIQ47vYLFP86pLgPzchuBeu8GInN0zVM+j5KDjOUG8Wt/925gFT/h+ynV9JWFvKN6MWwmv2V7mEbNHw1rhpwi4wNEW3soI0m4HL3Qy3iOcrJ4z0SpIbM/VNF4N8qBBVSNqNAwNJU9WqhY7fdNDxq0QvCJRW7WgnTMQ1J4pB3jmYmPaI5RoK7Q8iR8jfmITd9VnR8Wz4KFJ/4F/SlFUW01yybCKfhvT/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0euFn6CSPtgvQJ7/0a+YkS2BbV/BEfIfDYp2FkQeSoE=;
 b=yaRQAlmCB9N8rrf/MMeOgAyNktO7qbob6gsiA80/yYv3h9HrLYURoPd2HeKnYhVlUDG4X0hXABkKIs8RqiJ/dEmxnykbbRGxHWG+HRB+i/FWZ7UjAfHco9F7KrGw5vKROSHrDtF4Z7k6OTS0ujwFepH7HnET1rEUD7HOZT2IYtA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:22 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:22 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 07/12] ocfs2: reject invalid short external xattr values
Date: Fri, 18 Dec 2026 14:02:35 +0530
Message-ID: <6b5d223650666066a99aeadf229e676d857be9f1.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0124.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b2::10) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|SA1PR10MB7595:EE_
X-MS-Office365-Filtering-Correlation-Id: b7fd688d-333b-45d4-a40b-08df5ce19342
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	rlUrp73EvhhZM/sNq7xClQDq70mSpKUq/PwS/z9FVDXdpreNAuW16/M7vc9ubK+ZYhsyw7nRlUkiRiWkRCKXiTH7jvJC3ysiHsE/DWw3s6RURJw5mOm55UPdbloEhjXnHpoTD7oWYNQ79G48qt03m1aZTi0tc82eQw8nTXnw77kFdNI+t60512Ncq9hniiFNRMeoIpDvbgE57mdRbrbVw9Kol5xJRjXszqyi8EtKNzXFJ28tHVwJ5N4lavHcRticu86qrrPW0oQmAPxH2+OI+GaonKj0YRp5dU6tcOXaQYmMeccwC5FHrltuS+p3uHesOMJSWvZSacP8/TKQnvZT65adnf2DEk7c6lRpTXaGVzd1eUC7d3ZtrVpaysE7q5q5m6KhovksSxNdydA+cZEIYssS10ApuwoiOTuNjDqkl4vg0gf201IkTA3VM72lpXGiIOh+47YDha2KcKW3WFGeK08Ox87xlbHOTacnhd9ZAFfNgYEpr5kD/FoEdsTaz1VQFy92Rwi2pO4VRagqszCesc6GBOUhKWi0BjE5pNB2SOPUmKrl08daFXV63qspvkPjrJchkEGJIXNj+2UKl047EXY4jVcq2LcRj6p42BXQe2PqLBowct62jDFXPBw/arGgrPuRap++0VKKivtPlwdw6WCxBhJeL9FLMLYER3Ek4EM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Td4MtFLS39c3W7z7PjGxphVVL1vOsLc43IHSldVbBax6dN1QP6MEVvtDkV57?=
 =?us-ascii?Q?AREsv522XlhJAX0iuqXTuN30z44p52GIaG6pIcjZzvaJvoO2AhLRgx4FTwcO?=
 =?us-ascii?Q?at+IZeYGMDRwwpHy/NPzRx+W3V6UL8drTB0NAU9qH4J3hHk8bfNFcSxh5Pbl?=
 =?us-ascii?Q?aYzAgh6iN+Pw06y6MaGZYdH7r6eRNXQIB1H4gbfjQ7x0up2vbhVJOY/x96KV?=
 =?us-ascii?Q?MU7zZNqQ9XqbpzXC0m+zG2lKg+wt7yLt/ki5MjAaSOodSdz5tZDTnmAxtcAZ?=
 =?us-ascii?Q?Dr++q1D29DWCC6foWt4LCSJRfLXrCk0KZG3NWBwiCwhdRkhV7EvVHywKA3On?=
 =?us-ascii?Q?qoeW9W11+y3axsSZjfO1FVQwXm1QVCM8NHFBefkMKOBWWaoWIcIoariDATBQ?=
 =?us-ascii?Q?dQjn9BwAyIAn7SpqoEJM6kNfRwDuOpj7UvAMJJn1+nQfgkhg6KgJgY2ognXm?=
 =?us-ascii?Q?A4sgdhdxk234EfbhSQLhUXqbwa/ODf0xxz/GenRdG6lJpseLhq5/OfVZzevz?=
 =?us-ascii?Q?SGRvJO1P4qQ+rQiGm4fRbVusIfSLkS7z0niCfdV98uKd4ELGpRqyZhFEKngZ?=
 =?us-ascii?Q?RWUfze+8ohlrbSS9cnlc5+cUarreQosJU8SDOqI3Ld8ToVCpTsuYjHZabX62?=
 =?us-ascii?Q?MQrPdaBoUkMYzxWu+y02F+YXTdI07FxfM1SYKJC18dOeXJMH9dKLqVLbuwZ+?=
 =?us-ascii?Q?OtN5pPGw5WepAwJn9KXAiO4LnWIwBP5IFr+wwhKIbO3ozybc2r23D8V/NMs8?=
 =?us-ascii?Q?xKQt+j53tKQ2fc+qvCOKPLQkz2EC5ob0u8N+cZbrv2k21XPRZgEneQdUDL9M?=
 =?us-ascii?Q?AwA4g1oZm20ObUY+KYdwXGS4GWIjbIwYiGPS+bRUaF6qhYtWgmI/k0lSrbpq?=
 =?us-ascii?Q?tTmoRaFk1QrpA2OX55IqWDg+60Y4ZoEyn3dmQBSoh00jIreUL22BvBFlEiuY?=
 =?us-ascii?Q?Pt16ArXK+GaiVAYF3JAR+v6Gb27GES/CbDY7gSmzJLRuYAlrhQMooJWsPB3q?=
 =?us-ascii?Q?ta0PPWkKgHD0f4TRoKJMqmpMV4mxKpL1rXv2xKjTpUsMztCcRfg4YxAncyGl?=
 =?us-ascii?Q?UhK40+vaZA2DbqXH3xwTQ+zodcUylyp592JEcJnuHjn++nLcxyDa5lA+7DrQ?=
 =?us-ascii?Q?8qawLKNdUO6qzHYx2MdcnASzZr+qfcK8gAAnvLBf4crBNo9dBsCkJKQwSqMK?=
 =?us-ascii?Q?bZd1LlO4l4eiCMA95dMumY9XMnQ5FupjR2jwp+Y63V+Ccpa/ijEbEnJkDncQ?=
 =?us-ascii?Q?Bc2BiVqU5386ON0pvVRuwaR4aOZ+Ns7s/kr6T6v29sgFDLjGLjnbqubovD/a?=
 =?us-ascii?Q?Os1fK47gxm8XOiMl65ozjYDbnro8QvVmZ5RMucJm1QqTJXY1IdF+33J5wbr7?=
 =?us-ascii?Q?aa4tNYPLSu8VqiJNR9fM0QvMwtKdcAJqXFC/voK6PnQC1KWNKoxtC5DerT1y?=
 =?us-ascii?Q?sBvMRN6qyhy6UkvuweQxMN8bLQu9x/0k7gqbvlSRHUro7cjjNRI3orBSRjMg?=
 =?us-ascii?Q?5nReXnOMbmYUm9FJlAgs81geseFsDVS70ybWOaGSb6jye5Fdu7pTh+Lf8MUl?=
 =?us-ascii?Q?JgEt8fCz95qbIlCQ7cuPwfXFYB79mU9Md2g4TcJffJ3GIqDGcPBz4BV4+Zj6?=
 =?us-ascii?Q?nBBrHy0gKBNbEnwJ0M+FQSeulN9Anf+n04OvkC2iERASqlsrSi7sjEyg8KpI?=
 =?us-ascii?Q?HlF5p9kQro4bbSWE/KCgp0oLbY9S7YyIo+MiPxuaCZrrf1ssuZsthVKIyI/5?=
 =?us-ascii?Q?Bb8eBh/vnMna9WK3amMCfItu8BT7qRyS36qQ5C5QUme/kWQCN8/IsHrMRm26?=
X-MS-Exchange-AntiSpam-MessageData-1: lwNeiLHDo7M49mG9N5eb6gVuhSqFUXzHXFs=
X-Exchange-RoutingPolicyChecked:
	Sd2hhqBxPLfoHr/ZUnyIWnOXUKMXiZuv1MSx4XLqet6M7CBSBcwdEveGUgLn2K8HBPcMJ/5v+f4QxW9mmM7+/erCMbYBU/lAv6D816C/zyrDueIhAqU1WxIhU+PWq5vpxHE+YHflNRb3Xl534Z8mTBfUvXdi6hDQLLojLjlePYBAkh7aGx1HgakCjl2rBrr9rc2YV0r9ZcTjHjnez/3A4SB+dnYqS04R6Q5/ovt+e1wrq+wqq6peZ+j7+DMkSg2D51LGNNof7E+1QqvSC6DwSPsxXfPJtOFyOI53/rc7lnI34X2rd/kbkBLMLEuHpCx+P/5je9VpoOou7FwJXH/Riw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VuDI7O3tF4TvoEwobiSq9hrOXeDKYbcGirRUXV/HgDR1H+7fOfOBm6jzqXeEPNC8kv7/BBbP43b8+hOUZBx+W22KOvHa17MvNdB85l+w7VEdlT0tR3uz4vNj7AHz0sl3oE28LWWBUaDGLoEuOb8vaxTjSZ67oITzezWc8eq3WnVL6jU5bwgFhqfEb24rJyVf/8ACVVEBPA6blZIEbJmJCqft3jFKKDy9FwFCn73g34rNziz3FNqNe+zg200lmhADt6z9YHxT5L+Vwxl1qFWRERJZ8gbsynKYoqTD56u+jOZnY+SJQ8/tEa87b80S+VqeQWTfHPSMIMJwfiYlwI2JBKN5Z/8RUnP0BNkMKCcgNOmINz/MV/9KAIWNarPBpss6Sk8RdvHt2qWOb08pVpza+iU4oPQRPmoFr5XbquBDB32PEpt+9JgOiIWyx66T2V7z/d5TkQjHoZgEE6o5s4+fRMhZqUkCr6cQnmqJfSSt1eKrrjy0tJFJE48pL06Fqfee2MmnP8TisUvwcuXBF3p5QPR3cKn1RNWeF1zHrmA+MU4Vc2oYLDa+ks3A25xChMGygxlIxxI1Ak2MKIKh3iYVkDyfsnXGxTfSoHuc+3CXlBQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7fd688d-333b-45d4-a40b-08df5ce19342
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:21.9624
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bQRaSX8y5O8Wkmjh/GGyTcMOhVnOxRcRJPvVOKXuGOYBIZI2yj+RcdmWJlt0GEOo/akdq2+mmWTJgMBu6N9w1oBaIO/Qxnql1oszsHM9sks=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-GUID: WD9NVe_SMONHzg0dyTcn1ft4glbdr72O
X-Authority-Analysis: v=2.4 cv=RMsmjIi+ c=1 sm=1 tr=0 ts=6b24efd5 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=KMqyDEkU1asO13gELc0A:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12092
X-Proofpoint-ORIG-GUID: WD9NVe_SMONHzg0dyTcn1ft4glbdr72O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX8DfgzkFSo9/Q
 iP/nC3ams/Xcd2WNkkUgemml6+NyWUQlWqt3/uXJRKyPw1fM3K+EkoYhR8kuG1okr/JZk3cPN9F
 cnShQsP71CSqz2l+dOWQAp22cFbDgQVMiFwEMz6Uy3mMW/0dwsA7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxedw/rDd62Lx
 xbja4V7+IqsKvWTNRy49MDAkCelH9e0lztJs6bjD6sqqJpW7DL//dVQH7/XDgj7kkTcG/d/Z0Mg
 3Z83gECD546ZRzg5waBO0x3WRXSR7jHKklbITh8vBe0T6qLYG5ass7ImxTFZPGNAl10xowKpL5p
 dnPSORPwH08QZzEQrySNkq3nRZG3MDeeeIbMaALOmeWSfTXVIgwnAo5yh++YNJk4HWRJjs5FKCO
 eFhG7eyheiJkduPfY2cW5kx9Kd93kMCnAxsy40QmPu6UJG00vOwxhRY2oPNmv7vSJ9ZiDu7Rqbg
 izWlvhNKctaexX4z9QgkpswtZYQpysiXGW7L5+pnZMaFFpqiAyoE91W4ntIH/lngq+MrkaYGuWi
 8stx0VvA07mluc86bqqERR3OZyMzxoqCrv/T4Du7W6t9AkfH6isVUBHA8HY2dSquSHzjb9y9qoy
 k/1EY7SYG5K2ArHyvyUKdIRSCJbqQlHWtSjytSyU=

OCFS2 stores values up to OCFS2_XATTR_INLINE_SIZE locally. If a
short value is marked external, removal expects a value root, but
namevalue_size_xe() uses the value length to calculate its storage
size. The mismatch can hit BUG_ON() in ocfs2_xa_fill_value_buf().

Reject a nonzero external value at or below the inline size limit in
ocfs2_validate_xattr_entry(). A zero-length external value can be
journaled by ocfs2_xattr_bucket_value_truncate() during inode
deletion, after all its clusters have been removed. Allow that entry
and use its local flag to account for the root during compaction and
removal.

The value-root validator already checks that an empty external entry
has no clusters or live extent records before its storage is reused.

Fixes: 3fc12afa0cea ("ocfs2: Provide ocfs2_xa_fill_value_buf() for external value processing")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2c8a06c6f1bf..96631cc04dcd 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -242,7 +242,7 @@ static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 
 	BUG_ON((value_len > OCFS2_XATTR_INLINE_SIZE) &&
 	       ocfs2_xattr_is_local(xe));
-	return namevalue_size(xe->xe_name_len, value_len);
+	return OCFS2_XATTR_SIZE(xe->xe_name_len) + ocfs2_xattr_value_size(xe);
 }
 
 static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
@@ -262,6 +262,14 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 				   (unsigned long long)blkno,
 				   (unsigned long long)value_len);
 
+	/* Inode deletion can leave a truncated external value in a bucket. */
+	if (!ocfs2_xattr_is_local(xe) && value_len &&
+	    value_len <= OCFS2_XATTR_INLINE_SIZE)
+		return ocfs2_error(sb,
+				   "Invalid external xattr in block %llu: value size %llu\n",
+				   (unsigned long long)blkno,
+				   (unsigned long long)value_len);
+
 	return 0;
 }
 
@@ -2003,8 +2011,6 @@ static void ocfs2_xa_fill_value_buf(struct ocfs2_xa_loc *loc,
 
 	/* Value bufs are for value trees */
 	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
-	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
-	       (name_size + OCFS2_XATTR_ROOT_SIZE));
 
 	loc->xl_ops->xlo_fill_value_buf(loc, vb);
 	vb->vb_xv =
-- 
2.53.0

