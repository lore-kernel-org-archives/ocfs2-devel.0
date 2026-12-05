Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465704;
	b=4vIYJEbnEj1+BeC+Iuow6Z6RHOYnLG6epldi72lGcc7gg6gQJzB1manW0OtlrzJgredU
	 ovPyxRw7o7By2Fpd5mUlER/wBedlyT3p2k3kouuY+cxzkzngBBg/gotMRdIONJp8grl+n
	 B4d2CTYBweVHqNYwmVsb4mEHRTIZR0+ExmneGP5aCuehdAqWCF8m0Oo1T7lEdlmu+OGlL
	 xL7DkuzQWxAMyB/I4DXCf/jJykP4ZvPy0mCIycAkLGukk38ZCLA2zTCXjszHUOlqxCfhP
	 g+SK2YiFjGyNzWLIPf+IzlW3tGgjphr/O4Hjt3yqATSkExfaDD2xTpFrnZ7MH4wKerQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465704;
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
	bh=GOfS5BDGgc09uKpMELn1izx9D7VDOHMhN6nt9fjagUk=;
	b=aGs0U/bKCKbpOBnNuRnNYjqJqvrcDTeEx1BSgdEenWvIwDMGptl65qUmzySAxEGlbHYv
	 4SQ8rOPbrdvarHzZB4oNGMdrZc1o13hU0pstGWxGMYLsyzCgLGLMvvgBKj9brqpLa0ute
	 rGKRlUMp6oVk7bhl3NTIHfBC1sj5dQH9G6ulyxPAAXSHSxSORBHDyGTvwI8r3TqLyuvam
	 CFyglUxrwgJtp03vfGNJwMOongIAeRxcItjNGtB0o5Wa+QUKwy6I5jPEojsfHitixNAgs
	 Jc6ME2eQ6sTn675RdnvpltBoxYCFXHQlsAP0GzQKBiDf77FhcdmRwiE+XvW9PSfq6yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=us3zTdx4;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=gy6b2dEA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02B0606A338
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F02B0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=us3zTdx4;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=gy6b2dEA
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59UuQv1110282;
	Sat, 5 Dec 2026 10:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=GOfS5BDGgc09uKpMELn1izx9D7VDOHMhN6nt9fjagUk=; b=
	us3zTdx41+2P919RiLB3aDlXC8TO7r10BmL+n9bn5HSSVbS/p4llrgCOrgZz6oSb
	375iHVxqc+0ij6zgFp3p52Be4BKt/wv0YK+yjtgPl7RP4XTrGVkU4oh60YoT22jK
	hT+ZdSs42n0n6+GcmhDoiKw1YPUDlyoi3Js/Z+QyyVAcggH+GBCwnFWllalemTWz
	weSAiSt3K94clWNQ6bHe0mnSg9H2SF091LiCTk1+WcTSQRgr1q5q23Z/LmxdRUZe
	VYzAP9qr8eblqvfpbkP+RdJx3WU9/6QVpggqko1076LsrDa5OrCZTbxYTtfbGaDm
	IsnJx2rQAL1KtSZ1yPgafw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanag505-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:14:57 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5ABOHD2146014;
	Sat, 5 Dec 2026 10:14:56 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013035.outbound.protection.outlook.com [40.93.201.35])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jcgn00132-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:14:56 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iuz/9O74do/+kfusMokiMXoYjoCh6OrX/+OMMOpy+M6ojgUWpP16C+CWqpUvlCg9PsJ4IjziLnFUWoFDvn5micQUURXCqo+6mtgLq18SJockVn1+v0qR4eIYHXTPEwDaqtFat2P1Z/+xiS2IyDiE7QJPX2sEg5QkD2ckPl+IR1x7XGbJV5RMWKezjWgfQgkDgwNINw8sVtJ0P5KDji3nld8t3bPR5ycEHu+hPvrEtmJ9JQhO7Pb+mdT8HVdmsHuVWWcwTgX78zaZQ9sw8vHfvqU26EhH1LhW134xZH0NrBjJjL6ZeIIPf8YMf04AqjfF2BUNCWbJYwZ5ZgjfzvUbnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GOfS5BDGgc09uKpMELn1izx9D7VDOHMhN6nt9fjagUk=;
 b=INDXyzRxq7f8nRQnX5alJ9jAluqhVnjPLjEEJmMLEvVLaGjfvU/FN2NTg06NnE3RQNLFKytCLkrgqU7A6Uj+cbF0LiL3Ka3c1aYz7QOPvIPudPi2FTCd0Dll+5n+QygtfOhW4dcQ+edybB9nJgrsEDvFpe6l6I9ViBhGtPVSR/HRWsjR28JXtKaQ/cU21f18Zm+Cb5ov58wHDWYF5fMIltv14Ol/7VTee83OigtRWYR8VvPgxwNGkM95OpM/MnLwTO40uLPDv4RKCMihdCAhB8rk44s5EnKWo4wQjw15CG/xO2MqomiPKmWXWfQhWLxswA7BRQOYgUoofLWJeaQGtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GOfS5BDGgc09uKpMELn1izx9D7VDOHMhN6nt9fjagUk=;
 b=gy6b2dEAeJihgsXlICPu1DRZ/uENeRpG5gO9R01xa5+MvkW3kQ/dLAsz7vHaHYOdajo5TDtgpDnL7hHTEoqjRM2NdlHyDthJ2SigcXT+AjhP6mR7QHv13fjFu8ff6owG+wnoq+J96ujzxAfRRFDxc6L51s6VxOP/jliLv1Xb+o0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:14:54 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:14:54 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/9] ocfs2: reject invalid short external xattr values
