Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639391;
	b=d4/5OudwFdkYqwDjcRE9B+uksH5Asu6MhyUcC8uJI9TmT83e+Od0wwaiEJ/D5+6GATdS
	 ZbwDTw52OBArR7cyOByl779WtQnIZWQHPS2ISjiECN+EomquDEqG2ZheD1wokqGFv457J
	 UIKVoHYKRtj2gFoZZ8mxnmloC4veXpp9QqPFUWPTy9QdTY6/szk7Y+7BOwGmWEX3gLP2y
	 yRwjuYMtYRRkUEudYX2neTcd6a3McOHKuO9DapT7FIMdDPQ/+jZKURJdNXYgLwd/j0Qa7
	 GxkpVCkdB31aMNkx1dwGRDVgTCjLZn/U17360tbWwwOEfciTf5/Gudb+yicVHpq06/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639391;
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
	bh=lMROMgpw6ENO8Ts3AKllCdc9aElK11rbZTCgJUt0Opk=;
	b=ZAWbhhfSkocR1u0eyHXk4B/iK8vmxWnMwcrPboBVv2mFr7Z+FUxLrPwKCZOFi11bDCby
	 PnTyTwgHqorl8vpPvTf5LhLIzZwNjpBFNzeK1unzuBzwfQBuvLsvLVv1BizYDSZyOQ9js
	 vky1w4XhcVFs9Qi3I99XxveEW5cXdBrn7CT7MwFaFit9uFcfvTnC9clinCpMJcm8Ao2TC
	 AQEP613JHpuxOUoDvdskcqzfyBmY3S0/lDX2DwtIuobb4V02Lc4ojMpeRTIzfyipq4niZ
	 m9Iu9PCcpuSVFbWU98ywqHp85lBUpE0tbzHH+zXk8rLC2sgjKZP51npzAdMhUeUhqWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=vAOR2DE0;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=yYRscKds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2638E606A680
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2638E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=vAOR2DE0;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=yYRscKds
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71vlTh1748680;
	Mon, 7 Dec 2026 10:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=lMROMgpw6ENO8Ts3AKllCdc9aElK11rbZTCgJUt0Opk=; b=
	vAOR2DE0mh0a656Johy5sP60A4gnEROH+z9nffx+uBsFvpTuqkSEC+qknP51Xo4A
	/V3Nqo78jpe14yu8ZEUIXAT56SOSKCPnB7ibKtbBsSW04LPD8TAFBl//XRd4Trxl
	iR4VTi2War0nqcKtA1ya62C8lHE0IgIPsu5sqcWIPjj5YDB63uF5jNQkAHMOSMKP
	H9hgUXb4K3Y2+OjU3H/Kj/EEisMNWvXuJgWASdeB+JbgDuWKZL1AlzxHSmiPAtHD
	NDiy3I0rCjAAZff/11TLcA9r8rCMMASjRc+VvRxJ7KU2LBV/ARIE6QLIKa+nXgib
	NRKdyGuMXngz8AXIRvZfXQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0hgxy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:43 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOmfW775964;
	Mon, 7 Dec 2026 10:29:42 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011026.outbound.protection.outlook.com [52.101.57.26])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtwgga9q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:42 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e/YmcXRNvN1b6QcnhD+1Gr5CqYIE6OX9nqoySuPPLapYZwT1jvwv3bkFDJQQyBIPuKGY6RkVhFMg5Bu4BVOJOLiOF8KgQWO1Qn2M10aB3MPNnUHTKNrC7zY3PfvR32u/oddTUbckbo0IkFIPwNd1FxQvUwZfJOwxjlOcP4UAd+P7ezwc58PexU6DhVnpSh5bJ7ysxk5m0UcDntXn6kQh2fG609yocd7UnSlhNkFizOJ+IGCjgOxhUMOBiP+BMJONwjEjsAxRYDDSSRk5WzMkL1nSRsN3ZuHbmcTu6HxcnwQCWwXRemcP2EmeRcMx4uJuADGBooJzKfEM/XQLNO0HDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lMROMgpw6ENO8Ts3AKllCdc9aElK11rbZTCgJUt0Opk=;
 b=q/mXSveUfqFU5fHANkADDD0ZnVfDEhJglkMohnJc9867Aw1Qk4qcNXmPNppC1iM+Y49lkf0KmGfUuGF9A/K5RWN2divkTEj1EPq6+dEs/UhnIo3PztrtXtsLGi3eUB1FSABQMGuzFwUGCu3wnrx0HQPN1K478QhnAPz3xEg4f1m8uKEokNorHMruPQ/fcALXojtd3GUEH033W7OqR0FiV92tx5Tp3Fv3HpmFI1Mk+VWVC50comgsxaQCD/eKd2mI/egY7zMLKPS3FUtnQXMm5gbIpNhVua7whvxPK+0tTthIoUAEmn6ZbP8DpHEtv4cv2uT2ExrVBaYxvNnNiRjkLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lMROMgpw6ENO8Ts3AKllCdc9aElK11rbZTCgJUt0Opk=;
 b=yYRscKds1DXuatGcrk2xhFXmUgyz8JIl8X0u6fPckIWCRilrzNpt5iGiePdDf3mSQFPc2y7GCW59pXy2im83BOZwXMBjeklfd91JN8Q3sEaHfGJfkbMcsgtBgY3Obg88I6LX6fbeGULDqTKcjEZZuxIIFbIWrs4II8Tip+uV6xA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:37 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:37 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 06/12] ocfs2: validate the extent list in external xattr value roots
