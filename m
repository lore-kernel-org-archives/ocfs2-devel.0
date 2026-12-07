Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630551;
	b=ZAVMQLlZhjfi7yqYCzggbPTkbDlV7VPEizKdG8ksC9e1ipydyJU7fETP4rsSvnjKstBa
	 Y3D5f3W1BHFESDI1j9bcuLZuSvnaLWaYw4XGtkrvCuzmRCe30BoFcOWopHX1hBjRdvr5g
	 jqsma4DW1j0TK9GQQoJymDJYeEspPzLUPdVmUkzpKte8nLoKVueYzAjAJCEu5snAyWCf9
	 +OJKQPSw+rOqppZTtVkTUyRsYP5qMa0UhVARbbq3kyZYGOUXiV8HiKDghixhS0XGTeAUG
	 QiyEqwr19St7buyNkKH0s+nPqmywjYpXrCM4iko5qiMW7iBFua7ktZ+3IRG4JSaAunA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630551;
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
	bh=G4BVSsDzi/TrRWM0MMLIglAChQk3vFFUcbJ/+FYqkHE=;
	b=32PDdkqUeX0l5bMZZdXwlYkm1+jmuuFKe+/VD0FBOPoj0UUQ0xuiO1PSs+zOWFVTUABu
	 a7BGxrgFmzvoU9gvecTDfE8tBtTCUS0a4teUceiq/lgGKb5c5rjPhUOzh4lJen9awTjzi
	 P9NzUAtKffFcn+mDu6qmG7CERStnpEwCpGTp8fqrPNzqAf11FqGBwnHvkcksFx7FwaSim
	 G9B/mmEiKElWQIjhNdQ3vj2XgX9PLsl+a+wYz59hr8tlSZVqF/V9XtyfMidFtlH4Gqwhs
	 80dilg6gIB5Qrsum9ETzawqAAmC8lxzlcfnYtTAOgKAe5PKdsAXwgJXcVTLXY7oNnEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="BIJ/unlZ";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=D0tXGEKC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C64606A333;
	Mon,  7 Dec 2026 08:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C64606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=BIJ/unlZ;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=D0tXGEKC
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6NubjP416663;
	Mon, 7 Dec 2026 08:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=G4BVSsDzi/TrRWM0MMLIglAChQk3vFFUcbJ/+FYqkHE=; b=
	BIJ/unlZX7VGG8I8a1fHe0SY9O2fDGaVWRsz29lg0/QZSt3OCfFNY5r7ZGCRPPxd
	f8afg8QVA68/8tcG1zeNe1fNOnbuufHck09DTUIo49YAr54qZ/58fCi7OkQzj3Qw
	Fb96Dpcisy+BZ80T1MtmM2PGwST+eOT5YvUblUvvTPsfHkmPCpAcmrzkCHhfu7Ik
	hyAkiLCWtzvt1RFPbQw8+mPDSzxvK3dw7YuRq/elNPg0WGO3SlbsbFCOiKRxcF95
	GqE3VPvYZ2xFLYGlQfLJ1Nw6Zh7ZW85ntt2AaaFMoi0XeaCSq171B3ekhvFJ5ULk
	SQNdkajwQs6KPzZpw0STDg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a9c4g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:21 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77HWqG290996;
	Mon, 7 Dec 2026 08:02:21 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013048.outbound.protection.outlook.com [40.93.201.48])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdr9jbv7u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:21 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BErGU7PR9xlH73PFa0E3mWUGZVbD92aNKkkQsgFWyvqiI3VdBYy2NaWm7x9DJ9hk6t30q51VnRmHXI4ZZBb0geevtAt4inw69iVSSAj45qy7Im6xNSkpO72KSZGgiEeKKhedbSEejfPomg6WLIdp4fvkZWALhBu1vS4BRe81nFsG0xm2hM30oLinGGJ0xspWanbJDgmU6TWxEUqywaMkqV7kKj7NHDPe5vWOXo/sRNWFh4Sjwa/wf3z9b6TufH0UDF5OPgIXzFpPCmhmGrjj2TJEVmi6TwwpGySgskRyLwtIzNnulPdxBcarFCaugbf5Dvr4dJrMJbjvwNNZVB4iMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G4BVSsDzi/TrRWM0MMLIglAChQk3vFFUcbJ/+FYqkHE=;
 b=khsf4qzzFUVgCGuLAXK+A77qVZHcoSTVw0N+WMYf5OlMtQYlRK7mdDuTvDNDHCBFGA3urWbOyHdBqCZuYXuV8c5ecX/lIYJl+tsgekdlFz6dAzbeIkGeAW5qJiuMJHY1j6A0Qfi+HSOV0Y4dGKAV26jeS58GYxO2Kz8yMQV1FPfDNSHqexdWkQqMCBfrOx9yh6ZUiBomXe8qtWiXX2KawE2RlHFuerHwBWCGhbFLHryc7QqqaFrOm3N1cQ1MjAvFNDhvDKGtjsxg6iQIg9as4OgHDhtg0bW0s34iLn3d6CNUzJ1Y7DYURFqTq0+Vm+AfAA1XMaqv54/uyCsoeJpDaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G4BVSsDzi/TrRWM0MMLIglAChQk3vFFUcbJ/+FYqkHE=;
 b=D0tXGEKC5oT68lvnBVW5Dezpgz9p7bLvtxC/bMpaS+6hX4k4bQQExrJZ3iav/blFYleIDwsupTUEoqEgyEMkihCXxbMjpwUr+VIrlxLjioNu5u+AMHlYoT19dFF3cMYbExS0/pBx2sGAz32VBEulyeZNM7MRHirlCAPXie1K04c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:02:18 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:02:18 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 09/12] ocfs2: reject overlapping entries in xattr blocks
