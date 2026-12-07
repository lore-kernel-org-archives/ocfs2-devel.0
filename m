Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639367;
	b=LFw/jEjOGLbWvguewR5C/jjDcuwGs0MZUapU4Y4xCXgRRk0Fb9iXEJPbRAdeIHY1o9q8
	 Ir7fJ+w4SBrzDhyZdbXm1RHf73m/hnkeDv459HLq9U7q7qM/mjJDpJtbuGdZgzPTRDYi8
	 54OWXKtObTUlMkgNfJbi4GA63Q9/5ou5CEo8Rupdehdc7sPqsbmxfScT24FGaY3fZxM9d
	 nmB1k9WRHrFdSJsBOpLOyqPcBF+MeJOOr2Ax4QsnLyUFggtG5DhlBD4Fi/MaarmUrCdmz
	 8qPnKCjQG1ba65vfTdOgDcNUpKKKWMdM8SXWDg6XzS7frSwhKXMmlSCRbdTLMe9GMSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639367;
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
	bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
	b=EK8l4IMe7cmtAiMQaYurGit+W2gouHjw4vd/dSCRadnRmwWYHHQx1uMIlSaWeQFN5c9X
	 vCM77EQ21okEFiiimykQyTFvyRueyoT+lIuPSdehiL7w/BWP3+mv6HMFd4Aqzs+/58nO3
	 UsMprRlj2tuuRh4QFfGujWpARggzP13mskZHUocKnGtT25JJ64bQj9U+4ueXU/06cW/fp
	 XFkQOv4rJt9CneeQjUonc//pvAzTKfvzgsj8/J45f05BHiGcxDPlS0fwrp5GiZdP0NYgY
	 V1Lsgp6ZS7GBJnJULHmliwin8ffUxTiWaDgCjquRyeH8HKh3vIdPmTkEhogxzhPGBuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=b0v9rN1E;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Po2X7VKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CEF606A685
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CEF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=b0v9rN1E;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Po2X7VKO
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6NG081351284;
	Mon, 7 Dec 2026 10:29:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=; b=
	b0v9rN1EVuFvK64d7eWWtkMB1g4GymnilfgYaotHOw3C3zQJsHLpGuPA6GhXQRW1
	HyTVXhnxiV13A+DocZjingcU6Zw9LfC9eJdIeOy8IIfAadVrpJwWTfr2u62E7kVR
	ypcx8X5xH7vheg102PS9ZdxkFRAnKAzXbGuwR34WE+1YcTI5wX/s5ZCNVprHJLWJ
	ISLJ4LEHLmUqFocpcdKc984M21N9u9eCTVs0Yy/lX9SKJYsRtUR3knJXhMZFpFep
	8f14yYfcWhFnFPEqkGJH7IUDE6q0TMcxiQA86LZVWrhxlsYCIAejPTc+YpBu5mlJ
	oE8wUK33yjBHrxPi/g7d3A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a9h50-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:20 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOxo83008557;
	Mon, 7 Dec 2026 10:29:20 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011026.outbound.protection.outlook.com [52.101.57.26])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtdthe80-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:20 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kdd4qUj4KfwUFfSNylqbktgEnL3Z2XYzW9stSdRKX0zrFH/8yEWBFWGdfQjcCza+TF21t7/LdijimWtJNiLSgdjJ2plH6E275ElGF87rb0SP9Spqqgo68BhPjSTK6ni7lgmMA+Tdb4JiqAXDVHY0RUwZ8c9elUP0gLJujnoPZE30A+G/NCT79drB8b/3PMO1ZkpbmAexM9JZ0m43ImopvtbpdjaUzYi0Z4rxXjLjzecmpFp8qSDJ2CmCj9vZzvAQBArp4GuKFyupnR/RTu+db69VnZ7qHb/NhjH9zCGn8WxowuMO7F1+dXjSsJhBalMP9p/zlQEILslr8rqwo0sJVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=Nu7sO3tX/4tW7McfX7cKgI+3sVoAQlJpFja/QNUbb3kPeHkT2uYHWMAZHXLcwLcAqBXGvHysHkZlDW6gmFuQbmvyGFJ1wMs51ZReHBTCOxyzvPJ4TGvSUDUkihd/zlwmHd63FOQHwBsFjKCu1d1Zjcz0uMv+gJ6sLHwyEhfJS1Fz/PMjIVuF/CJ3WeIhMfIMy+nLXcch0dMHFHYT6RrDjq/Ld1R776fH0a5B7lplagCNyfmP9qeDUkjBpYeWM4MDyER6hx/dCw8U4yFbZ1glGqZftz0uP30LYwC1Xc2vmIE629S8zDFLCTNV4/vqyhXCiyOXtj5pdboguMvs4rxTPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QSU6tma1yOKdtqtZxshAMCauaQsowpc22l7x9dCNrDU=;
 b=Po2X7VKOQN2MYULWXg4W4wHnc88vYIW7DhkY95NCCkwq+Ax7UazRqsjsFJoeM03aVnyzpnvKcf+JJBUs4NKdafGvexvh4pty6lWyIGhv8e3hK5lsjxN6WiCttcsoXYVLe6CvOBErbuQdO/BtOPoq1EHq2FY0xBBegAPucL09ZuE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:18 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:18 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 02/12] ocfs2: reject xattr names that overlap the header or entries
