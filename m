Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640236;
	b=NkISpkhaPLkpo+f0V6rDHTTY6DGHLPIl/qxNxt7oeiPQqRADB6kS9+ZGWqZrdTyNsndY
	 0GnsAiSulK41jABfr7dLZydMTchbosF1DC+7s8Npb6ipKpadm1wUPGHl/aNQiEYM+vuRd
	 gGZTQUuTgnimYfuWTVFz4d8YoETdSJK7CoF2NH5i+Hki3R+JEa1zFMlrpunkCpDJkRcEY
	 vCNOtQfvlUejguGIEKph8LU0f9J2j5GETm49OQvjxGNrjEHfiAOCayLJOF4bh44ETKCoo
	 +vcZzdFKwuZqmpn1Zu22jcLs0i+RPvinPZk7Ziv0mEiORthtLFQ4QcwpSURsoodeBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640236;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=urtn0kOX6lIz1xcf0IdbijMPfmrBiNuT+9n6s/l0wu0=;
	b=BbNNRC0aqZp07ypNWRS7SOMrgShyNaakHYtryAgcp0fm6u8BcplUpAiHQGqDwYHwN/S0
	 mfnuczLxFOhVaODA+1NphFxpcQYGvuYaawydeavceTUn0DvBTIfYG1LIPhKis0aswEeuP
	 Oom9ieXHQ+st8el/I2sksowq0fVwjMP+9hsDs+r5o0qNdjHE3j2EdAMQeMB2pFGe1iqb5
	 utV9+q6qT0APjCJr2WpvSYPXXq4ptGQYxa3Idsg3q40vRtCpNCR1bCIfxehg7bHdwu112
	 x+siOSMstOfCu+db5jZkutqxVMPYfSHXtl9vEon3PDQZ4wukComqqZrZ80LPfmjBIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wU1DLnFH;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2679606A32E
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 00:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2679606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wU1DLnFH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797640227; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=urtn0kOX6lIz1xcf0IdbijMPfmrBiNuT+9n6s/l0wu0=;
	b=wU1DLnFHbOTY7rR05NDOAndISoiihjwM/B5D9v5cDhJOSeDXITYQzyO/h5mY2GDUjgyWzoYbrBAEmYEtwuEklw6M/AvsjvUmDxml/iN2pfPTnoYLTt2j60/Lq7fKXJI8u320QAo/ZMtfe3wCmAbzOEEWk12+PeUJ13o4zmUlZec=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHfa9.o_1797640225;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHfa9.o_1797640225 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 08:30:26 +0800
Message-ID: <942a5905-90aa-4285-b54b-c75e9d8ad2a5@linux.alibaba.com>
Date: Sat, 19 Dec 2026 08:30:25 +0800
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
Subject: Re: [PATCH v8 06/12] ocfs2: validate the extent list in external
 xattr value roots
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
 <32efe1e2b61fdc8e0b3e48b4e24fa6db1cc778ee.1797582668.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <32efe1e2b61fdc8e0b3e48b4e24fa6db1cc778ee.1797582668.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 4:32 PM, Siddh Raman Pant wrote:
