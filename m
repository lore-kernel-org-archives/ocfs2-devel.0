Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578311;
	b=GDPsFAQ38PD/4bRmJyGkZHJd9RJLmi1hJg83vtRGIuK6RsoAmQRmgut4J9nlselK4iRt
	 URQL/1u4DCKGatL1zfATAc9yUN8HZEuQ84yuYpqp1MiipMS/sK1EyPYoNfG2tMyzgWjZ8
	 ckbZQYJig2niZfAUIt4YEhvHos8uffkmCNM2QlesFwyxZ2UVJgMmxhXR4zjjgPaB/8HK/
	 7NdhOc+xGEva8hayOSKjVe6cp+SLB9nbsxAVK2AZJx9M9nVJzCkdYAz00dB7n7GfvXUMf
	 gdEHW4bD3QEnLfk6esUBkQU+ohw5CEy2rKn/N9NcHBsHXoLVwWGkMs8zXvK9pGhaIXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578311;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=;
	b=ebnP/vvDi+t02tI2aopDmWXIeO8YV5IFyMKDJNwRCutxUYwSiyztj96Il8ZaXcLcHuPv
	 6qIiZhBJKyisdCjeQ85KJdtUKVy/oZelMTF3rXJk1+RJrewUed6X8oAARYmzij3dbHwh+
	 lAt4iaik9nOP5Pih0eHy/YFTFDCjaxp4uFT35fk1nPG7nQJIuCmq3CkhAu+CorRLkLyqK
	 FQxFETV5H9JsNNCiF7t2CWWm5jhsm4dW6FKweZUhXmTvALUDoGGvPpfVPHAu/sZS2qY0p
	 x693PlU6BRUrbHG3ltUa9oz1QCLvSBmkcOux7MH/wzg/qFqxGhojPiyxp79FRmQcK7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=DnvIojcM;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ummmho5s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCC8606A32F
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=DnvIojcM;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Ummmho5s
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI690CE1467977;
	Fri, 18 Dec 2026 07:18:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=; b=
	DnvIojcMiqwjAzApwMK/gytqGmCW4pna0rQ0RhTQ3XlZ6ajXn2w4EVnK4Lj3diYk
	gjxYvvq2Ns9Z1uUsjEVSLS51Sfg9W5VORaCAt9PY2zrTCMAuHlo2bE9mNyJ67P1c
	fWTuFKEy1wuZvWHhl5F4W2v8HYbozmTs44AKwNfdCZu9VN+aEBUqpbhC6pqB2vOq
	ylfTwhCQ9jyqzLdfpvTaMxDnE3fyt9haWf4t6O7d8QkGoLFFAWXdGJx0RUz9qsgz
	kGRZw7oDeOoMilmMRF/xUnJdNKBLTu2XbHpKt8SK9N2ZrEljc0aRy9arEGTIT7/6
	LIffrDLO7GlyKULNQ8fF7A==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhq2c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:18 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6vI40541712;
	Fri, 18 Dec 2026 07:18:17 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013000.outbound.protection.outlook.com [40.107.201.0])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn0118kxb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:17 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PGV7W892/zmQcMclT98UUsK9BZHjEEZeuv4K3ffB8iFnCJa0EDPpofhRBXbBApKRlUXtbVtU8ZP57gKtlemlpW6olwsCmvdXg2mk1VhkRAsyU6ydCN6Y1lFMPRyCxJpo8BL0JMcfcdkrk+3jBhKIC9z6LMyrO6rDBDv7E8wwX1L92aEUIFntLB7jGHwbTZ+gqVv1GKblgFs/eNE3cmO5I2LkKya79wJg04wOHTAxENi+6aRt3EGtyhAN72HNgShTDcV3lFTO9L59lRsN9U8wj6BdCOzRmjauyZfGG04Co2DSbow+cmaZ88w27MdUj9e9/tlvt1OZObm9aU2ulEpqyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=;
 b=WZpqm5X4QYsb/C77cHOxGUR2/zsOcRmRbR8ypn5ZuG0aeiYpANLkXOjY7/DFuJxRKnQI+asP9M9HbX1PFcq+U1aK1PyBCCvFtL3VJalgmjVj895nO8NSxqDIGBmpxHU3E0jkyPAghTsTZ1geOJF9JE3nEZlKdVbbFi9rqr0c83s6MKWllQSSTu2vvcI276dCLepWnSVGvNX6LK9hvU+EWO93fs3SGWu8of8cJcNRTA6jGUr1izmFuwWYFIcgIa4JJab4McemnXZVVnYGlQTf1dxGmouHQ1hDb5xTkxtKbXR9NJl3JsMEqNNJJs1fgQecU0a+snm02U5y1jvnX7vs/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8ANw/MzH8HGTH9+KUZN0d5CkEM+FoYt3REJ0WdLgEVs=;
 b=Ummmho5s8t1GyWWee2u8rsaXy2D3gB2f/Zr47cgdSRlaDUTdA1g/Wixa8bMayBMJipUAwUwQizSiMPdCiyjWWtrTywZxOaoT9wKK/pEdbWxVePhmuqADCszEu69ilKzXBaND8VL2/TvTHs+5KhSioln5ETi6C8l8jVjaeme2INE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:13 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:13 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 03/12] ocfs2: reject xattr bucket entries that overlap the header
