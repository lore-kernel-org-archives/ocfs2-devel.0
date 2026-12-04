Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398036;
	b=0Nl3+ffqQ+QT/YPiaa0nosKwwlcRMDGKXgBpmjYq8MflLe5OIRGyWniwsGC2TY9fSmYK
	 VVCn3VKaMJAY+lQNVThhaHJQlSOsV4DqTatzpfadWY2ifuKzKmzQj2+F/Ft9y35ibDNp0
	 +xpTOxwmskh9lLg+mGpq/mZgntwUV2JH+L27TIe3mKn1Y+Hxk3ahYNhbWZM6V9k7YlKiB
	 je97YumwNyev25/tC08Qngv3at2YPmnHlUWLKKEwqP4pVLPdEtW98Ro0F/cqofkICtyuI
	 zV3OSa1WdVg3ZgXgjdtBwAGDRv2Tl9FAFoEuPX0D8T90owKcz2hPGfZ4jclIMBI71og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398036;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=TwEqf63pTpPXqQm+rrn0k6tFLsrttJPzPYB3ADdLGJA=;
	b=2vzOElBKdhTgHpi2qA6+EIr3MoaynzsIGi6YVq/MPDrf9RzDevT1JnXmzMyoogXyjKe4
	 RNN/mQces1bYLfJsWIecbweXMIAMovOxOKvEJmQiabG/xPfXN6ODQGjaafdtAYiyFVcdc
	 4DjR076HQ7PnZL9svmVlz6gFwTsOSl+uvQKMSgTQU4NTFr0LBxV8q7C/WfjU/ot3R03TG
	 i7aTtp/sp/tZFCGY1i9wUUbyG6YcSXtH4/tYzf4JW4cxqhiBvy0r7Wqo5ac3XUcxDnzfY
	 RVZ+/8NnHMNfKcxOvU3plxpMgz0hAkLptr0BtUzh2dWxIYrwTHsD0BIvxDckDl+OCMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=5BKfRuSP;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ZxehGWmj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9FD606A335;
	Fri,  4 Dec 2026 15:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9FD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=5BKfRuSP;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ZxehGWmj
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BxSTK3829674;
	Fri, 4 Dec 2026 15:27:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=TwEqf63pTpPXqQm+rrn0k6tFLsrttJPzPYB3ADdLGJA=; b=
	5BKfRuSP9IpImjw9BMTU0d7eUgqu0xQ0wWmbDOCsngflsxQ+W7C55vsVSdXoIrIo
	xEPxeF+lymvk4gdyPDXxxbprxKYYgf2uEZcWlDKBSjDlF4nH4p7Qi7NOapVW1CM2
	HGchyvqQPNbxLMRPwS8UP+7lIjHasEeMP+1DTColT/VAgOHuK3fTaneSw+neiwZ5
	rZ4aRFzSRwNiahPNJcln/t0T4hlXhuTlbE91WHCP0HSj+z+k/AoWseXWQGGh2S4s
	1+BfCvPvoI8kxchuAZ5Rm6tLJh5ZOT7SNSKt4kbViIQR0GrK25eFWibB4TAFLJbn
	oB1JSQ3UuHCoiEULbuWKoQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jbq7q0mr5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 04 Dec 2026 15:27:03 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4FHXcw899854;
	Fri, 4 Dec 2026 15:27:02 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010056.outbound.protection.outlook.com [52.101.56.56])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jbw66x8s9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 04 Dec 2026 15:27:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bg/uMNH4rLymqpSwQpHRhsYHj5xZnAPDapFxAucjYauTT+OJz7XHPVhBS5ohJn9whFot2W8dY/jtB5Y4RdFZnPXd3KQGTgpusr621ejz9KOvwYhtIKEr4FmTTINmpyeBThAITJPSBotbwYVkqQ+miAXcsrkDp4RjxSmq7yzLrTtEuELzZQYQraVFTJM7koAjri2Ua/HiH7ckkqZ8ZD2cNNBTiiz7gMydX7x2ExbwEUJvwgywgQXpWRq85gIg9iFxxyUx2RDw5GKFO/dOa+b2OP6i16WnV3DMQn4UekANK2af8CaNx0YfMchmPBhjwq2kHyfbG4Kg7DJFPw4hZCrPTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TwEqf63pTpPXqQm+rrn0k6tFLsrttJPzPYB3ADdLGJA=;
 b=rNaae0AUKs1C+zoZQMmC6GCVXyddoIdjEYcGR90hfTRqsWiM4FyZ4jrpzWSGDhBmVnRc7pFBQl4uOKd+c9imR2VEOFkmMmQVFehNFG47v3adEhCdbnt9v/OfWVW5ne3w0bDyW9VrwMJ1A62ffr8yxUri+Ow+BWccvgm52hq+1FI/76UJIl0TQYSgWoaW4si/cPdEj/IxyS9BEorF+5STNEgil+9Gk6HiAbP3f9V+KKcl6ANfXjnWyVZTUHQhxWkE8Fm8AFmbM++8iwjsdW+/+oMs2/T75ASUHES4y0cAaqL5I1pxr7b4t0i6mVUNlJuS9wiGpErccVGUiZMNMfJr0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TwEqf63pTpPXqQm+rrn0k6tFLsrttJPzPYB3ADdLGJA=;
 b=ZxehGWmjzJOaRP2qk0L70FxLsr0qU9kO54dSwQW+H/okAChoVi7NV9Dhz8vdEkJtOKuUV/i8+iVH4Q24Lb7JN7zZNFSNW2wLZEN/j6GN1UpCkSuQm9p3c+N0sf30257MzFJupFWw17MVXYIeUqxUColXBd6jRKgpnBVBo1HNuvw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH0PR10MB4631.namprd10.prod.outlook.com (2603:10b6:510:41::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 15:26:59 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 15:26:58 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v2 1/2] ocfs2: use the bucket accessor when restoring xattr search
