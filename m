Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593883;
	b=tH2W+Yi6RlxB+W/P2RjZJQcDM/tD5jAy48TlDiJXTjDTBXr29aWcjf5WuAv+wcg4OeNe
	 pAyURIe06R68xNLlNvYnDoJ0kk0rKyO4REZpZiUsG/KQE6UyF5cWxksp8augbMg1U9KiQ
	 /fealR4VcTtWHW1RPR6oFaZW4KRd8DihLXVVu2KsQem/ddmHCwq+vEEvMmRjwwnmSJOag
	 I04e6lxNGYXpe/qIB/Z+V3qjF+Sm8vItkFndlmDUbI5YnKAOVlRJkaHhuWbi7det/n/lu
	 ZBTUL3s4IhKC4ZvvRz42YqLmYvcT2Y/4bvfy4rboCaOXdwKuc14uw73zG3pvS5bYQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ni5683E5P6hkLb/44tG2AWzjVNYTZXeuT7fljnqiT3Q=;
	b=lbaN/YBQbimiQtjeBWcS6vaeM1L9njcZenDOAmYhI4iXgJ1srolPSfRQaFDiApT2sCoI
	 M78RZoaSV+LmCni4CflZm8dPsJmzcM3HUyjWgBUttLNCAMOHS66VGCvgJLii0cFlA8b8T
	 gXCCog6akax+pFkRvwg1SgKqJwT08AgU4rjdPZGzSsKlfr1Iqbge5SMYjEetjaBB7/eTe
	 172hOkFliHUC+WpF5dckzJ/XsDeRU8N4Cd3kf9VV6eyjMiUFyJeiNtoRKc50bv7xHJN/Q
	 n9wUWelmlL93krltFhg3zPSYIk58/2sosC2ycidGLOWDq/H3KsEkCmEJb7swNo9iVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKA4Nl9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4BC606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 11:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKA4Nl9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ABCF1F000D9;
	Fri, 18 Dec 2026 11:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593882;
	bh=ni5683E5P6hkLb/44tG2AWzjVNYTZXeuT7fljnqiT3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MKA4Nl9xxWwyjRG2jnnIwmFcEy58JrhXmOwfBp7/b4HL+ZdO4CT3cbm5w1WBXwjU/
	 fJo16YZbY3If7CA2O/Hb43vEbe3uPUQGgmPXEa7kws83H/nqIwuLugkiTJ0hIzIABg
	 UDki1LT6hPMsvLBkzAIPSlFTDO14fgic1k0u4e2Qsu1gzMuGPZx2qCx3Tjhhw74n2W
	 uet0ot1s1yipnWghUXgC8GgC1lGVgYkffymyvYfx697pwWgWiZv1YrD3KKDHZnrW+n
	 miFry7Fy+snDtcju+6NOEMjKKj/VU5DlYIsRbNmU0O6Ek3h7h1uf6zZok9SL2ui/xY
	 gZZiJqRaoTRUg==
Message-ID: <sashiko-outbox-277464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ocfs2: synced O_DIRECT writes lost on a node crash
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nico Schmidt" <nico.schmidt@pegaprox.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261218112309.901334-0-nico.schmidt@pegaprox.com>
References: <20261218112309.901334-0-nico.schmidt@pegaprox.com>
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
Date: Fri, 18 Dec 2026 11:38:02 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ocfs2: sync O_DSYNC and O_SYNC direct writes"): 2 potential
  issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218112309.9013=
34-0-nico.schmidt@pegaprox.com
