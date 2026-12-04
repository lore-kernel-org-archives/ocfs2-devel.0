Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398038;
	b=O0hXsMYLGgvdPrRJVz+bHAk77e6reGR6mIq0qPIRnP3jkhfUWBX6D2jAIsDolELhbOAI
	 5JurpNWOJYxWDE1/qtOPDzEF3NPEqjgNqZgPmwobstK05AEVtQkl1kc5iQ4Wpe21JOm2/
	 Kp3Ixez+r/J7mjQysVeqsZn5d5K238kCOU0dAbPvvjUuZiFdarkKGl+WExZch1DfOIszr
	 doEVa6Bwi7uO/ZXalsb3l1/Ilzht2rVjq7djDMkOxr+aG84Mm4EIaynusqjqPJHvFMd5h
	 qioKOjstArVnddBCQPd4YnIdfMv4RWmqKWxM6oaZh1w8K3LbekghQX32iC91zLTcRxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398038;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID;
	bh=YpdvvlRs6fotFqKJlWYTif9tp+fJn71ywjXl7Munk00=;
	b=RZ09auC5HANZkBlganWe/6ixPbMUgf6i6MXnNBqjaVvoaB1yN0PBqIo6C/SLuJ5SY1QW
	 OwWQ2Tz+X3fvuTDmnO0Gb8RSDY9ZeesYzScEXoNRs509zWn2f98qJnWilIYDA4orX0f6l
	 e//9+x67qyM1ssT98vqyhcAozy4gtYEjjg41KQAkrINEBtOBYjo/m/fY39cpSuOirFcKp
	 0/M74xbgr1eZJKIG0hxPJdXu6VAAMs7NMNWw7tfn3EAaDF79PvGe3Ke/BzOLocBzHGWa+
	 HLGXOSUdArd5YqRbQ9KWL4l10YXKAPg1Dhjql7FU4b86VSEs9JoIT9AsMPzOItDOFRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=flg0YUvt;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=WREJvIIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852FF606A32C;
	Fri,  4 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852FF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=flg0YUvt;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=WREJvIIm
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4C0u821092471;
	Fri, 4 Dec 2026 15:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=YpdvvlRs6fotFqKJlWYTif9tp+fJn71ywjXl7Munk00=; b=
	flg0YUvtAozi63i1lPMe1kH7CMGcl215dGdPMohY2EFA/jO190+J2e5hcDZml1CO
	BvmaL819T/LPUcHFk8kPVFpBJBTopePfy+i3Pd0UJizeR610cJBYsZb5iYfxWH44
	0ltojHWiBxV6lwDPxYgdaMYb3W/WdNZhmd4qKrm1/JOsD9BxUooVxuS4GIErkDRN
	IlyrbCLqrU6VwlQQTT40zupB2ARoJ1kPA1EAyz2+990a6YO+7NP2MWSBThRVVnQR
	d7dWJpxVntjLjrR/l/RUp/wK5hLGLztPnjMjtIM+B7UwAOrOLXYXGeHcCcoVa/XW
	HDu1xWFth5c67JC4FaQPPA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jbq7r8n51-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 04 Dec 2026 15:27:07 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ET4Yj3812272;
	Fri, 4 Dec 2026 15:27:06 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012003.outbound.protection.outlook.com [52.101.48.3])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jbxt2aw0b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 04 Dec 2026 15:27:06 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hoo+xdarxbQQTj6Da9s6+Mf0b6G1S2Tlt2WNKN2TkGu3qUK78ETn5qanhZOojCOn9fpOawcu6ty3RYiLi2t9vmIDiyKjFDZHLDphqGSTeFrl97TxVjIEW99YfxxSMgtSWhs6xF6hGM+XoD9ItqH8qF2Gleo/4Q82jwoT6BJEw3vSmIvK5nXsoMwAXFnNRyTNYNANsLoC1MkgPksFyjIKQtronFi448FwGFaaFAbdU1ud6xlq5uERGr5tvjRrkjORkfDEplFdyOl1bq+uHVOdCXRg/NvxvPmwK28XVa6w8e3xJXUhPjXuK4fzBxV7h5lui6UJgLEWcEaD/enknBeWKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YpdvvlRs6fotFqKJlWYTif9tp+fJn71ywjXl7Munk00=;
 b=E84iRRqEC0GszkIsJKlmcr6Es22/+iNGcekW8cXHbMUGAIRplLWnPuK/AHaOeSyWu44uGKXSu+TvnyqIbLhpHoo0BtdsYEF30TnFjT/+Ovr6R/DD9tcOp5sYxhTuKx4gJcEMUZfa/IzoLarYE4ZXaPOr3n33uYQtGQtNsd7C7P/L4R4P8MbXbIEcsxDlpO1wmE7EhWRyJxXuq1Rohq3imk4JkzpS5eNRLsKv383AZHOoCzJlYxufMVGGSkrC8v/0fRSQX+MBsSnEdErBnnwuUk5AfNBPupsX9yu62jC7nLLaASxS1sKTDSr+CNmXX39zjPkJbcNhriRP4kqKq6LUcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YpdvvlRs6fotFqKJlWYTif9tp+fJn71ywjXl7Munk00=;
 b=WREJvIImxKcqWS+iFXrzwX/M4JyzQTocuRkPxWp4mcGMSwhn8psDPWrQ1esQaFJ64eytCz5H8n4rxBW3MLwS+BSQfQGkPtNSbU60tasAX+8QsdLLUdAAhP/D4HfA1eh5+zsbpvtlc4XJMyWmWoLv95GEC5zHOQ8Nw+UJVvQRQGw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5148.namprd10.prod.outlook.com (2603:10b6:610:de::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 15:27:04 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 15:27:03 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v2 2/2] ocfs2: reject xattr names at the end of their storage
