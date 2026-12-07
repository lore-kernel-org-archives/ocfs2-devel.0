Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639403;
	b=44u8PqAU/nxL66QVoTaSVyQ/KSY4FFiteymXr18BA6tNbGod70Xy9yQQZbUYAIQWLaXV
	 c7ifxaYLHousCuRxdm1QyB9AVTHdF9meyjX9CKm+ZGrVtmM6PcIpvGvUZOJgeeS7fYvZv
	 d7gDD8YtHy2VXJuLg5XMugxJYWvhz7t6LJvX4ix5unWBEIxkLxjQphTA6/u3e00WhRVzv
	 TSZMlY8OMgiD+nFJ7TfgIRhb20jw4pdDB3cvPElk4pqgEtzNq16gGeCp7Jc+JhQE5opms
	 yEKGtloNF58MbfKSkKzfrBB9isTjZSl+Cn8T3bJths/TKlnCRbcsHX/0rk1Ehdv/rtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639403;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=f13/o6qtv/BGJQ2lBz8G02vEhdsG9wKmcXpz14gr0EA=;
	b=3VLcLkyxfG+UtOFfbJC1GSmXHZ+zSVAvNEg+5uZ41qYmuhioD7y2EL7XTD1QVcn9vO7F
	 2kcQECkIR8xssrokkOPijCyt7QyP9AAontY45oSZbHs2Ux4qhQpz0EntW3QYV/ya4AIu9
	 EaQSSL/shs2/N5M11FN9y8x6AkcwHJr7hOqFJuM5N0iuTXB3+XyAi1R68xGx+Eagrw3Oq
	 3XV5InqmcM21lREhop3i7trJcqG1voyml3FQIB/vDOZHqR+JJeMCi6QIC4CrUTFzfqpCz
	 xod7ydkmkVadZsUasGG3jRkJhmYqPGsbZ+lUM4ISmxuaSI49f7kvslCyOvNsADKh48g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=nmfcYfoD;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=lc6mTI1O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D585C606A338
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D585C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=nmfcYfoD;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=lc6mTI1O
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71LXAR2985325;
	Mon, 7 Dec 2026 10:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=f13/o6qtv/BGJQ2lBz8G02vEhdsG9wKmcXpz14gr0EA=; b=
	nmfcYfoD9/NdSHNnrzsQYJQkHrfzM13aNRbYUhmGLcN8LoTtMWY136ZBOVdEua1g
	LrRoC26vaHHFvP7AeCcwE8qVU8t5aNaWChQ/ZP9XCn97ZKAWUDhYk8FPCA4BVJWJ
	myzKGnLGxb1tdDG+vK8mAaPjrCEuzaPE35Ox8LVejA/QDpCskTSVj1t6M/OmY41Z
	8U/hvOfXQaP2Y1eKtmFJ8nL2mYbNZ/fNnlmM+46BeQH0RXzUx3AgAm8Yg7Ykm57p
	IptlQYHMekhnGy1XicA3oYMlVdcSVwlf6ejtyYCWHrZQRTaxxDss4pDgM6MsR8Qg
	x/AOiNPwdpkIDKHzfE4tOg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9h7shsx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:54 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOrvh776046;
	Mon, 7 Dec 2026 10:29:54 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011042.outbound.protection.outlook.com [52.101.57.42])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtwggae1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:54 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DdCu+38FfRycHBD8Ihafo+HMUVIpIs1Q4WdY2/D/nNb9k5dXaXYgrSs/Z4zm4kHSmUD4dQCDZS3KwrNdy/RqBedylwexKURmCQOV2ZcJ+fux2Nxr7Et+ZJdo0L9Wd5AIA8eOcK5enVie5Qe9tFJ3WcBB+a/1KJ18bXR9gMSlQ7167An6e4UB32CV6SOaWoza9gbNYnVhBaHzxwqWMbF/vtaYdCTJKGlIkJMRjq+YfFl24rd/Jmi7Hi8FeuSbFFYtjTd6/RX0cIv3MargkMa70CBJgH2PndvERg1n0PyJaaH3Yhf5NbjSFpabk9b11hHB7V1h38LHt/vd+HrC/3KeMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f13/o6qtv/BGJQ2lBz8G02vEhdsG9wKmcXpz14gr0EA=;
 b=wwcSPmCGhuduqXY0n4NxTDt0iBffch1TbALdtbCfEgKPk+awK6LiRjC8UPrcon+fQOHcWrf6rZUgmF3oCKLbBzRcs0va7uOy+dvyFK22ak8k5Vr8GBv2h2cqlBEET+f2pHtRxadaC0V/vbNrZAhZPvi9Uh1rIp2pAGTFwYvjfMHxdfGkyDJ19lruUWxw3KKTj88o6gZ2O1A3Y9px5gpZyoP1Pq7AhH/xjmXm4Dx/G5qQZBOcZBm3N0ORzyhe/7zpAekwmUaB08DFrnFD2eYgNGcIZFA0hO2MPNa1JWUfojRgB+3LNzaTGIQkmEzSZZRMBThRglAbnINtGTO38XzB/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f13/o6qtv/BGJQ2lBz8G02vEhdsG9wKmcXpz14gr0EA=;
 b=lc6mTI1OFHbEzEvR+JTo1F1jQUZpHFaro/7CenPVDaeTtXCgmFbNbH83lsM0QraSJmeBYlpMFQMURlCKQL6/psgb3GnOd7oxhc11SMebCJuX9+ud7F7c8aC0JYGH6IzROyI2fCZDs8PRQO6jSKlySB/nn8ysWhOd2v4Ic72ghsU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:51 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:51 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 09/12] ocfs2: reject overlapping entries in xattr blocks
