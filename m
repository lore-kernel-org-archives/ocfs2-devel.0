Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465723;
	b=pU29GUWtK0975eVUmT4KbUcmLeCo0vV8undIfq9wQzuTy0/f1JkozbFjfM7C1QMlYlwH
	 4Wf1n416cLcX32ZpfLk0ss4ublctEFrh57lt7Z47D4J6KzvR5CpU6QI2V2b74HKYCenIM
	 MyMNj04F+cVORsMewKugFaGGwCNnMYHI3M2s3+MCXMrF+lI6mbb8gMnnSgMJs9aPTgizc
	 P3RkRHdNldNAzoYsREe2patQgLt4ExBU7pdICNbHXGqLQScqXwicpa4+uuwGNXGansx4o
	 v6BzPJLl6EOSHhHnGYc1zKUeBpkgSb5qkE6MGSRtLAgs+CbCY5F16V0I/wJCez1Ajvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465723;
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
	bh=RhhxuXrSV1fRadWkE+KrvjyflQg9m5pDwru6jnnGoHI=;
	b=iVCRTt5p2SJOlKO9p4Z/iLPW/TvPyZaBAr1582VxVn2t57VN6qt+ZqwTb4zF/sHzeTb4
	 BFoh6lWgKCVkrw2kWubqZqltvpiqci9iuKkZ1GGphC0i1netFQ6kRig7+gWPEamjwcUt+
	 9Q6n6YAvhLiIpUQ/g8kP8R6xELUwXj4ZFrO5qw59n384A9V7QSa9N/NZlBuuT9lDt2eFv
	 oPJdGYqLwMqIjOZs5HwMhd+3Mq8SACOZEbbkWKjnUNxPg7+WS4VHLGw9Jj9NcoJEAUhyu
	 E9xYAIhcKp55HnXmPJenKI3AEIOBYXeYBP6ECfF2evD3x4rawx4CSgaYXvEu3Et0I4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=BHmuKz5b;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ARIGxOgg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2A7606A338
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 10:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2A7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=BHmuKz5b;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ARIGxOgg
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5AFCLr2048773;
	Sat, 5 Dec 2026 10:15:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=RhhxuXrSV1fRadWkE+KrvjyflQg9m5pDwru6jnnGoHI=; b=
	BHmuKz5biPR5xjZgdG5gJjH7B36U2LFikw7E7Yg4+P4DmfQe1RWnuqgu73zognlV
	u9Eu2DA+/yvPvAiGGUiS8+C0nBt6/mNoJmtwSaca2Rssy2BNJJA7PvlScbLiYbvR
	ifqLOWfYLUzPmfJmwNGrtbswNdYZ12J6z3QLf91vGFfJMnTmstFBfHDYGqXDsOsV
	+q/thoMAhjwcNX3k4ntZEIEb67m2XBBdBW90FezPyeTse1hWN713xtmb4jxQokZW
	SFmVR8cP5E4Ted/pQgLl4ldEvg/O/h4PdiQiJ3XZL0UARb29vj/WYDJQEHwAanQT
	r0MDa7fmTKoh7/splqb0ag==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0g69v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 05 Dec 2026 10:15:11 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5ABJh52145763;
	Sat, 5 Dec 2026 10:15:11 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013026.outbound.protection.outlook.com [40.93.201.26])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jcgn00192-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Sat, 05 Dec 2026 10:15:11 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p+zsC315SqUs3YCHhgFk+Dg0SBBvneGKn9/wCb3Bj8Caa/TA66/at6yECvaKA3lDi6TRUovfNcYp0Y6YcEXTTJNklS9sm2vuBRrO+GmCNsxZpWRsLTqZaDW2994FJaf5SF+5PHoZqFe7dt/k3dyobKU5XqrwlyC+Anw6PHpNxiz5c8+o/48OG+2R+Dk38P/1OHTTwSPu25OOahKJQD64CzjFCEc247ApNKj4ebypCebtSxA7hJdLU0JmTx7Iz5HSVQ++RlUIVg43ZcxCgud7apRnmEC2vYTBWh5UwT/bH11KCSWY/mGwYfkOIxNef16hQQGswPngYNXVHd6l/W+e8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RhhxuXrSV1fRadWkE+KrvjyflQg9m5pDwru6jnnGoHI=;
 b=rsXoLBOTqf/Wke5I9GijfZtFxITYSWI4Ad5JQ1Hylh4ZKDH5cxOqBard66D9ZxmErlnwztIg8RnrZspllCq8udmRD4p3UunriPRlp4gN31nQA6ihJnVPOVt71Q8ZrUIUexUGAzWYKAyUJTbn60orQhY6fGZsWux17FDi4SPCScMbQjVGUGXDuZdIfJ4gXVSnS+MNBa6B4jH69vu6uVkG6kTEBWb15ZLnxK4DYr4Tu0TxNfZ6Ot8YR1NlF9vOXVVMzB8TU8SzKnAqr/JGr5/JgXxJYjLTq8iYnl3YoDHLdp61PhLudL0JzyHIE1bUvtmnRVdplaBeCIoQ8V1jpQQkyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RhhxuXrSV1fRadWkE+KrvjyflQg9m5pDwru6jnnGoHI=;
 b=ARIGxOggN2I3xhxMDWaxP78ZtJTAlEnPV7/vZvWTJBSs0LFETl3ts4PfLY+iABqVOBwiALFw8Llt1MnTt8iiccWe7QMPx33QxruJ/I+dxYmTBJ7JbdMQLC8S0dAui0v1Tvb15KCktYvgdXZt6sksjVob0PYHR36FsJ6H9gv+mJk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CH0PR10MB5100.namprd10.prod.outlook.com (2603:10b6:610:df::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Sat, 5 Dec 2026 10:15:09 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 10:15:09 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v4 6/9] ocfs2: reject overlapping entries in xattr blocks
