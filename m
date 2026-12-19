Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724649;
	b=M3OZqGwJezd2EL5cUMR3ptCB6lvc/L5UmzF/SMFRoPyWFDGpAmUvD3FSZxx8swf96Kut
	 hIiv3fJoEPfFNv5/HMO3KM8hDp+kJit0/bd682opo6D/MgxPwzlyb5GrLFWBTtItkDN6U
	 CAkRK7FkEg/qbt4IcKOCRu+HqcCpzHgeyA0ATpEWjbr79ZONnASNZovwyieHHJy+K8Nre
	 TZDbzwXYwuV9/KyiqCnZMtBbFpebSA1JddMNo9wgnRJVuyfNCx4NJANTJsL6/S1hlT31w
	 zrqedVAWA1M84mAE5rWktSDOuXs1HHR6d7pPZWWbP3mZCiJpPDdEzQh/rIpSL9cgo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PucePvHHFcZpXWu70zOvS5mnQ7ZVeigBrYpktcmRRa0=;
	b=li3GA+fB4fZNSy1BVr9AOmltowUHauB9ZU4dot2XOU9Oznti+hre2hgth/ZT6+W4tNNL
	 iPfTIQ/mbhRuKzRLT9cHvWAwGmTvPkyf/M3lrO0/QCf/SA2B5Ws0euus6/0ZpebRvpRRy
	 9PY3vHRVY+VezC4n4WiCvadCn+9R5dj/hOjEITUTRl2eN6S6TGMPFSMxkJU/5vFxwhKV7
	 A7i3NnR5OpTTQ7uAxfAycskKRBVr9y/ZGVnXniwkt8ZUswrADsJ4NlW+rMOyAu2Z7ZLos
	 7r2r8Hcx/sZBEfRTc47Yp3MaUvNzA/uRxRAPYGdrGNbJWBvy/wzj6B4BIwp8163Xh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8wQhCh9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C37D606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 23:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8wQhCh9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FBE1F000D9;
	Sat, 19 Dec 2026 23:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724648;
	bh=PucePvHHFcZpXWu70zOvS5mnQ7ZVeigBrYpktcmRRa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z8wQhCh9IzPdApFuEyQsWNvkz/wdBNiZbgCnMt++l9wHOMOKL+tBI8/ZXNIVNxkYh
	 D4JCm3UlAtIrj3I2n3do9cnscFrDYVx7TcC2wCsQqWcyxQ2SJUZu7JbzsXLmCLAEEd
	 +Ho0twfI73G/V2CXrQjqu2bYAfCEoFvKKsbeGyiEBcpWYJpLDZ0v2/o2LZ2JaD7Hkc
	 QXhxTwF0PkcZGJNRlmWZTpNCKaZhAd+ZRD2yV7GQEMGiJIGJ1vszsWyKybSLCPLNso
	 sEIqXLACLGvxuL7BEI/rNtLn1xUVBpRj0ceZ2wPX0wp4m/YUsk6PBdLpPxPuc9dTK5
	 hTK67iffPvDIA==
Message-ID: <sashiko-outbox-279939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2/dlm: fix lock order inversion in
 dlm_reset_mleres_owner()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261219235049.3714362-1-sashal@kernel.org>
References: <20261219235049.3714362-1-sashal@kernel.org>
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
Date: Sat, 19 Dec 2026 23:57:28 +0000

> dlm_clean_master_list() calls dlm_reset_mleres_owner() with
> dlm->master_lock held, and the __dlm_lookup_lockres() there takes
> res->spinlock to test DLM_LOCK_RES_DROPPING_REF. The documented order,
> which dlm_master_request_handler() follows, is res->spinlock before
> dlm->master_lock. When a node dies during a lockres migration, lockdep on
> a node that holds the lockres can report a circular dependency, and then
> turns itself off:
>=20
>   WARNING: possible circular locking dependency detected
>   o2hb-hb8/377 is trying to acquire lock:
>   (&res->spinlock){+.+.}-{3:3}, at: __dlm_lookup_lockres+0xb7/0x150
>   but task is already holding lock:
>   (&dlm->master_lock){+.+.}-{3:3}, at: dlm_clean_master_list+0x10a/0xbf0
>=20
> Look the lockres up with __dlm_lookup_lockres_full(), which takes no
> lockres lock, and test DLM_LOCK_RES_DROPPING_REF after dropping
> dlm->master_lock. As before, a lockres with that flag set counts as not
> found and the walk goes on. Update the comment in
> dlm_clean_master_list(), which said that the walk restarts whenever a
> lockres is found.
>=20
> Found with slockdep.
>=20
> Fixes: ba2bf2185121 ("ocfs2_dlm: fix cluster-wide refcounting of lock res=
ources")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219235049.3714=
362-1-sashal@kernel.org?part=3D1
