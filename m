Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465694;
	b=kBQvSvM4V7Nsfr+H7G4fkyhEwQpTq16ksHMehQFxEoF6EH5WDvSbCQ1Ww8zOoriZo/Ge
	 3vuWtmMQo247iFYpIruMc3qMHtNh5SQ+x10sjwV0ASwS4uQ98L8zQY4EGVeucLqm9u42x
	 VBxiQLYq38VQwmId4slx/3WtkSbN2ZQ8Nf+Pz8wFiPi4caaRWOXh/jCqut2lzaXkj19t+
	 g5jSsRClvOefCNHCUI43h+MemDp52MaRXE/HVcGKTBMhYIlTAtER1gTaJlbj2IuANPrUw
	 55GLdPl8jLl7YoY2gufoYHz6mw/kcCjOveRUpJVbxiTKBiuWotmsuobKgGdnNruz0Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465694;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=yEnicV2pvKVN2EdXWA+RThKb3E8rj5y294+wbWK+KCw=;
	b=srIO+uKXDC4puYLBgxZzsqCwJdHm5XpLItYuaR1X55nDBhLjKsjVR6zBW45mDGoeNr3H
	 wkbPf+ItjVnQyuJvEylvcUTVqIkLVF9FHVsiyUvlAaaZ7mZQmAJCBx7J+2l8q0KC2ZMc7
	 J4V3Hpg+TizViIkn7pLV/KEobZDYU6s5w6X/r3KT5p88EvKwbBUY4UAh4Ukp/CUcK/RzT
	 L/c7ODroGEfg2ZUmom3Tydnz2g7EtxmevpWIEf1fPmtHJ37twFZl9yX72wfrDdbXYh2P4
	 aYPWWQpMnfv4GKAifhv1kwbsfqrIx5PZuNr0CmfKhcH7R1sWe5j9Ldy1jxZaj794Tlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=UecMGBk2;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QkF7fdCf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F91B606A330
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F91B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=UecMGBk2;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QkF7fdCf
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59xS0r2023255;
	Sat, 5 Dec 2026 10:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=yEnicV2pvKVN2EdX
	WA+RThKb3E8rj5y294+wbWK+KCw=; b=UecMGBk2EB2FqnYvNy/b6h2jOlYFsZfy
	KteTxH63ftuT7ddVPoeDF6BTwesBUXvwv7DoRHtokhcHyyDkKhbp4pFs+OeKeTmz
	3aWNhJPrBiQ7ifDmTlGBjcAZQZSwxHKijykpLgZeMrHgxYAMcxLVOUMhpXyguBR6
	xI/+g8y3tnDxrQ/PvQzJ4wNrt8rFCI27E2mDPMO40HKGqg/eIg2U+bDv7z6a2TE1
	jj9Pd+qc6//uGIbwVApsSPSRYsEOEjCEgkHDKjr3QXzI8uNC4GdpHIbKERFMKOte
	9KUKGhchVWJN7uDsc7XrH32xWFZpXqnUOeFOBWPQ1DboivmeM/jsnQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0g69k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:14:44 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5A9Fd82932820;
	Sat, 5 Dec 2026 10:14:43 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013056.outbound.protection.outlook.com [40.93.201.56])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jcgm182ae-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:14:43 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xwrzcb6KkyEmPCcO1RFt3fK2tjhXEaSH+moWovl8L0EWmyWZ8IRSXevlJfA0zKqf3oTepSE3n3j1VGMxb/V33ddcU9yaBIkNUd9gtbGKSHTExd0Okh4TWQVwOkHLXYoJdt9BmiRxhAf4MK3aOqaAvwGATuZu4qy5gJeGg+ypOTk+T619GfxD6hho6Tg8Ip0OnMhMdV19GAxNuXD6Su5INSyvyFazJ0uJSz3yhhlPvzWe4tGENGRUJ+qbOqQquhGERQRxSXL4esowUNhCfsB+YiP9vF9kvWH8pziwp9iK4gS+ZoCBoHCIJvJDv3rg7AVxEcLuT5OJKnfrCgyyIU2xSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yEnicV2pvKVN2EdXWA+RThKb3E8rj5y294+wbWK+KCw=;
 b=o3/0Vtvas3o2yUO7jFNvWEWYC30kSawxIZc4XuI9XFU2uBFYPTsvpH+7XiPBQR2lT1pucPvNDld5R/2gouCZziO4gCzcsAG3oHsmiEd/yOElPZY86DIH9wvr9jDMuGGCvfLMIKt72jRBeuCbL66QlKI0NuX3UGdG6YwrEmlEkuUoG9tqtn1LAmzdYYSldGSNTVjuQrkCo4P5X9Sviu4UzOEztatNldVetNRGPjYgfCKknEA2qeC1ZrdXKELf5bkOghX0H3HVhWBhzpmWDlHKa8DfRdvmzXgjH0hjHoYB3+8NMVc0v9CSDkCIRr8ZwEtev0Uor3CAWrRa/a2Fvv1XCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yEnicV2pvKVN2EdXWA+RThKb3E8rj5y294+wbWK+KCw=;
 b=QkF7fdCfZramj1AD4ESJ2B7vRe6Js0vwmsNhfHkLmf58omMslxIteh/RjWdjoUOf0ddjbJRdjykVOCrtDjVRyOxCgDlGcistbKsqnZU/nj8sS8f4SESGFrZ6oq2cvIbTui6P2RqE4Wn5J5jZUdOvnUPwiWXPLUM8Ht85G5+tHiU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:14:40 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:14:40 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/9] Sashiko inspired OCFS2 fixes
