Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444407;
	b=hvUyo5bU4apSI/9tk8kNuEM4mKn8z5P2mKaETGQyz8TVQAFxCITqZKw4e8Kn3Xd4gFcZ
	 F97EnIVuaArxyQNvBbbxHDFHo61HTQGWIYOpch1NFi3nPzXB2Vz7m6nj7nU08hgyEAQY9
	 QHF+bupTHavpPsFDeLBnnAnDMV59Ac7h07QWY7DMi8txKP9imhnsyRIA9otpCMsbk1ErC
	 AHcyBILAeWMo6iZLgHJRquOUNbZk4PckllvMdfQviVZDijNi+Sk6ZpLY4/7rBAp3Y63gV
	 K4XhjBwuTfRIfh2pYqlP4ddIXI0VrqWhJBsozrZW4HGYXg8Bi+yRPeGyRzw9WUOVUQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+S8U3dE+6/WrkouPGHsxV4J1ISFUrm+mhRwQl0yjOUw=;
	b=yRqRajJ2BUIaYNpEJmsRwV6JKrSOSE2WSktmQAKAwDgkTsUZDGC3np7PFFT5NTXuELqU
	 D1gSWIS8Vkk+Sy3dZLP1e94ugagYzBm7lYvqxBI1futUZCYVRUTXNQuNc5hKpVYv/7/Ay
	 6/dgGOCiHO7CVH5LpWILjUnMGz8tOz8Iwxwe4miKKGmrl1iHhKRB62kVVZu8SHGljLTVj
	 hlQCAfYMzIXQN0faUlL04hR8qHBDBlVagovu2JFL/1jizP0PPePdUMJTDIOucdluDT8KU
	 UBNuclL+XJnTCnGDy3qbQ6FRyYCXKd9XamxVNizaTAixKeBV8hcNUVik/st6Lv5DWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ulzp0VhB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5793606A682
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5793606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ulzp0VhB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso3839495e9.2
        for <ocfs2-devel@lists.linux.dev>; Sun, 27 Dec 2026 23:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798444405; x=1799049205; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S8U3dE+6/WrkouPGHsxV4J1ISFUrm+mhRwQl0yjOUw=;
        b=Ulzp0VhB/JWeeCfvVStLBXGM2kDhY+Glnl+L9CWqDZYnx9pdplNhhGY7UzQBqcEgba
         EXw5gcwrgqBi8E010DvZAFZOKmCAtmKo2i+xVIG6rgVmryj8RHKPo0vYIXcf3HV9itm5
         ogpks8dzsTh/f68zuovLX2kxDY+qbl2ARTIBFfsFKmMaqLGIMs5Tk8S2wW64VKKh3MlW
         ZFG5EDLC64NENts/8BB8qoRoy4jsXjm4+AM+/Z2Nm6Dzn6hzqJLpGn+x/cgOAidQXqs3
         L2WML79e2GextwuH+UkhppQrjVVAhjGzhRMOUjfaCY6o30p7J93q/JH9nIfdVV9XrPMZ
         OyCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444405; x=1799049205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S8U3dE+6/WrkouPGHsxV4J1ISFUrm+mhRwQl0yjOUw=;
        b=MuYFzPWD+FO9IucnN3u/jO+BFDpHZmjNNdXo4i3lTqraVzLuLjzc02Z8PJ6+eNpYcL
         MnD2eNPCwMcKS6kBy5f/nqR45Ma5Ax+XMV81PpaIsVOezvH7PyX9ISEdlhUKHWsGkn1B
         DyxQCsiiu60YjKL+kxYLQi2a03G85J5HgyCI3WLHodTOFLfo/ZbbW9Tkf6eHO5dRZSRq
         FKgEXNhE+rtDxLdG2Lkpx8oU857s4KLITUwzFkVkhhH9Fw72gx9DZII/oCZ+JonCFL5p
         v6NDWIFwOAA4NsWfo1kH4tQrKgW2gcXPI/j39SCt8wNzEzT+0yzDHM1/iQlhtNQzd3sx
         9X+w==
X-Forwarded-Encrypted: i=1; AL+hErEySjSgasx52lYNM4uqgRf1Jl0PMOE8Ue6xk6J7DgjUxFXZ5Sw2e9WUEqSrGJVTDdcdbeTqcHj0TRJBVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+a9Gg9cl3NcS+kizDKOyT3VD2G3uN6QHpn/6tmRPKX9HM8OZQ
	ccekygcBp2V7a0JoNTllLIg3tTBD/+CHnRR0AKKLuSy24I1x6rFa+csjOUhUwQAIfU7UPMLwBDY
	pgIKwOy4=
X-Gm-Gg: AZFdTZdM8uPWr7Q+AGapnOlHXcvSDoH/zjT+FTeWvC5Oxf92axju6aLcD2tH0plSfGD
	bMth0/nMj+nUO+xdzSdfTGoePNlnNYFMm3ndRk/AW4k1u7v3oo7Ki2mnOL5B/1qZ2Xe2MioP6VL
	+R7kFyoicUNpWK29jnrnAwxGzhYtyIG7Q0iNKqALOJ1AyNkbt5BNJlCb6ynCgxDcfqwzpWfK+QA
	d0FEdDWKnRph4ebYglhcF2Xj9awu9Jfg6kQBZVcm9MOf4nMCnhr0B0iyLL7y75A4lwzAMatHk44
	AUqmibB1Zv8z/8TPybvmxux7Z1U0RUUSA7Vn+9tztEPEA5zl8hkPNSzpEiFk5973yVyVj51B2fZ
	Q/628BvKJQ8Wa2Kc83volwmuSvlvEnEw9vwbjdd0zALvLAAAS5D7HbFVycRxCQngHyUrHdh2qYv
	DpQQHGKYg+ikW03TsfgU1msbTj8mfonGOOFuaqBtgXom8sO3X0vF0MI7gOHh+CRgnykxROdtxnJ
	I/rhlvU02CMrsdRdMM6d4zwXRozpd9lnVtm8sYIX85iRpG6smGM9S1+9DwnftmDUCgypZNtfJBd
	2JmtrsG+eUYIGa/pA7sTW7p6il6nultWRMnHLRaNJLUkA+ESpz0PWc8EC+rwEj8BR4eY0FCBgmC
	eVw==
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr294442745e9.1.1798444405045;
        Sun, 27 Dec 2026 23:53:25 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm58679975ad.9.2026.12.27.23.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 23:53:24 -0800 (PST)
Message-ID: <e23e09fe-d2b3-41d3-b9e0-cd1897c840f1@suse.com>
Date: Mon, 28 Dec 2026 15:53:18 +0800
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

Thanks for the fix. In my view, a better place to skip the reclaim job is in
_ocfs2_free_suballoc_bits().
e.g.:
         if (ocfs2_is_cluster_bitmap(alloc_inode) ||
+           ocfs2_gd_is_discontig(group) ||
             (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
             (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
                 goto bail;
         }

- Heming
