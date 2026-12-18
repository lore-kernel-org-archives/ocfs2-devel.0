Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578328;
	b=JWanDK+GOg+PfW4TxymwZVkrt4C62Ktv95q1ouL06CtEqAE6XfPKGmMozBNsn7EVd7Ec
	 ZzYartxaCezb1PRY+IJPNR6ljd21jZ75viBBmARJmneac5oRCBzu5sbd3lRvw3bwDeCKV
	 5Ie3zc3xzWbNG/SF5ikhOilbiQpFNqBZ8mewUvCPv49rMqoyuF+TwR6DQXjesioDlAWRZ
	 ZNRb7h+9uqMzi4WSLAKeDZoQ0sKpvlcQj/soZkVDU2z8SvG8iLYT4xmCVqn74/Lb09Qaq
	 PIZfsJKF/Hm8sV0uX9bPne6WhJlDalz9BxRXvVl2AMRw76j2mDoE+V1wkOtb5nkWtJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578328;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=T3u7TDE/PSzmJj+Ty8FTDB3etEE0vtmhzTZIn2iJolU=;
	b=4v2bJMuaxmV++td/WuUfTyNihJ39NFVhlbW5THoMRdqEODStOsYQkCrsljt28FFkbzKT
	 wyiF7o1ZbIhbeTrrxnEF6MukRTh0LYmEmCFn2OOIkUNFfi1WTJyv06vrYL/AS3MCiKws0
	 tWs23Lzng+Whs9KuDRI4FUkcHh0EyvLOhEYUQy2c95V/iE/Tq8ffEqOMGIo677OSbzQBA
	 7EyD5t5NnBxuIqQqlG3+4OD4Q2BpmnK1DFh0dmmw3Wz0P6CHJ2tMTV67CDwpNQEudlKTe
	 GaXNN483FAZyB3YaruP8JihyBcPa4pl/7I9yjhhirm1tMrE5IYOOuUUYJT/vJtKUy7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ss2j0dUs;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ljjj9JBP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2794B606A32F
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2794B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ss2j0dUs;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ljjj9JBP
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI600sG272223;
	Fri, 18 Dec 2026 07:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=T3u7TDE/PSzmJj+Ty8FTDB3etEE0vtmhzTZIn2iJolU=; b=
	ss2j0dUsMOz6gtsby/z3tdTaPT7NjdW2mMNsuAib+jXshu1lTk3PmAeVwLYDs06J
	HmaVzy0GQMdCeyAbw29OasHPpRYReVlCyeJjKRyXNHssiuvj5jPG/keo6xLL+ErO
	vTv8DFkzznKsBJ85NA/HfrOZST2EY59or+2FOVL9LgD6tVz2cpw4qUscfyFwxqvS
	rS9+r+8OEG+E16vEE7HTZgqLk080OG3VWTFVLql4GnJS6BtHMIVGCjQ1SSP2Gg2V
	bdfC2z+i3w+2OYco5RAXguKV+bQYDybr/N7R/rQGqnX4v0ZkXKNOqI202NmIr2VP
	1Rfncg3gCZDhVA1W+SiIGA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbsv8n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:36 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6JsCZ3069142;
	Fri, 18 Dec 2026 07:18:36 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011028.outbound.protection.outlook.com [40.93.194.28])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmw3e5jf4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:36 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d+4eE0d82KAmkgcdIvFMXk8YRCD8aKjmau7JEQ2gPdIsj3e6/beb90MGV59sIKm0zkjEivISp1WAxDCKDZJH1rET7e5d8E8vMlYcbxeprBBb1dSTUymGNgw9Kl20GTUkcKRU+C6VBRvIDunkcGiUiWxo80Sd7TR90OqcqpUF8Pqv5InwqMKY7tL10Smq4zsZpJA2Asf1ZDhkK7DahCHWGLwKb2vWPGtsj8y7SuNmHYx42PZaB5xNyqbq/KYXAR8s9CAwH1cfAHvFnuOtFcPOVoYRi1BJ+nXZpR/2C4oDwBFWIByyKTayfA6SblJn0CiaF9i9JM4loc3fiMe4Q2RU0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T3u7TDE/PSzmJj+Ty8FTDB3etEE0vtmhzTZIn2iJolU=;
 b=x0/fP15Os+TsLKl8zXZ7a4GKFIeFy64yX5lwUD3vz+CnMdUuhRJwX354unBs/E8BeUVjKEX2OVWiK0aM0vmB+g9Tm5TOAVtq/aPRVJ8twByPeBz7pXpwwE8NZ1HKprWIlLgEkO5DFjNWn+nm3Cc6LI8tcmZUOKqMtBlkRsHkb76TfG5SwBNT2mNwgvAL3mgGL2oh3s8UH2fbk6kpY6R5CkBYLbyxs6//dwAKaVId2tPMfwNt4/3kw5Gb4DtQHgRzZYfgA4pWtFjhHDftSDGzI3FkWZNtlsl8ySgTAtk+5+B6lSBPmilUURII5ad1+nI50gPHf5D2I6xtRcK8ROBKoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T3u7TDE/PSzmJj+Ty8FTDB3etEE0vtmhzTZIn2iJolU=;
 b=Ljjj9JBPRzvg7MOyMm4tud7Dc/d/L9h8OWEs0noVQ1lHk/kMcrW7wwbsrpZbpOBZTewo0paCNdL0SQcnXuQOSrC/g4U5b21QtOLL6VMQnxI1JfHognPmqAQghAIp7Xw4Otg10efwtQd/M8qBLGA5fl8+clSmui91hhMOrs5p2BI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:33 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:33 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 07/12] ocfs2: reject invalid short external xattr values
