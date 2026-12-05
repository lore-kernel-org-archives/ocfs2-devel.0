Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458176;
	b=OS0X28AoIpuViy6MsRy3C02iJFaHk958mOQjtN2HkhcWoPGh6S+oPSm2sKF315wKWWmL
	 gHxaWn1cqLBlk3IMJPA2gqYjl+DBepO7am15d1opWWtJkRema6OkwGX5tz/z8/SffF1co
	 3mn7u9bRlnnqhwWWrm9cQAJHfMlK98Hp/BzJp3Q2tdCnzXtNesYRYPMtpMvEj2l75Is9M
	 iZMU//LKiPPYMHw6pNHj+zRcIVacJiJGOgtzH178Z376G65iYefjP8FAR2y1usB/nBq5P
	 XTqZ8npDCoPQQk1zBbryCkcoHpJCrruhFbP7fDOYR+2BXlzsJifWLykmgPmV56tBmtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458176;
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
	bh=HkLgZEfXU3QqCWaLec+d+mrZC1Co5VOF4EcBGXspY1s=;
	b=m1aRdth83TmWKRj/8Wazi8g4MVg82Ss94lVUJsyOV4jtN1Ai4k31FWu8IzruLUSlTRZs
	 WrdaFZ4zX0eAJw326tsN9w4b0bF11PtFchxSiytPTvwYMrc4ISuKijSrhhxqOKT2H3U06
	 9xjDQHIOiuX67ucWHz5CUqogwON4BdvZuwe4+8gsDWrJArEDf1eWdPSYYNk+IdT5jdfCw
	 E/x+BMEXAP8EiyaNCaDa+bg197QgN5CeM2KlHa7bZ6sRcshTqExWIhi9d7dS4XExij48n
	 UtyVeXSM/u+NUlGbo7Uv52CK2swMkPmxlHC+aNFUlJB3TtdXQWPAwh7Orhco7mRnHVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=0gAgEsDx;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iN5sK4rl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46C5606A32F;
	Sat,  5 Dec 2026 08:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=0gAgEsDx;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iN5sK4rl
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57otik682297;
	Sat, 5 Dec 2026 08:09:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=HkLgZEfXU3QqCWaLec+d+mrZC1Co5VOF4EcBGXspY1s=; b=
	0gAgEsDxjiDkfZjI7nQw2j0oBhzsry2ekdbuS4IwunVdgffTCqKm6MfXlfBdk1ar
	DQPw28a6v2IT4UYVwZvqGnV3phxuXcibYGAt/Xf0jnIMalzteutyZ0B6Lh/p2kPc
	kPkYyXTHcFga8j2ELoRxcnlsP8J1XeqLhuHvTZhVQuAoT1yiq6kxafOfo0o/4W2/
	X1OYV2KEsp5s/v1ux1D4kST6poFm9gZWYkCP0BWJ9xH3vqvDWkXfRgE+GouAbEUY
	xMUEJLkQwA+36ioE5/ztZERA5HAu76WEcwCsnVOflgIhyxDj7ATDr1nFkrPfnvNf
	eMoE8eNF27Ay1m5rCBE8ug==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a853m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:24 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55DrDD3735779;
	Sat, 5 Dec 2026 08:09:23 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010039.outbound.protection.outlook.com [52.101.85.39])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jc928x3fe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:23 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sBxQ9P+lerfsrJjJyaTijwovtmzCHapVhsCUBI+Ht+YCMnqEOX6l570RFXi7G/wlj2sgopr8YBS5XPoTRhNrhFgJQ2B8txHstkk/Ptd/m/iIUJr7bf3F8HwEmlOl5RxOKNd1ktf7wqmhhUti1l2sw+IFiJRTc/Ch6g2u1LcKcjOcsvWAm/KqU0JVY6D6IjPQEObBM0xNN93UjKHI767mmTGtsjwPn284EEbL1HU65Q2Gllo63wFIWH9sTjfBCTSQkHtmvV1kCtSEBwFkVvcex/m01owpLI7ZeR8RBd7zWx0kJ7FXSj9tgJy6mOrppowcPbD0NhWuKSI5yMrtLjOCxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HkLgZEfXU3QqCWaLec+d+mrZC1Co5VOF4EcBGXspY1s=;
 b=ly+KFEQc4qZ6hu1iDzx3CzsHAGDBu4GsfYbFcTILGkhlYsg6QRp9scn6Ph95JhRQEeDNOSc/SUnqTaPChTvhYbCjcjcBlBBvQNTg/oNWTp0LqPI8krTA428bqPHmCQOD8CrzHJyE7qL8dMyE3jP+JwjC4RNyDFhiiXJxl3MXmYjC1YZU0DItxEoudJz9TgiCMh3AuHurJ+GgSD+J1HFYhtqFBGztE6miUJVpZ1P8V0KQauoV/PnPFQKFql8yAO7+OyqJNtM2u8rDLADf0LoTsC2aJzdcHLVZw+kDNE1Vlc4Ch7prZIVfFeP6PP/noVZLslyUtXSqn96SkzGEFveylw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HkLgZEfXU3QqCWaLec+d+mrZC1Co5VOF4EcBGXspY1s=;
 b=iN5sK4rlOYy4bwduHvc33TTTJP9U07MA8sOVyZ1kXx4kbY/XZH+0h46LIBfZZR+0wmIlw643RgZeDSX0vlDVELp3dSELN1ZKH8H4NkOX6Pi2OXFD/ykwL5XgPfOwSImCGV01iWnOy1o39PX+rIMOL8BNb1N392tjX+GnAeZfH/o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:21 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:21 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 3/9] ocfs2: reject short nonempty external xattr values
