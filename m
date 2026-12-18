Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578325;
	b=jml5AXSLsrdGFeQG8yfXeK1s+sr5T3V2OtnxpmRh+cOXCLTsGzJNxBaKu3sSq4Kj/eXF
	 YkL/y46QIdyAtmYUdToem9gPudnsq2ZFvkNt7dEW8EH9FkC8bUziocpvHa0idN5jJqvRI
	 2qYqaKGCJIDSxLBLEoUVQRS8RoLnycDcttKH66/Gu9Mhf3LG7qpEt4Tl2tL5xblYLgI7A
	 rzV/W/aF+IYbXHfo5aoe3k+Gadi6O2jksf4s2uvV1XUWZetQle9lqVigmaiAsc0OaGMId
	 z3FZwOldT9sjEusYtkADO69mfGaw6EXmLKN30kMUO9JR0SSBLh0Tubh6jPNnvO+ANKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578325;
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
	bh=PGKlujOfTJFjRQtJzLc24semaz2Thf42wGzagTm0LPQ=;
	b=EhTUMoD5UKNCwdSCBahZ0TKy5SsOpnJWZzLOecSPuUEdxGVS/ErnoKUzLWQkQsDu3nMC
	 Q61YKv1VClM6OPulfTa5l3zHlISx6Xz9tyU4c2QIet0CcRZZaZGlB8sj6Lt2Ad9M11SXG
	 v1HkTklbnMvW6o7kGfct0x10OCOZUh44Z4I8qgWb0Z0UvHudGMXpUq67RKcb9mLXpINcr
	 GYYWXUCESJpZ3Z0L5ufhkE/YPeC3A2TkoEBKxzRu3Ns9IWAYXFRNDgz1jiP43LtJgRGlU
	 j7rR8IGe8Pbce6EkaUuTxDPd+ZpnMHabps5Vkg8kkRqIDZiOXHAPtUHh8z/nC+h0rVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="EIO6FW/A";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=dsS2c6Hv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBAC606A32E
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBAC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=EIO6FW/A;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=dsS2c6Hv
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI1JjXk2825033;
	Fri, 18 Dec 2026 07:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=PGKlujOfTJFjRQtJzLc24semaz2Thf42wGzagTm0LPQ=; b=
	EIO6FW/AgeDP8cUsYQrDvrWggNuvSprAG5s8pgEPjyvFUfEzMi6pOX3eLAjBBeBN
	7B5qWFpnP9agysZCXy1w0OdQlJMuFzP7X8DWrYA8PHTpi3wYIlmawcy1MxL839dY
	NHr33xkJ2I0lOp2E/a8bghMiO4btDP+7sGWrw8yPuZFqu+wsXyf06qUYRL9/VrYU
	UD3PYuDHYY5Yii3KEHtxUHjzAuVPev9+UttbVghJNaahw0VNZHZXFaKh5tZu2N8u
	84Of8YbsVDCTiEvT7TQh7TxAw5/s/8hI19VL7+M3Ub9fpe6GvWTHyDDKcYe4c/Vu
	SF5ZXcmcMMTTmtC0Mz82wA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhq4j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:31 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6GB4w3069009;
	Fri, 18 Dec 2026 07:18:31 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmw3e5jbs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JUtyk/Vav/KTKDww7glJnSoL/fmONf49tQLdrOOjabx16bM6o8MqKKY9+XKaRw8zdbhopPL6LiexfFlYCxueMUk03h+G1rUQQka/Dn+VLAKDifISSqAw+PogIrGQwHKpStcO+vJ/VnBdvG/M6pMRzrtsmxkdgf6CYkA6EDlCMRRDqNmYUK/oegF1L0SHmj74xYc+xNA/kM4iFuR09HQcyWlfAQgVXRgETW1F4LRvfv1mKVfsT5blEvNH22sOG0cezK28LziNVDbXqITcjnBaKhXfRWcljjEpUc28Kf1oSyOBQxZUP59S7lOme7z0gXzDwAs/rzYUHk8eDGglrraq9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PGKlujOfTJFjRQtJzLc24semaz2Thf42wGzagTm0LPQ=;
 b=fRep1SW6fR6frzVVJUFF9R3KDJeIMeCkxcOKRA7RXd4nOZFfy36uiTjXgnI5BoFAESRtoSNxgWvi7qYkLBujOnlNe8zaSFafcna6FNsNzMHgLmyqLm67Ov9Qt8FswbsMYzky66ymLhuybSdNlHQN28fElO1krcv2DIGqfUKqE1qOdqTJmG1QIO2ehEc6bmf6tg1z5hhQ4uiq7knKInukPfXe7+dPRZ+fIEko0H4uzO03215Oy3H8ABxUPjTAz+WukKLMFpkaBJv9ZJHKrDQmApS53IZFurVqLWq6grTk/ymJ6eB/iajCrIrQIhGJq/e4bH7FRp2kdnozAZrxGAOfYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PGKlujOfTJFjRQtJzLc24semaz2Thf42wGzagTm0LPQ=;
 b=dsS2c6HvRkolm4wKQLbFpgLhTz0v2z8AIeljBEbwo6YaNczFFYv7gOnNOOrW81IlJgzXOIlPY+vp+Lm2nZFXqi0ncPgSHYX5v0T3QlO1TYMTtfz3dzj9U25fzKltWKzAwpHO97PcN15n0r6ufABEmZ37l8CZPMgBKts1A5CfaOk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:28 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:28 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 06/12] ocfs2: validate the extent list in external xattr value roots