Date: Sat,  5 Dec 2026 15:44:19 +0530
Message-ID: <5cc097457134bd854809a072803f710a32c6b48b.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0255.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:21a::18) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: fa5a70a3-c810-418b-d516-08df52b89b4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3RaaFAz65hcs3mFrRDsEKpAA2UPvCz5AoNpkZ8ocpOdkj3F8UdQtXT7+oR2PiJyjTr1lAGeh00zEU+dJyHQkwf7boiRn6rWtQZY13s12oxTQUiEaa0VWpghMfZJNJyFwsbWsrnDwvHJ+aqKq5XQkqRBksY90EaQw4M09S9WkWcYnHEYpY9LnjTB3i/L9bQ6TWsnLWHT6e0qKZV8stP4fqmfNXMwZwt6eBKGuaZEEu2UB5Xvsk490bWmhVJiXJhnW1IBuKEkPp9EPZj9LW2zCNVGVaQPPTwzsURNE1KlL9bowoY6fP1gOSqShV+YvF4Pbion8MSmHpym5MPFnKvdhrNbhJNtssQjN1H9cQQcUFB33vkGlrNLNju9YACjg71UHl32GI46Ruww0bgiIgzmhwxDogAq4ZAVBOXWeGsUE29s3dKIRTtZj9S/wm/ldUr93UAREey71YZOBxh1viWowpSu1qbYDRtRnaeK+6ArA3L/Mn92BbsmIPYMQb8ENfhWz1678PgmwUFKBz/CaUyHKfPlrjx5jVDymEfnxGO62SjcjTGElgUZgDEQD2v4/YaYvC7y300r/4PtJwbtW6RPplpq9aUOfL7l6O4LVJncBfprYGbl9+usgecdd0+m8n84TjsOGqgALCHwFkhDiYHBSN6CKa/eu/0cBTJzwDFJV+CQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Z/g9tRcSWlj1aAaNPYCW5iLePg96NzYnOKJwLz+iwiAGzeS90S0wwK0V11WA?=
 =?us-ascii?Q?LdSAuEkZCyWhswRefwHtBh1W+fLBi4geDWqfZ6YM0KYD/dNDMylH7Td4PJ2Y?=
 =?us-ascii?Q?aHIzUgFQP8YihHBi0erbhewkFGbhtxGYrE7t8kC8u+92LRfLmjYE84SqhQjt?=
 =?us-ascii?Q?9v91fvG/kUHfYOKTC0PZJINK/HZZXfPXy5dIMby5vh1eIKvLf4s3CJWSveY9?=
 =?us-ascii?Q?SnthRPqbWUkigPd4T5TyY/LADuVW98auJyeGMTkWk0fsJtnbotRpadxpERdQ?=
 =?us-ascii?Q?DRczWPGMoVE0tHzOKIA+VOOHqGEW6hITtLH7rhQqLkP5ZhwEjHNGOaTSk56f?=
 =?us-ascii?Q?UVpbfpnhB+UkTC8b9xf7T3+wpWcX4gQWKN0yx/5ulL9KCYe+sxZEVdZXj92J?=
 =?us-ascii?Q?5l6HD+763XcULUDhMjPxbut1u5PyX+XlBZuGE6BtW4fZJblMF++XDZwIuo1c?=
 =?us-ascii?Q?QJClWcYFkUVbRrVSkaoDd3Ca7dIW5DeqdXyVLl3SOcT0ga1FHj8DOsL2GvEI?=
 =?us-ascii?Q?3kLdWK36AQ/EtnvH0ZegjEweiYuv+uPp0DyHZUiWEgZXRUJ4Q+FFdZvVe4aH?=
 =?us-ascii?Q?owY7JaRqTAKMAq4uMPfCbdy2hUsqK7WY0uquYj9gbURgS8GUSlbFCVaujRwT?=
 =?us-ascii?Q?zkieUYoVsI0vB46WqmTgzjplv4FfO8HOulbOyTO1p7TIHyUTTyW+NZnMUmcf?=
 =?us-ascii?Q?4fkBSCtkkE/OCsTotfiDzS7anGF6lds3AJrJDNuiI6oklxM6926uzSZmnUsL?=
 =?us-ascii?Q?SPY3o8CG8Ch4iQtEVw0jMKkhY9JOeJkEwjEc5LoSzZ95kXqcXZKZcUZjssyR?=
 =?us-ascii?Q?/YTqFwrVPthL/Sl4fBMzI1Pj/Ueep6n1vVgWpbPL3cQqzih8Lz96SzhXKCSx?=
 =?us-ascii?Q?oNtOla67kUClYHR9JcgZTd36T9DIhoMkjMZ3LNmf5PhSCotBp3k9Z4v0Of+W?=
 =?us-ascii?Q?ZTqicXU42eQfFASFFC9I3CKjvBg8hXrt1i0spG4E5j88DlShx1nTMxcY+yUw?=
 =?us-ascii?Q?kVUqLeC+i1TI10wWcUbpXo5BQo0HFlXwT5/c/AgFpWqf/pqTVDSn8hx27c2E?=
 =?us-ascii?Q?2bVE7i0OymfISgxdtX4yN0UOvDWRxjgqnC5cVhUnFvBqFH/cwQHMMWQxkO6r?=
 =?us-ascii?Q?CKoH/CfDmG+Sgfa6nw/ba9WaYuQ7GXA5IB624uvhR58Zm4WM+sPG4ETjDSOM?=
 =?us-ascii?Q?+TNbrsB28vv70sPwuEzjcv4L1d2JZjrXBsv1FlCZzlMENQ3+YnzZLE7IRN2+?=
 =?us-ascii?Q?9Zxp95ZbWTs41TgaA2nSFg4J8MAANiQuAgUIyDp6nfs3q2zCjNwrrhK1V3cv?=
 =?us-ascii?Q?RaPNr+G4PtN2eSv9IhF/kFV/+v9amdhnpaBm0ko0JxKMKio5YxYtTJLyaYMp?=
 =?us-ascii?Q?gYAXz9a7EDVLueVVOSFCm1ba3MYe676I0Wc6yrC4QwswjDb6HpC/M7SZk9Q6?=
 =?us-ascii?Q?QS2S6MS920d3PCF7UDd59o+EcCch2m962pyofJHOcFfRI+Y5NIH7dXYyrKXu?=
 =?us-ascii?Q?6ZzypmPgNXOjmPDZePuKxRNhswIDwfdAukJAYREDzfaZGVDbVWFzVIPnwIah?=
 =?us-ascii?Q?7eKv+VrdAGluQM3jc+1XzpTxaDajDNgDv9d99tL8OfHRT+7ESIhpn3AZnJLV?=
 =?us-ascii?Q?tcQhhvHnBj9y4kY+quvmo2nAXNMLLqzj0/6EdF1WsCf+ST9X+Ayeafy1EO5v?=
 =?us-ascii?Q?9NKCdC5K8ETuOOpzw/GL/CkrXwgqVMxKRUme8YSOAAbfDWzNI7/VDa9FnLuz?=
 =?us-ascii?Q?Rx/JepDpo2iF+mOO37M1geppF8yTAP/sR4F90ysY0Gqn8lz9Xwfe9VjGoBW0?=
