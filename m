Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458195;
	b=COol7mWuU9Q5Z9WWRVzG3zFOCcjzAuUuG0gTsaRXmbOe1TGpdOoY/v+IM3orExrZstai
	 y+R/+aftuQ3bOtO68mr6UUAAcVDZq6yUf7E1ew6p0NFrUD447HqcdZeGjYSwJa+Cw/1wK
	 I8H3wVCZnv0ZPLniYdyJSvNTYKG2thXOt/ofks6sxoiOjFNb/5wIjMO7V+MOiDM7eLbf6
	 OjsE+JyRIue8JS3B1ZK/60b+qef/DHs07TLiwCiVYBUe62QjLGk/R6LuHRITPSHZAhpWt
	 WnOqITDgsCGNxsZ0C95LvTuISLbevpfSeVnvf12+wB0qovfO0G3G71k1Z2RqzeMYhuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458195;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=YIQzt8Sbh6S2EfoPSnKAzC6OX4qRneUspznEvpOLhF0=;
	b=Ync4LI6f2O9TiMLQJ+cjVOXj60yRd355RqRNfQZl3KkHGKSo4xZyuNGUMm6+A3rMfv0n
	 dU/ZMacsCOIwlU9NOySH8r+onfIz9P5TBPqjTj5D9a0eaRe5hp7a2ANLuQe1Omogv2Kir
	 L0IfWrys4P4G8iJsadaDmvaE3W6TTuTLfcLw3+btZSHJ/0PPcmUCIQcFKH7K7ycmRrbU5
	 +B79fVVcJm1B9TQpmLbRcuuwe31Z+6N50/KfcQdij5oSe8LE117j+Z/plIYf4VzAOitZ5
	 sxs8XDVKx/+tdIo++Zpx5odF5Q3B9zh6/Jp/511pFas7F+Tk+9RSaldhp8dcWIwxAfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=3XJhyFNX;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Z1gnU1Rb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ABE606A33D;
	Sat,  5 Dec 2026 08:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88ABE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=3XJhyFNX;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Z1gnU1Rb
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57dtMo1795486;
	Sat, 5 Dec 2026 08:09:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=YIQzt8Sbh6S2EfoPSnKAzC6OX4qRneUspznEvpOLhF0=; b=
	3XJhyFNXcknOYE3IM8o9OhgGpbPln6O0WSfW25U1aL0zjS/exbRD09XnmP/nm57g
	aiYYdjQ3PwmIsqrZYSfa4frYE7rfHrNX/CtpAEmBa2+X5JvISZk50N3h3fanrtyX
	cgLLTkLnm7C24hDXk78gnPh0gP3AJP28LZL/NDubWd/jzlCtX/clYJd/Omaqy2ak
	EKSyJyAxl8mqeUbNcJ31N+XcrsTWwP2uMMrTHyil1VqThayIfXyzBSsdrxjdji/s
	Azur1GcpE+3uMrxNnGJL4G64EnB5wXkioieZtcFjawKE0TRhSebkHPhxRdAbhJmb
	Pce+bZJdm9Zax6fRF/JwmQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0g4vf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:43 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55EDCO3736132;
	Sat, 5 Dec 2026 08:09:43 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013067.outbound.protection.outlook.com [40.93.196.67])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jc928x3q6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:42 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MCw9wpLqEkHqpvi7tUIx2DTTqt+c++GxE01yquZXW8b5OG+llsjpZi8+J6+j/xJRCANQCRbEdplLZU54O9vFI+cYbzd14D2VZonaCVEkKTN+54RFTPITkEmu8vvp8wroqY9a0HmaXBTsvRHVp5bWcMr99ESFkAIGwK39habsHjSZvEJ1piVqeq7rGXDrmxIio47DWumLEMRGZ6BvNIg10cfLNmoOO9g5rigrEhxRAd/T2x5euqP4MZ8jAy6KBVfzdsxx/Cp5uApvDdD8ehSCrE6il3S5+6aA1Fr0hW6knsOlysoWskTxTBmUjaOQ7JeCJLvZAqrNuOs8fHTdMECBUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YIQzt8Sbh6S2EfoPSnKAzC6OX4qRneUspznEvpOLhF0=;
 b=v84b0HUpiZK740fOVitD+63Wqfxu1FcWzywGDBWjH3NVj00CLR61zyTb1y4/gedR1x0y228j2JIc2BOHQ2f7RRo19SfD04U5G2chQLqPpc1TObdHtmbDYup9sLy3Qf7XpwuCJKaQtboqZnPFvam9L3l+OqPfv34F0da2s60LVfaVkSdwmLD8uWXTIMuXYDnX5qDTHFalTOXkNac54jnwrxjcpoVK2sdee2AwwHhQt3ziTk8Q4abmXTNdAOYei3xhUNX/LPYDqnjxpcAnCWVkIYe2SvvXgMTLICp8oxvw67KcZsASX0fF5WXazSHY4p+tBO4Cw9jNj3GMOCix09v/3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YIQzt8Sbh6S2EfoPSnKAzC6OX4qRneUspznEvpOLhF0=;
 b=Z1gnU1RbHhbyvf6Ab7fUOmkrfNpEGs8UsMQ0302OBr9FKQiaHo3LoMBgy86w1X4gXO0EVpZvoqucMRyFg4noZ+X9M8vgxpnAASLCWgHiEGnkNaQHVNLdrMP5RDWAafU8pt8jSQ8l4zXSRkw9HOaNkZwaQZPh6qp/skNpYI4KcbI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:40 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:40 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 7/9] ocfs2: copy all xattr names and values when converting a block
