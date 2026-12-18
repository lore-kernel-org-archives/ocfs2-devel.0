Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578303;
	b=JgceRXOdUCnMN3olyet5htsd4kzfwXDNO/E+t+Z8vGC6RT2Oi7ZZ3gpwT5+YCQavDrp4
	 UlFdNHsGqtGrfi7vjAclF2YOw5wUKh88jiUa+Sp5KhqnVslD/sV1GJmZ5JIX1o1sB4AtL
	 CdbIhhLOEI3to5MdYIhBqbT+iGMyrFaB4kxfKYDERQrLX4xaSZgnUBeOSSA3qfwqbG9xT
	 ryJDpvcAAJIyTn2wSfTdGOP6lWfdAhivKuceoPe+3hfuk/SWMj7trGWx9Opy5lCHTv07S
	 +ZPIrsdAluKW4NCrJr6PzrFpJzlEWqgFaVYqgrz31iIaIjrSuwvPtgrEhZ/uu/O0cuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578303;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=;
	b=13rHX3v53d9uwc7d21wJKGYo+0/bVqAvLgJpyHOfUvrOVJ2i5J3DEPov291pMPM60ZV6
	 oeJcTzxsjf+SoATbpuNlS9CQYRk6+4c6YXSMU9ES4n0HGza+jPMHH70y5BwQjiDoloipP
	 mfPtbF2m1W9Oj/wy6sko5uEiQHvGXfUdaR/CXFJbaY6Ajt+pwPYkTeQFMKp24oRGqZf1B
	 AogbKwSo+4mh6F6LSHVeEwfD+p5fBqQK8UlJcWsA4GJLiZQkvVjYycKP5um0sNFyiIb59
	 FttMs/v1x/OnXlwAk2EgE7AuPEMvlmlUbfeoeeX17MsADGP9GV5McO76gdekc8aMGUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ytyP9wpR;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rQk2leZS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77972606A32F
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77972606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ytyP9wpR;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rQk2leZS
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKV1Mf1467968;
	Fri, 18 Dec 2026 07:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=; b=
	ytyP9wpRn/O8xzhuPhZX2NQ5fs0pFyTWr/xyLUgzN7LGncbDzAjZPGd3ire5iesX
	PpROoOvPZiejU/WTeeVvuOYusxx5S76hhnYK8RJoDvYvEoWPDihCS0f7W39CROng
	BpGyZfdQ9oS5sLzDsCA/hwsQAOvzCaIEO2JNawpYhK2SVbOG5uLolY2UVG+OA3xl
	YJH+QcRJeZ2+UF6szgkyaaZWcMg9AtBRzl654AKOyIuQKQ4GyUPx715N0dDjQEK/
	C7rIuOaLT6s+62BStUzzz9rCDM1Ng+/4xFYyYVWQ3+xH9oozwLLcC2Vk7S6kQW97
	3APwD/b963eizeEqiF3gwA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhq0h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:07 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI70k1a3701175;
	Fri, 18 Dec 2026 07:18:06 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011017.outbound.protection.outlook.com [40.107.208.17])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmu308mux-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:06 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Axh5rJmhXU0FbMXXGhgQ1zch5C/nET+ltfsgpdg7DLjDvpO7TflHfa+Y+zMeGWp3U6WM9JDMZ2Axbso4z5PJ7SvERqygzyJpwBzaLg8LeiuhaDNvkIV0vq9mpu6zRUspLUAIt9Vn0KrwA7eJAWzMHa58ZGvKlwjdSDqwLY4jbEIVa4O49PVtt0wfpllB8g3j4Kt4TTqKedN8M4sC5kfUjYsObKyVHcP0SZIHwuqxjO4u6dq5bTh+2JtDTcey6rgq8cwx15Vdaldnpg2871B4kIkzJZXk+Td4IhPyqO9Vkwgbg/BVOue8+rlDShRtx+wSfrzXlias0IDHRK5U40kRXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=;
 b=YJ2ICokmpO4q4rIgrP57WLR31GKdWCItAB1Xyw8KkDJ2e6HFHdb6omHHGH42zJWvImtdN54h+feEQmqLHJWiU8S0dxv+500DSNrsd051qocUqxfF7QXBVIW0026ZlECc9khb6YMkP81zMGCaX+eX4BcKc3DfiqNZzHaBC7zvrUKL+tQ9u59FCuBdg9/mhrsJG48kaoWWY5GLVlsqslGeylPBCCOg0+tIHR2d+YtSL6ZZkziTQwKe/lfXJ6CBteoSeKyJvcE7Gv81ZpvT+FXgcVo65xgJ8Dmg1dayy/h5gpU1Mnlck1esgPiitA8Y+WFdk2JRg7qmlSqy9yRK0+nbJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=;
 b=rQk2leZSmXH7vPe231h2AwpJHRT2XlkKgwdK6zNW7ssufLMtlProRQRaoimARTmnBkKLlzYZv03pm/hKjW/rcgiO5jUv+dHjHUbBUKPvA95quL0RsZfZRXUEE5y6x05NqZjVxU0KnGiZSuWzL8Wj46mTBinhr6zFdwOPkSB3lms=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:04 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:04 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 01/12] ocfs2: reject local xattrs with both an empty name and an empty value
