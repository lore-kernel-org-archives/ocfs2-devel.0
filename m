Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578334;
	b=ycGRSt4u6h3IEFbZGugDvEoB8exhX9CXV1LurE8Yo8JJdU4Z5eQ2VqRRTjYclo4pyqbU
	 a7WGh9X0pc9yQtkshV8R/WC7UFXWmKegGukFjDwGIgEYRc9+TLRfVE1+m19tyFF46X8yj
	 mRO3AYN7/JGOp9eCplPEk7S1hUSsKgQWCdjeqVKGgYM38d6dlvTlNRP+Z9GKOGv6RhPE+
	 NW7sPADtVNDh584AmUw4u9lZM2zPQ8ugZnW7ebpwrkFWqVhlNyh8FMk9tP6GrrbmP0qMT
	 9ky6931iqPPNI+RNr3HL+OiwQnw4jVRloc0CeexwOaaJiGA4WTJxyWKZQaTeqoCQvSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578334;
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
	bh=eR9f6MbOeD4efc/d4FL03FSXFwmdjQbXmtFo6OmqmGA=;
	b=La/0G2AQq784EHSIHudskmW91Yc15xc3nwyOF2UEducZAwbTUH4xFOBnqkkqLtYERIBH
	 SPdnVK0fGzIY3CMjr7LWhmmfMMRe8PSomvExFhw27o5ndnM4E+89F3g0fLHwhQYBzcycZ
	 qnuAB0lN9mwzfg/P40MSVRrc7fxv7vjNjYPkDiFEjWNQ2WIX9ZLqnbVwylidnQIWbrM4t
	 GJjokfI1Z9cyNARJuw7AKnU+0rLeqENnt6Jwt4DOIyRc3sphM/WSlBWIe9GgIoLrhmcOX
	 YxQXLFJO4uTkidfSYqDGWiS6+KXYBdHehAKhM+ZpQUssLe+0JszSe2Kfemidm1IDp7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=0meWoDIH;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nbJyzPRx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758B7606A334
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758B7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=0meWoDIH;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=nbJyzPRx
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKuhs32207347;
	Fri, 18 Dec 2026 07:18:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=eR9f6MbOeD4efc/d4FL03FSXFwmdjQbXmtFo6OmqmGA=; b=
	0meWoDIHqhS0JqUovrA15kAQ2vZ63WmcDpzZaB4Oh6xFwzCTgzhFzQvr2fUAm15e
	I/fRDYdxpQ1ZPMwFSiAEfYHhPywGJLgET/8SeFcXP9F2iDQQafL3sRBi4kLtA2nd
	/YYbmwCs1Tl32s2COy+vbWWNjVS6sVQ8aF6AbGpD/is9HpeDiZrg3+jGj5Sxz9JR
	3m9wpPtCM/EeEtvJdXcVo8ijZLmMClKRQL0UKAF9VB2U9TkYPNpT6mWZz+Lu3S7Z
	fHIk+L3k4ya2rYY8LA+r894KfyeTLxpTvvqePGVTmxt55KP0oNvhO3xpqpN5pAm/
	HDgilvwCL3f+iFpVLPbHyw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhask4b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:42 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6vIit541745;
	Fri, 18 Dec 2026 07:18:42 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012001.outbound.protection.outlook.com [40.93.195.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0118mcd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:42 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MxDag80MW47QrualayY/cdxzu4+5dGm/C9BGplgqHcyM6Wl5w8URetuMrdLJks5pGWruU7IkSXVc88gIJlwFGsyXJY8lO2omqVMBj9qjQnvUQHQ/KX9RoxBO+j0L0ldDTrZdXxvqdS/l25Mb2tcy3HVyl7KzxkvBaeA7lAedbnBqam9fBhhI1oOvwKYn1FimS+UrXBUXopXSIRFGSgnVsLIKf9NJ48f3DAmPeVpdf+u6PKkkussCnQb1zkVnmqJ45ZeyAL8TGPPveKHB4H+Y3O20TqCZ+wpotdiFJzVzOKCttKIyXKF9rbACNr0ZU+UBFFsOYY18EpTOk4yMvoh/xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eR9f6MbOeD4efc/d4FL03FSXFwmdjQbXmtFo6OmqmGA=;
 b=i3g/7Tc1TcL5hTAnSamnc1Va451wpSMYnN6OWTA4QXs3P1UZ5XfobrD3vbue/DcqYeTSs56iQpDfgqWCbL2hv6cRtV0BQqAkxwJDuYmMjodm+ImsQkHHCQC/85Cq7O0tRRrWpT9bd6ZSerdgUA9aq9o9BBFdztVUip8aGqk2gNqTUgJ/t3nZ5GpFIjzEnuLRnyofErvGVuVZleYNTX6gW92D8Si5e1X0/rtnspGJEurdNKX5KtFSZ11GQXBNXbIdPBAXcsfZtasgUwmGTIENvoYYwf4dJk66EWDsjfnIe6okv6n9bxF3w3dqvL2knwi06cgyoYvGUwq+d6IRe5a7fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eR9f6MbOeD4efc/d4FL03FSXFwmdjQbXmtFo6OmqmGA=;
 b=nbJyzPRxIgtieD4kSOZW9PNQt8q+PPpLrYK2cvGwpLioflSvtsm0HBlfIK1OAQC1r2trwrbTdzZ43F2rJekS/gmyUTNETINqwEAkxUwAXfTMa/Uy2/i1CdhPYshol4kknCnRP5QK49NgZdNrKW2ebzCoW62qAXcj+0ZGg3dRldU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:37 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:37 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 08/12] ocfs2: reject misaligned xattr name offsets
