Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578316;
	b=2+ux7YpNsjTggd3Dl//I8wLmEGeP9IuHcXWOpzgKCSiKCQD8NxlrqfN7hC622G9Httu2
	 WGGdTsY4i93RZhjpcioqLSvBkN1K1TSg8cS4lVV1gr3ZQhL0RMo3qaBOZ1AmI2bxwJKTo
	 gEm77Of6IOCqGm2nPl3zd66TBUAc6PR6oLR8gJWDdPx5D7BXDjWUs2Yy1bbEG8uFFLXMF
	 udhF/sdCGGPsUKZ6feBqCpcM3niijajPATNHF+6s4V9GlQeQjxJLDz48z6m2f98u18oJ8
	 JWFyqqSkHGfUr9lBUYQ98X5c0DwP4XAnfmBJT+n4oY0ZgqCJG5ypYvXHQJ82xPi8HNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578316;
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
	bh=6YUacgQX4Yl3+C7OfcMv81cUkC2zkM5QwrEUMp9Ilx4=;
	b=TktN9EJjmkecAmEiYAgSecuyim+iiXQHu9FQCw4qpLUzlmfZB20C0K3ZgAYCMURLMJK8
	 X62z6o6CQozXEjaXux70DP/5TK6n7G6CmVp2QlIlhTQtBeUY+M3dvuT+GXDury/TwV24R
	 RamEFfkZqlwQCYa2IWSVaC5WYlC12tkGgC1mvDyr3greDU/IHfFzIooDK0S9GLveY5m/9
	 lCAYQfaG1xTXL+/xBwy0yCTDGHbUibA0u8eAtQdvV06nO5IVeK8Ja857Atv3obXdDzm4z
	 n2v3SIElzhYU6u5VImLoeNiePRVpL0YSwIR5bjVz/05YNz/plTFReOgDvFBXQ/ZnaSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YVq9N5FD;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=jubuH6En;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C76606A33A
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C76606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=YVq9N5FD;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=jubuH6En
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKNVsv1467984;
	Fri, 18 Dec 2026 07:18:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=6YUacgQX4Yl3+C7OfcMv81cUkC2zkM5QwrEUMp9Ilx4=; b=
	YVq9N5FD/YT8pzZGwNoXVdAVb1HO0tgR6shIDTShIAdRxkTpzdZT02CON3Z8kSpb
	bFPGy9JIh2L7Y/D+ddVW09nRpjM2fizWjsN6fcbc8xruycMm+86HxARVOwLSlcdt
	CUPa9PAafwWYlOdHqXuZz+eyf6SvmGCnODg/XH26hECX2c8YvyMTviTWBhhxDZxm
	96SqY90s04v7zLp/Zc6kK0mDARQ4ftmb+Tj+66WeMyJHAZOdQl3C+rLuY8JVOSLB
	WpTr65yXeDPXd3TfqV9JxlIOf43X6p21Iv29RGphPjfLxIVCgpIdRCpFOYzgw+4T
	NyqTpgVATMj1JyzIIs7DPg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhq39-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:23 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI76h7h3701173;
	Fri, 18 Dec 2026 07:18:23 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012029.outbound.protection.outlook.com [40.93.195.29])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmu308n4b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:23 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTDSMgKktg6WDPqE8eFGAniT6zrC88m3aJlR6ILD1Vw389L1fva27TgsK/AYcELw5yuUBsQBKq5QZcBBruqLCm5CRXkBOX+8g9JO5jB+WaoovhftJaDk1T//DC43s+XKOopb30TKxNxDkymEoH6IAG31jVRvpsm7twctb7CYyJo4Jj1OeQuGpP0pgAKE8kgaaGv7ss999ENrYnxTWcXdIpzSZkjHgwSitJniIJUpDkIBIYJZ4wQAPXYCxln2arHm2mKKMTmgA5MDfZzIENz0iyYgwZ7a/wkp+7XXvcibP/5RXpG9rMcTAciFPqtTyhC8DHgVMuAOH6eRPwJg8G5Y0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6YUacgQX4Yl3+C7OfcMv81cUkC2zkM5QwrEUMp9Ilx4=;
 b=rqgjonNjCiOb6j1k/xA0vQZIo8IGTgx9mAEn6A4qqUPIwzJE42RWfOZ9LeEa+/1zw/x2tw6vwC8VBKU8q/tpTlR0A79uUaW9ve6K4HJOBXZroLR4Bs6hqE2joc6U8mDAUwDN56iB9wHO+mPBInYgsSgATbaFY1rtOzL5Lc2NCcm+IFB4va3JKHAXLFojzbVqyX52u4gntAjNVrjhLx5cXlWg+ctInF3KTO9QvRAEMXmBJODe3J1552yNfAGGSPFlijIWkjqbbOm4js8RN6Bx4dYmvP82od4isqyFfhwsXB6n7D5HKE8Y6ssXr52dAlbtXv6dooquigpsKfvt2O+usg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6YUacgQX4Yl3+C7OfcMv81cUkC2zkM5QwrEUMp9Ilx4=;
 b=jubuH6EnY5gxERxFfgzXmuZyCzRzOWk2zqq0RdTCy5+h/hxOTQScGeVENNX7kxl41VrldfuntwEPC9jLnU+H57o9CiEToBLuDH3ZhyjsghvopCdPZrvT5g16ihJP5nJnBxSN3R+f6JWXrUYgB3P9BLEuid+5kmNnkXLV3AN8qbc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:18 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:18 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 04/12] ocfs2: check the layout of cached xattr blocks
