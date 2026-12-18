Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578317;
	b=0DMEFY++Zrlu6tDA9I9leRCxqNDdxAFKasJOzbs9SVaKTlBsePiutrAjP6NxBqQ0oDpw
	 5eeL3xegS+GLatFQ3FLDdEYHAV51f1iVzP0oiWD8ryHIXbYLCamrJBiD6cwkp5/mDfUfx
	 CT5DEFM6JvWHEIvU/OXR/lhDDfYGa1svHSKzFICaVuaR+13C3Rq3Jdl6sFQCspBwQnP3l
	 TY2giea1bdIPTIsii3qcI98gvNHMfZy3ZC3d+9jGpNuymGzfoZpqGCkx5/UjCwNElBEiM
	 OKwqKWZeTFNaNOhYvOySTvHamRAYvjNy9UDe99xpBAOj080NEyTCOd0uXj3moZ7nluA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578317;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=IMXHEV2+1wPbf9j6pR8Ua7MdbJ7Vjl6xwG8oXk81JWs=;
	b=1lFOAsrFphVqprhyBY9nAb0HGOhdjCo8kimklfsSvNh42wueKIon0cNxZLRzi+vvmL5k
	 x0LoXKcigpQ1uMgkxBJI9kPHeqne6okl1i212X/opSrmXpl9cnDI/+6SwajhgYNarSqye
	 ls31ntEqg7oD0kjxExp7Szw2QMLv9ehashw/+s5DeVEeXZ7zS5+qmaQQAabQqATb1wJfJ
	 9OPku1CcAYElqXmt7eetSeP1n0hvl9iM2TxUU68YRMKl8480kG8mkl4DPLJ0rlzIQRYrk
	 S+2rDPOqxe1EvGsaGPiyueiodBIilW6ZUWxRAoRo6zMfFzzwVpjfDqvvXUl/fRyOPgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=D6W20NNd;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Nz+3CaVv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B113606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B113606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=D6W20NNd;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Nz+3CaVv
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHKpIY12046622;
	Fri, 18 Dec 2026 07:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=IMXHEV2+1wPbf9j6pR8Ua7MdbJ7Vjl6xwG8oXk81JWs=; b=
	D6W20NNd9BUpqIyd0X7QtQ2bJNFHD9vu4ecgGFgJwLPvul4GAY67NCKAo2U6UNof
	NZH3TbnMHqMTVJklRPBeN+EVBx3mS4A9ExfPdM5RfpLiH9dYE0zZ4zHKLhz1BRxZ
	eXOGGMJigurs6Sx+cl5TM+lHgKbc0JPUQl1wLiuOeMH6Qxb4B+E7wXNxbfFY7LKp
	VNFTLuJLzv+lR+plfDUrUumKfyAjJJAFycOjVwY6mURki+ateqL+Y36zXrCombkk
	FOAsKueCNu+7F0yJxpgXHD/++R8yK4lcXDxiThRjZjSmvs4uEo2BzNYVHmTdERuL
	IATPhHlKid9pZ1m0FgUIIQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyet9mpd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:26 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5j6iY2552723;
	Fri, 18 Dec 2026 07:18:25 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013070.outbound.protection.outlook.com [40.107.201.70])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmxy72gee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 07:18:25 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SRDN5riGD+pSdEpoiOO/IN1/Vrj2OIP+W042VltnoZJnF5GebNBazZqc8wtL7c5nyRXxIu0j8DQa3aWsqMNcQcAdWuz50DxfX7qdjkSVYs2NGk44yLVJgY3ZQL205svK+4v3rQubLB57TYLWrH7h9seZFqwh9Z3A8iZNGmWrlW0ggLvQ9vNSmU1566ZkdKDT5uqczwetDtYtwcjVZq3r/zEAoxYugoqXYetw/xB4sOLlv4gCa+Ut6ysSWkhcKlBi3xFJ252FoDpZpcLVPdAe4cSDfFpTG9iWjeAL/9gpyXan4pITq8uWfYg/4fHWdcyjMCIslL7f/f98LMThF2MBUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IMXHEV2+1wPbf9j6pR8Ua7MdbJ7Vjl6xwG8oXk81JWs=;
 b=CcJzENWE0ffFBDpmc70vK0+IeYD3eKN5UU36bGHiPXLga0vu5IrR9jVxX5BwcGl2LbpBnjUFKz/cvey5COm1FnO3egTlL3FlnfOyr2ne7UC+VFFqD6bLnaamIOBcZMl/SNCNnVOSro3F9Rf9bNUWln2p7Cx0syGpjtjX4uTSAj16cZbiyi1OlXNUyASN3ky8CiuLjlTuUAwtvNjfX0Ipdsyvu9Oizg3j4Kv8pr4nj5/IrPTbhFop35eft8oOULKhrZNyJwZ9CJvGZ0FrgdjSRsa8pjQWa0/x0cBEe0Elv16+y1jCQ3dpaH5NMqkrlBsjBrEs9zUq7jHLlFo5FzIiog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IMXHEV2+1wPbf9j6pR8Ua7MdbJ7Vjl6xwG8oXk81JWs=;
 b=Nz+3CaVvStEPe8lhQ/AyelypNBK6PCCYSjAn+yKqJT6LZfcaKzUhCwSoMKqQUMQY5BWjIxNq/dxHnXK5AuYYYGZ70cLgvJjUmvO+ddtvFgjSFwD9pfUIMv8OBk22zhqaZDqpgnqBushtxoGwPYq6rn6gtQlVFfYCkPAlvM5PoBA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 LV3PR10MB8156.namprd10.prod.outlook.com (2603:10b6:408:285::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Fri, 18 Dec 2026 07:18:23 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:18:23 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
        Joseph Qi <joseph.qi@linux.alibaba.com>,
        Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v7 05/12] ocfs2: check the space used by xattr values and value roots
