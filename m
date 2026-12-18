Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593882;
	b=2HyjZbXHULPXWgocY4he3zQ5mFlrfdfsk6zAAqMjhzObRwqWqR07AH2c/qmfxgX8Gzu6
	 AsK1GzKPTqXQSQzedp/vGIeV2ZPDgA1f24fvIssVCVdcBI12VWj76zV12dGWnd9Tgn/ni
	 Cy/AcmLYcwv5OlOd07MbC1xDjGHnAaV+DE3KOe7Rh932ZJCPwxn0+qc4GbgSjxY25k0Ze
	 kKA1XT61zkpTWKUxF0WxIe6LQtSes3lDrO7mtnHSV3xwX7/KKOji/AxyqB722UR+J9ckB
	 xEi8rnm/pQvnqOxn+fz2uoDDIA35piikQsbbVQBomRE2iPeDnjOaBlu59IGln+Wfnww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8kEOBTbecBXtJjwxx7h3zMFmjgZYATeyjZUxYhAX6EE=;
	b=wr4BzRJZD/2E51e9lvmIscnZb5QTeusST8raK87m1FdJkcJ4U4KLysLfkP9B/DfoJpoP
	 R2K0T+Qsw+FxBydQIPIhIedby9ZtBQgHtiNjNl9hKFyec5piPyGsBIFB2bcu1pPiA9/5+
	 FG7tgSk7n8WZaD4QwLuY8/y+Zc79MkD+5+ChIuZfN9VVOYS3flgT9DveSqs4vcIp05KwW
	 37+0L+SIFKjDdiejqQsEsaAds4dzBNDqUo1XWb++0FCe2KkseUjEFOW1cwB5/3Y+0q7sR
	 NE+aBDrcc01xGNyEekPa5AJIn8vLASKhsqquSmgARgi4TmlUw71dsdl6riwGZPpCYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSTEUCTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A934606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 11:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSTEUCTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC0A1F000D9;
	Fri, 18 Dec 2026 11:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593882;
	bh=8kEOBTbecBXtJjwxx7h3zMFmjgZYATeyjZUxYhAX6EE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TSTEUCTa7QeJIkAHPFxZ11G9pFtLhNO6hdPHwmyRQJIEbqySiS8oHIcmTZ5zgWNji
	 EqxApNWGYKmNRiYRfu0PxOvv6Wh802trzQaYSsTgc4k/YNfN2DLE5OLpLtMI7rBx7s
	 TEbK7Q2IvXIFGVZUrYeBCC0GHSTrgf4AyasZ8EDoulfzx7C61QWGB0/lc79ioonDIc
	 kc4Ey2NYx5W6Ff2ppiy0G+ck8BMOrdQ8dd4/qp9oWsUweiGxwZee9ga2U0UwJI0xie
	 0zvJLaGMESKc8EFYGytnJbglyH3ZF3jUl+Fw+vLd3ulPjxOkAtLuibMmrgPa7Y4cWB
	 enNVFBO+ON4sg==
Message-ID: <sashiko-outbox-277463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ocfs2: sync O_DSYNC and O_SYNC direct writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nico Schmidt" <nico.schmidt@pegaprox.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261218112310.901334-2-nico.schmidt@pegaprox.com>
References: <20261218112309.901334-0-nico.schmidt@pegaprox.com>
 <20261218112310.901334-2-nico.schmidt@pegaprox.com>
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
Date: Fri, 18 Dec 2026 11:38:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ocfs2: IS_SYNC(inode) bypasses generic_write_sync() for
  direct writes
- [Medium] ocfs2: generic_write_sync() called under inode_lock and
  ocfs2_rw_lock
--

commit 1f3a6748fd035bf4a372c4ee95063f0023c92c41
Author: Nico Schmidt <nico.schmidt@pegaprox.com>

ocfs2: sync O_DSYNC and O_SYNC direct writes

This commit calls generic_write_sync() in ocfs2_file_write_iter() for
direct writes that complete synchronously in the submitter, so that
O_DSYNC, O_SYNC, RWF_DSYNC, and RWF_SYNC direct writes are flushed
through ocfs2_sync_file().

> diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
> index 82c88fa8e98fb..d7579ba380834 100644
> --- a/fs/ocfs2/file.c
> +++ b/fs/ocfs2/file.c
> @@ -2547,6 +2547,13 @@ static ssize_t ocfs2_file_write_iter(struct kiocb =
*iocb,
>  			ret =3D filemap_fdatawait_range(file->f_mapping,
>  						      iocb->ki_pos - written,
>  						      iocb->ki_pos - 1);
> +	} else if (direct_io) {

[Severity: Medium]
Can a direct write on an IS_SYNC(inode) file (e.g. an -o sync mount or
chattr +S) bypass this else-if branch?

The preceding if condition does not qualify IS_SYNC(inode) with
!direct_io.  On a fast-path direct overwrite within i_size, no journal
transaction is started, so jbd2_journal_force_commit() returns 0 without
flushing the block device write cache.

generic_write_sync() already handles IS_SYNC(inode) via iocb_is_dsync()
and calls ocfs2_sync_file(), which issues blkdev_issue_flush() when no
journal barrier covers the write.  Qualifying IS_SYNC(inode) with
!direct_io (or handling direct_io first) would cover these writes too.

> +		/*
> +		 * Neither __generic_file_write_iter() nor the direct I/O code
> +		 * syncs a direct write that completed here; only the
> +		 * completion of an async one does.
> +		 */
> +		written =3D generic_write_sync(iocb, written);
>  	}
> =20
>  out:

[Severity: Medium]
Does calling generic_write_sync() here hold inode_lock(inode) across the
journal commit and device flush?

inode_lock(inode) is not released until out_mutex:, so blocking in
ocfs2_sync_file() serializes concurrent synchronous direct writers to
the same file, defeats jbd2 group commit batching, and causes concurrent
IOCB_NOWAIT writers to fail with -EAGAIN.

On buffered fallback (such as inline data), ocfs2_dio_end_io() never
runs, leaving cluster-wide ocfs2_rw_lock() held across the sync as well.
Moving generic_write_sync() after inode_unlock(inode), as
generic_file_write_iter() does, would avoid holding either lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218112309.9013=
34-0-nico.schmidt@pegaprox.com?part=3D2
