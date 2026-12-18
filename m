Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582791;
	b=5Eeb9UKS5KWsh89E/tj5k7aKFjyfh74LX69XiMWqOp6htW8mCjToFYC/bujuYxY6sysi
	 HRw1AegLRYKJy9j2WqAlRWLbU6XCjSA3eN3UMfUDZUdmbryv7ShiPdt53MyE+pmJ8p2z3
	 vIgcoDiAN/V1k4cKxHRNvcCMb2cw4EMjS0FHvNefbbxpKbNZNxKOce3BManpLxE8cEGL+
	 izd0+vwOyPsPV6ceDh2Xu3ONO4YssmIgC81bspIQxB79B4G28u/oPs1nepRYQTSN4OKKd
	 IjiKyaLNJai77D7oyZK/WNIi1C4etPCR5e+xmC1Jiln1SsEapAyzMfDuRzEof/mx5Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582791;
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
	bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=;
	b=hSUPNHpToc3Gt9v821Pkz9ITulbhzxIWoCmCji571mBF/Nwo84tY2vjPF/Xk0izDX4we
	 vebRmOj9B7athI9PM5zKtbH658VcbpoBLtEusLFgvNDhPp9JR60RugyUGnzeX4h4wjRFF
	 Zp09cjjT/7RC9auewM2sBgNvHFL5Qs8bVa1W/P1VvHWJN47hE7RlXhqlmgtnFYlfkAZkT
	 rDH1GE4vkoXzuK1PNxHyaqMMsZ2415lvbAyDFr2VXMeWTq2vXDeMvH7UfoqHcfEuPZnGs
	 bd3k0oTxIBMzc4Gip5xjXCfoCmUvI5gSTksAg0hcIvlFq6FW9K1I8e2zjYNH2QjnmxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=FlPj8ADg;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=UD7533YL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D344606A32F
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D344606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=FlPj8ADg;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=UD7533YL
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5wL213623026;
	Fri, 18 Dec 2026 08:33:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=; b=
	FlPj8ADgC6QPInBkrLROtac9hLfEQVgHSBRuaxH4lM6pCIEbn/iJ2BnH+HnWR7el
	qrPpfv13IqemmmzSiYaqWxTT77PnIAT8agL9Ste9TMNYzM9I+Pwc5GcpfX9DOdYV
	aLegJ6K1PIVBONNSlb95KpD0Z2t0p9KdYrxB0s0hjqtAllfzNpmLa3/W5Et5qLJA
	yAfhI0QCOkm9ryw0vWqG5fJjiXGLriUGKpO1KyGuGlyKmWSru2agp2rWRt37B7xm
	GubOgp+YB+Q6EhiLMh0pNyd+J6aANSI15pFRiP08RqF+wBuN4bS7L4h5pyfPJ2bj
	3Ud0fIqZBtkNoDBaxnJyXw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu9v62-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:01 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7NsiJ729870;
	Fri, 18 Dec 2026 08:33:01 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012002.outbound.protection.outlook.com [40.93.195.2])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn01kjgm5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:01 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iaO85axNHikAWbfH5ybuGQyFFkk8IOvXR7J9LL/u8tJB/k5KgF0YHAE4HsIwyRhb6g/NezAWQR6Ent2Fk5YXEhjM298n2EQDuz8JM0ux2cUGx+uJX8ItQNknkG5tCTBem2b6qxSt5LstkwjiaCoe8PvBW7uA0jooJUcfNGEX/6pTTaZ5YUBj2ZevWNLpuH6wQPpLT6md0ARBci3GtP5H6EFNP0mOaGmh9DkYE+jjGogqxXxQvvOO8ijVXmt+dv2DajFYLKtLeX0r7bfoVnXd4iuXrQa0QfeuBS1fpBItFwNLcGIvIebADfoXNE819ZALvmCDsV6wPaILiFK1vcLGQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=;
 b=TnWmNANUEgVfShegvJRT88RoAqifYImxZQyz9/eloXcuXqN/+33HhL0Jn+/8RZKI/svINfTD0MaD3jfS/yI9Gi9dhS/pHb7whjn4pX+GO7OS7B5QfNFItZKMukfT8kqTtkrDOTdoIQLrbWTwnUbGrehILtFzichUjUZ6cGMdIaKWNOexSqsCwGd9Nx8x9HOiPdYVmJdYrkNcYz6JU6ZZgSn7attjEqOtv8aEC11vqrpxq3XZlpPGLear8ddvo3C13Qj0Mf6C3ghRkkE8KWOLubGqpgFq+Rz+Hlq2M8ES8xBmfic9XzCH6tmLnzb3fnOFEprC6f1H2WMa+Ezdd8N8PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FSZq917leQ2v8KbSAp+NBLmACbX0sbSFnE3C7DNZYAY=;
 b=UD7533YLaSnrS/Fg1RSN8+mOKcaFXSOMMHUnAINcbQpD9lGvofM/E6lh3GkFAvZzpo1xCzcBlB2Ews3Z8Bv3IXg0ykbcCG+kd5ntlk3TrPnB6vhg7gqsWQz1S7Y6XcFn/ejmubYfkoIoDCmfXgrjIb3X6ZXkxDBABRvg2RAy9t8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:32:59 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:32:59 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 02/12] ocfs2: reject xattr names that overlap the header or entries
