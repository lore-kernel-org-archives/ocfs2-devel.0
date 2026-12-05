Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458181;
	b=e/uQ7pv5WpbuBi82X8AMPG3aQlERudi9dP0XvyGji2QWvXQays2/zFBc0aUzTIV6Z74p
	 uwBxZdZaDgD3n5INqk/WKkJFUVYnYHarKXYcfKaDTlUce0HapfdGLnzbu5vKxVuefOvEd
	 Yc9NDcJhh+zXyAhsozv01VBFd+kDEY0c8qbQ50YRMQFi50IUnUzfPDDhBpu6aaJ9Nd914
	 OlfZT23v8sx2r49xDSL/6Y2Enn7vKiegT0s+q3zsnR1wVDwqKuCoeiJsLoP58ztVWsbYG
	 DwmOD1z8wdhVUp4ZyrtAjDhFmQ7NI82CkLsQ2/cFoHVE8FDAH/8VyYKeUmbQ1L8ldQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458181;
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
	bh=iQOTtdUdLuznLkcuhuhEnBbVmvhMjr04ACLmTnpAO1Y=;
	b=a9TQxTwNa9ChiLKzwOH4XTCu1kmjee2pYyhozl+c1rqa5raa+pJgRvVo7tkqE1H5X9cL
	 4F9qhcMIldeVaDjZ80HEEbA83g6n7gDn1Ilhn+yqYJxnqN4iDJ4w2/TXySNid73Fn82Bx
	 WI4aB6cPHPnHKD0TEiOHRaMeriqooVDVOITVAxR4n+nZcEItO/aOelU+qPc6uHYHnfJU0
	 wLr+gFNi/ll0UzzrzKlqy3qnjcV3n7TLo6KQ4mnbDKxcbRVtWCC/nz0q4lNvwAVp1BHaH
	 nc/5BZ9jhsithKYw61fCK3uaExfWtdoDIFTxJIJDZvOeScNzELXHQsuerVptUjOshfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=yIHmG+Nu;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=fwZLYcUX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56FD606A33C;
	Sat,  5 Dec 2026 08:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56FD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=yIHmG+Nu;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=fwZLYcUX
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57j2nC2390448;
	Sat, 5 Dec 2026 08:09:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=iQOTtdUdLuznLkcuhuhEnBbVmvhMjr04ACLmTnpAO1Y=; b=
	yIHmG+NuUpF3ntN53SO6Hk9drteL9LU4+kLg+8aPk5ND/+wGEaZyNja/0Q3OgJLQ
	bVpdF2RaNbXpAChUqZLxsWTAlFaCOosK/jeky98ZrLVAKEXxFJDGzOH+qVAiCBC6
	8UBZ2PVNZ3E+a6k1swL5yI+TAN3vUyaf4Ckhhd4DTx7iUZhlX/6YrO8ARHM3C+Yn
	1PmKz7IuOg4j8Zyob9shtEOvhNv4lqAhrgpIZkScmQL29Tuy+ISv8M4UjYsMn+LG
	cxW1AemfE+UTI2B0pLmyJZfr67pOgLKb5pWTEz4LeUcJBGAPPqwTEbW+rE9cT3ud
	fgXdZpnlL6/2u2cDKXlFfg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcag683p0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:32 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55E4cU2420900;
	Sat, 5 Dec 2026 08:09:31 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010061.outbound.protection.outlook.com [52.101.85.61])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jc928e2p8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fNOoUSALqOcoymBYuKABZqO7PHvIsNuXIidhXip2lIuvaHS7yT1BR/fsrBQukd2FVuhGtknWZa3qBviaDw5Yg51bUvk95rS+Ox9sHQlRVVG3nF8SyrzR0voaigMCR0RNdUdsIEIFABqJrnNMbZ3Rl/tCEYKB0/PuPOJqyAgxlA5SM4zyU0azFFLvTPGHFf3zTUpXm6XOExLt1vjFPmKrF305gzYks9bSoiNIUjoraXVHZjoBkPVE8rPshjzy6mbAeJo5qIldcLb5SOpaoW650Xk6OdcQKL7qWMqXlohJsJhlIrQPemhqaTlB3TUdV8XrDX8ve9hZm29a9bI64pkcpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iQOTtdUdLuznLkcuhuhEnBbVmvhMjr04ACLmTnpAO1Y=;
 b=HW1hapFO2yDgr4QATj0KRQ1fuQINeh8UEklozkCOwewYGnJw3zOV+hqZSvKw0x2GPTn8PTukNdZNTE7DXIh1/dw37BUazlUCZII9z2zkDuuqzBQ32GtWSs0eOSDJz+tOkdFLsHxttFS3Bd55/G2L6VXFkG8YCyLIZXA6srwW+ak57lIU13HsPiOsjuLhg9B6FDn/JdpPU7nCa4fr+F+EgUYeoS6c9F1NjtXmMxZMHDfU74ebnsa8Xf6PkAqeHqlIK0GG4wgJ3CuROmIkJfcUP6DmO5XWwTO+EpCIX373s9P5uatK7UCtLBsPO/tsXs7myD7UxkmNJVFRLPYCVC8YeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iQOTtdUdLuznLkcuhuhEnBbVmvhMjr04ACLmTnpAO1Y=;
 b=fwZLYcUXFRMAonQnzZZEVR4TD2yu4Tjfd9AcOd6hbKVGtJectx7bRM+5fH8GlNtvcIn1hivfUWRB5VhnThO2qbwBtBg3LP5c5/ASOEkWMEAY3Lh8ImZV6pc0d887QkFoIAr0Wcrnv4H6mecGyH8vNRt82wIe58aiueJzY0RlFw0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:26 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:26 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 4/9] ocfs2: check the space used by xattr values and value roots
