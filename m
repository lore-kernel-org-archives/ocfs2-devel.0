Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630565;
	b=IbOmzYt3w4nW2Wg4qd7/pOwes8hyqManuI68KMLd3kg80FNOu91OY990UwXfSgbyX9aM
	 thwGgPKzwElzeb36NuRG5bUfI7zORKntmYJMrN7rXzWVduqoAb1xKWxRLPcWqPulvaGaH
	 ehYFGH2leo8wJBLtRKwWjQFIPhToxpny2kYwKA/hxEoj7FS2MxSZ872PVy9g/rKB+qzX4
	 tBDhl0/vpXUD4460HLIZD8Ar2O++yruzbkpWmAJvLu25ymDYh2vK0dGcJZH8enFWdSM7Q
	 gmlgBSsoxtQEfUrRg9awOjlFybNoLZ2zY0PgMYHqUHxJpLAP+jivRcFZQMjYOW63amw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630565;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=6RjIijf2+SYjaACwhaEv32uFe/M8/tNdSOof8pSMBes=;
	b=EQUHQDXam4EJmXbdNP8b1ZSZUf1IL6nnO2InpJ0FYlXnk8G0xnZqT7uErrZiuoBtQ3ET
	 mw2Rzed3ARCELVFgB47gfGVcT/t8ZTuUUxnVJe8n6pIrUK5h6aWDLFh1DB+mTvzTvK+ZM
	 VLRwP2yIqA19tkdfi5OSL0vN/RxP8TDcaQ8qsBoXRx19aihrRl0FZW30mlNm/oJ7NjeC9
	 cr4I8oywk6OAaHLemBubllutFeljRfvh/EFQR/50zELGQeWv1Ao9VziZRONhcMG18/3/z
	 oRlU7TjnXBkErKB80oZ4YVN9XaCeJXxUR3uUScnlhyl7GECKH3RdQwi6l7vb77MJg3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ZhetfSLF;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=qZ0W1Unr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A280E606A32D;
	Mon,  7 Dec 2026 08:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A280E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ZhetfSLF;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=qZ0W1Unr
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B701wsR1558613;
	Mon, 7 Dec 2026 08:02:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=6RjIijf2+SYjaACwhaEv32uFe/M8/tNdSOof8pSMBes=; b=
	ZhetfSLFSxyT1O8cOOdNbTJIx4cKwdK1n9ubL7zcnrUn6UXGeBT2klXNRGoBO18d
	ZFnvMyz8L9pXNqtEcwxNPWk1vMXP3yOaYrwCjpWGZxwnUKhD4HgkQbCL+jJvSZLK
	y/DxqAZy+NZRYhwrF3dXA/8SrfjNCWyhZKB1JS+pnC9xFOyAYjLNmTzcPU/joMLL
	GR4hIbnvEYCfhWQSc1Qgju4EePrV9Rx8hBuHXYPXZB53vF7Gw60kdshvQneCfUul
	jqFeICQIJ1DrZjl0TvsWs3cODaOYzXg/SQe4ArSE9sdVq5/CpltRlP8WZ+WuP8X5
	tQN+G2HAa/fGeZu4srg8Wg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0hbw2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:37 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77HhIF291411;
	Mon, 7 Dec 2026 08:02:36 GMT
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012059.outbound.protection.outlook.com [52.101.53.59])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jdr9jbw0s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:36 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mcNk0gIaLsdvYBaQTJ5HjK/hNAUmsTMmUDnLFVAAjuinmTJydIjwjztLmN4tShTW8zNJ7+V/hcuvjxAq1EjIBtkZtblZVS882x+v935lFxucawlLswDeK7BFQaA/41TBLZKfO51IABWOi6J9FW001DaZVgugQoL2249573JDwYNwRi70mrDVT32DqkO2urWqleJbhCKpQ0BTSm0SZjoq+oyFOns7dQeWsOoLUf8CNQRjQonrtn4dbXgSJXlYwGPnpf76iGYxWmhEO66KxKJUDhG2jBwTnp5DEwXjo3pr3nxi6BMKghHCJ+40r3WGwxpcEiZwpX3xsQ4mzlqFUwP4Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6RjIijf2+SYjaACwhaEv32uFe/M8/tNdSOof8pSMBes=;
 b=ILCwvqo/Dj4E1Re/9JTK4BVNxWW8La1AizBbv+ifn4iWNvxaiMmA119C0/BnpUA4n7ms0NVDHxp6sBY8bdeA9zpn0arncBuUSXeJRRNEcaY1wAEpCdBdN98VongqQZv8mgkgaAPn16YsvPA6hviPjHa2Fcm6FI4AI+fkZw50ZTyYveK8UmRrt8iZps1Z4gt6Ivi6dHx05+99CuTS7WM91izFnD5o0ue6b2/Y0Yy+hpL53R0UBcdKetNB6+l3yXUc2nCmLG+RHZcyBMlUrkdYnq9+SxgG5w0dLQvzz/paxZ+n619MzcU4vIVvLf0oMWDJj6B4oxZ0W6OWbemU9LeiTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6RjIijf2+SYjaACwhaEv32uFe/M8/tNdSOof8pSMBes=;
 b=qZ0W1Unrg3jSZL4tfGjXzK9yQZYKY6uOMFRZV8AjpqoG4JU/LAeOZrY/UPisURb9gf7gAXeW76rnv5W4Q/53Gz3D8pNKNdtDJPJDMFk4jL6PpAk8IYrvvgsIDuHzljPQlBEKmg1bJHX8LyH7xp+cvvCUexynqPbNTD0lFNrspD0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:02:33 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:02:33 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 12/12] ocfs2: use the bucket accessor when restoring xattr search
