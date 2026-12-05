Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458201;
	b=TZck3sNKeNILyVqzV+iyk7Rw1nul6kseYAMaI1+NRPbpsLdf5m3MwXRDxnI6KHWkqQlq
	 U8waGcoUtJW9w0dnmDaPYuFVeots61lCliQpFcmW6R3gcjD2BGSkmUaz2nEDT0wIgXNlV
	 aK7oDbVsZWBJO/hHyFMpTcvkSqOgBXHY2zNLdXuF9H04756OJrUeF2TWhl0rWB5Biza7K
	 nf87osS3rttVzqQPmkDfBZfQEVIU1LuvCS6+HDiCluChqHEbue/3t/W/AeJsnEItp5jKw
	 tHSLbsJBXhBdMy3uA+X2kdhI6M0Xc5LHTZ0MklbpkiDSnJT39wvo8uBJPJZVwQbleLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458201;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=lgzx4k3dcgjRPN1kajH7CNEDYlCfGHLT4/D/xx9uPHI=;
	b=G6irxyf9g8m4l9MWFNLh5pxTp25X1BzKxlLTM6UQK1VVIwSSQtyb1/7VQZlmPA57V/yf
	 W/xlw4Vb+v0qUysNPblVFhftqZVq9mxsO0Nv2KL6hw19TkPYdqlzwqLEVR1ly1ESmS9it
	 EWIt+1hIQhRoOHPwK1txkfqcrVO2WwraYe+Be3uxFQGTUsXwnNbRj9D0VvVCvkMdL0RiE
	 5aZCXTv6McQ1MlSf4dOmzw6BxuIOhxjvOyAWNy2CrJNOd1FtnPJJNtvkHhOvypiuRrb+w
	 Yr8Vw1dyf0ZZP7ad6hwn2ZMPAKU7AvOQVUhGaOaTII41RsNTAb/Kt0HovfO8Yghhj5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="zWv/4VBu";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xOk9E+h+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725BB606A332;
	Sat,  5 Dec 2026 08:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725BB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=zWv/4VBu;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xOk9E+h+
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57kP762393722;
	Sat, 5 Dec 2026 08:09:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=lgzx4k3dcgjRPN1kajH7CNEDYlCfGHLT4/D/xx9uPHI=; b=
	zWv/4VBuTrTskAwOoiEzK0UDlSlHpe9xYgpSW7bJ+h6MHkgmmZ17rpQw6JwTAnsy
	G3Docde7XWjifVsLogry4TUqhfgJd4aCn2f6tdBh8clB+738ewYXQ6amtH3WrNWO
	QXuKf99cTQ02kPmFB/9NaZSw89EHia5cJyh/u9VnLQoxvZ/s1jb6prFb0sExsGf+
	A40gln5bqX9Fnf4P5WOpokwqZ3mPzgbErLZKf8UAyLLfD1lNriuUL/TkPIhz/F4O
	lrmK6Fes1nMBk1tGFW82bUycBUiTg+Oc6CBSqxBCDsr6MB8jTr9/EgRWIhQXTpqD
	pDiHEcbnIfoPshdNFhvxUg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcag683pc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:53 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55E2Va1666935;
	Sat, 5 Dec 2026 08:09:52 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013003.outbound.protection.outlook.com [40.93.196.3])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jc9296318-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=obi+oUu0klNjjo+Kf1CaFfDvZ4+jIIik4L9TUD3QUOLpj5qQcgBbW5jrwYbDKjPPeTgZzBlOGNC7x3hUCRy2eP04gKus804xHfb6nyfIgokUDwN7xkiQsHFAsLNfPiVj0aSGOQPGqxQA/QmEniUIhMOlaqfqLji8GZMA5SHJoqNJmmH9B160Ck+MA2xkLRMF3ZX2Si8pu9v1Sr+KLenAmz+md/cbPtaRAH56TGb316dd4r2eIbKkACsmG4DNbcs+6Of/AE1wxw3udWdff22OcGdx2W122k1W0isygSnGwvxRI+OTyBgDqnMX1wLvQU8UEzFCpLGLsaa63FQ4zS7FQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lgzx4k3dcgjRPN1kajH7CNEDYlCfGHLT4/D/xx9uPHI=;
 b=B7pi4PJNilwF3tKjDLrkEyuA10hcwfiZkyydQlh57dKEh18FAG0ylJe88MUa4GVLNUOZKd2aYwBe+QSA/Wbl2jewUZoY5WTcfLGUMe6xwOUtcnHucrAc0xcHtxSDqtLDeqz//RL6TUVRlyqzrrTOES7KSv8Dq6pIICbzDu9zs1kCGNtoZodD8nZlEZF62esTEjy146ajZErt9Fo57Q5QtpZkTs8Dv4bFeL+cC0nM0OKvJ5kDpZvc1txzvexme9CNrdY27kswxel4J4kgKpZyjJVtmXyhJ3WInOrpT7iUq2khZTwPwe7zQ++8T9OWYgLGkBHYmP8S1/Mpulf8Ecus1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lgzx4k3dcgjRPN1kajH7CNEDYlCfGHLT4/D/xx9uPHI=;
 b=xOk9E+h+0pS1Yq3uFPv5KkGeer02GxaHWbiH2DG9k63zPF+cQhpM5ehMtdzBZetPchR5KlrK9msKQPn0knyPGbU7L1Bkp16Qj+ItQiqfQH7rJKDFMAMCchyFHX8jrhG6Oi3WUsoo+zK+YhaQjkMoFLzeSba9gvl+u6XKowPYvR0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:49 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:49 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 8/8] ocfs2: use the bucket accessor when restoring xattr search
