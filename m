Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630559;
	b=IEKt6Yl25LzRyhnnQUM9D/zRlSAnCCxIhKqBCgxVr6ijAfViKGfz1wPQvnf9IVIir4pM
	 OSKl72rStIG4bZEjR2E8eZBPgb6y6rY8yGrRVRZ+U1MQ5KAapRQeLR019AhfE4Qd+3xZQ
	 mz9LDnyfJaZmVFG9KmKL4dvI4TVaD02f487L4D0Uga4TzWWpJVxKo/Peo2FHZVU+IsIcq
	 rB+jHF9iAStS9AfcV/vTkurnA3a2ywmrhDoa8lKEVRKsmjqhiuS25DzJ4UOkWV6fGZxBt
	 8UFPiXGERsegXD6xg5cNsC8y+bIjI0B4HDXuoLosW7hDhesKud9duYzzIORgQ/AL1cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630559;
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
	bh=dnObUjOMT7S2ztJHWd6p+sk0xM64t3TLkHAHcIiV4ow=;
	b=PyE2/X2IVVeJc76vY6XAWCxQiQBcRvwwPNTeZwfmqzTF+qY9a1A/aD8Cqbe7Ai0V5heH
	 2QwEZV/HjfgpDf/by731+Eyl3AfVo+CgH8MjysHqrrQovTKppH2DHLeHgt8H2iK2pqoa+
	 igXdMcpOJyuSugl46YkrtvnvPkn5CwdjnmYzIghzHTC+VZiXbOfXr9VdIkEWL2LHfknh/
	 OIyeFqcHT9Uqba/6ZFlxdi9tt/5fzFJFrxsu8M1W6ezoxja2fBBWK2naAD4tMR/FVC9sB
	 qpGu0JtiF6ElrJGAxgTu55A7NRorZSjLgw8krn+rYx34aYCoj7Uvwi99SqmnNw4mjHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YFnIcI1P;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=i8508IQG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD77606A324;
	Mon,  7 Dec 2026 08:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD77606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YFnIcI1P;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=i8508IQG
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71pfid1738895;
	Mon, 7 Dec 2026 08:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=dnObUjOMT7S2ztJHWd6p+sk0xM64t3TLkHAHcIiV4ow=; b=
	YFnIcI1PebMA9Ke+gOFcbmHVsiOW++dkqSzS/gEvatZtvnuw7hvewv6xZ1RNpt9A
	7VFEl4qixhDlvhJ4mdZqR2hU9uiC9LIOmnCRG4mHqn/Tvh3iCbglVBCmWJ9SNwze
	MF1Ob2+IG9PRm44AvmRWYI8wBfB3AHKoxoh8VqDyA5AjbJetqO4MTh6b1cc3qcz1
	0yqME1W30QtpsV/Y2LZYQ6TPjXYTCdc2RMuvTsuGBaTmmrP9PBY544tbeHGoyrZg
	JwYlBLwcXcskKdxKHqEimXDyIQjGCDLUrVxhXMKfbxe6f1tmklTrmJM9lufKASlG
	/vfzL75TXAk8umgR8xl8Qw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0hbvw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:30 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77SsNM2502752;
	Mon, 7 Dec 2026 08:02:30 GMT
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012068.outbound.protection.outlook.com [52.101.53.68])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdrerjw9v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:29 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jFC5dMKGMwb+LNJ4iSNijQvxWa2SMq6I+QPzuf8IFa6CndX8BfgjBlkRVZYiWAnlXbsYv2h8aRZBK4H395Wj2IRDO0cR0n1fNrRPj8AO320aFWfvRCoYHccfSNqhO/TJHq3KsFx9qKRVRotqzi51tIuhd5fmROtZKukwxcgDegn++6if0qbevN8UQT5NU76nJTYoRNyttHNvyPEnnupD3PrYkrG5OfpPOEYl95LEim0wLulhKPJhPMNEBjYUxagL9DJg4c/tr/P554DEXmkqb5U/LV7B8j8mUvSFpEjYPQsHjYSdKLnXEdDM4Fhv5lEwXxvJCABcjDnJ7gEyENfXUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dnObUjOMT7S2ztJHWd6p+sk0xM64t3TLkHAHcIiV4ow=;
 b=QFn0goS2OBDUtzD516hc8rKCdlybRn3qtqWbww1WQ6cgkANh+VWpy+GUjlMn4cZvduMkSkK2Z5uW+2IQY84tTXRgIajaXHLRXiC/9xamgpNSbht388NzLHK+BQ2fxWTmuFlEDFAUR8XXG8XrC8b1HyS5kuU1B90cJXiIjhQ9gFevSXrPHJXcmyZeHbiDQtj1q7FbHboZmoOUj01nmo6HFNArFoE/KDXAzgePRs7YIbIA+e/tx4apjiEnrtexMjVtKcBzKnSSmc2SsGOWzKoLypP7Q9nntfZTuv5xDkdgfrFtK2VOaojYs9NCPYTBQ6b5aVezlOFxTX8gVfMJ7LUy2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dnObUjOMT7S2ztJHWd6p+sk0xM64t3TLkHAHcIiV4ow=;
 b=i8508IQGIZtlRykJoznRPzEpaWRbqEsyoA4zl81j8umzxFuKq8eWUGGKV0kMdxX0ND08Kn9KVQSsUTJ84dDiMmq5J48Qz+1axn9/mEBXV2e41dU4Lg0g/nfLn9M1xzYNm1bYLe85JLJvv62e5RsAwJXl4TwFzZadd3FXOYJu9Sg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:02:28 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:02:28 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 11/12] ocfs2: exclude holes from the xattr bucket's name/value length
