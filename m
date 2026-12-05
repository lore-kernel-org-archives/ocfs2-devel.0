Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465718;
	b=P1KGNqE7Xp0gYI9v+Gjx5C/azZcK1SI16x4gZGD1wemFK6Tv8JflAIRhnbREXGN7HJB6
	 tQMcelhwcpZA9PParIchLemQwiLkYdAhSphDG3LCpgCHVUx9DMJnFtsAbetMk9t12vpa5
	 KHu7J1DaphkCpA/I10JjZgBgggoAPwvKrfygKI2RBh+AntLgwwpxwQAcuElvHB2F1Bjmw
	 vpw8K9CyJhWBHbIeEIfFZwJr3029kBBeAK0f2mB0cYrrwTnn5pe6BzhtUeNGLdXCTy8CJ
	 tHf3nGaIl8cYNyIsC/RYCzVWTv+3DS3GukQi/eqFD53uF1Fy245uZYMU88+7C3pJZ7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465718;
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
	bh=DqOFynUHgi2Tga4bGGPrlvG1V7bZPUENnMVcqJul5xI=;
	b=RTsRh4EYeexwbaCx0EuQZAUpYp8MoOX56e540LLJsW1G3XfGctanVxMk5grlioMtQiTI
	 3XAdAeqBmj400tCI6WlWi/H0wVoG70Zgi4qC1gPrFUszscgJ0EoQ7HNTRpXqtb6YERKtQ
	 Z46MFYkrDQqNvV9dZQipgG3Gh8vVhUx55iN9hXrUEosZ9AC9Vah7p16aNd3KdG+RCltI3
	 zdxSkc9x2RdcKGMeNqVOaGtuCiPpXbawrruJWprERCyBXHeh0WtKjpoSo8ChyvnkpJmbA
	 mO2avtsrtN3vccOI/mUho3DT7rA71u4dIhUm9hq2l/1PTW7hb/Zvh7gSSD5xwTu3WVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dnZd4N+w;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xjf7l2qi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75562606A337
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75562606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dnZd4N+w;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xjf7l2qi
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5A0SRC894197;
	Sat, 5 Dec 2026 10:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=DqOFynUHgi2Tga4bGGPrlvG1V7bZPUENnMVcqJul5xI=; b=
	dnZd4N+wM99iSTv0Ry/SwzyJBWfH8IFw7cxCz7VVfRMk+YkWQo5hT9kmg2lHivKD
	De8Ht6iZH8mad88mkJW7nf2gc9M1voBJh9myv6uznOtjKvltDdKeNAgZllIzXVRl
	N3FNw7QE4aBtr/24MuQiNrE3jh7mPDUygnSJKer15zi9eQMG7bTGHS16ARvKUzlU
	6BdJVyZZ/k2SGhyeXrOy9k4C+CXAB6LQmpo9QKLjB5kpHQTxX40jjCkVryH955gP
	+q2+hbaJoIyWyNV5kccyZlDJFJejlLIyJo02oXC6QKoWTdt08OyIk/4NWCh9qNfM
	rahaYknjlOisVnXinJ5SZg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a86he-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:15:09 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5A9Iku2933275;
	Sat, 5 Dec 2026 10:15:08 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013006.outbound.protection.outlook.com [40.93.201.6])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jcgm182h0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:15:08 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=La5G8kbt/c/MUZPuLYWJ05wbUdte7nnQLfNGsHuqOBfBY23JiB3IyOCJpEHs5V12yBRz4CmpUMS1c2hlrVxVMryvEgMAl5PO5Ej1k45uCcuCSpv0VmS4ZbQiR2wO/w60Ul4xmgcUqRN3OYriXy12zJDRP6symL4bUpWMW+rNxGNQNo9u31IponBgQ7gi5DK+/nFK8rsMARgYXLKsKPkjK6Lt6NFv5UgQxqmZ5G5UDEmC7OjbAVCDYdpKElOJXt4edtbNwGa6HBsNT+HHy5V40Qiz8v7cTahz5kS/wDFM9yvYbIS/FnX099I9X/FI3Fg45qT28RMlRtpv/kTRCxQt3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DqOFynUHgi2Tga4bGGPrlvG1V7bZPUENnMVcqJul5xI=;
 b=u5T7H0mnL3xNmZ5A+hSCIRLMI7FJ5spaPF9cissFgSfU+J6KyHaaSkrbfIdq7H6ODN6joX6qLjJY810eHxSV3ZGo5If2z1ZRiC547OVMGE0uonIFfOt4Y8ORpUMYyxSWNMIWrkY+nHzWdFyZ32JeDXXzb6KCcHlMHupty0zpDb7YJxvyH5IyOwn2rbcOty2XETtHiRR88R3W7fEVLXGlAk2s7uUX5Q6hi0/R9FGvV/AYYWRUZC+33rXdAbPwARc71Ci0jVt8LAgOX6j+A4heRwncBC+Z6c9xwnBwJbaJzZbo8dHvMJEn4DebmdH2bQPmbbCQpm3cJA4OVk2iqcRsYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DqOFynUHgi2Tga4bGGPrlvG1V7bZPUENnMVcqJul5xI=;
 b=xjf7l2qij6vP24Ud6Lw9199DIr85NUB6AMEyB6kIGkcvJIS1cCRt7+2HZfMRRbVSWh2TwEiZzZxkKhp+DXawsaMFmPW3w7slKFEMo7jYlE1QKMFq8bRAgokftXqCc0ozd6f1YgiHLuuwT0dYk1TENvRQkxl0HcZQPt/BdEMjAD8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:15:04 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:15:04 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/9] ocfs2: reject misaligned xattr name offsets
