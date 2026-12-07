Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630545;
	b=q+zAVjchyLsYpeTvI7OVjPqjfNiQHBnbxbJQKCCg6TxnfG9csWm8ZaF6ika36MYm701b
	 jqs6ud7PKDkAVBzouhr2dUbNpWvVx1zdRLP5qx2yO7XoIOlA4RCrPtavmNjM2/C5cLkoF
	 hYkiA32pn0NDahEOjILZZvyqHK6QN3M3r11UKz+JdRDOeXo9PO4nGzy5KDu0waVMSuuSL
	 nInkYkaTTnXoOnaXMRkzA6qjUWVGWTOVOsBJskeC+uMHxHtjKU/HKzTKrmrCtBFywFGre
	 NN/z9rD5nFSgjTgDIMM6YPIELPmDt7EBwNEqjbAnNgwElZEKponGZ/izYtrO4OzXW7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630545;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=rPcGD4xLO9+Jkw+HKm9k/Ws41Yam35tbIzsw3h0FWbg=;
	b=NuH2SKTkiy9TCgNJDTuryG86h352EGKA/AhvVgyYHkDaggSr2l16Mz/Evsy+RIft6Keo
	 mufabIQLNbTUxWdWo8WBqELvRw4w9MKmtnLNHJUeCVlViWd6AEqV7Bv8u4WFd1Iw0tjZG
	 GpldBm4AWPSza7VHn0UZIePhEHPJ32P0PSJnE5TEhXN9vGsdjhW3gVQEYH88Gbw1NePUc
	 ykINdcTQ0loxs+LdZvpZOi+bL0Q/SXA9sIruM0MY0gxWbvRR+zpoe3rS/ly7jpLNwslw4
	 A7+yaK5UpWDKWIthGIvAuuY3Qeoqcrv+pnJv/8BqfKgAReXt5TmnZo9K7cZ9vKhBsBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=EeAPo0cQ;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=w0FLZNkb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B69F606A31D;
	Mon,  7 Dec 2026 08:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B69F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=EeAPo0cQ;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=w0FLZNkb
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B72U1XL936699;
	Mon, 7 Dec 2026 08:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=rPcGD4xLO9+Jkw+HKm9k/Ws41Yam35tbIzsw3h0FWbg=; b=
	EeAPo0cQEnk52v6gzVJza9AF9kQ7TbvZlu94NHIKwLsBYLRU/UTGRnESxKmGyOVx
	8WfYIFptnwEWvcMkecjmhStE/GfLT3G6/TqObFIhRP9KV/Ui37/GxWaOdBQ9rTSE
	0W5gVgRnfCMvFR6bmxJX5Gm/Uh4HP4b5f/ugvYPxsVlAAdSc9sTCYQb6yYiwlLdB
	SC5NojUeT2tfoIRpVZSMFTvIP7nlP1XmfSUg4W3QBKK+DoieT9R3HLGvPLiZ+K1J
	NXuehnY6IyZ/w54pTK/LgD96kpJMsD032jnuJdrbITFLa1+CEbKOiHXS09NbpWw8
	pHeuh0AM5K0jTMyBJpda+w==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanahb6q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:16 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77SeOw2502626;
	Mon, 7 Dec 2026 08:02:16 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013055.outbound.protection.outlook.com [40.93.201.55])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdrerjvjc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:15 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vnKo8jcanJ649LNsnqBZOWzu/3i6f7UHBgWo1hdYksqzO2pg3Wt+R53OEsb4AbmUXW4krNNfJOFn2v+2mfN/X+O8KX70kopGAF3pwEOykC3bFt3pcfOkfe1h7TnqALdZTF6rlbMgi7qLffGwZRSmG2v9MiVbPRRQU/n+Q+FH1p2n9MA86LvYLKAhHx/HoO3+SK22hTTMCW9IVrk5qVfGVHJVvd388sjPYWPwdpmg6A4cXLrl5eW7Bg6s5szextXPXKy8ORh+qbPcMRqYwn+KUugNa26/p0JF5AEnt/DUVccExlUYdhWSZMfEoTzp14qJDcrs3EXCdjVp0OlMf+wvnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rPcGD4xLO9+Jkw+HKm9k/Ws41Yam35tbIzsw3h0FWbg=;
 b=WlaozZTduMk8X4C3HJcCud2J68GRBwvwV8iETNSJI5egFuIneIpuJGRCKalGkjc77nUoZNZlIi7yp3BZ6AY2cwJj3qZHYTK+tBWKZWD+ySIgLEOw273uzDF8VVmopzwTwhWwgDtJV//b/NlVaEGD5WcKLfH1t6+KVP6ZPKEbym03oYkoVh2XHx+ehTgwjiYjNXhd9DblJPXhwNg3wVCOeG08AP03UVrHUeaP9l7CvGVrgwKUt2XNbv2lc2p6ZdOgjS3Z1nAQPNJBH84xBRahwZtTrvlo33eZYPlGOpPvS3/75uJbQqWH7CVnnNzfB3TCtIfTiUlSS0a88QROfs1Fog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rPcGD4xLO9+Jkw+HKm9k/Ws41Yam35tbIzsw3h0FWbg=;
 b=w0FLZNkbKjuXbneCgs2Og3YyYWUB4KHD4Y2ZFbwIpHCQrkwsGjhiky04o1cGmJc4V2/HaXF8LYN5Le9wVu4n/5vls+89EFP8jzs97Y8gRK5Z4SJ8Sg9UFZcSGzLakjbNi50N5I0gaLiLq5I6wvjDx/Hdm7akFfuhGkJaMYUkQRY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:02:13 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:02:13 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 08/12] ocfs2: reject misaligned xattr name offsets
