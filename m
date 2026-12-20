Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724993;
	b=uafqFz3QX7cK7tmTf8q9heb1vEbiDvGsZZJoVKWQKn+t/90twQBQuwht5jUu9GfX3KRo
	 Q5uTefEaA+ZNEPGjZH3Q5dtTbA72yCEGQ238C0GdR0SF7n7PS4j1B2JIBedXmuQFDgDTj
	 +qZSyGl4sngs1RfS8IFXu0fIX8G5KiDIcOqC1VY8PV6uzqXANH4VckCxEbhRk4nPo2jYh
	 ijX/20vd7qUDBCvvqYCHeEfq6wSlqdVNzbcmQKz9tezGKyV803W0f4VLSQvViVD9lb7Jc
	 n+o9c5HlKelD6OIP3DZmHT5iOqQRfhKdxVVjlYu4tiXtPSD3VwpF0G5Agao2n7SPPSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5zYxHwoaf6qvlpJbSI/Y4klRbydebwU4iTqQJv052U8=;
	b=PkkCHDphECkL6K+NcAnfztPpuans9OV5OfyvuUFE0gGjWEYC6IjWHSmfWvZ6887HfhmT
	 xuBmr5F803JdeCq/5kLZgqHvnNWWcSpMMoyTuxfRcNBBkluYQuHAlQ8ojExyrmZzupVsG
	 z+O9pxFg/LnKdK+zZNQYtwH22kHeCbGyz5xT6scIbk1YswL1siKfNP7IS8FSMCCSBue+Z
	 nifmV3ro4l6j74cmIAcimBPWGpTXEWcZjseC28id0YtxPyTY3UBGSA9g9EX9V8dDLd2VS
	 T21NuOMdowZRhOY97nNEZkaCY1KpAi3Rg9mhAx8I3eVa6sKfAQSE+FpGVDcMutpqYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ry5yu47I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26896606A32F
	for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 00:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ry5yu47I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905EB1F000D9;
	Sun, 20 Dec 2026 00:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724992;
	bh=5zYxHwoaf6qvlpJbSI/Y4klRbydebwU4iTqQJv052U8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ry5yu47I1W1Zy4GH/NLOfebly0O1Hi4KrBFZ/44zyviyBelMBUg0y8jxp6Bw0LgEl
	 +ZiOhjInSZ10Sr3fdVFuunh9F05BARY4TOVGXanbwbiSHoPlJVKQ0p8sK68KWSivyZ
	 IY8v7Nn2WWN43o4UlJ/eAUG47lW76AZhYcKCkzYMaXaq7mU/75py46s1pRXn1Hv2/q
	 XtqG9TQjfv47eG1k7s0ZMKUH5Dern0w1LMh8/yAofJVT5IxfWTKk7yOySuSYZ3qt9d
	 3RGYzS2oA2EqTfM50088UhP5U4WMHVeSPeEsAXKrDAoOOGIeyb53mhUMt34pxjRlPF
	 ES1xHyXkkuaCw==
Message-ID: <sashiko-outbox-279943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ocfs2: don't unlock the RW lock twice when
 remapping within one file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261219235051.3716192-1-sashal@kernel.org>
References: <20261219235051.3716192-1-sashal@kernel.org>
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
Date: Sun, 20 Dec 2026 00:03:09 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219235051.3716=
192-1-sashal@kernel.org
