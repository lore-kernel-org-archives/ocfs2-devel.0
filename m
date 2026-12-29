Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509499;
	b=nP5z18ZL1DQdyErlqKLGeqTie7bggxzg5yqj8r2puI4KfZPX/V4FZfB7CavRDRHJgJNN
	 X0cojyHQTlce6hAiukIW0WMC2qZcn3k5yHHCOrOYR6upvVgXqXZ9kA2aoDQ+JmrOiRxDI
	 FJcj7ofaacg208Cp2KzuM64+3MaDEoQ+EgeZS7iKCEHpH+WtVEMfDBcHzYaUeHBKUf5Id
	 f+FvTD4T5PfWbJ/89URGPOp724xUkbrA1Kp6zYFlFPqzXhRCrp3tIFefwYH4Gi+TWbm4M
	 GjEk11rSKSbb74kHPE2MblG9FQs0y5gMLJb+kQ2kvLXPfXhAtOXrI5+LdUeSYF24URg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509499;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JauST+SsZ6oaVkJ+xZ+Ib9kv+QEKtfl0P22wKFh0Mns=;
	b=m+LmFqRsZ64kqgCRo3vj2/5qyHqmHlqI+Y9MpAyY293sNeGpj5QMBKOPsye2NKHb8Exq
	 be4y7rGHrYVAemObfyN6p3Ks9z1sdXELRKOLOb4POoRYWsjz0ohqO3OO2Qs4Vb8DjxsQo
	 iMu3IIBX8RDn0i16fNc5s+ygJpB3+4L+LH+EsEkApwQF/ctzHvKf3oKw/DbihGdnxL89z
	 1mIyTgge1d+/r53Wfv/t8ffAdmddlov1KhfDKKbemscouAV3AiYEC3mHdr39/f6wVmNbn
	 3tOuRYz+p84D2H5XM8djLEBW259hIrLUxMsSvf6a9M/MPJG1rn9k2letYfY1b5/b3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OUtuBWzv;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9768606A698
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 01:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9768606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OUtuBWzv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798509492; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=JauST+SsZ6oaVkJ+xZ+Ib9kv+QEKtfl0P22wKFh0Mns=;
	b=OUtuBWzv0mJPb/ZazGB7Au7t0kkei0nWF3TEWTk8FIu4sBkVTbB751S2j+YuNVa1HGpfCBTvRZatwaZVfT+8sGmh9t/MrEujDNPIX6O/Js1mbGGMAMhSvm+E6ddBzsVB3Toxt4xhwAbEbw9wGP4fyMOanWGqZTdR621qN94WHO0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R721e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XJ-azQ._1798509490;
Received: from 30.221.145.188(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ-azQ._1798509490 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 09:58:11 +0800
Message-ID: <1b8a9ebe-a14f-4a33-b29e-129802edec9c@linux.alibaba.com>
Date: Tue, 29 Dec 2026 09:58:10 +0800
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
Subject: Re: [PATCH v3] ocfs2: skip reclaim for discontiguous suballocator
 groups
To: Michael Latman <mlatman@gmail.com>, Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Su Yue <glass.su@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org
References: <20261228142626.193626-1-mlatman@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261228142626.193626-1-mlatman@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 10:26 PM, Michael Latman wrote:
> _ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
> to the global bitmap starting at the group descriptor.  For a
> discontiguous group, c_total includes blocks from all its extents.
> Reclaim can therefore free live clusters between extents and leave
> later extents allocated.  If the range crosses a bitmap group
> boundary, the bounds check fails after the group has been detached
> and OCFS2 can go read-only.
> 
> Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
> suballocator can reuse them without queuing reclaim work.
> 
> Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
> work item identifies the group by block number, which may have been
> reused for a discontiguous group in the same allocator.
> 
> OpenAI Codex assisted with log analysis, code, testing and the
> changelog.
> 
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>
> ---
> Changes in v3:
> - Restore the reclaim comment and list discontiguous groups among
>   the exceptions, as Heming Zhao suggested.  No code changes.
> - Trying git send-email this time.  Hopefully the Fixes: trailer
>   stays on one line.
> 
> Changes in v2:
> - Skip discontiguous groups before queuing reclaim, as Heming Zhao
>   suggested.  Keep the worker check for stale work items.
> - Shorten the diff hunk headers to avoid the line wrap seen in v1.
> 
> Tested v2 in x86-64 QEMU guests on mainline a79543c10b20 and with a
> backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.
> 
> On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
> each of three unpatched runs and none in three patched runs.  A
> separate boundary test on each unpatched kernel left the file system
> read-only with 1024 errors.  Both patched kernels stayed writable
> with no bitmap errors.
> 
>  fs/ocfs2/suballoc.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b5..3eed05d 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
>  	if (status < 0)
>  		goto out_alloc_unlock;
>  
> +	/* A stale work item may refer to a reused descriptor block. */
> +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> +		goto out_group;
> +

ocfs2_do_suballoc_reclaim() was added by commit b4cc0016f8ea ("ocfs2: defer
suballocator block group reclaim to workqueue").  Before that commit the
reclaim ran inline in _ocfs2_free_suballoc_bits():

  _ocfs2_reclaim_suballoc_to_main(handle, alloc_inode, alloc_bh, group_bh);

And the buggy reclaim itself goes back to commit 4a54331616b3, which is older.
So on stable branches that have 4a54331616b3 but not b4cc0016f8ea, it will fail
to apply.

I'd prefer split the 2 hunks into separate commits in order:
1. Queue-time bypass in _ocfs2_free_suballoc_bits() - the real corruption fix.
Fixes: 4a54331616b3.
2. Worker re-check — guards the stale-work-item/reused-descriptor window.
Fixes: b4cc0016f8ea.

Thanks,
Joseph

>  	main_bm_inode = ocfs2_get_system_file_inode(osb,
>  						    GLOBAL_BITMAP_SYSTEM_INODE,
>  						    OCFS2_INVALID_SLOT);
> @@ -3121,9 +3125,10 @@ _ocfs2_free_suballoc_bits()
>  
>  	/*
>  	 * Reclaim suballocator free space.
> -	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
> +	 * Bypass: global_bitmap, discontig bg, non-empty rec, sole chain rec
>  	 */
>  	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
> +	    ocfs2_gd_is_discontig(group) ||
>  	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
>  	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
>  		goto bail;
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

