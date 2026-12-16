Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389644;
	b=zu7n6/9/zaS/DqnkWjkdKu5tB9m7qQU1f7EUsfvRvNglRnTn550aG3AeVKW4a9fcc/v6
	 Spapo5kkNhX+E2A7qirogs+UBh6ngf+wbTdTaAdaJXmbgZUK0Y+UwPwxdXdvhDwjwxM7v
	 lV8NaxN6u6FnqtHXe8dqvXpggOhfGyQS1BkSqDX59gO3i0bglHIz15PxjobzfjhZqqe1w
	 opkADgMzWMjf5XPXkKF6lR92UsCDiboQblyxZj2CpE7aFz5dDoZ+dKl9lvvrcyHC6530e
	 AO6VkhAQzXgocykmY8F4Kn04fyJRIJSs3CTl6Ie+qOpsF9aedejaQCf/SUmLkSwx/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DIARO6U3XOUbALehE3qLbCm80/tc2idMsAHg+zWq4Hk=;
	b=4DXEELoyIDVAkkOJE32ssmyMVvUKlrlwomO4CmzhLvG9Cc2oZXdkueCkIfS07j0kwG2d
	 sbDaKUlmSdizKDTa0o3ek/dWZWBeDzz5e1Tjiq5KkLUwVBAXmeQk7CZ5wgrSOlPyFG7WI
	 kM5Ej41sbQjz5qhZWG9/sRo7tD0a4zpNdk+ezjxvbvQZoFuDXCrmhES5MsRfHJW/+BGy8
	 M+SzzSXWF8lU/AgzJ6wYlXpehuhhoA9cXvZJmZV0xDhQnSAPgdzPYqeRE3Jc4AztVSOBV
	 cqoSQqZQcbsVtJtLHh4ylfnUeASfyNYxQ4soWdQ9uK6sHoeO3AGu3xU1zLdz0iDm13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHBSLixX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FB5606A326
	for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 02:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHBSLixX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29041F01565;
	Wed, 16 Dec 2026 02:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389643;
	bh=DIARO6U3XOUbALehE3qLbCm80/tc2idMsAHg+zWq4Hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WHBSLixXAPvuqMVeQb6yKA3vde6r+00HNLbtk6r5GHHXzcIUhh+PN09GI8+8ujNd8
	 4bKecxnewtJs2K8XxXf2kPmbe1wG2JvjmRc8b2BTwrv4HgWGsEENEHvGNVj3Q0df6f
	 hYyi8dbkDXWOgAkmsyPD2rFo1WpTYeLzmefMcKIkN2mr+VhPcJ+HB7XRyUnaoO58Sm
	 jzaeyaTXg6Zd1GYe8euFc8G3pb+PpDvpHf41KFj6a71D+fPF9R9NJMiv0ksBbK0XSS
	 2qvxblbWXRUrhGukCTBQ82bvVgT3ULvR/7LvuW904UHCgWRlZ4YZAxAgKU+tNt+lIM
	 727dL2irrXsBg==
Message-ID: <sashiko-outbox-271916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyu <wangyu6@uniontech.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <C075CF14CC75046C+20261216023542.532519-1-wangyu6@uniontech.com>
References: <C075CF14CC75046C+20261216023542.532519-1-wangyu6@uniontech.com>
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
Date: Wed, 16 Dec 2026 02:54:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ocfs2: ocfs2_duplicate_clusters_by_page() skips dirty check
  on large pages
- [Medium] ocfs2: per-extent TLB shootdowns in
  __ocfs2_move_extents_range()
- [Medium] ocfs2: quadratic rescanning under PART_DEFRAG in
  __ocfs2_move_extents_range()
--

commit 1c337c271892fe118f7874ca24dc5a69d74186ed
Author: Wang Yu <wangyu6@uniontech.com>

ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()

This commit checks for dirty buffer_heads in [from, to) inside
ocfs2_duplicate_clusters_by_page() when PAGE_SIZE <=3D s_clustersize, and
skips page duplication while unmapping and truncating cached pages for
unwritten extents in __ocfs2_move_extent() and
__ocfs2_move_extents_range().

> diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
> index 93b45531bf7d8..09aa71329612a 100644
> --- a/fs/ocfs2/move_extents.c
> +++ b/fs/ocfs2/move_extents.c

[ ... ]

> @@ -46,6 +47,28 @@ struct ocfs2_move_extents_context {
>  	struct ocfs2_cached_dealloc_ctxt dealloc;
>  };
> =20
> +/*
> + * Drop cached pages and user mappings for an unwritten extent range bef=
ore
> + * moving it.  Stale cached pages may still have buffers mapped to the o=
ld
> + * clusters that are going to be freed (e.g. left by a MAP_SHARED fault =
that
> + * raced with a failed O_DIRECT write), and dirty buffers on an unwritten
> + * extent cannot be written out by ocfs2_get_block().  Unmap a page-alig=
ned
> + * range so the tail page is not missed, but only truncate the extent ra=
nge
> + * itself to avoid touching neighbouring clusters sharing the page.
> + */
> +static void ocfs2_move_extent_drop_pages(struct inode *inode, u32 cpos,
> +					 u32 len)
> +{
> +	struct address_space *mapping =3D inode->i_mapping;
> +	loff_t start =3D ocfs2_clusters_to_bytes(inode->i_sb, cpos);
> +	loff_t end =3D ocfs2_clusters_to_bytes(inode->i_sb, cpos + len);
> +	loff_t unmap_start =3D PAGE_ALIGN_DOWN(start);
> +	loff_t unmap_end =3D PAGE_ALIGN(end);
> +
> +	unmap_mapping_range(mapping, unmap_start, unmap_end - unmap_start, 0);
> +	truncate_inode_pages_range(mapping, start, end - 1);
> +}