Date: Fri, 18 Dec 2026 12:47:21 +0530
Message-ID: <2f5d25b6e894f4223d5ae6e8302e94d6d0b5bef1.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0008.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::19) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|LV3PR10MB8156:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b5a87b6-bda6-40a2-b7f3-08df5cd70edd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5E/+ghqcycBOFNd4/lx0yGtKI1fnzkNR0Nz0L3UCOu6g1U2gx7peqwBRVinR8JjjcfbVzc8jl+JcVWgoWnaRC3RWu/6ocyhmKJUmqoPL3wbPxdVIFMtUFKiE7NljZRMWwrn3so6L4dn4Kwz2y7mROGfclQjJ3ST2s0XY4aL9VtzuY3qgVHPZrYqR9JIRkYmMkHEPq3nCcTcHXPb+imLtgcgLLzGcn01qKxSfi4AlO96T573uOBz3VfMPa7SKUVHgnNOIOCIguwnSEd/ZqkXVNFJJCt9zq/VJdJeEUocYORvtDh9k+ku88snuq6uVsbS6XqAxIXXDeXKpqL5pJYuvbP6VBX57sfbCMK2db3PF5D7X55fW6XFdzphrGXDGwWpEw+2rq8BIkmJ3SzkGUhAr/hC0kc9b2NsFpgQP1H0pIW+OU3XAfIwThOMtt+4tTEko8ah/wFBnRiFZeevsoCMUp2XCtWM53iHbm0AoBOUw8mm9DDW3aywN6MpnM+w46mBvkAyrzqndOuSfMmDiNv6IsqnQNJV5D67iOAV3Zv3jBhlqc67eFTPWdIPlPiwAWVzcMbhWOxyc3u6tMNuS15ak7ESVER8zcG2w6s9uXo7IsKw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P8xz3w2GoUnCFUoYZVAisQbEQtdVKV0jVz7/EqRc3feH2IFrdItVyB171SfV?=
 =?us-ascii?Q?8lbd0ObTSTYvcYjgK8P3r0qDi0+YuwvIrVI1p+u3Uiq2bdlbc07VJVudc/l1?=
 =?us-ascii?Q?4x+VqRL+VqvYfB8Ff226OoEvEmBMhKXLYJengw2tAA9XuG42t4yXVfrdUVX7?=
 =?us-ascii?Q?JvUw/Yib/3GaHw8ajsvr426gum4chxG6yH1GRk5Txga5GNBZimctKWAVfTa9?=
 =?us-ascii?Q?X9kPrJLr+0VNa/IP3gHuTcwYLPSIOrH7BGRCQOS2Anijaeqw7vi74eTwa8gr?=
 =?us-ascii?Q?elOyXmdShyhW4yQbXtGtnRt85RKTQIHYwiukHafUyND0lkJ7heCA/vY+655h?=
 =?us-ascii?Q?ljQlWO9eTSi4Thm96PA+2f9qySp9NMVogM7PxmcjgOidBcRhJDFMAhZMnuPf?=
 =?us-ascii?Q?OyuUzx7ck1vEVtCJvzGwwZs+7J/4Q68127TuLcf71D21uAzKF0Hjx5PWTTIn?=
 =?us-ascii?Q?ywmUZlQOe7swEkhf2x+gLnpSnAslj91wAVP6XA5tTkfHOh13qis3ScBKYVCF?=
 =?us-ascii?Q?aE/Qpache7VijFqSy0P34Qy6sYJEQzdql7RJDHCOS5F4dqLtWqtp8JlKnwQa?=
 =?us-ascii?Q?O4pYM8Ql8LQQZ63gQIDkb3UI0JLP/65wBty3UjlkKdTcXbp5jyLrx2q0lPuh?=
 =?us-ascii?Q?IF4tCeNrx29iqBV1fyYk2EMETC9G8aoXQMTf+jS/jXNzPvFhddsl0KnTYwOZ?=
 =?us-ascii?Q?yB9c1JV82nYXl124nPYI7tZsL5ehqeUa5ZCZj0EMIOiJn8mB+tjtOQp8X4mz?=
 =?us-ascii?Q?2CfM8TiDXMfFIwi/IH4vZKesoA8D6AYhuqZFJu4u4KezAyBU9xpD1XL3daDf?=
 =?us-ascii?Q?ZiXngz/a3FdCxxos6NNjrTs2J/amj9lc3oXBZ5QtKdPwW9+3hLQIEzYGjvU+?=
 =?us-ascii?Q?mXqqlbgNVh1mZDHu3WSpNKbhyKbR9C67A6fseEX8xOlSuyHWMOFwWt8aIvdE?=
 =?us-ascii?Q?MiFJFV+V+/46BMKtxp8ZYWJ5oAXGRIXTVHaxlxJc8Kvqf2ZZxQlwi28igqSZ?=
 =?us-ascii?Q?2X1+u/+dVWpwA288E1yGGs4KGYTu5O9fgqfAeCsaTTOYNjL6W7LzCqD0r1w9?=
 =?us-ascii?Q?vJJMo7iK135dXdlojminR2rzzuZykWfUSvAQHo3P6aqipdbczvMOVRGT9jMG?=
 =?us-ascii?Q?ycTtkwXJVARuXcKZZRO/yqm/3594hZEgOIJwUYiZHce7bAHd8ysiI6hJgbSi?=
 =?us-ascii?Q?/SbhkzE28nYo5kvvp/LxZ52j/jFcJdj7EKMVCNng/f95caCKHe712tu4UcSu?=
 =?us-ascii?Q?iggjTzcTp/fGIMrN+bPYHlueLwkwQoDEY4peUHtKjZBOm+43jdsF6A7r1/mN?=
 =?us-ascii?Q?cN9hLSaKcmuJjthDinwZ9BsANm6clDUmhWVvgFuN/O4udynH0BqcRbOJbs9k?=
 =?us-ascii?Q?N0yCVxZJqHeW4UyCiJWWLM+RYMZRJGShA2HDbFiJByL0AGMuzk/fs/LNGAZH?=
 =?us-ascii?Q?XUv/J5GIuqL126VR/+cRI6nbMAVuir3bWZcDoGBNlT4O8MmoSWFROAKdOeCJ?=
 =?us-ascii?Q?XdGIQgwK+C1U3iOnSnZo5ab4q6N01MiprOTx/O/K4elTaZOQN9ayMkpj5he8?=
 =?us-ascii?Q?Uab+SjLkgEa+26m32/fb1pnnJ/IixJ5mddnqcN5qzU6UDYn2ayuU31NvyPJd?=
 =?us-ascii?Q?8ecRyP0aLucmuPsbA3NZZwII8R9oRMyCoBk0Z4IruBAQJMVcNLCnQujiD1PN?=
 =?us-ascii?Q?FdXe9uzE+ybHbO5nEXoGYeFawATVSlnKxrKHOHT1OD7oGv6A8HY8ire/3mP6?=
 =?us-ascii?Q?Q93nN6rrQXXjXzVfLv2TduRWbeloJJc4iXw/YIaUeIbR7IuVzicAM7pml3FA?=
