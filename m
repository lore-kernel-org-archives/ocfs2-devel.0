Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630515;
	b=kUWC2DaQljOZ6Z3pyrUVLLqIXQfZmZMMeRpC9qRt7PiabOdbyGd/+InWwu9sF+fVa+Qy
	 0ZkxaTsGwbXsiMRyFbDDtMr3oRl84YzYQuM7HZN6qCAZsbvsRj9XQBEskXkNNFawA10wk
	 oqCHffpvSDabM/Fnja9xQjFhgXtQ7n4+E35tHTeKu0UGiHEMi/Tsb9pRQTMLUoSscuzJE
	 GSnwI7p5hjMHApTWB0Y10Fe0Dzkj5GeBe3haAP+TABshHRQ3iiETiGs1zU3VdsB17KiGD
	 MB2Ndqazp9l5HHXGaYd1CsIbIHUVGrmtq90FI3zgrabKmjceaLr/xKD1j/dXmooZJUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630515;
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
	bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
	b=2JAX8ZH5rts/5j9PtXadm4P4xZ03rBXygDjQPfct5m1ZR/a5A0Pr8UTv3vZfdTXubPeR
	 GQ+FUnhLXhFxsfXV5CT05r7K2+1+RfqFXy4ENCY7Z3wMgF9qMAxapkA7QxTRqw817ObD2
	 wbvi1F2R4zionyfjXLBLbCUV8Bdl7NRwKaWopmZADdVbb7PS4vp5lqvMd6jf/82/M7KIV
	 BjYdqBTAhGe/Kq0WapRFfmT5LKE53fzmUube01Fpy3fMVDeuT0Kmv7DaKNfAEEob6v1ya
	 OHkfvisXk1kLMaKRnHLxLq/2WoEtXlsSLoWZirMqEORRQwqLHG3IJLFhp1AMFsFyobg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="cmzQ/4b9";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=pJLjhQIw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9A1606A321;
	Mon,  7 Dec 2026 08:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9A1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=cmzQ/4b9;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=pJLjhQIw
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B72U1XI936699;
	Mon, 7 Dec 2026 08:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=; b=
	cmzQ/4b9/y1gLbdOz+l0kP9eQi2KPv5rVnmye3nJdAN6cE629QOr5tK2ADKmiFOf
	Ul1kA0SYzEJj+IXVe+ZHI1VJw+fdwujhzVbaUQt670bPOAYBauJozXYyAsT+Q81q
	UHMHOpMjCZq/bhMqjx6kt6p/NW4FbsrOOFeMq4KvRd+wKqfEXFczGlSLXNDz4Rhe
	aA7Xh5Tj2hoTl8GL5zGCggKpacEkbxdm2IYFlljiE2PtFx8qHgMj48CufdwXnybu
	RKMFaNxlJbwoU7ZJuge8lvhNi22QQE1tnWj96vxJIhh2sptvBHhZc6PmqH5mT+Rz
	i2bGIDyxq8h0OTQ+2Pvhpw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanahb5d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:01:40 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76hqws2434258;
	Mon, 7 Dec 2026 08:01:40 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012025.outbound.protection.outlook.com [40.93.195.25])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdq0gm8a3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:01:39 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X97svd+UWPcII5ayUJuKUdHylvgv/vZf/8643HjkDBtxzJk/8EKG8b6bo3xxm78Omw8AjCGk2EXoClvZQndy2b6itjdznQkCJaNPSra7WI0MDC5x0jsL7FQJWxusLig3bWRPmhOpDVI4oeLEzfeFRF3EI2+ubTWvWYiY9/d8mupZJfQaC7+wk4YgwBFsZTGXBYz4xYeRPMm6ZY7wgUThEXs2a83piQzSuHE7LKsVH9A3Clo44iFxahCn/5fbdeNI1N1AUIqAHMPdohA0YRQf5tGu0NWiTPCv1k3ze1FSxoTir/lSnTgf7CpXvwHWHXIG91fBrc+C6Eeg/k05a67RQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=ZWiH0Kfml3l97+RNbKl9N8bOIDmg9YeJ+Ve0Sl3isJ0U8rtLUW++UfVmGJYCtrKmKs5CiEYYACqqDOWa5OlcPj5Xnih4E8B5rpfWMa3uJAQ2FXX+DjFn0emSscntXRx36oS4aqbQytOKx+O5DHXhNOFO7P/pUqZ+TfDUj9fwLHLMB22mI8OH+zb4pGZOsFQPL5v1C4dZxdN5R2TSGnnzouM7krz4RkLagjwPQV4i/1hvMNoG045FH7eUzOToNs8VJNo5AIEgpOjjMaUvtaCRGHn9GO6KekDH0x8JCaVQ53MjQs5RdQSp+ZAhN6uJGbXdx9OS2a4TBGdxuagdmcdCuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=pJLjhQIw6jpJt7zKpmMtWD8uSZTUwaxdrjy70TzT4ispODPqy+CF2TLEwfG0qdk3MVEienCTJ5QP64s3AEdH+ZYHeMKR1VDRazGChlYq27JqBo55r2pULwvnyNB87LQcpmGljVXk6USQ5bnVjs+WWhqaZ/kDCpWqU8PXzklB5Rg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:01:38 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:01:38 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 01/12] ocfs2: reject local xattrs with both an empty name and an empty value
