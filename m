Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639363;
	b=MnXaskSEGdeGDcgeWZ3J7GJlopqETKuK334Mn++brlr5alLBrQlraI7Z7wz8LfY0VcbK
	 x0xL9XzUn1mb6pwveyEBjwAbV7kgZs3OfLWUcA3cc+owYVHadwTbz6lYVK4cwAB2nBhZk
	 dtiX4yeWJeNOi58f9GCor5pt6KrFD+z+gz+9QG/6DHsffpjVss4Gl6tpX3ATWTLUGADga
	 CZUcir90iCVip6dNBVRtJwR3wFZuUrRyQZiVO4ZpQ29td7dHOi8qt75kTZP1Hhbmtlm6r
	 OBfSGHHO16uAkWD3cAb8PbL2fD+XL2E7q3oZ3M7zmkoRQyUNW7m8eKgvg0E6CvGoJIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=ZYVgcwvpzCnTSAq+eIn2a5EtTBcY29Pod7mbUURa+ms=;
	b=d2G+UkgUWrU047LHBU2V1pmRUNhVOYwygQXi5l99iBiE5tDp1yYVG8moD8SHpyi2T/oK
	 xzncfU3NLdBJMoBZ5UjIGY0UjtOZIeuQA5ADwYfwisGaBkb82/5pGZXelCZ4mXySLrcuE
	 P8yd/AaWNl0hpyIbsX+rsZKQO36vx+QghLWTkgXCu6EtdgAG7iHHp1m5lHaRAFRZ6Ymg4
	 K7WskGn3OtJHib9IR2TAfg/srXpoj1qdovlmAiNkoOqfT+3G4iSI9f3EIOWDjFDYhrfFD
	 oW/fn0yGDhNysVCXwv95V41NZvdhA2s4qibsG2zaG4dudBQm/JoqXFx348MiZa/nckw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=pfh1IPgs;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nuypvHWz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91424606A32D
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91424606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=pfh1IPgs;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nuypvHWz
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6NWEli3942556;
	Mon, 7 Dec 2026 10:29:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=ZYVgcwvpzCnTSAq+
	eIn2a5EtTBcY29Pod7mbUURa+ms=; b=pfh1IPgsolFon8BiMYUhaPYCL7gkqffk
	1l/59bJvt3YwIoEVlZ2ViKi7uSnntoQvwtqjpwTTzZZQHIfGhvpvvXDmUKQl36m9
	mlzLc57rl/7l9dBSOEOJt4Ibygxf+Pas6Zu8QmIG+l8EihKbrDKPD2wmAHvjFrNz
	UlKiQ9gLPo//ECXCj4dkVv2CC/1WTxgZg/2R5PPKy5u6a0IUtcPR73RXKUwShJ5K
	I5z5aGArdTmFTQgL9+M3CxFG+xS4WEC9QNwMiijBzKkUFZh8M3PbMNZHq28RGP3Q
	uTdOzBimVo7Tu9UQ6vmmH4ivHT2nfnctXsIlntjJSqyxjUYzo6EmYQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc96wshg9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:11 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOnRV775973;
	Mon, 7 Dec 2026 10:29:11 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011027.outbound.protection.outlook.com [52.101.57.27])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtwgg9yg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:11 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lwBTS/XTW0Tiqj5D7amvI6HNnQtOODHWL4FZvUld39GiMSuGdcoU6ko5AOXBLrM/XKL2INEQOdhr5fE/FKGOPxW3kBH+tfoRvphO+xwuGcJ3gjjGCiXaULHve74o8Ahs4ct+1BFAxx493YXyVLmC9QRH1zImVKpknMZyiFUbz9HDUhROR3dnR4b+08lU6zVY5HE3AlNdJejoRLbE/Wr4enN+fhz9rg0A9/4H+nYmRcx20Hkp5jD8DhFLRBQ+7kAy31/qt84yldJ637fGUDcIxPZzROLSynrsMmOUOMig2Mp8+QiTEcDSXB9LtA+ScQrcTPfw3IrcRVusWWDcl9+6Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZYVgcwvpzCnTSAq+eIn2a5EtTBcY29Pod7mbUURa+ms=;
 b=nvNLMyvpCZIqtfXokVA1M1/fG7alxWOhiKjgUy6hMc2QSHbLe/jCjFGk8h8WNkXeBF85R0uugVR2vxKubYvL/6o9MNZMwe5Js4W6uUdYBaOoBthupxoQCmW4ZyxNCW0nMhYlswylJjhC1/Rw2EP7Lyt/tWV2WBUD0HUXc+XUjJiA8JTMYkLqles6E80VRcPZz8QhyjldGuQhZaEIERl8GVsKGcdZU4LoxSICLCJa87gTuqz8o26k164qMgxUOesylzYVxF5Z2Yfs63zLIPpvMcxD3sNo3C26j1GQttCR8gq/SvzFIgFzmnMQq7aSCnk9VcolvXOtzZoDkyloxIJDIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZYVgcwvpzCnTSAq+eIn2a5EtTBcY29Pod7mbUURa+ms=;
 b=nuypvHWzoZOBwvWrKX65iaAqNePMHPpJ5fGpbZEgx8/+kiRMX7hzKOGCqlHbetveDKSLOqMOeeTystc8a7tWqTtybQir7N9PCdIgT4nvbnr0PBhQwM4ODqE4tGRdL2JC6Nk1trRq3kD6IAjC1pBcxqN+Erx1rWjkZ/litKdYScM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:08 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:07 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 00/12] Sashiko inspired OCFS2 fixes
