Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639413;
	b=b5tVYeO2eOMtIks594a/YXPN4WUmW8tnk6JNXA1Ftn+1p98e+W2BcOU86J3AI/VrfAae
	 qZ0Tz6SirqYDc9IZDonVTrtCAlLfa/Bk1WVTqs/WZkVLtSFfbqZ1QpKq3E1zQFDA59fNe
	 p4rk687+5QaMDSej+H8ARg9wIhKYor4Q7kGWP5Xaayaw1Q3fCynHUzRWNgU/yeEFeIzZy
	 7lnn4Uobn+Ii18yDwEbrMP6pxPd5O9rU73gZCDtSFeW087lwCQEiF0jnKJWib+6efavxQ
	 bigM7nCeCL/Cjx/VwlMuBjMLtuCTDQWvdkad4J5iXw5XQ1GDd3QJsJrAd4s2DUbX80w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639413;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=dY8mNKpnp450CtK6dPY6GXG/5K8xBuFv8/ahps8H1gM=;
	b=MQGvG0W+2ZELmjo7HIguWadc7eBaACh4RFLmJxMTYiqk+Dnu/bS9qmpnNXXUis3TDMcX
	 hEj967BjErmCYzIHqVfhkVGofkYCvYtdF/jmLPaP7gzNgHE032sF/J6FtfyyefTJaZIVe
	 RG1rhaoDH2Y8xd6CRDiqctlwpFIL3Hihk+/7EH83D4+tEx/p58S2T6oTC+o/v62l0khCo
	 8T2wO4EPakix21wBxaVIS7FnylrDdUz8TucV82jEqzuFPCYrdn0voqcbtBnKxDVissAkv
	 iktlyopMH0h3HJldZcXl7qkeCvs7y145gyl4xeSJi2Rn8e6fzCwfBPBfRMxODcNASrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=q1cLVWz0;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="WDZBe/dR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CA1606A337
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CA1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=q1cLVWz0;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=WDZBe/dR
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6M02Vi1183800;
	Mon, 7 Dec 2026 10:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=dY8mNKpnp450CtK6dPY6GXG/5K8xBuFv8/ahps8H1gM=; b=
	q1cLVWz00Mzh3CQq0fqrn18Y1t+X3STjqql4/HYkfs8Gcb4bACyDt9V2S+LG0E14
	LAmn0uPi3gclCg56Qp9BOy4RxrCZbOt8PUMxeKWDwdP/bCqh3MGHLwWwSRvYv4oG
	h5dNUNCbLDV501608gm6h88ccap8N/E4ZRmWe1pil1H1tTwICWxasHjJbe6tNEz8
	OelxcBLs0BkHtG8K3nWtH9DACOaSd1uVIv38aVHHnnOjmJgoCXgQ8BvGE7qcmp3t
	fBGYpE5ohizaglCpb5V4Tw1RAujQzMTnUSzxmzKkNMwWPx3AgzZ/By3HsDuBWgTn
	UL1WlLlBKj74Dgk4a/WroA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jca7qsg4b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 10:30:05 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AOv2o870719;
	Mon, 7 Dec 2026 10:30:04 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011040.outbound.protection.outlook.com [52.101.57.40])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jds2y11gx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 10:30:04 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N3q906UZvwanlm0XkAWPJ4eLIBoGE+HsBt/V98o0BkmwJJ3oo4SGYckLvcU8fHZsqnLgjKdd7Xd/9FtAfrJHbEmNOCZXC0isMJL8Fyei+WsD4F6UdLSb24pJ1k+6HAHJ/r2BEk2BOIgS8BFHaw1Vlf58VxPYvW3j+v3mYU+Cu+1zytGCl3KWx+ul+441g2ib28gegocBNDSbfAYhJ/Pnqq7ZyO5/xDCYUgXqziKDe0Nu6kgM2CR1URXahMLXH/+lOnbp7VYsavF9BhnXiobtj5rDguWb/QZ4386eq1PqYWGjwmxjq88WPGSO82jK1JcuCzJFf2DY0iE2pN0smjGVpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dY8mNKpnp450CtK6dPY6GXG/5K8xBuFv8/ahps8H1gM=;
 b=fd7dL9B4Opv/QNjJQfqmqnr9f4DXJuqiQL13OStgjxskzNHjDGUP4+KKPTSEJBJUS9qtlEidD0M50fWq+BgmekrPfDXiR+2Y1A9KMIfydrrSIR1lW1O8BWnFJNNtr1u+rSFDxa3WeTUg8HoZclHMqSJidbTgEpakSbKZXbdIEZVsTdKI9f1GYgvhF1Az5onutJkXqO/Iu0Dw3m0w4NBf2zEHQkm8Ef3seZaWKkdBFQYOotKEUzZQGOl8CB8lWQFIHmRAXDDE+85XQNOos8wHJj2Q2sGNOe+kdTdcasU80uP4mocggr1bJHGd/XFFLAEfMlQ/K4yP+XEIAXAfGJ586w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dY8mNKpnp450CtK6dPY6GXG/5K8xBuFv8/ahps8H1gM=;
 b=WDZBe/dRSsqPq+1bzuC1dZXQURJeE/qAR21gSKpXW6FfYSc28FI0Edubjs4p5cOykoShg4uv1eVnzb8m6wReoJRn4XmLq6Q7WGqTSgiBM3AbalZdBz8nGD9OC+jlrRygXCfQ7vRA2ijEwYDmSuPcU3b89ydl1kNjuw2DGATzbkI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB5945.namprd10.prod.outlook.com (2603:10b6:208:3d7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:30:01 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:30:01 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v6 11/12] ocfs2: exclude holes from the xattr bucket's name/value length
