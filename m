Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458207;
	b=UkmudYILAGwtYR6llENbDAzwNts5qiro8k4SRXMtei6FV8X5t2D0kIYxPkmyi8jCjPfT
	 q7wz5bVXCKUmaQRffi58HG6iNfDMFalLLqVeV0M2SGc1qDJrWKSz7RC+EPLizlWQIfdK6
	 edH8mW84jrJl+cPaI/a0lL2aXd4dntAGSUrb0z7YHwjWlnEUwAB57Q7yVExBhklCUNuLD
	 hyZCZqJ0naP5fi08gvanRSi2efrZT2Sacy5liFVsiWzBjVz6rm9xRU765msh3TRtqboe5
	 b5ec0As+ZLu3fP7JJGvqdk8HQ7nlLRQgKZtwlry4eacUAK3ik/Pc4/hN7tVRxVwqrqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458207;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=SlCnGaFm1MkIP1X0hUsMUFO2bZYOMXfluRf8/lZsJNw=;
	b=mAXVdLu+vULZIq7smm+Mn0A5W9XoTIlElJIpaT170eAs+1ZpTFXksegWcuFyqUx16wSW
	 hZLqAeZf/14fQ9te0Qej6ypznbYnW3UOW+6uxk5aWsQ3VKUo9AmYitPS7G0oB4eN0x2w/
	 HxEhqORXjMzUdV06+XZi8cvoYfs+xV/lWE5c+w1+03hFXV9KaWkcWFqaWN8uj6ch63/Nd
	 tOH31umDiojpxLF6WL2uoXirSmLe5nMA0qru9ErfKYIumqsP49n2K8U5dd4LOl0fRTgux
	 ApCe5wUwXMMB++H6csG6kFreOfNem8gHd0m8Upm5tCb3DJchDC+OkBHBZM+3T4mGbEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=m98tZY47;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=IjTyIXpO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40009606A335;
	Sat,  5 Dec 2026 08:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40009606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=m98tZY47;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=IjTyIXpO
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B56xR1x861057;
	Sat, 5 Dec 2026 08:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=SlCnGaFm1MkIP1X0hUsMUFO2bZYOMXfluRf8/lZsJNw=; b=
	m98tZY47i/wd8/ISna6loAl4/DKRrw6X/CeCAcK/Kbszq0zKb8qwH6AKapi9I33P
	JmTMc55Ef66wo4pnqWJCXsa/6Y61+kVImJJZDHhTNxnzm2nPeuzChyh5pDDwPNc5
	hV355QnJXTX+yp7TspuAoEoiA7C7sa7rr48sZnkZxEgK3t3ikvjNtyA7xFyd7r6j
	5qx6y0fslHtO6Lk9+jnZgYGynlFcqmP/RM8U/6ASYypKuCgEIsLr7oL+r3uImpMm
	YNTyu+Nu+4vY+o7YGutTne56CgIEIl9TRqwnbykwLmhcJx50k+bq+9b+LP3Qs5SL
	4eHI3c5cwmsDGztxIF4n4A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanag3jm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 08:09:58 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55E23W1666936;
	Sat, 5 Dec 2026 08:09:57 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010031.outbound.protection.outlook.com [52.101.85.31])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jc929633b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 08:09:57 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IYScAEetTgQaG3KWJ/bmHpwl+YasIoxxxo15M98SXj7pnvXdhgE/OqBlVTGt8HM5FG2JUY6KH+yD36CFNqnBdZIKbtzAAQlUj7ZCAV+F1GiMCKyJN2qg1z+DLelf2hUnnkmXc3FwuXmle2dAv9JYYtX+WDNOlcotaf4pY5ugoqL06xDcyih55v+j/r6xtDTpPgYRM5IUPQUAFJF/S2iro/qF2WHmNbeH2KqrKEM5hlGnAuaCFlZtJTqti3ZxWxovb/2ALNQqSfNSbvfQTTcz6BaB6enF9Z5HZy+OcyYSi95qnq8+3YoSWJT2Ww3KMKiexMJsZxForDuk0o/c83jilA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SlCnGaFm1MkIP1X0hUsMUFO2bZYOMXfluRf8/lZsJNw=;
 b=JITSpqythbGfGAtferilCQecFwgDW1YjSf5uc8YcSfHscmgSmDw+Km4XlLPHuMHCCR6J81srMZi19IuwFInfVZuW0AIw8s6roVSUbnrJc7XI7U69TkusOggCysgHp5nOspIQluFebmyBqmgq266OJ4tlZpYKeUnwRe70fzx5rudkFbA5pNf/Ra7IJsguqw8tI+882Ok6mMlPj30apS8w3h0uby4bF49CEY99sH+4R4ihNseJadnH+ItSEYYZ+sJS2MUlE2wZr7RgZT+AaqLmLWVFsmsHUCwnp7Vn8hq04Q/J1Xq8ONI/64MHHNSioJCBrufie28V0l2qGQg/ibpTXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SlCnGaFm1MkIP1X0hUsMUFO2bZYOMXfluRf8/lZsJNw=;
 b=IjTyIXpOUR8upXRgjj3QnltX+7afpn4byc7uA7qNf56FU7EolKKL9LHaqVFBBqhgDxiwzdWKB4qGsgPATPQ6cPRiGteYQALiZGBYRo/MdPjhxqOzCAcQL2HtLCxwOGmlRRdDSiL0RPojiqO4UlI5BhPqLGj50C7kxwvAtKrWAk8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 PH7PR10MB6967.namprd10.prod.outlook.com (2603:10b6:510:271::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:09:54 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 08:09:54 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v3 9/9] ocfs2: use the bucket accessor when restoring xattr search
