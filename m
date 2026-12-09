Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821371;
	b=VOZyPLUzPqZsoj+UgmX1YCcFkYDpLAcky3WvwavvAhOSnDlpG4P0hdZUyMDqyZKv3puw
	 uDlIqU00f8B9ChX8Nidxm4fN9iOPLslSfr2FJoSwmgj6o4M3m7MQ00JdI6a1oGvWgeC7G
	 P7PFuKrv9KDp2Ky0gdl2Kn4XSDBhaEVmFg5RTC8SSBffvlow//o+X2LHpxGApGi3LEjgd
	 Yd3J5OcOSRw1UqQdcpqfVuGLeevjfavQbO2PVoJ85L8iz+Zr5MRR772VpwxbJ2RjoLdj9
	 kcR1HS/5d1UDKEl7bEmLjCX6jO3wk6wggsQDGzonwqnkDUJtmFnxXyi/gDUDLy8fgYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821371;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XIX31whDzTG9H8DlziX8bo4FjqVlv2ISJ0m2bjBzdZs=;
	b=dnoh5b/GrN3d9nPgjLWUwXrWQA6Oqm696oNXvvvtEv81hnuRwz7piQrdCGxp1Eut8wpv
	 IMxqrQDuWJdsEg7mWTzMCreay84LSSMpEBvXxXXoq/lA89DhGUkiz17o7ZdNLjBGYoUwv
	 +RJPgv94WWj1hmwzkLQ6FhZO3xT/vt+3gk5q0ULkrtS/GEAsPZJz18lRTd1dz3XKcOcuh
	 0yQ8wLg6xi02mKi6xUqKmuCkyzOQiOxhnpO3kE5eGbvEPnkQfNmEBc/6sqBcwFeuCJyVG
	 DoqmshNasdHfPDTZFG93OfW4O7NiQgWHFovudpb3CkXVK/51r+hG9wn9HE/V+NYeVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=whYIlLoP;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB407606A31D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 13:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB407606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=whYIlLoP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796821366; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=XIX31whDzTG9H8DlziX8bo4FjqVlv2ISJ0m2bjBzdZs=;
	b=whYIlLoPcSbzsI56VPQOHHOnGvR9ELJ79xdutOD86Dn2qpVH9NUcjiNdJqy2NzCf6hclCHPdyqt3VBQGl2u5SBUCSaEKUg4Bd+aeoG9qwIBAo9N3KBY5YLwWvvpQBoBx4X1uJjB6Nu024WxgcrV7cCvfze0hZiumfrzBmFZXdZs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGtmjyl_1796821364;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtmjyl_1796821364 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 21:02:45 +0800
Message-ID: <d60e848a-38bc-4cdc-aa0c-672f46778c15@linux.alibaba.com>
Date: Wed, 9 Dec 2026 21:02:44 +0800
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
Subject: Re: [PATCH] ocfs2: write out the folios zeroed for a direct write
To: Heming Zhao <heming.zhao@suse.com>,
 Nico Schmidt <nico.schmidt@pegaprox.com>
Cc: mark@fasheh.com, jlbec@evilplan.org, ocfs2-devel@lists.linux.dev
References: <20261208130948.644482-1-nico.schmidt@pegaprox.com>
 <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com>
 <20261208151818.1285108-r-nico.schmidt@pegaprox.com>
 <4debdc9b-b3ca-45ec-a0b8-cc43fe29d199@suse.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <4debdc9b-b3ca-45ec-a0b8-cc43fe29d199@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/9/26 3:51 PM, Heming Zhao wrote:
> On 12/8/26 23:18, Nico Schmidt wrote:
>> On 12/8/26 21:48, Heming Zhao wrote:
>>> The direct IO was migrated from buffer_head to iomap in patch set [1], and
>>> the issue mentioned here was also fixed in patch 9/10 [2].
>>>
>>> [1]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-1-joseph.qi@linux.alibaba.com/
>>> [2]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-10-joseph.qi@linux.alibaba.com/
>>
>> Hi Heming,
>>
>> thanks, yes. The commit message links 9/10 as well; this patch takes
>> the same approach on the buffer_head path.
> 
> Oh, just notice the link.
> 
>>
>> It is meant for the kernels that still have that path: mainline until
>> the iomap series is merged, and the stable trees, which will not get
>> the conversion. The bug is in released kernels since v4.6, and we hit
>> it as corrupted VM disk images on 7.0.y distribution kernels.
>>
>> If you and Joseph prefer to fix mainline only through the iomap series,
>> I can send this to stable@vger.kernel.org once 9/10 is in mainline,
>> with its upstream commit noted and the difference explained, as
>> Documentation/process/stable-kernel-rules.rst asks for. Which way do
>> you prefer?
>>
>> Thanks,
>> Nico
> 
> I'd like to backport 9/10 to stable, as that keeps the delta between
> mainline and stable minimal.
> 
> @Joseph
> What's your opinion?

I'm afraid neither of them can be backported to old kernel. And I don't
add Cc stable tag in each of them.

So if you want this fixed on LTS, it needs a separate patch written
against the old buffer_head DIO + ocfs2_unwritten_check path.

Thanks,
Joseph