Date: Fri,  4 Dec 2026 20:56:49 +0530
Message-ID: <20261204152650.349289-2-siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204152650.349289-1-siddh.raman.pant@oracle.com>
References: <sashiko-outbox-249784@kernel.org>
 <20261204152650.349289-1-siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::6) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CH0PR10MB5148:EE_
X-MS-Office365-Filtering-Correlation-Id: e1c1aabc-782a-4488-8718-08df521b0c74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10070799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ZVTMDbBfrMfAkNqbheoYLW51qiHgrqS1joJoAvuU5MSZoOKtCm1ChECAqvy5IYva9uAAvVzZitvQuPUdkplzEDwkaSZFXhWET865sL+dBD0ROefzGjV1xgoIJtWbKBIXfvx7UZZ/XaWs//wyV76gs8o1VWQIN523nCXlH6w6s6UN6yYyr8XmtolY8mSPPFCzXb95RIk5HNc56Sbfib03YzZ31SlyEePfWQ/aotzSz3NlzFHbEJ5C1vCdxp6cWDivvkDoos1EFlruOeVnTwlksRpYkN1te808tAgziMfyLLkLV3PkU6vXIOlgjDNG4E3GELbmS92CxtmNJ6SozMVvsX5CJpHIZLLWaOrJnUDchuMERRr3od6A/itgH1G00c2Z7BkMPXCqJyy8Nw2Q3wVVVR/1kg5avP12fc5RPalz2vt7HkoRtSKOW5ZpKYtvWrePcdu3KcW46DK4RlOB1kneo1WHEwHuRbqBBTr5MlUVO92Th5oDNqugZ00c9fpc/CVvKuwDZchkmbjQp0FkYz0fZ1Fh3bAUUjxs04+5sNfUu57m2Mc/mJkoNysb7f5xQv4RlLwSECRrkeZ3ufUMyQ7ltQndt4OGYo5lqdiiUX9BHk4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10070799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uai+sxq5KbYxQPxS5flbuv4g9wNK0qh5mPSiUzfixuyYERLMstWA8hXFlSaU?=
 =?us-ascii?Q?oguvXX7VbANA6/Lm2OK4py569Vl45gSXUSL/fU/8rIhEjMiB9Fl4DYmj59YW?=
 =?us-ascii?Q?tAs9kJkwsm72k06xcepewpKs8PJQDqCYjj2c/k0T/Je9jRI9RyWPEn2fDjXy?=
 =?us-ascii?Q?E0CcGFgu/mU0qK91HYQE/YHCXQf7AqwblgyE4oEfuxoV5g7N5qu6WrCRgewt?=
 =?us-ascii?Q?fdtgheTHfT++AjyMjjrxj2U+RM46XfW/umu0iwuAHY31fjTCB6C2Oo4PQALK?=
 =?us-ascii?Q?CwupngZB3C91UFhk+CJ+1eLFtk752LG3Nl5CjpNMsjCKfP9VDeCbFry2DTrQ?=
 =?us-ascii?Q?bpdsnYneFTC9qSiRVnUiePcHwMl84EqDnJ4u2QGBBqhC5VhChGCyfn61wdga?=
 =?us-ascii?Q?bq//CFO5PoCbfC6TqKabonMjPqIlonJGq7TlOZTu/wRQDS/QfVNeCVLdVXrb?=
 =?us-ascii?Q?QQ+koMFk80ZLbCLLWNtPBn2HO3Qn72TK+KjSsEgEtsLh7DOaim7O5HM7F3wv?=
 =?us-ascii?Q?EhoJvVMVUxtGNrQJptJF/mJQgSF5qiDn6Kxbm3Kqxgef6R5J/agTXXxoKf4c?=
 =?us-ascii?Q?XvrhFYbDNaD142cQuTPeDBaBKBhJOglGAVusLpAm/5R2gEMCG8gPzNpgsbcM?=
 =?us-ascii?Q?k+cFVeUWy2xhQS6ZKNba//BgUXcZy/EDPSwzyHBL75K8UVlPv3o8tkvOaVak?=
 =?us-ascii?Q?odHjMhp9RVyHYP+k5WsePFYi1olEngQH7bx++4Dd5CIlZ/zFDF6oRPx86Cxy?=
 =?us-ascii?Q?wOuOEcjL0AHpVI+w7PF94uzyVnKNoEeNHBm+9mSn8jlB+EdtylQZqyF118lG?=
 =?us-ascii?Q?76CwsABolaYbphmrOjGO/P09YqA/Q44Vdft3mR8ZNQlUXuLhFKZXKECRY/aP?=
 =?us-ascii?Q?Zld2O7/2zHEdrVP4zuWfN1gub93SxQNyKHU6JF31qlh2ges1phqkye8mKV5b?=
 =?us-ascii?Q?+4ol5Jzi2qauBaZ7UN5ZWZKOijPZSq6vmN5/R7sPbP6e6WY818C3QWT7mELT?=
 =?us-ascii?Q?CR5P6w8bv5H/cBQ+kyWdh8257hUMfB1+jrj0jlH7LG457S+h0sffbfc5OPEH?=
 =?us-ascii?Q?s4alwOQ0SL0SoCVbFacs7qOao+9qD+c4CgdklSo/a2IZlFtD9CAon90LC1ZF?=
 =?us-ascii?Q?FvVrEddpFZNuBau4gVLYMpxLjt2WZ0lF7pUmcqp3SFsGS/qdkYzQeFDDVIt2?=
 =?us-ascii?Q?iu87RjXRzLwROzYC2g9LabLpL7UswS17E9dvLRScIJ4D0GOsTU3pxKbi8km1?=
 =?us-ascii?Q?lVc6YCGwpl/MhJ9MbKK/ry3vwZ228B0K9zXChqSDdJHsM/I5HCkAvzJ0+9ry?=
 =?us-ascii?Q?YH5kP4NeeOHlI37wE1CdNQxHRoKluTm5JEZ4wHLO0zD2XfL2kDi/EUik/Hpv?=
 =?us-ascii?Q?L/R0ZMnyPY7AYa/c8IDklWk45ttsUhdSX6j9bXz+iUOKpGeYtn9IcTMFLILH?=
 =?us-ascii?Q?KRFc9JBO2u2I3jTb9PXPH9Y4G6q7By9WOsMOGBkq8KDkFz6wLlqmY7ncrLnU?=
 =?us-ascii?Q?kuMxs0ltgkp/Kq8xZMayt+sXMYyZDqscRwfHDhfgvSRaHode0dYsOomY8dXa?=
 =?us-ascii?Q?Dqdd6HK23DjhyfoD/z+XFQWWi0SV3E4g/0E0a6J1SsDd5ERRIiJ6k50e5e93?=
 =?us-ascii?Q?k9HFdV8zq1QBMrEZunEQNqvGAuBxufQYG8kwtF0NYzmHKk1v8C6/VpWFB1SF?=
 =?us-ascii?Q?YSpLQuyZtBLfiirMJjvR6o25s8MDCVfeoC2CevIv9cPjvkaAB/rftgn6uvVT?=
 =?us-ascii?Q?sEiSvz3zC3VAQfd6/uvNeBELXOEOqJR9eaFT+MsM6SmFoYN8gDLxWB2NGFcD?=