Date: Mon,  7 Dec 2026 13:31:12 +0530
Message-ID: <c33a05fb04bfb4d43f3102e2d1b254502f21ce2d.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0166.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26::21) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 493249dc-4445-456c-51b7-08df543851be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	pWYTEt3m0FflCxJUMpRA0/wP5Syknb5g2EnDkLOgEfpxy7MliygG+8ZAEEfdJdH2UkBNre3fUogcDg2Bc9soqfBexyiR7y9bsPD+nEdApmDHeaES/3cPwaCxVg6MLshg7vRTcmD5q/07aGQcn7VYVBWCpsjpG2OOR+18qTnSdF6jC074jzlO96Rdf+O5bHI/FjQB6EMX+iPggUEBY6ndlgdWVjSm+n4xXJ+rskbe97gRQB0YTWp8n6mM6pE+fef7ZFmvUpoyV/UqCBjeu8oMA1y0R63Xzv3PvokW0+0qXJvrOEAYrnspLveaLZOuf16VVX8BDj9qsApNInoWwlV31ewzuet59e9VPtLYLf8VDPjQkUo6ppPO890OPZzCUNqUnSiamao37ZXhPvRCbJabAKOFMB8ltIXmM88TrlT5k+dqm5/+e64nftamad8AwxpMq6LYlvktuTn2Y1Bj8INJK0tufQUVv9lKFdnP5U1Pn2bRhspde/0f3K7j284fadr+pPd3EPzGP5vcrLAYsRE1hs/+IixOr1+/t1It8wzMg/jRSWK4XzcOi9eWBgyiMw0w3bXvnZAY6Sa+WWSc9/KvdRpMzlcjNL4xrX2Eop6S2gU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nYYJn+PFgxQ1iHknqPnpMoW5CWQfwjiqV1xVvmEEAKnN5r67/p4er8vk0qnu?=
 =?us-ascii?Q?iNInk/lrrK+RDy5xMgI5oB16ntEnYZNJiHiF4olcnOoQFUJaPb01Yszb2RaK?=
 =?us-ascii?Q?JqrPdtYw2TIO+OltlrBjYV6dodtMQkXCoPjEcTWm4MaBnxAB3fPzHUfG8D5F?=
 =?us-ascii?Q?dzUdv+zBx57YGHnd4/c1xISyIvGXP6/i70ap2r6UIFMjlzSEBjD7cNmTFpL8?=
 =?us-ascii?Q?Z6ivnRd9g/xd7SvLCcS2PmzNO4RvIjAhW4HAeW2iY2r6ITxFqPcp96HEDXU0?=
 =?us-ascii?Q?MSyorPMCYeO+wy7oB4TTs8GaDxEjzHpUj+Bq0qj9uW28ZWpSbGcP0GZbTTge?=
 =?us-ascii?Q?S4fM+NweFISLEwvVYVEALrG3Cj9ZYyoZ737LOlW9CNshRIrazA5z+ROlHCnM?=
 =?us-ascii?Q?w48R0MonEUT8o+7IxHezosFC+lwh58XhPlQnylckTEkd3I0ArYAMrJePK7DO?=
 =?us-ascii?Q?4ryhaAY17sV3QSJ/8r/TERUbibygJz8wG6zLNUSGzuNL1f09RJ9mmsQS72QW?=
 =?us-ascii?Q?PIIWchk7vemWIbqBfBxYVAen8z96GIJ89+x6wlUYi8g8juYyU1/gjpAK7I1z?=
 =?us-ascii?Q?+22yoSclTjBsjjSxRovMElU/zo8c60RNIr5sdUSHagzVKuO8FxM606M5WI68?=
 =?us-ascii?Q?u4YScupjqyjoQK+By28FNjUY7isVAcp9CnvUZ7s9I3K0CdbIQLSOcNrozaBj?=
 =?us-ascii?Q?VB9Lh2coyvtSgIcPCIwDQl+2pMntAUpQrYZvmnBmY3O2wA6NZ0asfi5yZ4Ca?=
 =?us-ascii?Q?vro2G9dcjBjrGUmcXfmAN99mYAVyAkLiFTBi+WBGaBSW+XlFjYep4XTzBBze?=
 =?us-ascii?Q?2JR+qBceNh66t9a7Jsomawb8ZzrFQwKssMbXVF3p3+KBo1euuNydrV8jrCGu?=
 =?us-ascii?Q?8/CnbchoYSzPQfaml8o0XCTdaKJdyJHuJf9lDy9OYz1LpyTcy7wtViPKnXX/?=
 =?us-ascii?Q?kIKtp+AAJudErCYjAqmKKkOSjC00r5hw3WzSpXvLPqSG5gFG20ih3Crn7u/b?=
 =?us-ascii?Q?MUgeQWwLG5ayw5YJubiQeHHNMbvAfXMa3VvT9Rus7wZMcEI9KNuGbJvs8R8F?=
 =?us-ascii?Q?/esTMyeIEsZ117Omex5pWOfHUYX8Qjha2rLGHgPAquQZjtqmGF+IzIzACf5d?=
 =?us-ascii?Q?wtfSWrQT8LQFBxySVIku23TXCBWVUb6gPvfFrUnr4NHnXwZMb4RvU88HOKnc?=
 =?us-ascii?Q?XX6c4xdS2q6GqpVODj0+CAGup4mpQqAdmsvCup4szdJEo7zbFBNF0LNzEna8?=
 =?us-ascii?Q?+E4bF/1mKhawL4AjUJqt+GWdVrXOfO/YA8+K7VmQaGX8cuIVwDZXaEe/NOsG?=
 =?us-ascii?Q?tDEx3OxwUtrUc5CpOwxXG6d8IUMPBaj6ID3rugFDKlLaoGsJJahCrmEAceVp?=
 =?us-ascii?Q?GTG2OIy11bAaaDatUD0Klw8SDa7+gafN98y5WqdJts9R8ZlHwt5wDGcS9qYO?=
 =?us-ascii?Q?KHPN8xlEpuUHW4yGdBxAgH7t8M0d+cxXlpzY4TdZNhdUajk97sp5xJjHlw/j?=
 =?us-ascii?Q?WDB+idOAVeJYcTQQ4izbp0xYNjFrjU7o1V2b3mJX7zvqJj2TbKXY8fVadSny?=
 =?us-ascii?Q?Zn6Vcjo7xzg5ngc1npaYXmV3GLI9UV1rjv6gAnf1dOgN9LRHP+G5Q+M9n7JC?=
 =?us-ascii?Q?9WnWEoUtecoa0LRRPZZFezywNkDu73x53GksCdOIy5XqrCCxNCoPwEMDySrm?=
 =?us-ascii?Q?HnpbcuhhSsNTSNy5dCD4Fb6u2jdQHxg2hEFWUqSeI6m2L/npBexyoR/hSuXZ?=
 =?us-ascii?Q?JrFSQjghchIsiha730SSiIWUEzIp4TOXLYGBOsJq7bwEXr89zHjfQ0ATJcNA?=
