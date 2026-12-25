Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186435;
	b=Rzy2Ck3SsSs1Z1DmDW0u/koLaD1NSlX0rk7jS3B/6R7HKB9CZl/d2CfONUdrot6fqYlV
	 rj8uRZVNNHo3ZL2OQtGDi+JIIzndpXt8D2HRxMSuwXGGbbsm+Bi21L2BkTcYeN4he/4no
	 QaixLY4knpTY3BblIkbFNEK+XpdK/dfp8XT5NF+VGcsqn4OnEc6snkeZwoIsKBmc2Yl/T
	 glk2E3tfl1ieXE359pYiFnsAGrA8xKM0gN7GTrd2rhCIe6NfhQYyZuddFZkEXXqi66/1f
	 wVi7B55UYx3S/tcicVLH9re2VbuvuNWx7fWm5A4lFR3O2grqH4fAGtqYiXl76Oca/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+n4PDcDZ6FCWxqC9uDqaknLJTWkgD/JvxRW4WBKimXk=;
	b=UJts0l591UKWIRau0fMFtAMu0ZRDpcznt0SYxWPsGfDLNRQpu69shCRWwjygNmwZT72d
	 vF/kLJZ/OeJqUNtFNJAdNvu3ST9ks95Bnn7IxtJ49XrBoGBaJDj6B9g1/x57JHYGQsYeB
	 U9aeKnUf81gzmUn1N+psXeyOj1DYTbBHQtxlHqPCE6ME2V+Bn+TMJVY3SbiMTGtk7d5M1
	 vIE6mE1W752PpCl3lWJwl9imA1nb1RKCWAgW4qjyUoIi8I3yice+4yTTQnE0e//QpdDsu
	 Dz735gn7UGzer4wpUiF+fx15HMdwMGR6rci7nBMsnS+g0Um2ECBqBoCEhiIDmuXbYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9ObLdPQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB7B606A31A
	for <ocfs2-devel@lists.linux.dev>; Fri, 25 Dec 2026 08:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9ObLdPQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28EE81F000D9;
	Fri, 25 Dec 2026 08:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186435;
	bh=+n4PDcDZ6FCWxqC9uDqaknLJTWkgD/JvxRW4WBKimXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m9ObLdPQvrGbiFLxzr6MchDi2ALQS+UaA9nsELt+kRCPAaiQ5bmGt74LQ45IehBlw
	 hEPZXw2gkJkSw7iZ39XiajPTwhFid4cRvizvDvP+4IOfqyuLxq2J0k4UgNmTID1p+A
	 OLgZvKCXsyp94lUt4QPVZHifech5lIgPwp4/GNQNAV0AzArt3ayHICgbsqEiWzYFNz
	 Th3E4ph1nFrRlY8EIS7lXm9c3ipaCRDdGkS4oZEQQ1dqj4I0ZREtqtJhmt9NxyQ6eq
	 kwMnEEtA7SSiCS2QSTO8bJVtsOekBgiw+IhMwZxMCdF2bIWCGchFzgrwtcztkoZhDP
	 W1a3Yh3BXqOeA==
Message-ID: <sashiko-outbox-288050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyu <wangyu6@uniontech.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <3E8684654B3A43E4+20261225075814.1755522-1-wangyu6@uniontech.com>
References: <3E8684654B3A43E4+20261225075814.1755522-1-wangyu6@uniontech.com>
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
Date: Fri, 25 Dec 2026 08:13:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ocfs2: ocfs2_duplicate_clusters_by_page() ignores writeback
  error before retry
- [Medium] ocfs2: redundant extent pre-scan and extra TLB shootdowns on
  skipped extents
- [Medium] ocfs2: whole-folio dirty check causes per-cluster writeback
  stalls
--

commit f122e27ce690cbb040a3d27525a02bcec4a176a5
Author: Wang Yu <wangyu6@uniontech.com>

ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()

This commit checks buffer_heads in [from, to) for dirty buffers in
ocfs2_duplicate_clusters_by_page() and marks the folio dirty via
filemap_dirty_folio() before writeback.  It also skips page duplication
for unwritten extents in __ocfs2_move_extent() and drops their cached
pages ahead of the move loop in __ocfs2_move_extents_range().

> diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
> index 93b45531bf7d8..d460899885a63 100644
> --- a/fs/ocfs2/move_extents.c
> +++ b/fs/ocfs2/move_extents.c

[ ... ]

