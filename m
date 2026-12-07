Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639366;
	b=k7f3b2tlQyI5xI6BZdtitZ0F2wBxct0+WxyrXHKv/SpBMsBINaARSZFXdHYQ6oVVKZdI
	 bdkf7jmZa/GquAU72DKwGs/yyEFh2sMJryKUCFUpkHrHCsLIltsEILDbH064Tll7NSAHf
	 PUl2AEInir2WoRKzNg82hSjMcVDhruy0P+yx2ivmFFgJRZDqwG12E32MbrpVk6hM4/poZ
	 LDo213xtAksSBZgYErZ2/fxsxUMRlRrc1ocF35ZyBykfc7cGmMkAWUCg4O0R9Sk3GHwSw
	 PV3ohpn14+X1+/peGFJNtN6CaMs/AH4h42j2JZli9ZnxvRKwE9mqhZXbDDdFPgtPpjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639366;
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
	bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
	b=TTRH2Guq/wRH+sdzYiHe+WVpgRmWReiG5Cl5GhqY+P0UDcHK8hsCqH21+oJfIBZesqnV
	 uqQa/muoWWzB7eVvD4/R/1qq0NhW3jH5f+SJAIO8R8FHJE0lY3JSC01ZQc6Js9PW/UgqU
	 0iUv4e7ci1ogJAXLabrRagydzg4ptIk0Sh7YB6AQXXV05afbFHJearoSG4UzNmuPUNdgk
	 tZBT4s97eueZzBqEJy1HEfvKzQINoi90O/JWbxdbVjFE7I41RRlQD2jchgj5TRq0IqFJC
	 dWvAhcoaHlAGo/7ER/FtNVi5430zyhPKiHvXUkS70njkMFbU7Efx52+XIUi3dt7pFxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=x56+WRCC;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CBT80T9r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F3F606A336
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=x56+WRCC;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CBT80T9r
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6NG080351284;
	Mon, 7 Dec 2026 10:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=; b=
	x56+WRCCqZXOt4j+F2cXZttwnawMf6HqZb7w0mdLAd/KzcJMbdylpvFvbHNFGqdD
	FtZDx/M7NdTnEPbwriNcLe8YgEc27CuiG7dkAmPHfYxBfR6jNjtTlZbDcLpBc3RB
	7PWGyQhX63nlZUmj7rkFogF84R5AGJohk0jyilYb9AzFnprwDNKnzVVZm+bRcLee
	PDYnPMx3rZwxzlXsFdt4vB18aXTCuqwIxHC8iA57kgWX0KWPqHXbqDuq66ya7aOO
	76QV64DgSFnLJr25Wvuf01TPuTf7zNkxMGe3jZXNwsUs9poV7cWeLTACBChB/4nl
	sb4tnhx6fMOrFgNqQ9d6RA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a9h4y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:17 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AP6102960508;
	Mon, 7 Dec 2026 10:29:17 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011058.outbound.protection.outlook.com [52.101.57.58])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdrervrq3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:17 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mUE1zBuEBPyNcQlVQU6fvm8Ykq3aci6EGSSktKkcLnvnrZkyyuJySms0t8FSVXzbCrUFie00pEfD9i1kAbl9KAGWkZvoY1CJBfXgmCt6GJzAEUNuXo02xLyd/1Pv07rNfWFbFySXGMl0V7yhOOGV6DOw6tVYlKZzpufEp0tTMl4N21j0O/P2ixSRBb47IbLoQxKk08Lnls7Hlt/sPaC/UiJHnTj0iiamu/Y3NpUxioJd7aq4s478MAqRADY+I7pI+mGZ1eKH7qNrLUlaXyfph1ps5LAY1Z2hPk2Uh+qN+H432EBOIykJDTuQS3Mdzii3C+eOHVLH+v5B4WeieyhHpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=mWVOwyeR6Yg0GjKkEbvd6ZHWXojfDLBk+kyBBUO6l4fQio9O14ltTnwIqGXBfYtIl7Wsm1jz8XN/Bnr1hTIdwncP577rb3NDd9GM5LygQdRXcdUK4nu2Gsxtzwd/ySy/FqldRpc5FfMO8hxLn75OrU/4l6RITAVIv3nwXeLSq1i7EGlpBZrwkRpwwY2VazzpzqcphFeu8wHZh9/CoA4zQhUrhu/di93djRxY8R6JiJ30xWnai/oCMmsT/qdGiwDr1qkee5Z4NtzFBJ40MfZwDVLtY1EzaSyorW/JzbCj59qyFvf554Q78m1vqMtnzKGTjJAhjmMCqkVVBF9YORD7ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPJdVLXohOcHOqzF5O7qrwG3HshbYBrcT3O98iSTAfg=;
 b=CBT80T9rFXBDE3OB2Y7fsG5Y6IaKLtmkhGfstnrV79F96wXjf++QxTzpDfPIMaXgi5bnQeg3gEgb46BgkftQd9j/CX5ED8qMdEPUNqSwRPFcbAR0dK/7LE8BJb3+eB3Um55eXIMjdKa/fXmdoRq0vjGHQ6m5iEeLk3zCvrGU3zk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:13 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:12 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 01/12] ocfs2: reject local xattrs with both an empty name and an empty value