Date: Sat,  5 Dec 2026 15:44:16 +0530
Message-ID: <cover.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0144.apcprd02.prod.outlook.com
 (2603:1096:4:c9::24) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e7982665-feb6-478c-c9a0-08df52b892b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021121427099003|261021123027099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sC2KVDVHuExlHbuJzWMyS4rb3NnTjVH41bFGGkp9PwIVsAyD3Gy7kf8YcvvIkj18hrikwiTY7zCEuY8SUWtNH5a0TNMoshPuDDiHO8cO9ldZpygjq+CjpL9+/oAyfWx2ULwDYfrUGX6K4a3ukSFl+q1ilRRHfv1ymcxZuSkXiiVPr+RpfgStBIcz/jAlBiNeEeoYe3PyjLq5va8rRkig79STgIkRwVk0aqiNTy01GsS0p2QnPTcHeZA+aoC7l9EiqIE64Cvu9fq86hKnDbbdnXI6zDpvDEKQcEmNxeVcCumlaI+s8uYP06jw39/bLzsQ5vXq7A58NvOVpB4vDi732AKk5/A9vJph8s7ytIsMtalAoHddupHKwlnGRWUMO0LAEAQiinLx95CqK3uODDo7I24grU0G81PC9PVF4EZKwoJEOvRLh7za053o2W+R5emS8tAtnAqA22kIU+mVONhPsppqeBv/fiOFhuH7/XB7e1BvVfMD56ay2rBcXl0OXf26YZTKeoq5ANKoqqf7xLhig2O15iinp6lMVKg4tkXQMa04ZcV65EAYPUTa3HKzvKWH9nJZa1gubW+Pd/fk83ZJAQ1nH5hIGE4e8XPNXRniI8n0hxlVKjaTOmHEDqsVmRh3qrHxa3uFlWQtDuiTk4qjBkrmctzWU1+7s0lCjaIzSFc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5vhMo1oNDhQuIgbaMK06p3rE9hJKbKgLxpCfZtySXyORX6jgEpYVevg5g5Eg?=
 =?us-ascii?Q?l1WmO5C6fdY8unuC+Ug+5pjddPP9CSFW3N+QngWaIxXSubPDZ/HNsPo/s2QK?=
 =?us-ascii?Q?Fo8vBacqvN/pGbRqxBeAUOukRfCaY194H9r3HedZdwQKaob+6APLaJVDdYpE?=
 =?us-ascii?Q?jIZPUMVAplxyU/bvDSkpTtyIab9WNLks5y58ZJLdt1A0gxFzEIl7vojiEhO0?=
 =?us-ascii?Q?vg5SWiHbkg2x5M8kkzW2wIX8BdCDRdhO1yDdxa4GAZODJzZQb2Fd1ZxVOckO?=
 =?us-ascii?Q?d9TE5MyrHbKbgIQnLF2EEc0eb+A5CwBKiTxRFm9jeJlzaseFosqMo++k0BP8?=
 =?us-ascii?Q?q68eAfLsNP8wM+T1XBJVuKIPz6XsKVytdjYUj44jhh5i+WiNnABiHZUmzva/?=
 =?us-ascii?Q?AZjlxYLG/P/FC7+eSr572G0YxBn6mqY9h0pYveIN/eVXwe0joBnrh1ttZmh9?=
 =?us-ascii?Q?bi3GIN7nZ8g3I3SFoHHm3eg2wAz47qXoDVlbdCrjRJL9m2sUl0glI0A1ZkrT?=
 =?us-ascii?Q?yNKfZidXARYFBKqAZtuse6xsxkI8AyGHqWmN0jUJNCV/VEbB9RS3iy4BtzhF?=
 =?us-ascii?Q?KKy8Ey0lckPW03mEmqAQ87Hmsw5Cx4ulfoQIxEM+nzxS0z0xyUbXYxcaC4zj?=
 =?us-ascii?Q?1MuSB1+WhISUyjQU62ybNLZTAKEaUgH3aUYZpN+kTcOb/fIBhDtgt3TiNQlM?=
 =?us-ascii?Q?SskE5dZjFp6r2dwvtAlq2KjskOgADRLNw7/3Ob87FG0N8ylw/R4GSnYqdOlX?=
 =?us-ascii?Q?wAzCgBZmP8tM6BAxjkKquX4/jJod7BBDeCBs3CT7MSsNXlRKS/GEx6aT2ht5?=
 =?us-ascii?Q?zLd4esqhZtZESXtxueP/oggOOgZql2kn/wnTT3JqKAtAHg0KuXwxLj1qI6R8?=
 =?us-ascii?Q?sFD1as3JUkLJmNuFabGQMSLLlhNCFSpYRN/P48vOMCP+GT52E5/H5JOIZRbu?=
 =?us-ascii?Q?HQZ0F7Xbwv+FQGNjP2s0C2uJMsoEReUJYIHA1E/hpPjFy7p626V3J2PIo92S?=
 =?us-ascii?Q?eLJDAnFOFdg0QlV+kJtRSZ3g8HJUNiXewlqxooLjfyir4hXsGzBFkNduZ5XG?=
 =?us-ascii?Q?42b600xIqo/rkPCmiYfvAqzgoHGtUtNvWbSVnPWjsDXdqMZEJo48uaYxLgeQ?=
 =?us-ascii?Q?sqTPf3jm33+8ZntR8tkI44nUEKVWPrS/fc2UpENMtWw7e2j9f5UZwmwMXMBU?=
 =?us-ascii?Q?xCC3b1vI7SqXgA8JjfJO6RRMzMOaTrj/VOrH8x1cyHVVr4MmREAxEyuX2D30?=
 =?us-ascii?Q?Wc4gRmtDXjCkUoRFZfMiLw+4LFDH6thqNgpSB7Lma9PUpwM0p1op5PJGS8sK?=
 =?us-ascii?Q?QxyA3m9t/h1xmSboBlpgvPzOIVbJG6oMvlvPwg4R2V1dUwpamy6YHL//6HQA?=
 =?us-ascii?Q?kPNpUmhu6gywSi6MxV2U9VPxSluJg7OKyJf7gBxCDFefqDODps4bXBY6EonK?=
 =?us-ascii?Q?chqhE7TNrcxgdGklJH4pWtYIFqQF+VexaWX2xK1oREJJdjMycbrrViQXWPtA?=
 =?us-ascii?Q?Ylb4gMxShUBqlDBU+VHiGYf931ObhdGxbKXzvyjaZ09PBf1siCCwkA6v2hyJ?=
 =?us-ascii?Q?Th28WSpamEEE4zhsDWE/iTxplaFg2acytethzCh4QAcMQmoSuqyovBROgMM6?=
 =?us-ascii?Q?YYaTdN0iWan5VbHtdqXzxfu2m1qYvzmORDh7Wf7mcZbGXE7AUsrrFLu2JRUL?=
 =?us-ascii?Q?9/T/OXcM62DoVYXYJwsEjFCsOSkCvXu8wOaSofB9fsMoMIhUnF0BDiwT9NBd?=
 =?us-ascii?Q?Ir3pqU5XQd/DGYPIXmyPTZdJvj3iHommhVkATfWfGmhWuimT/hLMLLyRZKf/?=
