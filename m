Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814776;
	b=jpo1tFGfNL1ZUzmCafC6tBwSsm9d0tNNBQZ7CQIKfhvmdXoN4MKuzDouq9DkMO/BqRwO
	 xYdldb13qfXjw1W6GnebijqFhp1L0yKieWt1BCAuSqwVUEiUc2dr+DV5e8eGgRAUhH4iF
	 2CE+fstne0KBkfV6h4DZ8NaDI+zW3PKdJFXnl1Xtr14lrpDFvkH7Mj8dlKXdu9o40uER3
	 /C9+japnNBt+zIP5b7RVSrbAQXhgWPE2uhmDiZ8cVJzKiqYLgvo8mz1aV4c424o5uRZ84
	 zBIQr9XNIHep7tcA34wvPeyEkdzfQnWinwyGRYhgaJrbQPYhSLCiqRYHlzP8AzXl4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814776;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1a2DxeWX4ZVJ5VYf9HsmIMtM6QJcsH+fGITqGpReGYY=;
	b=Vhx+E0Vtcx5CLl28/NrldUex4AGBO0ZSEXeVZL1hAXzCDYkpoPa+nOYEERMvjQQO83Xn
	 3Vd/3qnpJ9mkQYQcdhRS2P0mBUKsUZKuXeAYXyZRlkMgpU9EZLVzIzPRAIjeFQhqBvfFP
	 zE6LLi94JgTK4RQ9RBOqiY8EjQU+2y1o9TeHMtNDLP2YyjeGeT9+tYD4fb759ZyBCOwPy
	 JHSrno/L0OsjYaK5FXPorf1srMdwGNGyWmtlGYZ9z0RfoBG+nH3R38MpKr70nwRrAmCuY
	 JEOQ7HaIJ/Fr6+E30/4Bq+QfQHiilDo+vPU74tQbPA4UV8SfZJ2vVhHajVPy5jRWTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ztq1eGnF;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA99D606A31D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 11:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA99D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ztq1eGnF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796814767; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=1a2DxeWX4ZVJ5VYf9HsmIMtM6QJcsH+fGITqGpReGYY=;
	b=Ztq1eGnFYfEMSPjgEnb3a+z7YeayvGMBE49vjgeMcGEkoUTzrKuH/gKLAIDYcFP/D7Xm0zCC9eMaY1e6mQz3WfHQWwgTElWqSL9IMqJe/HaU9LUmwAZXIcMkFCLzvuRhUe8LGtTFNo4Hn+GoHdEPNu3L4hjh+tFHJtG90P7LL+I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R531e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtXQvG_1796814765;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtXQvG_1796814765 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:12:45 +0800
Message-ID: <70d3f8f9-63a1-418a-8921-87f3ca5af0e6@linux.alibaba.com>
Date: Wed, 9 Dec 2026 19:12:44 +0800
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
Subject: Re: [PATCH v6 01/12] ocfs2: reject local xattrs with both an empty
 name and an empty value
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <c33a05fb04bfb4d43f3102e2d1b254502f21ce2d.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <c33a05fb04bfb4d43f3102e2d1b254502f21ce2d.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
> region_size when both the name and local value are empty. Converting
> the block to a bucket moves that offset to OCFS2_XATTR_BUCKET_SIZE.
> If the entry survives the update, ocfs2_validate_xattr_bucket()
> rejects it on the next read and makes the filesystem read-only.
> 
> Even an empty pair that starts inside its block can reach the end.
> ocfs2_xa_block_wipe_namevalue() can shift it there when removing
> another entry. ocfs2_defrag_xattr_bucket() can also place it there
> when packing a bucket, and the next lookup uses a nonexistent buffer.
> 
> Reject an empty local pair in ocfs2_validate_xattr_entry(), which
> checks both blocks and buckets. An ACL has an empty name and a
> value. A named attribute can still have an empty value.
> 
> A Sashiko review of another patch exposed this missing bounds check.
> 
> Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
> Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=2
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 71e5986bafaa..5fc71934b069 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -242,6 +242,11 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
>  {
>  	u64 value_len = le64_to_cpu(xe->xe_value_size);
>  
> +	if (ocfs2_xattr_is_local(xe) && !xe->xe_name_len && !value_len)
> +		return ocfs2_error(sb,
> +				   "Xattr in block %llu has neither a name nor a value\n",
> +				   (unsigned long long)blkno);
> +
>  	if (value_len > OCFS2_XATTR_INLINE_SIZE &&
>  	    ocfs2_xattr_is_local(xe))
>  		return ocfs2_error(sb,