Date: Sat,  5 Dec 2026 13:38:53 +0530
Message-ID: <3a48714b9184abf638ce478ef84178fdeedd769e.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:285::21) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: dbc27d22-9221-4a3f-a9df-08df52a71143
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	muqQ127cMgK2UZGmg7rxbF6ia0YylAOZ0ojkwlkidKopyFaZ0ALbf9BE3xQQzyU8+1wddF8+HzeEP1rQRPQ8ZYiPz6efkbC8d2cVV0LPP80a/08uf7GJjWXGoZxjHZ8pWiugniTe+XCoxQvJ7gKJn1hMUaXFfrBhcmtgCR4WBcYU988QLRAbqp/F8woioPUKYLOqXsB2JjNw1iJNdjUyt5tZsIisESBfSzKuXpWFFZpP3/h/Jew4+usiiIMxmP8eqA8TFyyKa0JYFVaq2DBDyffebXzK04mHcZ1cX5VRM0t9JN9bRrRl8aV/9n/pzNKketA6TEnm8a98oEMn5ZbLzf6SeoWyXS0PHavDFiv0Nzpn2YqAZ3yZdwdKagHFeyCDNEje4xz4L9qeucr1zbABIA3/dRIj4U1PUeUnJrn9tIFER4H7iHQKUS86xizUBHBP/Yr1ZFK6whH0Tuu8W/CrMopbBbvs/oi+JXiyJVy9IiEMZ8H6LHjYwOeXXllZBALLMOyfGKD+QyvV2+rKdhePpWFmkZUz99Q7I0n23RshJYmnz6RzA7UY+kLNpjQmHdMvKU60INc65WVNiWx+apKmFUPsWdrWBRZmZ91NHgdymOX6Lg+tQwf4bDcfvMjka00JSqDurAa0xAZs53D9+cQitUUAdbcOQlcWEzmANOriziQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?j0Gu+v6ye1xbyGTRJalIVZEsIg2mtbnI8/VTvCMFRQCnjpwXKRPjG5BAvCOX?=
 =?us-ascii?Q?mycyKog4z+6sP1A3QOIPrM2KT8FDCy4nELVxgtPg3Zzq89gtHhq3FTjX7TFd?=
 =?us-ascii?Q?w27z2EmvAK3XQsxPPusGFtdjeO8sASarGcheFtmN8Upn/LhTTelPvRgKaI1C?=
 =?us-ascii?Q?WqhanoCH+tmowMjmbBnrQzwjm5KuIIX6cizjh8BqJidmN+ZK0Nkt8UjWX06o?=
 =?us-ascii?Q?TY7e3QOPLyVYdhYaj3377/aHaGeJvJ+IgBnH+ceLikggicBu1KMwGRAfZldY?=
 =?us-ascii?Q?bOntEyfZATgeMJZ6YQdq2wIJEQjJ4w1KLrF6AQGTWVWMhSUqw3y+5V3D175Q?=
 =?us-ascii?Q?+aC9ZoafxlQvOg1SgyZXX51PVZB3wbwlGd/EGbyBXGCCI5FUj7xJQug7tojN?=
 =?us-ascii?Q?cDE/y+dW1IAYIVXlrfOkHL9R6IRpXJUMYlWauPWbsGtOZUO48BC28tkSjeyc?=
 =?us-ascii?Q?Dk3oHXiz7ObjPcH5r49gi8nMvviQ8SGfwlPnt6EaNstxCt60H/pe+HHkTPdZ?=
 =?us-ascii?Q?um7kMZ7j98FSGTRkpYedi/yA5m0z8/c5f1HtcPVTip955wucT55qCSM0UPZA?=
 =?us-ascii?Q?gpOFMiddOR7MIZScKlT/lZ0Yp7D/NbehnqTu1EtNB4OwgnHpqo+Hl6byBEAt?=
 =?us-ascii?Q?IW5JQcs6IudIpzScZYrgaW+Nf7smF8KdTh80//0Ing9ZNRjF0vlHPbvPEKqI?=
 =?us-ascii?Q?i5BFINfnLMod6eFljXAlSBuptUZ8pTDK8+YpUU7OMzCUhbulEIYssOfOw7i5?=
 =?us-ascii?Q?2PzULHE4/EVCbcGHarQzwXfvTSmvVa8tTUck9dPiDNhCI0yKvr5Rp8sv/xJU?=
 =?us-ascii?Q?Y/w+nwy0gKZJ4xEfqwVmiLs9Tw/VgYxgTure6elHeuPl/H+wfWQONzxvTVH9?=
 =?us-ascii?Q?LpvOJqIu5FI6ElWEYZifkm/Py7hUZTkkR/4wv425ewTM+ageX+o+JvIs2zXs?=
 =?us-ascii?Q?wif4oKTv1uk1HxxQ19AcOuhD9P6cHPU1Ap2z/sSiOYUrWf3Bw1BALHQUGJ0W?=
 =?us-ascii?Q?vi9v2d6LuYJqWU/+VM08Y7FZJx4Wqj1OLkInt21FYoptVJCEUXZtoQURQtCj?=
 =?us-ascii?Q?8e9DwKd191Hx8SY7tQDtURGxZh9wCn1DUOMyWeGZEmGUA0AEYAgjdd6PeL0t?=
 =?us-ascii?Q?T5S/iFd3V7LQdo8G7cuXa6rA1jd24j1wk2oXIcnGIKsB21/UAlEo2K6+GLwr?=
 =?us-ascii?Q?jzC3+ncpsgT7mnBGi3e1szJeTmMnicmxliH/CPfO690UrPa3Y/+ZFjkXl37h?=
 =?us-ascii?Q?HfNzoXMalHlwWzc0fmbWXdIIUShMeIux7A3arZZi2BXFfaOvP3MfvIAg2hDg?=
 =?us-ascii?Q?jbTcKtKDUOorOTao40GgD0yXZWXPhMsr/bfeYKsGh6MdCr/MmHYakRbGJTSZ?=
 =?us-ascii?Q?UxBh/a0SrxtLDpiYh2adBLoJhqsKNITSlxouK6uljymLkjaooq213Kh/rPhD?=
 =?us-ascii?Q?gjjKIAu2LG5K3+WpTTiaq743ZSJegrruIctCdk8yoX/XhhtnTRFAlYpVimJT?=
 =?us-ascii?Q?IKWbxM+LLy//c8BWv0vxHYoZQJECBlK8FJfwFH/D4FsWamrXMG481yFd04/+?=
 =?us-ascii?Q?s5n4le18evv9wJqS5ynwcWil98ITspUSz+x2g27KCihH87iuVfeD3kKwFdRM?=
 =?us-ascii?Q?HDrdPfKI+blg4b8GLygI2tC4GGKOyk1yhi2/iuV5E3KBDWZiuXu4ab+11O/W?=
 =?us-ascii?Q?i17KKmoQWLJwrDka3azt3zS8Oeae7MTcJiBi5vtJsoOwM/cu4+sRQ1jXao4T?=
 =?us-ascii?Q?VfMoAuynRVDi6rArHiY2eRjX2vaqK6RqkX5SVTdPTYK9umYRXAPPkvrU52/c?=
