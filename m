Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458167;
	b=eHzNvG/Ts9Nz6smAYj4UOZQDEKTPDEkBkq/DTqhASK/Iyw0fMwLDe1CzRf35OcOZ/7GV
	 +61Gcy/aQUbQIAZAHKtFCbVEQZQ8jA0v2kZPra9iTIHAcHg+FO5G9HjDxcfHl0ERbNCc8
	 r+CqIV6tw2NuV/JfwVzfvPqtKUgo1DiGiTvvVHvY/Z5eGm/EaHQSagvfPiFJFWsJANHFJ
	 tFome8F6yiFz7uU9FxhIyevoe2EmFZEFw8UVsYaqlPwGjuxlXQc/n9HI4qpDswb4vdpKd
	 zSOrjoUA1GJnde9fWTDh9RWalEbhbLzkHz84f6oJWSJkAbWHYKiY4SUJAWszv12bIuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458167;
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
	bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
	b=NzW/cDfsxXT7RP50SnKMV/LwUoys9Wn1C/LTLjYiwJskEwBaaL6A8webl3lRkepyHK5u
	 CHKvFSSBEMRGYeRTA7uKf1WWvrySKz13rLCN90fWZzi+yND7CTK8oYa1aw6SVNt6EhHzd
	 /t5SQgIQayX7a7hr3MDCRpvDVe5FPoTedsWSilBik6ho8QRwzNrj2GXuvJI6Rtrflo5p4
	 Tz8XcNTvyJnM19g8bmSktKnRoaKclO8ZvsySqDPpYkdIY6qvD72rCbAqohhBf7vuYJaC9
	 XJvu4kDFOZdOdZdn2qTWq9SxNppp+wXDI35OiTnesu2xLBc06H9IXTESnpdoua6UxTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=5TUpi5yr;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zr4ILnn+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CF1606A339;
	Sat,  5 Dec 2026 08:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CF1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=5TUpi5yr;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zr4ILnn+
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57e1kP3087810;
	Sat, 5 Dec 2026 08:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=; b=
	5TUpi5yrDRRgJgb6rrw0wsxoN+PB0km20C79geVxW2hEtLxYbYoilSz9i6uKQUmp
	Eh4aE5zRhr5+EO2cpj/l0Wo+i0J3sPY/LKEF0evI8347U1OHjI82lW/SH/Xgr7D0
	06xLwwBSuZpp+0jR9mKvwZKJ9h4CnFS/dIuKMZgz/RCUaWW5tKVnoXU+yE5hKp9X
	of+nTqk/qS8B3vLzSD1pXFa6u27fnzfE9XGJ4Ua4vKOtTQKGhjIbqHSPs6GEVaua
	RUajZxPFYOF4lo51MEBchg969SnZQWlj0f5c5vdAsJGw9xPSDuUBiOj+fgn0gZGM
	PLZsKSwNgNMtB19qTn+guQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9h7r4yc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:15 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57iuQ02956918;
	Sat, 5 Dec 2026 08:09:15 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010017.outbound.protection.outlook.com [52.101.85.17])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jc91ye51k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:15 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NSJ7eIQYe4uSottQU+0KyXkRa6nokxpH7C1zVtWYT/wVkUyHHTOzA365KHU2xszJwijFsH0d4mJVphz4HDTRiMfTwX+STQqVzcsPV+suGhux9GJM9+Qa5prfLDohg3qGIZV8jECZPSiK9g6geTKpZAOZCEeGzzoGma77YUEHu+NNBPUqSyuzzXYkA6tWydI6M+1hORgXZKLVTLS3BsMXP3VEbLH80sM6AQ76TwXKhjjABzKX6mro+GcdfGsNG6+WwedSpB0H/hORjLJlnwJl1IlejcijpPYmcP/GVwtGGMOww0p5RY7n03wTJ7W8iMzA1hRLOUiZtwzdKBX4gXM+qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=t69r+jx+XjWV+Wiy7YcMYHZjnLuqkeKFASLPlxoqQSB1SQOaAqDcBpXh9Pg042cn93u/JtqwNi4MYjMM7LO6zOFmt3TE7t0/kmV5e9bYrFX4XBjsIcnp7boIsk3LUv87kN5JmUGydPSYwJ4qb+RsA9WAVnMrHTR8bkc0bodyxv9WRdRUGoUd6wvrTCxNkrG3isWvrduiC5oc4klWYEB4V4Y+GRkVV22tO6OF/kDIdbfpp3cCrle8MPyqCahrTNAv160JIALgeG+lAedl92L5JPl1yZD5WXZ0xGJkLubJ1tWz6XSVVuN7KF1cRQuS/KV6gqhW6FEpb7sAwDs7MtfECA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=zr4ILnn+E4k2bbstGfr7h66i83A7ptPrlsQNzC94d2M6G1rJ+iVOwAQA1wzY1V9jJqyxNXPGnwNyF6PHxL0r4TAlz3Js7Ro1N0YQ6F45ZZR2MVpoXL92LprKH2tl0bBPsHLa//PPeumc6pNPya5JO8TMrMmDBEZU4E/iXoENGIU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:12 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:12 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 1/9] ocfs2: reject local xattrs with both an empty name and an empty value
