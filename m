Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941489;
	b=JpLBcKqgJDhuJ8gal/d2FLUbXw1tfk/CrWXvSi5Q/20rgFE5jzx4ReRS3HAbU+Iv12bn
	 G+R+CkrKOZN4JZGc55LYQ+S0yiMHN2QIoncw5olwJ3V8h3rHEIV8KP8lIfzsluM3DH2V7
	 mq/Yftd4YyaKx7/DzWG/QGShMgpfB3VQQxjPknxKmm9zpgR8KpiqlQp6p3yUuXMyAmxoj
	 LJsOzo5M4TPs2uxRmU9eah2nRVNH6hpWSCikK+xG35GssSdK5m+x20vWwKbFk0qpz315g
	 K6teoQZTS9Kzip9rAdRbB7/oNDUEIdBxMuyxIl22KuWuB9g3x95xhh5kOPm0vyGQKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941489;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zcy3A0hwyIOUX+R2xeCBzAdNUnOHaC5r1X9gVkaE2iE=;
	b=TjQMC3HUW4vw+8lcxrQ1ZcC1SwWAlhyav4Ri7oIb5N8hp6cgrAkZTRxLERAsjAY0B4cB
	 r+z7nKiptMOwvAHULMISzQE9HIV2WHdxHL9YMRr89UJ/SxTpv4AkKEF2LjhQU1a2BxP4e
	 OmcSHtwe6H82BmS/FJsk+2oja5LOH1rDpmrnnAfqCbg8GVAJ0lgBY8hmDGCFK2EvxWWFx
	 4jeabVHW8GJ2U07vl0EkWpCFeknkXxj4TM/mlgZTP4aCI9H91yji4mX2P/3YmAKblnjql
	 5/rxFbt8394Rp9FmKBf7wGlkt07/4fmYxHipnWR1D2eaolO6kanZIJJ4kJPq5DKQJXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YlF7XsFf;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A73606A31A
	for <ocfs2-devel@lists.linux.dev>; Tue, 22 Dec 2026 12:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YlF7XsFf
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797941478; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=zcy3A0hwyIOUX+R2xeCBzAdNUnOHaC5r1X9gVkaE2iE=;
	b=YlF7XsFfLMP/KW7cHupA6W1lyNlouPWcFQeCehiJFjhFZbBu+R73mjV1CFwALzpllGWp7wgrar9pj+rCly7zm0OjJ7Qt6S9JePbVEE47njeqPkBZixPoV7Vu1o4B8IgFZaPRtHKyjLmMSTk8AzyP0sve8Q+hchGYgkSk9oi4ElA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XI59SUd_1797941476;
Received: from 30.221.151.54(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XI59SUd_1797941476 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 20:11:17 +0800
Message-ID: <d6642d3f-63db-425b-b08b-ddc68e4afce5@linux.alibaba.com>
Date: Tue, 22 Dec 2026 20:11:15 +0800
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
Subject: Re: [PATCH] ocfs2/dlm: move the MLE count when a BLOCK MLE becomes a
 MASTER MLE
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev
References: <20261222103021.2405353-1-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261222103021.2405353-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/22/26 6:30 PM, Sasha Levin wrote:
> When a DLM_MLE_BLOCK entry becomes a DLM_MLE_MASTER entry, debugfs
> dlm_state keeps counting it under Blocking. After its release Blocking
> stays one too high and Mastery one too low, so a domain with no entries
> left can show a negative Mastery count. dlm_clean_block_mle() makes
> this conversion when the expected master of a name dies while a local
> task waits on it, and dlm_restart_lock_mastery() makes it too.
> 
> dlm_init_mle() counts an entry in dlm->mle_cur_count[] under its type
> and dlm_mle_release() removes it under the type it has then, but
> neither conversion moves the count. Move it where the type changes, in
> one helper used at both places. The helper leaves an entry that is
> already a MASTER entry alone, since the waiter of an entry converted by
> dlm_clean_block_mle() can still reach the conversion in
> dlm_restart_lock_mastery().
> 
> Found while reviewing a fix for a report from slockdep.
> 
> Fixes: 2041d8fdcec7 ("ocfs2/dlm: Track number of mles")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

BTW, this depends on "ocfs2/dlm: do not leave a BLOCK MLE hashed
without its reference", but since that patch also carries a Fixes
tag, so I don't think it will be a problem when backporting to a
stable version.

> ---
> This applies on top of the series "[PATCH 1/2] ocfs2/dlm: do not leave
> a BLOCK MLE hashed without its reference" and "[PATCH 2/2] ocfs2/dlm:
> do not lose a node death to a quick rejoin" of 2026-12-21, and
> addresses the review comment on 1/2 about these counters:
> https://lore.kernel.org/all/20261221132041.1884170-1-sashal@kernel.org/
> 
>  fs/ocfs2/dlm/dlmmaster.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
> index ea2bbe2256d17..80cd1fed4df11 100644
> --- a/fs/ocfs2/dlm/dlmmaster.c
> +++ b/fs/ocfs2/dlm/dlmmaster.c
> @@ -1216,6 +1216,17 @@ static void dlm_mle_reset_votes(struct dlm_ctxt *dlm,
>  		set_bit(dlm->node_num, mle->maybe_map);
>  }
>  
> +static void dlm_mle_block_to_master(struct dlm_ctxt *dlm,
> +				    struct dlm_master_list_entry *mle)
> +{
> +	if (mle->type != DLM_MLE_BLOCK)
> +		return;
> +
> +	atomic_dec(&dlm->mle_cur_count[DLM_MLE_BLOCK]);
> +	atomic_inc(&dlm->mle_cur_count[DLM_MLE_MASTER]);
> +	mle->type = DLM_MLE_MASTER;
> +}
> +
>  static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
>  				    struct dlm_lock_resource *res,
>  				    struct dlm_master_list_entry *mle,
> @@ -1282,7 +1293,7 @@ static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
>  						     dlm->name,
>  						     res->lockname.len,
>  						     res->lockname.name);
> -						mle->type = DLM_MLE_MASTER;
> +						dlm_mle_block_to_master(dlm, mle);
>  						mle->mleres = res;
>  					}
>  				}
> @@ -3383,7 +3394,7 @@ static void dlm_clean_block_mle(struct dlm_ctxt *dlm,
>  		 */
>  		mlog(0, "node %u was expected master\n", dead_node);
>  		if (mle->inuse)
> -			mle->type = DLM_MLE_MASTER;
> +			dlm_mle_block_to_master(dlm, mle);
>  		atomic_set(&mle->woken, 1);
>  		spin_unlock(&mle->spinlock);
>  		wake_up(&mle->wq);