Date: Mon,  7 Dec 2026 13:31:20 +0530
Message-ID: <6f25be851a2c02c9dbd997d9c83d6195172186f4.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0010.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26a::14) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d4fef5c2-5f02-45dc-82f9-08df5438698a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	E4zC9fIx2r7MYqcs85a1I5l1GBQ1f1Unc7Fmc6ETMX03gWnlRJsJPRC+LeJT9H7PRi+xgOw9gnlHNMYMBeNjPhCsSnFXP3YduWFquL7vV2EX85MD/8gCuzVL+VrXUjUcEVv+BHJvqh1J0EFHpkzPR+Q91OFeiZtPCcrwgzjiN6iA+zjgR/wt2ZNJbp8grOeMx7P1x5dPV3r/69uw+VvpREMzaPYY0QsHcjU9jR2M8pz4xf00UAMhUzWOHTnUf/JoupyiCLWbR8S1qwqamXbKhm0+W+A9NEHarrROWz2D/ANK/FfBxIXjHAtZJV4pSGN08NEjPuFltANNs5U9cTcKLmml1jNY+j0HWBebRITLdBdEt1ifRbS18CXMsYMuuVWvbsaVI5oWeHMO0O9Hx6+0dWGIuDBfZ/LxGQxzcVqha3i3j4JA7Yg0K6mO9vEKjQ0VVt8DxNyL6mzcIAzgNWY1tJnu9VSaIyOGwJ70q5WOBmkJD/cpEig45FVf00iEuUsAI0UUmQjiE1V3hIBvcfCG0+lQ0IM7tjaY0TdpyM+A/MOOQ7Z9w99NqqFm8JDZIdKo4LL5Bb0yjqsk/vg7r1jKqIe63/7cCaVaYDeAzmo4fB0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ldANb0QrHbBVafqs0tZQN9/r68+0eShhK7Gmx0x4U1MVnIRjR4ejgut+lS3m?=
 =?us-ascii?Q?EWyG4y8ogi3O0AqGEtI5FKKfCnMLXhZXsCwsam8ecWJteDb817EU/jiTd9EW?=
 =?us-ascii?Q?bRuUWbNpMAUy9xBjCrxO47kQ6skcFztEEdbO1YkuoBhNV0nEx/bQYpNhu4LJ?=
 =?us-ascii?Q?zOakS/fMP7Mvd/3+rOMAS4B2DMqhNK52w3iDv2i6FsJozPwsxg42mvf6fVSd?=
 =?us-ascii?Q?rdr4PpKPSlSlYRICMDeD1JtmCrlzyV7OMzGuT8sOkNcG3z4+Q+iLuW/+SoyV?=
 =?us-ascii?Q?bJ7cCfCeqkBinNY0VCU76JWNhWoAndEcYBNIb5CnphIBuGHInEj0NKlbuz3h?=
 =?us-ascii?Q?fAZjwnJ0OH4EVFduKBVwIqWLUoqxP0xV3XuecdwH0Yg3ylvG5fvdZlmmcpy6?=
 =?us-ascii?Q?3gnrGHH8HJLAT6SdECLfUhYO+DPnUqkqS7AzFZL6vKKuvtEmUWHKdNblD3NJ?=
 =?us-ascii?Q?jZU17avKdYSAc6wvvMqHYRtgC9JGK6XSSYWrXQuGuMAEvKKZ+ugwGTDH2YBZ?=
 =?us-ascii?Q?JAFWt9hvC+L798oaTWpGsf9DbCtUYyv7dDjDsg6oL5N/NOFDaJrFsXtgpDCc?=
 =?us-ascii?Q?6ga8JgEjfOXlLfvj+MXi9hdsHoGU1elXynf9S76pwTSmtl10gKQyQ4uzISck?=
 =?us-ascii?Q?kkQRAsReSpW4QbKjzJXgq8LXVCtGXLKXcD3u4a4f6zXaFXjoXXyKrC1IAvoI?=
 =?us-ascii?Q?3Xyqso+zQYyBtH99/EdPWBZh3xw0IRuzYxEs7SEiS7tlvThdEzyWQURG/A5R?=
 =?us-ascii?Q?HFb156aOdOC1qwg7OBahTgWCtDCCYcddfw3JYFjjkHlX1fY/TC5DogFejhTb?=
 =?us-ascii?Q?PWKbcuiKC/peEiZ6Cv5GYsuiegfG0DwvmaVa1sOv2NeFhrW7alCoibFyQ1mo?=
 =?us-ascii?Q?T10ItMVu5/G27tnbzt5mhopeLx04J91AznDAJ4yPBPptVVLa5VRtDOQO1NKK?=
 =?us-ascii?Q?IaZ5OPDfL58JLZ5ZRZaM7yfCjrE+JJVffseGJsWF2cY+fyhOGaMUj6J/9U5g?=
 =?us-ascii?Q?XZ3brG0hithGD9rJKmSL15MSnrbfNmOQVGbIUT6o1nPymK8nULVe+UrIF4te?=
 =?us-ascii?Q?kc/mS4DstDr1YNMAjGfnVmuImaMuIIPTtx2ONQFXpVth4aq4rTLdK1vJxsYs?=
 =?us-ascii?Q?+BSv7ak8udMlLyw27YPt4NjdOiGyOune0HAAgbagV0k0GkKc0KtjtUx1pNJd?=
 =?us-ascii?Q?f93nMhqJfX43CicxekZeesp+6fpMr4miIrSXWdm2vN1svOiJdlSFwv1RMV4m?=
 =?us-ascii?Q?REnL2AbE+dc+vnbBs0TCs+2+sfJR9BGKDp5G3dj5RwXoclopcoOxf1LTTh52?=
 =?us-ascii?Q?/sZSPlyXqI2CE9PsBgx/0DUQ/z3eyl5KXdeX6eAHZLw+NZQrSO3tkFj6h9dr?=
 =?us-ascii?Q?zsM5tDgRau1RM3565HJAS4CIz8ONHTilhXX0Sk4GsaZDZe5bXl2ECIo+lDkF?=
 =?us-ascii?Q?eku8uc+jzzO1TQjvSrOy1DBl6fPgf6V1JcP7h82YHHXdNYskG5CtIXRKfF8m?=
 =?us-ascii?Q?NnPSwBVCj8SyNahTNRZ/YklUsTlV7N47rV6o6TtYiPDg4bRVc4vnM2jK/f9b?=
 =?us-ascii?Q?O0VvHgSe2m7raZkcoR3k9rqikH5g1lz0JkJbcLzJFHxNk9ft3Zs/8iprBioV?=
 =?us-ascii?Q?Cnp6YT8jCscnPMooqzuzMWqbZ3sS7hjWUD+ZrIg20Z3GinG1fWcUu2Lywu0m?=
 =?us-ascii?Q?fGPesu57A7DL5xOMLwAf3f7+RFxOtZ1Z0YB2GMvgn34PvQc5lA/WlAPC9YHo?=
 =?us-ascii?Q?UzCgdvTcTAN5RGDZmyiZgaU3N9bvdj3YP/wYfP4CKfp2irfNI758zw6d7V3p?=