Date: Sat,  5 Dec 2026 13:39:00 +0530
Message-ID: <f0fc3c1dca07f6957bf31fcc757786c1a09299df.1796458015.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796458015.git.siddh.raman.pant@oracle.com>
References: <cover.1796458015.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0208.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e9::16) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c9d48584-6ba7-40b1-e39e-08df52a724d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|10067099003|261021121427099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	36Lgw7ws3zdjlk8BaedYsUB4V/sadUKUmTRv6hEemLuOqzaG8A7rlfUEsTPvrxPLPxEJRmFoWM4bglxHqmP1e62zgpOH7epT01WmHiHWIeGQixgTtfpVwuvoC16RlfV9G3ygQ1whxlm5d+Iq2LLp1fuFNuMUGanpIcBfAwQPzXq27PFONU1r2ESoFdKyf6LAHzDhjKKkRTBQHzZ+y7XLdmxU4HNlwUEB8IK/hZwMnouALCN11u+/LxsF3s30CLfwXtTb3yCjoF7AWyYTb8kQ/XTMkd/TT7C0mNq8ejAG1JYXakEoXIxSPuqmgjtMDUppGm28uFg0PUjTLroIplqN4SHiy80A0BYZYC0hYDHnF4fhkGjF7OGYIWfIOyoJi8+bueFK9xInvHhi6yd+y46PuvtxuZVKHwRipfIP1CfSMHwnbfVD4Qdqk3Cagnc5JBCvlwJzxRc/GSR1vf6aCEHDKuYTECimXJ0H14kdQKGDpLvRmF6QKfV5fjzLiTCfa+a35lpp8GjwsWkUN5edYLOAKc7Dvc1/c2oUfXgmieZXuq/W/Zcdhdi9kllm76Zv/ADxSMHjXgxxb122WWWpt493gOLdNvqrST1CBoviKqNYeXV4dIL9y4f8lZuVJLrrqXFbBL8mhFPgXqzFTPUuQXibT8jaXLRJXlxR0y7PlFR+iTI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QGK8DJeDaZpQobho25tevrCrjefmy8KxGTmlGF/CRDrgFCyrBsTJO9OBV/sL?=
 =?us-ascii?Q?/SaHkYGjxo0Cb00qBDTXzsj6M3OBJDhoYkG076U/zxiqKbX3ta3tFVoejwTu?=
 =?us-ascii?Q?9LTMy5X6IAp5TxajdQsAkdey7cM71om/3xI7myYyq/0e8NEWbAzQdeEuhiNB?=
 =?us-ascii?Q?njTKo9QgeF2fr/8UOAclV+BFmdr0KQ+333JArasIojViOybxcdTTh/GW2cSH?=
 =?us-ascii?Q?sHDOWgbGYY0g6bmMiib5ylc+Dmwdny1f2LUUjmgjlvHZR/sVhI+MbZYFTaaq?=
 =?us-ascii?Q?WFY1C75Q7YjTN2v7Lq23pFxpOKCytcpwgumlENuEc9GMnTyHwkE1G3zpf7BI?=
 =?us-ascii?Q?8iWI3HI7fpkuo5aqQWTGSd9aPxtEtaPzCPnPsEi02FVoAXA0cGdKabcg8/uy?=
 =?us-ascii?Q?JEs6uYloWhVR2S59Y821AeNPsp1Hb/sxhe02KVWiAlBz1nJ6R3cjUNnZ0ULD?=
 =?us-ascii?Q?A8jqPmbezsYxKSMStwLbObKljNaefYVx9kpZ2gunJxMUfL/QfHz8nselxO0s?=
 =?us-ascii?Q?VtxzAQPyd+ptDFCX1erQ5JtZGCK0ycQLawsj54FYRBftTwR5p1/yTCNjzde3?=
 =?us-ascii?Q?fTcOmhxR6wP1f7ZvOWegJnVectaFd5RP99QALLTCnmQl4A5uHuN7wcQK5KBO?=
 =?us-ascii?Q?+74edtRC2Kae4s+n3vzzqsJbcJeSwT1EyMhpDAlWhvM/8oSEZ3MORP0SlzPq?=
 =?us-ascii?Q?cFXz116A8idhGACPhgzuXkrNp3DKVabvp2eSFjn9QE+o/XBKsmAw1GF9pH+K?=
 =?us-ascii?Q?hYNTJAp4bZRT2rsNpZT5TOP6hEPvu2Ebcdlyslm1z4Tejw9Av2j4GtNXVngJ?=
 =?us-ascii?Q?Nq2TciVBqBluAXOtUn2K5+QXHU9bWikEkpmbVV4b6ZbH8ov42yyNStGfzh0i?=
 =?us-ascii?Q?LuxYYzYHPvBgB4uYHJRMtoo3V2Ylp6pKd7HQp6X+6IK3UL6ul4H/pkekj2D2?=
 =?us-ascii?Q?z2sUokDuHRSc+bhJzzCMxN/C5QprgP9iLYv1GxWazY3jAg25tisXsegZGfoN?=
 =?us-ascii?Q?ZvFqydFiLgQEXa0M6Q7/NpZE21g0R4G6yiyu4cHGs6e5UxRkhVZHepAb95nF?=
 =?us-ascii?Q?3xH6kYAo7PTBMYL+0y9CEQ3Z5NAS4UWD5D83BQLzvvvC7cBLsDZ0E1Zf2Hz2?=
 =?us-ascii?Q?Tvjv5OUtMJmE8lOMVjubEGf9q+yRhc9KHZwJn9AA3QcyxO28MmZq1vseB8LK?=
 =?us-ascii?Q?ppfX4PHSme2AXP2RFli5D1m4xPKvQAdsjcgR0NqAGaEyaKgO3662zrSVLe50?=
 =?us-ascii?Q?IeQIHI07qo/Jd1pxXIZbkbi9e6fibyRDswrNmj7mzApDYV1R7lr6BM/SxHkO?=
 =?us-ascii?Q?1c7KDuLNDt4mOjrG81WVyDeCZx6lmj27+pBGoHpebzeHEDsScs4jMtfU+IkX?=
 =?us-ascii?Q?lLnk2LyNkHSyZjFvkKZu0IlX432gAxFal+6chYLVvUkQYKtuJ6lfKFXht6M1?=
 =?us-ascii?Q?d7JCJuZma6P4Crbc42AjplRELWkYKZCIOktt/dAY9Hc7N5r2fCxLHdvXykF+?=
 =?us-ascii?Q?eHvmdnf48gXceLixYuDv1MhvCyUWolYJEnOdjQ8FjwSmCSwE27sBitLjfClU?=
 =?us-ascii?Q?APo4vHMvW+TxHSUZlk5KtAVqEUmhsL+l6K7AV5z+rYw6dJZv6zlqn9XNqI/N?=
 =?us-ascii?Q?n10a1tUFOQFhKqAFioXQofma/WtFKuysAYtCMVKR9hq8utTWQ8TIo3xx7GEC?=
 =?us-ascii?Q?RsqWRpPJSngbgXIwMfkdZrWVc2l//kCcJMg7RHIiyDqDT65G3gGidYQEQLrC?=
 =?us-ascii?Q?F1lD9AbWWl8S7rbnLwTIBdGc759cm6NIFqE4dgqH2qMvmPmtGv3O9cvE8szV?=
