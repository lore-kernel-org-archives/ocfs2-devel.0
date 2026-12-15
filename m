Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306207;
	b=UYgtqKl79RW/TJ0UqVHgX0Kyj2uy6Z4J68XsC8ufOH5BkO10F8n92GyeLOUs0NqGB/uz
	 gbL/59wjGzSJBYliO34s9VTJBUPPZ7f9hX56wOTBCOV+U+VQXQLyRZjrJOsBJ8iUKkr6N
	 sn1/+18iLUwzLj4jftQpHevhoXG4gTILly84eDhI5ZBLjOcPo9S7hObQ4TP+c277N83SM
	 XK+Ah376pmo2RMqOJPxxMhRnCr1OMdPaFeHcPzRe9oZ4tx9cbXPNQp2smBh7w4IpSDCXq
	 S8SHTd50dFIX4nk5ns439H0YI+YSxWwMCFt6Xlr2/bk7lKVpoHWqggwx7BW2/aKd11g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FS9WjZiVjOVLe9622YADLy+0sOumBBerCPYs7zSMDRc=;
	b=MbxIVkyhVCNJ1ecgMQsbX31wwaPpaRUBBzlkBqtqvsKs/z3HlcMsHFA3MdEpESeeYpCD
	 /NiYeK0xvjmheMpkK5LIoIRu74nvzOmsKf1fS5arMRhmID0kl3MEXgftLoJQdRSv0AvVr
	 HvTRJlKQ0/NwH5DXFBiS1kCHfnDs0apRiKieNlNPp+/Ikn/CVZN8QFK9Axut+9i0zecaE
	 S6mU/i4VMnxbqW4bgFd5FXfVX5fbFI/9PJCXHPfhvOH7NfPnmbCgJxBQcxQYQgbB3TXs3
	 J3hLIgTHC/HYEFKZVEjVl2uTgC1TiWlXTZqL/Ayp7X03TsI8PKqOORrb9WBZoOincOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHzSaxW3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21337606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 03:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHzSaxW3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A93A1F01564;
	Tue, 15 Dec 2026 03:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306206;
	bh=FS9WjZiVjOVLe9622YADLy+0sOumBBerCPYs7zSMDRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHzSaxW3T7ZScy1zXncHNnG0HZ/7vfShwGrtZoix24UVpwIYkwUmur4O3ZSkSVF5h
	 7/faYR/46hPBt4aoVRYL4IaCruRFjpSixlnhA3mGdwreTnvNnHoRsuBi7+UIR8aR3G
	 j73J1BQC+bJHgkqDtWHU5jimD9pmoj9xqkohl4BmmxSyn3UmXy6+1+7jxirbKr6w+B
	 F3yuISbSpR6+EEw8MMmo5zZP7x1tHDpfY0zYYQZP0WbLIiac/Lwi5evusdmkXECVfz
	 UJ2fjuOOa/cZk8obfXdOsF1QNM9Cjth2KtJS57ZEP0SZUkTvd0xpc9EZeF5lTUEwO5
	 lPgg7c2Isf4zw==
Message-ID: <sashiko-outbox-269940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyu <wangyu6@uniontech.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <B14E8AF533F80E50+20261215031337.65659-1-wangyu6@uniontech.com>
References: <B14E8AF533F80E50+20261215031337.65659-1-wangyu6@uniontech.com>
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
Date: Tue, 15 Dec 2026 03:43:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ocfs2: folio_mark_dirty() writes non-uptodate buffers to
  disk during CoW
- [Critical] ocfs2: mid-loop error in ocfs2_duplicate_clusters_by_page()
  corrupts mappings
- [High] ocfs2: unhandled -EAGAIN from
  ocfs2_duplicate_clusters_by_page() breaks callers
- [High] ocfs2: claimed clusters leaked when
  ocfs2_duplicate_clusters_by_page() fails
--

