Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584137;
	b=5kpePeQkoUovzYiIGg3tVKk6jGTrCAExsNjDLk5yLn6ti4XowazBa1U3bs6e2wUTXaat
	 0wz3eq33DjpCvJTAd0T1viYhICKOsUQbHHAagsY8xNZW317qftGRD+gjSfV3HDGwOTQAs
	 7d5fdxtFBvT9W5SiN8l/QC/1ZXz37XC+dI82LwDeVMpuidhmb6K18zOSP5aHt2enDV95V
	 ooTwhjvjd+am8G8a/8yxVKgZ7P3edmwQR1FrBtWGyQpZ91yedtBiJYC/8BKzeLcfI405N
	 ho+2CDFpN0YSz2knKer20/73A4Y3n5FL83wajjheVTTz0vaNlAoTwmAze3Tee8iYUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uYbYWMDdeI0v3lTc2PH9dMAvpd2YJAO/cL/Jp1JUFPY=;
	b=wu03lXRxsDF1fZdgRm+SxATI0ssko/FVeu5AhWJ1uRdDelc0nagy3ZjLsG9Ni5JiWadR
	 Vod7/e6E1chYXMYHA5WOxu2nROsV+eWell/JQj91MxuAns3rLpv0LrD6Z8gP9lc5TCHQG
	 RCnfl4ogXMtgZe4rVJ3js1VlsGcduhDZ+z7PKKib9RAJI+Xto+qFOrKph16ihL5s7zyRg
	 8LoX2R78emJTKHrE+r4TisJqjI0O5g4S9BmcK9vS2gu4PpBHUnkw7B38Wj5EQr2ooJ/yw
	 9xEzO6fwZCPnaH/IErHsIm79AjPzMWH0IvjqvZHwE4NNXKQke8ISkDrD/gv4B26pmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5ripZy+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5F1606A32E
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5ripZy+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AC5F1F000E4;
	Fri, 18 Dec 2026 08:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584137;
	bh=uYbYWMDdeI0v3lTc2PH9dMAvpd2YJAO/cL/Jp1JUFPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z5ripZy+1YrVDqCTo7LxPMzgedqu6gpdCJH8GpPCM4JsxkJpQKEcDehBlnd1yHeMk
	 ZCDd24Tm6cbmkuTtq1lE7dwY3q+xlTihBGIiemdQXQ5Uhugu/LYh0+J3fRltqIA3Q6
	 ClE4jjjorEhKv97CRHFbwh9ZiAxhwk9m+nYXUNtG4qKPmbrkUSd5k3OC5Wi4TsnrHR
	 k9ZKS2s+aW4+9MiFNynsxVSCq4PqdKg+/MX5ELp3aMvLWkrD7ZX4VXAbm5RpEiSqGw
	 eqwEC9/mavU2FIHyDU9RLqBc56CnD4ZSk16eoNGnK0NSmoowr4PBwNMBJJB/AG92cT
	 X3rhTOLCD7CGA==
Message-ID: <sashiko-outbox-277069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/12] Sashiko inspired OCFS2 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siddh Raman Pant" <siddh.raman.pant@oracle.com>
Cc: ocfs2-devel@lists.linux.dev, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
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
Date: Fri, 18 Dec 2026 08:55:36 +0000

Sashiko has reviewed this 12-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797582668.gi=
t.siddh.raman.pant@oracle.com
