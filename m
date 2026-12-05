Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465713;
	b=DL0ITM/jzfIXSwT5qJ69bRF++MMtVZ23cdx0KFZqPicWAkrTq0NSi6+4YGa8fWBPtdB4
	 4lphLCAaF8ifOEGqEKMpSk/+t0Ky6OyCOk9UacNTD+IZg+tphy+/v/y5LvHUg+LQLN8ec
	 TCJydZ3uFFIhz3QAGFd+x53WkkaWt8fHOpOTUzmH4ca5eB2c7kWyrn+jQ/auu3bawA/pr
	 xnG6puNxXVNXLb6SxHiR3L7H3X00QbeFQ7cxjS8alvv9WqHB38Iq74LFFSapzkrJpKQzY
	 B+M7/pbDIXbT4tJcMj4jkkS0orjG0ftx/uwEyvgafiyhe0nKM2gtwy2z38jp5XokzTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465713;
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
	bh=p6qZPkL1Fx2XdfToMB6oKBF457ub7ZOUouSJ5t9ukHo=;
	b=2XRF/3Wbsi1xslA65b/w2HkBnNDXpve7I7fUdOX4egtnYynCskPOXFOrvJXQO9hMuThW
	 Sn2gPpEq1BIY9iBzD3HIKfPvh5WDegLTHD7J+QDK230du7jELbTZhJSqjkBg77oTitnVU
	 zXk5dxPNFTMRI8ZzLVpi7MIVbS9ZAQ0hEDOqC/ZcXHGqx4cxEzAr3zifaSw1D0mxThWUq
	 jqg7Bhyynn81gWje/mC1/7Lt/21h+Y7DO3gi6goAkTA7MSg8Fu+/otQ715TEllk8/2Wr2
	 xlI44STdxijNxDyYyNpQiFSqHRJ4tKp8Up8KMDpC28iWTfFVJ/gCvmFLnyFxzW+tveA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=VVgp1VgL;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="w3/Svyjr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238DA606A332
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238DA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=VVgp1VgL;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=w3/Svyjr
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B58o1Mm778629;
	Sat, 5 Dec 2026 10:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=p6qZPkL1Fx2XdfToMB6oKBF457ub7ZOUouSJ5t9ukHo=; b=
	VVgp1VgLcbXZdSt8oqD9UG/wO4aS1JB/gQiMBalNxBqylxkIi/i96GPzDt3ABdz7
	rROZtiI2XNr2X9bDhCP73DtZ/8teMvE/qVnu59hr/+qwPfZ+7kiMK4CCAtKD3VH2
	3v84feqXFpf8JtdG0XefrcKB426z+MIRUjjyqffFgYzw1dq7gHviqilAwx4tiOmj
	fn+Kd/C6hgReyMLxbZMsrB/QPzuvWrahZEorGIrvoMNdY1P7e6cyNbTjOR3msnHy
	WAAtp9hUlNxzcHrJFTFEaCNatzixYav6ujfqDNkcAAiSeOA2/I/1Ub2KlFz9NEpa
	EGxTsoHEbMj8c6bPkbeWrQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a86hc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:15:03 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59h7Rf006522;
	Sat, 5 Dec 2026 10:15:02 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013006.outbound.protection.outlook.com [40.93.201.6])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jcg7p0g7w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:15:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CRVz9MUZYxRud/SySOEKhaCwkVdvyUsmkmHntSFBt9n+V5TaHyb0iSLZV+HMv1wxl1ssVLoPK9LTxK49Zv47ztap6arr205j8I4f08yNfdBoZdjeHQhtgTvaCxOxXPA0jLI0FHsRyAIA1fsvjgfMnC4ta/279dz8vcaZQX439fdDpv6K7GJVodzXH9XAjJMzHB9n8JY/QfuCZoNRw4DvZbye6aLTKzYIV6dax+q8fhB2fjxpDOgC8AZGaKSKRuu5YGtGjwCRJ6xOsWAq5oe4Ds78p2DyxukZsVMLu3dDw2YY6LWSbrQdtG1xXvCMCFUYK05Ee/nfrK6tM7H58FMpnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p6qZPkL1Fx2XdfToMB6oKBF457ub7ZOUouSJ5t9ukHo=;
 b=id5ou/s7s2XW/LJlJoNvGchwbiz7Cn0yZFDpla4zu2Zp4+ATqTimcCDs5//IHDhiVa9VBzQ6UU3vT9dUnhFNjukcp/dEZQSSPpuCsNU3Z8NXMh/+VdJy/VlmhahXcKv6b2jv0fpxTQ+t2Esk4edeYAk/WnQ5h0qIb9R/N3vK+MsgUH69T+ylHnqErYOjydNdn/fWeci/Be6A09IadkV0ARc8X+F0KlfhPwp+KZN5z/rZPcQlKZf/Vg5qNnJrjlT+ipqhU0IpPXwg4Yl3LUXRdu4GlV9RVzgBtHKqmeaa3B2PEKq/EU2pCbkTr/TBOXIgAKTTIw/WpMKHyb4qN8Z+Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p6qZPkL1Fx2XdfToMB6oKBF457ub7ZOUouSJ5t9ukHo=;
 b=w3/SvyjrWG0ZyU4NNONX40e/LfeF4Ii1uaMjzVTkNhgUr1ENoojgSdg1d6Bh1cLmBrCBWd8sqBhQzaQ079iiSdDipNmcimmtFgZ+ioKdK4SWU5xNjunOzWjrHVZSLA2mTzSU47Ev+BElw1Zvyn/ZpXldp8404cc7z7YTovnAjs4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:15:00 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:15:00 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/9] ocfs2: check the space used by xattr values and value roots
