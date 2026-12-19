Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688260;
	b=0hIQYZK4Z2uvlZLYF/wYuQkv6h8TDiZ8wBEUyGtXEieNB2uM1n+wA4K45Ab9lmiYHv0D
	 rgPr9VHSH76OC5E01HGLAKIHhXaUAWSK/DZ0SZMNqDwqyyCNomH/0ky3T34BvC/5qilUx
	 pOByqnBwqZ6Y2pjsbB5lI7C9TXInkYEadokpWHyJ79vqgnk4TSpJ17ZBbTl+7NWoquWAA
	 pZzuj8FTrgMTJtBCeSRF1p8BG/7AeyfTwkERQPgk9951ywMUPlA2wczq24bSKBT9gWh7/
	 +k5rqj7g3won3Xfy3BzYEhpBjcCRhS1IaaBRAeA0vPv50GIRd22nd95jT1ZzBlfx6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VF0A4daq89B7EJ2m54Y0DKnlKE0CU6S1qO+F94n5Q7Q=;
	b=YBpH005Ovr6CdHlTeQe8lmNTUEBx4DotHY5rTWgVVjL450uXck0fR14DyPq/uO6DCkO3
	 5mP5XPmNdOKnNN68D9yTEXsN/VmuIQxy/R3srhL0W15SX9r63Bj/OZiH9JJ9blp7AoUrE
	 lFkutv0oGbUYFnmA8cnPHYXkaVu8Xx42cKa+qBMAcUCfQ/5pfJ1Lrp/fqbLgF+bl/Uk46
	 kpChw3Dsepu1G1a/lRU8Q8VDv4fG/GCxLZbS4lO/7uYVXaV5p0BT5knw8eTy0Z4Qej4Do
	 Bhz/cgiw/uDVphW72gfft76d2Ad26WcnlZK2/14cOw/3vgSioOadZXOOp1w3YJmpi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INwn06Xo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F3F606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 13:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INwn06Xo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944681F000DA;
	Sat, 19 Dec 2026 13:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797688259;
	bh=VF0A4daq89B7EJ2m54Y0DKnlKE0CU6S1qO+F94n5Q7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INwn06Xoc5Eq2GHbVxRvjy/hcwawdobd4IGudlygnbWv8uzx8AZtz89zMJf1XM+VP
	 z/KJ9jpzesl6YNKMrDKBPt+eIKuTlq53qHGeKOVCIwLp1nzaHneqDT90QnNv396k4Z
	 FMPHPXrwshGAk/7M5/jhRBH+yDE+jxM2zPaFlg4igoh/6bXWyntebwED+kc2n+3Oxx
	 77s1ReLZ5JjkoCopUWkyTRE2smEvdxtwqIUSN+0R/eZXg86pcELU+EMQGo6fhPdZMq
	 WsJScN8RB6f5khvVYEQ8GntPmtfTzjA9QGcNqC8htuA2q7nAgc6huKGJfbcaUlkGMM
	 Teg51n2Y8fDdg==
Message-ID: <sashiko-outbox-279507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: reserve extend credits in
 ocfs2_add_refcount_flag()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
References: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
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
Date: Sat, 19 Dec 2026 13:50:59 +0000

> ocfs2_add_refcount_flag() reserves metadata blocks for a data extent tree
> split via ocfs2_extend_meta_needed(data_et->et_root_el), but starts the
> transaction with only credits =3D 1 plus the refcount-tree credits from
> ocfs2_calc_refcount_meta_credits().  It never adds
> ocfs2_calc_extend_credits() for data_et itself.
>=20
> ocfs2_mark_extent_refcounted() can split data_et and grow the tree
> (ocfs2_grow_tree() -> ocfs2_shift_tree_depth() / ocfs2_add_branch()).
> When the extent list is full, dirtying the root, the edge blocks, the new
> extent block and the suballocator bitmap consumes more credits than were
> reserved, so jbd2_journal_dirty_metadata() hits
> WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <=3D 0), returns -ENOSPC =
and
> aborts the journal, forcing the filesystem read-only:
>=20
>   WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata
> [ ... ]
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Closes: https://lore.kernel.org/ocfs2-devel/20261219061426.3847801-1-cucd=
ylandeng@gmail.com/
> Fixes: 110a045aca62 ("ocfs2: Add normal functions for reflink a normal fi=
le's extents.")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219133950.2368=
714-1-joseph.qi@linux.alibaba.com?part=3D1