[ ... ]

> @@ -866,9 +898,17 @@ static int __ocfs2_move_extents_range(struct buffer_=
head *di_bh,
>  			     "alloc_size: %u, len_defraged: %u\n",
>  			     cpos, phys_cpos, alloc_size, len_defraged);
> =20
> +			if (flags & OCFS2_EXT_UNWRITTEN)
> +				ocfs2_move_extent_drop_pages(inode, cpos,
> +							     alloc_size);
> +
>  			ret =3D ocfs2_defrag_extent(context, cpos, phys_cpos,
>  						  &alloc_size, flags);

[Severity: Medium]
Can this trigger quadratic page-table and XArray rescanning under
OCFS2_MOVE_EXT_FL_PART_DEFRAG?

ocfs2_move_extent_drop_pages() drops the full alloc_size range before
ocfs2_defrag_extent() clamps *len to the smaller new_len it could claim.
When free space is fragmented, each later iteration revisits the remaining
suffix of the same unwritten extent and drops it again.

Because unmap_mapping_pages() does not reclaim empty PTE tables, every
pass walks all overlapping VMAs and scans their PTEs while holding the
exclusive inode and ip_alloc_sem locks.  Tracking the highest cluster
offset already dropped would avoid rescanning the suffix.

>  		} else {
> +			if (flags & OCFS2_EXT_UNWRITTEN)
> +				ocfs2_move_extent_drop_pages(inode, cpos,
> +							     alloc_size);
> +
>  			ret =3D ocfs2_move_extent(context, cpos, phys_cpos,
>  						&new_phys_cpos, alloc_size,
>  						flags);

[Severity: Medium]
Will calling ocfs2_move_extent_drop_pages() inside the per-extent loop
cause excessive TLB shootdowns on fragmented unwritten files?

Both the defrag and move paths invoke unmap_mapping_range() and
truncate_inode_pages_range() separately for each extent returned by
ocfs2_get_clusters(), while ocfs2_move_extents() holds the exclusive
inode, cluster, and ip_alloc_sem locks across the whole loop.

On kernels with PAGE_SIZE > s_clustersize, consecutive single-cluster
unwritten extents in the same page each trigger a separate shootdown and
partial folio truncation on that folio.  Coalescing contiguous unwritten
extents before dropping pages would batch this work.

> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e3523..aca7efae24752 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -3058,10 +3058,53 @@ int ocfs2_duplicate_clusters_by_page(handle_t *ha=
ndle,
> =20
>  		/*
>  		 * In case PAGE_SIZE <=3D CLUSTER_SIZE, we do not expect a dirty
> -		 * page, so write it back.
> +		 * page, so write it back.  A dirty buffer_head does not
> +		 * necessarily imply folio_test_dirty(): mark_buffer_dirty()
> +		 * returns early when BH_Dirty is already set without setting
> +		 * PG_dirty again, while writeback may already have cleared
> +		 * PG_dirty in folio_clear_dirty_for_io().  Check the buffers
> +		 * in [from, to) as well, matching the range walk_page_buffers()
> +		 * will pass to ocfs2_clear_cow_buffer().
> +		 *
> +		 * Only PAGE_SIZE <=3D s_clustersize is checked here: for larger
> +		 * pages, CoW targets are marked dirty only after the extent is
> +		 * made writable, and reflink flushes the page cache beforehand.
> +		 *
> +		 * The retry loop relies on callers holding exclusive inode
> +		 * locks (no concurrent dirtying) and on unwritten extents being
> +		 * skipped, so each writeback makes progress.
>  		 */
>  		if (PAGE_SIZE <=3D OCFS2_SB(sb)->s_clustersize) {
> -			if (folio_test_dirty(folio)) {
> +			struct buffer_head *bh, *head =3D folio_buffers(folio);
> +			bool dirty =3D folio_test_dirty(folio);
> +			unsigned int block_start =3D 0;
> +
> +			if (head) {
> +				bh =3D head;
> +				do {
> +					unsigned int block_end =3D
> +						block_start + bh->b_size;
> +
> +					if (block_end > from && block_start < to &&
> +					    buffer_dirty(bh)) {
> +						dirty =3D true;
> +						break;
> +					}
> +					block_start =3D block_end;
> +					bh =3D bh->b_this_page;
> +				} while (bh !=3D head);
> +			}
> +
> +			if (dirty) {
> +				/*
> +				 * Use filemap_dirty_folio() rather than
> +				 * folio_mark_dirty(), which goes through
> +				 * block_dirty_folio() and would dirty clean or
> +				 * non-uptodate sibling buffers of a partial
> +				 * folio.
> +				 */
> +				if (!folio_test_dirty(folio))
> +					filemap_dirty_folio(mapping, folio);
>  				folio_unlock(folio);
>  				folio_put(folio);

[Severity: Critical]
Does gating this dirty-buffer check on PAGE_SIZE <=3D s_clustersize still
leave ocfs2_clear_cow_buffer() open to BUG_ON(buffer_dirty(bh)) on
large-page kernels?

ocfs2_ioctl_move_extents() -> __ocfs2_move_extent() ->
ocfs2_duplicate_clusters_by_page() never flushes the page cache before
moving a dirty extent, so an unprivileged writer hits
BUG_ON(buffer_dirty(bh)) deterministically when PAGE_SIZE > s_clustersize.

__ocfs2_reflink() also flushes only via filemap_fdatawrite() and
filemap_fdatawait(), which skip folios with BH_Dirty set and PG_dirty
clear.  Since the scan already inspects only buffers overlapping [from,
to), checking them unconditionally would close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/C075CF14CC75046C+20=
261216023542.532519-1-wangyu6@uniontech.com?part=3D1
