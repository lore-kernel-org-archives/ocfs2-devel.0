Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466685;
	b=Lm5LUkLF5HqrFyDdv7iOnv25XGerytylQkKGI3cL9d3Vk53MIHCi+g0DuBGDmU/Px+M6
	 N+ncJbx3BAcOzicGDCDr2TZxRpEbUwgCEQLBxJZQh7ArlQGjBNSdps5XEVJy6NjTNv3eg
	 P3rdzAXiXI3Xun2IJm3E4dmp5cVAbXu9DfXXkQZ9eXmzdp5+Dsop7Y0ThCLCL7bhxyQ8Q
	 Z67fHhAtZbELkN2405dD1WrgTkI2i5qTTKkr7NIipdg3Ej+lkK6dgWKvM0oflTKswziv0
	 Gpz0YbPrFe44CXTCjsU+TqasSo97AqQKxbewOoF2Qj10XA5b/gWjXE/YJ+ij0TxCrpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ng6jlHtD+Sj6IMLqsdCI8tsM1axYHcN7mlUfh3qbO+k=;
	b=yzE921qKdhY30iGNNPuZo9giq2vEIYBA8Zr48t9KlZ0BOInjGTEtbfssYXc4pHRl5Mzj
	 u76MNoPNK5uRi1yLfQ51EsXGylhQUC0UQwQXBxWQyQmByZlxOYUycUB5RHWd5EreyqFYF
	 I9x/tVJRzlWrXzI3R8l4BYg4xrwRGHIL/O4y1++9i413eXTaI0aHfz1UcYkYEYonMLTJT
	 6xglrDCi7mJEc52bqs2TL5K9w3ScK5PP8IOgU0YvKMLfdU4hssrH48Msnqfd/4629e11z
	 VAbs9x+4U4qHITL2+5J6SqK1lOAaG1OsPURbZSLeFpHnyyde7pvam4Nu+K36ZqQ6sUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XEdljWnh;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36EF606A68C
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 14:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36EF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XEdljWnh
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56bda4b531so82323866b.3
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 06:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798466683; x=1799071483; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ng6jlHtD+Sj6IMLqsdCI8tsM1axYHcN7mlUfh3qbO+k=;
        b=XEdljWnhLUsr/qsHeYD29r2qsjGNxzNp6mBExj2bYq+pcInYD5VDF33Qla1L5Kchev
         b8/8VBG3tt77KzDK4K8ZRsu2wrj8COP4h0KNMhdCVn+0egvyulbzPh85JQMVUQ4fthCj
         ZE9C8ggYWsPU6Q66ylawxvzbBkmVXf0Q7O8QUeQwVCoWUlF2JV9rJzEMrJ+gMEsY6jxq
         E1/9UNNmxR8tmkOuJmhI24vhPD7wpbA97tehuDZ2QYz5rFfAzz2DxnMVFUVGfj9Ivw/U
         n741ElbqVCQVHSV5sXSckH/wMIkzPNqsk/t+ZH0WUYIjicBmSuSzbcP0npDLmNqfHDjF
         pifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466683; x=1799071483;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng6jlHtD+Sj6IMLqsdCI8tsM1axYHcN7mlUfh3qbO+k=;
        b=Nod6KJdyOK5Jkt84kzDTnzy24m0bBvTh4SBjyNcX2M8HfxU5Pt0lkZZfK3BCaDADFm
         FIe7hzUkmt/mnOlLsT7Iseac0JlOcyNVOuwk6Z1eD2jL2/zVQWb17Qva6pcJ5Gp0kMWe
         VCkbKCLv8XZaG3YL0Jm06DZwd7/sAfNrJiLWfM3Ie00BjvUh+bbLIK3KhUKpdJ4XfpeA
         VbE+Kdd4Q7tfp59gkyRiv7SIB82IC5E9580w7kY9U7mFU7Kf2udXIJzvQUOLhdvZyfJT
         ofiE5Cm3rTl78r4tJRoqtLad+CiV0hGckPiXDib/vtgBZYvDUBhe0NRCY4ENV5xz22Ir
         kQTQ==