Date: Mon,  7 Dec 2026 13:31:19 +0530
Message-ID: <1b60a3821337ab43dd35c93648a5ab55a41f90af.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0050.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:270::16) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 5f801aef-fd34-46cd-5e62-08df54386557
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	wz4zC+hDcHijvkJQU3/BkjdKEObiXb/78WG7gcyo9xbqT1godoNm5HXFvCwsUWRp2fpS9umZpOXQyZ9Zk+IyXcqED0DirSmkqqPZfvNM/f3PHqeBXldKJ6F0wmCtxmr4+62N4svJ9HSdg4RfO15mlwPy5kR5LoZycjp4v568XyZ229v4fKSonPatsDAonhJ88u1fbW/nQuVCufkqOBERFxCwLUUT+GMhGMaw649zTo4MonlVwP+B6hygD0QgONIYO1cSJO3mkJz0PICQe7tpS7tgegUr6iJKxHrdDopcvYj3xXq1KvWWYcsYRGdFIi25hYnng+voGCVrbluxPcsIaHkTap1mqsldRruwcycxqWnvx9JQn/w+kuh5XNAZKOUsMDq5//3riTmX1RCVY07kyj6EHT0MwnIK4YEIr4wyTLWmYP/DG7q2Q0psZW5VpQJc2iA2m0Iv4Cs3rOFdJLaubU0Kmn9FGGBnvmsNn+xxC2oBTQQ+ukmgo8QWID3/rQ5kbUYsOIfYPMhI9VGEtfA7VcyvlCmYg0IRtUu5GBYTC0j9FIj/ZTYS3Kr6se4zS86iIwGs+o47T4+pcNe935fTeVIJgOSrdel9KeEs01fqXh4FM999rjR64szFpEoMGcKL6frZPfXwApkEbdSVFvuk7RRGWr1OPeA7U0TCDAMVEpI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?L5S7U2ud7VXiojReErV4DBPz+gL/IXRa+BTRFGFi3IVb6pz7c/GJups1e48k?=
 =?us-ascii?Q?Xhjsv3bI2Qw1p/0cRlisvG7CHYSn7MMMI4VSx7W2JlXrB6IikUTVji9oulLr?=
 =?us-ascii?Q?AI/0LyKsBf7IpqMEHXvqfI/63CqfFKTs7TECvHcQ4Lwyi9Q/8IsvWOpYTFhb?=
 =?us-ascii?Q?qwjNIEClbmTr/CbcVEAfGgaPxYWE+qcQIGvcuekTolfb4Taj5Fwhh0FK8bV1?=
 =?us-ascii?Q?35ASyOxHT88RYhrORNssYW1KFWEFJkVc+fLG4JkZ4N8Z12fyCoKlO7DJKZ31?=
 =?us-ascii?Q?TTXd9ydnQx72qTWwemqLh4FtweI/Cm9GcTuHisRRHuuJAIyB2xoawNAVxvot?=
 =?us-ascii?Q?5KihHWr0m4Wn7Ctg7FonUwtp6PTjYdC3eLQL7NbXE2vIR4MDGmVvHQofmiBM?=
 =?us-ascii?Q?jczkKBkbXalYbvbKjpZ/RR8fcBMXzaGiPEQCnITKpNUmVmIg9CnEbDa0jvyZ?=
 =?us-ascii?Q?uGDAYM60iIYmo5GtkmhqIrGskuDHwaHv7vQbzH4wFTt64+hPTv4tlK1Rvmcf?=
 =?us-ascii?Q?mmaC71VYr+7KqXhJVhOK4rXTaPK91zOkl5s5wuwUfFv4H8FRw5pxkKsdscAp?=
 =?us-ascii?Q?fGk1fTfoP2C5PBIZCyTqXvPH08Sv4pP5c/6w59HEpTzALcjk0a+u6LmybUsS?=
 =?us-ascii?Q?uOqt1PXa++1Vb6gbsIT5nOQEP86rlOFPKkVzb9NnrFBNCGROiUZQj6LxM6YZ?=
 =?us-ascii?Q?jtDc3ccKtQg9r2OlpxwE4Oi/4A3NubeRuYboG2LE2lNn+dwouGjRMfSajc6P?=
 =?us-ascii?Q?f+nwn17Lr+4zUV+RAfyW6wKSjGAW/2GGeFJzWMXlKXqV6UoaJi1Cha7RTlhU?=
 =?us-ascii?Q?ixuaqFAYVHbJYB7PTXM2833AZg0KFKzM9iG2kbyiJlzt44BjUpDNRbsPLv1a?=
 =?us-ascii?Q?Qwiz/CHTX6B5pPkNkcdaeGqWs79NXYy4QZGbB9hx6W+Xk8TX1knn2XIvMEvO?=
 =?us-ascii?Q?3Ll7Md+rxeohjCLhF7sfj2jcG7xi5jsg9ChAVhRVyzEg8OL0i29dQCbJUy4V?=
 =?us-ascii?Q?4SX552jRK22dmH0YQ+szcdoWg2JAFw8TbxoIXDhbec77MiZIYAJ+c9zqXBvz?=
 =?us-ascii?Q?9NXU+1nGRv4S/XP+VLYEKP1AQgEOEobEPfGyiPs3kaqvLpt5hYEO5aG6fl+N?=
 =?us-ascii?Q?Ep6+7wozQ6kKC3K5s6y6LW8rf24F6zNc9pr3dy5seG4S1JpysgBPM4FZ6vca?=
 =?us-ascii?Q?+uDrGrDdz5afjaUSZgM3c4NHqgehfmDfhsWtcwkEBL/REXxT4TOX7D9z1hI0?=
 =?us-ascii?Q?gFFl9Q1CozEtBVJaBNGM/qnAtpMj0rYe/tpe47ByOP0nyWzMGWru07w3u1jc?=
 =?us-ascii?Q?LkjQ7sFYkhN9dkPhsdzBU8jRmuWk6UjXOUQ5ks1kKdIzn/aqlt4j/Dclh4o4?=
 =?us-ascii?Q?uXhGwHesMaRm3HwnyfkOhWcDzO7FY0MwQxjMDiWFeFMnFgBxMkNfNq9bFOyU?=
 =?us-ascii?Q?KrjYj5hyBu+lP/M5HmbBOgTon6Dhy6bZUWHGn3UA6MFL4qJhlv3OEhq31yIv?=
 =?us-ascii?Q?nXBJ6cmLULszSo2KVa2+Xn71VnIR4avC0/huVP7AK3JRXssXzoPWd5DOo7oM?=
 =?us-ascii?Q?tLECkGx7qgppjEmy6oU3pG8Ktx0r6P7tWx9Rp5wBuyDOUFU9TYbhgqjMDyzZ?=
 =?us-ascii?Q?0o3qrv0SMJ8QsoaDumG9r47PERmhzolEcqcjgFr9morMxpCE7vATOMaVOIy7?=
 =?us-ascii?Q?dnhQZ8zDT0WxDt0U+XS9M9LnlgsSh5P5YI4Erb2fTj7ErzbCyfGLWU8Yje0n?=
 =?us-ascii?Q?aadV59nSjyHA3gqLmUTRbdWienLeLrCPJNYJFaUGZvF2KfnoG/xOZe1U+5jZ?=
