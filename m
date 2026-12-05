Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458183;
	b=I/MKDJB6t0z8zxyaeRcDU2RiN69GXVXV+V0/wc6WySM0NJtQzESnCeEovD3pE/mX8noy
	 ve1fCZA8idDNYjVTHoQQGU1mRLZxdrP/hrwFKG/kgXBinMX6TEvrv7puCzmW2wk1S2NZh
	 l/m8FUfEPphqQ2pK0WLXONO59tqy39UpFnPTbpDnqoiyMGaEQmylgJLT+xVENb5vKRQB4
	 SVAjClTgfyGhu1ZJYlxupDqTwusiCBxHkSRFFK7ZciMd3+VAC0vkWrmsEzuOIA9sqL34t
	 0IealM0XIrGmFLki9Cj+EL01FzFFz78XVck4FWP10w2t0UzUcYnNiIyvM6xdj5lRHFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458183;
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
	bh=ynBdj/4Lle69aw2vgzpZ6B3fLmDYapMtM9h9xOqMzjA=;
	b=4OfmIFx8uB6A2acZiNbupVC27PzPmQmWtiOUKduf5CeOGaqhRuBzoW/rxVp+pqzs5oKf
	 jQHJyzt6fp4ZlFoTkV7SgaNJB8KQerdxjDwvPqyUJ/1Blh8MFU2fcBG85mMALp22hjpGW
	 HoFCNuWjCIO0aD1tXls68jXXYyN1ct0ysWXubMy1QXig5d2CqotHJZTwCCA/lnZlhknkj
	 vIgCbgjlJSfdpg61ryxGR85YaPuawXJOMFOTJqw+0AH4SjKw0hu7sB2iZhFkXaImYjPAq
	 6FcYWOhavUyJowfJOJFZghdSboRaFqvwZyBH80B55lRj2xIlG3tIuSkudVBU2pPwUZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ukTiOmUN;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=m03F1hDf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F07A606A322;
	Sat,  5 Dec 2026 08:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F07A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ukTiOmUN;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=m03F1hDf
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57e1kQ3087810;
	Sat, 5 Dec 2026 08:09:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=ynBdj/4Lle69aw2vgzpZ6B3fLmDYapMtM9h9xOqMzjA=; b=
	ukTiOmUNN4XrYI1oLi91Ij2Nl7dfAugW8oj/pUQnyQxvvwh4sX/5alAF/M0EXKOz
	6wh9ygeyZGUUCdwukfVNqmm0y6JGPeBqoVdkBEA8fEDn0RbTWuo84zeeJcSZDiOe
	g6pcVC4oB1ElMTlO+u26yWcvseauX/cbonewL4bjYr18/2ZczK4UTHRxlb3UM7Sj
	puB9JFjLvvXjY1+M+Zz2mZIFbPYhbrhGmT7S22/7fd+tnnm8DbGpK0YIUW2yiyRC
	ot3/z2R+f5+B02tqT68pj6Phabqn4hGMirb4JIqBM51PYpuFblkY518xWGZ0bkuO
	XnAsZWstC8cRuGIFbKv17A==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9h7r4yf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:33 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55DsPD3638615;
	Sat, 5 Dec 2026 08:09:32 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010040.outbound.protection.outlook.com [52.101.85.40])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jc92962mr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:32 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/1RGz2Yq7xa1LkT5cxkOkp+GzOCyO9WYDz1hLcoGr9+mas9RrvdMkbc5D8WY+vp7aUomLa6GoWDccUsAHraxQee21v3a06EF+4o2vBbYJmQvUCZpU/atiQAMDRgQv9+1MT5dmTKtHdugRPHPeGHts7bpU4zi1YWHmRGbdIQ8ehCxZhxYSN0CedGFvYN8keD7SgVnyHqmvUlDAv6rDL3UfGOntA9pKhMggD3aMIBfZYhbPIrIXX0jn6XHVkaktieQe97mWuUOAqHCHM6WNc9h5Xey0gDRkU1jQrU4FyWOHQx+yE38YzNnca1u84VEdyJhtmWd7o5TGmP3wu6toX7/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ynBdj/4Lle69aw2vgzpZ6B3fLmDYapMtM9h9xOqMzjA=;
 b=amkGowu48Ey9AivqNxJiujZ3XNB96bVfDHXdhBRRu1y01l7F+YJ3LJikdNYT/1MoX0OfnOnbZ7eiLtxNScPxZzpDqiZgupqxlyFyQEqiNByWbX9hXrEyR4qs+EpvZqeRN0K67B5hu5gRvpXZwKi8lEnrgcyKE30ScWbXwwwcvfN0HstRpiLpA2ekGGlC+s0gK86LNBV1S97twC0Fuq8PndWvLnvH9kpxKkHFc5zkoI1DWXy5rgb/lyMEJnyt4OP1CTWe9I4B992n99VZCKcO57/HWP7yHmoee/M2vg9hJXWpAX1cdMkd2xdzgyhoW+9VfDmAcP7gKVj0ZHI5Bm2gHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ynBdj/4Lle69aw2vgzpZ6B3fLmDYapMtM9h9xOqMzjA=;
 b=m03F1hDfYtU+IQ9E+NmosR6eFP42FKNc5NN3D6Yc/XLPsPUsaHHhxt9+9pq3LcMh8yFCGNa7H4wFUHpKP0uZhk9zx3WqJiP/oe/N6ynXWJsfPxhxeR8xVHFD6z4PBQR9/bE5c62g2Yg3YuBYg7WGPyWDKXNGx1g1cSjREzbSXH8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:30 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:30 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 5/9] ocfs2: reject misaligned xattr name offsets
