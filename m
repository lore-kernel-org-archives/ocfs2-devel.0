Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582795;
	b=ADmxFW77jvmAFVOrQY/yGcTFCiZccFAxFM05tzQruChpsX4pFO5juQinZxbosoOZJKFT
	 bVAvqFspCA2SZzevw3ododCfNHsCg2BW04STkQ1+99TgkAy3DMOWqCe6IPq2U9o7HCWQ+
	 sQEmiZrLzgF0Scs/lbeEG2VLbig99JrMGdDVDXPp8uFLTEJ+SlDTEY7IIxkdATMIU3+Rh
	 3bCQY7UAoCbnvlQxUdg8r87vq9FYSoP8s7/ksBMS6JthQ/9HpPRSidrHgjSrSHc7SaKid
	 obikQ5WwAMjK1kkfM4H6MD7Z5KJ3KJ5UKYg27qe3E/Q/L28DMzAptyKz5oT6QqTBMXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582795;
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
	bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=;
	b=PT8M9/RRRyrnBEF+xHIhgRpE5ewMOma1St/wSdIT4kwmNxhhXHoXxT8ixyOxVjyDYBX4
	 /x7xm92gmMYFAct9Sf2jlnHmjW7eTHWQSBYdnPq8WtQEANb3P61hAo/WbyOX0rje7a/nt
	 PJSolciJIY+rzRQGtEk44gUvJTqRCQxHGwNFn5Z4tPGaQ1vRgBJ10otRuBx1KuiZBIdXg
	 x54vBvVDopv6zbdctrWGYVt7F5k9VcwIoWXd0o3XRwhkqnm+6QFIm0ubqTZk6v7H8ZVrt
	 +yAwIQdT+3Itucmta6LMrbgLB48DmM+knuRd2F+aWZ4LotF+voKbOhZnIOUbXweCmUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=fJWRctCD;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=XkCy1YL2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B24606A338
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B24606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=fJWRctCD;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=XkCy1YL2
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKW8ra1467965;
	Fri, 18 Dec 2026 08:33:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=; b=
	fJWRctCDlU3gTTXVWwSmNMFnYf16tNu1UM+/F9mTDZvDtXyekrKwiNLGBLuYqzs0
	eaFMReFxr0Ap0hUoAv/zlO6i/K1ES0qycp5w96GtUPwo3Ec3sAk2GmvtY3Qi7Ghk
	Gn56/Mty2hSGKphAOLYtpAuIIZlvZqnDwsGBMH4aeYc7EBYuN9X9aeOMsknP2ZxP
	NwLTidFd/54wDsgijKXEzvTyja4W9HCyX2+AKlVxXRVKMYsctdT8Ud+cz5rkIC6I
	DuEYKhJYge9IKmrBerW7O23/B0pNXIrH52etfeB5y1dU/zIM4jrNA9zB60TYhm4A
	PFws0RVciyb9fAMaaXMWXA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhsxb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:32:59 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7OBe9613478;
	Fri, 18 Dec 2026 08:32:58 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012021.outbound.protection.outlook.com [40.93.195.21])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn011aj85-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:32:58 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eQNtq/BNXnUsuWjc1mI7q5+nmTFzR0TFfi/cQB+nzYPMNHxpUERsg3yCzqi2eHeuTfvqRDLP4mLGTa5RRBgGWWXT8wYQtuGpZbX+lXWVlP0tNcpW65o1zi9wSOaNqleLT4CKbou+ws5ywrQXBRH5o1JiQ+0H2Xtou4ZRs3N60ULJZbVKleQ8p7UtIbzIYA6KHIJWDSY06Xm/8LsAslORTuJy+lxkwzc6NLwPtqGWf4PYlObfdOSKt/o/FchScQv7ZNBMDk2UgUq8qsc9E0x08gEeTaZibHtIjaYGfnO0Hy/7tgtapMMUy7gb2kbFPAB7iQCFwOSYCF/+5oRYZjHilw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=;
 b=JYAu8NygMwJngCffvlyvvKnZg8rhLtIv0n9l8gTJteuho/1Y6vF/ocHkkezScotJajJDCMgJmxfgt5qoKiKy7ZWN0BDGh6CzqWmNBbyXgz6ZFX35Sxx7yQJ9Rfjs8oGZMrIJfWzmHNDU3mxFPBI5Mn3bBlof7DrdGgB744vjUrAmRzBHWb6M7iIpBZRDVUcLYK5woOnfRAChCpXPhG4F9Zr7tM34mZU9aa5BKYZKL9AeLdeAdNBwWqoyFPQfx66avThA37IbLyD13dDHSifJ3OZ7AkLR1KtVpECN3IgQlfBXGQXyKknEMNA9I8qLz9RYH/GSrowJ09ilAcfviAX5zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4C+BY8S6dDkHOe/1rrqDrdZm8YZYRSyS0t26Ai1I8tE=;
 b=XkCy1YL2ZqnuBw9sF7TGi4AH593nyvofFx1YDaD1xqNBgoYqwSwGTLviu3BooXeDPyDPsoQ30JksoL8Z2oGylsOjvEc4ONlfyFhgvCMdyR4sGCVG1pna3+t+U0iI0Qd9NVH5MwS6FXlSHhWkae89w4LHvVnA4qzg3JSvF1+sDos=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:32:54 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:32:54 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 01/12] ocfs2: reject local xattrs with both an empty name and an empty value