Date: Fri, 18 Dec 2026 14:02:30 +0530
Message-ID: <ec93e6c9b4736b5ed99edb5f9159568d80d91164.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0195.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e8::20) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 55f08f8f-4aff-4d70-2ceb-08df5ce1859a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Wr5nOW0yuAQz1cp8PiqNPXTc/6KTo+xOw8MXzmUviObsT824fsC5qGyaynsofCX2YuZ9Xk1Nfm3R0qujrnKT6F86QSpsEjm6MU1o222llnhSJ4k/mx7A05asVc00vIj68SL70PVrfyEDQGmxtHo0rI3WvmzUfJnBRLdwp6XYGIJVFmEDbdn7C7vMTr6+CZO48qY9ZlUWNOAH2MxiOnojluzSqtjAkGQQOFGBAwune3ekvQSapYsJVn64uaZHPvA/D3HvKWvA8qq7QEa9MvkCr2swV9AvV9FxC0HB9rhRwY/NPZPSmNSxdHxKo6RajdMCLItE0XffCfl0eRVkJ9OkmscSJfpYZCDx6u8bKYxqJVrxR4yIjIDL/o3aBkzzeDwnkYledoV0SivgpyeEBI76Gv6uugelb97zNpAtyOjIu1vu7PnbyvqysQaBpR0VX++82U94y0GmsZruZnlrbRXN0kzamFJFKKjobUCsF072YdbJ67piv6Sh2faHBJNVKZfPVkhmiYx+ySdxPPc8euhNQgWAs77daLJnkv11ZpRfEHotmjAEk52YFCTm0JGHerMMXvdMugGJngyNvUSr/8eLFiaUiR1DF+QKAyFlJtzGi242jvR4QBcFheeBpfPoFC45XxxMlGV4v35vYjEryda1Nd+fo2uUX5YNikWQokTGbZg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pm8bAAfUHtFzMkwnEiFMJipBgJ5K0gYj+PMHkYPyR8HciWcsUfBuLotgxq/s?=
 =?us-ascii?Q?4rg+BRMiNTZ9Jkrx4gvYzZ4yBwmtWMuB7CdfPncqTeKyNUkRDX1Rocpwzw65?=
 =?us-ascii?Q?3XeLyhYCnrzzziAB4hyM6yJ38Q84OwDhoC3aJ80YmsuXBMw34RestKiseBnl?=
 =?us-ascii?Q?lrC+uONYknfhAhjfEMeMVejP0psUqHC+Xcd2xqQYZzMabFC1MSZr6wPkecdi?=
 =?us-ascii?Q?R74GaeNQNV6hnUyELbjSI+XBd4F7D1hEiBBQsHeX1AyUfq4P70P5oisk5Hgh?=
 =?us-ascii?Q?lgLuFoAxvCuLJO0y7Ix0PzhciKvuL1IOt3LNvHnrJkQz47bu7jnyyN128nSW?=
 =?us-ascii?Q?zLPq23X1tBLZQJ+pU0Q/tC8R8KG/H0JVW7rgdZF1HYdXA29146WQ9IMA/yeV?=
 =?us-ascii?Q?BF1eeKN2lVnozYRH+5qJflfDR5xisdxEfNdPU07rYuQKKtbRbMrRFiJHm/fM?=
 =?us-ascii?Q?ygAXYzlD/oTikfnQNfApNyKjROk1g4Kmg/HHUr93RrJ2Hxfu8+8Q20dnVClD?=
 =?us-ascii?Q?15VTOwnQ3G7p4fKK50C9ZVLUy87P5Nmr0cOJ3YiBk0xsLAxa8KPnBnWFdw4l?=
 =?us-ascii?Q?eXUNrKBKrER6neppktNbd617ZBY2UBBlwGSeXK5y696vK5FuYMFVwdcwb7qT?=
 =?us-ascii?Q?ttH6KcNMfTcWf7QEhdq8QcCUJELB4e9h2pwKQxMV5n1F9h4pb2l/ZYZyNV9K?=
 =?us-ascii?Q?D6WlH23OYytmiMtelr6Kd96/6dpfCip0zhSrqmTCjcDeFOR6soD34u4qum+1?=
 =?us-ascii?Q?r/9WWD3t+Scnvm57NGavpxhDUiRiD1XHQTXh80Hnpt4+VQ7jabIPhUMADFYK?=
 =?us-ascii?Q?S/96WYQsG4nMEDM2B/of3ZVMn80Ab8ts2GxcI+JCI5x0Elgp/q0S/xMwOnta?=
 =?us-ascii?Q?Oe8Hig1YGp3nW+KV1TLl3hHSJNXa/pFZblVK+vVrdBRcy0sYVbOgxkJh2tlJ?=
 =?us-ascii?Q?bw0YEcQ/VYMs7G72ESvVeCmmcfOxyjY1DQkzufnLOtpYx9RY0TC351pcCX4j?=
 =?us-ascii?Q?qnWeCx3/+RNv9yCOYJgKX4OA3CIOtdluzEvHqv875Cn0TFuvToT/dcRMZWXD?=
 =?us-ascii?Q?qAGUebmI6MEHcLQtVxzuEyuG0XDfOBcSq1tsHZfd5xEvv4tI/vZ+/6b/Mpoz?=
 =?us-ascii?Q?s3rgW30ILtYTbSYgmXOAjxtgDPCOa8mCNmwzom6IIup1aXAh9U4rhsg9lRYZ?=
 =?us-ascii?Q?u0H3EFAGAkKJ8PTVovRGQw1eLXnI0Na3C0duiLH9hsX+YYZYPDhd7Y30lMwJ?=
 =?us-ascii?Q?JdxU1kFL5HtGiE69X97bYSqCEWLoufCz44mG/q1cg6BCszeo5DlwbnSfvn68?=
 =?us-ascii?Q?qjBB+h6GKiYzF5+/+N5bx0vp6tMq46a2EwCn9vcdjAAWF+DMZu5XSeubayIi?=
 =?us-ascii?Q?0f523iZVgF93EomdE9MRKmFBdHsKi0Bb/slyfg+cla/K18zCMhK/2ofy37Cg?=
 =?us-ascii?Q?aM5n5bcCcRpnbtQ3TODmUpG8cWlEAF0M2xjg0n0eznajUPmXrJm4cmqxJej1?=
 =?us-ascii?Q?BzzCKfYFf2H9V4AXZ4BP/4yru35cZ4S9xNiL5bqE2gPIGyZp+dEDqJkfFx/c?=
 =?us-ascii?Q?Wyur5G/LWYpMFpSjOyTUGAI2mJ48XCf/JY2sHES5BdAlSSnJQ1zvbYn/Tsa6?=
 =?us-ascii?Q?rXdkh9PtsHnk8cFecDxUHWbklH4AOiNA4Kw8ZxB6enSVgN0vTrtVLfR9ZUIu?=
 =?us-ascii?Q?z/e9jJE8/K3OHcO7TCqdomZcv8ohJLXh73gUvDUWeLR2qddmMlnzjs+s7HWE?=
 =?us-ascii?Q?QLBtyR5hhEt+BU+2EWDJui0hQX+w7Ekmbj8psCH5r7eQW/d4X69Ukrzlsqhb?=
