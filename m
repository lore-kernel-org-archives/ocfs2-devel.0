Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578351;
	b=B7h0EOcIj3yyKmPo87JLFs3SHuJ31JJGOsUwaSZyKEQLRFyA8N6kwBSnf0ZDgONRes7F
	 iHx8qTZ3VQoQU8t5+E8Xfh9hL/aErFS0cvXiB6EKHzM6wiqYkVvA7zmqJ702iTu2BBtgq
	 4jBrTND4lX4jCAUAacfsX7jo88RvMxL8QGJY1e7b6K92vkzDAQLD3zy/IRxHDph80tdDn
	 iH/0H0J2ik7t9HpFPRJGM4GwjO35TXzRvnsZuIa8TmVXmY3Ov6sIxefVgj92cQkMY7dS6
	 FHVT9/1NNcl1n4MOty7Y1J8pzueVCQwaYSzuLiTr5mWTWMknuUR/+gv7cgN63Pk+59Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578351;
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
	bh=6uwHYcBadIYCitk5TrAtRViXwcZVywQxExa6Fc+R3XU=;
	b=qCtz+F0c2XkVFBnPDPv/LDcMQMbjFirU5T5buhPzqcn/dupAEo4ZciTrMU3xMxCN5Ecu
	 W6WFTbr51EyXAdkfwTFKp7rvy2LRmj2NAXwmzKLaXGteVMMYFUoJloARec0/yimVrQILx
	 wcGSlHknCznq32aGPZ0uw/xVNJvgOSlMqzcK4i7YQ5LHnmBHBwskOzWtERz2/uWIsvbq6
	 MQIfnE1Qg8Wgd75RYe9XnpcATsox3ZQdG0Jmj2N7kNjiIvS2STl/iVWzN84K/4TC/UFkh
	 YZEECNua3i/rcUXa/PZ/JZBom3fzB2rburorRBCckp/AM1nyYoqgBWdCD6sFjvPWLYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=h2arEHJh;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iu9n0cTN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99EC606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=h2arEHJh;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iu9n0cTN
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKW8lL1467965;
	Fri, 18 Dec 2026 07:19:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=6uwHYcBadIYCitk5TrAtRViXwcZVywQxExa6Fc+R3XU=; b=
	h2arEHJh5nt4dubdNgpf41w0KWL+S2CXewQg2AEjU6aTzTi3WCdIUCNLAIlSp6fc
	0q+iJTKL6/8dU+eTsbwLgE6ev5u7mHfDAF7kiO+JOPGkj96bL9Z/hUS7KzM3Az3A
	szkxFgpKE840yfIUg7xV0gHYeEt3c72Jcp/KJJEcJNrvm8UtIb6YXeIPirIC+GJZ
	stW4zvawaTcE8rdsdtC8xXmDU6ltnlEBYiQ7/F0ZCfWzJRqruQ0ad84Vi/rwQdx+
	TPvAFITeS3PWKO8X4kfnbEriaskmkQB5QbO7ElAHGiAwDYdS6c0IczYOXJHXhBzJ
	qKRfF9CicjKvc5OdHEW8gw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhq6j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:19:01 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5jAR62552845;
	Fri, 18 Dec 2026 07:19:00 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013041.outbound.protection.outlook.com [40.93.196.41])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy72h0s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:19:00 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FDDqzXavGh7Q9euPDRTmwRWV7KXFfM1PtvExuQJ6P3506+MP7wRG90HGNdSR3ecceQOF4BIcKXsnBVzTj6PBUKuAEI6TtlJdmSCEpK+xHP2RGzr3dBS1VBbZmLSlSqiN6ai8nTfk0lsA89bhZhX4Qu1S58nA1MnMWzM/GTMke5QQZ72lAbx5Q9z/6tEywBJTdLLB04on4+AkED9gmhG1p5hSrjIx4shl9TEi6x52cbYFfeb1BpCTCpbpqi3a9ajG57Y6zDe5yyWLt3hJkCVfYza/JvN2rlQPqFZPQEXohIYhqm9WuAlcp1dO9VCRPsivM26DOucmeJ30Pne7TbW0Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6uwHYcBadIYCitk5TrAtRViXwcZVywQxExa6Fc+R3XU=;
 b=KvTyfjLGaohySP8Yr2wKQVXkJ43VG+WLKkmJUYP4lfhsbsAS/6DrgJX07iMwYH2Txn5C7cboj9dgO3idatzscj33kKuIUsqmzR4c34AWj02Du5RJi4/8EinxmMp7VqLYhxp7yZyXOkJPHtxtWOr9VQsDTQ0kDKgCFLRfFXRcElmURe6vVivNQtwXgvzmZ9c5iXSfUu7XdquirwWaw7xtE7n6ayDsCo9nXjmfuG+0ZkA574zSQZ/H76AgvpMJWQHUZGC5SYLGdo9bD3yKmQNk/IsCocWqfK7svGxleU5m1A9ry+Vx/NxBqqRgZY7n4J6PD/GkvB9olioXL4iDfn1RoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6uwHYcBadIYCitk5TrAtRViXwcZVywQxExa6Fc+R3XU=;
 b=iu9n0cTN6SP2WDbLzqQudjoM+ffG6+PGWwO4TMGTNLMNnymTbAeffBBdKTEALOxX+b78Z1Q3vz/6skwj63mTvzLKkGsGkRYtTB327frgHXaRAHe946HEc94FVq/tavNmJSwwtBWFmXczqcK3j8LBVdfqjXkmVyU5UER71Cza5bU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CO1PR10MB4483.namprd10.prod.outlook.com (2603:10b6:303:98::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Fri, 18 Dec 2026 07:18:58 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:57 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 12/12] ocfs2: use the bucket accessor when restoring xattr search