X-MS-Exchange-AntiSpam-MessageData-1: 5XPVBH9zcVZwpOXKzVR1jiGP9V5307xqeiQ=
X-Exchange-RoutingPolicyChecked:
	CMfv4RnWStE1c2ga9TSS9Qrtugl/1wSRgsK6yl3eTEzuDABJ+i9OXyCXGjhdQzAB6tMci7omGn2EIq14uIxG4F+cYJm21TxyTuf4ysP3r5FFPncgShPjtANWEPQ5QkLtRrkQgszlCnKpae0Y1aPLhxj3PvOxaztNFpvgqpoDPIgg9IT6OJEfLsvU9uI6O+yOBYVJiUTZQLoLFzXV4laLNx21S50ruHyyKQ0+bll4CONnGlDUpWhkBmMAPksF71AHkKuAbF6pxMYj/358+CJXP7LwKx00si4kChW77traXjDNBLf0GUekG3h7Va+FYnCkcCb3L2klCsNy+qODyMjn/w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	F9yDk+OY+Wtn26pjepPKiJvHQDCP1i+HaotJLAWqW0dvw61as2fi1Zx22K2+GdwIow4Iny4LQkRV3oWy55Qw7l8aPtAJstUHBLZFXulNwAKrrIIF9o7h/Ec4DPcA2oiHpJhgxbj/9Uelgcf+CnsNYaufTNr2u7+RuPKXnP52s+43tmfLk0ZPvscoWc8fV910dOHvXTkzrbahscZAoXb+3MfO4Mayh/314n2k3uddPEusompwE1kcq+o+aPtCwpT4nfExGHASrsM+jleeZoQ/Sfo4vgu69zFX9qYmWg5pRyAgR7GrUM13HlRxUtz7Bd6H8eANGDOgTTGBoiXxPTMC2osp1wF02G6vC1mW9QFpd6lC83UpfrZDrAWdF77P1EZzVr1FB6K6zxzeb1ZBQ25DFnTJzSesajQ97r1SGlib7JYejOnyxJULguW0rU+jvhmOapW2/g3yq06zwtvhH7CffMX/3Gnb9Vn96D/X6d5mkmZRSlBOhr3RIxZyKupP6EEOVLNk0TraIygfgsCzg16JvCj8MptSSjbIlPpKNyIV7xjT6mntQGrlgwpPB5+jP+2zoDqiED/bBQdsMCg5DVferjNSNkzQnOpxDsL3gmEjEqw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9d48584-6ba7-40b1-e39e-08df52a724d9
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:09:54.2528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t63WNmKg+Ih4MmJwjSO2orzWqO1Tqql9YoF1Ww/5CIaI3lK7SzzoZ3V6ium71ULlR6PUq4F5Li8JfxvLsKgSEObXxPpveiMp20p+oZL5jC4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6967
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 suspectscore=0
 bulkscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612050032
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfXxS3xjccdMmsU
 NdQE5ITkhmQDlpbreNU2eIHI/3c34pet6pY3DIMoCHRY9o8qdyJb6tFs3dDgPXwO5Ogo9aOB+RI
 dIi3PNvVMtSqIKoR+7jiiQAomcPesx2dMxZKWjn33pcAC7gz3FTH