X-MS-Exchange-AntiSpam-MessageData-1: 9+AcNBFsi5a3m6DGLnPfrjnXHumXzXwvmpA=
X-Exchange-RoutingPolicyChecked:
	mSb5EaJloE5vhq+4tCk8gBlD5P4/xjWC6mfFiuXpiGL4jVFpk9dgaxNPDUWXBOp92okWXfeqrFtyYQSQwnvQSAsRyJn3lKmARm7O0BmfUBj4B1BuINoi9QrgQt8s/WN5jCsosRkdOzsBr9pIMVXeuJLPYTg4NXXy+LaDUQJU2iVS6+1FFzRpgJR8mGrmBRDW2mapOwzjTaTSMGrtjQM02rgLiCrmJkfyW0YYmmv0SLGd9DAxN83LIxwSPyCmRe34g5iCjLNcU4gyqQahIaq1PnodNIIIhFxz/Int2oOypj3QUgOT+OxKvRCBVDjUqxjkSrCU0IOW3kjNacKqAySYXQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	TLV+6F4OWwoEHb9nXbj610On9+tfcnlZJjaHlbQOXfxFL1Sf6h1paDG12qE5ITINzUCEFycOIyxbpxQZ/zelKO67NGDDXGhW/40DGk6yQZTRDMLnsjQ6rEOgWkNvDUiqILRVWsL4izNpu+LJ+3+IjX+PHgmSpHS/7dA5v/a3tXZSV00/G5EyM9AvrA14sWoECfhHuPntYnnOdjcUVLqrdyMGV7/1IS0vzKH9vwpcp/UN1nDwVZ4w1u90p9qy3yNTbsWoiRu+cp4piJSOlP4du2zYZvTNsBHJNwlnlz96HpNAmv5koH9YP+xA34uF/9eQol1cDEKluuwb7L83Oi3Xq8ascAw5nHwu1DOIccG79GYfgoW+m7cwFLLhgcZXJFOyu7vhnyN2klYHiu3ZW4Z/E6Ebze6osrBkN+fDjAz+qgiiCOM+oEQjaRAVBbfm8lwSAHnFOrEUetDfXoDzQCasGkOjl/aK9HeUS9QDCpB9gTWjfK5zbkCvUu9pKy00XzMtyKn2yP+yUsd52JMHWgS4rjMwfWpnk6mN4FnpP0PNv/JEoUdT6POwGBES3uSn3+f3XuTQ6tgXLL7Q3zFxhRBezXtBfT86WWwjMZtYFG7cILM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1c1aabc-782a-4488-8718-08df521b0c74
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:27:03.7889
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R/uQz3fyJqnut9P1mXxfczmF9nPizxFEUOGikX1K3zzZjiEe26FfgxEoIYPFbIAP96IIskpKfaa+yhVRwfkYoQUVo7mX+RB1fQ1LN1B3N30=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5148
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 mlxscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2612040061
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MSBTYWx0ZWRfX90/li7UsEgC1
 lhpCFoV8BGYbHbPUbDlvx/+GTXJl1DswokQwrZlpXlGlpv3c5gWRfUiv6JHKg4dC15KLgA4bAIm
 sU++0lzjBYXmVp5QaS7sQGoq6VWO/Iye7kBxozqh0x9+flBXH9mjxHYL81AiseKNNjThaS/ZKDX
 vmMkce2K/rOi8xHQWVk8nQU8WxPN1Sd0XihBScsne6T+GawpcOl+Xe0+imShlivv8645pNyDjK4
 ZhZW+8KOqAJyBUr54ma4GfmAujIm1xekaPKh+4/CmBROi1/B3lQ3TfNyoxQxdUTq1m6ykUYiYnL
 2syJjUMh2fd79205gp/2M42F0DRTgCpNEomFxeEXFutKxr05A9GE/Bd5pbmd85iopCNF/DMqtW4
 nDZmAMxFE0L+m3QBzw/u0U7N35L66JlwHXko+c+wry7a5HDMEuDttiDvILtjP6YPLQY4fA2ooOM
 KtRLR/DUxe3mdoMIjxG0yANoyQ/oNGmtncEv049c=
