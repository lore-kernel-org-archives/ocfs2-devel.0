Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512946;
	b=z7fHZnV5ZTqRk+19NT/ZdYBzAB2DU2A7YYQrWn3amDQ4fPjswc0XH6ra4FRGfKw6AgsJ
	 IdxsuprmT3tbHwVQ8pFfx11Sf7QyfAyhuRb1tXEa55G1W+V3AUuzV8ZH7mhJborJs4ZOk
	 x3BOOlrXKGgDwvR/SwbX6DZP7eHJ3N92qHl13ftPs564+H+TrwZjb0SfL/IbS7qucG6Yx
	 gIlVQHS6hHn9CdRtLFuUOyuoVsm0MZy/lswZxb1YHtclGnzyJzk1jozVxSsQcUnM6o1UH
	 s3wFjYA/iCy6vCq20mSzsT0sCdfouOQpum3f/1ky7TaTwB/u9KQZfZWByCEGZaLbSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512946;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kjvy5EhDs4HdX/LIRiWSPy7zHlN49R6CvHD0FPlgl+M=;
	b=Lmh80ksINne5/KWZ9u+btkEkerQfxbahx9W0cj96J1awAe+ntoX33jSgT0aQLBQxBy6x
	 18BbLn+vWDP9WiJeEocTjKHMlB7K0FSQ/ZC6totnJ1UEnJpupl44QWMVgrx0QhfTu8Vks
	 AWVNStszjQ9ViHWxrHFZ6Yv+4rQKBSpy3cTqsR+UfPNDgS15Y7z3RVTBYg7zIN/Lh9Y6k
	 v/sr+/FMvvVwmx6/fIexRwo32r2ZioBqSJNe5J6K1e9y2Vmn5Rr1m6BIAqowizXW7gMeZ
	 MymO5YHjyqTdsCI9DPnebplcsrn6DCqw5Dxybzg9qofWnxtcW8Euxca+XTYlpB8WnrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="Yy4P/X1t";
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B8C606A335
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 02:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yy4P/X1t
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798512943; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=kjvy5EhDs4HdX/LIRiWSPy7zHlN49R6CvHD0FPlgl+M=;
	b=Yy4P/X1t7I4H7iqi/2ZYZx3OluTjHxhOxphPgw7eV5b8CJ4UDuOD6FwqLaoRcq2HBhn/EkraF30Pjn72cM2Xl9vJLqbgE+gIitGNCUHqKOuDzLNcN78XBrJWBiemK7deBNyoNJBDmvPbV2JWnsHw03gmIqyA3SEoPjGoJmk3u0Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XJ-uSJy_1798512941;
Received: from 30.221.145.188(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ-uSJy_1798512941 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 10:55:42 +0800
Message-ID: <bdf9a6e8-cde8-4eae-b49d-e394d6a8c202@linux.alibaba.com>
Date: Tue, 29 Dec 2026 10:55:40 +0800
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
Subject: Re: [PATCH v4 1/2] ocfs2: skip reclaim for discontiguous suballocator
 groups
To: Michael Latman <mlatman@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Heming Zhao <heming.zhao@suse.com>,
 Su Yue <glass.su@suse.com>, stable@vger.kernel.org
References: <20261229021813.506729-1-mlatman@gmail.com>
 <20261229021813.506729-2-mlatman@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261229021813.506729-2-mlatman@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/29/26 10:18 AM, Michael Latman wrote:
> _ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
> to the global bitmap starting at the group descriptor.  For a
> discontiguous group, c_total includes blocks from all its extents.
> Reclaim can therefore free live clusters between extents and leave
> later extents allocated.  If the range crosses a bitmap group
> boundary, the bounds check fails after the group has been detached
> and OCFS2 can go read-only.
> 
> Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
> suballocator can reuse their free blocks in place.
> 
> OpenAI Codex assisted with log analysis, code, testing and the
> changelog.
> 
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
> Cc: stable@vger.kernel.org
> Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> Signed-off-by: Michael Latman <mlatman@gmail.com>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/suballoc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b5..00a82bd 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -3121,9 +3121,10 @@ _ocfs2_free_suballoc_bits()
>  
>  	/*
>  	 * Reclaim suballocator free space.
> -	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
> +	 * Bypass: global_bitmap, discontig bg, non-empty rec, sole chain rec
>  	 */
>  	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
> +	    ocfs2_gd_is_discontig(group) ||
>  	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
>  	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
>  		goto bail;

