Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458166;
	b=RAZAL5dkGmOOCbimnj0VZytEqLy5MkE+vCchbN5e3UyP+nAf9dZiv1nDDo2aVRBLwav+
	 r4dYQOyhQqzHpwqe1aXyvli37XppIkAXQbHUApVKepM/w+z9vCj3BWuFTOTVNowofZvnS
	 Hb/X1Rb7lS3h+IJ1cL5UOZaT5AjFtV+ESM9eHRVJU89ohhCURWSeOARRJIaz+zi6GMNOt
	 YEHZ6icrzrT25nlZHg2bfYXcYaXKQiRb606keiv0drOCyQ/PQkkG1Hj0Tc/BbEn0rgec8
	 jCKTnfrWoxlPKhmSlaqW0NLEesHgeoSnZEkQUT7r7hd8KKm9sT3jagBOWUsppolJKAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458166;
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
	bh=7ftOVfrOXuMkQPyDaooa0SU+HZrUhoWmcBxw2VzSfV4=;
	b=Tv+9XzzP3lx7KI99zFYJZuA62No1mJayAsXJ9lu64IbK1Y6HlZAsd9qNY8kOh3fwBapn
	 0I75XdhGFCvFaOkzYjPGj0qu+dGCE1CqqeDTEUA6KSbIasDjxFrSvHzu/xPNipdyWT3fA
	 82lMbgshIXbikHgOJlKanRQjNCQytDqds3neyys07Yl13qlHoykd4Or5fHm7YFI3z8c2b
	 LWwIssVllYI+ZdttzQf/WhEVYdej5wimT1aqs5O6eXuyGkwzuZv1tP0qEYYrAppnZwh4K
	 jU5tXJbxuG4dgIuxX/0f4G9AWQtdcr9iN1KlnkqZ7SdR0s4rCbHjYB45U/Y8FlXtOlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Gr5hLhXv;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=p6uy7ZI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED881606A322;
	Sat,  5 Dec 2026 08:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED881606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Gr5hLhXv;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=p6uy7ZI1
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57xoxi696414;
	Sat, 5 Dec 2026 08:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=7ftOVfrOXuMkQPyDaooa0SU+HZrUhoWmcBxw2VzSfV4=; b=
	Gr5hLhXvgaly0rsIuwaD8b0CzpWxgGDQ5ucrKhXBspOIfrlg3bD+M8Gm2kNInJhG
	kr1cq+2nuC5vm6+JfmrqStGbRfoLvpA0DeXvLAeRrt9s8AFfy6IY40yXfEhpbgOw
	5zj4QteOl4olpXorntZTGvVRYDSVPa7NRY32yYH8XhM1Gd+krXhF8uQLq3n5paUG
	G0RnbK2VtwF40MCsVTEHxW3vnISbJeXhJc5GCuUhJTEhLWckYi3nnZxT6bsO5ybT
	ot2Mr6oZVfPkXwiAXS9bggAqaac7KgAxNWo6IM5DM7E/W7oAiybOzhmzphlXnRcU
	uySnesOMA3YDRZ7/mc4T0Q==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a853j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:13 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55E4i32420895;
	Sat, 5 Dec 2026 08:09:13 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010046.outbound.protection.outlook.com [52.101.85.46])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jc928e2h9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tw1FFCWsT4KSOk2TYG1/itMef7yVcvAfcw4/JxpqFhzMJBmeDSWYhh56lLFO10acQXmGRVCluI7KQRsPoilfSganZ50YQsG9Ey9ije+HFqzEqET6PuSIAd8pIncG1vbNLwsYBeeqCjOVuUSX3URPT4awoE+FVz4mXnGYiRGgKcSaBBtKijOr021bL32I8NDI27Jiws5to/z3+43hr9yZOxYL+fysXssvqZ+NCY5w0pfiKV00FVwdhIkLDil1y7Ex2esE38u4ObfV1OgUrGLSeub/zg/1Vw9wgMm/asr3suwShRHmM14FDl19p3vSJv0Mw2apCzXTSO/ELTIkRefuIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ftOVfrOXuMkQPyDaooa0SU+HZrUhoWmcBxw2VzSfV4=;
 b=enUXbzw099lYT54XO8DNyU/rWjmQK/VL5SJ0Hq3k0iPvCC1DuVpoh7zSiyLNg90VZlnx5c8sidxLWHZjebYMGAWsyAk6ETBCLVKJ6lm2GmtGQIADrFTyaljhsbqmgiBMfj28yXWSU8ZKiIu076v/9x4W/iIY+jeRzCP/1jNyrfKbVt8R8psra0wv9VHaMUbW5Dz6EJ1Hlx3nYEJAvwRidlb8E7eS1Jb3KRb6IOVRPut9IA9O3JUsUWpbgz2CGzlJEMufzi7N5NNoBwwWlhXNJO9vFFDrK5E1bVvM6UC4N2xG3/ZaTzdfcCeAo4sprh5oe67hiuiMdbSll5OlTVrCjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ftOVfrOXuMkQPyDaooa0SU+HZrUhoWmcBxw2VzSfV4=;
 b=p6uy7ZI1AeIUefBN4rX4pTuWCasxfy0V8i3XWraQCT7EpGl9eveiYa7XvjTI/SQCCrNOU5E5p9/AvgMqB/f6CyW2cZIPsjBxDwuslWIlxfIkRhfLIp/QNe/GH34xMv2WlZPv6O3n/pP19pfkfm6oSy4w4AMcOYFoBPhA3hKPaw8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:10 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:07 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 0/9] Sashiko inspired OCFS2 fixes
