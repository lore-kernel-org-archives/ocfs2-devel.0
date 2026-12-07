Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643791;
	b=GN/yBXuZ0Tzc8ZQ8BBAjiOmhd4jVE7qdXQUKpVGBP7mEg5bahZFx1bQI+O8hJRBDhjNl
	 15D70pLVDwA7ebr3KkeV0F0iUYSaq00fWnGx1swA4mHHJ6fyqYvYg7TT/0tSxDXL71Q5Q
	 xvE03IDWLi7NH95WqgiPIRteuUGi0dnX5RKi6EocKtIsakhxdvZIw62XHCKvIXsAFSsID
	 BwRnRm9YTdH2K0eeRiXRt/bOXPsFSCCGkHSi61TT6U/LXtBuHtASsqDImo9NwsD5eOR2U
	 MF4U+b9hfQTllPjMx/UJ+y2EPZ7ViU5PxE3YUvn/yL+DPCM2zKcUUR7+RtxRpLKK+UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=Dj7QRx4+6gUgOutVVRh9uNO+pxiI2roBeFQhLGOhnKQ=;
	b=tflfK9LCU6sFA+JvToGefxkuzFcZLhMTBrU5GOmsLPYfolorWmAIkPx1vgxqZ4vbXfk5
	 C8mNhrWuA2V0oqT/qx2YFjqVDKdhAxzRw6Tnob7G9ietqmVxfIiYz9nHuINcLCsxX4Ya3
	 +kHmdM0eUg04WWYPZbbLvqsdznIVzUShDsM7LRvZ6WzbQwEni2+q14YSesMTYha3s+Rwd
	 ncigA6q9ulzq1+cSoRan8zYZOCrvPzOG1AloVCfH/LlwUWP4igH7YPPS6edC0GsfwkDzV
	 O6SPFVd9Q15mli/LtPw1yWP7bd7CAwa5m10MmjkOhE0mlkH7rU4Ns3fjHOG9raY0nsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=batILWLF;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QFTANCna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C0E606A31D;
	Mon,  7 Dec 2026 11:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=batILWLF;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QFTANCna
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71Tr2Q3929140;
	Mon, 7 Dec 2026 11:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=Dj7QRx4+6gUgOutVVR
	h9uNO+pxiI2roBeFQhLGOhnKQ=; b=batILWLFBbJle4pnkuy1c6ZfBnAJElrK5Y
	ikYnLWlyXYCTPMYUa5Fur0LrAC67qvOqLug/q6WmQCA98SpYr4GxEdfGzlYihLrh
	/d4s0512f1JZ2XlE2OFwcYlVtkFJYD9qhs82QUXoSR5/NCvSWxS7si4dZDtOuFF1
	cBFQHwS2agT/bARJEjLbZT+ixjqghfaprYy60v/W0RmUpRswo21upy/tsQxih2PO
	7WMS2O/uhwPyHY7GXt7mx7I3sDlkPZDMQVjtDMa4oDAY9K5oIQNuzNVCUwX7I+4A
	wjeEzWD4nZYqG5/w8Wyhv2ONKhSeYeaKQODgmpppEjLZeAzTBV6A==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcb5r1hp7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 11:43:01 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7BAYgD3888134;
	Mon, 7 Dec 2026 11:43:00 GMT
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010071.outbound.protection.outlook.com [40.93.198.71])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtugtk8c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 11:43:00 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lE2RCAPFVq/gbijFTeWgA0GuQ8PwkYwRxMbz6XlSFPpskV9pA69kV3vDJPlflnoY3lttjVHTHTcG9Q/FjUVlGP/i5zYHwn1d3Shl6hIyfdeZC7b7NfCmoRml2To4UD0R8CIb6LlwaqLQcCT/8hNYor2ak2HylSR/r/lbNJ4t7DZVFL4R95s4p9ZqTvADoNWu5aNUKIN8p1PuNaoUdBjxOcYOr1uC+7v7SzWHOW83cN8oaMnP62wsfFx7E32A6S7MNhEst7bdXjmWvR4ndjoXA+Ya2NVRYEWFnsYDmsJ7Tuy/SxawOcwgPOIyPIGU9oAvGOtzwHcykvgazd+ZYXAAjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dj7QRx4+6gUgOutVVRh9uNO+pxiI2roBeFQhLGOhnKQ=;
 b=c3OVgKkIp9E0iDbeBoo4kvYroXE3qWcFRkMjQoj50V5IZM/kPL4tMg3FIrwKTHb+EJEZ9Z6AynK+nm8jWOlyW7bviAUtLRv5MpnmOQagzfoAWJL8C0mAtHZL8Ni0m+jUoKNj34ASGoNms0BO/sCXMy9X5MTLIEDUfhW2gx8cFIgjhHRgecfvjyAxsqIvnAocjDMe7gJJQoWNF8Ayk+COk9hZlzMkIXQ9QM2wKtGC6Quygaj+5wTlsCUUwwHDeQQVR1987LHO2u5qBPvZzEmOAfwJ+kUT9ywo02emx/BEND1bRU6Azmg8uLWORYPnynpb+NQu6jT/vDNxdo2su4gvkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dj7QRx4+6gUgOutVVRh9uNO+pxiI2roBeFQhLGOhnKQ=;
 b=QFTANCnabcwXDVLNuYQx6QLsCy5m2kp3H7kcgVk8qNIHze0D8/AmUTOrD7W7w//6v448o+9bnIVh+Gj7TwoI0K6qpuax6xtEa32DKLIyyUcSWUrK+lA4qlC3c1Rtv7Z4sbebyka1Qf8NcMcj7x0P8KoFrFklk5XjESQ6V1jLOFQ=
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 IA1PR10MB6899.namprd10.prod.outlook.com (2603:10b6:208:421::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 11:42:48 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 11:42:47 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "mark@fasheh.com" <mark@fasheh.com>,
        "jlbec@evilplan.org"
	<jlbec@evilplan.org>,
        "ocfs2-devel@lists.linux.dev"
	<ocfs2-devel@lists.linux.dev>,
        "joseph.qi@linux.alibaba.com"
	<joseph.qi@linux.alibaba.com>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6 00/12] Sashiko inspired OCFS2 fixes