Date: Fri, 18 Dec 2026 14:02:29 +0530
Message-ID: <2f5d25b6e894f4223d5ae6e8302e94d6d0b5bef1.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0125.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b2::7) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ab66f4ff-9fa0-4bd2-399e-08df5ce182cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261102123227099003|261022105027099003|261009223027099003|6133799003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	lxonqhhqRLYerBEYOmmNCNDUAiTIhAzjwEKaHwdvclc2zlWrmBYqFFFB2UdDx6JxTUIcqib43eoL1Wj2fC0x7XKoR//v6vVGtmMVDYo9mctn19Hq4y63cqDuTg6CukKB+8y8K8y6GNsL82L2mjUYnVjfifmyUBzYdcqSxj6APEcjQaAzYkgdKi/4yUKT+dD9LgBksy1clPS3uNyNYX+Do39Db6ckVJ6EiEB5EzKIVYe1fyHrDWPPar4HsWeRuuRX+QCPZz43F1/Po8/hhwJPCH6nZN7PVVPXOM14euUeoEtWbintQaB0VJkNysppKL5TcHW0KzTSKhhU6lFY+8fZbNbKGpK24YLcHCc0pH4SAcxbN6KWVIbt9T3QTo3JgZGR7oiY0N0qxmPRcQuqr7WKfD4fKPTB5laWMZ92dfj6gc2ABrYmvZzCL4PdOd9WnW93LyY4xX+W3R3OpYZtplgaRQ53kHzSiYWTSnftU2sEECCnhlHa7wOrZgb73nrMtt8Yu3pC2VhGkwoTvAtyHgNts4nNivsOr2KDNZK3KWzRWM4HzWsY/5yWTFAIu/moTH8nAtHu138YL93fKuJGlbk6KOpMbDZ9fSfln3ISxsE9Ktk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7/y7+3K8mu9V3GLfxfeY/4Mni0a0e80Nuq8ieGwPHyjdpFGioktTZSiOZHQT?=
 =?us-ascii?Q?aqNcQZ946pxAY5PHVY6eZVsbB55qGqYJoRLwmA475X6/0cRVCW1luUj34YM0?=
 =?us-ascii?Q?Gs/Iy6CEHLAx+IXBsIWGJS5p+r+szPZxYY0nqEYeESyoJuK/7JsqH2YKO7hL?=
 =?us-ascii?Q?4jQQ7X/DNyMtQP1urdUoGz8PrW1ekwjQOQTlgKOZOMJ9VsTI/lYyx1Rh4UQZ?=
 =?us-ascii?Q?424l+IcRi7ax7guS7f2uYqefFy0W2bE3YZs4LTpOghHNCdSo28EnpwSYwHae?=
 =?us-ascii?Q?RPeVys/Jvzr1KAlB9a2EgKsaLD2HSM8tleU5BEzPHUPMbO/SdXUsgo/JjNkd?=
 =?us-ascii?Q?8DKIBCfhfFR3MA6+VdPhkY2z18Uvh/0L7N3aV2xnTxtWIvu4akyXKhbMuRBY?=
 =?us-ascii?Q?IG11C36pY92xRH76ZU9Q6qnDc7Obt4jrZUAzYhXyiPfyheIxZsMNVFvM3NiE?=
 =?us-ascii?Q?AAA0/hzc7oyIuU3I9S7tBGfcf8ex/vc+mQxa26im7zM5XduTEQ4sMjfbQWox?=
 =?us-ascii?Q?uuPQyqgY2DvV1DoZuXJurrJ6+tmlP4jC0+JLcUippcZbLduA5lDily3fPs/8?=
 =?us-ascii?Q?cy1KZVaxaTHLTSt8VONFHUlhQPBi27VR88RAF7IK3j+SEH5nhMuv5epZ77TG?=
 =?us-ascii?Q?cotWsNrFlFadEoD2DRKfFTtP4p5p6pqGAhdGgS/ows5LGDRyJr5ikfc3gp2Z?=
 =?us-ascii?Q?D586sn+AoYbkbhlp32hs/mbbrKkoJQHKW23ilPx881RkBUL+cfbo287/4gMU?=
 =?us-ascii?Q?aPwNLXDI89AfFFUpTEyFQBsWFwDtL8BrMvglKrZYhAO64DUSnvS2g2Wf0r/q?=
 =?us-ascii?Q?uIfAkCxZ9Fm5CRHQSnHffaIFqXBlJCb7+bmtCVx4ufldQFVNDFcQDrAbqpu9?=
 =?us-ascii?Q?6hhGAz7dD+vVMBOZbPKbCbZne2V0RUTpcZSpBsnDo2mOsHWEt4ipIIVLRX2J?=
 =?us-ascii?Q?mNOXZtlNiX05HdYId5KO8GhRpGCyU7SVgwDPam9DTypcqpQAUZFkgSx/rNDg?=
 =?us-ascii?Q?WNDG8pWH9ypkHN32IcLIReCVPCrMQj29UyvVToiXEeOdxatIEck7e+lCkmdF?=
 =?us-ascii?Q?4x2r+rikpX3akIcAW9vBCN3E7OOhtlrtooOPM5eZ79/+iCbfmpp0iaFXcQxJ?=
 =?us-ascii?Q?4CeJiuoFuyCDWGQ8V928PVwi/sgzMCF3ZSf3AHuS0N6sGmW0CYzIGO/bcueD?=
 =?us-ascii?Q?3g/IWgHjebYgDzZvUFAB8/ILgOa7UJYFn8FQn75ekYxARYldo/PnviN1XPFD?=
 =?us-ascii?Q?OuKLmbKZ3wxfuHCi334wOpcsF9YojB4pYtq8jgsQZRPC0lajL1F/oXUhvV8G?=
 =?us-ascii?Q?p6mvqW6AizslJeZD2+GDBKU+xZXTthJ8gMli7jmj/s3FIjJR2nX5kdS0dWA0?=
 =?us-ascii?Q?d3tK2lHH4AqCmtBCKBaGvMygcayXjr/Td6kEhdTpQkFbLlSec3s3SpNNZonR?=
 =?us-ascii?Q?7CvTlj4JFlpAc3lHGnQ2+/ghMk9UvK2WOYE2j74rsmAtJHc6VgztkPZQBbv4?=
 =?us-ascii?Q?R5r383/ImhTjZd0DMTfWbe1v95Y7NuW7s6qR01k63C9+7jgpVY2xa6/r6A0t?=
 =?us-ascii?Q?bnI+VVxy+dJsk3ai7x08IuXzCEIc/quQBn2ibPqSwfbLUsi+MxtXtmQhe4Mj?=
 =?us-ascii?Q?3rH22pu/ehPkOD6G4V76VWLLC6PDgD3k4bZabcW3qNE5GIaETlPgK8VAzS/G?=
 =?us-ascii?Q?4ewHvibvzyGpBHdfWLW+fD1Q437z3e+4cj710A1f9pM8dST1RP5fBdIr9/+K?=
 =?us-ascii?Q?dpeQg75+P1EGt7m05nPDk61rFJeBuWqc9UOw6DjnD5GRDVfDtzU1KQ1qcRlY?=
