Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630533;
	b=b2d8hKmk/+l9UNVWUTa344iKjSa5ltacQi6Ezd/tO9rzIf1CJ39pU3+CeBEuEjBse7wR
	 ak9CjOwCe9qKuRswYCYCKv6pp6srDdrIfHxaNr1XtippYySxEKdbBOz5u4MqFY/ckyZob
	 oysCDm+YRbfohhQodGsHzWp6sREj2Jqc7nf7e9hdJpqQxHZTRCbQruW5Nyi0ujEmXZeAj
	 UOsjBiwvrHOVZ1JTeC2qnFMLQ4OWcR8b6VFzpBz3O01vzSFrI8mZfNI5SYqqVEH5f3PZK
	 p48nVCW+vcAkjC45+36VmVK9cnM3MkAXuovDfPBF7aC3CAB5WH0MdUOoed/gE706MJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630533;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=oFC5Qp1NK10XsxbaNdY1hzrAkM5zDpTi+w1dzf66uDU=;
	b=uDfcjYCfpmPxJ7v46qFEoqIJBhOfgxDwJWhcqIWCkGJGgi9bu6TB7optrwvINLrqRy3T
	 iGjIP5TltIQMZL7W1rXptZTmAtpilvfAOHZg+8VoaUDRrySUDHPQinIWBR682bYPZkrbt
	 Bldkx8Q8r1dus1jxWqrMmh8QOxP4f2jvfhL2En18uCzgQiCjfJYSnHFPah6ZRjT6d5R0V
	 l1o3LB6EE7rzhmVI+Yt8ey3Jm++iP9JlXOs8AjLWdMlgcYlqhAEQsYqyd6sWGsD2i2swl
	 aPJyTMvoMoejVXdmKqWL/WX57qS0xpEYJ+ScYjlMDVKbYED9MWQpmThPSr3li4FYIFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=EgECLqhA;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rluUEiU2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E74606A31D;
	Mon,  7 Dec 2026 08:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=EgECLqhA;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rluUEiU2
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70VO1V1433482;
	Mon, 7 Dec 2026 08:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=oFC5Qp1NK10XsxbaNdY1hzrAkM5zDpTi+w1dzf66uDU=; b=
	EgECLqhAy1jSIInpURW+XrJmLhMRwPcS097eNNqvfou4osbEwjFjN68oouJo3EX/
	txrGU+rc+/yIjAXlD7XdZsF3Q4c/Mu7sboXuoK8Cu6wIMJjSs1sWHRcPbxSHaerI
	vytXBEtRZKv6bqISUM1UKEEs1+u93RG/Fq+xkRsTlqWSPn6pEhWnQKECTgaKR43o
	RWaOwm0AEaoIC44BP+wT6wy+b1EtYZXovjKPJDMHBN8q+Y2QX1PaIVgAwTvLIElj
	CAYQosjKnn8xoS/X+1f8OiRVNGumX/+4R/9SC7v357N2Q0iyf/MU+rtFw/XqXFlw
	2fsz7hl97GxjTaaaF+gZjA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jca7qsb1j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:03 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77ugCA3714658;
	Mon, 7 Dec 2026 08:02:02 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012030.outbound.protection.outlook.com [40.93.195.30])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdqc9hs4w-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qq0XHyhujzCrIgvQ5Cz+R2486g3PlUo13hhJEC5TOsYS0yyWwvCrjSj2M+EVPQ6gNyZiyM7FQ50oXY2dd5op8nE6o21hQHpqPUZlMBbtNKPJ1rhG0YnBdHNLDAvL6klWjpDHjkwB8mHCyAkZ+C99bUmKWEJtrwU01N2RwiFoZ4H5e5utYyLvUavkLEMUQynI39+z6DK0ypt7kqhOAh+lS8W97+3WEChGWG3oB0hYq/ldOjraiAUbiHh91KWP961eQKUyurkUUjwNN18G06w4tQPffNVEk8ZWxbToX9BZWpBg02QdJhmpuiXPV8Sledx5xCjyNLwrlABrwR67u+fKag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oFC5Qp1NK10XsxbaNdY1hzrAkM5zDpTi+w1dzf66uDU=;
 b=nEPscmv8ByO62zzHqh4+znC+TjjdBMHAFU/EGHsZX6PX2rVqNSt1zH+41nmFhkPEJaafQgqHybRSpMPt4PrFyBylrbL2vj3nccGTdE0JpAfZy1KR4O1u8P2zVvD7MkotXE6oSsOzvOHFLiZXTWFSlir0fvtF8QQ3uFmYmbtJk14UoXkmFPIflqD1CENODovllPH2RGGFkH5EKDAhvjQYYyQPuzd4TEtjawXfkkhCR7tVGvCIu6WE0qMo+2EcJfp17i3BRNDkbL0d4NNQkK7CTH+zylA3riS0L6wxCg0wHF9tnBQWXyinguySGBdzIIc1GlqTEoAAU5E0SuO2Pkwhvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oFC5Qp1NK10XsxbaNdY1hzrAkM5zDpTi+w1dzf66uDU=;
 b=rluUEiU2jND048jI216K5tQ5sfxEUzKbR5Q3zTpEKhBj1L4OPI01UX8pcSDmlMujmhsB7r9Ay4/QOXBb6zDlLoZN4WP45lMePLI5iP2ax2sxjtsKUF6+8iCS5lheyh0fjZHfMSJUN2FqMPFcKSQY24/aLDwpcR+IgvU5qRRvP3A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:01:57 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:01:57 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 05/12] ocfs2: check the space used by xattr values and value roots