X-MS-Exchange-AntiSpam-MessageData-1: RMOxEV4BQJNir7cAP0OUSsEMeBqRNaDdEoE=
X-Exchange-RoutingPolicyChecked:
	UpHIuOZc2VWUeHaiyqz6+4+OAW/tenuy1EilQlTbpXcUtrOK0b0IG14EQGECUWVRZ4PXGoQWD3d8wPxb6O09NtcEr0NyU7jg0bozv4M2qclkAKx/2dAFIka+Xc+iUw9yxsMhZ6YT7ppfrEMt5quvD+yQVhaR7afNTHwL5Mf6m0qEWMieTpSbKW0mYXnjrbQav/VjUOxMiOY3CC14AnYdT8tmBD4EG+gh7HPtomNuH/EpX2mmc26Jmi56P3WAtPGqCrzy8FQnORRLwx76p6Rb4G1qVrByG//n9ZQ4XTQpY/g0TOcuWuufuIHteJkpbudPEgHEK04FJZGrRU8rCWcMIg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	iKHfp3LJO+c339U3xuAhcqV9BluZO2KGkLa3RupGFL5bog9D9BDVhpITSs2tczoz0SNecGpZt4kK5P4nIKUL2sOcjF2vmucOuUiISLvFfM/tlG4vBGIO0IPvI1h4EEGzFI6Iz++8/6Lq6u05Cnh+PhUioiShhm1Wh070HUJ1oz3VFWjwZfXhWUaGQYdh9UM6mVZb7NGjajHVJ1dq69jTzBQntjQfCFWgpzKaiAhHrr64UKPZ/6s/2Ko8YupsF6MWM5fHwzFlKuopwqvL6XQ0xHSm1RxPZf37CK//OtVOw+p1wPZcF8TL++UuFRsnovnUJO/PU0Ivdb4sC4enQQILbaP6qLonzEARNJL247Uj9MCTex9gQYFcDICRIAM/BbJGIrlb9xoxbbwHvPMOFUICaP5Z/TEiF3DPmu7ZAuq9Mkwy06FR5DoO8Llf44E0VcWdDuY05tsQClPFhNbFz8xSKxGYtNYR3STleOiSQUC6WU14OgMZcqi81DG0IERgOYxS/KRDxAwRti6P/KhBRppu7hf1M+cS+PU9U5KTdL5gT7yCkgOQf8U49PxdPVB/ImtFs57D3RNCtJzssIKyhfTxLL1OmN3H0I2oVwNWocprKZM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbc27d22-9221-4a3f-a9df-08df52a71143
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:21.3505
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5gMT7gugQYmD2jpwboTJvWQ4ra7v53VuJFwQZsRQpIQiI4k/KBQPW0mjKnQeA/qQ83awx+BwZnMBjVJcF3KoOW/9XpWTdqVS9OiVKsDspVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 phishscore=0 mlxlogscore=999 malwarescore=0
 suspectscore=0 mlxscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-GUID: Z-cF4S3dCZWxhaJXDCks0xFcU9WTL420
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX6ukZMkzrAoBh
 1NUWq4icS6MZloKQA6HG04BoDGANbJva0y3qpoGLTI3BuisWWHa3iq1WpAltSUwcmMWs/otFMRV
 ppdfywUq4L8Cm7Urz3nrdnIQzCUhXwGLW/pq/Vq7JCvKoMOtZo2fMhIiwpBWTEhM+aUKQFS8q0+
 S7zF9jItMDDLUXmfNdKQsTLKW12+PvxtRy1r3pkOqY6z2sP922qtxEYUHa3ZeOgTdM5+eER6ydr
 k73Ibcb/Xdu6IAuLwycZhbmSugsvrWtoARwJB4v7u92B9Ug+a+ZqLD1uUYutuIiVhTF6wJPqWSw
 dUg0wQSrQasXN/9zm3KGQ+7Bxx+rSVAmZ7XTNVdmin9ipmdvY/K8lTCAAaKSmpaLCxo2gbUSdyy
 wqu68SnJQRQ1zFcDLB0gv+zbBhFh+IrOREF0kAZMzxizWYMsjrxt7sqxacsjULGKQyWgoAef3PE
 MuUAJpZ3JJRT3S6eRqg==
