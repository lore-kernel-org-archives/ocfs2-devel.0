Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639380;
	b=SeUIIu89dkTrr1lhIVs1RDaHcEmQApsch3C8SoopwTrrl6eoza82rCe3Z1RfqeTH1Ch3
	 FRK2x9IeGp6L/2kZJmjfCiV6OBWVJRE/5a13Gp1px93EVLfXtp1dMqW1r2sMiIfsfUSAq
	 B2jwAHq3RyQOgdKgaavICLoHVmRdw31ul+vLWRQfdxYI++raLyksAeE9bt67cGmBhcDOp
	 A5yGnrqLD98IoUdG4ddigyo+T/Q814I4XwfVZ91Oec7mt6j4UlRi4NERdXlW11BGlHl0X
	 AP2T0xZfgeqBq7Kf0BPu8QqQi6W1GH20YXGaf0zp+dGlWtpFLeoWD/GgY04+V/6QP1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639380;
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
	bh=lrAwS+pZMTXSO5l9qh70t+5n1d5iN0JsV81GKFK9Wiw=;
	b=tZGQOzRiU0u9Z9vx0dd/I5mhNLoV9Yb8hd/GVKpAHz7RRkDH49F7vya34eEVvN3Ff4BZ
	 OKtBu6WumokX0hPf9HZ85nINZJ1s5VwfdTO1whh0xsXJ9/1IRcehFBwo3Pny/M4Hae8s9
	 gdjUiHQJt1rmABz/yzrqi9gJq+HKLq7qGZTlhikmPwZddwsmO+Tx727VEBEJ2gbWTtiG7
	 apvY6g6ndSiIQ8UyTVQ8S2pUuoNHXIiq80MyNco/CFSkaT5CBZqEyA4IhPPYu6r8ixqPB
	 r7DoL0V0MYU2B3tyhzZDIt/XWOP2WYHhQ8DSs+JrjYxTEc62hDdSPUUSK/2oBxwrbmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=MJBXLvnk;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=wAgZ1945;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A4A606A330
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A4A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=MJBXLvnk;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=wAgZ1945
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71vlTe1748680;
	Mon, 7 Dec 2026 10:29:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=lrAwS+pZMTXSO5l9qh70t+5n1d5iN0JsV81GKFK9Wiw=; b=
	MJBXLvnk8KxQgWKyQl6FKPTWUNcQ+PszeVCZkFyE5Bj0cW32ZAhWU5q35M08JO87
	0MKqkAqiWiC5N6g2viWzaymQYpIleOsmPsjqXgv4CkNqhaZ03eOw0v1L2R9mVmVD
	DKjb3dxP1RuFz07LVSkjMnbRG/KHHh+DL7S2EM3g2xNsa5Dn4BmW69Un9INUfM9x
	QT7pTWF6bSMTCNY9ESejbZgsEHhEFHeluG8Kc7MWPlCc0QzY6dRGA/+1WsPUPSp2
	TK9Fb5rv5sr39KnMAvRG9IvfIon+MTOo5Pk6Uq/Fsx5ZpzQ9VN43LqbuorBCSrvl
	JnIDSRMjdDYy3gUu88GArQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0hgxp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:29:32 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AP1OI3768798;
	Mon, 7 Dec 2026 10:29:31 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011046.outbound.protection.outlook.com [52.101.57.46])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtugrd2p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:29:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mSPZI0xiFT8CU+HMhSY2eB8YIX9CDSGVC/o/JpZb3NSqENsEuvIlM+JORMTrdwlDyK8kZ8b+MAtJB4+spuqwhav+xRjHrh2Dzf0N3qLMXc6oNOQ5gVcFour2BXGzZda/JwbhAT+RoH4ZyVTfD6R9aSbTXvJRd89HemTYzgy0Gifnk3f3zzPCcPNcAGoVbInTASTEVS+lRkUCOkTQWFvxpfjpjzFrLiGOKZce3+UcradHGPmP4jcDgTSQPD78BOHy64HSqT5cXp65QRfjZUkizZnBDcXILlbxC48in7TD5F9890JEyDcYfHjeT4JkXoiXi/S7LUSy5SRJmTpmaFIsqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lrAwS+pZMTXSO5l9qh70t+5n1d5iN0JsV81GKFK9Wiw=;
 b=tYvVCWcdlZO5iIMaglqHJbzRdR3QE7sg5uRjvh/ZRaC1Ed8bKhLiZH1f+TCJb0NyUddCDOTJiZDi4+4T2Z6oE9//fWggsYJzyMvr8weJCBtlXeNgRFKAGtJFFc2l28c/4uLCGGP2YO+h+ReIIt9OzuqqqJBgo4v9Fuwyo8jCQ20C2h3z3Yai8anh6FTJeEiydw+ODnNSSd2YmHz1ELbvET05hDf18+u/NIIkXN3ih3v2vwCxvoi4FYSkc4IxwKVQdBQWuhiQTNHFM27kl6usdFZX9+MJbFm3HTjneFq5r6T3Eh8vEx7ryfKDIXPiYmxgXyfEvY9BkJ/a/ddRjY/QiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lrAwS+pZMTXSO5l9qh70t+5n1d5iN0JsV81GKFK9Wiw=;
 b=wAgZ1945ftWWHairSu7dD8BH45OmqrwCefcnMhT+NBd0/lMI7xYmMEKe2PgYSHng4ulcfTWNS/iAUP6rri7AqwWPgUeH4IbnBVtU2zsHBHH0FgH3/Ie+kbC0vBdwsRqok6id1RZ5d9eZj3rlorkroe+nTyUxwnWJrFJBLaE6lUc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:29:29 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:29:28 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 04/12] ocfs2: check the layout of cached xattr blocks
