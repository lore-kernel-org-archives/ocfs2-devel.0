Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686853;
	b=p09tUa+Y9KteRFPUhiHQCtkQlccFadjKlR/oStYBMxYALN6O3rUhQxEjLusqVWFeaUW7
	 wnSu+CD98Gjb1vQ+06iffQLwYxr+j2FrpbF5uy0nu/CjBThS3ElaneIadTwDrJF0jE3y7
	 Ek0H50/qwOPO7mLjrFSwc+5Z8ugPgrlXtNVxg+5tTFR8JzDR34HxqTlwm0hcuEKkTqNDT
	 GbTUD7uMdRfQFhQ0u1BAdR6+r4p5eSnaofBerVSpIoAtZXezUzRcfeKtYYu1G9ksidMx5
	 T9gptYu3E7RhQ/SZP0lSShySB4qnukA6wQhwyfkOVFeywKy0egn63bVy0GfAnFqwRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K+y8YVgX4N9E2t1bP6CzGgCUIVBDfJbT+AGLlo403cw=;
	b=F4Izic4fYFXzSUs+6aIhyKssGOpLvxVI8u6y2zv7UDm0rIACqCGY4aSp7pPzZi7qtHkm
	 EoKKHtnOhcFGqhHXwEtVkzOLNhwgXi3umpeL/IqNmi/n6JZcJ6gOLiLU73MdPTgVHRrtT
	 /8kWDBh4snoEBa8gnOrQBB8XHdqEiFuxlsHEfpVsiKug+hzAMXndKkTTA/Kgvi2fdqO1H
	 lk4cmlexje+a+O62E/GbmO6O8NnbBMN9wYxtGqGIwow4Do7bXDmj/IRM0kIOwcza3Bvky
	 gf5VToseqQM6KWA/SXGEYeLMEAxi6pEZYLENdPAkHABeCHgFXFXKlTnNAKLeeneHesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmHQ5D63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763DE606A31F
	for <ocfs2-devel@lists.linux.dev>; Thu, 31 Dec 2026 03:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmHQ5D63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C5231F000DB;
	Thu, 31 Dec 2026 03:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798686853;
	bh=K+y8YVgX4N9E2t1bP6CzGgCUIVBDfJbT+AGLlo403cw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cmHQ5D637PNTPi39GOlaWA8kGM86slfgG7FA9tuQMZ70QPp09fHw+/7XGWp2Y71yR
	 frxyQnswTJFgTjBWaiqxJZiWcTxQ4PYCV+y80HtSVrnV9eZC+uhmy/kXEQZKiyKhco
	 hr1wDTJ3AOJg880kK+re9IUVQ6vDPwaJ0P5Wm77UbSJxPmog4xJrePYffWNG29GqHR
	 uqH9HZT6nDmzEDxBmwuxZjUZRaXxcrRDscM9VeRnrNgOpOn90+Z5tXXhHjr8BdkHJk
	 sqUq9FUaWjtfjQ81ZY47IrXj7JwyX0kzULGKwzGhw9iG76fpza1vgqJy8YrrLUVz3g
	 He5q8fG82Te0Q==
Message-ID: <sashiko-outbox-293520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ocfs2: don't retry an indexed xattr set after value
 growth failed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261231030116.1879066-1-joseph.qi@linux.alibaba.com>
References: <20261231030116.1879066-1-joseph.qi@linux.alibaba.com>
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
Date: Thu, 31 Dec 2026 03:14:12 +0000

> ocfs2_xa_prepare_entry() sets ctxt->set_abort when it cannot grow an
> external xattr value, so that the caller does not try the set again with
> an allocation context that has already been partly consumed.
> ocfs2_xattr_block_set() and __ocfs2_xattr_set_handle() honour the flag,
> but the two indexed helpers only test for -ENOSPC and retry anyway.
>=20
> The first attempt can legitimately claim some clusters and then fail.
> ocfs2_reserve_suballoc_bits() validates the reservation against the
> allocator's i_total - i_used, while each candidate bit is also filtered
> through ocfs2_test_bg_bit_allocatable(), which rejects bits still present
> in jbd2's b_committed_data.  With min_bits of 1 a short claim is allowed,
> so on a nearly full filesystem the value growth claims part of what it
> asked for and then returns -ENOSPC.  ac_bits_given is never rolled back,
> and ocfs2_xa_cleanup_value_truncate() deliberately leaves the claimed
> clusters alone.
> [ ... ]
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Closes: https://lore.kernel.org/ocfs2-devel/20261230155512.2852332-1-cucd=
ylandeng@gmail.com/
> Fixes: 5f5261acb059 ("ocfs2: Don't retry xattr set in case value extensio=
n fails.")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231030116.1879=
066-1-joseph.qi@linux.alibaba.com?part=3D1