Date: Sat,  5 Dec 2026 15:44:22 +0530
Message-ID: <00b90e82febd1dbbd6f7280d61955d788c94ac1a.1796465362.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796465362.git.siddh.raman.pant@oracle.com>
References: <cover.1796465362.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4PR01CA0020.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26e::6) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CH0PR10MB5100:EE_
X-MS-Office365-Filtering-Correlation-Id: dd346029-d9b6-40fc-3ee6-08df52b8a3e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|1800799024|23010399003|376014|6133799003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WbwYT6xDWTofMK8kgyBZjhtNxbjUaWrNPTyB4dj9CgjCF+RvOleoYz+0ngAJpf1j5P8Dm9yuBikg1x1njopzc3Ap10HbVPlhSERscbblY1CRiTpHYbKbg81iHWRpcL43NovonIWpbrC3Fbw6DPM14gOcjlweq7kPn69cvfElluDIg377vps65pxZusPertgUbupKwy9enR1W3tmk3uQajGu+p0k6qfieUi4qMGyLgrbfNDmGCPE7OZZteqqQWP8kY0+SrSNsMnMTXCnVLfMU5jaMruAIPD9deOp2CNZUHYgBFzrL4jZd9Q1BxwNcxTm+xNnO23phNZB+h1SxBJmsjh1PsBcwmr+8N7WowNBavpXM7T+jPm2IE16DttjUWKWrVPd4xtz9qd/Hjnv+EHcYlKpNS7KPyTJvh4KlB1uw1ORnBZWj1UPL9oZmX4bpcG66jZOIQw2NY6fTAbtTW4uQCuRyEnBTVSDoteDvvTuEdx2PCoO8HbsDC3X0j4AQJBDOWbSz8cnVfSxaBgVhur/u/FWo+I3QLWviJRo4RRIDrSyNbQobl6Si+26GEo/+uZkGNiwG1SSMDc2iMSfhSDzKTKLbVQo9KgTA5qOgyOOc3vQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BGD82W6We4rH+4W1N0wKwQTuduWyUOFAdajRjaWFU5n10grMb/3hjrjF/7+W?=
 =?us-ascii?Q?fjkmR5MV46lgcZWdAxvvUBKprUXYNUDoxITQLrsuNh9f+xFabi1c3xyNXjvG?=
 =?us-ascii?Q?chqgH/TWiGyvxvVhk4TgxKV8EAsDDt74nNytpgXZpIoIBsAH25uC0nT7kAXA?=
 =?us-ascii?Q?k0RRgSSEKBiNaVo6HKb7eWtOtMIo4PEG9pAcmSTM5Ny+PHZ4zfJ1onP41QTQ?=
 =?us-ascii?Q?a3yUmmHLKSWxH16lcAPexTMouZ07xbW0bHCmbFSFiCnxqL57hVqIVMYdRIGW?=
 =?us-ascii?Q?XsWxcxnUaCPIQzyRYBZT5syt7D1iYikLK55bPliDPFEg4EhucNBz9bGMySFC?=
 =?us-ascii?Q?A9E1UEhlAY23JEQ+PKfuUKzMBbZjutREQoeB+7FWnSsxGoge3ti/n7VZnnvc?=
 =?us-ascii?Q?YM/pa6/onIjQo0EwQmX1flQkJ6rCsxcPkWdpIq1TXnlJgyr09RpfZQV4FNRI?=
 =?us-ascii?Q?3gqxdEoXIe8Dm3eSseN7t7U+EXBgPrUm5N7jizmmTk0Kr3ouQllCZZKkS8e8?=
 =?us-ascii?Q?h/M3DNRHb6KhLfpIJSPjt/43VfvEv7yHxGTuOv4uJ/f7n20gRMO4YLol+8VV?=
 =?us-ascii?Q?/uvc+3QjuEeVipgiPqPA01MoxOsI4zM6FUws54Z6N+im2uQxEcrzxlGwl7CG?=
 =?us-ascii?Q?9KDuKC2pY44UQLKqePk0/jsTG53NKOKsEk7SJoYlxNpGBISzlWDL7rUiicdD?=
 =?us-ascii?Q?oVzZMpt1wDuZuOP54peF0OCkrafH/uB8g2XVIHySBl9xkk+j+hYhxTVxKFFY?=
 =?us-ascii?Q?HFZ26Sa2OADbS63mkeS2jMX23eBz+51jHH0vK6q6HvRZ3bLB0/85ah1K8cv+?=
 =?us-ascii?Q?baGEwXuurKsKPW10zLM8kRJVq+qjB5ZMf3ZD9WRwpELpGOLQNn+4EzuQ7Dl9?=
 =?us-ascii?Q?8KMjBUzosFBwa2e4kLgMuJInsEpsh2UjIkUzOlxsaqXCZGB7eCRzfxObsh4A?=
 =?us-ascii?Q?TatEMKMrwX/eAUu18n2RmzyTPT8Vszh1OShai8Z+y2bCotgNDVwOB6sJjg8j?=
 =?us-ascii?Q?fT3jYYa/8R+sO4LWK8k402SO8umWR+zmBl9EG3vanvNmXLtscPPEYRRFMoyf?=
 =?us-ascii?Q?FuaOFbJpvn8N+AKfr12Hhp98AkOz01iLqf00XzO+Ah41PPU0xaQj/swLbpdE?=
 =?us-ascii?Q?+17I2fBkDIysEbA7eVQ7J9MigD6n+hwBYpZ39YM7tMf6cyKDszUzf/19bblf?=
 =?us-ascii?Q?aE2BO3zbpuWZCIG6YXv0r7ZD5MF0tpPvLnhS0QndhwS2aTk3Iz1SIh2SlnFn?=
 =?us-ascii?Q?itgdTvO1a4R7ba6xGG3NVDlArGg/kaoEVMcyntGceVdYmsteBrkK1AywWu0e?=
 =?us-ascii?Q?cTi2BfOdTXYp57MJRIYrFZHEBYdGxH+ynlUyj2o06p4hOLtddGFnwXk8VTPS?=
 =?us-ascii?Q?9ybaNKfEcdwRkL9XFq3TBzMFYCmYQPcxn9mVwY9DXQKy+sqIVbMVes0gLmZW?=
 =?us-ascii?Q?TUHGHnxmrClMzGV/it+6OvtkG3lVw4Jwa4dIsVMdSna8VPAgClwOGRO0bAG8?=
 =?us-ascii?Q?J6SgiQMZImkZAcIyA/aKwaHJFmN0WceFAOSua8coHW5EKA8P/jcccwRq37Bk?=
 =?us-ascii?Q?JBQJ76hbVXQ045AWMTDQnfQh0ODa3/jjU1dvEawnZVGhJFGcB4Wwi6wCt2ir?=
 =?us-ascii?Q?hCDuHvYgPPta1pKyFwavg2DAk4xSR+BH64mOjMbZuSFSDWX4yyc6Fjkqv+we?=
 =?us-ascii?Q?hate8yjTXK23MDbawB0bXvwo/C/ycwUbP/zs9mXP6YKY4aNswKt2SDmIjGYU?=
 =?us-ascii?Q?R6AfpxgGLG6RjDk6KBVbtX1sHKxA6O6o5aWi8zgK++Des/10VqzttWYxlcGE?=