Date: Mon,  7 Dec 2026 13:31:16 +0530
Message-ID: <6381679039298b5086aa170646336603213e9f25.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0001.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26a::8) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ac3553ef-cef5-4c62-04fc-08df54385d56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	jAk7qrl93YghDfP7r+ipv2dXAW3wXk29gkOlRA33TfVNKNdP8mM7HK/B3mtH/75B6gDKbgwc4iEJ8E5s7Ss640trX83M40GVo+FV+w9095pK7wVnjS/iq7Gd7bohtGeVzsocMJ5hcEkI+IoUNVDvhnSskdm9n64SW0ps97p94LR0+TRimfU812gL1mBSBOTe/HMVzH0P9/ki2kTWjIAOAn/QDB7cc/mVVFC0CgvP10oYfHAf92unvn3B6a1bZqUPpDhpdozOydWoIquhlhaFBtHJvxHylA6GOxIs54xC4JSOKFNwiOudKQ5I22ZVGgL/YJ8mzL7GTX1Smy199zPnUHpzogwgOyEbNDlQlMmQ5M9K1FoRpEbwsZgs9Uzo4WKnB0cfRr7XP1J0XQbsPKi7WpIPaI3wmoKxLa8vGuXGZC8PC9v4YBwleneslCL5RA0R9aw5WALOpbyZ2zXAP15pGDRsPA6V62R4X7narecRvrJbKXwhuS05Fgpb2QOULi9IFe3+5jWUVFe3NQro9lhlU9OjBN+V5wvCsl2nP/OWZHh08pGyN7CZmUl1z6kxtQkt1MaIcyIDqIBCWlrh+uvg6tM+wLNtoZ6egLFukYmjtsMEPZl7FX+jy08Im/VbugbdfpPECvrrfYYVw1TJZcBJjZ78RlWmKauMH3OOFsZUW0Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gppmR/05xQ5wvzsWTz5o1LCjzX/mQI7mSUA7OrY4X/sSso1MtMS6JuMCYzY0?=
 =?us-ascii?Q?zJWzrBfOzusFdPeUg2mDB/mdLqkBgAdc0ZUcQGYwzTXOPGPvlAao7136BArx?=
 =?us-ascii?Q?n7SMJ/ajX24+nm4gaw8Bei+tD4BbsJWqq80u0Aga4Xp6Cuo6u0Sy0Avgc6DP?=
 =?us-ascii?Q?vPre7W9sxi4cFLd0DWTsUlb2+RCFojbH0L4c6vkk7Fs6vsdgd0+sNcE9c9GA?=
 =?us-ascii?Q?i5r7POV0+/9aTBurVXzEffTHcH9lGaaX3VHiu1Y6FFddZgQuFwhC/bgvxPP2?=
 =?us-ascii?Q?0duBkITXOQrFBx04FIw8TqGdnh3Hee/Hf3GwZhNOc/eovu8x7iX5WrYYHBM5?=
 =?us-ascii?Q?Vm18/jiKfpFoVJV30OMICqspjP3mTca0lmHCKW2ZSZhi/zb3SAFPyoIOnudt?=
 =?us-ascii?Q?NFWxuw1YPT1SYZVdxaTXcI4BCScT99L0lGHjg3nkioAnQ7SdEJSYUOV+L0fk?=
 =?us-ascii?Q?sH27XKP0S+IfLhvlyeufxC1Xi9FGyZ40H/C/CgzsZR52dDbfXHv+yetxCQaR?=
 =?us-ascii?Q?+PqB8KgKPVJySnidYLf3l03U788l8waIWQb6w8tmnw/1j78Z8uNK6JT5Yxqx?=
 =?us-ascii?Q?XrBg2GDs8IWPbLZonrB2l93LxDIK6ApnRucXhNc8H/xBTfAbMmdnaY18lF/v?=
 =?us-ascii?Q?SZvB9FbmHUjga2RQqfazEaW/3qTChgk+l3GbqsgFjTgmE5cGs21+8rlvewPe?=
 =?us-ascii?Q?bxpKBGmg+ODSN9eZY21NrCAQ9pX9GAtYePuuW+/SzXnADlFZPMXn2RrGocWm?=
 =?us-ascii?Q?XST1h6g6zpphS4dHE9pEEUx+sqkojlK2SCj9412N9klG2+N5urqygw2WUHTE?=
 =?us-ascii?Q?gcLc6Jh2+NOpvSPOzY690N3KLOKibnFxAkoe+mVtBMZBFoI9VGQs+5A0MDWR?=
 =?us-ascii?Q?bGKN5QKUddXO9t/SPMbmmURpDc9lTVXb8mECd6lmy9YhEbqAB6oEGwhG2hG0?=
 =?us-ascii?Q?ClalrmcyzL8eTSBwNQOxrwg2AzDND8REv0VV8XzC9pC8kCLbVyMbkyoaWXfZ?=
 =?us-ascii?Q?/5xYSd9PYMww+/8OHeGgtTrGRrxaO44ot5yTV4fmUiH2ivmyRab3PbVeKLDU?=
 =?us-ascii?Q?OKid8TLBSRj/un6G2BmW9AV0AR5s+xBaMMJllIc2B+lkEDm2mjzezAE5bTxS?=
 =?us-ascii?Q?JNtqxE1CdTwqjReo0LUBUSiouL1NJS5qjMnZhHAoIUHOO0u6MTvxv2M4419d?=
 =?us-ascii?Q?dslCLsbFsz5wFWaOc8URcDvX5QpCvNoAEoGY6YgUlASOmWxxz8W1pxn2NRKK?=
 =?us-ascii?Q?7tUQuxBPFVvXWCA+cig9qwpiZC82CliXakYNR893uTbDdHxPC5y5SmmFVESM?=
 =?us-ascii?Q?Ind4Gh6C5p0Xee7Y5tL/ZpEsNTnbjure07gjOQWC8xSY6ih45wzmvMTTg2s3?=
 =?us-ascii?Q?4F/DYvAwMVbWp2GCWEtOWaCNxM1OpSi0Ni1hxvFesVjQxvazU11YrX9i8j48?=
 =?us-ascii?Q?nr6LEXa+i8TcURdhLNuamctyihT4oQEazzZBJB7Mos9WH9ky4kXEFNVp++xM?=
 =?us-ascii?Q?/KaUeNQ3QAHpsySV9uPa9tIXjC3oJk04KiZ6Bsy1lKmNc9iH7TzMXmGnyY4f?=
 =?us-ascii?Q?o6gU/xgeIYAw16gY/qq+QCuU5PL3CNYZ+pgBKXbIl7eXEF4v5LwFL915sc3N?=
 =?us-ascii?Q?eRfnCC1ftZfC5hq2whGQNZceFWHYPTAx5FYIGjmRE2SZpAFRhsYxPQJirBsg?=
 =?us-ascii?Q?nn4cnnV83wWu2RPDoTD++drJ6KytXnsyYrKAHPXor/4h9mFUmzXVwkZamZJH?=
 =?us-ascii?Q?td9bU7XxClGp6pBQFgOg/EOd7TNwqv7PWo+gs8zKbZSjlvB8s3GGchoQ9n84?=
