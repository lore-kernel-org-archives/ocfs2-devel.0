Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458170;
	b=0yzxc3v8gWFJwTbVBrjDyDN7MK8ZBH2YoZgiCHr42LX8WX0aTNvi72ospGn2yKkv0iM6
	 IYvAtjwlLor7kTT20aAmAS3Ytkd7pVKZzyRWYHYY3+30Y7eSsR+ueq8DYvt5NN/e/zEay
	 mMtVbFr6ctDAwfqOpeccI5lRSVwH1y8CO8Z6ZKTptguByggT6l6DTcTRPBq0WIN52z64s
	 SnTJbKVkxKS0ZKaLF3X/4eIQKtVuDMo8t9K3Vb7NYA2aiZ/vkRninkEOT9IMQuSmT5eDJ
	 FeXpi02CEDw9SMXaV11tDLR6zzB5GrnA9bT8sKmcePFENMj1HIhJntX9jcTb/q42Hlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458170;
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
	bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
	b=hNjpBoi+HnvaHTdFLwRvU2dCMsrnLupjrh5CRcAe4xQRg4jA76Bagu4SUgjqPHt836Of
	 FD7R+nWQlAYfWNiNYGpMX+mn2M7LTaaT27od2zInfh7/tYbbR88nVz2y7OtnH+alajU5m
	 w7FLJLXsJsOZQj/8omGCdmiE3NAPtGbm790EE06L+TFvS9sYloMCX91hXI/cSweuDh/M/
	 a4/78fy4cQDPDtE/5mCuwWw3NlLLUpMGzoL22H//pXuwxuinNnJWIP6c98YeHwpK6BmAX
	 T1geSegJrW6/N0Qns+lfx0zJFRn5X9qDY8AVjxRu1vbwnCuqcvtX2W18y9R9k8kyMZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=zJAT+oNC;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nCyrS16C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C3F606A322;
	Sat,  5 Dec 2026 08:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=zJAT+oNC;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nCyrS16C
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57Cied2338152;
	Sat, 5 Dec 2026 08:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=; b=
	zJAT+oNC/mypxR8tGVcPorDZ/zs1YaQZuywr1TMN5yEoje5yilER/MAbzSCXHLFC
	nOw7JWsM69QiFxqWjBbrWZLlwQPg0NUw+bW6MDcrMLa+Cnm34hTePf2nhYUzB7hW
	GXM5R7jTKlpKvSDIHQ13pnLJN0YhyUD7YMPg9AoSb1Ox/87y2oHP//HZKFtEqQv7
	Vg5U760nGYmC06F3M0W5QqQxT2GzjU2AJURSQXqrfwbbRk/KZ42PeD0BQ/giatBp
	wYEpKsoCIh/5cpEfmxGmmZCubAnVLami1m+E0Ftzlgs9OaS7XQVI58cNm8hGf0Hj
	7SeePKzZZJ7J1/ZJYUhoKg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcag683ny-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:20 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55EETo1630286;
	Sat, 5 Dec 2026 08:09:19 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010068.outbound.protection.outlook.com [52.101.85.68])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jc928x2bk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oNVCgBN7vwqRT5uELIUUNoZckLK41fI/OfvAmIHH8Z9wPJ+IgwNsRZvP+yufMJ9x3xdAu7aMBmkakh/wMjk0l2PbKX27yhzKkrNWXVDYGlP1CzMzWiLw21StWy2oRnk4k3yTLY6+8VKsS1X3FqcyqtG9GKDMSPEpmzfOQmrz9F93g5VhOqF7Uia7FzWNgF3QW2ML/fx7B0SxGylILNHdieXbx6Dst8xFyG9cjc5b8co5VSOXBaq4Ke0IyaIolKERPqcq8SSgNnhN7BWL/AYyXlu8lzhafMmsP1T+bR9bHYDwLTWCuiRT+MvFVrnYus+dMRVlfqpQ+0z+41OBwdMHYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=ldS0ujkMeo36DLSB9iWXULlLXhH56w5RgVQf7ugnmYDrXa2ixjWwIdSv0zgvJ7pt0HOIZNvK59tD7gnqNXHbnudBwBYorjwsa4eOUgs2bhynRO6DR64btKKry5JkViMaaY0Pg+L3rcTkhTiiFyTDizep4id4b5v/FtdB2eWJJ9Sb6qx13GYdCwKvSNlIA51IDgepQ5FrxD0Kq4QN8up0TljWs9kthT5eUK2bQcZL1SDDKXBqsPqmWnOCFaet1joYvhLuV53TefzN937OJARhzu44CBjHZdBmN0o2oPG9upfiWq2/Vjdpf5VtRcCz1hAUdfi+ulaScJ28rsu3MVHWew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=nCyrS16CQm5nbguxEmEtwx8P+rH6qVOwvAlGevDhAaDLBK9EKVaDKAFdMqsft2BxY0VBkn4rpDUTX33w70uVKpdGymgooF/FCh49ueGvZ6/45q2AL2StdGSPL3iA7n1jgtbBIu7AF2Q7MxWgiXgZ4rifovKYulyT3PjOxvBFmCk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:17 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:16 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 2/9] ocfs2: reject xattr names that overlap the header or entries
