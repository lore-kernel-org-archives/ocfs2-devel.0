Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728129;
	b=kgJx3stJafJUDFQWr9eNQbhhtaJZCqY4jPH2iN+AYEHbUKVyJvx8mZUlBdceeKKGNl2N
	 WnunbyfHFVK91y70gDhwxEgATf4plm8NnfT5VyCYDKssIqNG0UF6gxk8tWaFF8nuymPn4
	 UGFsApw4bdSxLuAMyDMozFUkbwK9O9jYXTEae/PJTqxytB7vJgsVxXLO9e/JrN14kGhUC
	 pVtKtrmtyrpyfmKAx250S4FL3D11vjxQKjdfmw8KftdRuBK2ERFngMgOlX/Yvr3MVevUT
	 TfIKj1zTA5FdfT1o9L9un1LXOmbkZDtNL4DyOJyE0MF9rrKezjrKfd91fhWa4md0++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728129;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tDVMobVYMFnSQ4RpVfRUB+WjMxQL6/pSZ01vYpgjDsU=;
	b=aspTy5h8DPDrUGm6h76UxvyWdKaQFmGs4iVIVUeOZZb8v0MmuDtxyNagFMdgCDYTh6oh
	 s+kItHr8y8UUAIcdRnT8hNeau7z0DjZMPb5UIP8dQpwI0bH8wU9/XrVOhEI2IoCSUGFBS
	 rsvbclOi/2NpgD0HTuHC+r0VFtPzMHzEoZFIGMM/UyhsnzrywrRpWSS4QrLI0p5HszFCL
	 CtN87p8JEKzc5tvBMw0mH3cXTx10gfjDlLbrN+tXZpqzFOB2qovzxINYX1of5WhpaqxGv
	 ez2T0vaniGX6rWWhWUjoCHQ/lytDErpcy4/kpxLS0OWb4JExmXMWazZ4mx5j5D+sjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ikd7hOtb;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6248606A68C
	for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 00:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6248606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ikd7hOtb
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797728120; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=tDVMobVYMFnSQ4RpVfRUB+WjMxQL6/pSZ01vYpgjDsU=;
	b=ikd7hOtbXGCtzA3FwtapM/ZBZ9yv2eX5OnxG4CzS3WKAwzvR4O1ZcpxMBPd5Qt4OJg2CoeJOjKQoLaTSLfmDj718PQ7PxdzSmUwq/EtCqMS55ApCIokvXXcqSv49w9vVJXNtd9/3/UcKxLeyhRseVLlcMxUZA1dIAzzZUzf9qcY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R941e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHhca4M_1797728118;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHhca4M_1797728118 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 08:55:19 +0800
Message-ID: <1243f515-5bbc-4f96-8bca-13c80d0a07a8@linux.alibaba.com>
Date: Sun, 20 Dec 2026 08:55:18 +0800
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
Subject: Re: [PATCH 2/2] ocfs2: use separate lockdep subclasses for the remap
 cluster locks
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, "Darrick J. Wong" <djwong@kernel.org>,
 ocfs2-devel@lists.linux.dev
References: <20261219235051.3716192-1-sashal@kernel.org>
 <20261219235051.3716192-2-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261219235051.3716192-2-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/20/26 7:50 AM, Sasha Levin wrote:
