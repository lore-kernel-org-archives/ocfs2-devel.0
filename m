Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582799;
	b=dL0r7h7tWFY8H+SClSzzbYzEXq0c/VQPpflNaz6TjXQsHRv3gSoHg2u102Cwz6e1wGdt
	 S1L5G/gFqyZ+MIWrkpgyzGfATqOW/nQvpZGso9/jLeww4suvbw6Pv4s9oDbKXpU4jO51U
	 13oJ5k0vH36Im8du+nddJbWLTOi3+Zs3dgrJxBh2MhOltx3yhhUTr1CM0Qorei+RVZacO
	 Rigr3CT/Cdy0Lkte/1/NJbLR17+PezfiozdqcInr+jUgB5j9UiHYmjwv4NqDY8bf9/rLS
	 fC5le8oHZ6Suyi5EYYU+8mFzNgmrIWs85dRk3Wg7VgUFEMFI2U2H0M870X1PKbo7k8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582799;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID;
	bh=EGlsQeaxf7HqFZiEMOtNRHsdBDTC1CCo8k6ci6dm8QY=;
	b=HDCOVhfcaNU1ObXpOtPljYZNewbytvfZYCumNG7XWwCi2uGOLTY68LSTd+7B6BR0S5sA
	 KyXcUEqg/eVqYFVEerCrxteNYKQeEqxarYvitVemDjJpWr7P0tpdhJgxwKK+oOcNGZC9g
	 Vm1UbX3YxDvA0ffAhTURxPy30rJJ0JNgkL7Mguq5e6ck+iz1sT8C3vf2DabV6PhLr6R+Y
	 AVTdHczLF5x+UmMbEAK3OibTBHPDZNECFnX5Q8dqgS3gGAAXPYXMNG/wPX1RwlBqGthX6
	 nnbVwt0/4uUw2axoN/ARaS3GzB6nlImaygWCxJwOuIvkcT+oMcO3u6ySyFd3CBwZwTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=spJbBuuX;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=d8nnTVzZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CFF606A332
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CFF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=spJbBuuX;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=d8nnTVzZ
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKuhxH2207347;
	Fri, 18 Dec 2026 08:33:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=EGlsQeaxf7HqFZiEMOtNRHsdBDTC1CCo8k6ci6dm8QY=; b=
	spJbBuuXZtUmS2e6tA/jOg1/dZeJypH4DG+qkwboL5GmLbWpSW/AZQqmeIA+ITQv
	ZJNTpxi9eNCiXQWfsicwKikca/8pLmDQpGcSpWe3ZTaXckNLBk3Jy/V4q+6U0T7p
	8Wf2euMjkmeNbpQSxbPGDKw1tL/3Lv8lf7jsrwmz4u56HKWw1e+WbEstLXTd5TV8
	RA1Yc7AZQGcIFY5ygsPrQzsd/J2AMYA5R7pznY/vI+iUdTHlYbPoN4/cUtiwoBql
	EmQmZHipVhF7QzPSENdrL8jwXgxrLCXSIVYQa6apnbtn9ZEyGiihEAEynZztGrxv
	E2UGLtxSjZTPwIn/9mt00g==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhasnvt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:11 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7gmk93660878;
	Fri, 18 Dec 2026 08:33:10 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010021.outbound.protection.outlook.com [52.101.85.21])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0p8h7yy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:10 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D9EE149PmVoBdv+SqQUPd01BY+eTQS9t5loc9EFtmPriPDy/ehgzI0qIEWuauU14fx/ADQxfQdCW1YTKce2qdXqg4dsrY+aovCIUA7qwfGSOb+O2s+my4x/poedRAwEKiUzbMnxeJDasJYFVPpP5aROGgq3Gkh70VhWq9eC0kzcrX9maNEmsdAINfJXWJcgOtFn2igrtaP6zPGewVc0tFFk922AmYRqH3uzh9AjKTnb0xJp7k6ILVSpK+Suojrx9iFSsBWP+77AjypAiy/VKttDstm7UDcROuaYivaug6ewAfTVw3C0FIgaXPcS37o1CU7HnrYZ3K+kOTrUuCDBA3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EGlsQeaxf7HqFZiEMOtNRHsdBDTC1CCo8k6ci6dm8QY=;
 b=fmt5eSBrYuoS0FlLrGXIS/mYFadqL7T148LJ+f4lcJ94ptSm/lQJnanQWeF18ExCGmVAzt3NljEyoPud5qXdH9/1N1nNROi5UaHOpXr9Qn9wQCR+Dx3BGXFUUjg4rMcSXVC1EJLHKc3eaiLx2Ej+YnMX2F/nbTaurrOhoCF+6k1KNXnlKUygCf/oMY3E9QLSVwsQvW2c6P2nchkqxCGUshShrE3/NwH4YFlpU95jPVJpWOZdQL4C77c80BJSaCeH1rz+DjhkLeinBKMV3/MaWBWD/+gcsrIrBWlGZ/PddHqHXLk4W+HlniCUP6gsiXuz7F5O5G1qNmQwsvzPbknH7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EGlsQeaxf7HqFZiEMOtNRHsdBDTC1CCo8k6ci6dm8QY=;
 b=d8nnTVzZ7jcOpc8UyGlneb6ZC82DvggXkIup+1DrQivBLBkvqehw2TLS0+FoLCo4w7K+i4iPOjI94jsu+db5+1py7+6Yzo+8ZpVMy0HpVBPOuc0aFWkmxPJUQERvo5eziHcWsKC+5eJfbdUp51Di6qf4X/pXLupFPE+Q3Z2BlZQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:08 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:08 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 04/12] ocfs2: check the layout of cached xattr blocks
