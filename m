Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458190;
	b=eutTf2W4gVn2qrQ5/mwpL8LKdV+rN/WSVYc+4JaOC+j7+pkEKKF1GSyl5YkTctm+nCBx
	 HEKfbg4GR2WLERuQJSgpmCkfppSGXE0RxEZRr+pDN25G3eq+yafngC86aqLBtfe6gS6XI
	 IWNZYZjWgCGtgq04qmwwM/PsLOTRNXRr+MGuEWp6sblhf+mnkVCNb4bApRPOBaUC5wAN3
	 o27uDplufTdVfE5Ds9zbgiII8JPJCKXpzBhlWLNgJ/Z9LgxhWK8aj1W8ZTJu5xEFQXQWr
	 uiCfJVUyYJv5X3VNbLSGfuR0IS83BtffBKVSoKgrKw96Rnn90SROSUBP5esqkxx/q2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458190;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=RkOTt7swBciHj8+dJZDbg+gBkLMamOmCAYh/nrziNoI=;
	b=ZTQJZD7s6evlDZPniYqahHO2oen18O8+L7SdAXDgzLxcuW3mT8/tF4PsIJQ3paEMrj/5
	 lqQhUxBEZfLwNDKlr7L1v3mY+y84srrp+EQLHmXEJoiNxgf1IDSjY58R/sMoWKaaUvGO7
	 0svUY//YzRh8cFSbydTQXTX0VRyaGrgVpOPOf22N83Ukv+86udQKuTqFhVNVJS2WC83Ob
	 /Q/KBq5h9j3QrY06pz7Xaw6GgQq+MrM2z2Pdx1rifTDyKNd9HUsE81c/ZJYwbSVV5gEDC
	 ffjAnEU/H48WxFCZyH5gB9A+6/QmrIGCJmPEPiZ1T4st9YnvX4DL/ZUH3jwm4pJyqIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=iGVURQSV;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SCTgsAak;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763A3606A332;
	Sat,  5 Dec 2026 08:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763A3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=iGVURQSV;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SCTgsAak
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B571JEB3960520;
	Sat, 5 Dec 2026 08:09:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=RkOTt7swBciHj8+dJZDbg+gBkLMamOmCAYh/nrziNoI=; b=
	iGVURQSV23Vp1hb4xtAEZx+HXIT5resozsimmCHI3UDPqs7gY6uc8a5Zs4KqZDe+
	D8Nhlwx65XsU+4e6ewkEdA2i5vvEeStn0T3l+JdkwZsJaft44D/v12IXcGlnoHlw
	9xNb/SUPZLOVWDOc0/wvVqFYKL4USpo+Pvhd4iEmYNrftr+EyvqJTgLAFXkNmzc7
	LJwiIQzmmxzQbGiahF0MWD0bSV6cZR8y7xbhfeOYNPXJQcaipgNLJwZP6DucjCS2
	TIrD4At9tuzgvIqCa+ZwVwrdcAACc+yX87Nop8LwOji2CNKLrdywX0ilz5i74l31
	ccM2j/TKAAhtSpuaWg24YQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcb5r0332-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:39 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55E0aW3735866;
	Sat, 5 Dec 2026 08:09:39 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010011.outbound.protection.outlook.com [52.101.85.11])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jc928x3nb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:39 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=seu3HSmNdZ3eojPsUUCt1s8xO7clcPIwMDh13aeSCKz1jOZHIxWUVFagEZIWodJY2JGSJIk7b2nG0NEDAtjIP5V9/s1ySIIqvyPkAT/Qf3Wd1XlifD6rmCrc9IKu60cEAzmpiKOTnCECM8Wkm6qAttraRr3FxTU1bAhVxNOXSiLXwNX2IjJnG4DtNt8BVzR4Udlz1M88dybhr+DJW1ZppJzs/67MonjRFmL4EiJcV0ajKLm7njRhhU3qNZXeIHvogGKHfadWwMIbVh12L9wkUR4TM4DPw26p9ww8E9h7QlyuhE6O+RDFCgsUVdPdkRQR7tpm7KcQaHk87jMwqV+5HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RkOTt7swBciHj8+dJZDbg+gBkLMamOmCAYh/nrziNoI=;
 b=LjzX0QCT16z+yABCWfpdVYjCKeKMxML2Y1d3COBjHD3A7Cw0nj+B8spbxFOqiGUzhGUk4rIvRQ5lbwfpNUjwL+wcwiHeozIwNLNZXHsXSYHuO2fi5mKefh+KSxJ0qSyDs/WLY8SSvJsmy92NtkKSP+cGsrhGxfZRpm6Zeju+Alw3nKBF2l2zL1x3iWKLEnMd/lC4H9S/0oA0X4dbKsjdzeyUdqSIO/7SEparPyQmoeMHqX4gqU7h9FEz8qi4r7uny/cP4IHps852fvklJyYd5yBmGeoCJHgTYV4evs9PlxyixQeFTlJsRStV6QFW/yeTcO21gcVZiM66OCCYXyr4Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RkOTt7swBciHj8+dJZDbg+gBkLMamOmCAYh/nrziNoI=;
 b=SCTgsAak28z8XIlqnEaqLWPCql5DJmR4rG1B/P3lyyRkmsy0wyuUsDE2UU8IzNSRuIOVqZW9As0mfWYFK7o9ErW7lAoL/q8exnAZLH221C9EVbZFUZ1XuHYLQ/WadJzGo2x5MePPeIngzqEAE9Uz2TMq3SaU9cBq9ngBhNKc/i8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:35 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:35 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 6/9] ocfs2: reject overlapping entries in xattr blocks