Date: Sat,  5 Dec 2026 13:38:51 +0530
Message-ID: <2eddceed54b363de19b9b14611a9bb990aaa8746.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0231.apcprd06.prod.outlook.com
 (2603:1096:4:c8::23) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 926e8def-c79f-4838-85c4-08df52a70bf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	YY5acWJ8vUAKioMWQ0iKN6ZuESpvIaPWdrL27WSIPQd05h5dSzc3MiDqc47ShNVwykjQ1/hK3RWxhAk4HTmxWfwjAwkHmAvSw7xvBI19pHa1Yi5Hpy73hnBQ44xjHNseq416ySIKQmq80gHGHJeylkjTh0bAPRqm3ABtD1qn0zyaVLjoRVDGaCM+9MGO4uL7DwlYBPsQ48d300CUcrYDxNbmWFyZ+x4CXJCQi4GTTH570Z0MuEYCD08Er826OVUG9GmF8Cy0VeEnJN/p/gQtRoYsdh7nGgxuhAp52JCIZwWViBU3gPZmdWEVnY3z20drJxyruIBQZVmpGXome/Rqv+RTgYUHu4ByFwYgHVngXR8lJE7lnqT+FkL7IgtI6t+8Y1K2sMYwi37PYWWpigALHi4PE/UgSChICLNyi1r0bSCQUseD1+3aJcMfiuihtik5EmGKtW2B/AmIOJ2iGeMYFxPzor48RgbcT/HDgaZTeO/Z9g5W/l530uVNuUY+pKP3zx1yeA6bV3WcNNF68sz9/r9eYbuQPJcg2XBxdkANlNEGXGzuvulfSoAOgLmCHu+4nrst9cnNRB7l/lOFWBoFz4xTCXGtU741ZRZ1FtneQi4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VWPY+qxghacN8jFJGrWmt+xHAIYMZjyd5nZyzQQ9f6FUHVTOsg04lxXk/hep?=
 =?us-ascii?Q?VhMSO7iFR+uoxP/aAnZW/sSk6PSEP4F5oDcPzde2BJYSwXjIRdt+T9WX5UeT?=
 =?us-ascii?Q?BZ24PhzjmyI1HfX9StWIG1cXBSXJmSUi7GTAAFTY1BpR8dE92y8mGPGLeDD2?=
 =?us-ascii?Q?zbXlcX959y642PLHOhdosxUN8mpK9xg2JAU7/b1z8FQStb+JRNrM3GAbUQKm?=
 =?us-ascii?Q?CucAvVWIq5cZosD9lOzh/1VtR9QPX4yyrYgqpPYAHC17hqf0Yf1gap1smWbg?=
 =?us-ascii?Q?lQbFjBc71XfDmcWUhTwQupHF3XVoInqtcGsxmhp6A1A+Y50jkZ8h2atCcAoq?=
 =?us-ascii?Q?n7v4g6UPArArdayE0bShQCWjeFRlhs0PUTNgev97fzETzWeSn9EqmuP2X86A?=
 =?us-ascii?Q?0PG0EDpMxuLmTsxLuiGXL3ca0b7GlwtLeQUmUPoSAVzCNUrrVl/25Uj2phcG?=
 =?us-ascii?Q?IQfBRxWsa3fNQUZViFni71xBXrtyYL34m7ZGvxLynVaEsy3F6QEThWnxhYtc?=
 =?us-ascii?Q?OB9dLVASToxQUS7N1ao2BloguckVPCEuFHsL8ClnbHolRtne3KLWmHHhc410?=
 =?us-ascii?Q?MILkknTfjUc50zHq+spWe2LAtnAGTSBlOC6CITTYegkwIQ0/7JH3gaWgNBwI?=
 =?us-ascii?Q?Qab14tPgOpaNoXm1QjvUGvD6GmkLvsfaVyoUEINQg7Z8nqL7TvIPvMcgWDJY?=
 =?us-ascii?Q?c8ORk0pWY4MUL8SSe7qJGECQjrpKXfPkLbNlum8T+KkoaK0okbTesAsvyZ7W?=
 =?us-ascii?Q?iSXoULA+/KtmK1HNGxH1Jypq+GzAt7OsK5QS/49dYpNqiwlaw4oagGG49XeW?=
 =?us-ascii?Q?pDxBntMR69zLXFs3J6cLBbpnfgabaBGnCOep4GQPLPfvS+poFOa9iFn2xoea?=
 =?us-ascii?Q?BFUaGxijRHtqs3W3/dBtPmmOm0Yp7+7roDW2Oc745KzHsbFsrfTSkr+N1C1O?=
 =?us-ascii?Q?dYNdUIdy3hi7Uv4HCzkpBopKLO0ZmN7Zx5RjAtXgQUPcRPNADOlLhD2+mVJD?=
 =?us-ascii?Q?4Q9zpEV7MMthNSU/Dv+I+4mQEfodbXzYPlyLrq9viTaDhWZidAHk7z+G+Kfd?=
 =?us-ascii?Q?iNTwcadJS8P/Apfecn4+aorQouen0A7+TmZyl5CD1myVbboFlzn1blJCc1xk?=
 =?us-ascii?Q?KcMycl7QEXj4v/RjuPLnhBz51NI1uCwAU4ZS6SC0PxYvs0oXGfvkUbFdxF/D?=
 =?us-ascii?Q?baRSmBKl7dvv1UBiCM5nP1aLFP49nawN6+Iod4RunXHM4oKLQ0iOP2uwLVm6?=
 =?us-ascii?Q?KhJxiuIFK2WLMkArB0UE6zGkJzw9kZYHFrBNNu0Xm/nCAeyZlfMq2XCJbzW7?=
 =?us-ascii?Q?38VD8W4Fc+XBUAfcoEtN603yTCMfNl2QyqddgbPabbt2Ok+4IpEKWnfdQbfI?=
 =?us-ascii?Q?GOOCj+gH/qEaiczMfwo1O/eS/OKc1iw0ONEvRwxhTIxbA5A1D3LjLtkflvQg?=
 =?us-ascii?Q?CWunengBHTWKzyIzXmHwsDzdudCYjut/tPDqAuShvg985x9ckP0wxx8wUaoG?=
 =?us-ascii?Q?tP9KTF70+kGz0DTQHzI1ot2PymSHwDoGk1MoU5A9xnKo58yDSFoxGsO/uHNS?=
 =?us-ascii?Q?gJEk44TouWvhqsJ46fL/+tMBkUyD6m/FoFZzqSo2MK4X+wckpi4Hd5Cc4Y7q?=
 =?us-ascii?Q?gGHUhnf7EVFjtudJl5jBQ3toM29KV44z6mXc48A7OqYuCXIlxTjFIPps7bR5?=
 =?us-ascii?Q?2D1Ta24UVHQDhS0HOzWegH40ey9OuGa8sGzBkdH17LdjB9V5pNYt+hGmtP7e?=
 =?us-ascii?Q?VRaB4K4vSteirkapsjVYJwTVeEeVCns140UWONE5e+bUaSZLXi0MPfAHHTxP?=
