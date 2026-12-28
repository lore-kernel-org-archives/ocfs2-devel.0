Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457295;
	b=HC/tlJcTBMR7V/NBAoOYXaw9j5T/dKRDQQJRvigj9P+UWqA+Yi0oQlJHDTo3nA4shthD
	 Gee03e0vMRwebKgMOmBzDlkTJ8gxinxqZ00PR0Ztpev81MDEaAGF3Zt0taqWK4h/OLP9B
	 yyq6g+s02yCD99DoF/8L2RCq0S00zx4EfL2h5Sk9cLOA8OI310jfde5h562avqCEwyhn+
	 TeI8G/Ear9edWcFiKhKIgquQl5tn/WePUUSGSBqI6K3IKtUqZrvQ8UTniM3IACWEExxOl
	 kFICCk7XYPWJc+kRR3XWwEYUfTBO7GqdBZZ0Tc9L6vi7XrjZHwOpyjIQ/0Dd9x+vIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RNqS8Bw7VLhHZn6k6TcX8V8Zqf8drugU06BSJ+6qjo4=;
	b=DZ3BHX1KP3XFpOpLejUXcI1AKtzg8/S1+09sjng2sJQp43GFXg1rU5klYnDEjeCyBKib
	 HfpAA3eeZ1i8bNe6IYSnhQ1SQ5dxrbXmkUoPYjjIA/fTr5Bi63Ht3JKAqjAuHrQfW1WXb
	 psS8tO0QDueSUpwwwxyvNWPQAzRucuW4/5Gpr9oj8jRD/o3cCsCDL/eancKxHMdUGOFRf
	 bbDiyqibZifK833WoNapSWo6SjCdyQ7M1X+IqJD9eBcyxbErVKjtQq87P/BgLwkNdlARo
	 luqaor5NI6TR2217F/wgyE7sguqECKb0KHRoFFGNJCe4pUtiirrtvpb0A0+gSTEz0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHJ05zFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDE3606A31F
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 11:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHJ05zFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE7E1F000D9;
	Mon, 28 Dec 2026 11:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457295;
	bh=RNqS8Bw7VLhHZn6k6TcX8V8Zqf8drugU06BSJ+6qjo4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dHJ05zFo7oW9aGve4ineRkuAvKKt25JAW4g/yjqj1GBfzunAq4lbOTlNQBsd/5Tdl
	 WrltjSO7qJ+f3a+Idb/6JaQKTHzoJL9ChvXwpsEBo8EvVFYy7V1KT66wyzy7++Pv3N
	 ABzZmNHJXpR65AQEPaTVv4Twp2iE/CeDxsmtn/YVh2NKLhIY0iX9+4/KF62CvZsEPV
	 jWz3lGOT9ljpl+a0k2WYcez1JanFCOiMQyEJPQvk9kHrC1Fiv59bnL4w7+s+v763Mv
	 Njlha/tA5LEfWxmMKh9QW6CZ8B2I23UowDHuj2eK6S9hgtMTqmOlv+UXW78bsqRhQo
	 NKDxFifkvExdw==
Message-ID: <sashiko-outbox-290306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: fix inline xattr space accounting for fast
 symlinks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261228111412.3681598-1-joseph.qi@linux.alibaba.com>
References: <20261228111412.3681598-1-joseph.qi@linux.alibaba.com>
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
Date: Mon, 28 Dec 2026 11:28:14 +0000

> A fast symlink stores its target in id2.i_symlink, which is the same
> inline area that inline xattrs use, and it stores the terminating NUL as
> well.  The target therefore occupies i_size + 1 bytes, but
> ocfs2_xattr_has_space_inline() computes the free space as
> ocfs2_fast_symlink_chars() - i_size, one byte too many.
>=20
> With 4096-byte blocks and the default 256-byte s_xattr_inline_size,
> ocfs2_fast_symlink_chars() is 3904 and the inline xattr header starts at
> dinode offset 3840.  For a 3648-byte target ocfs2_symlink() copies 3649
> bytes, so the NUL lands exactly on 3840, yet the free space is computed
> as 256 and inline xattrs are still allowed.  ocfs2_xattr_ibody_init()
> shrinks nothing for a fast symlink, so writing the first entry sets
> xh_count, whose low byte overwrites the NUL.  After a remount
> ocfs2_dinode_has_unterminated_fast_symlink() then rejects the inode:
>=20
> [ ... ]
> Closes: https://lore.kernel.org/ocfs2-devel/20261226064408.564922-1-cucdy=
landeng@gmail.com/
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Fixes: 534eadddc1de ("ocfs2: add ocfs2_init_security in during file creat=
e")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228111412.3681=
598-1-joseph.qi@linux.alibaba.com?part=3D1