Date: Sat,  5 Dec 2026 13:38:50 +0530
Message-ID: <cover.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-249784@kernel.org>
References: <sashiko-outbox-249784@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0148.apcprd02.prod.outlook.com (2603:1096:4:c9::9)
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
X-MS-Office365-Filtering-Correlation-Id: 1c7c5a4e-ed08-4220-2ab7-08df52a708f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	bEB/6Hi/Ga8yCsOQnuetS1WMTnWxPSEZwwq3yFzNflE8HXfFUlvayeAWD9QzY7LL2el3eI4cOpIjSlj/sbfeFzIDGqb58/BGGfDhbJJwByeiDoULXuZUt3HR6CqeY/B//hok5H7LiLmc9dtSHoLMzEODj3031HBq59853MPCRJIOsdxs1Av2SfRKCwaYTUkSg0ZNTxB34U/SZThT2Uvo3x/OjdxTzKRws2pz5j9z/St7BnE/h6xVMvlpgxn7OJi8QpDXKhFY1mJRbhNNsqk3JSUxNamQKFxJowM3o5AnC0ETgoQQkE+NeC+3/iF9OLDx/dhe0blU6Oojqiz8cuRcqR7D5Sl97S5VaANSPEef1hSyUHsffLMZn+oBzAz0K1pUJSWc9RYFS8he/dwIoY1h/tWFfcrEzoM6a0Z1gVJEr5uE5VhNCwKijnY1uUIX6HNUjx1svT/2baiKWi/ikZa8ovYpLU/iSHyQfQDoyxYxdE2LYs4s3X31/R1DEecctxlNhiZoJrXfBwnlvj1My17kPBdQVM3v0myEGh1iAlMFZ2uRKvp939RHU6kIoDqMhN1hRDQ4B737axT94f6N7guMYSZvHeLRxyEC2QQkAijpCofcp2DITiWhu2MKhjaJcUH3kRJBJq3A7rWego3R9D1xtn4rd5IVGdzCUXA7Ua+IVQY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KbaYG03Q4xU6G+/kcVaOdW90ty+H84kdoDK9QYgSp2W2tKxaFLI2mSJJdWeD?=
 =?us-ascii?Q?THfcsCrRO9ilvAYvzl6+T4+wVv37chzNUO3TS2RXAPiRVWHBrZGM7Qa37Ek0?=
 =?us-ascii?Q?eU27jaXuBXZDc9gIo5YDM4KrrwbJrVIL41H9hoQDfzMH/L2CWxo9d02+83A+?=
 =?us-ascii?Q?vDaeFfJs0dVlbculoylnPGd3okepY2k5Ww6JVt/bKis5Kredu4qq8J9R1ob2?=
 =?us-ascii?Q?vpIcuDUzXwWsbgBxjTeZfbb9liCxLZd81dqE+jeplCdT8DRD100KRiolzjOi?=
 =?us-ascii?Q?4EwiEIVOBM5vIJRN/uOtEGtoDw2P98PDw6tD8Kyjac7JrtcY00HtFR84ssD8?=
 =?us-ascii?Q?TEEg5HsUTXjM6MkmIarl1rlWRVIzzyjOLUo8uBONuJE9vwNfGOERDdoe5L75?=
 =?us-ascii?Q?So+/sDFE+60fbgRAgIh6Cs5OCkOeGgG8py3KFmXqZUtVsO1l+TU2TyJRgKNb?=
 =?us-ascii?Q?xmpG1LAOA/0JA4LCIbWieiVfS8ehfCqF2hT2xeWDyUGZJbqqFN7bjEAULmg0?=
 =?us-ascii?Q?H0GsMEnX1MnwINkJ4wjcHblr4E/n3F49uY2iBMdsoe0TMa7J25svCHzV0BxX?=
 =?us-ascii?Q?oEtvLIPTdrSdEv/6sO/LQ9fy0zL8aJQ81KGJRPrzg76BKmeaEn/b7SQaqxou?=
 =?us-ascii?Q?0HYfGl2NDGL0Qoe8diaEA9/IJXPRYohGk4XSi78Df+zkBSrAcWp1NluKaV4J?=
 =?us-ascii?Q?t0gnDnEFUTr6Ug1ZpXJP1lomUzmEhwgwZWoi1gwdSZ6EvU0BXyiabg3oxfNB?=
 =?us-ascii?Q?RfCJkEGhu2gSenK9/jiCV/vUBqjLO42IN8FwLaE3zKnzBF7W0kidf/JAuixA?=
 =?us-ascii?Q?Rkd6fskQShBE/0pKR+xnBLOV97H5a/4ZP1RQpWoHs2KyQVX9zk/+b0GuPIlP?=
 =?us-ascii?Q?ozNyMw9z8SJkQ4Y9rAVnURUVBKivk6/ovbxFKRYChC5rTYdmg78nSiXpAMcW?=
 =?us-ascii?Q?tQCl75kXfqMP6zQP4320AYs6x/R5RnPLSXKxlL6yNYrXX5oJ2onJzvWiyV+y?=
 =?us-ascii?Q?A/e1lABfhINhA1ogfo677+se12zGgMUfbh5rLnrSO0n8V7UsrtL6W+LT4gom?=
 =?us-ascii?Q?RteRCoHkuyqOqVsgMj0mOxGL+xXYnOsgjCU4hypTG6LN4b5wUXZO432ZpIKC?=
 =?us-ascii?Q?PQho3+tzMsgh6VfQo9YPt0V3T6YucvYEJAA61/7wV3IY9blCs1vAzFr5GNL9?=
 =?us-ascii?Q?+7x/EDuelU9yl4t8ub1FrD+mMkYNh/PmvixMnwdr/NnK8zQYkAjbAR+yjrdH?=
 =?us-ascii?Q?c7mLko8CfzqzRFKBy+w/UtwyWfuyc/mPjh0YnqlTvMw0shr/wUIzfobhypvk?=
 =?us-ascii?Q?Y5QihXX5qouKbRhorLrZLQjzFZahp0uJp6Noge7L5kB5HrrJJ3pmnlOWaCNU?=
 =?us-ascii?Q?sNCDIRAgfw/N9fjbuyebGsP5EMCdo3JZTmc2uwdB23fS0gf+uJiikr6MgIbw?=
 =?us-ascii?Q?KsYjqtM7f2j4MSyx6Mfq3P4Y/e0eQGXoc2b+NkLkS8D2GDvoRf/s+EM7dL2R?=
 =?us-ascii?Q?VbA8vi1A6/xo6NKueWLZvdA/MU77is9x4LqQnHIxhJ9zsFZWFSqgn3stPkM2?=
 =?us-ascii?Q?XzY8zPtyucku+ObXgsTvhLK7PJSxsyBsISln0ZHY0RgVvWxC6KYWvFa0NXB9?=
 =?us-ascii?Q?inTt2nRRhc670uoWmIH1QVflEcuLv+zxKGRB8hDMLnAcsJQnzRnOcjWoS0MB?=
 =?us-ascii?Q?0d7OGycyeJHwuOGhmtth2BHIzyoK+SoMrYixy7XEkBh3fZinYJACxk3TFa1U?=
 =?us-ascii?Q?VqcLhKw/cGGV/WlSyV1Q3852AE07TEo2iIbs23rHtm8kkxjESmfCQ2lJDN2a?=