Date: Mon,  7 Dec 2026 15:58:50 +0530
Message-ID: <8bc5529b9c381f6d19c154acbe2a52925579e5bf.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0047.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::10) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|IA1PR10MB5945:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ab2311b-7c57-4a45-c25a-08df544cfe87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|6133799003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261102123227099003|261028144727099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261026140227099003|261026130827099003|261021130227099003|261026121527099003|261026135527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	9QtZ7MWzAzExmg+flUu8mlzkJ4k9TBteRcpjuK31OCCUzh9gRAatu5atYKZGWcoTI5e8Efb8iSv3Nc3YL+ZOLrMGoJ1XG0N8Ets5z2C2XsVMl/kLsGvWtvX90SaATLu4yZNSuaNwnnzLQ+VqTpPTCc7Ih2JPjX6dYbmqYzc7aoIbaunMNMJj2Juae6hugyhM2+m0g8AbRbUfZKQyCTxqgOLd1/ESd25lMZnVnvE9fdnncVrMmAov5AJFvqUkpuUvmvNG8EzLHjvWg23X9E9S/Fgny843FPT3R4DAPnEiaH01WWI41H542+xVwqnn4UqaENfIR4SQNjA6EOw9UHLgB9OLVm+CCYqN2KxfCEQxycUSe0mpptg3ku39IUikiN9vfpixCb4HiHvbRs9E1iA4jUdl2Xa584woCZZu84y17LdSXNYtT19lzB49h79AUjMDCi/kKCySbHppeQoSgfTwt7iX5u30nVcI4/nusOoSochHqnf6GBIMeqVCAXSR+2uX1ivj82TgP2Q2580WM5F4jzQzhJjYh82VkpqOEHbm4GoGW8viZps5np+9U8d4C3mYZ/fPbFbE/YeJIIRzKGsqJ2i2IySR0TnF2qVrbYgO20E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(6133799003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261102123227099003)(261028144727099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261026140227099003)(261026130827099003)(261021130227099003)(261026121527099003)(261026135527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+Sy8ICAdqhaHuhU/xbqA6HbRiZbJNtYVu8nWVxtLBOVf8Bpp2mbGdNzIhDNm?=
 =?us-ascii?Q?8a3hcDxwGc5xYSpol98PVNfhbz9MLK3eXZkgzsrhg+YrB0IyZQdtvbYAgItB?=
 =?us-ascii?Q?BpartGXoWiUEasLlbEerm8x6bt8g0fGdnXHfwkyLeea+OUDvgqw9RDXptmSW?=
 =?us-ascii?Q?8KvIFQC89BnuAtueuBGy+xuDBLI8Xne0Yp+5uqTeUsbZwdHAkrid8+C+7dHj?=
 =?us-ascii?Q?Gamo5ZpUMgTFy7aqVwcoV4BeF5rlZYkSGG7JVEiRbN60LwQEcr2bFUc83hcr?=
 =?us-ascii?Q?h3+N65s4QG9D3DqRgSI6krWnZ5lwmQzUNdixD6bsSNfidMlGp1JJ2W6uQYxA?=
 =?us-ascii?Q?+1/6kZ9rGFBE3b0FfcgZ3iITSWZAkIdJSut1uRRp9YalxO4kE/azw4D28ZyQ?=
 =?us-ascii?Q?rNmOIn94w9sfiJIiJPTMF2wA7B1cjt6K4QZWfxMvFmDROlE3nd7DTvpoBdRT?=
 =?us-ascii?Q?+oiNiZV0M8/qxure+30SQS8MfZoaM7GSKkWzGlPmonah7MrMUqSl7xgSQGXk?=
 =?us-ascii?Q?pFWnYkKHxImZy2ocaff85uQoFdPFOnBMKMW4pZvvnYndWPapMg/iummT+9Eo?=
 =?us-ascii?Q?xKfcEkMhMXegPbRWKE8OnmuZTzrhenEGCMgqYIslEhIGGYtUPi7Wb+TdJmV5?=
 =?us-ascii?Q?Igfi5h6FrUIo7OyBTFZD6sddiqKyeZKI4r4LUxheMRlDMPXI8KlopmUPUUvs?=
 =?us-ascii?Q?tWy/xS5krRvwpcm7V7S2hRkwnfV33mBd66PoC3IbgevBJwHJnXSWC8TnvtRx?=
 =?us-ascii?Q?sHivV/GQsQzqbqwvI9GRucAcyDXeDLwRXpmMYZRERnhVIhQpa6V4lLq5D7l5?=
 =?us-ascii?Q?QHABkG3QQWmuS+GiqxHT6k/1b/9szsagMfdretF7HouXYL2PqU5q0Gdj8rEd?=
 =?us-ascii?Q?h6dKBGv/cPpWb+xjhtlR1tgN5QiyBN4246IZtAnaZe/PrTjZh4iDT6+5t+73?=
 =?us-ascii?Q?Rv28KISaEbuCsEQcKw6EbyhrhOqgL9uMmWwxzoV+SvAaMjh7VLNdd47olzCD?=
 =?us-ascii?Q?rVPxd03tR0leBcQnQMdB0VG/AAgEoJoYiclLKLoPMrW/8/xx5klAVLHYZYqt?=
 =?us-ascii?Q?DecsBiVpyFdMWjgU/uov5h6KSWeSRO/txfbKYHPRku1WIM6+5Gdmjwqx8wcd?=
 =?us-ascii?Q?UMo6kFA4p6rSH+HXuit2cCZEY2TMbjdTRAtfJ8I3xsCwdkHJKU4TcNGV+Obt?=
 =?us-ascii?Q?p9JvG3cNya2TZ+og7QARQJ8BNscz82PACLk+yEH0HehoojiJ2/T2hWTDZJDM?=
 =?us-ascii?Q?RLMUwTXYVfyXm5zG32tEPwnOZ6JpbWAhZr/RNt6BkVFcZR9TvTjVCaQqGTRk?=
 =?us-ascii?Q?rY6rb2/IB3RGRUOnVObBs2bv59RsdpaSKeDUu14ke/if71DfOqyiMJiiuuEo?=
 =?us-ascii?Q?DSvoqSVhRMpFftnrvgyP+IR5I/21CRyJi0iM77yKJ4ajhUj/lznOWQvb0VqY?=
 =?us-ascii?Q?p50JVySvcSVTnxmOC+sJc2Cnpyg6/V/ogdOtpOWcjpRZSOGSLC5BWs3hB7tJ?=
 =?us-ascii?Q?8fePDGHz6AjmQsjRS4Bbdh3gq3/093EyuBliJzHPKBYqZWJabB0kWPGdut1H?=
 =?us-ascii?Q?fbM+g2hPgz/ZHuo+uaTEYj1S13msli6UGpDF4OPb/6l5QnYBlHW2HgS15Upz?=
 =?us-ascii?Q?au00K2XvhZaLAu4CoFKdM17n0jpIOUF0BPeHyXlocHsPWnjkzgcY7TAQDrrv?=
 =?us-ascii?Q?JBdK+XjraV3aqJsKEUfpR3NqxpF+4cSu8RSbDSgalMKQrzkaFgaekk3TPo4w?=
 =?us-ascii?Q?+3ERJsO0WEtWuSJ16qp/OwcyhmRT7qMdEBB7/8aosYlPLQ6Tb66nqovNE0Vn?=
X-MS-Exchange-AntiSpam-MessageData-1: y/PKBXy/YhVJq9i6btnEE+X7BVY+n05diSc=
X-Exchange-RoutingPolicyChecked:
	G0ZdRPdMsN5Pa8j71gmF2mTC6aDyUkKEhtmthA3BKaNjsEiT1BpCAqrdssW95ZAm7z0sjfrGRoyQnAEoRjYSwsxcQ7d9otWru+FQYm8M+RSfwntYhbTFiZz+W7wjv5MEgaHioQ7j9qNKXLvrzDTay1FRlQnWDnK/56T6JEwCOIIveT2M2eLgGVy84WL9w4sVAXsExQ/hnoafNtGYXQLQWz51htdlJKQrEp2kw0sqwxXK9KyDbEG1mHtrEJBANQPPsmuQ6waoI9yxtMuS/iDSVgVLPVZep2kIjfmshhSj54l0K+/7XM0runEkGoBqu4p/LdYeaf2m0CpfJmTK/PWOag==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mutQ+MKQ/IZYuBWz0TTpEZ3TdhpF+nADvuE9Obhi5p8u0rNQYDvVeOqVRumnjriVctYMMkwN17Q8KXT7a6BpIc33ZcwbsMwV2C1vL5/RTIhmHgLni5iZ/KYELUfDJ9/i7F1V/rhL6zIWN3wkZynT8f0Kp4E41rurSf1hzfV+hcUSEKO0WNgcPUU7Jm2XBIlG3PfGal70GSIR3LJ/UC6UjQ5icSsHYjNBTOemg7U4R4AI5O63AqgtOgZSVF1pKkMqv7IfSFn/CIU6KWRA95ac5YQpQZ9oAoaPq8eHZ3iH9MuzYNAIPD7OIFzatzJSnYZ6Qki6ewA4uQap/Zum9Q5nWBK+0pBYhnWkyuHn5JVJtFa9kc+EWyB47k+rP8Xr7Qa3Se4+2uARQvaecxpj8iCjrvktnTKWTK7FeVFYp483jiLNz2U0TiGJcdKetjD94x9xW/m276B/f5GCKWE+GdB4y6yDVj9h4TDhwxD1q3EjOd0SSMDUnBc9NuDKcmqTWRX/bh1C1VSb0zxcnDJh0t6LDtilPRnkWEMkgbFjoZ3dewNgeqjeQu97srQzes+X7tDhhOV882hkfeneDwM6bFP4jeaqkjAOjiKLK6cm7w3JT5A=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ab2311b-7c57-4a45-c25a-08df544cfe87
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:37.7614
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7VvATcOv9Hrz7ja1ufjCCqfudv6FcyluFdyLXM3KrZTg5tKsJaaZcDkGFnKlVZPongr1PDu8M0sf+6mnYWDekvgnXcPUMMN2Dcl9R2ph2+A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0 suspectscore=0 adultscore=0 mlxscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXwqu7UOJ1rfKm
 T/4il63ihi6BM7aSkxDEOTFmFo2Jvd1zR8fdRYry+1Ck1fAgUmHtdEfo0KYGfq+wNvbFGUfdzwJ
 9ICyVySdJbeRcRKazDgLtXerRGekxw12vC9nMIAXQ00RZfujCS74
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b168a97 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=bHICdil3RpNTQULlkmkA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: AiGxZGEtyyKH0QN2lvjw5u5D-ywHQ6ZC
X-Proofpoint-ORIG-GUID: AiGxZGEtyyKH0QN2lvjw5u5D-ywHQ6ZC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX4lDIkX4+rCxV
 cisZ3R2p5Udrr4E1AV41D/5ZOGqU8JpFklb0qBs2XonUu3u/2rP6v8Pak8f84lXPS7cj3zUYIUf
 +R829HFVoQ2HNa9LmCN+YOojw12kOBfqlq2uBAf1fGlNthS2r5Kvpn8UuYKMc/tZ10FtKHLtaaU
 1KUKjgActLxb9gJDTFmVV0IvzwK7GRtSwiejbJ7KyA2Jp8J+SystOnA7Ecyd5IhTy6RDdzDnciO
 BsL5ZwlvKPUHOKU5e+q0wKH71eQKdM5xKD2B+COtEJ1fn6PTtpgMo/bw5wsK0ktOMcXyvaiMGkH
 jOlQD+Yw6/T1dUXl4lgzSHiDyQR9yY+n61c1uZkacR2C9H/hmL+/2Hv9Ex183OFVklaEPWmvNCk
 qa31nH1EVKzOS65ejhtoHLL0vuFv2dhJjhNM68j06nWM+dMpy4giBcCmxaIVRDircbhz4vm2R7H
 qDz2a+bvn/1KpEIvEmA==

OCFS2 stores a large extended attribute's value in data clusters.
After the attribute name it stores the root of an extent tree that
locates those clusters. The root has room for one extent record. That
record describes a contiguous run of clusters in a leaf root or points
to a child block in a deeper tree.

The root can fit in its block even when its on-disk counts are wrong.
l_count gives the root's capacity and l_next_free_rec gives the number
of records in use. If the latter exceeds one, getxattr() can scan past
the root looking for a cluster. If one record is in use and l_count
is two, the allocator sees a free slot. Growing the value into a
second, noncontiguous run can then write an extent record past the
root. If the root ends at a block boundary, the write goes beyond the
buffer.

Validate both counts before passing the root to the extent code. The
single slot is in use when the value owns clusters. Check the depth
against the extent path capacity and require an interior root to have
a child record and a pointer to the last leaf block. Inode deletion can
journal a zero-length external value after freeing its clusters, so
accept its empty root with one unused slot.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 64 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 249202f1f315..999586166fb6 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -265,6 +265,58 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 	return 0;
 }
 
