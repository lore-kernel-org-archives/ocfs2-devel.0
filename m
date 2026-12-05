Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465704;
	b=MMjr0rtwYCftkaPwr+aJxFKrqKiVo1TVu0O/TCJrCieQNsfY0yw60nKc5wZncUDIVKWc
	 SbkgI4Y5QebcRW6JcDdH8tSLUaLB8FWY1QoA6MFapkjGnGAAMtqDa9z3aNLxR0hl+EJ+5
	 OGapZvhzstTfovXgiH+ScvzYxTH26jec33oXAmYcsJVO6hCrDMYvruBQA85NCxWUT2CWd
	 SHgHA8oVY32/uXqIvj8PBwfpn5prU+ePgZoG+Dqa1e8mp5+ZbjlWZyo2o4J/E2qW/bU16
	 UYshDYx99SJr0F2EIMNK8WYtab2s+H8DjlFxnt8uO2wnOXk5mFsOBNXdWtgFYmr5LBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465704;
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
	bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
	b=c9/gO66aeEXIp7zME0U//dHdyazdZWyPJYQtRWtUlHJVjTBMipYauqztyqt4HPL9as6f
	 vtMYta4Lib+YXAHJu5fYn45NUNQqSb9Qr5JWPnNwpJGg+8T48srQwvTwSeMo9bED3Pp6d
	 +FcZnYELnv9kUNpCFizVjfTw+gq3bbuO0mH/7MNtav3uQSQWytBTokvlRutP84WH1/nfu
	 +sdI9pYgn04jsG3BVlS8CA934hoq96zpaMB1hhbC4rYyU/+o8eJAChPgwNlgmQaHuZpXy
	 0amOa3KkO7HNJUYDu3moY3E18n63pzACq+8Ee0cmtM6Q9+JIF0tCsupK9m5PetDvARw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=txrpkF5x;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=uo6g1caZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AC1606A334
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AC1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=txrpkF5x;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=uo6g1caZ
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59hxYx1997536;
	Sat, 5 Dec 2026 10:14:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=; b=
	txrpkF5x62+z6PoD1JmMpvvd7uIbyVGZ++AOpXl+vSlIT4nOnyczAkOKgwO0cJYR
	V2lBAZKJCLLyxdptB0hvtf4Et4dwP6zNrOGk/Svmg7uOwxvvxQr19Sr3WSCgXehD
	BQ3j5ZE2u2VCbk727U4qpKt9QCOkLcP6IPGThvHdKYKHLw0jw/ugI7y5cux+85Yu
	1K78bMcuf82rNG3MRvBFQHHOSYojtbemgJ/kH9kedFmDB8Qadr6mF/hMwW2BhJcS
	tvRJnMqrK322HPiD+cErgV75Si56PfizVOq2c0otUzJp0O65TejA/KtdQyfKJmp+
	qAced6F4MP+YK7/5brucbw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0g69n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:14:52 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59mb5f4114044;
	Sat, 5 Dec 2026 10:14:52 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013033.outbound.protection.outlook.com [40.93.201.33])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jcga1gd3y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:14:51 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ga2MjMMK+3MIEKI9wmTUCiAKqXPaWzy57hMbRSZKa7ypJK2eUcDb7fLHEqIM+O9jXNlnkUhl1hK9kqFu5Dg7XJbL6dyLIGIEmZRiPx3wdyshvIIuXz8Sm5XbTdxdnMtpDT+/6qhvmtcX63Wd9lR94QItT2RaqCllfVzJcHwBm5Sz8MN91YmyBCFI3h4k5A7/CpkhsjFOELUQdq/JifPy7NbD6XeSmSmqmnh4t0i4BnSvjW6OIH+j8+hKYC8nsqmRoAnSPAD1GRWmVbiSkH7HW2yg/sDC7XdIidShbCjh5gwwvsmYYcS7cmZRAIEGRrGw60PqxjoFSzBzps5p7ic9WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=joFaxQQOG0Zbdo07XorJe4IArSee9csUJTGVanOQ4HGuVDqP8nr4P64cYF78qS5oFKFEdoeCTlJQo7DZOEX7IqBTv7Caz3anO1NkF0ayJZ5nbXRSxfFM1+TaoYErfIxwDdyZGS1eUY/W99/4E7Sin9xBw3lT6yw06fdA4OV9aj2VuV4hIxT2GzOBeZXE4gRrP87DGpqwMznotezE30dYPrBl2dH4/OhIx7y0/PfZ4WVLypQHGPfNZQR/a1F81VcQ5yLUoZw3e8pr/CrP7qwdKRB4RI8SeHvSQK6GeawXlmGWsYO3nZZJYZabOLIs1j06Fpi8r3NK6KLlw8Fb1t7l4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=uo6g1caZdQVNVxsNRT3aYgmJQr3mdPSXrNBljRLteHcKJkozWwZtjfpuvMwslKgcSyg4unJscKPPRuHtFx60lOLmIHTxLmBcZjXMo937aplPbcjmzPhbzPavu8v/l1NCLZhaLmXBLAmU5WqeOBtJOO+jJeQQqQ/m2y71wNVk/DA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:14:50 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:14:50 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/9] ocfs2: reject xattr names that overlap the header or entries