Date: Sat,  5 Dec 2026 13:38:56 +0530
Message-ID: <40e435b1a6ceb4ef41dc5afccd668f54dc910f4c.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0032.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::19)
 To DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7)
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|PH7PR10MB6967:EE_
X-MS-Office365-Filtering-Correlation-Id: 59e46a72-a070-416c-71e0-08df52a71987
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	LnZ/32lW64YUmnyOC4PTuAnVqVpVlA4UzU9/KCgLg/jsKLB61nQLN6EKQ7Wj4aQZ4w5emJrO7Dl9M5V+dIKfArKVzsK3BJLk9D8xMPq1lIenKMB7GtFYM8CjTSHtz5F/3EbeIaXXEqAA4LGHSZF8pKevjXlf7Iv+z7LASYpkFXphLqB6xZbJTK3raGUfASUaZKBrMpLwKABuggXFo4id+oJMkSh/vT2JR0nrhTVXijQvIfGl5vSTaoIy3NrKElU+gx7d2Eolb82pqEEiRXnm8t1TOmmaPE0Zddwk6mW9pWVM3+TX5/kqSiA1Y8yLztwAYVH3xiQcycljlCrA/dxAaEeQDw+CiVSB0Q+WyChlzXOz6mD06cFJZ6/JaiYbKtuzpeOsa95ie4SOuddm8l6fNmW7t5qCOTxMGH9+vI6m743mhtGrFRTX5ImjKRyLaswR/vZhFsFzgo0tyN9O3Kt6qzuA0v+ZR4m44J0W1j/aIAEDLFQTGiRhmwbV2bcddDg1N7xBlKd/OcY+y5rgLZRwa98f437764cAX3lw0c0KlX56tYQsz9+IKOYdDcTvC03DW83I4hVIvyUpt8dbZ4A5P5bfTOuAJILzu6hqVzF425E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BRVRFrGzyAc5ZwJn1VBS4SPv6HhgBfF8aK4aK/Qn1aHiSpbZEdYuPKF51Mm/?=
 =?us-ascii?Q?x68MwJFVtwKYIt2IrS5khzZhgQCvL1qLh67COmSGU5BIUC4dX3RefVuuMrIS?=
 =?us-ascii?Q?az4hUHSxgibbLk/Tz/no7PHJA8qaNm8HzIXkx90iA9sF0NBRUrMqaN+eM2i6?=
 =?us-ascii?Q?KQlnxosSmgoooSWbvN3KDR+Z2a+8El5pEwCjkhP7DwpchLO4hjgxTNzGyUZt?=
 =?us-ascii?Q?S512p6W4UGUYWZhXGOgxubf342c9nvJPqVgRGL/Sac3Z3oBr/I0upeG4voVJ?=
 =?us-ascii?Q?stNDYaPfbpKKbDtFc/wkV7dAimoiPNXzNz6NV892tQEZsLdxN/gXrxNBTNsc?=
 =?us-ascii?Q?bJSn6obDzP2JiNmcAE8J1aVvaPAHeUM+tmjz9WWAv5LQSLB+m8UTcgdLOdkd?=
 =?us-ascii?Q?APAXXOYHXHg/5jOHJ2CgspCEFGEyWqZSWeqU1dczvKRLdJbo5UekZn8FRu3o?=
 =?us-ascii?Q?ij6bcx93LRYT1H99JpEmHzBU8bP6o9f4FD1Crq1OhB24MHz8iDWP6dRdUTbB?=
 =?us-ascii?Q?WhTepDWHIfNQfzgK21fG/0dEFJchrGf9Qg9wEn7AlfHCGeJ/rGQIXiMolYuY?=
 =?us-ascii?Q?0GyDDABJL+xGvOjwNzHgqXsqAMyaBKUAFwG+sormemNBDSZWUvdTVn1zS+vf?=
 =?us-ascii?Q?w0HfigOYOJBb+JNzuztcBh/YCz8FU+5sfTO0TJtavasRPH0TLWzJzEHOI/rh?=
 =?us-ascii?Q?mKYILe29c5n+SGs+7LC6rhA7EOukjyK52oIIylmkenN7YuQB9YQjTLAsvjH+?=
 =?us-ascii?Q?XaDDBOBFjC3xbcxzn0dksaMNblLTrPVQH94weEFUsS62QbKQDuF9AeOCysHe?=
 =?us-ascii?Q?/RclJjhGRhSnMYbqYyyhzH16lSJ65j2jqRKSgr/3uU3qdeh/Nv0/W4xl2xpU?=
 =?us-ascii?Q?ntq11X4iFupiBp2Sxng/Zmys1h1qRulRJyQMS7CT2Sg59fYI6UDY6FoylFHs?=
 =?us-ascii?Q?S196Qn93EyMz4R6Eg/DERO+aQbTwmT0/h+12W4Mj5eS5qg7FcXTIw/1re0Hd?=
 =?us-ascii?Q?+2OAdSSxPxuu2wjvdJowgGblYMCcvxZ30RQdQk1MTYvSBV+xfowdT4pRs+MQ?=
 =?us-ascii?Q?svrQN7vGPtnNMOhCIOiXqyjdNcnenKtJNldVrINM43vmrSDnH5/4UtL09bhj?=
 =?us-ascii?Q?QDEuu0iCfBTLx4wwtMpzpu/+mQnfU+otVb1CqL5998YeoXErWDrEg5AsRxqE?=
 =?us-ascii?Q?eSNKFDAV0J+oToRuE9R6SBPnpSGaSD6L7nArk7lvQuNrRRWcmeJyJuwYAXCF?=
 =?us-ascii?Q?fjEATI7LbgXwY85loANw/vYJZv5wOb9m10vOV8RGu7Y+PWcpAMQbdjubrsfY?=
 =?us-ascii?Q?DLEg9FrTc+z0EY8TypWcC308mMcs49OjN6d+gdJ3HBHBkQZ4jIulF9/AMRlx?=
 =?us-ascii?Q?wBI4b6lF4/zilJsw8uz0+cFcglvRuGKEtZRB16xPOz0FxkCBX4LEjNRBKWiQ?=
 =?us-ascii?Q?nImkli56PCye2OOT+JqY3dI+ch3B6Lhm/hCfQxjyS14HMM60q6ie79vKbpF/?=
 =?us-ascii?Q?NnhuHIiobv92d5ObGERy4hWWKUD9xIutKCLZYXctfLCLHWQ0kXDjc/g+HJbP?=
 =?us-ascii?Q?Ef96hnoD61JkgpwWfQ1nTdXAIn8APrRrS8OdD8qZUv+161M/PULHZmv4uNFc?=
 =?us-ascii?Q?9ulDERWJuIma5XCISEoVh+UeWR+BsNRSljyFy2iOaTJZ2fV6yzwPw7dSvzen?=
 =?us-ascii?Q?rzeUoQV3rXyMWOfmxfZF8gwDBSTm6vnt7g7Kg/1BSBOr15TD7AkbESqAJU8N?=
 =?us-ascii?Q?UfnHhdpPMCbSgBsBNHi7yVeEQWn4CuiwHOzH2UCQ0EWFl8wI/lQLNoO0LgAs?=