Date: Fri, 18 Dec 2026 12:47:25 +0530
Message-ID: <3f061e92daf22cc3cbbf2c1ce09441b3259a991a.1797578129.git.siddh.raman.pant@oracle.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0011.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::14) To DM4PR10MB7505.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: efca6459-5c02-4d4e-1b76-08df5cd719ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|56012099006|18002099003|22082099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YIzQjZ8qWS7DnsZjB37CV653FxyBFy2fwlwqqHvqtUP6EIqFaaBF2gH+R/F53nvMrmWHXDZTH9XugTuU9YOXwG+xOKQrz4nCQQftjlSspXdioZxs3MsGvfQ7yRfj9eJSoon569XxvZgUWu/1DD1MjUUpHE0jBLPv9NDE8H/Bc5LJamFEKXjb4dplnMwd3IxgOuzmV3r0iO9QIf4yJV5d+zJabr3sKOi6tRb5zMaSG6INE+X4DZ6nxZOdkXDoW5KpiXTv4H+xP/lBIfR/PKJO62T+s8SCuTcdPG3vqQ66Jl/3rh7Lef9pP5OzCeOM1EJg91gRUSpEOEt5YdJJzNPqGRfenI3KvAsLNXgxXqjweR3IwZUFUbL9WaGGa5tGDA4H4e/cSqphoq+4s+uioN3RGFdWZkz5QweTYSA5w1VP+KsIC7tctzeTuwKBvSUksyGk9YrFk+Zg86Fui3ZL8727JwBP6cwJCV5AlQNSZX+5VfRS+OoUuV1DbD2bVI6cEbGWBbVYh21FJ0mxVeWQ7SjORLQ33xFI+Q8xNdNZMkmTShnFJKOpsDLeHofGgh92LRjXZ3SpFgBs4X/rCEBJlw4vkkr0EgCqQWNNOwX7Fkmcs2NDS23x+J37DmUtR4CxGOz1Be9qQnDEQtZCeEN849a7XKhUVqafRcQsI5A9d7PFFo0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?97C7l6a7WDJkD4gZ2OrBqf8/OxdfKPaSsXUDscCHmTb9rfPtZpfcOsMuIZwA?=
 =?us-ascii?Q?mQVW7fGrH/k98SzvphOqaWyWBra/CIu7ZJ826DXUag0vrHH8n/S3hmj7Di8T?=
 =?us-ascii?Q?jipnVAeRDxMGCa79aVvReCDVrRRcz53RLML7zX7jZcCZ1Z1vd4XJmyMWwMhX?=
 =?us-ascii?Q?BJevojguyfTBlP78FiccmVoT5sPu4b90745FnBeABVaNdz0VXGQx2Umr72xS?=
 =?us-ascii?Q?3DpsBDbH7eyIhp55MjFlB6aA2zzQ1aYUC75ONqSoETNmB6oiqpux9k5UhegX?=
 =?us-ascii?Q?j3Mq/UM92Ga6FJ3vGUEUUcVH7cK+iu2JCJVAFmslcL3zMOQc5I3DT1PWs232?=
 =?us-ascii?Q?0N1cwjFZBtRMRnCEjLnWon8gfA6y4bQ0RuMiZ9nqwYhgDJWrkk98ueovWo6O?=
 =?us-ascii?Q?hd6IB5BlMqiIUivO1f+G3VgFNxvZ5QuvGj11sEGIxTCdLVZMVNFRhlui5L8T?=
 =?us-ascii?Q?F1ftZri7QejKoKfCCyRlm/jaxiTipcQcagmhiLNFv4osiYqj9ylMb/NtSxb3?=
 =?us-ascii?Q?Ass+3XtRKHFzSnkq7ULW/7X7at6X4Mn93FC/5JWFYBdTrd0koo0INaVG6uFu?=
 =?us-ascii?Q?1iDauJioHh6lDrouaZBvB/aA/pJ8b6i72rMtWqd8RnQAL+N31B/vpOBE/Ko9?=
 =?us-ascii?Q?K9yKiSEcp4oTiapTghCxTp0EOAGGXu2lg8/ig3YAXEqjDHQF/Bs/TW43Vgjq?=
 =?us-ascii?Q?3lcq7+1nrg934q2ylhwH13tCX2tPcmTRrzCaUv2anOBsxOySD7t3aR8C7qPU?=
 =?us-ascii?Q?quD8QndSOjJ2hj7RvZIaIbRg83zX/iQbzTw95IpRN+U+UZ4D22ENl80e0EhB?=
 =?us-ascii?Q?1ArI6rPQ/7qX2gTPFTFcgbbRj/j2Wp0iH4bEcl6q0yngJbPQtti4qv9AHUIn?=
 =?us-ascii?Q?QjRcsvT0Ezui2WopQSeUAZN66lCzd4/WOJEELyHuzFn/jPP2ro1mGoozMG1A?=
 =?us-ascii?Q?+E+xgNf5huowPtTC/JhD3IrCzWz9XjDUESqzhf9IXvb/ffWCseho/iBhoTlM?=
 =?us-ascii?Q?k1ITpt6djwZUe8daqGfuuROZ8pCZxrOu9InvclHO5dDUVaXLq+yqetICtmSi?=
 =?us-ascii?Q?DjpVPaB3pZ5UbGbt0BjUAVcC8T9pktQgIj0OvYlkgYBXTdCO+WGRUtl+V7SG?=
 =?us-ascii?Q?hjc4T5g6kjSmpTppfUeXIGb9jhLkhGPOQ7Zc4FSz4LIflHfF13/jBxyhzHNK?=
 =?us-ascii?Q?+mMmuq45Gy7AISW+quBDbsS8NxV3hm7nnHojT1GH4ZSGO5wL/VGnh6FLAZLK?=
 =?us-ascii?Q?svooct+6AKSi4RL9ToTvkEBIFTa08/9lw1crdEFjHocPWai3T1Y2iJLlq3ZC?=
 =?us-ascii?Q?J9c92GXl1quci0nfuC0DZcHQkjdmfbOm5avwlLOGDCQwVnzvGYF96aLMn//P?=
 =?us-ascii?Q?Jyrf40Ltbmn+CVO6Z4Vx/jozduzzaz6x0JJf1VeiGa8FiOREvh+If2TXhVw9?=
 =?us-ascii?Q?sp2tbaWjStIu8gNAy3eu+Z2Pq5HCfP4Hv8qBvubeTvmwyCuTnF+dOfbPT77L?=
 =?us-ascii?Q?WWoIZRKSRCt8En4IFujnNgpdcoJKAr6Vhjpl6lsTdRV2ypMecSZmgfdoPn1l?=
 =?us-ascii?Q?D2x1sf0hBB6FUQby0LcfOwmhB+KmczIIUCnRJsD4QwNR1EXpWJ88eZle4GQB?=
 =?us-ascii?Q?k+Zbez2SagUwSK3DNpUO18D8r6cEiCe64PUPVnBXBEsSzdDVjmdxMZ8DbuYj?=
 =?us-ascii?Q?Zpwt8Lo9Z+P13qDJGoHSliYl8VMUaM4jLGbp+Zs26v923soyLPxegEiahayH?=
 =?us-ascii?Q?7h9dv6byK2O172pZ8vIhZPyuzT2xkOKXeOCUPpJYasOSI2c1sBOjNWAkDdFv?=