Date: Fri,  4 Dec 2026 20:56:48 +0530
Message-ID: <20261204152650.349289-1-siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-249784@kernel.org>
References: <sashiko-outbox-249784@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0002.apcprd06.prod.outlook.com
 (2603:1096:4:186::10) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|PH0PR10MB4631:EE_
X-MS-Office365-Filtering-Correlation-Id: 284a3c9f-4da4-4167-47e2-08df521b0954
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10070799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	axZpD5E74t1IdiY7psOVkM0USu4gY3+qffbH5jCzQkrhRN4N0ctUldp4pTD5rkSfX3PXggzjfDSrCweu8VoqwsIa1n5Cm7pg4duLn7Cxvk4hsHoDzg8f3TrLQky3tgDY1wSz0Y9YgY3wflSzoxp291ZS+JFKz32+fPfSvphucXJsYMstB5NmUogVEhu/9OFEiqJ0FfuBVKPBJN1XbEZ8g4wrUO04wb4scHEytgECa3G6TTvzQK/1iT8EOhNp8kZnwf1OwuqxUdgt58bmv8Qr+VebPj4fw+Dna1Torpp8wIrTfeFLvCi3p/F04W8XIT1JUzDFQ7wd7MyNu3/DESKXgBajoJc23RCHc5KAC1t1bQihihNlh9WgG9QCcOVg81Y/i9s8+Q1f6e8yuijYIW+//lbZd6G7pOFf3c2DLg4HGHG/BkOQAUaMsiOgmpCbwlp+O1NlmIDJMH+tF8bLJzlTzS7OJunFNUIGIY1ixoCxtwZcufqTaIG7IQVivqfbjTOTli5Kx9AmvryKzlkpPpBCIneL32JmheXNPaHwDCa/DGS+GucdMFkjNyoJCxE889CjSTG/DgDf/uUyKAEr4K4s8rj0VqlG+aoBkuS8sVCgDOPCPpTcm4VqZiMjMboOW024OljMaWiCT2j+hoHSY1h6LNr9NiK80v7d7/Ou8xOBDBM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10070799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fCRIRYi0eLWKy4ABx3rjp69iOI00pF4D/UIjFMLgKNLRpS8Fh687Kkcgz8DY?=
 =?us-ascii?Q?9QULY+0SHfQVi44bBLHxAEIzV4xGywEhF2B25Obbn16nOLYdW0rXbOLMwKwZ?=
 =?us-ascii?Q?0EFiBWyQmhUSCjFh6XSSE1cEqYRDGZAKFbehLH9xrx58dgB2HA/UYs8eDwXg?=
 =?us-ascii?Q?VhqeKFE+JR4hN+LJ9wh5z63wpwCZaJGClVBEy3S2qKWXjPKZ25e7RmPqBwSK?=
 =?us-ascii?Q?L4g01WuprCQ+letVsVPYBVcFs1qtH9HkYHRJO38zAGRmq0k4epGmcMBs1QHl?=
 =?us-ascii?Q?EkrQlScc0TBJ2BQsiUR/pq9TLRS3B6P7V6hP1n86YpLyYjl76dkEuz3GG/pV?=
 =?us-ascii?Q?3hCSUzdrQ5jTFDmrcjIR4bQfdgDh2dfLzp9XUrs9ebEvuc2H17W7+06jFqX2?=
 =?us-ascii?Q?PMDeckp6ZP+Fhhx0+5pmPrxZPKtw/cHcS0wmNa8YSVjEg3FZ0HRkFH6Oud/1?=
 =?us-ascii?Q?uKgBotDwN819Lah1DRQsC8QI07PvQZ9+Grc3JL24soBk10V2AkYdTA1EQqs5?=
 =?us-ascii?Q?Ha7K0Ad3s0EHPcfndCeSed+Zv+ty3U1qdHuRbbLUr2IrpTRQ+njqhT8QIUvF?=
 =?us-ascii?Q?NnSIgsB+RdniD1+j/EXtbs/XDXgix+p0BIYPrTR2cRgdJ0JlnHyA9giYCppn?=
 =?us-ascii?Q?yYPmqVu4TZOAi4rvjwZYBoi973/H4T0c7KvSwECtdKNqexGBoMoYvTVD1ATM?=
 =?us-ascii?Q?i7TahRllpoVew3VfdZyUZj54wi8tXBIPoI279F0f+QwEiOb4/VkQ09fmNBza?=
 =?us-ascii?Q?/uR6S5SR/sl3R3I0aClzufwVtqKdLlyWoTkDphFEHdBxCZ/5E3aKMBWp0BSQ?=
 =?us-ascii?Q?4JRh+YEnDYj2tlL7U3hNvcgqW4xiVcWuOvUKRkKG3Zw1QsMxaXdqh8CZM83L?=
 =?us-ascii?Q?wY+jGzHqAVZxkDniGwKl79SSYQqMCWeqODQjPckHAzeBiWo/35x9IZUmhV+N?=
 =?us-ascii?Q?ikBk6qUdCr3KYpvyu2lJ39yTNNJpgW+ezfgNlIQ+9+MzZbrE9Yd+XySIndc1?=
 =?us-ascii?Q?AFN7aZtJQ1D0u+O6eCfsgFhtPifU4N5imHIHGLUGITSgogm22GqdR6dTZRRS?=
 =?us-ascii?Q?5e42qRnQmHdPdkDcrpQMVqqFEnhAsIDvQ81QlIyiRuuHIO5McLAZg/2VvsrC?=
 =?us-ascii?Q?A9xHJJ9JSSZfgKs6wvIzjG+wgnjMJlnysshLAhwBinB/oPBtVvHq8gRI8fiZ?=
 =?us-ascii?Q?SSDejSCylnwnf1y+aAVAUPbNddOLUE5jtqiXnnjtxVFUQxm6LH55KtlMxont?=
 =?us-ascii?Q?fzREE0hgv6rfWVHN7CEW32DXE8moa2gW1ZuyDSyI92BKrbRFOT83JRQ4slBM?=
 =?us-ascii?Q?Nbxz/tkCcpulbmKwrNVJYltUFYGzY1Lxq/M3sSpXQSUUPJ5djiWkFcpYP6FZ?=
 =?us-ascii?Q?E8zJY76T0owqzhr8Qds0MUgxAGkFozBI/IGX9NzqtaEtpWV12H6k885hsr9h?=
 =?us-ascii?Q?Lf8yo/r/aMwXqrMMXnt3M3MnEOMGLrLirXr345jKsoqMio/yvyUG+qIe3/g8?=
 =?us-ascii?Q?W/QGbtnEfvR8WxN3DuiVRtCEehvLsgsDrvzXxn9HSzDQgl+HhS5cRsC7+rrD?=
 =?us-ascii?Q?eDRuHPau0CZ/JuSvaqI0Kpd8ahqSrxrEr1LTS8DOUqS7UUw8J3PfzEjP7ZOG?=
 =?us-ascii?Q?Z5vOgiKQ9fh8dIw4I0UdIc2940y4VDDoweHy1NrKPg5JgltJnNlrtpHcM+mr?=
 =?us-ascii?Q?LpB31nDDuhgzKK5ZwNhHYnHNfWyIm3dmnJFYOJFjLQzyeNg0y2C/8VDG2ZDg?=
 =?us-ascii?Q?KDP4nmmk3qiMCair10UslLoLwQWhp/9tfA04QpTo+c/lTvzdQSG1CCfmIeGY?=
