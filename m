Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820516;
	b=3cj9R1K+O+m/QaS2Jale/KhMNLcZJca1xuChtmC6vqYqWf3jBtw8IvSRS9sFKnfSe73v
	 0+Gx/RwiCpYsFT6gPaEakG2pIJZXeW3ZetKDeLW9mOiQbM6gHOoB+8yT4hOGkASnRuVGq
	 VmbkY+aT0DYs1nnG8CRaMkeyyTzwdlWlxlXaKurb7h8BoUvPuDi3P9IkBK30XzGDqoHVI
	 FZkTmfzX4rXfYhK9jbIoY3rY++KZjK85VOjXzARgMKNwUeo2IRE9I1IKyi89gvR6QnlFo
	 fcHw1igM3vwFyK6XlE4XPbIHv5hcbiRfN0pdxZKz7Pd18cBxXs+jy8DtKyZFykJDYVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820516;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Qk6/knf7bNBMtlosyUG2Dj6L7TlcPHZaOxXicsKsT70=;
	b=u5ikxxQIlypUhHovE5NYpmJhbT2y1i+hC4P3eMjASJNQ5z3odvidTLEkFUeNPWStSeR3
	 U//7q9421Mpaax4eFuOzh+GV0XzAgxcmqIoaocqkcIOn23XXZgbbOl1R2aCMWec0HFvPw
	 6x5KYaHruAqCq7kssamoNqR5YiLjTWRMCwQAl7AmIL2PEmMoqOI7BfHuQfyOzpbqLMDdZ
	 kjz7UHN00EdPudEuVk4d1EiHy3xslWfzSYN5d4b+kLgRS7D9IXMU5OiGD0M+8uDPdBFLG
	 2PPczb5b9EIGrFkiKreRtPZ7Tj3SOYstQ4+Ex0X40+I4S3eb7G9vlCKZUhvcUwkTABg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FmxpjyY8;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066F2606A32D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FmxpjyY8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820511; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Qk6/knf7bNBMtlosyUG2Dj6L7TlcPHZaOxXicsKsT70=;
	b=FmxpjyY8B67gzfgusvlU6lpLDb1d8zITz0+GTUHQLqUDuSNv6UTGH+d+RICxtelIMwjhbkJT1Uo8QalvAaof4nrv5c639iLvRL7zFCJs/HouBwD5JUoNcteaBEgyT8m8cwNDnQKsfoaH+NCGoO1SUx4onUmo/7I9SeW+8SYX0w8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R331e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtjI9m_1796820509;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtjI9m_1796820509 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:48:30 +0800
Message-ID: <e3246c9a-52ea-4e1e-878a-b043dfc06927@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:48:29 +0800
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
Subject: Re: [PATCH v6 11/12] ocfs2: exclude holes from the xattr bucket's
 name/value length
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <b79a1989a7e0dd17ec3d23c737077d470a0adffa.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <b79a1989a7e0dd17ec3d23c737077d470a0adffa.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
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
> ---
>  fs/ocfs2/xattr.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 912b9d7cbc1f..5d9601ef9bea 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -4802,7 +4802,7 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  {
>  	int i, blocksize = inode->i_sb->s_blocksize;
>  	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
> -	u16 offset, size, off_change;
> +	u16 offset, size, off_change, name_value_len = 0;
>  	struct ocfs2_xattr_block *xb =
>  				(struct ocfs2_xattr_block *)xb_bh->b_data;
>  	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
> @@ -4845,7 +4845,6 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  	/* Init new header now. */
>  	xh->xh_count = xb_xh->xh_count;
>  	xh->xh_num_buckets = cpu_to_le16(1);
> -	xh->xh_name_value_len = cpu_to_le16(size);
>  	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
>  
>  	/* copy all the entries. */
> @@ -4854,11 +4853,21 @@ static void ocfs2_cp_xattr_block_to_bucket(struct inode *inode,
>  	size = count * sizeof(struct ocfs2_xattr_entry);
>  	memcpy(target + offset, (char *)xb_xh + offset, size);
>  
> -	/* Change the xe offset for all the xe because of the move. */
> +	/**

Use "/*" instead.

Thanks,
Joseph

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

