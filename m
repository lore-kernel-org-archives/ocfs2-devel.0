Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469839;
	b=shg6MUb4wCoF1PIcNg4h9MnR00FV7nnY0jIBsi40gG+ScZxohGfNcRrSFeaiykOSv5Gg
	 1s2kHYocuVXAiMd0cgXNyUQnDLdAptuEufx0LIxxwuUPqsbc9SELCQc1wKk4XCPYc8ZgP
	 rrswMHlqhUIbIn+IjGe8K0yECbnuEH2Fcc4hC3WaeLeTlh9PpxwBM29EPB3YOgkaUiFHI
	 BNKfSNe5CqTmetAobCUuEupOVIECpuYBkesiYS1bw7wyPHaL4Igo+OqdnAQPywVfLAOOh
	 OkwWwnRMWlICkJj+J1yCHXe+YHvs5uCYVpBzYN74QxRGIKqxbheWEaihgWR9l9sLTLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hVFbfX6Qkx0k+yKIORWCdMD549YG6FBeFq1jsUwz5/I=;
	b=s+t9W1pLTuZdyCrnc3yLGobUDWCWiygyejCbNIP6YChULm5N/rUNfom0vbt6eKpYBKfn
	 yu4CcnikuSShLgfKTo9p3+JWjI4KUABTIN71BjhIXLYeSUM93ZKylshJ7HTjTOw9quh4b
	 AFlMEXZMf+5pXcgo4mUGwqBE3JtxfT+0KQ4g74QHDozEnvQ1IjX5heKV5HVOQIgw2ECJH
	 9hqGJMnx94BMp/enezKpUU11xdPUsxSLA72d8SgFi9kJZxlkVo2LJqGMC2u20mllmE4GL
	 iAaTJJWjl9IFO73h8yPVYszV39Ix/zZX3dI2N5bAv0gDS0seVJFjQNZHn2IPsRoaw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LJyskw1V;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910ED606A682
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 14:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910ED606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LJyskw1V
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso297945e9.2
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798469837; x=1799074637; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hVFbfX6Qkx0k+yKIORWCdMD549YG6FBeFq1jsUwz5/I=;
        b=LJyskw1V7IWyOtCi4qMkj52DNSRdGwq2kzUGktuRjsoti8G1+c6ZJLU/qMVSrlzpXx
         /hLkPN1OJ5pa8frKgtiKC4FXirOJn2VTKwvF6W48ujzW5NPZ3RsnOVRegVlSQo/DL/tC
         Tn5cNTqz9gmjXp4KI5DK4EmQKioShpogp9TJzQX1R5pv3nqBLBioFxgqHpNe01CIcpwZ
         uclUV0h9jfpl3ibusMiaJvIFLgp3/53QAW9prVbubE/M6bXXJGZmlws39hLzCH8FOwuR
         EmVQfYT1NkI5a0OJUS2hHbKzNXNQS/jCczeTzvJEOuzWGdK0ALcLvEYzB7VhlfBVXxiL
         lAJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469837; x=1799074637;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVFbfX6Qkx0k+yKIORWCdMD549YG6FBeFq1jsUwz5/I=;
        b=FYshWJNvUl6Z+qFbAzXYHauUx34kXfW2YsZ60CQm9Fb0yiRSaggC8uN99WDPdTg6+V
         qKy9BD5XpF11fQF6JDnBBk+AuXWubUByTaNvvOUBDjy7y2QZQc8Y8LJckDKT6247hGc7
         Wjh5s+h71GDA8mnYyBLJtTw00vFJQ1mDNVT8imTrt0g2MHxHsm2SPYIOCN7Qm7uYYqbr
         LVqA8NI1XyHoNJdAN87SYN8htuTr7x1HYnfdws6S3MfU9qIcHUXb8tpegUSBLzJLiVQR
         r0jI39pyHbF3JFzrpiY/JzTnit5jaPaLdBobP3cvJLwQNcdsThEklQ57me9piVRtCcOk
         UqXg==
X-Forwarded-Encrypted: i=1; AL+hErH4fwzS3KSB5tuA357uCv1w5yd8y06it0laSLu5u+mCeOm/uT9lgr+kX9gNzQCJrhkQVudBUbxXPFteuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGY65+NMBqQS1Bx8W+wcD8Upk2DkN4ctXypmImQX9N9C21uKzry
	DONWv2ZlylFIcZS4vHFu79v6lqiEqC+ezz8h67aBmZMoXqfGLb1CV6CPuBxCxurdTiQ=
