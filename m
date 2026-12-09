Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820315;
	b=izQ2fcEBm9N1B/2faTVUTUShhTwtPGXcO1llY8M4DKmCpA6yFtTZRdTFLwCj+/sIrvyQ
	 dlGruqKwp3bz25oVhWejNqlIq1ZN6bv2Vqo5DfQhrC1oisj8okU1BBuO6XEEOfsgnrkJJ
	 IZX9C/bYSRN76BLOXTv47JnJ05gifs9QCWadxl9j7NtwzXyrG98RGGjKsb3ukBHMmTRcJ
	 +c+azBvlzI8pHHK0wrHnCzsNSO1qwyzVn81vuJ36mjpWBQt7HLbHc3ypBELVE1wle6005
	 gNbtltTxuklkYiXp6wtYxcPmhzYBSe4OihavKf/dJZlZQr4gN5u8FC3VaKcr7NN6f9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820315;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5EEhPqpSGs78IJBsUwKlVornVhn510vkzImmYj/bqEc=;
	b=06jh8PyvUJA8u8A0qcXdt1iIscmfIOJUrRP+WfONwg5gWYEG1ckKshAyrzVWL7/sriUy
	 bNdQkz/W+QI6Htrwf7gF2q/LWc1ZBOLQsm7bgRvOEgoIf3GkuPO7KdFPWe5wgnsVOsDfY
	 Yc7agsvj6u+yOVHT/5PWRPJo5FaiOH13W/NYj06tU1YHqDqZIjRV8Ssvq/CY0ClFCej+r
	 7LMk+HVSK83bqRojoZLhxEmt+w9S8W3Z2+CR7ZvVXWFGgocvSOdrGE7woPP76BTpOVI5Q
	 d9MJV5QoiRbONyVBkJvPE6nF2dpl5hyTkD6BO175KVrurBefOTnw6jmtLjVcYbvbVuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=T+MNBjty;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E92D606A336
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E92D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=T+MNBjty
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820310; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=5EEhPqpSGs78IJBsUwKlVornVhn510vkzImmYj/bqEc=;
	b=T+MNBjty4qmKo3K/3fUI9CEedcsgftjZs4M3eeE1ytI42BsJldhKg4rD+6rJ93M6Q+NgOs2XN/BLrtCx50TR19uWQHvbL7I3H/joJLNoCDrPcAqNKFZ+lmC1rN10po5CdBl/xXyzOccnPYmKnVcJG/4i5wuNneVVI84Q8YNUMI0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtfbyY_1796820309;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtfbyY_1796820309 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:45:10 +0800
Message-ID: <64c4d469-d5ee-4247-9d1c-4c8306d9e7d7@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:45:09 +0800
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
Subject: Re: [PATCH v6 07/12] ocfs2: reject invalid short external xattr
 values
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <53541d6a8ade0278a4f72cd14b3772636cedb497.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <53541d6a8ade0278a4f72cd14b3772636cedb497.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> OCFS2 stores values up to OCFS2_XATTR_INLINE_SIZE locally. If a
> short value is marked external, removal expects a value root, but
> namevalue_size_xe() uses the value length to calculate its storage
> size. The mismatch can hit BUG_ON() in ocfs2_xa_fill_value_buf().
> 
> Reject a nonzero external value at or below the inline size limit in
> ocfs2_validate_xattr_entry(). A zero-length external value can be
> journaled by ocfs2_xattr_bucket_value_truncate() during inode
> deletion, after all its clusters have been removed. Allow that entry
> and use its local flag to account for the root during compaction and
> removal.
> 
> The value-root validator already checks that an empty external entry
> has no clusters or live extent records before its storage is reused.
> 
> Fixes: 3fc12afa0cea ("ocfs2: Provide ocfs2_xa_fill_value_buf() for external value processing")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 999586166fb6..5eccad5ce0ce 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -242,7 +242,7 @@ static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
>  
>  	BUG_ON((value_len > OCFS2_XATTR_INLINE_SIZE) &&
>  	       ocfs2_xattr_is_local(xe));
> -	return namevalue_size(xe->xe_name_len, value_len);
> +	return OCFS2_XATTR_SIZE(xe->xe_name_len) + ocfs2_xattr_value_size(xe);
>  }
>  
>  static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
> @@ -262,6 +262,14 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
>  				   (unsigned long long)blkno,
>  				   (unsigned long long)value_len);
>  
> +	/* Inode deletion can leave a truncated external value in a bucket. */
> +	if (!ocfs2_xattr_is_local(xe) && value_len &&
> +	    value_len <= OCFS2_XATTR_INLINE_SIZE)
> +		return ocfs2_error(sb,
> +				   "Invalid external xattr in block %llu: value size %llu\n",
> +				   (unsigned long long)blkno,
> +				   (unsigned long long)value_len);
> +
>  	return 0;
>  }
>  
> @@ -1998,8 +2006,6 @@ static void ocfs2_xa_fill_value_buf(struct ocfs2_xa_loc *loc,
>  
>  	/* Value bufs are for value trees */
>  	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
> -	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
> -	       (name_size + OCFS2_XATTR_ROOT_SIZE));
>  
>  	loc->xl_ops->xlo_fill_value_buf(loc, vb);
>  	vb->vb_xv =