Date: Fri, 18 Dec 2026 12:47:23 +0530
Message-ID: <5cdcbc7e86e2708c1e02058fd66c8749d7a382fd.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0025.apcprd02.prod.outlook.com
 (2603:1096:4:195::21) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 76c35c0e-acc2-45c9-2ae0-08df5cd7142b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+UVCoHAjVRxAdoTabDvvnKozUBNstPtXX51VzSjL9E7MT5VdDuY8ZG80WK8qZ/tpw3ewN9s2RWGkKpkW5PyXhXnPWbzL08JmFlm27vNcrSVD2GGh4Jqam43aD+Nl6vSMBjAvSgfmWP3NMpwKKkhbveb6Re4/UFcqTomX1cfjEELYu9xo56JbHNF2NH8vw5WFWE141XM/8UDQ7eszOY2O0rUvAEQM2YwhycZFSNJr9vPd4H8dNVUjRgpgokbHlXFoytpe3UyjxDWy1Q8bLq+albe6WnqN/Zk4XjfXFt0feSQrvmwAu7UkKWYxLC+MYbFHOW6NJig+DXcsQ4XhDcMrnJqXP3WxG4iB7jRXJZAeRQ4GRGTrxj2wAA/zc+/36BLW7GrT1KqCATa/6UPYxIbpS0OalLqo/sTeuaBCy1F9aBOegtd1SXqVy8Fi5SSNopz0CosfdsUQOHMgpONdYWdQ4T5WwNBILYQLcpq/iKwvv3/X3KtsLXZhJvT10ZqKe7JW2f3AJT0z/wBdIDO7o0XWLb0QelLoMc6STg210z8X9doNhXCbiAAKbmBdyLR7BxO/TgraWs4cbJcLyyVG8RMI0pMOtqXQAIV26dvnHj4VQtE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?d1ekYczUFLyWGhfLg4aOfsMV9LidfK/3TrM3RgBpVpWaTwhynxUcHWG7/ATq?=
 =?us-ascii?Q?jsawVxl0xnmTVAz7yRZ/Ly+qAhOD8HTPiiLgMKaTtCMxRcxpAB4VrlKtDG5F?=
 =?us-ascii?Q?unlzj/FKKRXYu5u+FsC/EnQWuVS0lQBZ83dNe7bgF/MTT6JOi4JqE0vqqaxT?=
 =?us-ascii?Q?NBnDkAf+qOs7RyD/ULAaE1TtAKqUTrWygqMgYlQ2behfGf6Kqp55VmhCwuB2?=
 =?us-ascii?Q?YH5HPp2ZOZfCkGnNvVSN96MKhfel/RG2HFU4eZFdVLA4C4RNJrkLNbrDTKGZ?=
 =?us-ascii?Q?U+S2ndkBJekd7miNfz7+LLzVJcdBQUX/GJN19PQZk1h/UJolXeQiW2nmUBAW?=
 =?us-ascii?Q?zkQcgfI+OcKdHurTnQkUuudsnuRFXfHrFzDWsO/s97yqapTxUJP141GeDTmV?=
 =?us-ascii?Q?waqUEGyX//EC5H6iEHRMUr8oSqu0lCE9nGAUiSjoZcuiUWmT8GzcH8CDo5yI?=
 =?us-ascii?Q?wIn47h8Gj0D3lCTGf4EhQThWgW6mN47FD+x2YrakaKuscPaon5+r75jstyOS?=
 =?us-ascii?Q?J7iAWQq30xXST4XYb/t27+zg4cdmC6LNsSn2NpSXvKrLlfZ97ACsbozUzhrq?=
 =?us-ascii?Q?+gf5ldGard27Lw03y5K8DjdpLiWKaNQpYeTHPv2Q7WL3KTmtJl4F1iIX1hWC?=
 =?us-ascii?Q?gamA6V8ACilqGwQnyIWF+RFD4DMFe/FzsvoLLhW5ISNEvzYqNuUMkStAae/n?=
 =?us-ascii?Q?xjUm9NwgzbtW8D5tbnCkpAI9X7GbGibwpbe9GWNnhmdMceMK3imGF/jXKE8v?=
 =?us-ascii?Q?dSZ/S/dI3HQZDPi6Tmy6I0cZQkvFaIzMyQO3XLCpaqbPa2znrn2OnoG/AENA?=
 =?us-ascii?Q?nctOkOiBPf+2Rp2h9D1nQ9s46PlZgk9YBub9nJHhYrxKb84BKj4DHRqE39BU?=
 =?us-ascii?Q?e/TyJkBjbyQnkQsxVtJ3hbsky5EETK4XAdgjCvToVZFA9zTyx0J6vWsihTdn?=
 =?us-ascii?Q?kGQvyjU9c753OOO+kXnHadvVmjX0GwETndYDTFuwt2I0pQrb0Ej84ZvioC0y?=
 =?us-ascii?Q?6gF9qLBegLJvK/nzEJ4kB8YjjH36EzkZkTqCFuUgWVqsa2XE+imlPaeLYFrv?=
 =?us-ascii?Q?a4wHY7YAApY0KCT6xrPZ8jf4vRw/O07Z2kwds0TrMAo62WQ2HaePfy0E3XGO?=
 =?us-ascii?Q?xSxijrwRt6PDKE+P6rZb4Oe+wexz57O8H0ALb3vSmwu646gErf4zc1VIeEzb?=
 =?us-ascii?Q?hTw83LeMkGlZ1pDCf8gSYbLMY4QtOQCSL2lwaldeuDFLb62Rc2GHAyXufROU?=
 =?us-ascii?Q?9/n2PjFB6vbYIKVUYYJiceDpex9Xgx+Ri8Ewa+Zuc0olz4DCD1qoCj7E86ZP?=
 =?us-ascii?Q?0h/fftItFM3MNDx8M7nDEY+hpA1MBNbUWy0Z8yfhr7mAvCX6zkFdIMdCW1Wy?=
 =?us-ascii?Q?GvRfoZ4EZydpvUlFMEaPUPDfizlQP03pAplcAr4KFlfLf+21xwzViDXsvA0A?=
 =?us-ascii?Q?LTQkRiheP9UoK+U2JLnrmu+xdJfVVLweyQjvGnC7GJjyI6t8Rur1DAFIILMW?=
 =?us-ascii?Q?eXA9PFUenHoMejr6uA33pFYMlhmFexps+9rxT1OXCQ6z9Ko0UCb5X38nQa8I?=
 =?us-ascii?Q?oy33hwVy3qMpe6tMImUCTlag3tTXAoiTRVoqNhae4oLfi+dUJw1usUmeCn11?=
 =?us-ascii?Q?l3wO857VXjJ57g4/8jaoux+jKb8tku1jJPvUSEmazJpwb7YDIz5pXCRbrA4g?=
 =?us-ascii?Q?2bHtAk4ltvOXutwUOzPtdKKS9bTG2qhEIQhl+0Lc5PuEQXJdXc5iv99qwfZK?=
 =?us-ascii?Q?90bN4JAKbXO8gbl+axtIczcvGWqXsfWYHWos/M0k3wpAVaBFMaVsWgeQUHJv?=