X-Proofpoint-ORIG-GUID: PCrp3Ks6vFFPyMzl3OmEYjWwt6RCBH4M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MSBTYWx0ZWRfXyvoEr0V31td7
 IdyDvQSMyjfrFw9A0zKzXGk145fBqqLM020qTOQJudpjfC7IueeGorbvyPGvkiEhB8C2SCY84Wc
 qcXAECsmYW3nfksc00C8uH8ExEvVGNyW/1VMKHiKGybv6WdPDLDx
X-Authority-Analysis: v=2.4 cv=VKFIDNPX c=1 sm=1 tr=0 ts=6b12dbcb b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=uq0dZIIFayjjLMvNjfAA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-GUID: PCrp3Ks6vFFPyMzl3OmEYjWwt6RCBH4M

ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
region_size when both the name and local value are empty.

When another xattr no longer fits in the block, the empty entry is
copied into a bucket by ocfs2_cp_xattr_block_to_bucket() and the
offset of entry is changed to OCFS2_XATTR_BUCKET_SIZE. On the next
read, ocfs2_validate_xattr_bucket() rejects the entry and makes the
filesystem read-only.

Require name_offset to be less than nv_limit before accepting the
entry. Empty names and values at valid offsets remain allowed.

A Sashiko review of another patch exposed this missing bounds check.

Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
Fixes: 8914a3330b72 ("ocfs2: validate inline xattrs during inode block validation")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 1b013ca43efb..277a63542ad6 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1123,7 +1123,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 		if (ret)
 			return ret;
 
-		if (name_offset > nv_limit ||
+		if (name_offset >= nv_limit ||
 		    xe->xe_name_len > nv_limit - name_offset)
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
@@ -4802,15 +4802,7 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
 		if (xe->xe_name_len != xi->xi_name_len)
 			continue;
 
-		/**
-		 * An empty local name/value pair takes no space, so
-		 * ocfs2_validate_xattr_entries_flat() allows offsets
-		 * just past the old storage. ocfs2_cp_xattr_block_to_bucket()
-		 * moves the data to the end of the bucket and adjusts each
-		 * offset. The empty pair then points just past the bucket.
-		 * Its name already matches, so don't look up a nonexistent
-		 * buffer.
-		 */
+		/* Empty names already match; no buffer access is needed. */
 		if (xi->xi_name_len) {
 			const char *name;
 
-- 
2.53.0

