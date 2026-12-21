Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860422;
	b=z0qLsWpW7DoCN6CHAUcNrN99Ixzf22gk/gM3QeIsrUlqJMqQ3aICVhx5TIN4j9CQ6MMj
	 8P5lpxlxs/3G6bju+dELI9q6xjREz5MLfXOkamym6xorXcMnNng8IAzOCynrMhHALMJrA
	 uq/R+w8Gx/jmff94TgJQ/6VSYxIai7X2kWXx5VxhNxpjzNlqPdsAgMkKUka0146FTWTke
	 MtKX4LBcF5Y0H8nTwV4HMtWy+Gn/Wc49Cob37apBjVSaONebA4/Uy7rGnAqk7csyKMSf4
	 UPz6y2qj+I9aJTMLiad6QQPFSotbhNbvuIwaC24o+NI5QFzvnT6SdK8xif2hXm2SDFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vg9XZ5J8tzHWrhUldZat8LZKSwCbDZuDU4hnK+H9buU=;
	b=YBuVOpjpfI9pEhaVJqus52DD1lln70zXg0ipZU054RFI/Q9oV8g1G4z0+e1Pk3XJ6dCl
	 A4sSkuwu/Zwn7UIOgJ26iXvVIAp0WQks8i6hmMmpPx/Lh6gzQnNnga++g0q//Ia9KAwF9
	 E4RMMhOlLZU6pKCQGwwRAPfq5vDZiSvR+g4H+09K564yrSOYPC5BKN5euTxRHzz3M/i2G
	 AR2/sjH15v4fmoXwxgtNW86sr3k67B1rslrgbqCE81oiwo7YGB6cCnRRFjURvGp7kHB5w
	 WNGu2UFpk29s3WAyqQ2urG6858x+WGO1vse+PkKvb3ltjf2RvoJreoXJ9mHdy5XIidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgHl0Tr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688A7606A685
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgHl0Tr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1643A1F000DA;
	Mon, 21 Dec 2026 13:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860422;
	bh=Vg9XZ5J8tzHWrhUldZat8LZKSwCbDZuDU4hnK+H9buU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TgHl0Tr24x05Y6WskXY6nq14VMP+MvOnGjbSkCgYHYaGJDV/uIMH5rgNMhI2Qtp+R
	 6LqlPypq8xzCMPL7w4Aeo+7WH+A/8MX9jvinH3QirpnVUsPFwGHs47JdiBxPg9FsSD
	 Jgax5sGrCuxtk6eWcx/ZuevCyBmuF6H5Gs64bgvUwNMERRRIYSSwa49me5UooqTDER
	 eOddhkzNL6pLHCyuiHDmmpVS4hV5PIQJmmGrVTt0qxD0gd06eyv+rVtnQW2p41+inx
	 LQxBntC3V5uRbGbbWQJTuXP4sNzpSb65y6rIlpzlNjPdDJlOYOQ93s4e+gTw5hZt9i
	 1BfqGHtaZTVdA==
Message-ID: <sashiko-outbox-281727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ocfs2/dlm: do not leave a BLOCK MLE hashed without
 its reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261221132041.1884170-1-sashal@kernel.org>
References: <20261221132041.1884170-1-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 13:40:21 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ocfs2/dlm: do not leave a BLOCK MLE hashed without i..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221132041.1884=
170-1-sashal@kernel.org