Date: Mon,  7 Dec 2026 15:58:55 +0530
Message-ID: <b79a1989a7e0dd17ec3d23c737077d470a0adffa.1796639284.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0054.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::22) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1c816de7-a98e-4da8-78d8-08df544d0cb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261026140227099003|261026130827099003|261021130227099003|261026121527099003|261026135527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	5tvXJvOmhM5MtvlZFXAdvvBOuYUIyMdgQeeIc/kmPaYD0r3GmNWbceNAYttlXH2z3YoMiSTav67J8C4hDM1ZSpV+2C62dhgEczJoFdslw8bRM6x2MUB+GxkNy4H+7b+7sZs5Fxe6+M8F5dwmC1uQ7+AnhLiycCxPb8vTDCp5p5eK17T7x5aQEKNR0zzxwESE2CnmndMBJV0UctMWnPL96lK5rHiEJ8IBI+JX9OdEVkAsFYsogbp/bqR1pncHg+87lfhqmeFAI2ekNLcKZDNBfba0cPbcHdZx8a+mn7m7PKJUh3XpHdrPZo5vz2DXrrD7WauPx81+6YABCfqm4wPMm6TTj8523+TUGnqoWzulwJZTfPycnYnQZgtZKjxkHcNNf+2zT8oK+M0667tJSc0hF/tE2+ZwsqX9vkXwItwuSHumR8EXVV5DsgxFV6/XnOD2GHUnicrgKFck8leTm+ouflY5uxIjbN5mEhnr1eGGLa9jXXDYZooa30YNFICZ9aTqD1MojDWF2F7THTFTJZsXN//RO/T8ze1zOz0oKzxFwpj+8vX5mwLLRZgi6wQGljCCMKWMRmj4bsS/wcFDfd+UEN2m4VnrsKeOzV75yNf9boEbtlFPSvo3h3r74t86TLUUshbXwKBDvwFLncdd3TG6hKQyjijT9NJNWgEQnWnoOJU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261026140227099003)(261026130827099003)(261021130227099003)(261026121527099003)(261026135527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Pc6XnO7CAgZejjZMiquBVmnUWhbEQHPyS++EFsNePT0vYxLDvlKl3wYSth8F?=
 =?us-ascii?Q?sdixkDhmDwyRSzA/cMRdYkySot3UAP0cyy3glI0IBihE3YtCAVL1+/SRtdlD?=
 =?us-ascii?Q?jAA60fHZ1PcI8ctQTCICUWs30AUTjLLuXF3XvaxQSx3JcwpwScBic83s705r?=
 =?us-ascii?Q?GaH9ETuzM2/5XxWmkq5cFSN4hcE0qqyfg42Dg8i63pGQGGIbYmnAQ8UlaxYX?=
 =?us-ascii?Q?Zg3SWaRdzB52+QpM0f3YnyPU6XnipSA6yhwBOv8tZhbLF8HD9B9wT8RhaVLq?=
 =?us-ascii?Q?tSFm71PynTvQM9SI4tpMCiAexScqoZYBj1qJXO7iWr2P7zsfpZDIaJ6Hs6Fo?=
 =?us-ascii?Q?V1Tmx+n5lcGBfxn72GGdNEDWQO8OnVHMSfkZdZXn2g+P/lwLUmZUayXPLLLA?=
 =?us-ascii?Q?XSCNOOTsIRjoUiSPmP/HcLdIGiw3uXAsnQ7DOo0d+R4AW8rne76ifOBEoHGr?=
 =?us-ascii?Q?ZaAvQS+kSo2SFCCRokunTiTijPy+iT4HQ+MIqTtKqz/c7b+4HEKI8HkeFX+P?=
 =?us-ascii?Q?C7auG4UIoBKwYDP+7yu9zH7NPW08ffBLF8I6rcc6HG0lPbXgskdNRUAx77kt?=
 =?us-ascii?Q?7Ea8dRkcCkKnUSk9uX9jaqtgwjihdLlproyrIuELV9TZeC6O3lKyt9frrPw2?=
 =?us-ascii?Q?g8weWMfLXEwpmgqWgOztdn7XxneTAk/CHuftjUfMotMP8Yu9vjLLuUaCuAn2?=
 =?us-ascii?Q?KDt+/PPOiGUrXEG05vsGYu+/D3t37pc48Pi9WhzFfgNgM6oxT/l+MnzIvqET?=
 =?us-ascii?Q?P7BVqAapiBg8JCaU+QOor2fE/DHK/pd6/f0Xgb0xwvMQwuwCldaEdoeaE5SR?=
 =?us-ascii?Q?LTm5NhQ+DSNHKmiEH+pEHeH1JjsgWytNb/UfgXZ6cIMLi6Dn83b9Bm1M7cO/?=
 =?us-ascii?Q?+WN5TyYnUPbZlIDc8Flnbq5qnfpvVj25XXIKolNIW5U09dEJD4pG6/6ZnXF9?=
 =?us-ascii?Q?jADxfAwcNECABM5Zvj937++kZEPOYX9Fcnm2pp0GG2DwbMi1frRK7dQUygDW?=
 =?us-ascii?Q?vouV2ne0N3bYPPCb5A4jKi9DYlIoFHMQQod3iVNRy+7iQNc90LH8dFicyKUP?=
 =?us-ascii?Q?kV0kAWKmoYyLcr9GKjLJr8L1OVIQcP/jODm+TUoZTdLJbrqZhtZD2eTHJpNG?=
 =?us-ascii?Q?FI7siktQ8+V31otWyt+kHXWxwuYYxEimdTWMq+Zb0NS9Z2GIyfDNkWYY/ars?=
 =?us-ascii?Q?yDFFeMbHpmiECMDUn264ss2FEBJuF6TVTqyjK5viZgucxmcwSwJnchBX0+UV?=
 =?us-ascii?Q?oKHD8OZ7PJEE588Hx8IOF2GRNuGd2I4hzQ3G0mdDEA1txlTsi2i4F37frnNg?=
 =?us-ascii?Q?NOTD87HTwoYDgkTwZi/92d6tx+KlwE5XF667v3Myh85bzJ+ydrpaPhCfB4TM?=
 =?us-ascii?Q?gCYOE2XN/wCdUhLzlxzEBxlYxC6bRfaxc3HYfKqev6D6IH3NPr/CrdCjZ12K?=
 =?us-ascii?Q?SmM39eWCo1E+vrUHMv0mxxhmbxZ0paVw4Fo0niCweLhRD0eIk5fuctFKwKhv?=
 =?us-ascii?Q?j6s/DfvzHy4ZIUVH4PfZMTYwJFNdKqdEKBcN5Ewi6ybMXnW6EZdNlMGwWvAL?=
 =?us-ascii?Q?9FPws4zyTd4gi7dI5o4YtwXjw53uA+ez+hbkUXFGzSWnoMeFDWOqiqzIrraK?=
 =?us-ascii?Q?pFNu6DDnSDwXvt9L9BtP3BK3GQssYa6fRlv9N30bU6K/9SuECuAPHVH2BLvE?=
 =?us-ascii?Q?JNERrdrnxhpmI8US+rGxpW0504D4koqwaWYlPawWF7DPX86Za+OoKCApB3j1?=
 =?us-ascii?Q?k11bE4hwIpKeRqoCwwFLJzTWOn+/UA4FfoBDltLfP2SR4w8ebWeKVIQDZGdy?=
