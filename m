Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743147;
	b=iArsU2Dw2+kTF7eTRnD78CeJTCT967lh2Ekxdq9raAfPwPeyW8Q6kLJpwYaZGo8PajAk
	 TAUADWz/NNUbhPkJ1TMANL529L2qRvo+nmCUNT77u0/tiqdQZeStLPXc9gXE9sThxRS2L
	 UpiUa/ADzygz+e6j2mO2HoXgo/yhcvLD49Rg/4/clwr0s0uraejTLfoZuPTfRqo+dI5or
	 dpSD/Stkbb/K9Rj9camJIxmsZtOY/Im0zJrkWpSam1aw4SmUsYBw3vTAH8nTQ5hf3YMU6
	 G1NS78sv4pOjnqAURP8m9B9Qm1hh1FpakBYnC82crQpGS4o39gjkDJFOzbuovlhCMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743147;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=krW+VAMgjekKvPh/IiPS7iahdv1t0E110RCdxgxzbFs=;
	b=zxw6q8nIYOyBHEdRi+DWBeHRcZKwvY+LrhdTDOixWHOz7FARf3mqYLnjphKrOn1Nvk2A
	 D2nO4D5+Yw4RwqiBtQMvPtLUv199ieqr/WicFoHc6wQYmpTw9GbydnSOesWwc6BvQEufP
	 4eFPxPx8LrUxcSrYZbti22bNf1UdefwJk4pU911I7iJapdPpxYueTXq5d7ihGJGHfQJsP
	 bz1884Z5WGz4gd2c2GWw6amDIKwdIVHmsjzZAmxhT1bQbuQMvmpWxG1N/oFf6FXi9oWTr
	 Ae9DskB92O7yVjuKfydUBUH2EXDe+tOUfhFz8zsn2DeKymGlrAeuCW5r2FSgvKg5tXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b="Oiw7K/Uq";
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B4E606A32D
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 15:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B4E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=Oiw7K/Uq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796743140; x=1797002340;
	bh=krW+VAMgjekKvPh/IiPS7iahdv1t0E110RCdxgxzbFs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Oiw7K/Uqd7Gta5VWbWFDGRGgfUQbvtuHa3CHuEXXaVqclQGiBZoksY1QYgCmTYMW4
	 wdaTl9NwAA2YXG6CJhQKSuSvAIiPKgc/iEGQ7FjnT+JnqKYQKFfYV2BFHsNDb2Yzvd
	 jKMV70CsxdI08SZjJxwBiKP4IpcaQeE2H09N4tnHTClM7TQH//mYAaYPeoUqgFIujw
	 yXRHV2+oFxlCWBik5OE3Pic54L4koWfM5N8Z3bvkTvswkaA2U8F7eAAPelZvqPN9O2
	 oyW+cIA1a736UzU2sSudQGLwHKPqZqXIgGUBOJ8Nq5mfhyzRmsbJCfFKQscYcfoUAB
	 jWTPbAjpUC6mQ==
X-Pm-Submission-Id: 4jkN0N6L47z2ScMt
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: heming.zhao@suse.com
Cc: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH] ocfs2: write out the folios zeroed for a direct write
Date: Tue,  8 Dec 2026 16:18:26 +0100
Message-ID: <20261208151818.1285108-r-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com>
References: <20261208130948.644482-1-nico.schmidt@pegaprox.com> <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com>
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

On 12/8/26 21:48, Heming Zhao wrote:
> The direct IO was migrated from buffer_head to iomap in patch set [1], and
> the issue mentioned here was also fixed in patch 9/10 [2].
> 
> [1]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-1-joseph.qi@linux.alibaba.com/
> [2]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-10-joseph.qi@linux.alibaba.com/

Hi Heming,

thanks, yes. The commit message links 9/10 as well; this patch takes
the same approach on the buffer_head path.

It is meant for the kernels that still have that path: mainline until
the iomap series is merged, and the stable trees, which will not get
the conversion. The bug is in released kernels since v4.6, and we hit
it as corrupted VM disk images on 7.0.y distribution kernels.

If you and Joseph prefer to fix mainline only through the iomap series,
I can send this to stable@vger.kernel.org once 9/10 is in mainline,
with its upstream commit noted and the difference explained, as
Documentation/process/stable-kernel-rules.rst asks for. Which way do
you prefer?

Thanks,
Nico