Date: Fri, 18 Dec 2026 12:47:28 +0530
Message-ID: <d7b1309507b6677ae69bacbbe11a93fc577f75b6.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0025.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::13) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 2cf1db02-db3e-4766-c698-08df5cd7225a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	56QB0OjQKyHG/KQdb76A+NqLxEKzlgZUKJ+ZG8JrY7KEmiRW0uYomBp63NoVph9b7z8WB112XUzu3tazooGji/kustl2ev3Njl+t0wnumKeNn1DZcTgdiSmwPlWa50YvrKyaiqVML8eCHGwtICli3ahs7MBLvw84vf1hyHMxdNX7ZBPOssmG5tvOeFdy062yJiVmUb3YBcIY7byEZ73u+tNf9nsKNsATMQR3IkR4Y6rYFELa+2oEpkulcpxj3OrfU2dxgzlHUndBBEcEfunbzGZC51aZpBNnVORLIk6zGpt0uWvBAyfytCuXtXOZMfbdX8EoceawTE2DLeDuiUvdV8sgLmyLGc3mtvfwLj64hDoski4HMuNVF4VOdXwJNObIcSfKaisbaH2QCbPcjrX1VUo/BC6LBITn0D6yraObplMZTQGxFyWHuxDUOnUbgEO3F8WKDWTMaELrDeeD5R2LHeTS08QzIqHpHjxD7j7Rj5Bs2lMlkdx/plRxZaIbUZZHXj3F1J89P27UwS2+zR/amrIFi4/MqB0iz0GDo8Wy542mAudPwrU9V5ugilt+QvGBIOPMluNgPuRK43vgvOCteLK5o2aRSrR0XHKTYmFbLsxac1mi+/WJj5FvRWvaxV3qOU0zSkPmhpJRwABQEYMVBPZUOIrs1Uy9fYmCjltR/CY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nbWyAgI7rkl+xMjPCgQ3dTCh71sIgO19+uwU6gSrxY5GheCmNRWSdcbB7l+p?=
 =?us-ascii?Q?TyJzewpQo/w0mkesuWbQc6oagooGKfj/eTOdDS3I9XLssz3Yusa3W0U/Rv1i?=
 =?us-ascii?Q?+cpAB+lqAbuc2O32q9ORGWy91Ww23Mt4+lBQXTJhzrhHvFWlwgaxeh+ft0pc?=
 =?us-ascii?Q?McDhHyN93c2HjA6Tkv5pARirgE7wEYAMp0hEl2DRtWtFWB5k/sMOHz8nR/Wp?=
 =?us-ascii?Q?tmC7u3tn78jQvPCmHFxEQ+QuBdmU7Lw6E1vdAN7NbBcyiAfOdMd8Q0HvkVeC?=
 =?us-ascii?Q?hvYT8XfW05SLLsS3rdmPPgA563xYjupGdvhJhctR/Ip0fuklb66Vwv+38e+E?=
 =?us-ascii?Q?25KaLkSf0ws2mc9nQiGAx5HLFnqv0V+0k9uOv63ChjxMnkf0NeysbbetnDnP?=
 =?us-ascii?Q?BWhxGwsi+s98BM7NL4wJRqKVM+wt5YX6JHfy+OKYuOteOgBvdMpzN1+iRn+Z?=
 =?us-ascii?Q?3RMnt3UkYr7kKW8l6y18P8BjrCiERxqPiTkNa2ArzYdcSQc1pSKCU9N14vEV?=
 =?us-ascii?Q?r3tMFwa0VPGOgZ1vBJyiv1iymdNtTxEx5c3I+Mr0/pi6hcVDxcWWuMmim4MH?=
 =?us-ascii?Q?1WFEJzOrWf9sI92UNm5eid9xz20yEQrRm3HG8t8L9VJYixG1cPLc1XV/m6jK?=
 =?us-ascii?Q?hJ58BWxEvVcfMpZN6j52lbNyCE3aDtVvxtsiluDdbB6ZY+HkI4RKcNFLzIzU?=
 =?us-ascii?Q?yUlRC5IqxQWEo3GqwRUnskLOJP87kvdKyqoVLx2aZ+5s7SWk3Ps/uMsMn7EH?=
 =?us-ascii?Q?Frc7xXiNAj4glfLG3ukjiNTtUD8G1DFU7+mTh2Mqg14ZSZsGwjDWrWiWpHjX?=
 =?us-ascii?Q?tFm+igkugmg4H4d6M2LIe6JljCoi7OVc+pTH6RIBGYwDbil1Pvm/YR1/05uN?=
 =?us-ascii?Q?o22L4To6eaBXcFIM0wZY80SBxy/vxVrgJdyef/+Ka9JEyJ4uUs7elvnlbTjn?=
 =?us-ascii?Q?dKBt9ILM5GhyfMA+C1TCivY9pfOBvxfUsIQ8k7WD531whVdHSFKdmTLcKj0h?=
 =?us-ascii?Q?0tzBnBTjR0XonwFtcIoRww7G+2/38SsWG5oW1Rm0YA+9YwXudozYuzSVlTQa?=
 =?us-ascii?Q?rFVQP9RCc5Ym6rC9UR8ij2dZBMglkpNkxGF9caHqijIe8tyv9LKapWUoNIHM?=
 =?us-ascii?Q?di2nZa+1UWNcLg0U1Qn5IKjzGKOheQTyhUqrVbiLaRTXd1pgjSyVB7Sn+AxK?=
 =?us-ascii?Q?hv0rDrew27ckisLjBr6nlazY2nSe/ki/rC9RxYF/dL2cgiaraiUscMoWLPMT?=
 =?us-ascii?Q?TbwW7UbxalAOEWZzxYOXc9IV7N7F3RU+FvOLT5vUUgSNKZn3hKUIsZF5BjhJ?=
 =?us-ascii?Q?EKJUcyJcA4MntPSq16gJWxvNV7q8hMdS+4NtZdc0yIKX1RpvNf/lqA2vUfUm?=
 =?us-ascii?Q?eTd9cQNvHiBgZsk7uELCIqbhlZAcPBuuPfWTLbXyST79WVEHeaRU4kcsLQ2v?=
 =?us-ascii?Q?ZTfRmXeIBkh2tKlx34Hv25k8nr7cTeLK7nE4TodNdB5bMqZSnHbTDIuz/n6+?=
 =?us-ascii?Q?Dl1czb68CQEe6Fy1QWueiVz0X7njR2l71+iFfQ5F3UwK/RATXrwFCDKKDskt?=
 =?us-ascii?Q?1wcFAY2TNRhHABwhZ7+8/gS7bHcAzAJXnkJPKWGxVYaSBVOuEt/mChjCSJua?=
 =?us-ascii?Q?E60OwLkIx5Kr0ADjfMX/XRZowfgZZbm3cCISZW4zeKyCER3E+go7ozk5tylK?=
 =?us-ascii?Q?L8Xcrv+FP31ZrHG9g7fc9OpGnd7i+XTC9k7sVOLnriJ17m4FDLL574PurqVv?=
 =?us-ascii?Q?UDPdB1A2JdjnKDVCP9iljkhV3q1kYNKg+HS6bFkbqj/YZHChViHmuE722QWH?=