Date: Mon,  7 Dec 2026 13:31:22 +0530
Message-ID: <b1d3884447550b0954ba772207e6d1bae79693ae.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0151.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26::6) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 51ddd98a-dd52-4b9a-9123-08df54386fae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026135527099003|261026140227099003|261026121527099003|261026130827099003|261022115727099003|261022113327099003|261028144727099003|261022105027099003|261022075727099003|261021133027099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	3HcQghldq8E+jC97KfROOi5YLjenGWdbFq7roo8cH/esbIxhLNitw6EtwCF3/BA7djiD14oprgrHVzccQpoWFlncMe3rEAUKQUoVbfqq7a/QjGyKLGbelyaTXhEReZ1ef+Mjqm/eAoSg+CPZ23eF3wlauU11ZUDDGOeg8+ru77mU7tEhrGfCEq/zEDzFLMC+zr76Sd42wORLvZm2JpYyUOIiYJkwwudmYtRYPD+FSIK8+/1CHM7GxKGILgN46+zsNBamoaFaK1hnjxXnLbqmOZvd8CxHQ0zD6JmtU2X/JdGYUpeqe/gdAGUKPdo39LHvP1XfjP8Um8CznAyF29Qazu/rVYi+2wP10weJtn4vkMrdypdcapCfJpU3YqZck+9NyE3dIzTNpYz8VWAHkwAX4MBW6CZtBkNKRG/2pjgHIbrTmEuMTM2SaZ5Hx7Bmzq9MAMazhkBLnQVU/9bjeNrSADzGGCkbcCb/3Ye/SiiWE8uDv8IV+y02kK386+hkYWhoBMOuIkbrIk+HseF0Hf0MHeVPU+TUnFIaEvrHUfTQZ9iwerHUchf3pI7Tk0GdyXdFsaHW5ywz5+p+fI1BgT+ABrrauTgViymV7utILgly6+K8wuMmFwXU8bmMi7xLu7OBDLbG5XdeO93exdVMcQ2pO481r2Y0bFVrnFBrUmf18C0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026135527099003)(261026140227099003)(261026121527099003)(261026130827099003)(261022115727099003)(261022113327099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021133027099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DN+x8ptWsuHRZLfHO6X8qwBVUZoxI7ZEU8SrqnW/juGVGg3hLYJjqUCoUGZv?=
 =?us-ascii?Q?vOg4wyUSxg+fiDkCC3ij68g/Nzt7wJ/cEKeW7Lnl9enoD9Tr2AGHsbf0zEFk?=
 =?us-ascii?Q?UKWXyIqfwcaAR+lmlntaGEowIJ2CB5vL8R35NAauk08aMRyLxr+tR6Qrl3pu?=
 =?us-ascii?Q?3cn+91XPGr+8PVgq48bsFgAzI4ZwzFsqq2JX0PMzGVBzHQbuHeVNBif/Cyfe?=
 =?us-ascii?Q?/9xhhb7tKFU9iEQFnsfseVbEBPnscCeZs1MD/RpdxO3E+2WI68K4uGAYfcP3?=
 =?us-ascii?Q?8RjTbuTa5Bqj0d1glOq3p/ZeyXMhR/EOzeYynUIreqcgqRZUJJTRy4o5+R4u?=
 =?us-ascii?Q?0zZfz7jkb2FvWv+ptMA/C+ovMuEefalJgB0fZPS7pdjBNTsgfLCkG/0fnlv7?=
 =?us-ascii?Q?ITlsbtj3a8HI3lf5piNpFPbRgwkx2E5qGuuL59H5hrcaYJc+4ExMioaCHNNd?=
 =?us-ascii?Q?/jYfRJj5PYGHljhqECsu9gTfvndOb3/7stCoCDTAYAair8Ca+23Ci8T12fdw?=
 =?us-ascii?Q?48HKykZtkxqtDeYFKjAgngTUv8CsjREnOA/n6xyjoHJEBo8EQLKyOdazCNW1?=
 =?us-ascii?Q?wzf+0ZfodyJTeIAdAydy6Nfy/H+Rl+qWRj8eDTzosDbCRKYtKpJubgrtZOzQ?=
 =?us-ascii?Q?fBJ3pqit/vjlBhlRNusmi4a2JdyxjNpM/eL/LMshr6GBhrHVBHp/EFgA4SJ4?=
 =?us-ascii?Q?L2prieo7VGhRZnjw9oYgwCnv9dVLER0jzeumwcE1SCmKSX2YHtSEJayzKJV/?=
 =?us-ascii?Q?h0XyvcNo6ODrhNIdKrZCTaCwKpl2J6rtG7UreXVeEgWEPkMWxELk+d3rxldI?=
 =?us-ascii?Q?StB80EmhQwSWY0MmDpRj+rRq7Cpyqbxnm41RE+2Zth7yErCRiJvCo8yTX2rX?=
 =?us-ascii?Q?Qbs6zu6kYz8sVIpi43y8yl4HgfZHG35igPgWspIJl+sPHD7VcN7kwV0eRori?=
 =?us-ascii?Q?+g3suQdthAqtZU3+KD9OoB1Cdkl6AVnsEEH7cjEo9zftKmkhW+LmeyY3Hu4/?=
 =?us-ascii?Q?9E9jtCIqxY8pNEomA1Hu8bAWxh/8n23XhLeiyFXP6d1iZjv7jUOmmitNUwXy?=
 =?us-ascii?Q?8lxADLu+leCmT58J6xHZk4geoCcZf8SZ+aGsQthronaB00aT8aS1Var2BBXR?=
 =?us-ascii?Q?1GGxjgoIKwP1sF8fcH3VB718a2rQYgrLGGAXzDDtFw6CCEQn9Im/9yU2Y4fn?=
 =?us-ascii?Q?5w7zk6HwLzOsbi287aeFA1Q61J6+yerjbhCleStXr2urES7M8rAiXWh7t/HB?=
 =?us-ascii?Q?4E1fwP1rj10SjnbX66hjC2u1PKfs1Fj3diH/cyGgxR+t+CstmJb93LmMgKKe?=
 =?us-ascii?Q?u942qKFkVGJYHpHqETqPSPeqwjE2bRC20DX2M16vht+nVwYzYud8R0ykQ9wt?=
 =?us-ascii?Q?mlt/qZubW5bu5WQDrZA51FHNkRRNxtqJvjh+OCua2CRKGzONa4vjnrYAwDF8?=
 =?us-ascii?Q?oHJQp/07ELWVhENOuV+iuUNbvMU4+Uq7yxtqPKLOXpSit/FVA7NpzbpG6xNH?=
 =?us-ascii?Q?LRuDaua0g5FuAZRuOjKSWulLnOgVLVJvFCvYMq4ObCVfGmh6eWEkAxoFwg1D?=
 =?us-ascii?Q?TCs3GhDOwuheJdViIFGllcsemr1PJj1TjuiQ5vQDusH1wvUxyW0Q1L2BmAj7?=
 =?us-ascii?Q?tOrht6IF5YT9HyREXcuwwgWRKWRgbGYURDN8lcjs4Z0asAjVPHsBC9MNIi4/?=
 =?us-ascii?Q?g++FcXLR3enDyDE8/RMwH71V9pC/zpMUFszqRbj2REqlNQIRfus5Vja7tCq7?=
 =?us-ascii?Q?WFALlbgkyALbdkPiq2eeDCX1VC7VBR69GWu2M3r4JlN8XZuXKA4L2ShJ9ktz?=
X-MS-Exchange-AntiSpam-MessageData-1: UexrkOa0Okg5VQo5PvlvKqBGBtzx2TyAmLQ=
X-Exchange-RoutingPolicyChecked:
	RFDJFr24QOy0ZxI2xl6M+IK2z3B886f4JWkJh+O/BIaEYyAEexUqfbAoP8vGsJQGgvEohTzym4JMgLv9Q9eJXoLnjP5AyaF3ebUc7E2L7pzHwspxs2GUBcjKWefa/Z/xqisvArU+dHcLj1nGnuG3F+nVv3rQmir5xoXYWWN3WPd2s7n6aPHX4kdA8FbBrtN2ln/SoiE/Cneb2NaGiAW4HOvfamRMeMTOR/X4W2HROvZqffEdhoo/jpyrITQw449ZBOhzl5MMo5YyNLF74wKudIHvszYrOcteKhv+dtwAzxYtSyV9aKR0YZ7ejFG/tfpVD2mWxjGHtPrpdyC/H9UVJA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	FfTugdady4We85axsSZKGajUJPH35ps2M+IK8l6iwV2InAEew7EizEwqYfBs4H96ZkEXaOlrXH4RAEWH5SYJovpCulAG3KyycXWeK52s2cQJ4caavPKYiTXmyQE5AfHA6bNHWIR7WeJ6Ct8dEvQnsMWMPo/ECtp9evKWjYdkyUJrffuR6osJ0YCEiYLBy6Op9sKQ7wZ3+V9W2ACacDF7CxNFT+xiCLOvVAjYWE2A0FiF7SK/Dm1FFSHn/pY6Gb8InM+Hl2MhSXzFT2/NuHbcKEYWYQRfVU7pYkutV2qZbQLWtaqtQuBFFJXTDZ5DVuG7QgBmr2NJOyXzzBWv38v6QVci7Q1Tkx8xwb/UqnDBOFzqOukQk1GoEwiGzwGksME1mPAsFmbL2R2TMkBW/ZsmwiUeKhlg3sQQ/Q4xNqnisaSy5eMuEV11z3KiYc2QqNuQCW2+VE3dTJj+0YE4BoKx9Bkn1trs/EqaEiP/T7tlRUgjFfhcB5F/dPhZ/+5j/Bdr8jZ2lAIhAr7uhBHLDRfCIdRcMov4AkgreoRvpvDbAHRO6N5aA5eYGKVJWJ2zENVoYma3awvHoSC+Qcu7V8ISFfNw+NGCQ3TGl385+2T5w3M=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51ddd98a-dd52-4b9a-9123-08df54386fae
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:02:28.3713
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Spgge8AIQKsEZUQJeqz+Kq4qjz6gomZvgsSE+zaNC6QBv7PPJfurl26bbtp1Dx/+YIZoR3ntTyCfHyLT67u5fTmZyT+yHJahgMK+jn33fUw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 malwarescore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 mlxscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX7oRh7iv/fq4B
 cmQ+fXhFJgTP6hCGiTaNOpOI5WXYUQOaVuCWsUPCMizJOBUkWKYmwU7h7c6JEwvuE4fWtYqbIEI
 U3VLwqntWzN3QjfTRsvhtv2VRpqdF/pNnUH56oa4DXiwChRSq2TP
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b166816 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=PVQuu1JMX3QSB-OXObEA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-GUID: L8TX5L49rAzj7uAJphFfBX2dxdR6mK-b
X-Proofpoint-ORIG-GUID: L8TX5L49rAzj7uAJphFfBX2dxdR6mK-b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX3jw0HdtHCNTi
 a6yfppev9UnlZ8Uas05ez1phHnC/bUCzdajkGxFAjtu3HKjVURWXhFtbbNSl+pkGV8JCK2mlBAX
 gqKL1n3zglOrbxg3d04qv0H0UKcgJOBHx4eVOMpYjyONsCF10Y/wkhDRtxECjLZYxmTFHC3VTUq
 Ts/pChUfCwUeYvnxXvET8D+Uk6snvp019NU63l2DLPglH10cdYmO7PLFtJijCaUgFgy8j7e3NYA
 CyEqLadP8miIYJJI6xow2mapGfB3GlWFFbOTHwIWFOLHW7aYqEDvCTMENUkC7NuqJeXgLTriMzA
 M3ytb9bqQmGadzpomrsMot+JYrdIcO7JXJU/X3Qmjn2HZaQ05ojc/gPq2Sm0G5IIeRnpRe5WY3H
 xBKmNMxhUNsQEukLQvJpmxrch69oLcpnxAeZcautCJPdakTpWKCU0b2GdjNXSMJ0cJ7Ln7Qq7KQ
 amWWXCzpoo0WB8uBpx1X7J/b66SUp44WbGB9Qw3Q=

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
index 534aa0ffc5d3..0bc6517841e5 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4784,7 +4784,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 {
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
-	u16 offset, size, off_change;
+	u16 offset, size, off_change, name_value_len = 0;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4827,7 +4827,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	/* Init new header now. */
 	xh->xh_count = xb_xh->xh_count;
 	xh->xh_num_buckets = cpu_to_le16(1);
-	xh->xh_name_value_len = cpu_to_le16(size);
 	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
 
 	/* copy all the entries. */
@@ -4836,11 +4835,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	size = count * sizeof(struct ocfs2_xattr_entry);
 	memcpy(target + offset, (char *)xb_xh + offset, size);
 
-	/* Change the xe offset for all the xe because of the move. */
+	/**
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

