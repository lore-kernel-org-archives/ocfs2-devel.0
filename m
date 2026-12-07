Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630532;
	b=AjFrGQh1ZTGbSVd2+WuOHCiz/b81ZGhOMsTEXRHTEHHSLZV+oDaa6kRsdVwV3OkRGILk
	 JbN66TsjTbOqqOTSBdegsXVz2f2Tw9kkoEnDM8wEm2SCEUaBHFaBEYcMR3bIShAwoKguF
	 EVEvi8NSp3crPUWFdB1Az0aHlFv6sgdj2jMzWaFccg8Czk+yWoQ30PnDUetS9SAfaxxXb
	 erS4ed2+B5WacUG7P9tjM4ytVxM5JUFfhM3N5y5seyYdx7qAboiLwxV/5wWKy36/ti+53
	 8Cu0aWg7lZ8iRxxte/ZezgqLJMjfZwQgutFse9dXqNoEeBnkcYsyu/CdriDT8Ma08pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630532;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=;
	b=taON+MuKhkoAFZeQvaPzvc7npWdj9LmkWbn1ei5b0APtkSLDH7imrhgzHzXRlzJxa+oz
	 AnIQlzBnZ+M1Wyg+cUKiZjD4Mw5k88UvBh7yqC+TRIPMS2Sjw1xX4zfKSh8BOFTQeS7E0
	 1wpyoHG9YqjxcAi7DIOND6b2vFrJQJahNV8OvfFZ4stQaYsDcpz8Ac25Aue0llijKmEtT
	 QaxqqRHH0HS7qckEgK0cEp8mYEvNVROaq5Eucfz0v1LxtH1zJ8H1HxVf1ppwziBfh/aBs
	 UVh4xMb/TDT20WMU2lPMzLPyE2hRksy+v1fcjhoLUWOf57H0zlR2roi/+Yqoek/ACjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="4CGhs/vW";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=s2GQfDCF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60826606A31D;
	Mon,  7 Dec 2026 08:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60826606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=4CGhs/vW;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=s2GQfDCF
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70Z2MJ480869;
	Mon, 7 Dec 2026 08:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=; b=
	4CGhs/vWspm79FBBTPr444kzQSk4ie5Uc2QP6nwLUmtMl0cuwhIAKpAQ9+u/KgBL
	pkcDP2Sh/VXm957OfBMiEFnZKUpxC/v25lZk30ybIjVe2eCVlXVJShudHN+aUfyh
	yCKviAmyZsO4YB2MehbAquaKNgYjytYONPu6Hw3HsTLDfqdAyHq3ic5WTkVWPOna
	7zh1v/5iORCAL3yKHxBbaLHNic1knIkwb0HI3NERGP+Jqlb4dPNbf/z3U8U7HMRf
	fK9FnRYQZuK+q5j3AQmoFq9nmK01gfvfkqdskPa3C6+bwvmzBEZW+5TSa23P3aA8
	RRq3rOgdm4/oVZ/OE4AP6Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a9c3y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:02 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77ugC53714658;
	Mon, 7 Dec 2026 08:02:01 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012030.outbound.protection.outlook.com [40.93.195.30])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdqc9hs4w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:01 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CA3I4CasRjE7saBBXGeMiPI3pGBIhLbDkLfPC4LVktsKln7U9S0TFuGH2Svqv30bs5BP/F9KSkUvqLSyOM/iOWG0Tvm5rnEq6NQA9ITFOee5sIH9k76O7u4/GbXyh3dBS9sWgoWuxCrh/U+olLWQv/9QSnz0nNNN+b3X8sO2wFGfg+4yb0yMDP69CFq64Qxo+fUZVll6N73fgS1dDeoaCg2FD7EXLnufYg+beW4j1/8U8l0pSNIDTEyyU4bHpxFg0CdjydE/kEqFT5DiiEBXq6NQkkhcphwrkC0vbYo0Nn2JPwXXbUyUvSElQ/Xo3tzUxVgT9LJ6R8iNdqmlxzjukg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=;
 b=zAZGbx9poOzlc6UceQw1jYTMQLQGJLH4ZV+f3T6Le97k+cvhj/cvQGah/ec6rCbBapboBFUwzaQXuMZ0Moh8vR7Vo8ZOvKZZUVm42df8otHtvG6BEiJqeukEkGqVEBTYBY6tvYUi1vHeDTWpVtwg5GCW36LfGrwHrjPn3AxcjYmgKBIf4xHR3HIYG/igYp7McHMB2uBu3snXR83TwA7dDKUcTuTUALPTwchFeKE6Oguqyd6YKa8K9xB1gremUQ6dZa8CWzCCqKFL6zMRGHlKYEX2ARhL9ZfJ9DqosdLQHr0JdCQNgvO3YKn8rDum6QIqMPWYEsYVmX9R3agA49MiQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kWpBbGFHUASJ8pNpa8haEH3R4S4guQo4T8aE8rBXRsM=;
 b=s2GQfDCFmtR7gZIdzB9hINX2Osp4fgJQBAJrxCDdgyZvrQ0Pu57cH8tLVcjAAHeRlr1YWRQqjp84l0sl8YRmnKALP1Aa+0kD62EhMmd5DPQkrItlq8T6vOR5rcHRITApQQvhWzjQM6M2ACS1/v3zQjt8Q1RRYhFHJriCXjVIQXQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:01:47 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:01:47 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 03/12] ocfs2: reject xattr bucket entries that overlap the header
