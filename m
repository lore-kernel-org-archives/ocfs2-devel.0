Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639384;
	b=UoYAjiOXiyfosnbsj5irAbtF9HdZZ8hhZgq7O76zkbtdzINdumKAiyvw091HZ+PmP06K
	 l3Axrp/MzTwb7xetmwRQWG9Oq+etniO0E3lBeLHmqaZDjRHSlJI1fRfWUpISzRON9Mard
	 tCd2UKBYFwn98kwVuuUfKNewsr992twwzm0b+pVEvjA5Ci1+v/P05PJZWrSlQqv6T+QV9
	 1R9XEQvFkBUjKWCKcmUw80c3IH78uvA2OZXTmoAiT+CrqpP02ZN9mw1jNeWaNcLcBzEpA
	 H2eNwd1xjXWK2A8ISXCsOvbDDM31jnY+yiYvR1XI16oT7oWkl29GktXRFnrN4E9UR3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639384;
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
	bh=DbeRNDEStwTQOFjCr1180BgkW5C9fkbAr1iWfxVZvKk=;
	b=dfCxY6YjuWDGO83IgL/aFg887SAulE1FjSGzf+0UK4O0w8FnbzhHwb4LfMYw4+88x7UF
	 n7xxtKHi1RIvKCQ+YTzrS3gwWbtd0a2HHKxm2Fdd3bTstHLKlFWmk8BZZ7A6o25YpFPpO
	 qVJdNTx4o94/m2rEjAKJSNWt7dpHmB913FVJHXG+XaRALPqadUR1/7Ibwgx8Orm+WpIa0
	 NEY0QyEDJ/oMC9BHEYESkw2HInij1Jga1hWwH/tsEFjALGFo2Yf9jE48svWOpjpive0yy
	 2zBXOPe3p1LKCyUZi1yOrI9falQkKXVgbIzFODny6fApHXJSeiJzq1J2xKzNK9FrTlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=e1YOJPTZ;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TshKa1wo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ECA606A68A
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0ECA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=e1YOJPTZ;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TshKa1wo
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70Z2Vx480869;
	Mon, 7 Dec 2026 10:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=DbeRNDEStwTQOFjCr1180BgkW5C9fkbAr1iWfxVZvKk=; b=
	e1YOJPTZC9n7H0g69NBGSdRIPcKxA2XIvTGjemFKMm2nJsmXyNyfk7LAAK0i1Uda
	8tktXUzdbLpNOyN150sR/HebFJiMSn+pEe/QoBF3QwhSjkNv5GcNnZt7JOTpfw4Z
	GkpqV3LDKehr+xVErd5ieFzCI8RfrhODe3HNo4BW5yrmBsRqZb9M5WWfXrreaDEa
	57RiAcBn02SCisGI3LCK/uA2Mo7bUoDX9u4j2y/0GZ00XUmXZ/lBnbKGAIXKrWvj
	qAF/rwi3ZjJ8FwIRDsCFLt++MC5XtVz/PXQr+eXAovGZSdXsBbW4zyz19QfBJWde
	0ZYPozTSk/4m+8rC5IGzLg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91a9h5f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:35 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOw0I3768380;
	Mon, 7 Dec 2026 10:29:34 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011030.outbound.protection.outlook.com [52.101.57.30])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtugrd3p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:34 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j/tohGUZoLoiOrbvlAvW2jPKaqyMboWbkQIQd2qt/cz+rRhPN3HeP464ExGuV52NDmQNWtw2VjMTRmKsrHKmXroGolxs6lmyN5PbGj8abv2YD+OMm47gJQMGEMiKQhz+7wqgsLnSlwhw7dSeKq1pYy1Kz+EeLDsJhu8K3UIBGBu5iKEPgiAl9zEC6CJfxXUdHZKMBG6/oPy+wf2AnYqBscRT87006TGiV8t2V5wO4poYlMFIO0m6d40JoWI2Vgi76cwpwebtiAKXlWE8z1AERS63rM/BwXdEFMckI9JBLQsumYMzb2BFGPmbBrMjnuenlO/+N4Gyt7IKx6d61TG5iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DbeRNDEStwTQOFjCr1180BgkW5C9fkbAr1iWfxVZvKk=;
 b=dbdsIerv5bWm8NrYIZFcuWUNF03wBv3JY4X4MsMRgvTYV8Hxx7HxSIIn2ecXllMZU/BFIxgiOQkJRRK60lSD4vZih8gw6jzaH7MsiDDx9ppJGXZgXVZdSu8rUAlQfnYQcunUp7STA6Dq8L2eF3hKWvJIBPdCQMaf0pdohpGKUYEw2yhqnngxHr9sxHEVZxjs/D96a7TmISKhzxWjunLZg+q+egu78cI6yfLVq0GFzp4/n0psoGGLIx9Y54z36ptsUijVPo3HIdqU9A8ursx7eHIqWYqbDGUIWQL+YYakNQUWYQJJS5SujMNAJ8UKUP4sILV6uFKqWscj6sY+DpTUgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DbeRNDEStwTQOFjCr1180BgkW5C9fkbAr1iWfxVZvKk=;
 b=TshKa1woW2zGe/q6yaW271yNzmoQR90ulD8eOrovM6Lz0VAlYMkOvn2GgQS2NeFRSVZ75fVY+lrm7pyWlvRs3ffHZ/MrbHm68t2z1ewZe+GbxHcaGBY+/zABVHIqxVjtmVleZs/MU0olLMxzat6f9+GtroYX3WpeOtIHvlon5K0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:33 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:33 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 05/12] ocfs2: check the space used by xattr values and value roots