X-MS-Exchange-AntiSpam-MessageData-1: 8vZlQEufeMY0pd/59JQSD9BkIyUUd3b89Vg=
X-Exchange-RoutingPolicyChecked:
	Q9wFOjVg+NYLaLkxgRYRs+y0wCl/50S/isvmPZ3/W577SvrjGy+OjrDjvvhSfMTT4dwspdYa0c7pft30HkAiucTHItOh1pcCiYJ7fpqQebmgMoFyzhqnotiyUKQe2PnJashjZ5dprSwXRtsgouoSLhhFY6J2+frzcWnvrGqDCsn95km8p06mSB0FX6V0EkkUJsG4OSr0dljriuidQx/DmQXDC4+EIw4XmAEdKqOY1kY+Cy7Ui8+O9N38SNGzXAS0XnFeyAj1laePASMK9npxLiItp+H9gQJkVT2ldHuNyiv+D1qosWiDUcfUwoajuJUc01FtNvvScIARZnoFEM5uQg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Gj7c3fPysDx/yUJExxKYM/PxEm8pn36AsXe3DJksIV7eXHTD1A72SHJbxHk9731PclD45VlWdZDirV+5fHVNT80s7EfmCDil+eSWcHblz2vftKsQQAqrzNNndGSQ3e+CjeGlk9G7YWIZxeT6aveQTKKFXmrG/+7ERhSge8gzHekrBIn0e8Pgy06JPKqb0LYvSqiwObpRzaQoQGZKPzQKQT1WvHkCycTBDwocXsVrdL2icoQdtXMgrl3vVrQMxJWEUPb1gk/iqBtes/DJqoArhQOFdPdepfdq+TtWQG8R+sCNIBAtt4IQxb2kN7IlvkM/qHav1nDULeyaDNMOjENAuoMBcdZ2OsLGzpkFbMUcruNCGPiMXMnch/dCpQD7kWcNYq8VLlsqobnmXPnMA+GZ4472E+eTtffJiihysbtyWG2sypOrJDIaFL59BirfmU3icp83acDx9lJhLglNCM3dEgsOF0qgNeneTEfcDVsmcQSXs4viFo3DzXZqfRmJBk7gtUogHQj/G3gaeIEoNchKqxX6g3KnaD8Ro4P/f8jc7vXEbMwPPr+MRh8i0jJdemnCK8d4TRIsCvNoawvUk3cuaNpzhwHUQR7flFk3cfJOgQQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f801aef-fd34-46cd-5e62-08df54386557
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:02:10.8760
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ax/yh72//I1aXOcG7fvJGDqT7ut/RXIfaNZfQ6oqolsflAJ6Y405iTh7SymghQHg5l2CNy/6hj7V8hB3hq/RImmwywyfQcnAP7DF/RfgHwo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 malwarescore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 mlxscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX5g0FUpDzrTeD
 l/TdkLZeEwiFgFBACbMzf0LXso0oWGf7UGPCmmJl4Z1WvSN1nTixKZG1YCJduOrROix8vlCuCbF
 JiTGAgFgxSJtvcs9t/2ddqfYpaeAUUYCEILotn1QPhMvHkF4+oOK