Date: Sat,  5 Dec 2026 13:38:55 +0530
Message-ID: <08a465238a0dcc4616a95014d9a1782d74761776.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0232.apcprd06.prod.outlook.com (2603:1096:4:c8::8)
 To DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7)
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
X-MS-Office365-Filtering-Correlation-Id: 52af9257-8829-44bf-e6c2-08df52a716e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	4Xzhvmoek2tbQzWMmnR9ZUNY5pExF7uc+xvizOIYIaZjnb2uHCL/3WTKRvznJZ02fw5fcjJcyKmfZnmY2oeqK4pMzWt79IWHTo/Iz29g7m2L02579gWHPc5gfeQYRoNKZB+i3DWSGo7vleDduvVJcfFAfuMDe0/dMpzwBZ6FSd/ING48zwkctmWgGjeUuaq0ban8LNbSJkoqhmKxxl4V0/2GgoscDFU+O1xZkP3JrxchuQgkLc/bvlviZHI91OvfdqVYsBx+FxonoVVGo2qHB6zY2mGdLcFMrBMz4df6osGTHe4+2N9OMLNJjtwgzhR+eH6qG7Az1ZvMqCHRgCrfXP5c7w8N6iBtF8U4s02Pjs8RxTAdyKGiSkZIipqWeuz9ZwibCHENewofUbsylQWrC9wfBPZROM21l0QY3rwhfoaFgfl4R5KfOBKGW1myyN7QEWAqmoc+/labZnppjkg59K4iDpzcg/amCc6AndrKUtux0WjN5SVVsnVP2hq+7XgPmxRx4Q18r9Gs+ah+jnEz7Zt9uN6jDXTkDAc9aP9RPTmru6F09TQGvpz+ewuTOfpa1PtnscZ3TYX690PnpVQHyxJ2bFjyD3NP/vyQV3p9y5X+FwCCoo/MWeS2kGRhEfcFcnwVFtGL8SBALPwiHFEWSbYowTaKk/GG+cNlHG2GTm4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1qOkBsFI/bqS87gbaG2NA3hjwZF8PanHXjXJlInvVRqp7CTenjPEBxnuwaC0?=
 =?us-ascii?Q?XFCC98ebdJE/hqjZnobAgWEWmdZbqqCQbBxRj0zy26L5h78wE2bWQaFwzdPs?=
 =?us-ascii?Q?3q75q/VnpqPcdKgM/INqvi0H3I22gTtgW1kPPXeCa2vSMQ8v6h2xI3R4nyKW?=
 =?us-ascii?Q?FddoRaoB/m+Q1zC044nWM9qBizri7IP+mad62WohtO99rvG3VOOoUzEF3Rff?=
 =?us-ascii?Q?2gk3h2rEQecEKQjNDT2NdHEo0W78rpi6r0QIVOLvGxDT9Slbke/JOWSUzlS4?=
 =?us-ascii?Q?k6VvcV+dmcKK4XHLfZJ36JAHTeRk4WzbhnRMEgr+eQ56hsqbIj9OnDoVs2lh?=
 =?us-ascii?Q?1Rl9/wRUanZo8j332Zop8oHbpGCF/tJ6+dBSzHyFZ6rfBtExLB/xzYlFoJcn?=
 =?us-ascii?Q?Yzq6QMqNfu9/r4jhnwuZukjHmTtaU1VzwNR/PQ/w8fexL8dRAAs1/FD+4v1X?=
 =?us-ascii?Q?qbzR2bllDZtBO6S2SFTp11cSp8wh0BBpXb+vrpEQc7RKAQr0dytW2jW/EDU4?=
 =?us-ascii?Q?1dhEkAMc1wl4QVikz/RYh+I9pmwy01oquN3e/k76i/6Mr6eNgRqeazYIZt54?=
 =?us-ascii?Q?BWlrv2u2vM9Vg5vPNEEp2ETEEaokL0KIogBw+W8JmrrK/BnMdpvw/qX2/AnQ?=
 =?us-ascii?Q?1d6sHYmo8QE9XBhcJjJSWDMwPI32u+0sA5+JKSXxTkHMIW6s5aKF6jDaAY4S?=
 =?us-ascii?Q?maRVKN4Pjp4/5UCLSzLQP7OsiPW9J98rxp0Q+46WpRuR7dbvQ/kSVnO7Fx8k?=
 =?us-ascii?Q?cRNr+7ZkXQKQCTS+73XTUp4iwdfA3DqGoJgbKrx2JpIeo1TcBdGpvZT1bHpo?=
 =?us-ascii?Q?HIZDPynMzVvZ8bUJ8OX8mw/PM3u37FXwTrEu6kqA9wEEMq+RcqfgcuKYWA/N?=
 =?us-ascii?Q?HhHwUf4X7G4d9eXcfWI8s5S1MAalO4oH6gVcmZoQtzUzrU7oMdmEubdkQUCa?=
 =?us-ascii?Q?ZbM6l8Oe0rlIOz+RFdnc9L7Ax1/WcotW3yiIdAFHkg/5c6JXkScFGgRddqJy?=
 =?us-ascii?Q?Sei3g1y2p912DUKywCCUYVdg4BlyZ8t3hJpcAS4fvDBBMH0q/xkQs0fmNQF9?=
 =?us-ascii?Q?gv6tIt5feSYLaSxXKyZpBKAdpalmbk8D9ompdyVzJEt1mm4Ya0qUrCtL6KLb?=
 =?us-ascii?Q?rbEckjEsVbDrBPV/f5LcpWaebVTi4uWEA4Tbfwrqp0cyZlfk5GTkGgpAc1cE?=
 =?us-ascii?Q?6pV8085pqvENEq8nrpu2vecaOt0yaxv2VPB/RQkfqGAEHKloUIS9QDjvlFt2?=
 =?us-ascii?Q?nq/GO2gUtUDavIoWtDcmuW+8LPrE6FE73quOtP5qtYnHb9eQqsYZBpDQyU8W?=
 =?us-ascii?Q?rXMhVygxSil2XvxA2I4kE2tec515Q3p/9bdGnTWLx7KN0i9za0u4rJQEOjAs?=
 =?us-ascii?Q?1kEFFzyv2dgbNHtyyjDCS7bclXqy3iwW88y+qxIymUPPuWis8bhJFJjRgAMX?=
 =?us-ascii?Q?KaKoqsyGuMgAqTwA22vTK0nLkGghtXQSoocfvSiRC/DznQySuUXnV9aPednm?=
 =?us-ascii?Q?zsOWYXEkHflLcKgUowc+QRR4L0BiZi2npKIh7P1L/i0dpHYfOaJ9WNWaDjmf?=
 =?us-ascii?Q?xByaq5sz3OX+qBkr3MSMhyiEzBSbe7iGqvJ3b9duV9+enMfipxL4knntiVhm?=
 =?us-ascii?Q?0jnon21BQ7iuNAKB7dnVjOyTeTvgaSMowLEaLuKWoRkwyxe9XKzQm0iOuict?=
 =?us-ascii?Q?RvmmdKV8MKgBA27rw/6hJb17+vtNeaSZNEryYjrC1j0ArlwKFusLE6mIEKWA?=
 =?us-ascii?Q?1JjZNAOZ3aGHyiQWsQu1uJ/RdZ3o0l2B/oCnvNwFm5cetPzbO1rhd2P5mWW7?=
