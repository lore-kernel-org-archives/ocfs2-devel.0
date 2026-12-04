Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379028;
	b=hr+LSlV2H3ByDMOM6w8Bp47e8VzwOkCg5o5nOISFf/Er43BKRJHhzetOBXjRutq1pBys
	 RyBY54me8YI8b62pPFExIRxvjuejT9m+zvCc3PvKe+HeL/2jBMnCo+NbNOx8Jt+VTAQn6
	 /Vy0Lrru8+M59Z/i43oyHpnJN+3o71FXQv7dBzapKx8p+aGs7b1mAX3DVxWizS+e1sh6s
	 bgj1mbfkbOaXSdsvDmeMBJML0WCXhwnd7cq/fQU7vtWtrUSXlxrfw2lhF8zTYEqdt4Ktx
	 ZSlR7s0crAk7XOeTiHjoLBJZQ63K4ehfVUE6cU7GfF47B3km3za5PZIZkuowWYCwsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379028;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vRXRZjxRpGKBS6cYiPQjCYejRTGwbgl/GlznjYrkO+w=;
	b=mKq5JIyYA8VmVEF5f5YMe0D8Jx90hjF4B5NAXw7Py0CGN44H4OaG7vIgqyF00W/em+dF
	 4B+CyRHlZDuGPM9meJS9OTYaOJU+aokWLta5iVdCW9+kFLIzt1qhObKc/C8xYRCIPUMCo
	 8OjPb/Nky1xPqMtgNTYPvrPplLOHQW/pZ8/pbzNtUx3U8X+J+3PhZaqB8LM7gHOgdXMcy
	 zOwVISTytyAP/u96R7W3PoaccoSQMQzIwq7cSYhlAJuA3xkamFS7Jw4gLQkYc1lAx//9D
	 jTNzQFS6Vd20u3JGRZLX0Vgu+VY4qCINIkeDUiKJ/ZXWGeK9GHXpeXk1PZq1gbXrC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XcHaKM7f;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC46606A322
	for <ocfs2-devel@lists.linux.dev>; Fri,  4 Dec 2026 10:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC46606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XcHaKM7f
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796379024; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=vRXRZjxRpGKBS6cYiPQjCYejRTGwbgl/GlznjYrkO+w=;
	b=XcHaKM7fEGQ2ob6PUEOupnLzYO5+Nv+OJ6C9vNKwrwOl50n4C0tZ+U1D2jEpZYd5NYSLnbweqARKRj2+k4R63lYHQquVV9k09tFPyhLeSOZuw73GIplrxeAFI6w1f3CATRXavLo3o3A9Gsp6Kc3ujfiDOcvJ0QMNx7cYJQ1CRa4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGH-20E_1796379023;