Date: Sat,  5 Dec 2026 15:44:21 +0530
Message-ID: <236b0dd140a02aa74a35c4ff59a3e64205743ddc.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0246.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:21a::16) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f1a69dbd-ac29-48cf-3651-08df52b8a148
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3Uv4BhQykQA0XL4jboP6znhkX3KPjw9VwZ76UGKrwNNEQXEhO2RPZd+nFXXNvww+L4ucfnrbSXarsElWXFM1OymB8fTBDdl9ED3bXZzqyU4pleZMzcbmANbEY8arfw6TzsgXwt9LxwmAA2zDT+eQ0S3aV+no/TXw0TuZsawjRBQZHLfPJQOBFIHeYhGkxslfdrMLdXSOYYTATnXRkwdACPvQAB4+1IZrNC/nMoLjwbO8Ihrc+ZZPamFx2fZRRaP/a9+4kIK0+YgZ8ZGdscZOsT8NVQ6Q1v0vtG8Wf+tWpbzrCbpzNaHOqTobqnkBr2woyahCApNgVe+/BQfLwmpjls2u6gd/WMQ8opVJ80i4C4BMIZfOANVAZYnCbkzSjOgGzC025xUFpdaUlVkv8Ezg1MNmJ/DLlNQL1dl0QUdX/0wcFRvFHjoQ/wJajBCLer2qMx3CwHOQiOu9sJ9kGL9VHZqOuJwmwaZWmvlukWDF+7+az1H8dXtrHF/XIVluVwlDJqm3hcpMezS3OV9NT5KQNWc8pQGcukyXlbn5D239g9DTJxBeTu+o9O9a387wfkFngKzPI9zb7Lo7NRWmNw/Z1ng/kTNtF8pot9y2NeTNkc+s82mJgbDgSaialDppoUujxOEnn2gCz2uEGGS5PBDmQurx8xRXttcQLBUHuiwZEZ4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eFXmMpQGr3dTv1GcXp3X6G1JZujmQR/3LtPNRK60d99qbYfH5Ocr+V5SUp1b?=
 =?us-ascii?Q?jd9o6n5QLETG7ctUEcxYkyO1Ytt8PLJL/4CuHH42cNxNzBw1sPhTkRYcRgl5?=
 =?us-ascii?Q?9pWvyoRny34fxYoYhybVZIXJhPVmuCu7F1FwWcezNDO56XSj49UZmkTwNxop?=
 =?us-ascii?Q?fF9rFOLktwn1l2YkEM2oy8EAoR3N5QMjp602WBpzjX0L8y4l5VPcYeTDAGiM?=
 =?us-ascii?Q?mVMOxXeA3qR853SmOgw6UM/Z69bwn4pu9cPzaTuoQoBSTOzEG0eSpz50hFMD?=
 =?us-ascii?Q?ZKn/6iJu7IeTkZ6lhL3xHW5nbZnKmMZUpAK6Gc36bjJ2IgoHghBEtPXWz+CY?=
 =?us-ascii?Q?vD0+hdNqeCkiE12RFb2mKveDGNn5k01BTzXWBTsPe5bbyQm8nWXXIK37cal6?=
 =?us-ascii?Q?ZyR4h13Vzbw6+MWauo2EwIWC6as7A44P3hayoaLzz629lruXVlwg2l+T2G+d?=
 =?us-ascii?Q?UdQkoYk9iSfYsFwaKoaUyDlhg3L/7L4+Dmaiq+KrHZoZRqMNcXTSqbNNhFSD?=
 =?us-ascii?Q?3owI0jvScNBBauq56M7XcWSIq1sEEdvlO95yySK8ZzGz3AB3bEjM4NUZzII2?=
 =?us-ascii?Q?1tqzn9WJIUKzorBPPlVne2Sbbsswfy84SjubB2WjiD4kHG3qYfcm4Zvb9dLG?=
 =?us-ascii?Q?weEQTCPdRY0Kv6vNrstFAbJ6+9QjZAT5nLVptHksWPqJqa/HhnGs9NMjs2gC?=
 =?us-ascii?Q?ZlkTZcNR9fFJts+M/DFyddF4Js+M26Q2jHGGNjP7rxkLwVxyoDgRjko+MEz+?=
 =?us-ascii?Q?nCyaYYeE20ZQjsYVXhbZ3B+CVPLJzNYs6ZmRbMEVXAUKlhT5/bT+jtIopiSm?=
 =?us-ascii?Q?6E69L/pYC5gwD3WQfZg/NXw5ZrJZjkjK+cCh61JiErmBffxJiieir5P+AQaV?=
 =?us-ascii?Q?ndNYRIWVOV1YCZHx9nArhvBLQV2biYDYy4G164xIM/wdafn3QiDwYzERsvcz?=
 =?us-ascii?Q?Yt4b0k83kZ6sFTt7jTYO0KJYrKnFqKPL5qfpTV4odU2iEOuxh0XelFhcKD9m?=
 =?us-ascii?Q?ZQMhwcFDV7kz4rPoW7sO3lGVmz7S5UQyeA5oDMofePWISEalbYOLOpgRX4+L?=
 =?us-ascii?Q?iF7WOp5WGtkNCkP30tk4srzFHZv20Qdt23jJyLemzdF80G7Vjdt9RbEG2MrK?=
 =?us-ascii?Q?HKT6EvDTel5endSeGHWtCGIb623aBmxPGSDDKZgn2NM7OiVwsdVisJE8OeOU?=
 =?us-ascii?Q?b8FYAr/guX62ORxLgP/iOXgGk5w6vi+u7ja6YYVLvZ6Jv+SmyGu6fXjgcgxz?=
 =?us-ascii?Q?c47dNlQj1c+ZQf2adsQsuDs0t+FKBOkLvQu229+Rlq/WKRs5r9/yBNft/L3Y?=
 =?us-ascii?Q?eEkQwi8i3odd/lcduLFByR/drYKgh6QUZwPrBRqJCc2hOCmyBpts1LsT6Aou?=
 =?us-ascii?Q?nhod+2Yjk9+xCzNeXzTKEz5bagIH70wjgU3ThkBiZkR3Z/YXuc7RH6gnMCA2?=
 =?us-ascii?Q?/yuKiAAx3kFnWcQG8mNdXXYrhsf3B5bxkBf72Gj2jyX3/IN1bxtW/1ElJht6?=
 =?us-ascii?Q?CexEMtS7Vvwx4VPiGwReMjWRx+85YMCwoIcNu9b7QCz2N33hr4lL0pWqEzX7?=
 =?us-ascii?Q?DWrSPkBKImrsRs3rAcB38n2rbicKEBgx4C89ZGhwFbOwG6aQhZo4rM9DHNU2?=
 =?us-ascii?Q?K3CYT8WYUndYqtjKtOG4774bjCptx1d+IVMI7uPbbZPRx/NrkvRb8MXgYJDs?=
 =?us-ascii?Q?+KSYkDf9zPB+7+sdaWT5Uk/2WTLqilXS5tlbW3Nz/fxI0BTvHjGaP2kHtUPe?=
 =?us-ascii?Q?YzPVRqDRRdYqrTmn2iJeE5Lyic/au194wdN40bI1K9JEhZnh/ieg0pCb892W?=
