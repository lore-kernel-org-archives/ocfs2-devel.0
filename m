Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582831;
	b=VFzieAHTq7J1/TqCUl2iOKNdyUPz9lCWaM032q4dDpgEwLF/qHZ4RWPFzPSukhg0EAZm
	 Mm+36mpjv9GCk6lytgiY5d8YZ4UUnMAfFmPxU2C+EGD4oJvCm82cj/ELTB24aGDIGtC8v
	 bBiwIBR87NA7VyWX0x8C1p3qT2DrKzkvpkQzTMro4FMic9pDBGXL+GNXhIP42tfAdEFef
	 Vk0UZIt5dEVvtKL/1xrR4jQMuhlZwAMJR6+7Q/QOp6yX1HA5BJNE5b1iE0A0t+lREWVEc
	 SjXb7VM1ocySTUDSil/gNcD31mhG5twNIMgv7xdhWUCvEehChc9sz6E2sGS3PHicy5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582831;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=yrRMkSlsTZbjFSMbq/tAYtIwbeLEq10kBsXtD1419KA=;
	b=YtDPpIEBC4IjL56pKHEMsarGK+6Pz4cybY/vU58jEoyysEogECYVG5RD91+yUcl3u362
	 wojNdqNW4eMDNFRG0x5x4pqQI1ohMtZC7fJWvqfq/luWyZ0FB3Z4meHimbUHUOJKqCqnL
	 VE+Mtb21u6wZFLl9hzofrMhPgZpoUCoTc4qq5DTaRqETdwOaHoyzz2erTKgACnsraomdz
	 nAw8+5ojNbyNt+5+HKWnOK7g0e54c6rrGXM0ei5oxUBOPGmg4PhXOLKoM8mFsKhkRjZMP
	 3t//268UnPS7PrrXCfEexpkS2XOzkYbxSZLd2Y8oSnqRmmJeZsUbv+/VkWMxAPECJGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Oyvte2In;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xdhlfEFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C872606A339
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C872606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Oyvte2In;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xdhlfEFj
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5q3mU272254;
	Fri, 18 Dec 2026 08:33:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=yrRMkSlsTZbjFSMbq/tAYtIwbeLEq10kBsXtD1419KA=; b=
	Oyvte2InAkDNS03aKLaIi+2sjg2l7Wy7wJZ4EbGujWjVZMG/uxx2cK/BVnCrIMXO
	ymV9PfciGfuYVQtV6XCyxIA68ix1cLJ+OeA+tIGoEhT/p46byUGpEm/WSPUD+v+Z
	U+dTpZh26CBFvUn8V73hE2IX8Xe1dPWXa3fAB8crZ8jOkTdctsQc6gN3m1lNf/y+
	4EMsE+EHCPAXvh4NHKASFMCg0TWaw2dZMLzYLnJ+TtF4h4b8Q1NwLVT+TtShebap
	ckxlpUkpCDWeWtxuYER6vNAURw2KLi83wjxbxgd46mHqhk75xv0k52XPJv8BAkFs
	VLUxKueziYW4rOx6xNo+Qg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbsxwq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:42 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7O9Hj613239;
	Fri, 18 Dec 2026 08:33:42 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011038.outbound.protection.outlook.com [40.107.208.38])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn011ajsd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:42 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fHRTluzT+8+JrNAV4guijxVWRbW8DneL5oU6tSWTygIFl9qLPc6OF2vZjvFQyOgkZc+Zp2/+hZGODWKD4ywVadqvNTTHlsn4CHAdPbnTOJyPRoBSywv6UsenSLTdMzAnRVBbJxpPDlrME8ZPaKQlkyRn5ccAyLJaja7n251QZOOTwPyevll6hnX+K4YmftDn/S4QqLXhIRawwOFVAH325i2NIbMK5TwB3O3r8oao39J+E4GAzckGWp3ng+TFe5FhXZzL4gns4r6HI44i53/Z553EoLGURsBadujsPV5jC5WtwEW75rfaFfMzBYIv1HeF+TwavCm42zyTy2KO3k0DxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yrRMkSlsTZbjFSMbq/tAYtIwbeLEq10kBsXtD1419KA=;
 b=CofZHv9Of290oZGjNJGltJSfvTeKdvvO7BbS7xYZ4KVBTHT1kQs+/Fdm4N7DpEtLtOxl9e4A587Zxydsx+eu1utk83N7YSLz3BbFHh5Nwcal4CwqXNQs90E21F5X1TUoZgcz3HvJbvcK/ZombWMjMVX/MkhGgIgcOFlP81h4mbTptWE35fQnelPzT9w9ByHPUxDtKiDlqctVg9ghcQ2YMYZ/3v9z1EnLscoFC1DJFfyQRTq/d3TYkAltKFE2YLxkV2W+uxO8A4Qyffjq0zBQYI7S3V37xlQaj8iIajTaBeMWiRAN3dToy2UmRHWsqG+cuPUG2JQAxWFasUFh1cHd9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yrRMkSlsTZbjFSMbq/tAYtIwbeLEq10kBsXtD1419KA=;
 b=xdhlfEFj+ukg1kC5123aqDRXuXHBfqN0TglF2/A3T11I5ZN6xYXCrji8gJ3/0kz4ioq4OnUrlSw57x76nlAg0UqoKmnhNtPGHhTzab9BEduzzemnot9XACI2fn3HLWQ1+HhftVMtZjj2igx1/AhkPTLUAhvzJE1e68slfrVyZpI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:40 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:40 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 11/12] ocfs2: exclude holes from the xattr bucket's name/value length
