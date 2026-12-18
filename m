Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582794;
	b=GQYs8dQyIntxK00x0tV8ICsulJJ2NFUdq2nc6C02BN6fBXT/+tjHRl2csQSL6qGHTVWt
	 /QuDjuzg3josYTcnbLHBtww14Upup+lKPkTOWSc7UZ4WEi+aiSSSrY6sZeZI/PJ87mi2R
	 CerrkiurGvENMlShVIde+OMaZzw12Gbi/0tMxE/mQGyFyyyvHbCtLio1yrDs2Sy3kAUM6
	 fdFPcNER3JXeunkBt9QQCQ9qYyN+0X5tOzPB40Tw7QXnQLasMXv4wb1kMURNNuh4RWycf
	 B40w6veZTxDZgnQET7Px2unTQuRY7tNxeCNJQSELAvYM3CSBLSTNwoSDX7AQRRaVQ2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582794;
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
	bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=;
	b=PF8RdiD1gAq7Coz0uTXZBM2+RDeGMStSUuomR37z73vwV6tgJo9XvZZKSTaFV1p+/VXA
	 KfkRjxP2L8Y9OPSKQOvTB9F0s7t6kN+6fh1tE3FT+ECLJmYPtRCS4ykib4DIPz/O8P8W/
	 Xdd8xsHNqDaeIvN2H5DBfw/xLUeKvfbS2V2Bx42PUZx/1lqlGakoW5e6uhQKNomeuV1BV
	 TrhhCFZYqVZqvycsGEZY8NnpX4jagATxjgxqxWttdu/g5YBVwUNzYKwry2hcbJiQzUP0Z
	 Nuq9ISccd5odwUtl8GJYH7Psh6piShs76Vrk+R2Zmd6toumH3u1wsxqG0YbHEmGZaJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=S2NhKdZ3;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=p0MyyR8t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EB2606A337
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EB2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=S2NhKdZ3;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=p0MyyR8t
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLW1rS272214;
	Fri, 18 Dec 2026 08:33:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=; b=
	S2NhKdZ3yB5Y741uX1r6Db49is8jUcyZh0yyTWIf4L+ogrCuC5Bo1hSkVD/6X/Eu
	Ws5XhNKkL+/8eZUKfJvKZ7bB5boWOAPYVpZrA17w6TVc5+/fIy/ZCRGimKUME7dZ
	9OW9fk66GcfzIt3atNKt7wxzvzuGjXFWjUIbpQgbR9fjSUpskgFrdKuJGUmozHJ3
	i0aegBPOe2XfFMlvQwIAZN4GwYFjepBeQNo2iJz7ToJL6QzUu+30hZDEpzl+hIl2
	XEdTNcHv6GrorrqmzkackZ26lkQUAyQtHTM9ENieWfDwMLOag6Yfk8IDwhW7eVAN
	631g3fWpdfWaBj8uf66I0g==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbsxvq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:06 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8KDxj108977;
	Fri, 18 Dec 2026 08:33:06 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0nd9bya-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:06 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTLZuHakmB8wWe3g1Mg5GRKRJs6fXzG3M2wISHqs2wSm5zDHfqDQfSnpc0Wk3nF+pqmVgxmTy94Rdpr3HxaizvtQczSZaig9IrcO81BsVCur9urMxy0xJ7Dp8vjnO98e2orAE99DLntFp7TfrNaqaThvL3j10jIdjMGHmKFBRePXVDl4R4EVT76nfyjOjCjS6CQZkR7ZJMD5VrjPv3jcl6CpepChoXw8vIbrNhMFQPomf+ReJfo7QR2rxbq2/qSPtxNH0Qc5X4U3qgqOyd0fh4eZIBEkUVPic6ZYXrw0soY6Oreg675tX0p0IzJWxbbm4OQVBQTyk1hvO0HsPnhXgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=;
 b=JJlT7emoafl4MdGEmx352riWKc4qN6eSEN8lcio9ijg32QjKBKeWG4L3Cty7h6OW3lS//q56lTdkgaVGvKcF7IYi/EH116cqGefpHUT+ZHbH51t6SP061r4yZhRJr7ZqeIzg9DVQl/cahsyZuCepzx3q9f8pO8lXYqj0Aaayz43xTDshmv4+jT3ABcq/VTSo7/pkBtMJWEynnRHyhxDbmmdUqW5JgMgSh6dVcfLq4nUo+YhvaXpma/rnYpylfCpnWze6GYZmlOsL1hbeqzct+5f9NAFSDjhTrehXgd6oyPPeT8GufZbu15dfoipWhgjx2mZZINwantPezRaS9vSt/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=;
 b=p0MyyR8tDKlREF6jqnFTz16xmfd9+PwzMMoFLLIWUUkb1I/sI9Lyj6/5sn3l0Tody//TdmvhRN57BoVcJ3kwloisuewD58UjCJB6W5tUuN68uH+QqF1/BLh0yc8hGmzKH9bqkMal723cZGNbdzjd1Ul9i+MuODngWFnktuhS5p0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:03 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:03 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 03/12] ocfs2: reject xattr bucket entries that overlap the header
