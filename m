Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763067;
	b=3ePPzdWqhXtPoo0uijldhEspIJ0YwpEXgJveCthQ46k113ujPoIYwXmXto9D/QHVX/NI
	 FbtXAb6nh6S4FO1vThsk/WvW6xT/URSiNMfb/2kGvqVy8FR5ml3YUsVuxoSv2Uzx94tKm
	 +i4qZ/T3hs/c5KzhDf9GU4I4iQR+Dw0Al8XqE3ixm326YpJWj8OMATe18Mr65Dnjv79a8
	 AKr1Ey1LGxJLeb/9svPoTLR7MmNI4qb/5MDW8iRzUx0nlNCbp8f2E57aQx6uGJ4i7LebU
	 dFKo9x36flnzBJbBXzEr/woIDy81U+KooPwWmrA3H9bcH0Uftg4/nuASZUzlbZ3+xkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763067;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=VzOfiK+yD4/80kGDP1ybimgS3nDG6lMWaHZyXuKGH7g=;
	b=Ez+GD9BXE5Ix3NdNzlnikWHngjP8bZv6n7exUprmN1X5rWqqQj4qkv+PB0zlrvzeYyNE
	 Bgb77edkFlwOdBDvOXfWonTyhNCXRuhOXwKasRUMISeff77q/9JkFf4FUUZIuwFe6Xf21
	 /qDLpWowQYz8VdnawugcPyY6jreDFNL7QBo/e5ziiLcMoLASyPwH4zfkoUsBBTE93DBPH
	 qh9edulQop9Z994P7kQCf02GbhQesEwpPpbdXM65vcOsV+l99hxLO4lokDnRFjcMxcDm9
	 uPj8tr9UhksP3H3wlknRCD72gWSphoLEKM8q8eBv0Ys26mat6cyzNw6H4GiBhM/evrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZUVI0By;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61F9606A31D;
	Tue,  8 Dec 2026 20:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZUVI0By
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF891F0092B;
	Tue,  8 Dec 2026 20:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763066;
	bh=VzOfiK+yD4/80kGDP1ybimgS3nDG6lMWaHZyXuKGH7g=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=lZUVI0By9Xd/7MBZRjhLJl7RfWfYUEMcMsPE8iEIGi/hoe9H+nvnInv8ELSPHXP/k
	 Geu4owptc5rEivpL5vEEf5U/BZ04l8uavUKJ7VGBpA0NoZqj+4knf+/O+KeVqzXCBm
	 65P48smoO8RtCMeA4k5feqpFSRHr2KDC34mqZqc9pPEAeGQNSzV+HVLdRUeKzWB9jG
	 AU/wCn/qCYgj7XwpIuWJ/RoG+FufJdPYBtEfDmR98kKShdn1Mp7UqZXzecWW7PMr5p
	 lbnUAy9J7v3W/NEi45khPscm2RTTu/K4VdXK6t2JG0adrVZdJL0ranMKFgncBNTPx1
	 PVlAnLmopzT+w==
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 21:51:03 +0100
Message-Id: <DNFNCK9289MU.V5I2DVDQG9VJ@kernel.org>
Subject: Re: [PATCH] ocfs2: cluster: Dynamically allocate mlog_kset
Cc: "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Ian Rogers"
 <irogers@google.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Heming Zhao" <heming.zhao@suse.com>, "Mark Fasheh" <mark@fasheh.com>,
 "Joel Becker" <jlbec@evilplan.org>, <ocfs2-devel@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
To: "Andrew Morton" <akpm@linux-foundation.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261206172151.3909847-1-irogers@google.com>
 <68b95ae9-0191-414a-a9d2-f118088cec55@linux.alibaba.com>
 <20261208123636.435a551f02f80fea40eab1b5@linux-foundation.org>
In-Reply-To: <20261208123636.435a551f02f80fea40eab1b5@linux-foundation.org>

On Tue Dec 8, 2026 at 9:36 PM CET, Andrew Morton wrote:
> On Mon, 7 Dec 2026 10:25:25 +0800 Joseph Qi <joseph.qi@linux.alibaba.com>=
 wrote:
>
>>=20
>>=20
>>=20
>> Since it depends on commit b8a53320a885 and 45eeed1f8094 in linux-next, =
so
>> I'd prefer you pick it together in driver-core-next.
>
> Works for me.
>
>> Hi Andrew, what's your opinion?
>
> Or I can park it for the next -rc.  It's been there for ever and the
> worst-case effects seem obscure.
>
> I'll come back to this after next -rc1 and it it's not upstreamed yet,
> I'll grab it.

It's not urgent and in a reply to a similar patch [1] I mentioned that it's
probably better to leave it for after -rc1.

So, unless you prefer, I won't pick it through driver-core.

Thanks,
Danilo

[1] https://lore.kernel.org/driver-core/DNDTTLCZAWW6.23A3AE4VWDVI7@kernel.o=
rg/
