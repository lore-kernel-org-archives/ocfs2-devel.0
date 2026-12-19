Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640519;
	b=eyinXNc8xLq0kqd8FeZYuLhcqzMtJguLnqJzivfhrvRMqi1DdA+rkDCmiTbJ249ge/i7
	 Ox8A5Tb3nCRNLpccJxSHHeiwQnQ9LIS8HBF6SuZfLF+b0tX9U9296ROLdISUK2duxm/Am
	 MelgssjfTURKGXxKrXAplW55AAmKgEcBnEqfkSWQO2qZO/5r1jUVvl8dl/oITQhwdf8mo
	 MXAYLRLdeaeelQD51/lUpfERLaRDLCcUhnsI/rs06Tpt9DmW5CzhTuP9BSw39rPVZj/FH
	 A9WrlOuT7zkjs+e41f8TE2VmSE5GZQd2xKjk7f/CbtWGQBGhbZpvlAf6n+ZKtBreAeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640519;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7tIgdAVcZokvkTnHG6/+QPY8+oWmX7el9DzRyJGT85A=;
	b=VprewrwcM8lOuOEHUA2gIiWenSo1yTeIz1oyha9DYRoaOjpSvto+4PJTak9XfG6MaZ+v
	 Qg0hjBZZj0n9noaTxiM54jFR3cPOujNryEZdI+u+kd3fKgtw0eZlirqGaDrRvUhPtgPcb
	 WQWRVV61cpfDIZV79Li8yEmzWo1aUHX9QxAZw0mp4zo5SqQesNbKp1OD2P3jIbl1VGuMA
	 dZgVxSvY2L/xw8uOcmwPvTf5OEuHbb/PVrZwD0XxC3SNagL57xVyWp5RtZDhcJsJVf26q
	 3G6ZIVKXVOXCXwZGjEC1tpp0pwav0Yw/H4VqJoyTgEhcJ5Pf1YLGv8NeO24onlYh+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PiohcDvL;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AEE606A32E
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 00:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36AEE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PiohcDvL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797640515; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=7tIgdAVcZokvkTnHG6/+QPY8+oWmX7el9DzRyJGT85A=;
	b=PiohcDvLIoiUUxD5LXwZzYjDAazL1zU8UwNsaOWYBMlt78+d4nYbwcqAS8VAsuzrdq8RalhfBqvIR09PuqLpTyPvXa0AvaHRxQlpEfnbbFxAZe8C/t21MbCA6ct0E07KX119la8RMkLuTRciFl1mA6uTXPUgvWa37fp++wBxIyc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R521e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHfV4MT_1797640514;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHfV4MT_1797640514 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 08:35:14 +0800
Message-ID: <474c083c-7c92-4f39-a941-5d487129b4c8@linux.alibaba.com>
Date: Sat, 19 Dec 2026 08:35:13 +0800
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
Subject: Re: [PATCH v8 00/12] Sashiko inspired OCFS2 fixes
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Andrew,

Could you please pick this series?
For patch 04/06/11, I've reviewed just now. And for others I've already
given my Reviewed-by against v6.

Thanks,
Joseph

On 12/18/26 4:32 PM, Siddh Raman Pant wrote:
> Initially had posted the last commit (== v1), but Sashiko review loop
> led to a rabbit hole with AI fun.
> 
> v7 -> v8 : Address Sashiko review for patch 04.
> v6 -> v7 : Addressed comments by Joseph on patches 04/06/11 and added Rbs.
>  
> Thanks,
> Siddh
> 
> Siddh Raman Pant (12):
>   ocfs2: reject local xattrs with both an empty name and an empty value
>   ocfs2: reject xattr names that overlap the header or entries
>   ocfs2: reject xattr bucket entries that overlap the header
>   ocfs2: check the layout of cached xattr blocks
>   ocfs2: check the space used by xattr values and value roots
>   ocfs2: validate the extent list in external xattr value roots
>   ocfs2: reject invalid short external xattr values
>   ocfs2: reject misaligned xattr name offsets
>   ocfs2: reject overlapping entries in xattr blocks
>   ocfs2: copy all xattr names and values when converting a block
>   ocfs2: exclude holes from the xattr bucket's name/value length
>   ocfs2: use the bucket accessor when restoring xattr search
> 
>  fs/ocfs2/xattr.c | 258 ++++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 199 insertions(+), 59 deletions(-)
> 