X-MS-Exchange-AntiSpam-MessageData-1: MBufm4HBrQUIj+NZsDmuNIsheVdR4b65Tx0=
X-Exchange-RoutingPolicyChecked:
	UjmUvHz6W3grHPjgS6V1piXIlKWphStSvIpHFFowySQ2I/b+vV6v9ZuAC5ynwwewQCIAc4ImJJhOlfXHNtJLV1/41YxCApKrrn5QN5NMBZl1RdmfrFyhmufB3fSgnHXTJjiToeY+dvBnMF2BwdxuCBHCZ6R5pMoBkuqG+7gpDp8cTdUxCttlU/tSDJp9WshiH6nHnurjYUN2Duw2LpmthnSjJvsNm45TW5/sW4x5opMxf59o1kIxzQegtHMWqAi4UajbNcA9FoKz5R3Dwu96Kji5ocWRyKxa0qGUCBQKxtYzdatMcQrl7sdoKxWVMMX4izdhzG1jywv6Kx7XpSWaUg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	elQB0fIsbIjFImTXTDRIRG85LZMJpX4nzfYbo9PB+5SMKVovT9stQZN28Y3fNKFCzEYtRVO79YxrNWhNmsEttK/gjyIGGT6v/OCqOGaO0iGz+230h4nEqRSAn811htoin1NdhS3z4W81vHrPa6tMZGB5rS9rllcqZw+kgAx3T7nHR1kh/WIH5xd+pfyZco9wvlva8vqaKDIvdbk3rRPVp2KTh3Di8Gz8oPOjzXuNo0f4zjfRpMYZ6B+yBAFFi8RJUjBhcWFZq3U6jQdXXNSo9K7+z2vFABgjT+z6QaqKEGhUsWAZc9qsPPlKzmGQuJ8i5FQdlYgtY6IrkBrRIcLo62vMLDoE6r/LscBaDOyQinbqrZSy2UhGmA7aR62oBR0J1yFDgCwdnqmegokBrJUL5Xk8yH3yXX7fPZAUB1tYot8evi48gdMIC7brWi5jFHFX0hPBjfYN0RW0R5H/VHgtuV2Pr0MKaInJAS8oPxl1pv9p+8FnEJeHP2hEK9YYCmqncm3/idZiITACt5QQAdaeu+bv//1AsGf0JBw9Q4hvDnJS1wkSQM52WcwBPcim2TpErd0zUP1S3WybdiemdcZobcLYppFJtuQepVdAYCwojBM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b5a87b6-bda6-40a2-b7f3-08df5cd70edd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:04.8365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2VFBYnoxt/T9l4vZsz/TV4Cl0my4qVjHZa480FCxLCqGYypsFl7z9nIe9gs1dj4DgPErGA2a6STmUcxHpJ9yUkWNSPiyOu4LNm3UxmF/BC8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 bulkscore=0 spamscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-GUID: 1sf_8umUpjyjpIN8T2ae_gvdM0Evj-yu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX/9M/5nOSBsXY
 AO9g+wxW1O4iTpYDDmUrh2oyWr+2sXZjeWVSh1g0UUbfFvR86M8EHnAgWehh9w28zMDS4GLJ5Lp
 w1CeOzh7FT/RmV2AgklYQeywfWxMNq5x3mfuVuLTLsg6YNmxdw2C
