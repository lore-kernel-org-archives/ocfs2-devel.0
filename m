Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579222;
	b=ccHvKqGwybQulfUeme8aVvjc9PRAPWP92wlhXixRgqHYRuFCVYg4XGTe7zGedAYGG4Ut
	 r77kCdLl673OLuSubJ/9tS2y3DV/jIDBvW1PkVvxiexefhNOw5ZrhEeRsmM0N+i3dK27S
	 9h7rtbXm0Pd5D185PCMxtkR5HJyhpSRb8Q6A/2x61jEDNBO0KWWLsBw27Op3LE6TO3b3u
	 2k7G+d2dC0boBm9774ysthJONYL8M6Xn9inL06opBjyhl+jY+rFhx3z38b5cL6suXrZXe
	 kY2y2NdJ/XhjogLjNMqbqIQuyEUuPlG84oBx2mWKJB/dGAL3Gd+mmZhEsy364gHx0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=chYwpMcD/94RB0oTjLISuhCitKi6q/zlOETrfZKW0ys=;
	b=Xq29DU6esMqyKJiF4lRV6aLobcL+qREssA4BZBJD52dY+wInO1xBmiqkstdzN4wrDglb
	 Cnw1GNO/gDR0/MXDljZVG0kiJ/t7maFw1O4VTp+men3nSfnHICCuScyw6LMQr/Po7HXE1
	 DiWinSva2EUyJQQ8m6OUaotEPhVth0CoNLBeAvd5Rlh6U415zH7APsyS50Z7X/zfO7uaV
	 VK/nhopxB/JVaT7F+vYcqAsv/Zt9LqhAjqkeq6pU7nK2tz6wABDMlnsI9Jmzi9SCuo2vc
	 tklCQS1BeSipLW2KnsmwVTTwd+7CY7qo4H00FFWm+AjmG68PbuRmJ0rhaVvC2THd+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNhqGMCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98E6606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNhqGMCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3706C1F000D9;
	Fri, 18 Dec 2026 07:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579222;
	bh=chYwpMcD/94RB0oTjLISuhCitKi6q/zlOETrfZKW0ys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JNhqGMCQSkKoxsiflhmAxjMVSuvSKn880+GtSCRyp5HHTcaBRzhw3yfYJ+zE/wWGr
	 a71A1LmmCmir/NmhKIXWQpAgz3bChecHyo7y3a/ttFm0jyjQy5eU0JduMN/rbIlEKW
	 G/8FObS0ZZ0XVkqhX7xulNxqR740saS62HtRvlDa87v8weKafz6vIzVQDo2LpXnbSL
	 nM5ymlsu23Wi8ZgW5RECz01maob4oMmAbEOYVFnLLRVn6HbQSVyJZJmpCwsTptPZH0
	 9w4fC4c3w0JOhTrtMiVdAHNN/is9tH+WjiNJozR44MG4XSrbvyzCr0BdI7oULcjNtn
	 +Gy68lkzMPH0Q==
Message-ID: <sashiko-outbox-276917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/12] ocfs2: check the layout of cached xattr blocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siddh Raman Pant" <siddh.raman.pant@oracle.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <f6c0fc8697d51e9a8c91b130b8b23362a9f6b201.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
 <f6c0fc8697d51e9a8c91b130b8b23362a9f6b201.1797578129.git.siddh.raman.pant@oracle.com>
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
Date: Fri, 18 Dec 2026 07:33:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ocfs2: rejected xattr block left cached in
  ocfs2_read_xattr_block()
--

commit fc0151c3db12c6fedef8d54b1ca0fe2ea0325d32
Author: Siddh Raman Pant <siddh.raman.pant@oracle.com>

ocfs2: check the layout of cached xattr blocks

This commit rejects an inode pointing to itself as its xattr block and
splits layout checks into ocfs2_check_xattr_block_layout() so
ocfs2_read_xattr_block() validates cached reads as well as disk reads.

Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@=
oracle.com?part=3D3
Link: https://sashiko.dev/#/patchset/cover.1796629656.git.siddh.raman.pant@=
oracle.com?part=3D7

> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index b113286f80dc0..9e9b3c59c5b69 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c

[ ... ]

> @@ -613,12 +620,29 @@ static int ocfs2_read_xattr_block(struct inode *ino=
de, u64 xb_blkno,
>  	int rc;
>  	struct buffer_head *tmp =3D *bh;
> =20
> +	if (xb_blkno =3D=3D OCFS2_I(inode)->ip_blkno)
> +		return ocfs2_error(inode->i_sb,
> +				   "Inode %llu points to itself as its xattr block\n",
> +				   (unsigned long long)xb_blkno);
> +
>  	rc =3D ocfs2_read_block(INODE_CACHE(inode), xb_blkno, &tmp,
>  			      ocfs2_validate_xattr_block);
> +	if (rc)
> +		return rc;
> =20
> -	/* If ocfs2_read_block() got us a new bh, pass it up. */
> -	if (!rc && !*bh)
> -		*bh =3D tmp;
> +	/*
> +	 * A cache hit can return a block previously read as external value
> +	 * data. Check its layout before interpreting it as xattr metadata.
> +	 * Only verify ECC on disk reads because the journal updates the
> +	 * checksum when it freezes the buffer for writing.
> +	 */
> +	rc =3D ocfs2_check_xattr_block_layout(inode->i_sb, tmp);
> +	if (!*bh) {
> +		if (rc)
> +			brelse(tmp);
> +		else
> +			*bh =3D tmp;
> +	}
> =20
>  	return rc;
>  }

[Severity: Medium]
Does this error path leave a rejected block cached in INODE_CACHE(inode)?

When xb_blkno points to a journaled or dirty buffer (for example, another
inode's active metadata block), ocfs2_read_blocks() skips disk I/O and the
validate callback when buffer_jbd(bh) or buffer_dirty(bh) is set, then adds
the block to INODE_CACHE(inode) via ocfs2_set_buffer_uptodate().

If ocfs2_check_xattr_block_layout() then rejects it, brelse(tmp) leaves the
stale entry in the cache.  Under errors=3Dcontinue, if that block is later
freed and allocated to this inode via ocfs2_create_new_meta_bhs(),
ocfs2_set_new_buffer_uptodate() hits BUG_ON(ocfs2_buffer_cached(ci, bh)).

Calling ocfs2_remove_from_cache(INODE_CACHE(inode), tmp) on error before
releasing tmp would clear the stale cache entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797578129.gi=
t.siddh.raman.pant@oracle.com?part=3D4
