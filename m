Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582805;
	b=xQAjMduB9v9DWiOvK0qEnGYWzXbXJuPyVyrSHohw6gRKzRCbGW2qaRuardYqSOKgorOH
	 ycjja+lL1R86aRaPtlvdiXsENTbojX4QTXS2qV3911ZLbOF8LSYcLVp6Vm1i3vLF2cAEk
	 n9gLZK+NATmRp/KC7AknkuRD4VsRdyywz0Pu5A20aPEzZUHYzJZpmo2Ua0ddCCDflV9sM
	 ASyvvrYAHA7PJzSItrDQ/jRLvafkmbueSxRXPQnjSi/RyH0t0xYE0Ls+amJjJ/1rkdnDB
	 Kc6v/Naa7MnWe3KS3e7cHrLUr7j/os65SXT+2ceZmHxYUQe/er/fz15ZlM672XkstYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582805;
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
	bh=uctanOeLovNYcoO247DHKxxmDXOPaRis4fr1RN1RRqA=;
	b=B/MtdUMWWlvYEZbp7xAPnOvb5hPX6RJm8zQYAC47ZqMiI0QvlrqTRQqWtLc7Q80TOTpl
	 To9n5Cd0STu7YIinoYs69ebk9L/Xs/wA8wP0LUNamAvV6+k9qZoHca68xMTNDecyvhQ7F
	 STghJpFKXCN8GiHo/YTnYdcY1FhDLdPsfQJ7PxTrQGnZPn0W6elS+7UMk2cOY6D2iNmjA
	 vP8N0wN1vFLCA7P8ZKZnY25zaBermz5VTpU/u3rcGqYp2HCP0gMFreFUnNRKLDN/THn5G
	 /c8aq5m+TwYTaOvY7xyzCk3iwSnvup375f/73ImTr5wRPFJ5SjDVVhd3oYjvMfVQmKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="E/sy+Ag/";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=G4R0n7HD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD957606A32F
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD957606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=E/sy+Ag/;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=G4R0n7HD
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7MBNh1072726;
	Fri, 18 Dec 2026 08:33:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=uctanOeLovNYcoO247DHKxxmDXOPaRis4fr1RN1RRqA=; b=
	E/sy+Ag/lIvvVXA7Cu5YZFbWGGIimx0fgDTpWY1QwHUcDV7ks/Ikc0wUpi07jq43
	KSGDRUJeJRyrFhKGXZ8ci8eRfJ8cUkn4kk3Qg5O9v/a0et+mI7IzeshS0EPO251g
	ofOY3rtwB4ZRufvCCzn6Lt4sanFH8BX1SIQvnowdrMPssbl5GX08zVgsmiahSZqZ
	o69pD9fzlVXznGYkcU7+aq+/25z9QeX4RhIYmHByTl1JC7StVp7224MlNaTCj1iv
	YGstePBwFUanqOfhEp7HaD5PSlIWJyrTooe69E9fwj4ldiYLiXaJ8rf0We4MAduD
	oQ5XYgIFOK+Ln2GQVAYvjg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyen9n4x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:15 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7gX0S3660293;
	Fri, 18 Dec 2026 08:33:15 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011004.outbound.protection.outlook.com [40.107.208.4])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0p8h81d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:15 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tJUKwnmhMyePctkSKGeppDEGZTIZAJTEcTTxGOObjcEAv1Y6viw8OHs0OBm75jciMV+IG7051FdU6onoGSspLwOIsihJCEQ5KnAOO4P+kBWqEMSh5FE4UNuzI5Hl0lVb9KnMZHMo0/Csg1DXnpUzGvlPrT12hiWAzTEQlLzsnp77Z560TKjlNGi2aGUGyp4jKGx4tXX0RD5p9T1+FWeTVm9XFUusTdyoBmItSCeP2d1aBaHA4kTKYWF3eKiFrYeIS2el1/huwgbYdXuOW1MZ7glIT2LXQ+VOvLjKWYvdux5nxkbtduC52H5Vtzl8vnPnOF7ChHFCmo4Wo1vj7jbZuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uctanOeLovNYcoO247DHKxxmDXOPaRis4fr1RN1RRqA=;
 b=qVR5+sDOCOSyHlxlcTPwP5JMs3OjwPH8VFh1Ij++KaoiXnnDWAI2wQch84rIkZRgyxLkm6MT/IZne5TeDrtxh+nTc1L16K/EWnoENH5EDneNYX/ILrSZj+YDX6D3QZOoBjp7AigLuXPIjQuZFfiQH5sqP7r6dLxsGXzA2lyEC2EaDNMAdxsWlJjaH05EBCY7i41cJqEgl1v6Kma6gjCtCFmJ+xWI+IsboywE/fpHFXpvrFupagnWxiqjK6oR3/d2Thjo1QuE9P4PZzSQMDBujxytwBOwn4SoGl3c6R7b0KsiNXL0estryFoxZ/cBeD5r3HTZ44gi3MJagunmWnmIDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uctanOeLovNYcoO247DHKxxmDXOPaRis4fr1RN1RRqA=;
 b=G4R0n7HDsHH9sYoMgJ/FwX0qwbwcEAU2/8I2DEFXUhoUv2IXUyfalb4pCC9LwQO9lkjPKr3bdLax7pHtbKCctihL9Puq72V3oKFdBYt8P9CufWVBLFdyxGj3sTGnW/s87mhJU2tDCXoV9aDYOmfVh5l94jWlT2FEfNG0r/+b91Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:13 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:13 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 05/12] ocfs2: check the space used by xattr values and value roots