Date: Mon,  7 Dec 2026 15:58:49 +0530
Message-ID: <322527d7f6cdb21b1bf6786402e7e394ec0b6481.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0001.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::15) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cde4ed8f-1bfb-428e-c659-08df544cfbbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	b4WggSgstU6pNwtH41YUXfVgUsjHI4dzfdrSJGCOvlA/DvFnjBTfuZUbvmVlQSq20F2qr70ZcYReD5FNeihQkm3WWO/51UpqylCxOh7aOmjItdje36+3IdGXA6t17XuJg6QIShtvBtaSrIcrsswz5eswgZlXDp6FCGLbVayIPVfcx7njV1SRi1uTi7ZEFKytdNfDRARuCmlIO5VUE3QVCCq3QGiOLTn6QzfniGEVMsl5Qt5j+i0cGPUMtmkJjrv6JX09DtgcraSi0rIXKKK+j0vx6K4d/cyF1AHPEn2rHUGkkVQmMQ0op2HtfscyLTQ2zm8zaOURYS8p8vfPMQwvMPzmTzyLR/ocMrYC8FjF++zYyal49xi7Zhy8IxTyHj4HdLLUPPjnAZ4mvGsv6JUE3nzdGsMnrVNjt9467A3j0OcOk1SnATvagsokh+pMkvBsC6L12owizTF8CSQN5xQBj9xm6LSEzE8gNldjpH9DrS+F8svATXdEOS3uT11PtAmRmDcqbwWEpwZqEck4UOHC3ObxDVx6E42BFtU7l/Uoo4J9sM8XF/1rx/yaMIc30ycVTbCKFH0n2tdAnAyPt5vGR90rmF5i6p2KGkK5PP2dVBwfitsURj43rmN3r7Mvh4LspIvX5fUFIyi1GMLjIJp3DF22GczXcD34PG1fZ3W3sR4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gyqt+HsVmK0Bv7KAPtXom/z1LlcllmGCzpd4LXcySdXz1apx+kz8eiDtZDJi?=
 =?us-ascii?Q?cKGuUSGcsP+eI40CJDtkiL35OR7Mplxt2eHgjiIRB1zOlPRVoS5GHpuz3B+j?=
 =?us-ascii?Q?Sc3sLS4liwmtPOxk1E1ecEgSsjlKEyywpl71hoS/RCmPz9vPqEz9atzZY4pG?=
 =?us-ascii?Q?1WHlyAxsbCWXvyd9iwOHFdcM5oihKEA/rjjPo2M3e1zYMoCB+ftLxGSQuIQo?=
 =?us-ascii?Q?WO+gXhR3x0nicujY4/GrK52TYaYjAXeiLI9kydjOyYBdgIJ3NWb4keLbEngN?=
 =?us-ascii?Q?MbeY9NKfTZwvNy8sQ/08lLNPTsnihn3F1XHt7sZutyEpNaeK+5Rvil+yhjaT?=
 =?us-ascii?Q?6L/Mj6nsfEClHu+rUyJRNHllC/H1Y+/iMa7CJmhIpSHBWCGKmbSo8M2wYCu8?=
 =?us-ascii?Q?Sk3Gs5hKXG1lGMmbL+JCGWU8LOe4OR4aRLFuDlTYAAr2nyLlg880+/qNSidM?=
 =?us-ascii?Q?u4/H8hlyAdVXh6G4vn462+qpdA8HB1rFTkQC6OFzZImDkZItGgb1Y/ZJcWfu?=
 =?us-ascii?Q?SkhWreiwrniTWCB9t1exHOHEAqTLrAX11JV4bodg1vMsKXManaX/5X4D69Ut?=
 =?us-ascii?Q?otSaWWNpTLt0/gh7xvDpcZlcwBGqtCkyAegZkp32xarTHijizeZ1pCW1KM4x?=
 =?us-ascii?Q?DY6RDnFTS3Gp/YE+DBv+Sg5HlB+BmIhHyX9hYiHKQjB1FxXaBU7uJKgO+JOA?=
 =?us-ascii?Q?Oc4Nzjq6GnyZLOXd9kwNjDwFt/yPvx/cYQeTaDxnb1cYsx/3jE606czFL5/P?=
 =?us-ascii?Q?7bIMhTFEwwAFfFwFcV4GObddjqUkipDqWQWRAGffhT8Y7N2ZQqk9M7ffSY6u?=
 =?us-ascii?Q?dtClQxwHucmAjX4SzLCGjtBRwgsWLMD1AtoI37PnAAGPy7zVZiFqX0JHm5/j?=
 =?us-ascii?Q?CQoTwQLag895vYYgJep3tidPggBuV19Rojg4Cc0EU42e7un+Vx5R3Ymn/Ful?=
 =?us-ascii?Q?YAz9zniBVWsc3zdbbCpzsUxLcVwjRxWeNBuZvUNob0z9oZr3s/k9LpwStJmg?=
 =?us-ascii?Q?q0UrDoUg29H9Ojgg41StbbG8OCRqh7OUGsWSKTlPX5gKRN5sgaHHMXO47puT?=
 =?us-ascii?Q?WTdqHf2SK91tOuKjlHoq0l3ZDAc48g66vQzxLuBFQmIO3PNAOIdXZB3q5l73?=
 =?us-ascii?Q?w7MoF2IBZ8T2UmQCiH+x6Z7wWurTzLjZBRiwT9/9C2lHxptJXoRDC6eOWeUx?=
 =?us-ascii?Q?QPPuzlgRYcq7ZjeKYEwWY9s5aQll+K6F7G2w4eNE4H8rMdQLqARGb9yX0Kh7?=
 =?us-ascii?Q?j0+XoN0c9VHp89MwyBBatvt3l2lYbwPb+HnCjGkEdOIsOG13YTB0I+xb7hfl?=
 =?us-ascii?Q?gHgcMj+VEGWdiTODT8+LvJQFtiyz+tvFiWwyw9Norg2Dwe4k/SO2HQwccrai?=
 =?us-ascii?Q?4MdHKLYIIFrVYE8IkfxRr9C4gEc0ujo0Cgmcf+ih4qGG7TAfwnXUVx91+3Vb?=
 =?us-ascii?Q?nBlA/Pityik7G40BZfRteYpTSrvlNR/Lurpu6qwgRUmMqSG+Eaiws+Y1Gwga?=
 =?us-ascii?Q?swwvJAgUXXlnXUJzzMfmB9IUx9yyUrhsrMcOt59H3n5anIQN5fHVoNpfdqXA?=
 =?us-ascii?Q?2fXdz9zSYsY2PIuZbhlHREazMr2LFXybX/BMpNJfcsJXUam7Beyjfcwmr20D?=
 =?us-ascii?Q?ByGH0NypWmih5YjE5ucXkpK7v/EfpeTpG9ONOmJjTDC3yMSseVOIua1MIM+p?=
 =?us-ascii?Q?j4R8i9zXYePJ+V94Oo9IdZtd+IBcxHlrbxJHgwuEGytw0mvu5IIKnEZB+eHC?=
 =?us-ascii?Q?cX/dL7UB+DEgg7A7iPa1qs6RgqSuzdVcU1UyCP//+jaUIXDJ2aEM070sVLDH?=