X-MS-Exchange-AntiSpam-MessageData-1: NuoPbRiARBSYEwMIVDApbMtUZ6RlP9CymrM=
X-Exchange-RoutingPolicyChecked:
	KeddoTdHMD6MdwtGEOUyaq6pEFQrNsrbdaEfoDNVAU2tTg2bwfFE3INH44wX6GJP23GAze+9fNanpzigYrQtb47dXd3bGEHja++px3hgIkMeUrKa4n9AQNXKxECK9o/VzelcEyXNsUGe0iDp/wPhScEZ/OAw/PWUU2kP/1aGeWn+9f1L5aaNfqJOSBvsL+I1tC/BSLSzYo8DWMhVVsVF5F+TqBWWmrTdyW1cX152ICRJd8Zo8NSA3o4PF9VJDM7+pJCoWavRJAb9smPwE9dU67jvTTR3ZX66Gg4oVNKo360EqKFvcwqCHzlUmNPnqlYp9ZLnojrCP4D1mFK/0dAsnA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	oL2Hwb4BZ7xxWzjGuqogtP/h0no9W7j1YsNbu/ZC4ijnvBEbGT9LExeSLnNsPVv/fUZdiXC+ch0Ho2eM4idUFta+37nyFMWPzNXXgXIfbN9+JH4prx/EWkpJwySKoEj509lZv59npOmxuIt3uuqhvM9YFnODAnjuDC+9tEFzX7mTLCoYU9JKT4g2dhoH1jXT7Ret6K7dckxetDtzhk7sWMHVwbviufTFudft6xat0qG3bv6MLZDiFBtGUBzDIdvjzV4ZipoFHpHQQeANBehZ0DqQKOax+QTnGQQoMbMVaMF8ekoDkGTl/UFrwj2ZM15z57bsj4vm6gLw0r0KkE5KGQf7qkuQNMIdXxoksOaQMz+SNIsBaIe/6LV0kZDgnyF4ZZypFWwEGdgFpbQ105TRd4WWR8ATg+8mx/huw1us/LbaW8WukFg5hykH14LBUQjAMUVP1bceuTJ0Ccgx93qBF6mfoa/LdvZebxzVo/usJG0y6aC1Ii/vqd4k4NxV7vMpQ8cA5ZodpJ80fy0EB+ct3fNmN13P16T/PJ4YtMGQX18i6SqxthBoIGsqW74obWRxMWAihYV2LpQOeazJ0j0d8QYOZfIZJC3z/nwuhn4KdJQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab66f4ff-9fa0-4bd2-399e-08df5ce182cd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:32:54.3213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vViTvqSeshVwZk+6kFXC2vXERunoj14Zu7iJ1TaWb2CiYEU3ul4MXLKG5vea6HQlieDyHzCEcQ8kSwhUviNkvY8J3kBRU9qKrv+2QsLNn8Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-GUID: 6yKcktmWLiUDt7xTkLZ6E-14VuzIG8dU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0uSayMTQyjA+
 9gc3cZqyl4GJCASF4SPwQ/Z1u1ebPHJZsZH/AY05qH+Xb0pgn23K712OA0vw/C4wjVbXQvNtucB
 lYRYqDu5WEfIxqeUu8aVapRqrb41uYD1bN8zTbHF4bYgZyzTlqk4