X-MS-Exchange-AntiSpam-MessageData-1: QoPVqhh9JzFWsWSqSKqaX8ntp4+Fs00YIzw=
X-Exchange-RoutingPolicyChecked:
	Zf7hUjKVdj45tpUdzg78ozVgw8Voz96Ph5vs2r0rVZbKS5qm591cHTzYgnpDNsF1kEC1hIkvtmI0K4BnSzdFgTlrnz2enFwDRA39IfCkAqwm1Fjzy1XCz20RtXFmlFp3/cnq7Jh9Hx+v5Z7jPMQ1KOsEVoBQCp8RGTMGSXQN7eDdvbwjPs15AzBtgQdc7DD2e6zTpqtATeubkx90UwZvNHSqqNyldvLWsTOmpWZbLugTgOf5Io0gm1at6e0eqr2yQDUP/frEnhWd9Ae+gOt8MecPvGDez7UwxhKx6Aq4jmNvvlfZNym8FAAkLfLzxw+9WszOzHOehTeRR5fxCIugzA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	aU9MsLVLPWP6jb4GY+BLMrFJ16aWj8JCvgRiw5eN3cGO11M20eNsV1vHRqzmbPcd+yaOF9kGq8rp5IP/VVZrSt2Np68ohZv38a8dbph2dCKRJq2Ro3alAcpPH20eLWXZ/DclGK7QrxWPsJPo5LN7nh1t4Odu7IZ0HxFwjbMG7dFtqoXan3AozqhVGZtYCVwP9GFcwVpJipWgLL6IGvfRU9hrtjrQQhFtZXOBrUQxjXaqxhLubTniAa/wXNRVy3U+xnmq0JHDT0Gnp05s2/jmIvlMOjYP66hk2Akx87ktxKfomqnBeFZ+n4dGVgZ40zjiXGY1mfGeyiCJYNGBmb/4k0NtoopKWoS5tLYlRBevyNScL9Z4eq58cLyLCvOdX5kmADbA9g8+w2kF84osbUyEuwjtVHpxrI2lHEFh7bYnnl8KeAg56Z1QgBqne5oXsZ1Y9Qtjw1S2lr9ZoRDsrVuKcGnbEF6IZMNCcpyTij6wpQUE2OOIelzZl00CygxhorqikD7iZlHoeLmTWLIgWPdTMfoX/ezRb3+WOZlzQLyxvFINOWEGHONBm3NOhMUSfkEhup1BYHv7pGEOaCjKiEvY2k/Hefkc7NqCPtZwF9/KnVw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c816de7-a98e-4da8-78d8-08df544d0cb6
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:30:01.3662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U3X44M+cg2asQFDg+XPy77gtB1veRnotptfdcxcmmNDiWtJkMYpDI2/WwRzX5GW1EP2JiEqECUGMdTEpVzusD7AMQmLGUWE3XVzPoFojDDY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5945
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 mlxlogscore=999
 mlxscore=0 spamscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX/+GVmqnmVAFK
 3dGvGJML5sx1ICtCdaZ0yz3b/M1EXRRvL+897SVLut8+xnNbWVsE3wmI6Xwpgx4uDtwDXDVLVt0
 lmcyeyzabdKYYjT6oD1E//vguLecZvEO/OkQh66yX3IvgGvIgnlRctfOZolFw9gZW5LPgyFDLvB
 fMR1yw76f5+qZ12Rn7SsNEPs0WWH9Fuw37tufbyhsdTnAtHKKG/zqpvPJSteZiPIXEjLgdRa7a6
 sgOjDAhMiAjZz/EnambBJrYXTbVKuFcEOTCn4nrpPolYpi6soZenSHYd+w/hdmmmFVl9vB9H5tz
 +uQtnXilOjYf1u4j/4e+CU2t1XOewFYofCZD3eilxkfCX7Fb85AxKD/v6rQfP0pxdzz+9x2oxfA
 A0RbzpwyvRy9Lq34vLW2OBejZlE3hA2MFj9e5wo4JPwm/Kw3nuAvBxgW0nsn2BMyNuk5j0Mw/la
 l1oSY4QM76loOOv0vbg==
