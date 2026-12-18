Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582827;
	b=h50JfJkDS4Pn7KU0dMWQ0cZ2HZEapOp+PhJwoK5EdkJbpldF5WutuF+bAEUKpBDSHtre
	 nsSFJVhkgQyUbCDVX3+X5L/gJNdkLxlS0HCzlNwDO8bn6yxZh0wYvjopawoVqcmZzDW5a
	 s8AGqEiiSM1AKl5EsrPl0JOffuzrruP4Uwr4OlTxLogWsBN5D84DtGipjRZByG46mosg3
	 6/8dtRfnLBeJWmWEJhphLgmHc1029ZgF7BOatqSuqjyicZ+mo1fYXTZ5/dlD+K2ftYkUr
	 HnPmOcBLclsW3ULYoXZ4LYVvbW+uFU2IzXNiyQw+bLQ+JTJX9JKJCPK5hbc5wz12XWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582827;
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
	bh=SLDX4KHatmQ3XtQ48FpwdsUtLMg4+FSQknKaLWh63wk=;
	b=OuhybBgWwkyp2W4EMVBW67WPoCuBf+2B+0hDnsLoIabjeOM50lSr5WEP47Q/dmc9hYCn
	 xr4ZYLWxrXLR4djbAwtOsCBzz+dDSyHo7RwFeybGTRh+zu3YYU6GsyEXV/VkRtYgB1ltP
	 sfyMrGzZ85oKuLXDhXdlsg9hZGcIBVIaDiJkffhhYb4jCDrZEFaltflOcNf+HrISg+6Hd
	 tKiLsWjUki2TXzu16WybYJ/fKsK9os4AZkrHuB6OMqwSPF3ilL7wBU/nTeido4PdzCQXh
	 lFIVPJZEqMlkYDByWjxTDAgntIys1Aanoam3gqyuCnEjPtDrU9kKP0b6E9mLYcFczyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=RMV9uAhA;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iepKilBr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A62606A333
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A62606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=RMV9uAhA;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iepKilBr
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNWGZY1467962;
	Fri, 18 Dec 2026 08:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=SLDX4KHatmQ3XtQ48FpwdsUtLMg4+FSQknKaLWh63wk=; b=
	RMV9uAhAu54633tGnC5QHBRnCUZScfIVCQJYyxziHWRmXCSV/2LeLus4PPt5q6Ah
	Fv6SPht9qp5Wjng1e1d6ADaE7PHrKQVxIdNzMvfOnCrSdXp6tuVjuuDuL5cGE1Jj
	XRTLCha5CCctVUUW41fLx4UYuQMMWn4tOpW5WosO4P7ozzUF3nCiDEu3Ry9eRJaY
	wipG7gpHeCGGDIUQcsqR1mYte7SDtvjH1tiwNydCDiluizLiaGh35eiJkUiBValN
	MW9uD2bNTjEiQ+dR9PeXgH4AMxqoiITV0h4heK+8vtrb9R0UM+0TzCP0/mIEr8kS
	r0oDEmAjqxcBXncKFyP8Hg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuhsxu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:33:38 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7ORGM2798540;
	Fri, 18 Dec 2026 08:33:38 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011012.outbound.protection.outlook.com [40.107.208.12])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy74dkd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:33:38 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tdEISFo7sGp4BAasr9UJmIdgweVADaeuoXcnq6xjBUjbDt0tdfxykiDHE3+1nNEfMgsfyBZVaFynFTLVV+Q1tHkktamTWfnlsZ3VEFgFdRXt3cbtNlOqw2J2TpjApvUy+tnyh2XYp748cFKrv5BVhwow8gDskOF1zsNczLdJKkhNGQ6qnhs8hTr3zml+wImZhL6g9tDYigz/iBfxNTkyNKa73Yb+bDGk7NUBd0rQS1spdK6x/v/rzRbRJFLBzGJXcJUeodKujuadPj7XDEmDfieRw2scUqm6PAxlnLM7F4A6FT70gUTzzjRj114Cx0Hekla8Alb3ZAdHiDIaXJniPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SLDX4KHatmQ3XtQ48FpwdsUtLMg4+FSQknKaLWh63wk=;
 b=dQENQj8HyXyH/euH1ro2X8/wQUOOt9Bt6HqPW++JI30V9iqj4wSPzXbY7vezw4srua/giUnlzwlk8eu54fZulc4D4twUr6035uIJCqe/B2BE4T3mqHSqz3v5N44HbzuTBMkXR9iuuWGdo2SWyOl6CSV7ftGX0Ju/46578DcXm8QFAc5tXJ5KLjaO9ClcLvhNCxJprupzTH/xI6jjF+g1A/Pk66z+gQ6iuOZtYmPQ6n6wyZ9/xiXNUI6pOYyl7UH3tPfzcWqQ3TcycPqwjZOCdj9uuskBmjCHbF8DJ4pwu5aqC4gJ2BO2Ps7KWkyUpxG0m8t0HExKA3X3mthnwtRstw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SLDX4KHatmQ3XtQ48FpwdsUtLMg4+FSQknKaLWh63wk=;
 b=iepKilBrjpE0z40XVteEZrmN/v8nYhGggPB6mfKFMrkejdyU3+486kBhync4YG53tNAgPSnbxRpKXa8r5JyKQHNNdAVGHCcSBT8iXgFvQ3jp3WQDMpKpe52/KSYXnb8vNR1NyIoEM5AgDVB/Y5sk9G+j5v4O2Kx7RZ1V6uejbCE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:33:35 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:33:35 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v8 10/12] ocfs2: copy all xattr names and values when converting a block
