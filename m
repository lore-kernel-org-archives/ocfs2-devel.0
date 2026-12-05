Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796459131;
	b=wR0qbLtFRmquR7clY9vPEQc4GCon6fBgMuvChX6D9uI0IbZNt7VCGatkyrHj6mRepqnR
	 RbxC2FF2fg3Ka1Bc6IKmrHuNRg54hLofw1gyxrCouBrL/DgwEtKtjw9pjE8xeAZQTDFo5
	 vmcpx1ak9EgkiYn28MF6mvxtTQjrEBEA/QZzgmExpTRCFNuGF0/aCiQlAnUFMxUMEIxzF
	 D2VXdlXgzYi8e39tLdIqG2JviCeBiy6U0HjMBRyfCRVL65CJC7hmkwNgYGmZNmkutqoG1
	 P6/CxyMIA05FDc0jCYsXyi9QSm9DnzLVXrNa/RDxm+IjTZ2riGhD6bRbtZAcNcHZ0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459131;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5TRRiuvu/VKIY4TM4gH+0wwh+62FbNJQBAlIyYLCC58=;
	b=G0n9xTtP1iJs73ltqUbhPrwKOwn+UU9NezQBiWUgfQaWC5YBgGurodm7NaNL3KERCkn0
	 2uN/goMt/TzzQtdTCUZdPxpgEmIwS6Pa0AhNxOC3rilrA1Rdb+Bpt3Z6t7asTwnwy+aI2
	 b46qGITpdXvZdVP2KTkwr37ZSumRphY6kAMwhpmqOC2YXBNyGPrrSFHdt/xlk51sETcua
	 ApmFgs9v0jlwiUw2+wCYtiKv0LB2GWvlXnvLOcliPYx93QHyGGHjMGZfSED3cvaih40Zk
	 fQbmFCf6hKvWTolHfnAr/l0tBF7VnwFxrU+UJBGQKFLqM2bMCCoInsWv82dCbJo482g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LdeqHdoj;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7C1606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 08:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LdeqHdoj
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796459126; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=5TRRiuvu/VKIY4TM4gH+0wwh+62FbNJQBAlIyYLCC58=;
	b=LdeqHdojtwyi6L9Tcyq06tgeczOt1KiBCCJZSsYIDmx+CRH03u0U7dYcQgInpEQFBoo1RH0AU3g0PLONWQgL3UqHRhErLmfQAz3sZmJtNmOwVAxkRoiFc5dWk9Is91LjLinPT+GdrvCUsFQtO3GdFgTIVF84IpYMeXYkw+ZRg7Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R731e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGJCoAd_1796459124;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGJCoAd_1796459124 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 16:25:25 +0800
Message-ID: <2ba59a19-0b04-49ad-b7db-333075983532@linux.alibaba.com>
Date: Sat, 5 Dec 2026 16:25:24 +0800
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
Subject: Re: [PATCH v16 01/10] ocfs2: Add new ocfs2_map_blocks() to introduce
 iomap feature
To: Heming Zhao <heming.zhao@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, hch@lst.de
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261203124037.4112319-1-joseph.qi@linux.alibaba.com>
 <20261203124037.4112319-2-joseph.qi@linux.alibaba.com>
 <f1c990be-4a77-48d7-bb21-f21c1d708f4c@suse.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <f1c990be-4a77-48d7-bb21-f21c1d708f4c@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/4/26 9:53 PM, Heming Zhao wrote:
