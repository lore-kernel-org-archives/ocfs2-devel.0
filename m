Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727855;
	b=y49f+SpyR/OCQw9y0FJrTKF0+dtT/hKXDDrgpqo1gyLD2XZ5RIsJxIsIShnzeWx3cT0c
	 6h3GGaF8iNg3y4ZZz20FCN/WOb0RL32KnQyVXnsgDKR1PP2u98xqKBGbiZtyP7fkbIWHD
	 UfCrZ+xDfxqJQOvqQZYhe58MBKRz+Ar1iZz6eMS/xQLaqPqg6hZmgq6nynodpyG8hwdj/
	 wOE8+RfNZHHq0LTd5lm+PxKCAO+Q3UgfTIS/nWq6nVUjp1VqkuNOqp+kb5Iml7qGw9QVu
	 v6Wvgg0O25yiXMf7L4mc2y1S93jn5Ecgw22FEvaDq7JapdOoTirf4hMaCbFSCsy8A0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727855;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=g24Awil6ir4Np707jKuc+4RxVE2zcQBTXG3m6gLzbfM=;
	b=cwT45EkTgDqzpZfhnc7Ts6aVjcZiMlhFmVtJgnLV505AiWmI0399cNfqCJ5Jjjn/9+F6
	 6GP2bCpWdm+rbtPbKVO0xDCfjER1n44nIXD4yAOWmxa0VgdgOWwlI0kb96T+9kEPUKnFN
	 WdePGYhsLVBBvyTAUVkV1MX9ioUF7iEkXtxY9YyUB70GNiWSCtcfW987X4dmM/HUinCer
	 x1nIy2ovgXgXKRw7sKcrIqgvema9zHCfe4j0GIGONzUP0UxAjl8zQGqFI1VyxsHELMBIL
	 9XYNSrJPcbDxrbrx/yV3ulMyrhVixqSvW1/2eSxa5H8GXg108M3AQKYDR4PCxLOz2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hJ+FzFAE;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE26F606A32F
	for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 00:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE26F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hJ+FzFAE
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797727847; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=g24Awil6ir4Np707jKuc+4RxVE2zcQBTXG3m6gLzbfM=;
	b=hJ+FzFAEjzfAdW88gXwm1cN07Ifk61z1euwE01MovZpIdzK5kUQa/lSgwLhy+Q/me1RWukb6OuvQhBhAfO01NrKoQ+/jRTQjYgew49I9OlKPZ8F24mTOL1ax9ZqGoOCNBXKgPUEvWkCgfFb1upP7R3G94C9HUqIROdq/0BDIyvs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R571e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHhilMN_1797727846;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHhilMN_1797727846 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 08:50:46 +0800
Message-ID: <3dfa8d30-df03-41ff-b737-75c41f51998a@linux.alibaba.com>
Date: Sun, 20 Dec 2026 08:50:45 +0800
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
Subject: Re: [PATCH 1/2] ocfs2: don't unlock the RW lock twice when remapping
 within one file
To: Sasha Levin <sashal@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, "Darrick J. Wong" <djwong@kernel.org>,
 ocfs2-devel@lists.linux.dev
References: <20261219235051.3716192-1-sashal@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261219235051.3716192-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/20/26 7:50 AM, Sasha Levin wrote:
> When a remap within one file fails to take the inode cluster lock,
> ocfs2_reflink_inodes_lock() releases the inode's RW cluster lock at
> out_rw2 and again at out_i2, although it took that lock only once. On a
> cluster mount the second release can hit BUG_ON(!lockres->l_ex_holders)
> in ocfs2_dec_holders(), for example when a signal interrupts a
> FICLONERANGE within one file on a mount with the "intr" option:
> 
>   kernel BUG at fs/ocfs2/dlmglue.c:857!
>   RIP: 0010:ocfs2_cluster_unlock+0x352/0x360
>   Call Trace:
>    ocfs2_rw_unlock+0xff/0x140
>    ocfs2_reflink_inodes_lock+0x42f/0x770
>    ocfs2_remap_file_range+0x16a/0x450
>    vfs_clone_file_range+0x2fc/0x540
> 
> Release the second RW lock only when two inodes were locked.
> 
> Found while reading the code around a lockdep report from slockdep.
> 
> Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/refcounttree.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e3523..8929b48335e91 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -4942,7 +4942,8 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
>  	ocfs2_inode_unlock(inode1, 1);
>  	brelse(bh1);
>  out_rw2:
> -	ocfs2_rw_unlock(inode2, 1);
> +	if (!same_inode)
> +		ocfs2_rw_unlock(inode2, 1);
>  out_i2:
>  	ocfs2_rw_unlock(inode1, 1);
>  out_i1:

