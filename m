Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582809;
	b=GLxV1y8NQ/DZxLp+QByx/DAYgvhR0E2ewP/+ee70WmvdlliS0+VYaDnWdCeI+yuBth6M
	 8PBFzIkAenJWwB4O5qc9CMXahW88+HW3+AO65CLKRTG/pPTz2fe2Hn9DhiP87WK/dZHY2
	 UND2hLtWSkjjH57cz09OF60uOo0zX1DZsxmiNOrNAvgeny/7akS/rRE1BDPwkWEJHmiV2
	 Tdd/ThdRVEN8mpqJnZWkRlIHTd1A/QBHTfrK7WwIYMCY0JK+7tph66px0PvJQJW3a4WTK
	 C8Gkx4wmO1p9gKTdBxppLD0FoREOpAwsSl0WQCWTIxvhXDdDJEzDv0Lr58SBMT3sDqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582809;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=gzvMAnay3ZR0ujJ5WWsybow6WVPUb4tq4ZJkQq1zm38=;
	b=0ZUWaLs8P5yeLcTSHBPJkR0eR6QEIJVx1lGAztDo5Hn2I9Hy5gS8sG71fGnvDQwctYew
	 d6ldzqr9rnc1wwK6FLTc0tWKcJ3KMDc+51+AOb7c2tz8m4Ro+p2qbr2lkSlaCArgiNMtV
	 xZM/skTPdDDKgJvS8/6j+aI/mEOLoLoJtXnhaOiAmuEjqqmyDtus8843OfepnwaKb6zxA
	 l+4JUzwogYDyE5ItOM1K0NQVCU6AtobD68nWq4iHaH6hLGgVUDWaAVw+mTauPEU8BYET0
	 v1mwcmCdmy4E28tufNYfjl4lGhrL5BNVswySmXlOKIslrcY/6nfvSJgHLbzALwHWEcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SmX9KXe1;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=M6ooGyfL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68458606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68458606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=SmX9KXe1;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=M6ooGyfL
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI1JjdC2825033;
	Fri, 18 Dec 2026 08:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=gzvMAnay3ZR0ujJ5WWsybow6WVPUb4tq4ZJkQq1zm38=; b=
	SmX9KXe1l2UE6sY+YDgv4nlTdfrqCmusbyNvTVgpcXO5CEh+o5B0iOIbuSfRrlw+
	bNPjEDi8MMYitDb2oa/ta0XheMHMJu5iIXzpNwdQbfjwhJMAtTZqI6SG5A4iGuqh
	htqsMuwRogzJD/ZlZBI6kEHK3+A4rNEPWyNXLtAfONAYvMJCF9euLbwcANveWvNB
	OEh/63oG3K5xv1KBijum8smerNzcd6mzW/lk4PnCXHqxmnPRN9yAvnPROIP5d5Iw
	ocbChjJ8bBJ/VDQ/daJsYeuDaDNKfJkYJZaIf5Uu/2LpSgKzaNfAgjHU22Ec0kQq
	FOhjEPujqlEn4agsKeBmbA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhsxq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:20 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7ORlN2798525;
	Fri, 18 Dec 2026 08:33:20 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011012.outbound.protection.outlook.com [40.107.208.12])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy74dc2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oARVJVYrO8X0djIKtT6ShPTqI45YNnFvnVkqwZ8PGtOMtWGUvrtjKtM3CmD53cqzV29oVSo9jX294tBwVU91P2tklsafW8rgZ2dDnle3mfSCyppLO1qgnK8EkToyWSGVqzefBJPXeTbsbdi4UVQYBPKgsT964Cxhhy8FcjoPXvU+IGtCMmo6Ds9NR0L3lTnCRqUgqWz8rFDp5Th5huSx1hbvjXorZD3dpxt6gxq7T6T+plopeac0aUZLBlL13SP73JryOMug3q1hxLYCwO2muG1u7KThgAYg4yhRvjkqbA/oOZwCtLyvy0cMcqBqYQu/v6tx1G8XMyTf35KJdZ4YRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gzvMAnay3ZR0ujJ5WWsybow6WVPUb4tq4ZJkQq1zm38=;
 b=KyQwNtbo4YkLapWZZB7hJr7UuOb0y3Bn1VZEM6NDU+IMUCgT6k55PQZyEsHINJp25WuWOMdklh6uFFK0MnJCKfYcfSOGlHZ+dEqFeWEbeCrolnn0FTylQzfkCnh6aUcRFOTLFQGFQcxiU5lGXQVPUXdwI5Z1rvDhhtED9ElDjuDOOUh1c74i9lWpu1a0vpqrJa+U8ANJUds+Ecrz4HdZs0lFIBzN+izJx9yHQlCLvFRrc+kDf8g6UrUJsNLZrgJxlksq/214O0xXc9a2sCQYvU5Cya8+6idZU58s3V8vvoNmerBQiqKbZrltKPf6ocG/6Hl0HkKO0bVdZLdX6l5N1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gzvMAnay3ZR0ujJ5WWsybow6WVPUb4tq4ZJkQq1zm38=;
 b=M6ooGyfLfX1MTRspauGnkHyKfRu4Kzzg/V/4M9DARGM/CZ+ZIhUqWlRoJ4nWQYU46hcYidHVLuiNGzpT6t8PJR4i/VgxpvovTWzGNXVHq7tukQ6St/4Pc8Bl/hzuqZ/pNosVV9pbFIlnte7YKtgZbzHcaHOXkDjvPysi0Jb/iLo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:17 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:17 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 06/12] ocfs2: validate the extent list in external xattr value roots