X-MS-Exchange-AntiSpam-MessageData-1: 9QTfI+NdoCLLS7dN/SGgbRpnquSOqXq1qvY=
X-Exchange-RoutingPolicyChecked:
	B6GQlEh1AyBTeFbqz7Jj/uzLgnHHUMAHQY/YCoXhjfJpSo5DGC1izLJwAgZXQxikzybtJklxp3YHhBWAgY2Ppa1sEbcQf+Nh0w9YHROjPiy52RD+up4U4fLQx7eVhxN7kGfJHho1Zdfxdvg3nf1ZrraafgVuwXE8Seb/dfib0zeYC4AvVNkTzj0WueshtnD83B5kmdWMM8emynLpHtoluKkU4yV69600LjaIkLO7De+e/mekxVIYnX/qe819j27woo3AUuZAINwkNuV3+Y2QiRFlFg4s9gpdx2EuOKbw315QW5rVCAU3O/X4Q2S4WQySkuej0P5488OrqeDCyXcvsA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	kKLiqbJh76+daXs3agovlaq77A5D0mhnhKBV6Eh88KRNi2iLfHz15NYzH2HG6ylB4s5XYyA4qmdxr1KK5ghuNq+cQVIvocQX11tFuOI8zdzc8WW0zg6xByQfAFh9YO600JOhN9ebmSrOJj/jGpVG2rBiz9Ji2dIsZrG7enKlpYeM3DHcaIo7rJhlkIbWbW8XHQqH3qgb2xI0KShoKMKMbYonNDipGRBdQBErY9akOFX1BBePkAUbcFbKWryptxP0EiM3QzqjXpIivwbn/QnYDd762dve4imbYjCh+ueREzMQzHvad8TqDl4+oZ4fct//wZPI/cx/Wpxk1BZ/P9dsN3k3+RgDUv2qCDhpNTJk7vmLXK272DwOVxyMYDTcfQSFaDo5v74QrOd5NpMqDEFJApqnhx79eDq4XxAl8TKPm+Mk0PW//It0AkD5+tsa4pkx4w+Ov1o+xJT31hJlzcknNc4H4Px7BL95Iy7HOoHTEfzZWkrrpF6ieGCHGvkTEeXXbibWOLSvdAz9y3w31g+cqc1WfOR+yp9PFrpRgosl714GaRdsjrvzxOMpjosUkjGIagUwSMZw7NQRvc2Zr3pCJKc/bphpOvem1MM3Vl2nmm4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c7c5a4e-ed08-4220-2ab7-08df52a708f9
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:07.8653
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F21ZxuiWoZWs47Y9RrPiEM8yPbTu1+OwmlfrFGKk1QyIo6o9sHwls0l0cd9w1euA+XsAGHQKjtACPHafprsi8l9hP8ZFSyn7JZoZ9KCFKYs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 mlxscore=0 mlxlogscore=999 suspectscore=0 adultscore=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-GUID: 6xwT9trJTYcqsYqvHSDaNk1u4NZ5Xvfc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX5pfYLJN7XQhb
 mZZ99DuiJy6WfK0KP73fyUXLHjBIchiKqQDrDS4E0Lm5n89/H4ch/wopdv4LoZMc6Ly97Ru9F8S
 smBIzcz5Lq6VtDoQ2/9pMqaTgn4g7J65sXgeLiFCDEiI2KTktlnPTMGCZY6urckW0QfgqmjMeHA
 4QbE7TIBcefo8zp9V2glRVib4oPa8qchzUY5Ne/IiHO2Vq9dKUrHyMyYpZfIRMWg/ZKbFLrRZ+8
 fVnAn8pKltqU202cXEtUGAevzkyPfw4N+lXSv9cSelRHR3QTG95PF/m7fMQN2qryEqbRH+sZJr5
 tk6YRt45Aqs7XaW49kpp0eYk2kuye6TEvgqVL7sfrVv81kqMQfrtprf856a77HK8SXU4DTM02/9
 4iLmbGzcKMegQwt2U+U4HdIRXQyaw0ZCNXGRYvw4mSxNdicJCgEr5fR9X42u0O9phK33UU7ImJ7
 CDwWZGvZnPMaPrZYDMBITP2S9p+yPrZm6GUyi1AQ=
