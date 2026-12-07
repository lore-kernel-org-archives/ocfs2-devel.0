Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630519;
	b=QwraN6DDgXKr/Q3TmxII7909Dbh/whmUY1OOAZR3uZ1jm83G0GN7zT36Fgl5D5VfwAkZ
	 /8WL9ZgyhJqmMZdMSjK+ujdoyEnhvEasatJ4qgSUhXqY0ZS07AG5TqyI3TKT1eRUMdTyR
	 MFVRJYEdR7mU6Z44RR3d6BqlPBqD1HKjHqDOmhDmWDL8S1IERQETg//q79HEgvbfgrpHP
	 rGvYRqd8KoMfQRZDQFfjXaqvW+t3aQ8HYoqJt5AzWaFab1fi1+0fFWB4y4wBTcPlWZLvl
	 WlqV0NDiHfnYLORtU059LKYM0Wr2uR2kbtVeaZkfhF0+y1VyoovkSqFAAe3gvffeymw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630519;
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
	bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
	b=a68ITP4tNFhq9Ht5ijcq8BtKcoz8Qcqtkya/NnZAyQQ+Av4GAik1ohqLsOi3gWptqYtz
	 HtmTttz7cVphxmu6zUqvLgTT69xYnM9b33Fbb3zeUIquQpikdOgYHA/tXQ/YwU7fNw9yw
	 tG7WSMj5Bs2UL5xvfUo7+MC1z+KJsqiIsN36NU++DkXpK98zwMciMJ0BNmHOL5CkbpLUb
	 LduqIRkoFPEprHPOHD625ziSUod67M2/Z1dT8odYqihRtzLYjmX0Wb1CpzEKjcSDjqROI
	 ppZQqblwq/q4pe6Mg6gwC2M/a3Hv/GBNt8KPkfw23L0VAeD3ttyac9PWrkLl57ntNxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="TcFtJ2Z/";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=VmXn6j4V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C80606A338;
	Mon,  7 Dec 2026 08:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C80606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=TcFtJ2Z/;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=VmXn6j4V
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71bAvg851168;
	Mon, 7 Dec 2026 08:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=; b=
	TcFtJ2Z/LmDIbtlsz+kZa34P6++8j/d7D9MoX+aYVesrAbwNPpbTvkWBnN/IkBQJ
	MN9oaYkLzN3TRspncjAl6OhCWSG99J7O8ACvijIJ61NL1FOEtWaER9ij7nw7+qhS
	7zT22CssqiRaWaVSryeUJw/752yNbVtAEmmRKkB7QNvZUAzhlY6/XWuAYTbvqffV
	EuhOpJeygnm1JQPqgIbMTeKvIUdkxp36qDfDRvPXq8/ab0ZHJUtmwvM41GwkAZ+l
	96VG7xVgZklNp1n6BeFMji1XtYjfNN0WVTdOA34zJgNUmwFuqs1nxf447BZWKuTt
	9gKUY9tndA6veVTCAvBAtw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanahb5n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:01:44 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77StP02502829;
	Mon, 7 Dec 2026 08:01:44 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012029.outbound.protection.outlook.com [40.93.195.29])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdrerjtv1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:01:44 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EUMe8LX+bT7IoTbhgAHpbLi8cJcsDmtMe66qRY8FxPcK22OfzAxPKYKmWwfFyanM1R/jhiggKIA9yEZ3KBpkemdX3G+eZIDVBD29XAYd2pdRdAB74ovly45Uf0DfuDxwXn8hAv2yJKFMICYeQrKzBwos0JJHfwglfCvlT645AVsd8dO2oPUKbu8xpwYyZwGQHjmKhYc1riID0o1nmOqv0//aTjrmYqn+gxvzk5Z/9Pw6jsU8fM8TjvcIBLDmSEl3igQndeugG3wPVpzLFY1kuqdqwpMoTaDjqoBG61zOYVB1mmMnGHLZ594xfpYFg6LtR3t94K0Qe24j2gnPBHnm3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=lunxxhZqoZ9lECQnSae1F5rLTSvXvAfTQloYtNkcczc694D1U9Q5IVQGP2iNjNVgVTDzDLYv7rOnZgpa+b1BgEjjmqvHU8AglN6Jy0YV6SXcaabW8NgmX5uZdlufiqfONnslFeNgKiOdJzIkefkx2T9wksfy+jNadK6xJ662kseUX0VFvUrzw3ZA+YwkLrJy0EDup2S6sbiv9zssjp2RRJ+h1+jYwBbpERRpUhztsh34dWbqgUpZkDThQk1xXgsWOa5Mf+cv2NtKYovU89x+jKZ0IImHU5G0owF8mbUDXRyqPFvrTB1M1UoKkNlkMjKwBAOzpKJ6HmsE/hAse654Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=VmXn6j4V0ofeEfXknDJzKceg4KpKaRnxMojTk3TAdN+A6+7BN3fWe94Xa8P/ACkJIafTGIUwx6huoSltRISuDLLb3swiZrecf1OvKZoYKCToUT86f8k5077wsskMIJwoLSAZ34aAw/x5Rh/o946dQN8wqObyDKXY+lYVzNk3gn0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:01:42 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:01:42 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 02/12] ocfs2: reject xattr names that overlap the header or entries