Date: Fri, 18 Dec 2026 14:02:34 +0530
Message-ID: <32efe1e2b61fdc8e0b3e48b4e24fa6db1cc778ee.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0217.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:ea::15) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e20a9fae-68fc-45a0-11fe-08df5ce19083
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261026130827099003|261026135527099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261021130227099003|261022115727099003|261022113327099003|261009223027099003|6133799003|261021135927099003|261021121427099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	I/KXd7azCqcuTxstrVrwpfRWgolto3Q7nn7SOf0xR/6Czg2CvQNvARsqf71Jj7LeZTzQwka3LFLAK4lDk1EyMCy+ZbLlUfTiS7IspqZkhPsMOpiirstatp4Clb1QonO+QPmBSOcTwue8jT/6uBGegZVQiPn6hSXsQDwoWm2WPJ3gODRLTdGf81rqEoyhMjBE9FZsuAeZ5/m/grQZhMjqdAHWZHQVCJ7fj6cd55np6xreedXSPPSIh0jyGosOwyfN98y+iQCd9dveuc1ILlMSMRb2lB7I7OlyY2mOCFTvxEME0Ur+DfSp74Kpt+G0YyfDwn9W+eEB7Xl9NfDM7Y6gE9N8sPr+yyR4my81bHUmowBtIRlVghe+ZlgmSykHuooLpGCppT5GfaRrK7BV8RUJvlVlnBioTBHLe/XOXLekt6JCiZUAuNrA47lJhmNinmyCyYa1IozI290eg+tSYhVtFdAa7U32l1lqDIr3h11I7CfvTD7HalvCRO0wGGAlckbDjrkC86TgVGA37pEI61ldVL4i7XYFxswUTWxBOLhFWWmM8OViS1DBgDD4QcLxQrujobMni9V+DMya9lMPoaQudJVxtg0aVSsCQG9zV1L3dWU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261026130827099003)(261026135527099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021130227099003)(261022115727099003)(261022113327099003)(261009223027099003)(6133799003)(261021135927099003)(261021121427099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wt4MGqx5QJXYs40oP30ZbEIHaUjevBnWZss8apB9RaBRl8paocwpObENmi8I?=
 =?us-ascii?Q?hdzsknxACvuutGRkC7duWyfN4V4dACa0q8uGxFkJ3SR1DDSrfOLlDwX6IG2E?=
 =?us-ascii?Q?zE2VXpMXRDMHTHmZdOgoSn9U93dmGcKxNo5/CscCLgGugS+PeLLd+mXWzFBD?=
 =?us-ascii?Q?zJtsPirU+s/X+NgcGZQYV71NSgf8TSWctnSqyIR742Bbu1oHqo6Hikd6UNa9?=
 =?us-ascii?Q?BKeJrp1S8bIrVeGn0FXKtjfpt3hS5AOvWkleGLzQuV58qVM6HJyfvmsqBUW/?=
 =?us-ascii?Q?uZ8FlacxDYSat8OEHEUBqwXPmayiNnfzNIB/MwvBREL3T2GT09zNHBhY5Bga?=
 =?us-ascii?Q?tyEeQKu/DvEa7GuvsY0Hzku9o3ctqN8Cpt5oddJGcahW5ZNPiE1uPRMF7TZw?=
 =?us-ascii?Q?3yRJsSM2WxiMcA5cXEjgk6FqaxKP8AM1hs45tmg0DLIrRA8b2KWDZsGO6ID5?=
 =?us-ascii?Q?GU4f7e4J0w+Yfcw7AG+P1M9zhHC4iGED0DYZUlTqInvoGvPowgAmHvheUQnZ?=
 =?us-ascii?Q?3pVS2txk6xUGDVFEh6olfUwG4bUcooVqmkIjlrnwMxnbqaiSK717w5/z/PjG?=
 =?us-ascii?Q?4alMFEEZA9NivmMS0fQwxGNcNLVgDAzrLb0C/kLcut9ldD3JdtqcBWgAjVZo?=
 =?us-ascii?Q?JevOqEjZMzxy/3kuQOilNUfUgztbythQa5XOkLaqXY9OGJIKAStF6yV/Hcl0?=
 =?us-ascii?Q?X0OwWEjkb+qacdKSp/0LMvFzs5WYLbahtMhDjqkqepGs3WMUG3c1XuZvwOFo?=
 =?us-ascii?Q?dhpPfJR9QA7ADlJcjMfAiwEZAR5RLo0llATyzYiJMircwYgMfMCMfOqLyqi4?=
 =?us-ascii?Q?NXyCY9pg7NCPAMozhKPNHJGTFWUDs3ZDDozZmlfUPdcr09sJjtKb1DdiJUNZ?=
 =?us-ascii?Q?VGP1zSKgR60m9nArZDGcxfQ9Gzr3KRAvWTWwOJn9+J7ZoBFADcQRA4TC0+Za?=
 =?us-ascii?Q?kd4cVIw2U1jVD4CEv9Ww7uBVBwVFoBli5HFARt3UeppXxigvh9S06SlmfhEP?=
 =?us-ascii?Q?HF5m5l/0GSyG6aFa3s+WIMlicZmUVfHWUlFpjX8AlW22rdp7si3wZSXrYlyu?=
 =?us-ascii?Q?qdZORVUcmBDEtFvcALzU49see6olg7Mmhdyuls1b7jBvKuYigRzXV8G6pSWA?=
 =?us-ascii?Q?6vGiWl/iXva4T4PSW6MzFgjerR/Ce+oL3FJRs/fSyd5ZtGldIfM1pG01XfL1?=
 =?us-ascii?Q?757chaTppke6vuUKSRsPMgvOI+iH4MMx6OqPTOad4x9UQdFiU1Qb31D4nqLg?=
 =?us-ascii?Q?Tci+CNtviNK226/vvRitZSZE3RVZAShNrho34qBJrSSE2onZyEorNy23DqEx?=
 =?us-ascii?Q?UeSpd0fsHtoIS+7OJvTcSRqZWf/fMU0hNdid1i/cHkWOFbsPD74gqDYpZMXA?=
 =?us-ascii?Q?UAa+ODAaj2BEXDqu2vhwbuBeW3Bd+XvuabI62gGprKuGw3XjkiOB177KLjZf?=
 =?us-ascii?Q?GoAmZlQ7dl6jK5bxmNiBx1pIVMsInq5u189VujANX5JZudhvEd60DoplZ7uK?=
 =?us-ascii?Q?0TK2eH0DsttE91JyOHZLzfwGUtJ+TDqQHP6/e50QMIHuB9riKfsgcLczms6m?=
 =?us-ascii?Q?HtxFOBOQJ4SSiC7RRM4SV6aknUPyyhD/2pbB9XxLCHOUSBfgqOYBOXoXYxqd?=
 =?us-ascii?Q?Gbds9PnEstjxKwINZcNHq3M/2YCSlsJJFKpKtOX6sLqAT3L2df5CRzK2kKDH?=
 =?us-ascii?Q?yRPDUvN2YR55RVNz5VR6sPm+Wlv1rPADMpvLqVVDl7geihlnJ9Qh7b2l1y5q?=
 =?us-ascii?Q?Px9V0NwjGkCgDkUhhAd9X0fB+wEIY6mQw1iy5SVcHAgHemlGbuqsM4SgCEsr?=
X-MS-Exchange-AntiSpam-MessageData-1: gc7u4f4x4ipEZAyDObYvdXC21S3ntDFMsiQ=
X-Exchange-RoutingPolicyChecked:
	W8S4LLmb4z3XkDFLdbFFicLqKx8dMdbCiC1oTS5ur7G6hv6atIZVHbilIXHa8beIbwkEGAuQqi1KYeIyXFqZr9PoewcPG2OouRPeERmbwPgL3Vxh6/m6r9jg/AeQ75lWRFGGZ89TVPwNZvnyAl05FU0/m18/gPm+iE3vjKbknRuPy1JIw0Ud9CMIoH+vDR73b6OdLR6Lj2uwYYAXxs3L6T93jokF4fsKHulNVqWPQmvhfIhU1EcZyHj5VR7BdugZYztfo5Q7RsDJumWCb00Jv9mNQ8fqZ4UTL67sjR9Z1g/exDqbVHbSJZ8jQ+BjTVaJist7sMm6PL4WkoQ6tqmhRQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	2kitDYbNMLtMnqNBOiyyKxAcTgOcH448HXhQDMglEvWJyRy4qrZhWo5q2Sg6YiysFy1gF4fMbxp+Hrx0OQ2lCTtNpTHN4KSgyXRVevcn9mikSG8QnOGNvbWQYMj43ou76UflcfpBOD2i2hJQoHajiwBTZzLT9c8/eo9HZT5qbESJxum9HJ5PdhSOXT8ovlDaR8MH6olw4qvLPNHMhFtoPwMk81FEVOyXNO95QhWjmWghJ0WVMq7JkSHTC/h+nt9ag89artOF4djgddYWyw0Kw6RrUN4+85alRXyi8L+YGtiubNxiWJnKFngcuox4F7tdOgiUBH8W7QAk86OvBa1VSnHkXyq8ViuX6e+PX+EjA36OO7f4RIqkDFvgdyqohZMQONNdMIKVPM47MhP/RHle5axacQ2Yso60F9ueNgoxOdMypPAO8bsAnclo4VlbQyKAKcdFq4l4tAsk33rvZmHQhiWm0YrRYQURuW9dtRi3JP9fszyxSmnbQS6W1R+gsvEyei0RW2YcFPeW3EK3UKVCQmKAcbzkeHJhVSTWULstc4NBAZi413rfQ4i72YR/sP8gdhQae1Vf+9PFo21BkqVpIuC/wSDGhXn/X1Ah8mkmWLM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e20a9fae-68fc-45a0-11fe-08df5ce19083
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:17.4921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6NhLDyFWtzApS2PeBn76wjef9cQoZ81tmuhQqH8VhIplEJtjAPReDNfUNZbHWdT9uQOLZ/kyTPIFAbR/HMH/MB5IgBdQUdOORjwgIPpQy7w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-GUID: mLUt7XEXz0kVgl1cim2YrLPggiuiWG07
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX7ymLYKaKKi8G
 /CFnSwMJRycQEwWj3goaNEgKBVbgut1S8DW+7aAHolsHlmZNdK/Xp0tp8FSB/Jl/ndQvmkg4ecK
 KHSu2h8wd8FiSlapGIfyD2AQxsWZW2QhKZ1oc0D9jsv5GMoKXL6X
X-Proofpoint-ORIG-GUID: mLUt7XEXz0kVgl1cim2YrLPggiuiWG07
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXzWB0Qd523X4D
 ERn9O+vYRJUG1W4Hr5mB7uw0Cscv0TxDB7d4T8c42P21HseOAkmEs7IbfObcxGe1vWuUAVW8dFE
 4BTtNS6EHXRl6oC/Nyb1pogs4MDm+FKYP+lEOmW+b0jZ+tfLhaO7WkKRhlEKrbs2GFe6m/h+gfm
 ShrtO0NuUdHvINxb6p7LwIULa4zp3mcqMpbXtxrsSvddxVHXA1DI/wxSUpvAML48uG+Lr/rMEYe
 hCt6QCPj9GatoghQpfBmiojn4xVc4j5ygpnL/vkMMYhsmqK4YM4AzNtHxj5jXtZWbeRv84gNkFr
 dmrKBWPJpPDu1xGZNNd+YxGwqOyK/7GDGJd6uyiIo03FRgYxHNdQphNK5GPcb7c9lJ9ZwogCzxK
 cR8oMCCpPg1d1kTRsWEh7YAeD1011UD6AkLtbveX5Db+QrcYe1+lTnGqKT0L7kWTRLfDLCXETnO
 eUwtv92JDl5duX14Jr8TPrT8qE5raJD8IgtyZZsc=
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24efd0 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=bHICdil3RpNTQULlkmkA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12092

OCFS2 stores a large extended attribute's value in data clusters.
After the attribute name it stores the root of an extent tree that
locates those clusters. The root has room for one extent record. That
record describes a contiguous run of clusters in a leaf root or points
to a child block in a deeper tree.

The root can fit in its block even when its on-disk counts are wrong.
l_count gives the root's capacity and l_next_free_rec gives the number
of records in use. If the latter exceeds one, getxattr() can scan past
the root looking for a cluster. If one record is in use and l_count
is two, the allocator sees a free slot. Growing the value into a
second, noncontiguous run can then write an extent record past the
root. If the root ends at a block boundary, the write goes beyond the
buffer.

Validate both counts before passing the root to the extent code. The
single slot is in use when the value owns clusters. Check the depth
against the extent path capacity and require an interior root to have
a child record and a pointer to the last leaf block. Inode deletion can
journal a zero-length external value after freeing its clusters, so
accept its empty root with one unused slot.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 67 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 724c6e2a9d4a..2c8a06c6f1bf 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -265,6 +265,61 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 	return 0;
 }
 