X-MS-Exchange-AntiSpam-MessageData-1: FZiCHke1nDPqB+cHlU/nQelWdqNYqjg9rEw=
X-Exchange-RoutingPolicyChecked:
	coDRXOjWEbtGaMhmrmeqRYIL0xssAh4BbsGSbZypQB3ENQXDW0mEHhVKL+I+5Rj5ZbXEiKXMoqMiLUkUwj1AC3oVvbfGWGlFuTIiwaAvdHNQmAHWt7MNP0CCtbd2DTtk5goMxh1a4XRdBsN7+Y4O6XlpIPMKkXo1AbrsgLbRA+vht3Oo6qrZOolJxdt8aEjs57U71IgfDLoZOITk5U7ELNyw7gIQzdbkiAWn1sVranSSq2ADkszjm0SXPqIjzIWnNam4QZjFugwWjt9vckD1FpRPgbqA9RthJD/fNlGjz04zBdzU3dlsKL6K6N4e3K/vf9tLSSheteJbtnHXQEKKBg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	z0QyUb9myXRHCdA8u/r5pmxPiXZTS29JNyQkcDxpaqZ6KtpCdOoYIscEURrvgI0rD7UHotJ5vKsxZseQlqyXoh6fdKQx//OlLls/zXLtauBzvfE+UXzyUkjA1sVCuKZNSjsf5GWs6PzTkUHZwia5PJiaLY/qEkP9zhLC8N+G5QiwebLlA4tu8Iqp8o2Uwr04n0rPnnWSqe/2yqbVaqB3YIaDyujjWEQwon0Eu8X4o79LmY2H+BOx9J3LB40C/SyD98Z7/Ky2CTZ8maIJH575wALwYnQ6UXWe/o2+iRz+peBP2TwxknOrr80uw/jCRHbOjvz4op2kwSBDdwuTi+xCltTHOflfx4nQnlTA8f+R2go4nhT7MzQY8CCspLeIVXkCqVHTkwuM8MKYQ82YMrhkdS12xWCZ1oH/hpg/IEMCf0HQVkje20NnC1Q88GrRVxRpZ9pmbZy1q37NlHku8Nrohne/oxyzOqKjjqTeqQLCVmp6rtmvIt2l9IR016OLjDkMF4hxY86ic38CJAZhf1UnsMFUThaUThMugFqS1jS+35L6NaFSkxrq3IwN+Smpc+34c2TnzBraQIuBU7KlLRnLG2MvOaAAeibzD8o5HWZtbFw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 926e8def-c79f-4838-85c4-08df52a70bf2
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:12.4545
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X2B/dT8DvrIKFs998mFAgWfnXcqBhuFePE1lMVRM/+bFciYLFvOIp9uF2RpPKe++bvRlZv48c7FfN2R7Wwwbqcc9T9iNE6sOZY+fLQCUZW8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 mlxlogscore=999 adultscore=0 bulkscore=0 lowpriorityscore=0
 suspectscore=0 spamscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-GUID: hNP1-AgXMBybHQhnCkBq1yWoeS9EjLYh