Date: Sat,  5 Dec 2026 13:38:54 +0530
Message-ID: <1b064f1921b6ae2302fb2a290f9d0ba710d5a458.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0230.apcprd06.prod.outlook.com
 (2603:1096:4:c8::21) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3d69e03b-8df0-4bb9-8a07-08df52a71425
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	Stn+goW3BVqkUD36ZraFNiLqXY26/UA3riOew3YUXp/woh8dtzazX2HceqqobXKMWpAf/u6ORd73sBVEVmA+8yPS1Jap47KwBYFZDB2khWITTtFjcC0Do24Lx6v0reff+N7LuPTdaI1T5QnNWpwlhHIEDpnevZRvC+7Pw696xbi13yMaI8ieFKiiTlPfDbEDzEHVT0LF01EkIEAskyD/LW7MQWxOH1g5uXlCTyhoSxUuA0seKS3tOXGqKmc3Ew7PLoivo64EHTOtwYkxkfq15LVqOSCMrruYJKVBQuAtqf9iWhgeXAreYvfmAeM0UhL0G5R8zb77Mjtmw8RcJeElsKmE51c7UDbpmfkBoVOhoBn6lzPTLJR1q99gnj6pzgjCpUKwHEiZtmcEMzlbEyv/ReH4ckvGxMGPRYyP6KgQuwFeuWnDbjafwTz3Bxn/I5PVzJjZHycdS+yjf0ozM380pyoRpI3MWCGnhJMvvrwY3JBgM08bGLQ/N4kAqqdFyG7hD0wOSIQ/nlkp/QlimwYVt0RdJQ6hd3urJ0m3rbUmCVCf3yU8WEZwDHBJdpwPWfoHD0lt1mWmv8YBzvOkwKzpTuseONA5QiJ+8Jylj32cTuyyWBnJ/OVQOUcu41lDVLlu3Iu3MpOKJlLGR4oPMD08uqVkL25H6pIfvP6i9kIz/bc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?REsGyMmMNyelD7NrOok9TXlQk30HtTt51v9VC8fITCaVUBUWTLVK3zX1917h?=
 =?us-ascii?Q?FYgAMII54Ce5nzpntwoYeA6V18khJxPjZ+iFcI1olkmsGjKSO3JXDqvKdlQU?=
 =?us-ascii?Q?mfKi0tEa2qNczfGGTWG9Q3LDXbZLpJQj5xwGpmxCKHxeNil/n/XFDsQXUCsE?=
 =?us-ascii?Q?IOkOrjD+nh29jPE8K28VSIn564igQuy/IRp0Tfl4hRZ75NtW243FhK4koOyw?=
 =?us-ascii?Q?tQv3l9+cuCAL6V8zXhsivzsxp21XaH0etfMtM6jswr01idV6n+CAmTDA5TmC?=
 =?us-ascii?Q?xYZw2kpabZ/OLhLfsXkI/g+mR8StLIYZLQkh95z6imi1+rVHbYcBkMNJwoI+?=
 =?us-ascii?Q?1UjThmho7hmLlqPvm3GZfMH0jUdfEhkGmMiCZfIZUdXakdjNAb/cZfqGrj2n?=
 =?us-ascii?Q?tlhoFCngwvBw2xJONqgqWywxDLC68s48J0jlOBReRfGhvhDRYLvPRkPIhTPv?=
 =?us-ascii?Q?UowLy9Oc1K60WirXJ+VwazaYAqk2SRlDfWO+cQ2fh5QiHp5M+PwFIZByg0Th?=
 =?us-ascii?Q?s7T+UqiAS7h3APH8yn4tUSbrNKwq/LhlzcpC7RuKQfHuiRfbKwa0WVQRPKgK?=
 =?us-ascii?Q?ONZppOi+ZzIvyVUosXj1Yv0ZJdo9V7woAJw4Ooa8/vDM3asa+F2Oyc8UdO//?=
 =?us-ascii?Q?Vp+cM3ba5uyxRKTzL71C9mdWHrbpB84887Q34/VRmeGSn4RfXub5tFpy7q3m?=
 =?us-ascii?Q?5aWhc2alVnNOIOs4o/3jpKrXLM5JWp3Spg8o3/5dqAoUAXVePWxZ+P8SpDDQ?=
 =?us-ascii?Q?rwvNNuyP8lxBYNjeg2Kkz+7Hir85KGaBlqjoCvwZ2+YVPpqbsoxPUhicZvsR?=
 =?us-ascii?Q?KPuVD2j/dWiQCxVDD0+P5MbkV6ieU0ocapUHUPiJueZknItJRoDDFvVnxVMI?=
 =?us-ascii?Q?ixg/QPte1W4MUfeC8/RldwHPFau4+XxVgjVTY/roTbCuSVK7hvFcwLDsbc9B?=
 =?us-ascii?Q?zqSvBkJY8k0W7k8dUjUTaRSbSGPHgH49pBEp3BrbD5jKNp41jpQz3s/yEOda?=
 =?us-ascii?Q?7XpZyOMXKAHJHsRC2frvmS+tPb/ln+YghmQMam6A9uBDIpUOs/Si5n95SXtX?=
 =?us-ascii?Q?yeDi56zpPPlDO4flrDS/1KlmaZD1ypT8MJC5iir1JdipfdYvzk+8YZ7wZRKo?=
 =?us-ascii?Q?cj3vl2NccLP+QxMi4jBMPW7O5c+DtAg4HjKv7F9DlTJ5FfI+Zg/69dSVopaj?=
 =?us-ascii?Q?HsdtVHFWEuL+p9p7SRh99tVKKI50WK1+/XjaE62wDnAYlxM2MvMtiSaqmiRk?=
 =?us-ascii?Q?Ezpr91kR4s8sDB8XKxTMewXx9dplRTBHLpsCyTr9PHFKMMdHiLGFRGCidKmD?=
 =?us-ascii?Q?ymFsU+zER95Cxa6UNM2YyW18+HG0EMjfbUOASh6Ic7s698ZkTG30qfHqjpTz?=
 =?us-ascii?Q?bLhTRj/I9dL3lcNQaxcbdODmz9A6db3BuEstQV2F90auDoYVVC9qqO92qXym?=
 =?us-ascii?Q?PTOgT4pfukvx/VKImM02TmLBGigtfrXWEffEfCdQsHsNmRdhyTILxgZ1kN9X?=
 =?us-ascii?Q?uD6FRICwd59t0Rje4TWRj99PTt2fcHKA7ATa2v6UWQ+6/bb5z1CxE2y0qdWe?=
 =?us-ascii?Q?wDTPwTHuagDcIzWNWuQGyQU+nhYq6fi/QlWhUKbZ1nVUGkGRs5lA7jxVjaj/?=
 =?us-ascii?Q?kxreUCvn1g9Q2nZ/0+ekV8DTyhEriYHz4E2fnTMeks0/IpygICxAfKkzw9aR?=
 =?us-ascii?Q?KFvXAHuaBfV2JT+a5hHwQ1NojunXcbhHZsm9RxnR+nXj+MKO5zocJhm/n7QL?=
 =?us-ascii?Q?9lrKKuuuiqyW3+Aqs0O9jceMF9L3NaxjJfRW7b+xxwfsT392uaglFbGPo5rI?=