Date: Fri, 18 Dec 2026 12:47:24 +0530
Message-ID: <f6c0fc8697d51e9a8c91b130b8b23362a9f6b201.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0024.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::12) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 05c87463-c6aa-43f1-4a52-08df5cd716e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nqsQMcr+ZaPm/zdNimmGBP/hEWsflvjpLLxZXZbDMCdIuWkHMcYtf7DmvVCeypNT/98Whwhn1Mg0vg6uSZzIYniHuqEWAqjnDOWpkEC8GivSiUiFZJ2ir1fzWwZtvcggzcANMDpLvYAyGmi/KtNWzJJepEDaw7H6vrsAReQwFfNkp8glpJiiPlRr2x/Hax/A5BnJI6bJ90cNVhxtkoxILk0aDEXcKu3HC+0cEwVUHXTESb60zSR4P/rQ7E7qpsIErCaVP5qhHzBxGYOIb4OLRvHqOKkLzuVcr2aiuHgWvP/1EGAXPMSf7n8UzcVXsrLA7xNHPmKb7fw5TT/weRpmAXe8COeeF1Z/igmWGdk44by0eHTtKmV/du2v8ZslrTa5NhXhi9Hn6W6Y4nzTbFkfRG2ddkeig/nUsVqtooMG4xyBwf6CMdU1hzFL6ilaAAs9nEPPiBJaXYpKS2EcQ6c2+A81UNfsT2yj9UoRlawkz835+NQr76/okobshS54yNLYoyKtfyrE+ca2nyIA9pWoq2Sll/YOy8aSEGgDYFzBjMf6edUuJaoGK6kOEuBEjPChnf22gpea0+jo05UB62gq3di11RPcz2nl8Y2+Ab3ZFc0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZTO6EcR0o7Z+ASZ7dTUS8V32ytG9qgHnhdRDRWWeFna5dKZ9nOhXN0trUQkZ?=
 =?us-ascii?Q?Cn85d7xWjSfe/ZZml0BKJuZTUedkJ7f1r+cwCxn/CYFU5EWShoQXDdvY4gUC?=
 =?us-ascii?Q?grIoJC0gtmVz4NBJoyZuLWbDJzC8NKgkwtkVo71dBeatnnQZoaO2cdGDauJv?=
 =?us-ascii?Q?ukdyzGww4ivblQqm0eovFS22hDBKfSdBhEt4as0g0Bbqz+DMQZ4hliwT60UI?=
 =?us-ascii?Q?zI3PzCz3lbF+O9ZBVPsn2i0LY7i+c96E5d1LFYDRUfzmBc4cXSASVx2j1jZX?=
 =?us-ascii?Q?xgV2dn1ClNXnRJo65pzS/lZddiOsT60meR/07az1NQAReTeX1JjsS8r2GA14?=
 =?us-ascii?Q?nG+UYXV2TGHJVux8pEzp94X0mfI6kYL6llm7U+g7u3kkcxwgJ170zuyCg+xy?=
 =?us-ascii?Q?RymvkJsKxMMyAGU4z5oMmyo9rPP+BcgNEowVekCZCUpeozRU90G4OZCIKkGt?=
 =?us-ascii?Q?iKhCx6JbYgX5Rys4ICuYBKI2yu23aZToQzc2QCiGteBWpevj+vu1yxkTwbtX?=
 =?us-ascii?Q?y0beM/WWG6pc/dJHKS6u+jMr4vWkoiOwKMDICnb5VQuM9UqksAaGkxGodefy?=
 =?us-ascii?Q?IrKHYTPRodRcB6Gog4SAhC9XKcAXVgAwBcGgcmpIdUV1F8OhoKSYmXyvQfsN?=
 =?us-ascii?Q?kGoMntCCvVvCkNZfO6lg18NeObA19/a8ZRkpEVQO6n6vENkYylPJied8GSm9?=
 =?us-ascii?Q?FrgQaIdqc1RprJWt7DeCI5jBt9R4n53uLPrHDsEhcr/XaO29Z70YaGOkDuhe?=
 =?us-ascii?Q?0dvYpq13WpZ2yHmJ0hO82LZ0Ry/UzyDgZGwBfxZ5CLn31PvdiJWeNIG7iGuj?=
 =?us-ascii?Q?KJ8o18yIsiNw/ZXwmXGueTx5MG1yI+SnjOs7R100zVTJe06XrddCwED+8waP?=
 =?us-ascii?Q?De7p3ZC03YfGZDQ6JvP0dv9UDTICeHb/hg366SDaX+BYgnnPQirMouMzRmz4?=
 =?us-ascii?Q?Uo4psti6ioI5PYktmwqdhFLB4WK6gOgj+g71FGGuTDEt5An6bCZq6OuH/ry9?=
 =?us-ascii?Q?RyDF3a8wmNU5o60cQYAtiQwONoGiYqJBMKigZxEHEQz5RSnP6rZC85y5skMP?=
 =?us-ascii?Q?yX7X/oWRixMgHaBSM78LiDHt95BB6TlsCY2cvpHt4XhxV+ZUZu52XZpqPp0z?=
 =?us-ascii?Q?TudYMaFHFIUk0xEBcwO1/Ei4RUtn5UICOMHwYVeZGGGjJvly4czSEDbehQv8?=
 =?us-ascii?Q?WogRWSpYSSbc91a8WP8+jUGkz6t5bEOBOhEzXT01hnB2+urGwnsXzbmJL+XJ?=
 =?us-ascii?Q?pR8nuLhJ6pP/R2WC1E/ccAktVAy+UJsv8lb6x/VCtl40FHOR4aFI6IMyLeD7?=
 =?us-ascii?Q?RON46hQC/4E4bu6gS6A189JKPrsSrCb28u1Zp0JpUA67CTZahJP3ij8WBSBe?=
 =?us-ascii?Q?Ma+JQRrJriOVKt48Nv5xtXVNoF7EKuAkTMmK3Bkc5eAqcUgI7VM9SbehAEPP?=
 =?us-ascii?Q?4pNSHu9slosyUUCLpSbSStIvNElopectnLECJ0ZQaiI2njyg/9qgj91w8ukn?=
 =?us-ascii?Q?aNkdxHPtBOmumShfiYYGJ5LPRnbCobQQb5/MYbabHPCun1sjmguD8ygObIwf?=
 =?us-ascii?Q?uRTHrboreHiwatOHR/WVDMELc9q6SD8gFv+qF0P48aTXMDF2K7UGhkdJeBfJ?=
 =?us-ascii?Q?jAKgpP9G/Q/we+7fn+Jj+tQeych6NC45z5hEqKsAYoZ1vWDmB4v3GiR/zD8r?=
 =?us-ascii?Q?Q1p7MruMGdbPzJdbKm6AUKzR1Y6Q0LTnZhyppKEtZnx7oFsQ3iIJYHzglzGn?=
 =?us-ascii?Q?PmbH+o4gN9RT+r5/eeORVT5uYOsmdCsFygGjCZW5cRTHoQvc/pKwIDfUBzsU?=