X-MS-Exchange-AntiSpam-MessageData-1: SS+SahdM/4tx8tOIfCT4kV8jVEYCKRFZFRk=
X-Exchange-RoutingPolicyChecked:
	T7A0QC4hpvgB8M2usKJJqwXKuSFG6Tjv1+KrUgSKhu2mZ6r8KazztSkCSICrMQCdKR4uvIQmtxVMbx2t1i8UEuw6gprbyerv57cab2N/pgFbQR6Q8CqDOpH0kSeDnWMbEkk5qdGfEBNpc9YKct+woJ3enk5Z5kW0ybbPrlitTbZllUHXlQ3CGnY4XxeQ3JNON3OxgP7RPwRjrL7P8SjcBEXLXKjZ1mnpBo2Y9cUc6ZJkxJxvXiZQijbsFJLWXZSUqBbIB4m1XKGYzBd+CVWEqiqxJukYAtZhT2gzHtu+hpt1eJ2djVcgym0dRVTxz0QQH8lgmnuW8h/5OxYIBpYmHw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	tNjos9UnsCxsQLcM3B391BYrZRM3/8qIwk/A/6YKFSXLcXLHDtm/5afOysCm7/CXXf1c6Zs/l/Mfucig/BS3Cuf3CshkxXPkqHihiGikBznqBmnRVbYX9CDprZtOa9S/X8WvzdL1oZW3S8+ESWDbFVR7VtyDIfU6qi+J5NGcqazfVR3nexzK0CK7Od/k8cLkUzuQslzPKlU36FPpSJIaLAbtHypGPQ/tw0iDUFgolYLjPgN1nRDrWs39O1dYzHyk1jCtAGzq+iv/tESd6MULCGeP88LAULRtZwd0uFLeTD/GHXyz33IT9phU9NusMZpFtssF7KClDSxV7y151YxEmbh45nDT9S30aJjpz+HJhRkiPvxn8BvKPIjj2NTgpuEPeQ5NG37tl5MfnXtDtu46j+982dY+nNwA9e5R9L1aZ72DKVFZDmH9k/OTNBwKHQ4HKdimKUP0Ac8jtj5je3FiENq0wAGpAaeYVQOpqz2Iwhl+S1aGr+jelRRaOKhfO6uaTZmBhWxzh/Nt0dJ+EfXiiBdoqXIuSDkgqESDOL3FapL3/4yhqF1Z0s/1R99VkJHFKnc6RYvXUl7akX+DDMiwsQdsMgYTIvjrfJt/4qtnMQk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac3553ef-cef5-4c62-04fc-08df54385d56
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:01:57.4455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vjOTm4Lx6Qmuj3HK4C7Ttn9mgcoSpOs6dPUKM7SfL2SkOAB0+axznMVIpNC1O7y1qlKpe8DtKYQKj4GF8eHwanCSGupkySPI2uaiQrsj7gI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX8/Pb2MXn3Ny7
 3JrI1COCTm7JXP+WWdkuyfPc09lNREVRUjY3iMML+kK8QOpeNCUPCqBMSH6uA2+c1imAQ/9XMtk
 1bdHmG+x1TTN84J56t+BBjJs82CQPWVsfeIvD4XJgcbGdjeP2i80xGiCRmJ2bzonuFMY4CT7lWd
 /rfj+2FaYfjMNwJhWcdk3r2eyGFABIZv7SgTCicZYeznYSH1AAylRNkj77sbIk0Pz0M2tobwGs/
 w5kWceknhn3QQ+SoNBr2PKQ4QTiuO6lZfdZAsvow3s2VQRn1BY1QRsrD8SiKGafVjE8N4g9+4VX
 ABXfpisUXmSD1SkgmKMvIiYjAfzM/fiQA7T1ST5EvzE+LJXG7RJekXp2LQHAbltyRbOLoxC455L
 5WXl1vHSzAI/S982DJxHYiumi3Ox2ooP+QnWq9v00QF422AQTTAYhX3Ndn3nmQAYrSck3NFjsF/
 UsJA9ujf4o5++iU3u4Q==
