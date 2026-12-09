Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814869;
	b=ArqWI2um6QoDGNikDsdQaxU8wZW5MSqFGxb6j4zqZ/W8iZDm+r6ySFlckhdk6dpRs+7x
	 9W/ifNUXk6HzA2uPwnEUhZCgGoe5FLpR3Q2CLjZId5/gomID5/7QOxpM61CO9sZxDoQhg
	 jDM/IfoheO4k8hVbEmnu1e3f0SzO58bdtkY3Fjor0ZzGKTXReEEL4/fri6vDEHcF6B1fv
	 BgD0RjZ/cNIJY040r07P4JCi6RF8Ao/lSf659DC5L57Yu4nNH8fCIvbX423Naexi2sAlm
	 ympPZhDbehpnlvNY9sasgvhziO37VDRO8sWlsvv4v2q01Udpf7hiDn+4RGFkDviRenA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814869;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qmQw0S8UvCnAhO/PhM2RWfmg+Uql5VUEVZq8fsUvECc=;
	b=JF1Bd1hp1xfK8sfSX9KEiXpkk73fuJam5Og/9WLmZjkpYxek3k4g8xBFvK7o9kK8OKsa
	 1UUbY6eASVaYSsCeesxKWebGAuJCZAWyBPJlYIlb4RBBwfcvPHrnfvqYAxV7sJqMsP5nY
	 Cvp/Y9QmzQVe8NFe+dFspKCyzPuIkiptvrThwvApD72zRAVuyz/HI47Ea/4wXjt3vslaK
	 NxmFIa/NBYzssd22doOjbR0RtZxIqW0rp1OdtC+r0j/T9SoNEvhWtilWcyN3hDBkbHvBY
	 o1FdpsynDcBWF7AT4Sv8j0ryOup11wthDfaFL5vsmWMw8xGQsA01XvPabA87gXjSCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cuxXBXTG;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0D8606A334
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 11:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0D8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cuxXBXTG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796814866; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=qmQw0S8UvCnAhO/PhM2RWfmg+Uql5VUEVZq8fsUvECc=;
	b=cuxXBXTGHMnX1e6G6AYPJ+i7zlLmK6ZNsDRUKOEqncRqbICvZXrbCyFB/L2anahhE5AYhS5og4KZccO4dzLYv3bXP9DOeQ8WwkSmCPMQ6YCt9jfG95a5FZBuJuWWniBijXcrUkE+P62ruiPF0suSkP9TrJQ6p7DH7Miul8oln6I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R861e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtapJk_1796814863;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtapJk_1796814863 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:14:24 +0800
Message-ID: <e21da204-7698-41f0-bada-097034f72693@linux.alibaba.com>
Date: Wed, 9 Dec 2026 19:14:23 +0800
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
Subject: Re: [PATCH v6 02/12] ocfs2: reject xattr names that overlap the
 header or entries
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <0d95b1d8347518cd331816fa06991981bb7c3e0b.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <0d95b1d8347518cd331816fa06991981bb7c3e0b.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_validate_xattr_entries_flat() checks where a name ends, but
> allows it to start inside the header or the entry array. A lookup
> can then return entry metadata as the xattr value.
> 
> Require the name to start after the entry array and before the end
> of xattr storage.
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 5fc71934b069..2d32cba2a36f 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -1128,7 +1128,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  		if (ret)
>  			return ret;
>  
> -		if (name_offset > nv_limit ||
> +		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
> +		    name_offset >= nv_limit ||
>  		    xe->xe_name_len > nv_limit - name_offset)
>  			return ocfs2_error(sb,
>  					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",