Date: Sat,  5 Dec 2026 13:38:57 +0530
Message-ID: <c6f22230dfe7c9a04781fba829b4462c5c6f2296.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:285::7) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 100b07a3-da8b-45d7-98c8-08df52a71c6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	tILtR+cMZiEf9opB9jAZDGLOw/V0ypYHgEI9ur2BWyxZA9o6cnUVF0rIwY8DHLzxFRSY29v1GOEgIcjQE2tJ+PVdK7KsNskzIiM0z4L3CirVSFnZhz7NnV15edTwlA+7cUj4SyLCAGnBFgVq2oqx4KaOvMZJQcyHsLr0tdpfAdo8JLAukeWnc/zFXJEbUgtfiXRJissIaHoyx08w9Ga5h+d2heoJfsZWtA3+Xoroh6cPRCPCb1pfSxZO1VxVLGI3jeYUQcmiTHY7nJLam2DQhQ6V2P4lqFt21zXjHTcw2xb+gyuXvTZ5GuM8OKHWtVpS1uhKAlBZdrO9zoSe9y3U8w/byYkBgOm0Af1vcyNmB9OH/l0pUp3zNs3UTaaRI525yWHvSUZbDHxE9v114sQ/C6X77B2BnyJC2DzTdJnNClMUrXdBGfUjQyJmpQw9DUNmS+k304YX+4uBBn4XhAzZIg/s6NpT7UYikxa0LZfLvk5//KLJcnzsCj8k42iZk6JoZqBRrC4TVISVwh+7dJ4LC+WSMCctyWDBfk8gLoLz4mpI3mV0+Amsd+bWYqEox4euC/E6A0ftyWo5HHKjnVdneS6v3g8hGqBUb0MZ7mHZ/4sgrt6IpuzpRR3Jl7XSBQQCuOdr+ZvCm8LFDg10orRKmwwvB3NMOvYzDRgh5NlGLlA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wB6WzcUF2mqrbZO2EcajZuc8Xkb6Vfr9pO5uIuq9sRn5Q8wJtUx3/DiqVtOQ?=
 =?us-ascii?Q?V+x/3E0F8vlU2w1o+0dZiLEswyst1uYZ+zHRFEm9AYQal4b5w56cf5jMOF3X?=
 =?us-ascii?Q?DAtHneJ3t7nTePS9tT9fKI4nXuKYVMYoiSkhpG32vQ2Df1Xxtwx7LYnOGyY4?=
 =?us-ascii?Q?dkLEH4uw3yx4bfZ4t66z6n/w9gEQbz2KYEU+A4FpUzmfpjTw7GsNto1Zwvqf?=
 =?us-ascii?Q?Hhrsnfte5wLCr1F0ru6LQZkvhFDvkdYnt1Ka1bvC0jM9R1/aaiItILRljux/?=
 =?us-ascii?Q?SV6SpcX0CHKdrHWl9DvIjUM1t7dmifZGea2uZWIeHXvnYlcrrxKPghmEWIY/?=
 =?us-ascii?Q?df+ukscsKw/451l6W4mr7g1GJ/AUQYHtFdGW04iuiUBFFEPsK2S11IWdjOg7?=
 =?us-ascii?Q?C3UafA+8/uO+Eq97WCUG27u1QoR57qGU5bZoNoc4/np+og1nic64Fl1mx7gl?=
 =?us-ascii?Q?ePfNJAoWEzji+pwOwAC0j7zhddsDGjvqgJowrwmkO+O1tlswIvfMb2657N37?=
 =?us-ascii?Q?oNfwEYR8napVibh05eZSmv+ceuRIKU+lWqz4D+OBfWM0KfwQeH/3SAMMoR8Q?=
 =?us-ascii?Q?Wg6C8Enulfl+bcWmAjBe+OhMFo+MhbTodn8tyH++iYRqR2GWAwRrygxxa8Ya?=
 =?us-ascii?Q?9fM0lhRTPgsV40VnghUZR4nm9qf7qUvuxQCJRx5SYtBMhfVkFLnXfGqVx3n5?=
 =?us-ascii?Q?Yp2PDOvIDetRdlJOEN4ph2acOzAe5VnV6xfojh/NxwjbBZB3ARWOotcauA+S?=
 =?us-ascii?Q?P+ec0AlNU42JGqRsSSCLFrxSMffZs5RrER/f0rsDrpqI/qajqoAf1brewgPQ?=
 =?us-ascii?Q?VVYClGkTAHAHZXjeEoBsV3mv771ICsXn5ORttH0L4QmeWMhU9iUOi4eM8Dxd?=
 =?us-ascii?Q?nnI1TYOC6jd/2j0O1AxhdKofaJXvPSYH10VvcGCSRyc+isplYmj5heycKUX4?=
 =?us-ascii?Q?TH9ZJTYkTOZV2UF0FcyT8Y1oxTLkZgZqwNayXI1YFWkUH08oSUMbOTTnL/nP?=
 =?us-ascii?Q?E38c8BCKFlLZutyYO65+AnLONYXHJRgziha7NeKWqNQNPCQf+41Oacy8xBLQ?=
 =?us-ascii?Q?WTEpUfC1SYA83gmYQo/lGe3Pyv41US3q6CJpTyks1z8z78X814uMeIxE8hRH?=
 =?us-ascii?Q?OsQMIWL2hV6WBO/X7RH9JwOj23zTtc+ZadA1wxLLd2y9Fl+LUSnfU4yMW2EX?=
 =?us-ascii?Q?wizRQG7i2z8U+7/EgQaBWb79ECanxeRHltqmW1aXuTAcBXUhIA7KiITrpHRe?=
 =?us-ascii?Q?QacxjDr7Kf2zOPbnVLyrX4Ni6iOWmtKljhGm5yWUMl4YwtqDA7t8UiChIkmm?=
 =?us-ascii?Q?SCZMXDzjhoc8kNXDUYId/0463dgZxVJE9neH0qsXxCCvjuEFcQ9i3bwO9zwr?=
 =?us-ascii?Q?cbuOhWPA7JCKJgWdskIKSbHN6/EKTZpwsbuXlemlHcO5C+gelMcXanPl5Oue?=
 =?us-ascii?Q?YPgFMjD5yWGVSKkNCFo0m2xirm3muIRvfolL9LanMjL5v3nS4TNdF/diuiEc?=
 =?us-ascii?Q?d5u+HKxomDSsaByL0m+rUONcWVMu11KJd0jsmBHMKhzUvZlEbofZeGWBkbO1?=
 =?us-ascii?Q?dVtuN24K/kJjoFi68b/NS7n5yzE5BQZH8OlX6x0kflNvbjrW2kwt7vDW7cgi?=
 =?us-ascii?Q?GoIdoZrtr97YqGqi5vw8tcNf7CDF5pZrby6B+7vQibqJWq5atKi8k1JEPZAd?=
 =?us-ascii?Q?pJE/oNhepNAZ47rF843nyVfe0W32nIKDrSDVY0F7Kx3P4OSfu3UF+g7QQJAL?=
 =?us-ascii?Q?gDyVxgzWrtiblTVRfT5XVGT908PNPatCFJ0JonRb7wtJkN0qhJnYGb9pYPlg?=