X-MS-Exchange-AntiSpam-MessageData-1: PSkeRlPd/N5ZXYqVyEycaRLxts8lxZumf4I=
X-Exchange-RoutingPolicyChecked:
	L9nAxvs36DHsCczm1QHh1QAzNmz+YnOstr8WrvtVtT1TUMQAsQVRkq67hz7Xwhj9gcfFwOEn1IGZacKvn6IXeyauY6AIWTTD/9bMG78F7xDpxMpk7kQEviBuaJxcqZ3/g3Tt1kw/PJkEVPZ5WfzOURb6g6MLex6ERBgGmR/J28Ajlnys/7r2HPn34KazQI/mZKubpZQirMFrXwmuRo7mMqE3qDSFvRsU+pSbadAV+99unsIiD9QsGmxsqoUev3zKoTGrchK+ob1C9wyoKcXaTCjo0epgkkkRmTy+GXuV+A+DANnC4h+GK6WoF1EFdX77aRzbz7cJORgu0186Gnle3g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	KaSGn1PnD7JS6CYCfczMMv/qTbm4UfSV8Eggs5m6c5Tk2FtM0QMsifNQ5arinpz1uxice6iu1115+HvNZRTBOLzBHNZ+xxQsxEVCHjZSVFVSFOGJbWeo6kdSPkH9rqW3ZdXKd6HVUs+QBZDehV+/6LxCPdRMHfpaiwBJkxmdgIq5fyjUkZN7PRwxpbJw7jLL70HZ0Jxq8AgDU6N6A/LQMfVcQMlVsGviTG/NWRok+rvKwAw6p4wfCkQrfsDRIj+7p/inIQ9OmF8PNFu/pYtXY1RSmyI7gyBFa4ydu+Hayc2rEUcUlLSYbrDJJNQ6nJjHrz0z548W+4CVFgwpqZKUJq9qxNg7eRM3qGLJriMMnNfBUf6FNW8bEH87zMkgDX3dO8hIyEkeEHzuqw77JVen5KkIr+U5qhTcpCkUyWZQgLmRu05gsITGrUPxHybQG/3o25os8sNWUOdPQmjblZSlQ1cOW6GX1iwVKmzQzE/BfOl+LYBUhTirk7XM1k/EopKAUnRRbjC0FBv+73PuYj6VpI9Runt4W1NtH+LqG9uP/Wabcp3+Q2FvBCy4syGVwG17Ff7GkbyI2QF4sNJ4UcB/nSv6y5ihCQLDJKs4CNKmJoc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2cf1db02-db3e-4766-c698-08df5cd7225a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:37.5345
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hr14oVDsVtMSDkkeQnCTCd7eFVITVV7H9VU9oHJwXl1BgkNgrKEM5r3+J+h82llrOO2GB4cxIScEWsBEsUrZLwvgs4lAVDrnZP+nSwaZD8s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Authority-Analysis: v=2.4 cv=cZtHPXDM c=1 sm=1 tr=0 ts=6b24de52 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=ZkCtDhRMQVkJZ4HWGTIA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX2y9D2QndnWlY
 bXv5XhisdT8ajpM9vOPTlQLi1SRj0NQF0cjaJotL8cW6FjejZPOdqokiCSFrm2pSHkPokIRgs4R
 IO9mNct7JlCGrFe9ite0U7+WA9lSUrGFPWLoPYsicQfzloI7tshk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXwoPjEiq5+O6p
 7a/PLjOasPqWME1AOn81/lrOoAoswnIkZNRh3JaECvuAQ+eV3ft45vL4E5q6OduzoEDcLeACME3
 F+5WG9yoNMLcz4ydVr+kENNrDIvQv25m08snkTpyjmPQQYxqmA2pQxszeOMt6UBnKJ5rXR5CGiL
 8z7ik+1xUM94LpS49ZoYeaqOROgup74ZDdLdpckmCdPdZHZfUFOvGOkaNU70oAvc+Y3adHmYCrQ
 X8g6rpZ/EhY8irQ/2Vzk0TwMYxv32A8ErW34O6nRDFs1E85C2dxH12SEp73EJKKWMn2rLgrHVay
 8eNuYoI4voc2ZjffcXkc1KnscsKiTvwDmvXkpjgDT/LZY6zBfWaylc9ze9CK3JFiO2+ldcext9T
 hC+UU9xIc6eLBEeSLHf9gP2MJhyFNCea6vVcmLJpiIDSnm6YUcZlIPNfq834W73/42KOh73bEb1
 w4NzxJF+OODYJ4MqfQw==