Date: Mon,  7 Dec 2026 15:58:46 +0530
Message-ID: <0d95b1d8347518cd331816fa06991981bb7c3e0b.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA5P287CA0226.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b4::11) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 8584e621-1705-4604-1fbd-08df544cf2dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	mznnX9wEGO0+Bta3ux8n0fy61PE1HEg8IDTNADizpBU/PTKYwMj32CJY5wAYTSbktO+c3u7okt9Tsm6OQb4/0k7bN2TNS+b/m+ZBWy9jke8lgMLsxfRo/xGGsgn9UoJxQPE/IrdFWAy8VIpErrR9zOulc1R0eTjl5F723r0W0d/2hJnGBBP6hi/w0Jfis2+qEIMkQijfxKFNc9gDaiBdUY9h0o8SdRJigX/Z1wEg+wYS/5rrGao+Jz1p21u8U/0fqjDo0nKRE6AGqwIsl1wfZi6l2BH5yGL/nQg12EWH28Sg0mcHdRubP9BmU5Nh8tb6mW/0y4YW57z+ib+wUH5oRli8M3suAQWzCAgNlVAwWMi8UIVFzrCd2y/+FRM1Y3iW6G2E7n7rklaXv//zMGhO2e4SQOdMgMN1KjRAKLNP3GE43aB2NVJu7RhOop4S/XvjT3oYlX6hsF1sQFrn60t05D3+Y7WXQCg0vTBZr7V/CYsIV+N3bhTeARH848RU9XrmihzOgfUItVaRZOTCjT6q9UEV037nnlmQMoOcCJ69aoL2DCz9PHX0QQ9hPjksE9TiUMB9m5tTw2bGLpnQxsEmyK+59AYIP9NCmjYArIfZpl1r8grrcVi+nzYE4du9lgkpGDXwZL8ryjYsjT1nNNS7xF29T1g0U0+WUv7zE6MWp20=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WOvTuKszMcPwJIcJaCmdOTnmKJdM2ltox9NnqZiPSkgDOoAFg95S/1LAHTqX?=
 =?us-ascii?Q?Pll3ggrbX38NBv0funILtPAa7Rb4wZsybq02YyE0/1IDJU8Cq6FITKQz3+0H?=
 =?us-ascii?Q?pDXcF156i/QJ3iiV8WWIzt8EH3t7u85H7AEV+XB9Ir/zpjmVnULghsqLH55H?=
 =?us-ascii?Q?2EYtZBF11WmpFC5lLHJCnzHMLCvG5cOW4h7YVDO4PGu91hxHiFhuN7XHW4L7?=
 =?us-ascii?Q?ReVfnwa9bu/OCqDt3k484VYiNYAfVAgG7tc/95wlnb560ZQQVpHZmR/VCV7U?=
 =?us-ascii?Q?0tTseS6zhCBlZRWXvQEtvZp6t5KMF1xLLac+Ms9jkwExkqrcaSukVlnHfO9e?=
 =?us-ascii?Q?iiJ5GJKi7763zaJGMBMOCypGR2CzDUY/BkfLZV9nOEwpfLY/0msnlfW6Kx4I?=
 =?us-ascii?Q?uFHTn+etZnb/X5tW4pvXL3wpZJkhgNM4ybioVKTYi5II1a6iu1WUUTP5jokO?=
 =?us-ascii?Q?3w7DoTtkOWp5Vo8mkE/2vSvwr0hUWhgqMmiKZ3aHLghO9+zrLYwx7mjIUqng?=
 =?us-ascii?Q?jN6HPIqqiSeGUAd0dPkilzHFnn4rO8XbMc7h7wuS46/JPUTbTb0XpiUAODOX?=
 =?us-ascii?Q?/fEtLQ0zuF/kGasf8jtToArGLmQHAnbPHWIza4FObEGB1R6Mi5dJNtRqJUmw?=
 =?us-ascii?Q?d8O+cn//qm0fDLBu52rUyvhJujZPmblMC5QwFetaxZVEKZY2L0OmqMukVsuo?=
 =?us-ascii?Q?4wLK3LvMUkMAJiFbTkFzJBxgRomqK3L4MSVdogh0b3Ya7dOFJSqwB+plMbtB?=
 =?us-ascii?Q?2mG7B9eHJNc0YOGpRp1tbu3V0uMgtljLEZHPmgpdwauTup2MBzhUQGgqqisb?=
 =?us-ascii?Q?q/jKzlc/JnQL1uOQxHnYcVf2ZvRHRpT8W4Uy3E41+1cCsQdb16tAj1oHeOJ9?=
 =?us-ascii?Q?e55fkWjDmo3vNbqbSebktI+APgGYnQDcFbO6NOVh7spqs2CJPsechpLnW+Kx?=
 =?us-ascii?Q?R1a63pQIeN5/EjN8hAOi1XqWjFR0+oJ9vecT2nFI+wURgeNE2sCav6PcF84X?=
 =?us-ascii?Q?YR9XbVX5a3JSoL2hiPlhGAVjTmCH8SVJAUxHim/DosRSMJ1eEKnfCgXyt+As?=
 =?us-ascii?Q?IVumiI3eBACD9ypvQH/jJ3L10dF4GQub7nwNCDpwmq1jS5z0+rLeIikFSK7S?=
 =?us-ascii?Q?zmgegh700pVv87EWW/jEqPPeM53F82hGqgx/4dYTyqjlcYC4qkl2lxoKHPaP?=
 =?us-ascii?Q?jWns9t3uUffQX7awzW+C/V7RdHQ8302R1s6rAUSsJR/lT9bVVuyrpxzkPzGv?=
 =?us-ascii?Q?9W0s4KlB+ykCSAnbcDK9zuYRTsVOuoI4jq9UROfxIruDFA/XyIwV5eISLDvG?=
 =?us-ascii?Q?njlgf3LRwpVgHqVky/MoxVYvBwq8meswMfOURTmiREzIE3BF33mnRObw1hnh?=
 =?us-ascii?Q?wKNGQqbcherZqws17vOtTrDeIIc4l3FnGpLBqWlqFdw1kpFGy09zG+rmRexC?=
 =?us-ascii?Q?GEGCvbpj9sAn+YzLq3uB36eTdYdW9dts1OIcE4/lxBIhMBpot/xw3K41QM+a?=
 =?us-ascii?Q?YRt/oI1E0uQfPLETyFSvp2dUBtstG92VVMuMJXQxfKo0eRqP6UVVY0kNnT8g?=
 =?us-ascii?Q?+2bqAoJ12p7PKHZut8K4toNs1vNd2SUJsH2KKvnFDot6kQt4g6xlMiyEFuAY?=
 =?us-ascii?Q?OEi1OccVU/nBJu9BFM0kvSaK3NqjX+AWG83DRHf3akLzrVD2O1bDlUuQnaEt?=
 =?us-ascii?Q?9tMHDFd+qS85tevFs64dSjlTRpiR/iAumjzjbbuWojP2md4Z6LEwOS5FnDRI?=
 =?us-ascii?Q?605+d6HbEBuV8eZq/Eg/yQK6tFzAUBExAHPLxT0+/8Lfin277MMe1nptA6M0?=
