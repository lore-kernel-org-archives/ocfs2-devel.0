Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578338;
	b=wgO3zpQLkiaBd/CcQgmMz5Ph1w3tiR06EfeBbxr7dgsigemxdV45xJGzpWlQNRCSPL6u
	 uDqk0AJT4Zk0zXjmKaZcMwXDBmLhmmQGkwiVg/l7gC8KTU/tED78YvqMAEprw1T8WP1Z7
	 +35J5QDGPyTW47NJCTwNL/ZB7Y84TMKY0E7LObHHVciq8ZwkDTCIz752HkKlyk8OIe8t2
	 m0w1ZUoetX03aBMyLGuRG9FiIeIKoizvn4JAbtk3G0yOTX2UBJ/gff6pfsWMwjIWTl/Od
	 JucvMM7hcZsP6ujpry0A3YKBKQCI3xVDkbOcTlIHGLGN8ghA6WduRvztzltshhirJEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578338;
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
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc;
	bh=s5afhc0NKcdrRH2CuKiNLWLNr5toE/34N1xhlEpDcwc=;
	b=1M5UBGOnM+rzUBEsb8DCTHUTa+6ad06pM6YElMVpLofTGXQmCLEzrmELNJOPRwylUU0P
	 bjIhvp0HtFNzqDXvWeCWARhH6agziGp5Z1/ptWe7f6A6WX6X9VsDYEx4f4EdjtIYX9WrG
	 AjQc9yLwhygZfdNVEUCVjtcy09B0C9G3LkpvqwnQZ6Y9jjb17VDxASRg5slsWmzml7BN4
	 aPy0FegQ1wFKwN9quImCQeL9XMEOJ0KrEMPF2pgxGKQ4F0+GI1lV7GU+pRsce/VXNUeCa
	 AFTBTx+JbyApl/gxRtSbryaHEYZ9syib9k2SjkCmriz5YgjaHNAnqp3fdekM91yhoGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="CZv9/4IO";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ak7VLfGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC43B606A32F
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC43B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CZv9/4IO;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ak7VLfGy
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4F0wx349673;
	Fri, 18 Dec 2026 07:18:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=s5afhc0NKcdrRH2CuKiNLWLNr5toE/34N1xhlEpDcwc=; b=
	CZv9/4IOVjG9tF96H8VqLMqVmMp3YgjotoubUdA+x5xfkirR32zs0hQ03+b02znY
	khBY3/vP41gZmJZkIi8gloEuRCzoqtuEwRr8iL/6Oju5D6MXM/lKmL/Cjj3SvO5h
	an8TI+AdZrqr6Lerl5P9eOCg/gAfhU7r2won46/EgaLOD3tPxKAh22kImkhR9a1v
	Gxg0boyrra9UZz5XBTH6zxOPOG0ugHREWIluKwm9pLqestu8s0YTm7wuV7AObXNl
	lS1Fw/SeTyCUVfFBNO/XfSNaavcGcaTt+KCm//huBIFnTWjvV7kxKY59ZPYTvD25
	MZzWQwY5RhtHXTfGNV13Iw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyh59qp8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:51 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6vQh4541910;
	Fri, 18 Dec 2026 07:18:50 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012012.outbound.protection.outlook.com [40.93.195.12])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0118mjk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:50 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d9wzEqRUt0SGgIfCZa+rTbBM54Q/wmOT2fzltOmlw5aM2s2LIk3JUJFSAGA297k6Abaox/56GYbpYD0em4UmUTeHu3IdM9vkTe+K2ySsW576EEN4JiPrmavF5Kg+vY04wRL9fJ9SK/fhtwip2bYIgIjcB1UUxj9eXcyr/Szia+1wN3cFYmK/1RyZhu23YKwV99PpgIUTW1MvGgNlngENMyJ5nf+isRxh/lsA36KqdesHmPzOMhyPtA+K2vlwcJrpN+Z0KkQtJ05Y2Wv2vXwdaBEZu0XLcHCINl06xcVPo0ZdhO52qrWdNHj0gbuJ/JWamTRJDj54fYx3nqgb5iYhhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s5afhc0NKcdrRH2CuKiNLWLNr5toE/34N1xhlEpDcwc=;
 b=GrCa6tRrbcS1brB1pzEnBApUFmRjATu6UqPhDotwHilOODZjhUS2ogTT/uwAdk9c/wdqgCmragQNi++ITZSnw8MQ9nrjPJ5erCh0Y+tl5AxVLtUCMgAgp1a9bUTH4COCktfEiQ+kaRKUwqfpyZ6vzVpxhhlNzKhGNkafG6HhsKhjGZXmkqdnfEn8Sbz7Y3PA4G2k8P+CkcgPbWZQ7sxP96BegMZBcJu6P22BQAP0VRm/YbFVn+jUFJWX2JA2iRz09Z2ClnD4nSfeLitEZpAygCFEsxh3+vgrEPJfXfW2Bk39YJLHSo156ZLMLgdRK1X3qXn4N15nIEm8wLOhhQBtTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s5afhc0NKcdrRH2CuKiNLWLNr5toE/34N1xhlEpDcwc=;
 b=ak7VLfGyCUJ4wdC6men+5AGGmAbbdK1tkMvDcY1LeuIItSqgKsseoSYS7EwNIwMXOW0hG26k1KNND+jgqL5eJqgxks5duVkAvOJAhriSBNljmzX/ruUsEWGmLT0ldnVNDt3orI1n9YwPPuSHvaOHE6zDiTC0N7weXrer6XNh1d8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:48 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:48 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 10/12] ocfs2: copy all xattr names and values when converting a block
