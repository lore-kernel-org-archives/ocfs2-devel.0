Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011454;
	b=GRjGh3x8i9A+7oo0IxrZckYE8S7gcfY4L0U67AIFFdtlFBwPk5D43ZBPLX0ch2ZpZaOl
	 YFbLQ0CFg7CDdaQQOgdtMrNV71/PiD1aRVHeRR5vfxPEgg3oGOxaieeltQcpXuPSyW/Fx
	 00su410R13inYNVPsgi1Mb63jbhzr19+tqKjCeO8N1qDTG4p9BWHJ7KlaVUEQaHZK/FAs
	 ij/OgFjznUDyGaEKiYM8sU6X0DMx+GZRFvRy45m+Ve35nTzh2VNEX83jZ0wB/NwPNZdGp
	 +KCmfBTdX+/Ia0ATWoP61RrUdgveacI9AySUAQzZq6MKGyJPZxUQLMwsX3IakRFfHwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011454;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ojn6Kko1dSWVnYGjX7cO8OZuW6E047akorW1C9nxuxs=;
	b=tORO/UqR7Nkk0QZXHi2puH5wD75ZTD/zRqYTvR3QFxGt/UbikkPdYuPNDNY1v09vR4NE
	 Cv4rhDqxnoK3FHMktDvsfExed0qJcbHnjPrQNrr1fZz9DTbe2EWtfIVs0Jg5p1zPo+Ar4
	 qmNb/XA6tYFpdPEP8BFqRImr6wfo+zmOn2xrksh/rtXnkxSzwJY1WVu/cVYKdV84XOXj8
	 j/fYrNY30Pr4G4wM2Cg5xRSa9cUzqbrD+3k+us3cDOsl7GtAfecDXYqh1x8q0reyl3pnt
	 6j1wABayThULWvo6ALDQYKns1JbbQmtNxm4D24vYpKVu+0Kx+T0KHIpPFwXVa5Qv0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="A/oBNCkP";
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CA8606A31A
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 07:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=A/oBNCkP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011439; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Ojn6Kko1dSWVnYGjX7cO8OZuW6E047akorW1C9nxuxs=;
	b=A/oBNCkPHoehd1fARHu4dRN2bmsDj5HHw+ir074Doc33FhYjp/f55soTdJZ/01o82VzFwP36/MtO081l+8R/oNNq/vBKOkaD7DCYgCRmcPHhRaMYpO4J+kC/QcLB/mnqWe1f9dwtmsSHI1ePskhGtU+UIHhiNnq3bHydu3j7Bk0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R481e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XIEaTok_1798011438;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XIEaTok_1798011438 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:37:19 +0800
