Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916800;
	b=OmZkZopItZDl3jxdW40oTsEX6HK/jEQ17YhbLno7qZTUTZfPg6FeCdQC5kx24RBf5J2C
	 4G8JDAwaLqmUtWztZo+W/3K5j6wL7a4kHnFgyerr/39dSPDJd9iWay2bJaZCqLJLxqZdF
	 F4/6O33H/Z71ZxaYbPmTkXatc5ocSoJnQmXMi6h+AOpn9hC9GHvXNoHFcu+gs1/G/BeHl
	 uVduYTmeEfypqKaA+LLigJ4RYFJuvwj1G1XvN0VQZ1Gf7YjARqU3Nw3Vyg4E4oEo7+1Ce
	 Am7tQmMWUyW/HVQi3j2/jdp9i4lxmUAULsEhAQeBeRZDhwQAfH5j1N5Ygh0492TQ5aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916800;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ow4zD/8y+O9q2m+kPSK1/e20v3l9w7GNTZvJ3vrIgIg=;
	b=xjLdw2x8zEGNgWuP0PAHWiKyL4XNl6rNhmqR0unv2R8ZZ+ti2TvxZHp0+Ula0+CYfEcK
	 SW4LFy2ksJa6Px7rWiKBtvOpL21uQeQUI+yu0FEntnKWpkh4IdgvG++Izg+ESdW/cpfF8
	 xLp1/qs2RAXB6PObx20YXEGwo+E5ruepUCNyqsIh0SpFzpU7JUUrJwmFmCSgPrHKHZ2px
	 OIDXVIEXNvrglPJVgewvQv3TYgec4QEWEnDc5WathTCL8cK4HfUcCtpGxDSHSjpitZrsQ
	 rq0zdAte1XHbKS0b5JX6lHuJTuRyBnd46RXHbc1eiTn9ccx/00ctwh+0Btib1Qs+BXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=vXiL9nDO;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08AB606A329
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 15:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=vXiL9nDO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796916786; x=1797175986;
	bh=Ow4zD/8y+O9q2m+kPSK1/e20v3l9w7GNTZvJ3vrIgIg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=vXiL9nDOG0bJ0O/fuvdZ6qh6sZEH79NzGB/gt7bbNxwRaDpJbn0Rm4OikwRWvvThx
	 KRB2LQkEiGihigcO8CfpzrBS5YSgXVL3VrA3gDf2af9aul091nwGroJsxBcBbkHsdo
	 4Fg007rfxhVOuhFsFilQkWBObm6cpjfQ5zYDcvOPHPjSb37W/542SGbTFPRjq3LLPQ
	 LWBWrMrbmc6OGcj+OSII4e8hFPVAwkwYbY20LrFQZMQF431647g7RPwezCGXLuyxJS
	 tID4++jE1ScJbctVU5xKLzL/8TGKA6seEcAiwc0Uzrdu/VAzPby2Au5cX4QkbnxK9f
	 upB6YL3RtL3Jw==
X-Pm-Submission-Id: 4jlcCh1whDz1DFF9
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	mark@fasheh.com,
	jlbec@evilplan.org,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH] ocfs2: write out the folios zeroed for a direct write
Date: Thu, 10 Dec 2026 16:32:34 +0100
Message-ID: <20261210153205.1977524-r-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cd5369b5-2432-426d-851b-a1b0a44a6ed6@linux.alibaba.com>
References: <20261208130948.644482-1-nico.schmidt@pegaprox.com> <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com> <20261208151818.1285108-r-nico.schmidt@pegaprox.com> <4debdc9b-b3ca-45ec-a0b8-cc43fe29d199@suse.com> <d60e848a-38bc-4cdc-aa0c-672f46778c15@linux.alibaba.com> <20261209171037.3490760-r-nico.schmidt@pegaprox.com> <cd5369b5-2432-426d-851b-a1b0a44a6ed6@linux.alibaba.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/10/26 02:06, Joseph Qi wrote:
> I think the really impact is patch 10?
> I'd rather send the distinct old-path fix to stable + ocfs2-devel, with
> prefix specified target stable kernel version, and let's review separately
> for LTS tree.

Hi Joseph,

that works for me, thanks.

To be sure which of the two this report depends on, I built ocfs2 from
next-20261202 with v18 patches 1-8, 1-9, 1-8 plus 10, and all ten, and
ran the same test program on each (extending O_DIRECT writes into 1M
clusters on a 4K local mode volume while a second thread calls fsync()
or fdatasync(), 3 x 256 clusters per mode, plus a growing file):

                  bad clusters of 768      growing file
                  (fsync)  (fdatasync)     lost  stale
  v18 1-8           300       271           113    20
  v18 1-8 + 10      218       296           125    25
  v18 1-9             0         0             0     0
  v18 1-10            0         0             0     0

So for this one it is 9/10; 10/10 does not change the result of this
test program.

I will send the old-path fix as separate patches to stable and
ocfs2-devel, one per tree ([PATCH 7.3.y], [PATCH 6.18.y] and so on),
following 9/10 on the buffer_head path. That version also takes up the
points of the Sashiko review of the patch in this thread: the folios get
the writeback tagging that 9/10 gives them, the error path leaves no
mapped buffer behind for dio_zero_block(), and the cited commit is
corrected.

Thanks,
Nico