Date: Fri, 18 Dec 2026 14:02:32 +0530
Message-ID: <18578c063ca3379b67669d8cb1802123348e6ce5.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0184.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e8::8) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|SA1PR10MB7595:EE_
X-MS-Office365-Filtering-Correlation-Id: db077bb5-1d7f-48ef-4745-08df5ce18ad6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	VsiNoAnKwZfmeov7WknXgKyy6LdmHzrxTi07bf96A+7TLmrwHgmnb53fRk21ofrlIQ7oCHZpH4Guf2GTJaIcXzBK7hrWvtBmFD6I09OWZlQ5gTw09LIZlW/yfNk7y9/XMljuJYa71/uoqos7We195mTz1sgvYCZXIj0wAUJn3wDXZbVB24sv2QI/eMhHPC5I8x/q3oI9sb3hlz1io7W/xBDIOMwp1wVaQGQFXKS1ouRMk1qduXGKeFNgTXRxm/zWVhqhN4u3VTJuR+G71MTN0Lxrn39MQHugaV+RLdCwnF9NqSNNq/dDQv9QHvjGVdTy9e7ZfoFJlRApWbI0TW9cB8BWJRcYGZWU4HIvjljJ4+Ii0NGk34jWkLmjRveux8KCoppwEPO7cXb6mBj/SN1hTDO1XOrHOYhMeH1NCXUlEFC2jsAfLw5yIL52tKTI6CXO2aA5KrMOVPAzzqNmnZgUrkYWVhn7BgtOcTSKB/51vDgyzX6ddXrcsgcsI9XevsNYWQT54BefHSNm7nQO4sWGfErf/kpkERIbXRI3iM97ul4U7ZmPOnOrH0L+vjncpWUADsIOE2G4rIhaRhLoA3+qZ6vd/nshHvVuz/jURlwzfC0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OmbFEKdMnugBwVEr02nsBIDMShUIok+IcssxstXnQ0kmexwndc9pbDzgob/S?=
 =?us-ascii?Q?ktGDaFnOQvB1ita0bBrDZY+STkntDhd9hGb+V2FyE3cdaWhnsJpZWdf91wzF?=
 =?us-ascii?Q?IMinwfkkL26nqpB8GNx3n10Yd1saj6IONWSAQH3k0mII4iW/CHIEHMbxqXHp?=
 =?us-ascii?Q?JyRLkDW+RKldv6JYW91LfOM5dor5SPB9nd2ovWqNOnflD7g3AhBILQSAklx9?=
 =?us-ascii?Q?WFnYj+rGdKRSexYbJQMY9WaoKFdPFJ+mgRL32x08xwN41Mf3drjGoODIbwGS?=
 =?us-ascii?Q?uLJfroYCm9HYZq29sefOc0jHq+CNc2BwPOTfCIG3CRytB7Iw31hEQEwdcjef?=
 =?us-ascii?Q?V4/MPpJ2OcbrATqDLOdip17xgf3y6lRbs0f9I8TiBBple5WArDJaci9OIg36?=
 =?us-ascii?Q?b+DvGsBMXRNEeSG9Ks/Sk0+66M0VyoIVrzSBgFiMxE9X/BAkBr1pQx2PsjT+?=
 =?us-ascii?Q?wf9KQM3QA38qVP3skQztsdFpE47dvVsYFS4zYZnQTHlbx90QMsbzlItYEJix?=
 =?us-ascii?Q?URimQDROwwM9TCum0cX0CTch7PO9E4/8CFtF1P/RwXnLHpE5NCBxrsDnj8ww?=
 =?us-ascii?Q?n0FvezLc3fRbX5Dr69BmulTfMzgVaPjUJSP9gURVxcle1R51rAbDsuROqGUu?=
 =?us-ascii?Q?PdiToRLbRqno2v9dpdU1DfmB/XpuhO4bifcZ3OYect3QZKB5cWFVwDf6r2us?=
 =?us-ascii?Q?9R2gmihAD6aBWsAgJEYfuzyDfAljicV4Zarjs37rExKV2XEZZdhLmgXT6qp3?=
 =?us-ascii?Q?xl0whgrOZIKlvIrxbeydmMKDkffVeBLfRk1Ah1XUzLMKFAOSfR37BpTMfruy?=
 =?us-ascii?Q?2SAg2H29XM/34xtP329fnq4nw16yECwfp/QcnjbvtbroT9BBhrQWf6IL6VZZ?=
 =?us-ascii?Q?uLnoFDIfS/kAjyG451c6xd/VAokFM/c6smHgWFqA5jQWDgN4i/7jUYPDz+QA?=
 =?us-ascii?Q?wyHdD/UrFmTnhrO9nKmaKPK3b145RqkggdO1gsyWRoUIeHM1uKLpGZVvPMBq?=
 =?us-ascii?Q?qJmSm9V1yqfqA3T/wIqRvf81dJwsUk/wbt0eRoLgQawg6TqzP/CoQMnQ1C4B?=
 =?us-ascii?Q?ul4ykJ8Be5F1ThRiUQzIIxjdIfY8CwaWbp+VmKZDQwD02LnjD1ze2by43ohM?=
 =?us-ascii?Q?cZDzSl9FuetIVPaagorYL4TGtgiw8QfAKjrphs4EW4Zzx5xTorTKRZOtHQ+M?=
 =?us-ascii?Q?oNTT7UQE3u/MSCCy/SV3f5OgFOpX3oNU/DL3YhHOJIETK0yS8FQxg5xgfLZd?=
 =?us-ascii?Q?Y/zCAcimfl96OkiMNMmQzPEEBdoHrc/BgtdFzJSgsoAU0OEj+aXXLr0PupC3?=
 =?us-ascii?Q?afID7CzfeW8BxKAMXYSpUQd4mLX7mGvgsFrKRxeFo3PwFx2Ahj62jHVMvfH1?=
 =?us-ascii?Q?8ajDWUDlCz44g9TFmk4TCwW8dPBj2YmA6ejzLWOwGHPEPR8f4hZHK0ePvzoj?=
 =?us-ascii?Q?doe2oTUQKDzqSX6oLgrlZZOfCb/10Aa/CKG0XHnbuNY5U3q5N3/MqUTSI+mo?=
 =?us-ascii?Q?AsJAwudT1WPa4Cw43D8B1owrzgDdWmvpTgLcI40+0YusrqUA5FkXx9zB04d1?=
 =?us-ascii?Q?R92rlRrIZvpPICcUHEC3q4PGA/l9McIYVO23QPn9myGThrT2QW800LivErv2?=
 =?us-ascii?Q?54PvH7OEFeFGvdkVZRvBh6JS7yITX92yfg4aIBayA3924SNSmKHOaRDRJkUJ?=
 =?us-ascii?Q?O8MlN1i27K9t31WjbU0qG9GhtiGJkesZgaqRvVZeDZWM+0S62lxDh35rHlqi?=
 =?us-ascii?Q?MnwuiuoFWvRoy8Q6GUt/swKvNTDO9cjXX3zObJtK9Qd0ZrNBx8K5T61XqSvt?=