X-MS-Exchange-AntiSpam-MessageData-1: l6br3y+7t1a4owMZdFIGIQGg1Spt+kZosDo=
X-Exchange-RoutingPolicyChecked:
	khlzdWYFmwLMvnrwbHc0x6sPZpGYesCj/VtlmtTN4vcesplCLxuriURE8cmnSJNy4e4ETsCNumq33oToZdCQVcQQHh3b6psUkBRFc646A+OWCwPm8+7Nk/lY4RcbhWhgKhf0nUw6M2LcXsUev4uk5vWKjhI0or5mxNyamQsVzciULWBdIN8X8Vl5v9COFl7doj8zDHjarf7xCSRCGDCclnPJaI3ozpB5NVyOIJArlk+5X3Q/2deixckOtifJcmGMlIiRuNv2WKBvQEr5KF+CpGVVR/FoojYo+Tq8hILX3wvdhjFYLVQOIuOMBmY2+Dt8cLv7SXx9EE/idFOIRsmt5g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	jJ9fR9LVMvLRtv6s03YkPzptfhAVb2mchogyV05jS3cq5fk/Gfuy8uj3y+Qh90hrvQjaLUYYXwxX0+LX1poaC1TpWkiEhdlHSafibqgkcrlUHq/NfbPTaMXTMHV6C+455qnuHgWyCbIjKbCtXOzrjJ5iprCZY+uSwYvhYmcmzhV8Jiu9EuvhiG7FelOGGY67/gUqsuCEiawsTCp9NtAk6mOT+OJlnhUMtdre7jvXAx2uEBMDHmWWtm3L2JZWO6JummL+BlLaHByxFXVZkT2e7Q/AeeBkMUw2F8PVfT9fPl4fELznId4mjdHtjE3hClsLIWWbLv5R4DTFDsHu6ii9p9VQK0Qo1uN997vuOER1hyjQREeN4uGkbUiSmp4jo82x48/0PIvIEXlIx2mGI+toim7eTqt/Y/MR2IbbkWaeKdQRZa/qIu+KHjp7eNx6+U5aAAEuaPN75tg26JFazmRcvwm5ryA/koSik4QNUBg0Cdvdb8QxTQ9SoIrETOOpFZOVpmHz8rg+BXzzSrYsLexLs4xSgYVO9u7FTgmZujOnKujZTf4zijK3zxffdB8zB6g9YNUr33mCHVNmL/8R7Ix/biW7xf8f8EaDNeSocJJCmZ0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59e46a72-a070-416c-71e0-08df52a71987
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:35.4266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3BWfYzjPgOchD7V3FGl+w2ljREpy0AhI3oscw+dHU3TM0R0GOKoWjQwAj0m42WhQIvz91KJlzKWcvovydRRS/1FewY2CMqZcpclXjqH3DH8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 phishscore=0 mlxlogscore=999 malwarescore=0
 suspectscore=0 mlxscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfXxILVRhhXlXkU
 P4EtQpF+HwqeHOpU3Z9KIeJCW0S5Cf/yIhNMyKFiEkFqoLiHgILFdcwMuAdnyV8SawKts0qCsCr
 1G2aDkEuNnjA6mDi/+gG3K8D39kt2pbmjt+K3nRLZDeM7LZWRVbOhmD5nPFhojb3QVlbAJ//pgO
 57AmUYTj7EWHMNVYt7rJeSpITXqel3wC+KCGa/RWRZ0up+u0bU+D31o2Exkarhtj3NluEiLxQWB
 X1P06IomcFfjK1Vtqb3104XrEGx5c7Elwg6zyDe5Tfn7ckzz5DFhmE86YlxkkD0ZJG6hZ48Bguc
 EWaI4HvmhoYyVU+he0aVkRI271m/BzstI3vBLvJ2NhIYH2zXIf1Wb9/ATBh6rCpaE6tIG2TW9Dq
 nsxqztXudE9yaXfgbqCRh5xaBm3zpimfnXgQn0m7K4MWbU0iRHETThEA1Rxk1QMNqBa8MKTkhaP
 5YCc/J2kklcJRDGa3+Q==