X-MS-Exchange-AntiSpam-MessageData-1: 7Y2qyrUFRdi3Hxadk6WM7iFeSjV6Z7S5rrc=
X-Exchange-RoutingPolicyChecked:
	HixOmCpqE8QfNHSpVcXJ31r+L8Oa1LScX/O6iRORi1OwunVLUtolRfWxFXCu1XMiSUhVyKt4VYy9IAWHoj+J+rb+sZTckn8QB6VMGyDrlPMdnJgiDrheEiObjGEOkaLVPxVYufmoA/NgwRjHbnci/98ART49y7cqkKRJWrWxaPU8au+Ssv9I94ewfTJA1XybOs4K92xjXFm0Y+WMKW+MyIHvMDa9WZWgJNBRlwE+AK7Kdv81FYkGAFvMt97X10X0yk+PqiTaDI78ggzKsSQ8bY4zwxvD400U9+X18v3w89/eBC8xIOZCDaVOMVSWJGdDNpd1ZCi/UlEfTye1Odw/4w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Mzi1sNnTksessgI8tPChjsjNkKVlYiH2+zkPf5pd/H/EReHGmeJ0/NcD+9EdGrptEwa8wcqTq/s618G5AZzQBTxtwbCdjM503pkkilCpnpxjI7OZ8PN3/iMEJY6JO5XTI0V7zk1fmqv6Px7Ij6Y2IUGQ4SIvzEgHqefPUxKsUoEiMuuReaXUV8VeFIyThFVZVYh7Mjvv1DyLU3upod/ptxU4waOEV/CpulGn9bjMiI20dv/zHiV78N0hdP/WI+JuQNrLH8ZQthkQcyVvK0uRAp63qSOfsOwMfxtnPp2a8wNf0J9drpTK3vWN6d2n9cAoLu7Aj9k+pG09rAXeaVH9uUEGtpI+79MHnSdgaIJwrNASR5af+4CQsNMvLiKFu+piuoBfW3dMgvCprV8f6OyNkFEUUqvKndUgCQ6tSCz4H/eBh9Mz23LHZPZ3HL8pNrastgkBMK/Dnun1hcsQLIR8TCDscxoq2skS9xrqCgGoNWEogfMGWhKVnfQRarELkSAVcnjOlzkJfwAR3nJWVOjKQj0PcNNBj1Rspuuy5cz6VMeUc1g3bgnU30jd2ZyUs69+pDtAP/X9Fdy084M6V63CoKs5RrTJGviWmSbukI8UXLk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cde4ed8f-1bfb-428e-c659-08df544cfbbb
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:33.0727
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jiy3ZObkvIN6hV41MWu/e6SNJ/iXCqxoz+BEsP+lpOz2fnmbXy/cec6VYwxP9hgJIvHOiN0fC1Apky7tVysu/ZBHoyy8266H+3I56rnUxB0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 mlxlogscore=999 bulkscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-GUID: Kwp7XmtBH0LcHt32imtVqJyM9ZWuV2r5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX8smN/6eR1wPr
 GE3StVJKhx0iFFMbBb1Jp+DuZd09d231UfGNlzvc7AAS30JWgbIk+OL7b/kRdriLr/sEvKNQPde
 G3vrI7eo4mU76CSChCxKohh5NNKiGvfGAVosaL+tHaPayNHUMIWgp2YL1jyLfhQ5lTJtOgrj+f0
 F73rzIV0PyoiZatutwshCDv5hNes35oRVlWAy1HdFzFVFi9RkT4XJOjx50kWsDSnMSXtSPcG0lD
 7+FqzJSh9aFPxAFyOwAt2pD0/TQ466etdJIkyRhvhQbLhm/gwmqfaZvIckzCOXEPI956NOi3jxl
 UBmRbrcSsIINUn8v+krLVGIAwGRpxokWWMXtWhfkKQnyfxowUzyRCsFoqxELTXA3DGEOWXu39oM
 CYeAUjZarqmjl1RXRcl4m8vDn1uzeB1ET7l2f3s0dxP0UJxumh3HYJyBO4dlcBGW26Ba4FkErxn
 CR3QlyBCFFOLOa51+dttD/esF6/QLgEwQmT+JmrU=
