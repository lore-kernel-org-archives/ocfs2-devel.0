Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578306;
	b=2UFhp5qTK7ubl/vgWKgLVqCl8ii0bdPVrZ0VW131tZChlJ0F5LliBoUztdq+BZLO6N2o
	 QdiQs0kSMP8U3qFrvtjP8fpPrSLEMXfzMY3UFRzKgm6C+e3KqGYPCAMAK9Lf2f4bWCwXO
	 HtH8WGNv0jYXpfP6ZFZ6++nxkDFjIKq/QVxx/OHHtfiBGeKUIkt4W4yoOAaFfIFHijfvo
	 4SaRBKcDZ936VzlcTe/P/jFsZovY3E8x4cT4iGAW1EUNBaTDOTCnKMPcD0/Aw7c9yi+/1
	 jflhBdvGk/nVMWK6RVC/TF48r7E2OJQpioSCP9Vgx1rsSRxGcpnV6F0wPoOZbnoHtUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578306;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis;
	bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=;
	b=iujh8uhdURztmbbLU9qFfsOgEyIvLr8p0jpsjIlDHL/Vig6GOPYpTUkywyeaXiPn8o4H
	 07RBp3BHjVD/jZqDuvUhCjyaEm5Z1eW/JNZSuQ7bmwIqX/6gDCcth7OnN/WjBGJibeeQv
	 6769YYvZMRTSrcipC6dtWERzjmUGEV6QcAHoSwPyldOSY03Vqi85Y5qkhioFhgP0EYnZy
	 8NsMReN2N3xQc9pEsdQXZsS2amn1ioXj68g/2lrDkK8z3d6QyyY5Bst+HtVOYW+NP1hKb
	 ObvqlUZNMhJJGOAg66MpkCmXosFigLKYWQVna1S3RQfGe2kAlbsmLrkCD9azXYy2XQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=s4YuVmJ+;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QTwgADck;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEBA606A336
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEBA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=s4YuVmJ+;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QTwgADck
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLJEeq1072727;
	Fri, 18 Dec 2026 07:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=; b=
	s4YuVmJ+1T4FmmGB5qHEQPu7VdxDlIULLHedLeXZm1N22Pufbz7sszxTqR3cW5t7
	+rNYDN9LcMRRH4W+Go/V/7zVdQK8vs5AjMJFaUBDyaaDkVpONZqnl7xGuhQVnHsq
	0TquM0VZKIjOWiCcbIsnBPaiMajymm5UnNw/0PhuIsSKo9djCvyH/9mPGptuBIa0
	ngc5SvpGnKlh40MHW2ioBjBMag3lfpka1jQeMMqbgLK1nqtdHVzIpOZSM0QzdjGk
	hm4SovIi6Gj9y4A04GbXXtgHpBPOIzJ5vv7VocVRbMB05y7A1TFbFO9Ye5zcMu55
	Rbi6HoguA+ijB3KX5DuxQQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyen9j7u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:13 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6MYcB3069060;
	Fri, 18 Dec 2026 07:18:12 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012027.outbound.protection.outlook.com [40.93.195.27])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmw3e5j1p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:12 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uMGejzmZpWrXHPJBVwRX7QMi1BsawhL+LoVaUUKRDGtPKIZEyd4JsxIjCZRlv42AMT5AFxyrW/4fGHERZCAGnRm7pcMQBwr5u5Xw6XKWCE/UgXaHw07QWw4vY6KH1n5bP2NFakWXkUeC0D9vZ4E9q54kDxTFi5PIJd8H2IPtcq6aqn3RQ3smTL1nOPgCR3BbM3N96HLyExT7fFyzrE0GB2cmJgri+Q4X0+V5rjklnFfV+Wryqcwbmcfkx8wnD0M8KXe+y+NhpKW3KxaU9SbmW/4CpS1ajUcUC7/qiowMvt0ruQ3mwcrq1M3jdrd+9mm4NMuaDRQ90H8lKUhbvwo2Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=;
 b=udNSHI/KS9fiGrJF5VzRluV3f3eFZdEN1Ixe5cfOid+cLkE48/sj3y1nV2hC0KJHR0SBmk8qtTFXpeuqxef4bFTKzk36enXS0flkt3e/jPnv3wNmH4U/KiwYPdW24zMePtFqm6dz22+PJcT847FsHOwmgDX3334hDDLaw6SdTfmNCr7SUxnxVTTjZnt2eyZTDtRMGE3lbr1Gqw9jQrDoNX56FnG/LjTv+rm1M7xNF0ts4KVH4KjM9cMDBBRuWdg3vcy/E0ZBSnEQQGKMj4bx+Yc8WdJ6WPHXNXkCnT60zqveuFiwt/mWJ6KWIoyYPYTDWUMlyP59s/JcWjykdlyeJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=;
 b=QTwgADckM1wzWKJHvn8ceGgPnpESE3eQAoMI0669Et3TyAnQFyGUMjEQ6zBRGC7t42F1tVW7eVmlkLFQLHgXk6YVTGsyGw6FKUNdzVHyXCHIXmkkR8FE8rkned1dbcnMgS9YQcj9ZfLhaK5XOC0VyjaAsulb0drHqyLoCDRu1e8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:09 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:09 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 02/12] ocfs2: reject xattr names that overlap the header or entries