X-Authority-Analysis: v=2.4 cv=WIXqzXsR c=1 sm=1 tr=0 ts=6b13c6ab cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=r3Y_eVV57GrTxlb8baAA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: hNP1-AgXMBybHQhnCkBq1yWoeS9EjLYh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX3ugYOyWmqT4G
 UL1nCPVI2O3Xy2dcan/o4gteZy3XSMR/xcgBPb0zHpabV6HlwI09xVizombB4HnwyfeNGh6P0/0
 C3vgYhLVFuSUVisUeFKw5tuh4U1Q7WmAEI8EFZBKtNppHfwLuLh+P+qmEOtObI9KDfGtnhCqZYB
 XmaNjurSIn8f5ACFI5gp1NmV7wH2buGlFfA0O26keU4j08Q8FGnpH4e/xoWDzh84iM/Pv1IOS0c
 c77407FGfcZqlGFJB384Rsa5xhvLHwBUQ8LvrFUnJRYKOD8tMBNazmpMr/PuqJwCuNBlycJcihk
 F/u+lCV2pCSYl3r68NQEYcprEHxabf8jVHSHyElWZJ8pT45L3JUyPfl3ULlaKqEqaOHmPcHx7di
 gW7ampuFokiZZScpgAd//AGd4esuriuFcPenUU9Meujq4c3JuCSli2f1bxce8CkQbSNZww4ik8U
 2um101ay2jMfRND7wlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX+mpKKWrJJ4/I
 UT7WAiUB+yUnlkFXFkIq8UsFbAAGsmsNauvXpkhGbhjCZVZXXLTsIXhRiz1136Srkkzfdhvdfy8
 C20RacLD1dg1556SS2xwYONYnDsj4nLrotK/UGpghF+d5+2sgQE4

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

