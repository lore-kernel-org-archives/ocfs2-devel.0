Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884406;
	b=Ko9gDhlhYT5V03ExuJIbjmbtD7ktKyjDIey9HDnyj+ldARMobwVqeFInftF4nB8tm0rh
	 93bHowTRoHG3zmLyleT3iwVHrGqWvW8nRMnNdBGuU4I6S9mr+kIbaQE13ZsoP6+0f0IoU
	 2D1E932mCKRROcNayKyJJuARp6FIj6TsHBl0lyWF+9yj4M+NEBZkAoBMz9ZO+ASL/6//Z
	 eTdb+spgTSV8YI9lSy56sehUrncFF+Oag3j820dcUoGie/JjB8B0UEYjrpe8grLkUJ/6H
	 GhpFpa7kD77AQu3zLz1+3TZMhM8/EG5Sm5a4I2MltEpkPTz+9G8HRYUvUT8/scg/BdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884406;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a8lJHr2ag3oTjGDhm7piyZUr+Me81rQJ4TQ0uQ5IpdA=;
	b=cE14bMzTmggQmK1OuFM4xCoPO/m/Q97IPRgrzV1xdobkT7H++5Y2iwV/hEq3A+A8EfRT
	 CTV+TtehewmqIjYRxhVX359IzLLEyB2MhddoMCnYGQ92zM+NrLlOZt/cabmaLeMjbR1Cm
	 H3/EbVJYBo4Xl+FpVh4fxqq67Fs1Y68LvAaOrt9qU8R2Fxy1sHoDoHsUisGf15xXJrdzM
	 p7rw3F/aHHjtts5kARpSwwtdC+I/+JNO2e8vNnhFT1K0s7tt0ynLPpjaAgMsGnZIYF3Hd
	 BcoPHrjVB344FJgDcXP6Lcis7sp+PB1xYpoFWVyHtQ0fx5QDvfNMCu/brQ/uPwT1yLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JMFYbAGr;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F40A606A31D
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 06:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F40A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JMFYbAGr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796884403; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=a8lJHr2ag3oTjGDhm7piyZUr+Me81rQJ4TQ0uQ5IpdA=;
	b=JMFYbAGry7dSjhgjz/cCaoTCEbYkOTqYEXTIi7pbFpiNtXipcGSB2o3LLledjK5ofBbE8OxdN7zqMHXcbO02GwPtxmTt6O8tbzSvt3SJfvGoxMhiEXDpw/zV3w9bMBtHRQt+vcr+LPX0Tw7gWm5XKpt369auOmuSsszy626ZcA4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGvppQE_1796884402;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGvppQE_1796884402 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:33:22 +0800
Message-ID: <0b62b99a-eec0-47e3-b345-1d8d87d65e72@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:33:21 +0800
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
Subject: Re: [PATCH] ocfs2: check target superblock in ocfs2_reflink_ioctl()
To: Peter Graham <petegeeg@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261209193359.c112a36fd1763c69@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261209193359.c112a36fd1763c69@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 3:33 AM, Peter Graham wrote:
> ocfs2_reflink_ioctl() resolves the user-supplied oldname and newname
> paths and checks only that both reside on the same mount, without
> verifying that they belong to the OCFS2 superblock of the ioctl file
> descriptor. On an OCFS2 mount with refcount support enabled, passing
> paths on another filesystem causes ocfs2_reflink() to interpret the
> foreign superblock's s_fs_info as struct ocfs2_super, resulting in a
> slab-out-of-bounds read in ocfs2_refcount_tree() (or further
> type-confused superblock and inode access if the refcount feature bit
> happens to be set). Reject cross-superblock paths with -EXDEV by
> checking old_path.dentry->d_sb != inode->i_sb alongside the mount check.
> 
> Fixes: bd50873dc725 ("ocfs2: Add ioctl for reflink.")
> Cc: stable@vger.kernel.org
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>

Good catch. Thanks.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
> Tested in a QEMU x86_64 KASAN VM on mainline b83b037f934e (v7.4-rc6+):
> cross-filesystem OCFS2_IOC_REFLINK calls now fail cleanly with -EXDEV
> with no KASAN report, while same-filesystem OCFS2 reflinks still succeed.
> A minimal reproducer is available privately to maintainers on request.
> 
>  fs/ocfs2/refcounttree.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 4f13b5a6f..56aa222b8 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -4485,7 +4485,8 @@ int ocfs2_reflink_ioctl(struct inode *inode,
>  	}
>  
>  	error = -EXDEV;
> -	if (old_path.mnt != new_path.mnt) {
> +	if (old_path.mnt != new_path.mnt ||
> +	    old_path.dentry->d_sb != inode->i_sb) {
>  		mlog_errno(error);
>  		goto out_dput;
>  	}