X-Proofpoint-ORIG-GUID: 6xwT9trJTYcqsYqvHSDaNk1u4NZ5Xvfc
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b13c6a9 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=93g_vv35LisAix8cL88A:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX+pc7q3slZ8br
 SVketqo7pGUnuSBDcvyva2tFZEoiuaSfsjOHhROw8NH0W77vuynok+KmEhKdDlEtuWGv+wYj6b8
 E5pCCVHfHZQaNcCiY5eaG2Ky23msNXiP6PBiX0Va2V7S5kqJWXia

Initially started from last commit, but Sashiko review twice led to a
rabbit hole with AI fun.

Siddh Raman Pant (9):
  ocfs2: reject local xattrs with both an empty name and an empty value
  ocfs2: reject xattr names that overlap the header or entries
  ocfs2: reject short nonempty external xattr values
  ocfs2: check the space used by xattr values and value roots
  ocfs2: reject misaligned xattr name offsets
  ocfs2: reject overlapping entries in xattr blocks
  ocfs2: copy all xattr names and values when converting a block
  ocfs2: exclude holes from the xattr bucket's name/value length
  ocfs2: use the bucket accessor when restoring xattr search

 fs/ocfs2/xattr.c | 150 +++++++++++++++++++++++++++++++----------------
 1 file changed, 98 insertions(+), 52 deletions(-)

-- 
2.53.0

