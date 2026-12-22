Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936207;
	b=U4SXCcezxMBgQU9l1FeOomUYkmx6D4w0MEpJXp29s4P0FpQHNscp8F4Fiqmx75STtg8X
	 CCVCkIZsQWf3pADJrMzohcuOmhql9tyx2cqYLprgO40IBqN74tR04JNKV9g3hnR4jjunY
	 1l948zOhysNY4GXK6GADAoTQqKxV05quV1vvKojpx8JO6MKmjTOTbH4zTRnBzyer8zMy1
	 7bN5htBcvwTTlVBm+uS2YXBAM4xoJA4vtW+Gm0BpamSpiPv8i9sEtzgq/jCQ+z8Vj73eT
	 TLgLMkY1nQ6QRme+JE0dH+RKff7hTAvkUNad/8DFLRYAsKMh3WxsIsoBELbbZb3047g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=im7PPAM8ikI1MsQgfvC6uDg5ElYbRyG1ZFwbfYHO0UE=;
	b=ZvO/MlM/5TNjnN9lN4c6p4uvzqob84UnB8d+MkHRk8IyRF0o1DFIRmhfR2xDRgVemP+/
	 CLnvBpcPkR/44mz3IL0JIpgwYgbbVDtP8//cYrqkV3iVd2shznKTCcwV2LTNHCMtElkIx
	 HTpLbjWlb8800YgW1WLArxu1eSDuXYZz08dhS3c2oJWgct/om5thKLmslpYDhB1/zecvz
	 4zdR1Yu1oBlRCuik69vfnvR5kEoh8aAOiizBqv+5P9tFsTxiui8NkBrx+BkyJ2QEDemnq
	 H2W8cOli1/76jP/ibv9YkXvrAy3SUlTcttDMwOhp0LMKFpZmi5TkX948//07509KJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu8PqEJS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFBB606A333
	for <ocfs2-devel@lists.linux.dev>; Tue, 22 Dec 2026 10:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu8PqEJS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7521F000D9;
	Tue, 22 Dec 2026 10:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936207;
	bh=im7PPAM8ikI1MsQgfvC6uDg5ElYbRyG1ZFwbfYHO0UE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lu8PqEJSzZ50h0Fx0uRauL19jDraTRC2n/GqbST0DO2K4yH8nUJBIxBiDen7uFnvn
	 6r22b1Cdl3JYm5E0AAXWW0VIpg8TfUP32rE+iv+bpW1+7r7IydsI/+qlu/fHBPWcKj
	 A0qa/YMkYsVJDGydoDcEoHvjoGPKu/hJA8f6MbWNVT73ePgpLyLMZM8ECEpdmsfrjq
	 T2O6bQjixFAA9xS/cM1uqPK4OjJ9oxSnOR8KDF0tMDJpDEjIx5scOj8aTjdYxGxs/5
	 ct0dPNK2K8EBouBc/gEVORUjb9Da2Vzu0XNbXaY4385HVqFsY301lswwMiU2A4KyXp
	 9VPGvwpocLPjg==
Message-ID: <sashiko-outbox-284162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2/dlm: do not grant a new lock twice when its
 master dies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261222103019.2405322-1-sashal@kernel.org>
References: <20261222103019.2405322-1-sashal@kernel.org>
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
Date: Tue, 22 Dec 2026 10:43:26 +0000

> When the master of an o2dlm lock resource dies right after granting a
> new lock to another node, that node can get two ASTs for one dlmlock()
> call. ocfs2_dlmfs then hits the BUG in user_ast() and ocfs2 can hit the
> BUG() in ocfs2_locking_ast(), so the surviving node oopses as well.
>=20
> The master queues the AST of a lock it grants at once before it sends
> the CREATE reply, and the two are sent by different threads, so the AST
> can arrive first. If the master then dies before the reply goes out,
> dlm_proxy_ast_handler() has already moved the lock to the granted list
> and runs the AST, but dlmlock_remote() sees the request fail, takes the
> lock off the granted list and dlmlock() retries, so the new master can
> grant it again. If recovery scans the lock before dlmlock_remote() gets
> to it, it hits the BUG_ON() in dlm_move_lockres_to_recovery_list()
> instead.
>=20
> Treat such a lock as granted: recovery keeps it on the granted list, and
> dlmlock_remote() keeps it when the reply was lost or recovery kept it.
>=20
>  (dlm-d8,388,0):user_ast:132 ERROR: Lockres h0_17, requested ivmode. flag=
s 0x1
>  kernel BUG at fs/ocfs2/dlmfs/userdlm.c:132!
>  RIP: 0010:user_ast+0x4fb/0x500
>  Call Trace:
>   dlm_do_local_ast+0x2dc/0x440
>   dlm_thread+0x2ec1/0x3910
>   kthread+0x31b/0x3f0
>=20
> Found while reviewing a fix for a report from slockdep.
>=20
> Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem=
")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222103019.2405=
322-1-sashal@kernel.org?part=3D1