Date: Sat,  5 Dec 2026 15:44:20 +0530
Message-ID: <2a371083ebd7b60eedb21dbc2bb05671955c4ecc.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4PR01CA0018.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26e::7) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 8f310f70-0530-4c3c-9eea-08df52b89e93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	i+Hsv3auju7bItqA2Hto1oFW0RVWo6rZWWi3UFHUUxxBEJs2kjlYLVt1lVoyk65kjYqiilZjYIMmuxhFd56Eqaw2+vlicZjscr466Xhe+Nt68olyrJr/zk/UE+o4ZFUQwb9h3szU9kg4UrzxGg3uRuDyb1e2tlJzgmWbYVPOxIsUoYFFXJSy9ljuaIP0jk5giXrsaWIJKsJ7bEfNHGNVjEVc0/G4m+D10TrYut+BTyjc54N8/vWZLXqaPp6ZF8N5BUlF1kRB6TWt488RzerTF71LY2vPhKtlQ/mK7oAAS1UZrkNmIz1D8ZhfKs6pBWYJA204iAA6+cetQYclgA25b2DmBVyKw5UCCZSHABPc2VvFEZQ+0BG8bpIuzne5aR87OzCg/ablOjK3aGtix5KOUvdroeRJDEXd2MNCky0xDGhMLABZAAlwFVkFamrtN1/JPG3nf0P/z2tbDsM8SxjKh6KxMJDHG8jEWvr0zPKw25qIn5x+W9rKRdtd/XRKBvPOQYHlw41vRXxFj2wzyQzmDY8uDY3YXNXnqtKumtgA+Ehs6f82o/3VogrdoOwx1QsI5Mtu3KrQb4qIkoyDONZcZx8cNab7sELfVmbMxheUbrVZrQnSyWxgKqJZvJsr4ocDtef8hSHXQcg0E4gj+Ru3cw6LUrrs0OKgJLO2XRqfryU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Tfbfk7gQ4iCmEbO1/W3E30p8FNSBkJlepZBp9Sp83udTLf8oAxBPP1sm4hdY?=
 =?us-ascii?Q?fuqWj8YLYAog3+LKa/3Wx6/6N3v0EHqQUzVioI2FmGN59yJ/EX3VoAtk9Bo8?=
 =?us-ascii?Q?MpaFG9+Fc2K1gAhFPuZ3uVsuO7voADh8QOdb1Uh+Tk4K1hD0PGo9zWF4yQMw?=
 =?us-ascii?Q?ykv2c8rOf3aTxTfxHtajsNH1ky1BklVaUS82z4toiQAKSuOSbNlGTBMPwqFZ?=
 =?us-ascii?Q?4mbtxbRydX/zq3tQMZGhuujGRjPf6dAt6OKReawiEVMS1NxXupkHInOuT88G?=
 =?us-ascii?Q?obHVaCn+3+BE+JHQ6ryMx4l7mCKGPq18l4KR9gotYmVMSONyJBqWxp1u4ngV?=
 =?us-ascii?Q?LkgVAj5fb+n+W9NdmW4ptUmh4zGB2Kojivfu6xL5IbL+/Gmj6bRR+w/vaEum?=
 =?us-ascii?Q?zWb3zS0v7W3AGkV2VkuopKT9VuxnPTDoRtgVfJXI8P1VjyL/HJ5Q6Krvvxz5?=
 =?us-ascii?Q?fFUPIKOHsJCon/PmIe+jeZppVDkS721pL7mKsNkj7TKyAjuShWQXuUWENQhY?=
 =?us-ascii?Q?nqg4y7W5s7sMIfepLZArijlK6IywQcztVuu8pkY4qIkDutrqO2w68PtmPlrf?=
 =?us-ascii?Q?auQxVgzeIv3sw9PRODE9I0PBzygyUnZ3WNLdGtaVnAsSFMtdE2yHLFFfpdaT?=
 =?us-ascii?Q?YTu6HVCP4/lUpbHhB/lQ5f/Smy4Q9tidvmlTXF2VEY6KdEskAdFtlSfJdMz7?=
 =?us-ascii?Q?nk4HlNAco7cUDZPT43IcKGJIcA3EtjUQeOLKo5NLrgU1ZBJwu78G4feMj3tG?=
 =?us-ascii?Q?xoe+3mF4UtwDwdcMEjlAuQUQKcE50S5tSWjnbUlGk0K3bAsyGVya9JXoRFNl?=
 =?us-ascii?Q?Byi1XLVfgM9b9QpEXMzXjGZsuHaMFfdrYJ0f0GNfcsgqthVo8CCBf2E4JYiF?=
 =?us-ascii?Q?N4AkJllOMUmXZ1V3V4vzvt7yxALhxiRuCHe1DqLtNWLojrGtlbV25seADaXE?=
 =?us-ascii?Q?ARNUk1EdNbbIp+gcmCR9EHIn/1GEZXhyf1CUD/3ZN3Fwm60V4EovoLO96ELj?=
 =?us-ascii?Q?CuZktPeUjyieX3c2go5ISiY1FcsTX2cPDc7QEdyMybcDjkM4T1K2RVcMa+96?=
 =?us-ascii?Q?LFJFOrokMjJAMLfud2yt0bkfS7QxbBi3xpTKi9fpnnWS3z8G6vBgdPWCxlD0?=
 =?us-ascii?Q?eTnU/RGPYrM2iD9SBz01IqwZhhfm7VSlPLbjndZeamEMA8EmBqYdNzlziOGR?=
 =?us-ascii?Q?toQ2japv9ByBmsq3iEclmmoaaUm/ErUjUv2AG5mJMSIVVvchCZ0aYc3FDpSQ?=
 =?us-ascii?Q?c9Bce4CRe2q8B8gMV865RRiZqfbvs7I5UugyXq/NpMb1J4kiy+8anJ3l52Vp?=
 =?us-ascii?Q?1KQhV458isgRqYfkcO7uznnh97AMrFUxZtBNqvv1JDV2AMvMk1ENHN+/v1Zl?=
 =?us-ascii?Q?6dMa3lJq8nO3YEUO0iRid2kyAK61NYxwoA+/swemiHl9+w3OU7wVyLwG2Ibc?=
 =?us-ascii?Q?PIvjhn/VRXMRnt9fhgdlZtp6iMQvNyI76MefFF1ytz7p8AmPEKIbxqB3CWuZ?=
 =?us-ascii?Q?0JuBOw94lc0mDphGdN69WjKDXWCUUn4kJNdZNDBSDiqCr6ssGbBJC0sFwyOv?=
 =?us-ascii?Q?qhE55dj5/IAylBM8U4ae3XezMRl3ePpsgvQ2su+uLWun11tWg6JWVN5DZ/AZ?=
 =?us-ascii?Q?IDbC5fHL2TXcswMcEaf3VSm5TbBCB+C42MKi2ezhEwK7DLBSwhBm4snmaVZy?=
 =?us-ascii?Q?nYKAYKHrSb5VZEDDRjOOTuwoZ/t+icST7BTvRkJy1VPL8PbstiPT0fdzcy6P?=
 =?us-ascii?Q?WT5wcqRQwYfmbHNUvdRuCfkaB9A2Mkqud64Sx8S8rMwatfBjlcJlhgqQ4S7P?=