Date: Mon,  7 Dec 2026 13:31:14 +0530
Message-ID: <9622f0dfeb3e0fe9ba2bbeeaeb2e513c64964f61.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0085.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::21) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6a12d786-cba9-48e3-464b-08df5438576b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	JtAcDoc21miygHm7PjfpZNiwYNDaqdzWECbzWgIcxMnwBfWrBVNxphRAXQs0ck/twYeqAVIXEHRiMeRgOYPP6IK76iUDwle04thN+YL/hQb9utPMqyoG9iY0tZbS0xfXpUo06F43i5T7sNs4ahv1lGHIYJKNcxeCVSwod9/ExABtdQzMua0ItlKPeZ+PSuAEn3+DQETZfuQUob96rX/l/lq0XNyRBXgJgts36VGdPG+6sGtpjwN1rU2md6jSK/LKrKUa01O1L+i93kQ08Saq2VCFNTYUJQzTPFDUG1YqrDpjIyvzqYuutsG08uIuPbnaEU94D7VSIuYoKtv2vVvPYdz2IFbx0DNlePRZVxGVbCsLaWA7hLGZxY2v6T4J+ZlJegDZRI9tbOVUmkN563Kfl3m22OtEHyFGaQFGw9UXb1XPQUrpY8+KP6JLiYOkr47+E7PG7jiYjT9439IUxC66LD0WiKe+cXCLea4d2pe0XP3HqJenHE0dHnEvNiNL7IJFVnUp/vkoqIEl6uvT+5Z92MwIztr4mYqAvoZ7xwAQqcI4irw0fBgfi6PD9xqKw8JMYso/pRc8hCC5NYp4vkEEkvwqFZAXx9FP4TG8BtzPK6w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3MmCf4ugclTjZ3tSgldhpkYxVh3YMkA9KvIhWGWUz2C8+KUdZpFGQOU29zmB?=
 =?us-ascii?Q?0EQuirvu0MFT58j7bJb0MEGn102ov2wbX2M5lc2wcwmofClE//ivxGb4wsnT?=
 =?us-ascii?Q?KIfnYgEbL8bmsChlHqGt+bEj2/l+DfV40/VsxY+bt+REYQPC/dctcS3DSc8R?=
 =?us-ascii?Q?olPLkQNb8A08/1OxboTl8IDWp29UBi5zkhier0nqXiUONWWWdyn40x/pIxjC?=
 =?us-ascii?Q?mmvp88Mn+dwGso4W0x16Rhsb/PkhmZ2lkG11EdQ+6GfQFdKyRa4kZTg7Us4d?=
 =?us-ascii?Q?KEagdcJQdYoHE9bQAhoQNWVzr5YOjjHgrtIMSBa/Z7esrQilai2W0vvsNERE?=
 =?us-ascii?Q?rDn0KmaSViHRllDJNfS3/kLegWgRE4Ib7L+jY/wYpLiU7UgrwJOlcF4pDBRJ?=
 =?us-ascii?Q?Q0hxlv2ox90HBj57JVgDBAqMY3Nb9h11fKbNwbG5iZ9pQaf5F/NMCRg0YcC0?=
 =?us-ascii?Q?FK6tpTK29PyL4IplJgGwO+ueJkV1ld4F/Ir9HPxufkTXBZrQ57M1MsHO1IST?=
 =?us-ascii?Q?sYLjN3E/LeDlDQca/BZXY6g6t45b3umSm0uObrzR223iPSZEgZsZX3/nEOys?=
 =?us-ascii?Q?QtIr4zo90ikvGENgnaIweYIwjR20vC7DBzK75EU3OuHGiXHNR6ov71seeJ2M?=
 =?us-ascii?Q?ddXxU9vmNxZJVXo0fvGldHVXT8TR0mlHPPKdei4p5gS1IlC0S1hI4cpGiCHF?=
 =?us-ascii?Q?iIyvZbGMMkRI8gDZOwysSptSKg2tXB1d+nQwU/65EE6IxyqZXSSlfCfZPYyg?=
 =?us-ascii?Q?6SWoj6G3+iy/lQuav44CORbGXsGqZFAG/ah7H/V+gC+wcxIIkUQVxaMMY9Uw?=
 =?us-ascii?Q?tdPgkR5yKAOThk+2j5Iez1ctxOgTvmGK/osOAgxVvE4kOLH7nzlJzKAhNl8g?=
 =?us-ascii?Q?dCmSfAWXB9R8UQRJJrrSaS1Yzl9LzXPYR8V+ePH37V10+sjLlcRiEN3ZLHnq?=
 =?us-ascii?Q?4Pu76Ec9TmoyaPqdfpx9mlL6S9rFpTNpieo7EdQYl2OlZzLDb2RTfeVDsxxy?=
 =?us-ascii?Q?GE0XKj6Jv6ZKWT2Qzb6IUQB0txSqBHR6gK7fBr6fn1Ib+4GNp4HNuQE/ibwN?=
 =?us-ascii?Q?wEQRTtDG72TEOotMvHqm6kCnvYpu9B0nBvlA+dVvNsu2H79l6lQKW5gXopZc?=
 =?us-ascii?Q?tcc9Vf86zay5sfDdVubKGJ7I+utpEDkHAxiZbwsyGRQTSbuzB64PhsLIxrG8?=
 =?us-ascii?Q?MWeCrrVP9DA23Wl1i818kQur7UDZ710p39CSngKZXrIQaN4hLEUVoctOrZ3G?=
 =?us-ascii?Q?6SARGkopYEzcyXifGFsEGIOCgLzJ4VbvzFpWk7gBLi9wgRc60LxNJODoaUlv?=
 =?us-ascii?Q?WSWve3ImIEsvnZM2Mncf4JVKI1Pau3tdFgFp5xrNbC1mQ+UOfjpFNNprz2mS?=
 =?us-ascii?Q?qGPLYmNbhm/83ckZh4aFwpHLuci3it9Vkg9hKmPzF+qa1xohT4Rtvg2ZxktS?=
 =?us-ascii?Q?2d80VyAEXmnD9LRZZ1Yerum8DLyN594OBImDLyoxADRuSL+nHoBnJos4egpL?=
 =?us-ascii?Q?8D1sEVmGS0s1A+Vl3dFWA98Zm+Tcrc4KQzWuBuHSV7AdqFXATEkqRDA/r7pq?=
 =?us-ascii?Q?JlAu/ZRBqFGDNehUHYDwFmduPtc7II3ERF+PCjmBCFOGyMgrjaaK1EjN6CGp?=
 =?us-ascii?Q?h0yQVrqDPf6rSrHDnKOo/af6Nwn694L5x1g3gTrX0xyWXR2M7V/+NNEVXXNp?=
 =?us-ascii?Q?IFNROViC/wYIG79ixVfj1XiBZWG23357KJyXhPJaPHEvWO5gakqPkFWdV7nX?=
 =?us-ascii?Q?upt/Nhno5OOjDiaq0jBwwX5cuKv8ZljiUeW3KB25IXF/GowtRuW/0nVTI6gC?=
