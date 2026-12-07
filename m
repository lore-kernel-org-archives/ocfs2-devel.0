Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639407;
	b=i+zd5DRUCqmywizpnwS74i5UYyBr7+ztIqZUqHaPajaxuSo99N0WI+UlBZwEyOpVEkOK
	 Op2x7l1hhrXNq+szC18FM1eygIGngf877L/qafYQK15vzWrrkg6nHK+6jVPqNr9WRI15E
	 wXTCp24uCKxltpZ6EpfhlhTkXtyLxol1+OZqq+JIx/w40ExGr+gIo7sljDN9tAwudzHnN
	 yZ5VldqzEBKQScTOt6sLCa+/L+AQkUc7xch1GEKd4SqlHJBfNK6lWoI7bbvyHqLJtmXc5
	 zQL+1z6FzWb38f1YnEmACvLDtKrgamJWJ/RTJWy7N5DO6lP/3ngPhHdnyibBDkboQsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639407;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=q7YyUDl5AtiqEFw13PYuNkoeJXFugYzn4V0eIrHh7V4=;
	b=hVABUvpPBOTRdhHYGfaPut62Sv6PQ1tTw1/mfXD0Nl49Jk1WryqVLWbrLoLWUDC8FO+R
	 V/IO6Rbbzc1LzlYajQJz5OSRsqu4RqN5aK06TpjkOTQmRQETE7ULkXBACFnUVqQ/rc/v/
	 4lgXtkePj5FXslUIFSWdWs8B+bcXpqMrkW0n/uqcpvNJcySEaIhpS0MJekfaI2W7iWvTG
	 sMLp8SoK9LI2njBu65hqc35nys0mMDAsMZ4diLKf8fgiL/yj/+Kd8xn36mzc9Kl1beGKl
	 eF8LwWLcZMkvClgk5hrKxZdR1+UMML6oDpD/qqsfebNi3Pdncfdh2j/O1HTf+7JIssw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=RYMIyPYr;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ByUXQKYx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FB6606A33A
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FB6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=RYMIyPYr;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ByUXQKYx
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73VWtx4131468;
	Mon, 7 Dec 2026 10:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=q7YyUDl5AtiqEFw13PYuNkoeJXFugYzn4V0eIrHh7V4=; b=
	RYMIyPYrDfOAmZHhKmZrGqdVZk1P+KmpMRYLJt1HpSA0hxvJuMJtqAXDhoHofxah
	u1NmH1cSBeQrPi//iwPgs/ikAbRp9oDeA9pc/Y1Mayg6G5i2H9nllleXeUTS3x2X
	SihwwvT+4kEsQobYJS9u8gNFGU9QFfapzj+H6fKcGSD6P0CIVxIZ0Hfm3d/0GHmR
	KcffTeHjzMXGUiU/bf6WUViahBYRpzhoqVaAtlybc+zMyTlcCw2bHBw43Wui/jTX
	FnKqR6gxMToD0NasMFoOgpud4NYKypaJdMKM8P2Fz2/vu+jzAVC6zaMz7DQdtvgu
	//qr1bjNTJ1rzGQrFERQWQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcb5r1fdq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:59 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOtDh3768241;
	Mon, 7 Dec 2026 10:29:58 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011059.outbound.protection.outlook.com [52.101.57.59])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtugrdb9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:58 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BkjBd9fZkSckq1ebRP2X+CuIT/GEnu+eTj2m+v2XCAUzadm7oHOuMnHP03vepcP4RHbVRYwen0353/LaSZ0SfZI4ARhaJUykPHXi7iqHpld+bUZw5Li09TPEH3a5aN3GGTEanA9ZWbpO9t3C9As8pPlFVhT+rQEgYMpKMLDcoYixCknWqJ1DsSKV2wq9wVeUVIphPOM8GOIxUFYFXyZK3xd1EGSRI8TG+wlPAqYyUw7KLBY5dZGgPPahDoQTsRINS8Unpdp9gKd0YImJMJs/IX+CMpFXNOm/j8+IfsKKMuzJ3y9zt43pR3jjfKi/iuaQGyiUO7QVPynWKyOVBv2Wnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q7YyUDl5AtiqEFw13PYuNkoeJXFugYzn4V0eIrHh7V4=;
 b=WL40DXaI/A0mcwbud7AUXBEVPRLwe2ZSfFL2NtAb32cwb4sCXvrpxcIlOWBh/dYSvpV5Ujpk+DQ/ru1H3zqCp5Oq+RsTjWGwdO3LmdhRmr6srhmJWxgb860B8zahDNqnWoZlZTUgV6OSh2VxwfogtTgSVCqEFJqf40Ka6Ju1Og/QLCpGoEcRN8oyzXhA/qS8rU1vCZfGTv5r6PA2H4WUTwFo1c3sGVn8i6ShyYO3NUvUlDqn0wTwDtYfRVXHZGxK+0F8QOECRmHdNs4gr0zSKoCUjj1YcbzpRoYSX0AoFW1HycWeyTBDcW79PG8O5VOLdiVk/xnt1kuyToQtLZMU9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q7YyUDl5AtiqEFw13PYuNkoeJXFugYzn4V0eIrHh7V4=;
 b=ByUXQKYxzJmTjPraSr2U9Xqf32QMGs/JZuxZBHIPkvi85EnpNZQ+uLK5EoOsXJmagV6AGA6HaZSQd2DDY1Uymnzoa+kOqngotxL5R5GkW3nUCTrNjQrWdjvOPZ++Z2NqGGBSGsL9NO//nqg+eSDDKG4uXKLdlbRD6+f6IOYQ7fM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:56 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:56 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 10/12] ocfs2: copy all xattr names and values when converting a block