Date: Fri, 18 Dec 2026 14:02:38 +0530
Message-ID: <2258ac160528cc5ed9f9073abb9eeae895db2c64.1797582668.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0217.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:ea::15) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: fb7e7b61-0566-433a-8502-08df5ce19b44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	86dcikEg/N0y/Ay19HL7+lBtRZcYH7hec7gdDjQCqOoBykmsvLOY9Sjv0YXSSUVs24+6g90a8cTbXGIjXdslyN5LicDP/FCqTnsQhcX0onoATfh2Gv9Ow7rBrl5pKObLDvk2WMlJfOA2U2mpEk8DxI2a1K4Wzju1wY9Q+w5irwnYgILu5vl4JRFlFz997XYYMBGKVt7loaxFMSmjSb4jOGaubdFlF1lzMFtUxKZgDopw4cbItAWZaXBN1q2sNfC993spCpkE+BMIH0BQHc0rI+qVFXKJh7tBH40xvzsjSUwbDO947dI/4F0klcqW6Uj5dW8PzfCMyZ1f3VV+Zem3SeuSeaxUti5ay64M27NHZMkMwc57ndM+Fg5vuTaiZSv+pJnapXJ+oHrwPECN8/e0Z7W8HlCtp3ziGQX99i5QTd0bc0Ts3yqIH1BpWeJNuM6tQaGYcm3gpBkQUNWjLomz5Al4eyveCjDg4XtrfbVx+Noz2hAOfvUZPP/TUXBegqbT0v1oUl1Dos5VXKCPm29Jd6Sr88j+N4gwqWhxyFBobAS136/OS2IWBJETKY+Fe+Pv5tR4vHOWVT9SWCCtiB0mt0HA7HEbUk5LWU2P4pgcBeHIAdO1421Wa77RjvofgiZFO42S+r8+hyri2wPgW+3GjKU9dh1jw1Y2ahDUw8W8DTI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KA7/10L1PA3Tj5e5/Vr4kFz/wkGQLlZ6ud+Z+2z8UNMdnGAJIIU0GFWj6khD?=
 =?us-ascii?Q?w4UO2aWmxf+j1LJQBCOajY9/Rce+s4YY8jrPn/W3Hr0SuCPur/HYpOP0cfhP?=
 =?us-ascii?Q?+qgKZr+qaZrC0yfsv1BP6AxX1XJKMwLfk+ZateQ62X+jxAWvC2uSuwb3CG9C?=
 =?us-ascii?Q?AukU911QwHBWY/vq6EtailSHsUwFxJFxFCGSiPyzGYr+DMNRwweaC6RcL7g9?=
 =?us-ascii?Q?28OoBkP7m9rvC+4OAb2b6+RayWPsXJHFLdZyowO9VvNc8uFb+QQZRUSBtyAQ?=
 =?us-ascii?Q?pXVEoc6Zs50Ow6X665E8qWpDolpQHkYsXeJKTiAzT5QB3XknTpjjKuP1/3QM?=
 =?us-ascii?Q?Ubn8GWkZgsngBrFFLPynY+SFzqiAWf+aHIkvubqn3O3wCQLtRPo9aSWyQkwr?=
 =?us-ascii?Q?UI8OZTBpSKzCUDv0rQevt5oGO+LacJOvdxyY7fUlDwftKvmLW5zPbigr62t7?=
 =?us-ascii?Q?91T5DRe74KrRsYEogPzhCVVkxSStdmV7P4V6nPTncMQEyE25rGyfwlhPKPiH?=
 =?us-ascii?Q?VeRDxPQOuTaAzftOcRGjiw3831aBPDeL1Z9fnHiMIr3xwrtemi8mGx/WJdFg?=
 =?us-ascii?Q?FabVqwBkYSs+cSzdxp78hLGd6IaLDDOfu1/EvOF2n0ay85RKfYXBRUm0awIs?=
 =?us-ascii?Q?gtlAUTDNbP3b85Q6bTeQMu/jLiKQ4ENAbk/7LiZ/ni87y71xer5UUJ35zeKd?=
 =?us-ascii?Q?j1qZWMOFy3qC96iZ4QOFiXJ0b4iEMQGOh2Q/VrE0mGOv5y0OZ5wLcMFV8ZNH?=
 =?us-ascii?Q?VAjlihJOdNVhXZRfUoHfeCVfXVP51xawuMHrAS/8TUbeqz/NgeHcOw6HS15z?=
 =?us-ascii?Q?BjZM8d9t2n3ttpkbDqa4x6wPuRzLJaH3fXTu5ASCRTPg/V7YsxHtJUla366c?=
 =?us-ascii?Q?khdzf0LjTVADbW7gIlnBefew5akX45BqSDWJeH7u0CcbK5E3MEGMFW2UenUg?=
 =?us-ascii?Q?gHidYUf0O4PwSIXOT+I6TOJJU0sQC5Cf2oEG08opf9PSSZzxH+3vFUJYjm5D?=
 =?us-ascii?Q?PRY85HFfyg8K3NXoJDOAKF7+rZkvfZDQdPzRQ0tVODVViv2R9z5a5TWG20dC?=
 =?us-ascii?Q?yEor+nZqE0jhXe8AxmdcQ1X2v9RZw7AkKvSOdKCeCXR4vsSj4COTh82aSbCY?=
 =?us-ascii?Q?MmQFkYQ1Z/MqNypcdwVAwroKt9q4LCVIhvij8g2WeR2eTac2WqKF33C035R3?=
 =?us-ascii?Q?foyU5xSMWWwcf6HGxdya/FbkMYjgGmsg9Rc3uJ1HJUCDkcocUilfUyRcioYH?=
 =?us-ascii?Q?pd4zfDlhoEICpoc7mfrBGQ8xTjrj3+vZR0cA0bQ7KBdA0A/g8TYf3ujigDQF?=
 =?us-ascii?Q?4ZlZzW6by+e95a+67puNNzN0Hh/t0OWJWyhAkBx8LiakXK80XwSklCirL8ll?=
 =?us-ascii?Q?/zmLXzisR0JolSR+7PLCCV8nFnct2FvY27Nv+asjwsCMyMmIo1MN07p0ObbA?=
 =?us-ascii?Q?TLpuL7mWzu+8O2JATL/F3G7mY4iDG6/TBSTsa18w6PcPHONpHhA2zpNAQjZY?=
 =?us-ascii?Q?Av6U00cdfNLYJ4kKGgG3/IYzXOyduSEml8722gwvvh46SpQJP+4eNoGdNHfS?=
 =?us-ascii?Q?RJYQJpLSEsoXyyhwLQc60Z105Z761icrInp2G9p4y4Gpm+uxt/uRqxWc+xhw?=
 =?us-ascii?Q?xHRkwTyVdeD64qMS2u4f5cL2UU3JzkiCpmbbfNMWGbSZyCUGFFEQmmOskb6F?=
 =?us-ascii?Q?HQrOu1vURdPrbL/BNEN7QjIthf5BsKTc4mx7vw5vAtFajpKdK585i8B1ORKq?=
 =?us-ascii?Q?tjg9l4ceKqBXqwhGhRligW/Ue6UEa5I/2iAl8KKLcW4HawCga9HLU9v+EUkB?=
