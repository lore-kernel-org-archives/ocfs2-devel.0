Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820571;
	b=nHI/iE3+A6OK3LImMvXGdAXeuqtpIYN2WXsFJoR0JJdNB6jKGfG89IjFQCb5M0XXJHRR
	 rGtTnB13WnFx3M3BgAT9vJ+GwWMy/2TVJrwOTw9nTmDV4J4wsX8HiDVZSLbtpXOemDKic
	 XXhdWv5zuNicPr4aeGaYxQ5Fx0z9/AwjFW3k+u102iosdkUZq47qm764ppkgs26wiPAJc
	 ZdnntegLt23pBK6ziWRvo/q/KDQloqHxrO7MSTuM3zMn8Y0ieTMPmmd9LN2nDe2IAzqus
	 LWQlO+RJtKCWP4rMS84usFnksf2TaiRj8a4Ap3HGP03y7yIc8/AIoC78fJDy0sfk4xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820571;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xeOxnm5H6NImvnM98PR+6sXF3qyTPLKtQN70VFHbzVw=;
	b=jT3ld33efHpj50gx6xt2OBFAHdytaz6A6oeyr4PSK5D9aKOxUMRvcf3pPA+0OL/amjM+
	 a6nCZlfzX9k1MggJJhHucpql8ZZySVCnhkurGrPWqB0CvPJq4aAm0h0GAex+9E3tnBFeQ
	 ag6IAzaCV5LE03VWCJH4FuH/UnyqEteWrMsvtEtUiUarQhf9lSOQEITw/pF7xPF/YSZTh
	 jdzptRMxCuBbydrfj5Dk0bLBIExMvdoBiq7XxXneNvP61gRR52CaL+dgBl8hgUKUFDbVE
	 dIJmtr1giArbMNzgmzwDAOOiVwHdVmA91Frxk6hxcfEJ1YFu52I5QSviHuGSfprCMEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WoC6xNrR;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9A3606A330
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9A3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WoC6xNrR
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820557; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=xeOxnm5H6NImvnM98PR+6sXF3qyTPLKtQN70VFHbzVw=;
	b=WoC6xNrRnNM1iywNZ+V2GJ4y6PI6cOMx2OaErO1BWu646Wwz+oEEZJ94A6eHfGOBHXq0lwbe7sh+cH8LrhL2jnNHajQVHMlgw0cbkKlWaLZjOmo4375qRsD5rZzjVpmPiCAuCnSWsWKILp0A+1yoNP8C9R4le1P+aOjVoZtqKmM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtjIMF_1796820556;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtjIMF_1796820556 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:49:16 +0800
Message-ID: <df587399-3594-4f18-b609-1ca2f8e4e332@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:49:16 +0800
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
Subject: Re: [PATCH v6 12/12] ocfs2: use the bucket accessor when restoring
 xattr search
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <48b014778952d8a11c4e2591c5c89ebfcc641eed.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <48b014778952d8a11c4e2591c5c89ebfcc641eed.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_xattr_update_xattr_search() compares candidate names using a
> bucket-relative offset from the first buffer. Cluster alignment keeps
> the whole bucket in one page, so valid names are already reached
> correctly.
> 
> ocfs2_validate_xattr_bucket() already documents that the entry array
> is contiguous across the bucket's buffer heads and that cluster
> alignment keeps the whole bucket in one page. It rejects an unaligned
> bucket block number before accessing the entry array. Here,
> ocfs2_xattr_create_index_block() places the bucket at the start of a
> newly allocated cluster. The conversion adjusts each xe_name_offset
> to be relative to the whole bucket.
> 
> Let's resolve the offset with ocfs2_xattr_bucket_get_name_value() and
> select the corresponding buffer, matching the other lookup paths, so
> that we avoid inlined cross-buffer pointer arithmetic past xs->end
> (which can also trick less intelligent AI models into a false OOB).
> 
> When both names are empty and the namespaces match, skip the buffer
> lookup. The old memcmp() read zero bytes even when an empty pair
> pointed just past the last buffer.
> 
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 5d9601ef9bea..4030aaf7a4bb 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -4913,16 +4913,32 @@ static void ocfs2_xattr_update_xattr_search(struct inode *inode,
>  	count = le16_to_cpu(xs->header->xh_count);
>  	for (i = 0; i < count; i++) {
>  		struct ocfs2_xattr_entry *xe = &xs->header->xh_entries[i];
> +		int block_off, name_off;
>  
>  		if (ocfs2_xattr_get_type(xe) != xi->xi_name_index)
>  			continue;
> +
>  		if (xe->xe_name_len != xi->xi_name_len)
>  			continue;
> -		if (!memcmp(xs->base + le16_to_cpu(xe->xe_name_offset),
> -			    xi->xi_name, xi->xi_name_len)) {
> -			xs->here = xe;
> -			return;
> +
> +		/* Empty names already match; no buffer access is needed. */
> +		if (xi->xi_name_len) {
> +			const char *name;
> +
> +			if (ocfs2_xattr_bucket_get_name_value(inode->i_sb,
> +							      xs->header, i,
> +							      &block_off,
> +							      &name_off))
> +				continue;
> +
> +			name = bucket_block(xs->bucket, block_off) + name_off;
> +
> +			if (memcmp(name, xi->xi_name, xi->xi_name_len))
> +				continue;
>  		}
> +
> +		xs->here = xe;
> +		return;
>  	}
>  
>  	/*