Date: Fri, 18 Dec 2026 12:47:27 +0530
Message-ID: <88bb80de9d95efa9dd1a09f53c0ed8a32d95f373.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0016.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::17) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|LV3PR10MB8156:EE_
X-MS-Office365-Filtering-Correlation-Id: 38fe7cda-3299-4b4f-423d-08df5cd71f81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7XtyTElEDt/3dYHim1S5/rMsqur71f7QFeuT2Jy8y/uAw0S0GCJN2CNiO4G1rI5b0GRSWCxp89kFhGUWs3Ln/1Ihdf8cw6keGJwYJgwvo7elN6xtOoJw2h5OCtXacgP6/8KNmWc8yGbIQgsl08e5ieFV6dTSoPKjwARQcKTqIDqa/v33wsva3S3hPamWPJN6IshWhAPq8MIFKa+01brmfC8l/q70VsFyDMM6hm0wD8t74Kss5I6p5Qx3OZh6pSJc+sny/47HglvHLxC2D3de+A67SYs29aWrQJTdC67opOeS62N8tAcaN6kpdpMk5f6O/JAbUazA5o6fczmkJSSxH1BZ63yMeFg8VpF37M6/te1v4hq9XWwpCwuezEPeS1jnzHzQFdpxojO9j1dcxSofeR7oUt1uDn9WqdPGQXsYr2QbzlGWeAwvH3dT9mlmqSplZTlAIDmbWwYSh18u9T9Nne/fuBsrgqEsvYVdOaKuKvJiRYpIxuxSw4cnYxCwf1JviV2uEdds7vusiJK3GlsxOLgilj5a25ytSBKp3WcfUtQHyJcOL/ZtOcpcYwvo+HZOmjkDcjH7gKSjGYmydP4PgaFlXtAmoMYKMNNSnoEI6uUOy9cgFxs4IjuIt4sSBZVAqSluMZYu4g/4NAGe12xOnoN+wWxQIMqK6Co2ZAMAYso=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TTkxAEWu80CrV+BuY6F89qdXwoyUzmm9Eto/JwaPVsaspqeCd5+WmGc14dvZ?=
 =?us-ascii?Q?kMLKIp9TAOnGjq5A62mExPrAITV/2sUwwGCKjKgF/BaDsQW4PJRN6XL4Ez7s?=
 =?us-ascii?Q?tRbn9+HeCilDe3W5ePJI7E0bMLbgCCEj+LsEvWjzbJQGpYe17XFty6ZqIul0?=
 =?us-ascii?Q?tTJcbdCm6ssBmIU2qyHmyLvETt1N4MAd/uW9D95JHnlGjCFb4pS/aaF2OtID?=
 =?us-ascii?Q?GdhT/TISmesBe1SDSLOEZcgUdDn7PVgkNsc5I0a6bqUEv62UHoKWxBxUGjuw?=
 =?us-ascii?Q?O/E3LifhQ5gMfvt1SoUBp7VEl+cRIbB1vAzbtxywXYnNyqABieooy+yvyW8P?=
 =?us-ascii?Q?eSuIXQPgwOl+ZEsYxTz7XO40OWwekkeoJlxoCQusyvxL9XG/jPzFLMYlD3Nu?=
 =?us-ascii?Q?oYv0PuBdQgzPOzJkY321ZOnwyAFjaGKshu13yfIBPHn3VKtIWhJOP/YMGW8J?=
 =?us-ascii?Q?wZGX/6M1J0pX9+FLMfDDb3/TcsXT7dAzMwJK0Zz1uwmRAtIFDM+t8J+8ccWu?=
 =?us-ascii?Q?abTQpdAIVkB9XQasB2OltYnfDhb7tJBk3y8+Kt43KC7ppfRL6fKfQ5i6/5el?=
 =?us-ascii?Q?XI0P3T0AZ8XGfd8SoqAXNxdC+q2FzwS/BL7XHP9wGXLD0cTfmnwiqKJlzB07?=
 =?us-ascii?Q?03KQ/3+R2XnRsCqO0OnhYh1MpxIY92leaPgdVAeN5Zt7Iw7rhNaF3LlamC4v?=
 =?us-ascii?Q?QHPO58N4qf6+rPm2FGHJNL7qNo2MlPultYzOl0+AnpAB0TitOmuVAym/8xnq?=
 =?us-ascii?Q?oFTV7sMM3nbeFebGPZUK3bJd7QSXvcdGiNWpOaEQ5eQndkAaoRPZpQf67S6c?=
 =?us-ascii?Q?FwmxEVHr09tYBNUjCK73cJp17THnwRagxzQUSxum2KROWfcv9zTr28dcZW+O?=
 =?us-ascii?Q?qsjVNQ5Nck05JqBzIIZ9StizM6nyWoJv8lwJI6sXUKSvmAJUnWjSRmcfwYL/?=
 =?us-ascii?Q?li5wjRMqBoJ4pW0Nzz4zd3e7QdU8UgcUnQvcWJ//R82xaha7OuB6mEys4nmn?=
 =?us-ascii?Q?dAFPLCDXKEg8ptZUOqTXrrhu6z/Plr43XV2k1kSHS0kKdKfZimQLw0ljCiwj?=
 =?us-ascii?Q?ZR+8fAhQTHmWtAPK9qLJYVBQejwYeTLr3F9j+mP8VICffXHXPtcdJ32XCqDT?=
 =?us-ascii?Q?6QMHIyB2JW1T3coZnbab2FsJ/g482v2osRZfc/O/rQT7DtaIpOvW80o3nTr/?=
 =?us-ascii?Q?11o+zB1xaPfbgU/JXLzBYQicOlPzLd403F/Tr8DWl3kJokM2TlTUzsjQbujG?=
 =?us-ascii?Q?jhtGINXhG3m37xritW9yBxVbv39Tb6jQxjB0U55kakNnA95qKO+VUef9nO7F?=
 =?us-ascii?Q?utuTB/kXNkt8yv+4YIrzMO5bBAkUQMF+mdCAqNuImBA6P7OD/n3g89ypyAXF?=
 =?us-ascii?Q?9cqd0iD6KuFkWU29gBoKep/QhhAPNz1J0+4HTUBceYMRUYTV+bz1ywuzFL/k?=
 =?us-ascii?Q?MeP1IUSWdi6+xZrWSj1GiThBTky9FVa92igDYilyvOmi9UqY8k8RLjXFna2Y?=
 =?us-ascii?Q?FCdmr3Sr1E/l8EzAq+qiODdNcP3ZXrZuJwLiAJSxBsX3xiZ1I+GIZv9SzpZW?=
 =?us-ascii?Q?hIOYoS0WG9sa4n3xHnmmNMXdbLEP5lR0RRxAvbJ761juRAHs9r0xCUdQjpXT?=
 =?us-ascii?Q?Cn1RFfPIU04XtXgw4QlvWojAjqwVvlt+IW01OlLWTU/HDKcWz+cpVM8fgQY8?=
 =?us-ascii?Q?KErc8sSXNUJEex2dwDFImpAYY8YiSiQZXEUn0g8jOfo2szNz2fwTDQ21EZbd?=
 =?us-ascii?Q?sSEt1QwLu/0PDrjoR/zEVVOdO9ffQJMp3fNZCPOFKTLVvbUhwn0WvdkdIVS8?=
