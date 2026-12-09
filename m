Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819891;
	b=KE5bBdGn4pz+g4mRrCku+olAiWjBy7GHxxuzgWDyYuootSTOnwTVnFRijb9iHF+holAZ
	 uCnXKB3omkeacO7YwnAE3Ww4B9aF0WNgPtzjNWGw69AUxBaBUdSgsfqyjCHbXHkuJYSxy
	 eX/CFGVBiPwsrRoL+hnhyEE/WW1+jYYfO8AhiFJAcAA6kjwK7oQ9fm/wO8TO8RHSXgkOb
	 w6EKtpDwG+bn7XJHvqS2cag2gm3uCtEMWbcfyq54Bg93R1uQNQeYkD68mApQqxzCVLTmR
	 /5vYN/MC2JPekn6+gSgjkrjzl9n8FdgyxTgOuifR1CwaqM0HBO+56wq/AI94UhEsKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819891;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x2EwsM4rhnzQ/x/D6Lg6T3uU4iu8eD07gblDi6X8cd8=;
	b=o3rdODxDpZNeVGBKjgHwFf/qu7xQa7dVjLf+5U/U979FGAKV3ntJ/rp8MGEe59MvULFL
	 6ob5/WnV/CAyjt+rCR24f9Mg0sq+nSBsft2j0c/tMy/D+tYuTZ+l8ZfQ4ASgbyxUMgQEA
	 a9PrMOO9TkKcGOuPnhpnPxo2yFO42yPd34thCrwHne+KFOWl/6peHnrVE0VcNRrf9o663
	 Etmu5ZFlk7tC0SHnUB+tAPGZks0BKXwaZxKzhYW5TBaasUhZgPUd5X2wDlPL2xbIEz7Jy
	 2HshCdtYUYN3ZIKypIV8F+F6ChzbTYYypy/ZI9+yPc4eTDYyjXk0IibULNhaIxEw9wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="pi/dWEyP";
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8D4606A31D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pi/dWEyP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796819887; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=x2EwsM4rhnzQ/x/D6Lg6T3uU4iu8eD07gblDi6X8cd8=;
	b=pi/dWEyPRtVhBnV6wEsyVQ/v1Dggm+luUFaY1zqvwFTR/9gshq7Xrvrxe9kGECKfXZMexRn9keUi/sR6yfNKTKQy5GU1WC2CuB/WB6aDPdLVOf0j83TTHf/FoSKoYuPzX1Ey3hs3XNZgzUz5cJOdKjJEOYO8b+2IWfV2TrKnlmA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtfa9x_1796819886;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtfa9x_1796819886 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:38:06 +0800
Message-ID: <e58e5bd7-b17f-4afe-b246-f8cb8395d56d@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:38:05 +0800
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
Subject: Re: [PATCH v6 05/12] ocfs2: check the space used by xattr values and
 value roots
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <322527d7f6cdb21b1bf6786402e7e394ec0b6481.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <322527d7f6cdb21b1bf6786402e7e394ec0b6481.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_validate_xattr_entries_flat() and ocfs2_validate_xattr_bucket()
> check the length of a local value, but compaction also moves its
> alignment padding. For an external value, both checks cover only the
> root header. The extent record that follows it can lie past the end
> of the block.
> 
> Use ocfs2_xattr_value_size() in both checks so the entire local
> value or external value root fits.
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 38 +++++++++++++++-----------------------
>  1 file changed, 15 insertions(+), 23 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 9a7e73a5a87c..249202f1f315 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -228,6 +228,14 @@ static int namevalue_size_xi(struct ocfs2_xattr_info *xi)
>  	return namevalue_size(xi->xi_name_len, xi->xi_value_len);
>  }
>  
> +static int ocfs2_xattr_value_size(struct ocfs2_xattr_entry *xe)
> +{
> +	if (!ocfs2_xattr_is_local(xe))
> +		return OCFS2_XATTR_ROOT_SIZE;
> +
> +	return OCFS2_XATTR_SIZE(le64_to_cpu(xe->xe_value_size));
> +}
> +
>  static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
>  {
>  	u64 value_len = le64_to_cpu(xe->xe_value_size);
> @@ -1145,8 +1153,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  	for (i = 0; i < xattr_count; i++) {
>  		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
>  		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
> -		size_t value_offset;
> -		u64 value_len = le64_to_cpu(xe->xe_value_size);
> +		size_t value_offset, value_size;
>  
>  		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
>  		if (ret)
> @@ -1165,18 +1172,12 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  					   "Invalid xattr in block %llu: entry %d value starts out of bounds\n",
>  					   (unsigned long long)blkno, i);
>  
> -		if (ocfs2_xattr_is_local(xe)) {
> -			if (value_len > nv_limit - value_offset)
> -				return ocfs2_error(sb,
> -						   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
> -						   (unsigned long long)blkno,
> -						   i);
> -		} else if (sizeof(struct ocfs2_xattr_value_root) >
> -			   nv_limit - value_offset) {
> +		/* Cover value padding and the full extent root. */
> +		value_size = ocfs2_xattr_value_size(xe);
> +		if (value_size > nv_limit - value_offset)
>  			return ocfs2_error(sb,
> -					   "Invalid xattr in block %llu: entry %d value root is out of bounds\n",
> +					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
>  					   (unsigned long long)blkno, i);
> -		}
>  	}
>  
>  	return 0;
> @@ -1298,7 +1299,6 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  		size_t block_off = name_offset >> sb->s_blocksize_bits;
>  		size_t block_offset = name_offset % nv_limit;
>  		size_t value_offset;
> -		u64 value_len = le64_to_cpu(xe->xe_value_size);
>  
>  		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
>  		if (ret)
> @@ -1321,18 +1321,10 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  					   "Invalid xattr bucket %llu: entry %d value starts out of bounds\n",
>  					   (unsigned long long)blkno, i);
>  
> -		if (ocfs2_xattr_is_local(xe)) {
> -			if (value_len > nv_limit - value_offset)
> -				return ocfs2_error(sb,
> -						   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
> -						   (unsigned long long)blkno,
> -						   i);
> -		} else if (sizeof(struct ocfs2_xattr_value_root) >
> -			   nv_limit - value_offset) {
> +		if (ocfs2_xattr_value_size(xe) > nv_limit - value_offset)
>  			return ocfs2_error(sb,
> -					   "Invalid xattr bucket %llu: entry %d value root is out of bounds\n",
> +					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
>  					   (unsigned long long)blkno, i);
> -		}
>  	}
>  
>  	return 0;