X-MS-Exchange-AntiSpam-MessageData-1: E+ig0jADd7BkT9vtD9jTxc2SWt2v2l2FDOI=
X-Exchange-RoutingPolicyChecked:
	NiOCFRXkDgA/fuuR/hub4w5pLv5j82wu7wk3MiVtJZT7OsqNA6xDo5hzrQ9tkNk8H/oL1dajPJnQ/5PSD/zQm8byUQV0ov1Yl2la1Sgfps0EH21sSJJTbLdNgxshyzoBUMWGHGPyobViEr/cO7/c2imCqGHzJ3WgKlGlm81PuedAOUtO6+EhXc3AHt9yHAo+w02Tbhhs3jSI6jHnwjfsmQDyF9sSRRvGcrKuNHIhMKwIu7BEQML9uXHUFXfYWW0e9U6D/Hd2e/74Yep+KJ2SvN0GHnti9rnXrCH5gM1ETAhybjem7F5E4a+N32VhUEJowkZJh2jCzP/G+Mv938iCWg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	PyhQrUGSWgbGdGU8ZweVr10m7IvAZMw+XZT+HikfvFngOXp0Akmn7DwhIkZ6cvGxRTo0Dt3XW3vdTuLrO5D1izCyco2ttNSdsZ+/NAEGlg3N7o4NOexWamv/KWwelM2PRrj91L4hOQ7YBSXogJOKT9LmZVqFNRH0ku3e/Qi4KOOSfsLTtn6O9Gn2R5wulPYWMa3TJKOUlgdZETCuvOlMH4sB9U4zpJRYE02LNSaeXLpY62X3aO2kX8rIErjbzyESLQHetZoipgWjsIOWNidY6Jxr8SzrAtTYimzZFm0uYFHg2J/E2ha6tvc0XyPb+vTR6TxRzdm1QJcQ6b50nSBPqhLRHj4lWy9NNnf9Mu64/YJziEQDWtW0PM8eaD4tSoPwHWOq6FcJmrxb3cUXD1fgVDdhdvfaPL3Dh+6MwKvv/HwrGcMGPAMmtydX/Eanmg7WkqcPGfIhD8AUcSOJKnturIWA/25y/0RnyiHDj6l8LTQnQDlXa4iav0i7Uv9bG2fFVKp1fV/T8CxNW6yWanfpY+AtA+66/gChsOaPoXB2wZrO9YhtBvdM3y4kT7Ubs7LHHvzbp8rX1BQJy/62RlFO+QY5WEphanvwCYMmXagFXXk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 100b07a3-da8b-45d7-98c8-08df52a71c6c
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:40.2737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aX8dwAZInd9hYtsUAN1qV3qMVCi2pVqdKm2QLo5TjBX6emAGYr1eB3FsPAvi6JCVO/6hMiTsz9E4GhyevZK6q5oBkku8PhqCDY08NKXabes=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 phishscore=0 mlxlogscore=999 malwarescore=0
 suspectscore=0 mlxscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX1zExDgvz0rzO
 q3MEAwVEHIS4pNgFLS6kLiBtMSzZhVkn96CrRP7o4W3v5DBFFzwlnQcg5Tg4SCMH7Kq41IJQMMg
 UtVmuUTpuXBnyCzq4I3SOhnEY3voyrUkuyCQaT+xXc/R3ZVIf1L+
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b13c6c8 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=KAyOUqT1Vkeu5F-3sKEA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-GUID: TbtQGaFvatlxPPvSyUN8jTQkBJGbB4g-
X-Proofpoint-ORIG-GUID: TbtQGaFvatlxPPvSyUN8jTQkBJGbB4g-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX0tdd9kV0NlRZ
 sVcgI1eCPIWmpWAs560C/eIyzpRDsH4JJRP56DlWpSoLhmbew38xTg12enFRIllYdni3bNydXYm
 2Y/o2EkMaxJQx/5WqBHQVQQ99X7Rqox2MAcJxizEaF+LTHyBEm6xUayL7tF+p5Pv25nIwcZEFRt
 ZYSLZQSPX1uNpKrB6753LuNVWjJ/fEaU0bwmqdQKX7HA2+3iC2/KaqlP/U32fHFuRx/Qyo3LLYT
 LQZTy9o5ZmcKsuD2uBg+JK0nIVrAd6DrmhrWo1qW4Hcypufb4j0cTYgVozIQh+y/N+ZG+q18UnL
 LyAePrFPeBlzLT0sklQoS6bwrhiid2EnE7U4Lua6cTObz8VInHsvd22/jJupKjmkkCEZIecyu7m
 9bbvOOvTlW1cgukYAe9J+gGqW5y6GqydAiV+BTWMmzYZ9mhBji/jm4exO8nPwBubmKJhsQPhnXY
 +cb5sUOFWQlqeaevb7A==

