Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815208;
	b=ySWw7lLE7qjSecPBPUhbD/NxICPKWYclYJL3uSBIX+hRO422iTEeT2lQEmwkMsm4/2hO
	 JpC+WDLSjrA2zdZhKF72kRmNXYmIWRhrMC5ShAIuyMBxHCXZeUqhvzXuoVgeFUbfiFgM4
	 J5zWTsGRRmom6HZVPrIJviYMeGonbPpZd3UcTHKFEm3rdTH1PhBaDvORdNx8kdNe4LwJc
	 qtDK7uHFmlnGKHt34HMf6IdcbX5LYpyn6Pamr/Grk3tOoNOBCWzy+mEWsyVsliVBUf/w9
	 mzi5xdi0z8ldco/7+PmQvkoJW5M83QCxmHLeahplFHcT4I+ODSsuW1Cwb7I1k3uc3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815208;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=o/JXORtVkiOqZRtNGs5at7wljQtzcal3fWsYEUgKckI=;
	b=2eRtNrKlcYGjRbDjVCt+lua+jSjj0dtEzU2zoOzvT3pxJfovVj9j9zT/ycSr+Oy4LHRU
	 PedIA/8eAr9fN61YANzE8RNWnXo07dXfxMfWNc/+JmmHNmCzYb6yW7MHyY03S8WSB/oV4
	 T0t3eKOD8zHbq1GglTfkHqK92BbJ+q3ZPU6hCg9cuD9Ky5aZrGPXiXX4MjZdoXLK1NkLN
	 G5N2m92ekmSy+PBxFgN0apqfl2TrA72HoXldIly1DTT0txK+ndWbD2iZGpfXSkBCjyC5C
	 N1qrye9MUuD+h8HJYiErOyyZyFCo4zzjN5BW6o3UIEIjEjbvEy/hDVirNW1Mq02wGsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kJL4razW;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFD5606A33E
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFD5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kJL4razW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796815202; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=o/JXORtVkiOqZRtNGs5at7wljQtzcal3fWsYEUgKckI=;
	b=kJL4razWD7kbKeCyAxOi/v+oVdU/8shZD99NJ+51nXxQWgjb0F8B4VkNua3qy5AMH0w/GHUpo1thq9eZ7zF5iqfjmxkoLz4D5brniVNd8a0Zy0WJAVbXndZ90HJfzoHo4yDNE1WOITtQv1ZOgFcbPA623IK/r+dGdp/TN0CblRQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R441e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtTnzh_1796815201;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtTnzh_1796815201 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:20:01 +0800
Message-ID: <bae46df9-45b7-4bc7-9617-040d013e20fb@linux.alibaba.com>
Date: Wed, 9 Dec 2026 19:20:00 +0800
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
Subject: Re: [PATCH v6 04/12] ocfs2: check the layout of cached xattr blocks
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <e30ca3d66920b91079d53750cfe3e48fdb16155f.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <e30ca3d66920b91079d53750cfe3e48fdb16155f.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> An inode's metadata cache records disk block numbers. A cache hit
> skips the read validator, even if the block entered the cache through
> a different path. In particular, an external xattr value is plain data
> and reading it does not run a metadata validator.
> 
> On a corrupt filesystem, an inode can point to its own on-disk inode
> as its xattr block. Lookup then interprets inode fields as attribute
> names and values. Another way to reach the same bypass is for an
> external value and the inode's xattr block to share a disk block.
> Reading the value first lets subsequent xattr operations use entries
> that would have failed validation on a disk read. If setxattr()
> reuses an entry whose value size is zero but whose extent root still
> claims allocated clusters, resizing can fail. The error path assumes
> the old size was nonzero and hits BUG_ON(!orig_value_size).
> 
> Reject a pointer to the inode itself and check the block layout on
> every xattr block lookup. Keep the layout check in the disk validator
> too, so a malformed block fails before the read can mark it cached.
> Keep checksum verification in the disk validator because a dirty
> buffer can carry its previous checksum until the journal freezes it
> for writing.
> 
> Fixes: 970e4936d7d1 ("ocfs2: Validate metadata only when it's read from disk.")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
> Link: https://sashiko.dev/#/patchset/cover.1796629656.git.siddh.raman.pant@oracle.com?part=7
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
> ---
>  fs/ocfs2/xattr.c | 38 +++++++++++++++++++++++++++++++-------
>  1 file changed, 31 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index d9ce7a79a92f..9a7e73a5a87c 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -416,6 +416,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  					     size_t region_size);
>  static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  				       u64 blkno);
> +static int ocfs2_check_xattr_block_layout(struct super_block *sb,
> +					  struct buffer_head *bh);
>  
>  /* Read the xattr bucket at xb_blkno */
>  static int ocfs2_read_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
> @@ -497,7 +499,6 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
>  				      struct buffer_head *bh)
>  {
>  	int rc;
> -	struct ocfs2_extent_list *el;
>  	struct ocfs2_xattr_block *xb =
>  		(struct ocfs2_xattr_block *)bh->b_data;
>  
> @@ -514,9 +515,15 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
>  	if (rc)
>  		return rc;
>  
> -	/*
> -	 * Errors after here are fatal
> -	 */
> +	return ocfs2_check_xattr_block_layout(sb, bh);
> +}
> +
> +static int ocfs2_check_xattr_block_layout(struct super_block *sb,
> +					  struct buffer_head *bh)
> +{
> +	struct ocfs2_extent_list *el;
> +	struct ocfs2_xattr_block *xb =
> +		(struct ocfs2_xattr_block *)bh->b_data;
>  
>  	if (!OCFS2_IS_VALID_XATTR_BLOCK(xb)) {
>  		return ocfs2_error(sb,
> @@ -613,12 +620,29 @@ static int ocfs2_read_xattr_block(struct inode *inode, u64 xb_blkno,
>  	int rc;
>  	struct buffer_head *tmp = *bh;
>  
> +	if (xb_blkno == OCFS2_I(inode)->ip_blkno)
> +		return ocfs2_error(inode->i_sb,
> +				   "Inode %llu points to itself as its xattr block\n",
> +				   (unsigned long long)xb_blkno);
> +
>  	rc = ocfs2_read_block(INODE_CACHE(inode), xb_blkno, &tmp,
>  			      ocfs2_validate_xattr_block);
> +	if (rc)
> +		return rc;
>  
> -	/* If ocfs2_read_block() got us a new bh, pass it up. */
> -	if (!rc && !*bh)
> -		*bh = tmp;
> +	/**

Seems you mixes kernel doc and plain explanatory comment.

Thanks,
Joseph
 
> +	 * A cache hit can return a block previously read as external value
> +	 * data. Check its layout before interpreting it as xattr metadata.
> +	 * Only verify ECC on disk reads because the journal updates the
> +	 * checksum when it freezes the buffer for writing.
> +	 */
> +	rc = ocfs2_check_xattr_block_layout(inode->i_sb, tmp);
> +	if (!*bh) {
> +		if (rc)
> +			brelse(tmp);
> +		else
> +			*bh = tmp;
> +	}
>  
>  	return rc;
>  }