X-MS-Exchange-AntiSpam-MessageData-1: g/idfOzOVrfKtpIcD62ID9VPueLYxKwG8y4=
X-Exchange-RoutingPolicyChecked:
	Ao1YAsBuaEAGFGTlEKmkLlg9ZUmC64GEuRTpcfq6HgmowxAxPA2u1wtC5M4wbz5oi//+d7R9ut0i1vjechj38Hjxp7eeDyVoeLCLuGoIR9Z3rkYrGTYuUkjQCCSEm5OuXGvqsub+LQN5l4yaSIQrXPW+y1QPVwjJjxxKUOgZybKTWkpGGP8gCB1Vw/H6x/KSJ6Q68KV3+iYhCK03RU80UlZFp6SuO+HZgxBsbkJVdWlJf1GQ3wrqSFAe9qU+j3+53o3PxcOJMjp+eBf90a+051So/HNFrYiKgKqDX0QNosZP5AZfce6pGpZb0sQwblwAH6U/Secc53qgb+MhtjDVow==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	2JlozEa31s9s2YVSf+5rWppfYL77dY7YVNl51dGXAtwJ9eCQcSTmkDu/QSjZUItmsSqL7p87SwaMtAQyRGO/oREEIWfRJuQra7q9RgRZDajDF2V8uioWep/7KCna2x5veFlsBRCrh2jmbwg3Ru7AQ7he4+LlhPUyhJjFakDjOnRleKzBHNDP3p1PrxoKv0ddjrQYtJRARGyg8zaWjC9h1G2b1LxugTuYV7kPH/ANO193KFPYHFgDGu48SJgR9l5pAkZwsGQxLkxYxKI0J9whdVurFG0hqw1vkq1Q0+dlTOXlGbXeyNKvYMzfLJ+65HXbaYnxkZNKg0KPOjV+siNSxDmo0MJsXHtAxbfvNwQC2AM+vwP8J7C12UdvBE/x9ZX07hRf7jpU2nwgHetfsjtUDDNiJ+ZLfQgrSaPUOl5J1HKxv08lfM59xdfdyd/EuJ68Ak+epZv9k636DFVp4qLexxVbSaceM66CiyIhYnbRO17NYuxpFGNffCkdYDaUe3SEqnM+eBQ8uUDrSgKUWljL1M6NeROK8JJKH6RylWMPkSH91oNoRpUKihc2r4lrmje79ezJEMw9m5TkJxGdhgwT1V1dzMFQa+WLU2c/nSU0qzc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb7e7b61-0566-433a-8502-08df5ce19b44
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:35.5405
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O0/tOzCkO8qza9tx8+1DKW//8SV6LGvDNECTUgxKBUIpTjPjREUDpQp4RwZv8OVi7gplTYZehi/hbdJ0rH5f+sh54YIgdS2cpuwz1oIw2Gg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-GUID: qDUhmaPds_vJstOYhHL6ZoJJeJ3zrkQh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX7zDpqOaX3Kfn
 +/AITO7PW5FpG0apYV4EmHswjrQgtuk7pUZoebmQVSc1grWE5nFoIf7oQOyh0fKK93D2lkAc78O
 6LEfK7WeYuLgBcYKf9NsuYJ5h4ScccqEfW+j5rKnD2jdImwi5HXN