X-Proofpoint-ORIG-GUID: 6yKcktmWLiUDt7xTkLZ6E-14VuzIG8dU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX/GSs6di/gAjC
 7ZwKhu49JKXIxAOflTPSiSX3e0TXo3VHPZj8UA5VeMJiBDAuWdfvrc0MMX9pDlsR5IohDhYRJDt
 2FYwmbH0q4/ezdB+7EFFe6HAt0r58kUDHB5Ho9n0WpydP7L3qFgfcjGNtF2taUXiDRKE/IsJ5LY
 vmaWJbWNUx2rxQOSYSxYBzN2/5dWlqhKiZG7CWgTuKviiTlh9zHEb66jac5Mpw5yKre37XTLhFh
 X+sdR4EHFNsXrL8BDRvXriNpcTj1tYV5ClPUsdGSyIArk7n+Tnu4flBtxHr7dYolUZNSew3Eis7
 ouxYovWBcN6u8fnWJht/PoyFv1mS0T/DuR/235tPRlENn97pvE9jgo3wk2eCWozlP+KhNt8cPps
 clr49yUUPLNV54EtIzgdc4bdARljUtSTXyLZ7fF1lWs/Rm7E6WamGmzrwmvXESe0M6hTsCiYKl+
 DR0OpaJge568oWtzmEA==
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24efbb cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=r3Y_eVV57GrTxlb8baAA:9 a=GvGzcOZaWPEFPQC_NcjD:22

ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
region_size when both the name and local value are empty. Converting
the block to a bucket moves that offset to OCFS2_XATTR_BUCKET_SIZE.
If the entry survives the update, ocfs2_validate_xattr_bucket()
rejects it on the next read and makes the filesystem read-only.

Even an empty pair that starts inside its block can reach the end.
ocfs2_xa_block_wipe_namevalue() can shift it there when removing
another entry. ocfs2_defrag_xattr_bucket() can also place it there
when packing a bucket, and the next lookup uses a nonexistent buffer.

Reject an empty local pair in ocfs2_validate_xattr_entry(), which
checks both blocks and buckets. An ACL has an empty name and a
value. A named attribute can still have an empty value.

A Sashiko review of another patch exposed this missing bounds check.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=2
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 71e5986bafaa..5fc71934b069 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -242,6 +242,11 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
 
+	if (ocfs2_xattr_is_local(xe) && !xe->xe_name_len && !value_len)
+		return ocfs2_error(sb,
+				   "Xattr in block %llu has neither a name nor a value\n",
+				   (unsigned long long)blkno);
+
 	if (value_len > OCFS2_XATTR_INLINE_SIZE &&
 	    ocfs2_xattr_is_local(xe))
 		return ocfs2_error(sb,
-- 
2.53.0