Date: Fri, 18 Dec 2026 14:02:39 +0530
Message-ID: <49a7db58969bed684895968da0e97027e7d5c446.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0064.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:23::9) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cccfed52-541d-4a54-b251-08df5ce19e0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261026130827099003|261026135527099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261021130227099003|261022115727099003|261022113327099003|261009223027099003|261021135927099003|261021121427099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	IJHOMqoqldquX8vNW9FCbM7Tzi19fODzPcAWaXdhwbqYc+ZJ2/wPDd2X9m43d7zpj7VHJMUo90Ax4YIoeVd6ut4bKf479NnknCNI2yp/3LrBV2fOJeHRngDz39lTDZtu2tie333hcSCetWJGN1lmtSmfiNJDjngwT3jKADwbg29L0QP5zbI1+Oboq5R8+Fs/EieDwyK/xBzDc2c0Jj01HbEW8UlfGhRAxvgOh3IxM8nRegkUmOOqS0meetMBNZTHV6aGS2aCRKe3gxm20n2vNNGTYIMx1A4G4Xo4ELECe63VoUDY5VmOKC6JmJ8JBPPOniQInV9i53UBmcBVhsGt/M4CrSaEdyyDD3koo+U+Y4B1xjiURtU6nCc4DrDkbJf9e4gYERybjvoSenlcwucPvJo9FpzPGuKkX+ga05e650LUCnrmtMVrq1/RpxHLZf670zxYLjTVT0gDrHnszmNIFu7idv/IA8J9aqX7yqRAEpBGQJi7SjooPd0wp6AgYmETzIbP3ddAfrkWiEuedYjzYaPVsRVd4V1I53x2EiMVeS9dYNzNvoB7Vxt1ECRG1SVJ4hNF9fMuPGY0+3nwAb5WzGnhHXfCRSxJZQ8yESn1TBS5cdTaF70aNCrT5KPINq1++5Ct9jKBQ9lf5zK94gctbnCo09C2a0Xua+kid1uGNR0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026130827099003)(261026135527099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021130227099003)(261022115727099003)(261022113327099003)(261009223027099003)(261021135927099003)(261021121427099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SEcp+s4HgppYi8aJkxtQIWjahs8XxIZ5Oa2kGR/IjuVaTuTcupPZxPczzsCG?=
 =?us-ascii?Q?L5WC+MOlo4V8kUsaf5fZpuOuLfbuaV1enZYjHVUp6/US2XDtp4TRcc+49DqD?=
 =?us-ascii?Q?0wOYWyJU+QHaIR03ImwsyDg+2UhjOokzeWJCUrUCUl3h6r3p9rp7QRx7St3R?=
 =?us-ascii?Q?uQFN5IrfFGIJxoptXVBKzS+s3AjGrjasdklStg70mhda7mP6+gsvPxFwyo4Z?=
 =?us-ascii?Q?0y2sEPrfHbn5k8lPyzlkgXpNbL/wuJAfTX2RZ5wZrfxLGKXQKQYcGivnFWe/?=
 =?us-ascii?Q?hVx5jsXp0JrWw2FKNAjmde3bPpQKIr24Top/3uK6lQ2jDcC1Q/y8t0/GV5bE?=
 =?us-ascii?Q?94h/AlbIZLik9hZ3avKBDqthy2QlSVb8LruX308c+HFe2b1/CYH9MAJdAPaA?=
 =?us-ascii?Q?H04JHESu6yY65iNIQ48Wkj9T0YywVUfEveHuZ+vUsyiSSeaOcqIJbFsK1V8t?=
 =?us-ascii?Q?cJ76KBgJCzjC1A0zqgxisYpmWmQixNZJPwMPkcxweZ/0rLWB1LmWjjGi0d9d?=
 =?us-ascii?Q?EeNXZj5XlxvyTVTnq6QGoQPvcCbhpF32lIpBkaTOrAAL4Pi0JYiS6A44DgbR?=
 =?us-ascii?Q?RoxYalzILdR8vqQdo4E0DubWkRHJOXTLvyQf9SZ7VL28QzQMMnT9GvxJk8Rk?=
 =?us-ascii?Q?V6btXeIc+w6sqFsBVH8fRrv+QZSQ0AmIYM/M+D+w29eRkJ4lanJsanOCrkB+?=
 =?us-ascii?Q?yLCqkUdJy2ionk8Kv6ICzYpt1JLvCqybg9gD3xLSnGRO2Vxas7+1TzE+C+E9?=
 =?us-ascii?Q?M+C0PAI3KkmRvq8dRfAXX9LHDlHzQjs7Q1rJeZPss02jP6UMlc/Hq7vJtWYb?=
 =?us-ascii?Q?dykitm6Wpm6wZ7P5CkJtbGHK/gzfOw4t7u4Hd6CHc+75serE/sdIPkWUazDa?=
 =?us-ascii?Q?Gw67cb5xtOONuVH/yGx99Uctu6JFirSjPdrY3L9JojtigbXcvfM2V3bA/PPs?=
 =?us-ascii?Q?tfs752XIPlVGdx5txUZuHlWfkzdp6DqAs54aV4Wqlrqq892aTg14EyboVg1Q?=
 =?us-ascii?Q?BQOpS6etD+DtK+5hIpC/DZ4WjCen68bFM+ntr7dAz92dVag1CmfklipCSly3?=
 =?us-ascii?Q?wrwVhH13cmZW4ua75wpvY3KEkxCvRzNig+YodQqd2u+KJvDfdXi0THQiK9hu?=
 =?us-ascii?Q?PfEGbHWo8koNukamlzwCRB1UqqNyHJrQ8z9u5kT8GOqFibFSsj0RYD18zm52?=
 =?us-ascii?Q?8qqVTOyjNBLQPY+4hMMGKo75bgA6oXzElbsv1X5rHVDNe/TY1Cu2nvRyayGf?=
 =?us-ascii?Q?0d6vUsQ4FU+dSSx1OWCbii07cNR++BvaIrlrVFTtfNnYUjp1+meMfCJ8dwRm?=
 =?us-ascii?Q?49QdNvMEvjOhVDAcy8fgF6q9CXTT0pm0SIL4miwwFFQmTScmxHDL6599iB2U?=
 =?us-ascii?Q?Z+g9DGJv38xjxKbQaDqtMdXiIX8m48ZpAXvFJfGXx7dSv8it9uIuWm7ioVtM?=
 =?us-ascii?Q?AYq4HgMe24cTmxWXY/JrggbuMA4MlrSbz+o/jnthpabU2n9QI7HR85wimfu0?=
 =?us-ascii?Q?1WPkHUjRkApavQKf7AUWUZXV8gobf8+WYasPxQR+55qhVRm0QXgi2Z9pz/NT?=
 =?us-ascii?Q?Y162UZY/XJknH6ZnV5BUE3+yaxnrICmg5BKi+pwrMn98E83Y54c8g02yZQIp?=
 =?us-ascii?Q?hxpKpY9m92aNjbDB9/cuO096KMFUwOb1M3ze686Kto9GHSvij7TfJ3bt590H?=
 =?us-ascii?Q?/ZPBCtS4LKx7vllNnscKUqznDge8xRkpJxDuUeAnyjsNAZIPmgYlztRFzEpA?=
 =?us-ascii?Q?g2Ag6xq+Wb1JEkYs34d4/3ct/10K5SNqPaOiZMEV8upZJxioKHjC3mG/cMRa?=
X-MS-Exchange-AntiSpam-MessageData-1: SFTufjtVuqolTxCeQh4H5bJNrxVIuyndLCE=
X-Exchange-RoutingPolicyChecked:
	Lv5PNBH5xJAf1VU5YA5ZZLsnHq6cKqZfUX0kTFwiluuSwfnOgmtMFcjCFYGeS/1DNCM9cpzGCv/uCPAIQviOxb5Cc5ArIkZR33NYgsyRzrw8y0JothQh9EYTHP8tEvNBnMEk0M7D6jFRgMDCZIOXbZ98RXRJomVS1XlmWwo/z2bT28H9ADxkPcuIBe20GC4CmsLU+Df/sp8Du6XsgYgfiVTugiSW33C2jrExOLC7FRNtU0k/IpY4sgoAid4pz02I617q9d+lyfUbKAn1vkKT0jQ9tXBlLb8CLSuddWkaN4hBvYpme2WPQf/HWg4rFIvBXeyajOKJdmDU2Il1oSZYcA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	BEjkJ7OAaas+4M8O52xchXTZtH/QPIMnqnEH8ytTwo3Ov5y4zH8r1GFsyDCv+3dS9PFhPGS5rUnMhjOEm8Vs49QguJa0vm77Lt2iVHlKzhQeFPSHAfODXwVW3m4u3h5gq0z1eewbp9moSkSUXuBQ7y5687nJPxiu9fRFdD/zhDDKNiinBWVjToTNs91w23hfCPncHKDvT+yii0adklXEqb2c99EcOE6KHiPttJbzCW3N57JUZshoe7yRTTxvCw3tnInkmsnpmxsRWNRwXlFm0UlriP390m9/QGYAlE2lusSM3vE6fg7G2ObDcK5eEvswpcEnpj2FtKu8nHsdQBEd0oS7htRU9MUf5KJzI1nP0hgM8TTqWHaAWpwqwoL28pHA0xuNuBIPsdNLsGRybOb9olLjgF1QIbRJraoX3avPnCbe09h2M8JWGkvqZ1zdSftkLNBzd98PrAj1QaJOl3sDUERspagLaH5DQEeL4VNs1tOP+7frhvN2GXH44ZHyudVc13d7hVB2RLPpqEt+tKi/bYmUYgXUXN0YcMsgtlXZT738a0fMhAcsxSirSGhuj/wDS9RQpTV1LWuKT2RQSuWYfG3uh/gigeChTd3GEWjgYdY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cccfed52-541d-4a54-b251-08df5ce19e0c
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:40.2184
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8z8JsOgH8ycLG/PNjMXjBOVgkiOKhJ+m2juzBStTWKWJJGNShU1lhJAg6PE2YI+E/hUsz/k41VB8NVp5R3stLNhP+SyTbaiqVPdzHQBhn3c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: 7lfeC5OR6lIscfaEdCZkClK5FTfdMxcD
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b24efe6 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8 a=PVQuu1JMX3QSB-OXObEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+MbB9SUncnVA
 7w0Wu2AKigLc/tPL4LzbGzQBr3z4g9R9MrOnEqyj4Aem8IQceKLiPouAP7hroM+o6uNZajytjnk
 vEsMWKFvTMwWsL/OvWA3O6cc7uw2bArLdoHZ+UiaAD6cjJQQzFoR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXzpK8oPiO+LdD
 N3ddHB0qZnce3R2WDyO558pcf0zheP4cF1fh63TLMfMzVdQEv6KA1yRblAFUxlgtxvwWwWAmjHo
 7982ngtn2uohnL01I6JbpwT7HVMg8c6wN/QyUVsDcqebb27jmNouA7xHR2XVKD5uUrm4XSh0jMv
 jxbGDOGzv6n9Gj0UvmhMadZCGJj/tDJttOY+e7nUSaGwqxCfxM8G1MDZXfjZYECc+LS7sz27Ghf
 +MKmqsAsW1QKf+b+j8aK84kCsGjspEJ4fVYNpxEKjzvI9sIlBUImQZ+CbCv3+7+5joPtuFRZ2/9
 lM/kWfidTwf+wIjOguumuOqzr8kVvnSGf00GDex72xnmrj9TVTIDzHDrVS3z8ppbSLSHd5nsxcL
 vVrOTyGnT5yNbBgH3h0UgHkO2IrwSVg2RQeDcFBdt7hwYnvL8denxhf5m8JPselVMgEz5MMtGj+
 46/FtPUUJvlhQgyUMoQ==
X-Proofpoint-GUID: 7lfeC5OR6lIscfaEdCZkClK5FTfdMxcD

A reflink made without preserving security attributes copies the flat
xattr block and drops the entries for ACLs and security xattrs. Their
payloads can leave holes between a surviving name/value pair and the
end of the block.

On conversion to an indexed bucket, the span copied from the lowest
name offset includes those holes. Using that span for xh_name_value_len
causes fsck.ocfs2 to report XATTR_VALUE_LEN_INVALID on an otherwise
readable bucket. On a 512-byte block filesystem, dropping a five-entry
ACL and converting the clone produced a length of 536 instead of 496.

Keep the span for the copy and xh_free_start. Sum each entry's occupied
space while rebasing its offset and store that sum in xh_name_value_len.

Fixes: 0fe9b66c65f3 ("ocfs2: Add preserve to reflink.")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index ece161d0549b..780ec2a5fecf 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4807,7 +4807,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 {
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
-	u16 offset, size, off_change;
+	u16 offset, size, off_change, name_value_len = 0;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4850,7 +4850,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	/* Init new header now. */
 	xh->xh_count = xb_xh->xh_count;
 	xh->xh_num_buckets = cpu_to_le16(1);
-	xh->xh_name_value_len = cpu_to_le16(size);
 	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
 
 	/* copy all the entries. */
@@ -4859,11 +4858,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	size = count * sizeof(struct ocfs2_xattr_entry);
 	memcpy(target + offset, (char *)xb_xh + offset, size);
 
-	/* Change the xe offset for all the xe because of the move. */
+	/*
+	 * Rebase the offsets and count each pair. Dropping ACLs or security
+	 * xattrs during a reflink can leave holes in the copied region.
+	 */
 	off_change = OCFS2_XATTR_BUCKET_SIZE - blocksize +
 		 offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	for (i = 0; i < count; i++)
-		le16_add_cpu(&xh->xh_entries[i].xe_name_offset, off_change);
+
+	for (i = 0; i < count; i++) {
+		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
+
+		le16_add_cpu(&xe->xe_name_offset, off_change);
+		name_value_len += namevalue_size_xe(xe);
+	}
+
+	xh->xh_name_value_len = cpu_to_le16(name_value_len);
 
 	trace_ocfs2_cp_xattr_block_to_bucket_end(offset, size, off_change);
 
-- 
2.53.0