X-MS-Exchange-AntiSpam-MessageData-1: 8f159yUx2uHxyd/kw9ZtObRVNuE0wUyibfg=
X-Exchange-RoutingPolicyChecked:
	bdF6cOvYtLGkCQVL3x0UKxGB9+Ov4cZwj9ee1AdP0v4A+zA3GNTJY1HFAhMQwgrGxLSWp3UsHEO+835btjMALyiQgYD18N2S6adzN0jI7qf6Tf6I8lxVlYcoTfsilitAtuTqILopBt04dF4GjM41NxzHSGOM166rVhflnryNW4HU4UKAGbRcPmHAsNcNaB4E/lqGSL5ntyq3vjUeXcFiW0GbqXc6Weq/imx/knWi6OqUNU6dFOEpYtQASiIe3ki/1kZ40cIWNtIFbU292pMDbGre0QxAkjHD31+Vfgr9BKkfCrVAsnp1dxq60ScMJlaJNirYnIANNnTG+ji4cAC3Cg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	WWuXoWmGplcFYGWQcD8pWtjSef5/wJ5NsG34ZrWnkz2cB0+6kH4GfgGRhU2zn7xFgyDhqz89wwiyslZvdDMGCiczyzcL9MyCtbkLeRpVO5qqLm93D45e4DGjUZOlza2aj0ErKCmT4LQusw/YAMJ5XG8YxiAc6IiCNh9WrcebjpdNy+3l1pdagYrsZ7R33VgT5KnG5FrBW3z3Tp31stxNWnE6dGmzrONtyqWfoFVni1cOmQoEAVlmgQa3Jpr+KhFodxg6TLJKIzNcsqVT5eUYi5YgZ87hXmwLopFRzKZ3LfBgvcPxye45tTaogg5zK3xbFaDjFyDaw267a3LI11f/tlYeAdQA6Rp8jW8zCJp3Iy/WyozeEviQDrwk3/nrmMhuSX4Bq/2HNpmMnnqw/iqKPxAulgFRLVVho7IrLBrdrHQMWBeq0FmeH6C71n9C8bUweDZk9jIKMt4Jd9btD//tP+28yPtmQtzChPgPguoxbT/+Cs9sDVSvs7vnYH5qThQTiOwEvEf3ENe631oeONQ1zaDFliUjfewGKfux4daocLt6x1MB4ZaLq1R+pV+qI0sMbt3u15M6vT7qEDtoUhAFct8U9ATFhRo23ibJWVpAI+0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38fe7cda-3299-4b4f-423d-08df5cd71f81
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:32.9295
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q151c3uk4azSKEAs8W54q7k9k07h4eL3sLj1MH6/EYxqQi1/fgggl8gfEXTUZbWxP8vhKs+z5CqIV89UWMu/WptSfJRhuZQSNjE9G2exo58=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 mlxscore=0 bulkscore=0
 mlxlogscore=999 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-ORIG-GUID: GQXYUYj-nA_HsU91Uko8rti0mjFQDrc7
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b24de4c b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=KMqyDEkU1asO13gELc0A:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13529
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX6W1qDaWi+yvx
 Ym4fUw3OD2YP5dVMa7VOJmnEMTUVxMzre9LsacipWTcg1JhG7uaFsy+8/kJ4TGIuXJrsnfSPgka
 TDq6bdcT2to/U3fZsyDdIGK3MSGS6pkR5jTICj8Dns1x4yP4Rf/R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX919fM9bP+tU0
 2k7/udOaJtxkeeZ4RNk0CEpPiwsQbRsV5DSUZ9CvHt6IFZKFJpAyPSUu9GCAY5rRyR1/fzkO4e3
 AruwRE0uDghb46mpxUZGLXpntk6f8aYZPYft9ISOasjMLa2nlWeqCWEJ3zwzMbHiplhUSrgz2YF
 V7KMHTkVR63Ru9y0oLNFRPa7an+k60D7ea6S/oPIaPi0KMg6yoXguTrRHZmAsIXt8tu8bmp59Ea
 JJBi5osw9dt5Y8r93OCl15hv59YgtKMNHlqPHurUMfP5d0rHz+olS+dj5a0UY5IYL3ffeEu6J20
 fKF9NulkIxs/1KZemAzQSjU8WSmcOcCeF8R685SvMAAfjnjR9AQDQlzK9HpbbtkcVKMsdSokuzV
 Bu1dbs8G1TEXXDqrrf/td5bXXQYvVBZZyv6FwvzHUa+xku0lkpdCrEQTWjkNMyFCsbHPUX2F4Ki
 25T4W7aC0PSa6cEj5o76iqF1lmid320AU4Jzyp0I=