X-MS-Exchange-AntiSpam-MessageData-1: /8qduwb3xVeGGkYiY/9EjmQmJzOUKMy8BZU=
X-Exchange-RoutingPolicyChecked:
	f/63DHzTPvI2tuChflCb5Fw0n5EJTrivUzClPpaql8K/GHZSTVIAeq72D1+P2dpqQbXi92aUAB22U/QQX/Dx1/gEgv6iSGfffRxRa7SBqwXvD0big08lN0iZLw4GmkAwLi/prYn6Dwqzr6Go/SD7dlKcdTcYV2eDbiSgpA5ynEVmHEG+pGmF+hVFPRERI3z7WyaJ8S2b/QNqyAi3J4cwAcF95WCXJTm4hNLCVUqNABt6Jn3Bmr5eHFX1XeGfb/XbdwAkwOJiIJGD3o33Ecj913sNODHx1mm4uqRx3v1CMr2Pnnd9TKRIVr28vVlrO1ku/0WK/7ZiySJJJL/S2I4HEQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	W8E8dgeamfFpohON4VKa8SOL4u2qcUubH67FS0y/Vx6raU4xhy71730hg0SuGozIaddJm1wTVSPLKZfcs0bh7tSPgxNk8Iz77O3EgrcOM9+zdt/duvCxJAOCw4hqiSUnavErsOGtf6QqTx8Ctm8l1n/MNj76I9yqFL1wqGxJojNUxMhKf21Ey33j3UANvJXcTT67dNg0rUp8jjLhnac8LQAO8TJL3jNgpjm5rtGBdAVcVHcOOgOGCrmI3IPDuVd5Hwroa56B6u4+yLpyCpDUJSIswekR2VlA8rLcppBAQtLlu8FEMY0RbRp40MOD6WRLSMMtZdj0kOeYwNQtj2MpmfR0OtPb47lfXDAp78nsP5mVZpwWCB+xcC7Qt9411kpJSSn+8rIpANF1zWFVgQYqsJZP0igk03Hsx++42sa96/vhCzjjQxKBR3v1ZNeN2zFXtnxJj3wmyOUSPX95FLgN9N20/qnbuBW9xK7PRFkoO6oydoJrXzbOX7hbaDRlML3+C5UWvPxBtuLDBXzW3xkKx+npntS0Gjm+8f3mnYDmMleBnSDk+ru57ugTzhfPw5luLtK4OjGivZmaDKrFfRUhrob5dBTdcCDCDoDBB7ydams=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a12d786-cba9-48e3-464b-08df5438576b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:01:47.3075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6TwY+zwWTNTFIoXCgy2x3xyubFfc3ilmbrHi0hFqWQD2Sz5HE1dMDgySPbU4+EOMkGmVDgNk6QMIBL6jFRDMRKrprTJEjrmgAhPzFh+usAE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-GUID: VsdHWBJncs_ZItZFThuJzb23_W8CIDqc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX0iwS6OJLiCD6
 OjAFS0Emi0FnQQyJhq/LDfAhb3h0UV6913g/HKMqTKSf3YCEt4EnV0CnV238ZBC9diN9YcwX737
 CNtQfDk0u4Wh2XMlHVXKLzNp1t249CzS+pTvFLPSPQSJImnBVOLw2tOxED6F7EM8qpcnQG7AeDl
 BbVrmd0dDRO7SpHEnQ6drIQ6WpjUGzvzyBecIa0wru8oVfrtcn+f0myJuxwFDBLGhGVhFA+THD6
 WIRwJtw50Gws3NZv4C/5kbwhVnNJPPazYjRpplaBRwSo1gggUt1Qh18IMLAtidUL3EohIg/F1Ms
 MS92NZ74306BHAZlp1DGjnSn/ZiHR2IBgqxkapsK/xbuz8tng64OVtPlCzByD2zV1Ru6R61hEL0
 GFVmN3xxXqc1CMTPEa5OVw09Au4+c/WPk6Nv+k6jA1Thr4XJt7UK0WCwYluAB9oZ7pX9xfZzr+d
 7lPHA4+CadupX+mdYbw==