Message-ID: <e99e924c-f8bf-483c-a3b6-7e46587c9708@linux.alibaba.com>
Date: Wed, 23 Dec 2026 15:37:18 +0800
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
Subject: Re: [PATCH] ocfs2/dlm: do not grant a new lock twice when its master
 dies
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev
References: <20261222103019.2405322-1-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261222103019.2405322-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/22/26 6:30 PM, Sasha Levin wrote:
> When the master of an o2dlm lock resource dies right after granting a
> new lock to another node, that node can get two ASTs for one dlmlock()
> call. ocfs2_dlmfs then hits the BUG in user_ast() and ocfs2 can hit the
> BUG() in ocfs2_locking_ast(), so the surviving node oopses as well.
> 
> The master queues the AST of a lock it grants at once before it sends
> the CREATE reply, and the two are sent by different threads, so the AST
> can arrive first. If the master then dies before the reply goes out,
> dlm_proxy_ast_handler() has already moved the lock to the granted list
> and runs the AST, but dlmlock_remote() sees the request fail, takes the
> lock off the granted list and dlmlock() retries, so the new master can
> grant it again. If recovery scans the lock before dlmlock_remote() gets
> to it, it hits the BUG_ON() in dlm_move_lockres_to_recovery_list()
> instead.
> 
> Treat such a lock as granted: recovery keeps it on the granted list, and
> dlmlock_remote() keeps it when the reply was lost or recovery kept it.
> 
>  (dlm-d8,388,0):user_ast:132 ERROR: Lockres h0_17, requested ivmode. flags 0x1
>  kernel BUG at fs/ocfs2/dlmfs/userdlm.c:132!
>  RIP: 0010:user_ast+0x4fb/0x500
>  Call Trace:
>   dlm_do_local_ast+0x2dc/0x440
>   dlm_thread+0x2ec1/0x3910
>   kthread+0x31b/0x3f0
> 
> Found while reviewing a fix for a report from slockdep.
> 
> Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
> Based on mm-nonmm-unstable plus the dlm_reset_mleres_owner() lock order fix;
> needs neither it nor the pending dlmmaster.c pair, and applies to mainline.
> 
>  fs/ocfs2/dlm/dlmlock.c     | 20 +++++++++++++++++---
>  fs/ocfs2/dlm/dlmrecovery.c |  3 +++
>  2 files changed, 20 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ocfs2/dlm/dlmlock.c b/fs/ocfs2/dlm/dlmlock.c
> index 660237c0d7cde..9e06b12a12235 100644
> --- a/fs/ocfs2/dlm/dlmlock.c
> +++ b/fs/ocfs2/dlm/dlmlock.c
> @@ -42,7 +42,8 @@ static u64 dlm_next_cookie = 1;
>  
>  static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
>  					       struct dlm_lock_resource *res,
> -					       struct dlm_lock *lock, int flags);
> +					       struct dlm_lock *lock, int flags,
> +					       bool *reply_lost);
>  static void dlm_init_lock(struct dlm_lock *newlock, int type,
>  			  u8 node, u64 cookie);
>  static void dlm_lock_release(struct kref *kref);
> @@ -204,6 +205,7 @@ static enum dlm_status dlmlock_remote(struct dlm_ctxt *dlm,
>  {
>  	enum dlm_status status = DLM_DENIED;
>  	int lockres_changed = 1;
> +	bool reply_lost = false;
>  
>  	mlog(0, "type=%d, lockres %.*s, flags = 0x%x\n",
>  	     lock->ml.type, res->lockname.len,
> @@ -229,10 +231,19 @@ static enum dlm_status dlmlock_remote(struct dlm_ctxt *dlm,
>  
>  	/* spec seems to say that you will get DLM_NORMAL when the lock
>  	 * has been queued, meaning we need to wait for a reply here. */
> -	status = dlm_send_remote_lock_request(dlm, res, lock, flags);
> +	status = dlm_send_remote_lock_request(dlm, res, lock, flags,
> +					      &reply_lost);
>  
>  	spin_lock(&res->spinlock);
>  	res->state &= ~DLM_LOCK_RES_IN_PROGRESS;
> +	/*
> +	 * The proxy AST can grant the lock before the reply comes.  Keep
> +	 * that grant if the reply was then lost, or if recovery already
> +	 * kept the lock as granted and cleared lock_pending.
> +	 */
> +	if ((reply_lost || !lock->lock_pending) &&
> +	    dlm_lock_on_list(&res->granted, lock))
> +		status = DLM_NORMAL;
>  	lock->lock_pending = 0;
>  	if (status != DLM_NORMAL) {
>  		if (status == DLM_RECOVERING &&
> @@ -286,7 +297,8 @@ static enum dlm_status dlmlock_remote(struct dlm_ctxt *dlm,
>   */
>  static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
>  					       struct dlm_lock_resource *res,
> -					       struct dlm_lock *lock, int flags)
> +					       struct dlm_lock *lock, int flags,
> +					       bool *reply_lost)
>  {
>  	struct dlm_create_lock create;
>  	int tmpret, status = 0;
> @@ -320,6 +332,8 @@ static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
>  			ret = DLM_RECOVERING;
>  		else
>  			ret = dlm_err_to_dlm_status(tmpret);
> +		/* the only error after which the master may have granted it */
> +		*reply_lost = tmpret == -EHOSTDOWN;
>  	}
>  
>  	return ret;
> diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
> index 7d519e31fcf17..63a9dd2082dea 100644
> --- a/fs/ocfs2/dlm/dlmrecovery.c
> +++ b/fs/ocfs2/dlm/dlmrecovery.c
> @@ -2081,6 +2081,9 @@ void dlm_move_lockres_to_recovery_list(struct dlm_ctxt *dlm,
>  				     res->lockname.len, res->lockname.name);
>  				dlm_revert_pending_convert(res, lock);
>  				lock->convert_pending = 0;
> +			} else if (lock->lock_pending &&
> +				   i == DLM_GRANTED_LIST) {
> +				lock->lock_pending = 0;
>  			} else if (lock->lock_pending) {
>  				/* remove pending lock requests completely */
>  				BUG_ON(i != DLM_BLOCKED_LIST);