X-MS-Exchange-AntiSpam-MessageData-1: WBsAonnmYe+hLZqyDB7AghrExQeCFheU56k=
X-Exchange-RoutingPolicyChecked:
	HbcRp4xJvoRhCe/O4goW7YknuvAgaQZWXrrREwU4V9xd2bvrqFzyJLfbltAyRRV4wCsyCXCncurbmYi06cjP1wTLqxrvV3ogQytEOwgaGeKa46XpyBn5Vcf8hNVApLZcA9tR5KWLx7lKmmavi8KO2x86mqkHmm5YRF/qMEgAx9OCrlPrFhE7k9I8qPdwjlS1lajPszP9mbf5fr6tt5yHznzXP3TTGvmSmGzk3ao0FFrHnixQ42G0bpdwMZ9kZJHBrElgiwE65ikLPVCCtnrT4bQkG4W2UxkuQfz+HBSlYVon4OqtqWqW/i9l8vQ4VJ3IU2M2BnGegh1X/QrHYDxbgg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	oGatuVAPPz4oVkbfF5P/HqUADHgpeK+DJ4T+Cs4UkXnv2oB+7MOGIurRo8qz5ZIDo2l6r6VZ2rTyU8YlwU2qQ/+JWan3dnuU6a+3SNn44DoRXKd3GYcdQJxvxKeCoHbA3ODCY/Ud+KZ0lmZqYFYdgQrBpW9yKa+va8q/sgtqLegGhNOodqdlGa4N4TNAjitVO12P3xpe+J9TkFHRaR71lfZa0ev1kQFS4HRm+iRs0Rk0L3Tw/woouKPSfGuCuAjPdezjlB30YmOlzS3PC05hwPrzrhbqqtYLCSMk8bMF9ajzNtvlosegN+/4hAb1rQx0mpitFc6yvjTuHJEgWeqIGTmN9uUxHTjpsaZYRukLtcLOUDOPRn+8L42fACbuyU3oj+3nEOd7zU4v/bqLPVJ4wvKzW+LvVHaoG49JJyLLSlORO9Fx7jxDUphNnFAaSvth+IbDzFtEp/JH5sM9d6tOXemj0eBpgDaItsdIR/FcvICqCKtCAb4cg4BgvfOGIyp0V8+XkgAxo8I1IFgSe1p6cok0B977Z/ecMqwRt4a89/DUD6+8aFpmafD0P47STtFI4GE2EooQrd6h9/m7gVSMkk9JB7WgyrOxkRvgtgKKwTY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d69e03b-8df0-4bb9-8a07-08df52a71425
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:26.3608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x7OZNtpnGGd8wAJCaQK7J1y2Oz4jIlhpzRXI5a2gAFmzioEuADTuAU8jbfORhA5ZvzAfGc8/4MdfUTSS4NXaxTIsqJ6NXj2fdjxQvDxZVfQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 mlxscore=0 mlxlogscore=999 suspectscore=0 adultscore=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b13c6bc b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=YkXTqUl3u6tSG2Vs:21 a=xqWC_Br6kY4A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8
 a=I2gAtuLQwPMyX5EvJcsA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: h_IhUOh2VOn9xXmZhOlHsNduU6MJF0qY
