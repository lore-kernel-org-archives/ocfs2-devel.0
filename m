Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582541;
	b=POfuJmscmB0WuBpnHPkMV84UA/r7SE98664DLg+Sx5k6QTS85aImv9SSUzvx5XVv741c
	 PNNuni27rjVk/xb7cFdl56WAbQw1zqh94TsYuV2JQ86jFACuYxnRzG2bzYmIT47TBIYtc
	 H0IspfS6FV9lgdHOg1m+qxMYQCpXmOSPS85fbYkEqpCe6PaplhXXwGbJi2xOQkgXjNi3L
	 x4PMh0biKV0iWIB5CJyU39OEOJxMx0Xq6zd8V9C+OpgABXii0m3PBefriXCqWhjXY5XAr
	 PBUjktB/Tx3T34ho8cHUDIjp39TjIGLKWFFjwChehbnLMDX/o+8REFXPtoHS/KYGk5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582541;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID;
	bh=qkPczg2lmCKpQw2+TI3rcA/gcRxchBp4lOObzx4+jZw=;
	b=eukwCGSkUUHSLVNSo260ANZgD6zicKJBgR2hJKxsQxPVUlBJT0Ga+ZvM9QxIkUFKW5/L
	 naHXQmjhp+4YlCEwtzAmpT4+5sKxEaMlAfpEzc6BgZ9klwWIbTCnvbogjWSfKZdfr4lba
	 UbLwmIN09uu1bRt0m1onXqi/B8U0nKTqpo743sVtsocZPxdG/e1QLQe0PRqTcMVY49QJf
	 Jw75eT9vTn/8hpmzn28HVYs2I2pD/5fZZqm93SNEkrd/vMVsmiD7B+2/srx5EhZ57L2Vh
	 QjOQYd4/Qb0pfzTNnL6g3UQVCXw6wLdiG/xhp7fas12cnxA4pbwB0Jh5mJMzs3ccMEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=od3tvCPc;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=WMJnl3c+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7272606A32D;
	Fri, 18 Dec 2026 08:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7272606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=od3tvCPc;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=WMJnl3c+
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI5sSrj3623022;
	Fri, 18 Dec 2026 08:28:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=qkPczg2lmCKpQw2+TI
	3rcA/gcRxchBp4lOObzx4+jZw=; b=od3tvCPcZQOSiZ6+W2DGV1sbB8Hk+2JMVI
	CFRaeok+02+EVsXAI6fH+UFmP101YczY7D8Taqqr5BOwU3ECiAWWNxiEh/yFqBMO
	5SY9b+xLvEtv8XuKFQhDf0Sy/lmv9YC2cw9kBYKTmFPRXzJjdnQVAspjiwAVp7F0
	ooQ+bTZA0fCDlyJsNtfOsF74QOzFBUF+lqIhTlXgHGshSUPoE04N+fCiby28SuuC
	YvQkaIpVwcJZ3hUl5Vex3Sw+pFXI4amSvSUdkVo24KbUL0hoRjviSeJy8YvQoz3Z
	MAj4nRgbpq3DVw/6BiqJP8q8gkzc+mN5Gw/Xi60DcN9ex/SIf5Ag==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu9v1w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 08:28:49 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7OBcc613478;
	Fri, 18 Dec 2026 08:28:49 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012069.outbound.protection.outlook.com [40.93.195.69])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn011aey7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:28:48 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vGsbDc64yr2DtULbdr0yhrZGEVFB1XgX20YgPhVnreFy5N6uDPula1Sw6iMWYBWwBrNxTlQORSZ6FN1w3dZaYZ5nZo/srDwdA7kCF/PiTukh+Y4p9gZ6YTuX+jyslTQd8+Od2o0sQ252ZP1LEFGZpTbOW9chFYbxfO7e/L+QE41A2WHR2mGsYwbPsEAOKEZ1nJOBzcM3XUrA6MkSWucPBI0DtkkxA6oPu3SfgvCN40SD+6o9+Bfn5XejpIY+MW3taBsLJIWEu6XT30oyYx38YiD/c20Al4kgwAohwibWbhYOpri9h2zENzMsHnNDXMyiCkw3RY4iD+IG8jSqxTpZTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qkPczg2lmCKpQw2+TI3rcA/gcRxchBp4lOObzx4+jZw=;
 b=XBNak+Dqz4Nbg1W6mutyzh/+pch58m7oPHj+JRWn42Qc+LgH9L04QGygYjzfkCb+kDpaXZ7+GI7eJb0ccLbzA7iwU2gL6ClTgBol8zqifU+h9TxGPjQQN1cYPIU/PA/bFFP4O7A22IPBgbcVvcYku1/83QsuuS70iS3ZW0tR8X21w7N155AXfAfySgb0fUX55jgqlzl0eTDERIcYNiYFA5kzBzHF7n9i1pcHjP1j1nqQK3AldkktKo0fdHD+qRYbWXgW2KWyAuW0K1al58Tkd5C7AZfJXR+HU/Jj2qPRtBjL5sO2SKVYLwB4HAK2CgG7UJSLhssaMtNljSNpYEg3pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qkPczg2lmCKpQw2+TI3rcA/gcRxchBp4lOObzx4+jZw=;
 b=WMJnl3c+d27ISNYZIHFRP+w6roaeMKlwrAoXt/ExpEtrfzUcPeFVzu+utLORHvPEuigibIOn7H/WzSgKxSG60B5nelVu+spOLVmq7N+xEjrz53F8KJrRLVz78SJdOKTDTwlLOhx1H+asc14qAU9JcRn+rpvfWosatkiR/sQRPJE=
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 SA1PR10MB7595.namprd10.prod.outlook.com (2603:10b6:806:388::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 08:28:45 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 08:28:44 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
CC: "mark@fasheh.com" <mark@fasheh.com>,
        "ocfs2-devel@lists.linux.dev"
	<ocfs2-devel@lists.linux.dev>,
        "jlbec@evilplan.org" <jlbec@evilplan.org>,
        "joseph.qi@linux.alibaba.com" <joseph.qi@linux.alibaba.com>
Subject: Re: [PATCH v7 04/12] ocfs2: check the layout of cached xattr blocks
Thread-Topic: [PATCH v7 04/12] ocfs2: check the layout of cached xattr blocks
Thread-Index: AQHdjsnL+nydE3AuKkSpMW9pzEMXjw==
Date: Fri, 18 Dec 2026 08:28:44 +0000
Message-ID: <76baed3fdf5919535994fb8f5c30757221738f28.camel@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
		 <f6c0fc8697d51e9a8c91b130b8b23362a9f6b201.1797578129.git.siddh.raman.pant@oracle.com>
		 <sashiko-outbox-276917@kernel.org>
In-Reply-To: <sashiko-outbox-276917@kernel.org>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR10MB7505:EE_|SA1PR10MB7595:EE_
x-ms-office365-filtering-correlation-id: 5ab47746-da41-4e51-89ac-08df5ce0ee2c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|6049299003|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|10067099003|38070700021|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261009223027099003|4143699003|4053099003;
x-microsoft-antispam-message-info:
 9bBsygqDeDOHhcpTop70HuFf7RA/5HgHDE+g6QK0/0F7QgqXWz/2MGr3eHu8zhctuIDE47/C6BlrCrP9IPqba5tVzKMa9F3h6Tg/QGJwGLVdaa3o5TAGeytjq9/vq+OxpRmmJ9Wk8v7U/LZkjj4PHGUTh44+TZT26Gi2Hfj4gEZFnLI2T9rvvt9w6B+OZpdk8FUl1FMuyALrb++Lnsv1KeZFRqirdiKtV7Syk7izd0DsPqPsLNv4LyGV4kLGHtPUPKbieohHAvKTPNxff8Iz2gWIp1KfdDa9qGIlacIGoCHm/0nIylgIBE0G+KyrHkvwxn0UlsD4/z/flgYf6Vk+xbhqMf3zq0k1izt3u9IvoastE2dQE08DlC0unr/9D82J4H7whmM8grmBqEWIr3rksxoGviV4ciYx9CmVxmZGQTjLoh35nKsX7CF0aW9xWr+HRF5zPkYVCIUehci3p2bkWurQwR2u1JfUdg+e1e8xj1xJizKUtrHxAgETwkEmDiSVHl/v7FX6ToFNHm+YBwRVaZ/PduzqM+Tqjg5e+8lYL+Nk0GWmmYcVv0k8c3VfMKlAp6HMwC4CSEHA7zqMzWzuFyWzr8vamO3UnsJt/vOCE+OgpxgBjK8klwsycIf5SPCqYpucCgrqnoXjTiLF9RpuDjTA0xB9GliqBafX59Z/imZjoDJlXOpVBey9IMBnAkE8iMEpFB/8wcT6BZp1mpVJtL5r2SKtUcm2R0i2qUfkZSE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(6049299003)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(10067099003)(38070700021)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(4143699003)(4053099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?K3paZTFMMmZUSlF0SmFydW9sbTVJdE5zcEowRlU2L3FCcTl4WEdoMmltSkRC?=
 =?utf-8?B?RnBOMVkvWjFhWVRGMWRnSUkwSEJDczRnKzJXR0NpUWQwa29uVDVuK2tuNnRu?=
 =?utf-8?B?SlhaeEZ6cWdobHJkNk5wSVRmd0ZzT29sdTZJVlFlTjJvWXJBMHNvQ1krVy9Y?=
 =?utf-8?B?eDFueUtTd3BlK3BoWnRLMGhHZ0Z5djI2VUg0VG80SGFNZkxUYmVhYlVvN3Iw?=
 =?utf-8?B?SER3OVlzbjBmNHlaZDVjc3preEZPblI0WXE5eXlFaUpWRDlRNzUrajZGRE9a?=
 =?utf-8?B?cUE4Z0tlTWxrKzRUMjNzcmhXbDltYVJBSHBZTUNDRll0RVk1YjB4K2FjcUhS?=
 =?utf-8?B?bDdoQWZpd0NQdk50cmxsUUlENEdpTzBZTjdCYVByQ3ptZnJUMFM2S0lDUVM0?=
 =?utf-8?B?eHMwL0RtOUVqR2ZFMXVLUWxGWDRDcEpjbWp6TVB6K09qdnBFTE9oTHJ0emVz?=
 =?utf-8?B?MVVESkc3UmNmMG50QnR0L3ZjMklNR29OM3lFRkx5bG5HN0pHSlRwNFVMalVX?=
 =?utf-8?B?VDRTdUtLSUUydHczVVFCWkpRNHVZUk9BdWJ4UGtvV1lqWm5iY0xWQXpKSXpS?=
 =?utf-8?B?ZWpCTUlnelpVemMrckRISlllSHRLeTZHazJGaG5yT2VXTTNFbnRZSGp4NGE3?=
 =?utf-8?B?bVQ2Mmp3dU9OWVNxaDZ0bU1zUFhwemJSZ3YxZXpCczF5ekE2Sld6Q2hVTjFI?=
 =?utf-8?B?OXpCbHhLUjRnTnI5U3grVW9vd09rN1BKTXB5RmRyTW1adi93S1Q3V3NFMVpO?=
 =?utf-8?B?enJ6S3EvOEM5U2RWVnpuZUhCTTBtK1Fxd3JFdlFZeFhGQm5SN2RhNUExRmkv?=
 =?utf-8?B?OFFUTG1nZkhHRW1yeWhSSFJUbXcrTEZUWHpNMGdVR2drUG8yRGtQWlIyTkwr?=
 =?utf-8?B?ekZGSVZJNlBaMzU1akJSbENudTVIUWxvcm9xLy9WZVBFVFRJbzN6SGhzWFIx?=
 =?utf-8?B?ZTEzSC9hRVdGdS8ydVBjN0tHN3Iwc0FnNzVyK0lFZXJNY0oxRk9WU3ZBMjlW?=
 =?utf-8?B?ZWQ1ZlZBVGZ5ajZaV3NDMk9wckExMTlreEJkRUlTUEEyeWg4aUM4WEZYbEhI?=
 =?utf-8?B?dkRwQURST2wvOXM1K2ovbVJ4UWNObWVPa3J2aExuV3duVzJNM0lMcWsvdVJL?=
 =?utf-8?B?UGNaaXozL2NKNGVuYTNyL3B1ZS9xKzZ3Z0lQYnNHWFMwelFSdkNkMmVmRll2?=
 =?utf-8?B?OVVnbk9Ubmw1S2svNzRDUTFwUktSRGpDS1NLeHV6M2lTVEVxT1lZcE85U2d1?=
 =?utf-8?B?U1R2MGFZdVRGcmtSRjF3d2pRUUxjaEFoaWdFZzFoZ3F0UzU4YVNpUGt3TjQ3?=
 =?utf-8?B?OXpqekIweHR4dHpaa3BjMzV4aGZmRklqb0dNbGdYcmhrQjBITjcxNU4zZm1P?=
 =?utf-8?B?MTRId3RYeEFySFhiOHloOWoyeDl2aUYwMUdGL1JXay9FUyt2dmkrNjFjQUov?=
 =?utf-8?B?aUordEVwVktkelJVMmpVdjNDMkFNamZsTWxHK0JnWjFxc082dWphSHR4SlVo?=
 =?utf-8?B?d0JZL0FTNURwV1lPU2hob2FlRzVVV3V1ckpBeDQ0dEVVNVJlMUdScE1RM0Vk?=
 =?utf-8?B?U0JKRWRqTDFVN3B1MXBCblF2Um5Xb1k0V01zTVB5ZHN0N05SYW1XTGx3Y29y?=
 =?utf-8?B?dVA4SzQ3TkkwVy9WQUpOZFNwTkpWV09RUSs1emRKZDR1dmQrOGpRdnNZODZ3?=
 =?utf-8?B?N0JEdkRTZmdmUjVJS0dMajRTSjZKaUkvNThoNXRNQWdETXpFRkdtTkhEcXF0?=
 =?utf-8?B?cHJyWldhUlpnQzNoeFN0ciszbk9EanVUWmp5YXRRUEh6dmlvaHJyL3Y1ZlVD?=
 =?utf-8?B?MldieXdpZk02UlVqb1ZnbFROMzR4QkVVU1RrcVZabUcwb2JPZnFQZnYwckpD?=
 =?utf-8?B?dFBxZjBHYmdyVjB4aVB6cDlXNE12d0xYM2tMM0NDWGhjMnVXSk5QL3d5d042?=
 =?utf-8?B?eFpvSXN4cUo3YWJwalJDaEwxc3QxUXJHTWxudStLU29UbTRidGw5MDYxaTRk?=
 =?utf-8?B?aGZ1a0pZMTB2NXpZODdJTGNuMVMxaWJudTVoQlJIR0hnN0F0N01iRVBrNGM2?=
 =?utf-8?B?bUNjb2JHYzVaanRKdWx0aDliMXNMREFZNVJsaVhxK1ptY3I5Q1dJdDhPMkV3?=
 =?utf-8?B?VlVuRFE2c3Z5U2hxOC9Bd2QxK0M2dmJIblViRlh2K0J1ZklkUUxIZTRtVTJo?=
 =?utf-8?B?WlJoVE5jVzdVYWRmTFRaWEFjUmxWeC93Vi9TV21kVkdybFJBWEZIdG1DRk16?=
 =?utf-8?B?bDVPZDk1dUhZL1hnQm8rajVrZExrTWw4ZGJJdlJtT2ttR2d4TGdTcTZlZk5B?=
 =?utf-8?B?N1BFSEV3ZFI1RFdtcU9MaHdtZVlWRkNZOXdBSGdnR0RLWHQ3eFBDUlJRV0tQ?=
 =?utf-8?Q?euE7XUuABFlzlrXA8kc0csu1TvzbIB/eXFfzwtOPFQG02?=
x-ms-exchange-antispam-messagedata-1: qokcu6ws2Bjx/ZDwYIh51bE1JdZ/quB7SYQ=
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="=-G3k8BCSb/kxpF355YT/i"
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
	IRMKCTrblMtAJS8T/Yqcv5747AUAy9r8HeDVODjOIfgQmx8qN2GaZz8tV1dbTQl/WfL0d2Sx+2jhdlTYNOZ/63yNiwiPdGTjC3oQO4DqRDj28/JGeu83bVmnEB82SAA3VXMb5Wqeph07msqtMxyTIvtzStio2x5YWT0KmHKpQLkb3wHHoPN6Fyw4ObMdU5Jq60CtNfvoqaRCDqE7YGMvjdDQmcnF2sd5EvfebxsL+r/HVLaAKMGS/NLzRT6NxzLSveIK7ICPSMgY11+COu65ygadzNR5dFhK1KqPvauoEigYGkVv5rTiYS27C0rmbPSbw/CngjthDsSYmVZsyIFfPA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	TSzvl7yHSOd3d124eUNbS/34AXK8AS8nYJWdSyJ8SHgEIZ5BSPcThbwte+lciU76lWjKxu/UPKMk4AGzQostJtSABNFj9UwjhemIz+6+OWS0YD0viyr7ESrdwDbY49AWXIz/2E0ARVBgcE9sBnqr3MZc3dBOxOt54F4BOmU7KPiep9Hm3B9cZ39x19H0MamoYzaLn8glVfGSY0DDCuAC+ZUUKdwdFpyFRA3/+i2ALgg5ARUiPBx5bw60hFVd6znXeXPmkj/Ov9PTKTAtVfktcCZd1Qi+luZfgS0+Z3TmLl+TgBQAfpwsXWLB7dbW8rKkmfkgczxOg0Leg248T2stUH2L5MRAxbTtTGULPaLuKLNrVphNJGxqVTUsqmisEKoV9XoE57s8cHLhnLFOOkLlNq0n0ymVtzXj/t3n3B95E91xNXOzgfdVkr+AYH+lMKNeYzJqVpWW9e/7FKCRndB/1N7WbgCnhUUY8kOsgQKAKtAJGDly8dDnkBR1RPnGuAoJpt1QfkKgHD1ypfMCZ9zIl+qpGkY8x2FpgR7Jnu7tkdeBXGmFtzJXB6l1jHWqZVmNkK4N6rEq8PHcHBdhhg8wF0gxPhvP22rxMkOswNI+ciM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ab47746-da41-4e51-89ac-08df5ce0ee2c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:28:44.7318
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CrODCj1jEjqkJ5hHvf0eI6+Ma5O1n2r7VdHQvnCe2mjpmM9aPbNQo9ZOnietTOXmbOktIiNM/uKSunYWmgKd6A+uGu6PMPNhPlhicPaLc8Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7595
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=884
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Proofpoint-ORIG-GUID: O2eXLUwGu5-sJk4s2DBMuaYziT2Dplia
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b24eec1 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22
 a=VwQbUJbxAAAA:8 a=LC4IVGwnloEH-uNZcS4A:9 a=QEXdDO2ut3YA:10
 a=DD-tg2uh3X4pKF66SeAA:9 a=FfaGCDsud1wA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2uVDWGPnctL9
 irx5DrREyXWshBdxB3UXkcp+9PoPa9FeJxjYyKBvLco58MZzuVYZX6HOQTTygLJJdb4BvhRiSq7
 c+GaxhFsJyezW9waGUfBa+Zjmn8cY9Z8o7i3aSBFHjjr7yveneODSPOhX+nqMfqflB0+mEXTZjo
 EBrEFYmt1u7bAIeMaldEtn9hwFf7ZE3IJr2mn+3gI0BHnMVWtGQYWnaZeW9u/j7oAr2SjuVMJ4j
 5aLWD/I2jTKSuV6IhYrOgp4DodDbwH8Lu/Iz9r0jZfJRi82jVW115seJb3YjhwnZggWvYvhv2KS
 72/NpK4X0G1zHDkMngwRsJNuuT0NCB9VHMIlUHBhmEfKoedJ3b/sCnOnJSDjMRFig20ck7yWCjQ
 pn/r65JHe/crsNSlpOJ00iN4jrO76AS6Cb+wo8UcTKXXpg55TRbO5UOvkn0WnW25qGkwqdVbB8R
 kEzYxb9GzEkZM24CFnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX6x3IbqCtG0ZH
 Qj+Uq7an6FA5ti88I5JJEK8JB4K7Z4c1k/rkUh4bJMcGt2EJSXGuDCF4naIsDsb49umwyRro5mJ
 1Qpli9ob09qN38pXJsZ2DCe4HT2koyqLbA3r+YQStBS+Toq6DudJ
X-Proofpoint-GUID: O2eXLUwGu5-sJk4s2DBMuaYziT2Dplia

--=-G3k8BCSb/kxpF355YT/i
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18 2026 at 13:03:41 +0530, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ocfs2: rejected xattr block left cached in
>   ocfs2_read_xattr_block()
> --
>=20
> [...]
>=20
> Does this error path leave a rejected block cached in INODE_CACHE(inode)?
>=20
> When xb_blkno points to a journaled or dirty buffer (for example, another
> inode's active metadata block), ocfs2_read_blocks() skips disk I/O and th=
e
> validate callback when buffer_jbd(bh) or buffer_dirty(bh) is set, then ad=
ds
> the block to INODE_CACHE(inode) via ocfs2_set_buffer_uptodate().
>=20
> If ocfs2_check_xattr_block_layout() then rejects it, brelse(tmp) leaves t=
he
> stale entry in the cache.  Under errors=3Dcontinue, if that block is late=
r
> freed and allocated to this inode via ocfs2_create_new_meta_bhs(),
> ocfs2_set_new_buffer_uptodate() hits BUG_ON(ocfs2_buffer_cached(ci, bh)).
>=20
> Calling ocfs2_remove_from_cache(INODE_CACHE(inode), tmp) on error before
> releasing tmp would clear the stale cache entry.

Ugh, sending a v8... I wish I could send a bump just for one patch.

Thanks,
Siddh

--=-G3k8BCSb/kxpF355YT/i
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEQ4+7hHLv3y1dvdaRBwq/MEwk8ioFAmsk7rQACgkQBwq/MEwk
8ir/Ww//bSa5h4S5ftCErbHDKWlda/XFsZmwoKhDJuL6+Fa2tsM0BKAOEpZRxCiN
1G7kKZ5ApX/iHYVLboABkK+Tfae54JLLUeiG4cei5yaRV5L+YpkUsYR7fJHMazKu
9qa7YOo29iBlHvkCkfK9uJDakgneLdZMEkZ3bP7gTViL51vFvXDsrpbehoGQIwv+
vXy85dR0XXvGAoOImip1dYpie6W72TZ/kW/XrlJEb/6+agewOb7A/4rcLvRHjQMq
ENwT1rrgN47vdT6DheS1p3KAXFR1Krq2dCfNFKfnonwyjFxYqfkVeIqGLdRAwvab
q3fBsRd7LcanmGjaCqZY8DYyFQQHQF2yLl/wuToYkCnf+Hv0xu+K9133Ep7Oepe3
DMNgAkN+Xge9MRXqyJMwvZkc5RP13g7rI1ai8vJYb9NTjv82dU8XmZ8D/UqpQogM
7pc3BiZDrdbmQt3tQyGBPN6SAUde9wfW3A5Ywz7VlH/tCQqKsIhBvu/c3WfsdvSF
GmEGUsC2DPNmS/3W0pqPiK63TMdDy44aBIImgZBUl17xwTfllhopZBhpImx+NIrb
83MjDtouMR10vKTuOBkJHwJVtOQGWOmUWSK0tXw2q/Y/90KotaDpPvxmlSVM0/P3
OSTtGL//iIyJglx08WgPMg6NJbmziCRTrv0PoPdE07V5GbyhZXU=
=GC4k
-----END PGP SIGNATURE-----

--=-G3k8BCSb/kxpF355YT/i--
