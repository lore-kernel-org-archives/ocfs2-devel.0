Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630515;
	b=v+00tdispFi6cPObWhTqQ9Sl6gv5itbiKpZi8up+zjVJlck0+BPf+G/v5bKBeoKSgRv2
	 kWQXJaO3ANKYZmuCkv7bL4/PR+3mIyiIq72BzElHuhUZSKpXEXv877wGgmFvEZTGuPKT4
	 3hNBH53LqlQk5fB16l8XbzbMc09K5ssvie6wVSjKn6gohVyC4HoAP6GtZNc/bKJUpnr/y
	 Eajqa7UlD4kh4K0roPaRnq2/sW5a7ObXNrM9hgbSjRf9wH1xLw7ofeSHV2EK70Qh+xQj+
	 mSIqwI1fdwIVRzENDCdlJKgaA6zs/ejPLhOa/Aa8zgQObKo/VdBJ/BbmG8J0pjxzz0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630515;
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
	bh=ClTv0p3anXdOzVRavUBHVsuaZPvXdxRcSGOSct0I9QI=;
	b=xPftpT6uAzihGTSVJ4LhrC2ShXxyh4KWXgV1Bj4N9uRQWcM6V12yTLaq0EuT3bhzmwCS
	 yfTXXfw+1L2M6kgguHJQoCjbgfGKihqIxT4Ak6sjbnquiHbsjQNQaJHvjfRmgBzlnmbVA
	 D504YDyQUiWBMLGqwLJlwh+PmSe7CtXxKvrPyAgLCV5Yxdl1d4lOZXgXuv2z/AA8rBR1h
	 ZtA4fBLdqxwSlzk+Ho8P5fh4vAESI3OfHMMpvMa2OWM4abeBXtgjvAI2qw8lJPf/Wad23
	 Rq09NQ5Z8/nVeeN0kceDYCEErdvJadmXfNBTFHuHS3rj+0NfIbXpTRR0Rn4L6rpEOBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=wuR6BlsB;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ynPNrQy3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF707606A31F;
	Mon,  7 Dec 2026 08:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF707606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=wuR6BlsB;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ynPNrQy3
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71vlKS1748680;
	Mon, 7 Dec 2026 08:01:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=ClTv0p3anXdOzVRavUBHVsuaZPvXdxRcSGOSct0I9QI=; b=
	wuR6BlsBbEHgOEeEA3BwDLMj5fPREhlXd7+1W+9tXICF4Zgrzm79Zw6x0v1U3TVi
	DivQaYwunDabvIvA4MfrlUz5MaekzHs+ShetQeEwCNg5TvgCGX0/eP89MUTBEPi4
	oWci7WCo2qNDsTTNt+yH59trpCsfOZzrNqjuo/Gq8QlU5KfYYEHWSeT4axolvElF
	K2oOx44JBsaIvynoaOrOAVu5Q5mDnt9u03HZekWmLsP6NlV5ZB3kQRuiCFbF3o+3
	PAtmJub8UOYdNTo1qim9r3ehtwWzlPY1afPe6YN6ie/pQWkb0xAURQZlT9h8FGpo
	MdjmO8Sv3L0JJX2PBJNUeg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0hbu8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:01:35 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77EWvu3267903;
	Mon, 7 Dec 2026 08:01:35 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010019.outbound.protection.outlook.com [52.101.61.19])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdr83c5pp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:01:35 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I3lWZHjsHuGOxykIopD5G1G1H3Gdn6nInDktHe/BwG2J90KqtxJG/jD7KUiPRSsFguW8e5I10hmQwz1K8TpJ0a5qKWfTxd47GNgOR1SfZiuJ8J2Sm38o2J77uvGboemBkCh0F3mIkD/i0S86m0A5xniK0mzIs0fNZ9AEJIfQTRh7j2xjkbv7+BdbdHQkhvF4+eyVf91jT4wHdHXIsS+9UV1SnTBn2Gnpr7RWmykhV2vqC555Omc016jehAU8A2pfEykZaU0+36X95YOdyFYCGjL3/5FZ0cYnFOFXRFdV0U0MWEZyHsOmhIJFHicOum5U6UvBzDsnw3s8ItQ2BSviWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ClTv0p3anXdOzVRavUBHVsuaZPvXdxRcSGOSct0I9QI=;
 b=w9IdpNC/CUGzqLrJwfsZpHct+S71ajp7sjqF2DK/SYJWpWZtpNskKRoh76GhXBjJP4vy6pRuftwUJ38J+meuNx06QXDuDRW4/3hMGaznuLbLsffv1CTws8ytBpwY4FWcH8sFaC3C/Z2lJh3M/jrP52luN3ri7pZoDvc+IAFkX9aQNcQO24n2JiAk/Wtq9Xbq8FZ8dJwVqS2M9b9PAdfuKaCYWE+uO9Fok9ODG96/DIU/ArkX024RL4hh8h4yTiCAj4+j7Htl8WFgwidlHCQO/WZ7LidcWPKkSOwjSWW0wPfnfv6RNEwSBxS9eMa6vuZ5vdxrapI5Ul/3/ctUqXfeDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ClTv0p3anXdOzVRavUBHVsuaZPvXdxRcSGOSct0I9QI=;
 b=ynPNrQy3OhcoZtelZReOaWmK2Pow3mIC6PMmyC+o7H32yFZKIHuauvEcKfwwrPEDplLBQtwhnjzxt9WfneW/G3e5kE0QjPORrSCOV3aCLKBfrSOjVoPT4y/pM5YgBEw013jL8uqvym2/G6w8pR1VpyMp2l80Uwyh2LKwEPdOweE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:01:33 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:01:33 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 00/12] Sashiko inspired OCFS2 fixes