X-MS-Exchange-AntiSpam-MessageData-1: XQvE0W+7K5viB57aSzj5P4vkVOBgiUJeb6w=
X-Exchange-RoutingPolicyChecked:
	i8O4mVMfhlTkRHIXi5mUoN26lUZszy+nGiG3MOwCvBpuFwCSa2CLkbkW/5yFRwM+VUXyVaP39Um69HgeQQPCtg83Go1shuXRlxhtTBHYyigY/f2Z9TiJqjjaC55SGhYp6/adIF5OpvTOcECuW9MKQKzujZtho1LkJxQ9MXc8I30tovDE34WUMdtLnoPYY557KrUH11C8sWDeIILWgX8NRSF08+npO0pUHT0Dqtn9jYJfd3eF21owPdXmqC+HqdfrXcc7bzbBxwaGA1w8YzgEnXzq6tNbHUiF6jbUTTEI7sj3fCzo9eeo+zqVmlnEmAimAAVwhdw1vENarofg/5JTxg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mToPdEYIzAksi2CTBkpk0tYn4m9l0rY7l/7ZxuyMwTLofSOX+Nw0aHZSLQiprieNNg3LyEAqOIiL1Xr2ICYm9VcVylcwb9rNLflf/MQry8RwmN04W0AblgzaoRBYzJXiTRVlvNrDQ7bFjaci0xu8d4LYzFuryoTBg7AMMqXQvE6IQrHphB0XriU4kPoTf9XnP/vipHv8fqj2HiwZw6H4CFPkuPdwrXTbY3+e4YEKax4qwCX6FzDAhm0DyRF1aQ14DFBth0Y6EPTDFSfhPEYpqC383EcVjzbW/GHwAJAAFsacyIBpllq5CnfWa3NTgIirJxnnx5jMn9CGpfpK/+6/0wNCup/AeFZMVWOqRk4fxuVebwMckFkL6sYhDxG7qMw4XdXG4boeULY4qH2Vf2GlBcO50X+5W8daAtoako73Z5W9fmW3lJavHSHdAPi/cnIohSIS2Q800ybvJevKX0U5uFv+VzwSK6dqAaZRyj4yzKRLRNzYVCdKju9V9XmYni49/myrDn1RhKA7MM6bPni7wFrWQnfzyaYY10ViL8PPXigloc5rnUbgUwJNH5CErwnKUlwc+jb/N0nefo9fOvePChg0HVtoVNqQxWGZKvneKs0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52af9257-8829-44bf-e6c2-08df52a716e2
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:30.7697
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Q82dSJinCYfFXqE/UrSDkd7LjAlRoamTXoAnaC3PLok0Meu/ZsagXRANPTC454aGTtR5lK0hL2Kc4FH6r6R/zBp9mk+MKL4zAqpFRWstvQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-GUID: uXVymulfxv2iYIhqjpGuZySivK7TfwRU
X-Authority-Analysis: v=2.4 cv=WIXqzXsR c=1 sm=1 tr=0 ts=6b13c6bd cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8 a=zn26aNVPWnbDpJHJBd4A:9
X-Proofpoint-ORIG-GUID: uXVymulfxv2iYIhqjpGuZySivK7TfwRU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX07CE5mSra1zM
 NqNTqBpdpghACcfTwAtIaxgMpzqi69k6i6sU02N2AKfdY8F0bcI2JZEhpI5ojY2IJ/U2oUKJ/de
 fP7SlFrnjOBA5nKzdCOqBLppWOAO//lPjxmp1AFCBwmO5atVPIaJaD6ugubuxeIARki/AwpmMUm
 9104j3bw6ryDQVL3p9zoeC/IYSKM80XiFVdrv82Qy9c9uKWN4DZsQP8Dtq1TFExyBSWlxqS5XHq
 RroMyzUXqYMvRnVbC5VZCQeKY/cTfD5zH877XexPxNyCEXwfrM1fYzCxnnzuXQWsbwPoEkN1gxm
 syhqS+MFo+aBjMrZUT24VDKR6ZrENUc/tGYvhf9GScebrvjagAEtA3aY24sfFVhJRy1GQdp+XG8
 fx/68hjXnZLlDzhF9B3q4tDsMSJmGhYNRqMqQ3+igrYja2odGj2hvEtv9cOWAH6LtYx/HiAnVzJ
 lu57Ah3FRC5hRpw9rZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX9WTZBfPtSseh
 95P/b5kdD3GONbcZbBWYAPSX7npZtu/5aDJaErx53o1mDjrUbkq1LlsgKevARHE5YgtQK1HGiXk
 c+OkCcxh6bSdyk9l3wvLgerrOz3rLFZJJz0LV5kH1gt13WgkzoZr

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
index 662ccca685b1..3d5abc4516b7 100644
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
@@ -1150,6 +1151,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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