Date: Mon,  7 Dec 2026 15:58:45 +0530
Message-ID: <c33a05fb04bfb4d43f3102e2d1b254502f21ce2d.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA5PR01CA0251.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::12) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ff93e56c-cb31-4990-dafc-08df544cefd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Cfnz74qNiqua0OeoVhN0DdH4eNfFrUVegfV6PRuVvKPnO8KE+dqapLl+j6bbGosDPh1kNHwbvr53NwH/lPPeG7lTGQ7QVJLik5U3CzNSZtjeI48jKrAHljcr2SyBq220rCV46L4UTUp2jSxwhCmrBubEYcR6MY9SNTeXq9THmN+0f8QhwGvAwcm4OUUIX3gHVp6n/NK89eVhV2//BEpvWgWP2DYv1q/gusQsu3jubzslvdZDW14G+V/lCzXdkImKIqNbGWhodZkrQ3R+G66z9hZIdjPv7IDyGGHrGahnJPadhdEuaXtOnovDjE1b3R7lhpgBJ87l6QJDtJLDwo5Le/rZq4u9EedeqW6YtQtuRk3MT9nB+/q4axA4L9Z2qGGIA9bXj+5sONW5AixoiH0Cz8/IUf0ekR5HJczRRfB+E5Y6YCGiD7mwORwpshMHGfnyNVpBSVZQVzmxv5gkkqtgS4d5GYi+IflGfK5KJkKXKnvUKWfQoPfnwZKpp087snn9JSmGJ02v00j0MejbIi9z7MCjNc76vOtZJLOvqG1KcXOwcK0J9KBb9VMpp3O9Z+OQC4I8Jb5anKhGa+4lkFi5wgtY5AgaLxpy3rJJe+lb0P4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GXSOgTy4AMabiJAgXYFEvRDWnq9EhjRapQGaGei4ud+d5eSown0tpAqn8APu?=
 =?us-ascii?Q?mGpnyghBmGoZpMUuUyeEAtLiw8zG72B+vXv3R5a1qAf3O7BPjFNlP9F1Hlog?=
 =?us-ascii?Q?4qZBeaXdMx6M+cR8ovVOitc+grtXc92JBYeKUytbD07HrInE7N5isFX669kI?=
 =?us-ascii?Q?4qE0tz8ZpH5J7yd0ylpFTlcXbboHiHj6WnmNZl/e2364NYqBf+58DMx3tyR8?=
 =?us-ascii?Q?itO3N/Yh4nLbO75w+rGp3pEjJd2RNshFwbkFmYFHwoPoFgbR6DFAltxfqR3C?=
 =?us-ascii?Q?zvnvTFBl0GppCSICCjKAtfr2uMOBn1NWj4wcMLeWswp/DoJcN1dZipAiVjMS?=
 =?us-ascii?Q?+5UnKbDIeAdaYbYMcMpc3+XA4twHq+ebszZr9bC6sWb5rtXNwLi5WwFDbARI?=
 =?us-ascii?Q?xhWazaAgBrn6yID/oRs3kF4TrlR4NycMUp/cJ6h3wcgeZ2v5wAuw5aL35rX5?=
 =?us-ascii?Q?YnifBks8JD6TvkLAsy/c2/OSFuaH/qKiPx5yQUufk6QYAJKlhfp2lVJH1CWo?=
 =?us-ascii?Q?OwhYb+Bqgk/pYRQ60P3Jyc2/zlhlL8jAkkBRhPADEX73VIx/9Q8z9sQIBfcE?=
 =?us-ascii?Q?AMUWt83dGJo9092xwV1WAu6CDiaw7geeTIX2HoT4uInfwh74AiUIxHmLkJAo?=
 =?us-ascii?Q?XlM+Fg4LCV4B9vyrnbFD6bmn7NlgA50VLKnN8RmzyelCFE+zgJTPRNMFb95i?=
 =?us-ascii?Q?Urkw4KP6nbJF8Ns8rVPBifE1LQUuXK2BD8StNaK8rxeM6FT3svHTOE4w/hQm?=
 =?us-ascii?Q?LgTG/MtGsmtpic6tZ794Cych8BWiVafeAnTebPTmgvULubw1uT84pm7e6AIg?=
 =?us-ascii?Q?XPZBcenmvfBizm2fWtDNIXV7i0IieRvwp5S3t09NEr48q6/1wwihHMg2fvH9?=
 =?us-ascii?Q?J4yluW7vJB3DcYZ8SHSNSIzRAArBHo5F2HFztxe388UMzCu+HykKrojyPjgy?=
 =?us-ascii?Q?Iazfa2Sc7McU+SHR6LDhQ1fASgipQHNRuW05lAaEI/pvvuIN4J6Vb/eo4S6+?=
 =?us-ascii?Q?1rjcNm0TsI6KTt/Ex0EBa0V6gghIXFVTqBUE1MH4Nmz6Qv/BeXDndTDfpx93?=
 =?us-ascii?Q?XbxsFVX9+wfxeM4S6RCcrdKnhkMuAoAxbS5kgTCzNYGWDcmiRPIARNDzqwkB?=
 =?us-ascii?Q?DoIgXuXY6pbsYz4wljYc8back3FuwQ8TJoA9R7TTRcBGIAZv3fBpL1f8BQL5?=
 =?us-ascii?Q?FidWwOg5MPzQDcLGlTfxc8+tXvqCZ/aBA72JSXNljp5kdBjnPwSDHFidUgta?=
 =?us-ascii?Q?Z8cmiBrnN3tp/C4WojalqmnvIrvUXh0HzULl3LMsifi2wn4uWBbmdcd7lSTO?=
 =?us-ascii?Q?AxWfSMc4r1I9qj1rStZnXdhJVRB2tLHlc4odLnswYZ0k4q1xsT7u+IbJKjPP?=
 =?us-ascii?Q?Z3TzpbgOypoyhmfIBik12+n+5iOycjUUUeimWKilsIGUxoB038Kwj7oScKsf?=
 =?us-ascii?Q?ODt4W8cNZstizkJhD3nmPIdwCj/erqIQG2/D7Zj/AyfcKlGMJ6smmlYtgxds?=
 =?us-ascii?Q?cKnRAQbVh7fZcm9qffoJVpSkNOwS9gI+I7Ih1p9U9JA7Z1QIPsXqbfIcbV1a?=
 =?us-ascii?Q?uReof4+8GvX1DczGlAnqqaqggbwvZVXzWhtBqLQpHswbDLHv/2Gelg6AtX4N?=
 =?us-ascii?Q?pfxtKiudgbq+YopQzFz5B2eFNQWr+zzah4/PRheNn7dNWNi5GUwHEs2gpbOw?=
 =?us-ascii?Q?hFbxKAztkCpUNb+2P/M3DDFEp+/xIsKzBfbcvNA7By3QyMNPAf3DPIghNbJk?=
 =?us-ascii?Q?zRJyiuGEeA3cPUbt/2kVvrKGEiWxD6wVmM2nPxwOjDXazuA+UBrPDlBelw82?=