Date: Fri, 18 Dec 2026 12:47:22 +0530
Message-ID: <ec93e6c9b4736b5ed99edb5f9159568d80d91164.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0026.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::11) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|LV3PR10MB8156:EE_
X-MS-Office365-Filtering-Correlation-Id: aeff128a-eca3-4242-8697-08df5cd71180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	djyPo6f9n3uGjulK9HRTsmUaO36qt5pEhLxsGRCi/wCsKZ+CAlGX8FnZidPU/1OK5StNb9eW2Rx7TqxkgUxnrQdDq8oJzBlquMce7m5v4XjJsmoDC2RafPIpggeZkX3kpq2dTSUI9J6P0b6/yv2qDSLnbIr4700fQ7OiSp/JjSxuNkxg90lOfK/siMCK/HQMnWMiMTAFloJxNFxTL7mXLNsHqZX+WzMy0xnqobbYU825t+hN8BoUCwJXq5PqLgw+bgthhWW5c84vu6x41gSJ7H82dqpU0xe5MaNP6g9cwBo35PG1a/eUt9hGMIw5+N0u0f9QSBxGGwZlKR6lEwtf6ExLEhrW8VNDoCOosJg06GfgFFNXpXGzDcuwoYVeNGJgSZlv5qW0PNyCL0SXavHi6oPApFMpFeJVVjKUgjc9MXCHTTvDjn/06rua/f0bV/hdfkIEviKhaSmKwZeVz3wnKix3iG6PcLmgnrU9uU/FcjMoVsVUJ4SRBfr1Ip1AWdW73Rp9H9sT2Y49v32R41tK8QhgY8GnhNT7pguj1aDN/V0DVh2d6BM3itojJ/R9Sm0KTpukAgaR/G7Bx3Heb/TL0An8BgIKk7Uu4KttirIllhjoVPWxXSNPxVKjWtmZgCKR0PHa5qTEt7k3i0EeqT+R/fxTFYU3An9ZZ38jyFMuyAY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZApkHzRJWwKeJgrxrZXqL0L+HzPoPdtbv4r5QYUnL39uZ6SLoKwChK+r5Sgo?=
 =?us-ascii?Q?a15tfsSu/jDcD56V1+cqFioErF+hBgqCtsDLF3ufvb72jIY9H4h61DQ2TUKL?=
 =?us-ascii?Q?hPHSAO/Rh9LysqV+hg7X1cqwBqFB7GZhgPntxqqDug1KenFEpDmf+/j6a8ZX?=
 =?us-ascii?Q?WfUKQ1QVe1/HXqKIUya0ZEw4fMULZF9XiHHPkKgfwm8Ijs03f8wEUFl+aiwU?=
 =?us-ascii?Q?jID6jLlDW8ATuX1LKSxW2IC/2D1tu3LNw463L0M6UpVYm37cVamfATgWmwuR?=
 =?us-ascii?Q?QjPC4D5kxZ/huoRjYwhnwi/6c6bm0jZrE0jiwlDAoiqUkMRJkX9AEW6rZGwT?=
 =?us-ascii?Q?Aw2JPjUZvz3taVumSJs5lvLUKdnEyhcm/H9VklYoKZgYTi29MIhojNiHU/fS?=
 =?us-ascii?Q?45I4AkkglMIRgvjczjX/kT24KmkH/owIw4x+vCQyaqd1hiiN08YF4xH4gEq6?=
 =?us-ascii?Q?2QnKBT9JO5C8Gs2S/Vo3YgHOY3m9UmnsEZn+gkjWgruMFRRtaTHFWLG66/Kw?=
 =?us-ascii?Q?vCTtVW1F0uPLla/ZI7w5nubNKoCKmxB1zUgGMfDF7rgFh6UGWFK087mbim5k?=
 =?us-ascii?Q?o/r8TSyYe0A73jPkyL899cyWOzKRoQVgudKNfbMkLkn6t/YLNTguy33S/EUk?=
 =?us-ascii?Q?YgCKunZJ00tcIoSTssMb+wTzpI7LnAXuSRmvTOCRzB0mqdv+dUNhLDcEeBaL?=
 =?us-ascii?Q?8WxXdmBM46QpNnHcwmhzZjpirfl8UoVdLP+DOflbtCoOadqc3sYF5X7LJnEH?=
 =?us-ascii?Q?cZquUj7TkM4GBlK0Z3AJ2WXywr65ZaLNNdvMiB6R/kIIs/lCrWkVOr+DK2c6?=
 =?us-ascii?Q?62r5fsp+E7vyAJE90f0m86zvgdnORu0RrxoM8FouIFn0z00PzsHWZuh5oPUe?=
 =?us-ascii?Q?ew4DhE/0Zms73e1oGqhOry24K6v7S9kMWM/qSSl4b9qMQpN7Rh1QTClhyrwR?=
 =?us-ascii?Q?9Y8boI5qpaPYMD8HKNkbHQ6TV2G2+8dnibqHohLfCRKld+l1IN1ggr88MFGG?=
 =?us-ascii?Q?R6y/uOlxDAvzrOv7vZN9/BUdHzwBiugvaXEaZNN4M7zW26Z4IIK9l+7KgPyR?=
 =?us-ascii?Q?T9q91OT6+gMYpLI85a+lX8x3toyfOHgXxkdKLqm8ucBrzOkbHxVlE90Du1VA?=
 =?us-ascii?Q?FKG4yROYlag6edLo08L/GrD8BfIUtgP4SUXUxDfws9rVeLz5BMJSlpQKySFX?=
 =?us-ascii?Q?fd/QTlQ/DvUYMQWA4pHdDZuXD2m7FEAC/cCyGmt2MNC12a65piMiBAjTOuIF?=
 =?us-ascii?Q?OCau0lOl7lL6lyMoAC5lqbrw8Z0uyQ3kW2XfU7BEzJpIMsCZtWI6hABAUfiN?=
 =?us-ascii?Q?Ka/wDNfua0kvhqHcTdUEZOPX4hBZIhxaZeiJNqt8nw4Z5q0tF1zhpp+bxiW/?=
 =?us-ascii?Q?Zc1elmSO7HM8wk2E+Id7Oyh2blDHExg8jtihMV9dZDgjW0pRA0Gz7/HIZDLG?=
 =?us-ascii?Q?EXTobCx3KhUOaXyVlgx7Kt2mUZEILFcfq2e5BN57B4dOlEm6/iJSKoCRCZrj?=
 =?us-ascii?Q?NSnIwDWi3s7idTx6aY/oEN3KUSSWfwd6LzieYkHlMazcWIyWfpiWnf4oQY4j?=
 =?us-ascii?Q?SL2hYaiBFGSCFyrpdAoOeEQcVB1lSg18A4yG++AMoadkoEbnpuFxpFpIXWno?=
 =?us-ascii?Q?nsrN3MyUlTizCYR4CwaWyaer+f1hGIBj5ELY7yhOuBfkwVfWpZz92ulZYXpn?=
 =?us-ascii?Q?nReZCs00oTXm9XCyrlNi4UWY6Xge3I2OPpKsYJZ3cpEPaXtiCMpyJtUrVx1l?=
 =?us-ascii?Q?gokECBgMpR9tDIk0gfYfni3Sr2CcP8Bt0H/34a+b5KQ2a8E45+i3jJKAouNd?=
