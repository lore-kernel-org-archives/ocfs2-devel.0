Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603076;
	b=IxKKOUaxY9VnWRCmJZiy2DtWVX9nGUvIB0YUsYRdUHVxBBl/kdQTYbn8OrPO71CEdG2b
	 KyVmQWd8k4ME9hg55iDiX2EIoXM1wAdaWXVzodIx3/QW/p60hgK+UbRGH8ubTPvD4xBLi
	 3QJiWRb4Ad57dxae91KUR5MIgkte+T0RHAp4McscnJqAaCdrku+zYgEcVReZsSIz+00/n
	 wmC1hUfX8fv8fW/v/mXyv6zssaGkSdyi3j7GKXINwQ8f9alm4LXv/IL3EuLuSseLxMEOT
	 1xG5sQ6G/k72MuJPFEBAXblJmaRBXY/r5/reC7XOBGY2w9WQURdNeJgucCh2sfLsVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FNJIRwpi6cOjsAPM6OMobKUp5XNUuL8U6q40MlEW4wA=;
	b=d/VGjnFmo6amjisKKAF/E20zXvmyAhOg/+6EqDeA0vc786hNomvApXn2EZmRPXN+Vxee
	 SaaCU/1zl/3Q4pCoghHa6RQxgw6B47uC1/byYVFtOGAY26fsq4qc3pAhOd+R15wY06ngg
	 PpyqwyN2zQujYlZvJWkJY9DCg830vikhmVplIlu/UhboC9Gm8grXs2wPSEQ0kQbwCU3uR
	 FHvqiDkHk5CegzU86UQj53KEYkkicCU4LzbNFQM//shzwpdVkLd+XfDFwms7naFzGjv2U
	 +OJnyaWJzABKMlNSQJQVZHQFV5kYX7Bt7qTZYuWERvwFQNgrvLhjyl5VKThwxSLWtsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HjoHM/PZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BDB606A31F
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 03:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjoHM/PZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D089A1F000DA;
	Wed, 30 Dec 2026 03:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798603076;
	bh=FNJIRwpi6cOjsAPM6OMobKUp5XNUuL8U6q40MlEW4wA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HjoHM/PZPYjCq5tBvd5Doyb3WtSo08JilRk6Wusoe9bG6I/D2oYW2Jij5Y5pE2YHv
	 sdP9QBNrdfOldPseXnKGHf7Xmah7TKCN8VPJwJxZAxD/bB9pGfRqtiIPsBx50HaXFo
	 7DUqdtDHBh+/7dEHoZTBmG/F/UMDc3fBM1wmLn1NsTZ4lcCJHEtSHIYx4VfFqpTPVY
	 fopuBDvh+mV2gD0Nif2FMllvA/5KMO6KPoHqsPpoywjo5WFLwpua1Wod1xbYsXmrAB
	 5HYX+v9cCUEmee0tKeu/8c5V0pbHDiPO6I0BbuyEKWJBfkrK8ghUzkM4FOdBcw+iPY
	 klAfAK/rKvF+g==
Message-ID: <sashiko-outbox-292285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2/cluster: free default configfs groups on release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heming Zhao" <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261230035246.8183-1-heming.zhao@suse.com>
References: <20261230035246.8183-1-heming.zhao@suse.com>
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
Date: Wed, 30 Dec 2026 03:57:55 +0000

> When a cluster directory is created in configfs,
> o2nm_cluster_group_make_group() dynamically allocates both a struct
> o2nm_node_group and a struct o2hb_heartbeat_group (via o2hb_alloc_hb_set(=
))
> and attaches them as default subgroups of cluster->cl_group. When the
> cluster directory is removed, or when configfs_mkdir() unwinds after
> link_group(), o2nm_cluster_group_drop_item() calls
> configfs_remove_default_groups() to drop the default groups' references.
> However, neither o2hb_heartbeat_group_type nor o2nm_node_group_type defin=
es
> ct_item_ops with a release callback, so config_item_cleanup() clears
> ci_name and returns without freeing either object. As a result, both
> allocations are leaked on cluster teardown, triggering kmemleak reports of
> unreferenced objects allocated in o2hb_alloc_hb_set() via
> o2nm_cluster_group_make_group().
>=20
> Add static const struct configfs_item_operations tables with release
> [ ... ]
> Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem=
")
> Assisted-by: Gemini
> Reported-by: syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D9920ce8b8f9a33afffaa
> Signed-off-by: Heming Zhao <heming.zhao@suse.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230035246.8183=
-1-heming.zhao@suse.com?part=3D1