X-MS-Exchange-AntiSpam-MessageData-1: ISnBC6usVOXVj2s6p7E9BIZYAlAuB3aCUk8=
X-Exchange-RoutingPolicyChecked:
	oSRcryQYhe7wKwE9V2vEgCWmsaPFbHKN+BW8gkvPjJXH30tG6QP2yGPAyX2VbAOIOz7NHiKSHY7RUEQ5h5Fs94Hxm8w3YFGs+tUURyAKpnB6xKkDm9zMZPeXgyxRXOsNCT4VF8fjybSh84qtFoLXfvbD1fxYKYdgcJ0v1ykbdHf0snvRKXe0z1yFhX/e3lMioD+DzIY2/7LLwvv9tB/g1gSg0RGygwm1DtVIXlqP2AcdkthYUESGI1eSvmP18PjYSTtnKmywX7A+3jPO0GXIvzSFCoCYrw5Ys4/AbkDPOIoAqpKiJ89LDXvYo7B0qyXnhiIgLwqhXGShob3RhnP4kg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yk9+gKezww96bRJIO0ZGxlBbMI8hmTYHtEsyku2phA9mankddcF3uB6NK5x5UvNjlGlNg8btRQCHwUCJ0IHdVeH9+r2sX4ah3BwgzHLmxllqgIN5doUXBawcThlWlvK/L86Ztw0fQDul0qCw9tpZSv2K06O9gLfdI5CcHnjFcMccUsNrPJSHhzzf10BgvkSfSqSoWVLu7TMWjODd3TEYzF4rA2XvC8Ir2lWCemgRTwbX8MW/POYv9W74TCRaqRhNTWZf+6d53x2r0dTERMxmKjnnRHwb1oK820IVHOdlW309tIJH4xm3jvI09KHfV6KGyJ4ertNTZ7WM5O6UmoPWgvBKf3hD1Gmesuiix/B/O2yIW7EaMB+w8Y2ILl/MLN/nIs1nRkHgcRN2gcYTKUCvVHyywSC2OxGUP6lDhxkrRmgse1xPjj1TnGGvwYjLhdmQsbV0b+DqCQRvKwfYYETdHe/v6K/JZtmvVz75Mw0RZtNL/DvTnKbfvamrb4DbwBhnbsckNodZMc9n5mlx82uAJdzdeTXg+swbSIt5O0aydoLHfArtx1slBrFxGqMSC2aXtP0J/JHu5UvYblSt6Q2Rxqfrk04wrEtI9ZEhHbqgBF4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c35c0e-acc2-45c9-2ae0-08df5cd7142b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:13.7255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fxWxnx5S892PwT3kfAPmBF27H0l1/cOGRW+53KyIj1zouUlpzdigkMJj42BMVnipYQ0oKlrWn+GGii4UFx7Om6rceiYRtY2i0KVteO8r/HA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-GUID: wl_7d1LxOT-65nrKQwd6ErNhApsxtDMI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX8ugQH1PNaBd2
 vvJ5mt1ZjhqZN7f3WVv2vjU+onaMFukBjbMWMTcEtWbYtSCPk6HxZluVfxfc5444Ib9tNnYAcGb
 Womre/QssUhQfF4v/NiIDeJprK5LQ5LwXVZNadRGhLH3vECBW04g