Date: Mon,  7 Dec 2026 13:31:13 +0530
Message-ID: <0d95b1d8347518cd331816fa06991981bb7c3e0b.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0054.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:270::9) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 5bf5cd12-b01f-4d7c-69d4-08df5438548a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	krbauwRfZ5q2Tww/6EuVUrcaCp5EpQCpkxERZnkipgbSYvdiD/lHHqr62i5EvcJ1RhOTK6+YOrxNKKqzvE+u2W9pubNegf9ghFhnhwxXt2/n21/D6pw9VbhHC4asHo4a2gd8IQaUobH23+cxzqtPtEmhGEaxJwS4CxmttyckGFxylI0WZF7+D1FV6ozevX+6EUGgorkBf5HqaTWyt7SzLVDKQ/mzXOCXLqqUr9TAg3MOlFuMXljidZPl/KmCils5GaLHib77IO49pjxGGYIa43wFpeYUuokf0R2qLXTRT24IB9qU0gg+JzR890JyVF+xcNeq72wb5kv8xyxZ+w7rwIuy/vWeJQ+OTBMPOk+Rqd4UoGWr0mZYvtWT3UCE6kTEER39sdWHGR/J1SAm3hHzLl32T0ZlLC/Ao1PS5MSfEnNPaMCSbUBTukcI8t8a8HSd4SFACo2EbIka3toe5SzCj9iXXx0ZnK4ggcE/ihRsqXyiVNF8FhXwc1NqV5Dowmu3O7DqF7861hIuxAybl2GYznOBUYhnTznPCRc99wE05UC4rhQLtSci/KhUB+xhIRwnvKoS1e3pOZCnbBX2WHY03PPddbj1SaphL/quev7cFyRDNYopa9fbDvyVXCtg9pkIkpUDilKgkKLIQf8EzJvOnGezaSnloJOZWni4ZcmmSJc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OJL7fSGTl7x7djeLE83s0L5ILL1FDJhzQV3cTwUx4UcbmMBPpWTzxGXfnXYa?=
 =?us-ascii?Q?znhbMT5BpIjbLJI8eHtAUSiSrZsIXG+pKeAgosBKdgArv8Z3zqcx7qGA8Jil?=
 =?us-ascii?Q?OGEhPnk6pR+s0KdIx8YIMjFkz2mgFyCYz1k8MUeFE4jZYAvqhvxOnL99BaVf?=
 =?us-ascii?Q?X4rAocvyipqhLndtjTvuQXXuU8vwHGl3hfEICcRguimzE5LF5Lw3i345n4UY?=
 =?us-ascii?Q?AxPM56X/U7njEydc9u8/a+O97thFXseakDUvEzs1CJtQyJtvbfZ8WgvsjOD3?=
 =?us-ascii?Q?cfTYLoxfrpZuRl/+/KA5ZeYqLI/6lEhN2NQy+kbisWJ5mj/AoZQOuziYhy7D?=
 =?us-ascii?Q?sQHMmQkkVC2mrybA8+P9056o58oXytugVy9PnpUOb1S9gDvrf3qSPSkkxVVF?=
 =?us-ascii?Q?2XbLtHjrXgJhP8nSe/DwqG93uN88HgytRH7krWDzfAuGBZfdoowVvsN0YLeT?=
 =?us-ascii?Q?h9g6GItHTPuj5bMUEMeOpGuSg/+saYPaOusCky0AfsfoRuB5UNCR7lfq3mf4?=
 =?us-ascii?Q?qv1Vs3H33hzMOTVxjMpUMmsagjE7TqvfiicbvXDYHetWMmF22fbqEhpYfG/9?=
 =?us-ascii?Q?WRdpvLDeJmIZ90DNwUcrwXQ4uYIHRIWee/VFCoLDioD/8lZG2IRLgmOlPEBu?=
 =?us-ascii?Q?QvgJ/ABRwpJgDTPVDt/eI0kAoQHBvm4SL+Z33uFxySlhQq/np1vogl15F9tv?=
 =?us-ascii?Q?DG98Eyt0efPj+ro53y8+IkGyFC8HkBw+xq4G8CZKcBv1VPc6isIDxvg5ry95?=
 =?us-ascii?Q?NHEqfwnQYHY2fhM3uXzWNbuMKUX6u0WhR3m3aRG0tRXQMexlGYg+ZxFVD8PK?=
 =?us-ascii?Q?Z9FLBcXNagoevgnN/N0mOh6RGZlJU6hHqLfLLPkj1AX61vtXvs3WA4B6L1Z2?=
 =?us-ascii?Q?LkjavClNa8UbUcNsdkvnVdBU6JbGjQvugk8u7rfivJ7whderzqIcH+Qz77VH?=
 =?us-ascii?Q?VuUCndN+Gbd1Yu2+nlfPUx0eldaweWLesGXKJH3tMRoEE5RFxSmPr4CYxNlH?=
 =?us-ascii?Q?JFnglCLSoezMmyGOyh3IFdHUCp3c9I9kimqPE8qIbjCOdwqhfHGZewzB2jNQ?=
 =?us-ascii?Q?GrZYYuO25Ayo8BavkBrq8kiqwlN0S4N4h91So8yWEYw/77Skuq4ya0vzsx7O?=
 =?us-ascii?Q?XVc+on2xNbLaIdqgG5pwdaE50WO+NUTTCT5ubT53gBCJ0IyhX2cVDPpwwPyo?=
 =?us-ascii?Q?ENiMuFrr2UnoCtW/uNNjLDlK8wtyv6dplLUUwqAOQmYCTgZ3Uu9PUMxnFvyS?=
 =?us-ascii?Q?G5HDLZtHlr/C4Ckl/tfWSFmKVX902Aw98bMr+bULmHJly1AStPDZeaHBg0GA?=
 =?us-ascii?Q?9jdVb9p0D7B7QlHR7vCM7/ZAXjJm6WWM+6YPAPn5u5JG794LqUSjtXO7TGwt?=
 =?us-ascii?Q?QECqSiDp7Delre3X6y0FcUA+ls5CoSZx2O3vj/8WA8FMgdqGUCU6OU48zoC8?=
 =?us-ascii?Q?IhJtlE2MIeWZw96+F+jXpE9U/riQPnSLpmu/ikPdtXrDeLuY6sbtAIri4hIZ?=
 =?us-ascii?Q?IjEAQOkvZzmViJfryI32L7aWxPxiEgUYg75MFenRFyAc6SN615mn6G7EaG8u?=
 =?us-ascii?Q?/uBhW+UQ2It0l3nnE4FYAmDJciAcBCJuRnL68tbYDXxTo4ouG9CmKXMMisik?=
 =?us-ascii?Q?8OCyPSCh8yAUqMEwZL5PlMdHODvxDkZ2WiMC1q3jZhM4yug2M5sLpfYXqAH2?=
 =?us-ascii?Q?YbXaD3jkuleIbG1nCvpD+wvOi/MaMSoLCr3Mul+s8lpG0jmtmBYa1jjSOF6K?=
 =?us-ascii?Q?KoGpg0ENKy1KNonrPS+huQWFpeXBzhRWE4/+t8W3PvxzXiAQ7VJX3C4/ev8d?=