X-Forwarded-Encrypted: i=1; AL+hErH9qo31D2D2WF9pg3+x9Kt12gSpz/kX0R6Ocue2WaHxzyCwE4nTi6fSKgJUZc+It8Cg8TdpRL/by4+lfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFCTcg5eVw+Prx0qe5CJDYbRO1xDKxiZ7aNWhTi2UYjrsy0bSh0
	Xm2TEFFXfm+r5uabfwIqR9M2AAbTUu8sOpjWw/vw8tVVvr34UJm203rnCy47I6DVtIo=
X-Gm-Gg: AZFdTZcPIfgrynEMgj39cX4ZwMaXjp7YZFa1oyH2LyeuINVHEWgj2Uohizuf7elD0ny
	SQCnqiOB4UbbRuk/PmSp67kVWHYRothge8pMXnlNN+SlXiNIk7A5dpWsZ0VygT1zCzeGgKhCULF
	aNtuDj4cJL8Gdo65uEuVr6evBgrcxjl4E6mlG26hNSpzSe6HWYy05aS7lzipX1mXg3g1m/QUUGM
	V9wE+0vyHBnC7J/hHWgNu67ti6BzXTC5w+9lJ9key6aNbW+4V8ORZwZ7hFXWcEUcWUFc7YNfGqT
	9wYQSYhBWBU/SEbwDVvSIYrJKAwCtMt4XBcsPVjo2VLNeGQ+2I2TuBCLaytwZuH3h2ly4eKeDI2
	+IHLtP11/meknCACkiPpjA2nezFcTlDA7AwPQ6GsPUySJKMpdUfBFCtktA0ED9XbFMBApQVUCWc
	Z5VVNVrGOhMYsjBHb7Qe0kU+M2jaJmVXWXspoJYQzpL8B4p4GQRVsssxoSg+jyELUwaIgIvIBU3
	uyXkRIHCP38jb+bUpcPFDttrSGAGnj4D+v9qABHxtJ7ZC5MdDbDvc7iDwyCU9r37qNATdGuNLY4
	Qoxe/OTzkuR8h7WY16znQHh3+oku3Fnk1E0LOyMKpGf9XQ1oWjCWrV/pEtfKAdJRXNSofjHEQbU
	EGw==
X-Received: by 2002:a17:906:b1c6:b0:c56:c294:5360 with SMTP id a640c23a62f3a-c59ea7ce56fmr1181272866b.2.1798466680986;
        Mon, 28 Dec 2026 06:04:40 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm20276288b3a.29.2026.12.28.06.04.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:04:40 -0800 (PST)
Message-ID: <c97f748a-02a4-4aee-ba38-ca7fcb7c09a0@suse.com>
Date: Mon, 28 Dec 2026 22:04:33 +0800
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
Subject: Re: [PATCH v2] ocfs2: skip reclaim for discontiguous suballocator
 groups
To: Michael Latman <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev,
 Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Su Yue <glass.su@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
References: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 20:52, Michael Latman wrote:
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
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
> suballocator free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>
> ---
> Changes in v2:
> - Skip discontiguous groups before queuing reclaim, as Heming Zhao
>    suggested.  Keep the worker check for stale work items.
> - Shorten the diff hunk headers to avoid the line wrap seen in v1.
> 
> Tested in x86-64 QEMU guests on mainline a79543c10b20 and with a
> backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.
> 
> On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
> each of three unpatched runs and none in three patched runs.  A
> separate boundary test on each unpatched kernel left the file system
> read-only with 1024 errors.  Both patched kernels stayed writable
> with no bitmap errors.
> 
>   fs/ocfs2/suballoc.c | 10 ++++++----
>   1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b5..653e148 100644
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
> @@ -3119,11 +3123,9 @@ _ocfs2_free_suballoc_bits()
>   	fe->id1.bitmap1.i_used = cpu_to_le32(tmp_used - count);
>   	ocfs2_journal_dirty(handle, alloc_bh);
> 
> -	/*
> -	 * Reclaim suballocator free space.
> -	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
> -	 */
> +	/* Reclaim can only return a single contiguous range. */

It's clearer to restore the original comments and add 'discontig bg.'
Besides the Sashiko low issue, the rest looks good to me.

- Heming

>   	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
> +	    ocfs2_gd_is_discontig(group) ||
>   	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
>   	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
>   		goto bail;
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