Date: Mon,  7 Dec 2026 15:58:54 +0530
Message-ID: <8237025e761a0c860ecf49574c6ec743352a34a5.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0040.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::14) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0f82f8d8-d2f6-49ae-e02b-08df544d09b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	9IrT5YEo6FGYAN6ngS7KfA1Q6qEX3AWBYOFGe3KXB4ZWypmoqzPJVwAK24ncNgdfbzvJ+aZA524XdHQzpsnOgZeDcVPSDusAWm4F44CzPFkDayX2ZSHw4iHKz4WnVYYuO7jJLbNL1ZhVWv5rrKxoZjqvtnPmX1g5F0Ch70SzS6IRTalorhLn7TzobQ1Vo3QvgA72QWP017sYKI0fAhXT2FrAbXIlG8wiTcCmd/X9ony0TV/KM/aoS45Xd7jyz7aHJrFPGotLa2u4f7i53UNfK+Fb2AfV3FFIy+FMh+/nF8IQLSn99iGbL2OQcyNHIjvELoOOim7SO2UzIoR1yALC+JmRv2mnx7i8D55SkODC9Ynkac8yWrK40XLJdgb5SW5CzLFJQXgz4BfJPHNJuwSE61jbQ7tAOtMFs7o/cvm8w6jM9q+mSPBgiaG6gOlT6yGLNpccYAICWvbwG/SbC0xBQw4kDJzXo6shdUxCLkZpJaZKjJACWAqx+/ztACCSnzBKl7jTHZ6BiW0r4NQNy4ZO/26W6qbTB5S8SfTlPp9bivg4zB9vYQP4Oesr30pHVNPRHLuj7XM1yS1EzfLLhhrEhZXU7+0g+3slOTy1uuIfnG9L6DQC2wJrH6XWW2ukoPSUfqsDMXZ8Z9CJ2KKJwqZjfxEtU3gj288mWCeaFEkiegE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JD4WJzJiT6jGhcU4HDI0glwMoNHFNcpwmWuwg0FhcSRsdRYFWKt04rPZne2B?=
 =?us-ascii?Q?WkgNTonRJFkHSk+yaTiEe9pqqv9jkRUggkCJk+fxsSd65BeykZJnCtwVXIkC?=
 =?us-ascii?Q?FBvwxaYZgNGJ0qrXJ7KDSvntG/aNPFqNExHo+OGdEogDlwhjBi2+eZg+ftHd?=
 =?us-ascii?Q?r2aLF7AQuEQo1TNWOoSmd9gxTcgVHHKNPvmuaSMh22qflRoxpy7BLs80zJw0?=
 =?us-ascii?Q?k+tWmX3HhyNl9kpZDxVLzKKCHveGT8vG+GNu7mJ3K3AAYic1I2qr7x/XUaSQ?=
 =?us-ascii?Q?LP1wVD+I6d0jFQ6SJvKsOuZLHx6JvktR/hNahY38Tmo6W1T8n/LcwlvDqASW?=
 =?us-ascii?Q?r3DLUHo7GKk+wfZ8JXBSGC3APS4um239LhZO+ccHiivDwSRG+SJE6WGt7WU1?=
 =?us-ascii?Q?oNNucAbc8K5fWN6bnPJ13vg+DxNnf68uQej7HNsa5a+3b18fXUEqgBHxEqfj?=
 =?us-ascii?Q?eRUj10uAzpM6PWnWDyCf5hbUsK5ubmlIxhoGwOUKofOU5Xb2sxFK39PKHwbP?=
 =?us-ascii?Q?QDSNhbwTTzBFJlqppTVmAe2EcaslLLgMe5ZISy3QJN0sjXHhqdFrKqjKw5kO?=
 =?us-ascii?Q?gBeNOS8P+oVthN/ZrowtRERLz5yNuXwZlu65W+XwiKXydLvbEz7z1+vOjoIk?=
 =?us-ascii?Q?kyZdH1WePdtV0pOlkdPH3vxm02YxX6rQ2qGOpJdNmcTxM7JUWSpCnsdhDIGq?=
 =?us-ascii?Q?kwMx+JmBg6b1INBE2Pw3RCZ9wxpBdQgJ4xzUpzm71OGwjaN08Uz+LNTswcx4?=
 =?us-ascii?Q?st4/EX0qMdVpE4yNOYjpElR1SsrUgbPVbr5msaN70U/MwjMuLI1UR+a4bor3?=
 =?us-ascii?Q?yX6Ut1Fnr5+eN5wv1ABAYys/S7KM/v7bFYmcyL8b+cCvz4MYYfUnw/w5cu1z?=
 =?us-ascii?Q?2UFp9b/L5lXNdTXLWFxeBqw2ryNjc/z6ITbfvH70wXlOXCXAArd3y8nXGr9Z?=
 =?us-ascii?Q?qOclyO7lqMf3hDjgGi4jYg7uSFtzJF9lUszmNONkBvuHpEmChn66M+tFecLV?=
 =?us-ascii?Q?/q8HOKCAnlmHlW5KIgFzvXPqxsk1jh5k0NoHg634vmO0/6TGApsIepaUKd8Z?=
 =?us-ascii?Q?5eTrcvs/15F4qIU0oIxA9wGKkf8zf+tph+O3lr7sXNJtj5nje6v5VUjVxUCb?=
 =?us-ascii?Q?bgByOcY7UFVJeUMv6WMHWvUfgmBFipkZ72Y93xSGkBtebBqw0zXF3/jMSF89?=
 =?us-ascii?Q?x9GrS1pHjWMb4SvXBHpVzBGk618PSqLCjpYC+4/J5x5rjmAL+fon9JbNXWh6?=
 =?us-ascii?Q?STThlm97NpZXZDhl1Hm/TfXa6LpF4luKvcyRr7t+MoE6rZLjXvG/707bcquG?=
 =?us-ascii?Q?kIlS1AhpAyHVU/mD+BPZqhYp0nGpOjqxxfb/6iSpTCLQ5qkZM4mP4vsVIIqf?=
 =?us-ascii?Q?sXjKK1N2qkbjFA84FjAXBq1t1ONkwvEFwBYnofHGlYxx8HsMuJwkXookdoAa?=
 =?us-ascii?Q?LPoLUJ+rAD+ECPajPQSuVTrVWiQP7VpAazRvyg4Z1ZR628V4mWTxt5DIIiGX?=
 =?us-ascii?Q?jE5A0Cdfmfv2y+0KKaqOjbZ5H6XtA1srbvRQ4IRKUt1MCUOg8/KPvI+jgLPE?=
 =?us-ascii?Q?KAT1IcgKw//EEnFwToi0gg6JqZ8SrCOMYptKNpTxcDGItBn9DGnJEnaCWO9a?=
 =?us-ascii?Q?yAZVoUSwXtH3QiqorGl4KmppjTUzxfeepl37HNpHpaZwfyza56vPzfuAX6av?=
 =?us-ascii?Q?LSYoMDvemlEAWngvwv9ur2QgFkrJX4yg6qjimtEIzfU4fR4oRfIq5gYjyNwW?=
 =?us-ascii?Q?OXknaaZfTlqVvSzZxjzFg9t0LCwffikoVN2qinqM6EQaWQyiAIOdAepqg2fC?=