> @@ -826,6 +903,13 @@ static int __ocfs2_move_extents_range(struct buffer_=
head *di_bh,
>  	     (unsigned long long)range->me_len,
>  	     move_start, len_to_move, defrag_thresh);
> =20
> +	ret =3D ocfs2_move_extents_drop_unwritten_pages(inode, move_start,
> +						      len_to_move);
> +	if (ret) {
> +		mlog_errno(ret);
> +		goto out;
> +	}
> +
>  	cpos =3D move_start;
>  	while (len_to_move) {
>  		ret =3D ocfs2_get_clusters(inode, cpos, &phys_cpos, &alloc_size,

[Severity: Medium]
Does this unconditional pre-scan double extent B-tree lookups on fragmented
files and trigger unnecessary TLB shootdowns on skipped extents?

Because OCFS2_MAX_EXTENT_MAP_ITEMS is 3, walking the entire move range in
ocfs2_move_extents_drop_unwritten_pages() evicts earlier entries from the
extent map cache, so the main move loop misses and repeats B-tree lookups
even when the file has no unwritten extents.

In auto_defrag mode, ocfs2_calc_extent_defrag_len() skips large unwritten
extents (>=3D defrag_thresh) without moving them, yet the pre-scan has alre=
ady
run unmap_mapping_range() and truncate_inode_pages_range() on them while
holding exclusive inode and cluster locks.

> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e3523..94536a76ba1de 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c

[ ... ]

> @@ -3057,18 +3060,53 @@ int ocfs2_duplicate_clusters_by_page(handle_t *ha=
ndle,

[ ... ]

> +		head =3D folio_buffers(folio);
> +		dirty =3D folio_test_dirty(folio);
> +		block_start =3D 0;
> +
> +		if (head) {
> +			bh =3D head;
> +			do {
> +				unsigned int block_end =3D
> +					block_start + bh->b_size;
> +
> +				if (block_end > from && block_start < to &&
> +				    buffer_dirty(bh)) {
> +					dirty =3D true;
> +					break;
> +				}
> +				block_start =3D block_end;
> +				bh =3D bh->b_this_page;
> +			} while (bh !=3D head);
> +		}

[Severity: Medium]
When PAGE_SIZE > s_clustersize, does initializing dirty from
folio_test_dirty(folio) force a synchronous writeback for every subsequent
sub-page cluster in the same folio?

In default data=3Dordered mode, ocfs2_cow_sync_writeback() is a no-op, so
duplicating the first cluster leaves PG_dirty set on the folio.  Each
remaining sibling cluster in the folio then stalls on
filemap_write_and_wait_range() under an open jbd2 handle and cluster locks.

When head is non-NULL, checking only buffer_dirty(bh) for buffers
overlapping [from, to) and falling back to folio_test_dirty(folio) only when
head is NULL avoids false-positive writeback from dirty sibling clusters.

> +		if (dirty) {
> +			/*
> +			 * Use filemap_dirty_folio() rather than
> +			 * folio_mark_dirty(), which goes through
> +			 * block_dirty_folio() and would dirty clean or
> +			 * non-uptodate sibling buffers of a partial
> +			 * folio.
> +			 */
> +			if (!folio_test_dirty(folio))
> +				filemap_dirty_folio(mapping, folio);
> +			folio_unlock(folio);
> +			folio_put(folio);
> +
> +			ret =3D filemap_write_and_wait_range(mapping, offset, map_end - 1);
> +			goto retry;
>  		}

[Severity: High]
Can ignoring the return value of filemap_write_and_wait_range() before
jumping to retry cause an infinite loop or silent writeback error loss?

If writeback fails without clearing PG_dirty or BH_Dirty in [from, to) (for
example on -ENOMEM during writepages), the retry sees dirty still set and
spins forever while holding an open jbd2 handle and exclusive inode,
cluster, and allocator locks.

If writeback fails with -EIO after clearing the dirty bits,
walk_page_buffers() -> ocfs2_clear_cow_buffer() overwrites ret with 0, so
the caller replaces the extent and frees the old clusters anyway.

When folio_buffers(folio) is NULL after a failed bufferless mpage
writeback, ocfs2_map_and_dirty_folio() still maps and dirties buffers to
new_block before breaking on the stale negative ret without updating the
extent tree.

Checking if (ret) { mlog_errno(ret); break; } right after
filemap_write_and_wait_range() avoids all three failure modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/3E8684654B3A43E4+20=
261225075814.1755522-1-wangyu6@uniontech.com?part=3D1