Date: Mon,  7 Dec 2026 15:58:48 +0530
Message-ID: <e30ca3d66920b91079d53750cfe3e48fdb16155f.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA0PR01CA0040.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::9) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 13b02950-bfda-401f-65b8-08df544cf8f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	izJ/X6KIq8tGy5rfDsfk6y9fIgrcwFUQCz/UCTkr6U5oksPBbiV9bu4FSieSgZZer0o23Xo1jbW2T6lwnbqlmWGcqLh7C6ZGxo0sEdmHsnGmUgfRDwLmOXwWhq9BARhx96vKhuzkBiB2q5f4MFSwPqZ99cAxFJvh6fcPOXD365hj4TSsY5fMAwSxgpmpNjD4OowjdJzKJ3RY5h+uXLokVTbvVU9JQ+jkzmXmxDGcvLOq8DDyfOmLpojC8mTNjgfypUJTO+j1EpMPAr7nnqLGwVZ7vbOcdAFfU86wpPHQnL1ZkrUdyaqk3/WxIgYImOTHV6/IoDeviUoJokKWA/4zbL5f0mC+6hcclS6SYNZqBklHBwkpx1GdElPwXAhvGvnGf5bdNjbnrsbKLtfGMt5okHpaVq4tGIZYL8FBTQh/L+uySPdDAHNVUe1Zn4m/K3lZCm6azNKXq82mgSHtkkqx2+zJAo4Wf9Zx11BEIgqrqee69gWIqfoQMWVzg6yqCzibwVCIPugSCKOHu+za5d8IQz2pQbvJvdjPLUfxbjJlDg76OMjt7V83040yfDUUsuDYO6fFDCqbZL2FmrGmn/hxmH0f+mS9QBG+h3+hSfWRCLY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gk8vnNUi/X9Mx6SYFqxLiHhHb6unYAuMQeD5eGGHO/0Xd+5ma/e4vx/QG/Z1?=
 =?us-ascii?Q?Ry2uOQW8D9JO6758LWQbq9mSEcIRPWzFBxr9JCk6Xo2Xv4SjIWZbOxeCVbk9?=
 =?us-ascii?Q?fAKS8in+Nex3N4Or0xXYL2MiAT8mCTdI5xhJNN777fy4AUPwU1NXmRGOFEFO?=
 =?us-ascii?Q?/uJ5x7i/8MpL2PFq6Houys7QXtH667cTdNndxxYCnzJ26sQ/fjA4HXC79tVp?=
 =?us-ascii?Q?lu2ECyAp9Ccv5ZAVtaZ4hsIzcbO1R16syIylcSkHXumXn0IJ+60ggbsGFLHm?=
 =?us-ascii?Q?DhDpIx+wS3iukVoyvoeZyvD/J4J2ollgRN5m5GKcLSJiKl9TIdRlDeIrROZb?=
 =?us-ascii?Q?K1Xooj5uoqxqSBdLBKay8MqeHo34e8gAl7UOKtFq0zlLeWzOKil1oC5nhJmM?=
 =?us-ascii?Q?F+1S5xcl9RjUgK9bwYZEbwK2iJi8QDOyvPpNtzJOzFLCjnWzrp6RLKnoq7kv?=
 =?us-ascii?Q?53hhqAj/W/BYHkr6TsVVbkXWd4FmJsai5UsV9Rc42FS64idtuN7+umj9xUj0?=
 =?us-ascii?Q?Bpwm0aKD7MU7znamaQpCql2xujXrLDede8X5T7GX5Si2WlUsW1hqqyvKDuOm?=
 =?us-ascii?Q?gjnCCCCVZMDwpGb9lc8VtttycgZtxS4ySxvPzEv5Hitm0TjsZ+oxXEHks0a7?=
 =?us-ascii?Q?4c2TQxnHMxD+0vDTY/+u0wowoxDB3gWXRD8FaB8+R6w9l4piV4FkuzRwaxPI?=
 =?us-ascii?Q?GG24vo4KO7sa8UilKm0c8/DbnkhRXNmUc8t2Az17K7wmamCzQ09viMe/t8Zl?=
 =?us-ascii?Q?9rqjEv1cFFnl4rMRdE97VMf2xxhs/Wwdjkvqvzu/IDvXn2z2jReTxkXRWO7E?=
 =?us-ascii?Q?gErDmJxXD5PXpPtOcJ54KGkDDoAPnnvrg7f6+xKJ8/KavhzaaeaMQjL1tFU8?=
 =?us-ascii?Q?ihs5zUQLNCmXghu3MXrc5Wo5F5JvIIImIob/9UtdyTsRcFQ0Ax1aPbGVtBQl?=
 =?us-ascii?Q?xDrJgy6v5ITU6um/Crnh1iNSOHDvxUvAT7ZKiQ1bJtZShKf3H3BsHqFiWUMr?=
 =?us-ascii?Q?mIArIzRa84BW+uU3aAa0nl8cYtdrl59Oyupxw1611SLkktbv0H1+Er8vvn7Y?=
 =?us-ascii?Q?fBH+Kxq5Y4G35E4Ck5JBQxU0HBQxn20n0pcbBpnb5fTzuUvT73E2KATLD6RX?=
 =?us-ascii?Q?l2aMSxMRXNZb9NknGnR+WI6TGDZ+5qPjTSFFAVpuJa0RdkiLIeI+4Y9vR9cz?=
 =?us-ascii?Q?hQTl+LJcITu8u0ZmPip18dDR69ft+QMaS4welqPr7OEwOTstLtP4Vb8WDYtv?=
 =?us-ascii?Q?SqZUN09yLqnrFvu/0kxu6IlYQZvz8r9jqEGcx2Dy2gzLqP6uZDXU7tY4aYPc?=
 =?us-ascii?Q?0J/RlnU6nfWFQa8u1V2MeOx7OuloyVlO7HOAHRrnuO5xFN7CLOVIu9xjV9ft?=
 =?us-ascii?Q?aVoKjy23LubfYjz2c7bJoF/vV7U/KkBLHvxinGjQeB7VcJxaqFzVNQkpqR5V?=
 =?us-ascii?Q?AUbbbbDoBfY6eosElvXj8g1ISI/LtQe+PKJEd8s/klxdnUPtXuz/pkSHcJiK?=
 =?us-ascii?Q?3K0vGW9Bt7Ub2L9vw2j/Wb8k2BxTzY/Ht4lJHek5SatqLART77G5ujIgxVYA?=
 =?us-ascii?Q?n5W4YdjDSqxp1e1+uOPejK15s9aeBJwdhCjuMlakALSTdxG2QiGbiSovjBv4?=
 =?us-ascii?Q?oTn+7eGYdFed3tw0TOa2lm8mYB+dKAnIIEZ9nqP+Oum215upxOx78QW3+7q1?=
 =?us-ascii?Q?8GZTb/+ZzZK7hznF+xLjSnSrX6KZWH4/VW5Q2RLvfFwAc7isurWiUZPhvYBE?=
 =?us-ascii?Q?LUpafezO3hmfe+V4RbP/0qm+Z0udsb/HbyXCN03t9FRgpbzQPZdX92i9NKm8?=
