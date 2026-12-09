Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814959;
	b=R+EX76vQtBVwGtkWJP6zB/V74TbLpzo7dWfJI9X9IAS/X/YtSmTCmvIx9Ac8+mCxBpBe
	 fT8YL2JJeR3619eY7OGiFmaf6/o7cUDK7OadhLLwt16X7Fn+WLqTgZOSa+viMcQwmPM4/
	 x05gyR+eoRfwUgJVvBE/doUfBh2TSQpMxx6gDl9r/BM7fYk/RuhMyssyvjRmFQxlhY886
	 auVFy6Gt5d6xkgL3cfYLLk5o6tPBrJIXSCFgxYrnM/4T53VRpkrqIFNM+VVxmorOyZ7if
	 waBbls39F7QPkvGOu/X6YAA9aQ3FclcQpgnfcLg3QHJA4KUmMnnmJxBvqYQds50iiHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814959;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ClA//HlM9lc+rINESrkwTH3Z6VGp+i6KsJXhOI8DBW8=;
	b=YIpUQSiQAPHFLBB8HdQcGev0SbxWBlZQZwGo4AHJ52K+eFY4Cie/7xFbZpkAOUnzrC4n
	 Y56SjTsg2ZUE96k5+g0JjxDkrGfaeTdMFZljHjBHK3V5B+RGlZenfE2XEQ1mhGA6fzBYw
	 HZIYo5sNjgR74aYbqeGFfgyY3tUFWwLW978XcWr2Sh8/xN0/OQczwKs3pqirlfc8INCZZ
	 cy+C3GutumX8goB8/3isChSubarZO0k5iSqafuS0S9EJYXqFoaUqeexAYQrU1ogUC75X0
	 B/IhjCrIwvp9+58S7AXxWtmNrzgcW+3LYhWFNKXBh/w5m9VPTLWr+nOe7HdK4n3GpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cdVnFfPL;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D704606A32D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 11:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D704606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cdVnFfPL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796814954; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ClA//HlM9lc+rINESrkwTH3Z6VGp+i6KsJXhOI8DBW8=;
	b=cdVnFfPLMFzFLBpTfAdKSO6/4P1WzX07NfM8CMNHaUuZCbQrySlcN+Sfus+8aj1xOMV99RujZ1YoIClAnPDcS7OvVIzCJEwaEkFXgX/KW0rbSItYyg12CqpU+fnFbd8WoQntVMCrkrqPO/ARB16ZuyxuL2zRzdp9QScdup6qnOs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R321e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtXRtl_1796814953;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtXRtl_1796814953 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:15:54 +0800
Message-ID: <8f9d0863-14ea-44a5-9a5e-92eaf3b2245c@linux.alibaba.com>
Date: Wed, 9 Dec 2026 19:15:53 +0800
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
Subject: Re: [PATCH v6 03/12] ocfs2: reject xattr bucket entries that overlap
 the header
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <9622f0dfeb3e0fe9ba2bbeeaeb2e513c64964f61.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <9622f0dfeb3e0fe9ba2bbeeaeb2e513c64964f61.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> A bucket stores the xattr header and entry array before the names and
> values. The bounds check allows a name to start inside the header. If
> the name is empty, its value starts at that same offset and can overlap
> xh_check, the field that stores the bucket's CRC and ECC.
> 
> OCFS2 computes those check values over the whole bucket with xh_check
> cleared so the checksum does not include itself. To verify a read,
> ocfs2_block_check_validate_bhs() saves the stored CRC and ECC, clears
> xh_check in the cached buffer, recomputes the CRC, then restores the
> saved fields. The caller holds osb_xattr_lock during verification and
> releases it before validating the xattr entries.
> 
> Two readers can hold the inode and xattr locks in shared mode. While
> one verifies the checksum, the other can read an external value root
> that overlaps xh_check and see a zero cluster count in place of the
> stored CRC.
> 
> Require each name to start after the entry array before computing a
> pointer to its value. Use the bucket-relative offset because the entry
> array can span multiple blocks.
> 
> Fixes: 2cf82b46d5e4 ("ocfs2: validate external xattr entries when reading metadata")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 2d32cba2a36f..d9ce7a79a92f 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -1280,7 +1280,8 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  		if (ret)
>  			return ret;
>  
> -		if (name_offset >= region_size || block_off >= bucket->bu_blocks)
> +		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
> +		    name_offset >= region_size || block_off >= bucket->bu_blocks)
>  			return ocfs2_error(sb,
>  					   "Invalid xattr bucket %llu: entry %d name is out of bounds\n",
>  					   (unsigned long long)blkno, i);

