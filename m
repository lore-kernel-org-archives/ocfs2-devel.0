Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630534;
	b=wYjaFo+eIPFcS5l3q9m5p/V/vqecjHP4nq39UpaE0rrceZa8dGASku0bbOiH4k5gHdTR
	 W87BuycO2uuRryYR0rSJt56Q3/miLkHsEQQ1mRC8NcnZkrw9jXP+sRpcU5r0gj6n9mwcw
	 iTgdhsihY8NSYhJIacp60Ogm0gPcp5apckG/bhURFTCvZZWEWrV1DndhHQmHV9VVcTwwS
	 E8su+IIjnMw4yVHpa3KrXB9ceTC68Vx1AzURT1rkvq23bpLsBg6ArXEkP1jDLtIqTlT/j
	 sBJvn4YGTKfFszuQHxiE35yDrzke1PRz0r4PkeQMSoQNY28Ts+6oed7wjEH5H5NAvIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630534;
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
	bh=4DpaEW4wpQso+PVoWDnNU3Ni8HvmNqmlSlO+rYOvsuA=;
	b=a5KlV9eGT2VR5FSLSik1Jmn1W5fVNo25IhAvevYII0aAD7mpLAH3oKuj93Rc7DAouXeM
	 cbq45gvX93jD7f284VVER0AltIPfdS3JwLh/b/WejxaHduby+hz9AVVqq7bh1ZQirNQaf
	 rmQAPomPGhqt5FnNPozKmXVjUbV49dZSQwlPi4U4vlVLOJIr5LsUXr3UectyIzU6USp4R
	 +CzvFjuC88djns4yagMDa6wx0WvGFS7Vg0LHpHCzE1esa6MzrVGu6I1I4hSypVUknhick
	 AxAgkVba9CtP2/ALX9ZLo6VhZmprl29C4W3cYw1ahAYnkxA7E6aZQrQfLGqyVE5yV2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=UyH9Bd9t;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rOOGnA02;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B325F606A321;
	Mon,  7 Dec 2026 08:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B325F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=UyH9Bd9t;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rOOGnA02
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B72pKGo1837476;
	Mon, 7 Dec 2026 08:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=4DpaEW4wpQso+PVoWDnNU3Ni8HvmNqmlSlO+rYOvsuA=; b=
	UyH9Bd9t0WHwofaZy/3ZyBSgZToXy4A0NFoS73JVtQo26pLg3bUdbe/eojPRO203
	oyERvua3LqDxq3mG/NUFQI7xBMIJzCxa50gmiyVUBKV+IJVHRCAFC4VfAMLwv2cH
	uT/Gwz4KfU1xtwqZf9Ni7+/7oDsLhanCi3sPAzz/qt118mnbvhD7jPnM68vK+eUV
	4tdeNMjXOIle71TDxKXckTnQ3kVEzT64fi88Th1JlbYyxuAArlpVFa/9x7TIMdxX
	90plC1ehTGG87UVAGMO9ZKX2+m5aHgYDvpyvfEwOztaKH2U6nqBTak4zwe7+t/ch
	GMxkgg0VvQs9IxvdDiOcdQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0hbv8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:03 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77St1J2502792;
	Mon, 7 Dec 2026 08:02:03 GMT
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012037.outbound.protection.outlook.com [52.101.53.37])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdrerjuwe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:03 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Htszf1zkqSqAFFw15NhShDFAknkr788aIvYLLo/EosdMI0yJXkjgDaWQnhYAIcbdUEkpnh2kTKTV5cv1N8p/jq+GQc7fIMZJh0nGMcwPt/W+gYQC1DjY2EOblQPAsAd76uMSmwn0J7YtRJkQ28M3FgB+QACDWm1hGIlBgKxKN9cd/iDLXk9SbsHhAVRA29ICGQRSYmnoGPnJ4b1MNzwXc+HhaaFN1TyP2K2juetCHxy6H55TWgPVMIO/qPzIeCWKWWztb3FxaIO+MfF9DC5cJ8wugjIohavN+lxAVfZQy3V/UO+KaGSUp94aPKB3zF6c/iMfgZuoSyZJe4IqQ0qQlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4DpaEW4wpQso+PVoWDnNU3Ni8HvmNqmlSlO+rYOvsuA=;
 b=JZnk49oCfx4C8YIa/5vW7aACjZORSEw08A6qaFeX8RPPKzM17GgpOvmOPyaLMlKVMqU9YUXaFom+ChkKarhF2/YQFc/23/TVxGKec965rf5GnAoEwaXTJVCXELry0IYvyy1caLK9E+NAZEJfxPTeQLvoMCMTNMnwjp6MGb3UOYsAqHpHjg30Li8C2apSwfj7SGh/Yl+cedNJKZ5Gxb3OAwb55a0PBJ28y/E6VODuoGMHCXaFF7PRN7ckVzjrQIwkgM8ENxByYDs3J6QaeY11cfiAiarcP+bXGOh2C2MZgL5Lh7g1D4rvgGD5XSCDGHJDoSB6vuVmHxr8qj+3Qjh9LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4DpaEW4wpQso+PVoWDnNU3Ni8HvmNqmlSlO+rYOvsuA=;
 b=rOOGnA02Lyd+mCn//naiuXskjfTmfW68TNfuDKLekG4WTa7rOHnhdQNu8Y6FYtSFip2BtnJ5FfX5DDObg3EPqcqL0zi924RfYN6Gooo9UOrKD8KCCFh4XH/IdXYGOv0Ud9b3wiri9X+/YDDaHjmjAu2Kv+0mGYGWGxlc6dbqxBU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:02:01 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:02:01 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 06/12] ocfs2: validate the extent list in external xattr value roots