Thread-Topic: [PATCH v6 00/12] Sashiko inspired OCFS2 fixes
Thread-Index: AQHdhkAUskiS3yv+ukabpx3e2wvDIA==
Date: Mon, 7 Dec 2026 11:42:47 +0000
Message-ID: <88bb2cb0dfe9a59be656d5d0d30240f7058ba018.camel@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
	 <sashiko-outbox-253862@kernel.org>
In-Reply-To: <sashiko-outbox-253862@kernel.org>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR10MB7505:EE_|IA1PR10MB6899:EE_
x-ms-office365-filtering-correlation-id: 3ad1a43b-160c-40b0-d02b-08df54573751
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|10070799003|6049299003|23010399003|366016|10067099003|38070700021|56012099006|22082099003|18002099003|4143699003|4053099003;
x-microsoft-antispam-message-info:
 vfcmruo7tLVVL/maXBmTWUQPiRkY3/tPMGVEQb3kGbEqtKq2NiRcCbHIeWXieg2kLbhWhvqjBX1du5X5/I9oxvTwBMBrjhZtaTRvqts041HFPLSTNEpqwV5+tvX5IIoHhHKqpO9TAeY923iBZqzPk+CMLTfAEB2Q1/RIYZraXYg9sL4g7s8jZJDOntgzCzSEOV6IG0+9kFHP8ZOSmx5Hl8Jgnw4LnIDdkp3S3PwnfIJ6NbA0iUvj4VLuu8Z6UxLI3C9/XVtjoDVtTghaTvwT2MLYN7it7OdjXTDoS4fQwDWrwvRnf2OfvsUYArHcBtMDMjFvGC4Hm4YpWWvJ1iqRNQKqzY01Ep4JjdBXWztFlyZmVL6ZQ8P7fWt42INfx08eMVY3PqcOSGKzK3YOUKcEpnXwSMYAr+s9H2agV5t8DSkXfHmnC4ia6sMlk23qAZ6U5FYSB5jkH2QwUkSCDH5Ny8QYCFhdJ0N9qDBACgWEV/pLzgRWA0Y18OTlacTsq/oqrDsz9+pbC9cWYXLLPgex7B3EyjOZXnyptYkicHxphIEdnzdYLZcKa/lmus9FYVM8mgzpwL4MsJbcIJdFd7UHMcLg9bwFS/yhdR67A7NlDoLJg1UvMh4kfOv/zcb+6OnYrruos2GNaWo03mWiLkR5v+pCl8j+gfQaf0ducgbR+nynReYW3K7kxhddmfdTsEYuDn6UrXHEnML+BLV/GKChQ696ayBdvGKE478XX2kcN8o=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(6049299003)(23010399003)(366016)(10067099003)(38070700021)(56012099006)(22082099003)(18002099003)(4143699003)(4053099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QlhUd2JPdHJBT2R6cjdwK3pQSFE1NTk5NW84K25xZUc2T1F4NEtTbzlHTHpW?=
 =?utf-8?B?bzdDOVkvZDV1YnZ1NWtzNXJFZklqL29OL3ZpSm5qVWRrL0d4TGRlN3l1cmhP?=
 =?utf-8?B?QUc4K2ZOZTRJU21XVUIwWHF0bE1ZZ1BNQ1NaanAwbGdEdVYxYU1xUTh0dE5r?=
 =?utf-8?B?a3NVcDZlZlZoUG9jSnZXRzc0UkdHMW1QTkVPcyt6VkNFWGQxYzVZbTQ2TW5i?=
 =?utf-8?B?NTI4djNUUXZCc2cvRGRaUG81NXgxSTIvMDNVZ2dobThFakZIbmZRTjNBTkZk?=
 =?utf-8?B?SktLckd3dEMrcjF1RVNlSU83bWs3NjlNbFRtUng0SUNKWldRMGlnb1BKa3ZW?=
 =?utf-8?B?aFBYTVhNN0VUU2tmWFdQbWE1dWxYSTlnZ1FNQ0lCcWtLMzBVTDUvMjdpN2Q1?=
 =?utf-8?B?YTZaUlFweHJveUx6KzZUc3VZL2R2YlQxZlV6TkhxM2xaMVIzci9YYUZDVVg2?=
 =?utf-8?B?aWlkamlGbkFESEZ0clp4MXRab01wWjUvc3R0bThIeDdwelIvMytWdXF4dFlj?=
 =?utf-8?B?bnNFWFdzWXREdC9XelpCZGtKNlN2c0t1TEhPMm13NVh3cUt4V1JZUTRpZnln?=
 =?utf-8?B?OFJUT1h6WnlLblo0bDVBenFxNk5PRjg5d3cvWnMrYjExZTdqRnhTVXg2bnRl?=
 =?utf-8?B?SkVkdG5mMEV1VTF0cE1WTDJiMUVza25URnVMWk91eTVMdFpxNGZ6bzlrSzYv?=
 =?utf-8?B?TGVFSnc0WlpnSzFUR3NSWjgvbjZ6MzJpdDRha3ZVaTJ1a1hkVTI4dHp2K3NT?=
 =?utf-8?B?YTZQVmIzUW5yQlRvMXdjSTNGcXo5QWRzSWF1VUUvOS9EaHE2QWNnQ1JwTGJ2?=
 =?utf-8?B?cFV5V1dGMkxHN0M2anpNZXFkNEJDQWp2L045KzJLeUtZUlcySHAvdkxPVCt2?=
 =?utf-8?B?TkR6Wm9OaTBnM2ZDSTE3N2ZvSW4wVWtBaEE0NElRNGpscis4ZHQ5VDBuQVEw?=
 =?utf-8?B?VWdzWUw0cWlCS3dvNjFzSzF5cE1jMWlwQUh0V3NnekhlS1NpTUNZSUtUZnZZ?=
 =?utf-8?B?TlhtQXVSTW15a1FVTVlTaVZFNkluNEx3c21JTnRSamJhb2xFQU40WkhoanZT?=
 =?utf-8?B?alhseFRudnVmMk82enNMM0s2MXF2eE9zcEdISDdqeXpESFRGZ05rclliNlZz?=
 =?utf-8?B?cTZpK3RybmkwbmtFRDRodFg3aXdYNGdoMkVtZ0wzUHlveFlxSVpyaENFR3NK?=
 =?utf-8?B?aGQvNllKbTNqU0d6YjdndFAzVEc2dXRZSDBFZ3dhU2o3Y1JIT3krd1FkaEFv?=
 =?utf-8?B?VloycjdpS0Y5ZEorUk1oUkZRcmhUUkZjTENDS3FJZE5ueTB6SkxMU1hMSEJt?=
 =?utf-8?B?b1EzUzV2Z0p2VjFLcCs0ZU9SWlFzdXhUWkU5aUFVa0lLZlE4cUpqdzYyQ2Ja?=
 =?utf-8?B?SnpHWjhkbmo2cGpDT2g0Qmo1V0tOeUgvcmpscG14V3JkMTRSSG56RUtOVCtz?=
 =?utf-8?B?c0RVcjNSWDhkVzdWbkRBMEx5RGJua1k5c2Rpc2dPSithQWpvMW1Bemt6Y3hE?=
 =?utf-8?B?cXd3d0d4bW15V2l6VXlmUFVDUnRrUDRZVU5NSVBwOHFlZWQzR0hIamFaZS9P?=
 =?utf-8?B?ZjdmNmh6NGJYOGMvZjNXQi9GQVpiMUhlZFlFMTJ4ZVRwb1g3bDhrNmNxTjU1?=
 =?utf-8?B?bitHazlLcFJJZWtyWCtLWWFOWGF5QzNpQ2Z2aG5sWjRzQWF4TTZYcXhiZWow?=
 =?utf-8?B?WUs1dVU3SUZhU0pCdDJRWWc0ZjZkYW9pMGJLeW8zdkNtaHFmYWF1M2Yya2xm?=
 =?utf-8?B?RjhsOVk5S0tNbUpFc0NsSkZQNFkySSs1WllHVEhmN2JwOXgvRW9LZFFVdk1U?=
 =?utf-8?B?ZHlMSEFKNEZsMVZxc1Z4eHg1aGs3RzAvZFNjeGdpK01xUWJ6OFVzNTd0dk9K?=
 =?utf-8?B?VlJPc1F1ZGZIY2h2UExqVm5IcUtRcEVPTlZnZnVVTnBQS3RPZEtobWo3VVlI?=
 =?utf-8?B?c3lJbVVMU21BZTIyV25kRjRkOGRrZkpQaEtsOFBBRVJIL3NGNzdDcUdMSERT?=
 =?utf-8?B?MEpOMjdrYmF3UnBiK01FODkwU1NrekZ5VGNnQ24vb2MrRTUrM3F6MU5CVEZo?=
 =?utf-8?B?ZXI2T09IOGFmbm9uanZOR2hNWjFML2NPWnlQbklneVRtMmc0OFpVNlo2b2VV?=
 =?utf-8?B?cTdsQnYvaXR0QU11Rnh2bVBVREV4Uk9Gc0pRc05BMUI4dHdlTzRneStndjVh?=
 =?utf-8?B?YS9mMGN0NUJvVmdBY3BaaWhsdDMrQ1NVdUVuNmd1eW5GWUJsNW9mbWlRWEJW?=
 =?utf-8?B?M1J5OEk0NzFQcWpsQ2I0cVEzcHZsM1BmM3pRVHlpcW1SL012Z1RWRmZzeEtH?=
 =?utf-8?B?ZEFCOUdxbjNrdnFNWjVJeE9VbUhLZ2NFUWY3M25PNXVqd2VIb1N3bTlBVUNl?=
 =?utf-8?Q?anEIiucZct5FqwzWsHHJipnFJsi5kSquKqcF8kio55nHr?=
x-ms-exchange-antispam-messagedata-1: hpG6FxBobylw9MevblXYV3gjvsHJI7kxRn8=
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="=-0AyGLEoMlTQFRiytgqiQ"
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	fHUU56F0/o5Cr8u3BAG+/xDKNgikDRwksYeQLzqbBkLdzv7BcjWGx1ZT/iS9hlhMQioSZWvOBoejfkxVXqjODxA4SNUtv+/Yqqqa4zp8jdtTgDPjyXc/NfekzVwwRPLZqeNZPkgJyscHKhjv40gSNOXl/oa243g1W7miVEUGHbeJO77B6kt858wv9L7wJ171VGiWKKQfVCisrwP1lRNRc8zW25K3OCSKfXDR1MSeo9xjYA/35/d9UteIMTMVg3quEmQWwy4nQcSaccXu9FdBX6nN0Z6puaJQ5ixdQi5IdXyrlXJLy62ENCi+cYaFzrkCbYKm0kRg/58Wib2jXlliwQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	8DpDzLDFwcl4FHHRKfGj6M94etm28sKwizHKK6Io56aK9z6qY2sLLDpcfYZ3vZU6SfnjIcxpkAEqHY3M6aG9ssC2+jTIdlGwrmm+LO/R+l+wrib1cNAzpwt31OjTpU0+bDjClgeStzTEsMyB7EVVDeyjY5XSRBW+lXuZ7ZCmFV5Mxgd9YZzKagnw4VmrA+BFzpy/Ppg1GSp6EF62gZoZgzxv1spuX0qYM/EeWMc9OQ5mG48yxSuX/LV0LSMaL3UmoGPO8E6RrEFCtLR/kktIyxwOdGbFMCBaaG59lOpvK8pauFelfRcQ7EKXyXiAsQf0KwTwQP6Tl2xfjD3iBRhiTNRbR+hZpJmrMdG5mu+hA4X412OxoaGDYovbfqjBVOutQXgHwTH/+TxZtwwHHPwkS0NVt922tZkbCDGtYJ3DV+JhTTigpdGX6Wijj+hr4NvOqjhx95D+mCl+fZvChoWZoZ+pb5gjFfAo/FcSVL+YANGagSy+d5VxWMK8dHdMB4sq/GgzpUwjUN000F00A+zz159d71ixMbQezK4k0QRUXnaYvc0Nqt6D7WGgSAbYDNEpYhdkWmUpYMt+QhHYIV9krJceN9qSnOW/JflZuXVVBFA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ad1a43b-160c-40b0-d02b-08df54573751
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:42:47.6639
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u7m/MS1Wrl97qH4tzae4ZrzfCdxmk9M2lH3qCAvoyl46fMPOEtYp8YeQjUHIaZJp0stStKb64AWfFnilPaZYukFtt2ovSBCJu8/moXowQeo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6899
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 mlxlogscore=801 bulkscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX89aBApCgtzhn
 JBB4DlHThi9Rry60hE0+9NCV+fstf9VX4FYBxruHNgw9WfMEn/FZhFyCCyN79dwsyvnX98/+8Z4
 pfmxNre/9R4+3LEgnEDoZ0EcVU3c678itZ9m9ciedsD0OeLepdEFJQJUBdeNysa4oZ45xTbVMPp
 TP+9TTPy7hqofvdt93IMbPVIhTwQrCkKyAs+g6yD/VXtninQtCWM4cUkLh30Y4MWBD23FeS73dX
 DE2M4GB1wDaAr8mtXugKJKlIHytAyPMGtERkRHzK98/fhE6dRE1fnFmOHDMcWkqHSVBVSZjDxaG
 QDA0hLr1JlsC9WFD5hAF4aVwdEReMcm1SsdWBuaIhCZlvN0XM82UJjrtvDeL9QX2sSRBZGfH9wQ
 vVT7MNTphvN/j8p92tU+i86QzH+VLM/Qu5/QScPgCHwVKKWr/wPkC5lyv3u++IAI44yD+YCg7LY
 uOArDNsI0zGbjEmG7jLD24DJ3E1JD2SFxMxziAsM=
X-Proofpoint-GUID: AKJDZXfaNY89XZrmoGv_N6oNZYrEHCsk
X-Authority-Analysis: v=2.4 cv=e4WT2qp/ c=1 sm=1 tr=0 ts=6b169bc5 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22
 a=VwQbUJbxAAAA:8 a=znWA_jZd85xBTIdQckEA:9 a=QEXdDO2ut3YA:10 a=FgYI4bFFGwoA:10
 a=arBHhYMabMMA:10 a=O2rM8YNaOUfChZtoMuUA:9 a=FfaGCDsud1wA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: AKJDZXfaNY89XZrmoGv_N6oNZYrEHCsk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX0Dx7n5J5a5NK
 dOAjWoRvb6yMLkGMttPqLL3eXpgkjgbYZX3LewsvC7VjYP9gbMdQMCMHmxQkOTBV1uWyrO0Peee
 2X2QUc0xj4xW0PQW+3Dl+MUOJBL7HAqNpcGMhQY0lOqhkFkQCSvM

--=-0AyGLEoMlTQFRiytgqiQ
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07 2026 at 16:39:25 +0530, sashiko-bot@kernel.org wrote:
> Sashiko has reviewed this 12-patch series and found no issues.

=CE=B5-(=C2=B4=E3=83=BB=EF=BD=80) =EF=BE=8C

--=-0AyGLEoMlTQFRiytgqiQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEQ4+7hHLv3y1dvdaRBwq/MEwk8ioFAmsWm64ACgkQBwq/MEwk
8irooQ//cKx26Gua5wSXrV0CJGWdzmiVpfQsiZcTKVCUj+gOhCSQ2Fc1MRRhW8hD
wgdZtkoAViIlsVFuXgKR1bNLY9k93QVY1U6l0623ZLn5eNxOMe/ToIJBCtbfYOKx
hRre9uM8QkSBWige522cBPzElVDg5fCok8FKsuI3GLX82IWhmhol1TyKsU0ZUArz
mfx64eG+V0q1QV32D5zgsHQg1OVwvnSEMqemYqmV5izXrH8rfLU/KcSeqi9jfJ1O
N3ljjpsECKkk6OkMfvkcGeX52al7P4zqPYKJgInPrOOFT0rVAaGTNG0NBCuEWsjh
9Y89/28QktTudm+gW4+nF4aTCP0CPYN7t/CXUya3Mgxlm0RKziG1rA5Bzp75eWn4
ULymRqy/0KY0evSIVUWApWa85Qrjujs9Hrh/fqeKRsIASitrQIEPfX3HN5XDna3S
2DNsLR+bZUpL5yXyuJim4fqDfUuznPKNW7OqA0I5KRpwRgnHdciGQHAG1YQkYSRE
SemBh9D/FwrM8jSPtCdi6bcL9g9+sVnDSnnP7x6jR/pTNU/LuIo4LAhb8Ig3Vjww
7WEr6weY1kGV8nUi8KG06UABYfxAh+U82cjwTBr0e7xdJejrRTz2djv9/SO/3l7B
Hy2aisiluLb2OwZuioTD7a8yxH6GFwS/DGYGdsUyiYD98s5beJo=
=w0Mg
-----END PGP SIGNATURE-----

--=-0AyGLEoMlTQFRiytgqiQ--