Date: Fri, 18 Dec 2026 12:47:32 +0530
Message-ID: <e53b2626c63a6a00b1d56cc3aba8af42b7fb0303.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0035.apcprd02.prod.outlook.com
 (2603:1096:4:195::22) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CO1PR10MB4483:EE_
X-MS-Office365-Filtering-Correlation-Id: 519176b8-9652-4d80-dab9-08df5cd72df6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|56012099006|22082099003|18002099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3dt5e/S94VOhSg7blVmXu92tNvecEwgkkiijaMT66rvImGpr2pPt7xwIut7msGpa+8RZVzOpojcB6tiELQQZFby5HmkJu0MnFqSdfEv8vfIODW4Nrpuc98c1KFjubsK93FyTIegds0i+Is/Yimxh8Inl1OzdHXsnsiDriT98H/s91Zwhwm9QYyeYXClR/FXRtiZyeQZgaBNZV4dLdR15kmtHP5ALQ3dtzLSZv1Y1h9o7+YNDHw67iQyafvXHvq/33GYYt9JnOJDlZkfNazE7qdWEvBNsdbbx1X3s6xn4AbRWr/o/4i3sG9haLwK1sm6J1Nsy3+iYWFou2JWVP/cm++6FNdmTCYeJ2uICOyha2lz4BeEYmehHFLiHYEHGygQOtxIyZ7lzbuI92OafF3R7rkEl3ncOw/+esE8qlaH5TyhX/hi/9KMjc+9hjmpfQF8Z6W2tGrvHR5OGTM7zz3I830Bh5IK0dDhUMYxIlgHduOtedg+jf39s81VS6rQWc44pptvMPBW2TZcLBv0jGjoUscPyau6Wvj7dqmttPrb/leZiJqSj04FKEv6V78jOmcUbDgU1nTVLLkqgdeP+DxF0JOuxgiMDQ+N8H7XbX2HD8M+OYmBe+LWxH1C1tbEHRo+dRs3TePz3cazaSecaM36Dp09xdv2hZHlHU9/LOtnYkvM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(56012099006)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?w8T1XRWu/AnG+Mg8zRcecd0i2lQls6ViZS1uoppHcG8JTRw4bCkaR8l2f/bP?=
 =?us-ascii?Q?qCEASvBOZAyFoLuLmXXr+sd8yKCIx0RUyYRF5ckcInbbX6NMXgsvFM6pMhOO?=
 =?us-ascii?Q?q6xSK5EXzuIJmyLgAtA5b2NcDqC1mAKEBI6qHm8Bb0+6AEgqFVqSMszURStR?=
 =?us-ascii?Q?pb63a8mcscZBv3XZg5dLQa0Bo6UNk8YwAGJB++RCSetfvJI3cpfvAXKEZtaN?=
 =?us-ascii?Q?8Zro1M/6fYk7ekenPbIs7Dp18Rk+EYsJk28kh1dlimfLj+B77+Ek5MV9WVNx?=
 =?us-ascii?Q?Wy6g7sXPSgyNBmz+sJgLn6tV96l6fcVIk4oLSlQ6jZN1Lj9e1COQAVTaQxxc?=
 =?us-ascii?Q?gR5Pv/Zogq/jRW2Bs8vrP/kLCgASdOuQrO6ez7KAzR5yC2s1VTjF8XU7EUVA?=
 =?us-ascii?Q?3I+eo3/35+KHRe/d/1Lh6fbhfteamNY3D7r7MNHyM9trm24I2I48jXNUj2Kz?=
 =?us-ascii?Q?fuJ8zQhEYH2BK+SILaP1roBKuldxhr0IH7fCdVd4FePrSTeCzsZIOk+UUCnT?=
 =?us-ascii?Q?Xy3YuU0nOKhlvKgFtb+fOoDdNL1F57qHwQ2YL0WTMQa0H2IRd9mWAocXjiqA?=
 =?us-ascii?Q?ZkhIOYZ4zDda9RZvba79Xm/wfwgnryY1hj5e70k1qvxYLCsW6eNs17duVdzu?=
 =?us-ascii?Q?LZkXFsDK7GLZrFczOIR6AcJOew9aa4SY8/DJGMZLHtBrwOHRcsgMUG0qLV99?=
 =?us-ascii?Q?qN77iXnxfyz/NkZlImu6GKYQVTBXaBE4w0O9ymGR19cb72sc+P+rsX8rE9pU?=
 =?us-ascii?Q?hA96MkV/JyyadD7Pj3UugeeIhIApU9b0rw0Y5aye6oIrKfp5T9ZqIaboNwSA?=
 =?us-ascii?Q?CPLqWR/qJOgT5uMcGW7X+oAC9fXX1/c5/GeY7UHDzH38Sv4aMD0sPjQcXYM/?=
 =?us-ascii?Q?eMK2yuiDza19CF9FZ5FW6vpLHP2HstOp50JfoY1HvpRHdWkONAH6TAZXoP8M?=
 =?us-ascii?Q?Uwkeu1e06EGU7xlJqVLVaa/gDlIyC3ij8D8E799WGlHq1foBUrgrk8Z5uhd7?=
 =?us-ascii?Q?KBFs3xjQKeVb8qoUPxxEIxTUwt3vJqMcxvRtpJ2Q+S5S4oQqDoaFaUgJnGwP?=
 =?us-ascii?Q?5a7ogoJKOuCZlqFwHTnB4NJN5mozrdqT/xc7oCrTY1X8HeU2BSd/9jRjkcUg?=
 =?us-ascii?Q?SVYDDC5AYxhG+t6bsHpDsj/Sn7pEYtvZMgI0X2jkPbmjuFaA40Yv2vTvTD3E?=
 =?us-ascii?Q?1KtuzH5q6Mc0WvBIkXp9CyyyJWX+p4QV+qG85WFKFmlK4xc1fDA+rdHBxZru?=
 =?us-ascii?Q?CiJYKbD/TZPFdY7Oz2SzcIAdKcB8ktbo/C6DgFzYB7dWwUX7Z89zVsTNSVMV?=
 =?us-ascii?Q?cvQFpkmCBzl2KDzk6uV1xfffQbeWhiyI+DuFz3C0iageJU2+o9+93JMLR+Yt?=
 =?us-ascii?Q?hGJTN+qokl/51UGLPwAinxsk6V9q70ctxtfAHIivSivj4RFylGJsau3Ok/2p?=
 =?us-ascii?Q?jSznl1rj0yXbdZkAc2M4M43H5wZtS8UtvkKxeOv5bEZnshu5uyIZRB8Oi7lo?=
 =?us-ascii?Q?SzJ5aK67GK8GDCvbRlTFdBnZE6AAokAM8/E4vTVZhgIjKj4p/ux77zPS3Cdk?=
 =?us-ascii?Q?84+LlQxmrlMFV0FeIemhB2Ip/XU1nU5j1lJyalaXkQuQLGbJU/n86HjPNHzB?=
 =?us-ascii?Q?YKKmkmntwYuhxESPQrEioFfT/gtoWW6y9EeJlCyPRkgXso/t33MnBgqGAZDt?=
 =?us-ascii?Q?ImJhcbfBBrzghnM7c71ks5XIkRBwnMxY4pSlueQhz5HRlfRjBfw0IPqlRMr9?=
 =?us-ascii?Q?69wB/y+vkIR0UsV1MSbSwPFW1yoU0N9aL5DHkXDeny2w+kwarZ9eFUfEXpUX?=
