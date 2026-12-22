Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939444;
	b=dlDmCDaIoSeVMYrrAfFYvEI93Bjsgqy2tsoHeZ1+F42obNS93ExAWqSk/lsBNwPwXK4x
	 G8kHBiN4GB98bchSErSNzxxAcJNIjyzFo47yHCDV784wVGmhlQIlkNc+0ZGJXCMnCUNsS
	 8XvmI5nIci9ydZyoTiIw1gHFgKxfelneY6CUMyFU1VX8KGXdH+zWuY1ifJSLHABN9Ewdi
	 5xIbK/IMe5yakiuF/ePgZ4OVBiakrHQVwmGbckG+Hdr5H3WyLDZDTzrPUi1rJkWrrxr6O
	 HzBd9O3h4mX5bwr+KxrZ7oEm+6W3SEC1+7AiRwnkLy48/Haomm0KxXIc+i9RVufHawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939444;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EK3rCqNd0izGvPic8+bGT7faL7eLF6CdZaYwrbyjyK4=;
	b=zoaOYhbZSlea9jqzcvG1cS8+dzbJt1ZvuxZWKqdkiUnc6dFwFAtxgNcHRRhuavb+8rM9
	 L11E5FDIHtnIGbfjlwWxSWV4DyDhLCY2Gk1mnaHrxBcfAvih4sGUBzaCX2fc6O0JpeWsz
	 iYuMIsSuVcpOMttRYGUdzLMKcHKlKGTDwPlx0+10jmWcguPRNL41Ly6mi1iRyWmdOnJaJ
	 bgzZ1L2uplQgdR4r7GvLx6sGVCri58bPMPKfdTratwD0QCE0llwgNCj2FVe69T0laGTy1
	 TpBzovU/eFs+OjeBafqrbCJW9Av/8DnZp2N4qFYm8hTApZBcF1F7Vd5XO2jCkZF5tiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=msMEIyYl;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0254606A6AD;
	Tue, 22 Dec 2026 11:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0254606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=msMEIyYl
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797939427; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=EK3rCqNd0izGvPic8+bGT7faL7eLF6CdZaYwrbyjyK4=;
	b=msMEIyYlD12GaqkyIitmivMX578ykLBK2JuAd0uilNqZ0GrVuAv8IF0h5smj3QxVhB+lM8BPnDnlE7ULmeIbj8atZ3ikvRvd+lkysETyJw3zJX2Q1rGsKWzqMdwUDSiiQwNOeR/O9FTlD8uzVEFnMja9WgFNnELOBINjz0E+oz0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XI4rdoA_1797939425;
Received: from 30.221.151.54(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XI4rdoA_1797939425 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 19:37:05 +0800
Message-ID: <d984c71c-4edd-4005-8c5e-eae1b90dfd25@linux.alibaba.com>
Date: Tue, 22 Dec 2026 19:37:03 +0800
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
Subject: Re: [PATCH 1/2] ocfs2/dlm: do not leave a BLOCK MLE hashed without
 its reference
To: sashiko-reviews@lists.linux.dev, Sasha Levin <sashal@kernel.org>
Cc: ocfs2-devel@lists.linux.dev, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>
References: <20261221132041.1884170-1-sashal@kernel.org>
 <sashiko-outbox-281726@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-281726@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/21/26 9:40 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ocfs2/dlm: stale mle_cur_count when dlm_clean_block_mle()
>   mutates mle->type
> --
> 
> commit e0f29e04a8a59e48b5b25913da9420e27be020cd
> Author: Sasha Levin <sashal@kernel.org>
> 
> ocfs2/dlm: do not leave a BLOCK MLE hashed without its reference
> 
> When the expected master of a DLM_MLE_BLOCK entry dies,
> dlm_clean_block_mle() now unhashes and detaches the entry only when
> nobody is waiting on it, and otherwise converts it to DLM_MLE_MASTER
> while keeping heartbeat events attached.
> 
>> diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
>> index ea48c013f7fbb..b8ab8613c0a08 100644
>> --- a/fs/ocfs2/dlm/dlmmaster.c
>> +++ b/fs/ocfs2/dlm/dlmmaster.c
>> @@ -3354,17 +3354,24 @@ static void dlm_clean_block_mle(struct dlm_ctxt *dlm,
>>  		     "master\n", dead_node);
>>  		spin_unlock(&mle->spinlock);
>>  	} else {
>> -		/* Must drop the refcount by one since the assert_master will
>> -		 * never arrive. This may result in the mle being unlinked and
>> -		 * freed, but there may still be a process waiting in the
>> -		 * dlmlock path which is fine. */
>> +		/*
>> +		 * The base ref of a BLOCK mle belongs to the assert_master
>> +		 * of the expected master, which will never arrive. Drop it
>> +		 * together with the BLOCK entry. A local waiter keeps the
>> +		 * mle as a MASTER mle, still attached to heartbeat events so
>> +		 * that it sees the node down and restarts mastery.
>> +		 */
>>  		mlog(0, "node %u was expected master\n", dead_node);
>> +		if (mle->inuse)
>> +			mle->type = DLM_MLE_MASTER;
> 
> [Severity: Low]
> Does changing mle->type to DLM_MLE_MASTER here leave
> dlm->mle_cur_count[] out of sync?
> 
> dlm_init_mle() increments dlm->mle_cur_count[DLM_MLE_BLOCK], while
> dlm_mle_release() decrements dlm->mle_cur_count[mle->type].  Each
> conversion therefore leaves the Blocking count inflated by one and
> drives the Mastery count negative in debugfs dlm_state.
> 
> Decrementing dlm->mle_cur_count[DLM_MLE_BLOCK] and incrementing
> dlm->mle_cur_count[DLM_MLE_MASTER] here would keep the counters
> balanced.
> 

It looks real, though purely a debugfs-stat imbalance and no functional
impact.

It seems we'd do it something like:

if (mle->inuse) {
	mle->type = DLM_MLE_MASTER;
	atomic_dec(&dlm->mle_cur_count[DLM_MLE_BLOCK]);
	atomic_inc(&dlm->mle_cur_count[DLM_MLE_MASTER]);
}

And dlm_restart_lock_mastery() also does this without adjusting the
counters. I'll address it later in a separate fix.

Thanks,
Joseph