X-MS-Exchange-AntiSpam-MessageData-1: sYnBlHDHNtLw8xhiScqjSqLmwlmgAPlPqO4=
X-Exchange-RoutingPolicyChecked:
	EONwcYskmfu7IdC78+o1IyRiwiZQMZhV7kkAoE1E2C3xbijvMHrGsiOZnDjK1sMZueTa6ufhxFvJSTLtPtoGQOhw3P8Y8/mYYSW1zhokjKxB8Ex/AoH6ZC6aCxmf+kqkt/5T0zYMLXGsAPBZ4npvEPrZiGMTHOsZF9mFNb2vIDRXN29tkKJwXutO46SVl251JyZmRwuRsvZAPMcqNF3Y2xLJpFaXCtE4wJISKJGeDTPLjbs6P622IX/Bw79dOSVC3OXOe9FFVUA0zlvHnL1KuB+8+Zq1lRee0XF2wLGecO/GTEgRSrt8l8jLToS1HEoqbcL+crj3eCFIFniUueOoQg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	0dw97EfI80/XVSn4paZwbSH6TrXFNLlSGYrlHDZZpYbWSSnA64c8RoohhlUPwUOpCFfR0WsUXgR2gDP58OqNSPca6P/Dt/4NFokLzgAHT+OnzkbO3Y7B+HYAuWwg6ggP7hHnue6N54+CQDUGC9HPOgGQ/CWqGQgDLgReSOrkNbN0oIYx3xb82WAvP+/T+icM+A4FynRYtHMALui8IyCYAnQyg48gXh2sE/CUr+kkUYZCr9o5u5fdOgxZixJYdjZQJIuBm1Xv1xllm4RrYO1Ma+CjEcNiEK7MJpW0sWX2KATY0vr+dYW2CKyU1aK1UBYL/DzJLp6tV8P2lsM+smW8DNPJX5O7BJigZoVCUXezTlc/3c2cwSWNpCI9Sf7OkjmLknA8nrXFe+1PXPkQl+vrEEPI3yE7Hn8VgbrdPyybBLGzqtinSuunYst0qQ+xgKxUsLBg9Xqgr4jQuyzoNIkBWJXbgM6jVTRNAXMAJw2UcnQcJ7R8CoS7FH4Uesu5Ctoxv71ycDbYx+Sk09mFSUSqzC2uI4ljJwwVzAzcxIbHrhuAiE3rYEuptp5UFxth22PFJKcNyTiVUBDyoKU++kDCCtSJByB4rN4r/xR03qKx4ps=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13b02950-bfda-401f-65b8-08df544cf8f1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:29:28.4156
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RBWt40jXRAGv0om9GL/pX/CEKZcZwtLbwnc8LY5/wdsRc43FU/2GZlhKWw+Q5RsIkkllsTDSW8D9pf60u66t5KuDSTwAwVp0iJry2/v/TjM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 mlxlogscore=999 bulkscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX1H5Gs1lwMG3b
 SqAUNuPQ32i6SAnuBKZth31R0E5TwnOEXwnEk8fdRTpDGRBP2BVof9oQnBmFK/t5pi9EcfVav74
 a/SU8FL6fokEUSIbyvDvx3kURJp2bAM0YDWrtDfk08LG5eUnr2aZ
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b168a8c b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=4q5LAHvWwsAGtkjn8bMA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-GUID: FAN7bWCfq3vDUMv713qEnphV_HLSDXC4
X-Proofpoint-ORIG-GUID: FAN7bWCfq3vDUMv713qEnphV_HLSDXC4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX8yC9ebaBM7LP
 duZZZGsaqs/3vFMnRgngn05JUhDYPALmSj3SvFt76jgeCSzp6XqdleGIS6JEEZ6ORrOR3c4R0Q+
 4dNTtHzQzYcXI7yPo3bxnVY126d7OSmEv8Nch8WRWVIGmknUqpEtlfZ88yNfxfGN+jDcX9XnpFO
 lvzdCswRCbIRhuQgsJgK7hHxIaHjsSaESHJHTF/eiq9jj9pHxhcsr7tdczrElfV6S7/1+AN+ANw
 EnhE3LZ3YscovAXXKL8iLZd2/n5zEY6GUL5isWkBUSPJBpVOyDxIXbPgbTw17Hqe8tHxf3Dr0fA
 GZ1po30kH+KlAA2LRn5a1fYKtDwfmGLJKMyN3kc9t6kb7HXrWmcrLWXGc7eN/WjQIUTvsy1E7Zt
 +JbPan/40T4a70y0Ujm5DHg6lULqfOVaDMMlCzj6ki3GTNjZU0CWa/ktuV/25GU7c+1ZiTeQLSN
 A21leuqW5IqyrTUGxWHSDHrSmDN8N7+vEE1A/yYg=

