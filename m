Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867989;
	b=jGBiKBMLsEnUHgOqxYrR4dVGyB3Qa74GfLdIu6PxehzgcnPkx4YbUvedP2KHAHznLJ+n
	 YLUohilWuf08Qlg+R0F3Y5GnKqobY5+HKJzBx4myGGbsXEdndKjI+o7EPizwUxFKBcShM
	 XvtOokq5hpTsQmrDHu4ZjirqK86HxZZ07PcmPt9O16NPfW3reppYhuJx3CJ6sQ210rD0K
	 HfM2BG16QQB2qGjoQ2W6ITnkdXdwSpDi4Qhov8Fvb7cTjBGypFtnpxbilMrHTWlKOmf34
	 pPrKhAR3bqWDsXPmah9L8BJkUU7axrYSTbS+DoRC+dZmSRysIt6qE1pcgu1yAfwhJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867989;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=N+7ee/toOPKB/gsjLfX4EEJQxY4bnJrkfpPnJQVJ5jw=;
	b=3Qcgy8bOMKSpy4uowqI5hQNkoBo/F/MWQ59ZgxJGkEDL8llKRGFsJpnjbJNS+ydWcfy8
	 LxLRYhRsGK+IfmQKvMt1ctymhJejGe7w92B0rzpUzzMzqVw5aCg4LFdzYeZi23s3ONnsy
	 WuNXnwQ36uFU3ndbyE01WQbI0ViENrkVM9v4rh+AcRteAvjSJLZJhebQEEg7E1r3yAkTy
	 20uREQ3AJF44MA6PlhtRLqqalOQ2zHcnLQ8qlKSFCmV6X5rjrEySb7YQj5e3VeWdeKCWi
	 sNZuU2yTkafd512dSSolyCjBsf1OFzGJ3gSnWWZGankspl8PtBLCgpkFEn0XpIWWPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yg6HunJr;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF62606A31D
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 01:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yg6HunJr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796867985; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=N+7ee/toOPKB/gsjLfX4EEJQxY4bnJrkfpPnJQVJ5jw=;
	b=Yg6HunJrFW1N+0wPVvT0eAvJP8iKSuHSvzDtJIzeyb5qk/8SZvGW/J1hSuPDUJl6RlGMeB4bbO3PELnWuFd8EX3iVaHrAQs52zP5zxxf+B+d2Bc196PujNiYWg6lmtBmK1DYeyyF783eFjWANG/mIcnBm+iOTgC+LktynutJ2wk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R971e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGuvkzR_1796867983;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGuvkzR_1796867983 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:59:44 +0800
Message-ID: <7375fd99-f422-45a7-8c7f-b81900afb871@linux.alibaba.com>
Date: Thu, 10 Dec 2026 09:59:43 +0800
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
Subject: Re: [PATCH v2] ocfs2: do not reject an inline punch that ends past
 the inline area
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, Andrew Morton
 <akpm@linux-foundation.org>, Edward Adam Davis <eadavis@qq.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261207142319.1356204-1-hengyul@cs.unc.edu>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261207142319.1356204-1-hengyul@cs.unc.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 10:23 PM, Hengyu Liang wrote:
> Commit bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe
> overflow") made ocfs2_remove_inode_range() return -EINVAL when the range
> ends past the inline capacity of the inode. However, the data of an inline
> file ends at i_size, and a range past that is normal. It works on extent
> files and on the other filesystems.
> 
> As of now, fallocate(FALLOC_FL_PUNCH_HOLE) and madvise(MADV_REMOVE) of a
> block or more on a small file fail with EINVAL and leave the data as it is.
> 
> The issue can be reproduced on a default 4K volume with:
> 
>     xfs_io -f -c "pwrite 0 3000" -c "fpunch 1000 4096" /mnt/f
> 
> Before that commit, the call returns 0 and zeroes 2000 bytes. After that
> commit, it returns EINVAL.
> 
> This patch limits the range to i_size and the inline capacity, and returns
> early when nothing is left. Both ends then fit in the unsigned int
> arguments of ocfs2_truncate_inline(), so the overflow fixed by that commit
> does not come back.
> 
> Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
> ---
> v2:
> - Also bound the range by id_count, so the fix does not depend on
>   1524af3685b3 in stable trees (Joseph Qi).
> 
> v1: https://lore.kernel.org/all/20261207051500.949104-1-hengyul@cs.unc.edu/
> 
>  fs/ocfs2/file.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
> index 82c88fa8e98f..0448d157cacf 100644
> --- a/fs/ocfs2/file.c
> +++ b/fs/ocfs2/file.c
> @@ -1825,15 +1825,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
>  
>  	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
>  		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);

Have to guard the signed value before casting, e.g.:

	if (id_count <= 0) {
		ret = ocfs2_eror(inode->i_sb,
				 "Invalid inline inode #%llu: negative inline capacity %d\n",
				 (unsigned long long)OCFS2_I(inode)->ip_blkno, id_count);
		goto out;
	}


Thanks,
Joseph

> +		u64 byte_end = min3(byte_start + byte_len,
> +				    (u64)i_size_read(inode), (u64)id_count);
>  
> -		if (byte_start > id_count || byte_start + byte_len > id_count) {
> -			ret = -EINVAL;
> -			mlog_errno(ret);
> +		/* Both fit in the unsigned int of ocfs2_truncate_inline(). */
> +		if (byte_start >= byte_end)
>  			goto out;
> -		}
>  
>  		ret = ocfs2_truncate_inline(inode, di_bh, byte_start,
> -					    byte_start + byte_len, 0);
> +					    byte_end, 0);
>  		if (ret) {
>  			mlog_errno(ret);
>  			goto out;