Date: Sat,  5 Dec 2026 13:38:59 +0530
Message-ID: <95453273b8daef1fb36dbdf2c6079decba4619e5.1796456441.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796456441.git.siddh.raman.pant@oracle.com>
References: <cover.1796456441.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0001.apcprd06.prod.outlook.com
 (2603:1096:4:186::21) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|PH7PR10MB6967:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e92933b-88ba-458f-e6ff-08df52a7222b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	kYz73mRj58O504XYvui6Jb/DTe4oxrBGX2fWmiEPCxNGuETcVBqGXjKHqVHkIfo52a3fH5MFvcByHuGIgWcOSH5vwPxOpRlcuf7Y3OlAXDcg2xKzh8W4TVqEXi5i5M52PUL2VKijExxbeJbg9OwWOBG5qC3gTbn8HUTN7kmCcRCiDJx+neEe4z1hRSHQqpJ9CCAwikvvJ/kG64/w5jdABBXBxION0w+EGNVxanAmJDi/K1G6x+wRlM1gUDSrj/t+3v5MOTFGJZtgRKUaMTxVQM3GGFalhiZrA6nn6n4PNfi+EcR4ieEYph96NDq2+fqLltG2GmxHsOUaJc5XdZHyHg+9ONEP5QU1IR5AyZ/diZNyHVFXga5ArbAg+7gWNcbYRZ4e7EgENM7t7ckQ/zEJoOiCiCj8JqDrUUm2cksxHUDqb0AidJaicgQYEL3oulWDsAdrmvQbS5VJUhzb7PRFRF9pLiDICXyckyVB9tk7m1eg0cPOFuUzKTDfxECTJ4+1XK95cQqIQikens8VRDGPWO9SU/jq8FEgLODtCNS4fDHGOGzOHVm+s41qD71jU/Du4bt79sxwBKfc4vdu67LG3QXhw2A9aiYZNzL2WZbdYo19xTUmeym4Ooue9LIPo4SmESQkPS6toGs5pF72I96mwXSYnaOmAdAfFqQaWvWSCIs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cj1TGu7rIkspxkjJLuPlxfT5SlrAnGQQ7jCAfGUFX3DccQZhwBySSGDX1CRr?=
 =?us-ascii?Q?ly7pEZNk6Gv6osKK8ahgXqFlCsYY9jiFOWcsf38d2EvfgsYVykklpBP5arXh?=
 =?us-ascii?Q?uQFMZJ2e5VNGw8GOsi3sbz7NKY3YIASzRuQHPdeRP1Pj00PiZkeyRhwWlV0o?=
 =?us-ascii?Q?zOZTgFTZKGRw+7Thu9r6W/HG7HlQdGn2E8BYQ+Ng4wV5Lf2W31rApXxcAuGx?=
 =?us-ascii?Q?FYoqZBH9Xu78B4KoqbpohNfSYb363LipAfadK9mJvm5GwnGn6B/j/puAH4oW?=
 =?us-ascii?Q?GgjsilmozxQbe+5z/ndtc4pmjH+quF/lPoQLnSPouHxNxY/27UtRCK8v2EuY?=
 =?us-ascii?Q?qVZx/M4dZYCdbyjKIm5ilMb0ik9zpPFc7Slf6mP/aJDjO6onOmVG0ObgiD9e?=
 =?us-ascii?Q?KyEYy37J+ttHSdX3zUpdN5O6TbXB+byGMYeVdfrY8B7noyDy2gAwA1SOZKwJ?=
 =?us-ascii?Q?S6HD2mFOcJYkbQc3Yoteo7Cr5wVhVemY3KniwLH53kOdzxCf2ypG0U+/hbk9?=
 =?us-ascii?Q?aEPtRREZyOI8Zayl3opkpb1zwEjDy3URYdsyIi/Dq4aipGq0EAKVk5bWU3QW?=
 =?us-ascii?Q?rBS5sV59LtHK5HN3Z+K/9hFsORG7UWF3CFwp4D+IqkT1Ld05WCdwVD5a2Y5I?=
 =?us-ascii?Q?crw3HyqmpDwEM+i17FxwypMVc/D35n2WPw+nSKBz6ncF64dbmlFOWpdItzrk?=
 =?us-ascii?Q?fYSosbqQgzNoyBTy5QhkDhWCHJwhbQl38FiQbPpri3GgszjTUrYmbpwYs0eW?=
 =?us-ascii?Q?rYqNU+uQ17X3Rd70CZsDj0tcyYl37nn5iYZglOzpahIYkdVT5BFI/fZn/j0K?=
 =?us-ascii?Q?c0uhZINuRAftUa6ApijE/mGbgstDVrhK992g1ByREA280UhOEOgDZJSW+Brn?=
 =?us-ascii?Q?fC6P5BGEQKgtz5aIv4gUcjoVYm+I8t4qKorFK3CsovQX4MDs6UDyN0SV6GVV?=
 =?us-ascii?Q?p2Ran+JRmdu0bLSzJJqCUq83Jm8c6gGQJdYVCR7+AVyN1B56ZuitM0kj/IEP?=
 =?us-ascii?Q?A5uLD30Uw5bwGklSeSiASjuMlKseEw2YGzx0bPPkL3c8LO7inMvzRHiAEUCZ?=
 =?us-ascii?Q?qTLuOO/OlbT8zGyhSw6blZTIe5YjgL2Vqff8dfmgAS8LPYG5KceIALH15RMp?=
 =?us-ascii?Q?uRXuiP+sEhUC5e31FzFuiKOgveYTKmb0o8nFOJgJgNTMvdwFtztmTg5nD7OS?=
 =?us-ascii?Q?E/Aw9LorrEGawMKZcW2+wEiF1RyeMMs+CDhNmlgymiS3eLKwsh/koGbjZ713?=
 =?us-ascii?Q?NTWmc3NxLKLL6bbH0AEwZYmJd+JalldmHe8kY27n3BhYmYan+l7G+E208IXQ?=
 =?us-ascii?Q?xI/VuzzCN978LmA178epsgV3qwQ/SC2VA0WMv/ktExgyyMePAIJT0OBS4bv3?=
 =?us-ascii?Q?Uv/PAEol4vmfPGqTrE9xdFjWiXDoO4khnPEPaXlVaG/dKcuBjcMKg4gzxFVs?=
 =?us-ascii?Q?JBDIz7NAj/gpoWff+k5X4rBXZ3UgX0LLIWYiXDCc6l+fxj6vubJa+4wN9yOa?=
 =?us-ascii?Q?mJwi4bwHhnzhZfcxCbg6g0QZosAXGGvSbOBIpm3vXvxnKTxtMC2YykSDlN1q?=
 =?us-ascii?Q?rOjseBGp98EDKQCyfjXmPhRYqC4RnYw4z2fdyHZDBSBiN9RYLWvH7shH+0s9?=
 =?us-ascii?Q?yuRxYviyyGK/Vu6u2L8qB6cXoGtvxlsKe3BZQSHRoy2Pmk1IQseSEcuSsZFd?=
 =?us-ascii?Q?6oGjICmybH0xTZ7Fd1Ad0sf6lmoRz7xMX/WHJnwVuv6rKbNEwCInbUSU6Eko?=
 =?us-ascii?Q?dHmsN+FTAsnEivJTONHJkuIXpYzk0cJurTZNvTln5R8aYzgOSGXE5rIJalEo?=