X-MS-Exchange-AntiSpam-MessageData-1: oLuZz+BHlzQtZG5V0XLvEf4XPFznjl3oQLU=
X-Exchange-RoutingPolicyChecked:
	XuJEoxeD8vUHSdIijcUVfj9r0ytXTxOcJzJMWMd4EovZCkKZF6OZJL0yNPWSR6t0MXsdBfcqGJOEUxQj9OVxHYRy4Cid8z+1hZbi2uMM3mWfTD0Ba4XWAXJ5Q2ay2115HcMfnOj+HuPf2T8LrhEzPflSirYX9NOBODAOGloLf3HbXXnseXc2d7DZgNKqM83M1GFIdCguzgoXmMkhRCXGqYAvM5eDt55HNW3L/tZkp2aryAXUGqFnc4dW63cgP/wA1dPeNz0okatWpDyCnZEOV0NugQB1ZpKbanvJILTLROVDa3sDF3TEZEpG7+OQK3HVS5gA0bpBiYj+B1pcGSCtfw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xrNS0jGJjzDXPYA6gJnaf9WS2Z+HE8w/X77T5GLponji8naxWqdEPIAGTRw56xVRFVPOvnV4b+jc1iQ1YV8p02bBpshkLhUx96i/vChpn0dR7YKNFv/d7tKEGEmHUD21pg4fHom5/sYJ8AtYIB8MANT1Y60Lbf5b8CzbkGgzqS80cvUUQ1CJ35rAMBt7scNqCHz6pfNyokJ7UWDii4M86FLAZ2fIk1AVhW5eDZVEMbY3ySV+yaf64riDfrqizoR+6Fk06rLB4ThF+xd2joze2BIbqGVME5s9GsV0tLXhW/dm8GyPD8dkRxy1I+k7oYYEf9SyYR3cw2Zf7pD4K2Wok6j1AL0vwV2Bjr7WfNpIY09SbpMxn325zB+2Z0bZmAqEraIZebX1D0qoQUQvT8pFFNYk62VWBKzEfwWhdc1WcSjiHD17SsUFb55PiJJ4Axdu5e63nUZIoOFjH7U9sMfm3rFtdqQD4DCCrBWvHSaMYc8MFG7Agx5hbRBZmBNeq/OkQNIL/PJ27pnAYL/boS1QSbWuDfIuQB9o3g80lgaeGwqtmjhrLFpeeA+1Yhux5VmFqPNTu7DTa4it6drdUNdCSMor7CvFG6wLcKfwfewevH8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bf5cd12-b01f-4d7c-69d4-08df5438548a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:01:42.4407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5UEIePhS7gGYA5aeI8oBALzUrA84LEa8H6dkSC5zz+a+4puiOzn3MmhNSUCqahAr1PJTffIS6mrtleDAMam/WGSCCISUbkaJGM63xuYbTnc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 malwarescore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 mlxscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXza+4r/euUBBA
 DAeo/o2XvcOZUq8kOKnpJZoebL/vmitoBz9mJKxYN2WSQnBdoKlVaM18ac0s/XOHivUVRCjzU/t
 cyEq35RqveE8Zd0WLB20Z3ZtEl++4mPfJExVlkOF7kLgKO8BaWB7
