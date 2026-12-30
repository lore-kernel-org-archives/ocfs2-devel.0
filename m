Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642909;
	b=gmFdY7zVzScdUqIywFagucvPSKlCWpwVIVmPQ1q5gXLjKyatUg59YXZnq/UY8LIncBSd
	 iR/dqxEpya6YOKV9EUy6RBhOSpxphRuByZPcQvDN0c2LCArzByjQdlkSW66tlTtcPk1Kj
	 9Ky72xI5DFo1VhE/0eRpWujVPHOAiDgUChbJqUXpRbpDFrwxcsFktVP1UuXcqvwad/wdV
	 wkIVrIZDSWQapI4KrpqkBlODUnk45g023HRLUdxtKb5tQ9Wcx7OHLq8bu0owf2hqZDcMz
	 RYtZfvaQBS+IEtcZDkrevwSIAI2B315/vslDEy1DSnEPhI+PcAoCUQGcwoAKagdOKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2DAAaS8y2+jYUUOCmK5EFGkARvAlsLUn7GGgmy1jGB4=;
	b=X/+sU23FiH1Zphh1ZNExsk7iKBtrapKXDVtXwypuxQHagF4C8Rq5kWSn2HOUTBKdSgfz
	 vuAivoSBrsiXaIetv8RntCP3Yb7kVJ4TBueDeBBZe4n8tKWQTL6JhdDgimvquyUVtUID+
	 yZkgi54Rzgdrboqj4jPvBJsYz4KqiqkylWxvQ9fUleQg3DSFgH/MPpKCXMZjT3dxyU3D2
	 GW8jen4fks2gBJJZmoYa9i/p6P7wK5O3Z/3fft9CEnODJ/IUV3fGMyW8uTjKq0iHaPijU
	 FoD0tV66BbVPPwY3WPgGn1jxYknsGx8/Vy7Fwp+o22VyZRZw/3FdIx7usweOLBFpwiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTtzAPb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58ED9606A693
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 15:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTtzAPb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054551F000DB;
	Wed, 30 Dec 2026 15:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642909;
	bh=2DAAaS8y2+jYUUOCmK5EFGkARvAlsLUn7GGgmy1jGB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GTtzAPb0tOhrmUif5qbcD0vD82obbax+iIPtLgk4i9T98mnO2TWrDAW4W+zTF5mKV
	 6JBnjz2nYXRtu+DG/jaJfVt84KpzGliBpX0umDFzdwDYT6B0x0gc0JWGwWM8xrxWrp
	 0xU+ZoqxfWmQMkKVPeJZH2tIxZsvn6SCTVG+dRh4p3641kEy+dwaAAEDv5niXkmqWB
	 7fUKNnaNMoLp9nBxWEPLd3qzkiwkNRAjNmtg4Gj8W5OBq3BWLQ6+4FObZ8jZZKc+Jn
	 cBo5oCQvknIRzXPe5mMqDsYNaQdxffL5kvqOOVMhClKB3s4OKmILMEHY0e0OzmDKIs
	 Pxgo5yg6nC2/A==
Message-ID: <sashiko-outbox-292965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ocfs2: validate group descriptors read by the move
 extents ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261230-p-31-v2-1-3ec8c77be9c7@akamai.com>
References: <20261230-p-31-v2-1-3ec8c77be9c7@akamai.com>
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
Date: Wed, 30 Dec 2026 15:01:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ocfs2: global bitmap lock held over O(N) scan in move goal
  check
--

commit 668f5ff7e236ccc95d5c09d2cfe1a619dd86d2f5
Author: Shahak Morag <smorag@akamai.com>

ocfs2: validate group descriptors read by the move extents ioctl

This commit switches ocfs2_find_victim_alloc_group() to read global
bitmap group descriptors via ocfs2_read_group_descriptor() and acquires
the global bitmap inode and cluster locks in
ocfs2_validate_and_adjust_move_goal().

> diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
> index 93b45531bf7d8..e7fbd87d6968d 100644
> --- a/fs/ocfs2/move_extents.c
> +++ b/fs/ocfs2/move_extents.c

[ ... ]

> @@ -484,13 +474,27 @@ static int ocfs2_validate_and_adjust_move_goal(stru=
ct inode *inode,
>  	 */
>  	range->me_goal =3D ocfs2_block_to_cluster_start(inode->i_sb,
>  						      range->me_goal);
> +
> +	gb_inode =3D ocfs2_get_system_file_inode(osb, GLOBAL_BITMAP_SYSTEM_INOD=
E,
> +					       OCFS2_INVALID_SLOT);
> +	if (!gb_inode) {
> +		mlog(ML_ERROR, "unable to get global_bitmap inode\n");
> +		return -EIO;
> +	}
> +
> +	inode_lock(gb_inode);
> +
> +	ret =3D ocfs2_inode_lock(gb_inode, &gb_bh, 0);
> +	if (ret) {
> +		mlog_errno(ret);
> +		goto out_unlock_gb_inode;
> +	}
> +
>  	/*
>  	 * validate goal sits within global_bitmap, and return the victim
>  	 * group desc
>  	 */
> -	ret =3D ocfs2_find_victim_alloc_group(inode, range->me_goal,
> -					    GLOBAL_BITMAP_SYSTEM_INODE,
> -					    OCFS2_INVALID_SLOT,
> +	ret =3D ocfs2_find_victim_alloc_group(gb_inode, gb_bh, range->me_goal,
>  					    &goal_bit, &gd_bh);
>  	if (ret)
>  		goto out;

[Severity: Medium]
Can holding inode_lock(gb_inode) and the global bitmap cluster lock
across ocfs2_find_victim_alloc_group() stall concurrent allocator I/O on
large volumes?

ocfs2_find_victim_alloc_group() walks the chain list reading each group
descriptor synchronously with ocfs2_read_group_descriptor() without
dropping the locks.  Any user with write access to a regular file can
trigger this via OCFS2_IOC_MOVE_EXT, even if goal validation fails.

While the scan runs, local global-bitmap operations (cluster reservations
and truncate-log flushes) block on gb_inode, remote cluster nodes must
downconvert and wait, and each scanned descriptor is cached in
INODE_CACHE(gb_inode).  ocfs2_trim_mainbm() drops these locks per group.

Since ocfs2_find_victim_alloc_group() now only handles the global bitmap,
ocfs2_which_cluster_group() could compute the target group descriptor
block directly so only a single ocfs2_read_group_descriptor() call runs
under the lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-p-31-v2-1-=
3ec8c77be9c7@akamai.com?part=3D1
