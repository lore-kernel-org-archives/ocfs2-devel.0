Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883276;
	b=LgJmMlLpXuJnRF/mKvlg8nzwbDVdwfve6/5lmyZJ+fQIObXTUDusv1NCAj228Ir1gpSR
	 NocqQPHE7h6/ibkoCdRyW/oH2g1OQYON11ohHGFfznS0Jaya5g9q8uYd+P5rE6+XZPcsG
	 iKp/cljIPcbH4dc0yqGzgSVzecp5UpuK/ZazcjqeoqIaCq1c+WuElpOp3d3IeMps0iNNT
	 kS+3IItxgZ3DIwpZYLE9WqoV+gd2cj1u7gm+e98jrjOkiBfQxwqMxKjGJ9/jEAKcsaTqo
	 StMDWXNqVLvyuPEA49yMkkno3NzE+dp0n0Btq7pq5yKpclCrEP6Ta7vErn2ME974Seg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883276;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Cc:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7QHoDQ+qTPAxhl1G4q60HqdsoEuu4jswUi5x+EB/Zr8=;
	b=rYDxbWZ1LKrlUK3owfSNhKJKlIFzuBb0lblp9SflraZlLJRvKFIhv8FPee2KQAqiP0WP
	 3FeFQV0XswwZBusLa5WCU2nWxLYT/XTeXewEPZywHZQ2rQVrH1km3iF2Dc8F2+gyDEd7k
	 VkUuBR8hURbp9j6vC84rk6eQXDn0cNpZCQUFkYiKPGgipv/oWVwczekM3oZDrKl7uLDGn
	 a11YEIj+KfWku5ORTS8mo9lr+JNfSAr2s4NV47DGsk6u++lywbrRx2V9r4cJYHm0a5NI4
	 /lNxP4T4R84yZYO/aBKT/qOsXsVHrTavR28UwoQ3NiYmui/YDdwaoD7qmykA8WdAH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IASQsuFY;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C56606A325
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 06:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C56606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IASQsuFY
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796883273; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=7QHoDQ+qTPAxhl1G4q60HqdsoEuu4jswUi5x+EB/Zr8=;
	b=IASQsuFYcQ2XCEBfKMTpgovSUloZ/Fu+ibtFbkPhRe5XbsqFtLDJ5w5vaKayDtxO235j1hFdVESpL6Cq8zQmLwX8nhZveBYYdHdq5fNwl1RJynmhgqsOsA5PGtIwu/x/b8cLLDiNZ3ybEjeYEOIDJ7hSEAKlxHpJkmefkZ3lKG0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGvhaml_1796883272;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGvhaml_1796883272 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:14:32 +0800
Message-ID: <cdf7d8d8-5e3e-46a2-85f5-7a763b8cffb5@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:14:31 +0800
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
Subject: Re: [PATCH v2] ocfs2: validate the extent list of a refcount tree
 root
