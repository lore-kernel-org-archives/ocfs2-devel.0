Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608013;
	b=QJhNr9rapjC/luRHpxsAQINdRwxc4FpX+Ra//7Ept/wQgR4N+wlvfuZMlUNcT/Z6AC35
	 I6lUuiNgPhsVahsb/IDkNnz1khQaxLVs7AhjLM+1lfBVcELdu0XOVM22xg+ySkACzkt1t
	 AdV3+SR/WHE0jfBBPj/+SoWkbISCpVYc8C7RykUfrGplIP/1ClQsjw066D1si4dmNiaLZ
	 eUPM7ARDDJ8RWg6DFwnYRLbxtEewVRAmvRufulfmKyRdoswt4jNb/NYvEgx2MAWcyqrOE
	 9xlQwasDF2+Fl6+7hDQfabhgCczFrGqX1RxSxL366IDb9lcA7uJ+JuoyHTPpjq/lDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608013;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1rjIZtJ08/OMbRqB+ayySwjGMFRV9sSDHPIcuSQh0yI=;
	b=Rga9hinPj3j+fxDGexzpuiMsJnweP1Y8aCwJLbt5dLneagvQeitLkvbMLuYaBUrPrW6L
	 jqB794ub6bbYu16wJrECPQ//BgY8BbUm8h/UBuWZVkLxEcVp6hRd1IXPb1zLLPTcsoz/Y
	 01/55Urg5HBz5AVK4f5+dlPsK1kMKgTOa5iIzhCPLIl7+Cm5SVwkadGpkgdGqQkpLNgF8
	 3SbT9SRJ5XXWXBjujT6z4ghiUyjVNXv3jQYNCQkV/+71HdBYhoAx9/wo/PTIzcqisYUjR
	 Im7FJpUr8/KRtSRnUbbYljRKDo5D7FmyMW6utNktKGzXLLIlayiYbScJE3RkCB+ysfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jpr3Qxof;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6FB606A31F
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 01:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jpr3Qxof
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796608004; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=1rjIZtJ08/OMbRqB+ayySwjGMFRV9sSDHPIcuSQh0yI=;
	b=jpr3Qxof7SePhvmulyVRQ988ntmIkVfeDid4ZyJQEZZ6ZQHdItxyX0yZLvljnevj6hY9ETFm0jCQodmM4wO1cdKCzoLnoLRQELHnqcweboIqz+1XAxc6RC2tgbxoMkAQHa8GYIbMYkAJQqgOKECWnvpqSR/Mnzbt9c8Qp6r+ny8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGMmzGg_1796608002;
Received: from 30.221.146.93(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGMmzGg_1796608002 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 09:46:43 +0800
Message-ID: <8fc91b14-a873-4a21-b721-66d474344cfc@linux.alibaba.com>
Date: Mon, 7 Dec 2026 09:46:42 +0800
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
Subject: Re: [PATCH] ocfs2: release system inodes when loading system_dir
 fails
To: Jiaming Zhang <r772577952@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261205142347.3563105-1-r772577952@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261205142347.3563105-1-r772577952@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/5/26 10:23 PM, Jiaming Zhang wrote:
> During mount, ocfs2_initialize_super() loads the root directory, system
> directory, and global system inodes via ocfs2_init_global_system_inodes().
> Since commit a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job
> before return error"), it assumes none stay loaded if that helper fails,
> jumping to out_dlm_out past ocfs2_release_system_inodes():
> 
> 	status = ocfs2_init_global_system_inodes(osb);
> 	if (status < 0) {
> 		mlog_errno(status);
> 		goto out_dlm_out;
> 	}
> 
> In ocfs2_init_global_system_inodes(), ocfs2_iget() first loads the root
> inode at s_root_blkno, hashes it in the VFS inode cache under (sb, i_ino),
> and saves it in osb->root_inode.  If ocfs2_iget() then fails on a corrupt
> or unreadable s_system_dir_blkno block, the function jumps to bail without
> calling ocfs2_release_system_inodes(), never passing root_inode to iput().
> 
> Because the mount fails before sb->s_root is set, generic_shutdown_super()
> skips its sb->s_root teardown and busy-inode poisoning, freeing sb while
> osb->root_inode stays hashed.  When a later mount reuses that super_block
> address, iget_locked() on the same inode number returns the stale OCFS2
> inode attached to the new filesystem's superblock.
> 
> VFS operations on that file then run OCFS2 callbacks against the new
> filesystem's s_fs_info, corrupting foreign superblock memory or crashing
> the kernel (for example, openat() hits spinlock bad magic and an oops in
> ocfs2_permission() when locking osb->osb_lock).  Triggering this requires
> CAP_SYS_ADMIN to mount a corrupted OCFS2 volume and a second filesystem.
> 
> Call ocfs2_release_system_inodes() when loading s_system_dir_blkno fails
> in ocfs2_init_global_system_inodes(), matching the cleanup in the global
> system inode loop below so failed calls leave no system inodes behind.
> 
> Fixes: a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job before return error")
> Closes: https://lore.kernel.org/lkml/CANypQFYAkHt6ARjeVAEb7pBeAroaHhqVm_1BL6gqQdKV4rAv1Q@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Assisted-by: Antigravity:Gemini
> Signed-off-by: Jiaming Zhang <r772577952@gmail.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/super.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ocfs2/super.c b/fs/ocfs2/super.c
> index d2021405d408..1a8ff5d0f560 100644
> --- a/fs/ocfs2/super.c
> +++ b/fs/ocfs2/super.c
> @@ -449,6 +449,7 @@ static int ocfs2_init_global_system_inodes(struct ocfs2_super *osb)
>  
>  	new = ocfs2_iget(osb, osb->system_dir_blkno, OCFS2_FI_FLAG_SYSFILE, 0);
>  	if (IS_ERR(new)) {
> +		ocfs2_release_system_inodes(osb);
>  		status = PTR_ERR(new);
>  		mlog_errno(status);
>  		goto bail;
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