An inode's metadata cache records disk block numbers. A cache hit
skips the read validator, even if the block entered the cache through
a different path. In particular, an external xattr value is plain data
and reading it does not run a metadata validator.

On a corrupt filesystem, an inode can point to its own on-disk inode
as its xattr block. Lookup then interprets inode fields as attribute
names and values. Another way to reach the same bypass is for an
external value and the inode's xattr block to share a disk block.
Reading the value first lets subsequent xattr operations use entries
that would have failed validation on a disk read. If setxattr()
reuses an entry whose value size is zero but whose extent root still
claims allocated clusters, resizing can fail. The error path assumes
the old size was nonzero and hits BUG_ON(!orig_value_size).

Reject a pointer to the inode itself and check the block layout on
every xattr block lookup. Keep the layout check in the disk validator
too, so a malformed block fails before the read can mark it cached.
Keep checksum verification in the disk validator because a dirty
buffer can carry its previous checksum until the journal freezes it
for writing.

Fixes: 970e4936d7d1 ("ocfs2: Validate metadata only when it's read from disk.")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Link: https://sashiko.dev/#/patchset/cover.1796629656.git.siddh.raman.pant@oracle.com?part=7
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 38 +++++++++++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index d9ce7a79a92f..9a7e73a5a87c 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -416,6 +416,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					     size_t region_size);
 static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 				       u64 blkno);
