Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820427;
	b=xOpQr4ufkanC8BgNL5PY5MkAZ/x5YJ7LqyrPtHmLZvpLAm6/MUGncg53hhqaeiTgvKP/
	 hBK8aNLZ+XilJsnnU+Dqb4qOwGOWsXtArx2zSN7jpzjzsEpIrvfs+VOqCl6KhMtjkesUC
	 PPjNgCUgzw1f34NUWQyplgaMr0a0bgFQVcBlbquGWlyAhU+PIJaQAP12MCWgUYsQlDHwN
	 UzMjnV2CY3ERO6gaib2GPWwnrqS4OFgTd8XLq7DKvAPVj664chN5KcYKS4wQJqD+sUOav
	 t+k9GVBDdgb/NQ/oPN7qpHzLTsyN+esjRDtNLL2AvCo9G0W69b5MKum5+0BmiMpSrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820427;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iJ+gTmiwI4k5pXQE0EbX+Axvh/ZKTI8MGK4XwmIxGes=;
	b=OSTBhbfBSBbUdyMdAqQeZ3VUh6BEKRP1Buk929ypyYLiZQ6AX+FunmhXhES32ycSF09s
	 P48LxSG8GSvprT/6a3DE2vw+P8K4XGHHjhbLgYtiHdxgEcrxcBA6GgtWtyYAsA9l0E9Dz
	 JcjosaC/KR/5xt9C4UhRdERymA/oI82kRMerAdmjwrckpdkQqiH69pSSuT5iP/YEZF+gg
	 LwxT6QCEAIteDg/oRj9ld2Kd+Rz3z42bwOcKEEpngxUYdvJEp6FTvk7EK4h2CKhAp7Yiz
	 RAallq2xfpGO+xqNntd09HL4HF5PTeeX4ePtHwgEXT15zcDZmmK7YBR0nAcRso/qT5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QsVTo8oT;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C3A606A31D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QsVTo8oT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820418; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=iJ+gTmiwI4k5pXQE0EbX+Axvh/ZKTI8MGK4XwmIxGes=;
	b=QsVTo8oTmRYT+mn8maJ8wEwHlf7tpJ5THyDTtm+++sUJhDKvcO3pGPY+bm6SDGhcwX8UxBaxiiaY5e/cDzcltxYkU4xLWBJAJEAfn+LtERV67ocgxqg+mr/CsQd5bWtWMQf+sDkev2tADRZ3Hkda5YcNdvXRsXFvbDkwEoePg7Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R841e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtlWNK_1796820417;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtlWNK_1796820417 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:46:57 +0800
Message-ID: <e671e953-8f7a-4ad4-add7-fe17f712af1e@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:46:56 +0800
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
Subject: Re: [PATCH v6 09/12] ocfs2: reject overlapping entries in xattr
 blocks
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <1ff7e7bf1222bbd55b7889f2f7d58389748d2c18.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <1ff7e7bf1222bbd55b7889f2f7d58389748d2c18.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_validate_xattr_entries_flat() checks each entry in isolation.
> If two name/value pairs overlap, removing one can shift the other's
> name past the end of the block. Copying the cached block into a
> bucket carries the bad offset into the next name comparison.
> 
> Use a bitmap to track the storage occupied by each pair, including
> alignment padding and space for an external value root. Reject a pair
> that overlaps another before compaction can move it.
> 
> A Sashiko review of another patch exposed this missing overlap check.
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=1
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 572994321762..a1c8f56240c0 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -9,6 +9,7 @@
>   * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
>   */
>  
> +#include <linux/bitmap.h>
>  #include <linux/capability.h>
>  #include <linux/fs.h>
>  #include <linux/types.h>
> @@ -1191,15 +1192,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  					     struct ocfs2_xattr_header *xh,
>  					     size_t region_size)
>  {
> +	DECLARE_BITMAP(used, OCFS2_MAX_BLOCKSIZE / OCFS2_XATTR_ALIGN) = {};
>  	u16 xattr_count = le16_to_cpu(xh->xh_count);
>  	size_t entries_limit = region_size;
>  	size_t nv_limit = region_size;
>  	size_t max_entries;
>  	int i, ret;
>  
> -	if (region_size < sizeof(*xh))
> +	if (region_size < sizeof(*xh) || region_size > OCFS2_MAX_BLOCKSIZE)
>  		return ocfs2_error(sb,
> -				   "Invalid xattr in block %llu: region size %zu is too small\n",
> +				   "Invalid xattr in block %llu: invalid region size %zu\n",
>  				   (unsigned long long)blkno, region_size);
>  
>  	max_entries = (entries_limit - sizeof(*xh)) /
> @@ -1214,7 +1216,7 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  	for (i = 0; i < xattr_count; i++) {
>  		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
>  		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
> -		size_t value_offset, value_size;
> +		size_t value_offset, value_size, first, end;
>  
>  		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
>  		if (ret)
> @@ -1245,6 +1247,16 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
>  					   (unsigned long long)blkno, i);
>  
> +		first = name_offset / OCFS2_XATTR_ALIGN;
> +		end = (value_offset + value_size) / OCFS2_XATTR_ALIGN;
> +
> +		if (find_next_bit(used, end, first) < end)
> +			return ocfs2_error(sb,
> +					   "Invalid xattr in block %llu: entry %d overlaps another entry\n",
> +					   (unsigned long long)blkno, i);
> +
> +		bitmap_set(used, first, end - first);
> +
>  		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
>  						      (void *)xh + value_offset);
>  		if (ret)