> On 12/3/26 20:40, Joseph Qi wrote:
>> From: Heming Zhao <heming.zhao@suse.com>
>>
>> As part of migrating OCFS2 DIO read/write code paths towards the modern
>> and performant iomap framework, here introduces ocfs2_map_blocks() to
>> replace the legacy, high-overhead buffer_head based block mapping
>> routines.
>>
>> In addition, OCFS2_MAP_* flags are defined to bridge OCFS2 internal block
>> mapping flags with the iomap API requirements.
>>
>> Subsequent iomap integration patches will build on this core block mapping
>> routine. The implementation draws inspiration from ext4_map_blocks().
>>
>> Signed-off-by: Heming Zhao <heming.zhao@suse.com>
>> Reviewed-by: Christoph Hellwig <hch@lst.de>
>> Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
>> ---
>>   fs/ocfs2/aops.c  | 70 ++++++++++++++++++++++++++++++++++++++++++++++++
>>   fs/ocfs2/aops.h  |  2 ++
>>   fs/ocfs2/ocfs2.h | 25 ++++++++++++++++-
>>   3 files changed, 96 insertions(+), 1 deletion(-)
>>
>> diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
>> index 4acdbb70882cd..64fcf6eb3d89b 100644
>> --- a/fs/ocfs2/aops.c
>> +++ b/fs/ocfs2/aops.c
>> @@ -126,6 +126,76 @@ static int ocfs2_lock_get_block(struct inode *inode, sector_t iblock,
>>       return ret;
>>   }
>>   +/* ocfs2 never allocates in this function */
>> +int ocfs2_map_blocks(struct inode *inode, struct ocfs2_map_block *map,
>> +            int flags)
>> +{
>> +    int err = 0;
>> +    unsigned int ext_flags;
>> +    u64 max_blocks = map->len;
>> +    u64 p_blkno, count, past_eof;
>> +    struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
>> +    int create = flags & OCFS2_GET_BLOCKS_CREATE;
>> +
>> +    if (OCFS2_I(inode)->ip_flags & OCFS2_INODE_SYSTEM_FILE)
>> +        mlog(ML_NOTICE, "map_block on system inode 0x%p (%llu)\n",
>> +             inode, inode->i_ino);
>> +
>> +    err = ocfs2_extent_map_get_blocks(inode, map->lblk, &p_blkno, &count,
>> +                      &ext_flags);
>> +    if (err) {
>> +        mlog(ML_ERROR, "get_blocks() failed, inode: 0x%p, "
>> +             "block: %llu\n", inode, map->lblk);
>> +        goto bail;
>> +    }
>> +
>> +    if (max_blocks < count)
>> +        count = max_blocks;
>> +
>> +    map->pblk = p_blkno;
>> +    map->len = count;
>> +
>> +    /*
>> +     * If we see this on a sparse file system, then a truncate has
>> +     * raced us and removed the cluster. We treat this as a hole
>> +     * and skip setting the iomap flags. The caller will set
>> +     * iomap->type to IOMAP_HOLE.
>> +     */
>> +    if (create && map->pblk == 0 && ocfs2_sparse_alloc(osb))
>> +        goto bail;
>> +
>> +    if (p_blkno) {
>> +        if (ext_flags & OCFS2_EXT_UNWRITTEN)
>> +            map->flags |= OCFS2_MAP_UNWRITTEN;
>> +        else
>> +            map->flags |= OCFS2_MAP_MAPPED;
>> +    }
>> +
>> +    if (!ocfs2_sparse_alloc(osb)) {
>> +        if (map->pblk == 0) {
>> +            err = -EIO;
>> +            mlog(ML_ERROR,
>> +                 "iblock = %llu p_blkno = %llu blkno=(%llu)\n",
>> +                 (unsigned long long)map->lblk,
>> +                 (unsigned long long)map->pblk,
>> +                 (unsigned long long)OCFS2_I(inode)->ip_blkno);
>> +            mlog(ML_ERROR, "Size %llu, clusters %u\n",
>> +                 (unsigned long long)i_size_read(inode),
>> +                 OCFS2_I(inode)->ip_clusters);
>> +            dump_stack();
>> +            goto bail;
>> +        }
>> +    }
>> +
>> +    past_eof = ocfs2_blocks_for_bytes(inode->i_sb, i_size_read(inode));
>> +
>> +    if (create && (map->lblk >= past_eof))
>> +        map->flags |= OCFS2_MAP_NEW;
>> +
>> +bail:
>> +    return err;
>> +}
>> +
>>   int ocfs2_get_block(struct inode *inode, sector_t iblock,
>>               struct buffer_head *bh_result, int create)
>>   {
>> diff --git a/fs/ocfs2/aops.h b/fs/ocfs2/aops.h
>> index 114efc9111e43..8dd6edd7c1a13 100644
>> --- a/fs/ocfs2/aops.h
>> +++ b/fs/ocfs2/aops.h
>> @@ -42,6 +42,8 @@ int ocfs2_size_fits_inline_data(struct buffer_head *di_bh, u64 new_size);
>>     int ocfs2_get_block(struct inode *inode, sector_t iblock,
>>               struct buffer_head *bh_result, int create);
>> +int ocfs2_map_blocks(struct inode *inode, struct ocfs2_map_block *map,
>> +            int flags);
>>   /* all ocfs2_dio_end_io()'s fault */
>>   #define ocfs2_iocb_is_rw_locked(iocb) \
>>       test_bit(0, (unsigned long *)&iocb->private)
>> diff --git a/fs/ocfs2/ocfs2.h b/fs/ocfs2/ocfs2.h
>> index 8bee145e48887..0c2674615c3d6 100644
>> --- a/fs/ocfs2/ocfs2.h
>> +++ b/fs/ocfs2/ocfs2.h
>> @@ -515,7 +515,30 @@ struct ocfs2_super
>>       struct ocfs2_filecheck_sysfs_entry osb_fc_ent;
>>   };
>>   -#define OCFS2_SB(sb)        ((struct ocfs2_super *)(sb)->s_fs_info)
>> +/*
>> + * Logical to physical block mapping, used by ocfs2_map_blocks()
>> + *
>> + * This structure is used to pass requests into ocfs2_map_blocks()
>> + * as well as to store the information returned by ocfs2_map_blocks().
>> + * It takes less room on the stack than a struct buffer_head.
>> + */
>> +#define OCFS2_MAP_NEW            BIT(BH_New)
>> +#define OCFS2_MAP_MAPPED        BIT(BH_Mapped)
>> +#define OCFS2_MAP_UNWRITTEN        BIT(BH_Unwritten)
>> +#define OCFS2_MAP_FLAGS        (OCFS2_MAP_NEW | OCFS2_MAP_MAPPED |\
>> +                 OCFS2_MAP_UNWRITTEN)
>> +
> 
> sashiko didn't send review result to list/me, so I past them here:
> ```
> Do OCFS2_MAP_NEW, OCFS2_MAP_MAPPED, and OCFS2_MAP_UNWRITTEN need to be
> tied to BH_* bit positions?
> In ext4, EXT4_MAP_* mirrors BH_* because ext4_update_bh_state() copies
> map.m_flags directly into bh->b_state using EXT4_MAP_FLAGS.  Here,
> map->flags is never copied to or from bh->b_state, and OCFS2_MAP_FLAGS
> has no users anywhere in the series.
> Similarly, ocfs2_map_blocks() duplicates the bulk of ocfs2_get_block()
> right above it without refactoring ocfs2_get_block() to share the common
> mapping logic.
> Either share the mapping core between ocfs2_get_block() and
> ocfs2_map_blocks(), or define OCFS2_MAP_* with standalone bit positions
> and drop OCFS2_MAP_FLAGS.
> ```
> 
> I suggest keeping the current define style. Migrating direct IO to iomap
> is the first step, and we should plan to migrate buffered IO later. These
> BH_* defines may be useful at that time. If all the IO paths have been
> switched to iomap and the BH_* are no longer used, it won't be late to
> remove them.
> 
You can check the review result in:
https://sashiko.dev/#/?list=dev.linux.lists.ocfs2-devel

It seems sashiko updates so some unchanged commits now has new findinds.
I've sent out the v17 sereis to fix some of them. And the rest I'd like
to just leave them out of this series.

Thanks,
Joseph