Date: Fri, 18 Dec 2026 12:47:30 +0530
Message-ID: <b54e1ae547c80e27387ebdc354448df5eb4835d5.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0007.APCP153.PROD.OUTLOOK.COM (2603:1096:4:140::8)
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|LV3PR10MB8156:EE_
X-MS-Office365-Filtering-Correlation-Id: 89735b26-faab-4049-dd8e-08df5cd7287b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0QxPideIwzzQ0xg/UO8Fts7yw9eLVLTZZe4bvJQwXS6djG9+Qc4rTl5i//nu7VGZxxT7lycgTRgs2BIchOnyWNRc4S6W2cLT0CnKqV9C/JPazoVMjEdDAvYSwvpDSIClLe5SIWSnOL0WaPRatIyjOps+K90+UfTeDxPD4kL1g9tJKfYjlF1hZR8Vit2VyLdCXTZCgb+HkVMew4OYKL78s9ecnAEI/A8pQSIE1oa1j8ck1mHvWEp63bfL1vohItoZn2tgy5x6zMUUREg3W3+yqtwmwYH5v8uUvVh0bCxuAhfNqnW9QtYP64tivPlxSHaGRJykScGKVgUnqZg/X7eZM78WlQW1N6a/HVgX4pE1UtSau8WhAbD0tlL76kbsF7+/eYqLB5AMDYAKs01V935ECjRp1eCBqZdZm8uo2HvMPoO9qPBJde6n+pHaXXOoUoIuDrDVEMC2459rrtJsk7Q04Eb67rvmC88PDuh0VJr2IiiY6NsERPCLjqUGzDW1AulpSEB8tvJMtMS+AXIjIFva8Hh/TVuP/Mv4mrEomD0WODBwR47f6Cn3lChzKvaRqpVwK5WKR4+KvKzSSJZBW53MBpFryiILTWm63vLqCTMqb7dMfSsxUJBFWDDa9BQfE5UgyT0hyJru3q3D6vD3zqSpvhj83RFzhhrnhjnk88zfyHU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wKinhKYIM0EUl3O20NMNgEH/fzG6nVwNyjxvV3WI2y60Q6bPfSBrsbD/B/lb?=
 =?us-ascii?Q?SWRAjF/btCQBeiETPui8w05TgbVHevvMDl7Ga2aYyvIRLYp1poCvbTxULgva?=
 =?us-ascii?Q?5k+rJIzJ60VScv861swIMjpxzhptZfURrbZTJNuOGUErgAnvooVtSChSB8du?=
 =?us-ascii?Q?IHgFjvu9+Kxk/XpGNV1NtYQi0ZMZcyFs8MHnWxJLRNkeU/o2j1jqpDeOm8yR?=
 =?us-ascii?Q?YoWFDiR9IsiRgL/GyCS5+U8ApS3Aduvj6SpBCVnFQJGp1Ecf01h5iQYwuUF7?=
 =?us-ascii?Q?ikwg3RP5aJ/EaRI6aZo8M+XvR4YZh8gAYao23sYcdjvK5CARpILOdqSWEBl2?=
 =?us-ascii?Q?hmuhE87qh9i4uJEoK22BLnP/Wz9jpx/XWWp23zj326vAzxzH5Nx7kROenSQP?=
 =?us-ascii?Q?fDf0ynTCyL1EXxXrUebW0btRWEQF4E9dk2+YutKsYuqwS5FQvnKCYjLe2ZG0?=
 =?us-ascii?Q?zIAZgAkel5H7X+g7/BSouTQoHw9VhzZjMqqiDTkmKYpWyNBY+jWeweRGhTeu?=
 =?us-ascii?Q?BZb8aZJqRnStGQYvN6MZCzzNs6VP71lg2U+1MAxe5RmqmC50949I8ukAu+5B?=
 =?us-ascii?Q?ZwZ15xg68K9bmurkCqfAZlCRGfuCup3BxkWAkehnWXm1GCgZ4gJyWjuZDVow?=
 =?us-ascii?Q?3uBkHV38DtLUaEhZAsq7pwnyhzKhj036bjt/Bd0kNYRiF2gsMsqNG+3KejmM?=
 =?us-ascii?Q?2s8WcAoo3OpUMgLQpt9mFiEU6wrzJ4/QIfD3st0Joh1NXioUJ3q6k/r8tE/+?=
 =?us-ascii?Q?WttBenLtY0x6g80CX1+Zp3Lo+aw9+Pojmm4lJHFEVMXOc/aS9mfTWPYfVGrB?=
 =?us-ascii?Q?c5BqdEoQt4Wii8bPZqgEfzOXkxJXyVox7HhJYTHJyZwSqufFrzw3YUSfMe3x?=
 =?us-ascii?Q?lMPUi2bGFql455pGQTMUGqqrQ3tGPq1gUktnUujoqM9KwsX7Vq7WMg5yOQAL?=
 =?us-ascii?Q?WZs0nL+QW955oHiOW1L5LeuabdmKi3mz6Lg35rwHzHSPRAO6piNe1FAFv0eb?=
 =?us-ascii?Q?j+82pAG9jq9HPW8hL5N8wXauPch/xUNldd0owZVuM3J+u1TsLBvXflhdplvg?=
 =?us-ascii?Q?AOFcbalFHjFZ+c2krFguDp+UQ+LP0ZfiVGvWLsQ6XSnXNvgJeLiWtGELRkYR?=
 =?us-ascii?Q?1MPTZqmZsASJTs1Fcs2VwS/rOXyOLq7RQTnEXAnGL4taKXQXL/wurUYHsYYc?=
 =?us-ascii?Q?6rPfhlFMdLVIKWt4+RczeaLRnhYBuIImgNZsK2s11HxqgKm5035rRL/V3XhV?=
 =?us-ascii?Q?AME8ny9V0R4WDGPXsCyIdVkc2czCuTDZJ0O28gNYzabfdkhqQfxiEm7baqjB?=
 =?us-ascii?Q?EUKNLUmLV9+o9pPm2I2Q0nzl1pSmoGQJIXtn8YtZ69MtD8PJn71KEE3XO0h2?=
 =?us-ascii?Q?OgKrnFKsGToyb5oMq1dmbMxfWQFms11Hc4J5MERfC6WP6v3fhDD4qvwxROq9?=
 =?us-ascii?Q?XDFlec4/JoTvR3JWc7of02OX4ZypH4kCs+yb166JKTNWtanvt8EHWEaauBXK?=
 =?us-ascii?Q?Kqm5G9tk8UZrfDj8RH/uISz716xd4TQgM2Y1eVvcGj551AEQ3F8NmmwigyKT?=
 =?us-ascii?Q?VQmbEHv48h6T4NUqlfYiNY1kKHsFlT81GSizpNYldUrLZ1QzMNhUJw4yzjhc?=
 =?us-ascii?Q?OhwYjp7kbGKJiYALi9ZAq1zzI7pTtOY+mrfYImRT/g2WA8u1h4r3sA7zmefF?=
 =?us-ascii?Q?mWLrzQ3WmQqFdd/TAYdd6r3j71qAyb/XRb/LXXMwRrk9EFYWxrYTM+G+dEw4?=
 =?us-ascii?Q?9egE6UoLMIqPn/KQsuFX705LiQpBEc4KmKJ1WU60hBtF26pofU10eQQoQx6X?=
