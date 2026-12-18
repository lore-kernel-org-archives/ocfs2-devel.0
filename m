Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578336;
	b=e0vQ4Hkir0Ici2StFc6Nniljiw4kHHaXVXYbNVQBQ2u3q9sWM8srwtpC0IUx1mBu3Wui
	 7rnj92v4AN8gLVfDLeYOj769InM67oLTZkdfOmmsJQVFxo6Z4a7If93942I9fFuv4HmvJ
	 hFvTs81wS4UaavKZMOGaY9QwUQv0+zh+kxuY7JB5cR4WHroaxoHoIhnap+jh1US/0CvMa
	 eKvd20Ihn2N+lALoDysPzSeuoXleqngaFkQ66zV0vY8eBFKuZVIstkCLyLxR47We56/kG
	 8w8HHrBdddKljuOI402VSLVy008mRbp3/7adY/grJolJS2eyD1EmgXCxA29qO2Z3SOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578336;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis;
	bh=sx2ZlbCvoQ++LkBmoE2KjqVarGiMzWSSAC9LHjIpGKw=;
	b=Fvp2dyaYiyfFsNSXXGdIhSbSDI1SFYuLRyHa2AHpA8sWYRte3RPZOq+No401+Lkfckdj
	 b6ZHH6J/82PgmDxZQko6hUjm37A/0O1RKFJnOp99fHfq6kASZzb7hw2GYZ0J/KcFE1Qyj
	 LEQyqTqU5dg3SJh3o/khQ+96YuzZmQV33+Lcx6cNGVC7Obij+VmJ9rb9MRY5sYCT+sEkP
	 5r0oo1xdqal/ZNKXIKpdV9JG5ogK47bsA+9mIuLm2pCt3+EBjsu+49M+yKk9GTMUvHKhP
	 +iiKgTi0RY9XYs67aCkJCM+Z4sXud77fV01w70AbEsv+fUl7xapC35eRUoy3OgDxHcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=1rglLGUt;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=thVHeePs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53784606A334
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53784606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=1rglLGUt;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=thVHeePs
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5w5wq1072734;
	Fri, 18 Dec 2026 07:18:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=sx2ZlbCvoQ++LkBmoE2KjqVarGiMzWSSAC9LHjIpGKw=; b=
	1rglLGUtnaCz6yk9BtZYyOmmK2sFinRSTDaOfCKlLQo8j60iQkJUK6hlUadQzEwf
	YyWc/HRk8JWNYRSM5Pgb3Ny/BVF7jgVGzddCdqdHXWxAGwW8fVgUAd9sb1R673Lj
	QWRwxJU5qI3vLdA3X957sP0ALLF/r848C34zny5VpKXYLgwmwT+dTuoBb7gIF1dV
	LDxuTWE+TocfYeMNfBH28+6NHvzeyBWQu1+aIJ3VdEH2oLfeUoVMxzboOBeOgUsb
	NML5qCG6QK7yK44FhbwVuPoAHkk8qPzgkv3wwqPKjLKirwZmQpqcSje2bdBkg1wK
	k34POOK6OM/y08AYiri5qQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyen9jc4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:45 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6vIeJ541727;
	Fri, 18 Dec 2026 07:18:44 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012044.outbound.protection.outlook.com [40.93.195.44])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0118mf9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:44 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D1BE1xZXMGIUUuULjcUjKlzwqPJZOJEqdKyRn6i3qsY/0lXamCaPkYXQfhKrzFeOfKojG3QC4Ec1jqBsvUPfxdeQYK7X5sYqLg3xzMLpZb8v2H1ATXIXf22OyUjiRX5bq2WBiG0z0D/ityIrpCqWNOtqrH0PVqedxJAfO3dL8QuhpAeEN3eOtUwdj0F3pbrP8LBRH4OmYT/Z6sAff9bjU8itSCxX8QXOlHMbhZebEJ8TcIyI/8L65DtJpC/1JiamvC4zcDkEiKDmYjyN/DYzh4V4GofqP59eQxl5Ds4DHyza+o71VaGDsUb147KUq1BGH637lynCHT2u7l4Z1ZkzXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sx2ZlbCvoQ++LkBmoE2KjqVarGiMzWSSAC9LHjIpGKw=;
 b=nTqlFpjDZ5Vsh8GwlJLBquI3OFGIKIqoZvLh5f7yhqTCPIHPXvS+Gi1lRjcFLUGcbjIFyDM51/gcSVEsnXdSwceHeWSAOnvTOWuse/5dTkOBTWPuKYimjUBcsdvp5unZVvjAbOTlYUuC2/AIWmv+YTyG+9/meXfjL91uqgg7RtVvSDtj+Vp4Uxf8xED4+9i7ojN1evGq+gfUVwKXNOq5+hBC7BRv6yTo7alRl5N9TFiZclqLlzpng1qZg5VXCMMokEuzgCSGrvcXd26/eJTA+q06DN6Gw5zKzkXH4xfje/VYDES1kj5dst4/HHAp8XCSPi/2rP6ATetAA6cZRzaoOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sx2ZlbCvoQ++LkBmoE2KjqVarGiMzWSSAC9LHjIpGKw=;
 b=thVHeePsLIC/yCXFLg0zDiIrFjENGVUArsKxSD09aD50orG7z8oPI4tswJ9b5V5KWHitxwgFA+ZB+mXJmwfJ2gz5JHTyHEGwvKJdvkQCAUaowlWMl6bBr37ZHqnFiXFspF8XTy3giHGu0JTXmjsrOd5h2y2SjKeuOSWnF++zbY0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:42 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:42 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 09/12] ocfs2: reject overlapping entries in xattr blocks
