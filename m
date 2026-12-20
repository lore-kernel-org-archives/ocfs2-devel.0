Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786261;
	b=L4hg/uCyWU4OOjqzYDwPIY97jvQopAn72SgcWNy4no+xKhoLGlDrNAlFFh3lF9wEPWyN
	 nEVxg3aIlQmxCdPoCKGteD5Whs2yd3Yt573LKHI8tbE3NpGgbz0c+05bVIrd9rReF/ovk
	 h+gxb6ZRs/E4ynjARgILPtda2oAhB9McRIgJifIi5JHJtp3//Vfq5hiJOnGOdvT03bnUo
	 99xGfHvWEBbjKX1zkbFF8QY3Knuh4wZyQyNZz31bj/DeDfgHLpp5QeyZk/gglW9ib7tJI
	 5VlIa2mSj2fGaQGF8Ewt/WhgS0C6YbMPj8Wvv2GOdEwiHcvV3bUhN4Q4hTkBUViVnBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0YDLC10pMUXbfiUux6VbVVQl+Y0BqYytM3XejzBYkPE=;
	b=21sbaHrrqVa/w10WL8HTjZnet4PsdE1jobeRQbvyLBAiqZPkIcv1SBvx+lZriNw98H9O
	 iIVH38z9ykoRGS2bR5428Jd4eavmpj+QYBgyrG+woVP4lCESP9UuTjUpXCv2085hjM8S1
	 FPKKtZ4/I1nwHBDvoLIdK1hKQ4C0EWy+FfqIxaiEQfTfXAFwk7NmCJmyqAzHh7OMKIN4s
	 s9PtgSz0vuMTYR1knZB8/HBdj28/jKXAfVuN7CidYatxHZRzDlFonpFPjRqqMpKIb4I/J
	 ul738N7JKTXtiTZ9e9WupRpq0eAdUIK8Pofr38SOIbouHbPpkEUL7aaLrbwEECEaTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyAZA2CS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707CA606A31A
	for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 17:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyAZA2CS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8A511F000D9;
	Sun, 20 Dec 2026 17:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786261;
	bh=0YDLC10pMUXbfiUux6VbVVQl+Y0BqYytM3XejzBYkPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lyAZA2CSxqHNGy1C0roijjg6f5kuySCHJ776+g2XOue3fF0TP1qtuC898CCh/u2KK
	 Hka+kpMDw7u5GJ2EBQZfTpryk+biI23uyQVvNw2UsZ6spx7QNDP50y55zUJkvI+QIp
	 Wav2cYEp3B/QmpV/oA9bcBgK24+UeZQJYhMn7+caZM+um0P2j/eB0zR6I03xIjaitU
	 0nzNK8sI9YH3vL6ecTiK1y94CdX0t12JG9llIXBZYxpCQebBoBS++OY+Cqw/plWKaC
	 0xfo8F+uB7W9/EWDzGkXUheMx/Plii+4klYcmBXHwJxop6XWJJPaLKnBkBGabk4oE/
	 qI2Srll2iytGQ==
Message-ID: <sashiko-outbox-280539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: fix unlock of unheld dir lock in ocfs2_symlink()
 error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261220165959.3834244-1-bailuyao1997@gmail.com>
References: <20261220165959.3834244-1-bailuyao1997@gmail.com>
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
Date: Sun, 20 Dec 2026 17:04:20 +0000

> When dquot_initialize(dir) fails, ocfs2_symlink() jumps to bail. The
> bail path always calls ocfs2_inode_unlock(dir, 1), but the parent
> directory cluster lock is only taken later with ocfs2_inode_lock().
>=20
> On a cluster mount this drops an EX holder that was never taken: it
> hits BUG_ON(!lockres->l_ex_holders) in ocfs2_dec_holders(), or, if
> another task holds the lock, steals its holder count.
>=20
> Return the error directly, as ocfs2_mknod(), ocfs2_link() and
> ocfs2_unlink() do for the same failure, and as ocfs2_symlink() itself
> does when taking the lock fails.
>=20
> This was found with an experimental script that looks for error gotos
> whose cleanup chain releases something the function has not acquired
> yet. We wrote it for a research project that turns review feedback on
> [ ... ]
> Also build-tested: x86_64 allmodconfig with W=3D1 and sparse (C=3D1), no =
new
> warnings.
>=20
> Fixes: 9c89fe0af826 ("ocfs2: Handle error from dquot_initialize()")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220165959.3834=
244-1-bailuyao1997@gmail.com?part=3D1
