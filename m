Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727597;
	b=KkWLc5UCjc8el5Me+ZDEjNLpVxtm1OJY/XDFM3W4J2HkEiNdLg5BCRmzGnkgvQmlLnxb
	 +45976yMSJ03VGuIfg0Tlsb+1/LfFJySVtX0v+FUW7/pzFULdw23Oae1RDlqzfAM3YXdD
	 W2mInKr1UmNdlUgnUFYaBVO5SjSnVoROfqckYCgS3H9JFHBVJzS/t+mssWYarp/6LKrLv
	 XyFyHx4oyAxBw8XWrqbL8tX/uRAM/u++4vjFk9dgqz4NgzILDxWPs7kER//qvurHbJMmf
	 n3LeZkzQN4LBirqZXE/Ff5Z7xjIX3JCnYVs9DqD243JqQZP3TGzElVSEfwFetxTQmXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727597;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QKf+vei9NMdznfMQZdyQNOG5viGStgl7/KyVLTId0Fk=;
	b=AFTc6LL8Wrix8OWKmf/DyYibMPt2wRfxyQjISIaEnhMzkLaY3QE8plkrbsprIGxow9yF
	 BCj5yTqBFnGhWj9ThmMAiVFO24AdiCH7aenoBnrTGj7QOHNNW/3WU+HvGRNMfhkxWclUu
	 KQHuFJDHSQjsJEXTuTKSceSDfPUT5MoqLgtfBj7YjzrrWrnXXjq368n7T3w4pRhwWMaB3
	 3CVfLKCy+7UKSU7J+V6NqBW6usteMVeAmXRRwp62ItBLEuwA7QuvpR7IxPwP17PeEFzLr
	 uLcLtPJhjzLpkB7qFIujG6YhGue7E1SFXVd/4ERxzU2CXlXxKTBSRHm3g/f4QU2cQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cryfsVHr;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75FB606A33F
	for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 00:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75FB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cryfsVHr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797727588; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=QKf+vei9NMdznfMQZdyQNOG5viGStgl7/KyVLTId0Fk=;
	b=cryfsVHr0XYishSUUbn2AAYiax5W+DpthkqWyZWyLwfduir7WRL9Z2I9wK6WwCLuQNNyIl7hxIuNdK6s7Lytc/A2yRY5ebZ7BGpK9FadVKQ67ZuAedU7L5nKzWr8PPxmc1AIjM+CPrME6YUFb3Vpk4e/qnmtUy/w2apj9nN/ToU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHhik-1_1797727586;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHhik-1_1797727586 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 08:46:26 +0800
Message-ID: <e634513d-01de-4f21-bb4f-cccf5c7aa9b8@linux.alibaba.com>
Date: Sun, 20 Dec 2026 08:46:25 +0800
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
Subject: Re: [PATCH] ocfs2/dlm: fix lock order inversion in
 dlm_reset_mleres_owner()
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev
References: <20261219235049.3714362-1-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261219235049.3714362-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/20/26 7:50 AM, Sasha Levin wrote:
> dlm_clean_master_list() calls dlm_reset_mleres_owner() with
> dlm->master_lock held, and the __dlm_lookup_lockres() there takes
> res->spinlock to test DLM_LOCK_RES_DROPPING_REF. The documented order,
> which dlm_master_request_handler() follows, is res->spinlock before
> dlm->master_lock. When a node dies during a lockres migration, lockdep on
> a node that holds the lockres can report a circular dependency, and then
> turns itself off:
> 
>   WARNING: possible circular locking dependency detected
>   o2hb-hb8/377 is trying to acquire lock:
>   (&res->spinlock){+.+.}-{3:3}, at: __dlm_lookup_lockres+0xb7/0x150
>   but task is already holding lock:
>   (&dlm->master_lock){+.+.}-{3:3}, at: dlm_clean_master_list+0x10a/0xbf0
> 
> Look the lockres up with __dlm_lookup_lockres_full(), which takes no
> lockres lock, and test DLM_LOCK_RES_DROPPING_REF after dropping
> dlm->master_lock. As before, a lockres with that flag set counts as not
> found and the walk goes on. Update the comment in
> dlm_clean_master_list(), which said that the walk restarts whenever a
> lockres is found.
> 
> Found with slockdep.
> 
> Fixes: ba2bf2185121 ("ocfs2_dlm: fix cluster-wide refcounting of lock resources")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/dlm/dlmmaster.c | 19 +++++++++++--------
>  1 file changed, 11 insertions(+), 8 deletions(-)
> 
> diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
> index ea48c013f7fbb..fee44769a9662 100644
> --- a/fs/ocfs2/dlm/dlmmaster.c
> +++ b/fs/ocfs2/dlm/dlmmaster.c
> @@ -3303,13 +3303,20 @@ static struct dlm_lock_resource *dlm_reset_mleres_owner(struct dlm_ctxt *dlm,
>  	struct dlm_lock_resource *res;
>  
>  	/* Find the lockres associated to the mle and set its owner to UNK */
> -	res = __dlm_lookup_lockres(dlm, mle->mname, mle->mnamelen,
> -				   mle->mnamehash);
> +	res = __dlm_lookup_lockres_full(dlm, mle->mname, mle->mnamelen,
> +					mle->mnamehash);
>  	if (res) {
>  		spin_unlock(&dlm->master_lock);
>  
> -		/* move lockres onto recovery list */
>  		spin_lock(&res->spinlock);
> +		if (res->state & DLM_LOCK_RES_DROPPING_REF) {
> +			spin_unlock(&res->spinlock);
> +			dlm_lockres_put(res);
> +			spin_lock(&dlm->master_lock);
> +			return NULL;
> +		}
> +
> +		/* move lockres onto recovery list */
>  		dlm_set_lockres_owner(dlm, res, DLM_LOCK_RES_OWNER_UNKNOWN);
>  		dlm_move_lockres_to_recovery_list(dlm, res);
>  		spin_unlock(&res->spinlock);
> @@ -3436,11 +3443,7 @@ void dlm_clean_master_list(struct dlm_ctxt *dlm, u8 dead_node)
>  			     "%u to %u!\n", dlm->name, dead_node, mle->master,
>  			     mle->new_master);
>  
> -			/* If we find a lockres associated with the mle, we've
> -			 * hit this rare case that messes up our lock ordering.
> -			 * If so, we need to drop the master lock so that we can
> -			 * take the lockres lock, meaning that we will have to
> -			 * restart from the head of list. */
> +			/* if a lockres was reset, the mle has been put */
>  			res = dlm_reset_mleres_owner(dlm, mle);
>  			if (res)
>  				/* restart */