X-MS-Exchange-AntiSpam-MessageData-1: Ylfw6UhjMx4zN45h+69LyNn8Hfl6PtwqTf8=
X-Exchange-RoutingPolicyChecked:
	VWsQ9TQ/er7wpJR7wz+EKHoRu2AX07Cq6e1HzuXtPqxXKZBC/SU2pkr2Kv400E/+UNqtW+/Jd2NKaEWvTRVSb4Jp9eN9xFlevuwyjz8qyDFOGM8T1IaXVmSrK3IRoo/zX/3Tdf9ml36JXCCRXjYvOJikvF0rFIHIBuge7rsMnaqF3+Sh/7LBPL0Sjc/H+jbG62gj8Zl0YPzZM/KRVjCVwRRwc2n61HDSvW+vlZ/pteAshxyISkpxZ+XXv6mFXlzmp7a1uf95e+fpRQaH6gWM1lc/35ZPs+sAY7N2zWoWmbAq1BRdYMsnb7n/Yhvlm5WnVfeNrNBHumzxJuaHduBQLg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	jTbYRstYCIudZTPpueII4aHPCWosd4T1mhMSH0xR88k6mY+awitZegX+fmB0CQCwee2oIT/pKmnRPp4Sz1RMzHqfAETQqpNuNYjsdREuRyOa3DZPoOQ5n7QOiyho34YgrVKfbwFrurVcmwakMCPuK59Y03zgJc/ypDWz0eddQ2qWrVpVQM6NkygWjQJyiRrEEBwrXD4NZi26zK4RJhamvIXX1jUm5wXEhQ4L0L10pUAtSmCUzZ1D44o7tAa7OiOSw+G7redSifZCdI7gjzlPB7QnLL/sQtH7T0fot91y73y0x3R4O3gGECdRwIGFztYVSHTkx9nFTY1cQBdgwcuYfXOyf0ds4NCL3wH8OaTtjFPPkmOe4yfeqzlycDf9IygMS199lHgi4cTCsC10nIB15SqTFcisWG8HSjo44qQ9PlXSFRZRJ/Ca6a5QKHPvbo1SufgNEtBuv8N/SFRFGpxSFsXZdXLlbp2oSQXb2lCyqXbysn3yKRaFKaXp6eH2OouFl33gExop58GppT+a6ZrkaJ0bbJ8lrTIkkBdetx51PFD5dwa8+KsxwbBCB9ZDP0KUmKgXp4n3FI76Fh2YjgBidWTAbEQao+obUG33fRyU67Y=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f82f8d8-d2f6-49ae-e02b-08df544d09b4
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:56.5409
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cTOs4kd8WVmKi00HtL/gPqNjmQVoti3vD72HhnSCfW2jewiGZYKNXjRmHc6Nan39LPCzQno9TmpRq6/IN2G5Xi7Bwf9XasZzfJzYl2Hm1n0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 mlxlogscore=999 bulkscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX6mcFwxBCkKsC
 YmQ7Ph0HGw6lIXiCe6wlGJRHXMCNU/17fuPezFK61R9X1VYmduANPpL5VEbkMCmhC+kb2zXb4hk
 55DoP0FlNtrUY0UD6Wjw2gOt6UubxSh/3Hg4LGIlpiWMlCIwqp0I240twb2h6j/IosjOfQZGuMm
 BXZlgGELL/QU85ZNBbgyLLZCoW3tErwnPw4kQuEsQ4vu5/+SWe774svRI06dmPElauxAF/t6Esz
 nHynwN1BDr3mx2PxLiJhBCTqQUTyYCMXBz5c1AtQIDap6IDm6UxXf7iB6yx5HslVS4IOarooSDI
 m2mArtmHG6K3hgQNejnJCnd+qixkk7mkU1JwMY5p27kDlEsJXNZHMLRZknkVAo5vtb6x2yfIESC
 pAbZrrT4faupcPWGiaQ5nVi0HqcQhtHxQQmtxaONo76f8PGD/yPDZJAkM1bD41YjuG4G6IQ5ill
 Vx7OizQknsTxk0/6NMX+lplNx6O+GDe9dYFHTbnM=
