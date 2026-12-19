Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648730;
	b=vHTt5CFYlcgfS0SWNzLCU8647cYXkgDVjG5c/dzWOMBZW/k0YyEwRIke7t4Ebsu9f6DH
	 Cg9BOg6m5MgEbBe8PR8ULAowIW7uQfv3IvEiTsSeMxW0e1Psvl2S9FhpF5X3qT0J20NEI
	 rGMuUbEFdX3ZuMTgJ1ed9SrX7KEbBuQafB3kvahQT/1B+fOQQEerOro0DyHZvpRj9GyXQ
	 LNS1Ny2QhmSOjST9BXsjZRfuUHcRWkC0dz/E4P5DJij+pHS2a8dDO1aznxbTb2uSKIIET
	 6ENFq5cM4vOjAho1JJK38pLl+47RAz/MdHrr1FkFhJ1CRTq9Sx7kPjhpwcFJ38VPHAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o0TKYPrkLKYQa/aBK229AOf2iZW8m6ev6bb+GDQ/o2s=;
	b=Y17aOU/bFw7rUdYDCisLJSZTj904wAxJEKgahNdu71pBrblSi/WvIlHw79fdtPVBADMH
	 wgoOP0D9L/YiE2aEW8h7PF+nLWL33wvlF0pENyJFFUbQY0gmCvjUCAHtR2yoT6dGyHfTR
	 1LVUjJqs3xdEhc6oAwEZO1t1fHcNc70aKhE65nBIOIU4XdK69bLJqOwC8UcYuw0hzHt4z
	 wsaIBUeds5vQvsRIWwDYV4/AvFnyoffosJ2M80NTtJY5Pc4Xpaco6IzR6AbEbBQOPOXx3
	 bLJnpqhB1Tbafik5EcigcRzIvhDhCGaQDcu/sjC6E0OYNiSWIvVyIee5fU38ilFE4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHtnPPBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC23606A32D
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 02:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHtnPPBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C71B1F000D9;
	Sat, 19 Dec 2026 02:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797648729;
	bh=o0TKYPrkLKYQa/aBK229AOf2iZW8m6ev6bb+GDQ/o2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GHtnPPBnSgZOElESr+XdXKin6ZDYc0OO5voghraoTLsDiaUmWTijisjKgXY04x9q2
	 ewoTpQfNcTWDRQbXD+NNkRFhoJyPvVFo7mQrbIIsL5PnLlv2EOBPM697+rYzpYqICI
	 7YFo4lUBiNIkmx6lDW95Tul55AbRK8puQ9Jp1y7j/gdk7L6gn5gvXqjp4VZ6tPK75h
	 yfjW7aHFmC9cT2jHvKtq7oZYgWAJugGRzMJwf5RX3P0W8cF/OWXAeE09P2ZC+bHqxv
	 UwINZOwu9OUrjzTySbpW6XI41u5nGuJKR4sBiz2qEfPucF54caLE3aLFeSn2YxYcsP
	 BFhHBuC6hbFOA==
Message-ID: <sashiko-outbox-278935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: uncache and release quota block on extension
 error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261219024024.495494-1-joseph.qi@linux.alibaba.com>
References: <20261219024024.495494-1-joseph.qi@linux.alibaba.com>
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
Date: Sat, 19 Dec 2026 02:52:08 +0000

> ocfs2_extend_local_quota_file() marks the newly mapped quota block
> uptodate in the inode metadata cache before it starts the journal
> transaction.  When ocfs2_start_trans() or a later step fails, the error
> path returns without uncaching the block and without advancing
> oinfo->dqi_blocks.  The i_size growth has already been committed in its
> own transaction, so the next quota allocation maps the same logical
> block to the same physical block, and ocfs2_set_new_buffer_uptodate()
> hits
>=20
>   kernel BUG at fs/ocfs2/uptodate.c:509!
>   BUG_ON(ocfs2_buffer_cached(ci, bh))
>=20
> This is the same bug class that commit 737f34137844 ("ocfs2: uncache
> inode which has failed entering the group") fixed in ocfs2_group_add();
> the local quota paths never got the same treatment.  It triggers on a
> [ ... ]
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/ocfs2-devel/20261218074937.3364500-1-cucdyl=
andeng@gmail.com/
> Fixes: 0e7f387bf386 ("ocfs2: Initialize blocks allocated to local quota f=
ile")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219024024.4954=
94-1-joseph.qi@linux.alibaba.com?part=3D1
