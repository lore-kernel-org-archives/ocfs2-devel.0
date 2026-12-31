Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681372;
	b=mOZUixvsC4ZfxNc3b/2XXXi3knEgVYsTtMGf2GnjsBOTb9lmjgve6FZZHPlOwwujm6oY
	 7o1gkobJotSyEDOsnX8sk7JLZopWKuYOi65/aD1Me3IKvoH3p11Q73lMX7Y1uNGFHzOAW
	 6HSVMBj+NQ07cf0W1BmJe0g+ie0ftT+tF0R1BonneNZtJEiJK1Aon53kmszLz2SWtlSPk
	 +fnWaC0xJNvx6EQ2a26+UpI9jYn3CGmZR3ikTri7JntGvCO3j15Tcn2zcAXgwWv4Viy4a
	 o6ipfUEUZnNLmgyqFXXlvPZobdcnS1hvXMaXi5KjVykXqVZuDKvX8/3TlKN+6rjyF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681372;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iLBEr9EcyMcdP6QkWD7EDUaMu1qt/ogWWWvHdNJEHDw=;
	b=eC9SjqVc8fHAaWwcIaZ/FstUBBfqh5KShF7rPDuD3ksg6yIxR8W59VFdjTdivZh76RZ8
	 UnSslILnSeZ/XaOJiTKZNYNhgBfwG9bW6zSzc7asTaOdt7k+dWUDUU0vjK25jvE3EkFmc
	 ulbDXxGan091MtywnrL0wVqjVcLqh2DWjveIOfflkgg4wklOwxoTS3a9r9Hgvl72iuc1c
	 YHmwHOZPoucHs6TCy/T+EzyjaExbasOLpMNnpa5BtRFKfK5iMDj7yBPa7u/xWbRZ+iMKh
	 XNU4aCBI6/Tj1tCYOCm8cKkWTbxqWkmoxyGIUK4gzoHM0o112zDOXB8oPUqc3yQgVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=edpP7wVR;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D30606A683
	for <ocfs2-devel@lists.linux.dev>; Thu, 31 Dec 2026 01:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D30606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=edpP7wVR
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798681369; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=iLBEr9EcyMcdP6QkWD7EDUaMu1qt/ogWWWvHdNJEHDw=;
	b=edpP7wVRAkZLB4Z8AoKbYD9EwGF0mFlJeLUaHMVP/mMxReK6jq/a8rZ6g8JEIKVLZbmH1t5ICWU0HnqxUsetnY5/LJf5KRZ7e4FLgl+s36Lq1kY/Lacq8VKfTW+rW3C02gM1OjT+Se5BaaW9FmkuDd6DV5cmUe4uozl8JEuavTs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XJ6Xp6C_1798681368;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ6Xp6C_1798681368 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 09:42:48 +0800
Message-ID: <3b93c791-6b38-47b2-b415-4262d0990139@linux.alibaba.com>
Date: Thu, 31 Dec 2026 09:42:47 +0800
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
Subject: Re: [PATCH] ocfs2/dlm: don't BUG() on a lock without an LVB in a
 migration
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 stable@vger.kernel.org
References: <20261230204332.4149380-1-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261230204332.4149380-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/31/26 4:43 AM, Sasha Levin wrote:
> A node that leaves an o2dlm domain, as ocfs2 does on unmount, can hit
> the BUG() in dlm_prepare_lvb_for_migration() ("Mismatched lvb"). If it
> stays up, the lock resource stays in the migrating state, and tasks on
> other nodes can hang waiting for their locks on it.
> 
> A node that becomes master through recovery or migration rebuilds the
> locks of the other nodes in dlm_process_recovery_data(). It saves the LVB
> that came with them in the lock resource but, unless the holder was
> writing it, not in the rebuilt locks. A PR lock that it grants later gets
> the LVB from the lock resource. If a rebuilt PR lock then waits for EX on
> the converting list and the master leaves, the migration looks at the
> granted lock with the LVB first, and then at the rebuilt one without.
> Removing a dlmfs directory in that state gives
> 
>  kernel BUG at fs/ocfs2/dlm/dlmrecovery.c:1200!
>  RIP: 0010:dlm_send_one_lockres+0x114e/0x1160
>  Call Trace:
>   dlm_empty_lockres+0x17f1/0x2500
>   dlm_unregister_domain+0x40a/0x11d0
>   o2cb_cluster_disconnect+0xa8/0xe0
>   ocfs2_cluster_disconnect+0x75/0x170
>   dlmfs_evict_inode+0x15f/0x270
>   evict+0x487/0x8b0
>   vfs_rmdir+0x380/0x5a0
> 
> Ignore a lock without an LVB instead. That is already what happens if it
> comes before the locks with one.
> 
> Don't copy the LVB to the rebuilt locks, as that changes migrations that
> work today: while the nodes are updated one by one, a node without this
> change would then get the LVB, and could hit the BUG() when it leaves.
> 
> Found while analysing a report from slockdep, a static lock-order checker.
> 
> Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/dlm/dlmrecovery.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
> index dd4fccbccaba2..05806f882f536 100644
> --- a/fs/ocfs2/dlm/dlmrecovery.c
> +++ b/fs/ocfs2/dlm/dlmrecovery.c
> @@ -1190,6 +1190,10 @@ static void dlm_prepare_lvb_for_migration(struct dlm_lock *lock,
>  	if (!memcmp(mres->lvb, lock->lksb->lvb, DLM_LVB_LEN))
>  		return;
>  
> +	/* A lock that was rebuilt on a new master can be without an lvb */
> +	if (dlm_lvb_is_empty(lock->lksb->lvb))
> +		return;
> +
>  	mlog(ML_ERROR, "Mismatched lvb in lock cookie=%u:%llu, name=%.*s, "
>  	     "node=%u\n",
>  	     dlm_get_lock_cookie_node(be64_to_cpu(lock->ml.cookie)),
> 
> base-commit: f34ff739a99585897f622e3bb41623bf378e400a

