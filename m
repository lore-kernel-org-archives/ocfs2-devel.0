Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460193;
	b=XdCnMMfDqNiA+MmuuiHcdXRuoLvIPviXDQBNna5hm9GyU0Y6NPj4DgU3IhGeFKzWgqz1
	 ouLPzYyclLw5zw4u/w4zOUyzpQCGePlyrjxqLNPTVHVP85ByyNQ0+8UET16gsmu4iQLGt
	 zxVJrvi4t5karBZ3rwt/9y3zyIKV4cUHSpUBywSASPd4CMjf9ZajojckO0yf9xsTlUnMM
	 hGOz6JDJH7FdUeo8htsdhDCzkhHvbO2otyUuQ7v+ChINpl0rwzmFXjBFDI+b7om8jPQ/E
	 4OmELNBNru/zi4ST9pQeRP2C9n80eEbtPRpgecMDUWvb1kVOy5bMgf5VGKfyAvR3w8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lrzQJ82xG88Yguy2tbkH4TYr6HLZrkV7gyZszYTPmcY=;
	b=WeIcUA1XPqho14br092ThThExGSkyUtdFOcJHZsff3w3x8bWH535RyUWmzRRPXH30rod
	 49HfokGpdfz8EITVfuaLvIqYUa1azxeGnzkDY92mD3QEgUgPtm6TuztDNdmI02vJFpxdS
	 2ccQSRRO+HjRAJ+qRdeamDhwKnHUQenzm3Lm5Zk2F51vRot1+l7EXo9cRx75C/fMdaP1D
	 lOjXTdtBwqA4QQSTZe9MTjFnZGngm1pJQhKc4wK8T4henPRUdDkSr9JsFbgao+Mq0HFyC
	 4vp9B+zckoQme8/DNlgVnJjSk9pmljx1qsbkSd9YFp+Hwd6mAWicZuPQwu83WNpjb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LhvVUdiE;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6A8606A682
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 12:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6A8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LhvVUdiE
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a3924fe07so22718766b.0
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 04:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798460191; x=1799064991; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lrzQJ82xG88Yguy2tbkH4TYr6HLZrkV7gyZszYTPmcY=;
        b=LhvVUdiEv4GUwCp5xL5ytdCZaTzmwFnWZxYSt+OiyNcF9h5RXsXwpDeOc+DK97LiGH
         TxBFS5j5SMzM8JmzYkpW8iBSXYiHBYEasKz7fuVIG3akHW4WvG7Sf06dRXOZcxv2VYF0
         /UG+tAO4ZiuuX1h7b882p9K1K9uu8UmH2vZsWWgqUYKTSUQPHO1GC1Zr4CBxDMtftyps
         XctnTCD3E4twgrahOC81WI1oPWS/QYeRsR7UXJo22SmcVyAzkQxcfASAgVaC4l0fXC/1
         Lm9yQUzKJSIGaevI8F8dS5eGPu/K8qpxliS5VzSiI1fcutV0qLs4AkoSKLCUZpgxLK7S
         nySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460191; x=1799064991;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lrzQJ82xG88Yguy2tbkH4TYr6HLZrkV7gyZszYTPmcY=;
        b=icNB3/IaDy+s7c81+1gQ9/xFMfSOzp/KPo93MHXjw8Gf1kpJkGizMHYZhEeX0S03yy
         ibdaIXyLnt+y3Whfq1zt/B9wkNqLXYxecdYE7PQ/GyEtS9Lb7BoZYLQrwAdc0V3/2ApU
         T8nOJeoTqC7tAupUrOB+3EGiWRGAvfLtE9XZ2g8fdDnwQEbNxjWaPkV4LXnH9UIRqd8H
         mNDVlCKobcW5GcvLXG/EYB4mekXN2rwQOwBm3OHLewLjnhmheFI2mZBHa28Q306HFalx
         RuUBRFSPyvt5RAhGYg/ZBPzmZtQoZVhpM3eHPDuhNz5Gr0X8PamSBcsTKMMvQje0MjgL
         m5+w==
X-Forwarded-Encrypted: i=1; AL+hErHw9Kdi6qtpd1r4M9jmbVzE+6WjsL/qqEgS9Dy9S4qCGNnT19di/0lLJFb78ZWIXmmvyZKaMDYQPr/FCg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXTU26W+qhHZ8PspEyNVmtmWGi3u5brGsxpLwuYHFdX2XrKVX5
	wpcELDCI3B8rOEL5b74sMISlR1ZTDQt0vMGGniG9YP5zblqrBO/dv9iKp9xx0oWQObk=