ocfs2_cp_xattr_block_to_bucket() starts copying names and values at
the offset in the last entry. Resizing an earlier xattr can move its
name and value to a lower offset without changing its position in the
entry array. If the block then fills up, conversion skips those bytes
and the resized attribute can no longer be found.

Find the lowest name offset across all entries, as the block allocator
already does, and copy from there to the end of the block.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 75036d0fd9b6..2ea5a3c036bf 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1983,11 +1983,10 @@ static int ocfs2_xa_block_can_reuse(struct ocfs2_xa_loc *loc,
 		namevalue_size_xi(xi);
 }
 
-static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+static int ocfs2_xattr_min_offset(struct ocfs2_xattr_header *xh, int free_start)
 {
-	struct ocfs2_xattr_header *xh = loc->xl_header;
 	int i, count = le16_to_cpu(xh->xh_count);
-	int offset, free_start = loc->xl_size;
+	int offset;
 
 	for (i = 0; i < count; i++) {
 		offset = le16_to_cpu(xh->xh_entries[i].xe_name_offset);
@@ -1998,6 +1997,11 @@ static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
 	return free_start;
 }
 
+static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+{
+	return ocfs2_xattr_min_offset(loc->xl_header, loc->xl_size);
+}
+
 static int ocfs2_xa_block_check_space(struct ocfs2_xa_loc *loc,
 				      struct ocfs2_xattr_info *xi)
 {
@@ -4710,7 +4714,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
 	u16 offset, size, off_change;
-	struct ocfs2_xattr_entry *xe;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4727,11 +4730,8 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 		memset(bucket_block(bucket, i), 0, blocksize);
 
 	/*
-	 * An empty block has no names or values to carry over, and the
-	 * xh_entries[count - 1] below would be xh_entries[-1].  Leave the
-	 * bucket empty, but carry over the hash ocfs2_xa_remove_entry() left
-	 * in the block's xh_entries[0] so that the bucket still holds the key
-	 * it is looked up by.
+	 * An empty bucket still needs the hash ocfs2_xa_remove_entry()
+	 * left in the block's first entry.
 	 */
 	if (!count) {
 		xh->xh_num_buckets = cpu_to_le16(1);
@@ -4742,13 +4742,12 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	}
 
 	/*
-	 * Since the xe_name_offset is based on ocfs2_xattr_header,
-	 * there is a offset change corresponding to the change of
-	 * ocfs2_xattr_header's position.
+	 * Resizing an xattr can move its name/value pair below the last
+	 * entry's pair. Copy from the lowest name offset in the block.
 	 */
 	off_change = offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	xe = &xb_xh->xh_entries[count - 1];
-	offset = le16_to_cpu(xe->xe_name_offset) + off_change;
+	offset = ocfs2_xattr_min_offset(xb_xh, blocksize - off_change);
+	offset += off_change;
 	size = blocksize - offset;
 
 	/* copy all the names and values. */
-- 
2.53.0