X-Proofpoint-GUID: 3ZeIZT8cRwt5KlZ70jzlryB3IQ1M80_c
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b166808 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=zn26aNVPWnbDpJHJBd4A:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-ORIG-GUID: 3ZeIZT8cRwt5KlZ70jzlryB3IQ1M80_c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX/EgbvKfCZV9q
 VBbuMZ8rWtqnlc2HP/Dn472AXziHeLYUcNuUwMo4faoFZiKkJ/9VvUJik5KExCvSf++8JCg93Q6
 zjx7kK1UnjEIVzJ2upGs6vWsl1og4/B1oUQOKKHJVzIO8DH/wxYPsFe0LYi2Y0AxVD4Thr/pyo6
 l6naju/QvhfAHLaC5yj182SJAvNJ8oDU/ZDPlEMu6DHBoe4MJTyIr3Fu5tzoGyzSPnt7oYdcTbA
 cQqhq5a8JzOky9sx3++ipDucVo9yWq7yMExuoLbxNB1cl44DTF8zhm4yj5rK7aKybxRxtq2ExVp
 erI+2mn/VOSwcfd5DS+JdoFybvm9bRFW/3+LDfdjEeVPBmpredRfyUY6UZylVTC6ivwLnhmX16k
 +CMSJms4Bna/jCFUy4vvQjNJAXSQoYcKG3h238GuZiIzxywUI3ttVh1M+UJ1mUQXFhx3NW65CeX
 AVcbLL4JFyCDQfd8Q53TV7LwjRxHTooBkp9iLvx8=