X-Gm-Gg: AZFdTZfOccI2vlqfWGR2vcnP7Qb3EX9QvrLXgNOH6+o8t5hpQLf1g21FtOgD+B2HqGq
	9LIcLqyaQ1TgwIDnw82UKTauiYGi88nAmXtGUE2ExqHrHKsIMcrcS5Ii0ftG6K7Nj02Y721xd8a
	3l+0SctyYOnng4+hbotmxl4n7Tk6TiZRJwG+Au+TDT911LLp5POICNoqyuUkHMOlZjIXYcdyUmW
	RJ/LGvqEA3ufm1bmm5ht1qZDcr/S8M09clYKEf0U78HCoPAu/DB1TqZ3lys8P2nCBHcXOf1cg8E
	3Doxntb/QOkzmBfSiUtLRRIZOp++T5AMRLXkvLotTETVdg1ey0Vfscmfzo2tcLmu9EJBhq1oc3S
	H6ZE98lPC7ab4A7vGJAdpLuGR3GkkONo4cVkQD0eTvdKw/JlXlK/kSuSaecKG0Tt0qBGeSIwo/5
	qRQ4aaVf/tM9SHtaN9WPqmPMjCCGnqd+CrOoELjD05j6yXRGa+FsXmIwSTv2Jhs3D5pFgN9MOaM
	wiqbLrME1Unlmtv8Vwqd2R3KXKn9Pv85dn2cM7gW2kjplfE0pcJtDUVLbv34cLWE6hhkaZj4kjd
	xqB01krSR0E/AlNi5q8N5QbNiwWeVdho1htz3sWkpv/3fbiUmvcTKgWGUDM46GOHSDJ2Y18Gy7J
	qPw==
X-Received: by 2002:a17:906:e201:b0:c5a:905:128b with SMTP id a640c23a62f3a-c5a09051d91mr863325766b.2.1798460191507;
        Mon, 28 Dec 2026 04:16:31 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm20095111b3a.49.2026.12.28.04.16.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:16:30 -0800 (PST)
Message-ID: <d7343e7c-63aa-46d3-8619-e6eeace7a864@suse.com>
Date: Mon, 28 Dec 2026 20:16:26 +0800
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
Subject: Re: [PATCH] ocfs2: skip reclaim for discontiguous suballocator groups
To: Michael Latman <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev,
 Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Su Yue <glass.su@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
References: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 14:33, Michael Latman wrote:
> _ocfs2_reclaim_suballoc_to_main() clears a single range of bits in
> the global bitmap starting at the group descriptor.  It computes the
> length from c_total, which counts blocks in all extents of the group.
> 
> For a discontiguous group, this can mark clusters in use between
> extents as free and leave clusters in later extents allocated.  If the
> range crosses a global bitmap group boundary, the bounds check fails
> after the group has been detached and OCFS2 can go read-only.
> 
> Skip discontiguous groups in ocfs2_do_suballoc_reclaim() before
> removing the group from the chain.  The suballocator can reuse the
> free blocks in place.
> 
> OpenAI Codex helped analyze the logs, develop and test the fix, and
> write this changelog.
> 
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
> suballocator free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>
> ---
> Tested in disposable VMs running Ubuntu GCP 7.0.0-1021.  fsck.ocfs2
> reported 1024 CLUSTER_ALLOC_BIT discrepancies in each of three stock
> runs and none in any of three patched runs.
> 
> In a separate boundary test, the stock module reported a reclaim
> length of 32538 against a bitmap group length of 32256.  The file
> system went read-only and fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT
> discrepancies.  With the patched module, the same workload left the
> file system writable with no discrepancies.
> 
> Mainline was build-tested only.
> 
>   fs/ocfs2/suballoc.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b50e..79cfa987f 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -2955,6 +2955,10 @@ static void ocfs2_do_suballoc_reclaim(struct
> ocfs2_super *osb,
>   	if (status < 0)
>   		goto out_alloc_unlock;
> 
> +	/* Reclaim frees a single physical range starting at the descriptor. */
> +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> +		goto out_group;
> +
>   	main_bm_inode = ocfs2_get_system_file_inode(osb,
>   						    GLOBAL_BITMAP_SYSTEM_INODE,
>   						    OCFS2_INVALID_SLOT);

Anther issue:
Sashiko reported 'Failed To Apply.' Please check what is blocking the patching job.
- https://sashiko.dev/#/patchset/CAM6z%2B4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w%40mail.gmail.com

Thanks,
Heming