Date: Fri, 18 Dec 2026 14:02:33 +0530
Message-ID: <4c301ac3fff1726a6a5d7dfe45ada3e40f269293.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0185.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e8::12) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c1db77eb-fe04-4fb9-7f6a-08df5ce18dc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	WUJ3JzsLceKPch99ur417GS0FQNUU7GvMG6umetN8MGe0CVWOetsLZLxMPQ8n0XPrQcjX098qLR1bxvhYmF803FaEQzL3V3yGRROEu3qkoTVzIGqYr3bJuQV3YsOqwwc2oAfP2CIbq/YU4swVHSKxHKSqR8EqZ3BtvG+Zcp8FqRZMXBbure68uvuBfuS7m4nBi3A6L18EjlU33bSEsMIgHZ6jnnW6V0qkhBeAULyFJU4RLuccfJ10KtDkV0IYGkFTNV3+NbM/a8cadnCiv/sZMFMT4JDuS6Ilps3bueRi1g1Tp7pioU8byc8iM5hb6ii75CgbGaTvwqeTLzc1elfsXBabkrwvuapnUj/dcVy2vV/0b9r6SV3J+EN+kobxFbdit5zcCu7yes1vpRVpDCUhCAamegbuSdgO/BnLZoxuspr93lc4GfF5iCAMc5lrHWHU/NG/LbklJ/F3I7S8wLZHYyHJAT5tI4VyX+3hanpijX6li6cdX4IFSSZiArZsDxHWiMHVE9o/v7vjKJyli4ZfvBes+DbfQMOImm7jz1aHQ0y6DsJk06AL/sOHbc/ZTsnUa0Aa4gmtrDzyZplblUfkMgb5ebAXTiSjSgAxkNhUlr7cSSjQupTrncn60aKONxP9iC/ZoQUXhr/aLiLjHoy3cf/N9X9kzsMVH7WR+3rh+Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?T4l8sEmawUOAKQk+DwllLI6Au8Pvjqvu9vPNusikdkEhQY6uBLu+AaaD/52E?=
 =?us-ascii?Q?63hntH+Z2G4m7Vi9Fxi8oIMuRubvKpSZ22M+MqMht87qsm9na10XsYk7NYIH?=
 =?us-ascii?Q?Wf/zsC9mMu91dXtBAbh3FdIP8Sg9t67DAopLRBwHuXqcElHQ1vpjqBAYIIM3?=
 =?us-ascii?Q?JpbbST6Km1JZfn1HO0cpW+oOYyX6KyJKC5CCYMoboUWiQeYKE+nc7HUTuy4k?=
 =?us-ascii?Q?X/qip8SfbLa1GZbJtV9so3ao1d6HmT7z/VMdW+RBof1SNQswo97WARgeqky5?=
 =?us-ascii?Q?KoA8+aveMmylHdamixLFIs0f4xq0xlczOr4s98W2y7OV2dd8AU5wKZCC7cFQ?=
 =?us-ascii?Q?kWPQLckVThrll3oNW9YbSRrfD66mD4Z+HreFFeqT8XucVvqhtG3GjWsUHTdJ?=
 =?us-ascii?Q?E2Cp1Docc77JZxHE8KkpXM3oKVaFCdWHbieicFIWU0zsOsyGlFFslSWwZG8V?=
 =?us-ascii?Q?QxWYcWYSFK2PrlDGrN8YSvCGrQaU6wmD2I1qC63mv38BEWS04yneG7CiFp8M?=
 =?us-ascii?Q?sz31g/cZjrR45vlzkjOu5zxL3rWDXQ8jwo+HPvfCWA/aldfjNvG7971AlNIe?=
 =?us-ascii?Q?4W0fPHz2X/u7A35kDlc7PBES2MF7iMFyeQsKaNlzuvs+FkFsYCrEwYjH+jaZ?=
 =?us-ascii?Q?zGBBQaCtni8upJ89U6W9MYAdPBqQasOLFEmgMUTeead3zCpnob7zZzVPKumD?=
 =?us-ascii?Q?AS4hRCrBTLQka8RVZpVdPSGXXVvlCSRdvkZNVT7G9G6BkIoYAfglyk9CMJjc?=
 =?us-ascii?Q?kZ/LuavZGMefPryAFJLzC+WIpnMuHkec+2IrEY6gEkZb6+i+VhcWTU6allmS?=
 =?us-ascii?Q?zgNRA//idi3pniwTN0DbXdfUlQFNoauVdEPYwZUh6cGGVIt0HElpdL9nJVws?=
 =?us-ascii?Q?ZnhGNCBrhaV7T83f/hikEE+BLIoTfmtR3jetyEIzyldlEbpsGKst/n/sH4c2?=
 =?us-ascii?Q?QqHslOnJJGIBvTT2L51E9LCVMYxUtkYyQDNvTAfW6vAyuQCyvxVWtL17ub1S?=
 =?us-ascii?Q?gfQ++j8D91Z5YCNe3aVobzaUJcIjCB6ApPvPEWayIVMkubvRVzIvRmEK5KOp?=
 =?us-ascii?Q?z3YIgloxFQaAHbs2VnzOQzCDSuSTgcGoQsfrI4wBAzFuSRyPWZjm09OxjTXo?=
 =?us-ascii?Q?S2B3HgNWVJDkudU131t/RDamemha+Qe8MBaBYf1SV0WOQ5SFuJxdBUWfRcDf?=
 =?us-ascii?Q?L91nUly46gELrV8z6evYIt+HGAasPnXV1wq5HdAvg0FE+JIBIAsnVNTOw1Fw?=
 =?us-ascii?Q?8gKVAfkWTe7bYAbClf+ALTKxzs/6fRZEfHYCMVW83nt25YCaW7mYutE4geiM?=
 =?us-ascii?Q?cPchsauxfxQsqFdpXsiRsAw/aMJUe7aAWRp4WbHxtZTItbrN5CXw6OtZGsGr?=
 =?us-ascii?Q?zmki8dUCUp9C6fhN+Xhogg8VigSSWjKBvny9z10Q14uSDnYNTsEiWXxzeqbc?=
 =?us-ascii?Q?7IYb6V2GG70JjOqe5d/YWjCrsp6ceQ4V/CXDh2jjEEvI2EiL8ARCnWZ0Dery?=
 =?us-ascii?Q?twiN/i1DzOgyP3zUu8yFCbogwxMfj2b6BolIXVc62KUw7T9pzDuFQc8oCzPq?=
 =?us-ascii?Q?myu6TIeJ/7K3QVV76AMmqOxGSnlVJmD2Yav+6I0vDXm08tXitH1AlLAGC7dz?=
 =?us-ascii?Q?8gE2W0hbZnL2VDmn5IUlXu6ZVT1dy5X2iGYMkrxvLPDjTdrscXzQVZmLOKIa?=
 =?us-ascii?Q?yylqxpDerwR6MpaFh1UK/Z0IHXU4Gv/yGYNtPXD591yL0+snYNm7d7kgt4ys?=
 =?us-ascii?Q?zN4d5frIbPUZu2Tyrn1vEcxF8dC608ACeQQccTxFKla7xBbu9ZqiMSoMDpYY?=
