Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465729;
	b=Yk86f0UrGKIyTtG5BFGnz32uZaZu3ueLmZ5BP5gI+hK9G2p2ayE4OzxSpc5dcpxYokya
	 ZEkit3ul+w1sKvjf36XHS1xzWZojaKkAyRtQs51jkGF1sbJH9HfIi28rW977jEnEefSX4
	 P/PiHv/DLg3suo7Z/OCtag6iQU/rK7waG5kapTtKVPDW3E/TWXtKP7G0LLjOCU4f/fYhE
	 RF+6JlIpXmlE4CQKAFgt7gH0beA+VGjZB5NPap84L02wNsP+EspDjY+gAHmpruQgp9LWA
	 GgPoJggkCuHFFLhjlw2yOLXpVzRTicrCJsXay6WxTTv/ege41dwO+pQ7YH2iq2HFzIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465729;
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
	bh=3MApDRs+jsix349I0NirpewyL7Q0YGXCKD9Oml96S4w=;
	b=azdNhrWv3tHBcna87fs6UvHEPVrHKxqllYGIamALz9mlB7uQu4qO4QZOHd4UA+7uATPe
	 /GeiGtGnEmNxNE/TbMrWS4v8Wqm/3Qa0h/9X9LVpAiFQaDbF3DwKFwhg5rEeCTKW7fq5f
	 khZGDBf4y5QqchKLsZYjJPUMztqiuuwQOFjXc0SYT+wLA1WZd/wBLzD1Thy3N7Lnzwj41
	 0WEDPK/iq51VL/NyTqjcXVUNHw1hUd140yNw396vROly7TWfbwnt8mUymbqAqYIHPb3lB
	 J+KXJBMqy5McUIfiAHDs7vuewaW/sNi1B3DYx3FodsePD3T96JJ91nredaattQeOByg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=QYzFcAYS;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=O2aOMeaF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F415D606A335
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F415D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=QYzFcAYS;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=O2aOMeaF
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5ACA472043746;
	Sat, 5 Dec 2026 10:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=3MApDRs+jsix349I0NirpewyL7Q0YGXCKD9Oml96S4w=; b=
	QYzFcAYSLQBx9FY0OQGoNweIco2gs9A0yrNrBbsBcChewfXdccwEnIh2/IIrVlcj
	jfx1YS2AEsQVsvQsjTj5OevNw/oDOmk3b9C2IW4xx6vrf8VABFAg2RkjuWqDUbCz
	KXGVGxvWvaHxKvnJyjhdPn/jRKiZCRUJmik7O7lSTH4hpx6fspWRPhu9ocOdP85w
	j+Y2AoVxINc/OPP9wCRtKknQiAdHqW/7AVyNVZ6rMWN64LzLdIa/sYo+Y9EVdjwH
	MEuhZGWEtatyLm86HYIxrh04swPA8+/37A+slGrFEBlsAIfnJj6h/vsTVxNETbN+
	f/1uzZCh3vY9G7rqLmFoKw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0g69x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:15:22 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5ABsCc2146175;
	Sat, 5 Dec 2026 10:15:21 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013026.outbound.protection.outlook.com [40.93.201.26])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jcgn001ev-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:15:21 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uh0gtW90raJNST4neIf04IEPmRhRPnQ7gF9BsjKyJvuq31mw8TpMY7pzdeTxf0dOtJ5pu65r6QXKLgYKAzzOWiHS8dxkQF7r13OchQ0Hv1cuuC6qIg8owh9gPLb7lSQyv0cGoNoTc4+PH3m0XNxeXpbqvRySEiEoOPK6A9ug4DkKrCshp/vRNtw6tQRPCbuuWZQxyEiwXN2bFRm1bYlnsKINd3xrysqp6jBnD4cATejcRDyf43WgguOhl2fPA+PWnV7ckvh/liCA23aimf43cIJEvQFAi2urofBA21phXa3Tex9Xm3oHWuxNaye+rZ+PamE3wi7I0VwSzPuGB/e+0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3MApDRs+jsix349I0NirpewyL7Q0YGXCKD9Oml96S4w=;
 b=CexZjgEpjvbE7EGBNpRz3W523ISSdOqlsxyLfivkyxqHNv9iIFLaT7uT1cg9lQ/Izf5OrmAh/7QE7mQ9viJsNc5fDhsAhZaxkY1UI93eRGuJWEPQwrGJdBRVvflKaPT07JbjlroFkEa0xC5/Q1A5KVRiuGM2uPQBqgdIic5Tab6LhlGbXmmk2hu2iPu6YOpc2eGKmqYzY9DghmCtMmMBDoZ3Cvg6ZMJNsrsRyOhRHodlbhnSVGeBvyc1mKYDAbdFzctCNWfZG0Nv07r5truyKOmUMYUc3FPgaiuqsX7PBQWwfWdoZNUoBtVpQrt2nyIzKLwf4MFSfxGo5HkkOO+ZQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3MApDRs+jsix349I0NirpewyL7Q0YGXCKD9Oml96S4w=;
 b=O2aOMeaFLnRB0k3kmrf9hug63MzQPzjuewQlU/egTppCygeJ2KnC8MNvP79UgzfIkFGaVasMTZp857/7oHEZR6u2OGCoCerhpeU9OQq+9TVj4sq8A0aHG/5Li7PEnEIYli8sfTuFKRtDzDDoKSp7HeIAPPtdGNN3baLSRtd0yZ0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:15:19 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:15:19 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 8/9] ocfs2: exclude holes from the xattr bucket's name/value length