X-MS-Exchange-AntiSpam-MessageData-1: aTDD9hzjabLQ5gMTggO/yd+7Nis6aa3ma+A=
X-Exchange-RoutingPolicyChecked:
	pEGAMmWduR5AA7WGps/aWCzlOX2FJfHL3qWChDa3DmcjkDZmSJQ6yngdpugWshDk8WMHDLBIcDvg/Umymq85DavQ4AC+ziJoPPEdIY0XiZu0dmmXJVVXOdkqwdjLtKtx+baHO0ezPW40MFSNBojApKhu7PfI+O1aWNgFX7en3Xk0UEXFFmIIMyRbhtkNCpYyyDEvdStvmiNU/IgukIAaBYYzpMLAjTi1TsLylGGIS3TJFA7tNmIWw98EWuDS+rZGLWz5ztYERNJypZxjVYrnavGe7BNjZHOo9oJaUGtReLPcHj33d1APyXjt+BpXfNHs6zzbE50YAUlcWLnXqeqVDw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mENTcHtnrlViWtD6aFdKRwGVzJzTU08rvpEfOVyqaApBgCseEP+4bvnQwIx1XQEVrGRwN9ra4n436HkHqT4Q0HyPMdkJEDWYwPfWRjkQ2GBUtHd15i63XIkgoCVnVmpVqEEL4CTXtkv2Y3K+HPYuEm3FpFDmXg3AnP9qqMIiz9B/ULalkuhSP8QdNlcK1mCj3TUPi5mq4eVwjBpd2eWbZSunQZv4rthSKA6ioL8mLcrerZeMwOgznfBZbmgPEIIF3wh2P7PHnjQ63TfKkO0vLJFX6/Oz/nNHfO/M5WVdGUZwP7Z+JNnHvg2qZ5CYOjLi4AfRgSndopNrJQQv2jz+FEk+jZ24ItqJa7wMBYw+xx1LaYqzOOU2wjPyvIYS2sqqPTuDWrzer/E16jrOq1vFaaV2c2WJ3Dqvp1T7U+TPavEroGLm+uxLBXHfdIXpVuCFuP5LmgZCe6AWBwTMFwL2jA7WZcWR7LZLP1Vna3m0tbuohTFSxb+xYnh6BdRzgToQ8ioOaq+86mR16t+bqA7tge6zc1QgwFN3ywCwaj0kZZbGZhey3z1EoMiYSIAmXnbwcPc5nJo7eUjGDCycv/+euTI8hNFpGJ/ZcaGWSZlXTbg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 284a3c9f-4da4-4167-47e2-08df521b0954
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:26:58.6729
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6Q4/SSPejTMkruYAWolJJBEYZdX1x/Ny25vKE5h0MUsLw3zCGxTjTJWL91veFkaDOiwqOdzIcIhQOcpQoepmcDE07/k64HrE36q8blndFX0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4631
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 mlxscore=0 mlxlogscore=999 phishscore=0 adultscore=0
 suspectscore=0 spamscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040061
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MSBTYWx0ZWRfX5qYkiMluMghl
 flGqzSlKgaa9XgXftG5LS0268F6cLpk3jdj9kLRrb61H71a939dhAxo4G8o4wkTAjov+35x/SAk
 r9yj1a4Fm/dOTKpMvM0UC8eGAetOSx8dVP57GH7DU0F5re4QlsJG