X-Proofpoint-GUID: -IsyaF2yo5hvNONnYPXgVClfAR26E15Q
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b13c6d6 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=hFZ8nodPW6Hbl2LkvtAA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: -IsyaF2yo5hvNONnYPXgVClfAR26E15Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzMiBTYWx0ZWRfX4eKIkJLIgx1o
 vjS0o2W1GUg6QEF/2t8NJa4NEGTcT1Wiphi1rsr2GsmKfpJXBpY7NtZ1Fa96u+XwDFSmkW80BA1
 CMubZDgpJpBTZIoEB5jXAwl2+bBeMZ0Yp/cC4Z8j4urOwruob1zDWY9Af1N784faoc00S5WET6u
 MdYZQgAAd02RQ2jEQ+/NY8ae5uRX8zK1mOLHQkv+84agT75wT36i/wMHcXVp9frP1PxflGjNzzK
 099bbjp7rnBMtIKIZEG/NJAHhkmVUzW5ArBqIsBOKFjlvEk5sPK1TQ4Kimvzj5jpD9XaTYI1Xtm
 8TrGBdjU0ddKKOkj4T8Z2WtE8mf17zfPiPbUbWgOnGOdWMCZRmfnJODAXrK8WDxO3dvbtb95D3j
 2KMm81lp5k8Ov2hSmrgk3Wwwj18f1/mlkXkrmctWflpUKGA6hhcGq2o983T9EnB1zMw5lF1h9Jb
 YNVC+M2fopRWtkTSuJy3RvMpQLqq3eXGKSoW7vUk=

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
index 9f21a0d3ebae..f786867a666d 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4824,16 +4824,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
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