X-MS-Exchange-AntiSpam-MessageData-1: pex9v/ijQHmBCLAVoMRXWVI2DRA+L73N2xg=
X-Exchange-RoutingPolicyChecked:
	Vcxrfekqq94yBXo6W2xP3P/gwQFQ4qudoEFTq8qqEfjbKZCZkJYqbU3dV4Aqdd9djNnPPhWFcLH0Bz6I+AfPECPNwIJhRSftZ4S4iu6I7eKOwbdeqbpOJf6rX46/nB039ru9cm7GsE1rPd2lS+z/i+V7fd5OeOObKS0yqPBCBMl9dFRDjqiMb0rFDufOXzoZ+j8LhW1ZT6ZEOJ48ecMZLX4Jr5guRmwGPcgmx4AIL3M25FNNUCD1T56bjMPP3qqafZUC51Kp00ZS65dhR5lAH0D6BF9ZOrxi9jGjHa1sCDaCZwDm6J2u/UJczKvF3JdYL352nxQ43qeFLPMUc/W6xA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	JAd1ksHhTEQuOevBO4HFEwy7j0okq345s9CxfJUhJAZvEjsZYNBJAW2baOohUR1eMFEpF2zsqowbzy+MotJvVpP8+Tt/voVYDTrt0f4WRlysjunY0LeArFd6FvOSfNsXiZmSY7fUpA+y7g229ltmOtzSoHTMek0KUQduvfDtiyWkvpWvOTVLGr6F5rcAlU6XrX73UMRGGAzdURwn/Z5nH3QpRLgwI77PFk4H+pnDFR11v3dyohkpBg+yWmrdZeEB8vQZeRuTPjBYCT5qyEmrgYfLClCRiZ2ZRTCxinSimWtbDniqbiaGjxk1W6NL9oEgqS61MakM93cqatp8k91xVK0la2CdKNrPiFT77dOKXtO4vepZTh1dz1q32wYHIy/inJliNEvttea3kD1kJFgqLsYUhiC+bolboRwzF8KfLkWYB1SaJz59toqtfzHn5XTenjquBsnMaSRI8furx9P2C5BIAx6Py/stsnvnwcCeu6OE7xnBYybEMMaPwTVHaOmw1/ItboITVFLAxmtSkFYuwOosjaNa3jUR5iGjv8/CLKBqMQO6ssSSN0xzk5zNAp9wYcTplFqu480u1X5hm/JUlya0uyMIW6Esjv8fUO9b4KY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89735b26-faab-4049-dd8e-08df5cd7287b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:47.9734
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kU4ITp6gvT62GxxNrBEAxVi9ASx7HaSDjXxEgHsE2/eK0N/rOgYcFw8vFTwGFkVmN74yIyGudwlAR+y344UPSNh+1L2wg6c6necE4DL4+Ec=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-GUID: ulcUlowyPVbOgjpDB6abE3tPs7IJ7V_C
X-Authority-Analysis: v=2.4 cv=RMsmjIi+ c=1 sm=1 tr=0 ts=6b24de5b cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=KAyOUqT1Vkeu5F-3sKEA:9
X-Proofpoint-ORIG-GUID: ulcUlowyPVbOgjpDB6abE3tPs7IJ7V_C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX91salBZpzeC7
 lZZKNhzpGvnQTSw806XQQAHZ19cKQLU/w9tKYDMQxfBPZ6cQ9SJJCWkNaUBq7gtpXV+HTILYrfe
 3sZlfzPzHrlqJqit8BWh39iGGWw9Z57STKa4CMRSFbD7JVLr+OHo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX9poBmmzAGbl3
 gbda+hnCO6RcV6NSlmDg2525NDReKnRTcn63liKql3wsm5zJi02O/8uSQWcfG9ktnLQtTaEqMsK
 3f6Xn6sL7WeVhx+4aOUP3JO49lZa/SjtR4IMqKg8Rl5MUzBisqqGzqjKsRoL4A7jUdpMOBrkpPR
 0WT7O2gKcnHjiNVEW270OyQxb4dzcXQ2VvsgYW7X2N11RBstNR1+L04WT2mhUL67m+FRC1byr4g
 Y6xGgpTAeQd2buC9BJ0fuX5c7+B0hg8aoZvjAKwnzYLoKBG717x75r/kChA3aLNBM7tCU66Tc9t
 kwdsDdhJOGD8MvWXJUylnGibaJgrDMN46TpL5TMCLxGQkg5pUhsBzT8aIEPjviBQ5zL3wmM2UtE
 z8z74TO59k6Z6JRWH4dtz5jQp59m31VvBl8xLwLy2PzYB33daKFT/AbNbsyihZhfmlCOhXBMH3b
 IOq3b9BPKZqieasvObg==

ocfs2_cp_xattr_block_to_bucket() starts copying names and values at
the offset in the last entry. Resizing an earlier xattr can move its
name and value to a lower offset without changing its position in the
entry array. If the block then fills up, conversion skips those bytes
and the resized attribute can no longer be found.

Find the lowest name offset across all entries, as the block allocator
already does, and copy from there to the end of the block.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index fabd9a22efd1..31cedb97887f 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -2075,11 +2075,10 @@ static int ocfs2_xa_block_can_reuse(struct ocfs2_xa_loc *loc,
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
@@ -2090,6 +2089,11 @@ static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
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
@@ -4802,7 +4806,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
 	u16 offset, size, off_change;
-	struct ocfs2_xattr_entry *xe;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4819,11 +4822,8 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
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
@@ -4834,13 +4834,12 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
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