X-Proofpoint-GUID: piAGnL7ywQ86RqX-pAEloLBJm0c4h0XG
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b1667e8 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=7wtmsLd60SQ5O9_OY7UA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-ORIG-GUID: piAGnL7ywQ86RqX-pAEloLBJm0c4h0XG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX69l+/lWOjc/2
 p5i8awPZQkQF3EE4O7rdMGIydEpdaqig5B2ZqRP8x1plgGv1ZYGi253vr6PWSvF2H7YoVc8lQws
 KZtMeoVY+BVETRTLtgtqSWE0CbPHfhaaqiWaqm/9L3idm7VVbhilQei28yr3O5ZKv3sZB+Do5fF
 yHZoHdfnNFxsC2HfeGH75YFOZ3xbVonfpgp85KdpuKOmFW4j/fP6bWI1UdWRlqTapGqPhkL+ul/
 hYuxdhh9d9Mo8sEXWvoM7XBfXCNWNOJ/7XFjB3zb5bQH8mfoewXhs997JoeAzqyA8aWR9tlm4px
 1e7jEAddK8mzNXuwejooDc5RwDLbWqkk5xsjm4kCfvAVn00uN3Byhhh3jA8OG7LANNHm1phZsim
 KZwQT7ZbWVe2fvIC6Hm2sFP9D2RILmzlBkMk21vcp2OuHHEZIVa41ayg1E8IMgZnd/MiRAc5vc5
 sxCBbH0PGCi0gM+490pMsr5HxVYD7ZsxcsYwFMZ8=

ocfs2_validate_xattr_entries_flat() checks where a name ends, but
allows it to start inside the header or the entry array. A lookup
can then return entry metadata as the xattr value.

Require the name to start after the entry array and before the end
of xattr storage.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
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