> OCFS2 stores a large extended attribute's value in data clusters.
> After the attribute name it stores the root of an extent tree that
> locates those clusters. The root has room for one extent record. That
> record describes a contiguous run of clusters in a leaf root or points
> to a child block in a deeper tree.
> 
> The root can fit in its block even when its on-disk counts are wrong.
> l_count gives the root's capacity and l_next_free_rec gives the number
> of records in use. If the latter exceeds one, getxattr() can scan past
> the root looking for a cluster. If one record is in use and l_count
> is two, the allocator sees a free slot. Growing the value into a
> second, noncontiguous run can then write an extent record past the
> root. If the root ends at a block boundary, the write goes beyond the
> buffer.
> 
> Validate both counts before passing the root to the extent code. The
> single slot is in use when the value owns clusters. Check the depth
> against the extent path capacity and require an interior root to have
> a child record and a pointer to the last leaf block. Inode deletion can
> journal a zero-length external value after freeing its clusters, so
> accept its empty root with one unused slot.
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/xattr.c | 67 ++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 724c6e2a9d4a..2c8a06c6f1bf 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -265,6 +265,61 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
>  	return 0;
>  }
>  
> +static int ocfs2_validate_xattr_value_root(struct super_block *sb, u64 blkno,
> +					   struct ocfs2_xattr_entry *xe,
> +					   const void *value)
> +{
> +	struct ocfs2_xattr_value_root xv;
> +	u16 count, next_free, depth;
> +	u32 clusters;
> +	u64 last_eb_blk;
> +
> +	if (ocfs2_xattr_is_local(xe))
> +		return 0;
> +
> +	/* Name/value pairs need not be aligned for 64-bit accesses. */
> +	memcpy(&xv, value, sizeof(xv));
> +	count = le16_to_cpu(xv.xr_list.l_count);
> +	next_free = le16_to_cpu(xv.xr_list.l_next_free_rec);
> +	depth = le16_to_cpu(xv.xr_list.l_tree_depth);
> +	clusters = le32_to_cpu(xv.xr_clusters);
> +	last_eb_blk = le64_to_cpu(xv.xr_last_eb_blk);
> +
> +	/*
> +	 * OCFS2_XATTR_ROOT_SIZE leaves room for one extent record after
> +	 * the header. An empty root keeps that slot available for growth.
> +	 * Once clusters are allocated, lookup needs the record to find them.
> +	 */
> +	if (count != 1 || next_free != !!clusters)
> +		return ocfs2_error(sb,
> +				   "Invalid xattr value root in block %llu: count %u, next free %u, clusters %u\n",
> +				   (unsigned long long)blkno, count, next_free,
> +				   clusters);
> +
> +	/*
> +	 * A leaf root maps the data directly. An interior root uses its
> +	 * record to point to a child and tracks the rightmost leaf in
> +	 * xr_last_eb_blk. The root itself takes one slot in an ocfs2_path.
> +	 */
> +	if (depth >= OCFS2_MAX_PATH_DEPTH || (depth && !next_free) ||
> +	    !!depth != !!last_eb_blk)
> +		return ocfs2_error(sb,
> +				   "Invalid xattr value root in block %llu: depth %u, last extent block %llu\n",
> +				   (unsigned long long)blkno, depth,
> +				   (unsigned long long)last_eb_blk);
> +
> +	/*
> +	 * Inode deletion can journal a bucket after truncating an external
> +	 * value to zero. The entry still has a root at that point, and
> +	 * truncation has already removed all its data extents.
> +	 */
> +	if (!le64_to_cpu(xe->xe_value_size) && clusters)
> +		return ocfs2_error(sb,
> +				   "Empty external xattr in block %llu has %u clusters\n",
> +				   (unsigned long long)blkno, clusters);
> +
> +	return 0;
> +}
>  
>  static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
>  					     struct ocfs2_xattr_header *xh,
> @@ -1180,6 +1235,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  			return ocfs2_error(sb,
>  					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
>  					   (unsigned long long)blkno, i);
> +
> +		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
> +						      (void *)xh + value_offset);
> +		if (ret)
> +			return ret;
>  	}
>  
>  	return 0;
> @@ -1301,6 +1361,7 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  		size_t block_off = name_offset >> sb->s_blocksize_bits;
>  		size_t block_offset = name_offset % nv_limit;
>  		size_t value_offset;
> +		const void *value;
>  
>  		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
>  		if (ret)
> @@ -1327,6 +1388,12 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  			return ocfs2_error(sb,
>  					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
>  					   (unsigned long long)blkno, i);
> +
> +		value = bucket_block(bucket, block_off) + value_offset;
> +		ret = ocfs2_validate_xattr_value_root(sb, blkno + block_off,
> +						      xe, value);
> +		if (ret)
> +			return ret;
>  	}
>  
>  	return 0;