Date: Mon,  7 Dec 2026 15:58:53 +0530
Message-ID: <1ff7e7bf1222bbd55b7889f2f7d58389748d2c18.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0014.apcprd03.prod.outlook.com
 (2603:1096:4:297::15) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 429f0f03-d8c1-4461-7e82-08df544d06d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	APUbfoZlcDjWBFkPcAXms5nwl0q3+kMLicIUv26+uu5cvosQPxtzPy419hG9ziSpUGkyr4nQQh3xGIWFvex4wnjF1/oheBgPBUOJxKsNZ8aODy1H+5vLb2FfRaJPItwuC9VIQ+BqpzyCV7PRdDW0Xm523CVlJC1duSJDhYUezldnZ/nOv2mZV2ERqaygSemqpdH8YXZQKbXnWWh281cW2QwyuirwevQqf/08XR0RlXmmckZ5BabQrOu7AfGFz8OiPF09+FXZ95psfN3V11cQgh9grJ6lqavDtWUEcSvp7fSYOsCQxhP2VDg0NgEby12JRtwurEZ7rc7GkycOGmuPfl6MHqJbym+9D4kXyc5wxmZKowJ/28qH7G6ubl6eMU/pxqj4EJzb5/yqczNy7B4QhNO0uIpHI2VubDh2924t48t8OwUI1s3hEVRgDnycqnMTlY00RQubM3GSsNB5U+Cqz1eYPPVNfvddDfyOWUQ67V6ZU3vCCk2e+4TuAocZcxTedjN4m6Yitt1szJbxi7YsXHunSsudObUxm0IJDHOGws7h1SbPsj/r5WjQyxbyMmSdafp0NcbNkv7jTB0zn+CVTdnLe2JSzjg4kUxEwpVt6oE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zrm8dAxZSLQQqytzRcgfVqbpd+/e+BXySIc+p+Z7oaamMlCBHCLG7yeCnTBz?=
 =?us-ascii?Q?bxwBL4cCUcIFvfhTPdZW4hEe3kZMTEEo0rQRJKarnoCdw17aqE3IplqItkhU?=
 =?us-ascii?Q?Fc486CyLIIO1GHdA84Xj1JZekPH0myMNA+1TD97d8KiO6m0++36UuJaVOGZB?=
 =?us-ascii?Q?HkpZgVLqx8KHgn3D0rxpt8drRpG0O3op2ZwNIermn7y2vWKy/Ve2Aep2ZqUz?=
 =?us-ascii?Q?bwBwcQ7OqZhEEcaTPYxYGF6fgdTcfjErcas8r7Qms5eqAxs60gdbrlP224Na?=
 =?us-ascii?Q?Kk5dZGXZhWK2hbcHOrax6/eU7UrSqQH26UIsmimTh3m4DGIE0L0Ln+QFja/4?=
 =?us-ascii?Q?ouRRqRN+vNfsPqhe5H7JflMG08GTpWIkyPAKAjj0hvc7RpIwEDHouGbqXsSK?=
 =?us-ascii?Q?Y8QO5rf1PU4GQi3yObTLaHEkZMCfPcUyKb9LNa97JQ2bVORuBq9xCJrCTZbs?=
 =?us-ascii?Q?RusUPCrUVtSMGyRb3R1fRHxBxAWKC18qfIzBrsE7iqIdKojbiueGKeDaBzRf?=
 =?us-ascii?Q?dJCM9wBs5hpjIaGI/gs9m8q0/hw29VnY3VfbxeHvowcqz6hEZHRGUKC9cRGo?=
 =?us-ascii?Q?+WsiwvPX8HZH1tsaglSXL1J+HPyej1+0+XBQdyn4FNxNqB0k6IRxXvHmSoMj?=
 =?us-ascii?Q?Nd8+z+/o7OxDFlb99JU2QJWeUjGV17wXiHRxwIQuy14gJJn8q16DSptMmITF?=
 =?us-ascii?Q?7adNFLq4AzGg6R02S/Emu/zRORudZ7oxK8/kKe8outp/LJsPDwIXz2RDVVHf?=
 =?us-ascii?Q?8DJTGtnqJ9jI0ufJmqY0KOGyH2sTY/LcmZkK0xsNP1K+EiEoHJTqfWd9bqXz?=
 =?us-ascii?Q?Y1OJUi4WZFKf5z1eAUA7zFmBor6edQ08swEHDpnnw0eTj2wZLwGE1lGBdhwV?=
 =?us-ascii?Q?RN/svSbcHAAlaQmVcI6t04Sq+RFQwM8hd2UwIYoPsl62WxsPr+L+mJvRX48o?=
 =?us-ascii?Q?WpKWD2yC2BzBxDqV8ZG0f10FVci52KLIDndGhoOST5oPzK1qJlrln45h0Rz9?=
 =?us-ascii?Q?GT0VrpNhi1jAs35FHQf68fFxakcV5YRevbZVGvLdFUPaNdP/6fG56h1zcx1I?=
 =?us-ascii?Q?pIfEJmP9dmyG66e6hilaqEvvjkEfkAakLWtOGBSluajzJ/98YXI4OHF0LoMw?=
 =?us-ascii?Q?YrPX7/cjQ6ieEK5CSMd0WxbIEAvYgOLpvZlDCDS56xGCVGhp4Z35yQqvoQHk?=
 =?us-ascii?Q?nfz9JguRTbbmAh/4LDfR7SJkX5kSxmDlTANih3CqdHLOqxQETx/ElqIz4sX4?=
 =?us-ascii?Q?xa0ckIBb4lbzKbBj4oxmX0vB4Ay04doVar7ux0kG/v0sqXkqBthJAnN6BJyl?=
 =?us-ascii?Q?qmTBNPZ9g5KfdvLNQALqqfR/EseuyCKBmGLxDhKGEiCdZeTIvSCjW628ojtT?=
 =?us-ascii?Q?VtzOFXRoc1eMRj8bsqLfLJsKMQgiVetdTaXXmJbbd991IVQrekwxp8kLRBM+?=
 =?us-ascii?Q?4sfwGNvEJQIe+4+htvzeXWvwqhki+M0x0kp7oSeJXIJgmABcOIjkWey8+SMe?=
 =?us-ascii?Q?QB6IN/EAyLTbd7/w+AhJ3uQsSjGHktpCMF28eruTjM4x6PvUBeUMfzgTQvfy?=
 =?us-ascii?Q?Hg4yEDDxmsMu+s6dh7Sf00+yJjnsd/QfgfPRVuBJNO/kiLc0mYPhbx11xhMu?=
 =?us-ascii?Q?GTuOkRqHJBMFx/2JFQOk8pi9f1z9LG5bCoDNx+i6cU9alyS19fs7RzaSeYQm?=
 =?us-ascii?Q?mpA3SRbY/V4j1QKIxGK5hXE0o6jXDAL5hMYr2RMgkC4xFEtdS/r3tF+6vXOo?=
 =?us-ascii?Q?KEAa9dNH6tQAT+YXmYfVuchaLN9KdoxuYdCnjXeDJIfbmzAxqrpwAczVCj3V?=