X-Proofpoint-ORIG-GUID: qDUhmaPds_vJstOYhHL6ZoJJeJ3zrkQh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX27ogf/E/t3GP
 6+EZ4l4/ApKwNYJlvnY8h0HZgIAv/fV6ZujIQOa86k3N4d41Jb4Wjw4acj66fOh9IE5lcKRrZwh
 2JowVZnhVADKHTZMmzstGHAPv/pZIHg6arkSyOq9dw055pmoCb+9MkRRfZKbkkN9fm6qdL2wZN8
 RvT44Kk/Ln5c72ISxrqzHX5OzmjwsYvwvfW03ZNxDitUH3x6qhTj7eiKcvwMLHTfIdcG/ojFZUh
 N/z0pM4Sj12NAbPSQFAc4uVtw0z+mfjyNKCrzhCf9p8Caxk23+LqNnCvqdfPYqNSWUEvWt3EDS8
 pjBM7cD8r0H4iQJrAmVU9c8tvp4Tu/faQGYhubRXQ6LcpcFGJRJ0RXqlEHH8AZKCgRCG/ta7X6B
 MzmglE7KfDrb4t2yM8NbZXmHhKoG96NEg/jJMg9mnVMlO3Xo5JJlaBu2w6maxWPutYugeCR1haq
 VGIvXCBHpRI3hYZfIjvcoARgr81pJ8CqSZu0dx2g=
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b24efe2 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=SRrdq9N9AAAA:8 a=yPCof4ZbAAAA:8
 a=KAyOUqT1Vkeu5F-3sKEA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12092

