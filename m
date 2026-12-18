Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588319;
	b=D7TPhWjN5lntFyew99EcYjEW55AyFY0D/c0REA0XOikkD2XM8WzpkzBzBCBbsedS8TFX
	 ZQ6UxPkkXWk/Nlx78VsYjW/MNV1SLDVlonUDfWbNA/vaz1yAPUdypryzGqH/r3mAjawgD
	 aft/3hBPRUjE+brkygcKpxEFHPwc0rdTtpscDOPBRY1aoY+LZgdfhag6t4/Ow8qXl6YhY
	 CXQEsEzOZWT4TjpItXCWByPw3apJwol9yy6FfQTinRKHuJ3FfzSMawnsrbjxccyP6DJxP
	 Bt5oEt0QV9Sy2euSznJtZAkzkRJIqGTLswOL3Y/yttnHMEG7jPpYV3Ly2dblNRU17kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588319;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=NWfZTbOFEOogWZdaed3KTG96wYAigrfKyljb00zlL3o=;
	b=RmLldGr0fEbxsOQBT3NbEacl84fT9J8xPVKgZfN9ziaKY6asLtJMGUtdQwbM0F9SUQl1
	 EOpTs5/SDY4vEmREuM+eyy24070ESRwxl4EF4tkJ2RsUkDgmKE3qAA9zxRlunxg8MJsrf
	 GZYvfDF8gYkEXHotWL/SmCIxSswKH5joZY9CKmHeHqJABG99hQWFBGm3sx1qtxEuL+hBr
	 rt07JXquy29KpH4uDOBXvJdjgoX9OcHw3KOJw3mV1dIJzESTlR0Flx2n4wiDGJrP8UVzw
	 iwUp9mQPr5h2TzKMW2fzzMk8Uc1qLQa5PjMjrZr4hPXzohReYDrhXHUpY1PkhH6Oh6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YZNYd3w4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wq90YW6M;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YZNYd3w4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wq90YW6M;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34938606A32E;
	Fri, 18 Dec 2026 10:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34938606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YZNYd3w4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wq90YW6M;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YZNYd3w4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wq90YW6M
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 43C9B1F46E;
	Fri, 18 Dec 2026 10:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797588317; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NWfZTbOFEOogWZdaed3KTG96wYAigrfKyljb00zlL3o=;
	b=YZNYd3w4WcqSvBH5qDBbUZRCJmtDfb5TibX025pDoB0z+kpvWUQmBQaqx33SAUy4mMrdBI
	gQ7Va2LCj5p3QxKVhjUpsB+TXszARkQ3WMigpuH/u9TvWYqZCgqs4xEj/RBJ8uX0vdD96/
	qwUqLWTwWPsFMfI/+ATehB60kJs+a5s=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797588317;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NWfZTbOFEOogWZdaed3KTG96wYAigrfKyljb00zlL3o=;
	b=wq90YW6MMEldi1O6fCLE58Cy1ZTPXRdazNGlagTdKZ5nJjSYKT4nZQbCX1LB0ptZKPxeJf
	B83sC4JMmy+LwBAA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=YZNYd3w4;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=wq90YW6M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797588317; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NWfZTbOFEOogWZdaed3KTG96wYAigrfKyljb00zlL3o=;
	b=YZNYd3w4WcqSvBH5qDBbUZRCJmtDfb5TibX025pDoB0z+kpvWUQmBQaqx33SAUy4mMrdBI
	gQ7Va2LCj5p3QxKVhjUpsB+TXszARkQ3WMigpuH/u9TvWYqZCgqs4xEj/RBJ8uX0vdD96/
	qwUqLWTwWPsFMfI/+ATehB60kJs+a5s=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797588317;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NWfZTbOFEOogWZdaed3KTG96wYAigrfKyljb00zlL3o=;
	b=wq90YW6MMEldi1O6fCLE58Cy1ZTPXRdazNGlagTdKZ5nJjSYKT4nZQbCX1LB0ptZKPxeJf
	B83sC4JMmy+LwBAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2D6991348F;
	Fri, 18 Dec 2026 10:05:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HDrECF0FJWuMdAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 10:05:17 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BF10E192204; Fri, 18 Dec 2026 11:05:16 +0100 (CET)
Date: Fri, 18 Dec 2026 11:05:16 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH v2 04/12] ext2: stop fiemap at a hole past EOF
Message-ID: <u3m7hkqscsgiw7rzkof33jwaktjknjlwicuwgyjh3uj5ahs25k@vn3jhfwca5q7>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-4-2ee947d01c84@kernel.org>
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
In-Reply-To: <20261217-work-fiemap-kbuf-v2-4-2ee947d01c84@kernel.org>
X-Rspamd-Queue-Id: 43C9B1F46E
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Thu 17-12-26 11:12:38, Christian Brauner wrote:
> ext2_fiemap() limits the length of the range to i_size but doesn't take
> the start of the range into account. So a request that starts at offset
> N maps up to N bytes past EOF and calls ext2_get_blocks() for each block
> in there with the inode lock held. Every caller that continues after the
> last extent it got runs into this. For a 4GiB file filefrag takes 75ms
> instead of 2.6ms.
> 
> Similar to gfs2 let's stop at a hole at or past EOF in
> ext2_iomap_begin() and drop the limit.
> 
> Fixes: 8b1e7076d26b ("ext2: use iomap_fiemap to implement ->fiemap")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext2/inode.c | 14 +++-----------
>  1 file changed, 3 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
> index 9a5416fcd8ab..1891de2d763c 100644
> --- a/fs/ext2/inode.c
> +++ b/fs/ext2/inode.c
> @@ -828,6 +828,9 @@ static int ext2_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  		 */
>  		if (!create && (flags & IOMAP_WRITE) && (flags & IOMAP_DIRECT))
>  			return -ENOTBLK;
> +		/* Stop at a hole past EOF instead of walking it block by block. */
> +		if ((flags & IOMAP_REPORT) && offset >= i_size_read(inode))
> +			return -ENOENT;
>  		iomap->type = IOMAP_HOLE;
>  		iomap->addr = IOMAP_NULL_ADDR;
>  		iomap->length = 1 << blkbits;
> @@ -867,19 +870,8 @@ int ext2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		u64 start, u64 len)
>  {
>  	int ret;
> -	loff_t i_size;
>  
>  	inode_lock(inode);
> -	i_size = i_size_read(inode);
> -	/*
> -	 * iomap_fiemap() returns EINVAL for 0 length. Make sure we don't trim
> -	 * length to 0 but still trim the range as much as possible since
> -	 * ext2_get_blocks() iterates unmapped space block by block which is
> -	 * slow.
> -	 */
> -	if (i_size == 0)
> -		i_size = 1;
> -	len = min_t(u64, len, i_size);
>  	ret = iomap_fiemap(inode, fieinfo, start, len, ext2_iomap_next);
>  	inode_unlock(inode);
>  
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