Date: Fri, 18 Dec 2026 12:47:29 +0530
Message-ID: <84e0a4ccce914205bce49a050f8171b3e4ce01ee.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0029.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::20) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7ed8b718-c8a8-4445-99ca-08df5cd7251f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9+8szAN2gFkcA+ebPkupwdxqvGy1rZPaf98aab862bSz71r471kuYWnUgT1shj1u+kAN9KEbRojVaBc/adpRv8ESDhEDULLiOciqAZ8bknoKLYP1aBbUYg4buILrBq0CzTw1CLmBpcT6f2EZ8DFMPHaGwoFYboRPum9L8V/moVhjJe6xfSqblaLJzhCfXt8WHJHEtE1mYuA8+lEurr1Mp7mkKfC4ye4nviyaBigwhVMHKU49/Si1eQ/xusNZuQisWQHDFVdcCkjtyk/C51++KBnF4rSoOlVfNJotmWhACZ3DnXZb7ayV61tiQ8WgYWYgcM9Z9Lk2xW25Owwo/kVIUD25qpQ5rlqL2WT8rIthiXEXEgKxn564ACFCgX5hQKRLI79rcxTWvfYj81/KjeWCSyiMCY9w9os/0fdf82C2T5ddeXMbqb4BC86Om2b5cokGt28h47KmGEwyuCzYO3QL607BTcZXd3f/W1P2hNIgwQR1Cwa303C+R02RNiJf72lV4Eda9rwcYUVbGcek88gVBXZzldsJhFE69YVnc/f2sVdIQUy1H4j1I1jITpm3hnEpzI95AYxvdf5KK6My1foaUKALmyMmiGMNOYuzqs0LhkU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cczzhXl4QpfqpWUDMDAIAAv/sEodmV2YRTNFo3MUZeabWZiEeTYVcwQyhCvy?=
 =?us-ascii?Q?nfNgSs2e2I0qQnJlD4OrHHFdwBifBOcpjzOA/+z6UFBdM522orpWAZdTi6HO?=
 =?us-ascii?Q?DaPF3K27QeRdoAIyu5kWHV8vtf4QYh8V644mWAGtgmFgcOh/tRZyVWCsgICa?=
 =?us-ascii?Q?ivcUEeQRm4KqF9QFqjeRkwim8SAsxGnfEjMwYOhfuOuKg+P5Aoy41O29kzQ5?=
 =?us-ascii?Q?SOQuIqChYjZ2Z3GCrP1C8uXFNGrab8P/6XT0+zMEski7G3h0aFQxWmxNgNT1?=
 =?us-ascii?Q?m6XPB3wBXMlC1k7lDbAJTuubpt/Ygs9tpsMpZcfMg8YGFXRJcsMxd49HP2iS?=
 =?us-ascii?Q?eHCfGNUvE9NCjqW9w7FT0PP0NgZU2lTrKe+YJSAbQ1TXEI6yzhumVFfLfx/B?=
 =?us-ascii?Q?DdD5SH4uSft8qXCtRIFB0TaC64ZoA+EU2QIuxfwob9TKMz326lOMugHqddVa?=
 =?us-ascii?Q?SrYjm7uHxP82Syru6SVtBPInI+D4w5PyZX3X9JgDkx1HzJeJ1hbP/wESsI4E?=
 =?us-ascii?Q?To72wpbStJ9rXCkMrkiOc8YBUaWQJiXUoH7a4naPsv0yU3xSrESPZfrOKo09?=
 =?us-ascii?Q?Zn2T+/aYoKPjShMkjVH/OPLe974CP7536UpRo/nA0+wu030c/JXEAI6Xi9o9?=
 =?us-ascii?Q?8Ii0YQRuFMQmsHcLSHxmTc0Vh1NTYRBVdyMFHUGw7nueUtrXNXPdGRgmXZ1R?=
 =?us-ascii?Q?UBVcAtfhu0zaJD/re/k8CQC/xIqDJDh5SiDMMgogSesZYSZItLOB/GOnILqd?=
 =?us-ascii?Q?Uj7jNM1cEjleYoUxDf0G634KUk+LSHGFmScpbyV0Ipro/EbfaCvzZyymXAOI?=
 =?us-ascii?Q?qQCkVdLiZqtmpt4OHIcR4xK7PTr8drZ5ycLbP+fagEMhqUvvpJiUxiGrmBZe?=
 =?us-ascii?Q?8tWNyoZrpwUOYQQNetWLg5OTcniJEDdrB2cbTaCZOl+MdUBt1ulWDofFH6bN?=
 =?us-ascii?Q?uDqrpBuxxm7mfNJHkSYVfcuiPubmQRVgHSaHBoJf85GEhsqT+tbcAZqMQRXv?=
 =?us-ascii?Q?ZKirJZdyKgBptsm5TydjV60h/MmlmAXAaVWVU1hILegL2t69YkQuhoM1qd1K?=
 =?us-ascii?Q?x+IjB34siTcl3y6RLNynxcx5567RfPqmsJVi2PnAC8+jK47n9e43bhnfMGJm?=
 =?us-ascii?Q?hDFLycUelBDGWZSGuV8PoWfI2d2tEMQNKdaGlpjK/qHzK9HxXQea5W9lek62?=
 =?us-ascii?Q?2X2rV1+A0PJjkyJJpl6J3X52eFxJFwXVp81CLl8YfZHwzVHl63begFrSMu9U?=
 =?us-ascii?Q?L+BHAFtAOnZeQMEbvVP5ZDPecD4oD/MwLfmuDoYuvTRAlAExfvHbsBuwtmPj?=
 =?us-ascii?Q?4D4aW1iGuH8QobmZK8iPqPxgXyOw3OyxsZ/mCDH7U7KViMtaI6XS9sbf+Jb/?=
 =?us-ascii?Q?1sB+m8kbMxZEpcVqYShrKQ1vOhwuAf+wHvY6gA0dnh07z4LTynRv3EyV8gAa?=
 =?us-ascii?Q?Sqxkw4xS0o+lWeZj5PaOYXyfcwOO6Q7IpXTnd5DH0VrX2ijnkqZbROec5YEX?=
 =?us-ascii?Q?KnYg4OFWUc/k2tX1s0sw3f0MZceZPjinA6C43GgURTP09PxjntypRW6QVknU?=
 =?us-ascii?Q?6Thrkp8ECnNjKQIOVT3Tsfx/VWcOi3TJhmZlj4+NhMFTDFNCGq9eKvPzO4yx?=
 =?us-ascii?Q?PlUbrsuaUX8WGI2DlhrHHYk1BXLGD+kkB8hjvmwmdHRAEU+8goVT8vghLsHn?=
 =?us-ascii?Q?nOHshTJegRcmfZ7U69o6UzezpTynp9LO1lPwlr14mSOsvU/XOc/lKgrNi+Ln?=
 =?us-ascii?Q?yn5GAjbty95IhGon5xk9e7Tz6KXENkncO87UKi7pPg/v80LP+qJsYmFrwTyI?=
