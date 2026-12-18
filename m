Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582817;
	b=kbNTseMvjE/axg1dLBA15WFslgQ7JIfkV5Fp3Ephxhb3wv5+G/jADaXp3SzI9JAxHsDr
	 F2ZII/fd6W0u3J2lghTyNj3WRwyslx1ztp8kPkYnzO3f3d31TyJUzGaNuj3rZrhxtepW7
	 g8LbO0QqRmBBbHXLmMmCf8mJVaIxrDdN1Zh78hMTt/bRrzvG9mQPCnOUQDMG7rL8yCWUS
	 aYHEBcB3rLhvkVxXt+PHnhSoyjNm1wZEJpIglBJi8atplkIHA2g8zUs1xfKWzQLq746bI
	 8fJ+6r5DDunoWdUJln0j2M+w0UOvMh9pfM/An6PaS3cqhkaP2GZYJePLU4Wei0LIwQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582817;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID;
	bh=JlZQhFf0lhpCER1cPlhU8GFMicQ3RNACqKss2J3dU0Q=;
	b=lhKJkg5W3dEs+AZFzUE2V7G+I8LOWbquJbaWWsSXG41BPdg7KPbNffdH32Dn/004mlOf
	 nlMKMlkKK9AUTV32s4uqubvMNvfBWGEkj8dAmA/2q06SX1VrTbTW6GUH7t8yQCG456FdV
	 OeQ0/FvvIsri2XIc8vxisgfqe56zLpzV9L2HfUNsB59+g8MUhw+Gjus/I/NKmsu7FXLr/
	 2kGVRgsk5/7kTZDa2TDiKJGgn9HthSzFn1z6l8KNxO9CsU5iRLjflqy2putqMKsMsQd/U
	 CiA40CZnLeu+K7OAkmDAIGBNhJv5KkK01YN1uEQFL/Hnd5C0FSF90xYjm2xr8orqDhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dXGpaVfd;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=c55C2s9q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA59606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA59606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dXGpaVfd;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=c55C2s9q
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMCUs03623025;
	Fri, 18 Dec 2026 08:33:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=JlZQhFf0lhpCER1cPlhU8GFMicQ3RNACqKss2J3dU0Q=; b=
	dXGpaVfdT4+j86tw+FKdua9YvYI5J+qGE55CZqjeYY4LhGE4bl+wP1KmmYybD1KO
	7p4gmhg2tZn7NELBkqXYbvmTHHkoVCbOJBjStncW2VxEdpBBzUFxB9S9yv6f7vOC
	dCHQD4yJlPQPiqkd5Rydk6qNah2uNMUaITlOzkc2b3uaVPA0RuAKGmeMDhT/V/QZ
	38Yoh6+H2cMZnDvMjY0PgnhId8lwRA88w/HxWmc16GXilK7bz+ts22J7mtKGPAfc
	+DJsBl2Zaiz1n/xvjHVZCsTjzKbJqA+VKPy+cMaEwKMqSIiQ+uNcsn2sQ5TNE6Re
	fmmMsP5hRJ5UDhfGUDz6Lg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu9v6n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:29 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8L1Ev109021;
	Fri, 18 Dec 2026 08:33:28 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011060.outbound.protection.outlook.com [40.107.208.60])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0nd9c8u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:28 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h0ArNsjaV1tADpqlnlbgIQs+VQnno1zk8O7zX1VUMwieKZowWvXnN2Pn+NsgumZ4HcIaXbPDiS2E5/Zx4kUpt11U8Mz4c+YtEufnGAB1ry1YX8JFt8QVaLVhtcImRsaE1yhTQABB1jph2tle3hVKFqF4d9YrJHDn0L21L3TM247V5c6TaAhGbBSuv+UDdB3IEo9A4fDz2CAHAzxGpUlFDRaqioER8Ywn+RYzbs3xEiwBvQzDeIrKYd6G4auPmRdRvDN3ggxEq1EB7Ol/wkPEWeOH6MM+YMIqGRxij0f2G1Cr2xWl+gStlKRFW6eIS6ydaLpr3D6V6vVL5nRNpQbTbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JlZQhFf0lhpCER1cPlhU8GFMicQ3RNACqKss2J3dU0Q=;
 b=m5uGdCXKhYR8jx4iQLp+2btU26l5B8AxUmfFtI0N9SfZman90eMFwSioLEAQmIHlh+HIJKytTTCpkUHBSXwFuSSUI2akYZ0HYjTmT1VsWadyaJf0gQECAJlTHqMQHBIfYsSEvc20awJnn41QPdliJbYBXS8m+KJVCQ9CeQSwTOiiBH4U/iWBLUM8EHnA8nsPggZH/Y8hyyFl9v/EovQViWxRw4Ol/LHqNsUHD9mWhQnyQk1Uj8Rk3AmzFmegFWxo80w1nrAnH6mUlXfIxirMvHrCs1Y1fQgOwXHqK/u288sBg4piBjz/BGlhCybCk6/noEVwVOl7T1V2QpLY4eNo2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JlZQhFf0lhpCER1cPlhU8GFMicQ3RNACqKss2J3dU0Q=;
 b=c55C2s9q0YWbcLklj7pdC2lzNawlNhI/dylLDWfDwaeevPPJ3DTEAC5snHh+C6uSptr4w+0eRbKxZP41i4tF2YI+ctxWCLLH4YXm/CUH9B+LDA2iBKQ+fjo7pT1RIyozauNS7sRzTD2JcBoRSSiCzRGGB7PN8LBEsxth7h+ItHI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:26 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:26 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 08/12] ocfs2: reject misaligned xattr name offsets