X-MS-Exchange-AntiSpam-MessageData-1: xtMrTZb0ONlTm+ZOp4AjktYWJiih4usDw6U=
X-Exchange-RoutingPolicyChecked:
	I0iV2ELiPd6Afg61vT+BSf4HD6nTNGbcK3KyweCJgQU67o71g322f87v3KYa5VC4GQOYwFEmT6VUETA/DWhah70u+/Q5GrEuUFvxeo02RtufgKYpZCCi+l5cHG4D8P3duRHQIDKbNle7cf/vZ/BhdRGYYBQAyjLX2cMyc76EptV4SBYIttISrv9HZLovCfBTsmL6akpBc4QkpkMW6oFHT+oLIqpZJoY4pYz659QZ9zE6DwNTkl0Cc8bEW/l/oLul+3HuKwktzYTDcndc/YmDkEk1NTq/gNPDcmRVgz/M6rAgelQNOGWg81zO8pzIGBNP4QlBzVonXy7EDPgjZTMv+g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Thw+HY4IMKmNkPf4lnbPL3V4A+E6+WKQINcB8xMw7Js2Wd5N0OFLopSjVMUskFmBR4wkodG/elu6+Afza3KDwSEfL/X2PG9i5dF/fxTH4x7OGpBYzqPnthL4ptY7jiEYY1ks+L5Gf7Whz0uKsqvtCsyEOIJzgT3UgdfKge8ssU6uVRY0FNGgRAqic15mSi4fSeVY5JebC2njRaYsn06weNGXhW/tHjCqAI4P6OgfQ/gRD/RSl6vN8lVKFzqKmPWEPl0dqnWlOzKglgAouy0d5R6zcRgIk/8fJRBeAbctwcBXrOYgSeIKINS7aEgRMbv/FTkOs9KSATlNOVV2jKOtNTTWMHMCIYKF+ab7obphJKgVmbTkgiLBX1uJ/S9/AU08YLwhDrcLhqiryGWbKFQi1eqvxfKOaZN2yNzSIOoens2A7YL7IB3qY+vnQmmFvcqb7VjGXlUOCM9fNKerrNwxSbDOLIwAnnooX+oNOw6gq+HAIs5TOcWliXrqJ1Ecp+G02z5O7Slj7Nh8jLI6zQQP90dKw47+4cRjofKEuxJGW6CclGEHDhnbP3dUQ2dQbHU1FjWJySU94TMqLOMzDaQXrPwZXa++aDTwRHZxRgfdtsw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1db77eb-fe04-4fb9-7f6a-08df5ce18dc9
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:12.9783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gMo7N6+QDslulmzbAv5jguTlx2TQQjExLfQMXRzICFsX0xi7/JUX+NhuLBjJeR6eczIVchRmVdUFWTpqRMp+Q+ndA/FgLM4s9OSjYr5E0ew=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxlogscore=999 suspectscore=0 mlxscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: BcZBcpj_DTsRVUT06AQWNZ9vXSRSdF3F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX4Zz/CsEIoa6V
 x1QuiI7tE8ft5SzuaOsihV9HMQcl700tgdeBVs4iVWTZ24TKaXhY6yKdo+/N569sjfx4+NE66nl
 gk7HAXw17qnNyx5IAamgiub55drygOxn9fPC9Ani/BadYvIulgaAUVnFas0lwMtWKIZYweiq9nj
 hqViMhWK1JvvUHTt0LFXF9aM5bvrXPZcnvLuAkR8d4obWKReW92AF4XyA1lzpy8Ycxo1bBMhe9K
 6hpONa8cOtOQ3lnERWJej6sre7U/PT6xlBb8cDXuVRpD6kr4sP1sWe1gWIuAxYKWxL2ty4AUNQH
 d4Toq3ASoMMxuY0GYrKCjwLbm0S9MlpJohmVM/41lG1dRqfhiXneRlx3DlB3vg2Ss4oMZXvcUdC
 3bmWHIFi8jty9fI/POT0G0ADZH55sCim2w82/qSJByxuD1YLRcHyDWhRTWm1W090JwyXpotyIUH
 qqXNcoSEc2L9RWWNApvFF4zRxBUQpv0u+06Mt7i8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX3DN4Na+RnzR2
 ZO+ePMHNF56/QjDZ5lYponGSpp+v3h/IuImmUneEPC6O3ukte2N4LTaPPA8Xt0ORRUp37JZcO09
 +M+HczNaxWDgGEVNlGmMOSPd2fr4gaLQcGP2deahqxa3Uf9OSDks
