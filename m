Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640264;
	b=108ZE2XrHQw68P5wNfX9bLKEduXAlJZnmwcWBBc3h3+xNaVX2b2GvJb2cKGbsuPoTnFn
	 XoXA7Ze8u9ob5DSJNK6jKE0UeUseHJ+7wJztKN1v5TA1XXGRm6J8kpxAF0l8/Osc1iZrL
	 OXdmQGxDqe0YfutwDMcajOviBrGP7TBdxnKi4ovE2Bsf+5lLY7Q7Fdyfpvnh6nAROhorc
	 9Pl6OJzPLaCEh5BbgjkGjQm4UlmgAMlQgvyKPnd09e4e8J/u4yhhooVQgEub2sMX9Ry0c
	 4C05GmrgMyyp2jdJoyVbX0LvJrbvcXj536dOJTlMw+eeJc/kpfzMcRH/2eelO+kr0Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640264;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZDLmD4DQFZgGqbxH4mH4TI3JbNfW+FXoTJsOoWUjyb4=;
	b=hLtWSaqZ56O/KBg29uGvgHM6rV03bXe3RRiynCvyMk92TVml/Zu2KJDgvFgQWr66Nh18
	 p4Mm0IJ3TC0ktsP2tVro6bhQ9W2mmEyunTkf7W6QCsQrrtj+O/1ZudXw4loDQqQuiLjoU
	 wcsQ62WMGHGsCGb48UKDrrRcqN+pMUhlEQjIrRMMAkFiZADLKHV6Hm9w2eysi/aNYp2yn
	 MUMCfUzJgLI73+cyUDqp0/kWcpJ8651tepcYHSyr+3TrTM69hBDCn0ZDg4LYt1v4maPz3
	 bkThoBvQJoqxQnHfczhUn569IzC1zG7Sict1YutWclM3ebflkFrcaoh2+qJOHw5HqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZW79CuXr;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DD0606A32E
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 00:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DD0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZW79CuXr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797640261; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ZDLmD4DQFZgGqbxH4mH4TI3JbNfW+FXoTJsOoWUjyb4=;
	b=ZW79CuXrslmIwkpHUrUqff7sO++ySt0gj+2yVYWZnNAgN4tGjaSkSzTACPo+Qe3JOsnl4wauhwhQAL+9vrkgjC8H7WBCUXy0z7j5A2MnKc6nYwFD5XU22EaPXXRwX91GZboRl7XmVBbm705YHgdo/WlofmgH+YrTKeKPNylKaF8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHfaXO3_1797640260;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHfaXO3_1797640260 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 08:31:00 +0800
Message-ID: <a3548f81-62f2-40ab-93f4-b1bc92a9e6fe@linux.alibaba.com>
Date: Sat, 19 Dec 2026 08:30:59 +0800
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
Subject: Re: [PATCH v8 11/12] ocfs2: exclude holes from the xattr bucket's
 name/value length
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
 <49a7db58969bed684895968da0e97027e7d5c446.1797582668.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <49a7db58969bed684895968da0e97027e7d5c446.1797582668.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 4:32 PM, Siddh Raman Pant wrote:
> A reflink made without preserving security attributes copies the flat
> xattr block and drops the entries for ACLs and security xattrs. Their
> payloads can leave holes between a surviving name/value pair and the
> end of the block.
> 
> On conversion to an indexed bucket, the span copied from the lowest
> name offset includes those holes. Using that span for xh_name_value_len
> causes fsck.ocfs2 to report XATTR_VALUE_LEN_INVALID on an otherwise
> readable bucket. On a 512-byte block filesystem, dropping a five-entry
> ACL and converting the clone produced a length of 536 instead of 496.
> 
> Keep the span for the copy and xh_free_start. Sum each entry's occupied
> space while rebasing its offset and store that sum in xh_name_value_len.
> 
> Fixes: 0fe9b66c65f3 ("ocfs2: Add preserve to reflink.")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/xattr.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index ece161d0549b..780ec2a5fecf 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -4807,7 +4807,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  {
>  	int i, blocksize = inode->i_sb->s_blocksize;
>  	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
> -	u16 offset, size, off_change;
> +	u16 offset, size, off_change, name_value_len = 0;
>  	struct ocfs2_xattr_block *xb =
>  				(struct ocfs2_xattr_block *)xb_bh->b_data;
>  	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
> @@ -4850,7 +4850,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  	/* Init new header now. */
>  	xh->xh_count = xb_xh->xh_count;
>  	xh->xh_num_buckets = cpu_to_le16(1);
> -	xh->xh_name_value_len = cpu_to_le16(size);
>  	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
>  
>  	/* copy all the entries. */
> @@ -4859,11 +4858,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  	size = count * sizeof(struct ocfs2_xattr_entry);
>  	memcpy(target + offset, (char *)xb_xh + offset, size);
>  
> -	/* Change the xe offset for all the xe because of the move. */
> +	/*
> +	 * Rebase the offsets and count each pair. Dropping ACLs or security
> +	 * xattrs during a reflink can leave holes in the copied region.
> +	 */
>  	off_change = OCFS2_XATTR_BUCKET_SIZE - blocksize +
>  		 offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
> -	for (i = 0; i < count; i++)
> -		le16_add_cpu(&xh->xh_entries[i].xe_name_offset, off_change);
> +
> +	for (i = 0; i < count; i++) {
> +		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
> +
> +		le16_add_cpu(&xe->xe_name_offset, off_change);
> +		name_value_len += namevalue_size_xe(xe);
> +	}
> +
> +	xh->xh_name_value_len = cpu_to_le16(name_value_len);
>  
>  	trace_ocfs2_cp_xattr_block_to_bucket_end(offset, size, off_change);
>  