To: Mar Dominguez <mar@talkjune.com>
References: <UwUdHjkL0q1iJ75f3uv0sjLS7qVlTFAO07W6@talkjune.com>
Cc: Heming Zhao <heming.zhao@suse.com>, Mark Fasheh <mark@fasheh.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jiasheng Jiang <jiashengjiangcool@gmail.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <UwUdHjkL0q1iJ75f3uv0sjLS7qVlTFAO07W6@talkjune.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 3:47 PM, Mar Dominguez wrote:
> ocfs2_validate_refcount_block() checks rf_records of a refcount leaf
> but skips a tree root (OCFS2_REFCOUNT_TREE_FL), on the grounds that its
> rf_list is checked by ocfs2_validate_extent_block().  It is not: that
> validator only runs on the extent blocks below the root, so l_count and
> l_next_free_rec of the root list are used as read from disk.
> 
> ocfs2_get_refcount_rec() walks rf_list.l_recs[] down from
> l_next_free_rec - 1 and __ocfs2_find_path() walks it up to
> l_next_free_rec, so a copy-on-write write or a reflink on a refcount
> tree whose root says l_next_free_rec = 0xffff indexes up to 1 MiB past
> the 4 KiB block, and an oversized l_count lets the extent tree code
> insert records past it.  With l_next_free_rec = 0, rec stays NULL in
> ocfs2_get_refcount_rec() and is dereferenced.
> 
> ocfs2_get_refcount_rec() also passes the leaf a root record points to
> straight to ocfs2_find_refcount_rec_in_rl().  If that leaf has
> OCFS2_REFCOUNT_TREE_FL set, the rl_count/rl_used checks added by
> commit 4ca62df6bc07 ("ocfs2: validate rl_used against rl_count in refcount
> block validator") are skipped for it, and rl_used is used unchecked.
> 
> Check l_count and l_next_free_rec of a tree root when the block is
> read.  l_count is set from ocfs2_extent_recs_per_rb() when the root is
> created and never changes.  A root never has zero records on disk:
> ocfs2_remove_refcount_extent() turns it back into a leaf in the same
> transaction that removes its last record.  In ocfs2_get_refcount_rec(),
> also fail if rec is NULL (which an empty leaf extent block of a deeper
> tree can still cause, without rejecting valid lookups below the leftmost
> leaf's e_cpos), and if the leaf is itself a tree block.
> 
> Jiasheng Jiang posted a NULL-deref check in ocfs2_get_refcount_rec() in
> January [1] without a reproducer; the images below are one.  Andrew
> pointed at the root list gap in Sashiko's review of the rl_used patch [2].
> 
> Unpatched, on crafted images (x86_64 QEMU, clang 20 with KASAN and
> UBSAN_BOUNDS, so l_recs[] is checked against __counted_by(l_count)):
> - root l_next_free_rec = 0xffff, copy-on-write of a reflinked cluster:
>     UBSAN: array-index-out-of-bounds in fs/ocfs2/refcounttree.c:1162:10
>     index 65534 is out of range for type 'struct ocfs2_extent_rec[]'
> - root l_next_free_rec = 0, same write:
>     KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>     RIP: 0010:ocfs2_get_refcount_rec+0xdc3/0x1270
> - a leaf with OCFS2_REFCOUNT_TREE_FL set, same write:
>     UBSAN: array-index-out-of-bounds in fs/ocfs2/refcounttree.c:943:10
>     index 2 is out of range for type 'struct ocfs2_refcount_rec[]'
>     kernel BUG at fs/ocfs2/refcounttree.c:3278!
> 
> With this patch, the same images are rejected when the refcount block
> is read, the write fails with -EROFS, and nothing is reported.  An
> unmodified tree root with two leaf blocks still works, including
> emptying the leftmost leaf and then reflinking a cluster below the
> remaining leaf's e_cpos.
> 
> Found and written with an LLM coding assistant.
> 
> Link: https://lore.kernel.org/ocfs2-devel/20260118190523.42581-1-jiashengjiangcool@gmail.com/ [1]
> Link: https://lore.kernel.org/ocfs2-devel/20260710133355.7c0b0d781d148f1262138902@linux-foundation.org/ [2]
> Fixes: e73a819db9c2 ("ocfs2: Add support for incrementing refcount in the tree.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mar Dominguez <mar@talkjune.com>
> ---
> Changes in v2:
> - Check !rec instead of !found in ocfs2_get_refcount_rec(): when the
>   leftmost leaf of a multi-leaf tree empties via
>   ocfs2_remove_refcount_extent(), l_recs[0].e_cpos is non-zero and a
>   later reflink below it validly leaves found == 0 with
>   rec == &el->l_recs[0] so ocfs2_adjust_refcount_rec() can lower the
>   leaf's rf_cpos.  Thanks to Sashiko AI review for catching this.
> - Verified with a regression test that empties the leftmost leaf of a
>   2-leaf tree and reflinks a cluster below the remaining leaf's e_cpos
>   (failed with -EROFS on v1, succeeds on v2), plus re-ran the crafted
>   image tests.
> 
> Not in this patch: the extent list in an xattr value root (inode, xattr
> block or bucket) has the same two unchecked fields; a getxattr() reads
> past it and a growing setxattr() writes past it.  ZhengYuan Huang posted
> checks for it in April [3], which no longer apply after this year's xattr
> validators.  I have a version that checks it when the block is read,
> tested the same way, if that is wanted.  The crafted images are
> available privately on request.
> 
> [3] https://lore.kernel.org/ocfs2-devel/20260423085520.2180830-1-gality369@gmail.com/
> 
>  fs/ocfs2/refcounttree.c | 50 ++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 47 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 4f13b5a6fa..717dbfb6c0 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -147,10 +147,31 @@ static int ocfs2_validate_refcount_block(struct super_block *sb,
>  	/*
>  	 * rf_records (rl_count/rl_used/rl_recs[]) is only meaningful when
>  	 * this block is not an interior tree block (OCFS2_REFCOUNT_TREE_FL);
> -	 * in that case the same union bytes hold an extent list (rf_list)
> -	 * instead, which is validated by ocfs2_validate_extent_block().
> +	 * in that case the same union bytes hold the root extent list
> +	 * (rf_list) instead.  ocfs2_validate_extent_block() only checks
> +	 * the extent blocks below the root, so check rf_list here.
>  	 */
> -	if (!(le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL)) {
> +	if (le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL) {
> +		if (le16_to_cpu(rb->rf_list.l_count) !=
> +		    ocfs2_extent_recs_per_rb(sb)) {
> +			rc = ocfs2_error(sb,
> +					 "Refcount block #%llu has an invalid l_count of %u\n",
> +					 (unsigned long long)bh->b_blocknr,
> +					 le16_to_cpu(rb->rf_list.l_count));
> +			goto out;
> +		}
> +
> +		if (!rb->rf_list.l_next_free_rec ||
> +		    le16_to_cpu(rb->rf_list.l_next_free_rec) >
> +		    le16_to_cpu(rb->rf_list.l_count)) {
> +			rc = ocfs2_error(sb,
> +					 "Refcount block #%llu has an invalid l_next_free_rec of %u (l_count %u)\n",
> +					 (unsigned long long)bh->b_blocknr,
> +					 le16_to_cpu(rb->rf_list.l_next_free_rec),
> +					 le16_to_cpu(rb->rf_list.l_count));
> +			goto out;

Seems we'd better also reject l_tree_depth >= OCFS2_MAX_PATH_DEPTH here.
Otherwise in refcount write path:
et_root_el = &rb->rf_list
  ocfs2_new_path_from_et
    ocfs2_new_path

It hits BUG_ON(le16_to_cpu(root_el->l_tree_depth) >= OCFS2_MAX_PATH_DEPTH)
before __ocfs2_find_path's graceful ocfs2_error() depth check.

Thanks,
Joseph

> +		}
> +	} else {
>  		if (le16_to_cpu(rb->rf_records.rl_count) !=
>  		    ocfs2_refcount_recs_per_rb(sb)) {
>  			rc = ocfs2_error(sb,
> @@ -1126,6 +1147,7 @@ static int ocfs2_get_refcount_rec(struct ocfs2_caching_info *ci,
>  	struct super_block *sb = ocfs2_metadata_cache_get_super(ci);
>  	struct ocfs2_refcount_block *rb =
>  			(struct ocfs2_refcount_block *)ref_root_bh->b_data;
> +	struct ocfs2_refcount_block *leaf_rb;
>  
>  	if (!(le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL)) {
>  		ocfs2_find_refcount_rec_in_rl(ci, ref_root_bh, cpos, len,
> @@ -1167,6 +1189,13 @@ static int ocfs2_get_refcount_rec(struct ocfs2_caching_info *ci,
>  		}
>  	}
>  
> +	if (!rec) {
> +		ret = ocfs2_error(sb,
> +				  "refcount tree %llu has an empty extent list\n",
> +				  (unsigned long long)ocfs2_metadata_cache_owner(ci));
> +		goto out;
> +	}
> +
>  	if (found) {
>  		ret = ocfs2_get_refcount_cpos_end(ci, ref_root_bh,
>  						  eb, el, i, &cpos_end);
> @@ -1186,6 +1215,21 @@ static int ocfs2_get_refcount_rec(struct ocfs2_caching_info *ci,
>  		goto out;
>  	}
>  
> +	/*
> +	 * ocfs2_validate_refcount_block() only checks rf_records of
> +	 * blocks without OCFS2_REFCOUNT_TREE_FL, so a leaf must not
> +	 * carry it.
> +	 */
> +	leaf_rb = (struct ocfs2_refcount_block *)ref_leaf_bh->b_data;
> +	if (le32_to_cpu(leaf_rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL) {
> +		ret = ocfs2_error(sb,
> +				  "refcount tree %llu has a tree block %llu as a leaf\n",
> +				  (unsigned long long)ocfs2_metadata_cache_owner(ci),
> +				  (unsigned long long)ref_leaf_bh->b_blocknr);
> +		brelse(ref_leaf_bh);
> +		goto out;
> +	}
> +
>  	ocfs2_find_refcount_rec_in_rl(ci, ref_leaf_bh, cpos, len,
>  				      ret_rec, index);
>  	*ret_bh = ref_leaf_bh;
> 
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

