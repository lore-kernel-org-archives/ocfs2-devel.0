Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157594;
	b=j/6K+Ul5z8D9yrr17B9gBCFX1bW6zmi89O/paxiTO6ptbC6NiTz3zFqgrSRuSpfpcguk
	 BLsXGMSRh46n6AUPrvp7o37mCYbESoBdxRMkFmbEAUW7O14RS80n3ybbHxRc9S20jbEMx
	 +xWGDkN8EK+WWAQnqb/C88laMJD1dsrC0He62cVvGFs9vaDg9d2+WkFBzBg2qi6/PZr1I
	 9c1uij8qxPzMEK/nGCvbWDHcZIibz8cmG3wxmVs8J0VEavnm3sObxGnE8kUdzsKYyGmmF
	 3nBtEqNPgZOlaDfDjC4lBIEbcpihvYnEYqOTfv63kn9upHDMg1aEdFXBtAhD1I6W33Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SNVm+FahpV+9QBcAacBYZfFPE9SZ9BL5944SkESlM0I=;
	b=JGGnTFbzDQ7uRomWUjf3+b5kkUxE3tgDd10sR1o82J/WBoCSzDOV/OQr2/dpArelWRvj
	 XjJOq1JlLkGOAdlYirTNtuU30xtAykZnBOQOPsqqpZ2SdVISaw4+PrSEx7FRBzU422wtr
	 B+8mNyC5yxuUFIFdGcLHSG4cjNXupkY/6zlT6WzTa8WMbKTTa6WzDtCNlRtAzpts28L75
	 M4gEN1I2Y3BzomLFdUyF9O2DeeMcrGq7eZeZU87qLlRm4gveek4faTGEj6XfTK0tAdGW4
	 juzI7g7Ge6rUTi3tlGC7NgRAnXZoNNZrW5kQxScvbXDtQcehWVrm9tK7ImenPul/27g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyuNOBFy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F128A606A31A
	for <ocfs2-devel@lists.linux.dev>; Fri, 25 Dec 2026 00:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyuNOBFy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9929F1F000D9;
	Fri, 25 Dec 2026 00:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157593;
	bh=SNVm+FahpV+9QBcAacBYZfFPE9SZ9BL5944SkESlM0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KyuNOBFyLYgZ2Bf8F90mHr3zOiMKXcUHdM3EYxkmn22bqSeYwBtCDim6QPDefBwsT
	 2oYLcEApSRNBLdaCOx5cOAeZAse6kuC8+CJG4xMXZl7jy7xQzrUoAae6QY2mi9Apvu
	 IQLRLiHts1tarrEw2TbDHa/IV7Wig1AeBB/te2Q7JrQ1HCSHERn1eduySEWN5nmSEp
	 XhcJdU3DALS0q7NPyXKEgsNfVHQHeFKNFxdrWfOrIw6LZWifkVnnTWLgfSsVeBvKUZ
	 HETU6qUGbNZpByiyMhURxnfH0Vbzrvvtw6+X0H3JX+7LhdplBpvkdBnEJS7wiAqezW
	 oOf2C7CwajQ8Q==
Message-ID: <sashiko-outbox-287770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: return an error for invalid migration flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261224234545.2358155-1-shawnq1@163.com>
References: <20261224234545.2358155-1-shawnq1@163.com>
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
Date: Fri, 25 Dec 2026 00:13:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ocfs2: Fixes trailer subject mismatch for commit 6714d8e86bf4
--

commit 8cb8d36bb891c6a7eebfe1dd97a116c93079624e
Author: Shawn Shao <shawnq1@163.com>

> ocfs2: return an error for invalid migration flags
>
> dlm_mig_lockres_handler() uses BUG_ON() when a migration message
> has neither the recovery nor migration flag, and when an unknown master is
> not marked for recovery. Invalid cluster messages must not crash the kern=
el.
>
> Return -EINVAL for these malformed flag combinations and release the DLM
> reference before returning.
>
> Fixes: 6714d8e86bf4 ("OCFS2: The Second Oracle Cluster Filesystem")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
The Fixes: tag omits the leading "[PATCH] " prefix from the commit
subject.  Should this be:

  Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224234545.2358=
155-1-shawnq1@163.com?part=3D1
