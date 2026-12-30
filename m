Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614546;
	b=y4aajBUD1mzvodmIfQPyBPX/8hy8xDq+9icW0ZW9xGeY2xwaQnE621X8RF1yFZfmeaPh
	 mb6PhiJ/ozI3YmicYhXwbKK86eJSbhcpfyvibcxC+dC+63ahzCNOIzFmwx994oZqr/VGV
	 HVEfyDUbPZpJH44efjGhU40lg6AobCJx5p5qaLQTUGG1O/HHlPC2X6ADYcRBXgzuvydC+
	 j3eHW3Yo880YKjRM3tSZmmVIOpUOa5PnlFj7p3MJtYiJ6/QrSbVLauSBEBD2GIXqVJBUn
	 RBKGeOuLk7awkyZz5r7ARrnhBg/kI444AniscQ8ArEBWt0Y+WJojAdregdf5OHD8v1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oVPyh/216ww6h95DhxSIJylgr29ansh18VJlUq5Iwe8=;
	b=igLbXx14thO5gafrIHEMvIEotHdxXIcF8x4f9PILKdG1jVzJVAGIJhrg1icWaYBTa4y7
	 +xyNJz0nVnTo9Baf83aUza/0geAgaLawXkJVppfmJdeZ2x9QfnfRdRCQcs6XE1NAbFv0M
	 qj2ItRSNOH8uUwOMM/LHdHxGpSwO5jt/uaQaxJo/5M/2ciehJTCmOo57+E5KCmVpcaTQ4
	 F+RItGsEHCiBkDSUYpoJy0jGnOw+wwjSsFYRfQSMN6WeMLBVaERs2uiM8YWksxpkWXnSi
	 SrjaioXw15gzJOED/eOuWSFAO6/w0KWcNMpqETpkjDOpumH92Rm5EsbwyDaH0ZOzdBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZZC5QfH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A03606A31F
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 07:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZZC5QfH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C201F000D9;
	Wed, 30 Dec 2026 07:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614546;
	bh=oVPyh/216ww6h95DhxSIJylgr29ansh18VJlUq5Iwe8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZZC5QfH4ZysNJN6Db00VYuDJ1TNrxLBEfxC4aTJkyIW+LxNKelNZzpHGesiw1N/i
	 ZQZ3rbfEiYZZIK7oLlwSLkS6EibLBsPcSMqX9GrxtU+fhjTcXBEiQq5lcWk1pDfzjw
	 w7E3n2JzcFNA3ffjSqao6u3XsMXwCn+QVYHytJZ2Wjk9yyodNAJhwk/nQPEPFnFTli
	 O1gQn2f5HMW/rSIJi2gFD6l50h7rc1NvTK/m+sf6+ay/BOM4G3dj9+z8xF5u2BdAov
	 IYNEUe1HaiTc/htMHr/a4Wc6M0GgsZtrwdjtA1n5ZdVs4SMFG23o9j3aoxWvBGlo2q
	 TPeMaoPkb7oVQ==
Message-ID: <sashiko-outbox-292411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ocfs2/cluster: free default configfs groups on
 release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heming Zhao" <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261230070347.10241-1-heming.zhao@suse.com>
References: <20261230070347.10241-1-heming.zhao@suse.com>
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
Date: Wed, 30 Dec 2026 07:09:05 +0000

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
> To fix this, Add release callbacks for o2hb_heartbeat_group_type and
> o2nm_node_group_type, so both default groups are freed when their
> config_item reference count drops to zero. Also initialise the node
> group before linking it as a default group, so the item is fully set
> up before it becomes reachable.
>=20
> Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem=
")
> Assisted-by: Gemini
> Reported-by: syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D9920ce8b8f9a33afffaa
> Signed-off-by: Heming Zhao <heming.zhao@suse.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230070347.1024=
1-1-heming.zhao@suse.com?part=3D1