X-MS-Exchange-AntiSpam-MessageData-1: byI8d4YNUIUZB6csnu5CXjeEn+JbYAouyZM=
X-Exchange-RoutingPolicyChecked:
	oJ83qweN5eJboqI9l54tBPejdFJFTXfE2baQ/PGKzYQ3adSHSnnZlaM2lYUZsN8N06fjxtiupFVWwcZ+gDBpX27/rUCHspEzvYL5WWcjubOJrF6eGl12C3lQ84viN+bU1nl34r1OoWwiv0q0t87dEOVOPwdzNt9U2H+XePlu69LrDcKOhSuMnun+a3CEsFaFdHxfzJ6cAQ19DsenDEorEvlKivW4BDbcJ9qy/dDHPjulLU9/wKTyHSZS7UU1THtYl2ou6WpTUUPmG/slLOwFmJbjROQRG+CqlZU9Mg9m5riKO11o/jIl4ysW8u+lGj/cuK8jZLEF0sX3CU2NYFsmRg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	i9+s5fJk8o3CveFGgYZUeSVQ5txj2g2YsFWnGQpo7IhPHbQ43xS3H2m1EqoWGrLrM3d9/pBlq+Bqcn/yM4MBwXIHNU7x7WzUtvMztuKZL1XBpCc6FeS+KXtuON+24HMj2YIBs71fHE4/MElngbNN3YBFvb5iCm1ylmGOtkUnl1yx7gaA2QQLsaqh4ogfkj7rTACcg6AgsVcx4sJssnresaur5xRl/freFnBaoxHIJJfEv+lDlpedDVDyLayOSyTmztVaVD/BlsxOMRQsTuktL7iEHGmarvqh5iqMlBw3A6hJjC49YKYpY73jxbL9up+l9nM4rpOEmRYOd94F3O0Gp7NjwHQmjaoSa8mRjdmtyTsm1JLuma0daLmH/gI9IGnmmgOyWnGiyt5NUbw9scmgDwy0oBfew6mVovFrN0QjB/VjueFxJylkornYDiClSJXSFa8s0rWMIduaWXVU941c+3Uh0OE/FwJxPSGZfxqXVlwmth4Xk+3C6oJtJy5cRlGbgBSKun7l+Cu5mlVmRfn7YBmhUYY4l6lmfv39h+W54WQ8s/uU6lSjuiBJ3C1rUohYQGq49vj0zxpOanmpYsrZ8w9oOShsvKgKiDjrATwcU0g=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efca6459-5c02-4d4e-1b76-08df5cd719ef
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:18:23.6547
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ppS8uAJstamEjZnHrzboVELiXHrkAvRRT8lCaITf5CR6jVzBXbyRZF+VDaw7JoAeLp39c0R4XbGgy58Jwh2Hcxis3PMVN7mPOlYjB11gl3I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB8156
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXxLnnDJv3Ifei
 QQ3hdBbkbV6ZYS1By7GS27/H9NKgB9imvHjLzZWGiOPDBp/AS1Mezf8skvhdORaLVPZLbE7bDMN
 hyxAFIYoZ3JfJ+W13rPbav2DWVwyeFAgIr6g0UBVRoI1HBYEmkHCqo+0vkfcGXT/l8L0SUzQPX6
 mt2PiZkl81R++ovBZRzNqBCFBIX7/5fXeU68xl1dTX3KRYyC/LcQODVEAw48RUl/m9smyIRa5Bp
 8rWWhdFcXHgDbuPDho2CJWNiT6I3gVhRc0tG9w6b8HfSUVOibk099ngnmZYnYYeu/O5dY1GnVfA
 Nt3ka+GqJyjcLoCYFt46uF1E3szuJb/ujuRW2KDqnBNxtnudJNwZpOCfjemmCT46Vvf0Dj8bTIc
 ZezXPwz591u8ZB20r1pJvxpxmBTY1O9/C5dlCIEBqGxzIw+Yu5QrgJbaZhvqUPgyqemUCT75RhE
 UcHwBSDpDeqkuTdruCxVcTc7/RAhGVIkNsi4XEnM=