X-MS-Exchange-AntiSpam-MessageData-1: YwG0KN+SNXKDKqaRFfZWM/6KPkUFpt9D28M=
X-Exchange-RoutingPolicyChecked:
	YbcgJlCEqlEPMmKL6kUXqmR1JBE+T2IKUjaCF+GEMFbw/LgJm8sGmMOMb2XX1JtWlEgUcHV4i0MIczAMSIWKLtfHoKw08TsqIk6t4xYtUIPYVP7lfag4JGKi7xPOhzhSXWnGZpMq+LjJyz1qR4vY8CcQVQfL/byEgdjjvJecqaGGSJEcrs12APvM4eF8lka3g7jtQhDcRKX8mPS1z2hqDAG5ShYZmI70euwyHq1rMSb+26AKjBgIaVufR28p948QVQtc57gUcf8Worl6MYfpCriH3tL83vPnmKu++6Yw2YO/HF2V4C1QF1T92u0//X4gv2HuR2lMkUujwX2I6gROxQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	izkhgz1KrCz60MMGts9TqLZouKIR/2AsYP3aikAiudAwkcqWf2VdKadWP8QcgZ0HnbMB5agpC94Dsjd1epOnTo2I302gnhmK1o8M5hu+2P2becg1GFFNyyro+CFz+fQRjQx9Gij1MLsW9kkHhKNJW8Ss0G7ZHDgXG4QHN9hMOaEBHzCr+jIf2C6SSAZHI4vdCpjZONlfZNtlqLQmC9o27y52bJk24ywseF9ncIS7e36t788bHBnRKcAhu0uOoIPqIXus38u3TKJ4F4tW7TIHRls1A66nPBDkSaiYhJDmDTEAvKYzb0JOsV2047CLoEITnzdKT8mC/qyXpkAhrgmypGsfcCbob3GtWm+p1dfM46CDC7evgFLQyI2/UM7V6d2NvGgGggTLaI0f2MfffZz46h4YbHeePO0FadH/jlyUjqMHoOEEr3D7ohp5vl4YpMQd6+i0SQ7YdKHhQhbzhhJpvkzXMZvQWW19oUhxWkeWBY6KVi09HMclUkn24yE2Oh2GDT0xaU+JLmuGrWIZBmw1W4UxFKlfID9+ZiD5TfnJEkClFqJpHIt8WDTAb9rvTgKZJAizlAixi2pb1UXleWFD0JNOw9DVD+FSQ9NVv/ZKdpA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 493249dc-4445-456c-51b7-08df543851be
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:01:37.9689
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pbj1A9rzskGjfxW6ADrkYiQoP4irMbjp6c9joVGfzDWvSitDZ2P50/Pb3vsEDwIhevK8+SMpC1ORf5gNSVf//YiPCa18z5XiAqJBo1cke5g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 phishscore=0 mlxscore=0 mlxlogscore=999 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXzSqX5KEf+L+P
 /5wGNqjvU1QpVimNwl6ld8z4PKqose046e81k31N0Z67knsp2LHZx7GdZKVp4vX/iAX5OgmfYxm
 vTMmppiUmR0839tWIiLSkXEhuQk3KX7XulixyGpDqTJ11eA9J00j