Date: Mon,  7 Dec 2026 15:58:44 +0530
Message-ID: <cover.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0003.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::20) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 842f5817-f843-48d2-c0f9-08df544cecc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	KcB28ASbusl7lJZYa5/udahiBFFJ1/VCx+c2u68rbyME5cqdPv1F4DxwZ+YbRshzsHfID0dDFuuqG358TRfpQ/r5633UlQCmwpIOu70PieuzUW4NiGVZrBst0SnqiqOWzOEm+DZGeIN4QOZJBWthGODZ2xurB1JJUm9mA8o9xtojeNhKw+SjzBwbfKKYfgKRrL6Wvj96L2aUeUzZcTQAjxMsFKvNOa+h5QcQWp8JxHSJbnsaKGtEHlQ35nceNH21VF78wI8scJVFQtMELjsuETYVV19WzR48ExpzpV41kW2MKuDBo1YQ7s5Lu9zP06glzFhkPZaoA3AhvQhEtqwR/XS1kw8bN+stzPRHqo7/jD+Rxy2QhYnCokA/h6m6xBYywJGH7+TAKV4t6YjpT/Atmv3WdCYbenBcXPN6eucQDP7fowla3cjK99E58qNgfQx1N/OM+Q+4HfW5j2NIXS9d0j47YxvXy9sVxKDCn+xxjwdvtJNeHVf5Yzve4JPHqXhvf+svdeHcKwVkqiB8OFcIfPmJUlthKhzIJtMzVfSf4B1f7HMvShGqYx3kelFmIZECqolKMG/asKZTwADqbKyyb8KwobdBn40a7q67N3hZoMVWTP+pK9/DXwhibv9Y9BSDRqZlx5ldACMqs9gEARQDa5hPqi0oTt7QJ86RYBaU6aE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iakCqT5oY5Cv/IARjVhpMUUUsEbDwUk0ncF5PdJ4hMq1iqmSsnzttnAT1cSg?=
 =?us-ascii?Q?XIiTmsw872i/wt1bjAKnPROmUo0Rk5dsYiSuN9zsdGjmLeo9wX7tYzqpFcZK?=
 =?us-ascii?Q?XA3pkMmMTb5KaT3y7uNcVKaHvuZj1nTOLlOMFq8yVwUHnpQLOqyLSjed4Hog?=
 =?us-ascii?Q?oCeJpL6ZjPBDliWiFaYhD7tsFn6CukJ6xve64rCwoQtq/9HcEa+/cU6dpQF3?=
 =?us-ascii?Q?R0Z43lSd4e460e8sm3HSNtLfAWkM5BVupfCDl6nAkCyGs+k9IUogo+o0Ruyl?=
 =?us-ascii?Q?NTP8r+EBgkOUzCXL1X4rcKXbPY2M4bjpFjrKyjKRjkLm0vIsbB8A4Bka719O?=
 =?us-ascii?Q?Hh0U8+P4audt0zcHbfvxLe603GiOsIeaFxqLy6pN1ar5OY4iOGa7deAVdiHb?=
 =?us-ascii?Q?mjPekJp4DpVY6mCWnBsuHKHYoF8xVOwceqUK0Po9I3AzD05OSwPOxFXcb36i?=
 =?us-ascii?Q?iKiQUEPyu21dZhrOE7dcHCZUXFgMAmW3RLOzLnkRgua2+z+7N29ienfJowak?=
 =?us-ascii?Q?DrylcwNSpTI56twZYAS01mtKBpfP0GzzaMDDrO3qmEpAyxNF9fSI7omlOidA?=
 =?us-ascii?Q?uKqFsBbi38kS9Z/iItO3fnu+FCi9ZoyOmhjQ/uCPj7uuoWMxKpywoEJb2hwM?=
 =?us-ascii?Q?CgfCkD3vxxD632BPM8jA++gGogkNJxrplINvO21YDFOXdXJJ0eCfAAy1Yxkz?=
 =?us-ascii?Q?ZF6UdboSGpzMGq4vYFBu9tbOEC520gf2sfvRHbIDvljkE3m4jqbHMwt43oGp?=
 =?us-ascii?Q?FWv49niQUz5cUBiyY3esRAVpTYB9srA3vpOm0FsrwD5HpZhXTOowdh+kz/+d?=
 =?us-ascii?Q?YgM56c0akmqGzkgnOGxc70pDDDZO6FjjwOW1C22LdoY9mdRrPYIXRwNOTiRp?=
 =?us-ascii?Q?ZbQZhll5n1XVP228ushE6YeQKGRctks8AStAPgNDPNIxiscVHGYB4wSriwWq?=
 =?us-ascii?Q?qIZCtPWxQHeL8hDPTAvxBOsktMU7Wbt08BxZiio/TH0uBXfn4LH0YwTV3VM7?=
 =?us-ascii?Q?4uj5BJ/7OJjuO3GFIPMJORxfGB6Gb27wyUrorpyV3YD7vXFIP/S5Pv701yLF?=
 =?us-ascii?Q?Fq3z4/gj5xIV/v26wCS1i9iFbZdtGnc8xvjBvBqk+k5bFMRZJ5cVNptpR3fW?=
 =?us-ascii?Q?bBIFaaKspQR3YVj0vwU8uGVU0lJTxoqa9FHb0UKqj0Nzd/jvxsBWe3HkyvnA?=
 =?us-ascii?Q?0/8Tsxg/7eNXkkkAgv8N0/kJwGpiaMGhJZ6Yk+VulkfP5uoKs60VyXtcYPrj?=
 =?us-ascii?Q?78KVl8jfnTaLo8OWdkgrNkgLl7vTzKDDhpFP0m7enqIs96KorAWDlVWKKMxu?=
 =?us-ascii?Q?D4SIGnxss63mJHv/NyLPlru0JSh477uE5uvuXa4BCebnRfHMDvPLISaiRrjQ?=
 =?us-ascii?Q?rHzzHvtZU81huChBgHYlevcHz5jyMPxM0q1jkBaJV4q666LuhGQ4NMJos2AA?=
 =?us-ascii?Q?qH5XwQ8Xi1ja2nGkBjIsZRcb2uEWIryWZQ++AhNYhzNAxnDm9ZupKgSw7sIg?=
 =?us-ascii?Q?J3bh3CXmqpy5Mb70gIu1eNf9fajj8wMtqNrcBqKwlmd67qaov3CwVg3psEk6?=
 =?us-ascii?Q?yeQHkxeOZ/RDRvLKf7kP2vm3wnJAs+ud0SlnSLqBOUmlKaX0yk7l8daKf+yf?=
 =?us-ascii?Q?oxdx21G+B9AqZ9LpuMYowq6ifQP6StsczSwzHh6c9B0Smncq4l21VVz6pw2i?=
 =?us-ascii?Q?dnjOdOqIWMnrw8mhaFmnQT5LgmxUYbyaB1lhb/uwc2KrkUtReUjdNCduDwTX?=
 =?us-ascii?Q?BBR/KawwR6e+kW86E2ePVvLXJQVK7evsl7zNK47o9dwTvlcP6k8SOVVfv9sB?=
