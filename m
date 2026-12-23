Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988166;
	b=QDXuRuceY1NHLYHIX6NEAuISNqypBQIY9K002ZNbjTPXN36zF4xZXLCRROv6lPERuAmC
	 n7V70vORzftJzOchEDuobZY1FEy5oZCMU0ORQ5JpGmpcdLSL3r2DFE4en1rJmkAMlY3yE
	 U5qzSE2zKTKf+vvvPVWwZ7REpnDPkYiyA0WaYRC9LSgIY0l3Y2sdzeBCFHjtKNxVLbw4G
	 QOT7l+9ceZpl+ulW8vPS0hOp6kec8ZXs2N4M6YVYq6UcTNbImUxfCwd1nngFDmZFknEk5
	 EuCQpn5PTq6w6kMHDF7g2TmCaZp1Ok/QX4Q9Ekn1sMjuAVu7pNm/RrGpPwQlGTJnKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wp56yPSScQ8cw9xDTtzFJqpJ2wm1abbDsK8pPb6dMDI=;
	b=klq7Y0mXJUtA5rCGpzifQ7qaW+UwJJD6ZYzDCI4h0WWwKBcmju8ZDjzT1BidXok4nxip
	 5GKDu1sOcQmhMeWSvIHeE0tOosYAIOW3qMCNioPKeK9S7w5FrfXd9TDTsoXDJQwpGLFEz
	 cAKCESM/aR894oowE4sdV7plL93M9+0VejSpVnimAycL5fCD+XeqFwaMRFybNMEGh4miq
	 55137xR7paHhNb9KeVDi1QRDBSBIG+JxIY9zLAOF/5Jpa00yr7YKOY42rxhP/p1OWQQha
	 35YZOu519zBnml+TQnfIzx+inMdY2s8TAzpLMKvuDBYv75KwA7iSUlCcZworVcYI74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVcLfokX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBDD606A31A
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 01:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVcLfokX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9AE1F000D9;
	Wed, 23 Dec 2026 01:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988166;
	bh=Wp56yPSScQ8cw9xDTtzFJqpJ2wm1abbDsK8pPb6dMDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVcLfokXCRhgefqlCWkbAPNgDdiqlvjf3ZrqUDpdL5wTt/YsFPm2Mde2mfxe6m+fl
	 fzl6r6VxVUpyuHnvfJh4T7HLDbZLYJax96yml00XKLs+V9FRHGbwVk/dvPGQRf61s0
	 dzCqFM6aE2E9Q6t1tnKJZVQ7aLxG8nG/YJ1twr5ltaAfSB/LyVrPZoSYwupaSFtchG
	 ocG+abq97Y6FijMvg9J5MnA2HuvfT/ZcoSGN30azFRGqBuvjZEWIJKMOFFm3uDKY9M
	 jXx9jCWw4TM7m+BznqTVV01kO79ZJRC35TZzTHSGiBWm6t+LIjglNm+kOStZO1If5L
	 cJ9kXlBDCOC7A==
Message-ID: <sashiko-outbox-285228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: bound namelen in dlm_master_requery_handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiang Mei" <xmei5@asu.edu>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261223005851.2879646-1-xmei5@asu.edu>
References: <20261223005851.2879646-1-xmei5@asu.edu>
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
Date: Wed, 23 Dec 2026 01:09:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ocfs2: unratelimited mlog() on invalid namelen in master requery
--

commit 8bad961f24c54a257319dbb606581f4a327843b0
Author: Xiang Mei <xmei5@asu.edu>

ocfs2: bound namelen in dlm_master_requery_handler

This commit checks req->namelen against DLM_LOCKID_NAME_MAX in
dlm_master_requery_handler() before hashing or looking up req->name,
returning DLM_LOCK_RES_OWNER_UNKNOWN when it is out of bounds.

> diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
> index 7d519e31fcf17..62537172206c0 100644
> --- a/fs/ocfs2/dlm/dlmrecovery.c
> +++ b/fs/ocfs2/dlm/dlmrecovery.c
> @@ -1718,6 +1718,13 @@ int dlm_master_requery_handler(struct o2net_msg *m=
sg, u32 len, void *data,
>  		return master;
>  	}
> =20
> +	if (req->namelen > DLM_LOCKID_NAME_MAX) {
> +		mlog(ML_ERROR, "%s: invalid name length %u in master requery\n",
> +		     dlm->name, req->namelen);
> +		dlm_put(dlm);
> +		return master;
> +	}

[Severity: Low]
Should this use mlog_ratelimited() instead of mlog()?

Returning master leaves the o2net TCP connection open, so
o2net_rx_until_empty() keeps processing incoming messages.  A cluster peer
sending repeated DLM_MASTER_REQUERY_MSG frames with an oversized
req->namelen can flood the kernel log at wire rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223005851.2879=
646-1-xmei5@asu.edu?part=3D1