X-MS-Exchange-AntiSpam-MessageData-1: c3Oyk9wXka3Z7Xn2s6qzTXM+qY3rO0C1pfQ=
X-Exchange-RoutingPolicyChecked:
	itY1eb+0JpgzQaJv2UZg6oxm9lX4u1hH5ovN6ifrOj9w+oMPaX9nnO2hm8wIYTBiVbVBoqAa0r3YsCDjJWvqvzOl+KxYrGjm827qDwUPBHvhU4xWECEVX9fdPb7dRL4h3DFKC/j88R03M1qetgjxuTX/45rcCLHq3jy3ZC6ra+Ufg+ZTwlId1IFawagayX6MauYNRKx+8P7Jh9dd/35lMl4yQTXuQgv4KcLbPrt9w2C5nkcWHt5+IFXoYZK/19thAYcYFlGFKP9GRELLAf2n3KGB3qtcTcaPlVKSKbYe2gx6lm9TvwUbruU+8j/d/Jab+UyY8ECwsgvNQEc5E6ANBw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xPVI8047GjNTZizyf/gMiBTDdRxS7LdXBwBCpx5jQk0n/mP/HAsOwo+nx7UOXYWcJAWDtnlKjZy8hE9c21bgku29mBqC6QsDX9rAevWx3FytZpUuY21dL096ojpfXIZhecY24kyinS+4INZAVEtECArGI3LbvlZOOBEB8hyRgILbNoaZ7V6aCJWN3BbfBg+PxP/QBlAUdeNhdzG9Qoyru580oZUKV1ZnSOeJJFI0VR/m3QQT/Qt6vF5/4e2QA2UApNXAT3Nxw4cR/pEFpqgFUjUxgGP2zbEBYiB8K0J4ttNCIJU7qF+Aa3yLzrHphGIV9+jcLw1/PGvkMR0QR8qAktsL6B08v6MOOgG6ClSS5VBYgud5rTCxggqEueepkPYR9PsbH8LZWxYhHZPWE/+3F2ZC0yR8irX6Xe9QQhhbvKhgHMjrJucAn5ylYfuzhdw/W9xnWr8RwE9RBE8P3kMvCheDYxJtwvo67BWQed2/1CPapsEdngvVOFMKMOkSEKrA8u32K8XZxJ3kWff8em+5RvnDi/xvLUjez4PWb7pAxJHW18iBxsO+au2ALPh13v2mgFOZfb8dC/dl9WB71HNFG+3jwbZF1C4tvo7Sn/oPVyA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd346029-d9b6-40fc-3ee6-08df52b8a3e6
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:15:09.0297
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w049mL2sKM6v8/cIjhhb37oQlIUT0mQukeEQiPzgzhyp6Qq5ymPKWBO/zTJyOp7+FypeitgBa34h7RLLiMrH+LlnOqbl1r+GTbCLgfpKiyo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5100
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050040
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX6zk0lRKHP6qG
 RqlWYjyIh3qc/bLIcai7FfetUssry035+PNxoqDjuPu1aXxLJ7DzPRB0HIJY+q+nCxmGhJnDMsl
 7VpIcT9fxRCkjh3n7S+q60Fn06Jvow2VQ6kb5lXJDtSHEEloCPIC
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b13e42f b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=pbSqLvHT-G6i_ixpkasA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-GUID: y6IlaV28G6E4tZlxd2JYHmvHbrLLmtUd
X-Proofpoint-ORIG-GUID: y6IlaV28G6E4tZlxd2JYHmvHbrLLmtUd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MCBTYWx0ZWRfX5w2rvX6XZZx1
 KcTSr/Lp2LUgyJZk5DKzuOloUL5htADFZAW449EhlQmuBiLdZ61+5bdwZYqevho9U7w2uoZyRqO
 CI5cc8QqNuMmGcixYCBtm8+c/ul+/wbqMF2HDwku9TS6mgKKAai/71nDOB5sAAwHEQMhuRISNLz
 JaH1JG4/fl+LU7f4+f/yywmBkLLw4F1BNYqNW+Ry9xBc77jsM+mV4uygzj11SORX7oLuSV7mGt4
 KeoGzgr909LbFaEDMk7CvnZL9932dzTq+PoisDXR95G7ERSIg2DnqlcNND5CmiL73p8NZJpO3ie
 YXj6PPObsuoCq2fRUeL1tuORgktmvw1KzXtAdooPvFc+ynTCUU6ELnujHNC7Pc5e2PYYkm22wnQ
 xukbedy+RklJhmNT+6vax32Uw7ZtMTJvf9yw42OhHyx+kvfAEFikG4aq8v8c2T+sfmYSg0oYTYx
 V0+j2uO29+yR9zG4y80vJB3h/oedK+PUeXE1WIzs=