X-MS-Exchange-AntiSpam-MessageData-1: oAK45noUjfLjUMi+scEGnWSIIz6dH9n75g8=
X-Exchange-RoutingPolicyChecked:
	F6Am/SCr/q6R8BtNwE0cneEKLskNfVv4xuIuDsvfgm0kpeHCXtilAfiBqmDVUlp0lzL6C6eOBirn6rRVlHJ7kFtbBRZ/nCTX3RWLqA0WU83raSQTxHLbxmRoiW/PiYwBB5qrWMmpAcFE0GGrMiamwAhog4S3qOhELGK1Ro5vfWx/UpAu3YeCyguQdOGpgi5o1PyKWIsJjNp2bYrEK1zP/Hcg0NOQs1BKpLW9gLFcl/w0a6MpfMdzScvcrOKfRnJeBKouPEcUBeXRvvHGoCKjCmENQHj68in2N2jHhEOiuwioGF7x7GLACmZsm7f1inTusTRpIMbWxdWm+fVuIFVZUQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	B9K4ZxJ/xaUKkXJJqRRp9voGPBHmhK4+HvxDrW9nR3y6OnMi2mRfV/mm2jI99n4SoxaxXbVKdCFxaWucSlTt6v0IJ0uYWs+OMrvlPsZpi24/aBaxpKsFl/mwYbf3pMsVHipd/YODJ0Mci8UKpZG4W5rl98JXCYrt4ppFPQxB3OEkEUObJBb9lfHhzxx8phm9rRyECvwyesYETsoqxVZtPhhMg+GDPNSpy3H9lhZ+4IWOezSB5zMiD/ZPXv2lb7dfEXQma5BQVfRvpFXjCEe47jCN2DiGij9yQT0vI4QEfe2FZgU26NKpwUZBWLj0N/SmYM29ggegSww63d81M24yBlMeUCjA8R5Cbskmy4egqwl4yhtAnkIunAzsh/juPX2Rbd2rBH5ls47WO2ThryL1jU1rIQ2rrqvu4rIjV13Kn7jWN56J8eRv77fsgAKDQj3jBoj1lagl6Igd5S6thx7uqfxSFz+s94llgJ7sKuwLVpD3SjWMPTQD9PqCPKM7XW5T5+/6WgZueNWacfQ7JdmBeNUW4BY+m8PawIjfy8d/0zm28FGSLbb86Jncv/WhgepeaO2KpjHVitcAn4xDWFazYsSyhKctP70sNml2fLHy8S4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4fef5c2-5f02-45dc-82f9-08df5438698a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:02:17.9350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fGmA0/12vYS9U+xjcIcSMFNZ69NpX7tdIcKO7ov9SlOcEhhBTpZg4xzHEieHFGGONYz47QeMS/iWr9vcwOXrVe2oX2bobYiGCimIU7tfvmU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0 phishscore=0 bulkscore=0 suspectscore=0 adultscore=0
 mlxlogscore=999 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-GUID: bhd9dAlh_kniy-OjHskk6TKpWj4VRR_7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXyl+jbjp+tsbG
 EO1Lpx4yWRCyeI69BX2EA7UdVCU700mnJLeRpYF9Nt44lGqFYskonMA7bnoPQAtJ4vSWeqj4u+q
 f7AiC7NrGDIa9XbPLRAVVidglovr2Y3qoTX/z8phsyh8EecPlFOCrMkEtHZ3cOsI3lHUJyG9GkD
 6rVMMUu3ZAX0L3Ne89bGDz9JT8TRuWFo+lFhk6V9Rgnpmno9EFY2lHQp4PjMxsHh4FdRG+1wwzA
 /c3JgABgi5XfaoNGKek61gKn5cXMZOaUnHDIZB8XQuwcuDJuobsCa+GMRcS28PqaJbwv8nYe3Pz
 CE875w+J7MMQf2/gPahpZ/clCVxa2m0yV4Rx8EQGnbKYe4icenrkFdrXHOHXuI3XVm9b7x6rtDA
 Q4ZbN0oh/p0gnXnzUdu+2n/69b+1V/pXx5Ov8/0ogO48e1hwdmCPltQUWABlmvvJf933DO/1JnC
 DNuli56Yd5eU6mnaMsQ==