X-MS-Exchange-AntiSpam-MessageData-1: Q0/1U7qNpwq+jpJoj5IoujiXJngE9hJX8r4=
X-Exchange-RoutingPolicyChecked:
	Cs3rVnVfOLbOCo0CqbNLT6h1E3nxzGHj6MPJMVRCAR0riiwbmqeU8T0VBIN6j9qRL58Na6Ix5XngaN5dF3GR0NNuexoHDrm3eP+NQCxwSgHtFX/rzcfExTBDVgoOViPoccgbz1yuHIt1vsUq2WvZqAoStKb61mJzX38i4QXqvbLbNsoluKxdzJI1byU1vzCx9rp/5NRVpAuHSI2GeF7Vyca4YTWQxGYFDpjRU+ydvp+um85iX918gFyd+F2uOyBojg9v9SUB5mfoX1dnEVMppn1q8TCbAK1o+Fea9dI3icVpgj3ekDizLi+gSeI6iAAGtDH2+2CgwoJROxtNiwQYaA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	X/9rTMJNLpBaNRyHrROyy/k83I+9YFcYzzYrWeSxELdpT1fLcYVrKQ074zQgTIA3AF9j+SolywOoICvJ6ejl4HRePOaIcPKj45mxLc7r7oUaFUc4weHAbid1P9D8s6nK0cH6CUILEKPk5VsvJIWXD+9+PSWJ8lbtCwsqXAYM8K5L+m1KzmXBJRO0Cu/4r2LVqkOTSEPZu/Bz8dp29AH0ucYKYd9mqdszuqF8SIFV4jiEyTfOEiiaJoYMtXGUrSRpiVWcR9qKEMyTK/+veLzynhAOqMpfLC0hDj9lha7bz0v4Qfg9vY58DQ9PpmiQu9yuFUi8V+nSZkbT/8gsdz0LZFDHspHrJuzF3gBZ5O1X46+JAV4rpOkNwdqOtDTzoTy4JwjTeVy90hnr/aqVDIiEZs+/8uCnJfZRQ4u/asquV6iLkGBRyMwUA2vPCHuwYi2+k3p655AjX2T4f2/7+USPAKZy8f6pDalPWzptiVU8OniPGYdoYYnR4wxIACjB3U/vRZWb0twJA29MrBCKXb7x+XkC3rWrPeiYWX8MdVfAo1cbKxG85t3gScmjosjbulle7S3Dk0XMEhG1LHTtPLiIoXcocsKCGU6hOkYN2MLVD64=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f310f70-0530-4c3c-9eea-08df52b89e93
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:15:00.1199
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n4CgAKRaJiFkRvapJkIq5mO6ybIZwjK4GN2lZ+DD7Gvi+tEFUJmmewePDZ9+/+fl//rfPqDxmtavaWwQiQOYQEfU8cRzyUORZow1KootIws=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0 mlxscore=0
 adultscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-GUID: hR0AGNpPNWKW3BxX1I6t1CFHxgBMguuY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX9QFTEPhrdMqA
 3DebDVN4uWEnAjSp1II4NHc/jS6CAUUYrWmY/bQdz760WqF2unB9KwJAhRMt3BBFKgq552I3bGN
 KyDehrDKxqaONE8Svr7q8cTu5lDPyUyrQPgkZ0gWHW9DsMRm03ABPRGZvNiHKASNp1/oqfkKSUw
 7QBf0kqpGcCqVwNWpgGPfe6t2mrrFcHTmOtR0B36mGgYfKPU+O+0WGiyZLari80gLHvT2Od9Nhr
 5gWebaOviAuomNgtR27AkUzOpNjb1z8fKNzleIRk2kMM9UqX4MvCPrIE0scyzuo8RMebtx5UEKA
 I39rDaKde82KTA47fTa02TV1gd96Q2KZN6CcAyRZtHFopx8qsK+QxNT842idKZlueYIi6UM2BEV
 vNk729WDaKmPc7JwgmJ4Er4D2vo3AU5oHPDBXLE4jA08SAu5nHqOlOjzip658/MENdv+bn2n37O
 IsaJefCBSYG9qV7rmvQ==