X-MS-Exchange-AntiSpam-MessageData-1: akkFk8E6yBQ8HPKsIDEJn+CP0OFXDjPou6g=
X-Exchange-RoutingPolicyChecked:
	ZjPT7CfsrLmmYVmQbn4YjdVaAHB2IohXVLzbKyB3PIP3BjozM1wrU9qBcyjeSeTr8oGq9lvSnM6Wnh883rZVv5+Rjo2RUwBFs8ARY0Z4lpgmr/ln5w4IzuWqbV7xGSMzWP73c7QB3qhOn3cKGjX354reCbi7T97kM5+zsoJOmdV3eIFCpE+ZiT68nfHB/yRv/gRSubnUPp3isIVqmEeBTqFH7/aIo3wAS9KqNg24PhTpfXonWTaLHfT+SUgBK67oz+iBKBJ9stJtbVyrT7QmO4IIy/e8kv2x8jNIKPLGs3SqWOq/jEjwG6zPsjjR/Mxanuw+FErb+rxD99TJjw+l3w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	sVuRPtriUnlfM8Yp1dQrzCOyRkNBwByCWbCDipHhAx+KGRfTFQOt9gE0X3iqu082gm8GQF8uEU5CUmYO6b5cr9J1qJrKWHHk+vxpdRPcLgiGktmg5KFzzNdiA1cHkPcKy75B2aIks1DFUgY2iZ+MIYKiMH31TXlY24/X8JuCkX8kLrQrVHH/oo24GP21dw6zfKnl0IiO/4eMOEDEOH1WRukV777JUMQTVdEexS65zWhpKPRcgbbXfhgFB6dLkX9fDGY7BrdTr6zmdg+7Ifrg4izmvHTNerr8MB8p8O9M2acBPt4noH1vnR7dgLcPYXA68tZRQWF6FlXA2yedh7u2gZJIr6zt2gBZIm6yTsLBQxs5gNcSZI37yZ2yWD3DGyDe26tO6G4+GB2d7vHNLWxEHSaUbLB2XH0W3H2jvuhlO6CKxYykk5e9oUe84Jpeku1ppMrxYGCzmEKP0S/MY0QVgXsu30wossPd4MfAdeTsGL6OytksAOHF+uR8+Vs89RbPT0NxbrIIHKHusO3Pc/QOH4E5CO7jHKpfnPWvUaYIKZ1ww00XzDQ2APVho8JudUr3dUuvlTS4/dz1RudnNdng7SENdIf/EU2tn1+eGCFZ7ng=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 519176b8-9652-4d80-dab9-08df5cd72df6
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:57.0600
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ww5KXNSh8UkFvCaxvQFZJs2/nIDIAHCEHXR3oraNHMmd2SjQMyKgnYEV+5wzbhWvN6lch9a5st+XCRZ/lZ/QH34EFgWwnifmn/sc++JbEBY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4483
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-GUID: ZOCKo1KBqMDAJ7txtXxAWa8rONcYRz-r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXyC9oKFx3AbtK
 nw62ApdbhROGJV94YMFFldoo/PukV+y/fx109cXLvigh1bfcS8sZPiu+JSL1EfkaxOeMs++Merx
 7GKURyOxExQWqrecVg1uELje1Kb6WuuhSKhCTmJoCj2TDfJN9Evo
