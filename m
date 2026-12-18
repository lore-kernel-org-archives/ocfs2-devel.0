Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582842;
	b=G/rH60FF00tXokbYQBrJdtUpoNJSTWCzKvECkN7Jtf2rnrt8NoIMCVKtUyib4HZ+B4GV
	 In9GCRDU2xSr5Mig8dF0FsOqzTM67OaDAQ1pX/QWVnOotz1ijBjkW7LJXWrBYpvr0Rd4A
	 rnauuJuCEqETp1djckc6mrk3IOYM5C5Sd2xSlj9w3n1yujDu1EdhNwfkNRBTNOHls8s1P
	 yohk5VKzWA2qxtKxz3Aal+YHx8aTmomP3h+t8h9a35etJGS5iXVtEaKDfdU2QCrI2hkNA
	 yzcs2jq01LuoSaT+ruNpQaU1rJUxE3ITFdaI7Jj3cyBYMSxVQ78lB628aNDvuiitN/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582842;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis;
	bh=Dcw/KHh47B4WbEiLOohkVn6eJLU43T8PYqAhsXWsWBo=;
	b=yA1BZl3AyKDq9ZXAX38KyDODQ4HKvFXdaCmAvGrwgc2DjROxso3unmhNyfobMoFC+4Dd
	 A8H04T4IIdomELEgdtzXmNFmIh/Pnmm4Gi9X/G6d292m2+ROiIfcZXIKMPSfYuXU+nl67
	 BDKgyLuoXMkDSbenPHWzShYDUULq9ndN2VJHg/mf1akG1nuWkiH8DqV0LFVHj2ns23A6V
	 cTWKGrVp1hzbZR+4ShDgNcba+q6+g16VD26/jCA2YxM9Nezg3A4VaKEsWRr7PrSZeCPdg
	 r6XjEyd/gMzhuz4koOd7hghZPM9hAwhpRi7miSJhwseWltcPHho4F8EYdR65bazEfqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=PYTZnMSW;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=EN58uPDV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F900606A337
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F900606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=PYTZnMSW;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=EN58uPDV
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKngkl1072719;
	Fri, 18 Dec 2026 08:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=Dcw/KHh47B4WbEiLOohkVn6eJLU43T8PYqAhsXWsWBo=; b=
	PYTZnMSWhDTWn9U3FNMVGGW8RTiA39t1+YQOGW+iHLnZLHT3e44nMepe/2UqQ7W6
	Thspg9ge/UM66BUe2FMWMd6svRU2XDh6Q+/RPQ8NApILpQ+0Xc6vQKsQEmz+7ir0
	eTx/b1mOcDibk1Oj8hCScweJNCbDzyRdKiqJAp3xS4ATWUtUhBpIiaUXCdsh6xI7
	tsV0bSx3LvEuLQhJSwrmSq682TYSsTEx33XAjC47PeHX5iRtsAhaNVONrvC4hooW
	YgfhsCKdmrqEl+eJM2LV1tFbIvWf8lxfttC57T75G/5Fy+wwfvxwDbnq0HbvAV5P
	AdBUga4rTBix+2napuP5Xw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyen9n59-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:52 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7OSGB2798633;
	Fri, 18 Dec 2026 08:33:51 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy74dqa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:51 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A7JMeUg1/QZNJGoZ4wus+KMK7qRbMAMbqXcdT+i+3zYQJGUzxh1G7ZofqFrQPzW0Gn5b9c6n1q4M38u6mglGdbgXWvfhyGTQEAOilUGty2KvgwCDBtjtKEvsSmwt621yjmJU/5hUb3QWVZEXbaIXTUE9oZ4caS5w6hxhGtyUzRZzDk77qzYw2WRZgXxhobsoD1KBCayj/XcDbK7+S0iwqYEP1xiv1HZrh0Zi59pUo5bm3skuBvjP88E3ZX6KPtj2Uu5vM7LqNt3hQLu3zyc9SzE1hECcL+D9DIsS5/ooM2Qz3pq2yeXyXaEGe5ceetMEWuyNubprVZQAG98TB6jf1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dcw/KHh47B4WbEiLOohkVn6eJLU43T8PYqAhsXWsWBo=;
 b=y4g41mqTIUoUWsnb+A/6saxxWqbP00P7frSjK0eI9MITlBaysM5cfGnlxLR02aeTYQLPr02Xyz7F7ygHcRY5/g7Smbh08/XpQlRc88ZxjW53YlMI44nvgVJzczmliCEDcL1LbM4D7j4RdR+3jzEazrraqPyNqLvz5kMIFbchWRX2DKBAg+GrJxkHXmFktBgPlkYWWAHp0BvtetEFtnXhEnhcHd080ypanh1Awp2/F61vuCzScgFDfe7P8xxlZKeEVbJZPrJtmef1zAN8JcwKWlbF90qU39ebxhc06yfM2Uo/10DpXOtz9p6I5KtAhBd4HpzmXldQnap6mlwSkKMyVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dcw/KHh47B4WbEiLOohkVn6eJLU43T8PYqAhsXWsWBo=;
 b=EN58uPDVOmkcmB6ePv9GXU9rp0+s27MtZ/JISkv0TjkyiB18wUNzuEIK06i7EJeDykXnPFXf7nAIIKOXVbVuQ+RAvm9k5wMN+Z67DP+ZBmGRfXQncZt5VrKLGJiQgae+9A0t5KQdiuLgiA5mdD0YTS67gOKoymJruldYFQa1GI0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:49 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:44 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 12/12] ocfs2: use the bucket accessor when restoring xattr search
