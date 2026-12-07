Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630545;
	b=Ui565y3GvgikEEWdrJm8DaGIm6Z8LV30rFi4PA8H5VZWb5wQ32uwoFMnq8zYT/EAFLYt
	 9+K80arsYdbsXyECHZgzaY4Je2tiIkHauVyZnUtevCY4rDlnLyPg0OhH/KWNSDztOzhoo
	 5Mz5Ry8Z+oMMSVzJAryFP9iqiet3joDZ3glDBgncl/3fQbx1+eF5/4lKPYeDsVwmQnszh
	 wWsq7qrkF844UFIirkwrqOQX3OUwxhoGhzHGuQzgm/QiJZpOECidxILXvQWeluQnj/Yt/
	 3lfLNVzTgKQ84ybeg6y03dV/xPXLvlDOAT05IxsgCxPd+UjkYJjGk2XED75+8xK/kaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630545;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=h/jedrWuV9rPmJDlTuHqei5iEXz0A9GZQVe2R02eo3Q=;
	b=kWsXBYCrlXWlZ2Mgmpu2DSlrxS5zOJsRNx62rc8IVZyAYl+SjU30PMWb56SI0dpexc9x
	 cr80qjW+VnfW5XYgndtcKIaqmWmNYJQIXAO6EDjpWsZwjSWzegG+i1tbQ/M0Mc8cpchnx
	 nvrg73BxpKHCK67y9h3hz1gods8CtRtE1HMxvmF5vbx7FtzfWkKmJBZ3iMwUVIXdhJ05H
	 ZwNcWUnNXPNNTt4uLe+o3Fkn9Fgxah52bUpfmle8izwtI0N9uwMk4jjdbhQSlqD6cWFKb
	 wvHYVZ/+5Z5hjnANZ6XYYzZZcbCdM1gLIe2ae+k3AOQmy0/UJ6iE/qH1rClFat00tYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=kkaK09fO;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FuBML3Rd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2F1606A321;
	Mon,  7 Dec 2026 08:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=kkaK09fO;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FuBML3Rd
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6NUsPe2108784;
	Mon, 7 Dec 2026 08:02:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=h/jedrWuV9rPmJDlTuHqei5iEXz0A9GZQVe2R02eo3Q=; b=
	kkaK09fOcm5qWmVtlumm7C2xpnP6CrCVVmVpKsC8K+hl3Ko7UJ1u1O+o+5hfcH2q
	GPJPvLXr5WboPEVtkNrcDr3aUXYpawSsdp7gx0Bu432iV5pb74lKJrF7HEAEgVF3
	49dzv5LmvjASD5b7iPW4JMyKYKcqc8qZG9iIKHEjY1hdOSxCZNOlvNV/s742JBiP
	EWX/9+SBPgmdofM1kgbTdq9z052Oz3S1m8y8TNauQ8bLaa64esCrkaS61XSv0b/5
	gtLyfgBn1RBiSZ0IOzM+1Q4zAZWPC7ZJoMMX1g7g+yAfcF9ZLnOBsU3A9u0kWzjS
	CkO1wMZB+3oJ/Ffpnz9WPA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcag69b14-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 08:02:08 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B77ETCp3267856;
	Mon, 7 Dec 2026 08:02:08 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013033.outbound.protection.outlook.com [40.93.201.33])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdr83c7eb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 08:02:08 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fq/cdKkX4XxzP5xdxzD9u8xEa2qNzbs3XIhfNWpZcN2A6f7AvuW1SsA0ysFM2+bERb2QR5madXZimEME5Z5DgFNBwvTEuReb5ASdJ4bCMnp7q8N/hebzkORIaAK32IBRwqpJqezg/dLMqnaTXZOS3rLLYCeI1Tx4TcQH2yyKo8ryi0BbfbJ8FnYLB03sc58fkQY+T+GDi49evpqSo1Z9OFx7bXTZJzMlOp2cOMqKr1kLZ3LpT7UrsdmL+9o8ldJvHTgY1btn0kxcuUKb/xhQAfmzJp7feqD4HdCQY/gDXyjYvBEBfPRB0NE3QgTiGuqCYrEZs6UETWfXgbJOcbLP0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h/jedrWuV9rPmJDlTuHqei5iEXz0A9GZQVe2R02eo3Q=;
 b=CSIM0M1Uliqv/r5N+CT9LPSH552mI7QO4atzWQ0HCliiY2Zhueex4khQYvnZRTqfoQN9R8yh0KKeorCArIHCXfvi1YKVBoSZOrhpSeWU2OZa2Jj2LM9gJyT06kodC0ehLIkfaMQfpiaVT1JvyWYqXBrlkM/l+c5oN6AXsvTKEoc4u2rVzNZwnXsvacwrmTrAn/UbOzeE6pDwJ4O5s2g+L7Po8Z3jddAXxO7r5m5D+z3jBf3QXXMgeH7sYPico2eYwRPPJEFdgyeJ+Ft1ktSbW+mtxBI8arC4tbN/yPSh0qkj/7IVq7ZvE74J9LwHyL4COK6kvkXn+rEist9/NdWSCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h/jedrWuV9rPmJDlTuHqei5iEXz0A9GZQVe2R02eo3Q=;
 b=FuBML3RdJ9ksvPgUP5mUbdCCfMSysCxXQmo1c5JBuLwW7YTB30eF+XS9OMpoBBlkW6fFO7qTSzL1IlGHD2eltWif5JKZG5R1k3o1cyFh/r80W8w6OgekLq/vbxB5MfbGInLYkWTFvj1xZxyPCrPbOaYnwHjk1RnPj8eaCYVVA1E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 CC6PR10MB411082.namprd10.prod.outlook.com (2603:10b6:170:200::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:02:06 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 08:02:06 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: [PATCH v5 07/12] ocfs2: reject invalid short external xattr values
Date: Mon,  7 Dec 2026 13:31:18 +0530
Message-ID: <6bbcb87c44406b89538c89bfa2a4368a0128f219.1796629656.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796629656.git.siddh.raman.pant@oracle.com>
References: <cover.1796629656.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0081.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::20) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR10MB7505:EE_|CC6PR10MB411082:EE_
X-MS-Office365-Filtering-Correlation-Id: 1280e9ec-f179-49a6-310e-08df5438629e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	9KNPJM4K2hQaDmtwdrm9JZawQV0cXXEEVZc09fwvfymJ8vN7pm/WgNdDnKh6Y8gdkFZJ6ibHqa+MSJpNn8XB5UinQilYE3E/Vcp2nvoFEDP/JIRlcPHPktrPITT2OpQvSkUMd4js2OmNwtEZS8y2CrCfUFEAVxbOdE6hutKrBDcjCjhc80RBbAxSZxnRZK0mgd+719F8/DgjlzneANOGpgv84fi2sXvgLjTVifHMW7+qxSSoPworV+ic6ZdfSX2tk7S6q4giSVZqe3MOdjd8VqTJ2STeIruVjcQjECdM4ZNMZ1dgxElDSXRlyq3we0R9/ktnmJ13j8VSP6srhstrMpnUeiN7t9K3QVuawzQ3a6kMNHqxcgjzt+JIp4EBntITPhiWHybCNkVq39S9KU7aQxFv6EWBsSbhrfXMtwEfvqi9pcZJlhl9BK+imoDNllTho4ocU7sUU8XWJIW1QUy+LrHMU3xNVxGK5I57TV7gxtaQt4h80iszyeTNkOuC4trhDs8QQuUKVP8W7kcX7CQsAue+fS67UVCD7NpOZExVElcdFtXH8mYb3fgWO6Zmc+su6oaQqPWdAASakIDzyJQKDRizZ/LcXMjZfcFfTVD5x6o56q7ooQTjAgZFEdZ8jeNUtfU0c6geF6CmzmEzZgy3mCJyrW68gxRAkF2A6F1sksg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vbjnAzyrT5JcpgHBBtkO9RLctuW3rx+MwHfnbSEQHMGpPxW3mBbZJYQa6NfK?=
 =?us-ascii?Q?9em8CYgnl5bWtWj/ZSszk1CVXXqZPPZiFeJlIzs8eZ+JTb5hogAtbk6o/Dyx?=
 =?us-ascii?Q?CtXywksqdvoLFsBeOPRo7yHE7mhzUs5lphGhPKkKcKpF5IhjK+OofkuhGkJa?=
 =?us-ascii?Q?U017KzstQKMgTIoUZC1sgeKze7XiwT6SxUUG4ggdo0iSqt2QPstTD9yx3NY2?=
 =?us-ascii?Q?U+1haOxUGkTDVkOpwWFdzUD6BxHqZT3f2KBd/HNKws0BF9O70xs2DPy6AkJU?=
 =?us-ascii?Q?R0Qhlz760sP0kEkDeih9ZyujyTTGs0Q3FdAGc7dK7Jhcpe/HdV6UTWeYk3su?=
 =?us-ascii?Q?I7rodnBfb4KQAtMN2OZVikygSls1W7Zv8YT2yHfgdMPEbvVFOUdXCa8dGHOB?=
 =?us-ascii?Q?t33m6e0dpPQpjjCoErQ2SMmXTSj3Ibee6pj+7enFsNo6+JLLSWs6INMA3NPz?=
 =?us-ascii?Q?C7W4YHSAcvtLbM30YK7B0HIg8uwzwHR1nj3NpMo0Be8zBGmB2Of9B+RYjqZN?=
 =?us-ascii?Q?LoCABGaVJ5CGQrmU99muTGzj9khro/fCLk1gIr3CQ9jRdlX1Pie1oIJZnw7g?=
 =?us-ascii?Q?GFFlAQ+erwj3lGlefClvf9yVfKFhlXZKKwROFdmbghC4I0tDeVN5yZeWCY2I?=
 =?us-ascii?Q?IFMBemI7YsCbheaAi6LJvkHKeVg1gTGlQ3dt7Byp6kQ7+n0fSxYrntg8CETJ?=
 =?us-ascii?Q?WvHBXvltFdpugMcBZuaZDOfsMBnN2eKbNSMFFxHHglsYAlJqwzhx8EbPeXn7?=
 =?us-ascii?Q?fpKijszHhWGuEpxqxAih8wRP3/ljb74nx6RGrTXbUoeOwenEb6Uj6RVZOn3t?=
 =?us-ascii?Q?7cPr22aeS7kCmkkdRc1M4Z3P28nd/+5JNyA1XS5PGL2na1urd9zg1QdluG7q?=
 =?us-ascii?Q?vzua044ELQ3XJAzSdP3OChSI03ZhVkU3byT3kdxKpYmLQoO+lILwTUZCv6no?=
 =?us-ascii?Q?u0FaajvyAxFbCKx8tFb7vl4ZB+YpbzsWuo7q/nC9/ozFZrWVC1P4514uQBk2?=
 =?us-ascii?Q?PS8z4UC2GccS69B1lzFnV9BJ4Vo9iKSc6BYn6wUKfqzBA0oqJUDPnvrSWHdr?=
 =?us-ascii?Q?3sZuTefA5dV0smJAAr4QmyBVIo3IZoF2NGSP6KYb3HwnkLGHI5aZwZkwCLgo?=
 =?us-ascii?Q?CYBMfoAfezsFfz4pQYKmOmfxb8WMjzAJSf3tR+YbgMcNKWRmD8ZrYOEZ0JAc?=
 =?us-ascii?Q?fXWQsWiG1Xj6gQyiiX6Eptm1xrc8b2bfMVFq6fPdvBWi5QJ7+Ws3BlOv+hL0?=
 =?us-ascii?Q?3XnFLRhi6LZnvNPx2dWg2jmns+oVd9e4O4zcUdS8QdUySZVjbFtw2LZb0kj8?=
 =?us-ascii?Q?dQgf9t76C6oh63VUAdSZBilzuy7cdquzg5UgyM9lNA+ujdJeZIC9qQ9eqRkV?=
 =?us-ascii?Q?9cUB7sMV18p0QzG5cdPaSgnWvqXh4rzbO1ouA0VTILqqIhSY3pPqqia43FJB?=
 =?us-ascii?Q?iQ5wzxr/+2VuqkSkXtj0crrEHKA3t8yW53PEhwOtLcLPZjrWcWwkTKjqqayW?=
 =?us-ascii?Q?8wXYvXPVv4geK/YgOJGnJpfEvouzVK4JP7sbRq5NuYfmr+WOOKwdRayUUqPY?=
 =?us-ascii?Q?ZxAfmkN/5TZthQFjlODJ7cMjAA07uMofPnJFHgUV4ffydFUOqbPvAB6GOV1Z?=
 =?us-ascii?Q?axuGcj9MAV54+CB5yhPfsWqFjhv9wUhMO8xhKDYjECb7IA9+iygchg2E6uG5?=
 =?us-ascii?Q?40vn5+CTKYMRJvEbb2mFtVu07e9XcCxK1V+DZOUe60nF6eVLTqoNZBw88HhC?=
 =?us-ascii?Q?l1bclV1/mu14Ft8DMoxuYEHoFnK1jlNXTN1FoEI8WvL8Os8eoADSumJSP2Vi?=