X-Proofpoint-GUID: h_IhUOh2VOn9xXmZhOlHsNduU6MJF0qY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX1TS5SvHOZ1t4
 nDBEapWdUDuPCAkO311yjB1eOVQoa7mb1lYcNxPcS0uupzWoHxGHAdUBWcCREcGVn70W3OgX9Bx
 3ESvcaGolj8dcMukOftg67DD1CpY172NzWNjGUIUkr9ju6z+3BId6aUbu0dbQNt1jCI1xQ4DdU6
 +3y80TpzPKSZK9oDggaux/q/+2wJ2keqGfOWQ+LrfGccduhevKeqTUUWaE7+8jbB/TSNpTdelIT
 FdmhmzzU34bQVfU+TXXVDgmu94XLByEUvEf6gNRSwMHnuA3/1zI6THdAon2N0KKW6FOJa8QrQHx
 6ea+EN5r7kqQBSePeuoGVwXsZC21LMSgdFbA2V+mlOvK3bP4UIXKFPf51M+9N05mvHjrhLBYeXf
 1gGG7iAVdzuOqmiutoQTRJL361wsPe7++2yObzEfoAv1VVF1JYx50PRyyDPxjfXTEP+AljgOXcC
 IXZQQrB9Ea7SnoCcBEJcjFpQzdpz9erp33ip5cCw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX0aLD9T+sOGDS
 +J+OTun8OpIupVTtcD2ApjVEGccXtsq2Oujq8ItMIif5uaiqWSjdQNygNe53+FlTz8nIdKVRlri
 xffO670DLu9ztpRlmlCKUOOdSpMs+GRTkV02a1myV0vCe7M4HGrs

ocfs2_validate_xattr_entries_flat() and ocfs2_validate_xattr_bucket()
check the length of a local value, but compaction also moves its
alignment padding. For an external value, both checks cover only the
root header. The extent record that follows it can lie past the end
of the block.

Use ocfs2_xattr_value_size() in both checks so the entire local
value or external value root fits.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 30 +++++++-----------------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index f00ed6389b20..662ccca685b1 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1137,8 +1137,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		size_t value_offset, value_size;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1157,18 +1156,12 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		/* Cover value padding and the full extent root. */
+		value_size = ocfs2_xattr_value_size(xe);
+		if (value_size > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr in block %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 	}
 
 	return 0;
@@ -1290,7 +1283,6 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1312,18 +1304,10 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 					   "Invalid xattr bucket %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		if (ocfs2_xattr_value_size(xe) > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr bucket %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 	}
 
 	return 0;
-- 
2.53.0