X-MS-Exchange-AntiSpam-MessageData-1: ZDuT+Exl1FAx+xE5+yofl6sRKE/AopuPL+k=
X-Exchange-RoutingPolicyChecked:
	M7752vOQScasYPwUmdYBwY5ZBmi2Vxh6/GJ/sCvASK1mNCtXVz3sjsv13FThR9weKB01HSd2b44M/2CpRUzWAw5w9crxF/rueiiLnoxbu3HZRMIcZFTAeGhac3VQJQs744zFlNi7JtQaistCQkKxM1k3uUt+vBzWZGdy5WeZ6tfQCXR7uVaGnasr18v8SAqscZKV0GAhJxj6Y8bIrRd6u7ubv3KLrx1FwZplzPz/iQXhD4pWqPPuyg9+pqo/sNox+sRqyRTC8RGOLD3YHPoxGDHEOrHlJEfA7wbWmnP6oIDeXHWN7k/jdjXodWTAn5lMfO4Rva3eus/k4PJnQVHeZw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yyzRoyWmSdIeWILlq1gh4j0JcIYFsDdJRezDjXSgKVciXiHfkbzD6/UYSYnGFRTveEn+/0BuOCYyzOpDLowdFW+iOsjO7NbfRJbKGYfY7T6RedVwbBy2P+IJ/sFZdN+LqCWucy/Jvyg3ZTW9/UGaooAIAs6+A/iM9YAxG7RnOb50+p9HRikhkZAerd2Vi+uSc775APtZSaoOen0xG4puIR7gTXAkjw803eRT7F3elaDjbpE51Eqz1hkCnzNxJlVz+49pL25o/FI9aHaf0VT8A/UXI2hX/v55LhnZZHs5NcoXwW9qwgBu+IYMOCckp8i4sRWGUL0keivOr3yGP39N0t9FdSd5sCZphUfpAmjxPGc4RezxaPZmh8pqUujj69P2D0HmEAHQJfJHhWTzAWwxP59NdITbYJGqG+Tzjlnax3TMErHYvyrzYCKIQTMcr8SqXcyp3345r6hRcgaGkScpdr3yZDY6oyY+GxgICNq1IwsHyRXliBNnjWrPVJR517OdJ4DmDwtc6zH7bqoJQchE6uQR1j02VM3l79NlynXHgKU8rhFu+yK91Ep21DreWxAA5qxA2XUH0mP2xSiMIumGy/Awo5qlsfVStoZECVIMZxM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa5a70a3-c810-418b-d516-08df52b89b4d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:14:54.4525
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HU6dxmKa5mvlW632AiVOVAWH6P03aub4x7IVASQhSh0z4ZpYOF9mY7Ax3PqOHt+rSKhgR+pF7alxlUh79EzcWvcM3xmHGt5t9WYocS6ZiQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX48n2nMMcA/wh
 MsarU3Ua9o66NXI2q4/VqqC0yDSp85Noiy+z+AbL+ndcCtvlwAe2uOGcOVhFg/js60ahApcANJj
 KE7sEQTY9g9E2OHH1K/AwmL1zp3wD3MmCSpjmjr1rzUKETMXK4op
