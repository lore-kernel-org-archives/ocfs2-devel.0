Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549526;
	b=0+wEplzxQO2mgDmQxmxf2HnZFvwXBrwrfDd4pCgUtJnuz8eJ/wb8I+iaa+HrUQoUJAhp
	 1ulhMOrgrLWXOps/BDZASkdjnyAMAbVWmtGmnO2KPS/6xpn4TIZeOyuFeDwa8FQHcOTr1
	 CLNZVIarrHeBqgUqqa3Zaz7QnOD0vAJ+Ur3Tqd2z7uAxb3kafnQ3MVRZc2LML+iK1rcfu
	 7gCx9LTxwWLQrn6nj8rHk2LEtOaQ/j5aNYQL5b+u3kKTq43jQ8KIZ+nhxPmzMT8RwPf52
	 LFGm6EqehiRL9zP3v2u63PXk0AzAcBiwu2rCaug9LWVJGMKigT+v4NcZqECDc4pAguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MlVLyKB+rHWsW8LQe5kRpIUUYdLt0siN0kMz/j4HV3M=;
	b=5k1CbxOcWzu+YNzbxeJpNX4gCn5YCDY2YUXksGvntUFrYvVMMa2HxTJASN16Fc9mx4I0
	 ANH6Gr+/SRH7jA07+TghspxhJ4z0P9SF25OYgRRMVO5felkIV46/eYJsvqFGB/1bI1GFa
	 2sAmXa+WL5bqPXWjvPzOJpO+NlbzzBYHcUEz9C4R5fRrdk1IJ5y6G/OU7A/ha+AfIcTyZ
	 z1KP8Glbou8W51tKnKdzNk82dRMnx8g1QOdVt9qhh9VXJYfhRQIE2UqhLgU2pDNZaLpFb
	 gx9A6tA33icWaazs9zCvrk0vEWS6UqDZxL5JNWO5f/veEsaSmpRh8dyOG1TCFO88jyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbiHpXeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAA6606A31F
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 13:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbiHpXeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462731F000DD;
	Tue, 29 Dec 2026 13:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549525;
	bh=MlVLyKB+rHWsW8LQe5kRpIUUYdLt0siN0kMz/j4HV3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VbiHpXeO4yx7CmN9B7G10wEouTb1xgxlzn2tIc39aAXCx5uMVtmUgaLEFap+j7TFh
	 QmF6cUqQTtF6ZGgh32pPwyIkJm6XDb5tblkb7Pmi4RaO6QPZE1pbF9VXSVoYungkK9
	 dTttkQjvuHDsejGu3C6gHeHFIsvEYJOmtmdbxDyqrDWQTdMrvKb94eBkWQVxqND1q4
	 vG3o7D07o4KYcw81L8T5roHjmq9xcqcKFjcdzh/S5Ob8jXcCKMySzXxZyMZCU8FCWB
	 IkSO7rbS40oryUBHmyWAMWeY3Dn/XSeBejKFm5wPtVbikk4+yEHKP4n0LMRMZqOHfM
	 rGxgTu1qQazpA==
Message-ID: <sashiko-outbox-291558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: validate group descriptors read by the move
 extents ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261229-p-31-v1-1-2b53900cc62e@akamai.com>
References: <20261229-p-31-v1-1-2b53900cc62e@akamai.com>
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
Date: Tue, 29 Dec 2026 13:05:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ocfs2: unlocked ocfs2_read_group_descriptor() in move_extents
  poisons cache
- [Medium] ocfs2: global ip_io_mutex contention in
  ocfs2_validate_and_adjust_move_goal()
--

commit 9cc13b69ad50c5519367240dfac721b0ea6fda32
Author: Shahak Morag <smorag@akamai.com>

ocfs2: validate group descriptors read by the move extents ioctl

This patch changes ocfs2_find_victim_alloc_group() to look up the allocator
system file inode and read group descriptors with
ocfs2_read_group_descriptor() instead of ocfs2_read_blocks_sync() so that
group descriptor validation runs.

> diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
> index 93b45531bf7d8..62d9e592d786b 100644
> --- a/fs/ocfs2/move_extents.c
> +++ b/fs/ocfs2/move_extents.c

[ ... ]

> @@ -431,7 +438,13 @@ static int ocfs2_find_victim_alloc_group(struct inod=
e *inode,
>  				gd_bh =3D NULL;
>  			}
> =20
> -			ret =3D ocfs2_read_blocks_sync(osb, blkno, 1, &gd_bh);
> +			/*
> +			 * The descriptor's bg_bits bounds the bitmap probe and
> +			 * the bit updates done by the caller, so it must go
> +			 * through the group descriptor validator.
> +			 */
> +			ret =3D ocfs2_read_group_descriptor(alloc_inode, ac_dinode,
> +							  blkno, &gd_bh);
>  			if (ret) {
>  				mlog_errno(ret);
>  				goto out;

[Severity: High]
Can calling ocfs2_read_group_descriptor() here poison
INODE_CACHE(alloc_inode) when the caller does not hold the cluster lock on
alloc_inode?

ocfs2_validate_and_adjust_move_goal() calls ocfs2_find_victim_alloc_group()
without holding inode_lock(alloc_inode) or ocfs2_inode_lock(alloc_inode).
On a clustered mount, an unlocked read can race with a cluster lock
upconvert because ocfs2_metadata_cache_purge() takes ip_lock rather than
ip_io_mutex:

CPU0 (Node A, move_extents)       CPU1 (Node A, allocator)
ocfs2_validate_and_adjust_move_goal()
  ocfs2_find_victim_alloc_group()
    ocfs2_read_group_descriptor()
      ocfs2_read_blocks()
        [reads stale group G]
                                  (Node B commits G, drops lock)
                                  ocfs2_inode_lock(gb_inode, ...)
                                    ocfs2_metadata_cache_purge()
                                      [takes ip_lock only]
        ocfs2_set_buffer_uptodate()  <-- inserts stale G
                                  ocfs2_read_group_descriptor()
                                    [hits stale G in cache]

Subsequent allocations on Node A then use the stale descriptor from cache
and can double-allocate clusters already claimed by Node B.

Additionally, during a concurrent online resize in ocfs2_group_add(),
cl->cl_next_free_rec is incremented and the new cr->c_blkno is zeroed
in-place before being populated; an unlocked reader can pass that zeroed
blkno or an out-of-sync ac_dinode to ocfs2_read_group_descriptor(),
triggering ocfs2_error() and remounting a healthy filesystem read-only.

Like ocfs2_info_freefrag_scan_chain(), this path needs either the allocator
inode and cluster locks held across the scan, or a sync read validated
without inserting into INODE_CACHE(alloc_inode).

[Severity: Medium]
Does switching the chain scan in ocfs2_find_victim_alloc_group() to
ocfs2_read_group_descriptor() introduce global ip_io_mutex contention
across synchronous disk reads?

ocfs2_read_blocks() acquires OCFS2_I(alloc_inode)->ip_io_mutex via
ocfs2_metadata_cache_io_lock() and holds it across bh_submit() and
wait_on_buffer().  Any unprivileged user with write permission on a regular
file can trigger goal-directed OCFS2_IOC_MOVE_EXT, causing
ocfs2_validate_and_adjust_move_goal() to scan uncached global bitmap group
descriptors while holding that mutex.

Because __ocfs2_journal_access() also takes ip_io_mutex while holding an
active JBD2 handle, this stalls concurrent cluster allocations, frees, and
journal commits across the filesystem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-31-v1-1-=
2b53900cc62e@akamai.com?part=3D1
