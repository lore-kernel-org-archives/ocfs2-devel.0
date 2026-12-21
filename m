Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838048;
	b=KlWsiw9QqccTset7NNDxduh4eH6EPLwMNfIUDpAfgFxIfOZc3AuJMzuwpG0dGYTCrJmJ
	 mNH+1pOpOaW8IlPTylFoePntBGuuQyqPUifIVM8dJvQnrnL3cDK4YlokigeT/cGgDJnY8
	 su6BWptBgggYQTV55XT/sav38alkCimHhM1ECIpLrw0mwPbWjttgJtqW6oiZPPj4UZaKH
	 OGT1Sp7uBWw4zPuwlIh3OHIloJEktPSbO8HISRhNDgYN1xzrqFGCyGeppwTXPbYolTeh3
	 /avzeFfbOe/pxvbpzTdXSCXfpAfEIkhvpOTIp7pztkhh08oFy87XaqZdd2jqtZ0zbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838048;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Y1ab/Y4ZCk3zVAuUCQRDEZ3Wk3rdccnnjVdIEXc2r4g=;
	b=sL9/oKBJVfE6H/A8Ej/aJKGLD73UFyhdRlw1iAOLw1koMuCnGbvpqMaMwJFXwwE02f8N
	 8yyMCqYKB86dWAJCqnhsoyHKUBOZn5/Vg/Vc7XhuPxgFdNYY1yvytlxpKL4xozYGbrIUf
	 1WjG1sbAvBS/pImimQqKo+LWaVCkXaJNA0W2oXDfQZ1GJ+CJ7ORFQhru2vjy2VFGV4d9h
	 6tMk7kBU3ELEGDyfa0uWlbrAojdrHSUTFUErHxUroE+tJlWDVqjUen7ltDJsKmZRepX2Z
	 4UYrRkKC86XIHS1eqvrlpvFkmHOq4bz/q3RJK0ax2jpBW1m5lqoSVdI9AweuQ+TleNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=onracm3q;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2782606A333
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 07:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2782606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=onracm3q
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797838045; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Y1ab/Y4ZCk3zVAuUCQRDEZ3Wk3rdccnnjVdIEXc2r4g=;
	b=onracm3qPZSEQRgr94HbvOPe6SL6852O/VJbXmdsce+VkSAJW2Iwh9evhHnzTX9Unag1rq+gbQv1xldxu+S7ZVjwnjo2sA0vlhYo2QwCe+asHCTMAy90dn99e5qm0InxHEuEUbRDfkE4a3N4CdXrvr/AiMdZf4z6h8LqzeXS1OU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R241e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHnFmCF_1797838042;
Received: from 30.221.146.12(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHnFmCF_1797838042 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:27:23 +0800
Message-ID: <b84e244d-b4d2-4241-8d01-19b61bf0408a@linux.alibaba.com>
Date: Mon, 21 Dec 2026 15:27:22 +0800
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
Subject: Re: [PATCH] ocfs2: reserve extend credits in
 ocfs2_add_refcount_flag()
To: Heming Zhao <heming.zhao@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yifan Deng <cucdylandeng@gmail.com>, stable@vger.kernel.org
References: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
 <d1a2cc6e-be32-4181-86de-7eec1e199526@suse.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <d1a2cc6e-be32-4181-86de-7eec1e199526@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Andrew,

Could you please pick this fix?
Now it already has Heming's Reviewed-by.

Thanks,
Joseph

On 12/21/26 9:13 AM, Heming Zhao wrote:
> On 12/19/26 21:39, Joseph Qi wrote:
>> ocfs2_add_refcount_flag() reserves metadata blocks for a data extent tree
>> split via ocfs2_extend_meta_needed(data_et->et_root_el), but starts the
>> transaction with only credits = 1 plus the refcount-tree credits from
>> ocfs2_calc_refcount_meta_credits().  It never adds
>> ocfs2_calc_extend_credits() for data_et itself.
>>
>> ocfs2_mark_extent_refcounted() can split data_et and grow the tree
>> (ocfs2_grow_tree() -> ocfs2_shift_tree_depth() / ocfs2_add_branch()).
>> When the extent list is full, dirtying the root, the edge blocks, the new
>> extent block and the suballocator bitmap consumes more credits than were
>> reserved, so jbd2_journal_dirty_metadata() hits
>> WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), returns -ENOSPC and
>> aborts the journal, forcing the filesystem read-only:
>>
>>    WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata
>>    ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
>>    ocfs2_grow_tree (fs/ocfs2/alloc.c:1476)
>>    ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
>>    ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
>>    ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
>>    ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:3753)
>>    ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
>>    ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
>>    vfs_copy_file_range (fs/read_write.c:1581)
>>
>> This is reachable on a clean refcount-enabled volume with no fault
>> injection: a file whose inode extent list is full, reflinked in a way
>> that splits an extent.
>>
>> Initialize credits with ocfs2_calc_extend_credits(sb, data_et->et_root_el)
>> instead of 1.  That already accounts for the root_el / dinode update plus
>> the suballocator and extent-block updates, matching what
>> ocfs2_lock_refcount_allocators() does for ocfs2_add_refcounted_extent().
>>
>> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
>> Closes: https://lore.kernel.org/ocfs2-devel/20261219061426.3847801-1-cucdylandeng@gmail.com/
>> Fixes: 110a045aca62 ("ocfs2: Add normal functions for reflink a normal file's extents.")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> 
> Looks good to me
> Reviewed-by: Heming Zhao <heming.zhao@suse.com>
>> ---
>>   fs/ocfs2/refcounttree.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
>> index 44a191f7e352..9aab4de178b3 100644
>> --- a/fs/ocfs2/refcounttree.c
>> +++ b/fs/ocfs2/refcounttree.c
>> @@ -3768,12 +3768,13 @@ int ocfs2_add_refcount_flag(struct inode *inode,
>>   {
>>       int ret;
>>       handle_t *handle;
>> -    int credits = 1, ref_blocks = 0;
>> +    int credits = 0, ref_blocks = 0;
>>       struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
>>       struct ocfs2_alloc_context *meta_ac = NULL;
>>         /* We need to be able to handle at least an extent tree split. */
>>       ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);
>> +    credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el);
>>         ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
>>                              ref_ci, ref_root_bh,

