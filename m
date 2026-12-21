Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815613;
	b=kK+dOEJ1eXqJNkyAFA82KwngcEZRL2shep/AxzCvLpnUCULZWy6AmvWs1Wd0J8QR45K2
	 Jmv0czz91m8pNP03smkSHmakYU8oishEGWfuQWpc6m9roDWbgKmxKdoVzfBW1ysruqOM+
	 aTRIT/dsHHJjL/wNOJcky7ojMihDSjc8e9e3mA2M257HWrSD/eoyvLmUqkRB93gRXI9s4
	 PDA4frcWRxoIvXa2/xdYmwxmzJwpVM6ogZBNlLgIns40GpX/keUS1wl9DxcHiwhrIghhV
	 ATJ+NidU/ddXHOIgPg82SEKLAcQ0q1Hdi/UKNZZG6+6miv7QVdwUVepQMPNKcNJ99Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
	b=ybLo/Jw8SbUt92gw+FFB3r7LsCTY0ROhR2TFVEU/1qbXBb5N6hVBCtoSsvaSPiglLNx8
	 sXAV4o3/9/tqcmB9IDD5iTliSfplqPxg7Cs4EJ+xEDYyVrWXRCV89qEeBIrcaA0KQ2y2J
	 Tv44jDX1PWY3R5CdGer1FrzoXPEM+sJGa3px9lByP4AdhhBRcmpWeYy/eKKaxVemuPMGF
	 C5sGO4TCBZLIepkWB57+bdQt248WdAzzN5uMowwTPJe3SpX+sbcbxlO6G70hpveLp3Ago
	 nWeYOnJqb6+Unznr59J0sVEwIdQWxVO1bVsCnWnETpq75/DXZQPxVdl7YQ1Mew9mVLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HttvEdkR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D853A606A31A
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 01:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D853A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HttvEdkR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso4823055e9.1
        for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 17:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797815611; x=1798420411; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
        b=HttvEdkRs9r/5IXhUP7fWRx1mTSXnb3fQ+PVURfja67eWwEPRSpgr/pUO4a/ZYeb0J
         oi9cQLZt9eiRunuaZxGhs7cCI/YoN132vTYV1VVmbiD3MXFMpIFi/ZG7TvZaTn7F8aT9
         Q6WMbjwnHVd20DA1b59KA+hlYm/nhllNy6lwwoYTKGfibfyY/9kQqHkqLabAdewLfsZC
         4KLJAy/U4wBFpP0Pqe7GM2yL9UYwcBa4W6kGHytNK+VLCZVWBz/F4jag7JcLGDVZxQuA
         0achEnBHgT2QzS7WRAD4zFYGdrh8obQsIBAqFoqakiYiJl38OJuat2PAj+I1btejwLVv
         2O5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815611; x=1798420411;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
        b=QiLl4O+IThNZb6FLwEBHYJgjn1njZKZJqZJu5LU1RD+fDSH9k8TENU3BgGZ6W0/+rE
         RtDQzy63AhupGpMvVauE/H+Q3vR2ka4xS9wo786O6twGTuyPcbcJ4UShV8hwsMQP9Ajv
         1kwefXIX/Qj6tfb7rS2+HjGESMhHX/P+9bw7YiNZCMIXkM+u51B+KEKvvNkE6/bV/R72
         xAopRjqYH1OdeuIFR9WHdo8RHX7WzGI6Bapy82P7poaua61c2X8gYH+cA+1znoh53FG6
         vEPco5IFhkgEJpNs66luxBvddimnF12uYxcb0t7sSMZLwtTmlwwfsOIcb0mS9XD1EwDh
         XNjw==
X-Forwarded-Encrypted: i=1; AL+hErEMiTpzRnwPwZW2VaJQ/R5PG7x5/NvuBZJu2k1LZzTFBO0njJo3xO6cYMOrZr7kQPwuB6qD1U78Bp7YMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFdpNOcEzX4HrPIap1VB8CudECaPjPiJyrdj64qP70ZA+2eh1s4
	lw6/ZBLBujSz8FX0iKV0Vm00dDO3f5gpUvmCntUyulSm9XPmTB5NdFwlFENOYnoqVk8=