X-Proofpoint-ORIG-GUID: Z-cF4S3dCZWxhaJXDCks0xFcU9WTL420
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b13c6b4 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8 a=0zuaFdyB5ndFcpWiBXQA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX1GSpnN/O3brs
 qor8w/T+Si9hw5sUY+DQXwQxM/EQ0CpxpIAizssZ3cVxerOo3zxGLTyc8fAe2+EUa6/B8PmpYOz
 iQj5cyV+hsmu6NIs6JV+JKdxTonMt+HuyBk3jl2wIkI71UTE8igU

OCFS2 stores values up to OCFS2_XATTR_INLINE_SIZE locally. If a
short value is marked external, removal expects a value root, but
namevalue_size_xe() uses the value length to calculate its storage
size. The mismatch can hit BUG_ON() in ocfs2_xa_fill_value_buf().

Reject a nonzero external value at or below the inline size limit in
ocfs2_validate_xattr_entry(). A zero-length external value can be
journaled by ocfs2_xattr_bucket_value_truncate() during inode
deletion. Allow that entry and use its local flag to account for the
root during compaction and removal.

Fixes: 3fc12afa0cea ("ocfs2: Provide ocfs2_xa_fill_value_buf() for external value processing")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2d32cba2a36f..f00ed6389b20 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -228,13 +228,21 @@ static int namevalue_size_xi(struct ocfs2_xattr_info *xi)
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
 
 	BUG_ON((value_len > OCFS2_XATTR_INLINE_SIZE) &&
 	       ocfs2_xattr_is_local(xe));
-	return namevalue_size(xe->xe_name_len, value_len);
+	return OCFS2_XATTR_SIZE(xe->xe_name_len) + ocfs2_xattr_value_size(xe);
 }
 
 static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
@@ -254,6 +262,14 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 				   (unsigned long long)blkno,
 				   (unsigned long long)value_len);
 
+	/* Inode deletion can leave a truncated external value in a bucket. */
+	if (!ocfs2_xattr_is_local(xe) && value_len &&
+	    value_len <= OCFS2_XATTR_INLINE_SIZE)
+		return ocfs2_error(sb,
+				   "Invalid external xattr in block %llu: value size %llu\n",
+				   (unsigned long long)blkno,
+				   (unsigned long long)value_len);
+
 	return 0;
 }
 
@@ -1917,8 +1933,6 @@ static void ocfs2_xa_fill_value_buf(struct ocfs2_xa_loc *loc,
 
 	/* Value bufs are for value trees */
 	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
-	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
-	       (name_size + OCFS2_XATTR_ROOT_SIZE));
 
 	loc->xl_ops->xlo_fill_value_buf(loc, vb);
 	vb->vb_xv =
-- 
2.53.0

