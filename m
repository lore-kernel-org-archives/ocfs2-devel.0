Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315678;
	b=SXQ37Tg8uzxbhHSNlhTuFMDkr9lCLC77ohd2Cn3cWmZz1AMuJv29bmuEkl0jwInEC6dw
	 mT/vU//Y2HFsPtsjfOENzVOkdeD6Sw415fm3FZztsDrUu7NlW/0ZuVWtVsAwNJPOFbnIb
	 gI00HhCfp5wso+LhsrejbsdlpYgkShyganoV0kT3QTbqSDhCXKVv7IlWM0mjdJ/yo104L
	 w/S7RtvnCKTi5mfcymAlvjzDolLgPWpfaztOfPgu70tZQCIS4+Z4XSCFD4ZKNpOX4bmjR
	 g+FicCaf1tvXNdO5Lvou451seVvH4pooTC4KlMGnRU2BdP5orSP8KOZy708gE7wjJRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a5AbaG+ahUAk2lTUTxtbDPkzIFINJrtnfSNxJZD31bc=;
	b=mAHMvrI11gUCqW7LiR+Xi8/zPuo5n6PdRdtMu49qRZ2L5AWgExALoF31XF0n8NO4yyRG
	 pwoB2n/q7o4yyMu7NLThMmS72NL8h8FIRujFP1bTg6r6p7RYyF9trBreyrOPy8QA1eV4l
	 w8nADigH0oW3dcCS2S9q3jdBgEbWa7I/NzlEQVoapsVPQlttjHhEr1OV96LQYs0L3RQsk
	 ZBNILMC74UVs23b40dXynkakyIUjg7mFWwbNaruxQj1SaBfkCEkS0g8d6OllPgfPBxrOT
	 TwdQx+tmjT3dn8LYFDyQVT1nWFFsHUxHBB7yHbskGumKsAe7ZKlUo5qNKDOlq+q6biQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLjEEvRD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046A1606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 06:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLjEEvRD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550271F00936;
	Tue, 15 Dec 2026 06:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315677;
	bh=a5AbaG+ahUAk2lTUTxtbDPkzIFINJrtnfSNxJZD31bc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fLjEEvRDTluU2837FJO48wAOAXdWC+JrfB2x2KfOqbk3RcNBefFj9mxij78OXX+H+
	 EPygwix0x06OpWegiZAq00hXvPTlN3gUdgeg+4o92m7FhbtpK7eeEpGxKTQihZTqrz
	 HCTOJ54hjjnmo2Lkxzryx6yeOyGJDot51tURBX3x+UOSxrOFi//05d3e4PCBPZHq0v
	 eAexORPqZILhT/ikkZqBwkKK+xPCvhnq56GiB9dkqandp5SFYvUWfHLPT6GsxZVKsb
	 6WXKgAX8/xXWMhqoVxbiH2KdCMQgxI4+NF75B2tqIRRYYiW236vVHnNI4NocZUuA0w
	 9+i6sMBV+iNjQ==
Message-ID: <sashiko-outbox-270045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyu <wangyu6@uniontech.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <6B6FE5167A9BCC12+20261215055426.141467-1-wangyu6@uniontech.com>
References: <6B6FE5167A9BCC12+20261215055426.141467-1-wangyu6@uniontech.com>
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
Date: Tue, 15 Dec 2026 06:21:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ocfs2: unbounded retry livelock in
  ocfs2_duplicate_clusters_by_page()
--

commit 6830039c354e3d6202b5bf6d63f0963d833b6727
Author: Wang Yu <wangyu6@uniontech.com>

ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()

This commit extends ocfs2_duplicate_clusters_by_page() to check for dirty
buffer_heads in [from, to) even when PG_dirty is clear, redirtying the folio
with filemap_dirty_folio() and retrying after writeback.

> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e3523..c2a4478f8c02d 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -3058,10 +3058,45 @@ int ocfs2_duplicate_clusters_by_page(handle_t *ha=
ndle,
[ ... ]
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

[Severity: High]
Can this loop forever if a dirty buffer_head in [from, to) remains unmapped
after filemap_write_and_wait_range()?

When writeback runs on an OCFS2_EXT_UNWRITTEN extent,
__block_write_full_folio() calls ocfs2_get_block() and skips any buffer left
unmapped:

fs/ocfs2/aops.c:ocfs2_get_block() {
    ...
	if (create && p_blkno =3D=3D 0 && ocfs2_sparse_alloc(osb)) {
		clear_buffer_dirty(bh_result);
		clear_buffer_uptodate(bh_result);
		goto bail;
	}

	/* Treat the unwritten extent as a hole for zeroing purposes. */
	if (p_blkno && !(ext_flags & OCFS2_EXT_UNWRITTEN))
		map_bh(bh_result, inode->i_sb, p_blkno);
    ...
}

Because p_blkno is non-zero on an unwritten extent, ocfs2_get_block() neith=
er
clears BH_Dirty nor calls map_bh().  Writeback clears PG_dirty and returns 0
with BH_Dirty still set, so the retry path sees buffer_dirty(bh) again, cal=
ls
filemap_dirty_folio(), and jumps back to retry without bound.

With s_blocksize < PAGE_SIZE <=3D s_clustersize, a MAP_SHARED write fault r=
acing
a failing O_DIRECT write on a sub-page unwritten cluster leaves trailing
buffers unmapped and dirty via ocfs2_unwritten_check_locked() and
block_dirty_folio().

Extending i_size and calling ioctl(OCFS2_IOC_MOVE_EXT) then enters
ocfs2_duplicate_clusters_by_page() via __ocfs2_move_extent() with an active
jbd2 handle.  Spinning forever with that handle open stalls journal commits
and unmount across the filesystem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6B6FE5167A9BCC12+20=
261215055426.141467-1-wangyu6@uniontech.com?part=3D1