Date: Fri, 18 Dec 2026 14:02:31 +0530
Message-ID: <5cdcbc7e86e2708c1e02058fd66c8749d7a382fd.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0222.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:ea::12) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 71c42ab4-8d96-4e86-39ca-08df5ce18844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	WyjrTtxuKh7dR8xPHLZS90FrfU4C1dWJtZG1XWpX2J6fhXeJwSG2OwZ7DJOFjdGU5aW5/oMaaW7fvkXV1R14dl0UcWrKFhaNH43iVlcsOAtlajrV9YdHPzpG3Yjmfau8pmuPzcOFVwWcj6gXCh+XegQuWJaBIIkRrESkjHj/0PEjhzt0VuJrwJt95xCp8+/M/eaMGugU95Frv44p85gtHMDAxWfVFDQRMqqTEYVeAcLYlAFRnEMovnx2W8CA+VXVcH7JcvqlPgX46qU7m+RZsGUrbZcnR1lDCR1BfEcVFhVTF+ayUv194YuWIK+5H4IsKIZaWFFYS2IJgKoAvD08shLl9pPT669O635C+uHf8i8wI2Shm5x25kzZf6UbN+dR4yPyX++QbhXP+OdX9W4bPUpAEyC6yVxZysoawBBKooDRtGcQyFNvdqCPYXZRf7HA+cOQlfeeR6eNMItBQ6HSlo7V1+z8Qn47JoLCghrfrS6Q4Zcx/MRpuvTTqEBEw5PuoqNV3waYXBFY5RJBCzpexOD154b0yfHrRbgfD6C0zrf8Grea4Ql/dbD6oDqe4iYVGmMZLwiDag/7X4FzxFqY4ayMElM2lxtvDzNvXm9OE8M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8HgwT2Cz7mOBK9CT/FS/oUIRBNAChhP5zxG8OVkI2G6mKxeAjiRQyCpeifHG?=
 =?us-ascii?Q?yl2zKcsz1njkonRaEIUeU28sJcp8dcCQ/U8bP7+wdXVAiFQRWwNZH2kdtiTc?=
 =?us-ascii?Q?iNy/F4vRZAyNll/qiLAEK9asLoC2nbwdfKwr34+9F3czLEkBiGlpJgouzH9S?=
 =?us-ascii?Q?GKJIGrFdAthtTYavvjouY+B2eg2T3TRq+fM87cuKhNoFjKuLvQLt/u0buyIm?=
 =?us-ascii?Q?NdQ169/814p1qtl7NvODQh1J6mxwIE/gChpjZJWRNCkCMyzNIyJSwfSOlMwn?=
 =?us-ascii?Q?BSf4TMHk/ouQyMxGHydJrqlQZimtnM7M9mwIgXtNYLQg5h/szKR6A0Vifoyz?=
 =?us-ascii?Q?LXSXvZMKERuLHBP0h+vd7vaYS1nDpv1m7JZ/cPA3lFnu78kXf9W+zAC55Ftu?=
 =?us-ascii?Q?ng42Nmsop2KVm1jc1qmXLgdDVXGGJ1Nyz3J3E8qDnEJAc5eYyxv+5tJz/kwm?=
 =?us-ascii?Q?gwUQrf3mSpMjaeAMitLz2+UAdgOIgj4rqGoxFzcAGtE+1hSr+L1kJF1A6WKk?=
 =?us-ascii?Q?Ng+XQsGrkasJtiOyxEec3gsA2RL3WWoF16Cr9KGwkflT3qStqVmUTK4DBVCe?=
 =?us-ascii?Q?FkU+c7OnZXRW8242v8VvMmWVqG1aLTjOf9R9FILXvyf6RceZ/ANSF0v/qsXe?=
 =?us-ascii?Q?HFSSN593oWFlm9HeK83NYeR4NfXcmM8EO/pMdvIf33nvLgY0C2PJ/GAtQagT?=
 =?us-ascii?Q?sSdHVOxhHz410CF7BoKOfEEmir3WN32jYQIZ7HR/oZ9DVhKilzrfJc/N+bVK?=
 =?us-ascii?Q?hAp8oPS/Bvyv2ZNLG17x5MtTTQJCFxyyf+/NZW8EeELth2Iko6j8/CNL4+jz?=
 =?us-ascii?Q?s/o2OhF9JPHGdEQ3isZJwnPse7da9JSeVAa0YV73ApdVHQDmFF3todppwBVL?=
 =?us-ascii?Q?3FJnL+Fy5sM8ssP03IJJtojlG31W1k4xWX6/WU/+6E9AMsVakxbRcTcSZxWz?=
 =?us-ascii?Q?CN+I2pqM2dhCocdLq7YR/iIGret/0ctKnrAPaEnuVKRR39trmG6uIwtpTmEk?=
 =?us-ascii?Q?+TXGKQnh5fOB0TL29G8mAti4BHv5gqZYSxPc03QELn13ueW1JtG3MjJchQ8R?=
 =?us-ascii?Q?O5Sd5701tGRN/W7nb1IRV5HNr1Ey7ln8Lt+0LhH1RdTguA+BjKgL947VWS65?=
 =?us-ascii?Q?3nomb7gyaQFnGbtMNmIuaiJH88oDtQXISgZX/1J6XVBZrZbl3fkoAaIx9fvV?=
 =?us-ascii?Q?Ck/CX6Q0byQK1l/Dkkx+ErBaxiHiSy0CZO0+x9PGWzHTj0EcuKrxU1sPy66o?=
 =?us-ascii?Q?KjaOOtGbZiUF8EtvhtxWDvKNfpw5RXN7//Nyb7XTBrMZK8iyEPte3f16R7QK?=
 =?us-ascii?Q?AsfofzyvHUN4p37p+tXBtqCJxzAObe7h5IQSUzPxsgFC+nxSYxOCi73HETrZ?=
 =?us-ascii?Q?YXXACM3GsCPVCiVaxYmj70Yk2XyefnVZSACbSYBRpckV0aacBGuQn0kWRFKM?=
 =?us-ascii?Q?YCP9Ys1bzX9Vq2SXsNi8dbKUn1BEOo6kKvC8LG1KR2WRMY5bMMeSwMqMTXr7?=
 =?us-ascii?Q?FFIXJUzKEqIT7GoBhhQ1XTHDzQvYxMNVXTkI8/3e4aHmeZkLOG38GCFm6dYw?=
 =?us-ascii?Q?NbQZUkNk5dCGE/0n2u6zj/SstdCuD3zE05dlE43x/MGMx6zzw34ygXyDVKf6?=
 =?us-ascii?Q?9kIg0nw5LZQ69sSYqSpuCzZnxUsn7hJRbvrukJcJYR1WccGvJ8/eAQKR2sze?=
 =?us-ascii?Q?Gb/EBmbZub6pCdK36KIc7rNYr7hnM0+bs9nFRDvowxIezrOUobMjqylm08mL?=
 =?us-ascii?Q?YXPszD8qfHftAkGXmk/7wPghuWDA8HAimgrCTPKwqkaw93wRr2KqADw8wf6g?=