+static int ocfs2_validate_xattr_value_root(struct super_block *sb, u64 blkno,
+					   struct ocfs2_xattr_entry *xe,
+					   const void *value)
+{
+	struct ocfs2_xattr_value_root xv;
+	u16 count, next_free, depth;
+	u32 clusters;
+	u64 last_eb_blk;
+
+	if (ocfs2_xattr_is_local(xe))
+		return 0;
+
+	/* Name/value pairs need not be aligned for 64-bit accesses. */
+	memcpy(&xv, value, sizeof(xv));
+	count = le16_to_cpu(xv.xr_list.l_count);
+	next_free = le16_to_cpu(xv.xr_list.l_next_free_rec);
+	depth = le16_to_cpu(xv.xr_list.l_tree_depth);
+	clusters = le32_to_cpu(xv.xr_clusters);
+	last_eb_blk = le64_to_cpu(xv.xr_last_eb_blk);
+
+	/*
+	 * OCFS2_XATTR_ROOT_SIZE leaves room for one extent record after
+	 * the header. An empty root keeps that slot available for growth.
+	 * Once clusters are allocated, lookup needs the record to find them.
+	 */
+	if (count != 1 || next_free != !!clusters)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: count %u, next free %u, clusters %u\n",
+				   (unsigned long long)blkno, count, next_free,
+				   clusters);
+
+	/*
+	 * A leaf root maps the data directly. An interior root uses its
+	 * record to point to a child and tracks the rightmost leaf in
+	 * xr_last_eb_blk. The root itself takes one slot in an ocfs2_path.
+	 */
+	if (depth >= OCFS2_MAX_PATH_DEPTH || (depth && !next_free) ||
+	    !!depth != !!last_eb_blk)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: depth %u, last extent block %llu\n",
+				   (unsigned long long)blkno, depth,
+				   (unsigned long long)last_eb_blk);
+
+	/*
+	 * Inode deletion can journal a bucket after truncating an external
+	 * value to zero. The entry still has a root at that point, and
+	 * truncation has already removed all its data extents.
+	 */
+	if (!le64_to_cpu(xe->xe_value_size) && clusters)
+		return ocfs2_error(sb,
+				   "Empty external xattr in block %llu has %u clusters\n",
+				   (unsigned long long)blkno, clusters);
+
+	return 0;
+}
 
 static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
 					     struct ocfs2_xattr_header *xh,
@@ -1180,6 +1235,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
+						      (void *)xh + value_offset);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1301,6 +1361,7 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
+		const void *value;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1327,6 +1388,12 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		value = bucket_block(bucket, block_off) + value_offset;
+		ret = ocfs2_validate_xattr_value_root(sb, blkno + block_off,
+						      xe, value);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.53.0

