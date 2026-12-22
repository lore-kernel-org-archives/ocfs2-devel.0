Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940805;
	b=zFc49dB+Mp8lXKGGMaM+ATa7PutRXthlstVMMeD+fvbl3hk2gfewA9tbinSndagzmdqf
	 QO3iHn97Bvz/nZBWqkgzF5aGS3ItGeWa4DbkNb9xiXxlmKWi87/i3t0i2lTrO8u3B5n9L
	 plR4B9ib5U0sV7gPW2Gyw8IAUuWmT5i7A3ipmG5JMVAyxhZ+1nIWS1xVcAlq9bvmhbPux
	 elV/YcK1+YNITM8fe3nHdse9W+su78LPrVte5ViGJriuLMfkJ9uxvfCcjRsumNiCxnOMn
	 56f51fwH0P5/um7GALGuxvKOfO6452//Ya9VXbm7/hwhmERKXGa8qMyulte21Oza5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940805;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eUSLsRvtMjmIqcCTAVquQ6kM9zq5V+Zu0U/hzUt5424=;
	b=nmvGHrb9HjRk/FB5+d2M7Ux+4CboRU1un0MH8Ns2lsLJUhQEfDeP2BvvTTAE932Zc+31
	 /j8p/QhdBwI2+LRyk5E15afmm0AMqPeQr5iUiMSktH4sU2Sdr+aZ0Gb2WCzoULSfPsxmd
	 Qh5kBEyPhN0L9IVfMwc5eqYmjl9yCPeQY0Kql4D4C6pCWmzJspMrFMiW35H5FPAh+Rfn8
	 1SyX/n31THnpIJnpQjl2aWtcbMvYB6mGQJC6XCyKW2wvM5t+2BrLGYsnEaG9CrjJl94b2
	 e/UKMQB9rAYNGH2PBUL4eDPFQRSvKwiiW/G81LAmgh8guiQ2dVXehpI6Du3+xWhjSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GwAr2RBD;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FBB606A698
	for <ocfs2-devel@lists.linux.dev>; Tue, 22 Dec 2026 12:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FBB606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GwAr2RBD
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797940794; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=eUSLsRvtMjmIqcCTAVquQ6kM9zq5V+Zu0U/hzUt5424=;
	b=GwAr2RBD6KHpq7Eu5SYH6UagTumGKYUHFM+d7fx/t5PnGRcJwOd0xA/fS3pDcLhLLB+mmKRWR2qLduSEPW/jNVbPZBi91h48DFu8qqW9t1aHxLh/C72koUx9yX5gJB6RF5uAWScqSlFAG28OIlCDq8XJ3RoshePZiHMBV+C47yM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XI5DBE8_1797940793;
Received: from 30.221.151.54(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XI5DBE8_1797940793 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 19:59:54 +0800
Message-ID: <3b20affa-a4a3-416e-8fe8-da42a03a3297@linux.alibaba.com>
Date: Tue, 22 Dec 2026 19:59:53 +0800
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
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev
References: <20261221132041.1884170-1-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261221132041.1884170-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/21/26 9:20 PM, Sasha Levin wrote:
> When the node expected to master a lock name dies while a local task
> waits for that mastery in dlm_get_lock_resource(), the task hangs,
> unkillable, and when any node later masters the name the MLE is freed
> under it:
> 
>   BUG: KASAN: slab-use-after-free in dlm_get_lock_resource+0x2d61/0x3370
>   Read of size 8 at addr ff1100001798c520 by task python3/441
>    dlm_get_lock_resource+0x2d61/0x3370
>    dlmlock+0x5e8/0x1d70
>   Freed by task 441:
>    __dlm_put_mle+0x3c7/0x5c0
>    dlm_get_lock_resource+0x2d34/0x3370
>   kernel BUG at fs/ocfs2/dlm/dlmmaster.c:224!
> 
> A BLOCK MLE holds a base reference for the assert_master of the node it
> waits on. When that node dies, dlm_clean_block_mle() drops the reference
> but leaves the MLE hashed as a BLOCK MLE, so a restarted
> dlm_clean_master_list() walk or a later assert_master drops it again. It
> also detaches the MLE from heartbeat events before the node down is
> reported, so the waiter never restarts mastery.
> 
> Drop the base reference together with the BLOCK entry: unhash the MLE if
> nobody waits on it, otherwise turn it into a MASTER MLE that stays
> attached to heartbeat events, so the waiter restarts mastery among the
> live nodes.
> 
> Found while reading the code around a lockdep report from slockdep.
> 
> Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Just notice that you fix the mle_cur_count imbalance in a separate patch:
ocfs2/dlm: move the MLE count when a BLOCK MLE becomes a MASTER MLE

So it looks fine now.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
> Based on mm-nonmm-unstable, on top of "ocfs2/dlm: fix lock order inversion in
> dlm_reset_mleres_owner()". Both patches also apply without it and on mainline.
> 
>  fs/ocfs2/dlm/dlmmaster.c | 19 +++++++++++++------
>  1 file changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
> index fee44769a9662..ca2df6a8e4eab 100644
> --- a/fs/ocfs2/dlm/dlmmaster.c
> +++ b/fs/ocfs2/dlm/dlmmaster.c
> @@ -3361,17 +3361,24 @@ static void dlm_clean_block_mle(struct dlm_ctxt *dlm,
>  		     "master\n", dead_node);
>  		spin_unlock(&mle->spinlock);
>  	} else {
> -		/* Must drop the refcount by one since the assert_master will
> -		 * never arrive. This may result in the mle being unlinked and
> -		 * freed, but there may still be a process waiting in the
> -		 * dlmlock path which is fine. */
> +		/*
> +		 * The base ref of a BLOCK mle belongs to the assert_master
> +		 * of the expected master, which will never arrive. Drop it
> +		 * together with the BLOCK entry. A local waiter keeps the
> +		 * mle as a MASTER mle, still attached to heartbeat events so
> +		 * that it sees the node down and restarts mastery.
> +		 */
>  		mlog(0, "node %u was expected master\n", dead_node);
> +		if (mle->inuse)
> +			mle->type = DLM_MLE_MASTER;
>  		atomic_set(&mle->woken, 1);
>  		spin_unlock(&mle->spinlock);
>  		wake_up(&mle->wq);
>  
> -		/* Do not need events any longer, so detach from heartbeat */
> -		__dlm_mle_detach_hb_events(dlm, mle);
> +		if (!mle->inuse) {
> +			__dlm_unlink_mle(dlm, mle);
> +			__dlm_mle_detach_hb_events(dlm, mle);
> +		}
>  		__dlm_put_mle(mle);
>  	}
>  }