+static int ocfs2_check_xattr_block_layout(struct super_block *sb,
+					  struct buffer_head *bh);
 
 /* Read the xattr bucket at xb_blkno */
 static int ocfs2_read_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
@@ -497,7 +499,6 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
 				      struct buffer_head *bh)
 {
 	int rc;
-	struct ocfs2_extent_list *el;
 	struct ocfs2_xattr_block *xb =
 		(struct ocfs2_xattr_block *)bh->b_data;
 
@@ -514,9 +515,15 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
 	if (rc)
 		return rc;
 
-	/*
-	 * Errors after here are fatal
-	 */
+	return ocfs2_check_xattr_block_layout(sb, bh);
+}
+
+static int ocfs2_check_xattr_block_layout(struct super_block *sb,
+					  struct buffer_head *bh)
+{
+	struct ocfs2_extent_list *el;
+	struct ocfs2_xattr_block *xb =
+		(struct ocfs2_xattr_block *)bh->b_data;
 
 	if (!OCFS2_IS_VALID_XATTR_BLOCK(xb)) {
 		return ocfs2_error(sb,
@@ -613,12 +620,29 @@ static int ocfs2_read_xattr_block(struct inode *inode, u64 xb_blkno,
 	int rc;
 	struct buffer_head *tmp = *bh;
 
+	if (xb_blkno == OCFS2_I(inode)->ip_blkno)
+		return ocfs2_error(inode->i_sb,
+				   "Inode %llu points to itself as its xattr block\n",
+				   (unsigned long long)xb_blkno);
+
 	rc = ocfs2_read_block(INODE_CACHE(inode), xb_blkno, &tmp,
 			      ocfs2_validate_xattr_block);
+	if (rc)
+		return rc;
 
-	/* If ocfs2_read_block() got us a new bh, pass it up. */
-	if (!rc && !*bh)
-		*bh = tmp;
+	/**
+	 * A cache hit can return a block previously read as external value
+	 * data. Check its layout before interpreting it as xattr metadata.
+	 * Only verify ECC on disk reads because the journal updates the
+	 * checksum when it freezes the buffer for writing.
+	 */
+	rc = ocfs2_check_xattr_block_layout(inode->i_sb, tmp);
+	if (!*bh) {
+		if (rc)
+			brelse(tmp);
+		else
+			*bh = tmp;
+	}
 
 	return rc;
 }
-- 
2.53.0