ocfs2_validate_xattr_entries_flat() checks each entry in isolation.
If two name/value pairs overlap, removing one can shift the other's
name past the end of the block. Copying the cached block into a
bucket carries the bad offset into the next name comparison.

Use a bitmap to track the storage occupied by each pair, including
alignment padding and space for an external value root. Reject a pair
that overlaps another before compaction can move it.

A Sashiko review of another patch exposed this missing overlap check.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=1
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index fe432222694d..a390bcd82f76 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -9,6 +9,7 @@
  * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
  */
 
+#include <linux/bitmap.h>
 #include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/types.h>
@@ -1135,15 +1136,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					     struct ocfs2_xattr_header *xh,
 					     size_t region_size)
 {
+	DECLARE_BITMAP(used, OCFS2_MAX_BLOCKSIZE / OCFS2_XATTR_ALIGN) = {};
 	u16 xattr_count = le16_to_cpu(xh->xh_count);
 	size_t entries_limit = region_size;
 	size_t nv_limit = region_size;
 	size_t max_entries;
 	int i, ret;
 
-	if (region_size < sizeof(*xh))
+	if (region_size < sizeof(*xh) || region_size > OCFS2_MAX_BLOCKSIZE)
 		return ocfs2_error(sb,
-				   "Invalid xattr in block %llu: region size %zu is too small\n",
+				   "Invalid xattr in block %llu: invalid region size %zu\n",
 				   (unsigned long long)blkno, region_size);
 
 	max_entries = (entries_limit - sizeof(*xh)) /
@@ -1158,7 +1160,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset, value_size;
+		size_t value_offset, value_size, first, end;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1189,6 +1191,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
 
+		first = name_offset / OCFS2_XATTR_ALIGN;
+		end = (value_offset + value_size) / OCFS2_XATTR_ALIGN;
+
+		if (find_next_bit(used, end, first) < end)
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d overlaps another entry\n",
+					   (unsigned long long)blkno, i);
+
+		bitmap_set(used, first, end - first);
+
 		ret = ocfs2_validate_empty_xattr_root(sb, blkno, xe,
 						      (void *)xh + value_offset);
 		if (ret)
-- 
2.53.0