X-Proofpoint-GUID: e6FW67RlMGYH7Vo-z_6h68LSFS5Qvf6d
X-Authority-Analysis: v=2.4 cv=e4WT2qp/ c=1 sm=1 tr=0 ts=6b168aa7 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8 a=KAyOUqT1Vkeu5F-3sKEA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: e6FW67RlMGYH7Vo-z_6h68LSFS5Qvf6d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXzZCJbM3peeeM
 NMaq/bkLc9Yo2sbrrdkVkRl21mSoh+pUOXkqzsb9Si85rSHCAf62NNgTZ1KMBufFv7P/pYtVuGF
 ft0gHvzAf3NGnz9pH+zsxhRiKWPBB78GCi92ZCnIOIfeBIw1PVwO

ocfs2_cp_xattr_block_to_bucket() starts copying names and values at
the offset in the last entry. Resizing an earlier xattr can move its
name and value to a lower offset without changing its position in the
entry array. If the block then fills up, conversion skips those bytes
and the resized attribute can no longer be found.

Find the lowest name offset across all entries, as the block allocator
already does, and copy from there to the end of the block.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index a1c8f56240c0..912b9d7cbc1f 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -2072,11 +2072,10 @@ static int ocfs2_xa_block_can_reuse(struct ocfs2_xa_loc *loc,
 		namevalue_size_xi(xi);
 }
 