X-Proofpoint-ORIG-GUID: Kwp7XmtBH0LcHt32imtVqJyM9ZWuV2r5
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b168a8f b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=YkXTqUl3u6tSG2Vs:21 a=xqWC_Br6kY4A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8
 a=I2gAtuLQwPMyX5EvJcsA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13532
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX+aCeIjSj4BIQ
 QY8lXKm/6ctmDvymJNwD6PWfnpNEGXr+BnNLxikfb8GDBOLnaNgjQAY78UcfX9gGttcqaAwiiwF
 6d+YQR0odIVLqQpJOl3k4ym9nI8Z9fo/mqxwwFIzOVG0c2IVkb0o

ocfs2_validate_xattr_entries_flat() and ocfs2_validate_xattr_bucket()
check the length of a local value, but compaction also moves its
alignment padding. For an external value, both checks cover only the
root header. The extent record that follows it can lie past the end
of the block.

Use ocfs2_xattr_value_size() in both checks so the entire local
value or external value root fits.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 38 +++++++++++++++-----------------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 9a7e73a5a87c..249202f1f315 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -228,6 +228,14 @@ static int namevalue_size_xi(struct ocfs2_xattr_info *xi)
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
@@ -1145,8 +1153,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		size_t value_offset, value_size;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1165,18 +1172,12 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		/* Cover value padding and the full extent root. */
+		value_size = ocfs2_xattr_value_size(xe);
+		if (value_size > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr in block %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 	}
 
 	return 0;
@@ -1298,7 +1299,6 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1321,18 +1321,10 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 					   "Invalid xattr bucket %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		if (ocfs2_xattr_value_size(xe) > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr bucket %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 	}
 
 	return 0;
-- 
2.53.0