X-MS-Exchange-AntiSpam-MessageData-1: YYwHpmpbuYOoGLOoe8F4gckoPbl+qlMWdIc=
X-Exchange-RoutingPolicyChecked:
	C8DRAHEu/wC/ysnNC+kkJEfecUV/9JkLxQbckuU+W9uGZ2fcF42V1iTl5wqJEKHZwcI1ru+0Nnzaw0v503Ui265lY8PwwgFLaaWSMmi8TkX/dfuHEGL3+bEcGoH9nNSNVDvbQJ0TKwNdR4v8C6FD7lVY8iXk07tBlaoVSWhD935fQtENIVUH6wWxGN8SPEqXaZlIPi5EjCNDFkS686ui6cmYnDoJAgJPyK97Wen0r1q33JdPOAKKUAVCUPP1NJHDjFK8fo/LAbKZCOnfMBBBLOeKISxWKfAjpQ4BJ5/uOMyOv8AVgnQIHbDGlAXAM5z3IE5dVkJrJBez5uUnbC6FVg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	zYw/+ferou9lMNgmttXTTsY/TuHhun3nHRYUvz4fl7azXS0UQCOmxK0MWWVZk3cvnQGGLHCrZjpX14ua7WRJSNm8eMhoNop11os7Jk/MPZgcPgs/BOfIYZNAqHGF1brOILnXp62JwYM9wNcRGKIULme6tlSFhhyFq5RQHYR8ofXiJ7XQu2F0+Vczl8UyA6/9FqdAVvRo2KwPFGEFXwXUjyEa0O11mzwCTPaC4KsG1bNjLeGrtSECIoklikvSX2Im08bpetEK9K9QmXNl/nUBv/oDk6cgrACePEODCNm7sRmxHdUwlRxawdj1PMq/xnRNCLSwVhJ1Ezp30dPq5IvJI1jJK44t0Khp+bbIkLGgfT60vBR3HpKBRHOwUPSoWlJ3S0PwEsi6ZETCqZWWVZYeg84BzLg2V0uiQL0jwPNOd/8bihAnKHDsNmsOL62zmg46t4SaOZhZ0UoYNrSGd2lcfPic3d1+xgUBRmmlEp1iMVVxJzMmkYLYAVGNVIPqT4R8k6ySoWeoJEexGTCBUVDZW9JFWoTVujiyvOPNQh+SrV8OQyCVADM2RgHk3ATNP/NzjKoVZDWAeM9jQf0JNr5HuFA350KrxmO3kV+xb2Du8NE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e92933b-88ba-458f-e6ff-08df52a7222b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:49.7145
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f4xUhrFK3CGeuisnjHpEVPb+Zo3d0+UET1aa4r0RCUwejNk04Ac/JaZP4+4OdNwpYgciiJBQxT8Sk4NWPsRLf49cQdlOjFV6Q7Voaq1jOgk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 suspectscore=0
 bulkscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b13c6d1 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=hFZ8nodPW6Hbl2LkvtAA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: Do5j5S1gPStrS1csG8P6Ozz_nlkgXhN5