X-MS-Exchange-AntiSpam-MessageData-1: 744Vy9wPbfWusuxgcw+C099IrWlY6owv+AI=
X-Exchange-RoutingPolicyChecked:
	dGEw7+Tv9rah/rUI61tIccanlKA4+Nzmdn22XpnwJahN7tyOaAlz3ItLHFSjWP8nGccbHmMt58M4ov9Y5CZk+OXo6uI2oBe7DweGr4Xx+hg47fg+ogK9psGw7W8Ed5K1LH0Ur4S6flDzpJ/an0Fq/n7HAD018K5gr8UQYyhDmw34fZYG5N8Fxx0knd/Re+UkO9gCBNMUisLOEycVO1WEHYjQ3srDqOHfvE71rgj/8sXKuKwJf/gQwmmOB2LKt+qX4vyjIfwgJ60DKWF/o4aIc11ozjh/JDyCthQc0g6OCVggQvZgQITrbg8HuR9MYrBnWFdlcTFPPuONArY4HyuQsA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	GNqRh5gOa4RU8JEXw23VIZawwOWwH0YzGjbb8NZWVhlEihWhYstlw5rZljLRy1fwKF9Reat2YMxtRwzTWUhL99azR4nJoe4swTSov3TFpsI8yy5Lrv0tx6ZfxNI5fTYWFr+IS2pAcBGQIpomxje2wX4MqiRphgxFGysj3upLsmEzFDJalPsVpTqAWglrJezwv06PFZh293UiQeMj5jg44utlOqthVGtazU5qG19Rb6QF8YYv77dDmrZe7VNynvwzHg6qRNmDiljO6Hh6+8TpuZJLOmCEWV+2ghCRd3EhvpUgdV2lMZxfCmqRC0HDOmoAUTCx44l3ZA1It5ko3xTTemCagtC6SubShG9oy4zi5M5fpJVVSk8u8k46/ins5TJULj3a+JfAL14dpoSd87Z/tiTuJ74QtvclPy8IrqbuTLwbgvV2bj4nUGwjfv7ccngEekUHAktK/Nl2ZXjRE1ea++oMIPGl6ojG9c0pooXLs55f0C7EBzBTwwi1j5ubVgmgrmkrzNF3YZlyOmVF/G2O17Js7lpq89QukGHfruu7QE0v+Lzj9xFKJ5wjQ1Cub68XOAr0iXiUYL8au+ZrWS853MSN6//gb3sFYTpSFenbgt0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7982665-feb6-478c-c9a0-08df52b892b7
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:14:40.0557
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cZt+BWzyGpsXKuz408L43/NtP1UVTUm7172DXbFQBpnnS4iMN7zKJzk5V0AldX8GeaQQ7iBecfAsTblSvKBk01Psionqvd4s6+ab7GmAlUM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX+i9IzJXz9OAL
 xS6KJb8MNFTcthHrOIx16uctV6qhaf4C2bJDHNgF+4aconhcuVsnoVwQ9/5JOvxSRqHmH4TpPot
 xIMLSSb6PNENS67ikSR+72SmbbHyai3aEU2y4c3l4os4sUVsjmR8
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b13e414 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=93g_vv35LisAix8cL88A:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-GUID: iTOCFIIJqmmIpRegvrMj4uSBQuT2U3MG
X-Proofpoint-ORIG-GUID: iTOCFIIJqmmIpRegvrMj4uSBQuT2U3MG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX5Br3dClddAyD
 1JSJJexC6Cf2CsVx39Fs4MnSywWVRD6r1gGmWFhTaA1xqqU/qlq9owgULtyT/v0Oo3VeuI9LUc1
 TH6znC0gqdCAyytIEOGz1KBczMGQuVKjeNM36gCX5xUXh5MLQX6W+rquZELIHgr/CWt2w13FtXB
 HI8pdZLKLB7i5ovPG6gOCzhOl9tkmmRTtR/jmKmkdxYYYj762htDjXjTmsjJwEF+TIeOuOlYhH0
 AL8cde6D5+NWLt6uPBRdHKonJd+BxxQIarABi9R8A3nA4zyhZgCWpslgLu4fdRPI1fLKycnOxMj
 kSCjx4CYBcixKe+ixy7t8QPNYtzq6i+lSur9E669yDJo9DPqIoXjSy/kvmoNh1wcbL5sbAPCfJj
 lvcpC0V9qOB5MkaqEjUwE6kbJE4onB83NrR/3jFr6EWVVkrpGPtms39aYdxij5z7+yIsqKXGFZi
 ZRQRqVkCYUIBJFRq/uZ/DWo82t8HDUlI0skh2Yag=

Initially had posted the last commit (== v1), but Sashiko review loop
led to a rabbit hole with AI fun.

Thanks,
Siddh

Siddh Raman Pant (9):
  ocfs2: reject local xattrs with both an empty name and an empty value
  ocfs2: reject xattr names that overlap the header or entries
  ocfs2: reject invalid short external xattr values
  ocfs2: check the space used by xattr values and value roots
  ocfs2: reject misaligned xattr name offsets
  ocfs2: reject overlapping entries in xattr blocks
  ocfs2: copy all xattr names and values when converting a block
  ocfs2: exclude holes from the xattr bucket's name/value length
  ocfs2: use the bucket accessor when restoring xattr search

 fs/ocfs2/xattr.c | 182 +++++++++++++++++++++++++++++++++--------------
 1 file changed, 130 insertions(+), 52 deletions(-)

-- 
2.53.0