X-Proofpoint-ORIG-GUID: bhd9dAlh_kniy-OjHskk6TKpWj4VRR_7
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b16680e cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=pbSqLvHT-G6i_ixpkasA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX5R/Lh94c29nq
 tcssF7Vxiw6sed8tLsVsIUckf7s2Ec1NAq4NqzHY9F5pZP275z0mpWOIWcmPWGcGn0bLk6H9emI
 AvX0DyHCHNsp86LiFLW6puXVVX6/G833XC7pjJ9OvtxqkBwCA9Hk

ocfs2_validate_xattr_entries_flat() checks each entry in isolation.
If two name/value pairs overlap, removing one can shift the other's
name past the end of the block. Copying the cached block into a
bucket carries the bad offset into the next name comparison.

Use a bitmap to track the storage occupied by each pair, including
alignment padding and space for an external value root. Reject a pair
that overlaps another before compaction can move it.

A Sashiko review of another patch exposed this missing overlap check.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=1
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index e68462808568..ea978142c0f8 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -9,6 +9,7 @@
  * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
  */
 
+#include <linux/bitmap.h>
 #include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/types.h>
@@ -1173,15 +1174,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					     struct ocfs2_xattr_header *xh,
 					     size_t region_size)
 {
+	DECLARE_BITMAP(used, OCFS2_MAX_BLOCKSIZE / OCFS2_XATTR_ALIGN) = {};
 	u16 xattr_count = le16_to_cpu(xh->xh_count);
 	size_t entries_limit = region_size;
 	size_t nv_limit = region_size;
 	size_t max_entries;
 	int i, ret;
 
-	if (region_size < sizeof(*xh))
+	if (region_size < sizeof(*xh) || region_size > OCFS2_MAX_BLOCKSIZE)
 		return ocfs2_error(sb,
-				   "Invalid xattr in block %llu: region size %zu is too small\n",
+				   "Invalid xattr in block %llu: invalid region size %zu\n",
 				   (unsigned long long)blkno, region_size);
 
 	max_entries = (entries_limit - sizeof(*xh)) /
@@ -1196,7 +1198,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset, value_size;
+		size_t value_offset, value_size, first, end;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1227,6 +1229,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
 
+		first = name_offset / OCFS2_XATTR_ALIGN;
+		end = (value_offset + value_size) / OCFS2_XATTR_ALIGN;
+
+		if (find_next_bit(used, end, first) < end)
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d overlaps another entry\n",
+					   (unsigned long long)blkno, i);
+
+		bitmap_set(used, first, end - first);
+
 		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
 						      (void *)xh + value_offset);
 		if (ret)
-- 
2.53.0