X-MS-Exchange-AntiSpam-MessageData-1: 8sWhrX5drlfY6ueF5fJftYr26UNcUsakXo4=
X-Exchange-RoutingPolicyChecked:
	krs20nJ3IifVhaVFOi4GqDYbbytjCOSO8wdYZUvBqfLoj3a2QcHOviJCXBifXN4qhhb9tb9Ip/vBZX08H8Ytx4sTDMR7wIp8BpRhp8teA2FNY5i6ESlWY57651c1lQxLbKZkJOISbiPzn7UnVRRo2ZSiHEaI+h6Tqso+roJSIZdgU9XpQXFb8puL0C5u777fmefjBtH6SgKUEsYnrUeS4nSNQzuMhJz23yMm/dE9r31aQ9mTRamVVobojbOz49UUghjikDpWL1zlk4Zdc/pquQPCPGqD1sF9W7+5jY6GZyO6wva9BLF5FvbLHpkI5MPHu1G2kIOz4CQC0uSxswOfRw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Opa29eav2XUtFzu4GwwN3A4H8HOI1JBnuRLYz2NIR3q2RSiLJblzJxP6EKeBvWB10FDOZFdVSS1gB3sdILGArAC6OWkKk3dhbADMec+nlR8AN36Ps92D4xylKVBBoerjhsP3vxta3IpNGbwXe1xVnZ3KBwDGlEh9mTCoeCJwva145lp1Nz/Nq4uGI2eSoKpCBAHPDReruh8BNEqAnMLq0SgdrrCq9wFZPK4ww4Dbs4jgnLbQJ2od0YE5CmWE9XL+CY1A4p8ZfdRD4IKEmCXS6bHVn99VmQSJAKZ7YzHKlz7ykhx0xjJ70/FhIbMtRCpvN+bXM6sUqV93XZI/28tNjuk50veypiGeSFqha8s5D+4ap0zi65Sl2LrayqGEeQ2GR6FMrj8ZzGxUmkhGxZH8yV1RHfiGmAiD6mO2JxrEX5w0XjCAe47gysi4MxaQcMLxyniFnwhk89VE8VtDF8/DpvinQFq/6b7E4hH7QUTKILIm+nJzUJIwahuPiet1sLImYbT8kwZt3jea61XI2cHwe6csAzk4SL3uUuz9OizKMqC7FbGbZcFzELBpkF8opFpPH6aldFcBAFaYVpKoXUtmjHXu2HX4TV7nPHzvE9PNDtY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05c87463-c6aa-43f1-4a52-08df5cd716e1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:18.5093
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WMNimvcFVucio04HU4TySO4UkS5K5x6RBd6I4v15uSHMgKVfJMCfUt7Ve4f49byVL874eO6Et8GHQP6ZU03HbEYOhyrHk/enF3wbjQ4dk2g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 bulkscore=0 spamscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-GUID: Xi6-jjjvQw9o6kC3gnTJdJxivcoTG4_6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX3lp4gvNvTZVS
 LHVo/06Tmb4BdoKuw5N8PH1cMBeCoR/dX/z4nyjtjYdqv8jOtyeEOJxcW/3fp/lFFgWkQ/9VzvB
 +a0LUUXy7Q2zkf/fl95V+zFmHDqFKczE/WwCEbwX+v+ZG1BjkIU3