commit f902b76263442e5a912374b7a8ffa7fadee20fe8
Author: Wang Yu <wangyu6@uniontech.com>

ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()

This commit extends ocfs2_duplicate_clusters_by_page() to check for dirty
buffer_heads in [from, to) when PG_dirty is clear, mark the folio dirty
before writeback, and bound writeback retries with -EAGAIN.

> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e3523..cc8baadfcb56c 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c

[ ... ]

> @@ -3058,15 +3065,51 @@ int ocfs2_duplicate_clusters_by_page(handle_t *ha=
ndle,

[ ... ]

> +			if (dirty) {
> +				if (++retries > OCFS2_COW_DIRTY_RETRIES) {
> +					folio_unlock(folio);
> +					folio_put(folio);
> +					ret =3D -EAGAIN;
> +					break;
> +				}

[Severity: High]
Do any callers of ocfs2_duplicate_clusters_by_page() handle or retry
-EAGAIN?

In __ocfs2_page_mkwrite(), -EAGAIN is passed to vmf_error(), which returns
VM_FAULT_SIGBUS and kills the faulting process on transient dirty-page
contention.  In ocfs2_file_write_iter() -> ocfs2_prepare_inode_for_write(),
-EAGAIN propagates directly to userspace from blocking regular-file writes.

> +				if (!folio_test_dirty(folio))
> +					folio_mark_dirty(folio);

[Severity: Critical]
Can folio_mark_dirty() mark non-uptodate sibling buffers dirty and write
uninitialized page memory to disk?

When s_blocksize < PAGE_SIZE <=3D s_clustersize, a partial-page write via
ocfs2_map_folio_blocks() leaves sibling buffers !BH_Mapped and !BH_Uptodate
over uninitialized memory.  folio_mark_dirty() -> block_dirty_folio() runs
before folio_test_uptodate(folio) is checked and dirties every buffer.

filemap_write_and_wait_range() then falls back to __block_write_full_folio(=
),
which maps those buffers via ocfs2_get_block() and submits REQ_OP_WRITE
without checking buffer_uptodate(bh).  This overwrites valid on-disk data,
including shared refcounted blocks, with uninitialized kernel memory.

Using filemap_dirty_folio(mapping, folio) instead would mark the folio dirty
for writeback without dirtying clean or non-uptodate buffers.

>  				folio_unlock(folio);
>  				folio_put(folio);
> =20
>  				ret =3D filemap_write_and_wait_range(mapping,
>  						offset, map_end - 1);
> +				if (ret)
> +					break;

[Severity: Critical]
When either new break exit triggers on a later page in the loop, what
happens to the earlier folios already remapped to new_block?

Earlier iterations have already run ocfs2_map_and_dirty_folio(), mapping
those folios to new_block and adding them to the active jbd2 handle.  In
ocfs2_move_extent(), ocfs2_block_group_set_bits() only marks *new_phys_cpos
allocated after __ocfs2_move_extent() succeeds.

On a mid-loop error, ocfs2_move_extent() skips setting the allocation bits
and commits the handle at out_commit.  That flushes the remapped folios to
unallocated clusters and leaves them BH_Mapped to free blocks while the
extent tree still points to phys_cpos, corrupting whoever allocates them.

[Severity: High]
Will these new failure exits leak claimed clusters when callers commit the
active transaction?

In ocfs2_make_clusters_writable(), __ocfs2_claim_clusters() allocates
new_bit/new_len in the handle before calling ocfs2_replace_clusters(); on
error it jumps to out_commit and commits the handle without freeing those
clusters.

In ocfs2_defrag_extent(), __ocfs2_claim_clusters() likewise claims
new_phys_cpos/new_len before __ocfs2_move_extent().  On failure it neither
sets need_free nor jumps to out_commit, and then overwrites ret with
ocfs2_cow_sync_writeback(), leaking the clusters and swallowing the error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/B14E8AF533F80E50+20=
261215031337.65659-1-wangyu6@uniontech.com?part=3D1