X-MS-Exchange-AntiSpam-MessageData-1: ncT6+TXCapaXK3UF3DTP6ap4pbuS2icincc=
X-Exchange-RoutingPolicyChecked:
	lFtombnwHnYRzx6LfSQ+lCG/8wfWGqjGvaZ8eODgB8ZNO9hFP0flP7qRew21FslR4PNdUV3ByjdLyY1XG2kpb53uhcz6HEL6tqA45OdeXJzmIj6AmlpNAf+7AanDhQ4Gyj1p1FnKDJDmxkiv+gb/IY8d1Brp+p1UjJQeaobnsJiEwOxhlJLH4i3BPxX08svL5pY2xC4p+bIqDXH9NDvz1HkVIUKg/S8iG7qbm1JvpHTkBq93uSuDwPGGPnmcEF1LbvrL/sHmk9lT6YfZZ4jtEWBD3eBpJX8cbsyNphWw5SuNww3P0aGW0oTwsl8NpUysAkT56qYsFyzG70tajgzvmg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	cxU28kg4c12WnY6hrjzNkz3jKIqXI3WBJ4veCe2VQpDYMXsB5dWGYoGVK4tB4hA5SyLIqtKkns2yGo/D7PFMSs0fCbKr3GLozxIyomyiNgSq14jsU8CgDMeWQdtc+L27wgMiyE7wiyRjhB+FxlcuVwvSMUY8w9l/JoxQvdEC3to97YQz3Knfgh2u168ktjunNdyup97GaWaO+Fno7A3iTB4djIsPdeHJvOT3qKsDQh/9mLxt7JjBU3LyLaiqPWaPRZ8sU9ym4FXh23ArhH46VchtmBtOOMWjrxkNxuabULT9t76c1UWR5llr8Hi+hap964WqM8YGI9H/6ZKiUOlzOzu0bR+31vvalRueJi5Bls/49nEEEeybOURGSCaacmh1S0qYcVucRJx5+T7uJ7b6psV8RqpCmbfqFK92S/KZb5HULgnUlxpYAyhvvMTT/aCCWkLc1BmRhOyXcdxZc4BFNS0mXHVCFr+248bDjR+253GwlHkkaz73r4+kXQeLwxJCZTdFb7CEa/BPUlI9Elp7jzoveBEL+C5wSgBEL6N8F7f3J33OCyuGvo1uvGMBoEcNuld3uMeoGbTsI+lT+Yxt0OTurrexNxfAXgKG1Jwgu3I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 429f0f03-d8c1-4461-7e82-08df544d06d7
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:51.7482
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rN7WqGCvLfxpYEM9+qTHhN8QzLq82lxssSAE3AwBjXdKfwUNU2WyAYNChIHacMpUEbVt0aSi3VtndiRHLavzKhR506TY5AOIilUIXdtVfx8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0 suspectscore=0 adultscore=0 mlxscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-GUID: DZOYnoZaAxYJlTczXzq4hykfBoLJr9PW
X-Authority-Analysis: v=2.4 cv=WIXqzXsR c=1 sm=1 tr=0 ts=6b168aa2 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=pbSqLvHT-G6i_ixpkasA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: DZOYnoZaAxYJlTczXzq4hykfBoLJr9PW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX84WocmcWqUz8
 8rMACc6VinGYNjicV8Ib7uZRu1FnGW/1+UadWSDrCYBbw+DwkOhf1gaqpEU/PGe3zVau+Ikr2JD
 4hkG277d5FPvIl7dWlwShQ7IO9EFjjoXIhHV8cZh4Ep1z7v3Z4D+aLjo6z2XAQmyoTogN7jsGjJ
 6BpBfeUq7qMvrFcOvo6rAhDz6A1+X0l8Ktx7adRZrUMBMcMCtRhtshGdB+vVd+li290NS6ZG0zH
 /SUS0A45tXVPTSnAJTxn94MRuYfI76cXOwfQdjxHREPAA4/AVO4/SnEN3AvfyriwEOHjUKcmK+i
 oJPkmdCRaiVy2kUdT+H9wx7hjOhqwauMjvD7jlc1SS0UCwzE7Km30NKZ++NALXR6E+gQ/0kNuQe
 WbNPbsB9PheZle3jPQ9RjQmNZJSjfL4Ihor7LftFe5oomKXzAEnwAOhiXYT5rTSPgR4Iyz2YGgv
 E5MNoK7wZOiJfy4HkCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX4yywepvmVSfN
 3L5bI67dTU3JIEUxypLBijwKbdya743OaOb6HVv6qvSCFY+K3UBbzlm4MQnpQbQNzeqgK7NUuMI
 txe1aPP7DUltSla5pXNBTV1gjWBsXVbFRKrXG/cwg3I8mBzQOZII