X-Proofpoint-ORIG-GUID: Xi6-jjjvQw9o6kC3gnTJdJxivcoTG4_6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX+HNFBbmadk7K
 qoUBB5sibj6WksJzwE9bUKx58D3pAWuRv1o8ivdI+CTJHUwTf6RfYYDiAiMjQM6dzv4woUv0mEr
 4ATU0bQ38H1jdONcTVTqYUvGLjACkmy1M9N5VOJqZw/oJs0PLpzitDDdBWkMo03qsDw4oQ8XPbv
 rdQTGVPSQGgxIarj9uUaQ4Q5aFyGECfz8P71vG3zVJfCWiEALkPSkAnK0lMIsBAmYtzw/J3BcO5
 OuoGtQxG6HTGpRraure5znUyrdw6jVKiVrEranLD9kzrttniVi1BBml36MnWSabc6IHNulBsQOo
 Ym80sfnc4qXtXW7Uv+j9pD5o92/5gAZJUgBzqtn9lQv3H2WpYoniaHp6RBX3OJx1N+RJIkrtEym
 SB56x5IIS5TkBlRJyKhtia3GFsTl5aXqZ0DJ4vbbDC2XIUtVK9iWlOEEdjG6h7GGakEVuj913Bw
 km2yeImh3FxwoEPeToQ==
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24de3f cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=4q5LAHvWwsAGtkjn8bMA:9 a=GvGzcOZaWPEFPQC_NcjD:22

