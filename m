Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762198;
	b=TFz7Xf/zMXGeFxchQuyxWZ1PudulxJuo3PyZ42h24mUy1wsEoNcKIFiiuG9l+w5/kNkb
	 n1fyPsRS96SHdv9aFhTqsfEFN5wGlXNTQReP3AnNIPLfb0RMVR5vcZvSxRXhVDcgawJWV
	 AGOr6KjsQMsLznXKPufYNOXYAaBC3Kv/SMnvZyVxJjJeVfv0Rn2gK+ZuFOWXrJJzeEmWe
	 5DtNm/tk7q0eG9WevSRJq92lskQHkBKFpfF0k0aIgiihWsPCAI2OjU9Tix3aj0mh+D+/z
	 J5ipBNVW/huZWW1gJB9g6RSpGwIPIkU/JGQPa++R5l+P/cH4B0UUpOC4LtfPmY9outg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762198;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EvSjjgRdpMpSxsc8EjPKglQt+XPhqS5g5uWHiOsAdZ0=;
	b=bKaW4RAxf4LFryaabmO5G09kPX4LVKBxKkTaLo6E0XF+73yx5wCQ3Qs4DiDxbACCpJaW
	 GOQ0O1owbZ8YR8/SxRwUtlXr6PurZKroTplIo42hmE6EjwNOsDpOP2fKzwUyCOEMITRd4
	 SScUGP+P8xgAW5i1T4kNhScGGgLmo/Vy8VmrloDNInKvDPkRXWb7cwz9cq04ewDstU1fF
	 yUm9wDDnKatIyLBNb/DFvjmnYThpLbu3e5UiP71+5t+nHeY9mUoOvi1LqeLdv85nm08DI
	 9I4mSLmGvrg+XU5KEE766vY7MntC09HRCqHovnSBPr0t0CzIm2Uy613K4hDzrl2VD2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="CXOo/hs1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F024B606A31D;
	Tue,  8 Dec 2026 20:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CXOo/hs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A121F00936;
	Tue,  8 Dec 2026 20:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796762197;
	bh=EvSjjgRdpMpSxsc8EjPKglQt+XPhqS5g5uWHiOsAdZ0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CXOo/hs1BGbSRZ/g/pcu/WrqQi+XQ4QI9rkgmkh3gvo+zwqhweB22ytnEOoZQE2K4
	 qkCCDbi0aZydvDN5pH+fkbfHkWa8O/y9pqk3x6YWK9CdwbzCuu/0Hsqx8g0s08Yvuv
	 McSIcLaD02i0pP7fNwRGTBISjnemCjJpd/sLpXx8=
Date: Tue, 8 Dec 2026 12:36:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Heming Zhao
 <heming.zhao@suse.com>, Mark Fasheh <mark@fasheh.com>, Joel Becker
 <jlbec@evilplan.org>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ocfs2: cluster: Dynamically allocate mlog_kset
Message-Id: <20261208123636.435a551f02f80fea40eab1b5@linux-foundation.org>
In-Reply-To: <68b95ae9-0191-414a-a9d2-f118088cec55@linux.alibaba.com>
References: <20261206172151.3909847-1-irogers@google.com>
	<68b95ae9-0191-414a-a9d2-f118088cec55@linux.alibaba.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 10:25:25 +0800 Joseph Qi <joseph.qi@linux.alibaba.com> wrote:

> 
> 
> 
> Since it depends on commit b8a53320a885 and 45eeed1f8094 in linux-next, so
> I'd prefer you pick it together in driver-core-next.

Works for me.

> Hi Andrew, what's your opinion?

Or I can park it for the next -rc.  It's been there for ever and the
worst-case effects seem obscure.

I'll come back to this after next -rc1 and it it's not upstreamed yet,
I'll grab it.