X-MS-Exchange-AntiSpam-MessageData-1: m+5vqb1RRX82VI8ykE24FfzFxQuoMR5r0Q8=
X-Exchange-RoutingPolicyChecked:
	Cy7WmLgdKNpn9Smx6JBaaJPBuFNS8cgMDRintNuAEkm8byKGWig+DtGC61B7XEhw4K87UbKjJOs/NAt1js+3Pi+zqe8TBM4oxgdvfQ6EAlpXhZ0wY+hG3lpVdi1rJvV/vW6G6ZwKNLlHppxO0eDF0xkUoJRhe+6gH3PIS/4jxhC1XSDEZiuTxq8V4xh6aya/4s5Qd5pC0WcvzQ6OH9+0rbVhAPt4TqYXjPilriN9jXe+90uBTpQ0HWAEyPuxbJ5Brr4IbeQM7i0Kj5AgUkm/DkwL3JuKFQm17RGJ8pjqSjg4Q+fZCNF+2H7EehzuCm9qWw0YQQ2ZVq0hZSwMpBxf5w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xnsu/uaXcmgl8Ql/l5obvEkCCW9cJMxRBZ5cLQCjpUvjDGs0tMtiaK7F4if/8KhiG1cH4Z3R4qYCj3EM0LmSNXgiqrZrRX2ireNZVLZ+iLYSDZ06X1OKS3wJ+eG2/eyI/EXuPh5coKgVe7MbmxMbhuRRWFYq1tAGDWcm6Lgu41td0FhGxJywWqrwKUxKo/oWu+FIYuXO1/hv6gS19Wyvx9Rc8CMIDAXeQqV6H5NFg5DApNuIQlVpQz76uxdjM8QT0fuAzjgM/++8jyC2bGmf4kl0NTJQvNYRf89Uiw1wjyOaA4L+8NyeG/IYZ+cLIx6iX8cd0JbKDPFqjzX5NzHUN1Q7wLTSjo2oz5SKIoc6GH4sp43VX4xGKAUiw7r7ZtmdJeBZKxdTXwwXawwf29lPdx6XmhErN18DWScsCJhQotz9XP2ZCCAeRDQsd2+L6HzddK7Bif8JFN8CrWXpUloVgXlp++QyzOr0mNttoMNkqZT+r6wbU1yptDhGce8zfvG5abiD4chwGKC3gr5ccOgOacBOMHVZsOP8Kq1cNgyv9TZaXMUz1uTnK92sWuyUPap2UP+dCXJop8p7rXQ5CIpBt3QnDkNyZLdMAoNZ3TDHQVU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1280e9ec-f179-49a6-310e-08df5438629e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:02:06.1450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1hWJ4csZPgjCwbu5wiVMvtelOk2VKNONC7HHHuumg12Ek4BwvTPLiOM96daufyCB+vN68NIRsCflWLLtaRThaAyU1JfpfBAbw3JN0IKFacQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB411082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0 lowpriorityscore=0 mlxscore=0 adultscore=0
 malwarescore=0 phishscore=0 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b166801 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=0zuaFdyB5ndFcpWiBXQA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: xUdLQMluwyOTJIu2aWTBkV8uCzoIg1Sk
