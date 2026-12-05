Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464101;
	b=3DHpQU6J9DKFXX0kMi7j65O1vqCT+w14SM8QLWK00dlphIO7yhbREnEPs+Hs8o6Ai++W
	 4ZFMEjOjd70YuLBwQI38OIHOYNB/bGcvfoZdkghSMigaR7j5c6FpKOYvAPGnb8g99QbLs
	 K3VE3o70PTeZAomncw1nH9Ia1RDMpPIWbOJOpCLmYABjtpIteyICB94M/zS2tGf7+2XFt
	 seIzEw5Dm61PAsquHZn0J6R5OrZXHZzccvT/zoet61Q/dSi/dtof1sf9/aI1FIrOGGpK1
	 bXky3dkjxeBHRqZEzJXHgILC+2/WgqzzJrIOK8800/xu8D75xJDd6N07fGUAnYafirA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464101;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wvKBC+zvZQe2DMK2GHs6IpEME7J6d2lONlnIQw+YwgE=;
	b=A72Z4HA+EgyPpXpZ3EuxsESYFPXHwkofCvWQ7XMga6ydhXmyztkbBy2XXnJEGZAbA6gm
	 Hri9CNC5auvg/fe3NePaQNoq5b5vXFkOde8ERNcU1+8Ayi6S5YDFchSX2wRyFoufFSM67
	 4Fj0RVB+CJ+Bj9ISHC/LyV4/sL76bn21vO+Qfm8nr1NMLSiysWuHXVVRI1Q6nkNLer/vk
	 Z8llxyFCRiYQzSUPvRxIMiWPcOeU9ci7jMO6x2dbnhfTXdCqkjn7dtRG36DbM8MVYXJTP
	 2+xzaabNvjNSzmN6vMwwULT8WL3cplpLlaiT1lTnjXF4g1dZLE1wz6Z2gu11vWIEPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qz8Gbv3e;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE99606A322;
	Sat,  5 Dec 2026 09:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qz8Gbv3e
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796464091; h=Message-ID:Date:MIME-Version:From:Subject:To:Content-Type;
	bh=wvKBC+zvZQe2DMK2GHs6IpEME7J6d2lONlnIQw+YwgE=;
	b=qz8Gbv3eVo8elJbe6nkdMS9SClX/wEUUvnX8phYjTx4ZXBXQbxf059yyjbX/Zqg9mKyR7bMmLCmRvb1OWpflRcPu4DsJRZX4k3WlXS+L8wgM9/qedpkEMHhweRBkUON4XpbtgpSwZfR/tsNXyQQfTgWsFepU/vNufJIJIvW1ZnA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGJMkVe_1796464089;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGJMkVe_1796464089 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 17:48:10 +0800
Message-ID: <2627dc26-4651-4606-95d5-a1f5c3e511bd@linux.alibaba.com>
Date: Sat, 5 Dec 2026 17:48:08 +0800
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: Re: [PATCH v17 00/10] migrate ocfs2 DIO from buffer_head to iomap
To: sashiko-reviews@lists.linux.dev, Andrew Morton
 <akpm@linux-foundation.org>, Heming Zhao <heming.zhao@suse.com>,
 Christoph Hellwig <hch@lst.de>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>,
 "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>
References: <20261205081923.4097763-1-joseph.qi@linux.alibaba.com>
 <sashiko-outbox-251313@kernel.org>
In-Reply-To: <sashiko-outbox-251313@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/5/26 4:52 PM, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:
> 
> - Patches 1-4: no issues found.
> - Patch 5 ("ocfs2: record the fsync transaction when CoW makes c..."): 1
>   potential issue (1 Low)
> - Patch 6 ("ocfs2: rework the direct write context for multi-clu..."): 4
>   potential issues (1 Medium, 3 Low)
> - Patch 7 ("ocfs2: switch dio write path from buffer_head to iomap"): 7
>   potential issues (2 High, 4 Medium, 1 Low)

The 2 High findings are described in limitation: page_mkwrite and orphan-stranding.
And 1 Medium finding is the perf limitation.

1 Medium finding (kiocb_modified before validation) looks real. Will fix in v18.

> - Patch 8 ("ocfs2: keep sub-page overwrites of written blocks on..."): 5
>   potential issues (4 Medium, 1 Low)

2 Medium findings (dio_align check duplicated/late and subpage probe masks)
look real. Will fix in v18.


> - Patch 9 ("ocfs2: write the dio zeroed head/tail buffers out be..."): 5
>   potential issues (1 High, 3 Medium, 1 Low)

The 1 High finding seems false postive.

> - Patch 10 ("ocfs2: make buffered writes wait for in-flight direc..."):
>   2 potential issues (1 Medium, 1 Low)
> 
> Detailed reviews have been sent as separate replies to patches 5-10.
> 

Some others are cleanups.

Thanks,
Joesph