Date: Mon,  7 Dec 2026 13:31:23 +0530
Message-ID: <903d38ca6958457a4600538f1bfd819cc3a07048.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0003.apcprd02.prod.outlook.com
 (2603:1096:4:295::15) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CC6PR10MB411082:EE_
X-MS-Office365-Filtering-Correlation-Id: 41c4f2ae-175c-4d27-ff3f-08df543872b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	/G/cSC0h8jeuSfTsBNQsAKxEPuldFwS9V0lK5jtOVzNuwAbM2j0VetGYW+HHQb48A1Kw0S02+nzwSOaqYiBqdrmWWZKdvjp5bcvSR+wAA11RFLtCZtEJqopQDr1hpiLRd3i/iPq5sls2tX4CzdgMAdXwDMYw39K9Cl3Bp847P543wfYCYobRNxGdM/s6L7y1HZhlzsGHU73a/xK8spMHVitxSX6htoibJfL72ol0yaS0A/HQQYXbtr4RttLeglxPffleVjGS3G1UZchIfTyq6H4B91nxClp0HYWT6tFd2LG4jEW45F4/2IP1NH2OgNXTojPJGxtuqd7oENMuEE9XPt3/P2+PTDeKIQRBw2Rzyhx5NF3gnwua+A9Z4iLj8CetlJj9yyTrIA+4o/iWClqLiaBR8yawW/Ak33mVM8ex8Dvq3u0Brq28GcrU46oNDO6c3mQyTeHIEwm3QdCdPo2S2AyQOzLG02uK2Ex3jhAAOGpp1sWRXbFA2R3qS3diD067/2WY/+j+TWSimM2QQFh1YycF9HFka8/i3U4JBhPmTCwMx51v0rCucsKo/hJCPq+bV2l//8HoFjRhvYG+k5VsB7IW3yK7Y1xudzYL4XIUyTx5MwVxiX2HbvJ/4A7QYwzLOARaqMnFElYU3AXZZCsiCmcCq+abOJ5FZCRyjKMchfA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?s2S+5P/3cFfvhBqWByvD74sDfa3jgp3xozN3niyE9viEQxqfy3PdINMoOZKS?=
 =?us-ascii?Q?1BnfqPOuJDpvpQKxUArwh15EkaUDp2jExkn8jc6GpctXZ0jszwFXDpZXeUEw?=
 =?us-ascii?Q?u65emf76/Z+raEysX6gCOhuQBRNF9bjJmTmkAOdsMofCSI9+Te4djpZ89m2N?=
 =?us-ascii?Q?AcCkPYPuVKL3wtZfnNN/AxylYJuxKO6ngqJ+tYIc7xjHxdiWApqe65skamK4?=
 =?us-ascii?Q?D9ybmJsbvKBGP4LrGjlLTOri/vykLkXHFMhts7OyQA8YcO6c/5hsdIAM0D2g?=
 =?us-ascii?Q?+VYI8WzZJvPQmNrKyWoI7zccU4A1M68c7727qMvfA9Dz+02UeqYzHbW/8Zct?=
 =?us-ascii?Q?ySdv8LPpJ2Zh+3WWkMrpMyXf42d+sNyOviewnnsKg8pwF4HMQ0jE8zsUehcW?=
 =?us-ascii?Q?X/zmcOW1suyEm+asw+7YMPOHwwx21rIrAyuIMmJLAJUaOHb85/zoVaWPt/NC?=
 =?us-ascii?Q?i5TCjpxZTuhr0bW/+IgY7f05hY60Q+/aSl9v/B45O7vaQgYihTBG05/CAAYK?=
 =?us-ascii?Q?prmc60bxM2qhZT6fziv/1kYw/7Dwm/cvoLu1oNp53cUhSnKpZJG1vO8WE/RF?=
 =?us-ascii?Q?sZFbXfE8X+fgnZQGW+Ajr1YnSnuTD5GyWo8ht5494D5ewS657eJ9AxpTPpPO?=
 =?us-ascii?Q?gUXhmAtzKIl1M8dEuQMW0ZEY/AdY4aZC8JQwjceoehZuGt0V7U7AnWp/ltPm?=
 =?us-ascii?Q?/NJWJnr7tg8RcXqDiIVVxzhgHUxPqMTMKmRGicBVebh0C7Eh2/poL/FM7p+z?=
 =?us-ascii?Q?qAVKwiEryyFlfYGEsg8Ftpz/NLUfaZ/ntVQ2KSKwLGkMO1fc/ewPD/LlbHC9?=
 =?us-ascii?Q?zmX1s15ba4xLA9cZ6liCBfGzzNhTRxRVi0/0XfZrJFMuN+iZ/ZFuDXZh7J5b?=
 =?us-ascii?Q?oAl00VIFcIARnVl9awayIzlZPIBULYnxOyBWYjw4QzgswybXdBQqHOQcP0eG?=
 =?us-ascii?Q?2JXO7XHiDZCg8SEKdLmi9+eCIMKADzK8OzoL78Ey+3Cr/eXbubhDNdt19jn7?=
 =?us-ascii?Q?o7zfSdzJcO4SAplDGXlEpWXutdzHPkXlwix0LO8mVhhOI7bnG/r7AK2DLJ9y?=
 =?us-ascii?Q?wYKAyWZ+GSEvm7GSkGgMHj5qkNVokeLauqlYy7vTvB2qWRrVQkALmDgaMlye?=
 =?us-ascii?Q?exCXpGrarTXzDoSNgE4RFTa/QBAHpsnbVfmjU+/MHlHzxsCOXKdP9OH8voFv?=
 =?us-ascii?Q?ScZlbkR2TWcCr6GmU/kkmUyQsmgEdEQmq7GDyR4OFohWobL4xgMdyAMnQDJG?=
 =?us-ascii?Q?HNe2mH90RjvshNPSBOS7wVKEtkxJZ2LxowT9S8Qb8ZGhKROSHeAUTkqutZu5?=
 =?us-ascii?Q?gea13DJsE1JLv1JK0sTZBLsESJzZoPqERrlRzk7VWKn9Y5p0RKH/T1CCEaY+?=
 =?us-ascii?Q?68wXQl4Y1fZZ6JWg36dQc+6yryCEW7m4bh6GZd/P/ix1a9iadPYGhggJWTes?=
 =?us-ascii?Q?xVmIPJDXaGxQ/ImdEvi95NA6uJqgpoMj2b5JQoNYk316aCMUbP+iHNsfF2Pv?=
 =?us-ascii?Q?SwXSn/7I9dVboTeZdlzFdTByTxrBFqBVQh29Zx16QPQXF9GlgEtdj9U1wI7E?=
 =?us-ascii?Q?NAPt8IJ8tgmUA6hXbR6P88jb6Rx80Ff/aK5+VJHBk2WXoeEJNa+Y0U1MW5MI?=
 =?us-ascii?Q?ix45S7JZvViE+Vx14vcRHNhHIN4r0SGY90TrjmIUfiUQ1/7Q7g1MXi7d+qXi?=
 =?us-ascii?Q?egm6x5//mHqPN2kNwAc6N2KyQTpugmQalnBmnq3AvjH/7/jtdhDBoE5bK+FZ?=
 =?us-ascii?Q?SFOzViz47PnpLiQsUEMHZVrApXQWoOQuNF4JPF4daDqI7auQpDGYzbVSNile?=