Date: Sat,  5 Dec 2026 15:44:18 +0530
Message-ID: <ea1fe840bcf61af1fa0244c77bd02fe0ac11cb38.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0148.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:c8::10) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 30ee1bd3-5ac3-4417-f9fd-08df52b898a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/MRQMmpHeHaaknP/7OqOa5TCfAXDBIruFAM27y8GPE1EucH5FEres/iN9azDy05eEVPnuHYQUkkGAE5wc/5kQLMPNlO7PM8UTyuwN8qrUfj0g71BRnB6E2qyJK0CIeuDP/rwC/VUwgxJaB+VYfJvjPMeJJBtA9BBlZlkvb9ddBN21nLE3MxOq5jAI9Frvma39YV8mHxCGDb9Z/kviFRPyChYeOhW95ZpH2++IvCgOjkoBp3CO+ZuaXQRVnzXK8w2DZbB/lJs6Hbz3fmAvGQuyOi5gcWOQLZNlpJgPDS3ljiM6QJ/HprgpD+kyMqzaOsp4FXMzC5pw7pSxIilNQccm27T/5tpgc5m1bWcPkGCzc82Npl6j22O/o6pnMDL9a17c3U+92xl/dyQGPrDSIO1gNl5DjHtesrrMcnyOV3eE8HpQ3AuMjHn50x9AH8lT4RzwhNJuNOc9O5dWNmH32VHSbThuaF+brh2MM95E0bBMjW8QVkQWnSrylksO81hTh/5DmVz0NyjIz3L17W+1oeVhg1clb7/2y9bkHyokfbD+OV3ecEEAF1eZSZ8lrP9U8gMBQaI6JnTXzQ/EJrX/6p7snAiJrC/uUsz3zZh/cQmEVat5Ichp4xeRb+bxX6UXZQY9+29q6WAGzn1t0bIW+OjaKrKnUeQGyvOuJon0+30woE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?F/Dc5f2vTx3kUA20ko+XqnuLYo7/6K3D/ndrjOX0Ht3Ser3NBLPPwe48JPhM?=
 =?us-ascii?Q?9W72419ap3/OqtJKQXXkS7wu/cGMVsm4I64IB/48UB9JpmSsxXnDc/Uw0Dwp?=
 =?us-ascii?Q?fxI574MADD3Nm698pRqr1VAkBwDyagzu7Hy9u1A1JPF1H+3x1wdL1qB4n7U/?=
 =?us-ascii?Q?wSg6O9YLE6BtkPgr7fI2OAen50EdgCAutw2aZ7hupiZmJnVQ0L9QKkFimja/?=
 =?us-ascii?Q?M2eGh1ycB1uxiIo1I6XoDFpiVRMx6B47wBtacJS+X0jE5e1TdPXusin4w8I/?=
 =?us-ascii?Q?CachHBcVC+CN89HNS0j9/YOUZKOPbCNzSjkgqSOp4GrLiE6YfBPMmEzo2Oyb?=
 =?us-ascii?Q?JJxf0Eu89a7oJN/p5vbyBoD6UHqRcj4qvEG37x2KImcxaaEJW8AVG8nUtLdw?=
 =?us-ascii?Q?BeotHXydv2pZeo9NAuXDab8ocCqhg4vQ1PuZolUWA/DN0xWZSHzQNoUtejOE?=
 =?us-ascii?Q?Ux0Dw3e3sUh4LrS7KEoHHFWG+xvKUSvJuMHWOG67S8K5CkNrkvLB+xYUOa+W?=
 =?us-ascii?Q?VsbYq6LAX5VeZDS0bqJBI0ye8T4ZGzYMPvHaGLPNKURP95IVya4pqPdZwEBr?=
 =?us-ascii?Q?BnYgIvdQyNJsR4cqQgqPDNJ2MRDM3aGcttU/7VgQCxcFY0fS4iyZMlql4mdk?=
 =?us-ascii?Q?HD0bjnMYa6tcGLiuldamUXmg3NWpLXJJNUiF7AQJGOvtnSm0BD7uoMF5FANE?=
 =?us-ascii?Q?BRQ3FDSRMZKcMJxQcXdIKycj1inV/7XOgujJ7JGT7by4RI80i2X/f4EPvQNC?=
 =?us-ascii?Q?cJspyzAeSpxuQakY1eArfxLUKuoCKNY486+s0LntXxLF7UlmbtZcz06iSvI2?=
 =?us-ascii?Q?BizuP31zE04yenJMrOzOUMzpSpoIo0zOGBXfR7Tx99gJKdD0UnYx8MY6bd1R?=
 =?us-ascii?Q?CBsjnEPDIiO4yMU9JmtB4QWeATzir5CT8HS92pSbUmirtbFYiU1ZUpNbBi4D?=
 =?us-ascii?Q?5FYjLVfd8rHw9oGRTtQ+SxzXP/oZQfSXQa2Wz9pIbN8hiK2KlcAUiH6jKb0s?=
 =?us-ascii?Q?eaGT/5iDUH8wBJXIvCfv7XvNFPB9cnJKJ3HQGKT31zwl+r/mh77zdOna+kZT?=
 =?us-ascii?Q?aR5OZIVI2wOiu2C0QxpZHDUJG7YsFfhKUL/C6E+ag40CldVpHOh+Ijd+Mmvl?=
 =?us-ascii?Q?DYMyVJHNs+my97kOuAq8hQirepxBC8WYiSF6H5YZ4ini928rdtuuQpXfl/ET?=
 =?us-ascii?Q?m9OHsB9f+0Ib4nx5WfOUB5XzTDiwOwlzrQ6oyc3naXD4MwLS+YFBVFPnQcpK?=
 =?us-ascii?Q?BrtQxqlIfPSYm0V20PAMxV79qyPqHBwy1/wWf8eba/sP2m3zqhNEHyRHualu?=
 =?us-ascii?Q?q5O+5+QcxzxUAQqMt3yKfAXIGotX+JKH56cNFqB9kqYSvWvxDbXDlrifDMbx?=
 =?us-ascii?Q?9MmwQjeg2k9TU1r89aZS5Tsn/gQqxTUdVqn7R7xmLpGaz6szpHVNkfiCJitD?=
 =?us-ascii?Q?hS7oWEzbSUFcQDsXhsrD+5LFPDxE67CAcJBKm4UHvKa28cxlHvSUjqXAJLd0?=
 =?us-ascii?Q?zaWeu2FHBktXQQVDuY3j+p1XUu4NYSG4dlk3ng83+6uh+ljBKa1hjrGszgwB?=
 =?us-ascii?Q?GF6pOReH1oFF6Hx/TqyVqY5XztklqXbvhn/FmFdPOoD4dSI/LmgV4m7xMbnX?=
 =?us-ascii?Q?nmBd4yYYNqDC2zAfTVxiBWUl0EGI1MhukHgak+xt18JK18zOCDHomGjiFjvf?=
 =?us-ascii?Q?08oyR7082BDGlWghlHysQVbG09OMsd04BFfdaDzSVugftf5jgOGl0bDPVW6E?=
 =?us-ascii?Q?SnkyXTxwNGpyrzPMcJjJ/WRjAzNfNgIdobP4JL9l4h503780ytkQuz3N0boB?=