X-Proofpoint-ORIG-GUID: ZOCKo1KBqMDAJ7txtXxAWa8rONcYRz-r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX6G6Ajai2X+aJ
 VVi98HMkmDqyMOKi6hCfOkYpMxlAvsORwkez7U7iGW1LKpZR+iy7Mg4gBV+gAav55twYePExDsP
 aksFESfn6HbJ6p4frvhK/PftcWf9VK0sl0L+yZOJjpZjo7Uw4Q2SXj3qdRuYdeYVi7LR1f2uaRs
 tyv42F9AmjoJ0uRI7cUxuClszcVbAK5TDt21xkafX5bXzFyBWq1VO95cPDMNFGBYhmT8gElcEYa
 AxZZMFpnBsUrKxdBVmS1bS+uFSicpSMf2LAw4RheWdYvi/u6a2EAcPqUpHgZLRsh4JRS6dN/vFV
 Flg1Jm+Ikm3/Ek2LLFtjGf9otKwoKxv3abpG7Xx1cxC8YcuFVxryUK0keS3RlufapzZ3B2+T9JN
 V6JdhlC9jKmc3i099Q+jUCg41AwirVLWz38wZhP6UyJKchK07ccEyanSGBQSRm9LVoXq4IBvql1
 Hy3fGA4oDT31wFg+I1id7VLAHIoWfs0TwXKvX1+M=
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24de65 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=hFZ8nodPW6Hbl2LkvtAA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12092

ocfs2_xattr_update_xattr_search() compares candidate names using a
bucket-relative offset from the first buffer. Cluster alignment keeps
the whole bucket in one page, so valid names are already reached
correctly.

ocfs2_validate_xattr_bucket() already documents that the entry array
is contiguous across the bucket's buffer heads and that cluster
alignment keeps the whole bucket in one page. It rejects an unaligned
bucket block number before accessing the entry array. Here,
ocfs2_xattr_create_index_block() places the bucket at the start of a
newly allocated cluster. The conversion adjusts each xe_name_offset
to be relative to the whole bucket.

Let's resolve the offset with ocfs2_xattr_bucket_get_name_value() and
select the corresponding buffer, matching the other lookup paths, so
that we avoid inlined cross-buffer pointer arithmetic past xs->end
(which can also trick less intelligent AI models into a false OOB).

When both names are empty and the namespaces match, skip the buffer
lookup. The old memcmp() read zero bytes even when an empty pair
pointed just past the last buffer.

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 176a552aa65a..37c3129a13a2 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4916,16 +4916,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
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
+		/* Empty names already match; no buffer access is needed. */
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