X-Proofpoint-ORIG-GUID: 6E7I_-iFqhpL6N-2nw3C3dKgoeEJ7fFI
X-Authority-Analysis: v=2.4 cv=V6zoQuni c=1 sm=1 tr=0 ts=6b1667fb cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=YkXTqUl3u6tSG2Vs:21 a=xqWC_Br6kY4A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8
 a=I2gAtuLQwPMyX5EvJcsA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX9WuaFoCdPt7Z
 k8AFs4AdFtkfVjSoR9T+2pP000/0S2amgXdNwvYq/zwD6rP4w3R76ZQm0pKewayohf1GFINYCro
 bUKpjaSm8/14cD/QT9QJYBqOCSwDUDFUTJy4hjMTeMyF7uO7hcSh
X-Proofpoint-GUID: 6E7I_-iFqhpL6N-2nw3C3dKgoeEJ7fFI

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
 fs/ocfs2/xattr.c | 38 +++++++++++++++-----------------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index a8b46727146b..2517e5445755 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -228,6 +228,14 @@ static int namevalue_size_xi(struct ocfs2_xattr_info *xi)
 	return namevalue_size(xi->xi_name_len, xi->xi_value_len);
 }
 
+static int ocfs2_xattr_value_size(struct ocfs2_xattr_entry *xe)
+{
+	if (!ocfs2_xattr_is_local(xe))
+		return OCFS2_XATTR_ROOT_SIZE;
+
+	return OCFS2_XATTR_SIZE(le64_to_cpu(xe->xe_value_size));
+}
+
 static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
@@ -1127,8 +1135,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		size_t value_offset, value_size;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1147,18 +1154,12 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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
@@ -1280,7 +1281,6 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1303,18 +1303,10 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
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