X-MS-Exchange-AntiSpam-MessageData-1: I10cjqzgU6QULTnmbLIv0AEr90Z1VfvI640=
X-Exchange-RoutingPolicyChecked:
	hkZoQJwr0nKYUr7l69IVfl7FyY+ccZN5kze+aPzG36CW/QvKEXSRtqAxhnakcKAQD6R+e/tU0okAz9TmgwJSB1i1WGJcxuJnWTxRECYNkux9KYMT2LXHzUyguzHgUit9pZESD+6KGV/400LTWthmBh14cncE5j1xTChjq3PaWpR/3nBU6SBxb/5KHuLpn32r3VJJRaWwOnrsfl7K327YTY2pO5KlVhwQoDXzfYHcWbk6W7hrZQEBYoYrw3BgOSL5Z01eADHiQUdcQwCgdk1XS3UMKivmPP7lk14MCf2FPwJX7SX95qeaQI1eBZlsJd0uqpD/uQELvaOKM/WFmgO5iA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	q5IjJ+V8N9ivMwBiXZGrh0vQoGYkTu0Ogck52oGKHUENmQ2WJWQPvgTtI+Hmz5rczdBhKQMJH87nwolKFMuMF4VVKPtL6bRwywf2eMMJvDqjYWzCjg2sLfCqvlFcS749RfvCqAXsujc+Lf1L+CbtjsMSD++u/ZBFZKXGaQiOhUM9nOzzn1FUzj4TKrDqSLfdqYwxJe2wHTuEigkR8tgpmBaIgTHk10WQPu3NYlMiNIytV0mkirP4rZ1QavrG//VlQHXLxS1bF7wgRf8htqej5M9Boh/3uf0rz5H8BomL3+apiwewmzFXK+BufSKZoUQIPQpnnEUqwU9Z3LJI+BhSmxqkehtA2kwg1gflfKtnsjqimNvJmLpXmPqtoY8S6RJ7Lgt1bgjLuDg6z75L9wI9A+hGoB3Q8XxtZLaocxxma5A0U0n1lClrqvh6s7t45d0rquPdnDAm4vwCWKylCZxJwv1WARFeLXceLHJEMEBJ0cAqaVB5YKfZskGdu+HjfCiQEziTrPKYvRgsjuPnq61V7Y8/XUwPLdTHbgnMh+fboQlnkWBDzznbDjRfXjmN2msfHuUet/Kid6YwXvYskbtTpAFDfDwlxhU2ynhcKe4v498=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55f08f8f-4aff-4d70-2ceb-08df5ce1859a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:32:58.9853
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AdlIOD8SclyONA6SUoQIcl8Rtb2Pn0jJ75vy3b1fIdnTQ7zq8Nuu439jm9OuIY/4BKKEM0xRl6w20PQClHW2AtSjeiJB8+6r/Y3oL+/WPoM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: unCPBLHua5ay8lGOmrwP_Q7_kn2Mx0kN
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b24efbd b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=ZkCtDhRMQVkJZ4HWGTIA:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX1U5PZAYgW5gr
 PcXkIk8Id9KWrLLQl70Y9YstF5mzrLCPOkD8XlxuljvhVMcNcuSLujsHeMTGRE/w2bFSPBZzmqB
 D+uqADWhNPRBTXMg6DSvZU3DNYPjRks6wPiA/rG3a/YaLSWArL6pBslgxTz2+GiV6kl+fZ3nOZ+
 uJ8Ow7r/sEc71eNtrgovXfvwPnNLENaM/22aKA9AZ3NuiaZQQ/Tw1+PHUvMu73Zz/MwBI/us8jP
 1OQcQXn7tj0aOmFD/JVIYMer5UjFg6vIZ/8Rod4rnocJcrPo/z9g3a6c13vPyWiy9r5saHMHVbL
 XaGGwjwxaDYQVUZCIX/xRZyxuz5qCbGDerjdGGE2afTvycgA5q1DgSn70HrzhFJFf2ENGf1Kg8G
 CxLm9xdl82K9VsNB2n3Pd4YIIAkrtONz7bRjungR+g6vAicXX+lGV7ajQENNwv9wlgP2/nsD1/c
 f0/CZtKjZXl4JTtaWYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXx0e07wJTRYle
 /cnYlDFSLrZXm9NTwOC9Tfhk1KicMHNzTVako6Uo57eD7UaCjFclPfUT2cOqOd4L34Jrtdru0jh
 GDKwKYmDp/1jO+ZrUfnJfYY145S++LuLnyZBQn7OGvO6zVc3Uuym
X-Proofpoint-GUID: unCPBLHua5ay8lGOmrwP_Q7_kn2Mx0kN

ocfs2_validate_xattr_entries_flat() checks where a name ends, but
allows it to start inside the header or the entry array. A lookup
can then return entry metadata as the xattr value.

Require the name to start after the entry array and before the end
of xattr storage.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 5fc71934b069..2d32cba2a36f 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1128,7 +1128,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 		if (ret)
 			return ret;
 
-		if (name_offset > nv_limit ||
+		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
+		    name_offset >= nv_limit ||
 		    xe->xe_name_len > nv_limit - name_offset)
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
-- 
2.53.0

