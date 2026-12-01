Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121416;
	b=cwvUc16Gb/T+S06okanGZUhwO2M8FT7+cUg0Z4etRe8govQULSe3Ul8e7AP2P8LwdPjX
	 nMbumGdrtTXSJJRBdTl+9nZvIrP1027BLtamJ9V9VymYNSO8u4WSeRL9iJjt12I74NAZM
	 fB4thtcOJ+/BsRzaGX0UbGhJizcJZT07+BuyqrsihG6dPZ0P2H423Nwq8J2bY9zLo4y/3
	 2blFNxeVl27MGixmj29iCmyXBZnjUc46CzqEReOh9heEduoqbN84TJ4NgJpAorqcKcO2R
	 ZyyYDyJZjto8Ow5mxZyTDdfeGPFhCfHwIxfNKPBlP9B+5yEhcv7apVtCG3bo7CqUq6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121416;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=jAoJ0dxmV0FNy/83OSzcDEQbuYKPD4ajA4+pFxQ7JDI=;
	b=YY4dI7XqqHV/tfTfHSZVHEHXfjPSALYlTq1bdaGScxyZWm4O/GIsvBG4Ooe5j+Oc01C4
	 Vakpf4iVdpFk5r0+f8H9MwAO5yrm3IqOT5OOo2yVuAR5wdgf1BUbghPlB1xiaUHj2XzQ5
	 I8LnGABOOoDm62RyzGu8xnVxk8DVNBbAjjDjMqEQp6iFOumpvM/WqpSEepPNUE1vJ9GqJ
	 +BYqivLOfvUdZnxZHLXaTLAW0rRyi4XIsBKMtYr6CwyiOjwD5nSoO39AWs7LPv2HFUgIL
	 cYgWRgok0ktO8Zq5sUoxENGgq7ikygAdkPDm6CRMz2hZeQQ1DfNteCr9u/0+PWmiWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="V5/m6rbQ";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KF7m6j6M;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=u5Zuzh2A;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4mhRqcjJ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3190F606A31A
	for <ocfs2-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3190F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V5/m6rbQ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KF7m6j6M;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=u5Zuzh2A;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4mhRqcjJ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 151A52221E;
	Tue,  1 Dec 2026 10:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796121413; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jAoJ0dxmV0FNy/83OSzcDEQbuYKPD4ajA4+pFxQ7JDI=;
	b=V5/m6rbQ72nkaF9LJ0sHopFCZNNyiYperdAqtnlR48YxO+y+lPQbQeHHqXK3BVRhs/IDn/
	pThov19Uggyzzc7jEbrkROkpYUcIdzjp0vzKjHjgllW386UwENmAJhdmuWh5Ak5CFBMFnb
	Rg7FzDEGoZtPsWzXQFGw7sgcc9l0m1Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796121413;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jAoJ0dxmV0FNy/83OSzcDEQbuYKPD4ajA4+pFxQ7JDI=;
	b=KF7m6j6MU6fINuic/LT6n4tfRzbXfjKXY5hOiuWFBFZY8QPZsAqZXdXciEonwlm7aov64p
	doMNiLG1b/btBNDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=u5Zuzh2A;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=4mhRqcjJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796121412; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jAoJ0dxmV0FNy/83OSzcDEQbuYKPD4ajA4+pFxQ7JDI=;
	b=u5Zuzh2AX2OyPAWmMvDSg1WBu2Oew7FQ5foNv1yLXdkfE4XznI2sGmkWiPNDCH/TajgTc3
	MyWrfZsZ+G4UFBrhiEGz73NC8y7HmHVUANvy0BuVjcp6nBxyTrkim6jf+Y9s2jt5Vvi9hD
	Q49Sdy4Ky0qxh0i0Fgs5vNyfTln77fY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796121412;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jAoJ0dxmV0FNy/83OSzcDEQbuYKPD4ajA4+pFxQ7JDI=;
	b=4mhRqcjJnEPAPb7bTty9Ar9jprD8soQDK83lBVuhLWd+FxtM4xsSe3WDO37ZVm28vhEl/n
	S4nfpqRhaSOznPBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E0D5E134E9;
	Tue,  1 Dec 2026 10:36:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id X9TILUOjDmvMVwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 10:36:51 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6D4A6514B8; Tue, 01 Dec 2026 11:36:51 +0100 (CET)