X-Proofpoint-ORIG-GUID: VsdHWBJncs_ZItZFThuJzb23_W8CIDqc
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b1667fa cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=w7RSh8BcLZZv001Tw8EA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX6r7fYh9gyWyE
 6vVf+1+AuHpe9IuljbGzTvq9Vbn5ycT0e506Y0FLX7rLCOZYmOzMffxn3c8w155xC6GGtgImwk0
 YLgzgQw6rdnB7egp5R5YN0As94a3WRxxu4GDuV6Ah3muP/6jmkCY

A bucket stores the xattr header and entry array before the names and
values. The bounds check allows a name to start inside the header. If
the name is empty, its value starts at that same offset and can overlap
xh_check, the field that stores the bucket's CRC and ECC.

OCFS2 computes those check values over the whole bucket with xh_check
cleared so the checksum does not include itself. To verify a read,
ocfs2_block_check_validate_bhs() saves the stored CRC and ECC, clears
xh_check in the cached buffer, recomputes the CRC, then restores the
saved fields. The caller holds osb_xattr_lock during verification and
releases it before validating the xattr entries.

Two readers can hold the inode and xattr locks in shared mode. While
one verifies the checksum, the other can read an external value root
that overlaps xh_check and see a zero cluster count in place of the
stored CRC.

Require each name to start after the entry array before computing a
pointer to its value. Use the bucket-relative offset because the entry
array can span multiple blocks.

Fixes: 2cf82b46d5e4 ("ocfs2: validate external xattr entries when reading metadata")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2d32cba2a36f..d9ce7a79a92f 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1280,7 +1280,8 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		if (ret)
 			return ret;
 
-		if (name_offset >= region_size || block_off >= bucket->bu_blocks)
+		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
+		    name_offset >= region_size || block_off >= bucket->bu_blocks)
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d name is out of bounds\n",
 					   (unsigned long long)blkno, i);
-- 
2.53.0