X-MS-Exchange-AntiSpam-MessageData-1: v+srNZkLnPdL+qev2wnCNiKBJgHNNent4BA=
X-Exchange-RoutingPolicyChecked:
	dIkusudTOtOCEkGVRtBXbMvHymsS/PxajKPovb97cqbZHYpAAxjT5LeTyZD41h/vRxZb064LFG+y6W8qG6GUnwzqLrpiHINA5A5C9csVvp/g+Wk4crc6+hkdugMgdX8qiiV7oDHvJM3ezx/JcjJBYTN1xg5MmvDijYAKWWS4PmeQ/iqHoISVW392aVGJaMWK8rVDCxmvqqp7nuHFVJ8y+XC0KcwC3dztkhZRF5cdNy0DC18wQduErdzjYUVJWskD2QyYMzibYV2uZI6Kqi97oyKHk6DkZcrIfbVvtySEiqLvDe92aoFf9f4GcVZ7oWSNY0vMQBcQ6P2fIcsY7DEuVg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VQ8QUkkNSdduYkGJfOrqvgLUAl/Gzn25WJFA99v2t6Q5Y3B46lr1sXRQQr5b4fed2kRFAs+SBDF9Mx8aGq7KpSmIpPpGIMqTr+OO3x7zcpN+KQNNRQIRLitYZRduTvEZts6bzX6WvUFLhJTHHA6Cgl3ddtypnX9m5X1Qtog6ESH2SuP8Nck9heegk21qNVKO9B0c0s7jbC8Mo197TpqioGhcAwGS5nWOE5+CscUbhJLRpR3icLbDbXmy8MADYQ9vGhS+VvFKnlnbfP8FxzdCWma8PVSjhHzwSZysPP47yyIVn3JxO5SFa5JHXjOKTAmVwApTsFI7V6csKK7TrjVShibswlqpHkwUFlCxcefJH+oyDs4grsdcumrilSWEApBuL0YQ0xdsYbzooDpJra7Pm8UJfxohLsnS/99JeaqxalftpD7HUW74PYyZoryI1wSUwOBhiq0o8H2T6XyNFTQWrzBBRlFTJfj5amdR3xwm+MfqGwNlQcIjG83kFwOHJWdUjtWRNLmMlNBtDaaauPvdxG/Ui4zO+ZGCbq2ne2I0jtc2TIty/OzkgcOo0VmrBXqzmbwhhp2vK/4HEigLudMcpQvC8XjJkaVZYE2IliOWHBc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff93e56c-cb31-4990-dafc-08df544cefd0
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:12.9225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c0VaB4z5mZpt1408tEyjs3nJ6L0dqYhDhpghbqAQsO9KQKHGswmE2orSx0pDSrT8ssmS+eaUtRNhvH6pi4U4CTdo96p68qy+yjL9tcdFPlE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 malwarescore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 mlxscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-GUID: 69kEB9YnMD5CwZpyX_CkIkP1DCdM5JOZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX9AqZoBgriRLE
 WZ4wY3qTmSas/Qji9cV9V8DpEDIc6Eaaav0AvobYzLnsSZc9Ev1wonCAE8zwmqLE8OSSQyKguun
 0U20BoI5dHuUM5GhGsIG4Y6IDVUFmzYdUTU6TbwzK1OINn8uy4MxJKMPMchIVcMssDssZfsMcEv
 /K9CYSqhWbMU7/+JlZQxeEnlcVSQO5cc6J0i3N5zeNzoRzS9J2uduMODoiOrU8uLXLXcd65Afwn
 9v62ODzVhzpJJAMT+M7N0AN//QY9YUhTGpY16NWXgs4hMZjHpTzu3DzH52De2viVxnV9GWiNV+B
 C2vX6D89ZtwT+t/OBdAGZO80RRoiBTVnM2nASZmj1hOOEgyAvIFEBpaxLVlzOjI3JM4oFFepXlb
 9+EeUVVNAAAjmDfbEP+J6j3OkxG7iFTiofs3H7jcjfV19s3n1o26MZD0Zb7dXs2OBXcSDimgThz
 yzGbNTQbQrmQCD8l2i/oyS5T3NzsT6DRB7LIs7vI=