X-MS-Exchange-AntiSpam-MessageData-1: R/Hwl8gZ278PX5B9Y+0iV0CwO7m9ISLskV4=
X-Exchange-RoutingPolicyChecked:
	McClWPxYsE44Fpb376W4UzbC88BfPDdAGzn4uDjSu+3jRtaYMvkP3lMNwZuoSvsJfmsILthgqPzjXxMiu1DiqiilZPj0e40odS0fIi65DCIZOFa/NCWQvRPHqJctbjWR4CQm/gzs9BS8/sfEBtrZqBgSeYRy29SpTs8ulvgruz7jIcWFCa4jnW+6fC2TSFN3wzFm0zrfRTPwTC20Hy6rhbbbjaCrwNEGJfGzdboTws0jmFqyi8wq3jfQLOdXpvETQ7K+nsF25Bdc4TAotpnuhPltQU8lMtRDgbqOfC9xMg3g501Mbu0hi7Llgub7xfUGBNJLSGWr1HCerMBtYrl0UQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	IXPj3/Y1z+uwZI6Av9XAkX+DFsIQmmOs8GrIutd04N2JrHvNETqPkBGqqDQ0RTI7Zz9eZOIM1RVvH96RoABec4PPpjS/c+84WVaDFvw6sAAzWU0rqptbaEQ2ten8dtVYAAg7pAGJIl2zmt3K4LYFE0eCR/0n3wPahyXD6xrgc/j+wNi/olFa9YapvWeMX0FGuS/wp6o+0J0mNDFQrmHrdO86kkTt6uuCNrAorgfHIAPShamlAZ1BwxJ5340jvoOtFyjUHK+yFa/gAtJCSSPA8GTq9h8QsJlrSnFH8Ei/lWH0g4/W0DVRC+E4zLfRMhwVbrCnnxN6Zw+0SSTHTE13xXt7qYregLqXd75vyuY6gYL2Pm8be4jTbEdum9yumzm6dxEnwxWl9Xl3SqIbPlS3X4/zM3A2jXApm9SQUyv1nfFuY4Sm2VQlYHThdDjm77m1pI/H5NUbk7NKTwqpBolGiFO06xdwbjC7UyVf3/9Vx3tpzt5FRdnIEKZI63XLHZaUG8wFvfWSOdYkPSVztDstl+pCqSGOopnfJ9qV3ChIqSiYlC4Wc1Rm3Vpdb2M43WQ38+IpFPJiNAA6wEOrfgpQZmIJMldHdFUBVQmC2o3TCS4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71c42ab4-8d96-4e86-39ca-08df5ce18844
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:03.4535
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d5yl6eN1t0CyXa3z8N09GHC5zvEX4QrWvLRX7cGRtZv6KgM+noZcGd8K42prrOyduoHMxtmEWHpQr8o80QgcuxAvHVmAhE4OpLb+BkPyrwM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 malwarescore=0 adultscore=0
 bulkscore=0 phishscore=0 mlxscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: UR-d6YFN3ko9BO7sfHk0HxW2i155Gccn
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b24efc2 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=w7RSh8BcLZZv001Tw8EA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxhIHKNbJeGXB
 9xfriddlIQffSJLhWeGeNevPxIyCta/jK7H5WwzKvtwuaQW3qaUR8JQUMFV1/t1ICZOA7AfvJoW
 Uo04y5fop/Y72dx9CSSFEGq5IWesuRiPVrSoSeOYa5bNtdPxLQQd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX4fGvtr7xKHa/
 aCvzRX4qjN/GnmvwwpWcp0B0+RMjxFDSZMIgqByOX/fuNGFreoria+pdxFmdr1768n84oynEZOo
 Ap70ZfZQdKyFtHZsoww6+/MLBpsbIOP9vCYyR2ZnJyP/Q8m7FycR3GpQ21lCgWDOMM9pp8MdOTP
 AoKM1f4/e6JLhCi4+jiJD1yKQsSwK/TgVg3+Ks8SpRlWNNetUZ0rQAp5GhxgRgNh0KOhF3348jE
 PjRnon2j10TtCpzpgZMPGZa9OJRHIZGuph2LWNSYkWDlptvlqgASwe32FdoYCfMvVaY68Uw6oSa
 Qpp0hIHOWCSYBDmYLs7PuHLn8hD1Mx2NBEqlrZbaeTL8LSKn+1XbRRMo2GeiSNssrFGjre4m+fb
 b+RvFH0h83ChGibvW/MnV/Ru9Cf+nDM7Ytk4uTd1Z21XgCsg/lrHP/0NWEv3Mqk/aNtn8EGC+eF
 4AowO93+8bpqs5zevCg==
X-Proofpoint-GUID: UR-d6YFN3ko9BO7sfHk0HxW2i155Gccn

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
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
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