X-Proofpoint-GUID: IDX_1oy8f_51iH3gdvAVQda5JH3o0223
X-Proofpoint-ORIG-GUID: IDX_1oy8f_51iH3gdvAVQda5JH3o0223
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MSBTYWx0ZWRfX/KN5wKiIXodM
 lQsDOnPaaX/yLsGAMs0KqfSq3++rvi87F4IdkWa2rgRBA8q8SQTq2YzUT+zecpuZ78B0Ug74rMQ
 lKd8rBhfPMbW7UpRI08243mpJsCssgsqa5OZMfbANZUTFdu94XcuPeE+bDlm9nk1vr2VE7BOfFS
 lbJccm3zLq00vazUBg7PZHimEp+ijzmYx+spu7mX3yq/2dhYecpI/Wp2HdujlaZkx7luFeVD1p+
 BPmqE0tc5IG26nlcqweC+dGO3Zeo9XSAAmUAjK8uW62AjW9msekOCCYkrFXgm9ZwGFMRMYekYR5
 xCQY+9AcTp/ukW+1SKtGsv/jPAvGO5bu4d/crjA37wfgsSOxwom4wW1Ifv+HPaArQKqILs/vZWP
 Q4C91g95Rp7sarAbBabxZ+I9MNW4xlhL8JcVBrChoAFRQYHiJcyUk7g57uZXwKrz3XzrZ1oD1Xu
 ydtQPTItkqbXj2Alg8A==