X-MS-Exchange-AntiSpam-MessageData-1: CyznnCwZ76FSW0ZNNeY3qqPyMbBCQuDAlhk=
X-Exchange-RoutingPolicyChecked:
	OU5jSKIu8NOFhPQykrSQ+mO1XfYcjqLla0jVZJXLp6upzFUWfJkGAEaH1MsMUGdJJa9Fh9OY4KL4usUvwnlNwecXrbxI79rZyaS7XxHWKhf0BwkAMGP9JBGkpfwPCK0WqlPLosAPvpvEcJbbfFbFb9AncOzs76vY7DjANzZhI6Yk7RgLa/ksAmfUm+gw2KT26Qqy5IYIocM0cEnGlhm2Yp6CbZEqWIvgJ5jywQbt1vatZkvkw2V8wobqnGeIwK9g2ALtjsmPFGx95aUJRnuQdbViECevCloKTOVv0NO0AFVYYtWU1B4FmepF0374FZWA4Dwp2PY7/NGES+G1tKjQ2A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	i0BFhY5Ved9zmjXq99fxhRqF1+Doa558gNovz8cncRGIQF+38EROq49fUyXRii4yUTEXZpkd33n7vwu8JUqDm9VhnHwpPw6vlNmo1+GpJUcrE5OIjrMYzsNEC210UhIxeHFelk/0liV+0JN+iRmdavoXe/3e9+HJOiKL1Uzz+IPZAeL0BXATPggVt7Pou4UfbTxrbcbc/iJnvK0z55QnQDbExoTXPk2CsgBP3EkmQyjOWHYBTEd4E4+LNt+dwL9vUSzygIRJ0q/55VZFxXExQtZKU2zCksTXuh0zqALiyC2sJHrjlFAU4Z/tXNMadr/ILFk99aAEEJR9+phzhSp2WD5RZr9A0baLc+dA7TQGBHqEfJb72Kub8HJ8WgVdZd5YdXPqTnX1QotLqa7643Q9ENtq4a37bpsJQqb0JiO0kqwBIirP8Hpj7xLdPBWy1lbD9bdrgbM97U9agZArXp5OfnU2658E4xVEW8ZjfM8h2yc6kJaGpsliZ9V+KgsoSuvG1AFIZ0wOWsaluOmLBYwJhz0T9tInNy7Hml0MVxW8OnpxPMm1f0MRjpkMTlXTAoQhfIKqujdA3tehgwpTWM6ST4k63fAQrnQpCj/W2gMuMZY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 842f5817-f843-48d2-c0f9-08df544cecc3
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:07.8076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z4gnCr4mWkCVMZ0QVe07GpuHHE1l9RsNit6Y12u6FZVsWzsv6oU7Nah4WB3UsWYrEcYKLUngAakuaFdoCkqRzGeJP3BF94S0bbaG4xZfVm8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0 suspectscore=0 adultscore=0 mlxscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX/cF8wZZei7ha
 ZDIhBRzjgeLOgA3KIcjpdwu7LEeiNkeTjFtmgoxLctKktNFOzoJGYP8vKPIaRgxWGub3g+++l16
 +UEeAyl16iLa4V+Ie9zHFh980NK09H/yZF1ZYX/BWyl/xduiv6ZO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX2SDoTowecbxy
 kWMpyTR4qOpPVqsYfjybSvDvDHX/jxKk4VTiCOKCrLoG4lfAKClsvXjVSSEwbv1km/9K59Vku9Z
 5UyR8TJQoEXEOdrI7s2M6/mP7XWHxt6H0XTykaeHlycyesRdsKS9PHUuay25jzzT9SxvfilY1Co
 bN0KPThtc1XO/zQriugWuwcLXU6fjFfJhm3I1tpDq2ifCe4c16dfn8Cq5+AMpGxuXyX/QJJbhEb
 HKvKRR68kUsLeT+VXM59meUNv2QUjM0S9B6QUL6hSa981P0GPKcQf14dSgcRm+pfBtOwz+OzLLe
 L2+hWSLriCbVriYSFrsw3x3mGwLt2NVhtJzVeRVLKmTKwcysLpAV7K17Rqo9i7mBAsekS3LmHI2
 UZdw8q+UBhjY57s/f0iTc4qkWVnDtOiaMaHLTvqo9rSuunkWKykAvf/26n4qRfdq2ehbhtNa6EI
 yJdWpPvUsO7N6V9Yjdw==
