Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582824;
	b=n5Bj6KmOrP7srJMQz+3h+cCu+NmFsfr+89JyLF/JHMt2VoSKXEvTOUu1DNgvnUt1/FPv
	 65MqSOK8gTKorWM6G3/M/IHlHtLCUs2kw7+CE72anw/X8Hz13mfMI3WEW22h3lw5qX6k0
	 1S2xkN5A8267svGbObQpeJ4IhoZOvh+ql3JvvlTo+9VRqx1bWnSbiIGYvOZZSejcmVIQ1
	 +I+yGIfOYsYuqojwjdKXUcLbPNL/3bICfl5H5vnxd9/FX1ip7o/AZ8lPWijxJxEkDXR8p
	 VrK4a+zDTypLR0BxBI0PjKtzfXiboxqBNxw6Qiv04hGlUuqtZnCeh4LrcXMrd19KkAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582824;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=kGcTV4NZP2QmDxPHjgcqo2+va2ND66fWEpvEnkgAECQ=;
	b=R35nSlH2E+g3/rCbN35SSF0eFi/kPXKPCSVUyKrIwBXxsK6DwlPkTcjvfx/usu2iLuRf
	 wPZvrYxoZuyAQn1cAcOv2qckT9x6yKCaee5uLaYktbW44JBmZUD8WMxdzZvkWbi5lTY4K
	 7ns53xAPJpnJDJTQHVnH6PMjqSrz+xT6ARnsbInCVlS+GM1ZCRIWU3QA97srqj7cwXQBP
	 YDyZDIdtF2YvLrndcswoxEHiHi8HsdfogkIP7/92j3cWPL5R5TJwpWLKVRzukfVAfD5NW
	 GynedDv5+ToHeQ9rfwk5C7uwvQn9UY8K24fbonVPM8shI2ArCVJOeBK2sztFnjFlkRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=1lqOTQDm;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=LCu2ozed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E46606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=1lqOTQDm;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=LCu2ozed
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLAKjp272220;
	Fri, 18 Dec 2026 08:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=kGcTV4NZP2QmDxPHjgcqo2+va2ND66fWEpvEnkgAECQ=; b=
	1lqOTQDmuUPTIjA6UawN3gUWvCU756+FbBN7YEb8mNMhrCotyBGIfZ3x31TTxfGk
	yjqPKu9GGJmD1hzM1vfo1QQfW9KLJBIFnXxW+wPS2gg1XqGPP8gTYf0NdXNBlIVZ
	6HCDfnVZRGZEuzQqt02F9cgt/92q2ey0G+Wp9JB9WtSrr941yFgBA3DkuPk1ICE1
	D5Abvq1jLhrSH8uCO2F9ybMTme+nwp8/NOSpFZ8a381zYQAb9VTqJFB1jyhYYmny
	vwuz0e3TKi8T15dQTWmg4LPDEnO+eJApkuvBREh2pVIUTWnjIP35wny3WuyWoa+t
	tT8/fe0dXnJzVbxUXWb+jw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbsxwf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:34 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7NsHC729931;
	Fri, 18 Dec 2026 08:33:33 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011058.outbound.protection.outlook.com [40.107.208.58])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn01kjh1b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:33 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nb4wbWs/iFXyY6bWJYdl7M4qjRDnatTnhJ1ta1hn+edcb5yRdG1U8ugdPtygpEbGjhOSCwuy8oTj4gSqO0xP50CMAB3TwtfDlRs/7YFiyR+9aX+azwfMjQHzF790qvLiGxyJhw5FzovkkNy/LCn6uCLovtE80Tiv8GLdWEgYS82+hBQq1jzclApPtg4N4eX2e26XojhpCLpy/td7OwwoFyPcaYC4sbl42JyOJNfvO+qRlKSApqGmd+eoiTp0mGR9ymy7R+JvhOeKuXbjUjZVNJHZBkIQZQNEA+J4DLKvr3vCoBPsNeddC8WNCqMtuU92A922QW3yAkWNsv6EwoxEzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kGcTV4NZP2QmDxPHjgcqo2+va2ND66fWEpvEnkgAECQ=;
 b=gizHZKJtEvRQtCLe6jhLAZFlTFuEq2qrBxRJU1EyqCUI5FgZTHqI2WU2QOEHB6I3+/AL1WICtgjzyNHsJrg58rwxFClZarqOBRvkMpXEFnJMUVkal3TVQRlPsXdbebXy88RviWxlrrEzjwk8IlcT0CXMtFpuq6npMDZzq7gxpyN/fSACXHaKTYeWb9jb3ghJK05tpxiqeGOoW8CSLP88MDD18EYDaKtt+n9pRSd3tsAAqKWDiwZg3wwc8GI1cKiMVWbItJHRsuo6j2YhIzfNixdZdHKF8XEudUAnQBBVM/TccWYUWrr6VM4q+pI1rleOhnUKqyrvql9FWEDP6nVR+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGcTV4NZP2QmDxPHjgcqo2+va2ND66fWEpvEnkgAECQ=;
 b=LCu2ozedzSglZ1q33Nw7S0SH5qjGR018zycX5UlBqTRIm2WYeHHddtKv2TNwVBukZ00eUFD03wbwaGmsfH3eSs3c+N6DozpOp599tApaiJMjWkFAiEs9eqv85VZCFMEWhtvD3uoNLOan67F8cOktfW4smP18m6E4mz4cOKJ4bX4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:31 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:31 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 09/12] ocfs2: reject overlapping entries in xattr blocks