Date: Mon,  7 Dec 2026 13:31:17 +0530
Message-ID: <61ac283d9d223decf11e29d738033f558701bfe6.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4PR01CA0073.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26d::11) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0601719e-c20f-4f40-6d21-08df54385ffc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261026135527099003|261026140227099003|261026121527099003|261026130827099003|261022115727099003|261022113327099003|261028144727099003|261022105027099003|261022075727099003|261021133027099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	GVKlBgq3vvf6KM+z3HahBKKiIuTl2eqasBc97tfJ7KhHy9I6GLH8AtBHyc4msMtf1OuO/P9pKtA+kKy9B4xuDm/96zF1YAeaP3cBKuLHlUstXkkhbKc3c4zAtn7cbXBC4hLSB4smebkMJFwHjRyrS2V6BdWDLTcmxRYFM/gMigx/BUniXGVPmWLWY1wXNw1Dodq66mYMbCmfTVGxU7X3RaChHUYfjprcSuLuioCdDYQEza/Og2jUaVLOiWso2eQGeirUdiClG0baWpTdQPBPwDa1Sv9Qn3+BCRI9XirAb9goYkRWMgrCSeLG7g5lJrYEYPbFWuVN9qW8ZgwYQwKSsKcYjoKT/sd8jq2/VF2PYiJ361PLG9ZgWXkhIdIeNHL4dPfJq+zZ+BbIfQG67PdV88lMrAZGd7B6OCsjeMK/LeIY8/J5E01evSnvFQW0soQh90qn0OEZOJeM9YXBrLMa/kIch9JV77YHv2kNZcICoj2lwec9IMMrn3LMXV/Y4eBSCCYzyumrFhq9jZozs+MWEZ0wRJd51VbG7OMuh4GA6y+K0/bzCU3u1JwIh9t1szxHlAPQsFI1P8Wp4LtwGomls5jiRkgRl9oKZwelIY32AD0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261026135527099003)(261026140227099003)(261026121527099003)(261026130827099003)(261022115727099003)(261022113327099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021133027099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o6HyPVH6uXaSTp8Yu5vIEeYJaQezqrcTZbzVVeZarJFtvv/dp0gn8ZvtDmBD?=
 =?us-ascii?Q?FZkOoCJtvT4JONho2tRXFtjdp+7LcZVVt9F4DAE9L9vyixFWnH6iP0dk924Y?=
 =?us-ascii?Q?k5XGsQgg4gAAUcvOlVsJACo6ZOtjOTh+EU+rLTgEEtioswhCwZaTUkoDSJ/6?=
 =?us-ascii?Q?OmxE3q3NcC1O7C/HlePD19qc3G11DfWdMNqxwnARHUjbxT3AavlOu4ltildK?=
 =?us-ascii?Q?rBz5vhg6GTXlEy+uvdhOeU29eLqMdpdDtj9Sm+tk5dO0D29kbK5PvFt/Mo4h?=
 =?us-ascii?Q?bOElZC4yZNDiGKAtoNIU3OHWAd6M6rtveIEiDIxUBBrCWeGC4BTk8/Pcyg6f?=
 =?us-ascii?Q?jveX/4miHVUZ2qISVzNW/ZqzBCGTKBeFcser6HP+H+yT3iBCbORWvZA3muD9?=
 =?us-ascii?Q?yKEHhjzerSnCpXE7bJtNWb/E8EmiEg5MNxUSA1/e8Gu85Bdn2GugEhpa/aQM?=
 =?us-ascii?Q?igRzhlZ5LngTMsok2e80T5yHtz9PlbU3yibQt0rUWd/CXpXRToMnrJhEhLoX?=
 =?us-ascii?Q?DrH4P98RbavHjJoVTpEh2rILpJ/cDnidNNQkF4AJ/MLSfEEv7RLMs2LAJSYU?=
 =?us-ascii?Q?UIlGFEsUmrRk4PK8ayPO2Gjb4sAuNVxNqL8eMHkVA4PkMVo0mIzj3Sx3Lw15?=
 =?us-ascii?Q?nArTDSiBA+qXA/zDC8fjwrJ7ITdDDN/KGQcYfUwoxxJ9OUW+d4oHQxFXKXnC?=
 =?us-ascii?Q?PnZMRj4HBjFTV4I4paPHnu4slwgAuboKzriEdpcMrC4MOIG7+cn9z7dU6ZgH?=
 =?us-ascii?Q?Ljib1AlW2f/bRUFPNf9jJfDoKum/qUpfZss7aWyo/Xj0iESA7EE8VImC1g3r?=
 =?us-ascii?Q?XnqEDchwA2yZrwN5GPLTo0A3h8t/ktOk3CdEh83sYa2+e7if/LJZYa2MEfPp?=
 =?us-ascii?Q?xClMv//qcOb5XVc9xAnETPn6L9zxtFZ2X/dXQJVtWiMkcV+7oNq6t0+id/4z?=
 =?us-ascii?Q?EoYJHTPXfhYX6lqgx/IkYBqhO5KLZyAU3gCIRjCnKz3cyiWpqdKq+0d92ct+?=
 =?us-ascii?Q?c/nZt0MjbS7jOyeXSh4AK3Xa581xQwRs3k5shu65RXuy/01ksohwwfXp2M9/?=
 =?us-ascii?Q?/FEGvZ73zle8MB+8Rj+Uv1PR8Z6L6UcYqchPtAmcoSs52yrUjtE66HFZx+mi?=
 =?us-ascii?Q?LnO0LZFs+/QkyTa0f+boQUgx+Tf+SczQB0/HEiijFfhi00I6OttJ5cFYhgn0?=
 =?us-ascii?Q?jM9JCM8VAHSFt+IOvz0Z22Qh5i+vjHaZb9BsvKokbReRgEqaSaVpKTg2dHPE?=
 =?us-ascii?Q?NDBivbACPv452W07XXZCBlOEaewPvd9lK7UH6wfb4k6oX1D6ZYVIjeTCt5lM?=
 =?us-ascii?Q?XboYCosZ3mmyFSpqsp5dQBCxGznrRk1CvcUd7Zt1+qoD2zrx7v7Z0g2jk2sf?=
 =?us-ascii?Q?bnECL2Wj1hetrGvfGA7/pUVeMFSR3jGwaVcw9kr0kTTN6qBKelBI0ddeIRPh?=
 =?us-ascii?Q?oTarN4DAyF4CWt1FUHvt/mmi+2oyqot8uJdFfKk0zgilSxL/Tr3P1RTcgMoy?=
 =?us-ascii?Q?2CQ6ws4Wa2A58SB+Vk4R95JQY0ZNrJ82BXtHcGAeG/9DtkwQK83ZgBe4Z7S/?=
 =?us-ascii?Q?kg6SYpUbtFZ9EaBXyxXoeX1tEmvD3JGeHMk5PusvML7WY/K4QN3CNBZxgwVu?=
 =?us-ascii?Q?oMdxezXIJfdITELHDlz/MYgcuC0j9rdGohlLOsxTjhI+eT8TRWE9RorTjxQr?=
 =?us-ascii?Q?Mk6hq7v1ydXZZZD6Q6vpeX+ldJ2sPCB+JLML2hLaVXFrivkaq8KT2opbqObE?=
 =?us-ascii?Q?AiW49urfkz5HBkZKMmATMvOsM1f2JYddqs01tdRkwu8Mj6fjYRm5SlI04ziR?=
X-MS-Exchange-AntiSpam-MessageData-1: l654eOM3KWJjQDMIwxGcAOe5we5wM8tq7B8=
X-Exchange-RoutingPolicyChecked:
	VkICmjnlnH2vxCQtETDnwlkq6NuYkBQVdpgQtwqoKniqdyJLGPf5SZZLYl9QMu59CD6bM0tVMI2+EQ/6aYAdC/wBfQA9Ojjf2RiF/jmiOcLHb9YX+t6FVJQqYDPgh02LFtXV6XAbD/t8zyYUCgudqjbPY2gfhNvoqJKDHgEwjfYaPRL0mIEA0cVs8Gn1mkKgt7G5fKQVqgI/MFJnga73kquVskd5LmmM5BDjdA7x6oqcPBSzcsJ6CaJK6LNeH32TxAWGaIJpimkW79Bhn5xMpF0my08tVGhrmm5JDcfSZg85BfYmGEUBNyQ4cMez5qBZHWJB+JUPwc5KgqeeR+oBxQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	9ti8RsU7qybDdIDlnQ0dkZWrUHzS1ZHMd8p3ITXCxJlrl8/qEDMRvdMoNsD+mAIbxRwggjvDSkKmOJa4HW2ra4ysCj2jg/ss08hbleSeHXd11/IH889Hw0GPLe6dp8Ni6Zm/g589ymIH4Ubdgfu87LWZgab9tD/ZO5c1uKJke50zSL3MfGYSGLQE1usu7KzNYJ1sdZDt+nS9hio+XOxBLpz7viwlsg3ymL1VyrfGG2LWP4SvXxU4mTXtNbKlrNMGQFN/+EqjIaql9/M5RacwQ9DG8DmEVClRLdqWDmsWfjWXqcTW6gRZzmRptgrOpmlwSCToyw0zax6v+2ySJFCpDzmKJFy8r7nI0rQ7hNJcmIMku7+OjwrvH7XIWp19dIgzTPxhIBwNIwbeQfDZfPAXOH7MAEmxzvuI09ASWp7c7/BSo141RJeM4jpnFvopaPsPOEjtXlvgamOnPTedMr2giJOdEqD60mJkXOVOP9p6SkiJ9Ixo9y6vkw3a9lY+or2kloa4YJs9ft8y+G/HfXI8x9ScYvEgeQe33T3/tQbhBMv7DRFnhK4gUvub96+FdPNSNN4nRfxFV7WtwS2ZV5dS98xJpUh88ZtDJJ8ILA2X03Y=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0601719e-c20f-4f40-6d21-08df54385ffc
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:02:01.6972
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5kA3/bVAyncTAp4V55UIvCYKnUuiCbRcEhus8fuVQ4mxfqfUnGDTUrjzwOaKsMfYT9fxhu988B71PEGbbtWDFMbu6NLtbKLybs/Mfc1berQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 malwarescore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 mlxscore=0 suspectscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX5EcLg+X3hFp4
 BTP8CFOLPVLmKEA438vQGLSugQ5g6RXEGG7Ab4gTeRQjFbDYotBde6pbBatBMMZKI56cp6CaIYM
 ykGzBa7vlcfboQVBpLR5jgTHEYWhkFyqY3t7KZPlsTLE1csa0ORk
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b1667fb b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=bHICdil3RpNTQULlkmkA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-GUID: aOnvKSRMn4Un3HKmKwSJHWx8HnyHA013
X-Proofpoint-ORIG-GUID: aOnvKSRMn4Un3HKmKwSJHWx8HnyHA013
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX2vbkowdHvz9C
 QEvm8H10rGwTSDIw+oECQt0Uom/Bf22h1FJi5WUEgEdkKkBJDG4px45S144SrlqbQAOqZkZsPJo
 2GfYEGPdbJHoV+o8PL2iRo/qNIfbJoFhlxMPu3iJ53m40oz6tPqiTyLimBl6ieMtU+uBoSV3T7p
 A3eLl3yAxZU1wpiA8z2Vd3UCfr6PmI3eET3QTInRkTNdKTjaVer6dyq+ARMgdCEm9es1FxfARZm
 M5izpHFz2PNAYs8r6cnn/vHmfcgjBQyUElwfuBo+8qLyIrTFlcwWznsFUhBBMNDA44nl84RDisi
 MDF9vRXYslcOdIlT4hzoQrTxPyZNRZVrOURF93iz/SEA8pHXSXA9O4R3b+aSMiOuzefrvD4LCuN
 uySdUF2/avQW+LR64Gzg7/ifgiaUEA7a9lGGzXJ8czENYZawkn24kPndH64PJBXZXJU8S8e9GQ+
 5R5h5b+kTSyC0dAmKwxmrMV9yfpTnVWqzY/H/tnI=

OCFS2 stores a large extended attribute's value in data clusters.
After the attribute name it stores the root of an extent tree that
locates those clusters. The root has room for one extent record. That
record describes a contiguous run of clusters in a leaf root or points
to a child block in a deeper tree.

The root can fit in its block even when its on-disk counts are wrong.
l_count gives the root's capacity and l_next_free_rec gives the number
of records in use. If the latter exceeds one, getxattr() can scan past
the root looking for a cluster. If one record is in use and l_count
is two, the allocator sees a free slot. Growing the value into a
second, noncontiguous run can then write an extent record past the
root. If the root ends at a block boundary, the write goes beyond the
buffer.

Validate both counts before passing the root to the extent code. The
single slot is in use when the value owns clusters. Check the depth
against the extent path capacity and require an interior root to have
a child record and a pointer to the last leaf block. Inode deletion can
journal a zero-length external value after freeing its clusters, so
accept its empty root with one unused slot.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 64 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2517e5445755..a1de0e570fa4 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -265,6 +265,58 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 	return 0;
 }
 