X-Authority-Analysis: v=2.4 cv=LKLz05W9 c=1 sm=1 tr=0 ts=6b24de42 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=YkXTqUl3u6tSG2Vs:21 a=xqWC_Br6kY4A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=SRrdq9N9AAAA:8
 a=yPCof4ZbAAAA:8 a=I2gAtuLQwPMyX5EvJcsA:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12092
X-Proofpoint-ORIG-GUID: Jowiu-24odZLciXev4OsQRqM88lIIN2a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX9vFuiK5fPj3y
 wb3ThkCrYfYEL3m0dre0z82Y0VZX54avztplwpkQkizmHKmduKFOGRJf+IvOLRbA8gcGMRe1ynM
 dNw6BZrjrqgyaz16Sk1rUXare7zExJizLQtbRavspNxgyvmAebTX
X-Proofpoint-GUID: Jowiu-24odZLciXev4OsQRqM88lIIN2a

ocfs2_validate_xattr_entries_flat() and ocfs2_validate_xattr_bucket()
check the length of a local value, but compaction also moves its
alignment padding. For an external value, both checks cover only the
root header. The extent record that follows it can lie past the end
of the block.

Use ocfs2_xattr_value_size() in both checks so the entire local
value or external value root fits.

Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
---
 fs/ocfs2/xattr.c | 38 +++++++++++++++-----------------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 1bdf22a6f549..e0238d786056 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -228,6 +228,14 @@ static int namevalue_size_xi(struct ocfs2_xattr_info *xi)
 	return namevalue_size(xi->xi_name_len, xi->xi_value_len);
 }
 
+static int ocfs2_xattr_value_size(struct ocfs2_xattr_entry *xe)
+{
+	if (!ocfs2_xattr_is_local(xe))
+		return OCFS2_XATTR_ROOT_SIZE;
+
+	return OCFS2_XATTR_SIZE(le64_to_cpu(xe->xe_value_size));
+}
+
 static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
@@ -1145,8 +1153,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		size_t value_offset, value_size;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1165,18 +1172,12 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
 					   "Invalid xattr in block %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		/* Cover value padding and the full extent root. */
+		value_size = ocfs2_xattr_value_size(xe);
+		if (value_size > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr in block %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 	}
 
 	return 0;
@@ -1298,7 +1299,6 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1321,18 +1321,10 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 					   "Invalid xattr bucket %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		if (ocfs2_xattr_value_size(xe) > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr bucket %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 	}
 
 	return 0;
-- 
2.53.0