Date: Fri, 18 Dec 2026 14:02:36 +0530
Message-ID: <5150e5a60aef7fbf0d8578c1e62fb16aaabf9a6c.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0042.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:22::17) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1ea95cad-1bc6-4807-d2c4-08df5ce1960b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261102123227099003|261022105027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	mk5LZ8lY9GmOkSEKWz19ADKkInviSEIUd/+sTk+uackMA+QY9V4AQRsZ+bIr0I9IUE+OmJEGLqUlrMOEwA6W8KrCYHtRkyntkUFc+0uzMZ5M6meCzrVtses7FcRzPrb7/RGYkt6mSA2vMoO5pahKRrSVlnEuqK0LCaWMx6QusoAQnRB797rprFyvMMBprZmKCRlzvGldxPvwvAl/3lqoS1qDJHbM6IN0UCkBlVT/9/O7i3iP2AEqUVcVsUh0uBePUPbgwWAcyl2M5qjWWxEseIR3PVmkhJJwUqVV//Km76KjyCexCM+Nxw9hJAjEM9nhgBs05GS+UNfESN5Iz+HP/Z0WBiXVO11qTZHvoMN+wIZ3mi+C0DF2qOh5/a2s4OSnmY8H8qqwxruOxnVjPnAelFdE8Ua91V09NMBhpromy32Uz8JxcX4mSpmGVqyIiEAi3IsXSrpERuhghPaEQaV646GAl2ZZIBUY9+DwkeK8cVpTG4jPFhgmjDpIE7sLneUJXN011ginT+mytuAkgt+SRVN0liLJx4nYRV1+A2lZEcuiENSrOUOWAtdv68ctBSum/EeEBORiqdvoOmC7zVS6pSObuPgJYGu5A0lrttMcYIpUsdJeMPpAhGk+OD4b1jplotvzOXjrLDjHBkCGWppjLgQGNyMYnprJWyyAJB2fjHM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261102123227099003)(261022105027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f7mr+WxdfHwZD/dwJPbnm4Snz5IvQjElBsrWMYkEtn9VoiMkNDyrFaNnThk/?=
 =?us-ascii?Q?YHKGovJz3tfPIwN+7UoLWy4HJVYwKQPsu3L3xSvKRclqoz47wggNYQTEqH6q?=
 =?us-ascii?Q?Df09IKAy0o82o02j1H5RROMyE66gboezOYulOtTLRAovii16tAzuuJEkED+P?=
 =?us-ascii?Q?l7rslnFdvPpCqEaxr1sqkkQVnDC12cexRJEbWqM5O0srnaSDBbWSiio+LzBl?=
 =?us-ascii?Q?z2zZEs/vcDURtZ6dXIdcNnYnFauVSXiGZTIB/2hMarsjXOs+Q/K4k/XmJbl4?=
 =?us-ascii?Q?0eT2MAltUMuUNVy49poFuJZI03HnPtQGRZxDlquz+OihouwwVnNduTd8d0ZK?=
 =?us-ascii?Q?9/xLaiz5W0sd8hJuziJqFkEcrtBn7A0j/kwwzp1QvCOhg0fF+yTcSWFQDupM?=
 =?us-ascii?Q?4b1mwg7bky30f+ILyFwFYYXUt//lbfvu2ZsYdYaf3yqm4h7f7k3wiwhCG00M?=
 =?us-ascii?Q?IX9jcGyURmoFXGLWbVV18ZfZ9TQdKMzVMWw00XpAMFFTKENXNwu31LNqWWIx?=
 =?us-ascii?Q?X+5+Mv9F71S6TZtu1eao/HgDWvGvjrgc3zLmHN25tVFLuSICWVGXSCtR/Qet?=
 =?us-ascii?Q?MBhkW+OyNCE/azJXjHWLJ08PiaUG1lnDdLY+GtpQe2Lqh+beqAcgIFGg4zW1?=
 =?us-ascii?Q?NzYDFwbqBp0anEo1TZPpbvTFT8MroyDBvsI/ZlrI8BkVw351Zj/Gb/lAzCss?=
 =?us-ascii?Q?+c3zl6g1JlxR4KAe9I5JKrFXXPqiw7SfRS7HnIxpYBGFszs5mN9N/QYdhYjL?=
 =?us-ascii?Q?GZp3E2ghXZCVzHwNQvqXl3ktPMonavHff6eC+BKSMJLZVBeTwcvwzP9M3uqa?=
 =?us-ascii?Q?Dpee6V2ycOalyeLj3J0tyXWR1sJ61TpVyPgT/5g49XwedPb2AxuazpkY5QZb?=
 =?us-ascii?Q?ABAw8Gz04nRhpVKtFcTZDzxOBX9Tarwp6UK7I83yQzVVjMwDh79JGnikgRf8?=
 =?us-ascii?Q?U3Ua8/ZVhOW5ML4L5H5rmgmLmbV4MNjHFBUCVOALSgdYMkqF2xE4M7whbTCp?=
 =?us-ascii?Q?GsDW2mBzX8pCcEMPYl3+ZAEmsi04rZANAeC2u+TF11pTx8m7L3hRak/rVIyD?=
 =?us-ascii?Q?5e0Vueb7BDmpSXH2HDca7DqmO3tD/lgLWQZmJ4/slKrnBGwg3Fd7JShsNGoN?=
 =?us-ascii?Q?rj8mL0K6JaFrUJdoXEexIgn/kX3eyZm9UWXnGDvultXQOqIz0y70/311GsHm?=
 =?us-ascii?Q?IIu9URLcgFYc53On+3u7svT8rXGt7rmbMzpk3EOm5asRIwxt06+KpM/qBlNe?=
 =?us-ascii?Q?Sj936Z3HcuvziOwAZrcqutq0WxEa/J9tDuMCJkkQza7w50xvBDONuNN63ZFJ?=
 =?us-ascii?Q?ReSPh9B3VrEWpUp2/fkVS4V2cVabzLmNqUftvucEIFxWC+WgoCne/aJt6bry?=
 =?us-ascii?Q?d04hbVSLeLvF6ABzH5kRQ0qKKsnKlI4hh2SGwOB71AFJ2McogxqNQ5PZ8vaz?=
 =?us-ascii?Q?SfXiCcSLTHNNB5SMU3QmZEZWhYy33A/MmztnhZftpflZHqXUc0rv8txAaV9j?=
 =?us-ascii?Q?K1YcM+2QMc3xtvf87ca3MvszuRTtrgjRy+cUavPtjPmn/mdxqF91nDUg37CD?=
 =?us-ascii?Q?ACnlAKOCPxO8RnicxUMDCsEVKBfRBot2mztApBYalhm+W2q6clf5Ss3IwX6e?=
 =?us-ascii?Q?SrtqvRhQFA3AyV4a4OJkW5OtgMRuRPpzm/7BESMOF5nhHQncFOALkTHIuO9W?=
 =?us-ascii?Q?P382S/Yvbdpg/PV2HYwTRcfX3jQZpzcBNh/quyrmMZj4mppWlIl8VRkuxXJW?=
 =?us-ascii?Q?ImYndv5jnlyZn4ZUnZEB6+V94h+Zi6uetzQkXHP2fgD9doQc9yGmxl7lBggr?=