Date: Sat,  5 Dec 2026 13:38:52 +0530
Message-ID: <ea1fe840bcf61af1fa0244c77bd02fe0ac11cb38.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0031.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::18)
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
X-MS-Office365-Filtering-Correlation-Id: c4b6ec49-5b5b-4050-a28b-08df52a70e96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	yENwa4eNUFfUuF0vSUNb2+4Vg6msYCeG3+LczZFX8GXM8lmyrUcS8wKzonBaiBISmX+UkfuSNCy7IpzVsTfd7Crj6oX8Y7qLoLlqS10O8iVzIICsGRT9LeKsV9fenIF2PYcahme//66zD4dvM6/FLuOON8JxdxPxirpKhG8QNZ2K3UBPHMmELI6fGY/C4fd7ekoyNhDQzF0i34uoWmIybyf7ppIirEj+9h9AeYFpyHLRJYQkomuCFVw7Fzu0CdhRh/DCTjvsPtndKQ69NtCYB9apkUjI71mG91wmUcfTuHgp1VlZxDnG7fHeUVQomVOFf6g1QDkanXbixmFqL13LYkCvz+eVzywr4m46kdJAHo54vF6HR5Jt4Jl6jnsJK+FNJ9huRFfOtWHKDcpCmet8f4qPTRMh6P1LolGJ7uIyOlU33rVgS5p5PbxvhT+VlBCmkTl/xOSnDVRdExF2Nou5pjhncqC8RPKeFMoAswwbqafJrCfpqJeHUkRpotgfu6JDg7CHJyvniPKAXMyuh/NwCHEXMKYoaXXYC5nAB3Gi8L5ghdlhPSshqInvvQiH6pS+V48xTofOcxsbOy5RD1fh/Nrs5FqONIprZPrJe7/FHn6No0hRcFsCvr5fbauAdDWp7EnAeH6H/nFDqUo8Vs7GrgkUSWDv7SjhuOT0qutsZXg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pFnc5SPP2aksnz//v9TqK1zxQvOAJyfWtBe/Fjb+2BNXNB0BGaaUoHWgg0Rt?=
 =?us-ascii?Q?4hnxoA77aRQFGJallHOeBO3xFjsN72dZkRYiEI79+kZ7Vg8TUl4VZudvo5Y9?=
 =?us-ascii?Q?76DBSySniwzo3AinqbyF0diQPuKc5okC28Tq/VnHWKZGnVu/jUUu7zSHq4vg?=
 =?us-ascii?Q?l4snB9ulq7unZ2dKznVIIK2z6bXirpsv23ZmK3kwOCYDVFsT1LODdGsjd9NX?=
 =?us-ascii?Q?OjlPfy5z6SoEKDYn77nlW9TCPqBBOSMXes47M73EZFBe8hj2++4nZ6WmYDNa?=
 =?us-ascii?Q?rF0po0SY72E+VTufXKgz/YIkYCxYcj1V7NAcjF8APo6EU7wU4SgvRb2lcI/R?=
 =?us-ascii?Q?yQpk1nery8HO4G95jrd12DJyUMZvrcrkIsXi8oFqPAfyYjn0MyfIhVzjE5d2?=
 =?us-ascii?Q?e8V1TPwFz1CZPH4EVnGizVsreTA9obp5Oef9Q+Z41ellIr46kK52BjHJcjB0?=
 =?us-ascii?Q?VEPt4PF3IUmdACtm7aBn7a8L9UNSO98rJ4LGtGlFQDRXyCiyb618JIAWGeyU?=
 =?us-ascii?Q?0XVDOCOzjv3HwYizg0rKAGz4WDpBRKXa0jBzvpcfTfXRwpSvU3D3im9/uPmr?=
 =?us-ascii?Q?xhMeWVCcIFE8x0/iptx98QPYm+1kcAsZDBAa1X4e7/2RbAxv0F7WBFJkVROu?=
 =?us-ascii?Q?ZRJ+4KzALXYI9jVahi44TkrBCXsNZaXi5h7Unt6PQBV2WNyBUhVtnA1ptvlA?=
 =?us-ascii?Q?9hNGsP6L3Ht78jSl8ATCPxafJ8O/4Ce9Mc4Sl3K6i846Ib1+AMVXpr4+iO00?=
 =?us-ascii?Q?2OUqHPzfYHjUXnueNOATbSsQT2FjReQ7tzV0aXIv0gnTsBe2CHKIpHyX0WvI?=
 =?us-ascii?Q?GSOANbLtDd4cUB73n+eH016PbyGMAR2DyVBiS9z4vZ1zEj16YuzatXYVF6US?=
 =?us-ascii?Q?wf9jZQjpVYytLnq7w906nmbys13KGknbYt5lgJQJY0S8W7mgWluCYDZMl/FJ?=
 =?us-ascii?Q?XHkpheMEQYYz+k28RV1gdMg/krb1XcCgAVuwAILV9EDnCytWK3Hmj55DzSs4?=
 =?us-ascii?Q?VAEB6Q0Fsszz0L2M3msbDcJcHMRVPN4zm4BIIyYz7b+Cd85Wws3Vp7ubM0hS?=
 =?us-ascii?Q?AX6sClrOhsaXOXEwyR6qJk2G6Aj8rxBRkHYEwoDh/MF7skhcUPPuyQRkJpgV?=
 =?us-ascii?Q?rwrmat/Vnss2BCSQNFvyVlOFnsr1za7Ac0WnnTrvLOVSukCFMlY/qEwK8gpX?=
 =?us-ascii?Q?sk7lwnsAmMwZCLa8juvaXSXPTWcWknUU3nkGcOQP3WhcKQSBSo5y0891/oTz?=
 =?us-ascii?Q?6glwLYfeN7xceiu88E0NoGNYJmTC2K3TIpRn9unvmXnb9DFxdch813sOKeKp?=
 =?us-ascii?Q?SDpUs/AxPcesKaWChuUiPmbVBjCvZU5QbuBFkF1xi67olRrMWnuyfU27tjgp?=
 =?us-ascii?Q?MdUNMIdAKP3uB2iRN3KqeRbwR5DBbX6/CrFmoIpd6//qgvV09eOpGe6Vc+Um?=
 =?us-ascii?Q?bL/x/RM82cqtS2GOU2ReJWorcC48xjBMBRF4RnsohxfsPFNFSKcUlP19DhgE?=
 =?us-ascii?Q?kPGaXC1AToV/zvktWj96VDOmTJXs63EY4GqnI929NzyQUoEXt+J9Lf6xdqko?=
 =?us-ascii?Q?IHuts9LbX2oDBQdstqR7nMT0Fj4Cmj4ed1WsFoXOpSibAxs+Hj20MUetj/ns?=
 =?us-ascii?Q?AnQ977gzq3jdyaJn7dWrq48ioBSdBxKNJGnMsfVTqZ29dWSPya0OPWgbsELy?=
 =?us-ascii?Q?02utKT6pzDq2AK6gbRQSSsK7004ezR23b0hxaLJ7gTf8gx/6Vox4tlGX71qS?=
 =?us-ascii?Q?Bl6wq/jfhNskQ4/yTyse89QRIAsNE8ni8YPQapPTmRy1th8qlNtUAwccfxRw?=
