Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320069;
	b=OIyOK5rvS7Tl6e7wNrCeuELvmrvrzqJtx1Pv8WBIGUUjEPATKcXZtLaWxWeOB1kefCVi
	 LvxVtQBp4H/DVut4zT9+NXxU9aeJGWnEu4bxgQWl3J6+/Nj/Vwf1TuAtd5/woQZ5jnTko
	 K1p9D84NsfVDY77547lwTpRJ2L/RBi15vywd1WF0QvSSEhrrzOf/cC1RgOeLaUY2fZvri
	 Jx44EJaKp4On385NZPsx3s2amFacIQGmsgX0Cy0vT3AlcWDtaORIGRd5v7t8Xlss1boKb
	 TPCZW+WVQ58oNxWZWx6gELWYASBGEcpOCEoK1COlZP9j1Z4BAHiRO0wVrmxqIHOcjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NTWQFQvOSpdmpdfMBBGdoNqnoUCxAvMA58tPofPOwzA=;
	b=2Uu6WDkUrGJazDLkUlHoLoj96HIas9LeAFx7QG4WB5cPwhwD08EW8mGGrKKLS5fyExp2
	 R8oXJlFlOYcgjObqW7UhMGXgAf+Gd1JJjyZ83hFAE3CNjl3uEth03m86t4mTsiqDYPWFD
	 PNrhSNA6/co9VXbI6dCMVqQHp11TUqyE6x7jO4zYWmAnLd+ynywZPaYKU+A5ZwaNuOMKX
	 rFBl6HCYY8DDQCfuwfZ1BTa0aXOuOpZP82tc5B81LCV7CBo7gJuoddobgnYkJxFt5HoFR
	 WjF4s88cmhzO2h3x+335zR+yytGaEru0S8umsVWXki1WLF17aNvp6qhavZ1UDOaVTtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RznoQEYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E25606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 07:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RznoQEYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BEC1F00936;
	Tue, 15 Dec 2026 07:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797320069;
	bh=NTWQFQvOSpdmpdfMBBGdoNqnoUCxAvMA58tPofPOwzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RznoQEYv5dnKx6qOLfyP65doyScP8RA2kOIy3Uq8H9ynrRaCjOO2A3TbPOLwaqqeL
	 X6lhaGb9oLLAFEEbi3zm3cUt1iI4sJeGDLu/J8izeedTEqAxD5zvNSG5v0Rod5GYsE
	 KWm6CuBnMXlYqE2I2JCbLGS1yGAJkJgk1K6zIST4GLBSUdhCPq81yH16JfjX4wE8Ya
	 3CbwhhqVj/t+q9CunZrtDa5uTKMLVHWkuFgi2oQN+Ax/0rV18N8SIRjeSjLU936PGd
	 mEyh9Cuobpjbp90ET2RTpMoFKY/0rHHZaxxL1GNjyRc8viuXtQhBKo/+/dVrt4LpVx
	 5WTWcdSLyWFeA==
Message-ID: <sashiko-outbox-270132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyu <wangyu6@uniontech.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <BD068F454F77BF80+20261215071650.180088-1-wangyu6@uniontech.com>
References: <BD068F454F77BF80+20261215071650.180088-1-wangyu6@uniontech.com>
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
Date: Tue, 15 Dec 2026 07:34:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] ocfs2: __ocfs2_move_extent() leaves stale mapped buffers on
  unwritten extents
--

commit 39bad6e9b0f2d78535079bdf776d64c83e861c51
Author: Wang Yu <wangyu6@uniontech.com>

ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()

This commit checks buffer_heads in the target range in
ocfs2_duplicate_clusters_by_page() and re-dirties the folio when a dirty
buffer has PG_dirty clear.  It also skips ocfs2_duplicate_clusters_by_page()
for unwritten extents in __ocfs2_move_extent().

> diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
> index 93b45531bf7d8..ad19696bead32 100644
> --- a/fs/ocfs2/move_extents.c
> +++ b/fs/ocfs2/move_extents.c
> @@ -60,11 +60,19 @@ static int __ocfs2_move_extent(handle_t *handle,
>  	u64 ino =3D ocfs2_metadata_cache_owner(context->et.et_ci);
>  	u64 old_blkno =3D ocfs2_clusters_to_blocks(inode->i_sb, p_cpos);
> =20
> -	ret =3D ocfs2_duplicate_clusters_by_page(handle, inode, cpos,
> -					       p_cpos, new_p_cpos, len);
> -	if (ret) {
> -		mlog_errno(ret);
> -		goto out;
> +	/*
> +	 * Unwritten extents contain no valid data to duplicate, and
> +	 * ocfs2_get_block() leaves their buffers unmapped, so skipping the
> +	 * page copy also avoids retrying writeback on dirty buffers that
> +	 * can never be written out.  This matches ocfs2_replace_clusters().
> +	 */
> +	if (!(ext_flags & OCFS2_EXT_UNWRITTEN)) {
> +		ret =3D ocfs2_duplicate_clusters_by_page(handle, inode, cpos,
> +						       p_cpos, new_p_cpos, len);
> +		if (ret) {
> +			mlog_errno(ret);
> +			goto out;
> +		}
>  	}
> =20
>  	memset(&replace_rec, 0, sizeof(replace_rec));

[Severity: Critical]
Can skipping ocfs2_duplicate_clusters_by_page() here leave page-cache
buffer_heads mapped to old_blkno after __ocfs2_move_extent() frees those
blocks?

An unwritten extent can still have BH_Mapped and BH_Dirty buffers in the
page cache when a MAP_SHARED write races with an O_DIRECT pwritev() that
fails on a trailing unmapped iovec:

CPU0 (O_DIRECT pwritev)           CPU1 (MAP_SHARED write)
ocfs2_dio_wr_map_blocks()
  ocfs2_dio_add_unwritten()
  unlock inode
                                  ocfs2_page_mkwrite()
                                    ocfs2_unwritten_check_locked()
                                      desc->c_clear_unwritten =3D 0
                                    ocfs2_map_folio_blocks()
                                      map_bh(bh, ..., old_blkno)
                                    mark buffer dirty
fails with -EFAULT on next iov
ocfs2_dio_end_io()
  ocfs2_dio_cleanup_clusters()
    keeps folio mapped to old_blkno  <-- extent stays OCFS2_EXT_UNWRITTEN

When OCFS2_IOC_MOVE_EXT then moves this extent to new_p_cpos,
__ocfs2_move_extent() skips ocfs2_duplicate_clusters_by_page() and frees
old_blkno via ocfs2_truncate_log_append() or ocfs2_decrease_refcount().

Later writeback sees buffer_mapped(bh) set, bypasses ocfs2_get_block(), and
overwrites the freed or reallocated old_blkno while losing the cached
writes.  Even for a clean folio, later writes skip remapping BH_Mapped
buffers in ocfs2_map_folio_blocks() and still write to freed blocks.

Unmapping or invalidating page-cache folios over the moved range before
freeing old_blkno would avoid leaving stale buffer mappings behind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/BD068F454F77BF80+20=
261215071650.180088-1-wangyu6@uniontech.com?part=3D1