X-MS-Exchange-AntiSpam-MessageData-1: 6PoN4YOFRJc/Pzj3aMGdAMhxUvpr5aWNC0o=
X-Exchange-RoutingPolicyChecked:
	YvJHNS1eVgFBwepvwn7lKzTG19FTQY4U8gdqmZ65DcegfhcNbm8jOgf2lC9LMZeLpPyIZPWu370lEPmi8B2dk/12lGv53HhC+PsK37UOaYahL0XCmkoDsngjEqku5lVjbf7XhSjybiZOCjm9HW0Lconn0WLtqsX2MM8XMUjnTTwifd9MG0o1th8J//xTujbk5Z/Aca5zvOWsE6hKFuMfYSLcFbFejOlsKlEhBNYD+tUVVJe//fWfEBPHkpx4OWxkrxgOqHqM62wP7QbP9Tg9bjOp4spcNqfMMtdNhT22rhKwyENo3N0bAPaUSsCsCoTLZZtgEtZ0oyApn/iQjItnHA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Vj/W4iMC/w+jrTL02xipl3rbc5GzLQK3RaO51RdUQCfPFWJtBf07EEUouTGTorEjTt4weNaq6HIagRBTGVaQi8StCnhft9EPukBU7wS0tiQeL+KezZtLotQWNZeKt/s8KeNKYenJ9S2f3yOTDj/U18/AjsM1c13CsAkH9zn6mKIlOs3gmsJSDrw4v2Puve+//uPlF/96xh49enRGaPojkG55gPJJqB1CPC5RQij/B8tQuee/zKugN2An2kedH1Gsed949FTQ13NJEJ27a0ZgW70RgRUpfzvegpwW4/WO6qVTmBom1/f0VQ+Efng+wkUn/7XLPh2i91TBLepTYgu3S4oThGSMq4sIYHaHs6tjA/lNHbSCDMpLLDUhfGDNf56+wAYvG3fZzFqhbpjcN2KFpMgA+joqv9KMGQ5CnhXeZyeqxA4eHtaVG2DIljiR7q15KmEnPl+YvbWNomyM2SxKNMHI7so5UHEpCJOOA+mnHJHbKOow2PVwVqXNFt5zRIwBJXJtM2lGWnVJ4HPIssXM6Gc3EiKcwHr23sDjkuUJfwqCX+P6gcqBuJ+UBbVpFOoHD5oxHPTaQskq5Vd6qVBCte/8g4T5vsUeNoRCqkltkLw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1a69dbd-ac29-48cf-3651-08df52b8a148
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:15:04.4261
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 82uU74LyuMLY3moxj9oSWxyaqo2E1U/IomDeTxBcEs21LkyOvvwrWN96nKCFKLk2u+2A9ab1jaZjCW7aiXvkRas2rN6cIUwgVdGuF7KT780=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-GUID: wdCryEmnxSjcRy6hsmdO6Xhy78TvM6dL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX9tRq2qKFY8/l
 X1zAMiJRN/x6VTbQFcRu/A6YmUbHMOKMjsxS4esI1/vlBWTbWesBqheQBJGvUG+nMXxFX/VVIBc
 TOCxHAQohBMa3DZg6qK94VRsR8LFpfEl1AUqNKHK9mtn6c7SbgMjhQYpcZqCP9Vcq9AbPQ+kSpg
 Vds54jdaC4/3iLSJCnmDMFR3eBj+2/I8GDLscl71umG3E8mo9iOOi091watmz7OJualPSzl3TH4
 3esrb4OXJsZLKCD5eTvcEDW45uMM0lVhkOy9JgbH2PEeCSyevh1nXVJMFCAD930NsVuFypQ0DKQ
 h4MEQYeUD7Zak9sA05U+Ju1PK8BaLep6DFEEsM/fEODyUOcfz0axfRe6nZM3UMv42wYgbmV4IcA
 6NuokNLx8Oewy4EgEZxCChbE4PVdgrGm8MA8SUSeKOLy3GQb6lErVzrzE9earmf+fsFCUVoWtQZ
 S2W89jZFiy6syHVoH/D2v06OyKVdAOxj+ml6MFzs=