ocfs2_validate_xattr_entries_flat() checks each entry in isolation.
If two name/value pairs overlap, removing one can shift the other's
name past the end of the block. Copying the cached block into a
bucket carries the bad offset into the next name comparison.

Use a bitmap to track the storage occupied by each pair, including
alignment padding and space for an external value root. Reject a pair
that overlaps another before compaction can move it.

A Sashiko review of another patch exposed this missing overlap check.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=1
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 572994321762..a1c8f56240c0 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -9,6 +9,7 @@
  * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
  */
 
+#include <linux/bitmap.h>
 #include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/types.h>
@@ -1191,15 +1192,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					     struct ocfs2_xattr_header *xh,
 					     size_t region_size)
 {
+	DECLARE_BITMAP(used, OCFS2_MAX_BLOCKSIZE / OCFS2_XATTR_ALIGN) = {};
 	u16 xattr_count = le16_to_cpu(xh->xh_count);
 	size_t entries_limit = region_size;
 	size_t nv_limit = region_size;
 	size_t max_entries;
 	int i, ret;
 
-	if (region_size < sizeof(*xh))
+	if (region_size < sizeof(*xh) || region_size > OCFS2_MAX_BLOCKSIZE)
 		return ocfs2_error(sb,
-				   "Invalid xattr in block %llu: region size %zu is too small\n",
+				   "Invalid xattr in block %llu: invalid region size %zu\n",
 				   (unsigned long long)blkno, region_size);
 
 	max_entries = (entries_limit - sizeof(*xh)) /
@@ -1214,7 +1216,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset, value_size;
+		size_t value_offset, value_size, first, end;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1245,6 +1247,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
 
+		first = name_offset / OCFS2_XATTR_ALIGN;
+		end = (value_offset + value_size) / OCFS2_XATTR_ALIGN;
+
+		if (find_next_bit(used, end, first) < end)
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d overlaps another entry\n",
+					   (unsigned long long)blkno, i);
+
+		bitmap_set(used, first, end - first);
+
 		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
 						      (void *)xh + value_offset);
 		if (ret)
-- 
2.53.0