Date: Fri, 18 Dec 2026 14:02:37 +0530
Message-ID: <4bb51960c8e66f2c192f60a8c2182c685c52877f.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0223.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:ea::16) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1cddbf44-8cfd-43b7-1f11-08df5ce198a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|6133799003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	0i82Q89sJoJe3WKB7MSIq/F1/ouW3SOmdgk+OwMDeivbAO5bSbYoJvOVZ0i08uiETSvgzW2p53ejFaWRYQusM1gOhYsJCF7nXaX9JANio7cxZMKKoELummrQzhuAcIZ7I9BeDw47dSDrLfEMGw+DmG23YTU+O4TPzWo5ogMMo0Q+VTdcmUOzHOGypQpOIiLj7f4+fKM3LC/X9S0ct3JzM+w7xASVz+PsqRq/A43WQH9mVvJbsTQRCvlY0T93U6rM+3MywEtoL47bktU7v8+O8ILNzYg4DsTlPXQFDf6RMsO+fnlTltNwhbODTLflMF9PDYy7cc0GjaUGYqEehoRGrmpmS8adsXzaBaY2psRDqvhNVobsZD0wOfBMlhzgYDB68+T5p8S6fqbZZkyUx7GBmuDzi8m7Yiu9kBSkMhT+gh4movyt4WT3XWHUx1cNIx9uyHEO8092ur4MjgXeqsZZ0vKaX2uHZxvesSuYUJHXHY+RHs+M0zY2cDNI0jz+GF4FeW4T017DSo2ji6XMpwjv24ow4g7wxbOzKGCC9mqQGfril/tDF/f/9TlzBS2BoOGI4ctKbrNQpSc2CeanD0N2b5X4RvhCm6sQBnQAWO9dIBw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(6133799003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vZaJ4FAGTOBOeu31/EediiCZIcTotfGypc6BJLHi5d8EDkZyRIV/tqCiGf1l?=
 =?us-ascii?Q?7qvYJvJ26fA+Ft4h0k2ONHjC3+YOK74k0ChdKYbDu+jjuBeks8TLBKFLv/5Q?=
 =?us-ascii?Q?E9+3G16bA22GxaBx3T3jmaNE1ln8bISuD3D8zQWMUtVhrL7Z9XdXFf6YPxte?=
 =?us-ascii?Q?LhfT/eO9W1A7kIksBbhOYKbl6lG8kRFqS7q9hNgh/7XvmnMDEmDsTumujZYk?=
 =?us-ascii?Q?LSI/oiiPpxMISZXRsfNxIq9HZDuoQ1gILonEOB5rw6AxMqFYYMg8hpaN7J7P?=
 =?us-ascii?Q?Y/SGFyQZ9i5o2kFejpYr2UxVOQkbAs/vnBzuwlceB7StXz5q9RztdaM4iuI9?=
 =?us-ascii?Q?MnrIYJCo3K9zO4V2atuIbhpINNlXgAbv8PsaWWEYdfthUCgrKcJa5NM2Gphe?=
 =?us-ascii?Q?eQ4nW0f72OW6hFOa5V9NDRsI8AaNkXROOVEhlHDLTIPpYbC+pQ2G5Sum2CYK?=
 =?us-ascii?Q?nsegXlKekTaLezVoXtYYDz/94uDnSAjmcXRgPM5gBZSNfNCgNMmNIwv2zpCF?=
 =?us-ascii?Q?w/vw61+N9pFovxvLuKVSQwlomjU6ZlnT9KNNdbU6jOAkvshUEiTB4Cr/TmX2?=
 =?us-ascii?Q?Fw9LeXz055oe9AtW8PYb4SZUgW3HKNfR/aTPtS7yvqyKtCV21LfHeQsdILOM?=
 =?us-ascii?Q?LveONNhylYkdEXm+ckmmjQLOBqXwl2Ji5LsEGpiqOVw3A3xI4aUcywmscQKH?=
 =?us-ascii?Q?c3fw/TVairBb9YmkA4lgpbqvtyqVDayycpmI1mRoPF4K9ipA/QnyO/maHHxK?=
 =?us-ascii?Q?DSeHuYUHCba0zjFw/FDNfO3joeBOwBOsPWPzE/GQiHHeyn9lrCVC9UXYW/ig?=
 =?us-ascii?Q?9aqTZnxImwbw2JBAtIEQW7H0zhJSZxr7tdCNAXPybR1Ca+XrUcbBVJWdadgu?=
 =?us-ascii?Q?AwV0R90tgMRXlVNrdPcRYz8utmCZYF1vbCpFPEeR/2mlZrO05TA8CmsFtJ6H?=
 =?us-ascii?Q?1l/dbVyuvyvQJWXEa+HNuX41qiFmpbTzWAYLDuIF0VZgrdGdvglTORNxFraR?=
 =?us-ascii?Q?+I0+pICuA6yTJkCabk2+Mj1ROdz/fVPZMCMfrWLbH8TWFHfYPawhsMvCeYw8?=
 =?us-ascii?Q?RF2TNF/+3TfDZAHXbOIIb3WWoAwKO1gIwxuYB16X5MbMjOFE5x4uxQqg3Dtm?=
 =?us-ascii?Q?Pz9MZ6vpE05U1suFRECswSW24yIzTuZaXkdcFO/JJjzTk7cbZYr/ZYZLkdSY?=
 =?us-ascii?Q?d138S2y1hHK86KYN+PmMVUm5GmuE8I7ph6kAF+0uFRDj8R+yPQjWSXF0hOH1?=
 =?us-ascii?Q?24MViLVFM4KGcI0GxMko6yPP4h+fXa14Uq4YyfhdZf+qOMV+QQYCwbhmrE0p?=
 =?us-ascii?Q?ieOYFIc86IkgbHRRrJzRNRDJanDlTXyNHC8GEEebdzHjT+FOgjk7/QSJDwfn?=
 =?us-ascii?Q?euvodKnNa7bQEpJqUy2a2slR12Qcqymemn20w3NlIIHfpf6UG/+HHMRnrCoP?=
 =?us-ascii?Q?XGbWPAcD6IMYw2mN0HK07e6kQ2W/SRQpXejqSwXIdivhSMV60LbQHCAofoao?=
 =?us-ascii?Q?v2PfIZodSdBhr8INR3EVn0QTGRm+raWu8SPhfLbpoEDjaKeUPoCVSoJk2olb?=
 =?us-ascii?Q?h74tUm/RlMR9+xa15OeeaUAoSU8JXFNFQnGVhagcObTWzaX44i89xe/8w1mI?=
 =?us-ascii?Q?aChMpO2W3XD4ZjXaxWVG5Eq0g8kp9KGRhFsrw5xuw5wcIlI78u/15cbX6j5E?=
 =?us-ascii?Q?I+ee8t39QpV6zrc0ZMk/Oj7YUhdWXWp1z7axxDXINx5x+hEQBBTMd6EbW9rh?=
 =?us-ascii?Q?ecA8BzZYMK8wzNbk2AHRuGQ0iJQMx1tUdK7j2eSI7UBhnST+MW43AaE6qP6P?=
X-MS-Exchange-AntiSpam-MessageData-1: Sizs5l0h/rAv8P7CVV02lmASPSKpGjUAkf4=
X-Exchange-RoutingPolicyChecked:
	f1rl5kxcc6+Qbj5VzDKx4boDHmZv5wWYFhhk6DIUoNOUdia9fZ0NgtqPWqd/STDzGad5tP5Y+VyokWsiCv6Eap+ryJqFkl9saxDOUcXoYFASQzasSitOaMliNo64w81RAzW7y6qheu7Q6uXZJqHmIAUJWlTDAzhSHnGJw2Dh1rcR0JWmBryor88Ll+VoAsIsD/tGFHVB+CqPGLPxYbA+Ea07eM12XCmC43Gw2l/mu5G7hDXTdk8dcPFh0r+gCExSfUf8LnuhTvBzOSsJDWClMfFiUjj+pf2p0QTjw8bprnstM2xg8bhT1kU1IQFlOIKJS1d6S3nqfD4TqGC0XMkfJQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	TV+ios2xBOFnOZzrTZiV4R3go1pAiK7qDh25Hn0TTJ3rW3+tH8ARJRkqFW52D0c9feSw73pi6djFwI0Uao5wFvIZNbJZHKEgThJ/nl5yhJro3aYCarHgSqcJdi3oL4aeNEE1CuqXCizDkwQpsLAE31Oyz+ptsLnXGDw5q2niSK8lA4q5Ex4b3IYVKdNBI/pX+DbeD0W+f3SAcoRbSMWlpFoo+Og/977mt/So6Wl5qvQcrEpazNGZv5/DM234rDPMVyHWxUyyLNuVREJoNmndwNg2rb/ht3AfpyIoWPQGOFsTPNcZmt2JNYDswepiORJ7gqWWishK8ychxfRYkPmRjGC9oF4xurrYccoPR1VRtNKA0rjKyn4ncmj4aoI/xYH9ayx3MOWj7ujbwTJ1aj6VknQ1Tcefk68+lWwUzxqXZtmlea22LUv5/ZOVHtY5I9x3ll2s+/s+OclCAKXHOhMiQEGpovBDA9QCbhprvktHAPWItmKcZYn2BiQ39s1rg0GMqMYzaD1QwRXHhB1jqK5V/C9zWtdQvDmDrg1BILWkF1fBAXe38JPRNLMF73jZsuS47XARRTuwKELiXCXA5ejPsRgV+QLMZNpxs0VX3m/cboM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cddbf44-8cfd-43b7-1f11-08df5ce198a9
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:31.3958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C6Bs0DKDpC+Ie4Ycn0JI/QbVlvftBx+bMk5K8gLJo/sE4ST6yCGim5Zd6ZJuL+Nud0HE6YBORIHQztTZa4SBWHDXfpzSfnDw8IoZzitWorI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: oA45nPzy1l6fhnFAXWHbVgjp6VakLLGJ
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b24efde b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=pbSqLvHT-G6i_ixpkasA:9 a=WmVTiCyuxqgg3mnwYu6p:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxNo3eqzKIzOg
 wmlhI79FPwBkNLBj/1dx7Marb+6ljSwiVGofXwiCPUIyD9s+wnIM/UKfRkc2FD6NQK+XlnsFs5G
 uTKFZRgKHnx+DgKFk93SwD6DwkKtVuMSXtB7Ug0YBcQ7t6lq9TSf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2lDLjAZIX9bp
 q7GYEvUDZun+xlNha+gBlxbFuABFcQRHCXnfylndP7XeRVxuvZtoieVUhOPcFkmyfGTJdaoEhoi
 x/6OlUhykZKNJ9KQ0roswmp5UQaXbnRFVMjbfsBke9eSxuqwD2bj0ySMMzuBrnnBIFmuaurAxei
 0VT1yDQZukYxnGUhyfZZxeHf9u8GzLwoqu9D8ex3mM/Xhq/B/99OruunooST4OfgK78I2MvsiOA
 43RlhofBRm8swNL0Krdm1R80BWQroSw5tCxzrXz3JGQlbaeCk2aEty/jgZOhKpDqMUcgr9da3K6
 WK8lsMWo+hKd/37H5qWc22gOkVW7xajTt1yLsjKwpONJIfiyWarAeh8ExeFg/dtnkjepp1/twYp
 9FgJDpF744uAFDgvdlNrINmDddZaVBL7Jt4oksjHTt/VFRz6HstaJchGsmUsOAjX8R5P818udcT
 MN2CXACspY+WtmkGReA==
X-Proofpoint-GUID: oA45nPzy1l6fhnFAXWHbVgjp6VakLLGJ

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
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 010ff313c524..62942a027b20 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -9,6 +9,7 @@
  * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
  */
 
+#include <linux/bitmap.h>
 #include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/types.h>
@@ -1196,15 +1197,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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
@@ -1219,7 +1221,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset, value_size;
+		size_t value_offset, value_size, first, end;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1250,6 +1252,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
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
 		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
 						      (void *)xh + value_offset);
 		if (ret)
-- 
2.53.0