X-Proofpoint-GUID: vy50SPQJ3r6z0hZntZKBwgUm5qm5m05e
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b1667e4 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=r3Y_eVV57GrTxlb8baAA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: vy50SPQJ3r6z0hZntZKBwgUm5qm5m05e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX0FgqVBjidOFu
 y5dX49GTYOb7ut6fVxMeia+KGaoQe0qT9UzYJteeDT0M55xAmT/I/hzjBYOsgeXopOkDSBwaxO+
 OwzBUph+DgX2/Hxkfo06K04Vd+MXswa+lCS/VW0JgL/rTYjPMxUvK7UQo+hW+KIEBnNzGqtEsnP
 TZFtoMLe4bHpSfIecNczldHA4Y4yLsgwts4uE0ynJOSPHiaiEN65rj+GfCGPdJKJ3uBGeV6SLaF
 NZ8gNR9e9Mg8YLzwjFQAtVVeNNT6+/kkBmJ9QBa4gshY4wJ8W1JRFuLLbV1iXJWwFFKNS8/zWJp
 EFSoq2zY9zYIdqfVWTHXAPHITKpm0qjOzIFAbW20gYkLE/CxggmXj+9DYZ3wRPWNyeMZxCs7TlY
 e4PFqv87dAyfOU3nY4Xr0Tgy+O4ABd5uHE265iKapc4ooC1vpvFUbvsRHBjdePy5HYRrgNKQyP+
 nKXuNU8sudMAMim1J6pf9RIXZUHTTkI84MDE/oDQ=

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

