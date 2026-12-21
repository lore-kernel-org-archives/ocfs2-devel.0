Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860422;
	b=asvJuUwGOhGe+P3Zq6yGyOZ5ZdgCDJIZeKlTCZekyEi3mlO7j4ACp2W1R4iVkRCsNAhh
	 OTU2Yr8Z77O0h+560GXrTw8IBck1HgzMToPy2A7KwpaHfnhmu0hELgbyMijSifZAQnKx/
	 W5DFq4/xk1zHlkCs8Veh1wk2P/oZhgvjF6Zjj/kkplY94uiV2c87bvYgRkDjbZiNllE+I
	 5bMstx/o6pbGwQh+fxwmIPP1cpr5mXF8P+DdUEdZkFAsgxIuMJxMdHYDQHWfG3+Gsvku7
	 ILmJafZYJnJ/m0Y9oZqvz/WnsPtZZRTO3gv8DakQt0jViLz/UOYJp12RQ9LarNlFiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GuAeDTU6ZHiVj7kCJ2u2l71sRa7L8Lgm2xGqhjiBruY=;
	b=RgmxOYzH8OYdqID6k+tGNEHhiV9cZaf+jdXaZLs33CKPiz9mHWKddReBT6N6g2tNyvz0
	 uAl4sfnXtw+kibY45eG5jvdxsg46ii0erIfUrwXSxiogVJcxV0peWAGToI3aDDHTPs5nr
	 sg171FaCRgCc7b9cKgLOxwcgp9oazzMDfSMTFSjaUO0dftq0/xckWCke7Shq1yYPfN/YV
	 JVTonqNNfTe6Fm2rd8ozjJa0pTIx8hsDqEcuaeERTZvI17dpCJN4T+Urn9pzPz3jLwJ6W
	 xyzO+3RtHeWrhCSMI5rG6KEFrjK0obZ2gXTFQs0VM7vUa9MDc6muyCk1FNEZUT5e6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liKVVw4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7DC606A333
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liKVVw4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 676511F000D9;
	Mon, 21 Dec 2026 13:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860421;
	bh=GuAeDTU6ZHiVj7kCJ2u2l71sRa7L8Lgm2xGqhjiBruY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=liKVVw4GrhbSax6jilxkKv88dgNBIufM1XGuHuryJJFE6Vq2NW04TZJq1To++cWRp
	 eq2lutB9G+ZrZeXvEJ7siqTp8fWUKB/hRl61tOTVV3o3VwfRFixrfAzAzgmXpbEjzL
	 /I0qApT9FY1GK237pGDvhmR5azRqnuewJZ3ZILOhTiY/PUvgczgTwwAUpFHeSc8VBu
	 O3rmAzJ75F3CgZy5cOwqYAE8nrVRe6VHiKPbXGC5Ya25m0K8C4MPclHxpWxpcAQ6yh
	 OI7kxMWrNorKR4M/R80DwxhEvdEX1tF/LVUxLVNcWCclbIydTc/D4XWOTReaVjvIzI
	 CzHnQLy9dtF/Q==
Message-ID: <sashiko-outbox-281726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ocfs2/dlm: do not leave a BLOCK MLE hashed without
 its reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261221132041.1884170-1-sashal@kernel.org>
References: <20261221132041.1884170-1-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 13:40:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ocfs2/dlm: stale mle_cur_count when dlm_clean_block_mle()
  mutates mle->type
--

commit e0f29e04a8a59e48b5b25913da9420e27be020cd
Author: Sasha Levin <sashal@kernel.org>

ocfs2/dlm: do not leave a BLOCK MLE hashed without its reference

When the expected master of a DLM_MLE_BLOCK entry dies,
dlm_clean_block_mle() now unhashes and detaches the entry only when
nobody is waiting on it, and otherwise converts it to DLM_MLE_MASTER
while keeping heartbeat events attached.

> diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
> index ea48c013f7fbb..b8ab8613c0a08 100644
> --- a/fs/ocfs2/dlm/dlmmaster.c
> +++ b/fs/ocfs2/dlm/dlmmaster.c
> @@ -3354,17 +3354,24 @@ static void dlm_clean_block_mle(struct dlm_ctxt *=
dlm,
>  		     "master\n", dead_node);
>  		spin_unlock(&mle->spinlock);
>  	} else {
> -		/* Must drop the refcount by one since the assert_master will
> -		 * never arrive. This may result in the mle being unlinked and
> -		 * freed, but there may still be a process waiting in the
> -		 * dlmlock path which is fine. */
> +		/*
> +		 * The base ref of a BLOCK mle belongs to the assert_master
> +		 * of the expected master, which will never arrive. Drop it
> +		 * together with the BLOCK entry. A local waiter keeps the
> +		 * mle as a MASTER mle, still attached to heartbeat events so
> +		 * that it sees the node down and restarts mastery.
> +		 */
>  		mlog(0, "node %u was expected master\n", dead_node);
> +		if (mle->inuse)
> +			mle->type =3D DLM_MLE_MASTER;

[Severity: Low]
Does changing mle->type to DLM_MLE_MASTER here leave
dlm->mle_cur_count[] out of sync?

dlm_init_mle() increments dlm->mle_cur_count[DLM_MLE_BLOCK], while
dlm_mle_release() decrements dlm->mle_cur_count[mle->type].  Each
conversion therefore leaves the Blocking count inflated by one and
drives the Mastery count negative in debugfs dlm_state.

Decrementing dlm->mle_cur_count[DLM_MLE_BLOCK] and incrementing
dlm->mle_cur_count[DLM_MLE_MASTER] here would keep the counters
balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221132041.1884=
170-1-sashal@kernel.org?part=3D1