X-Gm-Gg: AZFdTZeVuPDqv5d4ZOm6bsgoUU0A2HF89WticeusHmiQWu7Kobb6ePlQfXe7AEH5JzB
	f9yZtXk+zBg4D1wnbnU1/KQgqS3cDaz+lJXj+E5T/+UkoFUh6zrFjFjXYJ6cHiVJ0r79nN+vM6R
	ZFrQHX/whZ6qUQvnpOWMQIfsrypeDEu4/gto3z6RJhL8Hz3nNry9lLB6r3INjdmHV7eLduNzXIg
	EJ+4KbuD/f7usRKndAM5wTgmHy8FBCAhjtp1k7vCLLPGBNeNYW/P0f4EVIWj5neLXOxgU8OxSs5
	XySYzthZYBV7QaOl6iI7zUyvspQPU++HeJGu26AvAAWSzfZA2EDus0GDcpjP3yP6PVUyGQkl2A3
	UABUwBLZNnoDuBCNS1YkDCW0bf7JOlkrvtRjvF2+5NpkU5vVGzm3OqxUjfTcJ60xQXrLSVDRQoW
	1f08BhCX3STvhkEjmik6hCbeJcB67JqJ7OK5RgFaicPYjmWdxnBUj4YODS+hgPdoEkilv34eSwh
	Sw4QJp5w2tlr9BII5HWgdY81Zl9e6WTVyRwam6zNUoDWAi3hfHJ2qqqgPz8qDqiYNA9D/3Tu9F4
	pYCSeC1KHxLnZfqUqman2Tn/X00LpLUOQ0lXf/3R/RUZMTvehERhrrAjXg==
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr235065645e9.0.1798469836886;
        Mon, 28 Dec 2026 06:57:16 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm22393753a91.2.2026.12.28.06.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:57:16 -0800 (PST)
Message-ID: <36d3cf56-d709-4c11-b508-048ac33ae9e6@suse.com>
Date: Mon, 28 Dec 2026 22:57:09 +0800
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
Subject: Re: [PATCH v3] ocfs2: skip reclaim for discontiguous suballocator
 groups
To: Michael Latman <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev,
 Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Su Yue <glass.su@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
References: <20261228142626.193626-1-mlatman@gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261228142626.193626-1-mlatman@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 22:26, Michael Latman wrote:
> _ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
> to the global bitmap starting at the group descriptor.  For a
> discontiguous group, c_total includes blocks from all its extents.
> Reclaim can therefore free live clusters between extents and leave
> later extents allocated.  If the range crosses a bitmap group
> boundary, the bounds check fails after the group has been detached
> and OCFS2 can go read-only.
> 
> Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
> suballocator can reuse them without queuing reclaim work.
> 
> Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
> work item identifies the group by block number, which may have been
> reused for a discontiguous group in the same allocator.
> 
> OpenAI Codex assisted with log analysis, code, testing and the
> changelog.
> 
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>

Looks good to me.
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> ---
> Changes in v3:
> - Restore the reclaim comment and list discontiguous groups among
>    the exceptions, as Heming Zhao suggested.  No code changes.
> - Trying git send-email this time.  Hopefully the Fixes: trailer
>    stays on one line.
> 
> Changes in v2:
> - Skip discontiguous groups before queuing reclaim, as Heming Zhao
>    suggested.  Keep the worker check for stale work items.
> - Shorten the diff hunk headers to avoid the line wrap seen in v1.
> 
> Tested v2 in x86-64 QEMU guests on mainline a79543c10b20 and with a
> backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.
> 
> On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
> each of three unpatched runs and none in three patched runs.  A
> separate boundary test on each unpatched kernel left the file system
> read-only with 1024 errors.  Both patched kernels stayed writable
> with no bitmap errors.
> 
>   fs/ocfs2/suballoc.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b5..3eed05d 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
>   	if (status < 0)
>   		goto out_alloc_unlock;
>   
> +	/* A stale work item may refer to a reused descriptor block. */
> +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> +		goto out_group;
> +
>   	main_bm_inode = ocfs2_get_system_file_inode(osb,
>   						    GLOBAL_BITMAP_SYSTEM_INODE,
>   						    OCFS2_INVALID_SLOT);
> @@ -3121,9 +3125,10 @@ _ocfs2_free_suballoc_bits()
>   
>   	/*
>   	 * Reclaim suballocator free space.
> -	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
> +	 * Bypass: global_bitmap, discontig bg, non-empty rec, sole chain rec
>   	 */
>   	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
> +	    ocfs2_gd_is_discontig(group) ||
>   	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
>   	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
>   		goto bail;
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