-static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+static int ocfs2_xattr_min_offset(struct ocfs2_xattr_header *xh, int free_start)
 {
-	struct ocfs2_xattr_header *xh = loc->xl_header;
 	int i, count = le16_to_cpu(xh->xh_count);
-	int offset, free_start = loc->xl_size;
+	int offset;
 
 	for (i = 0; i < count; i++) {
 		offset = le16_to_cpu(xh->xh_entries[i].xe_name_offset);
@@ -2087,6 +2086,11 @@ static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
 	return free_start;
 }
 
+static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+{
+	return ocfs2_xattr_min_offset(loc->xl_header, loc->xl_size);
+}
+
 static int ocfs2_xa_block_check_space(struct ocfs2_xa_loc *loc,
 				      struct ocfs2_xattr_info *xi)
 {
@@ -4799,7 +4803,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
 	u16 offset, size, off_change;
-	struct ocfs2_xattr_entry *xe;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4816,11 +4819,8 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 		memset(bucket_block(bucket, i), 0, blocksize);
 
 	/*
-	 * An empty block has no names or values to carry over, and the
-	 * xh_entries[count - 1] below would be xh_entries[-1].  Leave the
-	 * bucket empty, but carry over the hash ocfs2_xa_remove_entry() left
-	 * in the block's xh_entries[0] so that the bucket still holds the key
-	 * it is looked up by.
+	 * An empty bucket still needs the hash ocfs2_xa_remove_entry()
+	 * left in the block's first entry.
 	 */
 	if (!count) {
 		xh->xh_num_buckets = cpu_to_le16(1);
@@ -4831,13 +4831,12 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	}
 
 	/*
-	 * Since the xe_name_offset is based on ocfs2_xattr_header,
-	 * there is a offset change corresponding to the change of
-	 * ocfs2_xattr_header's position.
+	 * Resizing an xattr can move its name/value pair below the last
+	 * entry's pair. Copy from the lowest name offset in the block.
 	 */
 	off_change = offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	xe = &xb_xh->xh_entries[count - 1];
-	offset = le16_to_cpu(xe->xe_name_offset) + off_change;
+	offset = ocfs2_xattr_min_offset(xb_xh, blocksize - off_change);
+	offset += off_change;
 	size = blocksize - offset;
 
 	/* copy all the names and values. */
-- 
2.53.0