X-Proofpoint-ORIG-GUID: odBqERwgvn3ZpLf04T1dTBoYj8h-JMVr
X-Authority-Analysis: v=2.4 cv=V6zoQuni c=1 sm=1 tr=0 ts=6b168aad b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8 a=PVQuu1JMX3QSB-OXObEA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX79aMmHCxukSF
 N3B9JAukz2lkTUcmH17fxiMAzjTBVFWjDZgpwWQvbGVZ58DpIBmYGQYkHucGzA51WF5RFJ5XCMy
 GOI58I5uuoeErn441hxqgp7ATTXOgSbI8EG2/CejXYVYffWLaq4T
X-Proofpoint-GUID: odBqERwgvn3ZpLf04T1dTBoYj8h-JMVr

A reflink made without preserving security attributes copies the flat
xattr block and drops the entries for ACLs and security xattrs. Their
payloads can leave holes between a surviving name/value pair and the
end of the block.

On conversion to an indexed bucket, the span copied from the lowest
name offset includes those holes. Using that span for xh_name_value_len
causes fsck.ocfs2 to report XATTR_VALUE_LEN_INVALID on an otherwise
readable bucket. On a 512-byte block filesystem, dropping a five-entry
ACL and converting the clone produced a length of 536 instead of 496.

Keep the span for the copy and xh_free_start. Sum each entry's occupied
space while rebasing its offset and store that sum in xh_name_value_len.