+static int ocfs2_validate_xattr_value_root(struct super_block *sb, u64 blkno,
+					   struct ocfs2_xattr_entry *xe,
+					   const void *value)
+{
+	struct ocfs2_xattr_value_root xv;
+	u16 count, next_free, depth;
+
+	if (ocfs2_xattr_is_local(xe))
+		return 0;
+
+	/* Name/value pairs need not be aligned for 64-bit accesses. */
+	memcpy(&xv, value, sizeof(xv));
+	count = le16_to_cpu(xv.xr_list.l_count);
+	next_free = le16_to_cpu(xv.xr_list.l_next_free_rec);
+	depth = le16_to_cpu(xv.xr_list.l_tree_depth);
+
+	/**
+	 * OCFS2_XATTR_ROOT_SIZE leaves room for one extent record after
+	 * the header. An empty root keeps that slot available for growth.
+	 * Once clusters are allocated, lookup needs the record to find them.
+	 */
+	if (count != 1 || next_free != !!xv.xr_clusters)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: count %u, next free %u, clusters %u\n",
+				   (unsigned long long)blkno, count, next_free,
+				   le32_to_cpu(xv.xr_clusters));
+
+	/**
+	 * A leaf root maps the data directly. An interior root uses its
+	 * record to point to a child and tracks the rightmost leaf in
+	 * xr_last_eb_blk. The root itself takes one slot in an ocfs2_path.
+	 */
+	if (depth >= OCFS2_MAX_PATH_DEPTH || (depth && !next_free) ||
+	    !!depth != !!xv.xr_last_eb_blk)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: depth %u, last extent block %llu\n",
+				   (unsigned long long)blkno, depth,
+				   (unsigned long long)le64_to_cpu(xv.xr_last_eb_blk));
+
+	/**
+	 * Inode deletion can journal a bucket after truncating an external
+	 * value to zero. The entry still has a root at that point, and
+	 * truncation has already removed all its data extents.
+	 */
+	if (!xe->xe_value_size && xv.xr_clusters)
+		return ocfs2_error(sb,
+				   "Empty external xattr in block %llu has %u clusters\n",
+				   (unsigned long long)blkno,
+				   le32_to_cpu(xv.xr_clusters));
+
+	return 0;
+}
 
 static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
 					     struct ocfs2_xattr_header *xh,
@@ -1178,6 +1230,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
+						      (void *)xh + value_offset);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1299,6 +1356,7 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
+		const void *value;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1325,6 +1383,12 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		value = bucket_block(bucket, block_off) + value_offset;
+		ret = ocfs2_validate_xattr_value_root(sb, blkno + block_off,
+						      xe, value);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.53.0