X-MS-Exchange-AntiSpam-MessageData-1: XDY+fNnlD92mWL8pctaLdUqSer/lmrfsegQ=
X-Exchange-RoutingPolicyChecked:
	nhglxxPv0AqKndWwH92pfm4ueY1MXL60/R4PB2H1QGLQJ/+tcBJZdrMF5NWCeP4lSOZcH7N7mq1liLdlDs5wcXfp1ATTp2L5m6TcDKHoUGV/cGY1QjCaGkDvRGd3jNEZdOS9nibXodYczNJucs61Vvq+INjPFnRM0s7GY9s9S1OURVwxCUxlshdPMUip9hMqC2/IQtJyXXYmNKnpd5Wv4R6yJhttq8+aARmtjfx5XWdDHvlrdwV/Tgmnz7hHguG+KOJl4jMacu4L9Kh973Dtw3msZYCm+eSqTcIU/uYmCVVuz+QKt8GpWh9vzB09SgWBJAygIGZgQH6V0C3GDg77cg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/iXUgmMQIUdFsXMx1g4g7CHPHZ6AoMoYMIJn3nu4QmtzmzMy3Y8j8HB0Z7TTGgCz1MQbv3JYwbhgiQPyVlZ7lhacW1NcTikpR/xqR62vb0nje9r+r8oCshJN8wPqxhRNOYoF5WbRR6Lze/7LmcX5Vy55Xx4hh+7aZB36FJBEdI6k5RNy02oadVWsG/j0zPMzs9xnycYhxdmnVebehVr1dD2KbRTtqmQoIl7VEQs2uU3XnrOXus4dNJCceMGNlRPLZyJHWwYN9gmdpVv+qVKGrDcasAq4B3N+GDmut6BdE71zpXvhfIfBMZLBL9CqC86VyRsYV9X2JO8GsLwhj/6ay1rjlMCRMeOdjdyUXkROKjfQIh2CRY5pBMgHmw8KIFrpbKroffTTj7n/SPi3F/wDzhYNqMKLBfctnB6gWjmlRssdVYGWsZtdtLhSDZC2Yve1soEkdP8gE7iIgbu5zJqiubZjOzD/RFBmyouxEEeTvd8qfEJ5eMqD1ceia5XbOoBx1jmkU5nMFS1WNMba7TP80c76NDJkhmJ/CCKuOyg99Xj0lCzYGK6sRES4jdJ+TL7hBcbf+FJ5ZrWu4j9LMSuh0VdAkViUdBi1H3qcl6Nw/Oo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ea95cad-1bc6-4807-d2c4-08df5ce1960b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:26.6227
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PgFp3Q91/ymNnjUP/UX9icFSEhDc+LtAYuFetf+gtzqyHKCoDmESzDfY/r+i++DJ2PJLmLuajCgE+RqHun6nEFepSvzS+PhNhhnLMNjjbOg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 malwarescore=0 adultscore=0
 bulkscore=0 phishscore=0 mlxscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: kyK1467snjAbA4IAxyJ4Gs31MB6FYTaJ
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b24efd9 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=ZkCtDhRMQVkJZ4HWGTIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX09nBTxWQtzAX
 TbXjLq4VLXugtlMUv1wZnD2fC8t1VmPdUY0izIYXMW2wCCM6PxJeUbUNpicRKJuih0c+WmyfObU
 Gj5ze0//Bqanhp1y63v4s01qjk/uEGv0SmBo5+YgpmZCoQ6eDY3rtemnuHMLbAhqHjiQD1nIgzd
 Jv6RwtgdWCV0PVVvLHnf/aH+jGE8+dOTD9tWa9GOEuFN1VN2L5RrBtihC7gL/vZaCNFLsffyiik
 eUXmlJgyhGuUXLXqCAt/rEExOWuj4ved1SeNJyPrWwdY1EmFEFQWmdPGR3DGvTSYZ9R91aIQd5K
 UT8gxS6NWK1Hxl0JF3l5TvtWcaIhJfnmQ60lKm7P4yBJMeijrvIB87ApRFY7+ExGIzijEMQhR6a
 YMzu2xPwCwr3Rkv3C5nY1C9Yztn3YvZUqTs7HrK/eCjVhyXCxJvlAA4+43uBkj4jeDhKVd6Uhc7
 STIfzI3KxwGzrJjLrHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXz9zLcZd2Eonh
 Hj6v4hHXlwsVtmuwgmVzy2tEdT/EjCbjntLi8jJN5KnArolq7qGBbOgmwe0NWMuobs/OkzA1JQM
 yE7BWX3XXVJv6gIit+SNzBt29wmmCCUVkxWNKtRMvUeoTpr02KaQ
X-Proofpoint-GUID: kyK1467snjAbA4IAxyJ4Gs31MB6FYTaJ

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
index 96631cc04dcd..010ff313c524 100644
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
@@ -1231,6 +1232,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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