X-MS-Exchange-AntiSpam-MessageData-1: sW6Gjlauq4nji4Op9xtFwh8tlZwjqDtNJTg=
X-Exchange-RoutingPolicyChecked:
	DVuFRHZK/+V/L0XMsGkRcMHuIFFKKNsCu+ejiJoiRqYKGQhUFe9if1sIcBBBqUGukKBQ67aF9IRz2wkC3wlyHNTtWMKewQv4SbLsY6dI22IMSn95hpoCBcKAOIDQ1qysw5lgp4qMSBA85f24WwyIFNyhKNXP9lDkc/C/bS/FmhHFdfkpdcgELeF5APWW08i3PBz/p2PuSXSjlp1gu80O0iuZFpDst1mzSH0ta14u4QmTwB5eIoZ4UzNpPL5U6RubzR+uoetcigbMI70DbNn6gzq0LD6O49ZfyuFVP2MN0ZcKSZGJ1mpUPMH585SA8IMjcXVHZ8mrsOXBwqzgvb0qOw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	aT330YgXqMUwq93L1iO3uH5vjlAQgh+jKvNxtpCRMm8HkezWEy8hhlYFDg0Ud/WzT0qvjuT418GcFD7yRq+RnoEbrRbA85DDWVdsGzZBIpGfvw4r0QTTkV7bXk0VB1X6rEH1zszH18hu/4qKmKICDHobYzBGjrxwiZQeNzqGc1zxTLRtbjsASxigVJAE1kC9scTJTfN4ROmMmML8KbUCRj/qCeougwx/K2jskOIgtZ6ZIiMR+2QKJF0c7H7Oj21e7+6KJFBSctzmX326bq+t2wf4oFjUaPoCWMD16yK0NHeVgmdWYVfQSrAEKMh9G12yZuDOXtRp2j5UQtmxWTwAjeJaWx5LW5S6uyGndHsWFEsk4sWr/rcrM/FpGhqwTx4DLQKRhD3AUhJ9LSrGu+BJd0YtoposnrSpSAJx+xYR0aj/0v6M0UUv2k0wRelkEDBgraWnj+up6MJKIJXVJ6tPeo6fTfP0lO4fry1qGoXKcnuyDxg855b+8jgJl4pZPYGO7Pi7CesNH8YTIYzZrUDyvAamwVDXwFjVnqmGgPIgaUypAL8hh86Qq2ndy4PM0EpelDv8G1vOJIZblQaRqfsaTENH12ZxVdTdPBm3DpU39qM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aeff128a-eca3-4242-8697-08df5cd71180
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:09.2401
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zIyxG6yJAFuFg/+bYJzSlXUAZTK+Nlsqz7MFMlCVrqt7qSTC1+ty2swFKcCFKq12KeltTT6d/4prFjHwTXPGVf/0ZSyv5CjxoOokuKHOW30=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 mlxscore=0 bulkscore=0
 mlxlogscore=999 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-ORIG-GUID: cfM8YjrPbiiM9Vkhawe67rMv3J_wTo1I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX6wFWhGuPQeux
 1g0S7hEyHeRdwqKBVKa0tVyf2hsgaRUoHtoAbOzE1l/42brpGgo3d8nCPPWPzbib/JZOzDcLNJU
 8IMteFrLjg82HlAIj7rGlMT4iZbkuQYm+l81werJDSUvCQOESninApt6nvLyH8l7BJuzdU4y67O
 kQpT4wbbnB92lEIyFY07aoauI+LGL+cC8QSSPQDVeYNaPUo4/Uu23GNiGpv0gw5B/197ojh675W
 TCGITlXLsVUgLSBv9DXDW+45dXYtqxpjxlFF9yHRW0WkQpTdvarqLQmGZ9+1NzWsgjaXndHrIWo
 l+4uQpYo02QCXGD397KdRlOmMBr07xLx0J3qGQA2O4W73HjmBFQt8me+55n1za3VvEW58fkZSt2
 sXQq81UXG5Z4vmpGc1vKd07nuCSRZiBRRzHCxDXS2z+hu1MWQ7rm6QqlfKbK4Z9/xcUb3z74Zdb
 EmeWhX317KFEedyJ+g0IVnlyuvlaOCOnp0MTBY8k=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXz4gCrwT/co2z
 QFdKtYquWzCP6E81EFI1+jykt45g8FGno+BGsPwJe51ciBOU15Galh3AGE9EYOfIebkrVKVoJQr
 12n6DLl8I+PV43yq4ba+zvViMu4QTxm/4BOodEadjnLloOPA8Tqn
X-Proofpoint-GUID: cfM8YjrPbiiM9Vkhawe67rMv3J_wTo1I
X-Authority-Analysis: v=2.4 cv=K+K3jCWI c=1 sm=1 tr=0 ts=6b24de35 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=ZkCtDhRMQVkJZ4HWGTIA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13529

ocfs2_validate_xattr_entries_flat() checks where a name ends, but
allows it to start inside the header or the entry array. A lookup
can then return entry metadata as the xattr value.

Require the name to start after the entry array and before the end
of xattr storage.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 5fc71934b069..2d32cba2a36f 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1128,7 +1128,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 		if (ret)
 			return ret;
 
-		if (name_offset > nv_limit ||
+		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
+		    name_offset >= nv_limit ||
 		    xe->xe_name_len > nv_limit - name_offset)
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
-- 
2.53.0

