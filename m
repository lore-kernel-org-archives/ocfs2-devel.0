Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511418;
	b=iMXsGhYUpM+FeleHHPaQaGCk1hhiQSsm04HlRTuTM85ZtMGUwgqrQcfbV9GhByHjCrA3
	 CegO5/VmCHz0vd5/1xmvEPQrvH9kdVwa4AN89hNCae/+R5k0fNGzY388lhskPVotrKutR
	 OixigdpJJ34sJUyOORaHExpzDDLMYBMv8y1/e7afKBvHbUCc1y3xoHhymrJjaGJcWk4oi
	 n+c0CuIblrstQnx0Vo5Rce8R0ZIMbREonbkNU+G5QmiaSua1zYBVzp58emRzX/ecqEX4F
	 /A0SBtZgvzg5ZdsQ5PcVorAV/OR2Acz2qQMTTKFps8b9RiIJaoRIeVFVB6qZngkAxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eqci3v8n2P68ecIApYtrtWyPiqxbWnEvKwcvv3BQjdc=;
	b=D//6q4D4EMX4I2qJbsqk3dbVpwl+z5qG6EmwyTbNt7o6S9WESY3yXRDcl0reRWzkr2Qu
	 YQYBmrQXkC4rtmpTFUjNTUd4gcBuMibuvLhZVdDg5zXfEVM3sKZ7uFpgD7nA2kg6FMbAp
	 jxe0Xjq2BZNh+Av4yhScGqimMEdeHSQt5Ruogw7RZqX7l7Kz0YPa9RaAwRhCDYFIgww8r
	 pz3/xHfnLcGwz83KSsuGvQhDhihFlsg3M9nNmHnAJbwozaO38AjrFX+wHUU0svf36r1fs
	 RiyUpzZkMKr3LaTsOJf9hN+FChNshnoEuaLyXTDGnvrdguO1eTklJFIb/TyVESebvOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSZORkZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13105606A31F
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 02:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSZORkZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AECFF1F000D9;
	Tue, 29 Dec 2026 02:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511417;
	bh=eqci3v8n2P68ecIApYtrtWyPiqxbWnEvKwcvv3BQjdc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eSZORkZdF3CqR0xlRJmaUiHaffTUwUsRDTyVXgQBJaSCa8BlE6jqQWmKPgTdCgnbX
	 VdkToIzfoVbMqk6xMGfsxqbEgxmiO8SsPW5f3Dx4WQWhUC+SyYF85kPo1U/Xg6/jST
	 9gUNSMJeaPRyw8MKL939OdazYWwvYf7Fu0fr1Mpyky6xkX97ctqLuGFrq+Fa4CUl0k
	 Ioovtzkx9eFrMAoC1LkqhBNNKyQ3OqLK3P0VquB99wzouAWrzl/JewsaxJrUNu1KFj
	 lXZ8z+jdVVb0ewCVwfcXPCfxiLR7rKFqcJpC5pEl5UCph+Sb5N/hZYocJ9eCd2/rsh
	 bXdxdOBMOhNpA==
Message-ID: <sashiko-outbox-291086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] ocfs2: skip reclaim for discontiguous
 suballocator groups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Latman" <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev
Cc: "Mark Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph
 Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261229021813.506729-1-mlatman@gmail.com>
References: <20261229021813.506729-1-mlatman@gmail.com>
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
Date: Tue, 29 Dec 2026 02:30:17 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021813.5067=
29-1-mlatman@gmail.com