X-MS-Exchange-AntiSpam-MessageData-1: XEmXlOXjGFGQGjsg3UbjS2soMIvdGkEhZPs=
X-Exchange-RoutingPolicyChecked:
	jcpvsQA1ZljgGYJsorBz87EsrM0CnHJckt9j/TBMVH36chhrmaC3TI/Ef7DFtxJJMu8J3FvhEBPCNXTdaWGislN4FW0eHsa6jaY/Xsfx1KtgYuph4yl25zf+WFdPQeCDvJINpCzzCayFny+81gbwxYTjQhL8hqaFpim1HsmhmlMK4TRIWwPLk/Pg51poLRIY/j09o72IuoAFmbRM84OQypOT6RY88OfRlqvT2cnJJohiGK8bEZTCyNUY4a4nJroVGOTviy0DiPJBsniaB1BtKZ7QAKDOPbs+vtC/xy4+RWh8To3AFYLhuxMxfQJhDzDV0cL7ILRUuBcfTq3vSNhRqg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	uzjY+ghD5vGpUrW6buhIeWaT2y8y0W7BeDdEh9WLBOzD+MUs5Mhsfzr6BRoNr+uFP2auq4D8DDC/FyFGDMbFI9z9IBUzSm/kL1akZL4Vrxys84JlS4XzqOziGLudeWTZ+J7CLCbAzBapN9T92DNDfxcYv7FR9RDw9kFIsiDfG9wml1Zchxtgz02JTnunak3/tNgU1EsBN54hCDhjco9pYWaB9JmSOIP24ARWgk6qa8OOZoBEIeWfVf9/y72djkDPO5lflmFw49E00HmViuH4wh5gGKkeqK9LpZaq3IfqLpnypFIJ7AwkF6IhPQIvVW1zgASGFk5TGqtAyue5Nr4YrkxlQUHu4GpFD+ecsf5YXqORUJtNlMZjfMU8slmUdg0lVDAhVzelBTnxH1GPu0+vULgs5VR/PE4CPznLHefs4fTe8mpPGhFWFnhd6/d554OZg2j0aZwMkidQmkckGbWLXDThl8pmW4ieGV58rkU0LXSGQwM/F2Lvcx2krzpotWiUZqZpnY7Q/TpzZr+1Jzx0alxBOQ+21oGfn+1on2tgyMsLeak9MNntzCiLg5fIIEdUE6n+ruZ04039IimqOluCCwqwckaPccSQ2FwcI8m/IsE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ed8b718-c8a8-4445-99ca-08df5cd7251f
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:42.6351
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zdRDBVWyzAGf/KzgcVb+8omenoLji4jYwr6RzzQUqGFN1W99hv8bPKw0Wthf3hvvabQSDkVa4WqmNVlT3XCy34ZgMN5xDhhgPPjm7fL2aGM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-ORIG-GUID: RZ4mbDCnnjFlrH2sFkR-avyBabe-0XML
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX3DWJjoBz8mXi
 +/PWYorTQCLkHt/giLGh3eIoRZwIXvx1wuVzrAwWCw/Evhv4JqmVyyAREIhBm3gidIOSLS9o76B
 Ecs6UCU9KccHT2JfnmHMr8yyxDIl96XhYZ6vy3qRYxV4Gr+d5NhxfPWjXRqevEWx9+Bi/yKqe6a
 QGYWSfC57QqaXVvTTeV/FeP8nruCKzKmMUAigMg14K8D0uL0A1n0XOjDAqjTmDblQH7JG4PWc7k
 JpM3D+2SkXhExHiuXqy7Q3qP9Cx8Jlru3quLCN0FxCSjDT8F20q6Hq4C1LFl+SYontlpu6+Tkdt
 2OffHhlTFPYzAv+R6RW2e9zfjx1bLUGQWnbqBPaxuAo3TyHJ2s3XJ7cxAzB+G9uw+30uEW0jcuJ
 0Cw7TyZGSCSa+Ar1lG2UtcGe+4P/QsanfN1JrabegH/puMIEgr72RQ0ozw5HMC/bkqHUc1TndZP
 Hksv0hF7O84ZpA0PSdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX4jDOR1UV7fWm
 8WexK7OIlKNFMt+JeUAhpAXFZFavO01iLmJop+zOxrqUaQ8rBUtaaWvgnuwHf7fU22GUVlH6b5m
 mlm86l8Q7lnuIuRRLJgSn0hh3wS/q/MqNsL8POGAPrgM9k7bopSb
X-Proofpoint-GUID: RZ4mbDCnnjFlrH2sFkR-avyBabe-0XML
X-Authority-Analysis: v=2.4 cv=K+K3jCWI c=1 sm=1 tr=0 ts=6b24de55 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=pbSqLvHT-G6i_ixpkasA:9 a=GvGzcOZaWPEFPQC_NcjD:22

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
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index d19fa3f5e1a9..fabd9a22efd1 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -9,6 +9,7 @@
  * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
  */
 
+#include <linux/bitmap.h>
 #include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/types.h>
@@ -1194,15 +1195,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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
@@ -1217,7 +1219,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset, value_size;
+		size_t value_offset, value_size, first, end;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1248,6 +1250,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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

