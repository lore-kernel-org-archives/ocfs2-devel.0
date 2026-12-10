Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864792;
	b=oOzOD3IAo8AvZO1WHurtQfTz+xU8cmHQ438hTseXSrarNSAic/vijN3iVKC+pyq8WqZA
	 RlK/0FWOQ34haNraB7BpAEvhqQhj7TvmGb19bx09JPQmU6xP7cRR7JFxUXIWf488EVgSn
	 DVqIOHdZjcOnzyNo2fEurky4+YVrkyAplhIPA6/Gg55UPTV1pNZKj2e2Wj2hGphg2kgGJ
	 TvbjwF2GeJmY9EWGrVvaMZGC5rHUgAuB5Vve73nfYehTX3y7wss3LQG+LurZ57n6X1AdL
	 oNuSCtQ+jwo7ZnjUaNcyJdMIrzQTNkhBnBy6dnR3WSPsYkV/MAq5+WUfQSFzuCawz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864792;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Dez0fgXNZhdMiUo3mjNA3STMhIMPVlislzB28JT3frQ=;
	b=XSCQgvXqu/7FHdSWQiuzYVv6Fcb+aZEhKLDISouAIPVtIWdPaZDVqSLZJ7wjyRMSwUMC
	 GT+NufK7v8GHoyASD7+XFyy+qFCV1ZgUXb6wFmtgAEMCQc8Ag9ZlCJpiblCYIkTA1+rAI
	 Tt+nFVm9tLIpGuHWSWL1zZv9JjMjecCy/g/As8+PqrVgbURspCyO9wpVwUrwM+fDxZaNQ
	 KkSYTUWpge0kaAIb/aIQ4nT1goyNoWXL18OOkSMOxTRilUiz4O+ByV9TkvCXIrCEkvnqU
	 1+SWa9+Lu6C03hFz9ci9ffjcXDGz9tKMrpq/r/ruEYWPG1Cp36xBPTq7GKCNbaYQW1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oK6Y1VjO;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372F7606A327
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 01:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oK6Y1VjO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796864788; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Dez0fgXNZhdMiUo3mjNA3STMhIMPVlislzB28JT3frQ=;
	b=oK6Y1VjON+kV0BxlTMtMoaQMYnDWMpTPFCCLnw7Rf/rnb4/eLlWdH+OhHOtjwjYviyC2LZyESgDLgu/+9D2iCWFS/4au8fTtgUAWlRolij6c60vqhm7e6qbym3G4q8AoaMJDBOBIfgHVTkgfnM3PV01/wLxdrqZ1IG0nMhLVv0c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGuvTQ7_1796864787;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGuvTQ7_1796864787 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:06:27 +0800
Message-ID: <cd5369b5-2432-426d-851b-a1b0a44a6ed6@linux.alibaba.com>
Date: Thu, 10 Dec 2026 09:06:26 +0800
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
To: Nico Schmidt <nico.schmidt@pegaprox.com>
Cc: heming.zhao@suse.com, mark@fasheh.com, jlbec@evilplan.org,
 ocfs2-devel@lists.linux.dev
References: <20261208130948.644482-1-nico.schmidt@pegaprox.com>
 <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com>
 <20261208151818.1285108-r-nico.schmidt@pegaprox.com>
 <4debdc9b-b3ca-45ec-a0b8-cc43fe29d199@suse.com>
 <d60e848a-38bc-4cdc-aa0c-672f46778c15@linux.alibaba.com>
 <20261209171037.3490760-r-nico.schmidt@pegaprox.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261209171037.3490760-r-nico.schmidt@pegaprox.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 1:10 AM, Nico Schmidt wrote:
> On 12/9/26 14:02, Joseph Qi wrote:
>> I'm afraid neither of them can be backported to old kernel. And I don't
>> add Cc stable tag in each of them.
>>
>> So if you want this fixed on LTS, it needs a separate patch written
>> against the old buffer_head DIO + ocfs2_unwritten_check path.
> 
> Hi Joseph,
> 
> thanks for making that clear. The patch in this thread is written
> against exactly that path, the buffer_head direct I/O with
> ocfs2_unwritten_check as it is in v7.4-rc5, so it may already be that
> separate fix. As it is, it fits the trees that keep the folios in
> w_folios (v6.14 and later); for older LTS trees I would prepare an
> adapted version for w_pages.
> 
> How would you like to take it: reviewed here on ocfs2-devel for the
> LTS trees, or sent to stable@vger.kernel.org once 9/10 is in mainline,
> with its upstream commit noted and the difference explained? Either
> is fine with me.
> 

I think the really impact is patch 10?
I'd rather send the distinct old-path fix to stable + ocfs2-devel, with
prefix specified target stable kernel version, and let's review separately
for LTS tree.

Thanks,
Joseph

