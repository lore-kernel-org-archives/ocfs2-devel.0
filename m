Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698489;
	b=2FVGzrL/5lqyDuB1glV9D/eob7q86dQTlv96RqRKDuKEQQk8dno2zRCc7JcvRTnZcDc0
	 wgNbUlGEiDBZ6G0fu6kBfKEAXIhFEs3r279lyJ/V5zkk0bRc981qOP0eDeCKxOVFVpDSJ
	 FAxAwxqlICmqB66T6CW0HBpLB7GWnIENQOeNfyitf+hR20zb2i4g11FxUHqeK3VCWLqeF
	 99FFK7Fm989k6mkohlySl1x34rBN6cFzJNIowmrCH2XE9nvE69FkTeS+ZfJGce/1YCPsn
	 TWg5wl0AKVbcYD7qDzMTJbOr3Q9rhoCMeASWGFV2CrXtpQFezbWY+CCa0YzOX/WenQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698489;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SZqeUxQOPb1xRS5kKy6xgqGQ6vsdvNVDXuXW1R+cTOg=;
	b=TZyxhdWBoZI/7N8aadP79Zvl0jIbupGA3UOqyqhNV/1OzaIoe/NLoU2VAmNWaE2s1Oit
	 MFN9M+UmaytJxDv0rTOXJdOTH2jEfcAADwWYqgw24KdHadeEcg3HoSZumQyLhon3tOq7S
	 KFIqQSO4nouuASJHDdgtM2DJp6Y1PfuFES2OiL+nDXzQI57bUrO65LQQ1x+S6qRjIbtCz
	 0PLdI87tYPElWy5O0UP6If4P4StOi3EXRy3Z3Yf6yXXjq6xklLwG/wM0r2TtKdKVrZ6PO
	 i10MWJTXqJOTshUQIu0ogYL56VipuQRwwX2KVeorWyhC6OJ4bUZn+qhLUX1fIECBWng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MDNWPqYx;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720E5606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 02:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MDNWPqYx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796698486; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=SZqeUxQOPb1xRS5kKy6xgqGQ6vsdvNVDXuXW1R+cTOg=;
	b=MDNWPqYxCeWsGuBODMYGjoEqaEgNQ/a2USj2fP6j5+BlklJBhUbqb3bcCkjmm2bBGxwcbexEJVSHWaMOH4n8KEncagFI9Snl2PHuyzf90VbCAQ//Dq2mTjCwccoW4QSRuNgS+HodjOrWKr5gZmG12xCSNwps/5Xa665mYdb/TNU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGejSH-_1796698484;
Received: from 30.221.145.243(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGejSH-_1796698484 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 10:54:45 +0800
Message-ID: <2fb0400e-0b33-4d6c-b117-b8e77574ef59@linux.alibaba.com>
Date: Tue, 8 Dec 2026 10:54:44 +0800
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
Subject: Re: [PATCH] ocfs2: use kmemdup() for inode block snapshot
To: akafelixab@gmail.com
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 kernel test robot <lkp@intel.com>
References: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This has already been addressed in:
https://lore.kernel.org/ocfs2-devel/20261207110417.733837-1-joseph.qi@linux.alibaba.com/T/#u

Thanks,
Joseph

On 12/8/26 10:42 AM, Felix Huang via B4 Relay wrote:
> From: Felix Huang <akafelixab@gmail.com>
> 
> Replace kmalloc() followed by memcpy() with kmemdup() when snapshotting
> the inode block before filecheck repair.  This simplifies the code
> without changing the allocation flags, copy size, error handling, or
> snapshot lifetime.
> 
> No functional changes intended.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.com/
> Signed-off-by: Felix Huang <akafelixab@gmail.com>
> ---
> Cleanup for a Coccinelle warning reported by the kernel test robot
> against akpm-mm mm-nonmm-unstable (the commit id in the report,
> 6a1a4080bd91, no longer exists after a rebase).  This patch is based on
> the branch as of d69357a7d8dc.
> 
> Build tested with CONFIG_OCFS2_FS=m and =y.
> ---
>  fs/ocfs2/inode.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
> index bf3b30da86d22638721f8cb9db15be57352e367b..e42e0a06e8840e26916388f6409c6ddc5d924175 100644
> --- a/fs/ocfs2/inode.c
> +++ b/fs/ocfs2/inode.c
> @@ -2291,10 +2291,9 @@ static int ocfs2_filecheck_repair_inode_block(struct super_block *sb,
>  	 * taken afterwards would record that stray flip rather than what was
>  	 * read from disk.  A field by field undo would not restore it either.
>  	 */
> -	orig = kmalloc(sb->s_blocksize, GFP_NOFS);
> +	orig = kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
>  	if (!orig)
>  		return -OCFS2_FILECHECK_ERR_FAILED;
> -	memcpy(orig, bh->b_data, sb->s_blocksize);
>  
>  	rc = ocfs2_filecheck_validate_inode_block(sb, bh);
>  	if (!rc)
> 
> ---
> base-commit: d69357a7d8dcf4c815773d1f8c2f300b5dd19c82
> change-id: 20261208-ocfs2-kmemdup-01a8ad7942aa
> 
> Best regards,