Date: Mon,  7 Dec 2026 13:31:11 +0530
Message-ID: <cover.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-249784@kernel.org>
References: <sashiko-outbox-249784@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0148.apcprd02.prod.outlook.com (2603:1096:4:c9::9)
 To DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7)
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
X-MS-Office365-Filtering-Correlation-Id: 097e2d10-975e-4c22-99d3-08df54384eec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	pjhsQLFjL9dxoH7FmkjyRyje8CCcRyisignpho0Y9t6WnqXcTkz0ivWqRvigK5zbV7M0ErwgcRx73rsb3L7njVN9xFv+365b5QAse1qr8X/sXaeecbB0pXQoilj+8XXU2NCY32CeL+CqomdSFEyNI7iKkWtnztTQGcrPdYONzvHqBbb/UESOrFBLJvI9RRvc0q2zek4gyHmyBZvC4aGU1lczfriNA8cLsbkfUW3BegOFd2O+lBphESbmgUAc3LTMpf00SM20hH1NlZSvA8d9wWTDUWRX0jsX0Tjv407bC3u0WhrELQjo2mVyXr4u26oCXYt6qZFVMY3nQGzW69/JZVJvfZQI1lfL4oOI6+woTQN4bfHpgDMQFC5VKIxz5yr7lW+SfmKNrV93r/6O23A7B2a4Pz7S/cD1d/7qRKrZ5whr7d9d/7ncPGHu2LX+XntA1RkvgQDUpp/BUacNm5Oi301Rk/lGnAUrquOy4+swqjFcBHXJ76z4tS1EzS2HsMjQE9U9V5bGYRLIkgFSz0r9IgfV8Gs0zDI+FopBWh5svK1ZAmdQZiIZTmhPERdyLtcbvrhs12sqmzZaFB2aMXI9CUGDRp0IAdaR/daiLYzsQOejwGNCNLLpRaFFE5r+Pd6SQGiEdf72FYPstj+uua7KXGbVHTjN6RZ8awwmtudfP+c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PQwMOXHXeyRQlPpSpcfWvK0v0wOQF2pHo6H5B5muGP2hL4+r/z3idUswh4CV?=
 =?us-ascii?Q?VRH6lw6CF71i4bL545X/eERDC/dBXtfwlKXDXSB3swi23ZOZd23Yvqf4txhY?=
 =?us-ascii?Q?WdNJJRrspBn4rYahOErv88CciuQ1I7969NYHuVen0YBvt9s4bZpalcbT4ZhE?=
 =?us-ascii?Q?zTbXU3HvG3NRj94whSa9cdkT6E2U2q3qgGQ4+KKUgDHqr6b6dH/SOtlwXt26?=
 =?us-ascii?Q?24dPFSWSPEXChz7PSGm4AwyrAXhee21rvgiKnBJDU1zmGdNKA7lH6BSjHjsT?=
 =?us-ascii?Q?9iydyX0DkeGFWJ8PqvY7wdvxoUYwEh9dRCbm1yIHmSfRSeEfM1C4Tw6bGH/8?=
 =?us-ascii?Q?RLUvivglunSiwEzhondGJD4y6nKuM1+U18rEWLIfuWlPL8+2RyvSfnjIqP1A?=
 =?us-ascii?Q?bhyxjoAcF2GykiZMXoMHBPE9oGnvoeM8GBLO1LrLHDGE3M7Evd1gk9Rx/TGy?=
 =?us-ascii?Q?DB7MUhJpOYUVlAzGgqWYeJjWtN6yzCd2sbnuOChraDph2YlPajA1S4qEYCuc?=
 =?us-ascii?Q?F13hv2McW0XssIwEb1qFerAdiaZbZ96Dcro+aI3VHhpnRytFZDIVYuqxW/Ep?=
 =?us-ascii?Q?bHreinaWZLpVRZzYNSei3gg4DPL8wWJ2rmexxBk4tUGD/yPEfDZLpdJ3is2J?=
 =?us-ascii?Q?8MWKqx6diHKEZ+Gt6EbCSf1XYo/5sK8GP8+71+H9TcGM6KqjiBdTOXYaoHBB?=
 =?us-ascii?Q?7A1mIZPvmtK+rFvOEmD2SPpwehxDRuJoWHQBfg3M8Dx0tuvbtJado6gIoVWw?=
 =?us-ascii?Q?A3mm412V0XWJ8Gxc6iL6JcodwX9/QL0ui5oljauBBx7iGByjRsT9o3t5FZOM?=
 =?us-ascii?Q?COoF/YOa1f4SXm4jR3IfBqIsgxFZlt8JBXB5lcatJ4s/bXsy5xMN3Jkbb86n?=
 =?us-ascii?Q?USUo12D1dcMOKpq56TnjNOkKam183R30qLZXCFEI2iF8v3I3x2m2wkHS3hIJ?=
 =?us-ascii?Q?KhQ3uQRz3GpTDSkrCxHo74oLhvw4ijgQLHurXObQZUxBCHUigVhwqnn0Dxdh?=
 =?us-ascii?Q?6mkn5Oer0SaBLZ6BVRRVfuxva5/64m6BYoNnMg0CCO0VsTPYKmrvQR29ew8s?=
 =?us-ascii?Q?qIRTFQni3JtebVR1Sozn+Y+dQUucZjM4bm9J+oCg/OgZA5WeKLswAqKOBq5y?=
 =?us-ascii?Q?DFqhWnV6wuhoH36ObnLmWe1pWdtNOtp7wJIsrVys2SVm20p+ilRE2dWJPpfE?=
 =?us-ascii?Q?7YnAw/CRXsjNQnxlA6WZiCGflm0FAmDJ0nAlJ8OL51oNZrl8yHy+dKAoT8ya?=
 =?us-ascii?Q?Oq+19YH3TQgaJGJx8oQlkFBDvTqWZZAA5r664lunHMlwGxeElXm6o6v2R4rg?=
 =?us-ascii?Q?Gi9tAzapsOC6WobN9BpWi2qqCR79InarQGgl/v5hGpe2l2UtEqvHQ404KNHT?=
 =?us-ascii?Q?Z0I3YuVcZT2pnh4FyCkIg3UK3oSZ6yOMyWWmysSZ+LQviH5saS6COTJew7Zo?=
 =?us-ascii?Q?zQMtxBjHcEVYGyIXjnTXOEuCPwQ7cmN9TaWhGoJL0AOQ5k00Uy3IY6cT+TCV?=
 =?us-ascii?Q?3E5yyDjY+QJ0xUos2stcLuJ2MUcPpswVld9RbaEZkwdkHvTaP0FKP9pmf7aX?=
 =?us-ascii?Q?WDG40geT1+4+y7EPgrBTD/GLVF+aKqr4mzA2g207J50LtdWc5bvei0Vv8k+D?=
 =?us-ascii?Q?cRT2dyO5KGtCSMJfBVL6BMq1TwejRhSD5e/wH1/LA44vsG8TFUXLk+8c8ey2?=
 =?us-ascii?Q?L5Jk9gxdYEa7+Kj/aaSohU3qYSgZxyyZt4U2I0678kgCH+/LI2eiwbYbM47J?=
 =?us-ascii?Q?Cq8weBQM01e3YL52Vg2Gef819XzprPUIZ4/cT2AGz4wBihpfzkTLjflNHjNf?=