ocfs2_cp_xattr_block_to_bucket() starts copying names and values at
the offset in the last entry. Resizing an earlier xattr can move its
name and value to a lower offset without changing its position in the
entry array. If the block then fills up, conversion skips those bytes
and the resized attribute can no longer be found.

Find the lowest name offset across all entries, as the block allocator
already does, and copy from there to the end of the block.

Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 62942a027b20..ece161d0549b 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -2077,11 +2077,10 @@ static int ocfs2_xa_block_can_reuse(struct ocfs2_xa_loc *loc,
 		namevalue_size_xi(xi);
 }
 
-static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+static int ocfs2_xattr_min_offset(struct ocfs2_xattr_header *xh, int free_start)
 {
-	struct ocfs2_xattr_header *xh = loc->xl_header;
 	int i, count = le16_to_cpu(xh->xh_count);
-	int offset, free_start = loc->xl_size;
+	int offset;
 
 	for (i = 0; i < count; i++) {
 		offset = le16_to_cpu(xh->xh_entries[i].xe_name_offset);
@@ -2092,6 +2091,11 @@ static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
 	return free_start;
 }
 
+static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+{
+	return ocfs2_xattr_min_offset(loc->xl_header, loc->xl_size);
+}
+
 static int ocfs2_xa_block_check_space(struct ocfs2_xa_loc *loc,
 				      struct ocfs2_xattr_info *xi)
 {
@@ -4804,7 +4808,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
 	u16 offset, size, off_change;
-	struct ocfs2_xattr_entry *xe;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4821,11 +4824,8 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 		memset(bucket_block(bucket, i), 0, blocksize);
 
 	/*
-	 * An empty block has no names or values to carry over, and the
-	 * xh_entries[count - 1] below would be xh_entries[-1].  Leave the
-	 * bucket empty, but carry over the hash ocfs2_xa_remove_entry() left
-	 * in the block's xh_entries[0] so that the bucket still holds the key
-	 * it is looked up by.
+	 * An empty bucket still needs the hash ocfs2_xa_remove_entry()
+	 * left in the block's first entry.
 	 */
 	if (!count) {
 		xh->xh_num_buckets = cpu_to_le16(1);
@@ -4836,13 +4836,12 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
 	}
 
 	/*
-	 * Since the xe_name_offset is based on ocfs2_xattr_header,
-	 * there is a offset change corresponding to the change of
-	 * ocfs2_xattr_header's position.
+	 * Resizing an xattr can move its name/value pair below the last
+	 * entry's pair. Copy from the lowest name offset in the block.
 	 */
 	off_change = offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	xe = &xb_xh->xh_entries[count - 1];
-	offset = le16_to_cpu(xe->xe_name_offset) + off_change;
+	offset = ocfs2_xattr_min_offset(xb_xh, blocksize - off_change);
+	offset += off_change;
 	size = blocksize - offset;
 
 	/* copy all the names and values. */
-- 
2.53.0