Date: Sat,  5 Dec 2026 15:44:24 +0530
Message-ID: <e99dd24e224df1fde3e2b9766bd99fdfcccc44c2.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0075.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::15) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CH0PR10MB5100:EE_
X-MS-Office365-Filtering-Correlation-Id: 36ccf48d-9cfc-41b6-aac6-08df52b8aa14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021135927099003|261021133027099003|261021121427099003|261021130227099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026130827099003|261022115727099003|261022113327099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261026135527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZoJ/PoCIR7xPQallGoTcVneyhJ5ktVxO+c0wYJAGRKNJ0VUX2rrpxkU1Vo++b4yhxK4RFXTrHkIFxV4s1B0lZYtVVa1OueYn0gRli3wAVPdGRrhM2ajwfRWEiq1LMKNrXeXUV9QCXPA84/iTfh2F7Al3D9mK4Bi/4/g/2Qh61nHICnNPVLjYbQJoU1gvCMJ42GbQJClqv27mLq3myCtkUhpNl2yHGAajLf9v3wcydA4RS9nkG3lYEMrTs+9GfqiATIgZYy7F22DbNKVKHaVAQmKzToY2+4q5l23C/CygLd3df9TMDb75522CZRz1X/xbj9j649iyUesHMsMXHyjMpUrKW1sTEjiPsGLRbJydPUwwP8n58VCVQOgx2fE+legxEJOI91Cx9XAW/vgsOCYta402TnhEiMXipBVOkTmo16FrFH5LiDZfxjzIoEexrNYdkVvrUm7Y/gItCxkWiC9A8wATAlXFuHZnWOF6mFeNHp4UyiqZDh91qz6tKZFY4GtEAH+LaB2AdsdbxsTwqzmO6RGoWITPFIuqyOSLMJS8DMyx0wxIhvTZK89T6eCy43ugjNC4OerolNj/NcMJ49/CL5pky09bnEZfd2/iX6aAbelzr3E14a636sj+8KbWUu9fR4KHKhb1B/ieFIrJUII8+k9lTCMLQc0uGFyVuNO0LsM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021135927099003)(261021133027099003)(261021121427099003)(261021130227099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026130827099003)(261022115727099003)(261022113327099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026135527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8UkPBPsaBPUmz57v3/irZeWXzgTabm3aQHJIHuAbQP2dI5kigyMkJYZTBG9v?=
 =?us-ascii?Q?3ZdthGPmlsGLiXi93K0N8opAOA7ygi1DmsD2B7ZmcT6Kw1m0z86ll+1wNwGp?=
 =?us-ascii?Q?CKaVcIaf5QWjPKf19uS9XBBSYhrM31BCZCcZBQMw5lNXVaoFA9UPGF7LxBDy?=
 =?us-ascii?Q?7ZEwUjYkdAPhiwSN3agHCqex+9JHkUYRiXGUNvDWABRODulb87eJoL9ZE8nq?=
 =?us-ascii?Q?6+jKgTnMaLXtyVPaX9AZ6zF0CUNIoVwSpExDSk2g8VRgc+V2F1YVk9yvVfiU?=
 =?us-ascii?Q?nyA7iobLebmHT5YchSYmzRD3Ikyxd8jo29nl8hefxqSmldg1Dvdgs+WTYBON?=
 =?us-ascii?Q?mk6GsMS7c4wQdOVIbbydT6MoL9/UqbEEndaXbVWKHtf/KismEb0+nxYdAt7h?=
 =?us-ascii?Q?G2mTDzdv6LiFIFDKTU81covlSIZgU9ZYxtvYeALeSjTXFPOV9l9uof1gvrw/?=
 =?us-ascii?Q?jVJERc8N1afgLqFXmblnsuhWa4fE0g8NBeA8/VB004NWEo+lVPkUFHj1exIG?=
 =?us-ascii?Q?8NhAw+9136Gq6DTV8d/VWuQpXSwFotcHojTynofaRvcDkK5m2fnVW5CWDvsT?=
 =?us-ascii?Q?dI8Y7/f63soFQvRqQIs1A64olImwP+G41FytigXk87Hassbms0Yc0wHYOQsN?=
 =?us-ascii?Q?NhX7cW4H685h6QRbEWwjBuGyqjM9Y0cGrgV0THKcBYTLPbPxdAmKpcTC6ymC?=
 =?us-ascii?Q?fSutBCHUdsu4P6unaT4VZKObJ8OSGphQ2eHfJi3ZoAqMsTALmDaz/MG8dA1F?=
 =?us-ascii?Q?ZHdJ+k4c2qtJULa9ahSp5JzkfU1GRPG0napY56mzMwam818EQIOqo15p4/nH?=
 =?us-ascii?Q?wQq4sy2t9VkJnzlbd1x98oeoYVK9WQonOqrWs0IN6CMxHlqtL+ugxHqhPPJE?=
 =?us-ascii?Q?8PLnTPhMI5bCEiMQCMesHUj/sdqpJEzjXN+JJSristsePnDJk+wyhFx96l4/?=
 =?us-ascii?Q?IflaYU6VaK3kf+OOD6WLAitXXT32NHASFwAGXdb9CmUXRSiNTCU/a6U62BfV?=
 =?us-ascii?Q?wSlK/54Jysi1Xr0lwAvLlXloHjmX2S5OaX92aqRrH26mFpktOo56PeOkmxeV?=
 =?us-ascii?Q?E6qDFliPhHP3Rb1h3HcOHD4IzHnA5aCTpT8xNpWE921HJ8zxaIqUd2YVjg8N?=
 =?us-ascii?Q?M7DciO0DXwLEKxhFWoDCYc/aX60nYfsVYoa0dHNmFMyzPNiCAH1LV41pmIxi?=
 =?us-ascii?Q?2IlwEfG2UWQi5l5WrMPQmq7ycxD56PVVSeO1sLLNWClI09siujg1ZLR/ti7u?=
 =?us-ascii?Q?u8m7MimlWbpRLnH8pQUGkXUln7zEK2R9FM8i0vpU0KYwiDGf9PzVPvSc93vk?=
 =?us-ascii?Q?0OBKmrIY/psL5jRu6ya0H4vTFYo7TQ+ew443Qxs1uNxq+okHihYJ3QEnECUC?=
 =?us-ascii?Q?jpxAhYQYQbE8EVbQC+/WEs1fO8jCd/Wtp8je2B2KR7VSewwmDLlhQy0TVIhg?=
 =?us-ascii?Q?YHnaxO9wVxlZLtN34qpRCBONBxsNNSg8qsOZ1c7F+sSR2xEjCafP5PGMhJgy?=
 =?us-ascii?Q?xSZq4ayalc0bBOPwOJg6C17+UGGA51hMiHzEMLDsodDyC5NJtqArtrbgRufC?=
 =?us-ascii?Q?dWD+4tKVOnrqlSaiOPJxX37VUWZ2zXKU/As7hsIlSPedFE4ebvLmB2X8FGM3?=
 =?us-ascii?Q?lBsx+MzJZoicVwIvs/jQoiToCrLD4hp4VkitsWzEW0lS7WwAHvR4BcAd6j6z?=
 =?us-ascii?Q?94lHBGMTHdQfCU4zYg1yE5/WC7OEh8V2l+/ghOVIr/Tm/pZYFG+cQ810u7vO?=
 =?us-ascii?Q?7OrwMT0DCETkBkAPjYmLvyg6pqvRmRaOZ/ElnKEqvdNgF9xBMkQS8pj9FB5A?=
X-MS-Exchange-AntiSpam-MessageData-1: kY+jubyNPEpZM1qlKhmVwtcvhXmLj5PPasU=
X-Exchange-RoutingPolicyChecked:
	SxoepkWoz7WC67XP5VjYY5yuml7YoT22UUAmfAOEhVNXExp3uQ7sQeah1XEzwGeeBJRVSirTawHiWBAZlr2PYXP09YBD8A90LuyXueVe7F6H8u/WP6nB/1uGTCqeSfGYx2oSWiUZcrpLCL58MK0VqM5jhUxmJ50Wh8/mHKNytfHl4+L/jipbRbQUshUtsVIkf2yIixkKvaXtmmxJXaaMJ14vBUrW+RAQzBi4IWz8/pSJM/laSz000gqeN9hvKtqVU5hC41T3YBT6V/dJ3I4UJfPLrz/CgJSrw29ecORFS0Lrkl/UV/ez2hnZPDwkQOXyZTf0cW/KvPfPSTtgFzUXdA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	DgW465o4AfVAvzsHzmVUXvuumRgxa5dKd8I3MMEcNJqbQ+XtRNlYoECz3w1gykOVV9wvrutv19DxBECfNuqSzyAlFEpWqVIncMRLA3wZnNlQGadUXxCrpSUrVg3p3V7h63kyPUWISuauN3hTQaJGs073mVK6ZxygSIWopr+s7xR04FbT0uAmhq+yjYIs8aMwN2o4XTxPUX6psb8N9qbYrc3CKCOXMzoURPUiXip4tISHzb/PKVZOPE2EggtB2fpuBr1P3xZHBI+Q9kATQrGREmqER2a+ZKgsInImBpnltwfc8h6YDploW+KH/RTsc2veg6h0hK8UZQuukQJ3uc4nFQ2YesIAwDaejq1Lldwy3gpg5eBD6VCU/rljcFkmBUMHfFiVXQknVLVjPr4wcFczMaWybn+EXbaywq4fpwDDb5taWjK+pqP1ilZ338/KgvaQEJsjgR3oKAiFgFopB/kPgNvFu/Ofa7b5F/lJ1SopxUtLVvllcIN1F1IpRfJdye5VpPaXPFlHRVDSDzFEuh/xnNQc4l85uj6wa0pee2sxV3j9aj40Vhe7p5iEkBNoHrS0vaJWdFc3qbAgYVJdKG6F9l6pw6Be4pdq/LYJOJUFu6k=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36ccf48d-9cfc-41b6-aac6-08df52b8aa14
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:15:19.2371
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ETQdzexjSf3l9dMn9WsFya9aTJ+Y9AYKv66DUwjlS16rw0Bu1d+cL6pYeqn66YqPKIoMTPFaShYYaPjCGbGOZouQYwoX14EYkRVeqQl9cyo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX0PBrKetzqArT
 IElAIKqoJhbjEWLlh45fZinuofP60DpX41BgrC+LFwij+YtfVIYxMfY3P9XSYgSl5tT8+f4YpWE
 2+ARh0AswJlb4fTbfrdW5ni1MTWcsSooCa/iTSdZKXfxlPycjA3x
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b13e43a b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=PVQuu1JMX3QSB-OXObEA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-GUID: 2rx8Y2-ggvi3l5GBAvlFBi3gw6DaDK2E
X-Proofpoint-ORIG-GUID: 2rx8Y2-ggvi3l5GBAvlFBi3gw6DaDK2E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX+ijw0XNJLgzi
 dWYj1u7VfOY+3i5flkbz+ew6gQS/B9+qIDgBKu/GIhmhNpQwD5+hwiXvOErMa/rM0pD3qfksaQ9
 Pb28X64B1I+/rNcDl6Y27aIrWPU06AlIU8ExUglS4IOqXBF+Lh7pM5bnxPgR2CSMmc5cexx2MEA
 dMlAZeWdLoMlQ7WlOzfZw4RkhNL/7WpeY3R91qVZ6BXLItiuWT2xkUjDuBE5DOUcJxQWjtraeiK
 gQ4GesKp+ogAHl2/dfjtdlsTIxw0H9qd+E9hhxQgzRux5+aisaa/DJoUujPE6ek35LKsGQ2A8Nt
 M9uiiE/RQex22xNEJL0RbsZJ4FX+3eqW84Q++jKp/8gLSgjK1MAzf4VUWu5Q0HKGJYAdJ15rOyT
 jhgJSk3c6CvVOqe25irjWpy/jbxYrqCX1f5T5MYGVmNkm7lccXWLkWiAYKEUJto7AwZ/UXwKkcL
 k443n4A6mnGs1M4XItHJAUZdWc/qnakmSn1FwskE=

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
index 63f62a15a68e..d45cea78c7e0 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4745,7 +4745,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 {
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
-	u16 offset, size, off_change;
+	u16 offset, size, off_change, name_value_len = 0;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4788,7 +4788,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	/* Init new header now. */
 	xh->xh_count = xb_xh->xh_count;
 	xh->xh_num_buckets = cpu_to_le16(1);
-	xh->xh_name_value_len = cpu_to_le16(size);
 	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
 
 	/* copy all the entries. */
@@ -4797,11 +4796,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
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