Date: Fri, 18 Dec 2026 14:02:40 +0530
Message-ID: <ce3b21577c4e997e288f91d4eb8c5d05cb18b3e3.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN4P287CA0123.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b2::6) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 292679b8-9c45-49ee-c80c-08df5ce1a0cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	X9Y+XCIM9/fsUlLSUqxFyBIgsW54qytc4FFFeqq8Z/M8BX30YJEfaL2i4zYE8Q6vEDppV2res2cK38CSq3GRyRsG1dG4bCu4T6H5wLulrWHn2D4tRW6LKEriqzGL9V3khOg+6ra10l0xCFu95SN7X4AvAOkIDctxomM/HNXdJ6G/Hj0CIgcKeag6z4tbx3LqS7JvtlfUqqAF+VBVzVS918cGUN3Uyl839LQfVOWTMSABhisOpn1s482bK7KNTJY0Lat3zp4C/QAZdYR0fyP9NDloIs0y3C5EB9DMasFEajG8ZvuV5LAfgWe9+BHfdg11tHh9ZApHSK9/TJsKy3NX9MJprjLz41du/7bEwzz8/Mi1JuVK56vVfDcTHAKmg89+deCqRWV0CyPQ3kRUr92IOvODuexQKznAsc2Fcz2s8Y0Mzsi/jp9TDAAK3SnYTBiS19tXAusIGrgaMC+4FHTHGaYniuDFx9dBJpWIT9KzlDTCn6blhONQULZ3GVkuqKX45Cz9tenPEkboseL/Uqind8cKVUyBAQtlH9m5eTQ7O/uUSK94TEIXMzqwbg6VzsIyoKTR/gOjxPGAkTG+C3+c3S8I1QwX55eQoo9alcPBL9wwAYh1rhuhb2vhLKM2ACQhPaSLOqrZgNoM3bD4JSPH+cECD2NJ5DFmkO7cn1QGeq4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?a041SkVZWWhO+WA6Iosx2VoWqvLx/y5AIShD3mASKxQmxERC2ZU5gZdZvEYj?=
 =?us-ascii?Q?TxoOl40M24LcKePGBLMS9mQL3CPqcvRttnkosi2r+U+hQKEHT0IA3DN3TmJN?=
 =?us-ascii?Q?MmnevA2V5dFXUFcOLQQ2pYqvV0CG19GPhY4Kjj82cuVZif3STu4WnykYUuMG?=
 =?us-ascii?Q?cxDRqVpBqlQYWlV1HF9NH8IHIsKeMEKTRc6jOKwEFARZRqBGG+IeWCVVPw5b?=
 =?us-ascii?Q?5fBfL6D/zlnGdh8TYct3UKnzGTo6UHm3Q4LZinjxbuJ14f5+F6x83+9EIcVQ?=
 =?us-ascii?Q?JSCCYHzlmlXF2OCCk/8d5eo0RaIEsPJVXF0MMnCN14tlq+0bKWKxAFq1EWcL?=
 =?us-ascii?Q?ZQIzCrnOzOgubGX0Wr8zf4Jemz7eK6+UkAVpUNCiwk0+VUCnzGl0Da5o6zyY?=
 =?us-ascii?Q?ehJl+MQMgW5lzbbi548SHqRH3U0W7zj2B5lak3xVxhQ2EVtZXqeOmun9XEeS?=
 =?us-ascii?Q?+q2lSKjJV9VwscCbQ1X+TbXrKsmiU+1ijq/8NWus4tv3u39lGjD7KAwWUEhU?=
 =?us-ascii?Q?qiEQR7Egf+0vu4TPgU6zP9iJ3dewV5W+ixIJO8309G1FF/1plqIcib1eeo4T?=
 =?us-ascii?Q?XDvx7WSA7dHUZkk58762rMmAIL9iZv1qrm2XIibtikB0r7OFBCXRktq1AkuG?=
 =?us-ascii?Q?C/4zUo5EYKeWd6fq17jl0jPvk0kLnebau+I4iGw4mDk3bBshSmjoyZJSb28B?=
 =?us-ascii?Q?VeCkaBMY5wylUU/jebI16sJCUhJvbKJoEKRdpp8Km+Nc8W5T27pzw96BbELq?=
 =?us-ascii?Q?W3Iy3Sv4lzo6eEwt6gisQBB5PZwgw3o99FgfFirOwJwxp48vpqRBT8mfw5SC?=
 =?us-ascii?Q?34Z5Po5TpdAmMS0dNIy++wZMJhoaVdnpj3oLF9LW7c4j+b+tnZTSpCZ1klsa?=
 =?us-ascii?Q?oJLRBbqcPLNjzNjxdGbq1AWhVisH3o18x5z+V+XKvRQMHPosAuLuVXia2qnd?=
 =?us-ascii?Q?SeklorcLjVeQPyKiSRU0+qrri6rYs6jWO6YfVGLydYsUNYurKhZefAxnfT9g?=
 =?us-ascii?Q?RwkcbM11EXrs5gHZ/OTgFruBPa1UTF09gCa0lxpkdJ7vrGYPTUmSG2ImBFuq?=
 =?us-ascii?Q?UOnprtHEdFgPkxe8sqNRbINUGQhW5cKS6CIzplO2hc9KznO7NQhsHGth2H/M?=
 =?us-ascii?Q?7xW1C+/dNl3ZCBuNEB3uYk7ZY9Kk7wPiZ/dkpHdIG/JPu5aFSP2/UD1TNsHH?=
 =?us-ascii?Q?6AoTSBRRij/gzo1X5LANGXkglDB6VmMOg8DsUXWZZnVGoMXrrxxxL3GIQIbD?=
 =?us-ascii?Q?le5Fcgpwk15tfb/bFtksHdltNa7IUI3kkKF7/B+mfUkHtGrBLtohiqMxUqrF?=
 =?us-ascii?Q?Ux46pLQkZoUOFvmTgDbHWu/kpsF1xBUCDpZUEzNdALD5AyiEMdCt8MxB9mJb?=
 =?us-ascii?Q?AMnal7VFM5sXyB70EzMsb7jZLu5zpkLATPiZXbEZptuPS+wDXtBPKyU81Igl?=
 =?us-ascii?Q?qCiCnbs9itme16LDPYzD6EtWUypBzcHOA0H9HCJhd/e/TvDZFepvlYBHGj6f?=
 =?us-ascii?Q?1mdhqXiXB7t8xOMg17A/bYi2TICawaAbdNn2tRw9SXIfOucga9RammJiWTn7?=
 =?us-ascii?Q?JDwLscqpaWqgMii7yuMTSwHRQLKSAYQa6qVlKATZcAdqSv3u3pgOkrSd7MGa?=
 =?us-ascii?Q?h3QR2vx0we4xjp/S06P+cCXEDROgsANWMqNPGIMyRkUH52+D+0yRlsL9ZZhd?=
 =?us-ascii?Q?FjbCMGBqCcZi+H4Q8BIQCWh7fQmmBfkxPmyMwzYT3YTWAz4ObC+CwQ9xKZJe?=
 =?us-ascii?Q?Di+NkMkW+H2p1BdwXt9uZnyVBSsctS7/YKGpdKV/N/5jw3zJT70bXcgaY3CU?=