An inode's metadata cache records disk block numbers. A cache hit
skips the read validator, even if the block entered the cache through
a different path. In particular, an external xattr value is plain data
and reading it does not run a metadata validator.

On a corrupt filesystem, an inode can point to its own on-disk inode
as its xattr block. Lookup then interprets inode fields as attribute
names and values. Another way to reach the same bypass is for an
external value and the inode's xattr block to share a disk block.
Reading the value first lets subsequent xattr operations use entries
that would have failed validation on a disk read. If setxattr()
reuses an entry whose value size is zero but whose extent root still
claims allocated clusters, resizing can fail. The error path assumes
the old size was nonzero and hits BUG_ON(!orig_value_size).

Reject a pointer to the inode itself and check the block layout on
every xattr block lookup. Keep the layout check in the disk validator
too, so a malformed block fails before the read can mark it cached.
Keep checksum verification in the disk validator because a dirty
buffer can carry its previous checksum until the journal freezes it
for writing.

Fixes: 970e4936d7d1 ("ocfs2: Validate metadata only when it's read from disk.")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Link: https://sashiko.dev/#/patchset/cover.1796629656.git.siddh.raman.pant@oracle.com?part=7
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 38 +++++++++++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index d9ce7a79a92f..1bdf22a6f549 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -416,6 +416,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					     size_t region_size);
 static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 				       u64 blkno);
+static int ocfs2_check_xattr_block_layout(struct super_block *sb,
+					  struct buffer_head *bh);
 
 /* Read the xattr bucket at xb_blkno */
 static int ocfs2_read_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
@@ -497,7 +499,6 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
 				      struct buffer_head *bh)
 {
 	int rc;
-	struct ocfs2_extent_list *el;
 	struct ocfs2_xattr_block *xb =
 		(struct ocfs2_xattr_block *)bh->b_data;
 
@@ -514,9 +515,15 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
 	if (rc)
 		return rc;
 
-	/*
-	 * Errors after here are fatal
-	 */
+	return ocfs2_check_xattr_block_layout(sb, bh);
+}
+
+static int ocfs2_check_xattr_block_layout(struct super_block *sb,
+					  struct buffer_head *bh)
+{
+	struct ocfs2_extent_list *el;
+	struct ocfs2_xattr_block *xb =
+		(struct ocfs2_xattr_block *)bh->b_data;
 
 	if (!OCFS2_IS_VALID_XATTR_BLOCK(xb)) {
 		return ocfs2_error(sb,
@@ -613,12 +620,29 @@ static int ocfs2_read_xattr_block(struct inode *inode, u64 xb_blkno,
 	int rc;
 	struct buffer_head *tmp = *bh;
 
+	if (xb_blkno == OCFS2_I(inode)->ip_blkno)
+		return ocfs2_error(inode->i_sb,
+				   "Inode %llu points to itself as its xattr block\n",
+				   (unsigned long long)xb_blkno);
+
 	rc = ocfs2_read_block(INODE_CACHE(inode), xb_blkno, &tmp,
 			      ocfs2_validate_xattr_block);
+	if (rc)
+		return rc;
 
-	/* If ocfs2_read_block() got us a new bh, pass it up. */
-	if (!rc && !*bh)
-		*bh = tmp;
+	/*
+	 * A cache hit can return a block previously read as external value
+	 * data. Check its layout before interpreting it as xattr metadata.
+	 * Only verify ECC on disk reads because the journal updates the
+	 * checksum when it freezes the buffer for writing.
+	 */
+	rc = ocfs2_check_xattr_block_layout(inode->i_sb, tmp);
+	if (!*bh) {
+		if (rc)
+			brelse(tmp);
+		else
+			*bh = tmp;
+	}
 
 	return rc;
 }
-- 
2.53.0

