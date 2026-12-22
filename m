Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940831;
	b=Ocofxs0E3Ob+BCzllHtMAquvurlO8qhAmeCQcEEXij/px/4DhV0s/Nu7VKg2inNU0Jju
	 OLweTw8nyt7bmC6orAIExVUFm73yWQIbYg9odGOIH3U0krjqjWiOdAT6sIQaA431UeLWv
	 2eS367zw4cLaLzmKKXYsmytDLLWOE9ZXxKQqjQ0clNigzmmHx4Q1/I8KWBURsx4ltT/Hs
	 nCKuIJ1xkXAMtd1ZEmHcIFKEWKnjbYDCh5S2UJWSwG77i3Iit1UvTs2hSmgqgLzjDC2Bk
	 Q6bSqtTA177SPJdw1OXmnsV/Pu/X+igAuSNK+SBzanGQlX9HBNmJ+PMiqhw/tvuumQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940831;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=m4RnRbuu0a26Yt/4gvxgOEMrGMCfzNvoeehHPluvJOU=;
	b=DIYt2oTLKEID2/xfyBqgTi3RFFrYb2oNwCIOtAWWLDK4ZiktVlfq6MEJ/tQpsXqGyObg
	 lfoc5f4Hhjzoh5WkZ19rxW+BzUVI5U6ZG1JU350GsOjPvkDVXg1BYMBEG/vkp6dA0nR8A
	 0iwtSfsLcrdsmKX5d0Nz8PYHIKH0j/d7fOAPcaDsOzbhwGp8oW+IyexucVyc8iRFTXppD
	 hfD1c46V17or/OxEUPX1uMyEQzKPhpTMnVaCZhwfzhANWMiC0LlImeLeEDr8xhSf2ELR/
	 d1ZhzimTU5yWZBY2gbKRvLk+Q0PEZg4KUpEXsGAt20XWw3iAz4DlgaMdcixnWh8Xsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="rYji/HxK";
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3141606A336
	for <ocfs2-devel@lists.linux.dev>; Tue, 22 Dec 2026 12:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3141606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rYji/HxK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797940826; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=m4RnRbuu0a26Yt/4gvxgOEMrGMCfzNvoeehHPluvJOU=;
	b=rYji/HxKinPiWPfzKN6QTeTugi2TerQ8L0fjj+wZMkIbETB2LqGMT7cLb3tWHaxJfN0+XwLnC3RYvz8a2qJUYXsHW5+S1f309WnGdMuAELikFrwPwLccP/hmkeIvzsCxrPp60YVfI5d+4VRkgoCf/A4IkMXvHqHxCZT4/5b0/Iw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XI5Nn8e_1797940825;