X-Proofpoint-GUID: p2i_f8kfJNCXvcG4QCyhB1KaQ89sNhJr
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b13e421 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=idffRNe8zEc0Q6EwoIcA:9
 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-ORIG-GUID: p2i_f8kfJNCXvcG4QCyhB1KaQ89sNhJr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfXwOrCVKUa2ySJ
 6w9edmDl8E5tLuzB+rvXxrfxz+9zNhdX2uukRPRH6KWHm3EHleMgykRfNfzKklezrxMMZyf9HHZ
 IxCiVcW/KbyYTuU7/94AABtuhWJYuS/a0M1b7Y9gl5DqgGb9qQGlbmA+hdk3VoCuDAWoH1o5wOj
 sWO28tZ01W2amm9lxVXswiqK6u8CTKMqR2fy9bcKRCCD67ljXcxZHcHgmASahRG+5xPBxwukueI
 rwYwKidzqUCtf/kfs4cJ9WQhFdDsKg8uq0hYAYpf/k160mVwcdaSrJvu8LzIl6SG91E+TQDJ4TW
 +W7zkPfBpccAd7EZpmYgqfnarQxP90TlMAshMIAKx/0tPmspdj1aQSiuA7SbNCL5DdSTakKoKj7
 vaPdVdUI9OMjiLPY/cGc1omv3H1LMJ1U6NW2UKUdoBNsJ6/oI6M29rHPhbE5AjiK0qt5o6ipSUs
 Unhli5J1wArVtzSbYS65cnLFtw3A09VlcZOe39LE=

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