X-MS-Exchange-AntiSpam-MessageData-1: i04gmk+F1cJUbOk70bU1xm4EdjyYswTt57k=
X-Exchange-RoutingPolicyChecked:
	kZ9gcCsFM1z2wr/lTjXAznh55m1ji6nMeatgc5yFR6HU/eECFjxgK7cjG4OGf3CKzXWJW5Zded1ZYafFMwZmwKu0Avy2mJ239kt9IwZ/M2c7pYfRCbqW8mlaiujM1lMBhJ3Od82rgwmM9pymJseScuvojlHG6wbL/gVQ/cng7jnDebP5gvcSmyNtCDrhTOJJOeOjlfgj2RxWyKx484rSC3h8l25axdGKhRYaqX99Tso1ViwNckCFfIketE1PwhHuD3e+/wlqBoMICcOtp6X+qNPP7jSH2/JJo69cwIkii2StD/nXafy08hvzKWOscM4BpfIi9WuvxcLa59w9WeaprQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	BB49rRJZgLzKDCrfdSv+fD6zZ0U3ZtzS+21Neq1Yuj4C9c7Nk5Wfoyrsx+ioArXIMGws49FG/RB3bc5HBbApp4JNKGqeltpUO6bT30AQciVitLiFJn0K3kFo0gqLm2mMicvonvv/1Q/Poeq5jlShxsByQ8g9U+/vFu4x83hL6NfH0VwVOmi2ymVfH0+b0oo1joFyVVROhWcgwT1hvGmvDOioU54+DjcGUCEBBXxWkbumTGKeuPr1BVnrlCy8kUdy4IaLRyN/Ast/97d2wFruSED7YfiZnMjaQmTkEpCd3sLn58f7+6oChEV9FSftaXKpWB6/Us+NCohl8Ahbo3lMrmZOit+OuH3JYoLGBpeg96/inK3JaWYAYLh+nJnDqWmY17lvo3C46SLEEwQDZ+x874vmtMIL5HFdv2BZvd9SoZXQnC40Ik4Lad/BtbgtGmO1LMae1xtsnY7Xdp6nHsH7COI57KEQjLwsR2uu2wmFqWDHXceRfqkgpM4LHnhVD9VpZLqRsVjqW/w0h8AQkmNSMH7CiVd408yICtJ27AGyqOpAvARyR2h0d7mHL50KTeSj7eo80+y7h4YqW7ThUmhCnmGRIE0z5QLKuufqRoYnG18=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41c4f2ae-175c-4d27-ff3f-08df543872b7
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:02:33.2242
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H7j+5HY7EdVHzu9JdRkkfALdvzS/0oEI+fTsXqNVOI54em+zspqoXzX59adcr2tfJdBRKwK3LCfzeTE2RyB9JTtLRj+tLKLKLkX4Cg2jlx8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0 phishscore=0 bulkscore=0 suspectscore=0 adultscore=0
 mlxlogscore=999 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX6d5nfFZdXBBK
 r/F+X7uhVkgG7GBBgqHt8D6UK23jILdrMNJiD9hQIMj9pS6WcnreXXvpqVnwliNgLZ3HuNwnaPb
 +u/0I8I19jX79fTnUDP3xpk3/rDxKKqpGsGGGa8cHw0lmUORTEiP
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b16681d cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=hFZ8nodPW6Hbl2LkvtAA:9
X-Proofpoint-GUID: e4gjZRmN63ZSDePwjTmoN01tsu7SiVHq
X-Proofpoint-ORIG-GUID: e4gjZRmN63ZSDePwjTmoN01tsu7SiVHq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX0yEtWTEQGkqR
 +xVOXLc5b6HXaIVo8zL+6ppJHxZ9KbxMemdSWjqw4wov6X2KWXFFyzI5bLozSwnToleEQCNgMU1
 TFMRpKWuHid8dwVu/ywd3aw0j04mimE+z/gTDWIdJJHyQne35/nw/SLwDs62qHm0iGrUc3UgJfZ
 NRuFnh9RyRzDaR4Q2Zk7Wts8YQBeQMN+e5cxnZbIqteETOZL426mvAljJucgum69UqNDClUC+P4
 HU3ZlGYa4a7haBUzGh4Hr5vGOZQ02IcbM3qS7TDiEd1NmNOfLccDkK6LCFLc2o2L14FVBtxaM3F
 gxUMCD+K1RkHmaaj6igABPr5fIppqSAJ7T9PuSWzgq694FJWUXfgrJhhAkG+qTkbonfKp3ESf5Q
 Cg/VgrEd+kJ8OYwHgkzspAfNRxPXuSCQiuTQWFiFkAze15jqtfOKiizhYU4FdhWMEN7UyvHKqPQ
 /P/dOkg46EyblGYxmfw==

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

Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 0bc6517841e5..b6ba307fd9a0 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4895,16 +4895,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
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