Date: Tue, 1 Dec 2026 11:36:51 +0100
From: Jan Kara <jack@suse.cz>
To: zzjas98@gmail.com
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>, Jan Kara <jack@suse.cz>, 
	ocfs2-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] ocfs2: don't free a NULL chunk in
 ocfs2_local_quota_add_chunk()
Message-ID: <nzcjdniso3fiiv65y6rc3nmib2cw37suvqihqkjfp6qzrzwg5u@pz7r4tzwn7ix>
References: <20261130-kbug-l1059-ocfs2-quota-v1-1-ea88bd28639b@gmail.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-kbug-l1059-ocfs2-quota-v1-1-ea88bd28639b@gmail.com>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,checkpatch.pl:url]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 151A52221E

On Mon 30-11-26 17:56:19, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> ocfs2_local_quota_add_chunk() allocates the in-memory chunk only after
> the local quota file has been extended. If ocfs2_extend_no_holes() or
> ocfs2_simple_size_update() fails, for example with -ENOSPC on a full
> filesystem, or if kmem_cache_alloc() fails, the function jumps to the
> out label with chunk still NULL. The out label then calls
> kmem_cache_free(ocfs2_qf_chunk_cachep, NULL).
> 
> Unlike kfree(), kmem_cache_free() does not accept NULL. It calls
> virt_to_slab() on the pointer and reads the struct page derived from
> address 0. This can oops, or warn about freeing an object that is not
> from a slab page.
> 
> Allocate the chunk before the file is extended and return right away if
> the allocation fails. Every jump to the out label then has a valid
> chunk to free. A failed allocation also no longer leaves the local
> quota file grown by two unused blocks.
> 
> Found by a static analysis tool.
> 
> The fix and this changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Fixes: 9e33d69f553a ("ocfs2: Implementation of local and global quota file handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> An alternative was to keep the allocation where it was and guard the free
> with "if (chunk)". Allocating first also stops a failed allocation from
> leaving the local quota file two blocks larger.
> 
> Two related issues on this error path predate the patch and are left out of
> it. If ocfs2_simple_size_update() or the chunk initialisation fails, the
> extended local quota file is not shrunk back. Also, ocfs2_acquire_dquot()
> does not undo the dq_use_count it has already committed when
> ocfs2_create_local_dquot() fails. Happy to send separate patches if wanted.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): fs/ocfs2/quota_local.o;
>   no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  fs/ocfs2/quota_local.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/ocfs2/quota_local.c b/fs/ocfs2/quota_local.c
> index 8be76fa784ac..5a241d465f46 100644
> --- a/fs/ocfs2/quota_local.c
> +++ b/fs/ocfs2/quota_local.c
> @@ -1003,6 +1003,13 @@ static struct ocfs2_quota_chunk *ocfs2_local_quota_add_chunk(
>  	struct buffer_head *bh = NULL, *dbh = NULL;
>  	u64 p_blkno;
>  
> +	chunk = kmem_cache_alloc(ocfs2_qf_chunk_cachep, GFP_NOFS);
> +	if (!chunk) {
> +		status = -ENOMEM;
> +		mlog_errno(status);
> +		return ERR_PTR(status);
> +	}
> +
>  	/* We are protected by dqio_sem so no locking needed */
>  	status = ocfs2_extend_no_holes(lqinode, NULL,
>  				       i_size_read(lqinode) + 2 * sb->s_blocksize,
> @@ -1018,12 +1025,6 @@ static struct ocfs2_quota_chunk *ocfs2_local_quota_add_chunk(
>  		goto out;
>  	}
>  
> -	chunk = kmem_cache_alloc(ocfs2_qf_chunk_cachep, GFP_NOFS);
> -	if (!chunk) {
> -		status = -ENOMEM;
> -		mlog_errno(status);
> -		goto out;
> -	}
>  	/* Local quota info and two new blocks we initialize */
>  	handle = ocfs2_start_trans(OCFS2_SB(sb),
>  			OCFS2_LOCAL_QINFO_WRITE_CREDITS +
> 
> ---
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> change-id: 20261130-kbug-l1059-ocfs2-quota-b402c6eeb200
> 
> Best regards,
> --  
> Zijie Zhao <zzjas98@gmail.com>
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