X-Proofpoint-ORIG-GUID: hR0AGNpPNWKW3BxX1I6t1CFHxgBMguuY
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b13e427 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=YkXTqUl3u6tSG2Vs:21 a=xqWC_Br6kY4A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8
 a=I2gAtuLQwPMyX5EvJcsA:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX+On56ilfAxrS
 47RV+KIVTxUBP1633QJY4gI5/2WZY5k1qD8LEr/VWUwKxLg+hgRsTsvAGDrPyGc9XygW56ulPa0
 rQwai2ACnfAJzQKJQsSRyW+VujZFwViICmX16jCXzHqwwtNYLBxb

ocfs2_validate_xattr_entries_flat() and ocfs2_validate_xattr_bucket()
check the length of a local value, but compaction also moves its
alignment padding. For an external value, both checks cover only the
root header. The extent record that follows it can lie past the end
of the block.

Use ocfs2_xattr_value_size() in both checks so the entire local
value or external value root fits.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 30 +++++++-----------------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 769e01e61a45..abec874b6a27 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1157,8 +1157,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		size_t value_offset, value_size;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1177,18 +1176,12 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		/* Cover value padding and the full extent root. */
+		value_size = ocfs2_xattr_value_size(xe);
+		if (value_size > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr in block %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 
 		ret = ocfs2_validate_empty_xattr_root(sb, blkno, xe,
 						      (void *)xh + value_offset);
@@ -1315,7 +1308,6 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
 		const void *value;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
@@ -1338,18 +1330,10 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 					   "Invalid xattr bucket %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		if (ocfs2_xattr_value_size(xe) > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr bucket %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 
 		value = bucket_block(bucket, block_off) + value_offset;
 		ret = ocfs2_validate_empty_xattr_root(sb, blkno + block_off,
-- 
2.53.0