X-MS-Exchange-AntiSpam-MessageData-1: s06APKBQmOHwxHB5PS25u4ZCSoLmlwiDHWI=
X-Exchange-RoutingPolicyChecked:
	Gj6pUEc+J0zvUSio+hbr68EKVSU0SDBE95Z9G2lr2fojLaDdcE/KZ0lAhwMNwtT8KXlC18S9B7lDjZbEINjKbSmBqx1I0bzqOQePytZP9ZhpISQlnGVM7p4JRbM6v99LV8eTV7+2uZoWGnoAi15jWBlUe2CSg+c4XnRcxo49oAA1AhecXQx8+jceqPf2lY8j4FgRO018ziCej1Wj8gthvDF05eZlhHFs5bq6oTnSPRE/UyvY1E2e5rQy5AkcvoDHhk2VXaaJp9opyLAiuz8kq5T09STas4wYkbaEsfb/k0spH4SQ73+Rs4B4UIovNoeyHZwZBVR1XLSVeAmsdtG5pA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	CwepO7QcEB/kgAdeRoosKxhouCS3fYcWCb0seu2WGFk7wCjuy/gR9QjE0RFziAEEDSv5B7m10PZAqBZ7GArx2mrCbK29/EHSZC5CFfomLd7jClNwKTMbM+DXGi81+R/jMTIDys/nuXyGroSpx00a5Mn6lVpElis/88EJAdCyA5iVNd8gJ85T09IbiQ1fF/22DIBc67+Gq/55CR2tgns5cRtTN9fLfjxGwz1iRxBUa1IdcwfJmSe8FZgF6jHnFKO1J1YfrSBsoDgpAlgu+6E6c2UZdisaYQ6mCj5tQIQFDpk+2/1IUXGbgcMO4qWA9zajmmlfEoO8MjDwDL+j6pxAHIAj2ugKzP74wx61Z3+Hlp7ebQ0qoEHCp86vjfaoFaEydY4QEbLNmP6Rofyujc+fO99DeYEHIDS9EhNaSDj4r1HNMDdNdrG8TtKOU0vQXPCDNolpz451avBqnbe3+HhFQYaUdSxPVP7lHyzXXFDRYYUi2OLmRNHiZ4bewmLKi6mKF1wF1N/iFms3tcwDuZAgxETWzYdSOp6sSqMR84DGxl7Wr2GtNeA0WwRGRnnSBd4pAeg8ZkGyAygT0RSU0UjY8BQFFoUDdbe5pskVMTQ2YiI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db077bb5-1d7f-48ef-4745-08df5ce18ad6
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:07.9807
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bznXy/pFoMk9xaWa4EClzbRiwEa2SejHcPww4eh3SOQmwTgHVJEa7omuprlE+y8fbULzzl+EwI1GpNmgygOvsvtxe8dtGH0LWzjT06N923c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxlogscore=999 suspectscore=0 mlxscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Authority-Analysis: v=2.4 cv=cZtHPXDM c=1 sm=1 tr=0 ts=6b24efc7 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=sb7Z5NBSmx4NBGjBXYoA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13529
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX3RzMjxqnAaOF
 TFIgtfoU/8Mk8v0iArr64j8Ve4wccCx9186FjO9+J9cc+gr4wpSQub0xUeripE4KZA+0lgZJkmz
 AHHuvvsjanihpVI6+5hsKb3gZ4Tv8+GjSrXry0qU3izj949lNajC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX24VCGmzE7CqE
 nlycbaQZ2Qq6fGuBaXC34h9M7BdbHA/soImc4H+1LrzarUBObYGCga4drm7uOD0F6wXxrTGxBQ4
 tVPiA+UNRK2JhFMi4ZSWFsCMZ9mIU4Nw3pzWt/eGMOKoxgYFQTiWllK8inOil+K1vDhuyC1vf7S
 h2zQdnYYspAij7gA4up0DGrX8sroW0/oOJIJQcJl1G+C+qmspC/pnvT25gWNm/x2F47ExaXGasK
 sQlIbihSKJJRG5ewsdvenq8EJ6y3sXwNGSzcahjDHtRMzOFLi+LjdlWwWHGrluAzzJyvqIDRiEU
 3/nTobtauxmueoRbbRn7DLvYYK2Em7xltjfAyytIYKNju4iLrt4iMbfwz8eSCWXnbuS3GxIQ9fS
 P1FWN/44ZG9YNybSbEN0Uq5ZpO7FZrqj3aelr3/gMrFmfDFpROx0VEGIQVbmCwWb9DoZBdoomPV
 A6EIw1iyxIeBscuqbai6Hkae0GAYrAYlmsWSu2hM=
X-Proofpoint-GUID: 37RAo2N0sCzGJgBHf1r9X04lg2xfCcoW
X-Proofpoint-ORIG-GUID: 37RAo2N0sCzGJgBHf1r9X04lg2xfCcoW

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
 fs/ocfs2/xattr.c | 38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index d9ce7a79a92f..3b895e26cb2d 100644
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
@@ -613,12 +620,31 @@ static int ocfs2_read_xattr_block(struct inode *inode, u64 xb_blkno,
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
+	/*
+	 * A cache hit can return a block previously read as external value
+	 * data. Check its layout before interpreting it as xattr metadata.
+	 * Only verify ECC on disk reads because the journal updates the
+	 * checksum when it freezes the buffer for writing.
+	 */
+	rc = ocfs2_check_xattr_block_layout(inode->i_sb, tmp);
+	if (rc) {
+		/* The block may later be allocated to this inode. */
+		ocfs2_remove_from_cache(INODE_CACHE(inode), tmp);
+		if (!*bh)
+			brelse(tmp);
+	} else if (!*bh) {
 		*bh = tmp;
+	}
 
 	return rc;
 }
-- 
2.53.0