OCFS2 packs name/value pairs backwards from the end of xattr storage.
ocfs2_xa_block_add_namevalue() subtracts the aligned size of a new
pair from the lowest existing offset. If that offset is misaligned,
each new pair inherits the misalignment.

Check the alignment of xe_name_offset relative to the end of xattr
storage in ocfs2_validate_xattr_entries_flat().

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 44fbb87922f8..e68462808568 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -79,6 +79,7 @@ struct ocfs2_xattr_set_ctxt {
 #define OCFS2_XATTR_ROOT_SIZE	(sizeof(struct ocfs2_xattr_def_value_root))
 #define OCFS2_XATTR_INLINE_SIZE	80
 #define OCFS2_XATTR_HEADER_GAP	4
+#define OCFS2_XATTR_ALIGN	(OCFS2_XATTR_ROUND + 1)
 #define OCFS2_XATTR_FREE_IN_IBODY	(OCFS2_MIN_XATTR_INLINE_SIZE \
 					 - sizeof(struct ocfs2_xattr_header) \
 					 - OCFS2_XATTR_HEADER_GAP)
@@ -1208,6 +1209,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
 					   (unsigned long long)blkno, i);
 
+		if (!IS_ALIGNED(nv_limit - name_offset, OCFS2_XATTR_ALIGN))
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d name offset %zu is misaligned\n",
+					   (unsigned long long)blkno, i, name_offset);
+
 		value_offset = name_offset + OCFS2_XATTR_SIZE(xe->xe_name_len);
 		if (value_offset > nv_limit)
 			return ocfs2_error(sb,
-- 
2.53.0

