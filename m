Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468654;
	b=XqkI5OyotAd496CozwNlTjObvW2oWqV1cD/oNQpkznBp3YNMsjiYD6aDbQvUe2Mpqrzo
	 3s+zT4DHYdY/fEpKW4iv4mTEncutp6eEV7cAHy0v1S8lmWdpacAXwtfnz6Zka7AcVrlWt
	 ioSEdvK71uEt4PjcJLqaEDqKAuo8d5XVfTZudyCPiHwyZszXVVTQK2BIWYYwDXQ0VV30T
	 drE/+m3kqCnV02R+pXQoOAZlcht5IVWIpVRpASVB9ZeAhAhASgql3lKUO9xW2ur9RyUkb
	 Wpesf7zyHQBtUVfMGePkvzuxM8l8UlLcwBJIZ28YdqR/wDvaO7TxHTPhLe4zJX+JC+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VVdE6M3udTq58voDM+igkAK7OHZnDX0LX+0Ik1PVa5Q=;
	b=BvclJVMBlT/y/tMO7ZjidScFSY6/W2E7ODgouU2Rp+ndWDQQDqqsylfOvCf6ngtKdyIY
	 vHocHND/N7MGZaBmMx7jecu6N2q1oQJNz+UpkzjPRAQ0nBnQbhaVypVMh+MKmng1v3zmQ
	 36MEqKw4dV9+crgpgl/DJxtW18zZb2kp9S5FVb6uCzdMCrKtOg/Hl8NIq/mXdwaIc2yL2
	 FkPUOrsLHL/9fOTSdudMGGpB5kYM209WiOi0CKRcvPnjwniwmWletd1zPr70+v1mw0fYk
	 PrePFnA/eZQ0oLByAsLG7xLQAItFIFzNFsCQthVb+7nDu3Jw4gQntEvM2GDWuHGLp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv5d69JB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F85B606A31F
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 14:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv5d69JB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571F11F000D9;
	Mon, 28 Dec 2026 14:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468653;
	bh=VVdE6M3udTq58voDM+igkAK7OHZnDX0LX+0Ik1PVa5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fv5d69JBK1kTryg1GH7l3LL5WBSxf+upIBHWJ9RERnyu7pAnNMk/5r2th3d7q4Q+F
	 y6h9EzWMjUzItDPLaTfrYDCCfzbmXWZ13IOQP1n2tTjcZ8UQKe03waA4xWxE3ouyAw
	 6aEysCJPR2/3uvirkgyjvV6FiIxU+jpaTRvcWx2xdwzYJoySXon9+QQa+1mhP0AiWL
	 ncfCLs8fbzIwusbD9ZCJvQ0RAtJ6jS0fu/Y4mFVCpleK3rTejt3GOH3MV+T80J81wE
	 LxdXQcoSdthq/tRYPJnvlZt/v3fr6jlOWE8B4EQly6loDvIBCmXy2qTvCVamwwhTry
	 3CaUhtsOqkOIA==
Message-ID: <sashiko-outbox-290543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ocfs2: skip reclaim for discontiguous suballocator
 groups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Latman" <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev
Cc: "Mark Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph
 Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261228142626.193626-1-mlatman@gmail.com>
References: <20261228142626.193626-1-mlatman@gmail.com>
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
Date: Mon, 28 Dec 2026 14:37:32 +0000

> _ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
> to the global bitmap starting at the group descriptor.  For a
> discontiguous group, c_total includes blocks from all its extents.
> Reclaim can therefore free live clusters between extents and leave
> later extents allocated.  If the range crosses a bitmap group
> boundary, the bounds check fails after the group has been detached
> and OCFS2 can go read-only.
>=20
> Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
> suballocator can reuse them without queuing reclaim work.
>=20
> Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
> work item identifies the group by block number, which may have been
> reused for a discontiguous group in the same allocator.
>=20
> OpenAI Codex assisted with log analysis, code, testing and the
> changelog.
>=20
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocat=
or free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228142626.1936=
26-1-mlatman@gmail.com?part=3D1