X-Proofpoint-GUID: 6muqSTj6hCVJIJocuSXuq9Oq1Z3K3FAk
X-Authority-Analysis: v=2.4 cv=e4WT2qp/ c=1 sm=1 tr=0 ts=6b13c6c3 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=pbSqLvHT-G6i_ixpkasA:9 a=WmVTiCyuxqgg3mnwYu6p:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 6muqSTj6hCVJIJocuSXuq9Oq1Z3K3FAk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX67E/IFxHZRXa
 U6wb2ucIlTQMZhH/882aWvhkb3CUrkHL55yibiGdcSNW+Wq9BYobTwILbPimJb7ZaC32qNhAIvw
 FPQJzz68WrNhQ9G4REcuspnCda6ZRaA3dPIYTSnEHTb3QpTQvBwl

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
index 3d5abc4516b7..75036d0fd9b6 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -9,6 +9,7 @@
  * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
  */
 
+#include <linux/bitmap.h>
 #include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/types.h>
@@ -1115,15 +1116,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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
@@ -1138,7 +1140,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset, value_size;
+		size_t value_offset, value_size, first, end;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1168,6 +1170,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		first = name_offset / OCFS2_XATTR_ALIGN;
+		end = (value_offset + value_size) / OCFS2_XATTR_ALIGN;
+
+		if (find_next_bit(used, end, first) < end)
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d overlaps another entry\n",
+					   (unsigned long long)blkno, i);
+
+		bitmap_set(used, first, end - first);
 	}
 
 	return 0;
-- 
2.53.0

