Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820347;
	b=bseg5RDJoqArbpItvcdhgoKW30GCVQkg/xcslKPxYTzexwTE4Yi+RxnE/jUc2pdHtQHw
	 /XVvUXE+jVHsQS/Q3aWGB8GrPs8lctQE1/+NmD8pipunX43FWfDuxq9FNHfP06a3aUtLc
	 Qg9L//IAbWJCmVaYGeVfS8o0MsPYl6RsT3frljlrd2U8avjAYrJ5BKUSGXnImi5Azupez
	 xNDLKCL3ydGzVUE+qUD1J8VZBjUfwETZh9jg6+4sOdo03UNE4OgjVnKMVDn+sqsAsXhYH
	 sZWBZgXInkKj74pu9nJ9+WygBk7lm+oIjyy/BwGBtYsUw3aSseKV8vjO9OTs5DooDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820347;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x2dAjfjbLCJ47IXSG1NsgwbrlamxB85tiziaTFu7h3A=;
	b=GyUoWWGv9zA1A+1qAFy5QMqTSSPBm+xOrMHOcs3t9Gj4iZcYAchsH39Lkyq0uuTEPVCM
	 QON4jjzrHGAowFYx5aPt3hHqFL1TDiWtSyAX6fCRE0BVzGcm/j1zyipazp01i/gnm4hM6
	 tdPzVYLRUR7M/QvujO9IUH3iFQdA17LO2uldq9VNkGGBQfO4/w52THd4ySqk4lW1T62SI
	 HXiUk6pbqIHxbeiLoR4QSrh1d6f4BqgrKbF4jCZojdOWRzlf8zjJZl4tRrX5c7y4sNWyT
	 P/PZKGmuxLEgDe4kqmVuuOdWIQ1/1R/POW695zdFi8V2RIwunJeMzbz9g0lCS0ATmow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="qJY/o5cC";
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840FB606A336
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qJY/o5cC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820343; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=x2dAjfjbLCJ47IXSG1NsgwbrlamxB85tiziaTFu7h3A=;
	b=qJY/o5cCWxvw3s0qk9KeinJnq+fOolgXL4fvPGOP16wfj5djbr+tz/LGZe97U+0lysD3EZQaqb8cF5nus13zL0DqD7xvK7giitnfa0uLOyJx/yGUIfVk7fH4lfZ+JoUmdkk5nTsKjij9FPHRKsw/KkVEsp2zWHyRw5nMUZPGbkI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R711e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtjHNI_1796820342;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtjHNI_1796820342 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:45:43 +0800
Message-ID: <046779b9-a9cb-4226-bf8b-3ee9c855d15b@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:45:42 +0800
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
Subject: Re: [PATCH v6 08/12] ocfs2: reject misaligned xattr name offsets
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <2a314892102ebc7047c10032afa30679c432a155.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <2a314892102ebc7047c10032afa30679c432a155.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> OCFS2 packs name/value pairs backwards from the end of xattr storage.
> ocfs2_xa_block_add_namevalue() subtracts the aligned size of a new
> pair from the lowest existing offset. If that offset is misaligned,
> each new pair inherits the misalignment.
> 
> Check the alignment of xe_name_offset relative to the end of xattr
> storage in ocfs2_validate_xattr_entries_flat().
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 5eccad5ce0ce..572994321762 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -79,6 +79,7 @@ struct ocfs2_xattr_set_ctxt {
>  #define OCFS2_XATTR_ROOT_SIZE	(sizeof(struct ocfs2_xattr_def_value_root))
>  #define OCFS2_XATTR_INLINE_SIZE	80
>  #define OCFS2_XATTR_HEADER_GAP	4
> +#define OCFS2_XATTR_ALIGN	(OCFS2_XATTR_ROUND + 1)
>  #define OCFS2_XATTR_FREE_IN_IBODY	(OCFS2_MIN_XATTR_INLINE_SIZE \
>  					 - sizeof(struct ocfs2_xattr_header) \
>  					 - OCFS2_XATTR_HEADER_GAP)
> @@ -1226,6 +1227,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
>  					   (unsigned long long)blkno, i);
>  
> +		if (!IS_ALIGNED(nv_limit - name_offset, OCFS2_XATTR_ALIGN))
> +			return ocfs2_error(sb,
> +					   "Invalid xattr in block %llu: entry %d name offset %zu is misaligned\n",
> +					   (unsigned long long)blkno, i, name_offset);
> +
>  		value_offset = name_offset + OCFS2_XATTR_SIZE(xe->xe_name_len);
>  		if (value_offset > nv_limit)
>  			return ocfs2_error(sb,