X-Proofpoint-ORIG-GUID: 69kEB9YnMD5CwZpyX_CkIkP1DCdM5JOZ
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b168a7d b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=r3Y_eVV57GrTxlb8baAA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX+KiOkAmSCo0O
 PDU9Oru8i2KqTRJFzVgrecz7XEVJ/VO4FcUReEcOJnKIyZN8JS0GUwilfTNod5xuJsoFDKxfTUI
 OpHsLV3RZqE8rGAgs/b1RS/3Yu19P7lC5cHbKFTfziCayQGTOyDH

ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
region_size when both the name and local value are empty. Converting
the block to a bucket moves that offset to OCFS2_XATTR_BUCKET_SIZE.
If the entry survives the update, ocfs2_validate_xattr_bucket()
rejects it on the next read and makes the filesystem read-only.

Even an empty pair that starts inside its block can reach the end.
ocfs2_xa_block_wipe_namevalue() can shift it there when removing
another entry. ocfs2_defrag_xattr_bucket() can also place it there
when packing a bucket, and the next lookup uses a nonexistent buffer.

Reject an empty local pair in ocfs2_validate_xattr_entry(), which
checks both blocks and buckets. An ACL has an empty name and a
value. A named attribute can still have an empty value.

A Sashiko review of another patch exposed this missing bounds check.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=2
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 71e5986bafaa..5fc71934b069 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -242,6 +242,11 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
 
+	if (ocfs2_xattr_is_local(xe) && !xe->xe_name_len && !value_len)
+		return ocfs2_error(sb,
+				   "Xattr in block %llu has neither a name nor a value\n",
+				   (unsigned long long)blkno);
+
 	if (value_len > OCFS2_XATTR_INLINE_SIZE &&
 	    ocfs2_xattr_is_local(xe))
 		return ocfs2_error(sb,
-- 
2.53.0