X-MS-Exchange-AntiSpam-MessageData-1: yx1O0PcTo22xxnjRgUzvC2AtDrujfikz/6k=
X-Exchange-RoutingPolicyChecked:
	GhtpjQ87GdlstexLeeRS6O84C9PCrIqPddXeA7K7dv6tBLD60iJQWOFPedBcN1vqEJ6VEbBfEtSE60TEdSmDlGwXqN8KuhMXAtVp6bWHrqtgY4sKLZBC7dKVgWUBuVAZCRIqd0Aepw5IxzNIc0H+/fQRx9TFdDzOrzt7ZwwxGEDpokP1VEsNgHUildT/h+0ynEnuS6t4aqL4DsZepyWyl87Lh+d248z5TZPziacfkeE/4LStMGxoNn7oektLEO2Ev2sUMlqIPuRRQ90/hYw3nEjOLIrn5+aztNsYHFHMB8MJH5D6Iu5zm/sJZELOYpb0F/TqbVfNPgTEOUZfjIAmbw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Gq/heA2gxchJLi5LSovOBxmdaU+PM/ops9jEd0Ay2B/ENUQBnFAz8zTlvlgsW8IVsplyOKJcOo4ARL2KGvQOgUb7xdmnO4oxv82t6B5cLQ2W4vutrHDAxVlkYMLppHex1/KSoTf8HhRHAj+gXR7J/YEZwa7SkpUGozK/BGhoZ/uJXkgPO5RnL8sPOGWN1lb7TsDCVXc/ANTignWwJ9gUJodphv0jykmassTWbVu9S4T6HkltkKG2ykruxdMXhBURbOjLzJ+V0FnDTUX+InjuWO/5m5LjX4ubyY7ATm++xhiUR2mydJ+rjjsA3AnYK1MURuaT0kQtglCwf7swYXzHmMYwsRVSOLVjDCx7sFn1TzsWPKKsyCvz/XqeRdDDtJurBT1hz5d+k5zbBaMT8kahsBFgK87+z2wNuZg7XD5KNPqm5xhVCEelKETDDwcad6//cUWkO/6g462QnGkk78zn/rYclSgZYGjqBb6/8f0xmPJ7tyAnS5Ge2aTttSLXXd+eFWI/WJ4Uv2yW4luW13QkHZ8Npw5njRAIcNrirQEp9NpJOK1pHfK/dSkgXrvOn6vSyayLvBdirtG95UKkEdU2Zq3+u1fOyRCwePMq/xWdBMQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 097e2d10-975e-4c22-99d3-08df54384eec
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:01:33.0828
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GILFaknaok8iafe+d68zzVw3JYjB2+TmxhEvE5AsZ5smCgw4JXuyfieylnJe62iiOyB06sYwWscdCd6Jga1wz2XVOSFoiKaxlRnD+qsojLw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0 lowpriorityscore=0 mlxscore=0 adultscore=0
 malwarescore=0 phishscore=0 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXyLGIfKkasikw
 oV2xB8aqn9cSW/yGgAI/qdczTbnAky6RrVk6RQvt1b+DNE6BggllhVCJsqiov9BbbPm8jzF7LrD
 S7WPWSk9qILlACG4g2v61QRgwG+U7t5FLtEYJnUR0WMqxbaLy/6l
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b1667df b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=93g_vv35LisAix8cL88A:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-GUID: F2BFgDeU1fAbM-dBnRozxC1E7z9EoI0Q
X-Proofpoint-ORIG-GUID: F2BFgDeU1fAbM-dBnRozxC1E7z9EoI0Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX15/ao+OJwLXG
 bpFLn9v/EaljY+9GP58Jcuk5iBSH5XcN+ghvLy/Gtvmmu9khjAGJ6i0dt2IEam1fHqslcztkZy2
 kzrF1lQelJHVYWthi7LeqykVVhEh+fCzpj8W4gqcg+o0HH3MqLk+BqpzJLy85Af7AZXAdv2/RJt
 AonUysz5u5/lwHlwLubbW8depebZHhJgakrWjlXq6aaNYBmXayBucblxM+Jxt1kpexGc9WW0Ol7
 98mA5FKZJsVmPdqHr7LhL+0QprlY4h8u+mnPQYXw6WBjB7G9oZRxJgG+r2C85mmkADAZNbIdaxi
 nuYXKEH/SeTS/yYGrA1Cz4fMXw1sfFXL3JYeqZD+A4LMGBFmKpYE72KKiV5GWqSpiRUa4gol2CA
 ioViFkpoGrR89gGQtb+lxgROFKd5CYJ+OWW0SqXcSwRt6i8/S721/0eG1m23l+Y2VQQmj9/BfT3
 NQ/mh7ci4kWphNyOXfH7PHr5rrO/yRj841S+eDpw=

Initially had posted the last commit (== v1), but Sashiko review loop
led to a rabbit hole with AI fun.

Thanks,
Siddh

Siddh Raman Pant (12):
  ocfs2: reject local xattrs with both an empty name and an empty value
  ocfs2: reject xattr names that overlap the header or entries
  ocfs2: reject xattr bucket entries that overlap the header
  ocfs2: reject a dinode used as its own xattr block
  ocfs2: check the space used by xattr values and value roots
  ocfs2: validate the extent list in external xattr value roots
  ocfs2: reject invalid short external xattr values
  ocfs2: reject misaligned xattr name offsets
  ocfs2: reject overlapping entries in xattr blocks
  ocfs2: copy all xattr names and values when converting a block
  ocfs2: exclude holes from the xattr bucket's name/value length
  ocfs2: use the bucket accessor when restoring xattr search

 fs/ocfs2/xattr.c | 223 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 170 insertions(+), 53 deletions(-)

-- 
2.53.0