X-MS-Exchange-AntiSpam-MessageData-1: O8MvoPoTGfQthdCh2bUze7kGthImS2JrpFY=
X-Exchange-RoutingPolicyChecked:
	KEqppTAczxAekq9cIr+4HqttjxdHQ6hbNmPltFKVTyQwh3U3Din2r+zHaTv2xwVRtbNZCH9FFluQUW/jqOocnvhydSQjSWbzlcsfW9bWlGkXIw2QN0Nyk0/XV6D006K/tzuFRz7gV4IhcxWa5u27NrwHNC/Mn93uoHW2+rRmqmGGcGHRuhGV2OM2VC4iSUt8zXcEdP6dwRBcgPwBHPOvopk+rIs+bSA4jfCveNwiNrh1ZRQG+GCL5JLXV9RXSAYvqIlyDHs/Nj2Nex1vWOFNutdIiGsASGDiSAfE8jziT+CoBHDcVFMsCQ2+EIVXnB3HMgesgFWex0tXL4zxjqrLzg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	JBAlTs5FxldPKu4uqmIw3GOjKO1aGqMNDj/KSn83kcC56pc5nxTgs5GaN3B83ZRAEzdapyPWAWZhwW8BHZkjMeuh0jcqtI9CanhHJoFJWCIXJK5Fuzislb+PXtIbzTuwX5oDSBS4y3OtDXV2mMl31k6l5OgGng/hZuC2bN6Oh0+78+AgCMSeTpEAChQzSR0k0YJsf57SKQuPhRR4ptaBmHMEQujn1INRg280g/R7gHBzrQiGeIK8eCUjAKIZeVwr4ciJ12h77QTxK+1iH35Z5M8sXr6554x5InRR1GP2zfyVhGzmygiQ6ME+lBhGy4tGGB6s65JzUzX4RsPtmi0zqIJmoXc1NdLkVPx6N3cD1YRdNSqotBpMD2mGwpqmBXS/4kWDbio72pDLQYgZxCPhKmetL58VYhLqwmwd22ipGL334afNVOChDA6PAVZEAg/bx78WDI82aAUazAxrOnn9f3vGq31nbjsIxtxxNXcZ0hl95LCJhlESXYv4JFUCBD2uZ3JWIZMLU+cZRtnXJRW3QqDX8lM+GCT9EuTgrkdzYdwh6/c/Q8SWmSAPDneTgFo0wR7eZGr2sN1uhKH5AeRusIaIb+tdMQMGXz0zm0Y+2Io=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30ee1bd3-5ac3-4417-f9fd-08df52b898a5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:14:49.9792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lhFOxN/jxDj+CCsXp7G9q7lDbZX/HO7qwjZG5Ziz2F3Z691hIwLL1Et9CZ377xO0fcRT6lhcr8k8bJsDOcZrxNL4y9tSF/svZxw10hb5itw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 mlxscore=0
 mlxlogscore=999 suspectscore=0 phishscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX3zqOTq7iP0HB
 8Da4Bwme6iGohJ1VOmIN9KOItNNMu9zkmqqpT6f2h5Q5Z011jJAmPZtuPJcxxfSMjdMvUll0q9G
 egjCQvnfnZMYBaQenBasw8epTz77s1cB3jkVjqFrTAEU9c8q4Gvq
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b13e41c cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=7wtmsLd60SQ5O9_OY7UA:9
X-Proofpoint-GUID: 6P5WctPQ2ROWIUQmTpZiGTVI7u0qwYFR
X-Proofpoint-ORIG-GUID: 6P5WctPQ2ROWIUQmTpZiGTVI7u0qwYFR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX0mQyzuZNTgnK
 OmVSg45LGnrH8hVSGiG0XXBPBioL91m/hL59/y3ieTEZ2m8s2D+xawsu5wjGQf6f0OHxLN6mHUE
 JfKtvfG57lHEIMCEGEh4RDtR0Zf7r5AE/zpS88D2siqphKWNkmPvJV7oFsQkQa/rZ6136EoqZC6
 aS4OSj8oD+u3iWPWRM8rzaF7HhB604BU5Rc9oMgjyV7t7C7WU9OzshQCJ2c6FvTVBhCTaAT6KOK
 VTfJ2Iju6Ev002BFPYf+hP2tt4Q70fQPpdbc5FeSQwvu8xo/rzE7Q76EY1tojK+f7Pr9Dxm/lGh
 Q1FJFZaIO5gOoS+PmCjp2kGPNbzcit0bLUsQXYaeNtiq9+HsI8BKcF6sj0+sFJ2ZpnTPR+9h9Ov
 D4WOWsl0dK6TOU2Kyyf4Z0rOdIuyKxu6riaF5jCXDlOqYyBW/QSsV9MGINOwDIlBvtjDZvLZqwP
 qIl6z/094IGgKXzlChg==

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