X-Proofpoint-ORIG-GUID: wdCryEmnxSjcRy6hsmdO6Xhy78TvM6dL
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b13e42d b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8 a=zn26aNVPWnbDpJHJBd4A:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX8R5EG7hdMaft
 rOSHaTxHi6F+yJ3SsiPhY8Ndep6W6UmWmmJn118GlScxZXN4vRI6NRN5YTQPnEK+4BU94Ud0Iqa
 rfSRGK1UTLuilt8jMBM1uxKoTTBaZJ0YiN1W3NRMuHAszbNtb15b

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
index abec874b6a27..fe432222694d 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -80,6 +80,7 @@ struct ocfs2_xattr_set_ctxt {
 #define OCFS2_XATTR_ROOT_SIZE	(sizeof(struct ocfs2_xattr_def_value_root))
 #define OCFS2_XATTR_INLINE_SIZE	80
 #define OCFS2_XATTR_HEADER_GAP	4
+#define OCFS2_XATTR_ALIGN	(OCFS2_XATTR_ROUND + 1)
 #define OCFS2_XATTR_FREE_IN_IBODY	(OCFS2_MIN_XATTR_INLINE_SIZE \
 					 - sizeof(struct ocfs2_xattr_header) \
 					 - OCFS2_XATTR_HEADER_GAP)
@@ -1170,6 +1171,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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