X-Proofpoint-ORIG-GUID: 1sf_8umUpjyjpIN8T2ae_gvdM0Evj-yu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX9eOtEbJ8vX2Y
 zG8eAOre5pSCsEk2/5amod8V7r9BYxFBIdvHHK5jhUSQ5JiuD3Zc7CqrUh2bn3IyYKW8kC+rqB3
 /Xz0QscgeBMPnG1+2pxpbMwvKtWE5YZGK+GvFFRlZopDRrOHtNNlCjZ9GLn6/1J+RtHjbq8zWeV
 f7fVzKPUsB4XSZLhQYoy/5DdzY/xYjtp6GG+w0KSvJHn0EvxwzD0tf9DYlg5P5uganugHioMTSC
 TNPeA3906aep1XqeSJSnBob593CO1lgRn30gDg9JhPENs7twgqEJndfGTY4LuX45J9YqA6OKxTE
 XfDP7mitQiGDZne9GWt2MLzpZkjGWpWYnWTxqfZRADUIgczgF1x9X5VRu8OpoVC73OWNMy2h6WS
 zJIL66Fudx2Yjd2cBBr/pmrqHYKjjrAMnQaha9gNnqRjS5Yx/hJ9SyQHyGlZaSDiL8HL9qWfeiL
 zhFC+4XyUC+qUyPipRA==
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24de2f cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=r3Y_eVV57GrTxlb8baAA:9 a=GvGzcOZaWPEFPQC_NcjD:22

ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
region_size when both the name and local value are empty. Converting
the block to a bucket moves that offset to OCFS2_XATTR_BUCKET_SIZE.
If the entry survives the update, ocfs2_validate_xattr_bucket()
rejects it on the next read and makes the filesystem read-only.

Even an empty pair that starts inside its block can reach the end.
ocfs2_xa_block_wipe_namevalue() can shift it there when removing
another entry. ocfs2_defrag_xattr_bucket() can also place it there
when packing a bucket, and the next lookup uses a nonexistent buffer.

Reject an empty local pair in ocfs2_validate_xattr_entry(), which
checks both blocks and buckets. An ACL has an empty name and a
value. A named attribute can still have an empty value.

A Sashiko review of another patch exposed this missing bounds check.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=2
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 71e5986bafaa..5fc71934b069 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -242,6 +242,11 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
 
+	if (ocfs2_xattr_is_local(xe) && !xe->xe_name_len && !value_len)
+		return ocfs2_error(sb,
+				   "Xattr in block %llu has neither a name nor a value\n",
+				   (unsigned long long)blkno);
+
 	if (value_len > OCFS2_XATTR_INLINE_SIZE &&
 	    ocfs2_xattr_is_local(xe))
 		return ocfs2_error(sb,
-- 
2.53.0