> ocfs2_reflink_inodes_lock() takes the RW cluster locks of two inodes,
> both at subclass 0, and then their inode cluster locks, both at
> OI_LS_REFLINK_TARGET. On a cluster mount lockdep sees one class taken
> twice and reports recursive locking on the first clone, dedupe or
> copy_file_range() between two files, then turns itself off:
> 
>   WARNING: possible recursive locking detected
>   remap/573 is trying to acquire lock:
>   ff11000111a581d8 (Write/Read){+.+.}-{0:0}, at: ocfs2_reflink_inodes_lock+0x142/0x770
>   but task is already holding lock:
>   ff11000111a58fd8 (Write/Read){+.+.}-{0:0}, at: ocfs2_reflink_inodes_lock+0xb1/0x770
> 
> Both pairs are always taken in i_ino order, so this is a false
> positive. Sharing OI_LS_REFLINK_TARGET with the new inode of
> OCFS2_IOC_REFLINK also joins the two paths in lockdep: a clone within a
> file followed by OCFS2_IOC_REFLINK reports a circular dependency through
> ip_alloc_sem. The ioctl holds the source's i_rwsem throughout, which a
> remap of that file takes first, so this cannot deadlock either.
> 
> Add ocfs2_rw_lock_nested(), take the second RW lock with
> SINGLE_DEPTH_NESTING, and give the two inode locks subclasses of their
> own, OI_LS_REMAP1 and OI_LS_REMAP2.
> 
> Found with slockdep.
> 
> Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/dlmglue.c      | 5 +++--
>  fs/ocfs2/dlmglue.h      | 5 ++++-
>  fs/ocfs2/refcounttree.c | 8 +++-----
>  3 files changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/fs/ocfs2/dlmglue.c b/fs/ocfs2/dlmglue.c
> index a4131d4dd9569..110e2edc28f79 100644
> --- a/fs/ocfs2/dlmglue.c
> +++ b/fs/ocfs2/dlmglue.c
> @@ -1755,7 +1755,7 @@ int ocfs2_create_new_inode_locks(struct inode *inode)
>  	return ret;
>  }
>  
> -int ocfs2_rw_lock(struct inode *inode, int write)
> +int ocfs2_rw_lock_nested(struct inode *inode, int write, int subclass)
>  {
>  	int status, level;
>  	struct ocfs2_lock_res *lockres;
> @@ -1772,7 +1772,8 @@ int ocfs2_rw_lock(struct inode *inode, int write)
>  
>  	level = write ? DLM_LOCK_EX : DLM_LOCK_PR;
>  
> -	status = ocfs2_cluster_lock(osb, lockres, level, 0, 0);
> +	status = __ocfs2_cluster_lock(osb, lockres, level, 0, 0, subclass,
> +				      _RET_IP_);
>  	if (status < 0)
>  		mlog_errno(status);
>  
> diff --git a/fs/ocfs2/dlmglue.h b/fs/ocfs2/dlmglue.h
> index faa58ed8699b1..ee33bed1e9e71 100644
> --- a/fs/ocfs2/dlmglue.h
> +++ b/fs/ocfs2/dlmglue.h
> @@ -100,6 +100,8 @@ enum {
>  	OI_LS_RENAME1,
>  	OI_LS_RENAME2,
>  	OI_LS_REFLINK_TARGET,
> +	OI_LS_REMAP1,
> +	OI_LS_REMAP2,
>  };
>  
>  int ocfs2_dlm_init(struct ocfs2_super *osb);
> @@ -123,7 +125,8 @@ void ocfs2_refcount_lock_res_init(struct ocfs2_lock_res *lockres,
>  void ocfs2_lock_res_free(struct ocfs2_lock_res *res);
>  int ocfs2_create_new_inode_locks(struct inode *inode);
>  int ocfs2_drop_inode_locks(struct inode *inode);
> -int ocfs2_rw_lock(struct inode *inode, int write);
> +int ocfs2_rw_lock_nested(struct inode *inode, int write, int subclass);
> +#define ocfs2_rw_lock(i, w) ocfs2_rw_lock_nested(i, w, 0)
>  int ocfs2_try_rw_lock(struct inode *inode, int write);
>  void ocfs2_rw_unlock(struct inode *inode, int write);
>  int ocfs2_open_lock(struct inode *inode);
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 8929b48335e91..0d3416f78dc7e 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -4883,7 +4883,7 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
>  		goto out_i1;
>  	}
>  	if (!same_inode) {
> -		status = ocfs2_rw_lock(inode2, 1);
> +		status = ocfs2_rw_lock_nested(inode2, 1, SINGLE_DEPTH_NESTING);
>  		if (status) {
>  			mlog_errno(status);
>  			goto out_i2;
> @@ -4902,8 +4902,7 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
>  		mlog_errno(-ENOLCK);
>  
>  	/* lock id1 */
> -	status = ocfs2_inode_lock_nested(inode1, &bh1, 1,
> -					 OI_LS_REFLINK_TARGET);
> +	status = ocfs2_inode_lock_nested(inode1, &bh1, 1, OI_LS_REMAP1);
>  	if (status < 0) {
>  		if (status != -ENOENT)
>  			mlog_errno(status);
> @@ -4912,8 +4911,7 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
>  
>  	/* lock id2 */
>  	if (!same_inode) {
> -		status = ocfs2_inode_lock_nested(inode2, &bh2, 1,
> -						 OI_LS_REFLINK_TARGET);
> +		status = ocfs2_inode_lock_nested(inode2, &bh2, 1, OI_LS_REMAP2);
>  		if (status < 0) {
>  			if (status != -ENOENT)
>  				mlog_errno(status);