Fixes: 0fe9b66c65f3 ("ocfs2: Add preserve to reflink.")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 912b9d7cbc1f..5d9601ef9bea 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -4802,7 +4802,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 {
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
-	u16 offset, size, off_change;
+	u16 offset, size, off_change, name_value_len = 0;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4845,7 +4845,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	/* Init new header now. */
 	xh->xh_count = xb_xh->xh_count;
 	xh->xh_num_buckets = cpu_to_le16(1);
-	xh->xh_name_value_len = cpu_to_le16(size);
 	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
 
 	/* copy all the entries. */
@@ -4854,11 +4853,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	size = count * sizeof(struct ocfs2_xattr_entry);
 	memcpy(target + offset, (char *)xb_xh + offset, size);
 
-	/* Change the xe offset for all the xe because of the move. */
+	/**
+	 * Rebase the offsets and count each pair. Dropping ACLs or security
+	 * xattrs during a reflink can leave holes in the copied region.
+	 */
 	off_change = OCFS2_XATTR_BUCKET_SIZE - blocksize +
 		 offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	for (i = 0; i < count; i++)
-		le16_add_cpu(&xh->xh_entries[i].xe_name_offset, off_change);
+
+	for (i = 0; i < count; i++) {
+		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
+
+		le16_add_cpu(&xe->xe_name_offset, off_change);
+		name_value_len += namevalue_size_xe(xe);
+	}
+
+	xh->xh_name_value_len = cpu_to_le16(name_value_len);
 
 	trace_ocfs2_cp_xattr_block_to_bucket_end(offset, size, off_change);
 
-- 
2.53.0