X-Proofpoint-GUID: BcZBcpj_DTsRVUT06AQWNZ9vXSRSdF3F
X-Authority-Analysis: v=2.4 cv=K+K3jCWI c=1 sm=1 tr=0 ts=6b24efcb b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=YkXTqUl3u6tSG2Vs:21 a=xqWC_Br6kY4A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=SRrdq9N9AAAA:8
 a=yPCof4ZbAAAA:8 a=I2gAtuLQwPMyX5EvJcsA:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13529

ocfs2_validate_xattr_entries_flat() and ocfs2_validate_xattr_bucket()
check the length of a local value, but compaction also moves its
alignment padding. For an external value, both checks cover only the
root header. The extent record that follows it can lie past the end
of the block.

Use ocfs2_xattr_value_size() in both checks so the entire local
value or external value root fits.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 38 +++++++++++++++-----------------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 3b895e26cb2d..724c6e2a9d4a 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -228,6 +228,14 @@ static int namevalue_size_xi(struct ocfs2_xattr_info *xi)
 	return namevalue_size(xi->xi_name_len, xi->xi_value_len);
 }
 
+static int ocfs2_xattr_value_size(struct ocfs2_xattr_entry *xe)
+{
+	if (!ocfs2_xattr_is_local(xe))
+		return OCFS2_XATTR_ROOT_SIZE;
+
+	return OCFS2_XATTR_SIZE(le64_to_cpu(xe->xe_value_size));
+}
+
 static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
@@ -1147,8 +1155,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		size_t value_offset, value_size;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1167,18 +1174,12 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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
 	}
 
 	return 0;
@@ -1300,7 +1301,6 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1323,18 +1323,10 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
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
 	}
 
 	return 0;
-- 
2.53.0

