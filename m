Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820463;
	b=jauTjGn5VsD30h0rRvDu6SMJGzamKMFZfo3h6U7Napma8TlOcnZTSQYHIGIJFL9fCqeH
	 0fXE/EZVVWRUPyqyi6H3xkzhAGP73lMHcGmoO21sFbIs6CKGBJYISMMZGsoWCi+eT3iOv
	 twSVmdX/MY9pYwwsM7CHolNKx0DR0Rd9muQhIgWg+i90e0WulF64O2yT2WIrraSYEN0vT
	 N4vrMt8Ymj40v/47EXPllE63SGCEAAtDuzP9rXGL8LD3/6H39C7MCab/DWjlnjrrbozEv
	 m/RFlbCVTLZ7n7Vz+6AB1P+XJW02PeYoyxzM4NOdKYAvLHvgBEjvgLbr5xgTPC1NyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820463;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ioJAjaLt1pkfhobzuD+Al4yZGxVpa1GuV61K+usVwdE=;
	b=XBhCK6BfiFrHirUZa0OYM8zBo3HMMftJdQ7bCOX5SJyPhmYQAi8lRVaAuoyCFKIrLivV
	 SAAJzZBa+HiHC04cYPONWhEoAZo/hYvvK3cW+SJ9smsYWi/ipr+Ddwe7Yw+cfWG0u+p/2
	 A8kDCprXpc+0/uVV8a4aRSZ0j1B5WyAJ0wg2iKRmpsR1JJAoNW6AhCRoaheyVpvzJsN+m
	 Fv4N/8Za2oCJDxYAjwHfxj6LUvKh/HqkgjYH3FAQuRQFcnqlPA5f/vMDqiPG2TMuJ3df8
	 gtzlweDE98JxFtX3bqBAUMUB9dqTvwUE7kDsXWlmKKstNRErHvnTkUWJ7fsOfCEkSrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vyqElf9z;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A452606A32D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A452606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vyqElf9z
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820460; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ioJAjaLt1pkfhobzuD+Al4yZGxVpa1GuV61K+usVwdE=;
	b=vyqElf9zT1o8SLFLBDMbKBjq5slvPpZZzc7tljEFpFLqcwYJTzmAzaeoZlnEmfmXjQ5OQzqpMsUAHG5IQ3j7FqizM928jb/SPR8PLnzrMxg8duBlyLhbnpxIzJSXH7FRLAb4uOw1DY3Itjaa6E3MRujIe58FXXgqt15cRboZsuo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R371e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtlWbA_1796820459;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtlWbA_1796820459 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:47:39 +0800
Message-ID: <a34932db-9c30-443d-8c47-0a55ed79f4d7@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:47:39 +0800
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
Subject: Re: [PATCH v6 10/12] ocfs2: copy all xattr names and values when
 converting a block
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <8237025e761a0c860ecf49574c6ec743352a34a5.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <8237025e761a0c860ecf49574c6ec743352a34a5.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_cp_xattr_block_to_bucket() starts copying names and values at
> the offset in the last entry. Resizing an earlier xattr can move its
> name and value to a lower offset without changing its position in the
> entry array. If the block then fills up, conversion skips those bytes
> and the resized attribute can no longer be found.
> 
> Find the lowest name offset across all entries, as the block allocator
> already does, and copy from there to the end of the block.
> 
> Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 27 +++++++++++++--------------
>  1 file changed, 13 insertions(+), 14 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index a1c8f56240c0..912b9d7cbc1f 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -2072,11 +2072,10 @@ static int ocfs2_xa_block_can_reuse(struct ocfs2_xa_loc *loc,
>  		namevalue_size_xi(xi);
>  }
>  
> -static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
> +static int ocfs2_xattr_min_offset(struct ocfs2_xattr_header *xh, int free_start)
>  {
> -	struct ocfs2_xattr_header *xh = loc->xl_header;
>  	int i, count = le16_to_cpu(xh->xh_count);
> -	int offset, free_start = loc->xl_size;
> +	int offset;
>  
>  	for (i = 0; i < count; i++) {
>  		offset = le16_to_cpu(xh->xh_entries[i].xe_name_offset);
> @@ -2087,6 +2086,11 @@ static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
>  	return free_start;
>  }
>  
> +static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
> +{
> +	return ocfs2_xattr_min_offset(loc->xl_header, loc->xl_size);
> +}
> +
>  static int ocfs2_xa_block_check_space(struct ocfs2_xa_loc *loc,
>  				      struct ocfs2_xattr_info *xi)
>  {
> @@ -4799,7 +4803,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  	int i, blocksize = inode->i_sb->s_blocksize;
>  	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
>  	u16 offset, size, off_change;
> -	struct ocfs2_xattr_entry *xe;
>  	struct ocfs2_xattr_block *xb =
>  				(struct ocfs2_xattr_block *)xb_bh->b_data;
>  	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
> @@ -4816,11 +4819,8 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  		memset(bucket_block(bucket, i), 0, blocksize);
>  
>  	/*
> -	 * An empty block has no names or values to carry over, and the
> -	 * xh_entries[count - 1] below would be xh_entries[-1].  Leave the
> -	 * bucket empty, but carry over the hash ocfs2_xa_remove_entry() left
> -	 * in the block's xh_entries[0] so that the bucket still holds the key
> -	 * it is looked up by.
> +	 * An empty bucket still needs the hash ocfs2_xa_remove_entry()
> +	 * left in the block's first entry.
>  	 */
>  	if (!count) {
>  		xh->xh_num_buckets = cpu_to_le16(1);
> @@ -4831,13 +4831,12 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  	}
>  
>  	/*
> -	 * Since the xe_name_offset is based on ocfs2_xattr_header,
> -	 * there is a offset change corresponding to the change of
> -	 * ocfs2_xattr_header's position.
> +	 * Resizing an xattr can move its name/value pair below the last
> +	 * entry's pair. Copy from the lowest name offset in the block.
>  	 */
>  	off_change = offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
> -	xe = &xb_xh->xh_entries[count - 1];
> -	offset = le16_to_cpu(xe->xe_name_offset) + off_change;
> +	offset = ocfs2_xattr_min_offset(xb_xh, blocksize - off_change);
> +	offset += off_change;
>  	size = blocksize - offset;
>  
>  	/* copy all the names and values. */