+static int ocfs2_validate_xattr_value_root(struct super_block *sb, u64 blkno,
+					   struct ocfs2_xattr_entry *xe,
+					   const void *value)
+{
+	struct ocfs2_xattr_value_root xv;
+	u16 count, next_free, depth;
+
+	if (ocfs2_xattr_is_local(xe))
+		return 0;
+
+	/* Name/value pairs need not be aligned for 64-bit accesses. */
+	memcpy(&xv, value, sizeof(xv));
+	count = le16_to_cpu(xv.xr_list.l_count);
+	next_free = le16_to_cpu(xv.xr_list.l_next_free_rec);
+	depth = le16_to_cpu(xv.xr_list.l_tree_depth);
+
+	/**
+	 * OCFS2_XATTR_ROOT_SIZE leaves room for one extent record after
+	 * the header. An empty root keeps that slot available for growth.
+	 * Once clusters are allocated, lookup needs the record to find them.
+	 */
+	if (count != 1 || next_free != !!xv.xr_clusters)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: count %u, next free %u, clusters %u\n",
+				   (unsigned long long)blkno, count, next_free,
+				   le32_to_cpu(xv.xr_clusters));
+
+	/**
+	 * A leaf root maps the data directly. An interior root uses its
+	 * record to point to a child and tracks the rightmost leaf in
+	 * xr_last_eb_blk. The root itself takes one slot in an ocfs2_path.
+	 */
+	if (depth >= OCFS2_MAX_PATH_DEPTH || (depth && !next_free) ||
+	    !!depth != !!xv.xr_last_eb_blk)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: depth %u, last extent block %llu\n",
+				   (unsigned long long)blkno, depth,
+				   (unsigned long long)le64_to_cpu(xv.xr_last_eb_blk));
+
+	/**
+	 * Inode deletion can journal a bucket after truncating an external
+	 * value to zero. The entry still has a root at that point, and
+	 * truncation has already removed all its data extents.
+	 */
+	if (!xe->xe_value_size && xv.xr_clusters)
+		return ocfs2_error(sb,
+				   "Empty external xattr in block %llu has %u clusters\n",
+				   (unsigned long long)blkno,
+				   le32_to_cpu(xv.xr_clusters));
+
+	return 0;
+}
 
 static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
 					     struct ocfs2_xattr_header *xh,
@@ -1160,6 +1212,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
+						      (void *)xh + value_offset);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1281,6 +1338,7 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
+		const void *value;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1307,6 +1365,12 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		value = bucket_block(bucket, block_off) + value_offset;
+		ret = ocfs2_validate_xattr_value_root(sb, blkno + block_off,
+						      xe, value);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.53.0

