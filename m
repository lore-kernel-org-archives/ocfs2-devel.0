Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462896;
	b=t6iZ6YZCGLQoLlol5N8m9TwBfgZxafklUrcFirydZ011UcQauE7txEiw0/hCPSeXm8E+
	 UFtmcDXhP72AZ/DxbRAMxC63HAv3URwaoWMu8Yg5p5FGxQp1HT62G3U1k/ijtv98wGjUw
	 iJxVdNiJ2kCDSUrNvxduaAfr2TirX+sSqAv8dTwDX2G0p9njEhMWJD149840xFB22eIOR
	 RZU5lNHmxjafeoVTWa7sTxlO5nmDn4a+72uROoyTaW2F81M+6luSndRNs/amTiwGAOSnR
	 04/vf4QP3l4vDRTqm1kqEZ8GNpULdYhXgGZtJ1VK9Q7P7RZJhYlBBc7D/vbor0oV5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6ywV36rnXzSVSJxexqEHHUNP6Z24e3w3rp8gL9XzS08=;
	b=VUKkEMEa+H56p7+2WHeLjOSF9NjP5qRaiRMo+9cbC0ljI/AJUV2WIugeBWecirhfBpts
	 uqKm1fCmF18U6BZHZ56eIUjKY3uKtXwMDKuHtTnuxOLoJ4G6XVXW8mEAWNtx/rCgfRf1T
	 en9vmDYg2XQWc0Ij6h5UKKgXZFqUvpFqSTOXM2ynNOeTzeVlJzl5v/JhrPNWWY7lKP50L
	 fUY6T1cHTWWzAdp6UEqArr6g1WQCimaXnGuimp4rCJYLYeuA4R3tBJcdxazDlhEsWbwXb
	 onusCzrlrFuvU1j9IKOwC65cnqOseRCr4Fd7tTGKXAG6xVpt6FtgRHyy2MwrjNxB9lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vfo+2S/9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E9A606A682
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 13:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vfo+2S/9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26DD51F000DD;
	Mon, 28 Dec 2026 13:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462896;
	bh=6ywV36rnXzSVSJxexqEHHUNP6Z24e3w3rp8gL9XzS08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vfo+2S/9V1fqxUPAPyMMVjXx58Yi+MAK/l7rWaWKtSJ4eBFLhDO00xCV7r1szQZDE
	 b/ZbfpcYboJIhpGymqRZaVSyGoi5r6ZOZ7I1cQPBxhersgZc1hx7YSVHlu4OXyk2m3
	 aF5l3gRhp0DxgVB5YKVPBG0E93xwsK9YAwKHnSiXauDpAu13S2oAf1bNhgcfwBI3G7
	 u1JPrCbMD/hymUPEdTSw4MF19lBkpfnXTjjGud9X6wPSIBy3LfnMLvYaouVZ0cD3rH
	 SmHqDZ1OX31ZH1jPKp6GzMspLv0pQJpY1tXJRzcqeXayVpSwcfrgqCJoWj6C1FYk2w
	 W+iTcis6ospOg==
Message-ID: <sashiko-outbox-290409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ocfs2: skip reclaim for discontiguous suballocator
 groups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Latman" <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev
Cc: "Mark Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph
 Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
References: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 13:01:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ocfs2: Fixes trailer is wrapped across two lines in commit
  message
--

commit 1e6cb077ee2b1f0dca4d69df687cc5660799e536
Author: Michael Latman <mlatman@gmail.com>

> ocfs2: skip reclaim for discontiguous suballocator groups
>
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

[Severity: Low]
The Fixes: tag is wrapped across two lines, which breaks automated trailer
parsing by checkpatch and stable-tracking scripts.  It should be kept on a
single unbroken line:

  Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocat=
or free bg")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAM6z+4LoV=3DyDCzet=
R394DWNJsf+gBdhiJEN0ChgbC1er1=3D1XVw@mail.gmail.com?part=3D1