X-Gm-Gg: AZFdTZf5GLBdWV5iY1foEYtTo0avkuAeJ7zcNBkWhvN9wfraawcb+VW7mejXe3xpd1A
	n+CFcwSDOn3wB1CxHGo3cw6ZisSBm8T3iUW7S5fboMk5ut2P//GP2rDA/hVQzFjxzfgagNhY0SO
	zzEyainGdmMhzjl9mUXc2Yxz16MlQJm36dBE8YeLl/1TR6B1NvMI0z5zRQRhhmRigB7D+OJT5xo
	/Fi9E13ngAiiZ5NXLH+LX1W9G5vsWtruNU2YGOAWH7GoTfkRQotbsuD+WBNSDjeoUn4tF4GAN1B
	ccNlV05LPsZJ/XAfgbJuwyEzP82ZRT1UtpfIG6r4Vv54bvOL767o0coH8JpvgtSur+LLoW5FExG
	xIh0k13DfiYLWSAdUNPEZg/WOPQRS6p5y2oimMNlJDIYg3rJypU/Vy5E1yTUB8tcfgwL1gvaLFs
	8FdmB0/jUQU+z195vJT5howxJXqwireIyu5hEV5KG4+KtE5BBqA2qBY32nBa+qdEQ+L+DoQVtXK
	1BQsp0rqPVbgvRc8OUpNh/kyy3w3RpWZTuDgE+SJuZCcx+L0lDHn4tQ1KBvBef8pnDYNLUz62l8
	Oj+papUJZL8VAkinCokAhKAE7V0Kj8w08eAhQ+XnKmNywaGTZkEot+Df
X-Received: by 2002:a05:600c:620b:b0:4bd:b2e4:9899 with SMTP id 5b1f17b1804b1-4bdb2e49954mr90318875e9.2.1797815611300;
        Sun, 20 Dec 2026 17:13:31 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm4463864a91.5.2026.12.20.17.13.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 17:13:30 -0800 (PST)
Message-ID: <d1a2cc6e-be32-4181-86de-7eec1e199526@suse.com>
Date: Mon, 21 Dec 2026 09:13:25 +0800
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
Subject: Re: [PATCH] ocfs2: reserve extend credits in
 ocfs2_add_refcount_flag()
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yifan Deng <cucdylandeng@gmail.com>, stable@vger.kernel.org
References: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 21:39, Joseph Qi wrote:
> ocfs2_add_refcount_flag() reserves metadata blocks for a data extent tree
> split via ocfs2_extend_meta_needed(data_et->et_root_el), but starts the
> transaction with only credits = 1 plus the refcount-tree credits from
> ocfs2_calc_refcount_meta_credits().  It never adds
> ocfs2_calc_extend_credits() for data_et itself.
> 
> ocfs2_mark_extent_refcounted() can split data_et and grow the tree
> (ocfs2_grow_tree() -> ocfs2_shift_tree_depth() / ocfs2_add_branch()).
> When the extent list is full, dirtying the root, the edge blocks, the new
> extent block and the suballocator bitmap consumes more credits than were
> reserved, so jbd2_journal_dirty_metadata() hits
> WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), returns -ENOSPC and
> aborts the journal, forcing the filesystem read-only:
> 
>    WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata
>    ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
>    ocfs2_grow_tree (fs/ocfs2/alloc.c:1476)
>    ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
>    ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
>    ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
>    ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:3753)
>    ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
>    ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
>    vfs_copy_file_range (fs/read_write.c:1581)
> 
> This is reachable on a clean refcount-enabled volume with no fault
> injection: a file whose inode extent list is full, reflinked in a way
> that splits an extent.
> 
> Initialize credits with ocfs2_calc_extend_credits(sb, data_et->et_root_el)
> instead of 1.  That already accounts for the root_el / dinode update plus
> the suballocator and extent-block updates, matching what
> ocfs2_lock_refcount_allocators() does for ocfs2_add_refcounted_extent().
> 
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Closes: https://lore.kernel.org/ocfs2-devel/20261219061426.3847801-1-cucdylandeng@gmail.com/
> Fixes: 110a045aca62 ("ocfs2: Add normal functions for reflink a normal file's extents.")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Looks good to me
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> ---
>   fs/ocfs2/refcounttree.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e352..9aab4de178b3 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -3768,12 +3768,13 @@ int ocfs2_add_refcount_flag(struct inode *inode,
>   {
>   	int ret;
>   	handle_t *handle;
> -	int credits = 1, ref_blocks = 0;
> +	int credits = 0, ref_blocks = 0;
>   	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
>   	struct ocfs2_alloc_context *meta_ac = NULL;
>   
>   	/* We need to be able to handle at least an extent tree split. */
>   	ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);
> +	credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el);
>   
>   	ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
>   					       ref_ci, ref_root_bh,

