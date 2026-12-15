Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322287;
	b=3F+UFUblvMeUipRfQfFjADEyK7V3qSZz5/WbRlBpf4KPmltSxR/aPMbAuTnrZKzDST2e
	 4RfcdZ+ay3TbXkkfCzikd6UCn6n4cIyYph7jiQ1f+FZn0e/IgluDVDX2gzH5PlscJu1J8
	 T7UjfTTiKgaySV9/NNNyN3B3RStafZMGrItx7EXuz8XW4llAcwkJNqDYGDhlK0panffsR
	 49PuhHaNiDRJHzD60hN76NdBykDSzwvkk9um7m/57ccGWpbo10Quvi+LWh89MYyd45y4S
	 eJ/cgB+/OUS41dfzRKHQlll1eAv4ONT7nkqQ3Oi7bi1ypB8cjmFT4pTHHS2LWTiGnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xfRgAUnGhRWDUoGKS9wmgk6kiGWqhwMgmOGTBlq8MHM=;
	b=BxZp1CONXdNiADI4YCHE6IRji1DuXhhOTgXgK5h7TIuJH8XiTcx90nfW8JkvzxgrJbNM
	 16p5msEMFVyWpkqx+uZDLdrlz32KXvv5UyNIdyE0zuLXARudYYDZof8y6tMGMRMc7oUWi
	 8jPCK9hU3p/iQEKgXirb4+kTC32rWyEohyoDUDmSXBAo3ImG5MNrnyPyO9P5lL2462VLX
	 3gCIM38KFhvQjeXwSIO8aQhhLPIxtar325Vqxl+5rSwbUcUl3eMr7o+JqpdEPOKDS/TnV
	 j2827S4jNWJAcQ/Vt13B3/jN4td0YfUYZQyHLmveuztyBGDdu9PuZIkgvFbrRIIGeYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqlb5wQ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDF3606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 08:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqlb5wQ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15BB1F00936;
	Tue, 15 Dec 2026 08:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322287;
	bh=xfRgAUnGhRWDUoGKS9wmgk6kiGWqhwMgmOGTBlq8MHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lqlb5wQ9XLk7mEegqPXXmxCFc4nqRUajU0qfQ60S4fjqMirRoWRZ+x2nNW4GvtMY2
	 yooQI8i0eNkLYffWlnkjmsGuNYgsvzb59nMen027OJql+mzmOqjyinoGLXwJKX46vz
	 CAcjdmFb+lqoVRPoPoBusx2JL+0mfDzKwOlV1D9df/1fpHqUxmWMrEMtDVzgfo0KeZ
	 2iSLZuVlC/j0T5Tn6vI223XmVMS6NUW6Z7mKKMZ1vCjy03fQXuqqBPFxU5kVypTQCb
	 we8uYel7Dnki7FfoVRAXi9EjOdPHVHE13QYmlu2/Xd+D+DTdpNCURU+qR32yszWc5D
	 LO2k2U6MWAlSQ==
Message-ID: <sashiko-outbox-270168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyu <wangyu6@uniontech.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <172256155716348E+20261215075101.194419-1-wangyu6@uniontech.com>
References: <172256155716348E+20261215075101.194419-1-wangyu6@uniontech.com>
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
Date: Tue, 15 Dec 2026 08:11:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ocfs2: unmap_mapping_range() in __ocfs2_move_extent() misses
  tail page
- [Medium] ocfs2: per-extent unmap and truncate hold global locks in
  __ocfs2_move_extent()
--

commit be6869b2d3cd03c5fd5ca12e2205ba35e29b8764
Author: Wang Yu <wangyu6@uniontech.com>

ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()

This commit checks buffer_heads in [from, to) during
ocfs2_duplicate_clusters_by_page() so dirty buffers on a clean folio are
written back instead of hitting BUG_ON(buffer_dirty(bh)).  It also skips
duplicating unwritten extents in __ocfs2_move_extent(), unmapping and
truncating their cached range before replacing the extent.

> diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
> index 93b45531bf7d8..35ff8a7a1b187 100644
> --- a/fs/ocfs2/move_extents.c
> +++ b/fs/ocfs2/move_extents.c

[ ... ]

> @@ -60,11 +61,27 @@ static int __ocfs2_move_extent(handle_t *handle,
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
> +	 * ocfs2_get_block() leaves their buffers unmapped, so skip the page
> +	 * copy to avoid retrying writeback on dirty buffers that can never be
> +	 * written out.  However, a racing MAP_SHARED fault can still leave
> +	 * buffers mapped to the old clusters, which are freed below, so drop
> +	 * the cached ranges first.
> +	 */
> +	if (!(ext_flags & OCFS2_EXT_UNWRITTEN)) {
> +		ret =3D ocfs2_duplicate_clusters_by_page(handle, inode, cpos,
> +						       p_cpos, new_p_cpos, len);
> +		if (ret) {
> +			mlog_errno(ret);
> +			goto out;
> +		}
> +	} else {
> +		loff_t start =3D ocfs2_clusters_to_bytes(inode->i_sb, cpos);
> +		loff_t end =3D ocfs2_clusters_to_bytes(inode->i_sb, cpos + len);
> +
> +		unmap_mapping_range(inode->i_mapping, start, end - start, 0);
> +		truncate_inode_pages_range(inode->i_mapping, start, end - 1);
>  	}

[Severity: High]
Can unmap_mapping_range() miss the trailing overlapping page here when
PAGE_SIZE > s_clustersize?

unmap_mapping_range() computes the page index and count independently witho=
ut
adding the sub-page offset of holebegin into holelen:

mm/memory.c:unmap_mapping_range() {
	...
	pgoff_t hba =3D (u64)holebegin >> PAGE_SHIFT;
	pgoff_t hlen =3D ((u64)holelen + PAGE_SIZE - 1) >> PAGE_SHIFT;
	...
	unmap_mapping_pages(mapping, hba, hlen, even_cows);
}

With 64 KiB pages and 4 KiB clusters, an unwritten extent at cpos =3D 15 wi=
th
len =3D 2 gives start =3D 61440 and holelen =3D 8192, so hba =3D 0 and hlen=
 =3D 1,
skipping page 1.  truncate_inode_pages_range() then zeroes that cluster and
discards its buffers in truncate_inode_partial_folio() without unmapping PT=
Es.

A writable MAP_SHARED PTE on page 1 stays active across extent replacement,
so later writes bypass ocfs2_page_mkwrite(), leave the extent unwritten on
disk, and silently lose data while re-exposing dirty unmapped buffers.

Aligning start down and end up to PAGE_SIZE before computing the length
passed to unmap_mapping_range() would cover the tail page.

[Severity: Medium]
Should unmap_mapping_range() and truncate_inode_pages_range() be moved out =
of
__ocfs2_move_extent() so they do not run per extent under global allocator
locks and an open JBD2 transaction?

ocfs2_move_extent() holds tl_inode->i_rwsem, gb_inode->i_rwsem, the
cluster-wide exclusive global-bitmap DLM lock, and an open journal handle
across __ocfs2_move_extent() (and ocfs2_defrag_extent() similarly holds
tl_inode->i_rwsem and a journal handle).

On memory-mapped files with fragmented unwritten extents, this triggers
per-extent cross-CPU TLB shootdowns and folio_wait_writeback() under those
global locks, stalling concurrent cluster allocations and journal commits.

ocfs2_move_extents() already holds the inode locks and ip_alloc_sem across
__ocfs2_move_extents_range(), so unmapping and truncating unwritten extents
outside per-extent transactions and allocator locks (as
ocfs2_remove_inode_range() does) would avoid this contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/172256155716348E+20=
261215075101.194419-1-wangyu6@uniontech.com?part=3D1