X-MS-Exchange-AntiSpam-MessageData-1: a6lic66myfbQv4zb0u/r4YQZOkQUECuEiTk=
X-Exchange-RoutingPolicyChecked:
	nWCHOgbXlyDogO94NTe6Bd7ZuDxsk30JhZvR9lcwrSrGMiPEVjHk1gsMIkr72I29Bv8JLlStsEYt8XfDrodubW8HFcsZYHvzf1OzM0RonITwzG2tN9VIG5dc7+HK8afaTFEVzf+b/Kz+9hjHeNwTwJG8SRsiWF+m3M4BOxz11+b0mDf3tVkznvGm9MggEV99fc1gnC4V0+N/2FtR87c/DLUL+CD166/gV/hgDC7I37OJu09WG33Fmc0uTde87a853hqNkQuVgxxhAHSuPiNyGFhvHFE/G8e7Lc5UTNYO7S/sK0AlI2N6uM1yDU3+zue4h3UtNa3M+tGe2F7S7st5IA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	kaSYT1JJQei+yo3xjA5nBQIY+Z1G3SZG/PC9nwKXgguW57OuCLHsZH57PVNs+P6SxunOykv3mJObpvh5MehIKIfDodiOMkH758JcdVRdU62XnuDEDnPZ47Mx+mBU21CbVMouiVGSHW3QcaXeVM6QO4i/K7g1X+eLO72cz5QC9ujX3JkVyUQ2TUlVK75gqM+udSTafjsU5u7SNCuewrO+vRX+EbDUArT9Zsgwfv3y9EA2uWp0WapvBmdcgMzkX89tmhecwJrwkBa+loOm577q0qCwCqJUMTMpxoG95dmPe1M+BFFLQ5125O2QShyLDxleeSrq1CeYmv4aYfOtnGygynx9BmUnCS9Fq7+g17XpQ5H1zuDy3EJGMyG3kHvLSvZ87Jh9qpiOqW63Yg9tqlqeq9AWhLjl+Nzf/G0KvkRKQJasRh4pUfGAmm1yk3WwjbyHqp5LVtiVMFP6VrFPTZuEm1938IqOZ0uESP218HI0eiOLUfUr69RtQeXZcFRDHrLbpGYj3rHFwoAV5sJ0zu3UD976kGtlPNyeUlMMSbvnvuaFoy+GbK4A7SeDaHooTo4Lfxr3PoAdSR1+JseB93l+rLdOgmILYtg4S0d4xGNrDD8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 292679b8-9c45-49ee-c80c-08df5ce1a0cf
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:44.6923
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mPxACjId4O9x55JREz4SkHhUpYH1tof9gd2h78kHID0XG4DPrV70VrIL0dx9eWo+/A2roi8Bu7bmFwlYrknE5swMXm/3um0elSNsg54fq80=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: Mpa2vOR-0SDjojokqjcnQuyFwJrxmV39
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX8n1+JZKcKygw
 fH2TSUop0jKT2ZoGE158M+yC8wbOTR7ivbWXQtwdS7uMNJ1tQgv8LnGbuCubLyci1WR5vqImzY1
 8tBZwOUOKbV4h32vL1UXNVR8gsWq4xStqcWHqACUECKfGuehYJhhPAdqehlKD8ObgpPnn0I4yDK
 S6xHSvTz5mbnn4CfdQ58cjl18dyrFpq4cQ0Tml70IU7WZWAKw/QHqjeHTp2tMLBmW4T37y5YCxP
 7i3T4Y6bjOR2dtNzDJQ8XnLDmu6//UY79OOOrczuSawehtZcJ6mUhvk7UAarrTwGweueEw0+RSt
 k5DR7OoyzytN4xb9pzU295XaGIH56fKVbkVNomR1580WZZfaM5ncjzDew+RPyjcCdgUVxKNGlwr
 hfl9ubWH4IGedUzYDz/9/04qzK+nHKhGxnY48SCFq5jCAuov7CorwVNOlkYDGeo60kYpAge/QGL
 /6ZDkk+toOvRCg7/wfQCUr/x7p3cO2/1HrgqQntY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2//FImO+2EUG
 JbXIbok7ptRgjNooJ7k9ZfQFqCAaRx/lui5hB8410QWpkSCgCgNZT8bbhwqDQb5nS/f7Qko+ueo
 8N5qzR0V4on6fCGMiaWbeHZWjs/oWeiJaioeShLAP7y8qhKZBQVl
X-Proofpoint-GUID: Mpa2vOR-0SDjojokqjcnQuyFwJrxmV39
X-Authority-Analysis: v=2.4 cv=K+K3jCWI c=1 sm=1 tr=0 ts=6b24eff0 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=hFZ8nodPW6Hbl2LkvtAA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12092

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

Let's resolve the offset with ocfs2_xattr_bucket_get_name_value() and
select the corresponding buffer, matching the other lookup paths, so
that we avoid inlined cross-buffer pointer arithmetic past xs->end
(which can also trick less intelligent AI models into a false OOB).

When both names are empty and the namespaces match, skip the buffer
lookup. The old memcmp() read zero bytes even when an empty pair
pointed just past the last buffer.

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 780ec2a5fecf..3173a5f2ef56 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4918,16 +4918,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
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

