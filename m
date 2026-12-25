Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162822;
	b=lCjvaYKt2yJLBqYHFFrNsNdBd1jWosr1qgkhatjZWmuRimJWxJcq4cTZeJ4YuItb7V7K
	 95StIMsuYuvD5z+tRtWfDap/J2RfeWYmJ7sNkmwUPp36F/QJfKZj7WWCVZmCpJ7iqm9xU
	 TxPt5IECNw3eLm29goUqxrCB25/ZH3gBQHSfSXKXTBMwDYSxqNXUFPHcbWt3WBwR+TTLa
	 qB1uDOyQ7sCfwyEHi8X864WGU49njaBOOzbBGr6NqjRHB3bId8YliMAUGz48+xywfMwvA
	 3XDTRKwky7Iq1UZimEia9tlu/9IwbkWlkJ2cqBW+FTqkyCeC3ZKyU/yLlbeO9WQ7ZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162822;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ULWA33qgabbPPYEGp8RZQPBvUVPIYg8EklmFyu71exs=;
	b=Qb0PxNDUPxI+nqYT/l9W74sgWSohwUKUOFOehQ2kXVm1BFzeKzaKeQA9NLN+q4LqCuAf
	 YKrDkLoISJvSyycGHCNQ7ag0W7VM9q9ymo6NDIKxzOBastjkRUf9VBkdlwLXTUZ+mNKxL
	 nL4mtEHw36acq3b/pzP1A6ok2fIfAzh8a2vSISV9kSdlyRWaIcx6v6p67m4QPScMCGLTj
	 q4YsEhy3Pa7UvMMttLc286T/9Q0Y+ga0qe5eKFw+p+Bro03l1hIvTZBBPOtqOEmoW8vQG
	 G3TUEMjVDiei7W5YNgq7zuvsruaOQKLsO6RuFl+VuiHFVoXcbyNZQHlDHIMhoXt4Agg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GsdqqH41;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD14606A31F
	for <ocfs2-devel@lists.linux.dev>; Fri, 25 Dec 2026 01:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GsdqqH41
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798162819; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ULWA33qgabbPPYEGp8RZQPBvUVPIYg8EklmFyu71exs=;
	b=GsdqqH41X6KdAIPmhY7JVRuoWs5m1iRlGxmxt4BD1ciQOkMa03B5eldL22GMxp1xpUOVC0uKE0E+ArQCsObW28bajLqWNa1w82A9bT3uf1bzcU4AXE9Z4vg/yTpDwBDUuYNLV3cH7//+/8s1b0gkmR5rfqe7djkp4RDlcApU4vM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R291e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIYQr96_1798162817;
Received: from 30.221.145.99(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XIYQr96_1798162817 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 09:40:17 +0800
Message-ID: <7d8e253e-6ff0-4306-b783-ad6077e7ae3d@linux.alibaba.com>
Date: Fri, 25 Dec 2026 09:40:16 +0800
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
Subject: Re: [PATCH] ocfs2: return an error for invalid migration flags
To: Shawn Shao <shawnq1@163.com>, mark@fasheh.com, jlbec@evilplan.org
Cc: heming.zhao@suse.com, ocfs2-devel@lists.linux.dev
References: <20261224234545.2358155-1-shawnq1@163.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261224234545.2358155-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/25/26 7:45 AM, Shawn Shao wrote:
> dlm_mig_lockres_handler() uses BUG_ON() when a migration message
> has neither the recovery nor migration flag, and when an unknown master is
> not marked for recovery. Invalid cluster messages must not crash the kernel.
> 
> Return -EINVAL for these malformed flag combinations and release the DLM
> reference before returning.
> 
> Fixes: 6714d8e86bf4 ("OCFS2: The Second Oracle Cluster Filesystem")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested: QEMU/KUnit direct-handler tests: both malformed flag cases trigger BUG_ON() on the unmodified kernel; with this change both return -EINVAL and the tests pass (2/2).

How do you construct the mailformed dlm message?
OCFS2 is always deployed in a trusted network (or this is the only use case).
So I don't think it can be triggered except a code BUG.

Thanks,
Joseph

> Patch and validation summary: https://gist.github.com/shaos26/77bd2f7f97544c1564f64df30102fdef
> 
> fs/ocfs2/dlm/dlmrecovery.c |   14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
> index 7d519e31fcf17..e4292345d8e57 100644
> --- a/fs/ocfs2/dlm/dlmrecovery.c
> +++ b/fs/ocfs2/dlm/dlmrecovery.c
> @@ -1375,12 +1375,22 @@ int dlm_mig_lockres_handler(struct o2net_msg *msg, u32 len, void *data,
>  		return -EINVAL;
>  	}
>  
> -	BUG_ON(!(mres->flags & (DLM_MRES_RECOVERY|DLM_MRES_MIGRATION)));
> +	if (!(mres->flags & (DLM_MRES_RECOVERY | DLM_MRES_MIGRATION))) {
> +		mlog(ML_ERROR, "invalid lockres migration flags 0x%x from %u\n",
> +		     mres->flags, mres->master);
> +		dlm_put(dlm);
> +		return -EINVAL;
> +	}
>  
>  	real_master = mres->master;
>  	if (real_master == DLM_LOCK_RES_OWNER_UNKNOWN) {
>  		/* cannot migrate a lockres with no master */
> -		BUG_ON(!(mres->flags & DLM_MRES_RECOVERY));
> +		if (!(mres->flags & DLM_MRES_RECOVERY)) {
> +			mlog(ML_ERROR,
> +			     "lockres without a master must be in recovery\n");
> +			dlm_put(dlm);
> +			return -EINVAL;
> +		}
>  	}
>  
>  	mlog(0, "%s message received from node %u\n",