Sashiko pointed out that reusing an empty external entry that still
claims clusters can hit BUG_ON(!orig_value_size) if resizing fails.
Once the value root is in bounds, check that an empty external value
has no clusters before allowing readers or writers to use it.

Fixes: 3fc12afa0cea ("ocfs2: Provide ocfs2_xa_fill_value_buf() for external value processing")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 52 +++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 49 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2d32cba2a36f..769e01e61a45 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -26,6 +26,7 @@
 #include <linux/module.h>
 #include <linux/string.h>
 #include <linux/security.h>
+#include <linux/unaligned.h>
 
 #include <cluster/masklog.h>
 
@@ -228,13 +229,21 @@ static int namevalue_size_xi(struct ocfs2_xattr_info *xi)
 	return namevalue_size(xi->xi_name_len, xi->xi_value_len);
 }
 
+static int ocfs2_xattr_value_size(struct ocfs2_xattr_entry *xe)
+{
+	if (!ocfs2_xattr_is_local(xe))
+		return OCFS2_XATTR_ROOT_SIZE;
+
+	return OCFS2_XATTR_SIZE(le64_to_cpu(xe->xe_value_size));
+}
+
 static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
 
 	BUG_ON((value_len > OCFS2_XATTR_INLINE_SIZE) &&
 	       ocfs2_xattr_is_local(xe));
-	return namevalue_size(xe->xe_name_len, value_len);
+	return OCFS2_XATTR_SIZE(xe->xe_name_len) + ocfs2_xattr_value_size(xe);
 }
 
 static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
@@ -254,9 +263,36 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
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
 
+static int ocfs2_validate_empty_xattr_root(struct super_block *sb, u64 blkno,
+					   struct ocfs2_xattr_entry *xe,
+					   const void *value)
+{
+	size_t off;
+	u32 clusters;
+
+	if (ocfs2_xattr_is_local(xe) || xe->xe_value_size)
+		return 0;
+
+	off = offsetof(struct ocfs2_xattr_value_root, xr_clusters);
+	clusters = get_unaligned_le32(value + off);
+	if (clusters)
+		return ocfs2_error(sb,
+				   "Empty external xattr in block %llu has %u clusters\n",
+				   (unsigned long long)blkno, clusters);
+
+	return 0;
+}
 
 static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
 					     struct ocfs2_xattr_header *xh,
@@ -1153,6 +1189,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value root is out of bounds\n",
 					   (unsigned long long)blkno, i);
 		}
+
+		ret = ocfs2_validate_empty_xattr_root(sb, blkno, xe,
+						      (void *)xh + value_offset);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1275,6 +1316,7 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
 		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		const void *value;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1308,6 +1350,12 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 					   "Invalid xattr bucket %llu: entry %d value root is out of bounds\n",
 					   (unsigned long long)blkno, i);
 		}
+
+		value = bucket_block(bucket, block_off) + value_offset;
+		ret = ocfs2_validate_empty_xattr_root(sb, blkno + block_off,
+						      xe, value);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1917,8 +1965,6 @@ static void ocfs2_xa_fill_value_buf(struct ocfs2_xa_loc *loc,
 
 	/* Value bufs are for value trees */
 	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
-	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
-	       (name_size + OCFS2_XATTR_ROOT_SIZE));
 
 	loc->xl_ops->xlo_fill_value_buf(loc, vb);
 	vb->vb_xv =
-- 
2.53.0

