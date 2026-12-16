Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452708;
	b=tIjK8H0r9giZbVKo1ZAvot2vqPB7kPRamTr525Zs7h+hc9VkE8dePUk3+3B//Zj+4vLo
	 d6tIb56PJJHiciIfLMJ5rhfNefMs+3dVHWb3STayVEjl/8ZyVvxBlPThJsbZDOzgfHaO9
	 Kdr0Snz82rHJEe/kB/yKXkqeMa6W0q7t3EtbN2SkMIZz2WjwGDR7e8TWF3lkttuxdwDlO
	 MgxEAeKCkv0bs7DuQ4t9D4Q9Ymm5EpKqfnPYintQuhhlLGxL0rcoNDMy7/JpP0kV1eU1u
	 I/H+KYuRewsZL3ykennirFZGzanthqrAyHYcVOOcovw1HVgx4ALXgHqRQ1uEVYqWPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FZOjMxxVKcCVMNO30HOoq4vy70vrgxZa/sV4C9l56HI=;
	b=5kLt+vLsQxlgmwRZ09b5ApKpXh6RPLIU0dis+7YBfoLVeGEx7gJB+i3LZ0rXcsxxL0zZ
	 byHTBgyv+qMJwyY8xFmIl9Wfn7Uu4kMzrLRK5BBOe9n/h8Bu+13tEugAot54o+YOYutT0
	 3vdc+eOgW8yFj2/WFaCj3scgV2xPL1u8KaKErC9Bhd7X7SNstHA0FLVC6vGZuw/9je9bD
	 Is0vOzF/JC/5t6xFtuB3BZBZ1tHH4zReqM7SJFucEPGm+Ln1Gc6vFUHMXj6duug6LjWzC
	 Cvvx0Rl1oYRceSVI+fZqXEQLoyFSEmIbGfRa4pzWlAaNQFYS6RNBCTnYTg4OCH/APXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8zhdgHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B70606A68C
	for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 20:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8zhdgHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7971F00936;
	Wed, 16 Dec 2026 20:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452707;
	bh=FZOjMxxVKcCVMNO30HOoq4vy70vrgxZa/sV4C9l56HI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8zhdgHdNQQNnMcxY1032vWh9WAA1OVRUwWjLMiN3MoAyUIT/Z3+SVZc1lveyNCIa
	 HgfDM0qkSYDrVcR+YVIW1SrbQzerNicNSw+YBcD3VJrBNVNy+X3ODPMAA6Sh9ahbBu
	 EkNakz4CQkpF3egm5C2brjEL754O85yCHgn2IESi6CR+BRu5O8qEgNpVAjoEwEX3tn
	 5vB+A2IBTtnbgybwff04/2FGkfHZO3eoW3lWOJWdK1LYk/nU77PIN4PywwRJojerZ0
	 ycQjc1oeiYvRnWLzOcDVGEC82e+2AvpmvS3Z8cxrl508LCECj0rV8MPZL50VEPkOAJ
	 ulKTjX1uKZKlg==
Message-ID: <sashiko-outbox-273818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: use the on-disk size of an ACL entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
References: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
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
Date: Wed, 16 Dec 2026 20:25:07 +0000

> ocfs2_acl_from_xattr() and ocfs2_acl_to_xattr() use sizeof(struct
> posix_acl_entry) for the entries in the xattr, but that's the in-memory
> struct.  It only works because both are 8 bytes, and breaks if somebody
> makes kuid_t bigger.
>=20
> Use struct ocfs2_acl_entry instead.  No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ocfs2-a=
cl-size-v1-1-e80723f82779@bacik.io?part=3D1