X-Proofpoint-GUID: xUdLQMluwyOTJIu2aWTBkV8uCzoIg1Sk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX+Oeawe1gcaq1
 XrSnsIbVgV9FQI9gR9ebm0EhXC1HQUvxfPJ+8pE30p6SCdxDFQ1uPNyH/K/D02xDDMimad3+Xqm
 XUqMB6zjZIVXtvj4aKwigtQLshchm0zb2eWhDMSgh2vEgAZ1/FrPIoo9PxyPP5BMB+4QQR+ghnC
 6+b6DqVlRuVkXbrCnL/DG5gJdwakW1J7q4m5enfMF6ZLdS+HS3We2sknnpiq6vPOwHyModEBwua
 v8v+5r+2Maz8/tg2T/5WcfKI+5M77gjuIbbGTlrfq5ouP3KK6Fe4fedPBXy8iuiKmHREERy3EFe
 WrufaHfepIGK7hApE8BfePW7cSSXNBAXtnM3GYBpkGKrXZVsDUZWEgoyGQwx8tX4t3oGWekavWP
 X6mvCDayS1+M80noMPhMo6xON1SSeYes/ZZ0D2Zf5f1aK6inkbDURTgCHLufov/TQQaP7jCGQCt
 BukTfJo6ILXTzLt1OQAyDd3BNo6C7TNXEfST3O9E=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXxkx2SSBmc8Dt
 hpxCgo6Ws6UdEhRI4cr2uyI3KpPTodCNomWC+DXq8ISeafwS/VQP3793WkylHeLoyYLaf+FjKsi
 5CZKulZnxFn6SEbDBJ6GMWzsQRJ3nD9fuxo4iDa8uuWW0V6+c7cw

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
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index a1de0e570fa4..44fbb87922f8 100644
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
 
@@ -1980,8 +1988,6 @@ static void ocfs2_xa_fill_value_buf(struct ocfs2_xa_loc *loc,
 
 	/* Value bufs are for value trees */
 	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
-	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
-	       (name_size + OCFS2_XATTR_ROOT_SIZE));
 
 	loc->xl_ops->xlo_fill_value_buf(loc, vb);
 	vb->vb_xv =
-- 
2.53.0

