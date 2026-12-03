Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305693;
	b=ovX5KaMt/1JIdDRBakO90sHZMxBPk8xXQ3VjPe8FboxGq0a6iJEMbLeo04RltVJ9YRmR
	 jrPGOtwmEkdnx6Z9Woe2Y6nUNyrWDp26eWF3gZT2RJp6BkOjjTBhLMIFi+F65gAbE546d
	 +NJjhxpUir1+ZZYRhXb56DyNwgd/Sz+eKEjrHfvwKWVL8vBGpMwaezTnd81q3KDUf7Mtv
	 GBbxemljvw+gbcUNtsmSBX9bPDgZw4Ym/Fy5BElx6FgKXjaGVdJf9mteWbpAcu8zctvLw
	 M9v6M99wm3mV2fiinOMA4txuOZM9COhW16COILSbK9pa4CKhUWeoTZtvuuJsXPJ+TOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tAQ9WnWHnp+x9B4CojeAKkJyGVrcjBIuEfQylsCuzZo=;
	b=kkj/OFTJnRdowEeHbCBTAnY6b1W4XMC5JtpxRozgozZOc0gqrZCVyizUi1ALVA0kenlm
	 CkRQmXRhsTPc9V5zp/X5mwCVHC+PfRAKsBl7qx/KgqnlBn8Pp07/In2AWTBT+T9Uy6jYS
	 +nGf2ycHbBzvJcZM+mlQBb0CHsThWb6Y29r+8HQrN4Q0b4YMZ1Sm6K8g4W6LUJ41vnAIX
	 GVhOADGE242S4LBbpzp1yh7Oa48tWT2yH9dmut+JnGUPZHArnxpZ7kk7pGr1PQDJZPXU8
	 UZIP+Szl5Ujk76jpNsYq3y0qvJAY5HDlWh8XbJEOj9sSJaOV0f/2oNXwQj/cD3rejzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JuDMHSf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECC8606A322;
	Thu,  3 Dec 2026 13:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuDMHSf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD8F1F0089B;
	Thu,  3 Dec 2026 13:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305693;
	bh=tAQ9WnWHnp+x9B4CojeAKkJyGVrcjBIuEfQylsCuzZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JuDMHSf/bfNUyRvequI1zOSG0UjJd0wk6zERwdsqW0DzaguvGel8e3vv3BsOADU68
	 4Bl8Gbg2lvHkHqzUSvG6Zz0b1OFtIqnKVqiI7B1SaBgM26CWoONhhSqSdYtwQ2Kxrd
	 tdzIK7vZK/uEUc4X6HLwGHblgiDqNP3W6WtpJldZX00I7GZxKsZZvSM4upxfJvI8X3
	 9Z9JpLpfGA0txhDQtkh67xPxcBmfyCTXMmPp3ONY/nQEZ8oSx+uMfdffZ1LtmbwUPx
	 uPvIcyaX+ar9cZyiO771IXEBhu8Qp3oHLFKFHw0uWTsNxUBkMffJNvTwR0uYsG+/Ha
	 ctzi8O0oxMUyw==
From: Sasha Levin <sashal@kernel.org>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"hch@lst.de" <hch@lst.de>,
	"axboe@kernel.dk" <axboe@kernel.dk>,
	"joseph.qi@linux.alibaba.com" <joseph.qi@linux.alibaba.com>,
	"heming.zhao@suse.com" <heming.zhao@suse.com>,
	"ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>,
	Nico Schmidt <nico.schmidt@pegaprox.com>
Subject: Re: Request: 38273e7b153d ("direct-io: remove IOCB_NOWAIT support") for 6.1, 6.6, 6.12 and 6.18
Date: Thu,  3 Dec 2026 08:47:44 -0500
Message-ID: <2026-12-03-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a6_KAB8dr0nt5Rr12p7PC4oQGAoMGRbPSMJtzv8LX1g0lNo9wUL4uPv_6TIcs6K3-Rwu494KFDwYk9kSlrd0eNrSmnrfr83BPAsX4hUBoww=@pegaprox.com>
References: <a6_KAB8dr0nt5Rr12p7PC4oQGAoMGRbPSMJtzv8LX1g0lNo9wUL4uPv_6TIcs6K3-Rwu494KFDwYk9kSlrd0eNrSmnrfr83BPAsX4hUBoww=@pegaprox.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> please consider 38273e7b153d ("direct-io: remove IOCB_NOWAIT support")
> for the 6.1, 6.6, 6.12 and 6.18 trees.

Queued for 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