Date: Fri, 18 Dec 2026 12:47:26 +0530
Message-ID: <83817b65776723fae33b5eff6c2a2beec176329e.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0035.apcprd02.prod.outlook.com
 (2603:1096:4:195::22) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a3af741e-e966-4718-bf96-08df5cd71cb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|6133799003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261026135527099003|261028144727099003|261026140227099003|261009223027099003|261022075727099003|261021130227099003|261021135927099003|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261021133027099003|261026121527099003|261022115727099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PRRI/qZ1GgVRJ+E3aa8HoZz3oIFce4T5Q7kv821ubKQJO3j2Dt/Mo3TE+vgFzgJ0JV2yVRBLLCTaZ04vvqz+MSrDhBbmvd6+xlY1U4ZUAzqnfdDAu22moxx50jniyLGDvjB6r4ztOLvnmxAQZ5egyZjE6rUnte+u3ZXKVDOz4a56bUujckw5PNFci+ag1InIng5DVPnj5JlaGWc6YzeDtoyBYOIJJmR9XAxBY/F4pBgSw9hkafo8js5Gbaw5Js36SRRSKDnzIXc3nupdePO9nz/CsVW9ZZP4J1FSwB5t64ytmcAzQ/iUY5F9Fm8e5TDKPGWYfH7cEsL1l6DCHgoC25r0KD8bKWHWad46NdMTDtHPqRYspIaHSjl/1Px5G2EvQTXBYOL2Os0zzf3Gbf23ohYl4rJjIe8Gg/kJlbpEfMYT0gGjMA7wtGBmgnuUEuUZ8q/exstOiDR0GOI8DdG3sd36v2FfL3zYEbQERBDFs8kd7wqF3A4hiQAjXu+YzQUPk2PCHUE3n8hBAgdFE9g1zZMn3ZHcOsB/qNAq+8OvH7tUPaZE9j0UEUYDSs6eRNOzkblP7Di0WPodPc5rmQFRHnQQGf5vq+fGWdDqSVY6zdI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261026135527099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022075727099003)(261021130227099003)(261021135927099003)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261021133027099003)(261026121527099003)(261022115727099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EXudWCgNeNbNyVbK7sokhr9QhgTSc9O1thqciV9Ll1QaI/FTOXabm50lNMyO?=
 =?us-ascii?Q?OEYf9DT1+CblHLgNmrmed5l1oxX+ngjGKuWr2O2q+fkfLLy7v45d6LmB6mWj?=
 =?us-ascii?Q?UOxuc96URYo5iLCEbH5PZSUy+V3Y1l5Rd28/C32dkU0HHai5+2dzJOzuYV18?=
 =?us-ascii?Q?sb94S/ojvvO7Z/rOLbA2jTw3CAZd9+Mtkfjf7VOSM2s4MKBFdRWhyetQbuaz?=
 =?us-ascii?Q?PPD/TdARbTvTFTV4wN/rw05tIjE2dam/MWImz0Hc4Q4oNhFLABkQPSDxCIX+?=
 =?us-ascii?Q?0S2Ngoyg3dWkZp0vvI1il8Qt2f8WkuHAA6D9wB7C2V+Dz8uH53uqymp2Ubs+?=
 =?us-ascii?Q?n2T72UuM2oMWdrSQZn1x5sy/z/BULkGFmAMgimEqpMzvjoR/9vUYCxjn28n0?=
 =?us-ascii?Q?diqQJ6X83gpnDUlEPLs9Bf541oPedhWunk6bW9wy8s0Emc2PqaBsooW8Vywf?=
 =?us-ascii?Q?OLg98wQm4mUYSlrTYZzmLS085a3vQy/nqGiFrdevcmyT/VDoYzT4rpo5eNlh?=
 =?us-ascii?Q?CFOM65sSITGpAHgko0NktgfLqrRi47HVxw4SriphQJLPDAs1rIUMvQkkNKCv?=
 =?us-ascii?Q?uwDGT1DW546NH8ItZ026z8Sb0nSrZoBbTg6Sit2CLmT/qS4KXXWOtf1U8FdV?=
 =?us-ascii?Q?eYBu9jJNSIk9bBosmF6jNRYaFUw7rGaIrFRohfjv+Bg0JlyOxnK6xcqF+8YJ?=
 =?us-ascii?Q?eAEJpY/uwt5+/gTQ1crkQGz8bWK2+xnQR0qirVxLa2XgRsYvRWI8mdyqf8zT?=
 =?us-ascii?Q?lqZawxpl8HZG8CxUkiWbIRfZu4j0VFz6aaftD8uFCqMIgzcZpLyjejk8D/8z?=
 =?us-ascii?Q?TyE/IE6LVsaky6MPKxk8qpxPcL/dPy+vTgpoqAXEudiCSmj/3Dm2hzayEQER?=
 =?us-ascii?Q?SxiAOPAV5wGM4l/Y4Vn88C1lAilFBhkaWRM5vA9/zKTR1cmUNPvHC6Nk7DyG?=
 =?us-ascii?Q?+I72qABm5aeIvJUMWYBkSQ9YO85YUrUaDb5HhxE2q+5zSVbODtpFHKl5frmb?=
 =?us-ascii?Q?hZje2tbJL2vDUpdHC/elv3Jn2aN1GyQMV/TS9fVVE9XsY5MoHAQoyjbqfBi8?=
 =?us-ascii?Q?ToJFCAuvOnJyJ+mch88GlbW3IwSRabR6IBsbFTdzStiZjyhf35d/QKTa55/n?=
 =?us-ascii?Q?qUisD67vEgt8pGVzenacepBsYF3pDpCyeQHMhnCh/76tY1cwv1imwqaQZgJe?=
 =?us-ascii?Q?sC1tsliRj7xB5XYGQKxqdeoXi+EZQNzG3xLVNATrYTIZ0raOKQVtz7G7ND/1?=
 =?us-ascii?Q?mkw0lBaC6WnwcEN/IO+dHba9ddKCaDPm8dJxCBcY249cQaFU3JcgLIIM9uue?=
 =?us-ascii?Q?6+nuIU+qVCRA5An+O1awoZzjmoJ1NXphLR0L+8DHHfpVhvMPJ27W6V0OAUpN?=
 =?us-ascii?Q?no3rFe9MT5m22snSgJj/fIKuxQbO60v1vBdqafnSGBvbi9c708Kcu+SY61RN?=
 =?us-ascii?Q?HyBWtkW1fZgKKTKMuEIpf/1VA71+kUhfeFni9kJOgsepJQmKj2GizESZHfYw?=
 =?us-ascii?Q?NJYHrtPzmY7ogwyPbw+TlPFESFmmnqYbznFf3WebzxhHu+JHL8ry18vt6lQ5?=
 =?us-ascii?Q?TLdOJIjnaXYg85tyohb6YWcaY+PGVPxKF/LS9/XJ638evC/TyxcizpmGWwNR?=
 =?us-ascii?Q?ZYpyoQKV/E9o7K+Y0lcIrvOgFgvCw/Ul7HlQxXjHYoJe8B2rKIcDq9GnV0Qt?=
 =?us-ascii?Q?R0UCcCXcp20/Rw1VS6pz3yMjszQ4jnIyoDwISBkD1G+6uvfBKU9wHLirRoHU?=
 =?us-ascii?Q?fOjz117SIXjDWBjh/EFUfvc+vwdmKdY0RK/kepaM+QlDeOMmkrk5j7NvIRni?=
X-MS-Exchange-AntiSpam-MessageData-1: pYQrxetmFrO5C+Gx/uDTxNQ1PwxUJuivR2o=
X-Exchange-RoutingPolicyChecked:
	OEJeYFG6l9oGrSkXbzUysz2DuS0AakCtdDnicBRyy3yb3MNU0yHTO5z1LAYfrEqkxVpqf3JgOTTOYjgurV3y1bd5NWqp1GIJ6nwAxUxFc7uDkxJ2AcFJ7CIGHZkQCGGkisbxnJ5h4xk+5oey4smlO0qQ5/TycvYul9L9AOfvHWMyd0Zt56Z9LLPGl7TnAner4ajS5LlA234EWnC0gLfffIfcSCiJFNjSjT9IbXd7BgVIbdQAYdunPeFgfa9ikpCIjNZU2rDLusMHhWEmg2S2qpBvr7XrO1GogMW1sH08dYBTRVKxnX8GFZs6X1vaoj1CxEcpk9pYrx4I2l3tUbFfrw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	fz1DjCN/q/b3XKfqrlSd0qxqU1H9FIXzz2tfbzbk9yzIWJNk4Z8oRN6DDi5wK79ZNIiKLLxNjJkWw5L+AqiLb0omvDS0eMHjaiy5mEycMNfBM2V2aEpDMsjQz8GKbhJZcMeo2/CCv3b0nSh4+XDRamlWnX3wNT3tGyB75mZmBczyaiPopFDYqZyM7dop2u3B/hVMLR4ZADMeuTRjmAXanY7pPeyHb13B/7Oa4Y7tKl0TN0p127tR3WH/ZcSSnh4fbWmkFs9N9/2GAgWrOPOS3DLy2vtzV0qMyeguMVMj9+ggxQlqeV/NpNkFE/FoCadKoJR5q/XYd+AqrtL5jkuEtNEkt/G9ce9Bd/AaYqpkgl+3e8UvGjqrqWMxfaHRaoKa4zxQMm/mMFV3pR84cA5juIGiym6WfLl4gDPhqDk/W5EGQfuikBBlfyiADkXSCvxl0ZTv9ZwZTWxhgGdCg3pbPu6fmAG0BXM7b9OlglAMEEHUGUroRTf0WrpVAKOhKmvj8+zdD8NNPHf0U3px/Uf6BvTJ0hqVwawNtizR85pNvl4Gb0RAQNPuDdrakyX8jcvKYqZlF1PzK9pzVZ5QZ9CkOXF6Wd0Gg3sW0uVN1Jq7gz8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3af741e-e966-4718-bf96-08df5cd71cb6
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:28.2613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: APcDshGA/ulmUOyG94NSCrx43DSHudv7x9hV+iGdIsKjPO44SA4MlEarDktvtxWkOa7s2vw9aX+AVVE/2ecpFstBFejYpurriZSPqVGebtg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 mlxscore=0 bulkscore=0
 mlxlogscore=999 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-GUID: Fa91u47vldl0ZdingwQac_-jXgjOJHvy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX1MGza+DRVfGv
 2CjzNIQ6j4KZ6I5+XTmlIs5UbXmBudIX+4gGcmqAKZU7ju8tTMuozZcDXmjePCqhAZMmbpmLoMT
 CjThYpbw7k3ZFhF4BCdYMmvZNmmlhGbQVxtbANchd+jIptLOwFiG
X-Proofpoint-ORIG-GUID: Fa91u47vldl0ZdingwQac_-jXgjOJHvy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX+w+WRUWIQxwj
 2jjtCMlAlGRLbjfqcFMn+dpTf2L0GdEhKyRof0kKKQi2HZJWPHPGPe2tRsJWhPTBFq9xZoWJ5O8
 mdIdFdbHkj2xLW/PIJr4gow2YPlLM64dqaoHIx3wvQK6+WYW1boFWpYouByoN6w7zHNdGH+oua3
 7YBnccxydYQHx39mJVvv6WZkO0z153t6sAZZbYeTwaYHpANDWmpJZb9SrBiRxWFudfCrBaHdA35
 PiqFykY1I5VR3K7x8Sslgwb5kPyO0wA+MhOVgw8sGg6DgY84XP+BqM/y4t7q6JjEoHRMqKUX4Z9
 5qdhIjneCN2zlQAlGRDw2i117SwsYOHu6YbvDf1AOlcG6sfKnOZboHIKO1mlvc/KgogFYVL8HgS
 ODyoPj3YP7327UJ0CGHn1o26IIYG4/wCbG6f+nKihh92K5eTNlVkqyFmDWYZWVuFmBIelBpVsNb
 gRmJ+1jxxy8IKbvXWG3+0Akq8fQePHL/c2JYbqp0=
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24de47 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=bHICdil3RpNTQULlkmkA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13529

OCFS2 stores a large extended attribute's value in data clusters.
After the attribute name it stores the root of an extent tree that
locates those clusters. The root has room for one extent record. That
record describes a contiguous run of clusters in a leaf root or points
to a child block in a deeper tree.

The root can fit in its block even when its on-disk counts are wrong.
l_count gives the root's capacity and l_next_free_rec gives the number
of records in use. If the latter exceeds one, getxattr() can scan past
the root looking for a cluster. If one record is in use and l_count
is two, the allocator sees a free slot. Growing the value into a
second, noncontiguous run can then write an extent record past the
root. If the root ends at a block boundary, the write goes beyond the
buffer.

Validate both counts before passing the root to the extent code. The
single slot is in use when the value owns clusters. Check the depth
against the extent path capacity and require an interior root to have
a child record and a pointer to the last leaf block. Inode deletion can
journal a zero-length external value after freeing its clusters, so
accept its empty root with one unused slot.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 67 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index e0238d786056..69048acbcc6e 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -265,6 +265,61 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
 	return 0;
 }
 