X-Authority-Analysis: v=2.4 cv=Gf6CDgXL c=1 sm=1 tr=0 ts=6b12dbc7 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8 a=fdC3WN4PrY33QuDp7MoA:9

ocfs2_xattr_update_xattr_search() compares candidate names using a
bucket-relative offset from the first buffer. Cluster alignment keeps
the whole bucket in one page, so valid names are already reached
correctly.

ocfs2_validate_xattr_bucket() already documents that the entry array
is contiguous across the bucket's buffer heads and that cluster
alignment keeps the whole bucket in one page. It rejects an unaligned
bucket block number before accessing the entry array. The conversion
adjusts each xe_name_offset to be relative to the whole bucket.

But less powerful AI models can trip on this code and complain about
an OOB access because the context around the call path was missed.

So let's resolve the offset with ocfs2_xattr_bucket_get_name_value()
and select the corresponding buffer, matching the other bucket lookup
paths which also operate under the same guarantee.

Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 71e5986bafaa..1b013ca43efb 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4794,16 +4794,40 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
 	count = le16_to_cpu(xs->header->xh_count);
 	for (i = 0; i < count; i++) {
 		struct ocfs2_xattr_entry *xe = &xs->header->xh_entries[i];
+		int block_off, name_off;
 
 		if (ocfs2_xattr_get_type(xe) != xi->xi_name_index)
 			continue;
+
 		if (xe->xe_name_len != xi->xi_name_len)
 			continue;
-		if (!memcmp(xs->base + le16_to_cpu(xe->xe_name_offset),
-			    xi->xi_name, xi->xi_name_len)) {
-			xs->here = xe;
-			return;
+
+		/**
+		 * An empty local name/value pair takes no space, so
+		 * ocfs2_validate_xattr_entries_flat() allows offsets
+		 * just past the old storage. ocfs2_cp_xattr_block_to_bucket()
+		 * moves the data to the end of the bucket and adjusts each
+		 * offset. The empty pair then points just past the bucket.
+		 * Its name already matches, so don't look up a nonexistent
+		 * buffer.
+		 */
+		if (xi->xi_name_len) {
+			const char *name;
+
+			if (ocfs2_xattr_bucket_get_name_value(inode->i_sb,
+							      xs->header, i,
+							      &block_off,
+							      &name_off))
+				continue;
+
+			name = bucket_block(xs->bucket, block_off) + name_off;
+
+			if (memcmp(name, xi->xi_name, xi->xi_name_len))
+				continue;
 		}
+
+		xs->here = xe;
+		return;
 	}
 
 	/*
-- 
2.53.0