X-Proofpoint-GUID: Q8u0lkEUNClVsswR2e0gXgGFDAwXogY7
X-Proofpoint-ORIG-GUID: Q8u0lkEUNClVsswR2e0gXgGFDAwXogY7

OCFS2 packs name/value pairs backwards from the end of xattr storage.
ocfs2_xa_block_add_namevalue() subtracts the aligned size of a new
pair from the lowest existing offset. If that offset is misaligned,
each new pair inherits the misalignment.

Check the alignment of xe_name_offset relative to the end of xattr
storage in ocfs2_validate_xattr_entries_flat().

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 868a7646e6df..d19fa3f5e1a9 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -79,6 +79,7 @@ struct ocfs2_xattr_set_ctxt {
 #define OCFS2_XATTR_ROOT_SIZE	(sizeof(struct ocfs2_xattr_def_value_root))
 #define OCFS2_XATTR_INLINE_SIZE	80
 #define OCFS2_XATTR_HEADER_GAP	4
+#define OCFS2_XATTR_ALIGN	(OCFS2_XATTR_ROUND + 1)
 #define OCFS2_XATTR_FREE_IN_IBODY	(OCFS2_MIN_XATTR_INLINE_SIZE \
 					 - sizeof(struct ocfs2_xattr_header) \
 					 - OCFS2_XATTR_HEADER_GAP)
@@ -1229,6 +1230,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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