X-MS-Exchange-AntiSpam-MessageData-1: ZhBnBo/cgJVZnwGCrBR4zaBlSlQuHgVhGG4=
X-Exchange-RoutingPolicyChecked:
	QA8156kTM4peSgjypOFbQmv383TZQo3GrYmjPYg3iC4MtvScWYC/dbMLSHAX48sZMaN4pLc3Gn9DalzLlNoVLIZnlEys4Bb9qlPlXgSEixH1x+/V2h8I3/C2mIAwL51XH/hDduNg2mnMy41bXhAn/buzLdOP50abQYt0taPhN/gSrAoOHqzFkkzuw9fGor+KOvKaxx5wWXHUZkN6g7SXvLcPjW3KGIuojksPxT3Xa4p8ZCiLKg+wC0a+LGVEL4TasWtyOGmLi+o4DfVVywfK9TPlXlnEBrafHzK6fabm7OE0mmTtyLCqFPDg6hWAZFPMK6FnjdJygBB60NuAvBiaFQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	DUsAdsvU0XoZMIl0bfC4sYL05lXvChBfTL6tI3lNIugThsWq2ush1JHKU19rserUMqpb5scGkpDNVui210HjQm4am5uz/WUCat2X/Y/f9ryTY6/4i+37K9lAK2O9F7ugb9Oq93XHL2eXN4lEujdIYJ+zuatcZDfZaaxjyN2SDO4BY10lGgqR/pYo4hIACCZGKI8rrlx8dL3uFpH3Y/ZJZUIebZfdBmuQOheAyyUnl0bDNm8tRMMETpKK80oMFa9QS2/AznDY0NIV4Va3PkdeW1rpBtA5zcO7/1BtSbbdGcaHnwPw+oP+KxqxqNEAoahT013RLGVnE6N0Wltm6qWh3/M1SzDLdGUKreqV640t2NEwIF3Y2+8kuepvtAehbtz/bk7qj3wzvwGO1WWyzZQGtXIugalLhex+DrPuhP12CyDs0m7+a8N00gHA8fmSbR4vXyvxKiju9ryfDOmydRyk10vN/zawDgbXNnmejELv5DCvryR6x3Z1mMMDyYvdLaHl+LAWrcG0zCsF0LQHfZI6S/JUHLzJ0j/MJrs26pEzkmkIlhL317yFdE5liOs9HgRW9aMw6ckKAFo5Xqb7nRxpCSkNP6gRHXuq07Qqgj6nXlE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8584e621-1705-4604-1fbd-08df544cf2dd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:18.0381
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OZFeqXjPhULSfWLdlXwLoEBj5H1ZRj3RxWMe37A1DqY+hlpdOCM6JPDG9+VvigrFbaWzBJY2iVDqQZpNsNjXcTZO+F7L46Eood0OhpGTULk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 mlxscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-GUID: eJhBe0F3Bw_R6QL0uzEKLEuZR0pOi9xP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXyFpLiq1Y0OnM
 /7wJVM8iOmwywR78PVg6MiOtdCsySETbe8T9D/lOYGd2kgf51ypgzg57doH5QndCNbwal2JmI1j
 iBq/9MTjn72gzmfqoK8+/VLYkBNjd+mn+FkzCV1HdICOa7aGN6qNr0nVyaLcl5atT9G+vRurtd6
 dl1jU9qKoI66aMPX3Q/OCzvkl5TqeTJp+OuUy0giQXFD1SeuM/Xh37s44NjMifeZMDMejexdekT
 tdjGa1hGC3pv151zxqFfAfObgMD90Y0e7TdP3DJ933OsVJM+q3JzAD7QCGSF7i7midZXKBl+MMJ
 sjAdd8QBk2DMrZudoU5VV4WPgbahJnXRL57yX7lWgeSoDn1ssqc+K6VduU1aN0rRRFO2ZPJNkSR
 aUorOmQ301VeLSTXFMvqUFbvhJ3/XBmgiVY3/qMO2CmaTm27oMEFZk009173VcfaHuAoWoJ7VEn
 MLAVYRMCUmxyzA9jLEeoqNq7xAq3J+z9pr6zZck4=
X-Proofpoint-ORIG-GUID: eJhBe0F3Bw_R6QL0uzEKLEuZR0pOi9xP
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b168a80 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8 a=7wtmsLd60SQ5O9_OY7UA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX6Xtc95QePOQs
 wKl3nJmoFN+Sekq081VQgcFaDeUFRYE+lgOaC5G90HehT+DWpjwOWY+XtiDMf0G4QQUEKexVZgZ
 aavjSuMCp/m/osXN7Up+XfsXbmDCeq+Juzt4vh5URHT/qTu3oDeW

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