X-Proofpoint-ORIG-GUID: wl_7d1LxOT-65nrKQwd6ErNhApsxtDMI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX63MQaMBbYrip
 qVTC8n2a4Dy8xYLUlljAO86u7SKagVM0aZBUncIuGZrrHTyESsn13FnhpF2r6Rvb39W5mMyB1e5
 m3uLl85xJeh075j5qpYNwWmVYERhkn38XpRaiUNKrvj0e9AUAOzfFtOTyBaNV+UoDj0WI8nb7OS
 uRfH3kwOuueZ86XPRsgWy9nBr2GEqp1Vxv7ve1MQChTqcOWp3MQ1KQwLMzEAY8mlNcu9swOly6/
 +zuBtiuKJ+rvF8CgYgj2QgBLOoCE2BkZvW8qidMv5QJ1635Gk0bXcc28HmOq5NCFKKCPsVtWR3+
 wqMq4YZKWyYdqIJmA6pcMwa6wd4Huuzwla5OK+DfyU+Fvs2Jn7SwsU/zfi9SOeAyFYbAwyZFlZO
 5lFVuE6Ha7IaOstldERvQEfz4xzsDyRbfjFmj4j4ed4cBZUTZPbBFa6pXs3kw2QD256y0DRgWpW
 XNCmzY5H78OC0WfQWcQ==
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24de3a cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=w7RSh8BcLZZv001Tw8EA:9 a=GvGzcOZaWPEFPQC_NcjD:22

A bucket stores the xattr header and entry array before the names and
values. The bounds check allows a name to start inside the header. If
the name is empty, its value starts at that same offset and can overlap
xh_check, the field that stores the bucket's CRC and ECC.

OCFS2 computes those check values over the whole bucket with xh_check
cleared so the checksum does not include itself. To verify a read,
ocfs2_block_check_validate_bhs() saves the stored CRC and ECC, clears
xh_check in the cached buffer, recomputes the CRC, then restores the
saved fields. The caller holds osb_xattr_lock during verification and
releases it before validating the xattr entries.

Two readers can hold the inode and xattr locks in shared mode. While
one verifies the checksum, the other can read an external value root
that overlaps xh_check and see a zero cluster count in place of the
stored CRC.

Require each name to start after the entry array before computing a
pointer to its value. Use the bucket-relative offset because the entry
array can span multiple blocks.

Fixes: 2cf82b46d5e4 ("ocfs2: validate external xattr entries when reading metadata")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 2d32cba2a36f..d9ce7a79a92f 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -1280,7 +1280,8 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		if (ret)
 			return ret;
 
-		if (name_offset >= region_size || block_off >= bucket->bu_blocks)
+		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
+		    name_offset >= region_size || block_off >= bucket->bu_blocks)
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d name is out of bounds\n",
 					   (unsigned long long)blkno, i);
-- 
2.53.0