Received: from 30.221.145.247(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGH-20E_1796379023 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 18:10:23 +0800
Message-ID: <415631f6-e3d0-4ed2-baa5-5a6a96781157@linux.alibaba.com>
Date: Fri, 4 Dec 2026 18:10:22 +0800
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
Subject: Re: [PATCH] ocfs2: destroy the jbd2 journal outside
 journal_shutdown_sem
To: Franklin-Qi <yusq77@gmail.com>, ocfs2-devel@lists.linux.dev
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, linux-mm@kvack.org,
 syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
References: <20261204045133.110057-1-yusq77@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261204045133.110057-1-yusq77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

It has been fixed in thread:
https://lore.kernel.org/ocfs2-devel/920f7558ba0e4458b74cfb107e9dd77f.1@linux-foundation.org/

Thanks,
Joseph

On 12/4/26 12:51 PM, Franklin-Qi wrote:
> ocfs2_journal_shutdown() holds journal_shutdown_sem for write across
> jbd2_journal_destroy(). Destroying the journal frees its shrinker and
> takes shrinker_mutex. That mutex is also held around GFP_KERNEL
> allocations, so it ranks above fs_reclaim. ocfs2_evict_inode() takes
> the same rwsem for read from reclaim, and lockdep reports:
> 
>   journal_shutdown_sem -> shrinker_mutex -> fs_reclaim
>     -> journal_shutdown_sem
> 
> The journal has already been flushed. Detach j_journal while holding
> the rwsem so ocfs2_clear_inode() skips jbd2_journal_release_jbd_inode(),
> then destroy the journal after dropping the lock.
> 
> Reproduced with the syzbot C reproducer in QEMU (PREEMPT_DYNAMIC, KASAN,
> PROVE_LOCKING, 4 GiB). On 007722b8211f, lockdep reports the cycle. With
> this patch, the same reproducer completes both unmounts and does not
> report it.
> 
> Fixes: f277230d002d ("ocfs2: serialize inode journal access with shutdown")
> Reported-by: syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=00969d07ff718daa64c0
> Signed-off-by: Franklin-Qi <yusq77@gmail.com>
> ---
>  fs/ocfs2/inode.c   | 10 +++++-----
>  fs/ocfs2/journal.c | 17 +++++++++++++----
>  2 files changed, 18 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
> index e225a96d3753..8f8db3528414 100644
> --- a/fs/ocfs2/inode.c
> +++ b/fs/ocfs2/inode.c
> @@ -1318,13 +1318,13 @@ static void ocfs2_clear_inode(struct inode *inode)
>  	oi->ip_blkno = 0ULL;
>  
>  	/*
> -	 * ip_jinode is used to track txns against this inode. The journal is
> -	 * flushed before it is shut down, so an inode cleaned up after that
> -	 * has nothing left to release. Hold the shutdown lock so a journal
> -	 * found here stays allocated until the release has finished.
> +	 * ip_jinode tracks transactions against this inode. The journal is
> +	 * flushed before shutdown and j_journal is cleared under this rwsem
> +	 * before jbd2_journal_destroy(), so an inode cleaned up after that
> +	 * has nothing left to release.
>  	 */
>  	down_read(&osb->journal_shutdown_sem);
> -	if (osb->journal)
> +	if (osb->journal && osb->journal->j_journal)
>  		jbd2_journal_release_jbd_inode(osb->journal->j_journal,
>  					       &oi->ip_jinode);
>  	up_read(&osb->journal_shutdown_sem);
> diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
> index 9c4a48887c9a..f11bc8967a6a 100644
> --- a/fs/ocfs2/journal.c
> +++ b/fs/ocfs2/journal.c
> @@ -1067,6 +1067,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
>  	int status = 0;
>  	struct inode *inode = NULL;
>  	int num_running_trans = 0;
> +	journal_t *jbd2_journal;
>  
>  	BUG_ON(!osb);
>  
> @@ -1116,13 +1117,20 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
>  	}
>  
>  	/*
> -	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
> -	 * the journal is destroyed and freed.
> +	 * ocfs2_clear_inode() takes this rwsem from reclaim and releases
> +	 * ip_jinode only while j_journal is still set. The journal has
> +	 * already been flushed, so an inode evicted from here on has
> +	 * nothing to release. Clear the pointer before destroying the
> +	 * journal: jbd2_journal_destroy() frees its shrinker under
> +	 * shrinker_mutex, which is ordered above fs_reclaim.
>  	 */
>  	down_write(&osb->journal_shutdown_sem);
> +	jbd2_journal = journal->j_journal;
> +	journal->j_journal = NULL;
> +	up_write(&osb->journal_shutdown_sem);
>  
>  	/* Shutdown the kernel journal system */
> -	if (!jbd2_journal_destroy(journal->j_journal) && !status) {
> +	if (!jbd2_journal_destroy(jbd2_journal) && !status) {
>  		/*
>  		 * Do not toggle if flush was unsuccessful otherwise
>  		 * will leave dirty metadata in a "clean" journal
> @@ -1131,7 +1139,8 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
>  		if (status < 0)
>  			mlog_errno(status);
>  	}
> -	journal->j_journal = NULL;
> +
> +	down_write(&osb->journal_shutdown_sem);
>  
>  	OCFS2_I(inode)->ip_open_count--;
>  
> 
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