X-Proofpoint-GUID: GQXYUYj-nA_HsU91Uko8rti0mjFQDrc7

OCFS2 stores values up to OCFS2_XATTR_INLINE_SIZE locally. If a
short value is marked external, removal expects a value root, but
namevalue_size_xe() uses the value length to calculate its storage
size. The mismatch can hit BUG_ON() in ocfs2_xa_fill_value_buf().

Reject a nonzero external value at or below the inline size limit in
ocfs2_validate_xattr_entry(). A zero-length external value can be
journaled by ocfs2_xattr_bucket_value_truncate() during inode
deletion, after all its clusters have been removed. Allow that entry
and use its local flag to account for the root during compaction and
removal.

The value-root validator already checks that an empty external entry
has no clusters or live extent records before its storage is reused.

Fixes: 3fc12afa0cea ("ocfs2: Provide ocfs2_xa_fill_value_buf() for external value processing")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 69048acbcc6e..868a7646e6df 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -242,7 +242,7 @@ static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 
 	BUG_ON((value_len > OCFS2_XATTR_INLINE_SIZE) &&
 	       ocfs2_xattr_is_local(xe));
-	return namevalue_size(xe->xe_name_len, value_len);
+	return OCFS2_XATTR_SIZE(xe->xe_name_len) + ocfs2_xattr_value_size(xe);
 }
 
 static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
@@ -262,6 +262,14 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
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
 
@@ -2001,8 +2009,6 @@ static void ocfs2_xa_fill_value_buf(struct ocfs2_xa_loc *loc,
 
 	/* Value bufs are for value trees */
 	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
-	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
-	       (name_size + OCFS2_XATTR_ROOT_SIZE));
 
 	loc->xl_ops->xlo_fill_value_buf(loc, vb);
 	vb->vb_xv =
-- 
2.53.0