X-Proofpoint-GUID: Do5j5S1gPStrS1csG8P6Ozz_nlkgXhN5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfXyPV2DAnDUmwl
 xfK8JcSRN/4pRr3dj/ySdhLXKzdyg8izTNU+nWzZjLQmiUv2d9cclvmnZkgW8Jazs7/ZxaHMfam
 M8DM2PzASh+lB0LkSbhOtA1zXEx+ky2vufwp5WL/Ow4OMv46hQVp5DwP4aIZ6smpPeQpkfqaIPx
 lJW0WP9bIGSseyKQU+QH20Almrul3qalK3RIDo1nrSBxGIaARKGSl6qDpUZFHxcL5ME73p/HlPI
 MNWTvDiap0s9iO9hb69t9btZfwPno7ZAmstIOHFVltos9Y54JmxlO0ntMduXEM/6boWBphrFIi1
 1gGpys1qVSbn+XJUYsYUL3xdl5ReLSWvHolVoZitoX7BqXdAkZyrlfLBIg1ZRQJpJiDHIOpkiQr
 lpKW63C1ducyrRtOO3uAm53sWvMZMPKw9So/6vyRmS48powJr6a81HOWAfVFOAx15k7yEp1DCW3
 R4EUzEXWPDX5kZEFHPgQoeLdp/S1njFhpxaO70o0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX+4RmK2RRYNy5
 JMEP8vJxsvkCwGWakuaFKujXKFn/0xd5/41eArmRaCmH0BRC6TaMVkBs6FhaDHPDT1ymPn3mS8A
 66CiUve82004m1pSRqdERgdb4ERtwRTsVO6eqltVBFPIL+qvgJPm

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

But less powerful AI models can trip on this code and complain about
an OOB access because the context around the call path was missed.
The review treated xs->end as the end of the whole bucket, even
though it marks only the end of the first buffer.

So let's resolve the offset with ocfs2_xattr_bucket_get_name_value()
and select the corresponding buffer, matching the other bucket lookup
paths which also operate under the same guarantee.

When both names are empty and the namespaces match, skip the buffer
lookup. The old memcmp() read zero bytes even when an empty pair
pointed just past the last buffer.

Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2ea5a3c036bf..66a5d7f9f6cf 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4815,16 +4815,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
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