Received: from 30.221.151.54(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XI5Nn8e_1797940825 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 20:00:26 +0800
Message-ID: <ba25d040-9cef-46cb-ac94-b9fb37effa93@linux.alibaba.com>
Date: Tue, 22 Dec 2026 20:00:25 +0800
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
Subject: Re: [PATCH 2/2] ocfs2/dlm: do not lose a node death to a quick rejoin
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev
References: <20261221132041.1884170-1-sashal@kernel.org>
 <20261221132041.1884170-2-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261221132041.1884170-2-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/21/26 9:20 PM, Sasha Levin wrote:
> On an o2cb cluster, a task mastering a lock resource can hang in D
> state when a node it waits for dies and joins the domain again between
> two of the task's rechecks, which are up to five seconds apart. Now
> that a BLOCK MLE whose expected master dies becomes a MASTER MLE,
> so can a task that was blocked on that master. A later request for
> the same name from a higher-numbered node, which can be the restarted
> node, then hangs behind it, and both can stay stuck indefinitely.
> 
> dlm_wait_for_lock_mastery() notices a node death only because the dead
> node is missing from the MLE's node_map but still in its vote_map. The
> join sets the node_map bit again, so a death and a join between two
> rechecks leave both maps equal, and the waiter keeps waiting for a
> response or an assert that may never come.
> 
> Record in a MASTER MLE that a node left its node_map, which a join
> does not undo, and have a waiter with no master yet restart mastery
> with the reset it already does for a node that went down.
> 
> Found while reviewing a fix for a report from slockdep.
> 
> Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/dlm/dlmcommon.h |  1 +
>  fs/ocfs2/dlm/dlmmaster.c | 35 ++++++++++++++++++++++++-----------
>  2 files changed, 25 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/ocfs2/dlm/dlmcommon.h b/fs/ocfs2/dlm/dlmcommon.h
> index 58b28dfa8d34e..6429f561ca5f9 100644
> --- a/fs/ocfs2/dlm/dlmcommon.h
> +++ b/fs/ocfs2/dlm/dlmcommon.h
> @@ -51,6 +51,7 @@ struct dlm_master_list_entry {
>  	unsigned long node_map[BITS_TO_LONGS(O2NM_MAX_NODES)];
>  	u8 master;
>  	u8 new_master;
> +	u8 node_gone;
>  	enum dlm_mle_type type;
>  	struct o2hb_callback_func mle_hb_up;
>  	struct o2hb_callback_func mle_hb_down;
> diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
> index ca2df6a8e4eab..ea2bbe2256d17 100644
> --- a/fs/ocfs2/dlm/dlmmaster.c
> +++ b/fs/ocfs2/dlm/dlmmaster.c
> @@ -266,6 +266,7 @@ static void dlm_init_mle(struct dlm_master_list_entry *mle,
>  	bitmap_zero(mle->response_map, O2NM_MAX_NODES);
>  	mle->master = O2NM_MAX_NODES;
>  	mle->new_master = O2NM_MAX_NODES;
> +	mle->node_gone = 0;
>  	mle->inuse = 0;
>  
>  	BUG_ON(mle->type != DLM_MLE_BLOCK &&
> @@ -361,10 +362,13 @@ static void dlm_mle_node_down(struct dlm_ctxt *dlm,
>  {
>  	spin_lock(&mle->spinlock);
>  
> -	if (!test_bit(idx, mle->node_map))
> +	if (!test_bit(idx, mle->node_map)) {
>  		mlog(0, "node %u already removed from nodemap!\n", idx);
> -	else
> +	} else {
>  		clear_bit(idx, mle->node_map);
> +		if (mle->type == DLM_MLE_MASTER)
> +			mle->node_gone = 1;
> +	}
>  
>  	spin_unlock(&mle->spinlock);
>  }
> @@ -1036,7 +1040,8 @@ static int dlm_wait_for_lock_mastery(struct dlm_ctxt *dlm,
>  	spin_lock(&mle->spinlock);
>  	m = mle->master;
>  	map_changed = !bitmap_equal(mle->vote_map, mle->node_map,
> -				    O2NM_MAX_NODES);
> +				    O2NM_MAX_NODES) ||
> +		      (mle->node_gone && m == O2NM_MAX_NODES);
>  	voting_done = bitmap_equal(mle->vote_map, mle->response_map,
>  				   O2NM_MAX_NODES);
>  
> @@ -1201,6 +1206,15 @@ static int dlm_bitmap_diff_iter_next(struct dlm_bitmap_diff_iter *iter,
>  	return bit;
>  }
>  
> +static void dlm_mle_reset_votes(struct dlm_ctxt *dlm,
> +				struct dlm_master_list_entry *mle)
> +{
> +	bitmap_zero(mle->maybe_map, O2NM_MAX_NODES);
> +	bitmap_zero(mle->response_map, O2NM_MAX_NODES);
> +	bitmap_copy(mle->vote_map, mle->node_map, O2NM_MAX_NODES);
> +	if (mle->type != DLM_MLE_BLOCK)
> +		set_bit(dlm->node_num, mle->maybe_map);
> +}
>  
>  static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
>  				    struct dlm_lock_resource *res,
> @@ -1276,18 +1290,17 @@ static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
>  
>  			/* now blank out everything, as if we had never
>  			 * contacted anyone */
> -			bitmap_zero(mle->maybe_map, O2NM_MAX_NODES);
> -			bitmap_zero(mle->response_map, O2NM_MAX_NODES);
> -			/* reset the vote_map to the current node_map */
> -			bitmap_copy(mle->vote_map, mle->node_map,
> -				    O2NM_MAX_NODES);
> -			/* put myself into the maybe map */
> -			if (mle->type != DLM_MLE_BLOCK)
> -				set_bit(dlm->node_num, mle->maybe_map);
> +			dlm_mle_reset_votes(dlm, mle);
>  		}
>  		ret = -EAGAIN;
>  		node = dlm_bitmap_diff_iter_next(&bdi, &sc);
>  	}
> +
> +	if (mle->node_gone) {
> +		mle->node_gone = 0;
> +		dlm_mle_reset_votes(dlm, mle);
> +		ret = -EAGAIN;
> +	}
>  	return ret;
>  }
>  

