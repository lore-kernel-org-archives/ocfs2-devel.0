Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579764;
	b=c8I3iycMNWhwMLVZ/jtf2Tsi1+R3BvZSehORAZinMpql74MrUZKe6W9IC+FZdmgTygO3
	 MfOLE9nIbcNpNnY1IqIQkyisfqKDmiYWJcO6BIg/U9KIKhslwYAE2tRTqFzJn6Abj6f3p
	 tkZjAibnP79zCuStZkV6Lccta8Ix/ey89N8Z/YslAaDxonvcY9sRjqfQM0VR64/0sDQ3n
	 53izyR5dgWnyw1qIN+kMuZ8eymPcdmUxFaa158onyOXOnM9cPcf11ZNK5ehAStYtrbkU2
	 EYPbllrPhr2333QNFvzMcW0P5FIohja2tkGvDanyhxGSCTdqcr6xW+sSvjzqSMPhmuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y4q+bfbRx+K2tQm0/zLQshyvvjB6z0l4++qAm6iJy9M=;
	b=N9y+QuPw9TypffwbjVOH4PramDH3G4jRsfT1RZ/rgcRDByHbebqWlQtfy39pVl6xewQW
	 /pJwukhiInWfzEXg0bXBxeQj3olnGWf7VR9+r8y+T8TNys44N6e16Ri4XBLTZeCTL21Ib
	 XCmYZpMsIksdR+Xw/IcXZ2VEjKTVDDhrsxorZTP9l05AsxrvRN/kKmrYo53BlxCgsYI7y
	 95SWasPxQzrJL9O3sB5LTEDAlPlq6fSx4uBL4BLf2N4SNe3T0HYUMiBDGT1GdM8YQ42fi
	 HrE4JhAaiqHdIGwrp8Kw4rWq5jAGd9ZERBul9j3auQHvoQdTpYcZqfF6oXWfMJzJ7+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiI45Fih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464AA606A338
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiI45Fih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E431F000DA;
	Fri, 18 Dec 2026 07:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579763;
	bh=y4q+bfbRx+K2tQm0/zLQshyvvjB6z0l4++qAm6iJy9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CiI45FihoyHBzpfl1yKFPkOvVu9WTHZAyZE3g/nJ6XrrucOC04X0iyIjPUl0OOaKV
	 bzxaYdQwD7QiXPWJQ5LoLzdzyGGiABhGPg4HUxkH+Mn2e5qPiYKxWOb31vHG5CgvLA
	 cpYVzGrlc7+CUioilBhJWv3BQquAP00ZHJXyZRGqpl/ulVLrfqcMJ8S2yq+LmkQ0pj
	 qATp0kVsgJu2DDsjJ/3MBuiY2tT6oXeSJFh17BKqsqBudzi0MjEocBvrCrq0+eUgUO
	 QBWfdRAeyTdkPIy+xz4BHpAeDLMri8JpSEvDqWo/1mYC853udYbhnAjvWlhMEt/xwJ
	 cwOdPH27w948w==
Message-ID: <sashiko-outbox-276939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/12] Sashiko inspired OCFS2 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siddh Raman Pant" <siddh.raman.pant@oracle.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <cover.1797578129.git.siddh.raman.pant@oracle.com>
References: <cover.1797578129.git.siddh.raman.pant@oracle.com>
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
Date: Fri, 18 Dec 2026 07:42:43 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-3 and 5-12: no issues found.
- Patch 4 ("ocfs2: check the layout of cached xattr blocks"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797578129.gi=
t.siddh.raman.pant@oracle.com