+static int ocfs2_validate_xattr_value_root(struct super_block *sb, u64 blkno,
+					   struct ocfs2_xattr_entry *xe,
+					   const void *value)
+{
+	struct ocfs2_xattr_value_root xv;
+	u16 count, next_free, depth;
+	u32 clusters;
+	u64 last_eb_blk;
+
+	if (ocfs2_xattr_is_local(xe))
+		return 0;
+
+	/* Name/value pairs need not be aligned for 64-bit accesses. */
+	memcpy(&xv, value, sizeof(xv));
+	count = le16_to_cpu(xv.xr_list.l_count);
+	next_free = le16_to_cpu(xv.xr_list.l_next_free_rec);
+	depth = le16_to_cpu(xv.xr_list.l_tree_depth);
+	clusters = le32_to_cpu(xv.xr_clusters);
+	last_eb_blk = le64_to_cpu(xv.xr_last_eb_blk);
+
+	/*
+	 * OCFS2_XATTR_ROOT_SIZE leaves room for one extent record after
+	 * the header. An empty root keeps that slot available for growth.
+	 * Once clusters are allocated, lookup needs the record to find them.
+	 */
+	if (count != 1 || next_free != !!clusters)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: count %u, next free %u, clusters %u\n",
+				   (unsigned long long)blkno, count, next_free,
+				   clusters);
+
+	/*
+	 * A leaf root maps the data directly. An interior root uses its
+	 * record to point to a child and tracks the rightmost leaf in
+	 * xr_last_eb_blk. The root itself takes one slot in an ocfs2_path.
+	 */
+	if (depth >= OCFS2_MAX_PATH_DEPTH || (depth && !next_free) ||
+	    !!depth != !!last_eb_blk)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: depth %u, last extent block %llu\n",
+				   (unsigned long long)blkno, depth,
+				   (unsigned long long)last_eb_blk);
+
+	/*
+	 * Inode deletion can journal a bucket after truncating an external
+	 * value to zero. The entry still has a root at that point, and
+	 * truncation has already removed all its data extents.
+	 */
+	if (!le64_to_cpu(xe->xe_value_size) && clusters)
+		return ocfs2_error(sb,
+				   "Empty external xattr in block %llu has %u clusters\n",
+				   (unsigned long long)blkno, clusters);
+
+	return 0;
+}
 
 static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
 					     struct ocfs2_xattr_header *xh,
@@ -1178,6 +1233,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
+						      (void *)xh + value_offset);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1299,6 +1359,7 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
+		const void *value;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1325,6 +1386,12 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		value = bucket_block(bucket, block_off) + value_offset;
+		ret = ocfs2_validate_xattr_value_root(sb, blkno + block_off,
+						      xe, value);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.53.0