X-Proofpoint-GUID: qpFludS_aEU8qW-avxvv5702a49PAQgR
X-Proofpoint-ORIG-GUID: qpFludS_aEU8qW-avxvv5702a49PAQgR
X-Authority-Analysis: v=2.4 cv=Jr9kP84C c=1 sm=1 tr=0 ts=6b168a77 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=93g_vv35LisAix8cL88A:9

Initially had posted the last commit (== v1), but Sashiko review loop
led to a rabbit hole with AI fun.

Thanks,
Siddh

Siddh Raman Pant (12):
  ocfs2: reject local xattrs with both an empty name and an empty value
  ocfs2: reject xattr names that overlap the header or entries
  ocfs2: reject xattr bucket entries that overlap the header
  ocfs2: check the layout of cached xattr blocks
  ocfs2: check the space used by xattr values and value roots
  ocfs2: validate the extent list in external xattr value roots
  ocfs2: reject invalid short external xattr values
  ocfs2: reject misaligned xattr name offsets
  ocfs2: reject overlapping entries in xattr blocks
  ocfs2: copy all xattr names and values when converting a block
  ocfs2: exclude holes from the xattr bucket's name/value length
  ocfs2: use the bucket accessor when restoring xattr search

 fs/ocfs2/xattr.c | 255 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 195 insertions(+), 60 deletions(-)

-- 
2.53.0