X-MS-Exchange-AntiSpam-MessageData-1: 2WLdsQ3nV39dFHOXhqN6riUG1Q2IRuDbdfo=
X-Exchange-RoutingPolicyChecked:
	GJPmNwF2DWbpMEOzfXVnjddxlQ+b5cnS3Y0Am7EFBSpg9a8VfXGKyGd+wPUONrjgLyd/gN2NfBbfgPqlGYiKiDVxh9hTfKwIX+1GJXinWf2vpemTkzn6Mj/P5h1gcLAbrTJBPnMCUit4R82VJdSoYqc4QAuuS+kq+GJa3ZUhI+pLR/A23PdnEe8x50X+nMn5wbmyZ0BMOUMlP6aqTjW3iRYWoZzkhsJLUxkOSbB0q+VvP0Tap9XFTJeCgAomDEZdMvi9HcndTEwyyH7RgJNqYDUiofu5XoGq1/GDAcdwFcbYfFqZgmFDP2rCHVYCmz6oeP1mxNp2H/nN09Nq6969uQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	R9Z/75YAgKwnmvN/qMmIxoAgqXXAvlY1LO4ToTrxdAYB/gTxm4IPDMNpjO4JuK8OS2AUjKnqRrdMuduK+MjMp8Ksczda+E6sCNbTjBYj02pmWxAKPhfpXj4YfQqVMOHg6GPNofbLibUIbTSN4pXQ31FdHRO82zO72ir5ucRhsmA8c5hwB9yk1cCP52+mtWDnJjdLjrHFZrhmgGPV08Z0laGXfiaaaPYo2CXjkYf4WYiOtNYWEh3oolGxTMQTWGur06otYJgKN1o2fY5BghswGohwdJUzDEiV2kxEXydLl/qi2VbZkGsFqxfWQu/cmTY2ZI8IreRQa+HE/32RggQjKaeY2QWyIYmSGK1dOBtBiE0HiC2W5Vjdc5irRkQl4Ka/2JyWzBOk5iLECEcKFdrUvCmYjcFzIvw+3ZKptIe/NMR1Q8Ar1zCy3YefJR74gDgYS4UQjkv5eDkFb66zmSEaTLNriPjCWGlb+9o0FQQL6ww1n3ou7VWCiAuPxCcI7oFyrmiv+cuznJQa+4LB8rEvAQXmmq3tZ2rMUNKNVkRW/nN0kRcZ1DydNbdD92r6IKk6AlvPNVOdMQ3BAWZIx6+8Qkl7I3r9TQdRw+tp3AubnDI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4b6ec49-5b5b-4050-a28b-08df52a70e96
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:16.9037
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ScGnmVU9IM/VQXwDFIOS5Z2PnponXiJEza5AZbr648JTkyWxBbi+ymaj+h651h94BzaRAzkAFXk8csmOB6KVd1eexSBD/NaZyG608b6xhAw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 malwarescore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b13c6b0 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=7wtmsLd60SQ5O9_OY7UA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-ORIG-GUID: lLya-0e6HZGMUy257-ysaJHGicMaele0
X-Proofpoint-GUID: lLya-0e6HZGMUy257-ysaJHGicMaele0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfXxKOFzu3/ewq7
 zRKOVvrnZO4reQuXDx6ehS9ZjIl34qE/LX7HbYGvZ0yu48TYVXF1tJ5Wrgrz1/xmz6ASTs+puFK
 SiWaJcKKLGJnhECAo/y8mAVM+QP/1SzyZgE3u7v9qKSrSNfkfEt9ETfs3s5AYkB8ymXCkXA/tb1
 YcE58gO8Irvb2sChNAInvusMlzaWk26xlraPILln3wWxewRZCH/YuC6sGo0cutXUB/ZjkT4uKgE
 brdoIZbF4Gb2vMIfLe7AfI42BDhHTajJj0quesyUOZZZzS+SztMTamPzfMd1M8ODqoNWU3T5XC1
 nJnvQJWgApBd8nDrwQ4FQMkI/TNnDtiRIXLQ05e+HXBsHiotdyrW2yA6XrJHvw9Ak6h+l5Nw7mn
 aiAxN7JNzpuhV2dyVHaO6Bybo81+jD6NbTUQaJyc4AjAqsNwLXM91pOPnVZ6yeblBIS6SRfLaHg
 is2K9WSK4xJyoPFDambqTKGK7DVdoFRqj3OZjZ8Q=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX8L7GE113Yl4D
 jar2AAWnoDSkNekl8yQYmamGSI905DQCMX1xwQ/qOB1UCTbkPmndMzqx9mofpWb66KqZTx0hgN/
 AujbQvCsOBSQP9tGNXl/IEein8Rcqh9vfFYMY+G3BLa7Miqj59cO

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

